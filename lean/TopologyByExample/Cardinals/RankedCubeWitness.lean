/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.RankedCubeBounds
public import TopologyByExample.Cardinals.RankedCubePaths
public import TopologyByExample.Cardinals.RankedCubeLindelof
public import TopologyByExample.Cardinals.ClassicSixWitnesses

/-!
# Singular character strictly below density

The ranked cube has small cellularity and Lindelöf degree. By adding two
summands we can vary these independently below the character. At the first
limit beth this gives eleven unconditional profiles, and nine more when
the continuum is large.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.RankedCube

/-- The ranked cube can have singular character and strictly larger density
even when the space is Lindelöf with countable cellularity. -/
theorem exists_vec {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (h : κ < κ ^ ℵ₀) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, Order.succ κ, Order.succ κ, ℵ₀, κ, Order.succ κ] := by
  obtain ⟨s⟩ := exists_scheme hκ h
  have hL := (lindelofDegree_eq_aleph0_iff (X := Point s)).mpr (lindelof s)
  refine ⟨Point s, inferInstance, infinite s hκ, inferInstance, ?_⟩
  ext i
  fin_cases i <;> simp [classicSixVec, cellularity_eq s, density_eq s hκ, weight_eq s hκ, hL,
    character_eq s hκ, card_eq s hκ]

/-- Vary the cellularity and Lindelöf degree independently by taking sums. -/
theorem exists_sum {κ μ ν : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (h : κ < κ ^ ℵ₀)
    (hμ : ℵ₀ ≤ μ) (hν : ℵ₀ ≤ ν) (hm : μ ≤ κ) (hn : ν ≤ κ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![μ, Order.succ κ, Order.succ κ, ν, κ, Order.succ κ] := by
  obtain ⟨X, t, hi, ht, hv⟩ := exists_vec hκ h
  have hf : classicSixVec (FortCard μ) = ![μ, μ, μ, ℵ₀, μ, μ] := by
    ext i
    fin_cases i <;> simp [classicSixVec, FortCard.cellularity_eq hμ, FortCard.density_eq hμ,
      FortCard.weight_eq hμ, FortCard.lindelofDegree_eq, FortCard.character_eq hμ,
      FortCard.card_eq hμ]
  have : T2Space (FinalSegCantor ν hν) := FinalSegCantor.t2Space hν
  refine ⟨(X ⊕ FortCard μ) ⊕ FinalSegCantor ν hν, inferInstance, inferInstance,
    inferInstance, ?_⟩
  ext i
  rw [classicSixVec_sum, classicSixVec_sum, hv, hf, classicSixVec_finalSegCantor hν]
  have hm' := hm.trans (Order.le_succ κ)
  have hn' := Order.succ_le_succ hn
  fin_cases i <;> simp [max_eq_right hμ, max_eq_left hμ, max_eq_right hν,
    max_eq_left hm', max_eq_left hn', max_eq_left hm, max_eq_left hn]

private noncomputable def chain (a b c : Cardinal.{0}) : ℕ → Cardinal.{0}
  | 0 => ℵ₀
  | 1 => a
  | 2 => b
  | 3 => c
  | n + 4 => singSuccChain (n + 3)

private theorem chain_strict {a b c : Cardinal.{0}} (ha : ℵ₀ < a) (hb : a < b)
    (hc : b < c) (hd : c < bethOmega) : StrictMono (chain a b c) := by
  apply strictMono_nat_of_lt_succ
  rintro (_ | _ | _ | _ | n)
  · exact ha
  · exact hb
  · exact hc
  · exact hd
  · exact singSuccChain_strictMono (Nat.lt_succ_self (n + 3))

/-- Rank of a sum with three intermediate cardinal levels below the character. -/
def sumRank (p : ℕ) (ij : Fin 4 × Fin 4) :=
  denseRankNat8 ![0, p, ij.1.val, 5, 5, ij.2.val, 4, 5]

private theorem rank_realised {a b c : Cardinal.{0}} {p : ℕ}
    (hg : StrictMono (chain a b c)) (hp : chain a b c p = 𝔠) (ij : Fin 4 × Fin 4) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = sumRank p ij := by
  have lo (i : Fin 4) : ℵ₀ ≤ chain a b c i.val := hg.monotone (Nat.zero_le _)
  have hi (i : Fin 4) : chain a b c i.val ≤ bethOmega := hg.monotone i.isLt.le
  obtain ⟨X, t, hinf, ht, hv⟩ := exists_sum aleph0_le_bethOmega bethOmega_lt_pow_aleph0
    (lo ij.1) (lo ij.2) (hi ij.1) (hi ij.2)
  refine ⟨X, t, hinf, ht, ?_⟩
  have h8 : classicEightVec X = fun i ↦
      chain a b c ((![0, p, ij.1.val, 5, 5, ij.2.val, 4, 5] : Fin 8 → ℕ) i) := by
    ext i
    fin_cases i
    · rfl
    · exact hp.symm
    · exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact congrFun hv 5
  rw [h8, denseRank8_comp_strictMono hg]
  rfl

/-- Eleven singular-character profiles with no rank between ℵ₀ and the continuum. -/
def ranks : List Rank8 :=
  [(0, 0), (0, 1), (0, 2), (1, 0), (1, 1), (1, 2), (2, 0), (2, 1), (2, 2),
    (2, 3), (3, 2)].map (sumRank 1)

/-- All eleven profiles in the former singular-character group occur in ZFC. -/
theorem ranks_realised {r : Rank8} (hr : r ∈ ranks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  obtain ⟨ij, _, rfl⟩ := List.mem_map.mp hr
  exact rank_realised (p := 1) (chain_strict (bethSeq_strictMono (by decide : 0 < 1))
    (bethSeq_strictMono (by decide : 1 < 2)) (bethSeq_strictMono (by decide : 2 < 3))
    (bethSeq_lt_bethOmega 3)) two_power_aleph0 ij

/-- One or two distinct ranks between ℵ₀ and the continuum. -/
def gaps : List Rank8 :=
  [(0, 1), (1, 0), (1, 1), (1, 2), (1, 3), (2, 1), (3, 1)].map (sumRank 2) ++
    [(1, 2), (2, 1)].map (sumRank 3)

/-- The nine profiles with a gap occur when the continuum is large. -/
theorem gaps_realised (h : aleph Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
    {r : Rank8} (hr : r ∈ gaps) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  have hg := condChain_strictMono h
  rcases List.mem_append.mp hr with hr | hr
  · obtain ⟨ij, _, rfl⟩ := List.mem_map.mp hr
    exact rank_realised (p := 2) (chain_strict (hg (by decide : 0 < 1)) (hg (by decide : 1 < 7))
      (hg (by decide : 7 < 8)) (bethSeq_lt_bethOmega 2)) condChain_seven ij
  · obtain ⟨ij, _, rfl⟩ := List.mem_map.mp hr
    exact rank_realised (p := 3) (chain_strict (hg (by decide : 0 < 1)) (hg (by decide : 1 < 2))
      (hg (by decide : 2 < 7)) (bethSeq_lt_bethOmega 1)) condChain_seven ij

assert_standard_axioms exists_scheme
assert_standard_axioms exists_sum
assert_standard_axioms ranks_realised
assert_standard_axioms gaps_realised

end TopologyByExample.Cardinals.RankedCube
