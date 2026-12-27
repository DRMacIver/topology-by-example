---
name: A retraction with isolated points outside the section
kind: general
concerns: {properties: [functionally-countable, countable-extent]}
status: lean
lean: TopologyByExample.FunctionallyCountable.of_retract
---
## Statement

Let $i\colon X\to E$ and $p\colon E\to X$ be continuous with $p\circ i=\mathrm{id}_X$.
Suppose every point of $E\setminus i[X]$ is isolated and $E$ has
[countable extent](../properties/countable-extent.md). If $X$ is [functionally countable](../properties/functionally-countable.md),
then $E$ is functionally countable.

## Proof

Given continuous $f\colon E\to\mathbb R$, compare it with
$g=f\circ i\circ p$. They agree on $i[X]$, in particular at every
nonisolated point, so they [disagree at most countably often](countable-extent-disagreement.md).
The range of $g$ is countable because it is the range of $f\circ i$.
The exceptional points contribute at most countably many more values. $\blacksquare$
