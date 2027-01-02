/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PartialFunctions
public import TopologyByExample.Forcing.Poset.Split
public import TopologyByExample.Forcing.Poset.Superset
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Cohen forcing

The poset `Add(ω, κ)` of finite partial functions from `κ × ω` to `2` in a transitive model.

This file was written by Gemini (Google's AI model), Claude (Anthropic's AI model)
and Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- The Cohen forcing poset `Add(ω, κ)` in `M`: finite partial functions `κ × ω ⇀ 2`, ordered
by reverse inclusion (`p ≤ q ↔ q ⊆ p`) with top element `∅`. -/
def cohenPoset (M : Set ZFSet.{u}) [TransitiveZF M] (κ : ZFSet.{u}) (hκM : κ ∈ M) :
    ForcingPoset M :=
  supersetPoset (finPartialFunsIn_mem (TransitiveModel.prod_mem hκM TransitiveModel.omega_mem)
    zfNat_two_mem) (empty_mem_finPartialFunsIn (TransitiveModel.prod_mem hκM
      TransitiveModel.omega_mem) zfNat_two_mem) fun _ _ ↦ ZFSet.empty_subset _

theorem mem_cohenPoset_P {κ p : ZFSet.{u}} (hκM : κ ∈ M) :
    p ∈ (cohenPoset M κ hκM).P ↔
      p ∈ M ∧ p ⊆ ZFSet.prod (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2) ∧
        IsFunction p ∧ IsFiniteIn M (dom p) :=
  mem_finPartialFunsIn (TransitiveModel.prod_mem hκM TransitiveModel.omega_mem) zfNat_two_mem

theorem cohenPoset_le_iff {κ p q : ZFSet.{u}} (hκM : κ ∈ M) :
    (cohenPoset M κ hκM).Le p q ↔
      p ∈ (cohenPoset M κ hκM).P ∧ q ∈ (cohenPoset M κ hκM).P ∧ q ⊆ p :=
  supersetPoset_le

/-- A Cohen condition can be extended by a value at a new argument. -/
theorem insert_mem_cohenPoset {κ p x b : ZFSet.{u}} (hκM : κ ∈ M) (hp : p ∈ (cohenPoset M κ hκM).P)
    (hx : x ∈ ZFSet.prod κ ZFSet.omega) (hxp : x ∉ dom p) (hb : b ∈ zfNat.{u} 2) :
    insert (ZFSet.pair x b) p ∈ (cohenPoset M κ hκM).P := by
  obtain ⟨hpM, hps, hpf, hpc⟩ := (mem_cohenPoset_P hκM).mp hp
  have hxM := TransitiveModel.trans (TransitiveModel.prod_mem hκM TransitiveModel.omega_mem) hx
  refine (mem_cohenPoset_P hκM).mpr ⟨TransitiveModel.insert_mem (TransitiveModel.pair_mem hxM
    (TransitiveModel.trans zfNat_two_mem hb)) hpM, fun z hz ↦ ?_, isFunction_insert_pair hpf hxp,
    ?_⟩
  · obtain rfl | hz := ZFSet.mem_insert_iff.mp hz
    exacts [ZFSet.pair_mem_prod.mpr ⟨hx, hb⟩, hps hz]
  · rw [dom_insert_pair]
    exact isFiniteIn_insert hxM (dom_mem hpM) hpc

open TransitiveModel

variable {κ : ZFSet.{u}}

