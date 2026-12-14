#
#
#	Copyright Jeroen Vreeken (jeroen@vreeken.net), 2026
#
#	This program is free software: you can redistribute it and/or modify
#	it under the terms of the GNU General Public License as published by
#	the Free Software Foundation, either version 3 of the License, or
#	(at your option) any later version.
#
#	This program is distributed in the hope that it will be useful,
#	but WITHOUT ANY WARRANTY; without even the implied warranty of
#	MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#	GNU General Public License for more details.
#
#	You should have received a copy of the GNU General Public License
#	along with this program.  If not, see <http://www.gnu.org/licenses/>.
#

MAKEFLAGS += --no-print-directory


all: nano tiny tiny2313 test

nano:
	@$(MAKE) -f Makefile_nano
	
tiny:
	@$(MAKE) -f Makefile_tiny

tiny2313:
	@$(MAKE) -f Makefile_tiny2313

test:
	@$(MAKE) -f Makefile_ut

clean:
	@$(MAKE) -f Makefile_nano clean
	@$(MAKE) -f Makefile_tiny clean
	@$(MAKE) -f Makefile_tiny2313 clean
	@$(MAKE) -f Makefile_ut clean
