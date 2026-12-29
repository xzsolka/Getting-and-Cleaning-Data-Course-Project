# Code Book

## Source Data

The dataset comes from the [UCI Human Activity Recognition Using Smartphones Dataset](http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones). Experiments were conducted with 30 volunteers (ages 19–48) wearing a Samsung Galaxy S II smartphone on the waist while performing six activities. Embedded accelerometer and gyroscope sensors captured 3-axial linear acceleration and 3-axial angular velocity at 50 Hz.

## Transformations Performed (`run_analysis.R`)

1. **Merged Training and Test Sets:** Combined `train` (7,352 observations) and `test` (2,947 observations) into a single dataset of 10,299 observations.
2. **Extracted Mean and Standard Deviation Measurements:** Filtered the 561 original feature columns down to the 66 features containing `-mean()` or `-std()`.
3. **Applied Descriptive Activity Names:** Replaced numeric activity IDs (`1`–`6`) with factor labels from `activity_labels.txt`.
4. **Cleaned Variable Names:**
   * Leading `t` → `Time` (time-domain signals)
   * Leading `f` → `Frequency` (Fast Fourier Transform frequency-domain signals)
   * `Acc` → `Accelerometer`
   * `Gyro` → `Gyroscope`
   * `Mag` → `Magnitude`
   * `BodyBody` → `Body`
   * `-mean()` → `Mean`, `-std()` → `STD`, and removed `-`
5. **Created Independent Tidy Dataset:** Computed the arithmetic mean of each of the 66 measurement variables for every combination of `subject` (30) and `activity` (6), yielding a 180-row × 68-column tidy dataset exported to `tidy_data.txt`.

## Variables in `tidy_data.txt`

### Identifiers
* **`subject`** (integer, `1`–`30`): Unique ID of the volunteer who performed the activity.
* **`activity`** (character/factor): Activity performed during measurement:
  * `WALKING`
  * `WALKING_UPSTAIRS`
  * `WALKING_DOWNSTAIRS`
  * `SITTING`
  * `STANDING`
  * `LAYING`

### Measurement Variables (66 Numeric Columns)
All feature values in the source dataset are normalized and bounded within `[-1, 1]` (unitless). Each column in `tidy_data.txt` represents the **mean** of that normalized measurement for a given `subject` and `activity`:

* **Time-Domain Body Acceleration (X, Y, Z):** `TimeBodyAccelerometerMeanX/Y/Z`, `TimeBodyAccelerometerSTDX/Y/Z`
* **Time-Domain Gravity Acceleration (X, Y, Z):** `TimeGravityAccelerometerMeanX/Y/Z`, `TimeGravityAccelerometerSTDX/Y/Z`
* **Time-Domain Body Acceleration Jerk (X, Y, Z):** `TimeBodyAccelerometerJerkMeanX/Y/Z`, `TimeBodyAccelerometerJerkSTDX/Y/Z`
* **Time-Domain Body Gyroscope (X, Y, Z):** `TimeBodyGyroscopeMeanX/Y/Z`, `TimeBodyGyroscopeSTDX/Y/Z`
* **Time-Domain Body Gyroscope Jerk (X, Y, Z):** `TimeBodyGyroscopeJerkMeanX/Y/Z`, `TimeBodyGyroscopeJerkSTDX/Y/Z`
* **Time-Domain Magnitudes:** `TimeBodyAccelerometerMagnitudeMean/STD`, `TimeGravityAccelerometerMagnitudeMean/STD`, `TimeBodyAccelerometerJerkMagnitudeMean/STD`, `TimeBodyGyroscopeMagnitudeMean/STD`, `TimeBodyGyroscopeJerkMagnitudeMean/STD`
* **Frequency-Domain Body Acceleration (X, Y, Z):** `FrequencyBodyAccelerometerMeanX/Y/Z`, `FrequencyBodyAccelerometerSTDX/Y/Z`
* **Frequency-Domain Body Acceleration Jerk (X, Y, Z):** `FrequencyBodyAccelerometerJerkMeanX/Y/Z`, `FrequencyBodyAccelerometerJerkSTDX/Y/Z`
* **Frequency-Domain Body Gyroscope (X, Y, Z):** `FrequencyBodyGyroscopeMeanX/Y/Z`, `FrequencyBodyGyroscopeSTDX/Y/Z`
* **Frequency-Domain Magnitudes:** `FrequencyBodyAccelerometerMagnitudeMean/STD`, `FrequencyBodyAccelerometerJerkMagnitudeMean/STD`, `FrequencyBodyGyroscopeMagnitudeMean/STD`, `FrequencyBodyGyroscopeJerkMagnitudeMean/STD`
