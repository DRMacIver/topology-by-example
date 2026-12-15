/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerPeakTraceBounds
public import TopologyByExample.Cardinals.LargePowerPeakScale
public import TopologyByExample.Cardinals.LargePowerPlateauPuncture
public import TopologyByExample.Cardinals.ClassicSixWitnesses
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A ccc Lindelöf space with density above uncountable character

For κ = ℵ_ω, the delayed-path construction gives a ccc Lindelöf
Hausdorff space with density and weight κ⁺, character at most κ and
size at most 2^κ. A compact cube pins the character and cardinality.
The construction itself is unconditional. Larger values of the power
function yield strict gaps, and a punctured cube can raise the weight
independently to any intermediate cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals

open Cardinal
open scoped Ordinal

/-- A ccc Lindelöf Hausdorff space of character ℵ_ω, density and weight
its successor, and cardinality 2^ℵ_ω. -/
theorem exists_scaleCone :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, Order.succ (aleph ω), Order.succ (aleph ω), ℵ₀,
        aleph ω, 2 ^ aleph ω] := by
  obtain ⟨I, L, iI, iL, iW, b, hI, hL, hb⟩ := ScaleCone.exists_scale
  let κ := aleph.{0} ω
  have hκ : ℵ₀ ≤ κ := aleph0_le_aleph _
  have hIκ : #I = κ := hI
  have hκs : κ ≤ Order.succ κ := Order.le_succ _
  have hIL : #I ≤ #L := hIκ.le.trans (hκs.trans hL.ge)
  have : Infinite I := aleph0_le_mk_iff.mp (hκ.trans_eq hIκ.symm)
  let tI : TopologicalSpace I := ⊥
  have : DiscreteTopology I := ⟨rfl⟩
  have : Infinite (CantorCube κ) := CantorCube.infinite hκ
  have hl := ScaleCone.lindelof hb
  have hD := ScaleCone.le_density hb
  have hW := ScaleCone.weight_le hb hIL
  have hd : density (ScaleCone.Point b) = Order.succ κ :=
    (le_antisymm ((density_le_weight _).trans hW) hD).trans hL
  have hw : weight (ScaleCone.Point b) = Order.succ κ :=
    (le_antisymm hW (hD.trans (density_le_weight _))).trans hL
  have hχ := (ScaleCone.character_le b).trans_eq hIκ
  have hc : card (ScaleCone.Point b) ≤ 2 ^ κ := by
    simpa only [hIκ] using ScaleCone.card_le b
  have hd' := ((density_le_weight _).trans_eq (CantorCube.weight_eq hκ)).trans hκs
  refine ⟨ScaleCone.Point b ⊕ CantorCube κ, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum]
  fin_cases i <;> simp [classicSixVec, ScaleCone.cellularity_eq hb, hd, hw,
    lindelofDegree_eq_aleph0_iff.mpr hl, CantorCube.cellularity_eq, CantorCube.weight_eq hκ,
    CantorCube.character_eq hκ, CantorCube.lindelofDegree_eq, CantorCube.card_eq hκ,
    max_eq_left hd', max_eq_left hκs, max_eq_right hχ, max_eq_right hc]
  all_goals simp [κ]

namespace ScaleCone

/-- Additional arithmetic needed for the three strict profiles together. -/
abbrev Hyp : Prop := (𝔠 : Cardinal.{0}) < aleph ω ∧
  Order.succ (Order.succ (aleph.{0} ω)) < 2 ^ aleph ω

/-- The weight can take any value from the density to the cardinality. -/
theorem exists_vec {μ : Cardinal.{0}} (hμ : Order.succ (aleph ω) ≤ μ)
    (hs : μ ≤ 2 ^ aleph ω) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, Order.succ (aleph ω), μ, ℵ₀, aleph ω, 2 ^ aleph ω] := by
  obtain ⟨X, t, hX, ht, hv⟩ := exists_scaleCone
  have hκ := aleph0_le_aleph.{0} ω
  have hκμ := (Order.lt_succ _).trans_le hμ
  obtain ⟨Y, s, hY, hs', hw⟩ := exists_generalPuncture hκ le_rfl (cantor _).le hκμ hs
  refine ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, hv, hw]
  fin_cases i <;> simp
  simpa using hμ

private def scale (μ : Cardinal.{0}) : ℕ → Cardinal.{0}
  | 0 => ℵ₀
  | 1 => 𝔠
  | 2 => aleph ω
  | 3 => Order.succ (aleph ω)
  | n + 4 => (Order.succ^[n]) μ

