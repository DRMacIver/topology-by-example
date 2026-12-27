/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallCancellation.Test
public import TopologyByExample.Theorems.PresentationWeights.Examples

/-!
# Surface presentations and two commuting pairs

The orientable surface words of genera two and three satisfy the
strict sixth bound. The torus, Klein bottle and two squares sharing a
generator admit the four-by-four test. The index condition also rejects
proper powers and relators repeated up to cyclic permutation and inversion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.PresentationHomology.Identities

open FiniteT0 GroupCert CategoryTheory.Limits

namespace Cancellation.Test

variable {I J G : Type} [Group G] {W : J → List (I × Bool)}
  {p q : ℕ} (h : Test W p q) {a : I → G} {r : J → FreeGroup I}
  (e : Presents a r) (hw : ∀ j, r j = FreeGroup.mk (W j))

include h e hw

theorem torsionFree : TorsionFree G := fun _ n hn hg ↦
  e.eq_one_of_isOfFinOrder (h.injective e hw)
    (isOfFinOrder_iff_pow_eq_one.mpr ⟨n, Nat.pos_of_ne_zero hn, hg⟩)

theorem subsingleton [Finite G] : Subsingleton G :=
  ⟨fun x y ↦ (e.eq_one_of_isOfFinOrder (h.injective e hw) (isOfFinOrder_of_finite x)).trans
    (e.eq_one_of_isOfFinOrder (h.injective e hw) (isOfFinOrder_of_finite y)).symm⟩

variable {X : Type} [TopologicalSpace X] [Finite X] [T0Space X] [PathConnectedSpace X]
  {x : X} (g : FundamentalGroup X x ≃* G)

include g in
theorem higher_obstruction (n : ℕ) (hn : ¬ IsZero (SingularHomology ℤ X (n + 3))) :
    ¬ AsphericalSpace X :=
  not_aspherical_of_higher g e ℤ (h.injective e hw) n hn

variable [Finite I] [Finite J]

include g in
theorem aspherical_iff [PartialOrder X] [Topology.IsUpperSet X] (hh : HeightTwo X) :
    AsphericalSpace X ↔ eulerNumber X = 1 - (Nat.card I : ℤ) + Nat.card J :=
  e.aspherical_iff_euler g (h.injective e hw) hh

theorem aspherical_model :
    AsphericalSpace (PresentationModel.Diagram.mk W h.cyclic.1).Point :=
  PresentationModel.Diagram.aspherical _ e hw (h.injective e hw)

end Cancellation.Test

namespace Tests

open Peaks Examples Cancellation

/-- One generator commutes with both of the others. -/
def pair : Pres := ⟨3, [[0, 2, 1, 3], [0, 4, 1, 5]]⟩

theorem torus_small : Test (words torus) 4 4 :=
  c_four (by decide +kernel) (UniquePairs.count (by decide +kernel) (by decide +kernel))
    (Alternates.four (f := alternating) (by unfold Alternates; decide +kernel))

theorem torus_short : ¬ T (words torus) 6 := by
  intro h
  exact h 4 (by decide) (by decide) (fun i ↦ (⟨⟨0, by decide⟩, i⟩, true))
    (by decide +kernel)

theorem klein_small : Test (words klein) 4 4 :=
  c_four (by decide +kernel) (UniquePairs.count (by decide +kernel) (by decide +kernel))
    (Alternates.four (f := alternating) (by unfold Alternates; decide +kernel))

theorem pair_small : Test (words pair) 4 4 :=
  c_four (by decide +kernel) (UniquePairs.count (by decide +kernel) (by decide +kernel))
    (Alternates.four (f := fun i ↦ decide (i.val = 0)) (by unfold Alternates; decide +kernel))

theorem pair_injective : Injective (boundary ℤ (gen pair) (rel pair)) :=
  pair_small.injective (presents _) (fun _ ↦ mk_decode _ _)

theorem pair_model : AsphericalSpace (PresentationModel.recipe pair (by decide +kernel)).Point :=
  PresentationModel.recipe.aspherical _ _ pair_injective

theorem genusTwo_ratio : Ratio (words genusTwo) 6 :=
  UniquePairs.ratio (by decide +kernel) (by decide +kernel)

theorem genusThree_ratio : Ratio (words genusThree) 6 :=
  UniquePairs.ratio (by decide +kernel) (by decide +kernel)

theorem genusTwo_small : Test (words genusTwo) 6 3 :=
  sixth (by decide +kernel) genusTwo_ratio

theorem genusThree_small : Test (words genusThree) 6 3 :=
  sixth (by decide +kernel) genusThree_ratio

theorem genusTwo_best : C (words genusTwo) 8 ∧ ¬ C (words genusTwo) 9 := by
  refine ⟨UniquePairs.count (by decide +kernel) (by decide +kernel), fun h ↦ ?_⟩
  have hr : Repeats (words genusTwo) := by unfold Repeats; decide +kernel
  exact (show ¬ 9 ≤ 8 by decide) (hr.bound h (⟨⟨0, by decide⟩, ⟨0, by decide⟩⟩,
    true))

theorem projective_rejected : ¬ C (words ⟨1, [[0, 0]]⟩) 2 := by decide +kernel

theorem symmetric_rejected : ¬ C (words ⟨2, [[0, 0], [2, 2], [0, 2, 0, 2, 0, 2]]⟩) 2 := by
  decide +kernel

theorem repeated_rejected : ¬ C (words ⟨2, [[0, 2, 1, 3], [2, 0, 3, 1]]⟩) 2 := by
  decide +kernel

end Tests

end TopologyByExample.PresentationHomology.Identities
