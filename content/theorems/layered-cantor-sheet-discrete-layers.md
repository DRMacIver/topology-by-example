---
name: Discrete layers and dense sets on layered Cantor sheets
kind: transfer
operator: layered-cantor-sheet
clauses:
  - [result.sigma-closed-discrete]
  - [result.omega-resolvable]
status: lean
lean: TopologyByExample.Sheet.sigmaClosedDiscrete
lean_proof: >-
  ⟨TopologyByExample.Sheet.sigmaClosedDiscrete (X := X) (P := ℕ → Bool),
  TopologyByExample.Sheet.omegaResolvable (X := X) (P := ℕ → Bool) (b := true)⟩
---
## Statement

Every [layered Cantor sheet](../operators/layered-cantor-sheet.md) is
[σ-closed-discrete](../properties/sigma-closed-discrete.md) and
[ω-resolvable](../properties/omega-resolvable.md).

## Proof

For each $n$ the points of level below $n$ form a closed discrete
subspace, since every subset of it belongs to the defining ideal and
is therefore closed. These subspaces cover the sheet.

Colour the levels with natural numbers so each colour occurs
arbitrarily high. A nonempty basic open set contains a vertical
section $\{x\}\times V$ with a member of the ideal removed, where
$V$ is nonempty and open in Cantor space. Every level meets $V$
uncountably, and on every sufficiently high level the deletion
removes only countably many points. Thus each colour class is dense.
$\blacksquare$
