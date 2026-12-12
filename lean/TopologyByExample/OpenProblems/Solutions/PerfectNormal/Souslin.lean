/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.CutCompact
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.CutNonseparable
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.CutPerfect
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.CutTopology
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Lex
public import TopologyByExample.Forcing.Internal.SouslinTree

/-!
# A compact nonseparable perfectly normal space from a Souslin tree

Take all initial segments between two fixed coordinates of the lexicographically
ordered tree, with membership of a coordinate a clopen condition. The
countable chain condition of the tree gives perfect normality and the height
obstruction gives nonseparability. All relevant sets belong to the model.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]

/-- The compact cut space satisfies the nonseparability sentence. -/
theorem souslin_witness (hs : ExistsBinarySouslinTreeIn M) : Satisfies M sentence4829 := by
  obtain ⟨L, hl, hs⟩ := hs
  obtain ⟨r, hr, irr, total, tr, inside, around⟩ := tree_order hl hs
  obtain ⟨t, ht⟩ := (ZFSet.eq_empty_or_nonempty L).resolve_left hs.2.1
  obtain ⟨a, ha, b, hb, hab, _⟩ := around t ht
  obtain ⟨X, T, s⟩ := exists_cutSystem hl hr ha hb hab irr total tr
  have hk := s.compact
  refine satisfies4829.mpr ⟨X, s.hx, T, s.ht, ⟨s.top, s.normal hk, s.gdelta hs inside, ?_⟩,
    hk, s.nonseparable hs inside around⟩
  exact fun F hf hfc _ ↦ hk F hf hfc

/-- Diamond supplies the normal binary tree inside the model. -/
theorem diamond_witness4829 (hd : DiamondIn M) : Satisfies M sentence4829 :=
  souslin_witness (diamondIn_implies_existsBinarySouslinTreeIn hd)

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
