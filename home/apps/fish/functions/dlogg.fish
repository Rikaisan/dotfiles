function dlogg
    set -l file_name (nameify $argv[2..])
    yt-dlp -x --audio-format wav -o $file_name.wav $argv[1]
    ffmpeg -i $file_name.wav $file_name.ogg
    rm $file_name.wav
end
