/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelSquare.TupleTail
import Mathlib.Data.Finset.Sort

/-!
# Selecting for arbitrary finite sets of translates

Reserve rows for each early initial block and use the tuple induction on
the remaining blocks, as in the selection argument for generic sequences.
A final partition of the rows handles all lengths at once.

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

/-- Cover a fixed finite subset together with any increasing tuple of
blocks of the prescribed length. -/
theorem select_tuples (hg : OmegaGamma R) (m : ℕ) (S : Finset ℝ)
    (hs : (S : Set ℝ) ⊆ A.points) (U : ℕ → ℕ → Set ℝ)
    (hb : ∀ n k, MeasurableSet[borel ℝ] (U n k))
    (hc : ∀ n, OmegaCovers (U n) A.points) :
    ∃ f : ℕ → ℕ, ∀ t : Fin m → OmegaOne, StrictMono t →
      ∃ n, (S : Set ℝ) ⊆ U n (f n) ∧ ∀ i, A.block (t i) ⊆ U n (f n) := by
  classical
  induction m generalizing S U with
  | zero =>
    obtain ⟨k, hk⟩ := hc 0 S hs
    exact ⟨fun _ ↦ k, fun _ _ ↦ ⟨0, hk, fun i ↦ i.elim0⟩⟩
  | succ m ih =>
    obtain ⟨f, a, hf⟩ := A.select_tail hg (m + 1) S hs (fun n ↦ U (Nat.pair 0 n))
      (fun n ↦ hb _) (fun n ↦ hc _)
    let : Countable (Iic a) := (OmegaOne.countable_Iic a).to_subtype
    let : Nonempty (Iic a) := ⟨⟨a, self_mem_Iic⟩⟩
    obtain ⟨e, he⟩ := exists_surjective_nat (Iic a)
    let T (j : ℕ) := S.finite_toSet.union (A.finite_block (e j))
    choose g hg' using fun j : ℕ ↦ ih (T j).toFinset
      (by rw [(T j).coe_toFinset]; exact union_subset hs (A.block_subset _))
      (fun n ↦ U (Nat.pair (j + 1) n)) (fun n ↦ hb _) (fun n ↦ hc _)
    let v : ℕ → ℕ → ℕ := fun i ↦ Nat.casesOn (motive := fun _ ↦ ℕ → ℕ) i f g
    refine ⟨fun n ↦ v n.unpair.1 n.unpair.2, fun t ht ↦ ?_⟩
    rcases le_total a (t 0) with ha | ha
    · obtain ⟨n, hn⟩ := hf t ht (fun i ↦ ha.trans (ht.monotone (Fin.zero_le i)))
      exact ⟨Nat.pair 0 n, by simp only [Nat.unpair_pair]; exact hn⟩
    obtain ⟨j, hj⟩ := he ⟨t 0, ha⟩
    have ht' : StrictMono (t ∘ Fin.succ) := fun _ _ hlt ↦ ht (Fin.succ_lt_succ_iff.mpr hlt)
    obtain ⟨n, hsub, hn⟩ := hg' j (t ∘ Fin.succ) ht'
    rw [(T j).coe_toFinset, hj] at hsub
    refine ⟨Nat.pair (j + 1) n, ?_⟩
    simp only [Nat.unpair_pair]
    exact ⟨subset_union_left.trans hsub, Fin.cases (subset_union_right.trans hsub) hn⟩

/-- For countable Borel families covering finite subsets of the resulting
set of points, one member from each family suffices. -/
theorem select_borel (hg : OmegaGamma R) (U : ℕ → ℕ → Set ℝ)
    (hb : ∀ n k, MeasurableSet[borel ℝ] (U n k))
    (hc : ∀ n, OmegaCovers (U n) A.points) :
    ∃ f : ℕ → ℕ, OmegaCovers (fun n ↦ U n (f n)) A.points := by
  classical
  choose f hf using fun m ↦ A.select_tuples hg m ∅ (by simp) (fun n ↦ U (Nat.pair m n))
    (fun n ↦ hb _) (fun n ↦ hc _)
  refine ⟨fun n ↦ f n.unpair.1 n.unpair.2, fun S hs ↦ ?_⟩
  choose a ha using fun y : S ↦ mem_iUnion.mp (hs y.property)
  let F := (finite_range a).toFinset
  obtain ⟨n, -, hn⟩ := hf F.card (F.orderEmbOfFin rfl) (F.orderEmbOfFin rfl).strictMono
  refine ⟨Nat.pair F.card n, ?_⟩
  simp only [Nat.unpair_pair]
  intro y hy
  have hay : a ⟨y, hy⟩ ∈ range (F.orderEmbOfFin rfl) := by
    rw [Finset.range_orderEmbOfFin]
    exact (finite_range a).mem_toFinset.mpr (mem_range_self _)
  obtain ⟨i, hi⟩ := hay
  apply hn i
  rw [hi]
  exact ha ⟨y, hy⟩

end Arrangement

end TopologyByExample.OpenProblems.Resolved.TranslatedGamma
