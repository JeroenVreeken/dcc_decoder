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


# Some make rules to make output pretty....

# default ARFLAGS also has 'v', but we don't want it to be verbose.
ARFLAGS= -r


CFLAGS+= -MT $@ -MMD -MP -MF $(BUILD_DIR)$*.d


$(BUILD_DIR)%.o : %.c
	@echo "COMPILE: $<"
	@$(CC) $(CFLAGS) $($*_CFLAGS) -c $< -o $@

$(BUILD_DIR)%.o : %.S
	@echo "ASSEMBLE: $<"
	@$(CC) $(CFLAGS) $($*_CFLAGS) -c $< -o $@

$(BUILD_DIR)%: $(BUILD_DIR)%.o
	@echo "   LINK: $@"
	@$(LINK.o) $^ -Xlinker -Map=$(BUILD_DIR)$*.map -o $@
	@$(SIZE) $@

$(BUILD_DIR)%.hex: $(BUILD_DIR)%
	@echo "OBJCOPY: $@"
	@$(OBJCOPY) -O ihex -R .eeprom -R .fuse -R .lock -R .signature $< $@

$(BUILD_DIR)%.eep: $(BUILD_DIR)%
	@echo "OBJCOPY: $@"
	@$(OBJCOPY) -O ihex -j .eeprom --set-section-flags=.eeprom="alloc,load" --change-section-lma .eeprom=0 --no-change-warnings $< $@

$(BUILD_DIR)(%): $(BUILD_DIR)%
	@echo "ARCHIVE: $< in $@"
	@$(AR) $(ARFLAGS) $@ $<

-include $(BUILD_DIR)*.d
