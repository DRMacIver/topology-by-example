/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms

/-!
# `♢` implies the continuum hypothesis

In a transitive model of `♢` every subset of `ω` is guessed at some countable ordinal, so the
continuum hypothesis holds.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `♢` implies `CH` (every subset of `ω` appears as `D_α` for some `α ∈ ω₁^M`). -/
theorem diamondIn_implies_chIn (hD : DiamondIn M) : CHIn M := by
  obtain ⟨D, hDM, hDFunc, _, hDstat⟩ := hD
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  have hPow1 : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem aleph1In_mem
  -- Every `A ∈ 𝒫^M(ω)` is a subset of `ω ⊆ ω₁^M`, so `{ α ∈ ω₁ | D(α) = A ∩ α }` meets the club
  -- `{ α ∈ ω₁ | ω ∈ α }`, giving `α ∈ ω₁` with `D(α) = A ∩ α = A`!
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let Cw := ZFSet.sep (fun α => ZFSet.omega ∈ α) (aleph1In M)
  have hCwM : Cw ∈ M := by
    have hP : Definable1 M (fun α => ZFSet.omega ∈ α) :=
      ((Delta0Pred.mem hNe 0 1).spec hW).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP aleph1In_mem
  have hCwClub : IsClubIn M Cw := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_, fun α hα _ hlim => ?_⟩
    · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα) isOrdinal_omega with
        hlt | rfl | hgt
      · exact ⟨insert ZFSet.omega ZFSet.omega,
          ZFSet.mem_sep.mpr ⟨isLimitOrdinal_aleph1In.2.2 _ omega_mem_aleph1In,
            ZFSet.mem_insert _ _⟩,
          ZFSet.mem_insert_of_mem _ hlt⟩
      · exact ⟨insert ZFSet.omega ZFSet.omega,
          ZFSet.mem_sep.mpr ⟨isLimitOrdinal_aleph1In.2.2 _ omega_mem_aleph1In,
            ZFSet.mem_insert _ _⟩,
          ZFSet.mem_insert _ _⟩
      · exact ⟨insert α α,
          ZFSet.mem_sep.mpr ⟨isLimitOrdinal_aleph1In.2.2 _ hα, ZFSet.mem_insert_of_mem _ hgt⟩,
          ZFSet.mem_insert _ _⟩
    · obtain ⟨γ, hγC, _, hγα⟩ := hlim ∅ (by
        rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty (isOrdinal_aleph1In.mem hα)
          with h | heq | h
        · exact h
        · exact (‹α ≠ ∅› heq.symm).elim
        · exact (ZFSet.notMem_empty _ h).elim)
      exact ZFSet.mem_sep.mpr ⟨hα,
        (isOrdinal_aleph1In.mem hα).isTransitive.mem_trans (ZFSet.mem_sep.mp hγC).2 hγα⟩
  -- So `D` restricted/adjusted to `𝒫^M(ω)` is a surjection `ω₁^M ↠ 𝒫^M(ω)`!
  have hsurj : HasSurjectionIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) := by
    let D' := ZFSet.sep (fun pr =>
        ∃ α ∈ aleph1In M, ∃ y ∈ TransitiveModel.powersetIn M ZFSet.omega,
          pr = ZFSet.pair α y ∧
          ((ZFSet.pair α y ∈ D) ∨
            (y = ∅ ∧ ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∉ D)))
      (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega))
    have hD'M : D' ∈ M := by
      have hP : Definable1 M (fun pr =>
          ∃ α ∈ aleph1In M, ∃ y ∈ TransitiveModel.powersetIn M ZFSet.omega,
            pr = ZFSet.pair α y ∧
            ((ZFSet.pair α y ∈ D) ∨ (y = ∅ ∧ ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega,
              ZFSet.pair α a ∉ D))) :=
        (Delta0Pred.bex_const hTrans aleph1In_mem (Delta0Pred.bex_const hTrans hPowW
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            ((Delta0Pred.pair_mem_const hTrans hNe hDM 1 0).or
              ((Delta0Pred.isEmpty hTrans hNe 0).and
                (Delta0Pred.ball_const hTrans hPowW
                  (Delta0Pred.pair_mem_const hTrans hNe hDM 2 0).not)))))).toDefinable
      exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem aleph1In_mem hPowW)
    have hD'mem : ∀ α y, ZFSet.pair α y ∈ D' ↔
        α ∈ aleph1In M ∧ y ∈ TransitiveModel.powersetIn M ZFSet.omega ∧
        (ZFSet.pair α y ∈ D ∨ (y = ∅ ∧ ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega,
          ZFSet.pair α a ∉ D)) := by
      intro α y; simp only [D', ZFSet.mem_sep, ZFSet.pair_mem_prod]
      exact ⟨fun ⟨⟨hα, hy⟩, α', _, y', _, hp, h⟩ => by
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨hα, hy, h⟩,
        fun ⟨hα, hy, h⟩ => ⟨⟨hα, hy⟩, α, hα, y, hy, rfl, h⟩⟩
    have h0Pow : (∅ : ZFSet.{u}) ∈ TransitiveModel.powersetIn M ZFSet.omega :=
      (TransitiveModel.mem_powersetIn hW).mpr ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩
    refine ⟨D', hD'M, ⟨ZFSet.sep_subset, fun α hα => ?_⟩, fun A hA => ?_⟩
    · by_cases hex : ∃ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ D
      · obtain ⟨a, haP, hαa⟩ := hex
        refine ⟨a, (hD'mem _ _).mpr ⟨hα, haP, Or.inl hαa⟩, fun y hy => ?_⟩
        obtain ⟨_, _, h1 | ⟨_, hnone⟩⟩ := (hD'mem _ _).mp hy
        · exact (isFunction_of_isFunc hDFunc).2 α y a h1 hαa
        · exact (hnone a haP hαa).elim
      · push Not at hex
        refine ⟨∅, (hD'mem _ _).mpr ⟨hα, h0Pow, Or.inr ⟨rfl, hex⟩⟩, fun y hy => ?_⟩
        obtain ⟨_, hyP, h1 | ⟨rfl, _⟩⟩ := (hD'mem _ _).mp hy
        · exact (hex y hyP h1).elim
        · rfl
    · obtain ⟨hAM, hAsub⟩ := (TransitiveModel.mem_powersetIn hW).mp hA
      have hA1 : A ∈ TransitiveModel.powersetIn M (aleph1In M) :=
        (TransitiveModel.mem_powersetIn aleph1In_mem).mpr
          ⟨hAM, fun z hz => omega_subset_aleph1In (hAsub hz)⟩
      obtain ⟨α, hαS, hαC⟩ := (hDstat A hA1).2 Cw hCwM hCwClub
      obtain ⟨hα1, hDα⟩ := ZFSet.mem_sep.mp hαS
      have hWα : ZFSet.omega ∈ α := (ZFSet.mem_sep.mp hαC).2
      have hAinter : A ∩ α = A := by
        ext z; rw [ZFSet.mem_inter]
        exact ⟨And.left, fun hz =>
          ⟨hz, (isOrdinal_aleph1In.mem hα1).isTransitive.mem_trans (hAsub hz) hWα⟩⟩
      rw [hAinter] at hDα
      have hαA : ZFSet.pair α A ∈ D :=
        hDα ▸ pair_apply_mem (isFunction_of_isFunc hDFunc) ((dom_eq_of_isFunc hDFunc).symm ▸ hα1)
      exact ⟨α, hα1, (hD'mem _ _).mpr ⟨hα1, hA, Or.inl hαA⟩⟩
  exact chIn_iff_hasSurjectionIn.mpr hsurj

end TopologyByExample.Forcing
