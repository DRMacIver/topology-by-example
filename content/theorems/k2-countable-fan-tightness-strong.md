---
name: Strong fan tightness in compactly generated spaces
kind: implication
hypotheses: [k2-space, countable-fan-tightness]
conclusion: countable-strong-fan-tightness
status: lean
lean: TopologyByExample.FanTightness.strong_of_compactlyGenerated
---
## Statement

A [compactly generated](../properties/k2-space.md) space with
[countable fan tightness](../properties/countable-fan-tightness.md)
has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

Suppose $x$ belongs to the closure of each $A_n$. Choose finite
$B_n\subseteq A_n$ with $x\in\overline B$, where $B=\bigcup_n B_n$.
If $x\in\overline{\{y\}}$ for some $y\in B_i$, select $y$ from $A_i$
and choose arbitrarily from the other sets.

Otherwise, countable fan tightness gives
[countable tightness](countable-fan-tightness-implies-countable-tightness.md).
The [compact Hausdorff test argument](k2-closure-pytkeev-families.md)
gives infinite subsets $C_m$ of $B$ such that every neighbourhood of
$x$ contains some $C_m$. For each $m$ in turn choose a fresh index
$n$ with $B_n\cap C_m\ne\varnothing$ and select a point of this
intersection from $A_n$. This is possible since finitely many $B_n$
cannot cover $C_m$. Fill the remaining choices arbitrarily.
Every neighbourhood of $x$ meets the selected set. $\blacksquare$
