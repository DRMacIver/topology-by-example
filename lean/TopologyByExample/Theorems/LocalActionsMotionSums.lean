/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupSums

/-!
# Sums distinguished by local motions

If images of a strongly locally homogeneous open summand cover a space,
the space is strongly locally homogeneous.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups.LocalMotionSums

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [StronglyLocallyHomogeneousSpace X] [HomogeneousSpace Y]

private theorem of_crossing (h : X ⊕ Y ≃ₜ X ⊕ Y) {x : X} {y : Y}
    (he : h (.inl x) = .inr y) : StronglyLocallyHomogeneousSpace Y := by
  have cover (p : X ⊕ Y) : ∃ (g : X ⊕ Y ≃ₜ X ⊕ Y) (z : X), g (.inl z) = p := by
    cases p with
    | inl z => exact ⟨Homeomorph.refl _, z, rfl⟩
    | inr t =>
      obtain ⟨f, hf⟩ := HomogeneousSpace.out y t
      refine ⟨h.trans ((Homeomorph.refl X).sumCongr f), x, ?_⟩
      rw [Homeomorph.trans_apply, he]
      exact congrArg Sum.inr hf
  suffices hs : StronglyLocallyHomogeneousSpace (X ⊕ Y) from (sum_slh_iff.mp hs).2
  refine ⟨fun p W hw hp ↦ ?_⟩
  obtain ⟨g, z, rfl⟩ := cover p
  let i : X → X ⊕ Y := g ∘ Sum.inl
  have hi : IsOpenEmbedding i := g.isOpenEmbedding.comp .inl
  obtain ⟨V, hv, hz, hsub, hm⟩ :=
    StronglyLocallyHomogeneousSpace.out z (i ⁻¹' W) (hw.preimage hi.continuous) hp
  refine ⟨i '' V, hi.isOpenMap _ hv, mem_image_of_mem _ hz, image_subset_iff.mpr hsub, ?_⟩
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
  obtain ⟨k, hk, hfix⟩ := hm a ha b hb
  let e := k.sumCongr (Homeomorph.refl Y)
  refine ⟨(g.symm.trans e).trans g, ?_, ?_⟩
  · change g (e (g.symm (g (.inl a)))) = g (.inl b)
    rw [g.symm_apply_apply]
    exact congrArg (fun u ↦ g (.inl u)) hk
  · intro q hq
    obtain ⟨u, rfl⟩ := g.surjective q
    change g (e (g.symm (g u))) = g u
    rw [g.symm_apply_apply]
    cases u with
    | inl t => exact congrArg (fun v ↦ g (.inl v)) (hfix t (fun ht ↦ hq ⟨t, ht, rfl⟩))
    | inr => rfl

/-- A homogeneous summand that is not strongly locally homogeneous cannot mix with
a strongly locally homogeneous one. -/
theorem invariant (hn : ¬StronglyLocallyHomogeneousSpace Y)
    (h : X ⊕ Y ≃ₜ X ⊕ Y) : h '' range Sum.inl = range Sum.inl := by
  refine sum_preserves_inl_of_image_inl_subset ?_ h
  rintro e _ ⟨_, ⟨x, rfl⟩, rfl⟩
  cases he : e (.inl x) with
  | inl => exact mem_range_self _
  | inr => exact (hn (of_crossing e he)).elim

/-- The local assumptions on the two summands. -/
abbrev Base (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] (P : Prop) : Prop :=
  StronglyLocallyHomogeneousSpace X → HomogeneousSpace Y → P

omit [StronglyLocallyHomogeneousSpace X] [HomogeneousSpace Y] in
/-- Orbit, fixed point, compact-open and dense set transfers. -/
theorem laws :
    Base X Y (CompactOpenHomeoGroup X → CompactOpenHomeoGroup Y →
      StronglyLocallyHomogeneousSpace Y ∨ CompactOpenHomeoGroup (X ⊕ Y)) ∧
    Base X Y (HomeomorphismFixedPointProperty X →
      StronglyLocallyHomogeneousSpace Y ∨ HomeomorphismFixedPointProperty (X ⊕ Y)) ∧
    Base X Y (HomeomorphismFixedPointProperty Y →
      StronglyLocallyHomogeneousSpace Y ∨ HomeomorphismFixedPointProperty (X ⊕ Y)) ∧
    Base X Y (FinitelyManyOrbitsSpace (X ⊕ Y) →
      StronglyLocallyHomogeneousSpace Y ∨ FinitelyManyOrbitsSpace X) ∧
    Base X Y (FinitelyManyOrbitsSpace (X ⊕ Y) →
      StronglyLocallyHomogeneousSpace Y ∨ FinitelyManyOrbitsSpace Y) ∧
    Base X Y (OpenOrbitsSpace (X ⊕ Y) →
      StronglyLocallyHomogeneousSpace Y ∨ OpenOrbitsSpace X) ∧
    Base X Y (OpenOrbitsSpace (X ⊕ Y) →
      StronglyLocallyHomogeneousSpace Y ∨ OpenOrbitsSpace Y) ∧
    Base X Y (SeparableSpace X → SeparableSpace Y → CountableDenseHomogeneousSpace (X ⊕ Y) →
      StronglyLocallyHomogeneousSpace Y ∨ CountableDenseHomogeneousSpace X) ∧
    Base X Y (SeparableSpace X → SeparableSpace Y → CountableDenseHomogeneousSpace (X ⊕ Y) →
      StronglyLocallyHomogeneousSpace Y ∨ CountableDenseHomogeneousSpace Y) := by
  by_cases h : StronglyLocallyHomogeneousSpace Y
  · exact ⟨fun _ _ _ _ ↦ .inl h, fun _ _ _ ↦ .inl h, fun _ _ _ ↦ .inl h,
      fun _ _ _ ↦ .inl h, fun _ _ _ ↦ .inl h, fun _ _ _ ↦ .inl h, fun _ _ _ ↦ .inl h,
      fun _ _ _ _ _ ↦ .inl h, fun _ _ _ _ _ ↦ .inl h⟩
  exact ⟨fun _ _ _ _ ↦ .inr (sum_compactOpenHomeoGroup_of_inv (invariant h)),
    fun _ _ _ ↦ .inr (sum_hfpp_of_left_of_inv (invariant h)),
    fun _ _ _ ↦ .inr (sum_hfpp_of_right_of_inv (invariant h)),
    fun _ _ _ ↦ .inr (sum_finitelyManyOrbits_reflects_of_inv (X := X) (invariant h)).1,
    fun _ _ _ ↦ .inr (sum_finitelyManyOrbits_reflects_of_inv (X := X) (invariant h)).2,
    fun _ _ _ ↦ .inr (sum_openOrbits_reflects_of_inv (X := X) (invariant h)).1,
    fun _ _ _ ↦ .inr (sum_openOrbits_reflects_of_inv (X := X) (invariant h)).2,
    fun _ _ _ _ hc ↦ .inr ((sum_cdh_iff_of_inv (invariant h)).mp hc).1,
    fun _ _ _ _ hc ↦ .inr ((sum_cdh_iff_of_inv (invariant h)).mp hc).2⟩

end TopologyByExample.HomeoGroups.LocalMotionSums
