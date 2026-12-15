/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.FiniteT0FastFixedAbelian
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08

/-!
# A rigid space whose fundamental group has torsion (TBE-OP-10899)

The finite T₀ catalogue realises the profile `18359488` by a rigid finite order (a decorated
finite model whose fundamental group is infinite abelian with torsion), see
`TopologyByExample.FinitePoset.FixedAbelian.nonzero`. Bit `6` of the profile (rigidity) is set and
bit `26` (torsion-free fundamental group) is not, which settles TBE-OP-10899.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10899

open TopologyByExample.FinitePoset

/-- TBE-OP-10899 holds: a rigid finite T₀ space whose fundamental group has torsion. -/
theorem curated100Frontier10899 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10899 := by
  obtain ⟨X, t, -, -, h⟩ := FixedAbelian.nonzero
  exact ⟨X, t, (h 6).2 (by decide), fun hX => absurd ((h 26).1 hX) (by decide)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10899
