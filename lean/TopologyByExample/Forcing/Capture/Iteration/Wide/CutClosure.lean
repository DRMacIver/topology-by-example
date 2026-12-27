/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Label
public import TopologyByExample.Forcing.CohenSymmetry.Bounds
public import TopologyByExample.Forcing.Internal.DependentChoice

/-!
# A countable set of cuts closed over supports

At every cut of a limit iteration choose a pattern on the suffix. There
is an internal countable set of cuts containing zero which reaches beyond
all coordinates mentioned by its patterns before the limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CapturePatterns

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {δ T X A Y F G U C s p f i j k t : ZFSet.{u}}

open TreePoset (ctbl ctbl_mem mem_ctbl)

/-- Restricting a function to a subset of its domain. -/
theorem cut_func (hf : ZFSet.IsFunc A T F) (h : X ⊆ A) : ZFSet.IsFunc X T (restrict F X) := by
  refine ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨hz, i, hi, t, rfl⟩ := mem_restrict.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (hf.1 hz)).2⟩
  obtain ⟨t, ht, hu⟩ := hf.2 i (h hi)
  exact ⟨_, pair_mem_restrict.mpr ⟨ht, hi⟩, fun _ he ↦ hu _ (pair_mem_restrict.mp he).1⟩

/-- A closed set of cuts exists at each nonzero limit. -/
theorem cut_closure (hd : δ ∈ V) (h0 : ∅ ∈ δ) (hl : ∀ k ∈ δ, insert k k ∈ δ)
    (ht : T ∈ V) (hc : ∀ t ∈ T, IsCountableIn V t)
    (hf : F ∈ V) (hff : ZFSet.IsFunc δ T F) :
    ∃ X ∈ ctbl V δ, ∅ ∈ X ∧ ∀ j ∈ X, ∀ k ∈ dom (apply F j), k ∈ δ → insert k k ∈ X := by
  let R (_ x y : ZFSet.{u}) := ∀ j ∈ x, ∀ t ∈ T, ZFSet.pair j t ∈ F →
    ∀ k ∈ δ, k ∈ dom t → insert k k ∈ y
  have hr : Definable3 V R := by unfold R; zfdef
  have hi : {(∅ : ZFSet.{u})} ∈ ctbl V δ := (mem_ctbl hd).mpr
    ⟨singleton_mem (empty_mem V), fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ h0,
      isCountableIn_singleton (empty_mem V)⟩
  have hs : ∀ n ∈ ZFSet.omega, ∀ x ∈ ctbl V δ, ∃ y ∈ ctbl V δ, R n x y := by
    intro n _ x hx
    obtain ⟨hx, hxδ, hxc⟩ := (mem_ctbl hd).mp hx
    have hm := restrict_mem hf hx
    have hh := cut_func hff hxδ
    let D := dom (ZFSet.sUnion (ran (restrict F x)))
    have hD : D ∈ V := dom_mem (sUnion_mem (ran_mem hm))
    have hC : IsCountableIn V D := by
      apply dom_countable (sUnion_mem (ran_mem hm))
      apply isCountableIn_sUnion_of_isCountableIn (ran_mem hm) (values_countable hx hxc hm hh)
      intro t ht
      exact hc _ (ZFSet.pair_mem_prod.mp (hh.1 (mem_ran.mp ht).choose_spec)).2
    let y := ZFSet.sep (fun i ↦ ∃ k ∈ D, i = insert k k) δ
    have hy : y ∈ V := sep_mem_of_definable (by zfdef) hd
    refine ⟨_, (mem_ctbl hd).mpr ⟨hy, ZFSet.sep_subset, ?_⟩, ?_⟩
    · exact SouslinPair.countable_of_relation hy hD hC (R := fun i k ↦ i = insert k k)
        (by zfdef) (fun _ h ↦ (ZFSet.mem_sep.mp h).2)
        (fun _ _ _ _ _ _ h h' ↦ h.trans h'.symm)
    intro j hj t _ h k hk hkt
    obtain ⟨a, ha⟩ := mem_dom.mp hkt
    exact ZFSet.mem_sep.mpr ⟨hl _ hk, k, mem_dom.mpr ⟨a, ZFSet.mem_sUnion.mpr
      ⟨t, mem_ran.mpr ⟨j, pair_mem_restrict.mpr ⟨h, hj⟩⟩, ha⟩⟩, rfl⟩
  obtain ⟨g, hg, hgg, hz, hh⟩ := exists_sequence_of_definable (ctbl_mem hd) hi hr hs
  have hm {x} (hx : x ∈ ran g) : x ∈ ctbl V δ :=
    (ZFSet.pair_mem_prod.mp (hgg.1 (mem_ran.mp hx).choose_spec)).2
  refine ⟨_, (mem_ctbl hd).mpr ⟨sUnion_mem (ran_mem hg), ?_,
    isCountableIn_sUnion_of_isCountableIn (ran_mem hg)
      (values_countable omega_mem isCountableIn_omega hg hgg)
      (fun _ h ↦ ((mem_ctbl hd).mp (hm h)).2.2)⟩, ?_, ?_⟩
  · intro i hi
    obtain ⟨_, h, hi⟩ := ZFSet.mem_sUnion.mp hi
    exact ((mem_ctbl hd).mp (hm h)).2.1 hi
  · exact ZFSet.mem_sUnion.mpr ⟨_, (CohenSymmetry.range_iff hgg).mpr
      ⟨_, ZFSet.omega_zero, hz⟩, ZFSet.mem_singleton.mpr rfl⟩
  intro j hj k hk h
  obtain ⟨x, hx, hj⟩ := ZFSet.mem_sUnion.mp hj
  have hj' := ((mem_ctbl hd).mp (hm hx)).2.1 hj
  obtain ⟨n, hn, rfl⟩ := (CohenSymmetry.range_iff hgg).mp hx
  refine ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨insert n n, ?_⟩,
    hh n hn j hj _ (apply_mem_codomain hff hj')
      (pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hj')) _ h hk⟩
  exact pair_apply_mem (isFunction_of_isFunc hgg)
    ((dom_eq_of_isFunc hgg).symm ▸ ZFSet.omega_succ hn)

end TopologyByExample.Forcing.CaptureWide
