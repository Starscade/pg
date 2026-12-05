SHELL = /bin/sh
TARGET = install.sh
VERSION != git describe --tags --always


all: version install


install:

	@./$(TARGET)


version:

	@ sed "s/VERSION='.*'/VERSION='$(VERSION)'/"    \
	      $(TARGET) > $(TARGET).tmp              && \
	   mv $(TARGET).tmp $(TARGET)                && \
	chmod +x $(TARGET)

	@echo $(VERSION)


