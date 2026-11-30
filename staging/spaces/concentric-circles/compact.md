---
value: true
status: lean
lean: TopologyByExample.ConcentricCircles.compactSpace
---
## Proof

We show that every ultrafilter $\mathcal{F}$ on $X$ converges. If $\mathcal{F}$ contains a
singleton it is the principal ultrafilter of a point, and converges to it. Otherwise
$X \setminus \{q\} \in \mathcal{F}$ for every point $q$. Let $\pi : X \to C_1$ send both $y$ and
$\rho(y)$ to $y$. The image of $\mathcal{F}$ under $\pi$ is an ultrafilter on the compact space
$C_1$, so it converges to some $y \in C_1$. By the
[description of the neighbourhoods](results/neighbourhoods.md), every neighbourhood of $y$ in $X$
contains $\pi^{-1}(W) \setminus \{\rho(y)\}$ for a neighbourhood $W$ of $y$ in $C_1$; this set lies
in $\mathcal{F}$, since $\pi^{-1}(W)$ and $X \setminus \{\rho(y)\}$ do. So $\mathcal{F}$ converges to
$y$. $\blacksquare$
