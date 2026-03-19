---
name: car-photo-processor
description: Identify car make and model from images, rename them descriptively, and push to git. Use when a user provides an image of a car and wants to organize it in their repository.
---

# Car Photo Processor

This skill helps you identify cars in images, rename the files descriptively (ManufacturerModelYear), and automatically commit and push these changes to your git repository.

## Workflow

1.  **Identification**: Use the `read_file` tool on the image to identify the car's **Manufacturer**, **Model**, and **Generation/Year**.
2.  **Naming Strategy**: Suggest a new filename in the format `ManufacturerModelYear.jpg` (e.g., `AudiUrQuattroB2.jpg`).
3.  **Automation**: Use the bundled script `scripts/git-rename-push.sh` to handle the file operations and version control in one step.

## Example

**User**: "Identify this car and save it to my repo."
**Agent**:
1. (Calls `read_file` on `IMG_123.jpg`)
2. "This is a BMW M3 E30. I'll rename it to `BMWM3E30.jpg` and push it to git."
3. (Calls `run_shell_command` with `scripts/git-rename-push.sh IMG_123.jpg BMWM3E30.jpg`)

## Resources

- `scripts/git-rename-push.sh`: Automates renaming, `git add`, `git commit`, and `git push`.
