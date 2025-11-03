CXX = g++
CXXFLAGS = -std=c++11 -Wall

LIB_NAME = libcalculator.a
EXEC_NAME = my_app

LIB_SRCS = calculator.cpp
MAIN_SRCS = main.cpp

LIB_OBJS = $(LIB_SRCS:.cpp=.o)
MAIN_OBJS = $(MAIN_SRCS:.cpp=.o)

all: $(EXEC_NAME)

$(EXEC_NAME): $(MAIN_OBJS) $(LIB_NAME)
	$(CXX) $(CXXFLAGS) -o $(EXEC_NAME) $(MAIN_OBJS) -L. -lcalculator

$(LIB_NAME): $(LIB_OBJS)
	ar rcs $(LIB_NAME) $(LIB_OBJS)

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

clean:
	rm -f $(EXEC_NAME) $(LIB_NAME) $(LIB_OBJS) $(MAIN_OBJS)

.PHONY: all clean
