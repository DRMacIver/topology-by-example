/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay.Bands
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.ContractibleAttachmentPiOne
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps

/-!
# The fundamental group after adding the two caps

The core has the homotopy type of the base. For contractible wings, adjoining
both caps preserves the fundamental group. Paths through the poles allow
the comparison at arbitrary basepoints.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.DoubleRay

open Space

variable {W X : Type} [TopologicalSpace W] [TopologicalSpace X] (q : Link W X)

/-- Each side is joined through its poles, and each base point is joined
to both sides by points over it. -/
theorem pathConnected [Nonempty W] : PathConnectedSpace (Space q) := by
  let w := Classical.arbitrary W
  have join {x y : Space q} (h : x ⤳ y) : Joined x y :=
    (h.joinedIn (mem_univ _) (mem_univ _)).joined
  have side {b : Bool} {z : Space q} (h : z ∈ cap b) : Joined z (base (q.map w)) :=
    (join (spec_pole h false)).trans
      ((join (spec_pole (wing_mem_cap.mpr rfl) false)).symm.trans (join (wing_base b w)))
  have all (z : Space q) : Joined z (base (q.map w)) := by
    cases z with
    | base x =>
      obtain ⟨v, rfl⟩ := q.onto x
      exact (join (wing_base false v)).symm.trans (side (wing_mem_cap.mpr rfl))
    | wing _ _ => exact side (wing_mem_cap.mpr rfl)
    | pole _ _ => exact side (pole_mem_cap.mpr rfl)
  exact ⟨inferInstance, fun x y ↦ (all x).trans (all y).symm⟩

variable [ContractibleSpace W]

/-- Compare the fundamental groups of the base and the whole space
at any two basepoints. -/
def piOneEquiv (x : X) (y : Space q) :
    FundamentalGroup X x ≃* FundamentalGroup (Space q) y := by
  have := pathConnected q
  have := cap_contractible q false
  have := cap_contractible q true
  have := overlap_contractible q false
  have := overlap_contractible q true
  let e := (coreEquiv q).symm
  let E := FundamentalGroupoidFunctor.equivOfHomotopyEquiv e
  let r : FundamentalGroup X x ≃* FundamentalGroup (band q univ) (e x) :=
    E.fullyFaithfulFunctor.mulEquivEnd (FundamentalGroupoid.mk x)
  let s := ContractibleAttachmentPiOne.equivTwo (band_open isOpen_univ)
    (cap_open false) (cap_open true) (cap_disjoint q) (cover q) (e x)
  exact r.trans (s.trans (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected _ y))

/-- With contractible wings and a simply connected base, every loop contracts. -/
theorem simplyConnected [SimplyConnectedSpace X] : SimplyConnectedSpace (Space q) := by
  refine simply_connected_iff_loops_nullhomotopic.mpr ⟨pathConnected q, fun y γ ↦ ?_⟩
  let e := piOneEquiv q (Classical.arbitrary X) y
  have : Subsingleton (FundamentalGroup (Space q) y) := e.surjective.subsingleton
  have h : (FundamentalGroup.fromPath (.mk γ) : FundamentalGroup (Space q) y) = 1 :=
    Subsingleton.elim _ _
  exact Path.Homotopic.Quotient.eq.mp (congrArg CategoryTheory.End.asHom h)

/-- Failure of finite generation persists after adjoining the caps. -/
theorem not_fg_piOne (h : ¬ FinitelyGeneratedFundamentalGroupSpace X) :
    ¬ FinitelyGeneratedFundamentalGroupSpace (Space q) := by
  intro hg
  refine h ⟨fun x ↦ ?_⟩
  let e := piOneEquiv q x (base x)
  have := hg.out (base x)
  exact Group.fg_of_surjective (f := e.symm.toMonoidHom) e.symm.surjective

/-- Torsion-freeness at every basepoint persists after adjoining the caps. -/
theorem torsionFree_piOne [h : TorsionFreeFundamentalGroupSpace X] :
    TorsionFreeFundamentalGroupSpace (Space q) := by
  refine ⟨fun y g n hn hg ↦ ?_⟩
  let x := q.map (Classical.arbitrary W)
  let e := (piOneEquiv q x y).symm
  apply e.injective
  rw [map_one]
  exact h.out x _ n hn (by rw [← map_pow, hg, map_one])

end TopologyByExample.DoubleRay
