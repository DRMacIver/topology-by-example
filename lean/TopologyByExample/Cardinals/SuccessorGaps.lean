/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.RankedCubeWitness

/-!
# Sums at successors of the continuum and of the first limit beth

Insert ℵ₁ below the continuum in each of two cardinal chains. A discrete
or Fort summand of that size gives a previously absent intermediate level
for cellularity, Lindelöf degree or character. The other summands use
final-segment spaces, Katětov extensions and a ranked cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

namespace SuccessorGap

private noncomputable def insertAlephOne (f : ℕ → Cardinal.{0}) : ℕ → Cardinal.{0}
  | 0 => ℵ₀
  | 1 => aleph 1
  | n + 2 => f (n + 1)

private theorem insertAlephOne_strictMono (h : aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
    {f : ℕ → Cardinal.{0}} (hf : StrictMono f) (h₁ : f 1 = 𝔠) :
    StrictMono (insertAlephOne f) := by
  apply strictMono_nat_of_lt_succ
  rintro (_ | _ | n)
  · exact condChain_strictMono h (by decide : 0 < 1)
  · exact (condChain_strictMono h (by decide : 1 < 7)).trans_eq (condChain_seven.trans h₁.symm)
  · exact hf (Nat.lt_succ_self (n + 1))

private def shift : ℕ → ℕ
  | 0 => 0
  | n + 1 => n + 2

private def rank (a : CondAtom) (v : Fin 6 → ℕ) : Rank8 :=
  let m := fun i ↦ max (a.vec i) (shift (v i))
  denseRankNat8 ![0, 2, m 0, m 1, m 2, m 3, m 4, m 5]

private theorem sum_rank (h : aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
    {f : ℕ → Cardinal.{0}} (hf : StrictMono f) (h₀ : f 0 = ℵ₀) (h₁ : f 1 = 𝔠)
    (a : CondAtom) (ha : ∀ i, a.vec i ≤ 1)
    {X : Type} [TopologicalSpace X] [Infinite X] [T2Space X] {v : Fin 6 → ℕ}
    (hv : classicSixVec X = fun i ↦ f (v i)) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Infinite Y ∧ T2Space Y ∧
      denseRank8 (classicEightVec Y) = rank a v := by
  have hg := insertAlephOne_strictMono h hf h₁
  have he (i : Fin 6) : condChain (a.vec i) = insertAlephOne f (a.vec i) := by
    have hi := ha i
    rcases (show a.vec i = 0 ∨ a.vec i = 1 by omega) with H | H <;> rw [H] <;> rfl
  have hs (n : ℕ) : f n = insertAlephOne f (shift n) := by
    cases n
    · exact h₀
    · rfl
  have : Infinite (a.space h) := a.instInf h
  have : T2Space (a.space h) := a.instT2 h
  refine ⟨a.space h ⊕ X, inferInstance, inferInstance, inferInstance, ?_⟩
  let m := fun i ↦ max (a.vec i) (shift (v i))
  have hv' (i : Fin 6) : classicSixVec (a.space h ⊕ X) i = insertAlephOne f (m i) := by
    rw [classicSixVec_sum, congrFun (a.sound h) i, congrFun hv i, he i, hs (v i)]
    exact hg.monotone.map_max.symm
  have h8 : classicEightVec (a.space h ⊕ X) = fun j ↦
      insertAlephOne f ((![0, 2, m 0, m 1, m 2, m 3, m 4, m 5] : Fin 8 → ℕ) j) := by
    funext j
    fin_cases j
    · rfl
    · exact h₁.symm
    · exact hv' 0
    · exact hv' 1
    · exact hv' 2
    · exact hv' 3
    · exact hv' 4
    · exact hv' 5
  rw [h8, denseRank8_comp_strictMono hg]
  rfl

private theorem succ_realised (h : aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
    (a : SuccAtom) (l : List SuccAtom) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Infinite Y ∧ T2Space Y ∧
      denseRank8 (classicEightVec Y) = rank (.disc 1) (succRecipeVec a l) := by
  have : Infinite (evalSuccSpace a l) := instInfEvalSucc a l
  have : T2Space (evalSuccSpace a l) := instT2EvalSucc a l
  exact sum_rank h succChain_strictMono rfl rfl (.disc 1) (by decide) (evalSuccSpace_sound a l)

private theorem ranked_realised (h : aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0})) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Infinite Y ∧ T2Space Y ∧
      denseRank8 (classicEightVec Y) = ⟨0, 2, 3, 4, 4, 1, 3, 4⟩ := by
  obtain ⟨X, t, hX, ht, hv⟩ := RankedCube.exists_sum aleph0_le_bethOmega
    bethOmega_lt_pow_aleph0 aleph0_le_bethOmega le_rfl le_rfl aleph0_le_bethOmega
  have hv' : classicSixVec X = fun i ↦
      singSuccChain ((![3, 4, 4, 0, 3, 4] : Fin 6 → ℕ) i) := by
    rw [hv]
    funext i
    fin_cases i <;> rfl
  have he : (⟨0, 2, 3, 4, 4, 1, 3, 4⟩ : Rank8) = rank (.disc 1) ![3, 4, 4, 0, 3, 4] := by
    decide +kernel
  rw [he]
  exact sum_rank h singSuccChain_strictMono rfl rfl (.disc 1) (by decide)
    (v := ![3, 4, 4, 0, 3, 4]) hv'

private theorem baire_realised (h : aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0})) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Infinite Y ∧ T2Space Y ∧
      denseRank8 (classicEightVec Y) = ⟨0, 2, 3, 4, 4, 3, 1, 4⟩ := by
  have : Infinite SingSuccAtom.fsb.space := SingSuccAtom.fsb.instInf
  have : T2Space SingSuccAtom.fsb.space := SingSuccAtom.fsb.instT2
  have he : (⟨0, 2, 3, 4, 4, 3, 1, 4⟩ : Rank8) = rank (.fort 1) SingSuccAtom.fsb.vec := by
    decide +kernel
  rw [he]
  exact sum_rank h singSuccChain_strictMono rfl rfl (.fort 1) (by decide)
    (v := SingSuccAtom.fsb.vec) SingSuccAtom.fsb.sound

