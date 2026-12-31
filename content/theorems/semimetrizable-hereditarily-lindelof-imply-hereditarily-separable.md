---
name: 'Hereditarily Lindelöf semimetrizable spaces are hereditarily separable'
kind: implication
hypotheses: [semimetrizable, hereditarily-lindelof]
conclusion: hereditarily-separable
status: lean
lean: TopologyByExample.Develop.Semi.hereditarilySeparable
---
## Statement

Every [semimetrizable](../properties/semimetrizable.md)
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
space is [hereditarily separable](../properties/hereditarily-separable.md).

## Proof

Each subspace is Lindelöf, and it inherits symmetric neighbourhood
bases $B_n(x)$ by restriction. For each $n$, cover the subspace by
the interiors of $B_n(d)$ at countably many centres $d$. The union
of the sets of centres is countable and dense. Indeed, given $x$ in
a relatively open set $U$, choose $n$ with $B_n(x)\subseteq U$ and
a chosen centre $d$ with $x\in B_n(d)$. Symmetry gives $d\in U$. $\blacksquare$
