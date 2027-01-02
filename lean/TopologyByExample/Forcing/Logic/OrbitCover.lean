/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.GeneratingNames

/-!
# Covering a small family by all its translates

The family itself need not have a support. Taking its orbit
under the whole group gives a name with full stabilizer.
In particular a collection of witnesses selected in the
metatheory need not be an internal choice function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace ForcingOrder

namespace Symmetries

variable {P : ForcingOrder.{u}} {K : P.Symmetries} {g k : P.Aut} {x y z : P.Name}

variable {I : Type u}

private theorem orbit_iff (K : P.Symmetries) (f : I → K.Name)
    (hg : K.group g) (x : K.Name) :
    (∃ i k, K.group k ∧ k.move (f i).val = g.move x.val) ↔
    ∃ i k, K.group k ∧ k.move (f i).val = x.val := by
  constructor
  · rintro ⟨i, k, hk, h⟩
    exact ⟨i, _, K.product (K.inverse hg) hk, by rw [Aut.move_comp, h, Aut.inv_move]⟩
  rintro ⟨i, k, hk, h⟩
  exact ⟨i, _, K.product hg hk, by rw [Aut.move_comp, h]⟩

theorem cover (K : P.Symmetries) (f : I → K.Name) :
    ∃ a : K.Name, ∀ i p, K.entries.active p (f i) a := by
  let R := fun (x : K.Name) (_ : P.Condition) =>
    ∃ i k, K.group k ∧ k.move (f i).val = x.val
  have hb : K.Bounded R := by
    refine ⟨I × {g // K.group g}, fun t => K.rename t.2.property (f t.1), ?_⟩
    rintro x p ⟨i, k, hk, h⟩
    exact ⟨⟨i, k, hk⟩, Subtype.ext h⟩
  have hs : K.Stable R :=
    K.upward K.full fun _ hg _ _ x _ => K.orbit_iff f hg x
  obtain ⟨a, ha⟩ := make_active hb hs (fun h _ => h)
  exact ⟨a, fun i p => (ha _ _).mpr ⟨i, _, K.one, Aut.move_identity _⟩⟩

/-- Cover some representative of each nonempty fibre of a small family. -/
theorem cover_relation (K : P.Symmetries) (R : I → K.Name → Prop) :
    ∃ b : K.Name, ∀ i, (∃ y, R i y) →
      ∃ y, R i y ∧ ∀ p, K.model.mem p y b := by
  let f := fun i : {i // ∃ y, R i y} => Classical.choose i.property
  obtain ⟨b, hb⟩ := K.cover f
  exact ⟨b, fun i h => ⟨f ⟨i, h⟩, Classical.choose_spec h, fun p => (hb ⟨i, h⟩ p).mem⟩⟩

end Symmetries

end ForcingOrder

end TopologyByExample.Forcing
