tests
testDestroyAfterImageRestart
	"A session from an earlier run of the image has the handle of a session of this run"

	| old new |
	new := ZdcPluginSSLSession new.
	old := ZdcPluginSSLSession new.
	old destroy.
	old instVarNamed: 'handle' put: (new instVarNamed: 'handle').
	old instVarNamed: 'imageSession' put: nil.
	old destroy.
	"This fails when the handle was destroyed"
	new logging: false.
	new destroy