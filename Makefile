
NAME = cub3d

SRCS = 	srcs/main.c\
		srcs/Map.c \
		srcs/Player.c \
		srcs/Raycaster.c \
		srcs/Utils.c \
		srcs/Colors.c \
		srcs/Textures.c \
		srcs/KeyHandler.c \
		srcs/GameLoop.c \

OBJS = $(SRCS:.c=.o)

CC = gcc

CFLAGS = -Wall -Wextra -Werror

MLX = -lmlx -framework OpenGL -framework AppKit

all: $(NAME)

$(NAME): $(OBJS)
		$(CC) $(CFLAGS) -o $(NAME) $(OBJS) $(MLX)

clean:
		rm -f $(OBJS)

fclean: clean
		rm -f $(NAME)

re: fclean all