/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.Levy
import TopologyByExample.Forcing.Internal.Selector

/-!
# Closure of the collapse

Choose witnesses in κ bounding the domains of the functions along the
sequence. Regularity gives one bound for the union. Since the functions
extend one another, their union is again a function and hence a common
extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection.Levy

universe u

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ A f δ : ZFSet.{u}}

private theorem common_bound (hk : κ ∈ M) (hr : IsRegularCardinalIn M κ) (ha : A ∈ M)
    (hd : δ ∈ κ) (hf : f ∈ M) (hu : IsFunc δ (conditions M κ A) f) :
    ∃ β ∈ κ, ∀ i ∈ δ, Bounded κ A (apply f i) β := by
  let R (i β : ZFSet.{u}) := ∀ p ∈ conditions M κ A, pair i p ∈ f → Bounded κ A p β
  have he : Definable2 M R := (DefinablePred.ball_const trans (conditions_mem hk ha)
    ((Delta0Pred.pair_mem_const trans nonempty hf 1 0).toDefinable.imp
      ((definable_bounded hk ha).reindex (fun | 0 => 0 | _ => 2)))).of_iff fun _ _ => Iff.rfl
  have hrange (i) (hi : i ∈ δ) : ∃ β ∈ κ, R i β := by
    obtain ⟨_, _, _, β, hb, h⟩ := (mem_conditions hk ha).mp (apply_mem_codomain hu hi)
    exact ⟨β, hb, fun _ _ hi' => apply_eq_of_mem (isFunction_of_isFunc hu) hi' ▸ h⟩
  obtain ⟨b, hb, hbκ, h⟩ := exists_selector_of_definable (trans hk hd) hk he hrange
  obtain ⟨β, hβ, hs⟩ := hr.2.2 _ hd b hb hbκ
  refine ⟨β, hβ, fun i hi x hx a hy hp => ?_⟩
  have hi' := pair_apply_mem (isFunction_of_isFunc hu) ((dom_eq_of_isFunc hu).symm ▸ hi)
  exact (hr.1.1.mem hβ).isTransitive.mem_trans
    (h i hi _ (apply_mem_codomain hu hi) hi' x hx a hy hp) (hs i hi)

theorem closed (hk : κ ∈ M) (hr : IsRegularCardinalIn M κ) (ha : A ∈ M) :
    ClosedBelow (poset hk hr ha) κ := by
  intro δ hd f hf hu hm
  have hinv {z : ZFSet.{u}} : z ∈ sUnion (ran f) ↔ ∃ i ∈ δ, z ∈ apply f i := by
    constructor
    · intro hz
      obtain ⟨p, hp, hz⟩ := mem_sUnion.mp hz
      obtain ⟨i, hi⟩ := mem_ran.mp hp
      exact ⟨i, (pair_mem_prod.mp (hu.1 hi)).1,
        (apply_eq_of_mem (isFunction_of_isFunc hu) hi).symm ▸ hz⟩
    · rintro ⟨i, hi, hz⟩
      have hi' := pair_apply_mem (isFunction_of_isFunc hu) ((dom_eq_of_isFunc hu).symm ▸ hi)
      exact mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨i, hi'⟩, hz⟩
  have hp (i) (hi : i ∈ δ) := (mem_conditions hk ha).mp (apply_mem_codomain hu hi)
  have hsub (i) (hi : i ∈ δ) (j) (hj : j ∈ i) : apply f j ⊆ apply f i :=
    ((le_iff hk hr ha).mp (hm i hi j hj)).2.2
  obtain ⟨β, hb, h⟩ := common_bound hk hr ha hd hf hu
  have hq : sUnion (ran f) ∈ conditions M κ A := by
    refine (mem_conditions hk ha).mpr ⟨sUnion_mem (ran_mem hf), fun z hz => ?_,
      ⟨fun z hz => ?_, fun x y z hxy hxz => ?_⟩, β, hb, fun x hx a hy he => ?_⟩
    · obtain ⟨i, hi, hz⟩ := hinv.mp hz
      exact (hp i hi).2.1 hz
    · obtain ⟨i, hi, hz⟩ := hinv.mp hz
      exact (hp i hi).2.2.1.1 _ hz
    · obtain ⟨i, hi, hxy⟩ := hinv.mp hxy
      obtain ⟨j, hj, hxz⟩ := hinv.mp hxz
      have ho := hr.1.1.mem hd
      rcases (ho.mem hi).mem_trichotomous (ho.mem hj) with hij | rfl | hji
      · exact (hp j hj).2.2.1.2 x y z (hsub j hj i hij hxy) hxz
      · exact (hp i hi).2.2.1.2 x y z hxy hxz
      · exact (hp i hi).2.2.1.2 x y z hxy (hsub i hi j hji hxz)
    · obtain ⟨i, hi, he⟩ := hinv.mp he
      exact h i hi x hx a hy he
  exact ⟨_, hq, fun i hi => (le_iff hk hr ha).mpr
    ⟨hq, apply_mem_codomain hu hi, fun _ hz => hinv.mpr ⟨i, hi, hz⟩⟩⟩

end TopologyByExample.Forcing.Reflection.Levy
