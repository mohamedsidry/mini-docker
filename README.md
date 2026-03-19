# Mini-Docker

create debian image filesystem create new namespace for container mount proc sys and dev , by this i am creating a container  that has its filesystem tree and mount and use the same host kernel .



## How to use :


``` mini-docker.sh  build```
> build filesystem by downloading and building container filesystem .

``` mini-docker.sh  run```
> run container .


``` mini-docker.sh clean ```
> unmount mouned filesystem .


``` mini-docker.sh destroy ```

> remove the rootfs and it content  .