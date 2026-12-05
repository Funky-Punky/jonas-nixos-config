{ config, pkgs, ... }:
{
  services.pipewire = {
    # 1. Load the low-pass filter chain FIRST (10-) and route directly to the USB sub/shaker
    extraConfig.pipewire."10-lowpass" = {
      "context.modules" = [
        {
          name = "libpipewire-module-filter-chain";
          args = {
            "node.description" = "Low-Pass Filter Sink";
            "node.name" = "jonas-low-pass-filter";
            "media.name" = "lp-sink";
            "capture.props" = {
              "node.name" = "input.jonas-low-pass-filter";
              "media.class" = "Audio/Sink";
              "audio.position" = [ "FL" "FR" ];
            };
            "playback.props" = {
              "node.name" = "output.jonas-low-pass-filter";
              "target.object" = "alsa_output.usb-Generic_USB2.0_Device_20170726905959-00.analog-stereo";
              "node.passive" = true;
              "audio.position" = [ "FL" "FR" ];
            };
            "filter.graph" = {
              nodes = [
                {
                  type = "builtin";
                  name = "lowpass-l";
                  label = "bq_lowpass";
                  control = {
                    "Freq" = 50.0;
                    "Q" = 0.707;
                  };
                }
                {
                  type = "builtin";
                  name = "lowpass-r";
                  label = "bq_lowpass";
                  control = {
                    "Freq" = 50.0;
                    "Q" = 0.707;
                  };
                }
              ];
              inputs = [ "lowpass-l:In" "lowpass-r:In" ];
              outputs = [ "lowpass-l:Out" "lowpass-r:Out" ];
            };
          };
        }
      ];
    };

    # 2. Load the combine sink SECOND (20-) so all three target sinks already exist
    extraConfig.pipewire."20-combinestream" = {
      "context.modules" = [
        {
          name = "libpipewire-module-combine-stream";
          args = {
            "combine.mode" = "sink";
            "node.name" = "jonascombinesink";
            "node.description" = "Combined sink (Headset + Speakers + Low-Pass)";
            "combine.props" = {
              "audio.position" = [ "FL" "FR" ];
            };
            "stream.props" = {
              "stream.dont-remix" = true;
              "node.passive" = true;
            };
            "stream.rules" = [
              {
                matches = [
                  {
                    "media.class" = "Audio/Sink";
                    "node.name" = "~alsa_output.usb-1532_Razer_BlackShark_V2_Pro_2.4_O001000007.*";
                  }
                ];
                actions = {
                  create-stream = {
                    "audio.position" = [ "FL" "FR" ];
                    "combine.audio.position" = [ "FL" "FR" ];
                  };
                };
              }
              {
                matches = [
                  {
                    "media.class" = "Audio/Sink";
                    "node.name" = "alsa_output.pci-0000_0d_00.4.analog-stereo";
                  }
                ];
                actions = {
                  create-stream = {
                    "audio.position" = [ "FL" "FR" ];
                    "combine.audio.position" = [ "FL" "FR" ];
                  };
                };
              }
              {
                matches = [
                  {
                    "media.class" = "Audio/Sink";
                    "node.name" = "input.jonas-low-pass-filter";
                  }
                ];
                actions = {
                  create-stream = {
                    "audio.position" = [ "FL" "FR" ];
                    "combine.audio.position" = [ "FL" "FR" ];
                  };
                };
              }
            ];
          };
        }
      ];
    };

    
  };
}