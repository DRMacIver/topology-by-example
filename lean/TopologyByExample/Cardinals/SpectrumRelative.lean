/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ForcingBaseTwin006
public import TopologyByExample.Cardinals.GchConsistency
public import TopologyByExample.Cardinals.LargePowerSingularRecipes
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.Layer038

/-!
# `TopologyByExample.Cardinals.SpectrumRelative`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.LargePowerSingularObstructions
section _Consolidated_001

/-!
# Conditional witnesses beyond the singular cardinal countable power bound

The 32 orders excluded by the countable power bound have one or two levels
strictly between density and cardinality. A countable power of the layered
space supplies the cardinality. The first and, if needed, second successors
of the density supply the intermediate levels. These implications assume
a sufficiently large countable power along with a suitable branch family.
They do not establish the consistency of those assumptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.Coverage
namespace SingularRecipes

private noncomputable abbrev μ := aleph.{0} Ordinal.omega0

private noncomputable def extended (two : Bool) : ℕ → Cardinal.{0}
  | 7 => Order.succ μ
  | 8 => if two then Order.succ (Order.succ μ) else μ ^ ℵ₀
  | n + 9 => (Order.succ^[n]) (if two then μ ^ ℵ₀ else Order.succ (μ ^ ℵ₀))
  | k => scale k

private def bound (two : Bool) : Prop :=
  (if two then Order.succ (Order.succ μ) else Order.succ μ) < μ ^ ℵ₀

