/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SpokedCircleRadial
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.CWComplexProperties
import Mathlib.Topology.Covering.FundamentalGroupCircle
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.SparseTwin013

/-!
# The homotopy groups of the spoked circle

The inclusion of its core is a weak homotopy equivalence. Arbitrary
products of intervals are locally connected, so the radial contraction
after precomposition with a based cube works in every degree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function
open scoped unitInterval

namespace TopologyByExample.SpokedCircle

/-- The core inclusion induces a bijection on every generalized homotopy
group, including path components when the indexing type is empty. -/
theorem bijective_homotopyGroupMap_core (N : Type*) (z : A) :
    Bijective (homotopyGroupMap (N := N) core z) := by
  constructor
  · intro a b
    refine Quotient.inductionOn₂ a b fun p q h ↦ ?_
    exact congrArg (homotopyGroupMap (N := N) project (core z)) h
  intro a
  refine Quotient.inductionOn a fun p ↦ ?_
  let q : GenLoop N A z := genLoopMap project (core z) p
  have : LocallyConnectedSpace I := locallyConnectedSpace_of_orderTopology
  have hh : GenLoop.Homotopic p (genLoopMap core z q) := by
    apply homotopicRel_core p.val
    intro t ht
    exact ⟨z, (p.property t ht).symm⟩
  exact ⟨⟦q⟧, (Quotient.sound hh).symm⟩

/-- The group isomorphism in every positive degree induced by inclusion
of the core circle. -/
def homotopyGroupEquiv (N : Type*) [DecidableEq N] [Nonempty N] (z : A) :
    HomotopyGroup N A z ≃* HomotopyGroup N Space (core z) :=
  MulEquiv.ofBijective (homotopyGroupMapHom core z) (bijective_homotopyGroupMap_core N z)

/-- Every fundamental group of the spoked circle is infinite cyclic. -/
theorem fundamentalGroup (x : Space) : Nonempty (FundamentalGroup Space x ≃* Multiplicative ℤ) := by
  let _ := pathConnected_space
  obtain ⟨e⟩ := nonempty_homotopyGroup_mulEquiv_of_pathConnectedSpace x (core 0) 0
  exact ⟨HomotopyGroup.pi1MulEquivFundamentalGroup.symm.trans <| e.trans <|
    (homotopyGroupEquiv (Fin 1) 0).symm.trans <|
    HomotopyGroup.pi1MulEquivFundamentalGroup.trans (AddCircle.windingNumberIso (0 : A))⟩

/-- The higher homotopy groups vanish at all basepoints. -/
theorem aspherical : AsphericalSpace Space := by
  let _ := pathConnected_space
  have : AsphericalSpace ℝ := CWComplexes.contractible_aspherical
  have ha : AsphericalSpace A := CWComplexes.isCoveringMap_aspherical_of_aspherical
    (AddCircle.isCoveringMap_coe (1 : ℝ)) QuotientAddGroup.mk_surjective
  refine ⟨fun x n hn ↦ ?_⟩
  obtain ⟨e⟩ := nonempty_homotopyGroup_equiv_of_joined (N := Fin n)
    (PathConnectedSpace.joined x (core 0))
  have := ha.out 0 n hn
  let j := Equiv.ofBijective _ (bijective_homotopyGroupMap_core (Fin n) 0)
  exact (e.trans j.symm).subsingleton

end TopologyByExample.SpokedCircle
