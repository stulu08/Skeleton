#include "MainLayer.h"
#include "MainPanel.h"
#include "Bindings/CoreBindings.h"

namespace App {
	void MainLayer::onAttach() {
		const std::string monoLib = "./Data/mono/lib";
		const std::string monoConfig = "./Data/mono/etc";
#ifdef ST_DEBUG
		const bool debug = true;
#else
		const bool debug = false;
#endif
		m_assemblyManager = SDG::createScope<SMMR::AssemblyManager>(debug, monoLib, monoConfig);
		m_assembly = m_assemblyManager->LoadAssembly("./Data/Managed/Stulu.ScriptCore.dll");

		Bindings::LoadCoreBindings();

		SDG::Application::get().AddPanel<MainPanel>();

		SMMR::Mono::Class testClass = m_assembly->CreateClass("Stulu", "Test");
		auto method = testClass.GetMethodFromName("TestFunction", 0);
		m_assembly->InvokeMethod(method, NULL, NULL);
	}

	void MainLayer::onRender() {

	}

}
