/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01

/-!
# Finite double mapping cylinders

Put a copy of the common domain above both target posets, comparing
points across each map. This makes both cylinders open and their
intersection a copy of the domain. Each side retracts onto its target
by a pointwise decreasing map. Mayer–Vietoris therefore computes the
Euler characteristic by inclusion-exclusion.

The construction and proofs are adapted from `FiniteT0FastDoubleCylinder`
and `FiniteT0FastCylinderGlue`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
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

/-- The first cylinder is an upper set. -/
theorem open_left : IsOpen (U f g) := by
  apply Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
  rintro (x | y | c) (a | b | d) h k <;>
    first | exact trivial | exact False.elim h | exact False.elim k

/-- The second cylinder is an upper set. -/
theorem open_right : IsOpen (V f g) := by
  apply Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
  rintro (x | y | c) (a | b | d) h k <;>
    first | exact trivial | exact False.elim h | exact False.elim k

/-- Every point belongs to at least one cylinder. -/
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

end DoubleCylinder

end TopologyByExample.FinitePoset

namespace TopologyByExample.FinitePoset.DoubleCylinder

open CWComplexes

variable {A X Y : Type} [PartialOrder A] [PartialOrder X] [PartialOrder Y]
    [TopologicalSpace A] [Topology.IsUpperSet A]
    [TopologicalSpace X] [Topology.IsUpperSet X] [TopologicalSpace Y] [Topology.IsUpperSet Y]

/-- The continuous map of upper topologies determined by an order map. -/
def continuousMap (f : A →o X) : C(A, X) :=
  ⟨f, Topology.IsUpperSet.monotone_iff_continuous.mp f.monotone⟩

variable (f : A →o X) (g : A →o Y)

omit [TopologicalSpace A] [Topology.IsUpperSet A] in
/-- A nonempty source joins two path-connected targets. -/
theorem connected [PathConnectedSpace X] [PathConnectedSpace Y] [Nonempty A] :
    PathConnectedSpace (DoubleCylinder f g) := by
  have hu := pathConnectedSpace_of_homotopyEquiv (first f g).equiv
  have hv := pathConnectedSpace_of_homotopyEquiv (second f g).equiv
  apply pathConnectedSpace_iff_univ.mpr
  rw [← cover f g]
  exact (isPathConnected_iff_pathConnectedSpace.mpr hu).union
    (isPathConnected_iff_pathConnectedSpace.mpr hv) ⟨mid (Classical.arbitrary A), trivial, trivial⟩

open FiniteT0

private theorem sum_equiv {S T : Type} [TopologicalSpace S] [TopologicalSpace T]
    [Finite T] [T0Space T] (e : ContinuousMap.HomotopyEquiv S T)
    {n : ℕ} (hn : Nat.card T ≤ n) : ratEulerSum S n = eulerNumber T := by
  rw [← ratEulerSum_eq_eulerNumber hn]
  exact Finset.sum_congr rfl fun m _ ↦ congrArg (fun k : ℕ ↦ (-1 : ℤ) ^ m * k)
    (homotopyEquivSingularHomologyEquiv ℚ e m).finrank_eq

/-- The two targets contribute additively, with the domain subtracted once. -/
theorem euler [Finite A] [Finite X] [Finite Y] :
    eulerNumber (DoubleCylinder f g) = eulerNumber X + eulerNumber Y - eulerNumber A := by
  have := t0Space_of_isUpperSet (α := X)
  have := t0Space_of_isUpperSet (α := Y)
  have := t0Space_of_isUpperSet (α := A)
  have := t0Space_of_isUpperSet (α := DoubleCylinder f g)
  let n := Nat.card (DoubleCylinder f g) + Nat.card A + Nat.card X + Nat.card Y
  have hn : Nat.card (DoubleCylinder f g) ≤ n := by unfold n; omega
  have mv := ratEulerSum_mayerVietoris (open_left f g) (open_right f g) (cover f g)
    (hfX := fun i ↦ moduleFinite_ratHomology i) (hfU := fun i ↦ moduleFinite_ratHomology i)
    (hfV := fun i ↦ moduleFinite_ratHomology i) (hfI := fun i ↦ moduleFinite_ratHomology i)
    n (singularHomology_subsingleton_of_card_le ℚ n hn)
  let e := homeomorphOfOrderIso (overlap f g)
  rw [← ratEulerSum_eq_eulerNumber hn, mv,
    sum_equiv (first f g).equiv (show Nat.card X ≤ n by unfold n; omega),
    sum_equiv (second f g).equiv (show Nat.card Y ≤ n by unfold n; omega),
    sum_equiv e.symm.toHomotopyEquiv (show Nat.card A ≤ n by unfold n; omega)]

end TopologyByExample.FinitePoset.DoubleCylinder
