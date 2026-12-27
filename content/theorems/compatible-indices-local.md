---
name: Compatible indices from compatible neighbourhoods
kind: general
concerns:
  properties: [perfectly-normal, paracompact]
status: lean
lean: TopologyByExample.HasCompatibleIndices.of_local
---
## Statement

Let $X$ be [perfectly normal](../properties/perfectly-normal.md) and
[paracompact](../properties/paracompact.md). If each point has a
neighbourhood [admitting compatible indices](weak-dimension-compatible-indices.md),
then $X$ admits compatible indices.

## Proof

Take a locally finite open cover $(W_\alpha)$ refining the given
neighbourhoods, and [shrink](normal-paracompact-implies-shrinking.md)
it to a closed cover $(F_\alpha)$. Each $F_\alpha$ admits compatible
indices by [closed inheritance](proper-compatible-indices.md).
By perfect normality choose open sets $U_{\alpha i}$ decreasing
with $i$ to $F_\alpha$, all contained in $W_\alpha$.

Given increasing open covers $(E_{ij})_j$, let $K_{\alpha i}$ be
the sets on which the corresponding compatible functions on
$F_\alpha$ equal one. Well-order the cover and put
$$
K_i=\bigcup_\alpha\left(
K_{\alpha i}\setminus\bigcup_{\beta<\alpha}U_{\beta i}
\right).
$$
Each union over $\alpha$ is locally finite, so $K_i$ is closed.

Fix $x$ and take the first $\alpha$ with $x\in F_\alpha$. Only this
member can contribute $x$ to any $K_i$, giving compatibility of all
indices at $x$. Only finitely many earlier $W_\beta$ contain $x$,
and their corresponding $U_{\beta i}$ eventually miss $x$. Therefore
the arbitrarily late occurrences of $x$ in $K_{\alpha i}$ give
arbitrarily late occurrences in $K_i$. The
[closed set test](compatible-indices-closed-sets.md) proves the claim.
$\blacksquare$
