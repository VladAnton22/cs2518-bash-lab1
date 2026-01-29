# CS2518 - Bash Scripting Lab 1

A collection of bash scripts for processing IoT sensor data from industrial monitoring devices.

## Overview

This project implements a data processing pipeline using bash shell scripts to preprocess CSV data from IoT temperature and pressure sensors. The scripts demonstrate core Unix philosophy: small, focused tools that can be chained together to accomplish complex tasks.

## Scenario

Five IoT sensing devices (IDs: 1000, 1005, 1006, 1007) periodically measure temperature and pressure values in an industrial installation. These readings are stored in CSV format with the following structure:

```csv
ID,time_stamp,temperature,pressure
1007,1736942151,20.78,993.43
1006,1736941151,1475.69,956.26
```

The data requires preprocessing to handle:
- Non-chronological timestamps
- Sensor faults (temperature readings > 1000°C)
- Unix timestamp conversion for human readability

## Scripts

### 1. print_csv.sh

Displays sensor data in a human-readable format with converted timestamps.

**Usage:**
```bash
./print_csv.sh sensor_data.csv
```

**Output:**
```
ID: 1000, Time: 2025-01-15 11:13:04, Temp: 18.97, Pressure: 1008.58
ID: 1007, Time: 2025-01-15 11:54:50, Temp: 26.48, Pressure: 1039.71
```

**Features:**
- Validates file existence
- Converts Unix timestamps to readable date format (YYYY-MM-DD HH:MM:SS)
- Formats output for easy reading

### 2. filter_csv.sh

Removes outlier temperature readings above 50°C from the dataset.

**Usage:**
```bash
./filter_csv.sh sensor_data.csv filtered_sensor_data.csv
```

**Features:**
- Input file validation
- Output file validation (prevents overwriting)
- Filters out faulty sensor readings (temp > 50°C)
- Preserves CSV header
- Writes clean data to output file

### 3. sort_csv.sh

Sorts sensor readings in chronological order based on Unix timestamps.

**Usage:**
```bash
./sort_csv.sh sensor_data.csv sorted_sensor_data.csv
```

**Features:**
- Input file validation
- Output file validation (prevents overwriting)
- Sorts by timestamp (ascending order)
- Preserves CSV header
- Maintains data integrity

### 4. Complete Pipeline Example

Chain the scripts together for full data preprocessing:

```bash
# Filter outliers
./filter_csv.sh sensor_data.csv temp_filtered.csv

# Sort by timestamp
./sort_csv.sh temp_filtered.csv final_output.csv

# View results
./print_csv.sh final_output.csv

# Cleanup
rm temp_filtered.csv
```

## Requirements

- Bash shell (version 4.0+)
- Standard Unix utilities: `awk`, `sort`, `tail`, `date`
- Unix-like operating system (Linux, macOS, WSL)

## Installation

1. Clone this repository:
```bash
git clone <https://github.com/VladAnton22/cs2518-bash-lab1.git>
cd cs2518-bash-lab1
```

2. Make scripts executable:
```bash
chmod +x print_csv.sh filter_csv.sh sort_csv.sh
```

## File Structure

```
.
├── README.md
├── print_csv.sh          # Display formatted sensor data
├── filter_csv.sh         # Remove temperature outliers
├── sort_csv.sh           # Sort by timestamp
└── sensor_data.csv       # Sample data (250 readings)
```

## Error Handling

All scripts include robust error checking:
- File existence validation
- Command-line argument validation
- Output file overwrite protection
- Clear error messages for debugging

## Technical Notes

### Unix Timestamp
The Unix timestamp represents seconds elapsed since January 1, 1970 (UTC). The scripts convert these values to human-readable dates using the `date` command.

**Note:** On January 19, 2038, 32-bit Unix timestamps will overflow. Modern systems use 64-bit timestamps to extend this limitation.

### CSV Parsing
Scripts use `IFS` (Internal Field Separator) set to comma for proper CSV parsing:
```bash
IFS=, read -r ID time temp pressure
```

## Course Information

**Course:** CS2518 - Operating Systems and Networks  
**Assignment:** Practical 1 - BASH Scripting  
**Institution:** University College Cork 
**Year:** 2026

## Learning Objectives

- Shell scripting fundamentals
- Data preprocessing pipelines
- Unix command-line tools
- Error handling in bash
- CSV file manipulation

## License

Educational purposes only