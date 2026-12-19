/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer015
import all TopologyByExample.Forcing.Layer015

/-!
# Finite lists of possible bounded values of a name

At coordinate n give a condition colour a when it decides the value a,
or when no extension can decide a value below the given bound. The latter
conditions can be given every colour. This convention covers arbitrary
names which only evaluate to functions in the generic of interest.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.TailLocalization

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable (P : ForcingPoset M) (τ : ZFSet.{u})

/-- A condition forces the indicated pair to belong to the graph. -/
def Value (n a p : ZFSet.{u}) : Prop :=
  ForcesMem P p (opairName P.one (check P.one n) (check P.one a)) τ

/-- No stronger condition decides a value in the indicated range. -/
def Excludes (n m p : ZFSet.{u}) : Prop :=
  ¬ ∃ q ∈ P.P, P.Le q p ∧ ∃ a ∈ ZFSet.omega, a ⊆ m ∧ Value P τ n a q

/-- One possible value or the absence of any possible bounded value. -/
def Colour (n m a p : ZFSet.{u}) : Prop := Value P τ n a p ∨ Excludes P τ n m p

/-- Below this condition the colours in A are dense. -/
def Small (n m A p : ZFSet.{u}) : Prop :=
  ∀ u ∈ P.P, P.Le u p → ∃ v ∈ P.P, P.Le v u ∧ ∃ a ∈ A, Colour P τ n m a v

variable {τ} {n m a p q A : ZFSet.{u}}

theorem value_def (ht : τ ∈ M) : Definable3 M (Value P τ) :=
  (definable3_forcesPairMem P ht).reindex fun | 0 => 2 | 1 => 0 | _ => 1

theorem excludes_def (ht : τ ∈ M) : Definable3 M (Excludes P τ) := by
  have h := TransitiveModel.trans (M := M)
  have w : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  exact (DefinablePred.bex_const h P.P_mem ((P.delta0_le 0 3).toDefinable.and
    (DefinablePred.bex_const h w ((Delta0Pred.subset h TransitiveModel.nonempty 0 3).toDefinable.and
      ((value_def P ht).reindex fun | 0 => 2 | 1 => 0 | _ => 1))))).not

theorem colour_def (ht : τ ∈ M) :
    DefinablePred M (fun ρ ↦ Colour P τ (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
  ((value_def P ht).reindex fun | 0 => 0 | 1 => 2 | _ => 3).or
    ((excludes_def P ht).reindex fun | 0 => 0 | 1 => 1 | _ => 3)

theorem small_def (ht : τ ∈ M) :
    DefinablePred M (fun ρ ↦ Small P τ (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  have h := TransitiveModel.trans (M := M)
  exact DefinablePred.ball_const h P.P_mem ((P.delta0_le 0 4).toDefinable.imp
    (DefinablePred.bex_const h P.P_mem ((P.delta0_le 0 1).toDefinable.and
      (DefinablePred.bex h 4 ((colour_def P ht).reindex
        fun | 0 => 3 | 1 => 4 | 2 => 0 | _ => 1)))))

variable {P}

theorem Value.mono (h : Value P τ n a p) (hle : P.Le q p) : Value P τ n a q :=
  ForcesMem.mono h hle

theorem Excludes.mono (h : Excludes P τ n m p) (hle : P.Le q p) : Excludes P τ n m q := by
  rintro ⟨r, hr, hrq, ha⟩
  exact h ⟨r, hr, hrq.trans hle, ha⟩

theorem Colour.mono (h : Colour P τ n m a p) (hle : P.Le q p) : Colour P τ n m a q :=
  h.imp (fun h ↦ h.mono hle) (fun h ↦ h.mono hle)

theorem Small.mono (h : Small P τ n m A p) (hle : P.Le q p) : Small P τ n m A q :=
  fun u hu huq ↦ h u hu (huq.trans hle)

theorem value_iff {G : Set ZFSet.{u}} (hg : IsGeneric P G) (ht : τ ∈ M)
    (htn : IsName P.P τ) (hn : n ∈ ZFSet.omega) (ha : a ∈ ZFSet.omega) :
    ZFSet.pair n a ∈ val G τ ↔ ∃ p ∈ G, Value P τ n a p := by
  have hw : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h := truth_mem hg (opairName_mem P.one_mem
    (check_mem P.one_mem (TransitiveModel.trans hw hn))
    (check_mem P.one_mem (TransitiveModel.trans hw ha))) ht
    (isName_opairName P.one_mem_P (isName_check P.one_mem_P n) (isName_check P.one_mem_P a)) htn
  rwa [val_opairName hg.one_mem, val_check hg.one_mem, val_check hg.one_mem] at h

theorem Small.read {G : Set ZFSet.{u}} (hg : IsGeneric P G) (ht : τ ∈ M)
    (htn : IsName P.P τ) (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega (val G τ))
    (hp : p ∈ G) (hn : n ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega) (hA : A ∈ M)
    (hsub : A ⊆ insert m m) (h : Small P τ n m A p)
    (hbd : apply (val G τ) n ⊆ m) : apply (val G τ) n ∈ A := by
  have ht' := TransitiveModel.trans (M := M)
  have hw : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hd : Definable1 M (fun v ↦ ∃ a ∈ A, Colour P τ n m a v) :=
    DefinablePred.bex_const ht' hA (((colour_def P ht).spec (ht' hw hn)).spec (ht' hw hm))
  have hg' := isFunction_of_isFunc hf
  have hnp := pair_apply_mem hg' ((dom_eq_of_isFunc hf).symm ▸ hn)
  have ha := apply_mem_codomain hf hn
  obtain ⟨u, hu, he⟩ := (value_iff hg ht htn hn ha).mp hnp
  obtain ⟨v, hv, ⟨a, hav, hv' | hv'⟩, -⟩ := hg.meets_definable_denseBelow hp hd h
  · have haw : a ∈ ZFSet.omega := by
      rcases ZFSet.mem_insert_iff.mp (hsub hav) with rfl | ha'
      · exact hm
      exact isOrdinal_omega.isTransitive.mem_trans ha' hm
    have hval := (value_iff hg ht htn hn haw).mpr ⟨_, hv, hv'⟩
    exact hg'.2 _ _ _ hval hnp ▸ hav
  obtain ⟨r, hr, hrv, hru⟩ := hg.directed hv hu
  exact (hv' ⟨r, hg.subset hr, hrv, _, ha, hbd, he.mono hru⟩).elim

end TopologyByExample.Forcing.TailLocalization
