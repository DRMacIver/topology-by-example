---
name: Lindelöf degree
status: lean
lean: TopologyByExample.KojmanShelah.lindelofDegree_eq
---
## Statement

The Lindelöf degree of $X$ is $\aleph_{\omega+1}$.

## Proof

The boxes $(0,x]$ for $x\in X$ cover $X$. Every point of $(0,x]$
has rank at most the rank of $x$. A subcover must therefore have
cofinally many upper ranks in $\lambda$ by the
[cardinality argument](cardinality.md). Regularity gives the lower
bound. The upper bound follows by choosing one cover member per point. $\blacksquare$
