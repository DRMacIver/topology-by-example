/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeLift.Cube
public import TopologyByExample.OpenProblems.Resolved.CubeLift.Cells
public import Mathlib.MeasureTheory.Measure.Typeclasses.Finite

/-!
# Local nullity on a binary cube

Flipping a bit preserves the prescribed cylinder measure. A cylinder on
which a Baire set is null stays null on that set after dropping any
coordinate outside a fixed countable support. This gives a countable
description of the open region of local nullity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CubeLift

open MeasureTheory MeasurableSpace
open Cardinal hiding univ

attribute [local instance high] cubeMeas

variable {I : Type}

private theorem pi_cyl : IsPiSystem (cylinders I) := by
  classical
  rintro _ ⟨s,x,rfl⟩ _ ⟨t,y,rfl⟩ ⟨z,hx,hy⟩
  refine ⟨s ∪ t,z,?_⟩
  ext w
  constructor
  · rintro ⟨hw,hw'⟩ i hi
    exact (Finset.mem_union.mp hi).elim (fun h ↦ (hw i h).trans (hx i h).symm)
      (fun h ↦ (hw' i h).trans (hy i h).symm)
  · exact fun h ↦ ⟨fun i hi ↦ (h i (Finset.mem_union_left _ hi)).trans (hx i hi),
      fun i hi ↦ (h i (Finset.mem_union_right _ hi)).trans (hy i hi)⟩

open Classical in
private def turn (i : I) (x : I → Bool) (j : I) := if i = j then !(x j) else x j

private theorem turn_preimage (i : I) (s : Finset I) (x : I → Bool) :
    turn i ⁻¹' cyl s x = cyl s (turn i x) := by
  ext y
  refine forall₂_congr fun j _ ↦ ?_
  by_cases h : i = j
  · cases hx : x j <;> cases hy : y j <;> simp [turn,h,hx,hy]
  · simp [turn,h]

variable {μ : Measure (I → Bool)} [IsFiniteMeasure μ]

/-- Equal mass for every cylinder of a given length. -/
def Uniform (μ : Measure (I → Bool)) : Prop :=
  ∀ s x, μ (cyl s x) = ENNReal.ofReal (((2 : ℝ) ^ s.card)⁻¹)

private theorem turn_mass (hu : Uniform μ) (i : I) {V : Set (I → Bool)} (hv : MeasurableSet V) :
    μ (turn i ⁻¹' V) = μ V := by
  have hm : Measurable (turn i) := by
    apply measurable_generateFrom (s := cylinders I)
    rintro _ ⟨s,x,rfl⟩
    rw [turn_preimage]
    exact meas_cyl ..
  have he : μ = μ.map (turn i) := by
    refine ext_of_generate_finite (cylinders I) rfl pi_cyl ?_ ?_
    · rintro _ ⟨s,x,rfl⟩
      rw [Measure.map_apply hm (meas_cyl s x),turn_preimage,hu,hu]
    · rw [Measure.map_apply hm MeasurableSet.univ,preimage_univ]
  exact (Measure.map_apply hm hv).symm.trans (congrArg (fun ν : Measure (I → Bool) ↦ ν V) he.symm)

private theorem restrict_null (hu : Uniform μ) {A : Set (I → Bool)} (ha : MeasurableSet A)
    {S : Set I} (hd : ∀ x y, EqOn x y S → (x ∈ A ↔ y ∈ A))
    (x : I → Bool) (t : Finset I) (ht : μ (cyl t x ∩ A) = 0) :
    ∃ s : Finset I, ↑s ⊆ S ∧ μ (cyl s x ∩ A) = 0 := by
  classical
  induction t using Finset.strongInductionOn with
  | _ t ih =>
    by_cases h : (t : Set I) ⊆ S
    · exact ⟨t,h,ht⟩
    obtain ⟨i,hi,hi'⟩ := not_subset.mp h
    have ht' := (turn_mass hu i ((meas_cyl t x).inter ha)).trans ht
    refine ih (t.erase i) (Finset.erase_ssubset hi) (measure_mono_null ?_
      (measure_union_null ht ht'))
    rintro y ⟨hy,hya⟩
    by_cases he : y i = x i
    · refine Or.inl ⟨fun j hj ↦ ?_,hya⟩
      by_cases hj' : j = i
      · rwa [hj']
      exact hy j (Finset.mem_erase.mpr ⟨hj',hj⟩)
    · refine Or.inr ⟨fun j hj ↦ ?_,(hd y (turn i y) ?_).mp hya⟩
      · by_cases hj' : j = i
        · subst j
          cases h1 : y i <;> cases h2 : x i <;> simp [turn,h1,h2] at he ⊢
        · simpa [turn,Ne.symm hj'] using hy j (Finset.mem_erase.mpr ⟨hj',hj⟩)
      · intro j hj
        have hne : i ≠ j := fun he ↦ hi' (he ▸ hj)
        simp [turn,hne]

private theorem countable_away (hu : Uniform μ) {A : Set (I → Bool)} (ha : MeasurableSet A) :
    ∃ D : Set (Set (I → Bool)), D.Countable ∧ away μ A = ⋃ U ∈ D, U ∧
      ∀ U ∈ D, MeasurableSet U ∧ μ (U ∩ A) = 0 := by
  classical
  obtain ⟨S,hs,hd⟩ := depends ha
  have : Countable S := hs.to_subtype
  let C (t : Finset (S × Bool)) := {y : I → Bool | ∀ p ∈ t, y p.1.val = p.2}
  let D := {U ∈ range C | IsClopen U ∧ μ (U ∩ A) = 0}
  refine ⟨D,(countable_range C).mono (sep_subset _ _),?_,
    fun _ h ↦ ⟨meas_clopen h.2.1,h.2.2⟩⟩
  ext x
  constructor
  · rintro ⟨U,hU,hx,hn⟩
    obtain ⟨t,ht⟩ := inside hU.isOpen hx
    obtain ⟨s,hsub,hs₀⟩ := restrict_null hu ha hd x t
      (measure_mono_null (inter_subset_inter_left A ht) hn)
    have hr : cyl s x ∈ range C := by
      refine ⟨s.attach.image fun i ↦ (⟨i.val,hsub i.property⟩,x i.val),?_⟩
      ext y
      simp only [C,cyl,mem_ofPred,Finset.forall_mem_image,Finset.mem_attach,
        forall_true_left,Subtype.forall]
    exact mem_iUnion₂.mpr ⟨_,⟨hr,clopen_cyl s x,hs₀⟩,fun _ _ ↦ rfl⟩
  · intro h
    obtain ⟨U,hU,hx⟩ := mem_iUnion₂.mp h
    exact ⟨U,hU.2.1,hx,hU.2.2⟩

theorem local_cube (hu : Uniform μ) : Local μ where
  pos U h hn h₀ := by
    obtain ⟨x,hx⟩ := hn
    obtain ⟨t,ht⟩ := inside h.isOpen hx
    have he := measure_mono_null ht h₀
    rw [hu] at he
    exact (by positivity : 0 < ENNReal.ofReal (((2 : ℝ) ^ t.card)⁻¹)).ne' he
  meas A ha := by
    obtain ⟨D,hc,he,hm⟩ := countable_away hu ha
    rw [he]
    exact MeasurableSet.biUnion hc fun U hU ↦ (hm U hU).1
  null A ha := by
    obtain ⟨D,hc,he,hm⟩ := countable_away hu ha
    simp only [he,iUnion_inter]
    exact (measure_biUnion_null_iff hc).mpr fun U hU ↦ (hm U hU).2

end TopologyByExample.OpenProblems.Resolved.CubeLift
