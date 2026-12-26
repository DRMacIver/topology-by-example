/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PartialFunctions
public import TopologyByExample.Forcing.Poset.Basic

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
    ForcingPoset M where
  P := finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2)
  le := ZFSet.sep (fun pr =>
      ∃ p ∈ finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2),
      ∃ q ∈ finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2),
        pr = ZFSet.pair p q ∧ q ⊆ p)
    (ZFSet.prod (finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2))
      (finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2)))
  one := ∅
  P_mem := finPartialFunsIn_mem (TransitiveModel.prod_mem hκM TransitiveModel.omega_mem)
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))
  le_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hPM : finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2) ∈ M :=
      finPartialFunsIn_mem (TransitiveModel.prod_mem hκM TransitiveModel.omega_mem) zfNat_two_mem
    have hP : Definable1 M (fun pr =>
        ∃ p ∈ finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2),
        ∃ q ∈ finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2),
          pr = ZFSet.pair p q ∧ q ⊆ p) :=
      (Delta0Pred.bex_const hTrans hPM
        (Delta0Pred.bex_const hTrans hPM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            (Delta0Pred.subset hTrans hNe 0 1)))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hPM hPM)
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := by
    rw [mem_finPartialFunsIn (TransitiveModel.prod_mem hκM TransitiveModel.omega_mem)
      zfNat_two_mem]
    refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩, ?_⟩
    have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by
      ext z; simp [mem_dom]
    rw [hdom0]
    exact isFiniteIn_empty
  le_subset := ZFSet.sep_subset
  le_refl := fun p hp =>
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩
  le_trans := fun p q r hpq hqr => by
    obtain ⟨_, p', hp', q', _, heq1, hsub1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq1
    obtain ⟨_, q'', _, r', hr', heq2, hsub2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp', hr'⟩, p, hp', r, hr', rfl,
      fun x hx => hsub1 (hsub2 hx)⟩
  le_one := fun p hp => by
    have h0 : (∅ : ZFSet.{u}) ∈ finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2) := by
      rw [mem_finPartialFunsIn (TransitiveModel.prod_mem hκM TransitiveModel.omega_mem)
        zfNat_two_mem]
      refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
        ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩,
        ?_⟩
      have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp [mem_dom]
      rw [hdom0]; exact isFiniteIn_empty
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, h0⟩, p, hp, ∅, h0, rfl,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩

theorem mem_cohenPoset_P {κ p : ZFSet.{u}} (hκM : κ ∈ M) :
    p ∈ (cohenPoset M κ hκM).P ↔
      p ∈ M ∧ p ⊆ ZFSet.prod (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2) ∧
        IsFunction p ∧ IsFiniteIn M (dom p) :=
  mem_finPartialFunsIn (TransitiveModel.prod_mem hκM TransitiveModel.omega_mem) zfNat_two_mem

theorem cohenPoset_le_iff {κ p q : ZFSet.{u}} (hκM : κ ∈ M) :
    (cohenPoset M κ hκM).Le p q ↔
      p ∈ (cohenPoset M κ hκM).P ∧ q ∈ (cohenPoset M κ hκM).P ∧ q ⊆ p := by
  change ZFSet.pair p q ∈ (cohenPoset M κ hκM).le ↔ _
  dsimp only [cohenPoset]
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hp, hq⟩, p', _, q', _, heq, hsub⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨hp, hq, hsub⟩
  · rintro ⟨hp, hq, hsub⟩
    exact ⟨⟨hp, hq⟩, p, hp, q, hq, rfl, hsub⟩

end TopologyByExample.Forcing
