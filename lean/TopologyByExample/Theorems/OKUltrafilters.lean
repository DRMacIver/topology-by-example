/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LinkedRowFilter
public import Mathlib.Order.Filter.Ultrafilter.Defs

/-!
# A ZFC OK ultrafilter without countable pseudointersections

The continuum-length construction is applied to every countable sequence of
subsets of the countable ground set. Its initial row filter forces the resulting
ultrafilter to have a decreasing sequence with no pseudointersection in the
ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Cardinal
namespace TopologyByExample.LinkedFilters

variable {ι α : Type}

/-- The combinatorial OK property for an ultrafilter. -/
def IsOKUltrafilter (ι : Type) (u : Ultrafilter α) : Prop :=
  ∀ U : ℕ → Set α, (∀ n, U n ∈ u) → ∃ V : ι → Set α,
    (∀ x, V x ∈ u) ∧ ∀ E : Finset ι, E.Nonempty →
      (finiteIntersection V E \ U E.card).Finite

/-- There are at most continuum many sequences of subsets of a countable set. -/
theorem sequences_cardinal_le [Countable α] : #(ℕ → Set α) ≤ 𝔠 := by
  let f (U : ℕ → Set α) : Set (ℕ × α) := {z | z.2 ∈ U z.1}
  have hf : Function.Injective f := by
    intro U V h
    funext n
    ext x
    exact iff_of_eq (congrArg (fun s : Set (ℕ × α) ↦ (n, x) ∈ s) h)
  calc
    #(ℕ → Set α) ≤ #(Set (ℕ × α)) := mk_le_of_injective hf
    _ = 2 ^ #(ℕ × α) := mk_set
    _ ≤ 2 ^ ℵ₀ := power_le_power_left (by norm_num) mk_le_aleph0
    _ = 𝔠 := two_power_aleph0

/-- Every sequence of subsets can be scheduled at a continuum-indexed stage. -/
theorem exists_sequence_schedule [Countable α] :
    ∃ e : Stage → ℕ → Set α, Function.Surjective e := by
  have h : #(ℕ → Set α) ≤ #Stage := by
    simpa only [BernsteinRecursion.cardinal_index] using (sequences_cardinal_le (α := α))
  obtain ⟨e⟩ := h
  exact ⟨Function.invFun e, Function.invFun_surjective e.injective⟩

/-- An initially independent continuum-sized linked matrix produces an OK ultrafilter. -/
theorem exists_ok_ultrafilter [Countable α] (A : ι → ι → ℕ → Set α)
    (hmono : ∀ x y, Monotone (A x y))
    (hfinite : ∀ y n (E : Finset ι), E.card = n + 1 → (⋂ x ∈ E, A x y n).Finite)
    (F : Filter α) (hF : Independent A F univ) (hι : #ι = 𝔠) :
    ∃ u : Ultrafilter α, (u : Filter α) ≤ F ∧ IsOKUltrafilter ι u := by
  obtain ⟨e, he⟩ := exists_sequence_schedule (α := α)
  let p : Programme ι α := ⟨A, hmono, hfinite, F, hF, hι,
    fun a ↦ decreasingSequence (e a), fun a ↦ decreasingSequence_antitone (e a)⟩
  obtain ⟨u, hu⟩ := exists_ultrafilter_iff.mpr p.result_neBot
  refine ⟨u, hu.trans p.result_le_initial, fun U hU ↦ ?_⟩
  obtain ⟨a, ha⟩ := he U
  have hh : SequenceHandled ι (u : Filter α) (decreasingSequence U) := by
    simpa only [p, ha] using (p.result_handles a).mono hu
  rcases hh with ⟨n, hn⟩ | ⟨V, hV, hVU⟩
  · exact False.elim (compl_notMem (decreasingSequence_mem hU n) hn)
  · refine ⟨V, hV, fun E hE ↦ (hVU E hE).subset ?_⟩
    intro z hz
    exact ⟨hz.1, fun hzU ↦ hz.2 (decreasingSequence_subset U E.card hzU)⟩

end TopologyByExample.LinkedFilters

namespace TopologyByExample.LinkedMatrix
open LinkedFilters

/-- The Boolean sequence indices have cardinality continuum. -/
theorem cardinal_index : #Index = 𝔠 := by simp [Index]

/-- The concrete row matrix is independent of the initial row filter. -/
theorem row_matrix_independent : Independent rowEntry rowFilter univ := by
  intro p _
  apply frequently_mem_iff_neBot.mp
  apply frequently_iff_forall_eventually_exists_and.mpr
  intro q hq
  obtain ⟨z, hzq, hzp⟩ :=
    (rowFilter_independent hq p.columns p.rows p.degree p.admissible).nonempty
  exact ⟨z, hzp, hzq⟩

/-- A concrete free OK ultrafilter extends the filter excluding row-finite sets. -/
theorem exists_row_ok_ultrafilter : ∃ u : Ultrafilter Ground,
    (u : Filter Ground) ≤ rowFilter ∧ IsOKUltrafilter Index u :=
  exists_ok_ultrafilter rowEntry (fun x y _ _ h ↦ rowEntry_mono x y h)
    row_finite_excess_intersection rowFilter row_matrix_independent cardinal_index

/-- No ultrafilter extending the row filter has a pseudointersection of all row tails. -/
theorem no_row_pseudointersection {u : Ultrafilter Ground}
    (hu : (u : Filter Ground) ≤ rowFilter) :
    ¬∃ H ∈ u, ∀ N : ℕ, (H \ {z : Ground | N ≤ z.1}).Finite := by
  rintro ⟨H, hH, hHN⟩
  exact compl_notMem hH (hu (pseudointersection_row_tails_compl_mem hHN))

end TopologyByExample.LinkedMatrix
