/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.ExtremallyDisconnected

/-!
# Extremally disconnected covers

Every compact Hausdorff space is the image of a compact Hausdorff extremally disconnected space
under a map which sends no proper closed subset onto the whole space (Gleason). We record how such
a map relates the open sets of the two spaces.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.ScheepersDenseGame

/-- A compact Hausdorff space has a compact extremally disconnected irreducible cover. -/
theorem exists_cover (Z : Type) [TopologicalSpace Z] [CompactSpace Z] [T2Space Z] :
    ∃ (K : Type) (_ : TopologicalSpace K), CompactSpace K ∧ T2Space K ∧ ExtremallyDisconnected K ∧
      ∃ f : K → Z, Continuous f ∧ Surjective f ∧
        ∀ F : Set K, IsClosed F → f '' F = univ → F = univ := by
  let _ : TopologicalSpace (ULift.{0} Z) := ⊥
  have : DiscreteTopology (ULift.{0} Z) := ⟨rfl⟩
  let e := (Equiv.ulift : ULift.{0} Z ≃ Z)
  have he : Continuous e := continuous_of_discreteTopology
  have hproj : CompactT2.Projective (StoneCech (ULift.{0} Z)) := StoneCech.projective
  let p := stoneCechExtend he
  have hp : Continuous p := continuous_stoneCechExtend he
  have hps : Surjective p := fun z ↦ ⟨stoneCechUnit (e.symm z),
    (congrFun (stoneCechExtend_extends he) _).trans (e.apply_symm_apply z)⟩
  obtain ⟨E, hE, hEs, hmin⟩ := exists_compact_surjective_zorn_subset hp hps
  let f : E → Z := E.domRestrict p
  have hf : Continuous f := hp.comp continuous_subtypeVal
  have hfs : Surjective f := fun z ↦ by
    obtain ⟨x, hx, rfl⟩ := hEs.ge (mem_univ z)
    exact ⟨⟨x, hx⟩, rfl⟩
  have hi (F : Set E) (hF : IsClosed F) (h : f '' F = univ) : F = univ := by
    by_contra hne
    exact hmin F hne hF h
  obtain ⟨r, hr, hrf⟩ := hproj hp hf hfs
  -- the lift is a retraction, by minimality
  have hret : ∀ x : E, r x = x := by
    intro x
    by_contra hne
    obtain ⟨A, B, hA, hB, hxA, hxB, hd⟩ := t2_separation hne
    have hr' : Continuous fun y : E ↦ r y := hr.comp continuous_subtypeVal
    let U := B ∩ (fun y : E ↦ r y) ⁻¹' A
    have hU : IsOpen U := hB.inter (hA.preimage hr')
    have hF := hi Uᶜ hU.isClosed_compl (eq_univ_of_forall fun z ↦ by
      obtain ⟨y, rfl⟩ := hfs z
      by_cases hy : y ∈ U
      · exact ⟨r y, fun h ↦ disjoint_left.mp hd hy.2 h.1, congrFun hrf y⟩
      · exact ⟨y, hy, rfl⟩)
    exact hF.ge (mem_univ x) ⟨hxB, hxA⟩
  refine ⟨E, inferInstance, hE, inferInstance, ?_, f, hf, hfs, hi⟩
  refine CompactT2.Projective.extremallyDisconnected ?_
  intro A B _ _ _ _ _ _ φ g hφ hg hgs
  obtain ⟨h, hh, hgh⟩ := hproj (hφ.comp hr) hg hgs
  exact ⟨fun x ↦ h x, hh.comp continuous_subtypeVal, funext fun x ↦
    (congrFun hgh x).trans (congrArg φ (hret x))⟩

variable {K Z : Type} [TopologicalSpace K] [TopologicalSpace Z] [CompactSpace K] [T2Space Z]
  {f : K → Z}

/-- The points of the base whose fibre lies in a given set. -/
@[expose] def core (f : K → Z) (U : Set K) : Set Z := (f '' Uᶜ)ᶜ

omit [TopologicalSpace K] [TopologicalSpace Z] [CompactSpace K] [T2Space Z] in
theorem mem_of_mem_core {U : Set K} {k : K} (h : f k ∈ core f U) : k ∈ U := by
  by_contra hk
  exact h ⟨k, hk, rfl⟩

theorem isOpen_core (hf : Continuous f) {U : Set K} (hU : IsOpen U) : IsOpen (core f U) :=
  (hU.isClosed_compl.isCompact.image hf).isClosed.isOpen_compl

omit [TopologicalSpace Z] [CompactSpace K] [T2Space Z] in
theorem core_nonempty (hi : ∀ F : Set K, IsClosed F → f '' F = univ → F = univ) {U : Set K}
    (hU : IsOpen U) (hne : U.Nonempty) : (core f U).Nonempty := by
  rw [core, nonempty_compl]
  intro h
  obtain ⟨x, hx⟩ := hne
  exact (hi _ hU.isClosed_compl h).ge (mem_univ x) hx

omit [CompactSpace K] [T2Space Z] in
/-- An open set of the base which meets the image of `U` in a point of its open preimage meets the
core of `U`. -/
theorem inter_core_nonempty (hf : Continuous f) (hs : Surjective f)
    (hi : ∀ F : Set K, IsClosed F → f '' F = univ → F = univ) {U : Set K} (hU : IsOpen U)
    {W : Set Z} (hW : IsOpen W) (hne : (f ⁻¹' W ∩ U).Nonempty) : (W ∩ core f U).Nonempty := by
  obtain ⟨z, hz⟩ := core_nonempty hi ((hW.preimage hf).inter hU) hne
  obtain ⟨k, rfl⟩ := hs z
  refine ⟨f k, (mem_of_mem_core hz).1, fun ⟨k', hk', he⟩ ↦ hz ⟨k', fun h ↦ hk' h.2, he⟩⟩

end TopologyByExample.OpenProblems.Resolved.ScheepersDenseGame
