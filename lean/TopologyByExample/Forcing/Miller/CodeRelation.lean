/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer008
public import TopologyByExample.Forcing.Miller.CodeRows
import TopologyByExample.Forcing.Internal.Selector

/-!
# Internal choice of families and threshold functions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerApprox

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {U V B l m : ZFSet.{u}}

theorem definable_rows : Definable3 N Rows := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  exact (Delta0Pred.ball trans 1 (Delta0Pred.bex trans 3 (Delta0Pred.ball_const trans hw
    ((Delta0Pred.pair_mem trans nonempty 2 0 3).iff (Delta0Pred.mem nonempty 0 1))))).toDefinable

theorem definable_thresholds : Definable2 N Thresholds := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  exact (Delta0Pred.ball_const trans hw (Delta0Pred.ball_const trans hw
    ((Delta0Pred.pair_mem trans nonempty 1 0 3).imp
      ((Delta0Pred.pair_mem trans nonempty 1 0 2).or (Delta0Pred.ball_const trans hw
        (Delta0Pred.pair_mem trans nonempty 2 0 3).not))))).toDefinable

variable {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- A pair of outputs can be read from a suitable code for the parameter s. -/
def Reads (N : Set ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (s B m : ZFSet.{u}) : Prop :=
  IsFiniteIn N B ∧ ∃ U ∈ N, ∃ V ∈ N, ∃ l ∈ ZFSet.omega,
    l ≠ ∅ ∧ R s U V l ∧ Rows U l B ∧ Thresholds V m

theorem definable_reads (hr : DefinablePred N (fun ρ ↦ R (ρ 0) (ρ 1) (ρ 2) (ρ 3))) :
    Definable3 N (Reads N R) := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hne : Definable1 N (fun x ↦ x ≠ ∅) :=
    ((Delta0Pred.eq nonempty 1 0).spec (empty_mem N)).not.toDefinable
  have hf := (definable1_isFiniteIn (M := N)).reindex (fun _ ↦ 1)
  have hR := hr.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | _ => 0)
  have hb := (definable_rows (N := N)).reindex (fun | 0 => 2 | 1 => 0 | _ => 4)
  have hm := (definable_thresholds (N := N)).reindex (fun | 0 => 1 | _ => 5)
  exact hf.and (DefinablePred.ex (DefinablePred.ex (DefinablePred.bex_const trans hw
    (hne.and (hR.and (hb.and hm))))))

/-- Choose the two outputs in succession, constraining the second selection
to use the already chosen first value. -/
theorem select_two {X Y Z : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hx : X ∈ N) (hy : Y ∈ N) (hz : Z ∈ N) (hp : Definable3 N P)
    (he : ∀ x ∈ X, ∃ y ∈ Y, ∃ z ∈ Z, P x y z) :
    ∃ f ∈ N, ZFSet.IsFunc X Y f ∧ ∃ g ∈ N, ZFSet.IsFunc X Z g ∧
      ∀ x ∈ X, P x (apply f x) (apply g x) := by
  have h : Definable2 N (fun x y ↦ ∃ z ∈ Z, P x y z) :=
    DefinablePred.bex_const trans hz (hp.reindex (fun | 0 => 1 | 1 => 2 | _ => 0))
  obtain ⟨f, hf, hF, hall⟩ := exists_selector_of_definable hx hy h he
  let Q (x z) := ∃ y ∈ Y, ZFSet.pair x y ∈ f ∧ P x y z
  have hQ : Definable2 N Q := DefinablePred.bex_const trans hy
    ((Delta0Pred.pair_mem_const trans nonempty hf 1 0).toDefinable.and
      (hp.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)))
  have hex : ∀ x ∈ X, ∃ z ∈ Z, Q x z := by
    intro x h
    obtain ⟨z, hz, he⟩ := hall x h
    exact ⟨z, hz, _, apply_mem_codomain hF h, pair_apply_mem (isFunction_of_isFunc hF)
      ((dom_eq_of_isFunc hF).symm ▸ h), he⟩
  obtain ⟨g, hg, hG, hh⟩ := exists_selector_of_definable hx hz hQ hex
  refine ⟨f, hf, hF, g, hg, hG, fun x h ↦ ?_⟩
  obtain ⟨y, -, hxy, he⟩ := hh x h
  rwa [apply_eq_of_mem (isFunction_of_isFunc hF) hxy]

end TopologyByExample.Forcing.MillerApprox
