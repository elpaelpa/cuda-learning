#include <iostream>

//Vector Add Kernel Function
__global__ void vectorAdd(int *a, int *b, int *c){
    int i = threadIdx.x;
    c[i] = a[i] + b[i];
}

int main(void){
    int a[] = {1,2,3};
    int b[] = {4,5,6};
    int c[sizeof(a) / sizeof(int)] = {0};

    //Pointers to global memory
    int* cudaA = 0;
    int* cudaB = 0;
    int* cudaC = 0;

    //Allocate Memory on device
    cudaMalloc(&cudaA,sizeof(a));
    cudaMalloc(&cudaB,sizeof(b));
    cudaMalloc(&cudaC,sizeof(c));

    //Copy vec

    cudaMemcpy(cudaA,a,sizeof(a),cudaMemcpyHostToDevice);
    cudaMemcpy(cudaB,b,sizeof(b),cudaMemcpyHostToDevice);

    vectorAdd<<<1,sizeof(a)/sizeof(int)>>>(cudaA,cudaB,cudaC);

    //copy the result from device to host
    cudaMemcpy(c,cudaC,sizeof(c),cudaMemcpyDeviceToHost);

    //Free memory on device
    cudaFree(cudaA);
    cudaFree(cudaB);
    cudaFree(cudaC);


    for(unsigned int i = 0; i < sizeof(c)/sizeof(int); i++){
        std::cout<< c[i] << " ";
    }

}