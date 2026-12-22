---
value: true
status: lean
lean: TopologyByExample.KhalimskyFan.coherent
---
Every compact set missing $\infty$ is finite, since the finite least neighbourhoods of its points form an open cover. Thus two compact sets $K,L$ have finite intersection if either misses $\infty$.

If both contain $\infty$, take an open cover of $K\cap L$ and choose a member $U$ containing $\infty$. The closed subset $K\setminus U$ of $K$ is compact and misses $\infty$, so it is finite. Finitely many further members suffice to cover the remaining points of $K\cap L$. This proves compactness of the intersection even without saturation. $\blacksquare$
