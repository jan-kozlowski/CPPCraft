cmake_minimum_required(VERSION 3.9)
project(CPP_CRAFT)
set(CMAKE_CXX_STANDARD 23)

find_package(OpenGL REQUIRED)

set(SOURCE_FILES
    ${CMAKE_SOURCE_DIR}/src/main.cpp
    ${CMAKE_SOURCE_DIR}/src/glad.c
)

add_executable(${PROJECT_NAME} ${SOURCE_FILES})

target_include_directories(${PROJECT_NAME} PRIVATE
    ${CMAKE_SOURCE_DIR}/external/include
)

link_directories(${CMAKE_SOURCE_DIR}/external/lib)

target_link_libraries(${PROJECT_NAME} 
    PRIVATE 
    ${CMAKE_SOURCE_DIR}/external/lib/libglfw3.a
    PUBLIC
    ${OPENGL_LIBRARIES}
)

# # kopiowanie DLL na Windows
# if (WIN32)
#     add_custom_command(TARGET ${PROJECT_NAME} POST_BUILD
#         COMMAND ${CMAKE_COMMAND} -E copy_if_different
#         ${CMAKE_SOURCE_DIR}/external/lib/libglfw3.a
#         $<TARGET_FILE_DIR:${PROJECT_NAME}>)
# endif()
