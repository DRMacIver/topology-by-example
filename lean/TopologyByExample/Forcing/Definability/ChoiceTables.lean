/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Families of witnesses in a transitive model

Four consequences of the choice of witnesses of a definable relation inside a transitive model.

* `HasInjectionIn.selectFor`: let `A` inject into `I`, let `Q` restrict the answers allowed at each
  index of `I`, and let `R` relate the members of `A` to their answers. Then a family of allowed
  answers indexed by `I` answers each `a ∈ A` which has an allowed answer at every index.
  `HasInjectionIn.select` is the case without the restriction `Q`.
* `exists_selector_in_model`: the witnesses may be arbitrary members of the model.
  `HasInjectionIn.cover` is the corresponding statement on families indexed by `I`.
* `exists_uncurry_apply`: a family of functions on `I` indexed by `D` is given by one function
  on `D × I`.
* `exists_relation_table`: a family of relations with a common definition is a function in the
  model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]

section Answers

variable {A B I : ZFSet.{u}} {Q R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Cover all requests that can be answered subject to any one index constraint. -/
theorem HasInjectionIn.selectFor (h : HasInjectionIn V A I) (ha : A ∈ V) (hi : I ∈ V)
    (hb : B ∈ V) (hq : Definable2 V Q) (hr : Definable2 V R)
    (hne : ∀ i ∈ I, ∃ b ∈ B, Q i b) :
    ∃ f ∈ V, ZFSet.IsFunc I B f ∧ (∀ i ∈ I, Q i (apply f i)) ∧
      ∀ a ∈ A, (∀ i ∈ I, ∃ b ∈ B, Q i b ∧ R a b) → ∃ i ∈ I, R a (apply f i) := by
  obtain ⟨e, he, hf, hinj⟩ := h
  let P i b := Q i b ∧ ∀ a ∈ A, ZFSet.pair a i ∈ e → (∃ x ∈ B, Q i x ∧ R a x) → R a b
  have hd : Definable2 V P := by unfold P; zfdef [hq, hr]
  have hw (i) (hi : i ∈ I) : ∃ b ∈ B, P i b := by
    by_cases h : ∃ a ∈ A, ZFSet.pair a i ∈ e ∧ ∃ b ∈ B, Q i b ∧ R a b
    · obtain ⟨a, ha, hai, b, hb, hq, hr⟩ := h
      refine ⟨b, hb, hq, fun x hx hxi _ ↦ ?_⟩
      rwa [hinj x hx a ha i hi hxi hai]
    obtain ⟨b, hb, hq⟩ := hne i hi
    exact ⟨b, hb, hq, fun a ha hai hh ↦ (h ⟨a, ha, hai, hh⟩).elim⟩
  obtain ⟨f, hf', hg, hp⟩ := exists_selector_of_definable hi hb hd hw
  refine ⟨f, hf', hg, fun i hi ↦ (hp i hi).1, fun a ha h ↦ ?_⟩
  have hi := apply_mem_codomain hf ha
  have hai := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ ha)
  exact ⟨_, hi, (hp _ hi).2 a ha hai (h _ hi)⟩

