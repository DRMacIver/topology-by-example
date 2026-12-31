/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsLeadingChoices

/-!
# Lifting rows into dense subsets without convergent nonroot labels

For each set accumulating at the centre of the power we can lift it to
a set accumulating at a prescribed point of any dense subspace. We may
specify a finite set of coordinates where every nonroot mark of the
original point must be copied. Root marks impose no restriction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.Alpha.Leading

variable {X : Type*} [TopologicalSpace X] [T1Space X] {r : X}
  {e : ℕ ≃ {x : X // x ≠ r}} {I : Type*}

/-- A product neighbourhood described using marked labels. -/
@[expose] def cylinder (x : I → Group e) (F : Set I) (U : I → Set X) :
    Set (I → Group e) := {z | ∀ i ∈ F, marked (x i) (z i) ∈ U i}

theorem cylinder_mem (x : I → Group e) {F : Set I} (hF : F.Finite)
    {U : I → Set X} (hu : ∀ i, U i ∈ 𝓝 r) : cylinder x F U ∈ 𝓝 x := by
  have hm i : marked (x i) ⁻¹' U i ∈ 𝓝 (x i) :=
    (marked_continuous _).continuousAt.preimage_mem_nhds (by rw [marked_self]; exact hu i)
  change {z : I → Group e | ∀ i ∈ F, marked (x i) (z i) ∈ U i} ∈ 𝓝 x
  simp only [ofPred_forall]
  exact (biInter_mem hF).mpr fun i _ ↦
    (continuous_apply i).continuousAt.preimage_mem_nhds (hm i)

theorem cylinder_inside {x : I → Group e} {W : Set (I → Group e)} (hw : W ∈ 𝓝 x) :
    ∃ (F : Set I) (U : I → Set X), F.Finite ∧ (∀ i, U i ∈ 𝓝 r) ∧ cylinder x F U ⊆ W := by
  classical
  obtain ⟨F, C, hC, hF⟩ := isOpen_pi_iff.mp isOpen_interior x
    (mem_interior_iff_mem_nhds.mpr hw)
  have hi i : ∃ U ∈ 𝓝 r, i ∈ F → marked (x i) ⁻¹' U ⊆ C i := by
    by_cases h : i ∈ F
    · have hm := (hC i h).1.mem_nhds (hC i h).2
      rw [marked_nhds, marked_self] at hm
      obtain ⟨U, hu, hu'⟩ := mem_comap.mp hm
      exact ⟨U, hu, fun _ ↦ hu'⟩
    exact ⟨univ, univ_mem, fun h' ↦ (h h').elim⟩
  choose U hu hv using hi
  exact ⟨F, U, F.finite_toSet, hu, fun z hz ↦
    interior_subset (hF fun i hi ↦ hv i hi (hz i hi))⟩

/-- Require agreement only where the source mark is a nonroot label. -/
@[expose] def respects (x a : I → Group e) (L : Set I) (z y : I → Group e) : Prop :=
  ∀ i ∈ L, marked (x i) (z i) ≠ r → marked (a i) (y i) = marked (x i) (z i)

/-- A lifted row accumulates even after the centre is removed. -/
theorem closure_lift [Nonempty I] {D : Set (I → Group e)} (hd : Dense D)
    (hn : ¬IsOpen ({r} : Set X)) (a : D) {x : I → Group e} {A : Set (I → Group e)}
    (hx : x ∈ closure A) {L : Set I} (hL : L.Finite) :
    a ∈ closure {y : D | y ≠ a ∧ ∃ z ∈ A, respects x a.val L z y.val} := by
  classical
  refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
  obtain ⟨W, hw, hW⟩ := (mem_nhds_subtype _ _ _).mp hv
  obtain ⟨F, U, hF, hu, hU⟩ := cylinder_inside hw
  obtain ⟨z, hz, ha⟩ := mem_closure_iff_nhds.mp hx _ (cylinder_mem x hF hu)
  have ex i : ∃ u : {w : X // w ≠ r}, u.val ∈ U i := by
    by_contra h
    apply hn
    refine isOpen_iff_mem_nhds.mpr ?_
    rintro y (hy : y = r)
    subst y
    exact mem_of_superset (hu i) fun y hy ↦ by_contra fun hm ↦ h ⟨⟨y, hm⟩, hy⟩
  choose u hu' using ex
  let p (i : I) : {w : X // w ≠ r} :=
    if h : marked (x i) (z i) = r then u i else ⟨marked (x i) (z i), h⟩
  obtain ⟨y, hy, hne⟩ :=
    (infinitely_many_steps hd hn a.val (fun i ↦ e.symm (p i)) (hF.union hL)).exists_notMem_finite
      (finite_singleton a)
  have he (i) (hi : i ∈ F ∪ L) : marked (a.val i) (y.val i) = (p i).val :=
    (hy i hi).marked_eq.trans (congrArg Subtype.val (e.apply_symm_apply _))
  refine ⟨y, hW (hU ?_), hne, z, ha, fun i hi h ↦ ?_⟩
  · intro i hi
    rw [he i (.inl hi)]
    unfold p
    split
    · exact hu' i
    exact hz i hi
  rw [he i (.inr hi)]
  simp only [p, dite_eq_right h]

end TopologyByExample.Alpha.Leading
