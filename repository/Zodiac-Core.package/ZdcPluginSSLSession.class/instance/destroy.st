initialization
destroy
	"Destroys the platform handle in the VM plugin"

	"Forget a handle from an earlier run of the image, it can belong to another session by now"
	
	imageSession == Smalltalk session ifFalse: [ handle := nil ].
		
	handle ifNil: [ ^ self ].

	self primitiveSSLDestroy: handle.

	handle := nil.

	self finalizationRegistry remove: self ifAbsent: [ ]