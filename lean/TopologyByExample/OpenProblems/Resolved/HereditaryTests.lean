/-
Copyright (c) 2026 Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SuccLine
public import TopologyByExample.OpenProblems.Opit2Ch57To70

/-!
# Testing the hereditary Lindelöf degree by right-separated sequences

We generalize Deklan Webster's proof for the first uncountable cardinal
in TbeOp0442.hL_le_of_hit to an arbitrary cardinal. If a subspace has
an open cover with no small subcover, keep choosing a point missed by
the members of the cover chosen so far.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

public section
open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Galway

open SuccLine

/-- Every long sequence has a later point in an earlier neighbourhood. -/
@[expose] def Good (μ : Cardinal.{0}) (Y : Type) [TopologicalSpace Y] : Prop :=
  ∀ (f : Line μ → Y) (U : Line μ → Set Y), (∀ i, IsOpen (U i)) → (∀ i, f i ∈ U i) →
    ∃ i j, i < j ∧ f j ∈ U i

variable {μ : Cardinal.{0}} {Y : Type} [TopologicalSpace Y]

theorem good_subtype (h : Good μ Y) (A : Set Y) : Good μ A := by
  intro f U ho hu
  choose V hv he using fun i ↦ isOpen_induced_iff.mp (ho i)
  obtain ⟨i, j, hij, ht⟩ := h (fun i ↦ (f i).val) V hv
    (fun i ↦ show f i ∈ Subtype.val ⁻¹' V i by rw [he]; exact hu i)
  exact ⟨i, j, hij, by rw [← he]; exact ht⟩

/-- If there is no right-separated sequence of length μ⁺, each open
cover of a subspace has a subcover of size at most μ. -/
theorem topHereditaryLindelof_le (hh : Good μ Y) : topHereditaryLindelof Y ≤ μ := by
  refine ciSup_le' fun D ↦ csInf_le' ?_
  intro U ho hc
  choose u hu hx using sUnion_eq_univ_iff.mp hc
  by_contra hn
  have next (i : Line μ) (g : ∀ j, j < i → D) :
      ∃ x : D, ∀ j (h : j < i), x ∉ u (g j h) := by
    by_contra! ha
    let v := fun j : Iio i ↦ u (g j.val j.property)
    refine hn ⟨range v, range_subset_iff.mpr fun j ↦ hu _, mk_range_le.trans (mk_Iio_le _),
      sUnion_eq_univ_iff.mpr fun x ↦ ?_⟩
    obtain ⟨j, hj, hy⟩ := ha x
    exact ⟨_, mem_range_self (⟨j, hj⟩ : Iio i), hy⟩
  let step (i) (g) := (next i g).choose
  let f : Line μ → D := wellFounded_lt.fix step
  obtain ⟨i, j, hij, hit⟩ := good_subtype hh D f (fun i ↦ u (f i))
    (fun i ↦ ho _ (hu _)) (fun i ↦ hx _)
  have eq : f j = step j (fun k _ ↦ f k) := wellFounded_lt.fix_eq step j
  rw [eq] at hit
  exact (next j (fun k _ ↦ f k)).choose_spec i hij hit

private theorem degree_card (Z : Type) [TopologicalSpace Z] : topLindelofDegree Z ≤ #Z := by
  refine csInf_le' ?_
  intro U _ hU
  choose f hf hx using sUnion_eq_univ_iff.mp hU
  exact ⟨range f, range_subset_iff.mpr hf, mk_range_le,
    sUnion_eq_univ_iff.mpr fun x ↦ ⟨f x, mem_range_self x, hx x⟩⟩

/-- A sequence of length μ⁺ with neighbourhoods missing a tail
of the sequence forces hereditary Lindelöf degree greater than μ. -/
theorem large_of_tails (hμ : ℵ₀ ≤ μ) (f : Line μ → Y)
    (U : Line μ → Set Y) (ho : ∀ i, IsOpen (U i)) (hu : ∀ i, f i ∈ U i)
    (ht : ∀ i, ∃ k, ∀ j, k < j → f j ∉ U i) : μ < topHereditaryLindelof Y := by
  let D := range f
  have hb : BddAbove (range (fun A : Set Y ↦ topLindelofDegree A)) := by
    refine ⟨#Y, ?_⟩
    rintro _ ⟨A, rfl⟩
    exact (degree_card A).trans (mk_set_le A)
  refine lt_of_lt_of_le ?_ (le_ciSup hb D)
  let V (i : Line μ) : Set D := Subtype.val ⁻¹' U i
  have hV : ∀ u ∈ range V, IsOpen u := by
    rintro _ ⟨i, rfl⟩
    exact (ho i).preimage continuous_subtypeVal
  have hcov : ⋃₀ range V = Set.univ := by
    apply sUnion_eq_univ_iff.mpr
    rintro ⟨_, i, rfl⟩
    exact ⟨V i, mem_range_self i, hu i⟩
  refine Order.succ_le_iff.mp (le_csInf ⟨#(Set D), ?_⟩ ?_)
  · exact fun C _ e ↦ ⟨C, subset_rfl, mk_set_le C, e⟩
  intro κ hκ
  refine Order.succ_le_iff.mpr (lt_of_not_ge fun hle ↦ ?_)
  obtain ⟨W, hW, hw, hcov'⟩ := hκ (range V) hV hcov
  choose a ha using fun w : W ↦ hW w.property
  choose b hb' using ht
  obtain ⟨j, hj⟩ := exists_bound hμ (hw.trans hle) (fun w ↦ b (a w))
  obtain ⟨w, hw', h⟩ := sUnion_eq_univ_iff.mp hcov' ⟨f j, mem_range_self j⟩
  apply hb' (a ⟨w, hw'⟩) j (hj _)
  change (⟨f j, mem_range_self j⟩ : D) ∈ V (a ⟨w, hw'⟩)
  rw [ha]
  exact h

end TopologyByExample.OpenProblems.Resolved.Galway
