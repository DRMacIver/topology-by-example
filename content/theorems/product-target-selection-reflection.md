---
name: Cover selection passes from a product to its factors
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.menger, arg1.menger]
  - [~result.menger, arg2.menger]
  - [~result.rothberger, arg1.rothberger]
  - [~result.rothberger, arg2.rothberger]
  - [~result.2-markov-menger, arg1.2-markov-menger]
  - [~result.2-markov-menger, arg2.2-markov-menger]
  - [~result.omega-menger, arg1.omega-menger]
  - [~result.omega-menger, arg2.omega-menger]
  - [~result.omega-rothberger, arg1.omega-rothberger]
  - [~result.omega-rothberger, arg2.omega-rothberger]
  - [~result.omega-lindelof, arg1.omega-lindelof]
  - [~result.omega-lindelof, arg2.omega-lindelof]
  - [~result.k-menger, arg1.k-menger]
  - [~result.k-menger, arg2.k-menger]
  - [~result.k-rothberger, arg1.k-rothberger]
  - [~result.k-rothberger, arg2.k-rothberger]
  - [~result.k-lindelof, arg1.k-lindelof]
  - [~result.k-lindelof, arg2.k-lindelof]
status: lean
lean: TopologyByExample.CoverGames.TargetTransfers.prod_factors
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.prod_factors h).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.prod_factors h).2,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.prod_factors h).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.prod_factors h).2,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.prod_factors h).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.prod_factors h).2,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.prod_factors h).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.prod_factors h).2,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.prod_factors h).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.prod_factors h).2,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.prod_subcovers h).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.prod_subcovers h).2,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.prod_factors h).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.prod_factors h).2,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.prod_factors h).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.prod_factors h).2,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.prod_subcovers h).1,
  fun h ↦ (TopologyByExample.CoverGames.TargetTransfers.prod_subcovers h).2⟩
---
## Statement

Let both factors be nonempty.
Each of the following properties passes from the
[product](../operators/product.md) $X\times Y$ to both factors.

[Menger](../properties/menger.md),
[Rothberger](../properties/rothberger.md),
[2-Markov Menger](../properties/2-markov-menger.md),
[$\omega$-Menger](../properties/omega-menger.md),
[$\omega$-Rothberger](../properties/omega-rothberger.md),
[$\omega$-Lindelöf](../properties/omega-lindelof.md),
[$k$-Menger](../properties/k-menger.md),
[$k$-Rothberger](../properties/k-rothberger.md) and
[$k$-Lindelöf](../properties/k-lindelof.md).

## Proof

Pull each offer on $X$ back by the projection. This preserves
properness by surjectivity. The projection sends every target to a target
of the same kind, and all targets occur by taking the corresponding
subsets of a slice at a fixed point of $Y$. Thus each selected family
gives the required family on $X$ by projection, without any extra
observations or increase in cardinality. Exchanging the roles of $X$
and $Y$ gives the same for $Y$. $\blacksquare$
