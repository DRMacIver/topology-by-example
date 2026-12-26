---
name: Groupable ω-subcovers in δ-spaces
kind: implication
hypotheses: [delta-space]
conclusion: omega-choose-groupable
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.omegaChooseGroupable
---
## Statement

Every space with the [Gerlits–Nagy δ property](../properties/delta-space.md)
has the [groupable ω-subcover property](../properties/omega-choose-groupable.md).

## Proof

An open $\omega$-cover admits a [sequence of infinite subfamilies](delta-pytkeev-refinement.md)
$\mathcal V_i$ such that every finite set is contained in $\bigcap\mathcal V_i$
for some $i$. Form block $n$ by taking one member of each $\mathcal V_i$
with $i\le n$, avoiding all earlier blocks. At each stage the forbidden family is
finite, so the construction works. A finite set contained in $\bigcap\mathcal V_i$
lies in a member of every block from $i$ on. $\blacksquare$
