/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle070
import all TopologyByExample.Theorems.PromotedAsphericalUnionVanKampen
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps

/-!
# Homology over the pieces of an open cover

A projection that is a homotopy equivalence on an open subspace detects
homotopies of loops there. If its target is aspherical, then the inverse
image of the open subspace in a simply connected cover has zero positive
homology. Mayer–Vietoris passes vanishing to the union in degree at least
two, even for disconnected inverse images of the pieces and their overlap.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.AsphericalUnion

open Wedge Wedge.IsOpenWedge

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- An ambient map inducing a homotopy equivalence on a subspace detects its loops. -/
theorem piOneInjective_of_projection {U : Set X} (r : C(X, Y))
    (e : ContinuousMap.HomotopyEquiv U Y) (h : r.comp (incl U) = e.toFun) :
    PiOneInjective U := by
  intro x f g hfg
  have he : GenLoop.Homotopic (mapGenLoop (r.comp (incl U)) f)
      (mapGenLoop (r.comp (incl U)) g) := mapGenLoop_homotopic r hfg
  rw [h, genLoop_homotopic_iff] at he
  rw [genLoop_homotopic_iff]
  apply Path.Homotopic.Quotient.eq.mp
  let E := FundamentalGroupoidFunctor.equivOfHomotopyEquiv e
  apply E.fullyFaithfulFunctor.map_injective
    (X := FundamentalGroupoid.mk x) (Y := FundamentalGroupoid.mk x)
  exact Path.Homotopic.Quotient.eq.mpr he

/-- Contractible subspaces have trivial fundamental groups. -/
theorem piOneInjective_of_contractible {U : Set X} [ContractibleSpace U] :
    PiOneInjective U := by
  intro x f g _
  rw [genLoop_homotopic_iff]
  exact SimplyConnectedSpace.paths_homotopic _ _

/-- A Mayer–Vietoris vanishing test for the union of two open subspaces. -/
theorem homologyVanish_of_union {U V : Set Y} (hu : IsOpen U) (hv : IsOpen V) (n : ℕ)
    (hU : Subsingleton (SingularHomology ℤ U (n + 1)))
    (hV : Subsingleton (SingularHomology ℤ V (n + 1)))
    (hi : Subsingleton (SingularHomology ℤ (U ∩ V : Set Y) n)) :
    Subsingleton (SingularHomology ℤ (U ∪ V : Set Y) (n + 1)) := by
  let i : (U ∪ V : Set Y) → Y := Subtype.val
  have he : IsEmbedding i := IsEmbedding.subtypeVal
  have hr : Set.range i = U ∪ V := Subtype.range_val
  have pull (S : Set Y) (hs : S ⊆ U ∪ V) (m : ℕ)
      [Subsingleton (SingularHomology ℤ S m)] :
      Subsingleton (SingularHomology ℤ (i ⁻¹' S) m) :=
    (TopologyByExample.homotopyEquivSingularHomologyEquiv ℤ
      (he.homeomorphOfSubsetRange (by rw [hr]; exact hs)).toHomotopyEquiv m).toEquiv.subsingleton
  have := pull U subset_union_left (n + 1)
  have := pull V subset_union_right (n + 1)
  have : Subsingleton (SingularHomology ℤ (i ⁻¹' U ∩ i ⁻¹' V : Set (U ∪ V : Set Y)) n) := by
    rw [← preimage_inter]
    exact pull _ (inter_subset_left.trans subset_union_left) n
  have hcov : i ⁻¹' U ∪ i ⁻¹' V = univ := by
    rw [← preimage_union]
    exact eq_univ_of_forall fun x ↦ x.property
  have h : Function.Surjective (mayerVietorisOut ℤ (i ⁻¹' U) (i ⁻¹' V) (n + 1)) := by
    intro z
    exact (mayerVietoris_exact_right ℤ (hu.preimage he.continuous) (hv.preimage he.continuous)
      hcov n z).mp (Subsingleton.elim _ _)
  exact h.subsingleton

end TopologyByExample.AsphericalUnion
