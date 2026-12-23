---
value: false
status: lean
lean: TopologyByExample.CHBouquet.Ordinal.not_frechetUrysohnSpace
lean_proof: TopologyByExample.CHBouquet.Ordinal.not_frechetUrysohnSpace required_pos_ch
---
## Proof

Let $A$ be the union of the sets $M_n\setminus P$ over the finite ordinals $n\in D=\omega_1$. The space $M$ is [connected](../complete-metric-biconnected-space/biconnected.md) and Hausdorff with more than one point, so $p$ is not isolated in $M$. As $P\setminus\{p\}$ is closed in $M$, every neighbourhood of $p$ contains a point of $M\setminus P$. So $p$ lies in the closure of $M\setminus P$, and each $n<\omega$ lies in the closure of $A$. The finite ordinals converge to $\omega$ in $D$, so $\omega$ lies in the closure of $A$ as well.

Suppose that a sequence $(x_j)$ in $A$ converges to $\omega$. For $n<\omega$ the copy $M_n$ is closed in the bouquet: its inverse image in $Z$ is $\{n\}\cup(P\setminus\{p\})$, and its inverse image in $M_d$ with $d\ne n$ is $P\setminus\{p\}$. Since $\omega\notin M_n$, only finitely many $x_j$ lie in $M_n$. So the set $S=\{x_j:j\in\mathbb N\}$ has finite inverse image in every copy $M_d$, and empty inverse image in $Z$. Hence $S$ is closed, but it does not contain $\omega$, a contradiction. $\blacksquare$
