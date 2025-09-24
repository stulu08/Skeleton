# Stulu GUI Skeleton Project

This repository contains a **bare-bones C++/C# skeleton** to quickly start building GUI applications with **SMMR** (Stulu Managed Mono Runtime) and **SDG**, a custom GUI platform built on **OpenGL** and **ImGui**. It provides:

* Basic application and window management.
* Panel and layer system for modular GUI design.
* Integration with Mono/.NET for scripting.
* Extended ImGui controls (primitives, sliders, combos, vectors, fonts, etc.).
* Networking utilities and a lightweight custom STL subset.

---

## Features

* **Cross-language scripting:** Load and invoke .NET assemblies using SMMR.
* **Layered GUI system:** Create `Layers` and `Panels` for flexible UI composition.
* **Custom ImGui extensions:** Includes sliders, combos, vector controls, and primitive bindings.
* **Networking:** Cross-platform socket wrapper and HTTP parsing.
* **Minimal boilerplate:** Start your app by just creating layers and panels.

---

## Requirements

* **C++17 compatible compiler**
* **Premake5** (or CMake if modified)
* **OpenGL** and **ImGui** dependencies
* **SMMR** for Mono/.NET support

---

## Getting Started

### App Initialization

The application entry point is implemented in `App.cpp`:

```cpp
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
```

---

### Layer Example

Layers manage application logic, Mono integration, and rendering:

```cpp
namespace App {
    void MainLayer::onAttach() {
        const std::string monoLib = "./Data/mono/lib";
        const std::string monoConfig = "./Data/mono/etc";
        bool debug = 
        #ifdef ST_DEBUG
            true;
        #else
            false;
        #endif

        m_assemblyManager = SDG::createScope<SMMR::AssemblyManager>(debug, monoLib, monoConfig);
        m_assembly = m_assemblyManager->LoadAssembly("./Data/Managed/Stulu.ScriptCore.dll");

        Bindings::LoadCoreBindings();
        SDG::Application::get().AddPanel<MainPanel>();

        SMMR::Mono::Class testClass = m_assembly->CreateClass("Stulu", "Test");
        auto method = testClass.GetMethodFromName("TestFunction", 0);
        m_assembly->InvokeMethod(method, nullptr, nullptr);
    }

    void MainLayer::onRender() { }
}
```

---

### Panel Example

Panels represent windows inside the application:

```cpp
namespace App {
    MainPanel::MainPanel() : Panel("Main Panel") {
        auto SSAData = Net::SSA::Startup();
    }

    MainPanel::~MainPanel() {
        Net::SSA::Cleanup();
    }

    void MainPanel::DrawImGui() {
        static float test = 1.0f;
        SDG::Controls::Slider::Float("Test", test);

        if (SDG::Controls::AlignedButton("Request")) {
            Net::Socket Socket;
            int Status = Socket.Connect("google.com", "80");
            if (Status != 0) { /* handle error */ return; }
            Socket.Send("GET / HTTP/1.1\r\n\r\n");
            auto Response = Socket.Receive();
            printf("Received: %s", Response.c_str());
            Socket.Close();
        }
    }
}
```

---

### SDG Panels & Controls

* `Panel` class: wraps ImGui windows.
* Extended controls support:

  * **Primitives**: float, int, bool, sliders.
  * **Combos**: enums, resolution pickers.
  * **glm** support and custom font handling.
  * ImGui lifecycle hooks (`PreWindow`, `PostWindow`).

Example of a slider control:

```cpp
float value = 0.5f;
SDG::Controls::Slider::Float("My Slider", value, 0.0f, 1.0f);
```

---

### Networking

* Cross-platform socket wrapper for Linux/Windows.
* Simple HTTP requests built on `Socket` and `SSA`.

---

### st\_stl

Includes a custom implementation of parts of the **STL** for learning purposes:

* Containers and algorithms subset.
* Utilities like string splitting.
* Networking and HTTP parsing.

---

## Project Structure

* **App.cpp** – Entry point, application initialization.
* **Layers** – Core logic and Mono integration.
* **Panels** – ImGui windows.
* **Controls** – Extended UI controls.
* **Bindings** – C++ ↔ C# managed code bindings.

---

## License

Apache 2.0 License — see [LICENSE](LICENSE) for details.