/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
public import TopologyByExample.Wip.FiniteT0FullHigmanAsphericalPieces

/-!
# Products with the Higman attaching circle

The two minimal points have principal open sets meeting in two incomparable maxima.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.FinitePoset.HigmanAspherical

private def a : circle6Code.Space := ⟨0, by decide⟩
private def b : circle6Code.Space := ⟨1, by decide⟩

private def overlap : (Ici a ∩ Ici b : Set circle6Code.Space) ≃ₜ Bool where
  toFun x := decide (x.val.val = 5)
  invFun t := if t then ⟨⟨5, by decide⟩, by decide⟩ else ⟨⟨4, by decide⟩, by decide⟩
  left_inv := by
    intro x
    apply Subtype.ext
    apply Code.Space.ext
    have hx : x.val.val = 4 ∨ x.val.val = 5 :=
      (show ∀ i : circle6Code.Space, a ≤ i → b ≤ i → i.val = 4 ∨ i.val = 5 by
        decide +kernel) x.val x.property.1 x.property.2
    rcases hx with h | h <;> simp [h]
  right_inv := by intro t; cases t <;> rfl
  continuous_toFun := by
    refine continuous_def.mpr fun s _ ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr ?_
    intro x y hxy hx
    have he : x = y := Subtype.ext <| Code.Space.ext <|
      (show ∀ i j : circle6Code.Space, a ≤ i → b ≤ i → i ≤ j → i.val = j.val by
        decide +kernel) x.val y.val x.property.1 x.property.2 hxy
    exact he ▸ hx
  continuous_invFun := continuous_of_discreteTopology

private theorem sixCover : Ici a ∪ Ici b = univ :=
  eq_univ_of_forall (show ∀ i : circle6Code.Space, a ≤ i ∨ b ≤ i by decide +kernel)

private theorem arcOpen (x : circle6Code.Space) : IsOpen (Ici x) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

private instance : ContractibleSpace (Ici a) := contractibleSpace_Ici a
private instance : ContractibleSpace (Ici b) := contractibleSpace_Ici b

/-- First homology of the attaching circle. -/
noncomputable def sixH1 (R : Type) [CommRing R] :
    SingularHomology R circle6Code.Space 1 ≃ₗ[R] R :=
  mayerVietorisH1OfBoolInter R (arcOpen a) (arcOpen b) sixCover overlap.toHomotopyEquiv

theorem sixHigher (R : Type) [CommRing R] (n : ℕ) (hn : 1 ≤ n) :
    Subsingleton (SingularHomology R circle6Code.Space (n + 1)) := by
  have : Subsingleton (SingularHomology R Bool n) :=
    totallyDisconnected_singularHomology_subsingleton R hn
  exact ((mayerVietorisIsoOfContractibleCover R (arcOpen a) (arcOpen b) sixCover hn).trans
    (homotopyEquivSingularHomologyEquiv R overlap.toHomotopyEquiv n)).toEquiv.subsingleton

/-- Homology splitting with the actual six-point attaching space as the first factor. -/
noncomputable def sixProdEquiv (R : Type) [CommRing R] (Y : Type) [TopologicalSpace Y]
    (n : ℕ) : SingularHomology R (circle6Code.Space × Y) (n + 1) ≃ₗ[R]
      SingularHomology R Y (n + 1) × SingularHomology R Y n :=
  circleModelProdSuccEquiv R (arcOpen a) (arcOpen b) sixCover overlap.toHomotopyEquiv Y n

assert_standard_axioms sixProdEquiv
assert_standard_axioms sixH1
assert_standard_axioms sixHigher

end TopologyByExample.FinitePoset.HigmanAspherical
