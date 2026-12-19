/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.FiniteMeet
public import TopologyByExample.Forcing.CohenSymmetry.Traces

/-!
# Finite tests of a matrix of nice names

A finite test selects one column for each of finitely many distinct rows.
Every such test is a ground object. Having witnesses for all selected
entries at a common integer is therefore a definable condition on the
Cohen poset.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {J C F P : ZFSet.{u}}
  {T : Set (ZFSet.{u} × ZFSet.{u})}

/-- The selected tests use distinct rows and valid columns. -/
structure Test (J C : ZFSet.{u}) (T : Set (ZFSet.{u} × ZFSet.{u})) : Prop where
  /-- Only finitely many positions are used. -/
  finite : T.Finite
  /-- Each pair has a valid row and a valid column. -/
  valid : ∀ x ∈ T, x.1 ∈ J ∧ x.2 ∈ C
  /-- Each row occurs only once. -/
  unique : Set.InjOn Prod.fst T

/-- One integer and witnesses below a common condition for the whole test. -/
def Decides (P F : ZFSet.{u}) (T : Set (ZFSet.{u} × ZFSet.{u})) (r : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, ∀ x ∈ T, ∃ a ∈ P, Hit F x.1 (ZFSet.pair x.2 n) a ∧ a ⊆ r

/-- A finite selection of ground entries can be coded in the ground model. -/
theorem Test.code (h : Test J C T) (hj : J ∈ M) (hc : C ∈ M) :
    ∃ t ∈ M, ∀ i c, ZFSet.pair i c ∈ t ↔ (i, c) ∈ T := by
  obtain ⟨t, ht, _, hm⟩ := realise_finite (M := M)
    (h.finite.image (fun x ↦ ZFSet.pair x.1 x.2)) (by
      rintro _ ⟨x, hx, rfl⟩
      exact pair_mem (trans hj (h.valid _ hx).1) (trans hc (h.valid _ hx).2))
  refine ⟨t, ht, fun i c ↦ (hm _).trans ?_⟩
  constructor
  · rintro ⟨⟨_, _⟩, hx, he⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hx
  exact fun hx ↦ ⟨(i, c), hx, rfl⟩

/-- The conditions passing a finite test form a definable class. -/
theorem Test.definable (h : Test J C T) (hj : J ∈ M) (hc : C ∈ M) (hp : P ∈ M)
    (hf : F ∈ M) : Definable1 M (Decides P F T) := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨t, htm, he⟩ := h.code hj hc
  have hd : Definable1 M (fun r ↦ ∃ n ∈ ZFSet.omega,
      ∀ i ∈ J, ∀ c ∈ C, ZFSet.pair i c ∈ t →
        ∃ d ∈ ZFSet.prod C ZFSet.omega, d = ZFSet.pair c n ∧
          ∃ a ∈ P, Hit F i d a ∧ a ⊆ r) :=
    DefinablePred.bex_const ht hw (DefinablePred.ball_const ht hj (DefinablePred.ball_const ht hc
      ((Delta0Pred.pair_mem_const ht hn htm 1 0).toDefinable.imp
        (DefinablePred.bex_const ht (prod_mem hc hw)
          ((Delta0Pred.isPair ht hn 1 3 0).toDefinable.and
            (DefinablePred.bex_const ht hp
              (((hit_def hf).reindex (fun | 0 => 3 | 1 => 1 | _ => 0)).and
                (Delta0Pred.subset ht hn 0 5).toDefinable)))))))
  refine hd.of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨n, hn, hall⟩
    refine ⟨n, hn, fun x hx ↦ ?_⟩
    obtain ⟨_, _, rfl, ha⟩ := hall _ (h.valid _ hx).1 _ (h.valid _ hx).2
      ((he _ _).mpr hx)
    exact ha
  rintro ⟨n, hn, hall⟩
  exact ⟨n, hn, fun i _ c hc h' ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨hc, hn⟩, rfl,
    hall (i, c) ((he i c).mp h')⟩⟩

end TopologyByExample.Forcing.CohenSymmetry
