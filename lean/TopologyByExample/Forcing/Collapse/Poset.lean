/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Poset.Superset
public import TopologyByExample.Forcing.Preservation.Closed
public import TopologyByExample.Forcing.Preservation.PartialFunctions
import TopologyByExample.Forcing.Definability.Choice

/-!
# Collapsing a ground set to a regular cardinal

For a regular cardinal `κ` and a set `A` of the model, the conditions of `Collapse.poset` are the
partial functions from `κ` to `A` with domain bounded in `κ`, ordered by reverse inclusion.

* `Collapse.closed`: the poset is closed below `κ`, since regularity bounds the domain of the union
  of a short sequence of conditions.
* `Collapse.injection`: in the extension `A` has size at most `κ`, since every element of `A` is a
  value of the union of the generic filter.
* `Collapse.result`: the extension has no new sequences of ground-model elements of length less
  than `κ`, the cardinal `κ` stays regular, and `A` has size at most `κ`.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Collapse

universe u

open ZFSet TransitiveModel

section Ground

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

/-- The Lévy collapse of A to κ. -/
def poset (hk : κ ∈ M) (hr : IsRegularCardinalIn M κ) (ha : A ∈ M) : ForcingPoset M :=
  supersetPoset (conditions_mem hk ha) (empty_condition hk hr ha) fun _ _ ↦ empty_subset _

theorem le_iff (hk : κ ∈ M) (hr : IsRegularCardinalIn M κ) (ha : A ∈ M) :
    (poset hk hr ha).Le p q ↔ p ∈ conditions M κ A ∧ q ∈ conditions M κ A ∧ q ⊆ p :=
  supersetPoset_le

theorem contains_value (hk : κ ∈ M) (hr : IsRegularCardinalIn M κ) (ha : A ∈ M)
    (hp : p ∈ (poset hk hr ha).P) {a : ZFSet.{u}} (h : a ∈ A) :
    ∃ r ∈ (poset hk hr ha).P, (poset hk hr ha).Le r p ∧ ∃ i ∈ κ, pair i a ∈ r := by
  obtain ⟨hpM, hs, hu, β, hb, hd⟩ := (mem_conditions hk ha).mp hp
  have hβ : β ∉ dom p := fun hx ↦
    let ⟨x, hx⟩ := mem_dom.mp hx; mem_irrefl _ (hd β hb x (pair_mem_prod.mp (hs hx)).2 hx)
  have hrp : insert (pair β a) p ∈ conditions M κ A := by
    refine (mem_conditions hk ha).mpr ⟨insert_mem (pair_mem (trans hk hb) (trans ha h)) hpM,
      fun x hx => ?_, isFunction_insert_pair hu hβ,
      insert β β, (isLimitOrdinal_of_isCardinalIn hk hr.1 hr.2.1).2.2 _ hb,
      fun x hx y hy hxy => ?_⟩
    · rcases mem_insert_iff.mp hx with rfl | hx
      · exact pair_mem_prod.mpr ⟨hb, h⟩
      · exact hs hx
    · rcases mem_insert_iff.mp hxy with he | he
      · exact mem_insert_iff.mpr (Or.inl (pair_inj.mp he).1)
      · exact mem_insert_of_mem _ (hd _ hx _ hy he)
  exact ⟨_, hrp, (le_iff hk hr ha).mpr ⟨hrp, hp, fun _ hx => mem_insert_of_mem _ hx⟩,
    β, hb, mem_insert _ _⟩

variable {f δ : ZFSet.{u}}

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
  have hran (p) (h : p ∈ ran f) : ∃ i ∈ δ, p = apply f i := by
    obtain ⟨i, hi, h⟩ := (mem_ran_iff (isFunction_of_isFunc hu)).mp h
    exact ⟨i, dom_eq_of_isFunc hu ▸ hi, h⟩
  have hinv {z : ZFSet.{u}} : z ∈ sUnion (ran f) ↔ ∃ i ∈ δ, z ∈ apply f i := by
    refine mem_sUnion.trans ⟨fun ⟨p, hp, hz⟩ => ?_, fun ⟨i, hi, hz⟩ => ⟨_, ?_, hz⟩⟩
    · obtain ⟨i, hi, rfl⟩ := hran p hp
      exact ⟨i, hi, hz⟩
    · exact (mem_ran_iff (isFunction_of_isFunc hu)).mpr
        ⟨i, (dom_eq_of_isFunc hu).symm ▸ hi, rfl⟩
  have hp (i) (hi : i ∈ δ) := (mem_conditions hk ha).mp (apply_mem_codomain hu hi)
  have hsub (i) (hi : i ∈ δ) (j) (hj : j ∈ i) : apply f j ⊆ apply f i :=
    ((le_iff hk hr ha).mp (hm i hi j hj)).2.2
  obtain ⟨β, hb, h⟩ := common_bound hk hr ha hd hf hu
  have hq : sUnion (ran f) ∈ conditions M κ A := by
    refine (mem_conditions hk ha).mpr ⟨sUnion_mem (ran_mem hf), fun z hz => ?_,
      isFunction_sUnion (fun p hp' => ?_) fun p hp' q hq => ?_, β, hb, fun x hx a hy he => ?_⟩
    · obtain ⟨i, hi, hz⟩ := hinv.mp hz
      exact (hp i hi).2.1 hz
    · obtain ⟨i, hi, rfl⟩ := hran p hp'
      exact (hp i hi).2.2.1
    · obtain ⟨i, hi, rfl⟩ := hran p hp'
      obtain ⟨j, hj, rfl⟩ := hran q hq
      have ho := hr.1.1.mem hd
      rcases (ho.mem hi).mem_trichotomous (ho.mem hj) with h | rfl | h
      exacts [.inl (hsub j hj i h), .inl subset_rfl, .inr (hsub i hi j h)]
    · obtain ⟨i, hi, he⟩ := hinv.mp he
      exact h i hi x hx a hy he
  exact ⟨_, hq, fun i hi => (le_iff hk hr ha).mpr
    ⟨hq, apply_mem_codomain hu hi, fun _ hz => hinv.mpr ⟨i, hi, hz⟩⟩⟩

end Ground

variable {M : CTM.{u}} {κ A : ZFSet.{u}} {G : Set ZFSet.{u}}

theorem injection (hk : κ ∈ M.carrier) (hr : IsRegularCardinalIn M.carrier κ)
    (ha : A ∈ M.carrier) (hg : IsGeneric (poset hk hr ha) G) :
    HasInjectionIn (M.extend (poset hk hr ha) hg).carrier A κ :=
  hasInjectionIn_of_generic_function M hk ha (fun _ hp ↦ ((mem_conditions hk ha).mp hp).2.2.1)
    (fun h ↦ ((le_iff hk hr ha).mp h).2.2) (fun _ hp _ h ↦
      let ⟨r, _, hr, hi⟩ := contains_value hk hr ha hp h; ⟨r, hr, hi⟩) hg

/-- Uniform preservation and collapse, for every generic. -/
theorem result (hk : κ ∈ M.carrier) (hr : IsRegularCardinalIn M.carrier κ)
    (ha : A ∈ M.carrier) (hg : IsGeneric (poset hk hr ha) G) :
    let N := (M.extend (poset hk hr ha) hg).carrier
    ShortSequences M.carrier N κ ∧ IsRegularCardinalIn N κ ∧ HasInjectionIn N A κ := by
  have hs := (closed hk hr ha).sequences hk hr.1.1 hg
  exact ⟨hs, hs.regular hk (fun _ h => h) hr, injection hk hr ha hg⟩

end TopologyByExample.Forcing.Collapse
