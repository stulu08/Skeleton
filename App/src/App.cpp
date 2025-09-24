#include "Stulu/SDG/SDG.h"
#include "Stulu/SDG/EntryPoint.h"
#include "Stulu/SDG/Controls/PrimitivControls.h"

#include "Bindings/CoreBindings.h"
#include "MainLayer.h"

SDG::Application* SDG::CreateApplication()
{
	SDG::ApplicationInfo info;
	info.title = "App";
	info.VSync = true;
	info.fontFile = "Resources/SDGFont.ttf";
	info.iconFile = "Resources/SDGIcons.ttf";

	SDG::Application* app = new SDG::Application(info);
	app->pushLayer<App::MainLayer>();
	return app;
}