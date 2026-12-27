/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomExtension.PartitionReading
import TopologyByExample.Forcing.Cichon.FourModels
import TopologyByExample.Forcing.PPoint.Recursion
import TopologyByExample.Forcing.Random.AvoidanceDense
import TopologyByExample.Forcing.Random.AvoidanceMeasure
import TopologyByExample.Forcing.Random.Complement
import TopologyByExample.Forcing.Random.ExhaustionSequence
import TopologyByExample.Forcing.Random.NullAvoidance
import TopologyByExample.Forcing.Random.Predense
import TopologyByExample.Forcing.Random.Sierpinski
import TopologyByExample.Forcing.Random.Uniformity

/-!
# A sequence of disjoint closed sets chosen by recursion

Assume CH and fix a set `𝒜` of trees. There are only `ℵ₁` pairs of a tree `T` and a relation `H`
between strings. At stage `α` of a recursion of length `ω₁`, choose if possible a closed nowhere
dense set `K`, disjoint from those chosen before, which contains all strings related by `H` to a
string of some subtree of `T` in `𝒜`, where `(T, H)` is pair number `α`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomPartition

open TransitiveModel BorelIn

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The relation `H` maps some subtree of `T` from the family `𝒜` into `K`. -/
def Maps (𝒜 T H K : ZFSet.{u}) : Prop :=
  ∃ S ∈ 𝒜, S ⊆ T ∧ ∀ s ∈ S, ∀ t ∈ rndBinSeqs, ZFSet.pair s t ∈ H → t ∈ K

/-- A closed nowhere dense set, given by its tree. -/
def Thin (K : ZFSet.{u}) : Prop := Down K ∧ IsNowhereDenseTree K

private theorem thin_empty : Thin (∅ : ZFSet.{u}) :=
  ⟨⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun s hs ↦ ⟨s, hs, fun _ h ↦ h, ZFSet.notMem_empty _⟩⟩

private theorem exists_thin_set (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ W ∈ M, ∀ K, K ∈ W ↔ K ∈ M ∧ Thin K := by
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hd : Definable1 M Thin := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
        (ρ 0 ⊆ ρ 1 ∧ ∀ t ∈ ρ 0, ∀ s ∈ ρ 1, s ⊆ t → s ∈ ρ 0) ∧
        ρ 0 ⊆ ρ 1 ∧ ∀ s ∈ ρ 1, ∃ t ∈ ρ 1, s ⊆ t ∧ t ∉ ρ 0) :=
      ((PureDelta0.subset 0 1).and (PureDelta0.ball 0 (PureDelta0.ball 2
        ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 2))))).and
      ((PureDelta0.subset 0 1).and (PureDelta0.ball 1 (PureDelta0.bex 2
        ((PureDelta0.subset 1 0).and (PureDelta0.mem 0 2).not))))
    exact (h.toDefinable1 (M := M) [rndBinSeqs] (by simp [hB])).of_iff fun _ _ ↦ Iff.rfl
  refine ⟨_, sep_mem_of_definable hd (powersetIn_mem hB), fun K ↦ ?_⟩
  rw [ZFSet.mem_sep, mem_powersetIn hB]
  exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, h.2.1.1⟩, h.2⟩⟩

