---
name: A neighbourhood extension suffices for homotopy extension
kind: general
concerns: {properties: [normal, compact]}
status: lean
lean: TopologyByExample.NormalHomotopy.of_neighbourhood
---
## Statement

Let $A$ be closed in a [normal](../properties/normal.md) space $X$.
Put $I=[0,1]$ and $H=(A\times I)\cup(X\times\{0\})$.
If a continuous map $f:H\to Y$ extends continuously to an open
neighbourhood of $H$ in $X\times I$, it extends continuously to
$X\times I$.

## Proof

Let $g:U\to Y$ be the given extension. The projection of
$(X\times I)\setminus U$ onto $X$ is closed by
[compactness](../properties/compact.md) of $I$ and misses $A$.
Choose a continuous $\lambda:X\to I$ equal to zero on the
projection and one on $A$. Then $(x,\lambda(x)t)$ belongs to
$U$ for every $(x,t)$, since either the entire fibre lies in $U$
or the new time is zero. The map
$(x,t)\mapsto g(x,\lambda(x)t)$ agrees with $f$ on $H$.
$\blacksquare$
