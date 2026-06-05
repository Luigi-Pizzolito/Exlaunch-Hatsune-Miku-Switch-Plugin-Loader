.PHONY: deploy-sd deploy-ftp deploy-ryu

deploy-sd:
	@$(SHELL) $(SCRIPTS_PATH)/deploy-sd.sh

deploy-ftp:
	@$(PYTHON) $(SCRIPTS_PATH)/deploy-ftp.py

deploy-ryu:
	@mkdir -p "$(RYU_PATH)";
	@cp -a "$(PWD)/shared/." "$(RYU_PATH)/";
	@$(SHELL) $(SCRIPTS_PATH)/deploy-ryu.sh
