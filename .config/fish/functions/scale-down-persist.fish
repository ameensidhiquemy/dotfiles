function scale-down-persist --description "Decrease scale by 10% (persistent)"
    set CONFIG ~/.config/niri/config.kdl

    # Extract current scale value
    set CURRENT_SCALE (grep -oP 'scale \K[0-9.]+' $CONFIG | head -1)

    if test -z "$CURRENT_SCALE"
        echo "Error: Could not find scale in config"
        return 1
    end

    # Calculate new scale
    set NEW_SCALE (math "$CURRENT_SCALE * 0.9")

    # Update config file
    sed -i "s/scale $CURRENT_SCALE/scale $NEW_SCALE/" $CONFIG

    echo "Scale updated in config: $CURRENT_SCALE → $NEW_SCALE"
end
