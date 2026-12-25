default:
	g++ ctypes_quadriflow.cpp -L/opt/github.com/quadriflow/build -l:libquadriflow.a -I /opt/github.com/quadriflow/src -I /opt/github.com/eigen/build/include/include/eigen3 -o ctypes_quadriflow.so -fPIC -shared

executable:
	g++ ctypes_quadriflow.cpp -L/opt/github.com/quadriflow/build -l:libquadriflow.a -I /opt/github.com/quadriflow/src -I /opt/github.com/eigen/build/include/include/eigen3 -o ctypes_quadriflow

# macOS. Set these to your copies of quadriflow (built with cmake in its build folder) and Eigen.
QUADRIFLOW ?= ../quadriflow
EIGEN ?= ../eigen
BOOST ?= $(shell brew --prefix)/include

mac:
	c++ ctypes_QuadriFlow.cpp $(QUADRIFLOW)/build/libquadriflow.a $(QUADRIFLOW)/build/3rd/lemon-1.3.1/lemon/libemon.a -I $(QUADRIFLOW)/src -I $(QUADRIFLOW)/3rd/lemon-1.3.1 -I $(QUADRIFLOW)/build/3rd/lemon-1.3.1 -I $(EIGEN) -I $(BOOST) -o package/src/pyQuadriFlow/clib/ctypes_QuadriFlow.dylib -std=c++14 -O2 -dynamiclib -install_name @rpath/ctypes_QuadriFlow.dylib -mmacosx-version-min=12.0
