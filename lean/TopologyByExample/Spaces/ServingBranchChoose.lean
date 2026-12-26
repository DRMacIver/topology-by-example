/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ServingBranchPairs
import all TopologyByExample.Spaces.SplitBranchStep
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Order.Filter.AtTopBot.Finset

/-!
# A detecting branch covered by each prescribed family

The prescribed families are countably many. Choose one point of the lower
part and one of the upper part at each step, using growing finite lists
of old branches and points to avoid repetitions and keep intersections finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.ServingBranch

open SplitBranch

variable {X : Type} [Levels X] [Countable X] {S : Set (Branch X)} {K : Set X} {t : ℝ}

private theorem choose_sequence (h : Supply S K t) (hc : S.Countable)
    {D : ℕ → Set (Set X)} (hd : ∀ i, Ample S t (D i)) :
    ∃ B : Branch X, (∀ C ∈ S, (B.support ∩ C.support).Finite) ∧
      (B.lower.Infinite ∧ B.lower ⊆ K ∧ B.upper ⊆ Kᶜ) ∧
      ∀ i, ∃ U ∈ D i, B.support ⊆ U := by
  obtain ⟨s, hs, hs'⟩ := SplitBranch.exhaust hc
  obtain ⟨F, hF⟩ := (atTop : Filter (Finset X)).exists_seq_tendsto
  let d (i : ℕ) := 1 / (i + 1 : ℝ)
  have ht : Tendsto d atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  have hpos (i) : 0 < d i := by unfold d; positivity
  have hlt (i) : t - d i < t := sub_lt_self _ (hpos i)
  have hgt (i) : t < t + d i := lt_add_of_pos_right _ (hpos i)
  obtain ⟨l, u, hl, hu, hcover⟩ := pairs h hlt (fun i ↦ room_ray (hgt i) (hs i) (F i)) hd
  have hi : (range l).Infinite := by
    intro hf
    obtain ⟨i, hi⟩ := (hF.eventually (eventually_ge_atTop hf.toFinset)).exists
    exact (hl i).1.1.2 (.inl (hi (hf.mem_toFinset.mpr (mem_range_self _))))
  have ht' : Tendsto (fun i ↦ t + d i) atTop (𝓝 t) := by
    simpa using (tendsto_const_nhds (x := t)).add ht
  have hl' : Tendsto (height ∘ l) atTop (𝓝 t) := by
    have hlo : Tendsto (fun i ↦ t - d i) atTop (𝓝 t) := by
      simpa using (tendsto_const_nhds (x := t)).sub ht
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le hlo ht'
      (fun i ↦ (hl i).2.2.le) (fun i ↦ le_of_lt (hl i).1.1.1)
  have hu' : Tendsto (height ∘ u) atTop (𝓝 t) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds ht'
      (fun i ↦ (hu i).2.le) (fun i ↦ le_of_lt (hu i).1.1.1)
  have hlK : range l ⊆ K := range_subset_iff.mpr fun i ↦ (hl i).1.2
  have huK : range u ⊆ Kᶜ := range_subset_iff.mpr fun i ↦ (hu i).1.2
  let B : Branch X := {
    lower := range l
    upper := range u
    cut := t
    disjoint := disjoint_left.mpr fun _ hx hy ↦ huK hy (hlK hx)
    upper_infinite := infinite_of_tendsto hu' fun i ↦ (hu i).2.ne'
    countable := (countable_range _).union (countable_range _)
    positive := by
      rintro _ (⟨i, rfl⟩ | ⟨i, rfl⟩)
      · exact (hl i).2.1
      exact h.1.trans_lt (hu i).2
    above := by rintro _ ⟨i, rfl⟩; exact (hu i).2
    approach := by
      intro a ha b hb
      apply ((approach_of_tendsto hl' a ha b hb).union
        (approach_of_tendsto hu' a ha b hb)).subset
      rintro x ⟨hx | hx, h'⟩
      · exact .inl ⟨hx, h'⟩
      exact .inr ⟨hx, h'⟩ }
  refine ⟨B, fun C hC ↦ ?_, ⟨hi, hlK, huK⟩, hcover⟩
  change ((range l ∪ range u) ∩ C.support).Finite
  rw [union_inter_distrib_right]
  apply Set.Finite.union <;> apply SplitBranch.finite_inter
  · filter_upwards [hs' C hC] with i hi
    exact fun e ↦ (hl i).1.1.2 (.inr (mem_iUnion₂.mpr ⟨C, hi, e⟩))
  filter_upwards [hs' C hC] with i hi
  exact fun e ↦ (hu i).1.1.2 (.inr (mem_iUnion₂.mpr ⟨C, hi, e⟩))

/-- Detect the given set by a branch covered by every prescribed ample family. -/
theorem choose_branch (h : Supply S K t) (hc : S.Countable) {E : Set (Set (Set X))}
    (he : E.Countable) (hd : ∀ D ∈ E, Ample S t D) :
    ∃ B : Branch X, (∀ C ∈ S, (B.support ∩ C.support).Finite) ∧
      (B.lower.Infinite ∧ B.lower ⊆ K ∧ B.upper ⊆ Kᶜ) ∧
      ∀ D ∈ E, ∃ U ∈ D, B.support ⊆ U := by
  obtain ⟨D, hD⟩ := (he.insert {univ}).exists_eq_range (insert_nonempty _ _)
  have ha (i) : Ample S t (D i) := by
    have hmem : D i ∈ insert {univ} E := hD.symm ▸ mem_range_self _
    rcases hmem with hmem | hmem
    · rw [hmem]
      exact fun _ ↦ ⟨univ, rfl, subset_univ _, room_univ _ _⟩
    exact hd _ hmem
  obtain ⟨B, hB, hB', hv⟩ := choose_sequence h hc ha
  refine ⟨B, hB, hB', fun U hU ↦ ?_⟩
  obtain ⟨i, rfl⟩ := (show U ∈ range D by rw [← hD]; exact .inr hU)
  exact hv i

end TopologyByExample.ServingBranch