/-- Choose a family indexed by any sufficient bound on the number of requests. -/
theorem HasInjectionIn.select (h : HasInjectionIn V A I) (ha : A ∈ V) (hi : I ∈ V)
    (hb : B ∈ V) (hne : ∃ b, b ∈ B) (hr : Definable2 V R) :
    ∃ f ∈ V, ZFSet.IsFunc I B f ∧ ∀ a ∈ A, (∃ b ∈ B, R a b) → ∃ i ∈ I, R a (apply f i) := by
  obtain ⟨b, hb'⟩ := hne
  obtain ⟨f, hf, he, _, hh⟩ := h.selectFor ha hi hb (Q := fun _ _ ↦ True) (by zfdef) hr
    (fun _ _ ↦ ⟨b, hb', trivial⟩)
  exact ⟨f, hf, he, fun a ha ⟨_, hb, h⟩ ↦ hh a ha fun _ _ ↦ ⟨_, hb, trivial, h⟩⟩

/-- Internal choice over all members of a transitive model. -/
theorem exists_selector_in_model (ha : A ∈ V) (hr : Definable2 V R)
    (h : ∀ a ∈ A, ∃ b ∈ V, R a b) :
    ∃ f ∈ V, ∃ B ∈ V, ZFSet.IsFunc A B f ∧ ∀ a ∈ A, R a (apply f a) := by
  obtain ⟨B, hb, hh⟩ := collection_of_definable hr ha h
  obtain ⟨f, hf, hg, hv⟩ := exists_selector_of_definable ha hb hr hh
  exact ⟨f, hf, B, hb, hg, hv⟩

/-- An internal list of answers covering every request, with no unused entries. -/
theorem HasInjectionIn.cover (h : HasInjectionIn V A I) (ha : A ∈ V) (hi : I ∈ V)
    (hne : ∃ a, a ∈ A) (hr : Definable2 V R) (hw : ∀ a ∈ A, ∃ b ∈ V, R a b) :
    ∃ f ∈ V, (∀ i ∈ I, ∃ a ∈ A, R a (apply f i)) ∧ ∀ a ∈ A, ∃ i ∈ I, R a (apply f i) := by
  have he : Definable2 V (fun a b ↦ a = b) := DefinablePred.eq nonempty 0 1
  obtain ⟨g, hg, hf, hs⟩ := h.select ha hi ha hne he
  have hd : Definable2 V (fun i b ↦ R (apply g i) b) :=
    hr.app (DefTerm.apply (.const hg) (.var 0)) (.var 1)
  obtain ⟨f, hm, _, _, _, hv⟩ :=
    exists_selector_in_model hi hd fun _ hi ↦ hw _ (apply_mem_codomain hf hi)
  refine ⟨f, hm, fun i hi ↦ ⟨_, apply_mem_codomain hf hi, hv i hi⟩, ?_⟩
  intro a ha
  obtain ⟨i, hi, rfl⟩ := hs a ha ⟨a, ha, rfl⟩
  exact ⟨i, hi, hv i hi⟩

end Answers

section Tables

variable {D I T X Y : ZFSet.{u}}

/-- Flatten a table of tables in a transitive model. -/
theorem exists_uncurry_apply (hd : D ∈ V) (hi : I ∈ V) (ht : T ∈ V) :
    ∃ X ∈ V, ∀ d ∈ D, ∀ i ∈ I, apply X (ZFSet.pair d i) = apply (apply T d) i := by
  let R (e y : ZFSet.{u}) :=
    ∃ d ∈ D, ∃ i ∈ I, e = ZFSet.pair d i ∧ y = apply (apply T d) i
  have hr : Definable2 V R := by
    have ha : Definable3 V fun y f i ↦ y = apply f i :=
      DefinablePred.eq' (.var 0) (DefTerm.apply (.var 1) (.var 2))
    have hm : ∀ f ∈ V, ∀ i ∈ V, apply f i ∈ V := fun _ h _ hi ↦ apply_mem h hi
    unfold R
    zfdef [ha, hm]
  obtain ⟨X, hx, _, _, _, he⟩ := exists_selector_in_model (prod_mem hd hi) hr fun _ hx ↦ by
    obtain ⟨d, h, i, k, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ⟨_, apply_mem (apply_mem ht (trans hd h)) (trans hi k), d, h, i, k, rfl, rfl⟩
  refine ⟨X, hx, fun d h i k ↦ ?_⟩
  obtain ⟨_, _, _, _, hp, e⟩ := he _ (ZFSet.pair_mem_prod.mpr ⟨h, k⟩)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  exact e

/-- Uniform definability of membership suffices to collect all the rows.
Each row may be given only for indices in the chosen set. -/
theorem exists_relation_table (hi : I ∈ V) (hx : X ∈ V) (hy : Y ∈ V)
    (row : ∀ i ∈ I, ZFSet.{u}) (hm : ∀ i, ∀ h : i ∈ I, row i h ∈ V)
    (hs : ∀ i, ∀ h : i ∈ I, row i h ⊆ ZFSet.prod X Y)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable3 V R)
    (he : ∀ i, ∀ h : i ∈ I, ∀ x ∈ X, ∀ y ∈ Y, ZFSet.pair x y ∈ row i h ↔ R i x y) :
    ∃ f ∈ V, ∀ i, ∀ h : i ∈ I, apply f i = row i h := by
  have hr : Definable2 V fun i A ↦ ∀ x ∈ X, ∀ y ∈ Y, ZFSet.pair x y ∈ A ↔ R i x y := by
    zfdef [hd]
  have hv := prod_mem hx hy
  obtain ⟨f, hf, hfn, hh⟩ := exists_selector_of_definable hi (powersetIn_mem hv) hr
    fun i h ↦ ⟨_, (mem_powersetIn hv).mpr ⟨hm _ h, hs _ h⟩, he i h⟩
  refine ⟨f, hf, fun i h ↦ ZFSet.ext fun z ↦ ?_⟩
  have hs' := ((mem_powersetIn hv).mp (apply_mem_codomain hfn h)).2
  constructor
  · intro hz
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hs' hz)
    exact (he _ h _ hx _ hy).mpr ((hh _ h _ hx _ hy).mp hz)
  intro hz
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hs _ h hz)
  exact (hh _ h _ hx _ hy).mpr ((he _ h _ hx _ hy).mp hz)

end Tables

end TopologyByExample.Forcing
