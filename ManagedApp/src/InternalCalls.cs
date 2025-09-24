using System.Runtime.CompilerServices;

namespace Stulu
{
	static internal class InternalCalls
	{
		[MethodImpl(MethodImplOptions.InternalCall)]
		internal extern static void application_exit(int code = 0);
	}
}