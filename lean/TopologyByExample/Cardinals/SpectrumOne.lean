/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpectrumFull
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Exactly one intermediate cardinal above the singular density

Bounding countable powers above the continuum by the second successor
rules out the four first-countable orders with two distinct levels
strictly between density and cardinality. If the bound is attained at
ℵ_ω and the simultaneous construction is available, every other candidate
is realised.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal
open scoped Ordinal

namespace TopologyByExample.Cardinals

universe u

/-- Above the continuum, countable powers are at most double successors. -/
def DoubleCountablePowerBound : Prop :=
  ∀ κ : Cardinal.{u}, 𝔠 < κ → κ ^ ℵ₀ ≤ Order.succ (Order.succ κ)

namespace Coverage

/-- Any one of these four orders requires a countable power strictly
greater than the second successor of its density. -/
theorem doubleSuccObstructions_gap {r : Rank8} (hr : r ∈ doubleSuccObstructions)
    (X : Type) [TopologicalSpace X] [T2Space X] (he : denseRank8 (classicEightVec X) = r) :
    𝔠 < density X ∧ Order.succ (Order.succ (density X)) < density X ^ ℵ₀ := by
  subst r
  let v := classicEightVec X
  obtain ⟨hχ, hd, -⟩ := of_decide_eq_true (List.mem_filter.mp
    (doubleSuccObstructions_subset hr)).2
  have hχ' : character X = ℵ₀ := (denseRankCoord_eq_iff v 6 0).mp hχ
  have hd' : 𝔠 < density X := (denseRankCoord_lt_iff v 1 3).mp hd
  have hgap : doubleSuccObstructions.all (fun r ↦ decide (r.d + 2 < r.card)) = true := by
    decide +kernel
  have hg : denseRankCoord v 3 + 2 < denseRankCoord v 7 :=
    of_decide_eq_true (List.all_eq_true.mp hgap _ hr)
  obtain ⟨i, hi⟩ := denseRankCoord_surj_below v _ 7 rfl
    (show denseRankCoord v 3 + 1 < denseRankCoord v 7 from by omega)
  obtain ⟨j, hj⟩ := denseRankCoord_surj_below v _ 7 rfl hg
  have h₁ : density X < v i := (denseRankCoord_lt_iff v 3 i).mp (by omega)
  have h₂ : v i < v j := (denseRankCoord_lt_iff v i j).mp (by omega)
  have h₃ : v j < card X := (denseRankCoord_lt_iff v j 7).mp (by omega)
  have hcard := card_le_density_pow_character X
  rw [hχ'] at hcard
  exact ⟨hd', (Order.succ_le_of_lt ((Order.succ_le_of_lt h₁).trans_lt h₂)).trans_lt
    (h₃.trans_le hcard)⟩

theorem doubleSuccObstructions_not_realised (h : DoubleCountablePowerBound.{0}) {r : Rank8}
    (hr : r ∈ doubleSuccObstructions) : ¬ Realised r := by
  rintro ⟨X, _, _, _, he⟩
  obtain ⟨hd, hg⟩ := doubleSuccObstructions_gap hr X he
  exact hg.not_ge (h _ hd)

private theorem remaining {r : Rank8} (ha : r ∈ zfcCandidates)
    (hn : r ∉ doubleSuccObstructions) : r ∈ schCandidates ++ singleSuccObstructions := by
  apply List.mem_append.mpr
  by_cases hb : r.violatesSch = true
  · have hr : r ∈ schObstructions := List.mem_filter.mpr ⟨ha, hb⟩
    exact Or.inr ((List.mem_append.mp (schObstructions_partition.mem_iff.mp hr)).resolve_right hn)
  exact Or.inl (List.mem_filter.mpr ⟨ha, by simp [hb]⟩)

/-- The second-successor bound permits at most 2850 orders. -/
theorem one_step_upper (h : DoubleCountablePowerBound.{0}) : realisedRows.ncard ≤ 2850 := by
  let l := schCandidates ++ singleSuccObstructions
  have hmem (X : Type) [TopologicalSpace X] [T2Space X] : denseRank8 (classicEightVec X) ∈ l := by
    refine remaining (denseRank8_mem_zfcCandidates X) ?_
    intro hr
    obtain ⟨hd, hg⟩ := doubleSuccObstructions_gap hr X rfl
    exact hg.not_ge (h _ hd)
  calc
    realisedRows.ncard ≤ ((l.map Rank8.row).toFinset : Set (Fin 40 → Bool)).ncard :=
      Set.ncard_le_ncard (realisedRows_subset_list l (fun X ↦ hmem X)) (Finset.finite_toSet _)
    _ = (l.map Rank8.row).toFinset.card := Set.ncard_coe_finset _
    _ ≤ (l.map Rank8.row).length := List.toFinset_card_le _
    _ = 2850 := by
      rw [List.length_map, List.length_append, schCandidates_length, singleSuccObstructions_length]

/-- A countable power at ℵ_ω strictly above its successor and the uniform
double-successor bound give the exact intermediate count. -/
theorem one_step_classification (h : SpectrumHyp)
    (hg : Order.succ (aleph.{0} ω) < (aleph.{0} ω) ^ ℵ₀)
    (hb : DoubleCountablePowerBound.{0}) :
    realisedRows.ncard = 2850 ∧ ∀ r : Rank8, Realised r ↔
      r ∈ zfcCandidates ∧ r ∉ doubleSuccObstructions := by
  refine ⟨le_antisymm (one_step_upper hb) (one_step_lower h hg), fun r ↦ ⟨?_, ?_⟩⟩
  · intro hr
    refine ⟨?_, fun hx ↦ doubleSuccObstructions_not_realised hb hx hr⟩
    obtain ⟨X, _, _, _, rfl⟩ := hr
    exact denseRank8_mem_zfcCandidates X
  rintro ⟨hv, hn⟩
  rcases List.mem_append.mp (remaining hv hn) with hr | hr
  · exact spectrum_complete h hr
  exact singleSuccObstructions_realised h.2.2.2.some (continuum_interval_of_seven h.1) hg hr

assert_standard_axioms doubleSuccObstructions_gap
assert_standard_axioms one_step_upper
assert_standard_axioms one_step_classification

end Coverage
end TopologyByExample.Cardinals
