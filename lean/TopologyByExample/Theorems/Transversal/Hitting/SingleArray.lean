/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.Prescribe
public import TopologyByExample.Theorems.CohenAlpha.Model
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Topology.Baire.BaireMeasurable
import all TopologyByExample.Theorems.AlphaBlocks

/-!
# The difference between one array and all arrays at a point

A nonmeagre part of the dual of a free ultrafilter supplies the requests
for a cofinite row ideal. The construction does not require the bounding
number to be the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal Filter

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation TallIdeal Triple

/-- For every ultrafilter there is a nonmeagre part of its dual ideal of size at most
the uniformity number of the meagre ideal. -/
theorem nonmeagre_dual_part (p : Ultrafilter ℕ) :
    ∃ I ⊆ Timing.Ultra.dual p, #I ≤ meagreUniformityNumber ∧ ¬ IsMeagre (codes I) := by
  classical
  have hne : {κ | ∃ S : Set (ℕ → ℕ), ¬ IsMeagre S ∧ #S = κ}.Nonempty :=
    ⟨_, Set.univ, not_isMeagre_of_isOpen isOpen_univ univ_nonempty, rfl⟩
  obtain ⟨S, hS, hc⟩ : ∃ S : Set (ℕ → ℕ), ¬ IsMeagre S ∧ #S = meagreUniformityNumber :=
    csInf_mem hne
  let d (b : Bool) (n : ℕ) := if n = 0 then b else !b
  let r (b : Bool) : (ℕ → ℕ) → ℕ → Bool := Pi.map fun _ ↦ d b
  have hs (b) : Function.Surjective (d b) := by
    intro y
    by_cases h : y = b
    · exact ⟨0, h.symm⟩
    exact ⟨1, by cases b <;> cases y <;> simp [d] at h ⊢⟩
  have hm (b) {C : Set (ℕ → Bool)} (h : IsMeagre C) : IsMeagre (r b ⁻¹' C) := by
    apply h.preimage_of_isOpenMap
    · exact Continuous.piMap fun _ ↦ continuous_of_discreteTopology
    exact IsOpenMap.piMap (fun _ _ _ ↦ isOpen_discrete _)
      (Eventually.of_forall fun _ ↦ hs b)
  have he (x) : decode (r false x) = (decode (r true x))ᶜ := by
    ext n
    by_cases h : x n = 0 <;> simp [decode, r, d, h]
  let g (x) := decode (r (decide (decode (r true x) ∉ p)) x)
  refine ⟨g '' S, ?_, mk_image_le.trans_eq hc, fun h ↦ ?_⟩
  · rintro _ ⟨x, -, rfl⟩
    change g x ∉ p
    by_cases hx : decode (r true x) ∈ p
    · simp [g, hx, he, Ultrafilter.compl_mem_iff_notMem]
    simp [g, hx]
  apply hS ((IsMeagre.union (hm true h) (hm false h)).mono ?_)
  intro x hx
  have hy := mem_image_of_mem g hx
  unfold g at hy
  generalize decide (decode (r true x) ∉ p) = b at hy
  cases b
  · exact Or.inr hy
  exact Or.inl hy

/-- When 𝔭 = 𝔟 = non(ℳ), a nonmeagre cofinite row ideal can be proper on
one disjoint array even with both other row ideals full. -/
theorem nonmeagre_proper_display (hp : pseudoIntersectionNumber = boundingNumber)
    (hu : meagreUniformityNumber = boundingNumber) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X) (B : Set (Set ℕ)),
      Ground x ∧ Displays x B Set.univ Set.univ ∧ ¬ IsMeagre (codes B) ∧ B ≠ Set.univ := by
  obtain ⟨p, hfree, -⟩ := Timing.Ultra.extend Timing.law_fin
  obtain ⟨I, hi, hc, hI⟩ := nonmeagre_dual_part p
  have hl := (RowPseudo.all_iff.mpr hp _ (Timing.Ultra.weak hfree)).least hi
  have hd : Disjoint {(Set.univ : Set ℕ)} (rowHull I) :=
    disjoint_singleton_left.mpr fun h ↦ (Timing.Ultra.law hfree).proper (hl h)
  obtain ⟨B, hB, hn, X, t, x, hx, hy⟩ := (RowGraphs.prescribe_iff (hc.trans_eq hu)
    ((finite_singleton _).lt_aleph0.trans aleph0_lt_boundingNumber).le).mpr hd
  exact ⟨X, t, x, B, hx, hy, fun h ↦ hI (h.mono fun _ hz ↦ hB hz),
    fun he ↦ disjoint_singleton_left.mp hn (he.symm ▸ mem_univ _)⟩

/-- The universal implication holds in the Cohen model, while its single-array
analogue fails. At the very point where the array is displayed the half rule fails. -/
theorem cohen_display_gap (h : SetTheory.CohenRowTraces.Hypothesis)
    (hu : meagreUniformityNumber = ℵ₁) :
    (∀ (Y : Type) [TopologicalSpace Y], Space .half Y → Space .one Y) ∧
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X) (B : Set (Set ℕ)),
      Ground x ∧ Displays x B Set.univ Set.univ ∧ ¬ IsMeagre (codes B) ∧
        B ≠ Set.univ ∧ ¬ Selects .half x := by
  have hp := pseudoIntersectionNumber_le_boundingNumber.antisymm
    (h.bounding.le.trans aleph_one_le_pseudoIntersectionNumber)
  obtain ⟨X, t, x, B, hx, hy, hm, hn⟩ := nonmeagre_proper_display hp (hu.trans h.bounding.symm)
  refine ⟨h.implications.1, X, t, x, B, hx, hy, hm, hn, fun hs ↦ ?_⟩
  obtain ⟨s, hr, hd, he, -⟩ := hy
  exact hn (he.symm.trans (one_iff_full.mp (Selects.one_of_half_of_traces h hs) s hr hd))

open Function in
/-- At the same limit a second disjoint array has the least cofinite ideal. -/
theorem cohen_two_arrays (h : SetTheory.CohenRowTraces.Hypothesis)
    (hu : meagreUniformityNumber = ℵ₁) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X) (B : Set (Set ℕ)),
      Ground x ∧ Displays x B Set.univ Set.univ ∧ ¬ IsMeagre (codes B) ∧ B ≠ Set.univ ∧
        ∃ s : ℕ → Set X, Rows x s ∧ Pairwise (Disjoint on s) ∧
          rowIdeal .cofinite x s = {E | E.Finite} := by
  obtain ⟨X, t, x, B, hx, hy, hm, hn, he⟩ := (cohen_display_gap h hu).2
  exact ⟨X, t, x, B, hx, hy, hm, hn, rowIdeal.not_tall_iff.mp (mt half_iff_tall.mpr he)⟩

assert_standard_axioms cohen_two_arrays

end TopologyByExample.Alpha
