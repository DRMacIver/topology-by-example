/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPRows
public import TopologyByExample.Spaces.RankedPSizes

/-!
# Recording a countable cylinder across a cut in the coordinates

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

variable {I τ : Type} {F : Set (Set I)} (U : τ → Set (Row F))

/-- Extending two internal tests with negative tests outside a cut `S`. -/
def Records (S P N J : Set I) (i : τ) : Prop :=
  J.Countable ∧ Disjoint J S ∧
    ∀ x, P ⊆ x.val → Disjoint N x.val → Disjoint J x.val → x ∈ U i

/-- For a cut `S` retain one witness of each kind, keeping the new coordinates
and the indices of the cover members separately. -/
theorem record_stage (S : Set I) :
    ∃ (L : Set I) (B : Set τ), (#S ≤ 𝔠 → #L ≤ 𝔠 ∧ #B ≤ 𝔠) ∧
      ∀ P ∈ parts S, ∀ N ∈ parts S, ∀ J i, Records U S P N J i →
        ∃ K ⊆ L, ∃ j ∈ B, Records U S P N K j := by
  let T := {t : parts S × parts S | ∃ J i, Records U S t.1.val t.2.val J i}
  choose J i h using fun t : T ↦ t.property
  refine ⟨⋃ t, J t, range i, fun hs ↦ ?_, fun P hp N hn K j ht ↦ ?_⟩
  · have hT : #T ≤ 𝔠 := by
      apply (mk_set_le T).trans
      simp only [mk_prod, lift_id]
      exact (mul_le_mul' (parts_le hs) (parts_le hs)).trans_eq (mul_eq_self aleph0_le_continuum)
    exact ⟨family_le hT (fun t ↦ countable_le (h t).1), mk_range_le.trans hT⟩
  let t : T := ⟨(⟨P, hp⟩, ⟨N, hn⟩), K, j, ht⟩
  exact ⟨J t, subset_iUnion _ t, i t, mem_range_self _, h t⟩

theorem record_test {S : Set I} {y : Row F}
    {K : Set I} (hk : K.Countable) {i : τ} (hi : box y K ⊆ U i) :
    Records U S (K ∩ y.val) ((K ∩ S) \ y.val) (K \ S) i := by
  refine ⟨hk.mono sdiff_subset, disjoint_sdiff_left, ?_⟩
  intro x hp hn hj
  apply hi
  intro d hd
  refine ⟨fun hx ↦ ?_, fun hy ↦ hp ⟨hd, hy⟩⟩
  by_contra hy
  by_cases hd' : d ∈ S
  · exact Set.disjoint_left.mp hn ⟨⟨hd, hd'⟩, hy⟩ hx
  exact Set.disjoint_left.mp hj ⟨hd, hd'⟩ hx

end TopologyByExample.RankedP
