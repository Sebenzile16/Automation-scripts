#!/bin/bash

# Directory containing PowerPoint files
INPUT_DIR=""

# Directory to save PDF files
OUTPUT_DIR=""

# Create output directory if it doesn't exist
mkdir -p ##Directory name##

# Loop through all .pptx files in the input directory
for pptx_file in "$INPUT_DIR"/*.pptx *ppt; do
    if [ -f "$pptx_file" ]; then
        # Get the filename without extension
        filename=$(basename -- "$pptx_file")
        filename_no_ext="${filename%.*}"

        # Define the output PDF path
        output_pdf="$OUTPUT_DIR/$filename_no_ext.pdf"

        echo "Converting '$pptx_file' to '$output_pdf'..."

        # Use LibreOffice to convert PPTX to PDF
        libreoffice --headless --convert-to pdf "$pptx_file" --outdir "$OUTPUT_DIR"

        # Check if the conversion was successful
        if [ $? -eq 0 ]; then
            echo "Conversion successful."
        else
            echo "Conversion failed for '$pptx_file'."
        fi
    fi
done

echo "Conversion process complete."
