#pragma once
#include <Stulu/SDG/Panel.h>
#include <Stulu/SDG/Controls/PrimitivControls.h>

namespace App {
	class MainPanel : public SDG::Panel {
	public:
		MainPanel();
		virtual ~MainPanel();

		virtual void DrawImGui();
	};
}