private theorem scale_strictMono (hc : (𝔠 : Cardinal.{0}) < aleph ω)
    {μ : Cardinal.{0}} (hμ : Order.succ (aleph ω) < μ) : StrictMono (scale μ) := by
  refine strictMono_nat_of_lt_succ fun n => ?_
  match n with
  | 0 => exact aleph0_lt_continuum
  | 1 => exact hc
  | 2 => exact Order.lt_succ _
  | 3 => exact hμ
  | n + 4 =>
    change (Order.succ^[n]) _ < (Order.succ^[n + 1]) _
    rw [Function.iterate_succ_apply']
    exact Order.lt_succ _

private theorem rank_realised {f : ℕ → Cardinal.{0}} (hf : StrictMono f)
    (h₀ : f 0 = ℵ₀) (h₁ : f 1 = 𝔠) (h₂ : f 2 = aleph ω)
    (h₃ : f 3 = Order.succ (aleph ω)) {m n : ℕ} (hm : 3 ≤ m) (hmn : m ≤ n)
    (hn : f n = 2 ^ aleph ω) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = denseRankNat8 ![0, 1, 0, 3, m, 0, 2, n] := by
  obtain ⟨X, t, hX, ht, hv⟩ := exists_vec (h₃.ge.trans (hf.monotone hm))
    ((hf.monotone hmn).trans_eq hn)
  refine ⟨X, t, hX, ht, ?_⟩
  let v : Fin 8 → Nat := ![0, 1, 0, 3, m, 0, 2, n]
  have he : classicEightVec X = fun a => f (v a) := by
    funext a
    fin_cases a
    · exact h₀.symm
    · exact h₁.symm
    · exact (congrFun hv 0).trans h₀.symm
    · exact (congrFun hv 1).trans h₃.symm
    · exact congrFun hv 2
    · exact (congrFun hv 3).trans h₀.symm
    · exact (congrFun hv 4).trans h₂.symm
    · exact (congrFun hv 5).trans hn.symm
  rw [he, denseRank8_comp_strictMono hf]

/-- The two endpoints require just one strict gap above the density. -/
theorem endpoints (hc : (𝔠 : Cardinal.{0}) < aleph ω)
    (h : Order.succ (aleph.{0} ω) < 2 ^ aleph ω) (m : ℕ) (hm : 3 ≤ m) (hm' : m ≤ 4) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = denseRankNat8 ![0, 1, 0, 3, m, 0, 2, 4] :=
  rank_realised (scale_strictMono hc h) rfl rfl rfl rfl hm hm' rfl

private def extended : ℕ → Cardinal.{0}
  | 0 => ℵ₀
  | 1 => 𝔠
  | 2 => aleph ω
  | 3 => Order.succ (aleph ω)
  | 4 => Order.succ (Order.succ (aleph ω))
  | n + 5 => (Order.succ^[n]) (2 ^ aleph ω)

private theorem extended_strictMono (h : Hyp) : StrictMono extended := by
  refine strictMono_nat_of_lt_succ fun n => ?_
  match n with
  | 0 => exact aleph0_lt_continuum
  | 1 => exact h.1
  | 2 => exact Order.lt_succ _
  | 3 => exact Order.lt_succ _
  | 4 => exact h.2
  | n + 5 =>
    change (Order.succ^[n]) _ < (Order.succ^[n + 1]) _
    rw [Function.iterate_succ_apply']
    exact Order.lt_succ _

end ScaleCone

/-- The two endpoint weights and one intermediate weight. -/
def peakConeRanks : List Rank8 :=
  [denseRankNat8 ![0, 1, 0, 3, 3, 0, 2, 4],
    denseRankNat8 ![0, 1, 0, 3, 4, 0, 2, 4],
    denseRankNat8 ![0, 1, 0, 3, 4, 0, 2, 5]]

theorem peakConeRanks_summary :
    peakConeRanks.length = 3 ∧ isStrictlySorted (peakConeRanks.map Rank8.key) = true ∧
      peakConeRanks.all (fun r => r.isChRule && !r.isGchRule) = true := by
  decide +kernel

theorem peakConeRanks_length : peakConeRanks.length = 3 := peakConeRanks_summary.1

theorem peakConeRanks_nodup : peakConeRanks.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key peakConeRanks peakConeRanks_summary.2.1

theorem peakConeRanks_rules {r : Rank8} (hr : r ∈ peakConeRanks) :
    r.isChRule = true ∧ r.isGchRule = false := by
  simpa using List.all_eq_true.mp peakConeRanks_summary.2.2 r hr

theorem peakConeRanks_realised (h : ScaleCone.Hyp) {r : Rank8} (hr : r ∈ peakConeRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  have hp := (Order.lt_succ _).trans h.2
  simp only [peakConeRanks, List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl | rfl
  · exact ScaleCone.endpoints h.1 hp 3 le_rfl (by decide)
  · exact ScaleCone.endpoints h.1 hp 4 (by decide) le_rfl
  · exact ScaleCone.rank_realised (ScaleCone.extended_strictMono h) rfl rfl rfl rfl
      (m := 4) (n := 5) (by decide) (by decide) rfl

/-- Two cardinal hypotheses give opposite outcomes for each profile. -/
theorem strict_independence_peakConeRanks {r : Rank8} (hr : r ∈ peakConeRanks) :
    (ScaleCone.Hyp → ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r) ∧
    (GCH.{0} → ∀ (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X],
      denseRank8 (classicEightVec X) ≠ r) :=
  ⟨fun h => peakConeRanks_realised h hr,
    fun h X _ _ _ => nonGchProfile_not_realised_of_gch h (peakConeRanks_rules hr).2 X⟩

assert_standard_axioms exists_scaleCone
assert_standard_axioms peakConeRanks_realised
assert_standard_axioms strict_independence_peakConeRanks

end TopologyByExample.Cardinals
