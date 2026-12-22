#pragma once

#if defined(MIMPORT_ROOTHIDE)
#include <roothide/roothide.h>
#define MIMPORT_JBROOT_C(path) jbroot(path)
#define MIMPORT_JBROOT_NS(path) \
	[NSString stringWithUTF8String:jbroot([(path) fileSystemRepresentation])]
#else
#include <rootless.h>
#define MIMPORT_JBROOT_C(path) ROOT_PATH(path)
#define MIMPORT_JBROOT_NS(path) ROOT_PATH_NS(path)
#endif

// ROOT_PATH() expands to a GNU statement expression, which is invalid at file
// scope in Objective-C++. Resolve the paths lazily at runtime instead of
// initializing globals with these expressions.
static inline const char *MImportRunningFlagPath(void)
{
	return MIMPORT_JBROOT_C("/var/mobile/Media/mimport_running");
}

static inline const char *MImportRunningUploaderFlagPath(void)
{
	return MIMPORT_JBROOT_C("/var/mobile/Media/mimport_running_uploader");
}
