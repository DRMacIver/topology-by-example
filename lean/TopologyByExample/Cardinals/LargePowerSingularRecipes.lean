/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerSingularSum -- Disjoint sums
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Profiles at a singular density

The number of branches fixes the density at ℵ_ω. Its countable power
is strictly larger by König's theorem. The two successors of the continuum
still lie below ℵ_ω and supply the intermediate levels for cellularity
and Lindelöf degree. The weight is either the density or the size of
the countable power.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.Coverage

namespace SingularRecipes

/-- The strictly ordered cardinal levels used at singular density. -/
noncomputable def scale : ℕ → Cardinal.{0}
  | 0 => ℵ₀
  | 1 => ℵ₁
  | 2 => aleph 2
  | 3 => 𝔠
  | 4 => Order.succ 𝔠
  | 5 => Order.succ (Order.succ 𝔠)
  | 6 => aleph Ordinal.omega0
  | n + 7 => (Order.succ^[n]) (aleph Ordinal.omega0 ^ ℵ₀)

/-- Arithmetic needed for all eight levels to be distinct. -/
abbrev Hyp : Prop := aleph.{0} 2 < (𝔠 : Cardinal.{0}) ∧ 𝔠 < aleph.{0} Ordinal.omega0

theorem scale_strictMono (h : Hyp) : StrictMono scale := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  match n with
  | 0 => exact aleph0_lt_aleph_one
  | 1 => exact aleph_lt_aleph.mpr (by norm_num : (1 : Ordinal) < 2)
  | 2 => exact h.1
  | 3 => exact Order.lt_succ _
  | 4 => exact Order.lt_succ _
  | 5 =>
    have hl := isNormal_aleph.{0}.map_isSuccLimit Ordinal.isSuccLimit_omega0
    exact hl.succ_lt (hl.succ_lt h.2)
  | 6 =>
    have ht := Cardinal.lt_power_cof_ord (aleph0_le_aleph Ordinal.omega0.{0})
    rw [ord_aleph, Ordinal.cof_omega Ordinal.isSuccLimit_omega0, Ordinal.cof_omega0] at ht
    exact ht
  | n + 7 =>
    change (Order.succ^[n]) _ < (Order.succ^[n + 1]) _
    rw [Function.iterate_succ_apply']
    exact Order.lt_succ _

/-- Levels of cellularity, weight, Lindelöf degree and cardinality respectively. -/
abbrev Params := ℕ × ℕ × ℕ × ℕ

/-- Normalising a choice of levels to its weak order. -/
def rank (p : Params) : Rank8 :=
  denseRankNat8 ![0, 3, p.1, 6, p.2.1, p.2.2.1, 0, p.2.2.2]

/-- The order constraints of the sum construction at these levels. -/
def valid (p : Params) : Bool :=
  let (c, w, L, t) := p
  decide (1 ≤ c ∧ c ≤ 6 ∧ 6 ≤ w ∧ w ≤ t ∧ 1 ≤ L ∧ L ≤ w ∧ t ≤ 7)

/-- Choices of levels for profiles excluded by GCH. -/
def recipes : List Params :=
  [(3, 6, 3, 7), (3, 6, 6, 7), (3, 7, 3, 7), (3, 7, 6, 7), (3, 7, 7, 7), (3, 6, 4, 6),
   (3, 6, 4, 7), (3, 7, 4, 7), (6, 6, 3, 7), (6, 7, 3, 7), (4, 6, 3, 6), (4, 6, 3, 7),
   (4, 6, 4, 7), (4, 6, 6, 7), (4, 7, 3, 7), (4, 7, 4, 7), (4, 7, 6, 7), (4, 7, 7, 7),
   (4, 6, 5, 6), (4, 6, 5, 7), (4, 7, 5, 7), (6, 6, 4, 7), (6, 7, 4, 7), (5, 6, 4, 6),
   (5, 6, 4, 7), (5, 7, 4, 7), (1, 6, 1, 6), (1, 6, 1, 7), (1, 6, 3, 6), (1, 6, 3, 7),
   (1, 6, 6, 6), (1, 6, 6, 7), (1, 7, 1, 7), (1, 7, 3, 7), (1, 7, 6, 7), (1, 7, 7, 7),
   (1, 6, 4, 6), (1, 6, 4, 7), (1, 7, 4, 7), (3, 6, 1, 6), (3, 6, 1, 7), (3, 7, 1, 7),
   (6, 6, 1, 6), (6, 6, 1, 7), (6, 7, 1, 7), (4, 6, 1, 6), (4, 6, 1, 7), (4, 7, 1, 7),
   (1, 6, 2, 6), (1, 6, 2, 7), (1, 7, 2, 7), (2, 6, 1, 6), (2, 6, 1, 7), (2, 7, 1, 7)]

theorem recipes_valid : recipes.all valid = true := by decide +kernel

theorem rank_realised (f : SingularTests.Family (aleph Ordinal.omega0))
    (h : Hyp) {p : Params} (hp : valid p = true) : Realised (rank p) := by
  obtain ⟨c, w, L, t⟩ := p
  simp only [valid, decide_eq_true_eq] at hp
  obtain ⟨hc, hc', hw, hwt, hl, hlw, ht⟩ := hp
  have hm := (scale_strictMono h).monotone
  have hl' : scale L ≤ scale 6 ∨ scale L = scale t := by
    rcases show L ≤ 6 ∨ L = t by omega with hle | he
    · exact Or.inl (hm hle)
    exact Or.inr (congrArg scale he)
  have hs : scale t = scale 6 ∨ scale t = scale 6 ^ ℵ₀ := by
    rcases show t = 6 ∨ t = 7 by omega with rfl | rfl
    · exact Or.inl rfl
    exact Or.inr rfl
  obtain ⟨X, tx, hi, hT, hv⟩ := SingularTests.exists_sum f h.2 le_rfl
    (hm hc) (hm hc') (hm hw) (hm hwt) (hm hl) (hm hlw) hl' hs
  refine ⟨X, tx, hi, hT, ?_⟩
  let v : Fin 8 → ℕ := ![0, 3, c, 6, w, L, 0, t]
  have he : classicEightVec X = fun i ↦ scale (v i) := by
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
  rw [he, denseRank8_comp_strictMono (scale_strictMono h)]
  rfl

private theorem hyp_of_six
    (h : aleph.{0} 6 < (𝔠 : Cardinal.{0}) ∧ 𝔠 < aleph.{0} Ordinal.omega0) : Hyp := by
  have h₂ : (2 : Ordinal) < 6 := by exact_mod_cast (by decide : (2 : ℕ) < 6)
  exact ⟨(aleph_lt_aleph.mpr h₂).trans h.1, h.2⟩

end SingularRecipes

/-- First-countable profiles obtained simultaneously from a family at ℵ_ω. -/
def singularGaps : List Rank8 := SingularRecipes.recipes.map SingularRecipes.rank

theorem singularGaps_summary :
    singularGaps.length = 54 ∧ isStrictlySorted (singularGaps.map Rank8.key) = true ∧
      singularGaps.all (fun r ↦ !r.isGchRule) = true := by
  decide +kernel

theorem singularGaps_length : singularGaps.length = 54 := singularGaps_summary.1

theorem singularGaps_sorted : isStrictlySorted (singularGaps.map Rank8.key) = true :=
  singularGaps_summary.2.1

theorem singularGaps_nodup : singularGaps.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key singularGaps singularGaps_sorted

theorem singularGaps_not_gch {r : Rank8} (hr : r ∈ singularGaps) : r.isGchRule = false := by
  simpa using List.all_eq_true.mp singularGaps_summary.2.2 r hr

/-- All 54 profiles share a single sufficient hypothesis. -/
theorem singularGaps_realised (f : SingularTests.Family (aleph Ordinal.omega0))
    (h : aleph 6 < (𝔠 : Cardinal.{0}) ∧ 𝔠 < aleph.{0} Ordinal.omega0)
    {r : Rank8} (hr : r ∈ singularGaps) : Realised r := by
  obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hr
  exact SingularRecipes.rank_realised f (SingularRecipes.hyp_of_six h)
    (List.all_eq_true.mp SingularRecipes.recipes_valid p hp)

/-- The same construction gives the first-countable profile allowed by GCH. -/
theorem smallDegree_of_singular (f : SingularTests.Family (aleph Ordinal.omega0))
    (h : aleph 6 < (𝔠 : Cardinal.{0}) ∧ 𝔠 < aleph.{0} Ordinal.omega0) : Realised smallDegree := by
  have he : smallDegree = SingularRecipes.rank (3, 6, 3, 6) := by decide +kernel
  rw [he]
  exact SingularRecipes.rank_realised f (SingularRecipes.hyp_of_six h) (by decide)

assert_standard_axioms singularGaps_realised
assert_standard_axioms smallDegree_of_singular

end TopologyByExample.Cardinals.Coverage
