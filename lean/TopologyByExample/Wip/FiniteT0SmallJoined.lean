/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0SmallAspherical
public import TopologyByExample.Wip.FiniteT0SmallOrders.Joined154
import TopologyByExample.Wip.FiniteT0FullAsphericalTorsionFinite
import TopologyByExample.Wip.FiniteT0FullAsphericalTorsionTorus
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The labelled order of the double mapping cylinder

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.SmallOrders

open DoubleCylinder HomologyCert.Joined154 CWComplexes McCord.Realization

/-- The two component intervals are followed by the four points of the seam. -/
def label : Joined → code.Space
  | left x => ⟨x.val, (show ∀ t : sphere.Space, t.val < code.n by decide +kernel) x⟩
  | right y => ⟨80 + y.val, (show ∀ t : bundle.Space, 80 + t.val < code.n by decide +kernel) y⟩
  | mid a => ⟨150 + a.val, (show ∀ t : Pi1Cert.Examples.circle4Code.Space,
      150 + t.val < code.n by decide +kernel) a⟩

theorem label_le (x y : Joined) : label x ≤ label y ↔ x ≤ y := by
  cases x <;> cases y <;> change _ ↔ DoubleCylinder.rel _ _ <;>
    simp only [DoubleCylinder.rel] <;> rename_i a b <;> revert a b <;> decide +kernel

/-- The labelled order has exactly the comparisons of the double cylinder. -/
noncomputable def joinedIso : Joined ≃o code.Space where
  toEquiv := Equiv.ofBijective label <| (Nat.bijective_iff_injective_and_card label).mpr <| by
    refine ⟨fun x y e ↦ le_antisymm ((label_le x y).mp e.le) ((label_le y x).mp e.ge), ?_⟩
    rw [joined_size, Code.natCard_space]
    decide +kernel
  map_rel_iff' := label_le _ _

theorem joined_homotopy :
    (⟨false, true, false, false, true, false, false, false, true⟩ :
      HomotopyValues).Agrees code.Space := by
  have e := (homeomorphOfOrderIso joinedIso).toHomotopyEquiv
  have := Pi1Cert.Examples.circle4_pathConnectedSpace
  have := DoubleCylinder.connected sphereCircle bundleCircle
  have := pathConnectedSpace_of_homotopyEquiv e.symm
  have asp : AsphericalSpace code.Space :=
    (asphericalSpace_iff_of_homotopyEquiv e).mp Seifert.joined_aspherical
  have na : ¬ AbelianFundamentalGroupSpace code.Space := fun _ ↦
    Bool.false_ne_true (agrees.torsionFreeHomology.mp
      FiniteT0.torsionFreeHomologySpace_of_aspherical_abelian)
  have ns : ¬ SimplyConnectedSpace code.Space := fun _ ↦ na ⟨fun _ _ _ ↦ Subsingleton.elim _ _⟩
  have nf : ¬ FiniteFundamentalGroupSpace code.Space := fun _ ↦
    ns simplyConnectedSpace_of_aspherical_of_finiteFundamentalGroup
  exact ⟨iff_of_false ns Bool.false_ne_true, iff_of_true asp rfl,
    iff_of_false na Bool.false_ne_true, iff_of_false nf Bool.false_ne_true,
    iff_of_true torsionFreeFundamentalGroupSpace_of_aspherical rfl,
    agrees.acyclic, agrees.rationallyAcyclic, agrees.torsionFreeHomology,
    agrees.trivialFirstHomology⟩

assert_standard_axioms joined_homotopy

end TopologyByExample.FinitePoset.SmallOrders
