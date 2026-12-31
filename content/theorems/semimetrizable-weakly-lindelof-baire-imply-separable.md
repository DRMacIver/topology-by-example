---
name: 'Weakly Lindelöf semimetrizable Baire spaces are separable'
kind: implication
hypotheses: [semimetrizable, weakly-lindelof, baire]
conclusion: separable
status: lean
lean: TopologyByExample.Develop.Semi.separable_of_baire
---
## Statement

A [semimetrizable](../properties/semimetrizable.md)
[weakly Lindelöf](../properties/weakly-lindelof.md)
[Baire](../properties/baire.md) space $X$ is
[separable](../properties/separable.md).

## Proof

Choose symmetric neighbourhood bases $B_n(x)$. For each $n$ the
interiors of $B_n(x)$ cover $X$. Choose countably many centres $D_n$
so that $G_n=\bigcup_{d\in D_n}\operatorname{int}B_n(d)$ is dense.

By the Baire property every nonempty open set $U$ contains a point
$x$ of $\bigcap_n G_n$. Choose $n$ with $B_n(x)\subseteq U$ and
$d\in D_n$ with $x\in B_n(d)$. Then $d\in B_n(x)$ by symmetry.
Thus $\bigcup_n D_n$ is a countable dense set. $\blacksquare$
