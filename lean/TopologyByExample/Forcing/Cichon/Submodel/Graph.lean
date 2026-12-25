/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.Base
public import TopologyByExample.Forcing.Boolean.Embedding.Composition

/-!
# Collapsing graphs and reductions

Values of a visible function at visible points are visible by uniqueness
of the graph witness. The reduction property of an embedding of posets
can be stated with bounded quantifiers over the two carriers, so the
Mostowski collapse preserves it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.Arrow

variable {s : Hull.{u}} {D E r t f x y : ZFSet.{u}}

/-- The reduction property, using just the two coded orders and the graph. -/
def Reduces (D r E t f : ZFSet.{u}) : Prop :=
  ∀ y ∈ E, ∃ x ∈ D, ∀ z ∈ D, ZFSet.pair z x ∈ r →
    ∃ w ∈ E, ZFSet.pair z w ∈ f ∧ ∃ u ∈ E, ZFSet.pair u w ∈ t ∧ ZFSet.pair u y ∈ t

theorem reduces_delta :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Reduces (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) :=
  PureDelta0.ball 2 (PureDelta0.bex 1 (PureDelta0.ball 2 ((PureDelta0.pair_mem 0 1 4).imp
    (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 8).and
      (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 1 8).and (PureDelta0.pair_mem 0 4 8))))))))

theorem reduces_iff (hD : D ∈ s.carrier) (hr : r ∈ s.carrier) (hE : E ∈ s.carrier)
    (ht : t ∈ s.carrier) (hf : f ∈ s.carrier) :
    Reduces (s.π D) (s.π r) (s.π E) (s.π t) (s.π f) ↔ Reduces D r E t f :=
  s.delta reduces_delta (envCons D (envCons r (envCons E (envCons t fun _ ↦ f)))) (by
    rintro (_ | _ | _ | _ | n)
    · exact hD
    · exact hr
    · exact hE
    · exact ht
    · exact hf)

theorem compat_iff (hD : D ∈ s.carrier) (hr : r ∈ s.carrier) (hx : x ∈ s.carrier)
    (hy : y ∈ s.carrier) :
    (∃ z ∈ s.π D, ZFSet.pair z (s.π x) ∈ s.π r ∧ ZFSet.pair z (s.π y) ∈ s.π r) ↔
      ∃ z ∈ D, ZFSet.pair z x ∈ r ∧ ZFSet.pair z y ∈ r :=
  s.delta (PureDelta0.bex 0 ((PureDelta0.pair_mem 0 3 2).and (PureDelta0.pair_mem 0 4 2)))
    (envCons D (envCons r (envCons x fun _ ↦ y))) (by
      rintro (_ | _ | _ | n)
      · exact hD
      · exact hr
      · exact hx
      · exact hy)

theorem graph_collapse (hD : D ∈ s.carrier) (hE : E ∈ s.carrier) (hf : f ∈ s.carrier)
    (h : ZFSet.IsFunc D E f) : ZFSet.IsFunc (s.π D) (s.π E) (s.π f) :=
  (s.delta (PureDelta0.isFunc 0 1 2) (envCons D (envCons E fun _ ↦ f)) (by
    rintro (_ | _ | n)
    · exact hD
    · exact hE
    · exact hf)).mpr h

theorem visible_apply (hf : f ∈ s.carrier) (h : ZFSet.IsFunc D E f)
    (hx : x ∈ s.carrier) (hxd : x ∈ D) : apply f x ∈ s.carrier := by
  obtain ⟨y, hy, hxy⟩ := s.witness (PureDelta0.pair_mem 1 0 2)
    (envCons x fun _ ↦ f) (by rintro (_ | n) <;> [exact hx; exact hf])
    ⟨_, pair_apply_mem (isFunction_of_isFunc h) ((dom_eq_of_isFunc h).symm ▸ hxd)⟩
  have h' : ZFSet.pair x y ∈ f := hxy
  rwa [apply_eq_of_mem (isFunction_of_isFunc h) h']

theorem collapse_apply (hD : D ∈ s.carrier) (hE : E ∈ s.carrier) (hf : f ∈ s.carrier)
    (h : ZFSet.IsFunc D E f) (hx : x ∈ s.carrier) (hxd : x ∈ D) :
    apply (s.π f) (s.π x) = s.π (apply f x) :=
  apply_eq_of_mem (isFunction_of_isFunc (graph_collapse hD hE hf h))
    ((s.pair_iff hx (visible_apply hf h hx hxd)).mpr
      (pair_apply_mem (isFunction_of_isFunc h) ((dom_eq_of_isFunc h).symm ▸ hxd)))

end TopologyByExample.Forcing.Reflection.Arrow