end SuccessorGap

/-- Six profiles with density a successor and exactly one level below the
continuum strictly above ℵ₀. -/
def successorGaps : List Rank8 := [
  ⟨0, 2, 1, 3, 3, 2, 2, 3⟩,
  ⟨0, 2, 1, 3, 3, 3, 2, 3⟩,
  ⟨0, 2, 1, 4, 4, 3, 3, 4⟩,
  ⟨0, 2, 1, 4, 4, 4, 3, 4⟩,
  ⟨0, 2, 3, 4, 4, 1, 3, 4⟩,
  ⟨0, 2, 3, 4, 4, 3, 1, 4⟩
]

theorem successorGaps_length : successorGaps.length = 6 := by decide

theorem successorGaps_sorted : isStrictlySorted (successorGaps.map Rank8.key) = true := by decide

theorem successorGaps_nodup : successorGaps.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key successorGaps successorGaps_sorted

theorem successorGaps_not_ch {r : Rank8} (hr : r ∈ successorGaps) : r.isChRule = false := by
  have h : successorGaps.all (fun r ↦ !r.isChRule) = true := by decide
  simpa using List.all_eq_true.mp h r hr

/-- All six profiles occur under the large-continuum hypothesis. -/
theorem successorGaps_realised (h : aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
    {r : Rank8} (hr : r ∈ successorGaps) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  simp only [successorGaps, List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl | rfl | rfl | rfl | rfl
  · exact SuccessorGap.succ_realised h (.fsc 0) []
  · exact SuccessorGap.succ_realised h (.fsc 0) [.katSucc 0]
  · exact SuccessorGap.succ_realised h (.fsc 1) []
  · exact SuccessorGap.succ_realised h (.fsc 1) [.katSucc 1]
  · exact SuccessorGap.ranked_realised h
  · exact SuccessorGap.baire_realised h

assert_standard_axioms successorGaps_realised

end TopologyByExample.Cardinals
