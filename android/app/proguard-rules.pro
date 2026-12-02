# Room creates the generated *_Impl database classes by reflection. R8 in
# AGP 9 no longer keeps their no-argument constructors implicitly, which
# crashes release builds at startup inside WorkManager (pulled in by AdMob).
-keep class * extends androidx.room.RoomDatabase { <init>(); }
