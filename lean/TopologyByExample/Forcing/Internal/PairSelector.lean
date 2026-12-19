/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Selector

/-!
# Internal selectors with two arguments

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Restrict a definable ternary relation to a definable partial function of
its first two arguments, preserving its domain inside the prescribed sets. -/
theorem exists_definable_pair_selector {A B C : ZFSet.{u}} (ha : A ∈ M) (hb : B ∈ M)
    (hc : C ∈ M) {E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (he : Definable3 M E) :
    ∃ D, Definable3 M D ∧ (∀ x y z, D x y z → E x y z) ∧
      (∀ x y z w, D x y z → D x y w → z = w) ∧
      ∀ x ∈ A, ∀ y ∈ B, (∃ z ∈ C, E x y z) → ∃ z ∈ C, D x y z := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  let I := ZFSet.pairSep (fun x y ↦ ∃ z ∈ C, E x y z) A B
  have hI : I ∈ M := TransitiveModel.pairSep_mem
    ((DefinablePred.bex_const ht hc (he.reindex (fun | 0 => 1 | 1 => 2 | _ => 0))).of_iff
      fun _ _ ↦ Iff.rfl) ha hb
  let P (p z : ZFSet.{u}) := ∃ x ∈ A, ∃ y ∈ B, p = ZFSet.pair x y ∧ E x y z
  have hp : Definable2 M P := by
    refine (DefinablePred.bex_const ht ha (DefinablePred.bex_const ht hb
      ((Delta0Pred.isPair ht hn 1 0 2).toDefinable.and
        (he.reindex (fun | 0 => 1 | 1 => 0 | _ => 3))))).of_iff fun _ _ ↦ Iff.rfl
  have hh : ∀ p ∈ I, ∃ z ∈ C, P p z := by
    intro p h
    obtain ⟨x, hx, y, hy, rfl, z, hz, hxyz⟩ := ZFSet.mem_pairSep.mp h
    exact ⟨z, hz, x, hx, y, hy, rfl, hxyz⟩
  obtain ⟨F, hF, hf, hs⟩ := exists_selector_of_definable hI hc hp hh
  let D (x y z : ZFSet.{u}) := ∃ p ∈ I, p = ZFSet.pair x y ∧ ZFSet.pair p z ∈ F
  refine ⟨D, ?_, ?_, ?_, ?_⟩
  · exact (DefinablePred.bex_const ht hI ((Delta0Pred.isPair ht hn 1 2 0).toDefinable.and
      (Delta0Pred.pair_mem_const ht hn hF 0 3).toDefinable)).of_iff fun _ _ ↦ Iff.rfl
  · rintro x y z ⟨p, h, rfl, hz⟩
    obtain ⟨x', -, y', -, hxy, he'⟩ := hs _ h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxy
    rwa [← apply_eq_of_mem (isFunction_of_isFunc hf) hz]
  · rintro x y z w ⟨p, -, rfl, hz⟩ ⟨q, -, rfl, hw⟩
    exact (isFunction_of_isFunc hf).2 _ _ _ hz hw
  intro x hx y hy he'
  have h : ZFSet.pair x y ∈ I := ZFSet.mem_pairSep.mpr ⟨x, hx, y, hy, rfl, he'⟩
  obtain ⟨z, hz, -⟩ := hf.2 _ h
  exact ⟨z, (ZFSet.pair_mem_prod.mp (hf.1 hz)).2, _, h, rfl, hz⟩

end TopologyByExample.Forcing
