/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.PPointChoice
public import TopologyByExample.Forcing.PPoint.Diagonal
public import TopologyByExample.Forcing.Proper.CountableWitnesses

/-!
# Diagonalization across the countable family of Miller conditions

The P-point diagonal gives arbitrarily long successful approximations at each state.
A single pseudointersection works simultaneously at all reachable states.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace MillerPPoint

open PPointLimit

variable {U X T C D b R : ZFSet.{u}} {E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- A transition covering the first n bits of the current approximation
and leading to a state with approximation B'. -/
def Move (U C D b : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (R n B' : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega, n ⊆ k ∧ ∃ V ∈ C, E R k V ∧
    (∃ B ∈ U, ZFSet.pair R B ∈ b ∧ Covers D V B n) ∧ ZFSet.pair V B' ∈ b

theorem definable_move (hu : U ∈ M) (hc : C ∈ M) (hd : D ∈ M) (hb : b ∈ M)
    (he : Definable3 M E) : Definable3 M (Move U C D b E) :=
  DefinablePred.bex_const trans omega_mem ((PureDelta0.subset 2 0).toDefinablePred.and
    (DefinablePred.bex_const trans hc
      ((he.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).and
        ((DefinablePred.bex_const trans hu
          ((Delta0Pred.pair_mem_const trans nonempty hb 3 0).toDefinable.and
            ((definable_covers hd).reindex (fun | 0 => 1 | 1 => 0 | _ => 4)))).and
          (Delta0Pred.pair_mem_const trans nonempty hb 0 4).toDefinable))))

/-- Arbitrarily long approximations end at a state whose approximation
contains the tail of Y starting at the length of the approximation. -/
def Frequent (U C D b : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (R Y : ZFSet.{u}) : Prop :=
  ∀ N ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, N ⊆ n ∧ ∃ B' ∈ U,
    Move U C D b E R n B' ∧ ∀ i ∈ Y, n ⊆ i → i ∈ B'

theorem definable_frequent (hu : U ∈ M) (hc : C ∈ M) (hd : D ∈ M) (hb : b ∈ M)
    (he : Definable3 M E) : Definable2 M (Frequent U C D b E) :=
  DefinablePred.ball_const trans omega_mem (DefinablePred.bex_const trans omega_mem
    ((PureDelta0.subset 1 0).toDefinablePred.and
      (DefinablePred.bex_const trans hu
        (((definable_move hu hc hd hb he).reindex (fun | 0 => 3 | 1 => 1 | _ => 0)).and
          (DefinablePred.ball trans 4 ((PureDelta0.subset 2 0).toDefinablePred.imp
            (DefinablePred.mem nonempty 0 1)))))))

theorem exists_frequent (hu : IsPPointIn M U) (hc : C ∈ M) (hd : D ∈ M) (hb : b ∈ M)
    (hF : ZFSet.IsFunc X U b) (hcx : C ⊆ X) (he : Definable3 M E)
    (hconv : Converges C D b E) (hr : R ∈ C) :
    ∃ Y ∈ U, Frequent U C D b E R Y := by
  have hm : Definable2 M (Move U C D b E R) :=
    (definable_move hu.mem hc hd hb he).spec (trans hc hr)
  have hp (V) (hv : V ∈ C) : ZFSet.pair V (apply b V) ∈ b :=
    pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hcx hv)
  have hh : ∀ n ∈ ZFSet.omega, ∃ B' ∈ U, Move U C D b E R n B' := by
    intro n hn
    obtain ⟨k, hk, hl, V, hv, h, hc'⟩ := hconv R hr n hn
    exact ⟨_, apply_mem_codomain hF (hcx hv), k, hk, hl, V, hv, h,
      ⟨_, apply_mem_codomain hF (hcx hr), hp R hr, hc'⟩, hp V hv⟩
  obtain ⟨f, hf, hfn, hsel⟩ := exists_selector_of_definable omega_mem hu.mem hm hh
  obtain ⟨Y, hy, hh'⟩ := hu.diagonal hf hfn
  refine ⟨Y, hy, fun N hN ↦ ?_⟩
  obtain ⟨n, hn, hl, htail⟩ := hh' N hN
  exact ⟨n, hn, hl, _, apply_mem_codomain hfn hn, hsel n hn, htail⟩

/-- One set in the ultrafilter works, modulo finite exceptions,
for all the reachable diagonalizations. -/
theorem simultaneous (hu : IsPPointIn M U) (hd : D ∈ M) (hb : b ∈ M)
    (hF : ZFSet.IsFunc X U b) (hcx : C ⊆ X) (he : Definable3 M E)
    (h : Family M T C E) (hconv : Converges C D b E) :
    ∃ A ∈ U, A ⊆ apply b T ∧ ∀ R ∈ C, ∃ Y ∈ U,
      Frequent U C D b E R Y ∧ AlmostSubset A Y := by
  obtain ⟨g, hg, hG, hsel⟩ := exists_selector_of_definable h.internal hu.mem
    (definable_frequent hu.mem h.internal hd hb he)
    (fun _ ↦ exists_frequent hu h.internal hd hb hF hcx he hconv)
  have hcnt := countable_ran_of_isFunction hg (isFunction_of_isFunc hG)
    ((dom_eq_of_isFunc hG).symm ▸ h.countable)
  have hsub : ran g ⊆ U := by
    intro Y hy
    obtain ⟨_, hp⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hG.1 hp)).2
  obtain ⟨A, ha, htail⟩ := hu.pseudo (ran_mem hg) hsub hcnt
  refine ⟨A ∩ apply b T, hu.inter ha (apply_mem_codomain hF (hcx h.root)),
    fun _ hi ↦ (ZFSet.mem_inter.mp hi).2, fun R hr ↦ ?_⟩
  have hr' : apply g R ∈ ran g := mem_ran.mpr
    ⟨R, pair_apply_mem (isFunction_of_isFunc hG) ((dom_eq_of_isFunc hG).symm ▸ hr)⟩
  obtain ⟨N, hN, hh⟩ := htail _ hr'
  exact ⟨_, hsub hr', hsel R hr, N, hN, fun i hi ↦ hh i (ZFSet.mem_inter.mp hi).1⟩

end MillerPPoint

end TopologyByExample.Forcing
