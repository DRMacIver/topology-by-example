/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastDegreeModel
public import TopologyByExample.Wip.FiniteT0FastDegreeCone
public import TopologyByExample.Wip.FiniteT0FastAcyclicCollapse
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Numbering the reduced torus attachment

After both acyclic factors are collapsed, the first target is an
eight-point circle and the last target is a point. Number the five
parts in the order used by the homology certificate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.DoubleCylinder.Degree

open HomologyCert.DegreeCone

/-- Projection onto the first coordinate of the covering torus. -/
@[expose] def firstCoord : C₈ × C₄ →o C₈ := ⟨Prod.fst, fun _ _ h ↦ h.1⟩

/-- The horizontal circle after the first projection. -/
@[expose] def rim : C₄ →o DoubleCylinder firstCoord g :=
  ⟨fun x ↦ right (x, ⟨0, by decide⟩), fun _ _ h ↦ ⟨h, le_rfl⟩⟩

/-- The quotient used to compute homology. -/
abbrev Small := Cone rim

private def number : Small → code.Space
  | left (left x) => ⟨x.val, (show ∀ i : C₈, i.val < code.n by decide +kernel) x⟩
  | left (right y) => ⟨8 + 4 * y.1.val + y.2.val,
      (show ∀ i j : C₄, 8 + 4 * i.val + j.val < code.n by decide +kernel) y.1 y.2⟩
  | left (mid z) => ⟨24 + 4 * z.1.val + z.2.val,
      (show ∀ (i : C₈) (j : C₄), 24 + 4 * i.val + j.val < code.n by decide +kernel) z.1 z.2⟩
  | right _ => ⟨56, by decide⟩
  | mid a => ⟨57 + a.val, (show ∀ i : C₄, 57 + i.val < code.n by decide +kernel) a⟩

private instance {A X Y : Type} [PartialOrder A] [PartialOrder X] [PartialOrder Y]
    [DecidableLE A] [DecidableLE X] [DecidableLE Y] {u : A →o X} {v : A →o Y} :
    DecidableLE (DoubleCylinder u v) := by
  rintro (x | y | a) (s | t | b) <;> change Decidable (rel _ _) <;> simp only [rel] <;>
    infer_instance

private theorem reflects (x y : Small) : number x ≤ number y ↔ x ≤ y := by
  rcases x with (x | t | a) | u | b <;> rcases y with (v | w | z) | q | r <;>
    decide +revert +kernel

private theorem onto : Function.Surjective number := by
  intro i
  have h : ∀ j : code.Space, (∃ x, number (left (left x)) = j) ∨
      (∃ x, number (left (right x)) = j) ∨ (∃ x, number (left (mid x)) = j) ∨
      number (right PUnit.unit) = j ∨ ∃ a, number (mid a) = j := by decide +kernel
  rcases h i with ⟨x, hx⟩ | ⟨x, hx⟩ | ⟨x, hx⟩ | hx | ⟨x, hx⟩ <;> exact ⟨_, hx⟩

/-- The numbered quotient coincides with the certified order. -/
def order : Small ≃o code.Space := by
  have inj : Function.Injective number := fun x y e ↦
    le_antisymm ((reflects x y).mp e.le) ((reflects y x).mp e.ge)
  exact ⟨Equiv.ofBijective number ⟨inj, onto⟩, reflects _ _⟩

assert_standard_axioms order

end TopologyByExample.FinitePoset.DoubleCylinder.Degree
