---
name: "Generic points from a locally finite base"
kind: implication
hypotheses: [locally-finite-base]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.HasLocallyFiniteBase.quasiSober
---
## Statement

Every space with a [locally finite base](../properties/locally-finite-base.md)
is [quasi-sober](../properties/quasi-sober.md).

## Proof

Let $F$ be a nonempty irreducible closed set. Choose an open
neighbourhood $V$ of a point of $F$ meeting only finitely many
basic open sets. Any basic open set meeting $F$ meets $V$ by
irreducibility. Thus only finitely many basic open sets meet $F$.
Again by irreducibility they have a common point $p$ in $F$.
Every neighbourhood of every point of $F$ contains $p$,
so $F=\overline{\{p\}}$. $\blacksquare$
