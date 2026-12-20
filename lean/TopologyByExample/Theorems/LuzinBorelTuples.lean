/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinBorelChoice
public import TopologyByExample.Theorems.LuzinPairBasic
import Mathlib.Data.Finset.Sort
import Mathlib.Data.Nat.Pairing

/-!
# Choosing Borel sets covering finite tuples from a sequence

If all sufficiently late increasing tuples of each length belong to
every prescribed residual set, then the range has single selection for
countable finite-subset covers by ambient Borel sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.LuzinPair

open Set Filter TopologicalSpace
open scoped MeasureTheory
open LuzinGeneric

variable {X : Type} [TopologicalSpace X] [SecondCountableTopology X] {x : OmegaOne → X}

private theorem select_tail (h : TailGeneric x) (m : ℕ) (S : Finset X)
    (hs : (S : Set X) ⊆ range x) (U : ℕ → ℕ → Set X)
    (hb : ∀ n k, MeasurableSet[borel X] (U n k))
    (hc : ∀ n, OmegaCovers (U n) (range x)) :
    ∃ f : ℕ → ℕ, ∃ a : OmegaOne, ∀ t : Fin m → OmegaOne, StrictMono t →
      (∀ i, a ≤ t i) → ∃ n, (S : Set X) ⊆ U n (f n) ∧ ∀ i, x (t i) ∈ U n (f n) := by
  let V (n k : ℕ) : Set (Fin m → X) :=
    {t | (S : Set X) ⊆ U n k ∧ ∀ i, t i ∈ U n k}
  have hv (n k) : MeasurableSet[borel (Fin m → X)] (V n k) := by
    have he : V n k = {_t | (S : Set X) ⊆ U n k} ∩ ⋂ i : Fin m,
        {t : Fin m → X | t i ∈ U n k} := by ext; simp [V]
    rw [he]
    exact (MeasurableSet.const _).inter
      (MeasurableSet.iInter fun i ↦ (continuous_apply i).borel_measurable (hb n k))
  obtain ⟨f, hf⟩ := residual_choice V hv
  obtain ⟨a, ha⟩ := h m _ hf
  refine ⟨f, a, fun t ht hlate ↦ ha t ht hlate ?_⟩
  intro n
  have hfin := S.finite_toSet.union (finite_range (x ∘ t))
  obtain ⟨k, hk⟩ := hc n hfin.toFinset (by
    rw [hfin.coe_toFinset]
    exact union_subset hs (range_comp_subset_range _ _))
  rw [hfin.coe_toFinset] at hk
  exact ⟨k, subset_union_left.trans hk, fun i ↦ hk (.inr (mem_range_self i))⟩

/-- One entry per row suffices to cover any fixed finite set in the range
together with all increasing tuples of a specified length. -/
theorem TailGeneric.select_tuples (h : TailGeneric x) (m : ℕ) (S : Finset X)
    (hs : (S : Set X) ⊆ range x) (U : ℕ → ℕ → Set X)
    (hb : ∀ n k, MeasurableSet[borel X] (U n k))
    (hc : ∀ n, OmegaCovers (U n) (range x)) :
    ∃ f : ℕ → ℕ, ∀ t : Fin m → OmegaOne, StrictMono t →
      ∃ n, (S : Set X) ⊆ U n (f n) ∧ ∀ i, x (t i) ∈ U n (f n) := by
  classical
  induction m generalizing S U with
  | zero =>
    obtain ⟨k, hk⟩ := hc 0 S hs
    exact ⟨fun _ ↦ k, fun _ _ ↦ ⟨0, hk, fun i ↦ i.elim0⟩⟩
  | succ m ih =>
    obtain ⟨f, a, hf⟩ := select_tail h (m + 1) S hs (fun n ↦ U (Nat.pair 0 n))
      (fun n ↦ hb _) (fun n ↦ hc _)
    let : Countable (Iic a) := (OmegaOne.countable_Iic a).to_subtype
    let : Nonempty (Iic a) := ⟨⟨a, self_mem_Iic⟩⟩
    obtain ⟨e, he⟩ := exists_surjective_nat (Iic a)
    choose g hg using fun j : ℕ ↦ ih (insert (x (e j)) S)
      (by rw [Finset.coe_insert]; exact insert_subset (mem_range_self _) hs)
      (fun n ↦ U (Nat.pair (j + 1) n)) (fun n ↦ hb _) (fun n ↦ hc _)
    let v : ℕ → ℕ → ℕ := fun i ↦ Nat.casesOn (motive := fun _ ↦ ℕ → ℕ) i f g
    refine ⟨fun n ↦ v n.unpair.1 n.unpair.2, fun t ht ↦ ?_⟩
    rcases le_total a (t 0) with ha | ha
    · obtain ⟨n, hn⟩ := hf t ht (fun i ↦ ha.trans (ht.monotone (Fin.zero_le i)))
      exact ⟨Nat.pair 0 n, by simp only [Nat.unpair_pair]; exact hn⟩
    obtain ⟨j, hj⟩ := he ⟨t 0, ha⟩
    have ht' : StrictMono (t ∘ Fin.succ) := fun _ _ hlt ↦ ht (Fin.succ_lt_succ_iff.mpr hlt)
    obtain ⟨n, hsub, hn⟩ := hg j (t ∘ Fin.succ) ht'
    rw [hj, Finset.coe_insert] at hsub
    refine ⟨Nat.pair (j + 1) n, ?_⟩
    simp only [Nat.unpair_pair]
    exact ⟨(subset_insert _ _).trans hsub, Fin.cases (hsub (mem_insert _ _)) hn⟩

/-- A sequence of countable families of ambient Borel sets, each covering
every finite subset of the range, has a selection with the same property. -/
theorem TailGeneric.select_borel (h : TailGeneric x) (U : ℕ → ℕ → Set X)
    (hb : ∀ n k, MeasurableSet[borel X] (U n k))
    (hc : ∀ n, OmegaCovers (U n) (range x)) :
    ∃ f : ℕ → ℕ, OmegaCovers (fun n ↦ U n (f n)) (range x) := by
  classical
  choose f hf using fun m ↦ h.select_tuples m ∅ (by simp) (fun n ↦ U (Nat.pair m n))
    (fun n ↦ hb _) (fun n ↦ hc _)
  refine ⟨fun n ↦ f n.unpair.1 n.unpair.2, fun S hs ↦ ?_⟩
  choose a ha using fun y : S ↦ hs y.property
  let F := (finite_range a).toFinset
  obtain ⟨n, -, hn⟩ := hf F.card (F.orderEmbOfFin rfl) (F.orderEmbOfFin rfl).strictMono
  refine ⟨Nat.pair F.card n, ?_⟩
  simp only [Nat.unpair_pair]
  intro y hy
  have hay : a ⟨y, hy⟩ ∈ range (F.orderEmbOfFin rfl) := by
    rw [Finset.range_orderEmbOfFin]
    exact (finite_range a).mem_toFinset.mpr (mem_range_self _)
  obtain ⟨i, hi⟩ := hay
  have he : x (F.orderEmbOfFin rfl i) = y := (congrArg x hi).trans (ha ⟨y, hy⟩)
  exact he ▸ hn i

end TopologyByExample.LuzinPair
