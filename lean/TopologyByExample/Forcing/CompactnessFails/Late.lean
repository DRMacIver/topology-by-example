/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Stage
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Sequences of late stages

Let `S` be an unbounded subset of `ω₂`. There are an ordinal `δ < ω₂` and an injection of `ω₁` into
`S ∩ δ` such that only countably many values lie below each ordinal smaller than `δ`. Hence `δ` is a
limit ordinal without a countable cofinal set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactnessFails

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S δ e : ZFSet.{u}}

/-- The function `e` maps `ω₁` injectively into the part of `S` below `δ`, and only countably many
values lie below each smaller ordinal. -/
structure LateSequence (M : Set ZFSet.{u}) [TransitiveModel M] (S δ e : ZFSet.{u}) : Prop where
  stage : δ ∈ aleph2In M
  mem : e ∈ M
  func : IsInjection (aleph1In M) (ZFSet.sep (· ∈ S) δ) e
  late : ∀ β ∈ δ, ∃ a ∈ aleph1In M, ∀ ξ α, ZFSet.pair ξ α ∈ e → a ∈ ξ → α ∉ β

/-- Every unbounded set of stages contains such a sequence. -/
theorem exists_lateSequence (hS : S ∈ M) (hS2 : S ⊆ aleph2In M)
    (hu : ∀ γ ∈ aleph2In M, ∃ α ∈ S, γ ∈ α) : ∃ δ e, LateSequence M S δ e := by
  have h1 := aleph1In_mem (M := M)
  have h2 := aleph2In_mem (M := M)
  have ho := isOrdinal_aleph2In (M := M)
  have hcut {δ : ZFSet.{u}} (hδ : δ ∈ M) : ZFSet.sep (· ∈ S) δ ∈ M :=
    sep_mem_of_definable (DefinablePred.mem_const hS 0) hδ
  have hSc : ¬ IsCountableIn M S := fun h ↦ by
    obtain ⟨β, hβ, hs⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hS hS2
      (hasInjectionIn_trans hS omega_mem h1 h
        (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1)))
    obtain ⟨α, hα, hβα⟩ := hu β hβ
    exact ZFSet.mem_asymm hβα (hs hα)
  -- Some proper initial part of `S` is uncountable.
  have hex : ∃ δ ∈ aleph2In M, ¬ IsCountableIn M (ZFSet.sep (· ∈ S) δ) := by
    obtain ⟨f, hf, hfi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hS hSc
    have hrS : ran f ⊆ S := fun y hy ↦ by
      obtain ⟨x, hx⟩ := mem_ran.mp hy
      exact (ZFSet.pair_mem_prod.mp (hfi.1.1 hx)).2
    obtain ⟨δ, hδ, hs⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 (ran_mem hf)
      (fun _ h ↦ hS2 (hrS h)) (hasInjectionIn_ran_of_func h1 hf hfi.1)
    have hc := hcut (trans h2 hδ)
    refine ⟨δ, hδ, fun h ↦ not_isCountableIn_aleph1In (hasInjectionIn_trans h1 hc omega_mem
      ⟨f, hf, ⟨fun z hz ↦ ?_, hfi.1.2⟩, fun x hx y hy z hz ↦ hfi.2 x hx y hy z
        (ZFSet.mem_sep.mp hz).2⟩ h)⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfi.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr
      ⟨ha, ZFSet.mem_sep.mpr ⟨hs (mem_ran.mpr ⟨a, hz⟩), hb⟩⟩
  obtain ⟨δ, ⟨hδ, hδS⟩, hmin⟩ := ZFSet.mem_wf.has_min
    {δ | δ ∈ aleph2In M ∧ ¬ IsCountableIn M (ZFSet.sep (· ∈ S) δ)} hex
  obtain ⟨e, he, hei⟩ := hasInjectionIn_aleph1_of_not_isCountableIn (hcut (trans h2 hδ)) hδS
  refine ⟨δ, e, hδ, he, hei, fun β hβ ↦ ?_⟩
  have hβ2 := ho.isTransitive _ hδ hβ
  have hβS : IsCountableIn M (ZFSet.sep (· ∈ S) β) := by
    by_contra h
    exact hmin β ⟨hβ2, h⟩ hβ
  have hD : Definable1 M (fun ξ ↦ ∃ α ∈ β, ZFSet.pair ξ α ∈ e) :=
    (((PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)).toDefinable1 (M := M) [β, e]
      (by simp [trans h2 hβ2, he])).of_iff fun _ _ ↦ Iff.rfl)
  have hX := sep_mem_of_definable hD h1
  have hXc : IsCountableIn M (ZFSet.sep (fun ξ ↦ ∃ α ∈ β, ZFSet.pair ξ α ∈ e) (aleph1In M)) := by
    refine hasInjectionIn_trans hX (hcut (trans h2 hβ2)) omega_mem
      ⟨restrict e (ZFSet.sep (fun ξ ↦ ∃ α ∈ β, ZFSet.pair ξ α ∈ e) (aleph1In M)),
        restrict_mem he hX, ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ?_⟩, fun ξ hξ η hη α hα h h' ↦ ?_⟩ hβS
    · obtain ⟨hz, ξ, hξ, α, rfl⟩ := mem_restrict.mp hz
      obtain ⟨α', hα', h⟩ := (ZFSet.mem_sep.mp hξ).2
      obtain rfl := (isFunction_of_isFunc hei.1).2 _ _ _ h hz
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.mem_sep.mpr
        ⟨hα', (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (hei.1.1 hz)).2).2⟩⟩
    · obtain ⟨-, α, hα, h⟩ := ZFSet.mem_sep.mp hξ
      exact ⟨α, mem_restrict.mpr ⟨h, ξ, hξ, α, rfl⟩, fun α' h' ↦
        (isFunction_of_isFunc hei.1).2 _ _ _ (mem_restrict.mp h').1 h⟩
    · have h := (mem_restrict.mp h).1
      have h' := (mem_restrict.mp h').1
      exact hei.2 ξ (ZFSet.mem_sep.mp hξ).1 η (ZFSet.mem_sep.mp hη).1 α
        (ZFSet.pair_mem_prod.mp (hei.1.1 h)).2 h h'
  obtain ⟨a, ha, hb⟩ := exists_bound_of_isCountableIn_aleph1 hX ZFSet.sep_subset hXc
  exact ⟨a, ha, fun ξ α h haξ hα ↦ ZFSet.mem_asymm haξ
    (hb ξ (ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hei.1.1 h)).1, α, hα, h⟩))⟩

