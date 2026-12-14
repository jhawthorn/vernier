# frozen_string_literal: true

require "mkmf"

$CXXFLAGS += " -fvisibility=hidden "
$CXXFLAGS += " -std=c++14 "
$CXXFLAGS += " -ggdb3 -O2 "

# Make VERNIER_ASSERT always check, even if Ruby wasn't built with RUBY_DEBUG.
# Set by our CI; gem installs get RUBY_ASSERT (compiled out) by default.
$defs << "-DVERNIER_ALWAYS_ASSERT" if ["1", "true"].include?(ENV["VERNIER_ALWAYS_ASSERT"])

have_header("ruby/thread.h")

have_func("pthread_setname_np")
have_func("pthread_condattr_setclock")

# Ways to get the OS thread id, in order of preference
have_header("pthread_np.h")
have_func("pthread_threadid_np", "pthread.h")          # macOS
have_func("pthread_getthreadid_np", "pthread_np.h")    # FreeBSD
have_func("getthrid", "unistd.h")                      # OpenBSD
have_func("gettid", "unistd.h")                        # glibc >= 2.30, musl

create_makefile("vernier/vernier")
