/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Convergence
public import TopologyByExample.Forcing.Miller.PrefixDefs

/-!
# Uniform internal thresholds for a finite family of approximations

The convergence bound can be selected inside the model, increasing it
as needed to dominate both the precision and a fixed pruning cutoff.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace MillerApprox

variable {N : Set ZFSet.{u}} [TransitiveModel N]

variable {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

variable {R : ZFSet.{u} → ZFSet.{u} → Prop} {D J B H I L : ZFSet.{u}} {W : ℕ}

/-- Select a threshold for every precision, above L and the precision itself. -/
theorem padded_threshold (hr : Definable2 N R)
    (ht : ∀ k ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, m ∈ i → R k i)
    (hl : L ∈ ZFSet.omega) :
    ∃ m ∈ omegaFunsIn N, (∀ k ∈ ZFSet.omega, L ⊆ apply m k ∧ k ⊆ apply m k) ∧
      ∀ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, apply m k ∈ i → R k i := by
  have hw : ZFSet.omega ∈ N := omega_mem
  let Q (k p) := (L ⊆ p ∧ k ⊆ p) ∧ ∀ i ∈ ZFSet.omega, p ∈ i → R k i
  have hq : Definable2 N Q :=
    ((((PureDelta0.subset 0 2).toDefinablePred.spec (trans hw hl)).and
      (PureDelta0.subset 0 1).toDefinablePred).and
      (DefinablePred.ball_const trans hw ((DefinablePred.mem nonempty 2 0).imp
        (hr.reindex (fun | 0 => 1 | _ => 0)))))
  have hx : ∀ k ∈ ZFSet.omega, ∃ p ∈ ZFSet.omega, Q k p := by
    intro k hk
    obtain ⟨p, hp, h⟩ := ht k hk
    refine ⟨_, union_mem_of_isOrdinal isOrdinal_omega
      (union_mem_of_isOrdinal isOrdinal_omega hl hk) hp, ⟨?_, ?_⟩, fun i hi hpi ↦ ?_⟩
    · exact fun _ h' ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl h')))
    · exact fun _ h' ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr h')))
    exact h _ hi ((isOrdinal_omega.mem hp).mem_of_subset_of_mem (isOrdinal_omega.mem hi)
      (fun _ h' ↦ ZFSet.mem_union.mpr (.inr h')) hpi)
  obtain ⟨m, hm, hF, hsel⟩ := exists_selector_of_definable hw hw hq hx
  exact ⟨m, mem_omegaFunsIn.mpr ⟨hm, hF⟩, fun k hk ↦ (hsel k hk).1,
    fun k hk ↦ (hsel k hk).2⟩

theorem exists_padding (hl : L ∈ ZFSet.omega) :
    ∃ m ∈ omegaFunsIn N, ∀ k ∈ ZFSet.omega, L ⊆ apply m k ∧ k ⊆ apply m k := by
  have hd : Definable2 N (fun k _ ↦ k = k) := (PureDelta0.eq 0 0).toDefinablePred
  obtain ⟨m, hm, h, -⟩ := padded_threshold hd
    (fun _ _ ↦ ⟨_, ZFSet.omega_zero, fun _ _ _ ↦ rfl⟩) hl
  exact ⟨m, hm, h⟩

