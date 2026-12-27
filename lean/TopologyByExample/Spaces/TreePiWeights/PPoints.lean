/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TreePiWeights.Basic
public import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Partitions and pseudointersections for P-points

A failed pseudointersection determines a map to the naturals tending to infinity with
no large set meeting each fibre finitely. The fibres of this map witness the failure of
the indexed partition definition of a P-point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.TreePiWeights

open SetTheory

variable {p : Ultrafilter ℕ}

/-- Every sequence of members has a common lower bound modulo finite sets in the ultrafilter. -/
def Pseudointersections (p : Ultrafilter ℕ) : Prop :=
  ∀ A : ℕ → Set ℕ, (∀ n, A n ∈ p) → ∃ B ∈ p, ∀ n, (B \ A n).Finite

/-- A partition on which every large set has an infinite trace in at least one piece. -/
theorem bad_partition (hf : IsFreeUltrafilter p) (h : ¬Pseudointersections p) :
    ∃ r : ℕ → ℕ, (∀ n, {k | n < r k} ∈ p) ∧
      ∀ B ∈ p, ¬∀ n, (B ∩ {k | r k = n}).Finite := by
  classical
  unfold Pseudointersections at h
  push Not at h
  obtain ⟨A, ha, hA⟩ := h
  have he (k : ℕ) : ∃ n : ℕ, k < n ∨ k ∉ A n := ⟨k + 1, Or.inl (Nat.lt_succ_self _)⟩
  let r (k : ℕ) := Nat.find (he k)
  refine ⟨r, fun n ↦ ?_, fun B hB hb ↦ ?_⟩
  · have ht : {k : ℕ | n < k} ∈ (p : Filter ℕ) :=
      hf (by rw [Nat.cofinite_eq_atTop]; exact eventually_gt_atTop n)
    have hg : (⋂ i ∈ Iic n, A i) ∈ (p : Filter ℕ) :=
      (biInter_mem (finite_Iic n)).mpr (fun i _ ↦ ha i)
    refine mem_of_superset (inter_mem ht hg) ?_
    rintro k ⟨hk, hu⟩
    change n < r k
    by_contra! hr
    rcases Nat.find_spec (he k) with hl | hn
    · exact (not_lt_of_ge hr) (lt_trans hk hl)
    exact hn (mem_iInter₂.mp hu _ (mem_Iic.mpr hr))
  obtain ⟨n, hn⟩ := hA B hB
  apply hn
  refine ((finite_Iic n).biUnion fun i _ ↦ hb i).subset ?_
  rintro k ⟨hk, hm⟩
  exact mem_iUnion₂.mpr ⟨r k, mem_Iic.mpr (Nat.find_min' (he k) (Or.inr hm)), hk, rfl⟩

/-- The indexed partition and pseudointersection formulations agree on free ultrafilters. -/
theorem pPoint_iff (hf : IsFreeUltrafilter p) :
    IsPPointUltrafilter p ↔ Pseudointersections p := by
  constructor
  · intro hp
    by_contra h
    obtain ⟨r, hr, hs⟩ := bad_partition hf h
    let P (n : ℕ) := {k | r k = n}
    have hP : IsIndexedPartition P := by
      refine ⟨eq_univ_of_forall fun k ↦ mem_iUnion.mpr ⟨r k, rfl⟩, ?_⟩
      intro n m hnm
      exact eq_empty_of_forall_notMem fun k hk ↦ hnm (Eq.trans (Eq.symm hk.1) hk.2)
    rcases hp.2 P hP with ⟨n, hn, _⟩ | ⟨B, hb, hu⟩
    · obtain ⟨k, hk, ht⟩ := Filter.nonempty_of_mem
        (inter_mem (show P n ∈ (p : Filter ℕ) from hn) (hr n))
      exact (ne_of_lt ht) (Eq.symm hk)
    exact hs _ hb hu
  intro hp
  refine ⟨hf, fun A hA ↦ ?_⟩
  by_cases h : ∃ n, A n ∈ p
  · obtain ⟨n, hn⟩ := h
    refine Or.inl ⟨n, hn, fun m hm ↦ ?_⟩
    by_contra hmn
    have hu : A m ∩ A n ∈ (p : Filter ℕ) := inter_mem hm hn
    exact Filter.nonempty_of_mem hu |>.ne_empty (hA.2 m n hmn)
  have ha (n : ℕ) : (A n)ᶜ ∈ p := Ultrafilter.compl_mem_iff_notMem.mpr fun hn ↦ h ⟨n, hn⟩
  obtain ⟨B, hb, hu⟩ := hp _ ha
  exact Or.inr ⟨B, hb, fun n ↦ by simpa only [sdiff_compl] using hu n⟩

end TopologyByExample.TreePiWeights
