/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ClassicSixWitnesses
public import TopologyByExample.Cardinals.LargePowerPlateauBase
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Character above the size of a space larger than the continuum

A separable compact cube supplies the cardinality and a separable
Lindelöf space with an independent family of neighbourhoods at one
point supplies the character. Smaller summands allow intermediate
cellularity, density and Lindelöf degree.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

namespace PeakApex

/-- The four successive reference levels used in the construction. -/
abbrev Hyp : Prop := aleph.{0} 2 < (𝔠 : Cardinal.{0}) ∧
  (𝔠 : Cardinal.{0}) < 2 ^ ℵ₁ ∧ (2 : Cardinal.{0}) ^ ℵ₁ < (2 : Cardinal.{0}) ^ 𝔠

/-- The vector construction works without any hypothesis on the power function. -/
theorem exists_vec {μ δ ν : Cardinal.{0}} (hμ : ℵ₀ ≤ μ) (hd : μ ≤ δ) (hdc : δ ≤ 𝔠)
    (hl : ℵ₀ ≤ ν) (hlc : ν ≤ 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![μ, δ, 2 ^ 𝔠, ν, 2 ^ 𝔠, 2 ^ ℵ₁] := by
  have h₁ := aleph0_lt_aleph_one.{0}.le
  have hc := aleph0_le_continuum.{0}
  have h₁c := aleph_one_le_continuum.{0}
  have hcp : (𝔠 : Cardinal.{0}) ≤ 2 ^ ℵ₁ :=
    two_power_aleph0.ge.trans (power_le_power_left two_ne_zero h₁)
  have hct := (cantor (𝔠 : Cardinal.{0})).le
  have hd₀ := hμ.trans hd
  have hμc := hd.trans hdc
  have hdB : density (CantorCube (ℵ₁ : Cardinal.{0})) = ℵ₀ :=
    le_antisymm (CantorCube.density_le_of_le_two_pow le_rfl (h₁c.trans two_power_aleph0.ge))
      (aleph0_le_density _)
  obtain ⟨X, t, hX, ht, hv⟩ := exists_plateauApex hc le_rfl
  refine ⟨(((X ⊕ CantorCube (ℵ₁ : Cardinal.{0})) ⊕ FortCard μ) ⊕ SigmaZero δ) ⊕
    NiemytzkiSub ν hlc, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  simp only [classicSixVec_sum, hv]
  fin_cases i <;> simp [classicSixVec, hdB, CantorCube.cellularity_eq, CantorCube.weight_eq h₁,
    CantorCube.character_eq h₁, CantorCube.lindelofDegree_eq, CantorCube.card_eq h₁,
    FortCard.cellularity_eq hμ, FortCard.density_eq hμ, FortCard.weight_eq hμ,
    FortCard.lindelofDegree_eq, FortCard.character_eq hμ, FortCard.card_eq hμ,
    SigmaZero.cellularity_eq, SigmaZero.density_eq hd₀, SigmaZero.weight_eq hd₀,
    SigmaZero.character_eq hd₀, SigmaZero.lindelofDegree_eq, SigmaZero.card_eq hd₀,
    NiemytzkiSub.cellularity_eq hlc, NiemytzkiSub.density_eq hlc,
    NiemytzkiSub.weight_eq hl hlc, NiemytzkiSub.lindelofDegree_eq hl hlc,
    NiemytzkiSub.character_eq hlc, NiemytzkiSub.card_eq hl hlc,
    max_eq_right hμ, max_eq_right hd, max_eq_right hl, max_eq_right hcp,
    max_eq_left hμ, max_eq_left hd₀, max_eq_left (h₁c.trans hct),
    max_eq_left (hμc.trans hct), max_eq_left (hdc.trans hct), max_eq_left (hlc.trans hct),
    max_eq_left (hμc.trans hcp), max_eq_left (hdc.trans hcp), max_eq_left (hlc.trans hcp),
    max_eq_left (hc.trans hct)]

private noncomputable def scale : Nat → Cardinal.{0}
  | 0 => ℵ₀
  | 1 => ℵ₁
  | 2 => aleph 2
  | 3 => 𝔠
  | 4 => 2 ^ ℵ₁
  | n + 5 => (Order.succ^[n]) (2 ^ 𝔠)

private theorem scale_strictMono (h : Hyp) : StrictMono scale := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  match n with
  | 0 => exact aleph0_lt_aleph_one
  | 1 => exact aleph_lt_aleph.mpr (by norm_num : (1 : Ordinal) < 2)
  | 2 => exact h.1
  | 3 => exact h.2.1
  | 4 => exact h.2.2
  | n + 5 =>
    change (Order.succ^[n]) _ < (Order.succ^[n + 1]) _
    rw [Function.iterate_succ_apply']
    exact Order.lt_succ _

private theorem rank_realised (h : Hyp) (i j k : Nat) (hij : i ≤ j) (hj : j ≤ 2) (hk : k ≤ 2) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = denseRankNat8 ![0, 3, i, j, 5, k, 5, 4] := by
  have hm := (scale_strictMono h).monotone
  obtain ⟨X, t, hX, ht, hv⟩ := exists_vec (hm (Nat.zero_le i)) (hm hij)
    (hm (show j ≤ 3 by omega)) (hm (Nat.zero_le k)) (hm (show k ≤ 3 by omega))
  refine ⟨X, t, hX, ht, ?_⟩
  let v : Fin 8 → Nat := ![0, 3, i, j, 5, k, 5, 4]
  have he : classicEightVec X = fun a ↦ scale (v a) := by
    funext a
    fin_cases a
    · rfl
    · rfl
    · exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact congrFun hv 5
  rw [he, denseRank8_comp_strictMono (scale_strictMono h)]

/-- The parameters control cellularity, density and Lindelöf degree in that order. -/
abbrev Params := Nat × Nat × Nat

/-- The rank for this choice of three levels. -/
def rank (p : Params) : Rank8 := denseRankNat8 ![0, 3, p.1, p.2.1, 5, p.2.2, 5, 4]

end PeakApex

/-- One rank passing the CH test. -/
def peakApexChRanks : List Rank8 := [(0, 0, 0)].map PeakApex.rank

/-- Four ranks with an invariant strictly between ℵ₀ and the continuum. -/
def peakApexGapRanks : List Rank8 :=
  [(0, 0, 1), (0, 1, 0), (1, 1, 0), (1, 2, 0)].map PeakApex.rank

/-- Five examples with character greater than cardinality. -/
def peakApexRanks : List Rank8 := peakApexChRanks ++ peakApexGapRanks

theorem peakApexChRanks_summary :
    peakApexChRanks.length = 1 ∧ isStrictlySorted (peakApexChRanks.map Rank8.key) = true ∧
      peakApexChRanks.all (fun r ↦ r.isChRule && !r.isGchRule) = true := by
  decide +kernel

theorem peakApexGapRanks_summary :
    peakApexGapRanks.length = 4 ∧ isStrictlySorted (peakApexGapRanks.map Rank8.key) = true ∧
      peakApexGapRanks.all (fun r ↦ !r.isChRule) = true := by
  decide +kernel

theorem peakApexChRanks_length : peakApexChRanks.length = 1 := peakApexChRanks_summary.1

theorem peakApexGapRanks_length : peakApexGapRanks.length = 4 := peakApexGapRanks_summary.1

theorem peakApexRanks_length : peakApexRanks.length = 5 := by
  rw [peakApexRanks, List.length_append, peakApexChRanks_length, peakApexGapRanks_length]

theorem peakApexChRanks_rules {r : Rank8} (hr : r ∈ peakApexChRanks) :
    r.isChRule = true ∧ r.isGchRule = false := by
  simpa using List.all_eq_true.mp peakApexChRanks_summary.2.2 r hr

theorem peakApexGapRanks_not_ch {r : Rank8} (hr : r ∈ peakApexGapRanks) :
    r.isChRule = false := by
  simpa using List.all_eq_true.mp peakApexGapRanks_summary.2.2 r hr

theorem peakApexRanks_not_gch {r : Rank8} (hr : r ∈ peakApexRanks) : r.isGchRule = false := by
  rcases List.mem_append.mp hr with hc | hg
  · exact (peakApexChRanks_rules hc).2
  · have hn := peakApexGapRanks_not_ch hg
    unfold Rank8.isChRule at hn
    simp only [Rank8.isGchRule, hn, Bool.false_and]

theorem peakApexChRanks_nodup : peakApexChRanks.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key peakApexChRanks peakApexChRanks_summary.2.1

theorem peakApexGapRanks_nodup : peakApexGapRanks.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key peakApexGapRanks peakApexGapRanks_summary.2.1

theorem peakApexRanks_nodup : peakApexRanks.Nodup := by
  refine List.nodup_append.mpr ⟨peakApexChRanks_nodup, peakApexGapRanks_nodup, ?_⟩
  rintro r hc _ hg rfl
  exact Bool.noConfusion ((peakApexChRanks_rules hc).1.symm.trans (peakApexGapRanks_not_ch hg))

/-- Every listed profile is attained under the same cardinal hypotheses. -/
theorem peakApexRanks_realised (h : PeakApex.Hyp) {r : Rank8} (hr : r ∈ peakApexRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  have hmem : r ∈ [(0, 0, 0), (0, 0, 1), (0, 1, 0), (1, 1, 0), (1, 2, 0)].map
      PeakApex.rank := hr
  obtain ⟨⟨i, j, k⟩, hp, rfl⟩ := List.mem_map.mp hmem
  have hle : i ≤ j ∧ j ≤ 2 ∧ k ≤ 2 := by
    simp only [List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at hp
    omega
  exact PeakApex.rank_realised h i j k hle.1 hle.2.1 hle.2.2

/-- The two cardinal hypotheses give opposite outcomes for every listed profile. -/
theorem strict_independence_peakApexRanks {r : Rank8} (hr : r ∈ peakApexRanks) :
    (PeakApex.Hyp → ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r) ∧
    (GCH.{0} → ∀ (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X],
      denseRank8 (classicEightVec X) ≠ r) :=
  ⟨fun h ↦ peakApexRanks_realised h hr,
    fun h X _ _ _ ↦ nonGchProfile_not_realised_of_gch h (peakApexRanks_not_gch hr) X⟩

assert_standard_axioms peakApexRanks_realised
assert_standard_axioms strict_independence_peakApexRanks

end TopologyByExample.Cardinals
