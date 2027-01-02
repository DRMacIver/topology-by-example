/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Symmetries
public import TopologyByExample.Forcing.Logic.ForcingAction
public import TopologyByExample.Forcing.Logic.Presentation

/-!
# Symmetry for restricted names and finite parameters

A name per free variable suffices in the metatheory. To stabilize a
formula only the finitely many relevant entries of that assignment
require supports. This is why no closure under countable unions of
supports is needed for Separation.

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
  {p q : P.Condition} {a b : K.Name}

/-- Relabelling is an action on the restricted name model. -/
def action (K : P.Symmetries) (hg : K.group g) : K.model.Action g where
  rename := K.rename hg
  onto := rename_onto hg
  equal p x y := g.equal p x.val y.val
  member p x y := g.member p x.val y.val

theorem symmetry (hg : K.group g) (p : P.Condition) (φ : ZFFormula)
    (ρ : Nat → K.Name) :
    K.model.force (g.act p) φ (K.rename hg ∘ ρ) ↔ K.model.force p φ ρ :=
  (K.action hg).force p φ ρ

/-- The forcing presentation determined by the active pairs of a name. -/
abbrev entries (K : P.Symmetries) : K.model.Presentation :=
  NameModel.fromGraph K.hereditary K.inhabited

theorem active_iff (p : P.Condition) (a b : K.Name) :
    K.entries.active p a b ↔ ∃ q, P.edge b.val a.val q ∧ P.le p q := Iff.rfl

theorem active_move (hg : K.group g) (p : P.Condition) (a b : K.Name) :
    K.entries.active (g.act p) (K.rename hg a) (K.rename hg b) ↔ K.entries.active p a b := by
  constructor
  · rintro ⟨q, he, hq⟩
    obtain ⟨q, rfl⟩ := g.onto q
    exact ⟨q, (g.edge _ _ _).mp he, (g.le _ _).mp hq⟩
  rintro ⟨q, he, hq⟩
  exact ⟨_, (g.edge _ _ _).mpr he, (g.le _ _).mpr hq⟩

theorem support_family (K : P.Symmetries) (ρ : Nat → K.Name) (n : Nat) :
    K.large (fun g => ∀ i < n, g.move (ρ i).val = (ρ i).val) := by
  induction n with
  | zero => exact K.upward K.full (fun _ _ _ _ hi => (Nat.not_lt_zero _ hi).elim)
  | succ n ih =>
    apply K.upward (K.inter ih (ρ n).property.supported)
    intro g _ h i hi
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with hl | rfl
    · exact h.1 i hl
    exact h.2

open MembershipModel

theorem force_with_parameters (hg : K.group g) (p : P.Condition) (φ : ZFFormula)
    (ρ : Nat → K.Name) (x : K.Name)
    (h : ∀ i < φ.freeBound, g.move (ρ i).val = (ρ i).val) :
    K.model.force (g.act p) φ (cons (K.rename hg x) ρ) ↔ K.model.force p φ (cons x ρ) := by
  refine Iff.trans (NameModel.force_congr ?_) (symmetry hg p φ (cons x ρ))
  intro i hi
  cases i with
  | zero => rfl
  | succ i => exact Subtype.ext (h i (by omega)).symm

end Symmetries

end ForcingOrder

end TopologyByExample.Forcing
