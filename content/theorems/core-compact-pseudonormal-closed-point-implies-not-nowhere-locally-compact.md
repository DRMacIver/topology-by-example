---
name: Closed points in pseudonormal core-compact spaces have compact neighbourhoods
kind: implication
hypotheses: [pseudonormal, core-compact, has-closed-point]
conclusion: ~nowhere-locally-compact
status: lean
lean: TopologyByExample.CoreCompactSpace.not_nowhereLocallyCompact_of_hasClosedPoint
---
## Statement

A [pseudonormal](../properties/pseudonormal.md) [core-compact](../properties/core-compact.md)
space with a [closed point](../properties/has-closed-point.md) cannot be
[nowhere locally compact](../properties/nowhere-locally-compact.md).
In fact, every open neighbourhood of a closed point contains the compact
closure of a smaller open neighbourhood.

## Proof

Let $y$ be a closed point and $U$ an open neighbourhood of $y$. Choose
an open $V$ with $y\in V\ll U$. By pseudonormality, $\{y\}$ and $X\setminus V$
have disjoint open neighbourhoods. The first of these, say $W$, satisfies
$\overline W\subseteq V$.

To any cover of $\overline W$ by ambient open sets adjoin $U\setminus\overline W$.
This covers $U$, so finitely many sets cover $V$. Discarding the added set
leaves a finite cover of $\overline W$. Thus $\overline W$ is compact and
has nonempty interior. $\blacksquare$
