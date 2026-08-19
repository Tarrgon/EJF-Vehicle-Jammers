#ifdef DEBUG_ENABLED_FULL
allowFunctionsRecompile = 1;
allowFunctionsLog = 1;
#endif

class CfgFunctions {
	class EJFVJ {
		class Common {
			file = QPATHTOFOLDER(functions\common);

			class createSettings {};
			class initCommonEventHandlers {};

			class settings {
				preInit = 1;
			};
		}

		class Client {
			file = QPATHTOFOLDER(functions\client);

			class initClient {};
		}

		class Server {
			file = QPATHTOFOLDER(functions\server);

			class addJammer {};
			class initServerEventHandlers {};

			class initServer {
				preInit = 1;
			};
			
			class startInit {
				postInit = 1;
			};
		}
	};
};