/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.ReflectCodes
import TopologyByExample.Forcing.Internal.Selector

/-!
# Ground relations and representatives of small families

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MillerReflect

open TransitiveModel

variable {A N : Set ZFSet.{u}} [TransitiveModel A] [TransitiveModel N]

/-- A ground-definable ternary relation restricted to ground sets is
definable in the larger model. -/
theorem lift_def {Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (h : A ⊆ N) {X Y Z : ZFSet.{u}} (hx : X ∈ A) (hy : Y ∈ A) (hz : Z ∈ A)
    (hd : Definable3 A Q) :
    Definable3 N (fun x y z ↦ x ∈ X ∧ y ∈ Y ∧ z ∈ Z ∧ Q x y z) := by
  let R x p := ∃ y ∈ Y, ∃ z ∈ Z, p = ZFSet.pair y z ∧ Q x y z
  have hr : Definable2 A R := DefinablePred.bex_const trans hy
    (DefinablePred.bex_const trans hz ((PureDelta0.isPair 1 0 3).toDefinablePred.and
      (hd.reindex (fun | 0 => 2 | 1 => 1 | _ => 0))))
  have he := h (pairSep_mem hr hx (prod_mem hy hz))
  refine (DefinablePred.bex_const trans (h (prod_mem hy hz))
    ((PureDelta0.isPair 2 3 0).toDefinablePred.and
      (Delta0Pred.pair_mem_const trans nonempty he 1 0).toDefinable)).of_iff fun ρ _ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨_, _, rfl, hem⟩
    obtain ⟨x, hxx, p, _, hpe, y, hyy, z, hzz, hq, hh⟩ := ZFSet.mem_pairSep.mp hem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq
    exact ⟨hxx, hyy, hzz, hh⟩
  · rintro ⟨hx, hy, hz, hh⟩
    have hp := ZFSet.pair_mem_prod.mpr ⟨hy, hz⟩
    exact ⟨_, hp, rfl, ZFSet.mem_pairSep.mpr ⟨_, hx, _, hp, rfl, _, hy, _, hz, rfl, hh⟩⟩


/-- Choose a small set of names whose evaluations enumerate a small
family in the generic extension. The names all come from a ground set. -/
theorem representatives (P : ForcingPoset A) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {D : ZFSet.{u}} (hd : D ∈ genericExtension A P.P G)
    (hN : genericExtension A P.P G = N)
    (hs : HasInjectionIn N D (aleph1In N)) :
    ∃ C ∈ A, ∃ S ∈ N, HasInjectionIn N S (aleph1In N) ∧
      (∀ σ ∈ S, σ ∈ C ∧ IsName P.P σ ∧ val G σ ∈ D) ∧
      ∀ d ∈ D, ∃ σ ∈ S, val G σ = d := by
  have hdN : D ∈ N := hN ▸ hd
  obtain ⟨τ, ht, htn, he⟩ := hd
  have hsub : genericExtension A P.P G ⊆ N := hN.subset
  let C := dom τ
  have hc : C ∈ A := dom_mem ht
  have hcN : C ∈ N := hsub (subset_genericExtension P hG.one_mem hc)
  have hR := eval_def P hG hsub hc
  have hh (d) (h : d ∈ D) : ∃ σ ∈ C, σ ∈ C ∧ IsName P.P σ ∧ val G σ = d := by
    rw [← he] at h
    obtain ⟨σ, p, hp, _, hval⟩ := mem_val.mp h
    exact ⟨σ, mem_dom.mpr ⟨p, hp⟩, mem_dom.mpr ⟨p, hp⟩, (htn.of_pair_mem hp).1, hval⟩
  obtain ⟨e, hem, hef, hsel⟩ := exists_selector_of_definable hdN hcN
    (P := fun d σ ↦ σ ∈ C ∧ IsName P.P σ ∧ val G σ = d)
    (hR.reindex (fun | 0 => 1 | _ => 0)) hh
  have hrs : HasInjectionIn N (ran e) D := by
    have hh' := (isFunction_of_isFunc hef).isFunc_dom_ran
    rw [dom_eq_of_isFunc hef] at hh'
    refine hasInjectionIn_of_hasSurjectionIn (ran_mem hem) hdN ⟨e, hem, hh', fun σ hσ ↦ ?_⟩
    obtain ⟨x, hx⟩ := mem_ran.mp hσ
    exact ⟨x, (ZFSet.pair_mem_prod.mp (hef.1 hx)).1, hx⟩
  refine ⟨C, hc, ran e, ran_mem hem, hasInjectionIn_trans (ran_mem hem) hdN aleph1In_mem hrs hs,
    fun σ hσ ↦ ?_, fun d hd ↦ ?_⟩
  · obtain ⟨d, hh⟩ := mem_ran.mp hσ
    have hd := (ZFSet.pair_mem_prod.mp (hef.1 hh)).1
    obtain ⟨h1, h2, h3⟩ := hsel d hd
    rw [← apply_eq_of_mem (isFunction_of_isFunc hef) hh]
    exact ⟨h1, h2, h3.symm ▸ hd⟩
  · exact ⟨_, mem_ran.mpr ⟨d, pair_apply_mem (isFunction_of_isFunc hef)
      ((dom_eq_of_isFunc hef).symm ▸ hd)⟩, (hsel d hd).2.2⟩

end TopologyByExample.Forcing.MillerReflect
