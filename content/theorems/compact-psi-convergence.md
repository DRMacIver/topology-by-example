---
name: 'Convergence at infinity in a compactified Ψ-space'
kind: general
concerns:
  properties: [compact, t2, has-nontrivial-convergent-sequence]
status: lean
lean: TopologyByExample.Alpha.Psi.converges
---
## Statement

Let $\mathcal A$ be an almost disjoint family of infinite subsets of
$\mathbb N$. A set in the [one-point compactification](../operators/one-point-compactification.md)
of the [Ψ-space](../families/psi-spaces/index.md) of $\mathcal A$ converges
to $\infty$ if and only if its natural-number part meets each $a\in\mathcal A$
in a finite set. Here a set converges to a point if every
neighbourhood of the point contains all but finitely many of its members,
so finite sets are allowed.

## Proof

Each $a$ together with its tip is compact and closed, so convergence
implies the condition. Conversely every compact subset of the Ψ-space
is covered by finitely many of these compact sets and finitely many
isolated singletons, by taking a finite subcover of the cover by all
such sets. The proposed condition implies finite intersection with
each compact subset, which is convergence to $\infty$. $\blacksquare$
