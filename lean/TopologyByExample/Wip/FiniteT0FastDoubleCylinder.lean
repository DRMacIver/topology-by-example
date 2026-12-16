/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Finite double mapping cylinders

Put a copy of the common domain above both target posets, comparing
points across each map. This makes both cylinders open and their
intersection a copy of the domain. Each side retracts onto its target
by a pointwise decreasing map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set FastCap

variable {C X Y : Type} [PartialOrder C] [PartialOrder X] [PartialOrder Y]
    (f : C →o X) (g : C →o Y)

/-- The two targets and a shared copy of the source. -/
inductive DoubleCylinder (f : C →o X) (g : C →o Y)
  | left (x : X)
  | right (y : Y)
  | mid (c : C)

namespace DoubleCylinder

variable {f g}

/-- A target point lies below a source point when it lies below its image. -/
def rel : DoubleCylinder f g → DoubleCylinder f g → Prop
  | left x, left y => x ≤ y
  | right x, right y => x ≤ y
  | mid x, mid y => x ≤ y
  | left x, mid c => x ≤ f c
  | right y, mid c => y ≤ g c
  | _, _ => False

instance : PartialOrder (DoubleCylinder f g) where
  le := rel
  le_refl a := by cases a <;> exact le_rfl
  le_trans a b c h k := by
    cases a <;> cases b <;> cases c <;>
      first | exact False.elim h | exact False.elim k | exact h.trans k |
        exact h.trans (f.monotone k) | exact h.trans (g.monotone k)
  le_antisymm a b h k := by
    cases a <;> cases b <;>
      first | exact False.elim h | exact False.elim k | exact congrArg left (le_antisymm h k) |
        exact congrArg right (le_antisymm h k) | exact congrArg mid (le_antisymm h k)

instance [Finite X] [Finite Y] [Finite C] : Finite (DoubleCylinder f g) :=
  Finite.of_surjective (Sum.elim left (Sum.elim right mid) : X ⊕ Y ⊕ C → DoubleCylinder f g)
    (by rintro (x | y | c)
        · exact ⟨.inl x, rfl⟩
        · exact ⟨.inr (.inl y), rfl⟩
        · exact ⟨.inr (.inr c), rfl⟩)

instance : TopologicalSpace (DoubleCylinder f g) := Topology.upperSet _
instance : Topology.IsUpperSet (DoubleCylinder f g) := ⟨rfl⟩

variable (f g)

/-- The cylinder of the first map. -/
def U : Set (DoubleCylinder f g) := {z | match z with
  | right _ => False
  | _ => True}

/-- The cylinder of the second map. -/
def V : Set (DoubleCylinder f g) := {z | match z with
  | left _ => False
  | _ => True}

theorem open_left : IsOpen (U f g) := by
  apply Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
  rintro (x | y | c) (a | b | d) h k <;>
    first | exact trivial | exact False.elim h | exact False.elim k

theorem open_right : IsOpen (V f g) := by
  apply Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
  rintro (x | y | c) (a | b | d) h k <;>
    first | exact trivial | exact False.elim h | exact False.elim k

theorem cover : U f g ∪ V f g = univ := by
  apply eq_univ_of_forall
  rintro (x | y | c) <;> first | exact Or.inl trivial | exact Or.inr trivial

/-- The overlap identifies with the source in its original order. -/
def overlap : C ≃o ↥(U f g ∩ V f g) where
  toFun c := ⟨mid c, trivial, trivial⟩
  invFun
    | ⟨left _, h⟩ => False.elim h.2
    | ⟨right _, h⟩ => False.elim h.1
    | ⟨mid c, _⟩ => c
  left_inv _ := rfl
  right_inv := by
    rintro ⟨x | y | c, h⟩
    · exact False.elim h.2
    · exact False.elim h.1
    · rfl
  map_rel_iff' := Iff.rfl

/-- Collapse the common domain along the first map. -/
def first : ComparableRetraction (U f g) X where
  r
    | ⟨left x, _⟩ => x
    | ⟨right _, h⟩ => False.elim h
    | ⟨mid c, _⟩ => f c
  i x := ⟨left x, trivial⟩
  mr := by
    rintro ⟨x | y | c, h⟩ ⟨a | b | d, k⟩ t <;>
      first | exact False.elim h | exact False.elim k | exact t.elim | exact t | exact f.monotone t
  mi _ _ h := h
  fix _ := rfl
  comparable := Or.inl (by rintro ⟨x | y | c, h⟩ <;> first | exact False.elim h | exact le_rfl)

/-- Collapse the common domain along the second map. -/
def second : ComparableRetraction (V f g) Y where
  r
    | ⟨left _, h⟩ => False.elim h
    | ⟨right y, _⟩ => y
    | ⟨mid c, _⟩ => g c
  i y := ⟨right y, trivial⟩
  mr := by
    rintro ⟨x | y | c, h⟩ ⟨a | b | d, k⟩ t <;>
      first | exact False.elim h | exact False.elim k | exact t.elim | exact t | exact g.monotone t
  mi _ _ h := h
  fix _ := rfl
  comparable := Or.inl (by rintro ⟨x | y | c, h⟩ <;> first | exact False.elim h | exact le_rfl)

assert_standard_axioms first
assert_standard_axioms second

end DoubleCylinder

end TopologyByExample.FinitePoset