/-- Two Cohen conditions in `Add(ω, κ)` agreeing on their shared domain are compatible via
`p₁ ∪ p₂`. -/
theorem cohenPoset_union_compat {p₁ p₂ : ZFSet.{u}} (hκM : κ ∈ M)
    (hp₁ : p₁ ∈ (cohenPoset M κ hκM).P) (hp₂ : p₂ ∈ (cohenPoset M κ hκM).P)
    (hAgree : ∀ x y₁ y₂, ZFSet.pair x y₁ ∈ p₁ → ZFSet.pair x y₂ ∈ p₂ → y₁ = y₂) :
    (cohenPoset M κ hκM).Compat p₁ p₂ := by
  obtain ⟨hp₁M, hp₁sub, hp₁Fn, hp₁Fin⟩ := (mem_cohenPoset_P hκM).mp hp₁
  obtain ⟨hp₂M, hp₂sub, hp₂Fn, hp₂Fin⟩ := (mem_cohenPoset_P hκM).mp hp₂
  have hFn : IsFunction (p₁ ∪ p₂) := by
    refine ⟨fun z hz => (ZFSet.mem_union.mp hz).elim (hp₁Fn.1 z) (hp₂Fn.1 z),
      fun x y₁ y₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_union.mp h1 with h1 | h1 <;> rcases ZFSet.mem_union.mp h2 with h2 | h2
    · exact hp₁Fn.2 x y₁ y₂ h1 h2
    · exact hAgree x y₁ y₂ h1 h2
    · exact (hAgree x y₂ y₁ h2 h1).symm
    · exact hp₂Fn.2 x y₁ y₂ h1 h2
  have hDomU : dom (p₁ ∪ p₂) = dom p₁ ∪ dom p₂ := by
    ext x; simp only [mem_dom, ZFSet.mem_union]
    exact ⟨fun ⟨y, h⟩ => h.elim (fun h1 => Or.inl ⟨y, h1⟩) (fun h2 => Or.inr ⟨y, h2⟩),
      fun h => h.elim (fun ⟨y, h1⟩ => ⟨y, Or.inl h1⟩) (fun ⟨y, h2⟩ => ⟨y, Or.inr h2⟩)⟩
  have hU : p₁ ∪ p₂ ∈ (cohenPoset M κ hκM).P := (mem_cohenPoset_P hκM).mpr
    ⟨TransitiveModel.union_mem hp₁M hp₂M,
     fun z hz => (ZFSet.mem_union.mp hz).elim (fun h => hp₁sub h) (fun h => hp₂sub h),
     hFn, hDomU ▸ isFiniteIn_union (dom_mem hp₁M) (dom_mem hp₂M) hp₁Fin hp₂Fin⟩
  exact ⟨p₁ ∪ p₂, hU,
    (cohenPoset_le_iff hκM).mpr ⟨hU, hp₁, fun _ h => ZFSet.mem_union.mpr (Or.inl h)⟩,
    (cohenPoset_le_iff hκM).mpr ⟨hU, hp₂, fun _ h => ZFSet.mem_union.mpr (Or.inr h)⟩⟩

/-- For distinct `α ≠ β ∈ κ`, the set of Cohen conditions distinguishing the `α`-th and `β`-th
Cohen reals is in `M` and dense in `cohenPoset M κ hκM`. -/
theorem cohenPoset_dense_diff {κ α β : ZFSet.{u}} (hκM : κ ∈ M)
    (hα : α ∈ κ) (hβ : β ∈ κ) (hne : α ≠ β) :
    let D := ZFSet.sep (fun p => ∃ n ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair α n) (zfNat.{u} 1) ∈ p ∧
      ZFSet.pair (ZFSet.pair β n) (zfNat.{u} 0) ∈ p) (cohenPoset M κ hκM).P
    D ∈ M ∧ (cohenPoset M κ hκM).IsDense D := by
  have hαM := TransitiveModel.trans hκM hα
  have hβM := TransitiveModel.trans hκM hβ
  have h0 := TransitiveModel.zfNat_mem (M := M) 0
  have h1 := TransitiveModel.zfNat_mem (M := M) 1
  refine ⟨TransitiveModel.sep_mem_of_definable (by zfdef) (cohenPoset M κ hκM).P_mem,
    fun p hp ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_notMem_pair_dom ((mem_cohenPoset_P hκM).mp hp).2.2.2 α β
  obtain ⟨q, hq, h⟩ := exists_split_of_insert (cohenPoset_le_iff hκM)
    (fun _ hp _ hx hxp _ hb ↦ insert_mem_cohenPoset hκM hp hx hxp hb)
    ⟨_, zfNat_mem_omega n, hn⟩ hp hα hβ hne
  exact ⟨q, ZFSet.mem_sep.mpr ⟨hq.mem_left, h⟩, hq⟩

end TopologyByExample.Forcing
