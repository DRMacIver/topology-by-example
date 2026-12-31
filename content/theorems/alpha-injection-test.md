---
name: 'Detecting the five $\alpha$-properties along an injection'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.selects_iff
---
## Statement

Fix points $x\in X$ and $y\in Y$ and an injection $j:Y\to X$. Suppose
that for every $S\subseteq X$,
$$
S\longrightarrow x \quad\Longleftrightarrow\quad j^{-1}(S)\longrightarrow y,
$$
where convergence means that every neighbourhood of the indicated
point contains all but finitely many elements, allowing finite sets.
Then the local conditions [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md), [$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and [$\alpha_4$](../properties/alpha-4.md)
agree at $x$ and $y$.

## Proof

Given countably infinite sets converging to $y$, map them forward, use the
corresponding condition at $x$ and take the inverse image of the
answer. Injectivity preserves disjointness, sizes and all the required
intersections and differences.

Conversely, for countably infinite sets $S_n$ converging to $x$ put
$R=(\bigcup_n S_n)\setminus j(Y)$.
The set $R$ converges to $x$ since its inverse image is empty. If only
finitely many $S_n$ have infinite inverse image, take their union together
with $R$. This converges and contains all but finitely many points of each $S_n$.

Otherwise enumerate the indices with infinite inverse image without
repetition. Apply the condition at $y$ to those inverse images, which
are pairwise disjoint when the $S_n$ are. Send the resulting
set forward and adjoin $R$. Its inverse image is exactly the set chosen
at $y$, so it converges to $x$. For the enumerated indices the desired
property follows by injectivity and the inclusion of $R$. Each remaining $S_n$
has all but finitely many points in $R$. $\blacksquare$
