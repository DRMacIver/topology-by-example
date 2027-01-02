/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Rename

/-!
# Composition of name permutations

Renaming acts on all entries of a name, respects composition and fixes
check names. The direction of composition agrees with function composition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PosetAutomorphism

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M} (π σ : PosetAutomorphism P)

theorem pair_mem {p : ZFSet.{u}} (hp : p ∈ P.P) : ZFSet.pair p (apply π.fn p) ∈ π.fn :=
  pair_apply_mem (isFunction_of_isFunc π.isBij.1.1) ((dom_eq_of_isFunc π.isBij.1.1).symm ▸ hp)

private theorem apply_compFn {p : ZFSet.{u}} (hp : p ∈ P.P) :
    apply (compFunc P.P P.P P.P σ.fn π.fn) p = apply π.fn (apply σ.fn p) :=
  apply_eq_of_mem (isFunction_of_isFunc (isFunc_compFunc σ.isBij.1.1 π.isBij.1.1))
    (pair_mem_compFunc.mpr ⟨hp, π.apply_mem_P (σ.apply_mem_P hp), _, σ.apply_mem_P hp,
      σ.pair_mem hp, π.pair_mem (σ.apply_mem_P hp)⟩)

/-- Compose two automorphisms inside the model. -/
def comp : PosetAutomorphism P where
  fn := compFunc P.P P.P P.P σ.fn π.fn
  fn_mem := compFunc_mem P.P_mem P.P_mem P.P_mem σ.fn_mem π.fn_mem
  isBij := by
    have hf := isFunc_compFunc σ.isBij.1.1 π.isBij.1.1
    refine ⟨isInjection_of_apply_inj hf ?_, hf, ?_⟩
    · intro p hp q hq h
      rw [apply_compFn π σ hp, apply_compFn π σ hq] at h
      exact σ.isBij.1.apply_inj hp hq (π.isBij.1.apply_inj (σ.apply_mem_P hp)
        (σ.apply_mem_P hq) h)
    · intro q hq
      obtain ⟨p, hp, hpq⟩ := π.isBij.2.2 _ hq
      obtain ⟨r, hr, hrp⟩ := σ.isBij.2.2 _ hp
      exact ⟨r, hr, pair_mem_compFunc.mpr ⟨hr, hq, p, hp, hrp, hpq⟩⟩
  map_one := by rw [apply_compFn π σ P.one_mem_P, σ.map_one, π.map_one]
  le_iff p hp q hq := by
    rw [apply_compFn π σ hp, apply_compFn π σ hq]
    exact (σ.le_iff p hp q hq).trans (π.le_iff _ (σ.apply_mem_P hp) _ (σ.apply_mem_P hq))

theorem apply_comp {p : ZFSet.{u}} (hp : p ∈ P.P) :
    apply (π.comp σ).fn p = apply π.fn (apply σ.fn p) :=
  apply_compFn π σ hp

/-- The same law holds for the iterated action on names. -/
theorem comp_autName (x : ZFSet.{u}) :
    (π.comp σ).autName x = π.autName (σ.autName x) := by
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind α ih =>
    ext z
    rw [mem_autName, mem_autName]
    constructor
    · rintro ⟨t, p, ht, hp, rfl⟩
      rw [ih _ (hr ▸ rank_lt_of_pair_mem_left ht) t rfl, apply_comp π σ hp]
      exact ⟨_, _, σ.mem_autName.mpr ⟨_, _, ht, hp, rfl⟩, σ.apply_mem_P hp, rfl⟩
    · rintro ⟨t, p, ht, _, rfl⟩
      obtain ⟨u, q, h, hq, he⟩ := σ.mem_autName.mp ht
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨u, q, h, hq, by rw [ih _ (hr ▸ rank_lt_of_pair_mem_left h) u rfl, apply_comp π σ hq]⟩

/-- The identity automorphism. -/
def ident (P : ForcingPoset M) : PosetAutomorphism P where
  fn := idFunc P.P
  fn_mem := idFunc_mem P.P_mem
  isBij := isBijection_idFunc P.P
  map_one := apply_idFunc P.one_mem_P
  le_iff p hp q hq := by rw [apply_idFunc hp, apply_idFunc hq]

theorem ident_autName {x : ZFSet.{u}} (hx : IsName P.P x) : (ident P).autName x = x := by
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind α ih =>
    ext z
    rw [mem_autName]
    have he {t p : ZFSet.{u}} (h : ZFSet.pair t p ∈ x) :
        ZFSet.pair ((ident P).autName t) (apply (ident P).fn p) = ZFSet.pair t p := by
      obtain ⟨ht, hp⟩ := hx.of_pair_mem h
      exact congrArg₂ ZFSet.pair (ih _ (hr ▸ rank_lt_of_pair_mem_left h) ht rfl)
        (apply_idFunc hp)
    constructor
    · rintro ⟨t, p, h, _, rfl⟩
      rwa [he h]
    · intro hz
      obtain ⟨t, p, rfl, hp, _⟩ := isName_iff.mp hx _ hz
      exact ⟨t, p, hz, hp, (he hz).symm⟩

/-- The inverse image of an entry can be read off a renamed name. -/
theorem entry_autName {t p x : ZFSet.{u}} (h : ZFSet.pair t p ∈ x) (hp : p ∈ P.P) :
    ZFSet.pair (π.autName t) (apply π.fn p) ∈ π.autName x :=
  π.mem_autName.mpr ⟨t, p, h, hp, rfl⟩

end TopologyByExample.Forcing.PosetAutomorphism
