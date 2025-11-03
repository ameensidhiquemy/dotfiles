function copilot_what_the_shell
    set tmpfile (mktemp)
    if /home/ameen/.nvm/versions/node/v22.19.0/bin/github-copilot-cli what-the-shell $argv --shellout $tmpfile
        if test -e $tmpfile
            set fixed_cmd (cat $tmpfile)
            history add $fixed_cmd
            eval $fixed_cmd
        else
            echo "Apologies! Extracting command failed"
        end
    else
        return 1
    end
    rm -f $tmpfile
end