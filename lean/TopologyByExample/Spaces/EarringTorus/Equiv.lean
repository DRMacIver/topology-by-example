/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EarringTorus.Shift
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# The pinched earring preserves homotopy type

Translate until every sheet collapses to the rim, then shrink the collar
away. In particular the attachment preserves semilocal contractibility.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology unitInterval ContinuousMap

namespace TopologyByExample.EarringTorus

variable {K : Type} [TopologicalSpace K] {x : K} (a : Path x x)

/-- Project the attached space onto its original summand. -/
def proj : C(Space a, K) := ⟨fun y ↦ y.val.1, continuous_subtypeVal.fst⟩

theorem slide_start (p : Space a) : (slide a 0).lift p = p := by
  obtain ⟨y | ⟨r,t⟩ | ⟨t,z⟩, rfl⟩ := glue_surjective a p
  · exact (slide a 0).lift_base y
  · change (slide a 0).lift (collar a r t) = _
    rw [Data.lift_collar]
    simp only [slide, zero_mul, turn_start]
    rfl
  · change (slide a 0).lift (sheet a t z) = _
    rw [Data.lift_sheet]
    exact move_start a t z

theorem slide_finish (p : Space a) : (slide a 1).lift p = (shrink a 1).lift p := by
  obtain ⟨y | ⟨r,t⟩ | ⟨t,z⟩, rfl⟩ := glue_surjective a p
  · simp [slide, shrink, Data.raw]
  · simp [slide, shrink, Data.raw]
  · simp [slide, shrink, Data.raw, move_once, turn_once, rim]

theorem shrink_start (p : Space a) : (shrink a 0).lift p = base a (proj a p) := by
  obtain ⟨y | ⟨r,t⟩ | ⟨t,z⟩, rfl⟩ := glue_surjective a p
  · exact (shrink a 0).lift_base y
  · rw [Data.lift_glue]
    simp only [shrink, Data.raw, Sum.elim_inr, Sum.elim_inl, zero_mul, turn_start, collar_zero]
    rfl
  · rw [Data.lift_glue]
    simp only [shrink, Data.raw, Sum.elim_inr, turn_start, collar_zero]
    rfl

variable [CompactSpace K] [T2Space K]

/-- Projection and the original inclusion are inverse up to homotopy. -/
def equiv : Space a ≃ₕ K := by
  let i : C(K, Space a) := ⟨base a, continuous_base a⟩
  let g : C(Space a, Space a) := ⟨(shrink a 1).lift,
    (continuous_shrink a).comp (continuous_const.prodMk continuous_id)⟩
  have h₁ : Homotopic (ContinuousMap.id _) g :=
    ⟨⟨⟨_, continuous_slide a⟩, slide_start a, slide_finish a⟩⟩
  have h₂ : Homotopic (i.comp (proj a)) g :=
    ⟨⟨⟨_, continuous_shrink a⟩, shrink_start a, fun _ ↦ rfl⟩⟩
  exact ⟨proj a, i, h₂.trans h₁.symm, .refl _⟩

/-- Semilocal contractibility pulls back across the projection. -/
theorem semi (h : LocalHomotopy.SemiContractible K) :
    LocalHomotopy.SemiContractible (Space a) := by
  intro p
  let e := equiv a
  obtain ⟨s, hs, y, hy⟩ := h (e p)
  refine ⟨e ⁻¹' s, e.continuous.continuousAt.preimage_mem_nhds hs, e.invFun y, ?_⟩
  let j : C(↥(e ⁻¹' s), Space a) := ⟨Subtype.val, continuous_subtypeVal⟩
  let u : C(↥(e ⁻¹' s), s) :=
    ⟨fun z ↦ ⟨e z.val, z.property⟩, (e.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  exact (e.left_inv.symm.comp (.refl j)).trans (Homotopic.comp (.refl e.invFun) (hy.comp (.refl u)))

end TopologyByExample.EarringTorus
