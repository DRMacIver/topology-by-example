---
value: true
status: lean
lean: TopologyByExample.GraphProducts.Sphere.homology
---
Write $G$ for the figure-eight and take integral coefficients throughout. For $k\ge 0$ let $K^k_n$ be the kernel of the map $H_n(G\times S^k)\to H_n(G)$ induced by the projection. The inclusion of $G$ at a point of $S^k$ splits this map, so
$$H_n(G\times S^k)\cong H_n(G)\oplus K^k_n.$$
We show that $K^k_n\cong H_{n-k}(G)$, where a group in negative degree means zero. For $k=2$ this gives $H_n(G\times S^2)\cong H_n(G)\oplus H_{n-2}(G)$, a direct sum of two [torsion-free groups](../figure-eight/torsion-free-homology.md).

*The case $k=0$.* The space $G\times S^0$ is two disjoint copies of $G$, and $K^0_n$ is the kernel of the sum map $H_n(G)\oplus H_n(G)\to H_n(G)$, which is isomorphic to $H_n(G)$.

*From $k-1$ to $k$.* Cover $S^k$ by the complements of two antipodal points. In the product the two pieces deformation retract onto copies of $G$, and their intersection onto $G\times S^{k-1}$, compatibly with the projections to $G$. In the Mayer–Vietoris sequence
$$\cdots\to H_n(G\times S^{k-1})\xrightarrow{\ \alpha_n\ }H_n(G)\oplus H_n(G)\to H_n(G\times S^k)\to H_{n-1}(G\times S^{k-1})\xrightarrow{\ \alpha_{n-1}\ }\cdots$$
each component of $\alpha_n$ is, up to sign, the map induced by the projection to $G$. On $H_n(G)\oplus K^{k-1}_n$ it is therefore $(x,\kappa)\mapsto(x,\pm x)$, with kernel $K^{k-1}_n$ and cokernel isomorphic to $H_n(G)$. Exactness gives a short exact sequence
$$0\to\operatorname{coker}\alpha_n\to H_n(G\times S^k)\to K^{k-1}_{n-1}\to 0.$$
The image of $\operatorname{coker}\alpha_n$ maps isomorphically onto $H_n(G)$ under the projection, so it is a complement of $K^k_n$, and $K^k_n$ maps isomorphically onto $K^{k-1}_{n-1}$. By induction $K^k_n\cong K^0_{n-k}\cong H_{n-k}(G)$. $\blacksquare$
