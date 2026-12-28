---
name: Discrete layers and dense sets on layered square sheets
kind: transfer
operator: layered-square-sheet
clauses:
  - [result.sigma-closed-discrete]
  - [result.omega-resolvable]
status: lean
lean: TopologyByExample.Sheet.sigmaClosedDiscrete
lean_proof: >-
  ⟨TopologyByExample.Sheet.sigmaClosedDiscrete (X := X) (P := unitInterval × unitInterval),
  TopologyByExample.Sheet.omegaResolvable (X := X) (P := unitInterval × unitInterval) (b := true)⟩
---
## Statement

Every [layered square sheet](../operators/layered-square-sheet.md) is
[σ-closed-discrete](../properties/sigma-closed-discrete.md) and
[ω-resolvable](../properties/omega-resolvable.md).

## Proof

The points of level below $n$ form a member of the defining ideal.
Every subset of this member is closed, so the member itself is closed
and discrete. These sets cover the sheet as $n$ runs through $\mathbb N$.

Partition the natural numbers into countably many infinite sets and
group the levels accordingly. Every nonempty basic open set contains
a set $(\{x\}\times V)\setminus E$ with $V$ nonempty and open in the
square and $E$ in the ideal. For every sufficiently high level,
$\{x\}\times V$ has uncountably many points of that level and $E$
has only countably many. Thus every group of levels is dense.
$\blacksquare$
