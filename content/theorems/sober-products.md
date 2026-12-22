---
name: Products of sober spaces
kind: general
concerns: {properties: [sober]}
status: lean
lean: TopologyByExample.soberSpace_pi
---
## Statement

For any family of [sober spaces](../properties/sober.md) $(X_i)_{i\in I}$,
the product $X=\prod_{i\in I}X_i$ is sober.

## Proof

Let $F$ be a nonempty irreducible closed subset of $X$. For each $i$,
the closure of $\pi_i(F)$ is irreducible, since a cover by two closed sets
pulls back to a closed cover of $F$, one member of which must contain $F$.
Let $x_i$ be the unique generic point of this closure and put $x=(x_i)_{i\in I}$.

A basic neighbourhood of $x$ imposes finitely many open coordinate conditions.
Each condition alone meets $F$, since $x_i\in\overline{\pi_i(F)}$. By
irreducibility, two open sets meeting $F$ have intersection meeting $F$.
Induction therefore gives a point of $F$ satisfying all the conditions.
Hence $x\in F$.

Every $y\in F$ satisfies $y_i\in\overline{\{x_i\}}$ for all $i$, so every
basic neighbourhood of $y$ contains $x$. This proves $F=\overline{\{x\}}$.
Any generic point of $F$ projects to a generic point of each
$\overline{\pi_i(F)}$ by continuity, so it must equal $x$. $\blacksquare$
