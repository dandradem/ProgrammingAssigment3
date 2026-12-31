# Code Book

## Source
Human Activity Recognition Using Smartphones Dataset, version 1.0 (Reyes-Ortiz, Anguita, Ghio and Oneto).
http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones
 
30 volunteers aged 19-48 performed six activities wearing a smartphone on the waist. Acceleration and angular velocity were recorded at 50 Hz and split into 2.56 s windows (128 readings, 50% overlap).
 
## Identifiers
- `subject`: volunteer ID (1-30).
- `activity`: WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING or LAYING.
 
## Measurements
66 numeric variables. Each is the average, per subject and activity, of a source feature. The source features are normalized to [-1, 1], so the values have no units.
 
Names are built from these parts:
 
| Part | Meaning |
|---|---|
| `Time` / `Frequency` | time domain or frequency domain (FFT) |
| `Body` / `Gravity` | body or gravity component |
| `Accelerometer` / `Gyroscope` | sensor |
| `Jerk` | derivative of the signal over time |
| `Magnitude` | Euclidean norm of the three axes |
| `Mean` / `Std` | mean or standard deviation within the window |
| `X`, `Y`, `Z` | axis |
 
Signals included:
 
- With X, Y and Z axes: `TimeBodyAccelerometer`, `TimeGravityAccelerometer`, `TimeBodyAccelerometerJerk`, `TimeBodyGyroscope`, `TimeBodyGyroscopeJerk`, `FrequencyBodyAccelerometer`, `FrequencyBodyAccelerometerJerk`, `FrequencyBodyGyroscope`.
- Magnitude only: `TimeBodyAccelerometerMagnitude`, `TimeGravityAccelerometerMagnitude`, `TimeBodyAccelerometerJerkMagnitude`, `TimeBodyGyroscopeMagnitude`, `TimeBodyGyroscopeJerkMagnitude`, `FrequencyBodyAccelerometerMagnitude`, `FrequencyBodyAccelerometerJerkMagnitude`, `FrequencyBodyGyroscopeMagnitude`, `FrequencyBodyGyroscopeJerkMagnitude`.
 
## Transformations
1. Training and test sets merged by rows (10299 observations).
2. Only features containing `mean()` or `std()` kept. `meanFreq()` and `angle()` variables are excluded.
3. Activity codes replaced by names from `activity_labels.txt`.
4. Variable names expanded, the repeated `BodyBody` corrected, and punctuation removed.
5. Data averaged by subject and activity: 180 rows and 68 columns.
 
The raw files in `Inertial Signals/` are not used.
