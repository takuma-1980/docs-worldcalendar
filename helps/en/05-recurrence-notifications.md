---
layout: default
title: Chapter 5 Recurrence and Notifications
lang: en
---

# Chapter 5 Recurrence and Notifications

For local events, you can set recurrence and multiple notifications. For events saved to a device calendar, support for individual settings depends on the Android calendar.

<a id="05-section-1"></a>

## Set an event to repeat

### Recurrence options

On the event creation or editing screen, select the recurrence setting. Available options are no recurrence, daily, weekly (on the starting weekday), monthly (on the Nth weekday, the last day of the month, or the last occurrence of a weekday), yearly on the same date, and a custom weekly pattern. If the start date is the last day of the month, you can choose to repeat on the last day of each month. If it is the last occurrence of that weekday in the month, you can choose to repeat on the last occurrence of that weekday each month. Follow the options shown on screen to specify weekdays and weeks.

Local events, including all-day events, repeat according to the recurrence calendar saved with the event. Older events without a saved recurrence calendar use their input calendar. Switching the display calendar preserves the instant (epoch) of each occurrence. Notifications are scheduled relative to those occurrences. Existing exclusion keys do not migrate automatically when you edit the calendar or rule. Check the resulting dates and exclusions after editing.

Examples for the Korean lunar calendar

- A yearly event starting on day 1 of leap month 6 in 2025 occurs on day 1 of regular month 6 in 2026 and 2027, when there is no leap month 6.
- A monthly event starting on day 30 of regular month 6 in 2025 without an explicit day-of-month rule occurs on day 29 in the following leap month 6. A rule explicitly requiring day 30 skips months without it. A last-day rule uses the actual last day of each regular or leap month. A yearly same-date event skips years without the required day.

A count (COUNT) limits the number of occurrences. An end date (UNTIL) limits how far the event repeats. Korean lunar recurrence stays within the supported range. Existing rules the editor cannot represent may be read-only.

### End a recurrence

Choose whether the recurrence never ends, ends on a specified date, or ends after a specified number of occurrences. If you choose a date or a number of occurrences, enter the corresponding value and save.

### Delete one occurrence, this and future occurrences, or all occurrences

When deleting a recurring event, choose to delete only this occurrence, this and all future occurrences, or all occurrences including past ones, then tap the action button to proceed. For recurring events in a device calendar, deleting only some occurrences may not be reflected in the device calendar. Check the device's calendar after deleting.

<a id="previously-excluded-occurrence"></a>

### Previously excluded occurrences after an update

A daylight saving time calculation fix changes the occurrence time for some timed daily, weekly, monthly, and yearly Hebrew calendar events. After updating, a previously deleted occurrence may reappear and trigger a notification. To exclude it again, open that occurrence, tap **Delete**, choose **Delete this occurrence only**, then tap **Execute**.

<a id="05-section-2"></a>

## Set notifications

### Add a notification time

In the notification section of the local event creation or editing screen, tap an existing notification row to choose its timing. To add another, tap the option with a “＋” to add a notification. You can use a preset or a custom notification with a value and unit (minutes, hours, or days). Each event can have up to five notifications.

Tap a configured notification row to change its timing. Use the “×” (remove notification) on the row to remove it. For local events, the last remaining notification cannot be removed.

If an event has multiple notification times, the app schedules each one. Notifications cannot be added to events in subscribed calendars. You can also set notification times for events from device calendars. Turn on event notifications under <img class="button-icon" src="../../assets/icons/settings.svg" width="20" height="20" alt="Gear"> (Settings) > event management > account integration. If notifications are also enabled in the device calendar, another app may send a notification as well, resulting in duplicates.

### Requirements for receiving notifications

On Android 13 and later, allow WorldCalendar notifications to receive event reminders. If notification permission is denied, event reminders do not appear. If the device does not let the app schedule an exact alarm, the app tries to schedule an inexact alarm. Power-saving settings, Android restrictions, and device behavior can delay or prevent reminders. Check important event times in the app as well.

### Open an event from a notification

Tap a notification to open WorldCalendar and display the relevant date and event details. If the event has been changed or deleted, or the data on the device has been updated, the notification may differ from the current event.

<a id="05-section-3"></a>

## Read next

[Add and edit events](04-events.md) · [Manage categories](06-search-categories.md#category-manage) · [Missing notifications](11-troubleshooting.md#notification-missing)
