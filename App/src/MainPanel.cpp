#include "MainPanel.h"
#include <stulu/Networking.h>

namespace Net = Stulu::Networking;

namespace App {

	MainPanel::MainPanel()
	: Panel("Main Panel") {
		auto SSAData = Net::SSA::Startup();
	}

	MainPanel::~MainPanel() {
		Net::SSA::Cleanup();
	}

	void MainPanel::DrawImGui() {
		static float test = 1.0f;
		SDG::Controls::Slider::Float("TEst", test);
	
		if (SDG::Controls::AlignedButton("Request")) {
			Net::Socket Socket;

			int Status = Socket.Connect("google.com", "80");
			if (Status != 0) {
				printf("Failed connecting: %d", Net::SSA::GetLastError());
				Net::SSA::Cleanup();
				return;
			}
			int bytesSent = Socket.Send("GET / HTTP/1.1\r\n\r\n");
			if (bytesSent == 0) {
				printf("Failed sending: %d", Net::SSA::GetLastError());
				Net::SSA::Cleanup();
				return;
			}

			Stulu::string Response = Socket.Receive();
			printf("Received answer (%d bytes):\n%s", (int)Response.size(), Response.c_str());

			Status = Socket.Close();
		}
	}
}
