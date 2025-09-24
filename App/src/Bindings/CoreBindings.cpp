#include "CoreBindings.h"

namespace Bindings {
	void LoadCoreBindings() {
		GetManager().RegisterFunction("Stulu.InternalCalls::application_exit(int)", std::exit);
	}
}