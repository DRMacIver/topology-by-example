---
name: Strong fan tightness in compactly coherent KC spaces
kind: implication
hypotheses: [k1-space, kc-space, countable-fan-tightness]
conclusion: countable-strong-fan-tightness
status: lean
lean: TopologyByExample.FanTightness.strong_of_compactlyCoherent
---
## Statement

Every [compactly coherent](../properties/k1-space.md)
[KC](../properties/kc-space.md) space with
[countable fan tightness](../properties/countable-fan-tightness.md) has
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

The [proof for compactly generated spaces](k2-countable-fan-tightness-strong.md)
uses compact generation at just one step. Given an open set $U$ and
closed sets $D_n$ such that
$$
E=(X\setminus U)\cup\bigcup_n D_n
$$
is not closed, we need a compact set $L\subseteq U$ meeting infinitely
many of the $D_n$. In the selection argument each $D_n$ is a finite
union of closures of singletons. The compactness argument then applies
to the inclusion of $L$ in $X$.

By compact coherence some compact $K$ has $K\cap E$ nonclosed in $K$.
Since $X$ is KC, $K\cap E$ cannot be compact. Choose a cover of $K\cap E$
by open sets in $X$ with no finite subcover. Finitely many of them cover
$K\setminus U$. Removing their union from $K$ leaves a compact set
$L\subseteq U$.

If $L$ met only finitely many $D_n$, then $L\cap E$ would be a finite
union of compact sets $L\cap D_n$. Finitely many more members of the
cover would suffice to cover $K\cap E$, a contradiction.
$\blacksquare$
