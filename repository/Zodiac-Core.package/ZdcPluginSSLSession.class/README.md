I am ZdcPluginSSLSession, an object managing the secure communication between two parties.

I am a ZdcAbstractSSLSession.

I am a wrapper for the SqueakSSL plugin.

I am probably too primitive to be used directly, see ZnSecureSocketStream for a higher level client.

I know in which run of the image I was created.

My handle is only valid during that run. 
After a saved image starts again, a new session can get the same handle. 
If I then destroyed my old handle, during finalization for example, I would break the connection of the new session.

Ackowledgement: based on the original SqueakSSL code.