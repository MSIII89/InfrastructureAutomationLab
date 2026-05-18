#!/bin/bash

# Path to the persistent phone number list
PHONE_LIST_FILE=".phone_list.txt"

# Ensure the phone list file exists
touch "$PHONE_LIST_FILE"

# Load the existing phone numbers into an array (max 10 lines)
mapfile -t PHONE_LIST < <(head -n 10 "$PHONE_LIST_FILE")

# Prepare the yad argument list for phone number selection
PHONE_OPTIONS=()
FIRST=true
PHONE_OPTIONS+=(TRUE "Manual Entry")  # Always make Manual Entry default
for phone in "${PHONE_LIST[@]}"; do
    PHONE_OPTIONS+=(FALSE "$phone")
done

# Step 1: Allow the user to select or manually enter a phone number
SELECTED_PHONE=$(yad --list --radiolist \
    --title="Select or Enter a Phone Number" \
    --text="Choose an existing phone number or select 'Manual Entry':" \
    --column="Select" --column="Phone Number" \
    --width=400 --height=300 \
    "${PHONE_OPTIONS[@]}")
SELECTED_PHONE=$(echo "$SELECTED_PHONE" | cut -d'|' -f2)

# Abort if user canceled the dialog
if [[ $? -ne 0 ]]; then
    exit 1
fi

# If the user selects "Manual Entry", allow input
#if [[ "$SELECTED_PHONE" == "Manual Entry" ]] || [[ -n "$SELECTED_PHONE" ]]; then
if [[ "$SELECTED_PHONE" == "Manual Entry" ]]; then
    while true; do
        # Prompt for phone number
        PHONE_NUMBER=$(yad --entry \
            --title="Enter Phone Number" \
            --text="Please enter a 10-digit phone number:" \
            --width=400)

        # User canceled
        if [[ $? -ne 0 ]]; then
            exit 1
        fi

        # Validate the phone number (10 digits only)
        if [[ "$PHONE_NUMBER" =~ ^[0-9]{10}$ ]]; then
            break
        else
            yad --error --title="Invalid Input" --text="The phone number must be exactly 10 digits." --width=300
        fi
    done

    # Prompt for the comment
    COMMENT=$(yad --entry \
        --title="Enter Comment" \
        --text="Please enter a comment for the phone number:" \
        --width=400)

    # User canceled comment entry
    if [[ $? -ne 0 ]]; then
        exit 1
    fi

    # Combine phone number and comment for storage
    PHONE_ENTRY="$PHONE_NUMBER|$COMMENT"

    # Add to file if not already listed
    if ! grep -q "^$PHONE_NUMBER" "$PHONE_LIST_FILE"; then
        # Prepend new number and comment
        echo "$PHONE_ENTRY" | cat - "$PHONE_LIST_FILE" | head -n 10 > "$PHONE_LIST_FILE.tmp" && mv "$PHONE_LIST_FILE.tmp" "$PHONE_LIST_FILE"
    fi
else
    PHONE_NUMBER="$SELECTED_PHONE"
fi

# Step 2: Select a file
FILE_PATH=$(yad --file --title="Select a File" --file-filter="PDF Files (*.pdf)|*.pdf" --width=600 --height=800)
if [[ -z "$FILE_PATH" ]]; then
    yad --error --title="No File Selected" --text="You must select a file. Exiting." --width=300
    exit 1
fi

# Step 3: Output the results
#echo "Selected Phone Number: $PHONE_NUMBER"
#echo "Selected File Path: $FILE_PATH"
#echo "mail -s 'subject' -a "$FILE_PATH" 1"$PHONENUMBER"@5184501279.sendfax.to"

# Optional: hand over to another script
#epfax2 -P PC-FAX2 -o fax-number=$PHONE_NUMBER $FILE_PATH
#mail -s "subject" -a '"'$FILE_PATH'"' "1"$PHONENUMBER"@5184501279.sendfax.to"
thunderbird -compose "subject='test mail',to='1"$PHONE_NUMBER"@5184501279.sendfax.to',from='urofax@aratogaspringsurology.com,attachment='"$FILE_PATH"'"