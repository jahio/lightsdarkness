#!/usr/bin/env ruby

require 'date'
require 'irb'
require 'pp'

def how_long(date1, date2)
  # Ensure correct order
  date1, date2 = date2, date1 if date1 > date2

  # --- Calendar components (years, months, days) ---
  years  = date2.year  - date1.year
  months = date2.month - date1.month
  days   = date2.day   - date1.day

  # Borrow a month if days went negative
  if days < 0
    months -= 1
    # Days in the month we're borrowing from
    days += Date.new(date2.year, date2.month, 1).prev_month.then { |d| Date.new(d.year, d.month, -1).day }
  end

  # Borrow a year if months went negative
  if months < 0
    years  -= 1
    months += 12
  end

  # --- Sub-day components via total seconds ---
  total_seconds = (date2 - date1).to_r * 86_400  # Date subtraction gives a Rational (days)
  remaining_seconds = total_seconds % 86_400

  hours   = (remaining_seconds / 3600).to_i
  minutes = ((remaining_seconds % 3600) / 60).to_i
  seconds = (remaining_seconds % 60).to_i

  { years:, months:, days:, hours:, minutes:, seconds: }
end

puts <<~EOF
Dropping you into an interactive shell. Create date1 as chronologically first. Example:
  > d1 = Date.new(1775, 4, 19)
Then create date2 as chronologically next (the future date):
  > d2 = Date.new(1781, 10, 19)
Then calculate how long between them in days/months/years etc:
  > pp how_long(d1, d2)

  Type 'exit!' to quit, or CTRL+C
EOF

binding.irb