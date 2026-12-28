---
name: '$G_\delta$ spaces with a σ-point-finite base are developable'
kind: implication
hypotheses: [gdelta-space, sigma-point-finite-base]
conclusion: developable
status: lean
lean: TopologyByExample.HasSigmaPointFiniteBase.developable
---
## Statement

Every [$G_\delta$ space](../properties/gdelta-space.md) with a
[σ-point-finite base](../properties/sigma-point-finite-base.md) is
[developable](../properties/developable.md).

## Proof

Write the base as a union of point-finite families $\mathcal B_n$.
Let $S_n(x)$ be the finite family of members of $\mathcal B_n$
containing $x$. Its intersection $V_n(x)$ is an open neighbourhood
of $x$, taken to be the whole space if the family is empty.
For $y\in V_n(x)$ we have $S_n(x)\subseteq S_n(y)$. Hence the set
of points with $|S_n(x)|<k$ is closed. Write it as
$\bigcap_m E_{nkm}$ with each $E_{nkm}$ open.

For each triple $n,k,m$ make an open cover by assigning to $y$ the set
$V_n(y)$ if $|S_n(y)|\ge k$ and $E_{nkm}$ otherwise. Given a basic
neighbourhood $U$ of $x$, take $n$ with $U\in S_n(x)$, put
$k=|S_n(x)|$ and choose $m$ with $x\notin E_{nkm}$. Any member of
this cover containing $x$ is then $V_n(y)$ for some $y$ with
$|S_n(y)|\ge k$. Since $S_n(y)\subseteq S_n(x)$, the two families
are equal. Thus the star of $x$ in this cover is $V_n(x)\subseteq U$.
$\blacksquare$
