/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.HTheta
public import TopologyByExample.Forcing.Cichon.Reflection.Closed
import TopologyByExample.Forcing.Layer027

/-!
# Collapsing a ground set to a regular cardinal

Conditions are partial maps from κ to A, with domain bounded in κ.
Extension means adding pairs. No cardinal arithmetic is needed to add
one value. A bound on the old domain supplies a fresh argument.

The order construction follows the internal power collapse written by
Claude (Anthropic's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection.Levy

universe u

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ A p q β : ZFSet.{u}}

/-- Every argument used by this partial map lies below β. -/
def Bounded (κ A p β : ZFSet.{u}) : Prop :=
  ∀ i ∈ κ, ∀ a ∈ A, pair i a ∈ p → i ∈ β

theorem definable_bounded (hk : κ ∈ M) (ha : A ∈ M) : Definable2 M (Bounded κ A) :=
  (Delta0Pred.ball_const trans hk (Delta0Pred.ball_const trans ha
    ((Delta0Pred.pair_mem trans nonempty 1 0 2).imp
      (Delta0Pred.mem nonempty 1 3)))).toDefinable

/-- Partial functions with bounded domain, as a set in the model. -/
def conditions (M : Set ZFSet.{u}) [TransitiveModel M] (κ A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p => IsFunction p ∧ ∃ β ∈ κ, Bounded κ A p β) (powersetIn M (prod κ A))

theorem conditions_mem (hk : κ ∈ M) (ha : A ∈ M) : conditions M κ A ∈ M :=
  sep_mem_of_definable (((Delta0Pred.isFunction trans nonempty 0).toDefinable.and
    (DefinablePred.bex_const trans hk
      ((definable_bounded hk ha).reindex (fun | 0 => 1 | _ => 0)))).of_iff fun _ _ => Iff.rfl)
    (powersetIn_mem (prod_mem hk ha))

theorem mem_conditions (hk : κ ∈ M) (ha : A ∈ M) : p ∈ conditions M κ A ↔
    p ∈ M ∧ p ⊆ prod κ A ∧ IsFunction p ∧ ∃ β ∈ κ, Bounded κ A p β := by
  rw [conditions, mem_sep, mem_powersetIn (prod_mem hk ha), and_assoc]

theorem empty_condition (hk : κ ∈ M) (hr : IsRegularCardinalIn M κ) (ha : A ∈ M) :
    ∅ ∈ conditions M κ A :=
  (mem_conditions hk ha).mpr ⟨empty_mem _, empty_subset _,
    ⟨fun _ h => (notMem_empty _ h).elim, fun _ _ _ h => (notMem_empty _ h).elim⟩,
    ∅, hr.2.1 omega_zero, fun _ _ _ _ h => (notMem_empty _ h).elim⟩

theorem order_iff {C : ZFSet.{u}} :
    pair p q ∈ pairSep (fun a b => b ⊆ a) C C ↔ p ∈ C ∧ q ∈ C ∧ q ⊆ p := by
  rw [mem_pairSep]
  refine ⟨?_, fun ⟨hp, hq, hs⟩ => ⟨_, hp, _, hq, rfl, hs⟩⟩
  rintro ⟨x, hx, y, hy, he, hs⟩
  obtain ⟨rfl, rfl⟩ := pair_inj.mp he
  exact ⟨hx, hy, hs⟩

/-- The Lévy collapse of A to κ. -/
def poset (hk : κ ∈ M) (hr : IsRegularCardinalIn M κ) (ha : A ∈ M) : ForcingPoset M where
  P := conditions M κ A
  le := pairSep (fun p q => q ⊆ p) (conditions M κ A) (conditions M κ A)
  one := ∅
  P_mem := conditions_mem hk ha
  le_mem := pairSep_mem ((PureDelta0.subset 1 0).toDefinablePred.of_iff fun _ _ => Iff.rfl)
    (conditions_mem hk ha) (conditions_mem hk ha)
  one_mem := empty_mem M
  one_mem_P := empty_condition hk hr ha
  le_subset := by
    intro z hz
    obtain ⟨p, hp, q, hq, rfl, _⟩ := mem_pairSep.mp hz
    exact pair_mem_prod.mpr ⟨hp, hq⟩
  le_refl := fun _ hp => order_iff.mpr ⟨hp, hp, fun _ h => h⟩
  le_trans := fun _ _ _ h k => order_iff.mpr
    ⟨(order_iff.mp h).1, (order_iff.mp k).2.1, fun _ hx =>
      (order_iff.mp h).2.2 ((order_iff.mp k).2.2 hx)⟩
  le_one := fun _ hp => order_iff.mpr ⟨hp, empty_condition hk hr ha, empty_subset _⟩

theorem le_iff (hk : κ ∈ M) (hr : IsRegularCardinalIn M κ) (ha : A ∈ M) :
    (poset hk hr ha).Le p q ↔ p ∈ conditions M κ A ∧ q ∈ conditions M κ A ∧ q ⊆ p :=
  order_iff

theorem contains_value (hk : κ ∈ M) (hr : IsRegularCardinalIn M κ) (ha : A ∈ M)
    (hp : p ∈ (poset hk hr ha).P) {a : ZFSet.{u}} (h : a ∈ A) :
    ∃ r ∈ (poset hk hr ha).P, (poset hk hr ha).Le r p ∧ ∃ i ∈ κ, pair i a ∈ r := by
  obtain ⟨hpM, hs, hu, β, hb, hd⟩ := (mem_conditions hk ha).mp hp
  have hf (x) (hx : pair β x ∈ p) : False :=
    mem_irrefl _ (hd β hb x (pair_mem_prod.mp (hs hx)).2 hx)
  let r := insert (pair β a) p
  have hcase (x y) (he : pair x y ∈ r) : (x = β ∧ y = a) ∨ pair x y ∈ p :=
    (mem_insert_iff.mp he).imp_left pair_inj.mp
  have hrp : r ∈ conditions M κ A := by
    refine (mem_conditions hk ha).mpr
      ⟨insert_mem (pair_mem (trans hk hb) (trans ha h)) hpM, fun x hx => ?_,
        ⟨fun x hx => ?_, fun x y z hxy hxz => ?_⟩,
        insert β β, (isLimitOrdinal_of_isCardinalIn hk hr.1 hr.2.1).2.2 _ hb,
        fun x hx y hy hxy => ?_⟩
    · rcases mem_insert_iff.mp hx with rfl | hx
      · exact pair_mem_prod.mpr ⟨hb, h⟩
      · exact hs hx
    · rcases mem_insert_iff.mp hx with rfl | hx
      · exact ⟨β, a, rfl⟩
      · exact hu.1 x hx
    · rcases hcase x y hxy with ⟨rfl, rfl⟩ | hxy'
      · rcases hcase x z hxz with ⟨_, rfl⟩ | hxz'
        · rfl
        · exact (hf _ hxz').elim
      · rcases hcase x z hxz with ⟨rfl, rfl⟩ | hxz'
        · exact (hf _ hxy').elim
        · exact hu.2 x y z hxy' hxz'
    · rcases hcase x y hxy with ⟨he, _⟩ | he
      · exact mem_insert_iff.mpr (Or.inl he)
      · exact mem_insert_of_mem _ (hd _ hx _ hy he)
  exact ⟨r, hrp, (le_iff hk hr ha).mpr ⟨hrp, hp, fun _ hx => mem_insert_of_mem _ hx⟩,
    β, hb, mem_insert _ _⟩

end TopologyByExample.Forcing.Reflection.Levy
