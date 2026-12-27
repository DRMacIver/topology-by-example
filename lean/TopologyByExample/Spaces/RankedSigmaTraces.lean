/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPLabels

/-!
# A simultaneous bound for traces on countable sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

variable {I J : Type}

/-- The retained indices cover all traces on countable subsets of a common region.
The prescribed support of every retained index lies in that region. -/
theorem trace_hull (a K : J → Set I) (hk : ∀ i, #(K i) ≤ 𝔠) :
    ∃ (M : Set I) (D : Set J), #D ≤ 𝔠 ∧ (∀ j ∈ D, K j ⊆ M) ∧
      ∀ L ∈ parts M, ∀ i, ∃ j ∈ D, Agree (a j) (a i) L := by
  let trace (L : Set I) (i : J) : Set L := {d | d.val ∈ a i}
  let T (L : Set I) := range (trace L)
  have hT (L : Set I) (hl : L.Countable) : #(T L) ≤ 𝔠 := by
    apply (mk_set_le _).trans
    rw [mk_set]
    exact (power_le_power_left two_ne_zero
      (le_aleph0_iff_set_countable.mpr hl)).trans_eq two_power_aleph0
  choose r hr using fun L (t : T L) ↦ show ∃ i, trace L i = t.val from t.property
  let f (L : Set I) := ⋃ t, K (r L t)
  obtain ⟨M, hm, hcl⟩ := closed_hull f fun L hl ↦ family_le (hT L hl) (fun _ ↦ hk _)
  let D := ⋃ L : parts M, range (r L.val)
  refine ⟨M, D, family_le (parts_le hm) (fun L ↦ mk_range_le.trans (hT _ L.property.1)),
    ?_, fun L hl i ↦ ?_⟩
  · intro j hj
    obtain ⟨L, t, rfl⟩ := mem_iUnion.mp hj
    exact (subset_iUnion (fun u ↦ K (r L.val u)) t).trans (hcl _ L.property)
  let t : T L := ⟨trace L i, mem_range_self i⟩
  refine ⟨r L t, mem_iUnion.mpr ⟨⟨L, hl⟩, mem_range_self t⟩, fun d hd ↦ ?_⟩
  exact Set.ext_iff.mp (hr L t) ⟨d, hd⟩

end TopologyByExample.RankedSigma
