/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCantorFusionLimit

/-!
# Relative perfect-set fusion with thin relational images

The complete construction extends a compact countable reserved set to a
perfect compact set with dense prescribed markers. It preserves independence
for a countable closed relation family, avoids prescribed closed obstacles
outside the marker set, and makes every relational image nowhere dense.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.Conj5Cantor

variable {X : Type*} [MetricSpace X] [CompactSpace X] [PerfectSpace X]

/-- Iterating the finite steps gives a relative perfect extension with designated gaps. -/
theorem exists_perfect_extension_with_gaps
    {D T U : Set X} {obstacle : ℕ → Set X} {relations : ℕ → Set (X × X)}
    (hD : Dense D) (hTc : IsCompact T) (hT : T.Countable)
    (hU : IsOpen U) (hTU : T ⊆ U)
    (hBc : ∀ i, IsClosed (obstacle i)) (hB : ∀ i, IsNowhereDense (obstacle i))
    (hTB : ∀ i, T ∩ obstacle i ⊆ D)
    (hRc : ∀ i, IsClosed (relations i))
    (hRs : ∀ i x y, (x, y) ∈ relations i → (y, x) ∈ relations i)
    (hR : ∀ i x, IsNowhereDense {y | (x, y) ∈ relations i})
    (hInd : ∀ i, ∀ x ∈ D ∪ T, ∀ y ∈ D ∪ T, (x, y) ∈ relations i → x = y)
    (target : ℕ → ℕ) (window : ℕ → Set X)
    (hWo : ∀ n, IsOpen (window n)) (hWn : ∀ n, (window n).Nonempty) :
    ∃ P : Set X, IsCompact P ∧ Perfect P ∧ T ⊆ P ∧ P ⊆ U ∧
      P ⊆ closure (D ∩ P) ∧
      (∀ i, ∀ x ∈ P, ∀ y ∈ P, (x, y) ∈ relations i → x = y) ∧
      (∀ i, P ∩ obstacle i ⊆ D) ∧
      ∀ n, ∃ W : Set X, IsOpen W ∧ W.Nonempty ∧ closure W ⊆ window n ∧
        Disjoint (relationImage (relations (target n)) (closure W)) P := by
  classical
  let initial : FusionState D T obstacle 0 :=
    ⟨∅, fun i ↦ Fin.elim0 i, U, hU, by simp,
      by simpa using hTU, fun i ↦ Fin.elim0 i⟩
  have hnext (n : ℕ) (s : FusionState D T obstacle n) :=
    exists_fusionStep hD hTc hT hBc hB hRc hRs hR hInd target window hWo hWn n s
  let next (n : ℕ) (s : FusionState D T obstacle n) := (hnext n s).choose
  let s : ∀ n, FusionState D T obstacle n := Nat.rec initial next
  have hs (n : ℕ) : FusionStep D T relations obstacle target window n (s n) (s (n + 1)) :=
    (hnext n (s n)).choose_spec
  exact exists_fusionLimit hTc hTB s hs

/-- Relative perfect extension with every closed relational image nowhere dense. -/
theorem exists_perfect_relation_extension [Nonempty X]
    {D T U : Set X} {obstacle : ℕ → Set X} {relations : ℕ → Set (X × X)}
    (hD : Dense D) (hTc : IsCompact T) (hT : T.Countable)
    (hU : IsOpen U) (hTU : T ⊆ U)
    (hBc : ∀ i, IsClosed (obstacle i)) (hB : ∀ i, IsNowhereDense (obstacle i))
    (hTB : ∀ i, T ∩ obstacle i ⊆ D)
    (hRc : ∀ i, IsClosed (relations i))
    (hRs : ∀ i x y, (x, y) ∈ relations i → (y, x) ∈ relations i)
    (hR : ∀ i x, IsNowhereDense {y | (x, y) ∈ relations i})
    (hInd : ∀ i, ∀ x ∈ D ∪ T, ∀ y ∈ D ∪ T, (x, y) ∈ relations i → x = y) :
    ∃ P : Set X, IsCompact P ∧ Perfect P ∧ T ⊆ P ∧ P ⊆ U ∧
      P ⊆ closure (D ∩ P) ∧
      (∀ i, ∀ x ∈ P, ∀ y ∈ P, (x, y) ∈ relations i → x = y) ∧
      (∀ i, P ∩ obstacle i ⊆ D) ∧
      ∀ i, IsNowhereDense (relationImage (relations i) P) := by
  obtain ⟨V, hV, _, _⟩ := (isBasis_countableBasis X).exists_nonempty_subset
    (Set.univ_nonempty : (univ : Set X).Nonempty) isOpen_univ
  let : Nonempty (countableBasis X) := ⟨⟨V, hV⟩⟩
  obtain ⟨schedule, hschedule⟩ := exists_surjective_nat (ℕ × countableBasis X)
  let target (n : ℕ) := (schedule n).1
  let window (n : ℕ) := ((schedule n).2 : Set X)
  obtain ⟨P, hPc, hPperfect, hTP, hPU, hPD, hPi, hPB, hgap⟩ :=
    exists_perfect_extension_with_gaps hD hTc hT hU hTU hBc hB hTB hRc hRs hR hInd
      target window (fun n ↦ isOpen_of_mem_countableBasis (schedule n).2.property)
      (fun n ↦ nonempty_of_mem_countableBasis (schedule n).2.property)
  refine ⟨P, hPc, hPperfect, hTP, hPU, hPD, hPi, hPB, ?_⟩
  intro i
  apply (isCompact_relationImage (hRc i) hPc).isClosed.isNowhereDense_iff.mpr
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨V, hV, hxV, hVI⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open
    hx isOpen_interior
  obtain ⟨n, hn⟩ := hschedule (i, ⟨V, hV⟩)
  obtain ⟨W, _, hWn, hWV, hWP⟩ := hgap n
  have hWV' : closure W ⊆ V := by simpa [window, hn] using hWV
  have hWP' : Disjoint (relationImage (relations i) (closure W)) P := by
    simpa [target, hn] using hWP
  obtain ⟨w, hw⟩ := hWn
  obtain ⟨p, hp, hpw⟩ := interior_subset (hVI (hWV' (subset_closure hw)))
  exact disjoint_left.mp hWP' ⟨w, subset_closure hw, hRs i p w hpw⟩ hp

end TopologyByExample.Conj5Cantor