/-- Thin the selected rows and choose internal thresholds after any
prescribed finite cutoff. -/
theorem thin_selected (hd : D ∈ N) (hi : IsInfiniteSubOmega D) (hh : H ∈ N)
    (hH : ZFSet.IsFunc D I H) (hp : Definable3 N P)
    (hw : ∀ i ∈ D, ∃ f : Fin W → ZFSet.{u}, ∀ y ∈ powersetIn N ZFSet.omega,
      y ⊆ i → P i y (apply H i) → ∃ j, f j = y) :
    ∃ J ∈ N, J ⊆ D ∧ IsInfiniteSubOmega J ∧ ∃ B ∈ N, B ⊆ powersetIn N ZFSet.omega ∧
      B ≠ ∅ ∧ IsFiniteIn N B ∧ ∀ L ∈ ZFSet.omega, ∃ m ∈ omegaFunsIn N,
        (∀ k ∈ ZFSet.omega, L ⊆ apply m k ∧ k ⊆ apply m k) ∧
        ∀ i ∈ J, ∀ k ∈ ZFSet.omega, apply m k ∈ i → ∀ y ∈ powersetIn N i,
          P i y (apply H i) → ∃ w ∈ B, Match k y w := by
  have hω : ZFSet.omega ∈ N := omega_mem
  let X := powersetIn N ZFSet.omega
  let A (i y) := y ⊆ i ∧ ∃ c ∈ ran H, ZFSet.pair i c ∈ H ∧ P i y c
  have ha : Definable2 N A := (PureDelta0.subset 1 0).toDefinablePred.and
    (DefinablePred.bex_const trans (ran_mem hh)
      ((Delta0Pred.pair_mem_const trans nonempty hh 1 0).toDefinable.and
        (hp.reindex (fun | 0 => 1 | 1 => 2 | _ => 0))))
  have hw' : ∀ i ∈ D, ∃ f : Fin W → ZFSet.{u}, ∀ y ∈ X, A i y → ∃ j, f j = y := by
    intro i hii
    obtain ⟨f, hf⟩ := hw i hii
    refine ⟨f, fun y hy h ↦ ?_⟩
    obtain ⟨hyi, c, -, hpair, hpy⟩ := h
    rw [← apply_eq_of_mem (isFunction_of_isFunc hH) hpair] at hpy
    exact hf _ hy hyi hpy
  obtain ⟨J, hj, hjd, hjinf, B, hb, hsub, hne, hfin, he⟩ :=
    MillerConvergence.thin hd hi ha hw'
  let Q (k i) := i ∈ J → ∀ y ∈ X, A i y → ∃ w ∈ B, Match k y w
  have hq : Definable2 N Q := (DefinablePred.mem_const hj 1).imp
    (DefinablePred.ball_const trans (powersetIn_mem hω)
      ((ha.reindex (fun | 0 => 2 | _ => 0)).imp
        (DefinablePred.bex_const trans hb (DefinablePred.ball trans 2
          ((DefinablePred.mem nonempty 0 1).iff (DefinablePred.mem nonempty 0 2))))))
  have ht : ∀ k ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, m ∈ i → Q k i := by
    intro k hk
    obtain ⟨m, hm, h⟩ := he k hk
    refine ⟨m, hm, fun i _ hmi hij y hy hay ↦ ?_⟩
    obtain ⟨w, hw, hm'⟩ := h _ hij hmi y hy hay
    exact ⟨w, hw, fun _ hz ↦ (hm' _ hz).symm⟩
  refine ⟨J, hj, hjd, hjinf, B, hb, hsub, hne, hfin, fun L hl ↦ ?_⟩
  obtain ⟨m, hm, hpad, htest⟩ := padded_threshold hq ht hl
  refine ⟨m, hm, hpad, fun i hij k hk hmi y hy hpy ↦ ?_⟩
  have hiw := hjinf.1 hij
  obtain ⟨hym, hyi⟩ := (mem_powersetIn (trans hω hiw)).mp hy
  have hy' : y ∈ X := (mem_powersetIn hω).mpr
    ⟨hym, fun _ hz ↦ isOrdinal_omega.isTransitive _ hiw (hyi hz)⟩
  have hpair := pair_apply_mem (isFunction_of_isFunc hH) ((dom_eq_of_isFunc hH).symm ▸ hjd hij)
  exact htest _ hk _ hiw hmi hij y hy' ⟨hyi, _, mem_ran.mpr ⟨_, hpair⟩, hpair, hpy⟩

end MillerApprox

end TopologyByExample.Forcing