private theorem extended_strictMono (h : Hyp) {two : Bool} (hs : bound two) :
    StrictMono (extended two) := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  have hm := scale_strictMono h
  match n with
  | 0 => exact hm (Nat.lt_succ_self 0)
  | 1 => exact hm (Nat.lt_succ_self 1)
  | 2 => exact hm (Nat.lt_succ_self 2)
  | 3 => exact hm (Nat.lt_succ_self 3)
  | 4 => exact hm (Nat.lt_succ_self 4)
  | 5 => exact hm (Nat.lt_succ_self 5)
  | 6 => exact Order.lt_succ μ
  | 7 =>
    cases two
    · exact hs
    exact Order.lt_succ (Order.succ μ)
  | 8 =>
    cases two
    · exact Order.lt_succ (μ ^ ℵ₀)
    exact hs
  | n + 9 =>
    change (Order.succ^[n]) _ < (Order.succ^[n + 1]) _
    rw [Function.iterate_succ_apply']
    exact Order.lt_succ _

private def allowed (two : Bool) (p : Params) : Bool :=
  let (c, w, L, t) := p
  decide (1 ≤ c ∧ c ≤ 6 ∧ 6 ≤ w ∧ w ≤ t ∧ 1 ≤ L ∧ L ≤ w ∧ t = if two then 9 else 8)

private theorem realised_extended (f : SingularTests.Family μ)
    (h : Hyp) {two : Bool} (hs : bound two) {p : Params} (hp : allowed two p = true) :
    Realised (rank p) := by
  obtain ⟨c, w, L, t⟩ := p
  simp only [allowed, decide_eq_true_eq] at hp
  obtain ⟨hc, hc', hw, hwt, hl, hlw, ht⟩ := hp
  have hm := (extended_strictMono h hs).monotone
  have he : extended two t = μ ^ ℵ₀ := by rw [ht]; cases two <;> rfl
  obtain ⟨X, tx, hi, hT, hv⟩ := SingularTests.exists_sum_general f h.2 le_rfl
    (hm hc) (hm hc') (hm hw) (hm hwt) (hm hl) (hm hlw) (Or.inr he)
  refine ⟨X, tx, hi, hT, ?_⟩
  let v : Fin 8 → ℕ := ![0, 3, c, 6, w, L, 0, t]
  have he' : classicEightVec X = fun i ↦ extended two (v i) := by
    funext i
    fin_cases i
    · rfl
    · rfl
    · exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact congrFun hv 5
  rw [he', denseRank8_comp_strictMono (extended_strictMono h hs)]
  rfl

/-- The 28 choices with one intermediate level. -/
def single : List Params :=
  [(3, 7, 3, 8), (3, 7, 6, 8), (3, 7, 7, 8), (3, 8, 7, 8), (3, 7, 4, 8), (6, 7, 3, 8),
   (6, 7, 6, 8), (6, 7, 7, 8), (6, 8, 7, 8), (4, 7, 3, 8), (4, 7, 4, 8), (4, 7, 6, 8),
   (4, 7, 7, 8), (4, 8, 7, 8), (4, 7, 5, 8), (6, 7, 4, 8), (5, 7, 4, 8), (1, 7, 1, 8),
   (1, 7, 3, 8), (1, 7, 6, 8), (1, 7, 7, 8), (1, 8, 7, 8), (1, 7, 4, 8), (3, 7, 1, 8),
   (6, 7, 1, 8), (4, 7, 1, 8), (1, 7, 2, 8), (2, 7, 1, 8)]

/-- The four choices with two intermediate levels. -/
def double : List Params :=
  [(3, 8, 7, 9), (6, 8, 7, 9), (4, 8, 7, 9), (1, 8, 7, 9)]

private theorem single_valid : single.all (allowed false) = true := by decide +kernel
private theorem double_valid : double.all (allowed true) = true := by decide +kernel

end SingularRecipes

open SingularRecipes

/-- Orders with one level strictly between density and cardinality. -/
def singleSuccObstructions : List Rank8 := single.map rank

/-- Orders with two levels strictly between density and cardinality. -/
def doubleSuccObstructions : List Rank8 := double.map rank

private theorem counts :
    singleSuccObstructions.length = 28 ∧ doubleSuccObstructions.length = 4 ∧
    singleSuccObstructions.all (fun r ↦ decide (r.d + 2 = r.card)) = true ∧
    doubleSuccObstructions.all (fun r ↦ decide (r.d + 3 = r.card)) = true ∧
    schObstructions.all (fun r ↦ decide (r ∈ singleSuccObstructions ++
      doubleSuccObstructions)) = true := by
  decide +kernel

theorem singleSuccObstructions_length : singleSuccObstructions.length = 28 := counts.1

theorem doubleSuccObstructions_length : doubleSuccObstructions.length = 4 := counts.2.1

theorem schObstructions_partition :
    schObstructions.Perm (singleSuccObstructions ++ doubleSuccObstructions) := by
  refine (List.subperm_of_subset schObstructions_nodup ?_).perm_of_length_le ?_
  · intro r hr
    exact of_decide_eq_true (List.all_eq_true.mp counts.2.2.2.2 r hr)
  simp [singleSuccObstructions_length, doubleSuccObstructions_length,
    schObstructions_length]

theorem singleSuccObstructions_subset : singleSuccObstructions ⊆ schObstructions :=
  fun _ hr ↦ schObstructions_partition.mem_iff.mpr (List.mem_append_left _ hr)

theorem doubleSuccObstructions_subset : doubleSuccObstructions ⊆ schObstructions :=
  fun _ hr ↦ schObstructions_partition.mem_iff.mpr (List.mem_append_right _ hr)

/-- One strict intermediate cardinal suffices for 28 orders. -/
theorem singleSuccObstructions_realised (f : SingularTests.Family (aleph Ordinal.omega0))
    (h : aleph 2 < (𝔠 : Cardinal.{0}) ∧ 𝔠 < aleph.{0} Ordinal.omega0)
    (hs : Order.succ (aleph.{0} Ordinal.omega0) < aleph Ordinal.omega0 ^ ℵ₀)
    {r : Rank8} (hr : r ∈ singleSuccObstructions) : Realised r := by
  obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hr
  exact realised_extended f h (two := false) hs (List.all_eq_true.mp single_valid p hp)

/-- Two strict intermediate cardinals suffice for all 32 orders excluded
by the countable power bound. -/
theorem schObstructions_realised (f : SingularTests.Family (aleph Ordinal.omega0))
    (h : aleph 2 < (𝔠 : Cardinal.{0}) ∧ 𝔠 < aleph.{0} Ordinal.omega0)
    (hs : Order.succ (Order.succ (aleph.{0} Ordinal.omega0)) < aleph Ordinal.omega0 ^ ℵ₀)
    {r : Rank8} (hr : r ∈ schObstructions) : Realised r := by
  rcases List.mem_append.mp (schObstructions_partition.mem_iff.mp hr) with h₁ | h₂
  · exact singleSuccObstructions_realised f h ((Order.lt_succ _).trans hs) h₁
  obtain ⟨p, hp, rfl⟩ := List.mem_map.mp h₂
  exact realised_extended f h (two := true) hs (List.all_eq_true.mp double_valid p hp)

assert_standard_axioms singleSuccObstructions_realised
assert_standard_axioms schObstructions_realised

end TopologyByExample.Cardinals.Coverage

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.SpectrumRelative
section _Consolidated_002

/-!
# The exact model input for the 32 countable power obstructions

A single initial model with CH and a sufficiently large countable power at
ℵ_ω suffices for all the positive hypotheses. GCH supplies the negative
hypothesis. Only the positive construction requires the initial model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal TopologyByExample.Forcing
open scoped Ordinal

namespace TopologyByExample.Cardinals.Coverage

theorem continuum_interval_of_seven (h : (𝔠 : Cardinal.{0}) = aleph 7) :
    aleph.{0} 2 < 𝔠 ∧ (𝔠 : Cardinal.{0}) < aleph ω := by
  rw [h]
  exact ⟨aleph_lt_aleph.mpr (by exact_mod_cast (by decide : (2 : ℕ) < 7)),
    aleph_lt_aleph.mpr (by exact_mod_cast Ordinal.natCast_lt_omega0 7)⟩

theorem excluded_by_gch {r : Rank8} (hr : r ∈ schObstructions) (h : GCH.{0}) : ¬Realised r := by
  rintro ⟨X, t, hi, ht, he⟩
  exact not_realised_of_sch (sch_of_gch h) hr X he

/-- A lower bound of ℵ_(ω+2) in the initial model suffices for the 28
orders with just one intermediate level. -/
def singleSuccSplit
    (h : ∃ M : CTM.{0}, CHIn M.carrier ∧ Singular.CountablePowerIn M.carrier 2)
    {r : Rank8} (hr : r ∈ singleSuccObstructions) :
    SplitByConsistentHypotheses (Realised r) where
  pos := Nonempty (SingularTests.Family (aleph ω)) ∧ (𝔠 : Cardinal.{0}) = aleph 7 ∧
    Order.succ (aleph.{0} ω) < (aleph.{0} ω) ^ ℵ₀
  neg := GCH.{0}
  posConsistent := Singular.singularFamilyGapConsistentWithZFC 1 h
  negConsistent := gchConsistentWithZFC
  of_pos hp :=
    singleSuccObstructions_realised hp.1.some (continuum_interval_of_seven hp.2.1) hp.2.2 hr
  not_of_neg := excluded_by_gch (singleSuccObstructions_subset hr)

/-- A lower bound of ℵ_(ω+3) in the initial model suffices for all 32 orders. -/
def obstructionSplit
    (h : ∃ M : CTM.{0}, CHIn M.carrier ∧ Singular.CountablePowerIn M.carrier 3)
    {r : Rank8} (hr : r ∈ schObstructions) :
    SplitByConsistentHypotheses (Realised r) where
  pos := Nonempty (SingularTests.Family (aleph ω)) ∧ (𝔠 : Cardinal.{0}) = aleph 7 ∧
    Order.succ (Order.succ (aleph.{0} ω)) < (aleph.{0} ω) ^ ℵ₀
  neg := GCH.{0}
  posConsistent := Singular.singularFamilyGapConsistentWithZFC 2 h
  negConsistent := gchConsistentWithZFC
  of_pos hp := schObstructions_realised hp.1.some (continuum_interval_of_seven hp.2.1) hp.2.2 hr
  not_of_neg := excluded_by_gch hr

assert_standard_axioms singleSuccSplit
assert_standard_axioms obstructionSplit

end TopologyByExample.Cardinals.Coverage

end
end _Consolidated_002
