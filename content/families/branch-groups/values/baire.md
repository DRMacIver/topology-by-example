---
property: baire
value: false
status: lean
lean: TopologyByExample.ThinBranch.not_baire
---
For $n\in\mathbb N$ the points containing at least $n$ length-one
nodes form an open set. It is dense since any countable test leaves
uncountably many such nodes available, and one can
[add finitely many fresh ones](../results/supports.md). The
intersection of these open sets is empty since every support is
finite on the first level. The empty support belongs to $G$, so
this intersection is not dense. $\blacksquare$
