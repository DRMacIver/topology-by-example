---
name: The integer subgroup lies in one quasicomponent
order: 2
status: lean
lean: TopologyByExample.WeightedIntegerGroup.integer_agree
---
## Statement

Every clopen set containing one point $(n,0)$ of the
[group of integer vectors with real weights](../index.md) contains
all such points.

## Proof

Let $U$ be clopen with $(n,0)\in U$. A basic neighbourhood of
$(n,0)$ inside $U$ tests only finitely many coefficients. Thus all
but finitely many of the [lifts $p(n,i)$](heights.md) belong to $U$.
The [clopen set of heights](heights.md) $L(U)$ contains $n$ and so is
all of $\mathbb R$ by connectedness. If some $(m,0)$ lay outside $U$,
all but finitely many lifts $p(m,i)$ would lie outside $U$, contradicting
$m\in L(U)$. $\blacksquare$
