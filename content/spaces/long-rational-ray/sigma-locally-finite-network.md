---
value: false
status: lean
lean: TopologyByExample.LongRationalRay.not_sigmaLocallyFiniteNetwork
---
Define $e : \omega_1 \to L$ by $e(\alpha) = (\alpha, 0)$. For any $p = (\alpha, q) \in L$, the preimage of $\{z \in L : p < z\}$ is $\{\beta \in \omega_1 : \alpha < \beta\}$, and the preimage of $\{z \in L : z < p\}$ is $[0, \alpha)$ if $q = 0$ and $[0, \alpha]$ if $q > 0$, all of which are open in $\omega_1$. Conversely, the subbasic open rays $\{\beta : \beta < \alpha\}$ and $\{\beta : \alpha < \beta\}$ of $\omega_1$ are the preimages of $\{z : z < (\alpha, 0)\}$ and $\{z : (\alpha, 0) < z\}$, so $e$ is a topological embedding.

If $L$ had a $\sigma$-locally finite network, its preimages under $e$ would form a $\sigma$-locally finite network on $\omega_1$. Since $\omega_1$ is countably compact, every locally finite family in $\omega_1$ has only finitely many nonempty members, yielding a countable network and hence a countable dense subset of $\omega_1$, contradicting that $\omega_1$ is not separable. $\blacksquare$
