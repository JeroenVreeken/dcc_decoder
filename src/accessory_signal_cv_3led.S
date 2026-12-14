/*
	
	Copyright Jeroen Vreeken (jeroen@vreeken.net), 2026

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

 */
#include "cv.h"


.section .eeprom

.org CV_ADDRESS_ACC_EXT_L
eeprom_cv1: .byte       10
.org CV_ADDRESS_ACC_EXT_H
eeprom_cv9: .byte       0


.org CV_CONFIGURATION
eeprom_cv29: .byte	CV_CONFIGURATION_EXTENDED_ADDRESS | CV_CONFIGURATION_ACCESSORY


.org CV_MANUFACTURER
eeprom_cv112: .byte	128
eeprom_cv113: .byte	128
eeprom_cv114: .byte	128

eeprom_cv115: .byte	128
eeprom_cv116: .byte	128
eeprom_cv117: .byte	128

eeprom_cv118: .byte	128
eeprom_cv119: .byte	128
eeprom_cv120: .byte	128

eeprom_cv121: .byte	128
eeprom_cv122: .byte	128
eeprom_cv123: .byte	128
