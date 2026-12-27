/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PresentationWeights.Link
public import TopologyByExample.Theorems.PresentationModel.Fundamental

/-!
# Consequences of the weight test

The weight criterion gives a torsion-free group and an aspherical
presentation model. It also excludes asphericity for other finite
models of the same group with nonzero higher integral homology. The
four-generator example has four cut crossings in each word.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.PresentationHomology.Identities

open FiniteT0 GroupCert CategoryTheory.Limits

namespace Valid

variable {I J G : Type} [Group G] {W : J → List (I × Bool)}
  {w : Flag W → ℚ} (h : Valid W w) {a : I → G} {r : J → FreeGroup I}
  (p : Presents a r) (hw : ∀ j, r j = FreeGroup.mk (W j))

include h p hw

theorem torsionFree : TorsionFree G := fun _ n hn hg ↦
  p.eq_one_of_isOfFinOrder (h.injective p hw)
    (isOfFinOrder_iff_pow_eq_one.mpr ⟨n, Nat.pos_of_ne_zero hn, hg⟩)

theorem subsingleton [Finite G] : Subsingleton G :=
  ⟨fun x y ↦ (p.eq_one_of_isOfFinOrder (h.injective p hw) (isOfFinOrder_of_finite x)).trans
    (p.eq_one_of_isOfFinOrder (h.injective p hw) (isOfFinOrder_of_finite y)).symm⟩

variable {X : Type} [TopologicalSpace X] [Finite X] [T0Space X] [PathConnectedSpace X]
  {x : X} (e : FundamentalGroup X x ≃* G)

include e in
theorem higher_obstruction (n : ℕ) (hn : ¬ IsZero (SingularHomology ℤ X (n + 3))) :
    ¬ AsphericalSpace X :=
  not_aspherical_of_higher e p ℤ (h.injective p hw) n hn

variable [Finite I] [Finite J]

include e in
theorem aspherical_iff [PartialOrder X] [Topology.IsUpperSet X] (hh : HeightTwo X) :
    AsphericalSpace X ↔ eulerNumber X = 1 - (Nat.card I : ℤ) + Nat.card J :=
  p.aspherical_iff_euler e (h.injective p hw) hh

theorem aspherical_model :
    AsphericalSpace (PresentationModel.Diagram.mk W h.nonempty_faces).Point :=
  PresentationModel.Diagram.aspherical _ p hw (h.injective p hw)

end Valid

open Peaks Examples

namespace Tests

/-- The standard torus word. -/
def torus : Pres := ⟨2, [[0, 2, 1, 3]]⟩

/-- The standard product of two commutators. -/
def genusTwo : Pres := ⟨4, [[0, 2, 1, 3, 4, 6, 5, 7]]⟩

/-- The standard product of three commutators. -/
def genusThree : Pres := ⟨6, [[0, 2, 1, 3, 4, 6, 5, 7, 8, 10, 9, 11]]⟩

/-- Klein bottle word. -/
def klein : Pres := ⟨2, [[0, 2, 1, 2]]⟩

/-- The four-relator comparison example. Letters are numbered from
zero, with the even number in each pair denoting the positive letter. -/
def comparison : Pres :=
  ⟨4, [[4, 2, 5, 3, 4], [5, 0, 0, 4, 1], [2, 6, 6, 3, 7, 7, 2], [6, 6, 0, 7, 7, 1, 6, 6]]⟩

/-- Alternate colours on the generating alphabet. -/
def alternating {n : ℕ} (i : Fin n) : Bool := decide (i.val % 2 = 1)

theorem torus_valid : Coloring (words torus) alternating := by
  unfold Coloring
  decide +kernel

theorem genusTwo_valid : Coloring (words genusTwo) alternating := by
  unfold Coloring
  decide +kernel

theorem genusThree_valid : Coloring (words genusThree) alternating := by
  unfold Coloring
  decide +kernel

theorem klein_valid : Coloring (words klein) alternating := by
  unfold Coloring
  decide +kernel

theorem comparison_valid : Coloring (words comparison) (fun i ↦ decide (2 ≤ i.val)) := by
  unfold Coloring
  decide +kernel

theorem comparison_injective : Injective (boundary ℤ (gen comparison) (rel comparison)) :=
  comparison_valid.injective (presents _) (fun _ ↦ mk_decode _ _)

theorem comparison_torsionFree : TorsionFree comparison.Group :=
  comparison_valid.valid.torsionFree (presents _) (fun _ ↦ mk_decode _ _)

theorem comparison_model :
    AsphericalSpace (PresentationModel.recipe comparison (by decide +kernel)).Point :=
  PresentationModel.recipe.aspherical _ _ comparison_injective

theorem comparison_obstruction {X : Type} [TopologicalSpace X] [Finite X]
    [T0Space X] [PathConnectedSpace X] {x : X} (e : FundamentalGroup X x ≃* comparison.Group)
    (n : ℕ) (hn : ¬ IsZero (SingularHomology ℤ X (n + 3))) : ¬ AsphericalSpace X :=
  not_aspherical_of_higher e (presents comparison) ℤ comparison_injective n hn

end Tests

end TopologyByExample.PresentationHomology.Identities
