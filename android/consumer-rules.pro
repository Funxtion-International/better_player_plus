# Room generates WorkDatabase_Impl at compile time and WorkManager loads it
# through reflection. Keep the generated constructor and Room metadata so
# release builds do not crash with:
#   NoSuchMethodException: androidx.work.impl.WorkDatabase_Impl.<init> []
-keep class * extends androidx.room.RoomDatabase { *; }
-keep @androidx.room.Entity class *
-keep class androidx.work.impl.WorkDatabase_Impl { *; }

-dontwarn androidx.room.paging.**
