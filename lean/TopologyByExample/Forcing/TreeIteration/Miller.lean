/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeIteration.Basic
public import TopologyByExample.Forcing.Miller.Narrow
public import TopologyByExample.Forcing.Miller.Proper

/-!
# The Miller fusion orders as a uniform iteration

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- Uniform fusion, narrowing and definability for the Miller iteration. -/
@[instance_reducible] def millerTreeIteration : TreeIteration.{u} where
  spec := millerIterSpec
  proper := millerIterSpec_allProper
  poset := millerPoset
  eval := fun M {_} hξ {_} hG ↦ millerIterStageQ_eval M hξ hG
  leAt := MillerLeAt
  le h := h.1
  refl h := MillerLeAt.refl (mem_millerP.mp h)
  test ρ := ρ 0 ⊆ ρ 1 ∧ MillerKeepOn (ρ 2) (ρ 4) (ρ 0) (ρ 1)
  pure := (PureDelta0.subset 0 1).and (PureDelta0.millerKeep 2 4 0 1)
  test_iff hr ht :=
    ⟨fun h ↦ ⟨millerPoset_le_iff.mpr ⟨mem_millerP.mp hr, mem_millerP.mp ht, h.1⟩, h.2⟩,
      fun h ↦ ⟨h.subset, h.2⟩⟩
  fusion hs hf hd := miller_fusion hs hf hd
  width := millerWidth
  narrow := fun {_} [_] {_ _} hT n hA ha hd {_} [_] D ↦
    miller_narrow_antichain (mem_millerP.mp hT) n hA ha hd D

end TopologyByExample.Forcing