private theorem exists_enumeration (hCH : CHIn M) : ∃ E ∈ M,
    ZFSet.IsFunc (aleph1In M) (ZFSet.prod (powersetIn M rndBinSeqs)
      (powersetIn M (ZFSet.prod rndBinSeqs rndBinSeqs))) E ∧
    ∀ c ∈ ZFSet.prod (powersetIn M rndBinSeqs) (powersetIn M (ZFSet.prod rndBinSeqs rndBinSeqs)),
      ∃ α ∈ aleph1In M, apply E α = c := by
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hBB := prod_mem hB hB
  have hle {A : ZFSet.{u}} (hA : A ∈ M) (hc : IsCountableIn M A) :
      HasInjectionIn M (powersetIn M A) (aleph1In M) :=
    hasInjectionIn_trans (powersetIn_mem hA) (powersetIn_mem hW) h1
      (hasInjectionIn_powersetIn_of_hasInjectionIn hA hW hc) hCH
  have hPB := powersetIn_mem hB
  have hPBB := powersetIn_mem hBB
  exact rnd_surj_of_inj h1 (prod_mem hPB hPBB) (x₀ := ZFSet.pair ∅ ∅) (ZFSet.pair_mem_prod.mpr
    ⟨(mem_powersetIn hB).mpr ⟨empty_mem _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
      (mem_powersetIn hBB).mpr ⟨empty_mem _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩)
    (hasInjectionIn_trans (prod_mem hPB hPBB) (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map hPB hPBB h1 h1 (hle hB isCountableIn_rndBinSeqs)
        (hle hBB (isCountableIn_prod hB hB isCountableIn_rndBinSeqs isCountableIn_rndBinSeqs)))
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In))

