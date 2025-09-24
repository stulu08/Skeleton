#pragma once
#include "Stulu/SDG/Application.h"
#include "Stulu/SMMR/AssemblyManager.h"

namespace App {
	class MainLayer : public SDG::Layer {
	public:
		virtual void onAttach() override;
		virtual void onRender() override;

	private:
		SDG::Scope<SMMR::AssemblyManager> m_assemblyManager;
		SMMR::ScriptAssembly* m_assembly;
	};
}