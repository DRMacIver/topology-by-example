---
name: Continuous images preserve the Gerlits–Nagy γ property
kind: general
concerns: {properties: [gamma-space]}
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.of_surjective
---
## Statement

Every continuous image of a [Gerlits–Nagy γ-space](../properties/gamma-space.md)
is a γ-space.

## Proof

Let $f:X\to Y$ be a continuous surjection and $\mathcal U$ an open
$\omega$-cover of $Y$. The inverse images form an open $\omega$-cover
of $X$, since $f$ takes finite sets to finite sets and is onto.
Choose a $\gamma$-subcover. Its members correspond to distinct members
of $\mathcal U$. Each $y\in Y$ lies in all but finitely many of these
sets, as can be seen by choosing any $x$ over $y$. $\blacksquare$
