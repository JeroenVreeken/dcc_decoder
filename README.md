DCC decoder implementation. It needs an edge triggered interrupt and a timer
capable of measuring microsecond-ish resolution (e.g. 4us for atmels)

'function_decoder' is a simple function decoder with 3 outputs.
Works with attiny85 (probably also 45/25 but untested)

'accessory_servo' is a accessory decoder for 4 servo based switches.
Works with the atmega328 (e.g. arduino nano)

'accessory_signal_2led' is a accessory decoder.
It controls up to 6 signals with 2 leds each, using.DCCext aspects
Works with the atmega328 (e.g. arduino nano)

'accessory_signal_3led' is a accessory decoder.
It controls up to 4 signals with 3 leds each, using.DCCext aspects
Works with the atmega328 (e.g. arduino nano)

'accessory_mdd' is a accessory decoder.
An alternative firmware for the MDD 4 switch decoder

Requires avr-gcc

Build:

  make

Unit tests:

  make test





	This program is free software: you can redistribute it and/or modify
	it under the terms of the GNU General Public License as published by
	the Free Software Foundation, either version 3 of the License, or
	(at your option) any later version.

	This program is distributed in the hope that it will be useful,
	but WITHOUT ANY WARRANTY; without even the implied warranty of
	MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
	GNU General Public License for more details.

	You should have received a copy of the GNU General Public License
	along with this program.  If not, see <http://www.gnu.org/licenses/>.
