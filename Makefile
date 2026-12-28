##
## EPITECH PROJECT, 2025
## B-FUN-400-MLH-4-1-compressor-hedi.bannour
## File description:
## Makefile
##

OUTPUT_NAME = imageCompressor
BIN_NAME = imageCompressor

.PHONY: all clean fclean re

all:
	stack build
	cp `stack path --local-install-root`/bin/$(BIN_NAME) ./$(OUTPUT_NAME)

clean:
	stack clean

fclean: clean
	rm -f $(OUTPUT_NAME)

re: fclean all

.PHONY: all clean fclean re