/-- Under CH there is a sequence of `ℵ₁` disjoint closed nowhere dense sets such that for each
tree `T` and relation `H` some stage maps part of `T` into its closed set, if any thin set
disjoint from the earlier ones would allow this. -/
theorem exists_stages (hCH : CHIn M) {𝒜 : ZFSet.{u}} (h𝒜 : 𝒜 ∈ M) :
    ∃ F ∈ M, ZFSet.IsFunc (aleph1In M) (powersetIn M rndBinSeqs) F ∧
      (∀ α ∈ aleph1In M, Thin (apply F α)) ∧
      (∀ α ∈ aleph1In M, ∀ β ∈ α, Apart (apply F α) (apply F β)) ∧
      ∀ T ∈ powersetIn M rndBinSeqs, ∀ H ∈ powersetIn M (ZFSet.prod rndBinSeqs rndBinSeqs),
        ∃ α ∈ aleph1In M, (∃ K ∈ M, Thin K ∧ Maps 𝒜 T H K ∧ ∀ β ∈ α, Apart K (apply F β)) →
          Maps 𝒜 T H (apply F α) := by
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨E, hE, hEf, hEs⟩ := exists_enumeration hCH
  obtain ⟨W, hWM, hWm⟩ := exists_thin_set M
  let Q (α f K : ZFSet.{u}) := (∃ c ∈ ran E, ZFSet.pair α c ∈ E ∧ ∃ T H, c = ZFSet.pair T H ∧
    ∃ S ∈ 𝒜, S ⊆ T ∧ ∀ s ∈ S, ∀ t ∈ rndBinSeqs, ZFSet.pair s t ∈ H → t ∈ K) ∧
    ∀ A ∈ ran f, ∃ n ∈ ZFSet.omega, ∀ t ∈ K, dom t = n → t ∉ A
  have hQ : Definable3 M Q := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∃ c ∈ ran (ρ 3), ZFSet.pair (ρ 0) c ∈ ρ 3 ∧
        ∃ T H, c = ZFSet.pair T H ∧ ∃ S ∈ ρ 4, S ⊆ T ∧ ∀ s ∈ S, ∀ t ∈ ρ 5,
          ZFSet.pair s t ∈ H → t ∈ ρ 2) ∧
        ∀ A ∈ ran (ρ 1), ∃ n ∈ ρ 6, ∀ t ∈ ρ 2, dom t = n → t ∉ A) :=
      (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and (PureDelta0.bex_pair 0
        (PureDelta0.bex 7 ((PureDelta0.subset 0 2).and (PureDelta0.ball 0 (PureDelta0.ball 10
          ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.mem 0 8))))))))).and
      (PureDelta0.ball_ran 1 (PureDelta0.bex 7 (PureDelta0.ball 4
        ((rnd_pureDelta0_domEq 0 1).imp (PureDelta0.mem 0 2).not))))
    exact (h.toDefinable3 (M := M) [E, 𝒜, rndBinSeqs, ZFSet.omega]
      (by simp [hE, h𝒜, hB, hW])).of_iff fun _ _ ↦ Iff.rfl
  let R (α f K : ZFSet.{u}) := Q α f K ∨ K = ∅ ∧ ¬ ∃ K' ∈ W, Q α f K'
  have hR : Definable3 M R :=
    (hQ.or ((DefinablePred.eq_const (empty_mem M) 2).and (DefinablePred.bex_const trans hWM
      (hQ.reindex fun | 0 => 1 | 1 => 2 | _ => 0)).not)).of_iff fun _ _ ↦ Iff.rfl
  have h0 : ∅ ∈ W := (hWm _).mpr ⟨empty_mem M, thin_empty⟩
  obtain ⟨F, hF, hFf, hFs⟩ := exists_recursion_of_definable h1 isOrdinal_aleph1In hWM h0 hR
  have hFR (α) (hα : α ∈ aleph1In M) : R α (restrict F α) (apply F α) := hFs α hα (by
    by_cases h : ∃ K' ∈ W, Q α (restrict F α) K'
    · obtain ⟨K, hK, h⟩ := h
      exact ⟨K, hK, .inl h⟩
    · exact ⟨∅, h0, .inr ⟨rfl, h⟩⟩)
  have hthin (α) (hα : α ∈ aleph1In M) : Thin (apply F α) :=
    ((hWm _).mp (apply_mem_codomain hFf hα)).2
  have hran {α A : ZFSet.{u}} (hα : α ∈ aleph1In M) :
      A ∈ ran (restrict F α) ↔ ∃ β ∈ α, A = apply F β := by
    constructor
    · intro h
      obtain ⟨β, h⟩ := mem_ran.mp h
      obtain ⟨h, hβ⟩ := pair_mem_restrict.mp h
      exact ⟨β, hβ, (apply_eq_of_mem (isFunction_of_isFunc hFf) h).symm⟩
    · rintro ⟨β, hβ, rfl⟩
      exact mem_ran.mpr ⟨β, pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hFf)
        ((dom_eq_of_isFunc hFf).symm ▸ isOrdinal_aleph1In.isTransitive _ hα hβ), hβ⟩⟩
  refine ⟨F, hF, ⟨fun p hp ↦ ?_, hFf.2⟩, hthin, fun α hα β hβ ↦ ?_, fun T hT H hH ↦ ?_⟩
  · obtain ⟨α, hα, K, hK, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hp)
    obtain ⟨hK, hK'⟩ := (hWm _).mp hK
    exact ZFSet.pair_mem_prod.mpr ⟨hα, (mem_powersetIn hB).mpr ⟨hK, hK'.1.1⟩⟩
  · rcases hFR α hα with h | ⟨h, -⟩
    · exact h.2 _ ((hran hα).mpr ⟨β, hβ, rfl⟩)
    · exact ⟨∅, ZFSet.omega_zero, fun t ht ↦ (ZFSet.notMem_empty t (h ▸ ht)).elim⟩
  · obtain ⟨α, hα, he⟩ := hEs _ (ZFSet.pair_mem_prod.mpr ⟨hT, hH⟩)
    have hEα : ZFSet.pair α (ZFSet.pair T H) ∈ E := he ▸
      pair_apply_mem (isFunction_of_isFunc hEf) ((dom_eq_of_isFunc hEf).symm ▸ hα)
    refine ⟨α, hα, fun ⟨K, hK, hKt, hm, ha⟩ ↦ ?_⟩
    rcases hFR α hα with h | ⟨-, h⟩
    · obtain ⟨c, -, hc, T', H', hce, h⟩ := h.1
      obtain rfl := (isFunction_of_isFunc hEf).2 _ _ _ hc hEα
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hce
      exact h
    · refine (h ⟨K, (hWm K).mpr ⟨hK, hKt⟩, ⟨_, mem_ran.mpr ⟨_, hEα⟩, hEα, T, H, rfl, hm⟩,
        fun A hA ↦ ?_⟩).elim
      obtain ⟨β, hβ, rfl⟩ := (hran hα).mp hA
      exact ha β hβ

end TopologyByExample.Forcing.RandomPartition
