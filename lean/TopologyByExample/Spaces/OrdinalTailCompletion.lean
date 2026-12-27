/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailAmbient

/-!
# The generated group with a last cut is Lindelöf

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I : Type} [LinearOrder I] [WellFoundedLT I]

theorem lindelof_closed_tails (I : Type) [LinearOrder I] [WellFoundedLT I] :
    LindelofSpace (Row (closedTails I)) := by
  apply isLindelof_univ_iff.mp
  apply isLindelof_of_countable_subcover
  intro J U ho hc
  let p : Row (closedTails I) := ⟨{⊤}, mem_insert _ _⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hc (mem_univ p))
  obtain ⟨K, hk, hu⟩ := RankedP.isOpen_iff.mp (ho _) p hj
  let S : Set I := (↑) ⁻¹' K
  have hs : S.Countable := hk.preimage WithTop.coe_injective
  let F (b : I) (x : Row (starts b)) : Row (closedTails I) :=
    ⟨x.val, tails_sub (starts_sub b x.mem)⟩
  have hl (b : I) : IsLindelof (range (F b)) := by
    have := lindelof_starts b
    exact isLindelof_range (continuous_include ((starts_sub b).trans tails_sub))
  obtain ⟨C, hC, ht⟩ := (hs.isLindelof_biUnion (fun i _ ↦ hl i)).elim_countable_subcover U ho
    (fun x _ ↦ hc (mem_univ x))
  refine ⟨insert j C, hC.insert _, fun x _ ↦ ?_⟩
  by_cases hx : x ∈ box p K
  · exact mem_biUnion (mem_insert _ _) (hu hx)
  have he : x ∈ ⋃ b ∈ S, range (F b) := by
    rcases x.mem with h | ⟨a, ha⟩
    · exact (hx ((show x = p from Row.ext h).symm ▸ mem_box)).elim
    by_contra hn
    apply hx
    intro t ht
    rw [← ha]
    cases t with
    | top => exact iff_of_true (top_mem_tail _) rfl
    | coe i =>
      refine iff_of_false (fun h ↦ hn ?_) WithTop.coe_ne_top
      exact mem_biUnion (show i ∈ S from ht) ⟨⟨x.val, ⟨a, mem_tail.mp h, ha⟩⟩, rfl⟩
  obtain ⟨i, hi, hh⟩ := mem_iUnion₂.mp (ht he)
  exact mem_biUnion (mem_insert_of_mem _ hi) hh

theorem ambient_lindelof (I : Type) [LinearOrder I] [WellFoundedLT I] :
    LindelofSpace (Ambient I) := by
  have := lindelof_closed_tails I
  exact span_lindelof

end TopologyByExample.OrdinalTail
