include "./Dependencies/Premake/premake_customization/solution_items.lua"
include "./Dependencies/Premake/premake_customization/generate_doc.lua"

workspace "Skeleton"
	configurations
	{
		"Debug",
		"Release",
		"Dist"
	}
	flags
	{
		"MultiProcessorCompile"
	}
	architecture "x86_64"

	filter "configurations:Debug"
		defines     "_DEBUG"

	filter "configurations:Release or Dist"
		defines     "NDEBUG"

	filter { "system:windows", "configurations:Dist", "toolset:not mingw" }
		flags		{ "LinkTimeOptimization" }
	
	filter "action:vs*"
		linkoptions {
			"/ignore:4006",
			"/ignore:4099"
		}

outputdir = "%{cfg.buildcfg}-%{cfg.system}-%{cfg.architecture}"
MonoPath = "C:/Program Files/Mono"
MonoLib = "mono-2.0-sgen"

ProjectDir = {}
ProjectDir["Build"] = "%{wks.location}/Build/" .. outputdir .. ""
ProjectDir["App"] = "%{wks.location}/App"
ProjectDir["ManagedApp"] = "%{wks.location}/ManagedApp"
ProjectDir["SDG"] = "%{wks.location}/Dependencies/SDG"
ProjectDir["st_stl"] = "%{wks.location}/Dependencies/st_stl"
ProjectDir["SMMR"] = "%{wks.location}/Dependencies/SMMR"
ProjectDir["GLFW"] = "%{wks.location}/Dependencies/GLFW"
ProjectDir["Glad"] = "%{wks.location}/Dependencies/Glad"
ProjectDir["ImGui"] = "%{wks.location}/Dependencies/imgui"
ProjectDir["glm"] = "%{wks.location}/Dependencies/glm"
ProjectDir["stb_image"] = "%{wks.location}/Dependencies/stb_image"

IncludeDir = {}
IncludeDir["App"] = "%{ProjectDir.App}/src"
IncludeDir["SDG"] = "%{ProjectDir.SDG}/src"
IncludeDir["SMMR"] = "%{ProjectDir.SMMR}/src"
IncludeDir["st_stl"] = "%{ProjectDir.st_stl}/stl/include"
IncludeDir["GLFW"] = "%{ProjectDir.GLFW}/include"
IncludeDir["Glad"] = "%{ProjectDir.Glad}/include"
IncludeDir["ImGui"] = "%{ProjectDir.ImGui}/"
IncludeDir["glm"] = "%{ProjectDir.glm}/"
IncludeDir["stb_image"] = "%{ProjectDir.stb_image}/"
IncludeDir["Dependencies"] = "%{wks.location}/Dependencies"

LibraryDir = {}
LibraryDir["mono"] = "%{ProjectDir.mono}/lib"

Library = {}
Library["OpenGL"] = "opengl32.lib"
Library["mono"] = "%{MonoLib}"

group "App"
include "App"
include "ManagedApp"
group "Dependencies"
include "Dependencies/GLFW"
include "Dependencies/Glad"
include "Dependencies/ImGui"
group "Dependencies/Stulu"
include "Dependencies/SDG"
include "Dependencies/SMMR"
include "Dependencies/st_stl/stl"