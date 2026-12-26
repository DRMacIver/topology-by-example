/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TrivialMiller.Systems
import Mathlib.Algebra.Order.Group.Indicator
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Set.Finite.List
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.RandomGuess.Nonmeagre
import TopologyByExample.Forcing.RandomGuess.Submodel
import TopologyByExample.Forcing.PartitionTight.Strings
import TopologyByExample.Forcing.RandomGuess.Uniformity

/-!
# Points of the ground model which are random over submodels give a small covering number

Let `V ⊆ W` be transitive models with the same `ℵ₁`, and let `V` satisfy the continuum hypothesis.
If each element of `W` belongs to a countable elementary submodel over which one of the chosen
points of `V` is random, then the nowhere dense trees of `V` cover the Cantor space of `W`. So
`cov(ℳ) = ℵ₁` in `W`.

* `exists_tree_of_pass`: a point belongs to a nowhere dense tree.
* `meagreCovering_of_points`: the covering number.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialMiller

open TransitiveModel PartitionForcing PartitionTight PPointLimit RandomGuess RandomGuess.IsGround
open CreatureQSet Encodable
open scoped ENNReal

/-- **Every point in `𝒲` belongs to a nowhere dense tree in `𝒱`**, if each set of strings of finite
weight in `𝒲` is passed by a point in `𝒱`. -/
theorem exists_tree_of_pass {𝒱 𝒲 : Set (Set ℕ)} (h𝒱 : ArithClosed 𝒱) (h𝒲 : ArithClosed 𝒲)
    (h : ∀ T : Set Str, (Ar 𝒲 fun s ↦ s ∈ T) → weight T ≠ ∞ →
      ∃ y : ℕ → Bool, (Ar 𝒱 fun i ↦ y i = true) ∧ Passes y T)
    {z : ℕ → Bool} (hz : Ar 𝒲 fun i ↦ z i = true) :
    ∃ T : Set Str, (Ar 𝒱 fun s ↦ s ∈ T) ∧ (∀ s, ∃ t, s <+: t ∧ t ∉ T) ∧ ∀ k, seg z k ∈ T := by
  classical
  let C (n : ℕ) : Set Str := {s | s.length = 2 ^ (n + 1) ∧
    ∀ i : ℕ, 2 ^ n ≤ i → i < 2 ^ (n + 1) → s[i]? = some (z i)}
  have hC (n : ℕ) : weight (C n) ≤ 2⁻¹ ^ n := by
    have hp : 2 ^ (n + 1) = 2 ^ n + 2 ^ n := by ring
    have h1 : C n ⊆ (fun t : Str ↦ t ++ (seg z (2 ^ (n + 1))).drop (2 ^ n)) ''
        {s | s.length = 2 ^ n} := by
      rintro s ⟨hl, hs⟩
      refine ⟨s.take (2 ^ n), by simp [hl, hp], List.ext_getElem? fun i ↦ ?_⟩
      dsimp
      by_cases h1 : i < 2 ^ n
      · rw [List.getElem?_append_left (by simp [hl, hp, h1]), List.getElem?_take_of_lt h1]
      · obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le (not_lt.mp h1)
        rw [List.getElem?_append_right (by simp [hl, hp]), List.getElem?_drop]
        simp only [List.length_take, hl, hp]
        rw [show 2 ^ n + (2 ^ n + i - min (2 ^ n) (2 ^ n + 2 ^ n)) = 2 ^ n + i by omega]
        by_cases h2 : 2 ^ n + i < 2 ^ n + 2 ^ n
        · rw [hs _ (by omega) (by omega)]
          simp [seg, List.getElem?_range h2]
        · rw [List.getElem?_eq_none (by simp; omega), List.getElem?_eq_none (by omega)]
    refine (weight_mono h1).trans ?_
    rw [weight_image (fun _ _ h ↦ by simpa using h) (k := 2 ^ n) (fun s ↦ by simp [hp]),
      weight_level, one_mul]
    exact pow_le_pow_of_le_one zero_le (by simp) Nat.lt_two_pow_self.le
  have h2 : Primrec fun n : ℕ ↦ 2 ^ n := primrec_two_pow
  obtain ⟨y, hy, k₀, hk₀⟩ := h (⋃ n, C n) (by
    have : Ar 𝒲 fun s : Str ↦ ∃ n : ℕ, s.length = 2 ^ (n + 1) ∧ ∀ i : ℕ, 2 ^ n ≤ i →
        i < 2 ^ (n + 1) → (s[i]? = some true ∧ z i = true) ∨
          (s[i]? = some false ∧ ¬ z i = true) := by
      arith h𝒲 [hz, h2]
    refine this.of_iff fun s ↦ ?_
    simp only [C, Set.mem_iUnion, Set.mem_ofPred_eq]
    refine exists_congr fun n ↦ and_congr_right fun _ ↦ forall_congr' fun i ↦
      forall₂_congr fun _ _ ↦ ?_
    cases z i <;> simp) (ne_top_of_le_ne_top (b := 1 + 1) (by simp)
      ((weight_iUnion_le _).trans ((tsum_le_tsum hC).trans (by
        rw [ENNReal.tsum_geometric, ENNReal.one_sub_inv_two, inv_inv]
        norm_num))))
  let T : Set Str := {s | ∀ n : ℕ, k₀ ≤ 2 ^ (n + 1) → 2 ^ (n + 1) ≤ s.length →
    ∃ i : ℕ, 2 ^ n ≤ i ∧ i < 2 ^ (n + 1) ∧ ¬ s[i]? = some (y i)}
  refine ⟨T, ?_, fun s ↦ ?_, fun k n hn hk ↦ ?_⟩
  · have : Ar 𝒱 fun s : Str ↦ ∀ n : ℕ, k₀ ≤ 2 ^ (n + 1) → 2 ^ (n + 1) ≤ s.length →
        ∃ i : ℕ, 2 ^ n ≤ i ∧ i < 2 ^ (n + 1) ∧
          ¬ ((s[i]? = some true ∧ y i = true) ∨ (s[i]? = some false ∧ ¬ y i = true)) := by
      have h0 : Primrec fun _ : Str × ℕ ↦ k₀ := .const _
      arith h𝒱 [hy, h2, h0]
    refine this.of_iff fun s ↦ ?_
    simp only [T, Set.mem_ofPred_eq]
    refine forall_congr' fun n ↦ forall₂_congr fun _ _ ↦ exists_congr fun i ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦ not_congr ?_
    cases y i <;> simp
  · let n := s.length + k₀
    have hn : n < 2 ^ n := Nat.lt_two_pow_self
    have hp : 2 ^ (n + 1) = 2 ^ n + 2 ^ n := by ring
    refine ⟨s ++ (seg y (2 ^ (n + 1))).drop s.length, by simp, fun h ↦ ?_⟩
    obtain ⟨i, h1, h2, h3⟩ := h n (by omega) (by simp; omega)
    refine h3 ?_
    rw [List.getElem?_append_right (by omega), List.getElem?_drop,
      show s.length + (i - s.length) = i by omega]
    simp [seg, h2]
  · by_contra! hc
    simp only [length_seg] at hk
    refine hk₀ (2 ^ (n + 1)) hn (Set.mem_iUnion.mpr ⟨n, by simp, fun i h1 h2 ↦ ?_⟩)
    have h3 := hc i h1 h2
    simp only [seg, List.getElem?_map] at h3 ⊢
    rw [List.getElem?_range (by omega)] at h3 ⊢
    exact h3.symm

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {ι r : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ}

