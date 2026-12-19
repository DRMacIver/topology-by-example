---
name: Strong fan tightness in Pytkeev spaces
kind: implication
hypotheses: [pytkeev, countable-fan-tightness]
conclusion: countable-strong-fan-tightness
status: lean
lean: TopologyByExample.FanTightness.strong_of_pytkeev
---
## Statement

A space with the [Pytkeev property](../properties/pytkeev.md) and
[countable fan tightness](../properties/countable-fan-tightness.md)
has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

Suppose $x$ belongs to the closure of each set $A_n$. Choose finite
$B_n\subseteq A_n$ so that $x$ belongs to the closure of
$B=\bigcup_n B_n$. If $x$ belongs to some $B_n$, select $x$ there
and choose arbitrarily from the other sets $A_i$.

Otherwise take infinite subsets $C_m$ of $B$ such that every open
neighbourhood of $x$ contains some $C_m$. Recursively choose strictly
increasing indices $n_m$ and points $y_m\in C_m\cap B_{n_m}$. This is
possible because any finite initial segment of the $B_n$ has finite union.

Use $y_m$ for the choice from $A_{n_m}$ and fill in the remaining
choices arbitrarily. Every neighbourhood of $x$ contains some $C_m$
and hence the chosen point $y_m$. $\blacksquare$
