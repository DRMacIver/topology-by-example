/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerPlateauChain
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Large Lindelöf spaces with independently prescribed cellularity and character

The full marked cube over an infinite index set of size θ has density 2^θ.
A single-mark summand and a finite-support summand increase cellularity
and character independently, while keeping the space Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set

namespace TopologyByExample.Cardinals

namespace Peak

open Plateau

/-- A single-mark summand of any prescribed cellularity between θ and 2^θ. -/
private theorem exists_singleMark {θ μ : Cardinal.{0}} (hθ : ℵ₀ ≤ θ)
    (hμ : θ ≤ μ) (hμ' : μ ≤ 2 ^ θ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![μ, μ, μ, ℵ₀, θ, 2 ^ θ] := by
  have : Infinite θ.out := aleph0_le_mk_iff.mp (hθ.trans_eq (mk_out θ).symm)
  have hm : #(θ.out → Bool) = 2 ^ θ := by rw [mk_arrow, lift_id, lift_id, mk_bool, mk_out]
  obtain ⟨A, hA⟩ := le_mk_iff_exists_set.mp (hμ'.trans_eq hm.symm)
  have hi : #θ.out ≤ #A := by rw [mk_out, hA]; exact hμ
  have : Infinite (FortCard #θ.out) := FortCard.infinite (aleph0_le_mk _)
  refine ⟨MarkedCube.singleMark A ⊕ FortCard #θ.out, inferInstance, inferInstance,
    inferInstance, ?_⟩
  rw [MarkedCube.vec_singleMark A hi, hA, mk_out]

/-- Cellularities and characters range independently from θ to 2^θ when
the density, weight and cardinality are all 2^θ. -/
theorem exists_vec {θ μ τ : Cardinal.{0}} (hθ : ℵ₀ ≤ θ) (hμ : θ ≤ μ) (hτ : θ ≤ τ)
    (hμ' : μ ≤ 2 ^ θ) (hτ' : τ ≤ 2 ^ θ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![μ, 2 ^ θ, 2 ^ θ, ℵ₀, τ, 2 ^ θ] := by
  obtain ⟨X, t, hX, ht, hv⟩ := MarkedCube.exists_vec hθ
  obtain ⟨Y, s, hY, hs, hw⟩ := exists_singleMark hθ hμ hμ'
  have hτ₀ := hθ.trans hτ
  have : Infinite (SigmaZero τ) := SigmaZero.infinite hτ₀
  refine ⟨(X ⊕ Y) ⊕ SigmaZero τ, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, classicSixVec_sum, hv, hw]
  fin_cases i <;> simp [classicSixVec, SigmaZero.cellularity_eq, SigmaZero.density_eq hτ₀,
    SigmaZero.weight_eq hτ₀, SigmaZero.lindelofDegree_eq, SigmaZero.character_eq hτ₀,
    SigmaZero.card_eq hτ₀, max_eq_right hμ, max_eq_right hτ, max_eq_left hμ',
    max_eq_left hτ', max_eq_left (hθ.trans hμ)]

/-- Replace level 13 by the full power set of level i, then take successors. -/
private noncomputable def scale (i n : Nat) : Cardinal.{0} :=
  if n < 13 then chain n else (Order.succ^[n - 13]) (2 ^ chain i)

private theorem below (h : Hyp) {i : Nat} (hi : 1 ≤ i) {j : Nat} (hj : j < 13) :
    chain j < 2 ^ chain i :=
  (chain_strictMono h hj).trans_le
    (power_le_power_left two_ne_zero ((chain_strictMono h).monotone hi))

private theorem scale_strictMono (h : Hyp) {i : Nat} (hi : 1 ≤ i) : StrictMono (scale i) := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  rcases lt_trichotomy n 12 with hn | rfl | hn
  · rw [scale, scale, ite_eq_left (by omega), ite_eq_left (by omega)]
    exact chain_strictMono h (Nat.lt_succ_self n)
  · exact below h hi (show 12 < 13 by decide)
  · rw [scale, scale, ite_eq_right (by omega), ite_eq_right (by omega),
      show n + 1 - 13 = n - 13 + 1 by omega, Function.iterate_succ_apply']
    exact Order.lt_succ _

/-- The parameters specify levels one to twelve for cellularity and character. -/
abbrev Params := Fin 12 × Fin 12

/-- Compress the prescribed levels to the rank of the eight quantities. -/
def rank (p : Params) : Rank8 :=
  denseRankNat8 ![0, 7, p.1.val + 1, 13, 13, 0, p.2.val + 1, 13]

theorem rank_realised (h : Hyp) (p : Params) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = rank p := by
  let j := p.1.val + 1
  let k := p.2.val + 1
  let i := min j k
  have hi : 1 ≤ i := by dsimp [i, j, k]; omega
  have hj : j < 13 := by dsimp [j]; omega
  have hk : k < 13 := by dsimp [k]; omega
  have hm := (chain_strictMono h).monotone
  have hθ : ℵ₀ ≤ chain i := hm (Nat.zero_le i)
  obtain ⟨X, t, hX, ht, hv⟩ := exists_vec hθ (hm (min_le_left j k)) (hm (min_le_right j k))
    (below h hi hj).le (below h hi hk).le
  refine ⟨X, t, hX, ht, ?_⟩
  let v : Fin 8 → Nat := ![0, 7, j, 13, 13, 0, k, 13]
  have he : classicEightVec X = fun a ↦ scale i (v a) := by
    funext a
    fin_cases a
    · rfl
    · rfl
    · change cellularity X = scale i j
      rw [scale, ite_eq_left hj]
      exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · change character X = scale i k
      rw [scale, ite_eq_left hk]
      exact congrFun hv 4
    · exact congrFun hv 5
  rw [he, denseRank8_comp_strictMono (scale_strictMono h hi)]
  rfl

end Peak

/-- The two ranks that pass the CH test. -/
def peakChRanks : List Rank8 := [(7, 6), (8, 7)].map Peak.rank

/-- The six ranks with a strict gap between ℵ₀ and the continuum. -/
def peakGapRanks : List Rank8 :=
  [(0, 0), (0, 6), (6, 0), (7, 0), (0, 1), (1, 0)].map Peak.rank

/-- Eight ranks witnessed by the three Lindelöf summands. -/
def peakRanks : List Rank8 := peakChRanks ++ peakGapRanks

/-- The ranks in increasing key order. -/
theorem peakRanks_eq : peakRanks = [
  ⟨0, 1, 2, 3, 3, 0, 1, 3⟩,
  ⟨0, 1, 3, 4, 4, 0, 2, 4⟩,
  ⟨0, 2, 1, 3, 3, 0, 1, 3⟩,
  ⟨0, 2, 1, 3, 3, 0, 2, 3⟩,
  ⟨0, 2, 2, 3, 3, 0, 1, 3⟩,
  ⟨0, 2, 3, 4, 4, 0, 1, 4⟩,
  ⟨0, 3, 1, 4, 4, 0, 2, 4⟩,
  ⟨0, 3, 2, 4, 4, 0, 1, 4⟩] := by
  decide +kernel

theorem peakChRanks_summary :
    peakChRanks.length = 2 ∧ isStrictlySorted (peakChRanks.map Rank8.key) = true ∧
      peakChRanks.all (fun r ↦ r.isChRule && !r.isGchRule) = true := by
  decide +kernel

theorem peakGapRanks_summary :
    peakGapRanks.length = 6 ∧ isStrictlySorted (peakGapRanks.map Rank8.key) = true ∧
      peakGapRanks.all (fun r ↦ !r.isChRule) = true := by
  decide +kernel

theorem peakChRanks_length : peakChRanks.length = 2 := peakChRanks_summary.1

theorem peakGapRanks_length : peakGapRanks.length = 6 := peakGapRanks_summary.1

theorem peakRanks_length : peakRanks.length = 8 := by
  rw [peakRanks, List.length_append, peakChRanks_length, peakGapRanks_length]

theorem peakChRanks_rules {r : Rank8} (hr : r ∈ peakChRanks) :
    r.isChRule = true ∧ r.isGchRule = false := by
  simpa using List.all_eq_true.mp peakChRanks_summary.2.2 r hr

theorem peakGapRanks_not_ch {r : Rank8} (hr : r ∈ peakGapRanks) :
    r.isChRule = false := by
  simpa using List.all_eq_true.mp peakGapRanks_summary.2.2 r hr

theorem peakRanks_not_gch {r : Rank8} (hr : r ∈ peakRanks) : r.isGchRule = false := by
  rcases List.mem_append.mp hr with hc | hg
  · exact (peakChRanks_rules hc).2
  · have hn := peakGapRanks_not_ch hg
    unfold Rank8.isChRule at hn
    simp only [Rank8.isGchRule, hn, Bool.false_and]

theorem peakChRanks_nodup : peakChRanks.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key peakChRanks peakChRanks_summary.2.1

theorem peakGapRanks_nodup : peakGapRanks.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key peakGapRanks peakGapRanks_summary.2.1

theorem peakRanks_nodup : peakRanks.Nodup := by
  refine List.nodup_append.mpr ⟨peakChRanks_nodup, peakGapRanks_nodup, ?_⟩
  rintro r hc _ hg rfl
  exact Bool.noConfusion ((peakChRanks_rules hc).1.symm.trans (peakGapRanks_not_ch hg))

/-- Every listed profile is attained under the same cardinal hypotheses. -/
theorem peakRanks_realised (h : Plateau.Hyp) {r : Rank8} (hr : r ∈ peakRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  rcases List.mem_append.mp hr with hc | hg
  · obtain ⟨p, -, rfl⟩ := List.mem_map.mp hc
    exact Peak.rank_realised h p
  · obtain ⟨p, -, rfl⟩ := List.mem_map.mp hg
    exact Peak.rank_realised h p

/-- The two cardinal hypotheses give opposite outcomes for every listed profile. -/
theorem strict_independence_peakRanks {r : Rank8} (hr : r ∈ peakRanks) :
    (Plateau.Hyp → ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r) ∧
    (GCH.{0} → ∀ (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X],
      denseRank8 (classicEightVec X) ≠ r) :=
  ⟨fun h ↦ peakRanks_realised h hr,
    fun h X _ _ _ ↦ nonGchProfile_not_realised_of_gch h (peakRanks_not_gch hr) X⟩

assert_standard_axioms peakRanks_realised
assert_standard_axioms strict_independence_peakRanks

end TopologyByExample.Cardinals