/-- Each set of strings of finite weight in `W` is passed by a point in `V`. -/
theorem exists_passes (h : IsGround V ι r U) (hs : Supplied W (pointSystems V U))
    {T : Set Str} (hT : Ar (reals W) fun s ↦ s ∈ T) (hw : weight T ≠ ∞) :
    ∃ y : ℕ → Bool, (Ar (reals V) fun i ↦ y i = true) ∧ Passes y T := by
  have h𝒱 := arithClosed_reals (V := V)
  have hTW : natSet.{u} {n | ∃ s : Str, encode s = n ∧ s ∈ T} ∈ W := image_mem hT
  obtain ⟨θ, hθ, hθr, hθ1, N, hN, hxN, _, ⟨δ, hδ, rfl⟩, hTN, hG⟩ :=
    hs _ (pair_mem hTW primSet_mem)
  have hm : Model W θ N := ⟨hθ, hθr, hθ1, hN⟩
  obtain ⟨h1, h2⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hxN
  have hma : ArithModel W θ N := ⟨hm, h2⟩
  refine ⟨ptY (U δ), ?_, passes_of_good hma hTN hG ?_ hw⟩
  · have h1 := ar_mem (h.real δ hδ).1
    have : Ar (reals V) fun n : ℕ ↦ n ∈ RandomGuess.row (U δ) 0 := by
      simp only [RandomGuess.row, Set.mem_ofPred_eq]
      arith h𝒱 [h1, Primrec₂.natPair]
    exact this.of_iff fun n ↦ by simp [ptY, pt]
  · have h3 : {n | ∃ s : Str, encode s = n ∧ s ∈ T} ∈ reals N := h1
    have hA := hma.arithClosed
    refine ((ar_mem h3).comp hA (f := fun s : Str ↦ encode s) (by arith hA)).of_iff fun s ↦ ?_
    constructor
    · rintro ⟨s', he, h⟩
      exact encode_injective he ▸ h
    · exact fun h ↦ ⟨s, rfl, h⟩

