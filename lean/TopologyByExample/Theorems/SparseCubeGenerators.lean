/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubeLift

/-!
# Uncountably many independent coordinate tests for generators

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.SparseCube

namespace Model

open scoped unitInterval

variable {X D Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [Zero Y]
    (M : Model X D Y) {x : X}

variable [Uncountable D] [T1Space Y] [Nontrivial (FundamentalGroup Y 0)]

/-- Any countable set of classes misses an essential coordinate loop,
even after taking the subgroup it generates. -/
theorem not_generated (hx : M.f x = 0) {S : Set (FundamentalGroup X x)}
    (hs : S.Countable) : Subgroup.closure S ≠ ⊤ := by
  classical
  have ht := hs.biUnion fun a _ ↦ M.projection_small hx a
  obtain ⟨i, hi⟩ : ∃ i, i ∉ ⋃ a ∈ S, mulSupport (M.projection hx a) := by
    by_contra! hh
    exact not_countable_univ (ht.mono (fun i _ ↦ hh i))
  let f := (Pi.evalMonoidHom _ i).comp (M.projection hx)
  have hf : Subgroup.closure S ≤ f.ker := by
    apply (Subgroup.closure_le _).mpr
    intro a ha
    exact notMem_mulSupport.mp fun hn ↦ hi (mem_iUnion₂.mpr ⟨a, ha, hn⟩)
  obtain ⟨b, hb⟩ := exists_ne (1 : FundamentalGroup Y 0)
  let u : D → FundamentalGroup Y 0 := update 1 i b
  have hu : (mulSupport u).Countable := (countable_singleton i).mono fun j hj ↦
    by_contra fun hn ↦ hj (update_of_ne (show j ≠ i from hn) _ _)
  obtain ⟨a, ha⟩ := M.lift_projection hx u hu
  intro he
  have : M.projection hx a i = 1 := hf (he.symm ▸ Subgroup.mem_top a)
  rw [ha, show u i = b from update_self _ _ _] at this
  exact hb this

include M in
theorem not_fg : ¬ FinitelyGeneratedFundamentalGroupSpace X := by
  obtain ⟨z, hz⟩ := M.origin
  intro h
  obtain ⟨S, he, hf⟩ := Group.fg_iff.mp (h.out z)
  exact M.not_generated hz hf.countable he

end Model

end TopologyByExample.SparseCube
