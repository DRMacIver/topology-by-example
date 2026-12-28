---
value: false
status: lean
lean: TopologyByExample.OmegaOne.not_deltaSetSpace
---
A subset of $\omega_1$ is *stationary* if it meets every closed
unbounded set, or *club*. We first construct pairwise disjoint
stationary sets $T_0,T_1,\ldots$.

For each $\xi<\omega_1$ fix an injection $e_\xi:\xi\to\mathbb N$,
using [countability of initial segments](results/initial-segments-countable.md).
For any $\alpha<\omega_1$, the sets
$$
S_{\alpha,n}=\{\xi>\alpha:e_\xi(\alpha)=n\}
$$
cover the tail above $\alpha$. At least one is stationary, since
otherwise the [intersection of countably many clubs](sigma-discrete.md)
would miss this tail. Some fixed $n$ therefore works for infinitely
many distinct $\alpha$. The corresponding stationary sets are disjoint
by injectivity, so choose a sequence $(T_k)$ of them.

Give each point of $T_k$ value $k+1$ and all other points value $0$.
By the [$\Delta$ majorant criterion](../../theorems/delta-set-space-majorants.md),
a $\Delta$-space would admit a majorant $g$ with closed sublevel sets.
The set $\{x:g(x)\le k\}$ misses $T_k$, so it must be bounded and hence
countable. These sets cannot cover $\omega_1$. $\blacksquare$
