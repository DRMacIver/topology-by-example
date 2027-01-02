/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaQuotients.CountableTips
public import TopologyByExample.Theorems.AlphaQuotients.Nowhere
import all TopologyByExample.Spaces.PsiPartitions

/-!
# Trimming a countable list of tips

Pseudonormality is equivalent to cutting the listed traces to tails
that eventually miss every single trace. In the compactification
the resulting tails converge uniformly to infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PsiPartitions.Data

open Alpha Alpha.Orthogonal

variable {I : Type} (A : Data I) {k : Kind} {S : Set I}


/-- On each injective list, choose tails escaping every trace. -/
def EscapingTails : Prop :=
  ∀ e : ℕ → I, Injective e → ∃ g : ℕ → ℕ, (∀ n, n ≤ g n) ∧
    ∀ i, ∀ᶠ n in atTop, ∀ k ∈ A.trace (e n), g n < k → k ∉ A.trace i

/-- A partitioner for a list gives the simultaneous cuts. -/
theorem escaping_of_pseudonormal (hp : PseudonormalSpace A.Space) :
    A.EscapingTails := by
  intro e he
  obtain ⟨Z, hz⟩ := A.pseudonormalSpace_iff.mp hp _ (countable_range e)
  have h (n) : ∃ m, ∀ k ∈ A.trace (e n), m < k →
      k ∈ Z ∧ ∀ j < n, k ∉ A.trace (e j) := by
    have hf := (finite_Iio n).biUnion (t := fun j ↦ A.trace (e n) ∩ A.trace (e j))
      fun j hj ↦ A.finite (he.ne (ne_of_gt hj))
    obtain ⟨m, hm⟩ := ((hz.1 (e n) (mem_range_self _)).union hf).bddAbove
    exact ⟨m, fun _ hk h' ↦ ⟨by_contra fun hn ↦ h'.not_ge (hm (.inl ⟨hk, hn⟩)),
      fun j hj hj' ↦ h'.not_ge (hm (.inr (mem_iUnion₂.mpr ⟨j, hj, hk, hj'⟩)))⟩⟩
  choose b hb using h
  refine ⟨fun n ↦ max n (b n), fun n ↦ le_max_left _ _, fun i ↦ ?_⟩
  by_cases hi : i ∈ range e
  · obtain ⟨j, rfl⟩ := hi
    filter_upwards [eventually_gt_atTop j] with n hn k hk hm
    exact (hb n k hk ((le_max_right _ _).trans_lt hm)).2 j hn
  obtain ⟨m, hm⟩ := (hz.2 i hi).bddAbove
  filter_upwards [eventually_ge_atTop m] with n hn k hk h' hi'
  exact h'.not_ge ((hm ⟨hi', (hb n k hk ((le_max_right _ _).trans_lt h')).1⟩).trans
    (hn.trans (le_max_left _ _)))

/-- Conversely the union of the trimmed tails is a partitioner. -/
theorem pseudonormal_of_escaping (h : A.EscapingTails) : PseudonormalSpace A.Space := by
  apply A.pseudonormalSpace_iff.mpr
  intro S hc
  by_cases hf : S.Finite
  · refine ⟨⋃ i ∈ S, A.trace i, fun i hi ↦ ?_, fun i hi ↦ ?_⟩
    · exact finite_empty.subset fun _ hz ↦ (hz.2 (mem_iUnion₂.mpr ⟨i, hi, hz.1⟩)).elim
    rw [inter_iUnion]
    simp_rw [inter_iUnion]
    exact hf.biUnion fun j hj ↦ A.finite (fun he ↦ hi (he ▸ hj))
  have : Countable S := hc
  have : Infinite S := (show S.Infinite from hf).to_subtype
  obtain ⟨d⟩ : Nonempty (ℕ ≃ S) :=
    Cardinal.eq.mp (Cardinal.mk_nat.trans (Cardinal.mk_eq_aleph0 _).symm)
  let e := Subtype.val ∘ d
  obtain ⟨g, -, hg⟩ := h e (Subtype.val_injective.comp d.injective)
  let Z := ⋃ n, A.trace (e n) ∩ Ioi (g n)
  refine ⟨Z, fun i hi ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨n, hn⟩ := d.surjective ⟨i, hi⟩
    have he : e n = i := congrArg Subtype.val hn
    refine (finite_Iic (g n)).subset fun k hk ↦ mem_Iic.mpr (le_of_not_gt fun hh ↦ ?_)
    exact hk.2 (mem_iUnion.mpr ⟨n, he.symm ▸ hk.1, hh⟩)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hg i)
  have hf' := (finite_Iio N).biUnion (t := fun n ↦ A.trace i ∩ A.trace (e n))
    fun n _ ↦ A.finite (fun he ↦ hi (he ▸ (d n).property))
  refine hf'.subset fun k hk ↦ ?_
  obtain ⟨n, hn, hm⟩ := mem_iUnion.mp hk.2
  exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge fun h' ↦ hN n h' k hn hm hk.1, hk.1, hn⟩

end TopologyByExample.PsiPartitions.Data
