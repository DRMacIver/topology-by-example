/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.Theorems.MillerProductPrinciples
import TopologyByExample.OpenProblems.Resolved.MillerImages.Compression
import TopologyByExample.Theorems.MillerCardinals
import all TopologyByExample.OpenProblems.Resolved.MillerUltrafilters
import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Irresolvable spaces in the Miller model

The dense subsets of an irresolvable space generate a proper filter. For a countable
crowded T₁ space, selecting dense diagonals from cofinite sets would make this filter rapid.
In the Miller model the grouping and reaping principles would then give a dominating
family of size at most ℵ₁. This settles the positive consistency direction of TBE-OP-1754.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.MillerIrresolvable

noncomputable section

open Opit2Ch01To17 SelectionPrinciples MillerUltrafilters

variable {X : Type} [TopologicalSpace X]

/-- Colour in two colours so every open set missing the interior of the common
intersection sees both colours. -/
private theorem colour (F : Finset (Set X)) (hF : ∀ D ∈ F, Dense D) :
    ∃ A B : Set X, Disjoint A B ∧ ∀ O, IsOpen O → O.Nonempty →
      (O ∩ A).Nonempty ∧ (O ∩ B).Nonempty ∨
      ∃ W ⊆ O, IsOpen W ∧ W.Nonempty ∧ ∀ D ∈ F, W ⊆ D := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    exact ⟨∅, ∅, disjoint_empty _, fun O ho hn ↦ .inr ⟨O, Subset.rfl, ho, hn, by simp⟩⟩
  | @insert D F _ ih =>
    obtain ⟨A, B, hd, h⟩ := ih (fun E he ↦ hF E (Finset.mem_insert_of_mem he))
    let C := interior {x | ∀ E ∈ F, x ∈ E}
    refine ⟨(A \ C) ∪ (C ∩ D), (B \ C) ∪ (C \ D), ?_, fun O ho hn ↦ ?_⟩
    · rw [disjoint_left] at hd ⊢
      rintro x (⟨ha, hc⟩ | ⟨hc, hd'⟩) (⟨hb, hc'⟩ | ⟨hc', hd''⟩)
      · exact hd ha hb
      · exact hc hc'
      · exact hc' hc
      · exact hd'' hd'
    by_cases hi : (O ∩ C).Nonempty
    · have hop : IsOpen (O ∩ C) := ho.inter isOpen_interior
      by_cases hsub : O ∩ C ⊆ D
      · refine .inr ⟨O ∩ C, inter_subset_left, hop, hi, fun E he x hx ↦ ?_⟩
        rcases Finset.mem_insert.mp he with rfl | hE
        · exact hsub hx
        · exact (interior_subset hx.2 : ∀ E ∈ F, x ∈ E) E hE
      · obtain ⟨x, ⟨hxo, hxc⟩, hxd⟩ := Set.not_subset.mp hsub
        obtain ⟨y, ⟨hyo, hyc⟩, hyd⟩ := dense_iff_inter_open.mp
          (hF D (Finset.mem_insert_self _ _)) _ hop hi
        exact .inl ⟨⟨y, hyo, .inr ⟨hyc, hyd⟩⟩, ⟨x, hxo, .inr ⟨hxc, hxd⟩⟩⟩
    · rcases h O ho hn with ⟨⟨x, hxo, hxa⟩, ⟨y, hyo, hyb⟩⟩ | ⟨W, hw, hwo, ⟨x, hx⟩, hwF⟩
      · exact .inl ⟨⟨x, hxo, .inl ⟨hxa, fun hc ↦ hi ⟨x, hxo, hc⟩⟩⟩,
          ⟨y, hyo, .inl ⟨hyb, fun hc ↦ hi ⟨y, hyo, hc⟩⟩⟩⟩
      · have hWC : W ⊆ C := interior_maximal (fun y hy E he ↦ hwF E he hy) hwo
        exact (hi ⟨x, hw hx, hWC hx⟩).elim

/-- All dense sets in an irresolvable space belong to a common ultrafilter. -/
private theorem dense_ultrafilter (hirr : ¬ IsResolvableSpace X) :
    ∃ U : Ultrafilter X, ∀ D : Set X, Dense D → D ∈ U := by
  refine Ultrafilter.exists_ultrafilter_of_finite_inter_nonempty {D : Set X | Dense D} ?_
  intro F hF
  obtain ⟨A, B, hd, h⟩ := colour F (fun _ he ↦ hF he)
  by_contra hnone
  have hboth (O : Set X) (ho : IsOpen O) (hn : O.Nonempty) :
      (O ∩ A).Nonempty ∧ (O ∩ B).Nonempty := by
    refine (h O ho hn).resolve_right ?_
    rintro ⟨W, -, -, ⟨x, hx⟩, hw⟩
    exact hnone ⟨x, mem_sInter.mpr fun E he ↦ hw E he hx⟩
  exact hirr ⟨A, B, dense_iff_inter_open.mpr fun O ho hn ↦ (hboth O ho hn).1,
    dense_iff_inter_open.mpr fun O ho hn ↦ (hboth O ho hn).2, hd⟩

private theorem dense_preimage [T1Space X] (hc : IsCrowded X)
    {e : X → ℕ} (he : Function.Injective e) {s : Set ℕ} (hs : s ∈ cofinite) :
    Dense (e ⁻¹' s) := by
  refine dense_iff_inter_open.mpr fun O ho hn ↦ ?_
  by_contra h
  have hfin : O.Finite := ((mem_cofinite.mp hs).preimage he.injOn).subset
    fun x hx hxs ↦ h ⟨x, hx, hxs⟩
  obtain ⟨x, -, hx⟩ := exists_isOpen_singleton_of_isOpen_finite hfin hn ho
  exact hc x hx

/-- Thin out the cuts so each consecutive pair encloses a point of `b`. -/
private theorem cuts {c b : Set ℕ} (hc : c.Infinite) (hb : b.Infinite) :
    ∃ p q : ℕ → ℕ, ∀ i, p i ∈ c ∧ q i ∈ b ∧ p i < q i ∧ q i < p (i + 1) := by
  choose f hf hf' using fun n : ℕ ↦ hb.exists_gt n
  choose t ht ht' using fun n : ℕ ↦ hc.exists_gt n
  let p : ℕ → ℕ := Nat.rec (t 0) (fun _ a ↦ t (f a))
  refine ⟨p, f ∘ p, fun i ↦ ⟨?_, hf _, hf' _, ht' _⟩⟩
  cases i
  · exact ht 0
  · exact ht _

private theorem exists_predecessor {j : ℕ → ℕ} (hj : Function.Injective j) (n : ℕ) :
    ∃ i ≤ n, n ≤ j i := by
  by_contra! h
  have hs : (Finset.range (n + 1)).image j ⊆ Finset.range n := by
    intro m hm
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hm
    exact Finset.mem_range.mpr (h i (Nat.le_of_lt_succ (Finset.mem_range.mp hi)))
  have hk := Finset.card_le_card hs
  rw [Finset.card_image_of_injective _ hj, Finset.card_range, Finset.card_range] at hk
  exact Nat.not_succ_le_self n hk

/-- In the Miller model no free ultrafilter contains the ranges of sequences
growing at arbitrarily prescribed rates. -/
public theorem not_rapid (hr : MillerReaping) (hg : MillerGrouping)
    {U : Ultrafilter ℕ} (hU : (U : Filter ℕ) ≤ cofinite) :
    ¬ (∀ g : ℕ → ℕ, ∃ d : ℕ → ℕ, range d ∈ U ∧ ∀ n, g n ≤ d n) := by
  classical
  intro hrapid
  obtain ⟨c, hc, B, hB, hi, h⟩ := exists_compression hr hg hU
  choose p q hp using fun b : B ↦ cuts hc (hi b.val b.property)
  let P (b : B) (n : ℕ) := p b (n + 1)
  apply hg.lt_dominatingNumber.not_ge
  refine (csInf_le' ?_ : CardinalCharacteristics.dominatingNumber ≤ #(range P)).trans
    (mk_range_le.trans hB)
  refine ⟨range P, fun g ↦ ?_, rfl⟩
  obtain ⟨d, hd, hdg⟩ := hrapid (fun n ↦ (Finset.range (n + 1)).sup g)
  obtain ⟨a, ha, hsub⟩ := h _ hd
  let b : B := ⟨a, ha⟩
  have hchoice (i : ℕ) : ∃ j, p b i ≤ d j ∧ d j < p b (i + 1) := by
    obtain ⟨hpc, hqb, hpq, hqp⟩ := hp b i
    obtain ⟨_, ⟨j, rfl⟩, hnear⟩ := hsub hqb
    exact ⟨j, (hnear _ hpc).mpr hpq.le,
      not_le.mp fun he ↦ hqp.not_ge ((hnear _ (hp b (i + 1)).1).mp he)⟩
  choose j hlow hhigh using hchoice
  have hstrict : StrictMono (d ∘ j) := strictMono_nat_of_lt_succ fun i ↦
    (hhigh i).trans_le (hlow (i + 1))
  have hj : Function.Injective j := fun _ _ he ↦ hstrict.injective (congrArg d he)
  have hmono : StrictMono (p b) := strictMono_nat_of_lt_succ fun i ↦
    (hlow i).trans_lt (hhigh i)
  refine ⟨P b, mem_range_self _, .of_forall fun n ↦ ?_⟩
  obtain ⟨i, hi, hji⟩ := exists_predecessor hj n
  have hgi : g n ≤ d (j i) :=
    (Finset.le_sup (Finset.mem_range.mpr (Nat.lt_succ_of_le hji))).trans (hdg (j i))
  exact (hgi.trans (hhigh i).le).trans (hmono.monotone (Nat.succ_le_succ hi))

/-- TBE-OP-1754 holds under Miller's principles. The dense selection principle
already fails for sequences of cofinite dense sets. -/
public theorem op1754_of_miller (hm : MillerPrinciples) :
    ScheepersCountableIrresolvableS1DDGameEquivalence := by
  intro X _ hcount _ hT hc hirr
  constructor
  · intro hsel
    obtain ⟨U, hu⟩ := dense_ultrafilter hirr
    obtain ⟨e, he⟩ := Countable.exists_injective_nat X
    have hfree : (U.map e : Filter ℕ) ≤ cofinite := fun s hs ↦
      Ultrafilter.mem_map.mpr (hu _ (dense_preimage hc he hs))
    exfalso
    refine not_rapid hm.1 hm.2.1 hfree fun g ↦ ?_
    have hdense (n) : Dense (e ⁻¹' Ici (g n)) := dense_preimage hc he
      (mem_cofinite.mpr (by rw [compl_Ici]; exact finite_Iio _))
    obtain ⟨d, hd, hd'⟩ := hsel _ hdense
    refine ⟨e ∘ d, Ultrafilter.mem_map.mpr (mem_of_superset (hu _ hd') ?_), hd⟩
    rintro _ ⟨i, rfl⟩
    exact mem_range_self i
  · intro hn D hD
    by_contra h
    exact hn ⟨fun n _ ↦ D n, fun n _ ↦ hD n, fun t ht hd ↦ h ⟨t, ht, hd⟩⟩

end

end TopologyByExample.OpenProblems.Resolved.MillerIrresolvable