namespace LateSequence

variable (h : LateSequence M S δ e)
include h

/-- Every countable ordinal has a value, which is a member of `S` below `δ`. -/
theorem exists_value {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M) :
    ∃ α ∈ δ, α ∈ S ∧ ZFSet.pair ξ α ∈ e := by
  obtain ⟨α, hα, -⟩ := h.func.1.2 ξ hξ
  obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (h.func.1.1 hα)).2
  exact ⟨α, h1, h2, hα⟩

/-- The ordinal `δ` is not zero. -/
theorem ne_empty : δ ≠ ∅ := by
  rintro rfl
  obtain ⟨α, hα, -⟩ := h.exists_value (omega_subset_alephNatIn 1 (zfNat_mem_omega 0))
  exact ZFSet.notMem_empty _ hα

/-- The ordinal `δ` is a limit. -/
theorem succ_mem {β : ZFSet.{u}} (hβ : β ∈ δ) : insert β β ∈ δ := by
  have hδo := isOrdinal_aleph2In.mem h.stage
  have hs {a : ZFSet.{u}} (ha : a ∈ aleph1In M) : insert a a ∈ aleph1In M :=
    isLimitOrdinal_aleph1In.2.2 a ha
  rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (hδo.mem hβ)) hδo with h' | h' | h'
  · exact h'
  · -- Otherwise all late values are equal to `β`.
    obtain ⟨a, ha, hl⟩ := h.late β hβ
    have hv {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M) (haξ : a ∈ ξ) : ZFSet.pair ξ β ∈ e := by
      obtain ⟨α, hα, -, hα'⟩ := h.exists_value hξ
      rw [← h'] at hα
      rcases ZFSet.mem_insert_iff.mp hα with rfl | hα
      · exact hα'
      · exact (hl ξ α hα' haξ hα).elim
    have h1 := hv (hs ha) (ZFSet.mem_insert _ _)
    have h2 := hv (hs (hs ha)) (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
    have he := h.func.2 _ (hs ha) _ (hs (hs ha)) β (ZFSet.pair_mem_prod.mp (h.func.1.1 h1)).2 h1 h2
    have hm : insert a a ∈ insert (insert a a) (insert a a) := ZFSet.mem_insert _ _
    rw [← he] at hm
    exact (ZFSet.mem_irrefl _ hm).elim
  · rcases ZFSet.mem_insert_iff.mp h' with rfl | h'
    · exact (ZFSet.mem_irrefl _ hβ).elim
    · exact (ZFSet.mem_asymm hβ h').elim

/-- No countable set is cofinal in `δ`. -/
theorem exists_bound {K : ZFSet.{u}} (hK : K ∈ M) (hKc : IsCountableIn M K) (hKδ : K ⊆ δ) :
    ∃ γ ∈ δ, K ⊆ γ := by
  have hδo := isOrdinal_aleph2In.mem h.stage
  have hR : Definable2 M (fun k a ↦ ∀ ξ ∈ aleph1In M, a ∈ ξ → ∀ α ∈ δ, ZFSet.pair ξ α ∈ e →
      k ∈ α) :=
    (((PureDelta0.ball 2 ((PureDelta0.mem 2 0).imp (PureDelta0.ball 4
      ((PureDelta0.pair_mem 1 0 6).imp (PureDelta0.mem 2 0))))).toDefinable2 (M := M)
        [aleph1In M, δ, e] (by simp [aleph1In_mem, trans aleph2In_mem h.stage, h.mem])).of_iff
          fun _ _ ↦ Iff.rfl)
  obtain ⟨ξ, hξ, hb⟩ := exists_countable_bound hK hKc hR fun k hk ↦ by
    obtain ⟨a, ha, hl⟩ := h.late _ (h.succ_mem (hKδ hk))
    refine ⟨a, ha, fun ξ _ haξ α hα hξα ↦ ?_⟩
    have hn := hl ξ α hξα haξ
    rcases ZFSet.IsOrdinal.mem_trichotomous (hδo.mem (hKδ hk)) (hδo.mem hα) with h | rfl | h
    exacts [h, (hn (ZFSet.mem_insert _ _)).elim, (hn (ZFSet.mem_insert_of_mem _ h)).elim]
  obtain ⟨α, hα, -, hξα⟩ := h.exists_value hξ
  exact ⟨α, hα, fun k hk ↦ have ⟨a, ha, h⟩ := hb k hk; h ξ hξ ha α hα hξα⟩

end LateSequence

end TopologyByExample.Forcing.CompactnessFails
