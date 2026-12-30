---
value: false
status: lean
lean: TopologyByExample.SplitRows.old_not_baire
---
If $T$ were Baire, then so would be $Y$. Indeed, pull a sequence of
dense open sets of $Y$ back along $p$. Their preimages are open and
[dense](results/closure.md), so their intersection is dense in $T$.
Its image is dense in $Y$ by continuity and surjectivity, and is
the intersection of the original sets. But $Y$ is
[not Baire](../oscillating-pairs/baire.md). $\blacksquare$
