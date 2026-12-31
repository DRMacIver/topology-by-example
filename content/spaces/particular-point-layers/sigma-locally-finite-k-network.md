---
value: true
status: lean
lean: TopologyByExample.ParticularPointLayers.sigmaLocallyFiniteKNetwork
---
For each $n$ put
$$
\mathcal N_n=\{T_n\}\cup\{\{y\}:y\in L_n\}.
$$
This family is locally finite. At $\infty$ the neighbourhood $T_{n+1}$
meets only $T_n$ in the family. A point $y\in L_m$ has the open
neighbourhood $\{y,c_m\}$, which meets at most two of the singletons
and possibly $T_n$.

Let $K$ be compact and $U$ open with $K\subseteq U$. Cover $K$ inside
$U$ by sets of the form $\{y,c_m\}$ for $y\in L_m$ and, if
$\infty\in K$, a tail contained in $U$. Take a finite subcover.
Splitting each of its sets $\{y,c_m\}$ into singletons gives a finite
cover of $K$ by members of $\bigcup_n\mathcal N_n$ contained in $U$.
$\blacksquare$

This also gives a
[σ-locally finite network](../../theorems/sigma-locally-finite-k-network-implies-sigma-locally-finite-network.md).
