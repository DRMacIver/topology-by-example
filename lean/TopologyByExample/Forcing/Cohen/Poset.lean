/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PartialFunctions
public import TopologyByExample.Forcing.Poset.Superset

/-!
# Cohen forcing

The poset `Add(ω, κ)` of finite partial functions from `κ × ω` to `2` in a transitive model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem zfNat_two_mem : zfNat.{u} 2 ∈ M :=
  TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2)

theorem zfNat_zero_mem_two : zfNat.{u} 0 ∈ zfNat.{u} 2 :=
  zfNat_mem_iff.mpr (by omega)

theorem zfNat_one_mem_two : zfNat.{u} 1 ∈ zfNat.{u} 2 :=
  zfNat_mem_iff.mpr (by omega)

/-- The Cohen forcing poset `Add(ω, κ)` in `M`: finite partial functions `κ × ω ⇀ 2`, ordered
by reverse inclusion (`p ≤ q ↔ q ⊆ p`) with top element `∅`. -/
def cohenPoset (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) (hκM : κ ∈ M) :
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

end TopologyByExample.Forcing
