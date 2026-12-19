---
name: "Finite generation of abelian fundamental groups in spaces with unique sequential limits and countable dispersion"
kind: implication
hypotheses: [unique-sequential-limits, has-countable-dispersion-set, abelian-fundamental-group]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CurveRank.dispersion_fg_of_abelian
---
## Statement

Let $X$ be a space with [unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ has [abelian fundamental group](../properties/abelian-fundamental-group.md),
it has [finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md).

## Proof

At each point the fundamental group is trivial or, by the
[criterion for infinite cyclicity](curve-one-circle-cyclic.md), infinite
cyclic. Each case gives a finite generating set. $\blacksquare$
