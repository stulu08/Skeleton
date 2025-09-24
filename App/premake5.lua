project "App"
	kind "ConsoleApp"
	language "C++"
	cppdialect "C++17"
	staticruntime "off"
	targetdir ("bin/" .. outputdir .. "")
	objdir ("bin-int/" .. outputdir .. "")
	
	debugdir "%{ProjectDir.Build}"
	
	dependson "ManagedApp"
	
	defines
	{
		"_CRT_SECURE_NO_WARNINGS"
	}
	defines
	{
		--"ST_DYNAMIC_LINK",
	}
	files
	{
		"src/**.h",
		"src/**.cpp"
	}

	includedirs
	{
		"src",
		"%{IncludeDir.ImGui}",
		"%{IncludeDir.glm}",
		"%{IncludeDir.SDG}",
		"%{IncludeDir.Dependencies}",
		"%{IncludeDir.SMMR}",
		"%{IncludeDir.st_stl}"
	}
	
	links
	{
		"SDG",
		"stl",
		"ImGui",
		"SMMR"
	}
	
	prebuildcommands {
		"{RMDIR} \"%{ProjectDir.Build}/Resources\"",
		"{RMDIR} \"%{ProjectDir.Build}/Data/mono\"",
		"{RMDIR} \"%{ProjectDir.Build}/Data/Managed\"",
	
		"{MKDIR} \"%{ProjectDir.Build}/Resources\"",
		"{MKDIR} \"%{ProjectDir.Build}/Data/mono/lib/mono/4.5\"",
		"{MKDIR} \"%{ProjectDir.Build}/Data/mono/lib/mono/4.8-api\"",
		"{MKDIR} \"%{ProjectDir.Build}/Data/mono/etc\"",
		"{MKDIR} \"%{ProjectDir.Build}/Data/Managed\"",
		
		-- copy native SMMR binaries
		"{COPYDIR} \"%{ProjectDir.SMMR}/bin/".. outputdir .."\" \"%{cfg.targetdir}\"",
	}

	postbuildcommands {
		-- copy mono
		"{COPYDIR} \"%{MonoPath}/etc\" \"%{ProjectDir.Build}/Data/mono/etc\"",
		"{COPYDIR} \"%{MonoPath}/lib/mono/4.5\" \"%{ProjectDir.Build}/Data/mono/lib/mono/4.5\"",
		"{COPYDIR} \"%{MonoPath}/lib/mono/4.8-api\" \"%{ProjectDir.Build}/Data/mono/lib/mono/4.8-Api\"",
		-- copy managed binaries
		"{COPYDIR} \"%{ProjectDir.ManagedApp}/bin/".. outputdir .."\" \"%{ProjectDir.Build}/Data/Managed/\"",
		-- copy app files
		"{COPYDIR} \"%{cfg.targetdir}\" \"%{ProjectDir.Build}\"",
		"{COPYDIR} \"%{ProjectDir.App}/Resources\" \"%{ProjectDir.Build}/Resources\"",
		
	}
	
	filter "system:windows"
		systemversion "latest"

	filter "configurations:Debug"
		defines "ST_DEBUG"
		runtime "Debug"
		optimize "off"
		symbols "on"

	filter "configurations:Release"
		defines "ST_RELEASE"
		runtime "Release"
		optimize "on"
		symbols "on"

	filter "configurations:Dist"
		defines "ST_DIST"
		kind "WindowedApp"
		runtime "Release"
		optimize "on"
		symbols "off"