/-- **The covering number.** -/
theorem meagreCovering_of_points (h : IsGround V ι r U) (hVW : V ⊆ W)
    (hs : Supplied W (pointSystems V U)) (h1 : aleph1In V = aleph1In W) :
    MeagreCoveringEqAleph1In W := by
  have hB := rndBinSeqs_mem (M := V)
  have hP := powersetIn_mem hB
  let ℱ := ZFSet.sep (fun T ↦ ∀ s ∈ rndBinSeqs, ∃ t ∈ rndBinSeqs, s ⊆ t ∧ t ∉ T)
    (powersetIn V rndBinSeqs)
  have hℱ : ℱ ∈ V := sep_mem_of_definable (by zfdef) hP
  have hc : HasInjectionIn V ℱ (aleph1In V) :=
    hasInjectionIn_trans hℱ hP aleph1In_mem (hasInjectionIn_of_subset hℱ ZFSet.sep_subset)
      (hasInjectionIn_trans hP (powersetIn_mem omega_mem) aleph1In_mem
        (hasInjectionIn_powersetIn_of_hasInjectionIn hB omega_mem isCountableIn_rndBinSeqs)
        ⟨ι, h.memι, h.inj⟩)
  obtain ⟨i, hi, hii⟩ := hc
  refine ⟨ℱ, hVW hℱ, ⟨i, hVW hi, h1 ▸ hii⟩, fun T hT ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨h2, h3⟩ := ZFSet.mem_sep.mp hT
    exact ⟨((mem_powersetIn hB).mp h2).2, h3⟩
  · obtain ⟨z, hz, hzx⟩ := exists_real hx
    obtain ⟨T, hT, hTn, hzT⟩ := exists_tree_of_pass arithClosed_reals
      arithClosed_reals (fun _ ↦ exists_passes h hs) (ar_mem hz)
    obtain ⟨e, he, heB, heT⟩ := exists_treeSet hT
    refine ⟨e, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hB).mpr ⟨he, heB⟩, fun s hs ↦ ?_⟩,
      fun s hs hsx ↦ ?_⟩
    · obtain ⟨s, rfl⟩ := exists_toSet hs
      obtain ⟨t, hst, ht⟩ := hTn s
      exact ⟨_, toSet_mem t, toSet_subset.mpr hst, fun h ↦ ht ((heT t).mp h)⟩
    · obtain ⟨s, rfl⟩ := exists_toSet hs
      rw [heT, (hzx s).mp hsx]
      exact hzT _

end TopologyByExample.Forcing.TrivialMiller
