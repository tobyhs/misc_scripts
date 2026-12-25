SYSTEMD_SYSTEM_DIR := /etc/systemd/system

.PHONY: install
install: $(foreach file, $(wildcard systemd/*), $(SYSTEMD_SYSTEM_DIR)/$(notdir $(file)))
	systemctl daemon-reload
	systemctl enable faillock-shutdown.path
	systemctl start faillock-shutdown.path

$(SYSTEMD_SYSTEM_DIR)/%: systemd/%
	install -m 644 <(MISC_SCRIPTS_PATH="$(PWD)" envsubst '$$MISC_SCRIPTS_PATH' < "$<") "$@"
