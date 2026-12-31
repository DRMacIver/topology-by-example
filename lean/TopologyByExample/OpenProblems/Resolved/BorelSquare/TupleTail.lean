/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelSquare.Tubes
public import TopologyByExample.OpenProblems.Resolved.BorelSquare.RowsOpen

/-!
# Capturing all sufficiently late finite tuples

Each Borel row can be replaced by an open row on all sufficiently late
blocks. Use a γ-selection in the space of translation parameters to
obtain choices that work on a residual set of tuples.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.TranslatedGamma

open TopologicalSpace

open LuzinGeneric SelectionPrinciples
open scoped MeasureTheory

namespace Arrangement

variable {R : Set ℝ} (A : Arrangement R)

private theorem approximate (U : ℕ → ℕ → Set ℝ)
    (hb : ∀ n k, MeasurableSet[borel ℝ] (U n k)) :
    ∃ (O : ℕ → ℕ → Set ℝ) (a : OmegaOne), (∀ n k, IsOpen (O n k)) ∧
      ∀ b ≥ a, ∀ d ∈ A.D b, ∀ n k, A.x b + d.val ∈ U n k ↔ A.x b + d.val ∈ O n k := by
  borelize ℝ
  choose O ho he using fun n k ↦ (hb n k).baireMeasurableSet.residualEq_isOpen
  have hx : ∀ᶠ z in residual ℝ, ∀ n k, z ∈ U n k ↔ z ∈ O n k :=
    eventually_countable_forall.mpr fun n ↦
      eventually_countable_forall.mpr fun k ↦ eventuallyEqSet_iff.mp (he n k)
  obtain ⟨a, ha⟩ := A.translated _ hx
  exact ⟨O, a, ho, ha⟩

/-- For a fixed finite set and a fixed tuple size, one entry per row
covers that set together with every sufficiently late tuple of blocks. -/
theorem select_tail (hg : OmegaGamma R) (m : ℕ) (S : Finset ℝ)
    (hs : (S : Set ℝ) ⊆ A.points) (U : ℕ → ℕ → Set ℝ)
    (hb : ∀ n k, MeasurableSet[borel ℝ] (U n k))
    (hc : ∀ n, OmegaCovers (U n) A.points) :
    ∃ f : ℕ → ℕ, ∃ a : OmegaOne, ∀ t : Fin m → OmegaOne, StrictMono t →
      (∀ i, a ≤ t i) → ∃ n, (S : Set ℝ) ⊆ U n (f n) ∧
        ∀ i, A.block (t i) ⊆ U n (f n) := by
  obtain ⟨O, a, ho, ha⟩ := A.approximate U hb
  obtain ⟨B, hbo, hbn, hb'⟩ := repeated_basis (Fin m → ℝ)
  let Q n := admissible R S (U n) (O n) (B n)
  obtain ⟨P, hp, he⟩ := indexed_gamma hg Q (fun _ _ h ↦ h.1)
    (fun n ↦ A.finite_admissible S hs (U n) (O n) (ho n) (hc n) a
      (fun b hab d hd ↦ ha b hab d hd n) (hbo n) (hbn n))
  choose f W hs' hw hn hsub h using fun n ↦ (hp n).2
  obtain ⟨c, hgen⟩ := A.generic m _ (residual_many hb' hw hn hsub)
  refine ⟨f, max a c, fun t hmono ht ↦ ?_⟩
  have hall : ∀ᶠ n in atTop, ∀ i, ∀ d ∈ A.D (t i), d ∈ P n :=
    eventually_all.mpr fun i ↦ (eventually_all_finset _).mpr fun d _ ↦ he d
  obtain ⟨k, hk⟩ := eventually_atTop.1 hall
  obtain ⟨n, hnk, hy⟩ := hgen t hmono (fun i ↦ (le_max_right _ _).trans (ht i)) k
  refine ⟨n, hs' n, fun i ↦ ?_⟩
  rintro _ ⟨d, hd, rfl⟩
  exact (ha _ ((le_max_left _ _).trans (ht i)) _ hd n (f n)).mpr
    (h n _ hy i d (hk n hnk i d hd))

end Arrangement

end TopologyByExample.OpenProblems.Resolved.TranslatedGamma
