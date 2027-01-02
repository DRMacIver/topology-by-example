/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointHomology
public import TopologyByExample.Theorems.PartialLiftInvariance
import TopologyByExample.Theorems.CyclicCoverHomology
import TopologyByExample.Theorems.HSpacePathRefinement
import TopologyByExample.Theorems.LeafBundle021
import TopologyByExample.Theorems.PartialLiftHomology
import TopologyByExample.Theorems.LocallyFreeFundamentalGroups
import TopologyByExample.Theorems.SingularHomologyHurewicz
import TopologyByExample.Theorems.SymmetricOrderTwoLifts
import Mathlib.Algebra.Group.Equiv.Opposite

/-!
# Asphericity of H-spaces with partial lifts

For a path connected H-space with local homotopy of parallel paths and
partial lifts, vanishing of higher integral homology implies asphericity.
Pass to the locally path connected refinement, then its universal cover.
The deck group is locally cyclic, and translations are homotopic to the
identity. The cover is consequently acyclic and simply connected.

This applies to H-spaces of dimension at most one with compact point
closures, semilocal contractibility, finitely generated fundamental group
and nonzero first homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

open CWComplexes LocalOrderCover

universe u

variable {X : Type u} [TopologicalSpace X] [PathPreconnectedSpace X]
  [hX : AdmitsHSpaceStructure X]

private theorem layer_aspherical (hl : LiftedGroups X) (hs : SemilocallySimple X)
    (hv : ∀ n : ℕ, Subsingleton (SingularHomology ℤ X (n + 2))) (x : X) :
    AsphericalSpace (Layer x) := by
  have : Nonempty X := ⟨x⟩
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  have ha := pathPreconnected_admitsHSpaceStructure_abelianFundamentalGroup (X := X)
  obtain ⟨h⟩ := hX.out
  let : HSpace X := h
  let : HSpace (Layer x) := layerHSpace x
  let y := root x
  let G := (FundamentalGroup (Layer x) y)ᵐᵒᵖ
  let e : G ≃* FundamentalGroup X x :=
    (MulEquiv.inv' _).symm.trans (MulEquiv.ofBijective _ (fundamental x))
  have ht (a : G) (h : IsOfFinOrder a) : a = 1 := by
    obtain ⟨n, hn, he⟩ := isOfFinOrder_iff_pow_eq_one.mp h
    apply e.injective
    rw [map_one]
    exact hl.torsionFree_fundamental.out x (e a) n hn.ne' (by rw [← map_pow, he, map_one])
  have hc (H : Subgroup G) (hf : H.FG) : IsCyclic H := by
    have : Group.FG H := (Group.fg_iff_subgroup_fg H).mpr hf
    have : IsMulCommutative H := isMulCommutative_iff.mpr fun a b ↦
      Subtype.ext (e.injective (by rw [Subgroup.coe_mul, Subgroup.coe_mul,
        map_mul, map_mul, ha.out x]))
    exact ((hl x).of_mulEquiv e).locallyCyclic_of_comm H
  have hq := PathCover.quotientCover (x := y) (layer_paths hs x)
  have := PathCover.simplyConnected hq.isCoveringMap
  obtain ⟨a, ha⟩ := hq.surjective HSpace.e
  have ac : AcyclicSpace (PathCover y) := by
    refine ⟨inferInstance, ?_⟩
    rintro (_ | _ | n) hn
    · exact (Nat.not_succ_le_zero _ hn).elim
    · exact (simplyConnected_trivialFirstHomology (X := PathCover y)).out
    · exact CyclicChains.vanish_on_cover hq ht hc
        (fun g ↦ hSpace_deck_homotopic hq.isCoveringMap a ha _ (fun _ ↦ hq.map_smul g))
        (layer_homology x (hv n))
  have asp : AsphericalSpace (PathCover y) := asphericalSpace_of_acyclic_simplyConnected
  refine ⟨fun z n hn ↦ ?_⟩
  obtain ⟨b, rfl⟩ := hq.surjective z
  have := asp.out b n hn
  exact (coveringHomotopyGroupEquiv hq.isCoveringMap b hn).symm.subsingleton

/-- For a path connected H-space with local homotopy of parallel paths and partial
lifts, higher integral homology detects asphericity. -/
theorem LiftedGroups.hSpace_aspherical_iff (hl : LiftedGroups X) (hs : SemilocallySimple X) :
    AsphericalSpace X ↔ ∀ n : ℕ, Subsingleton (SingularHomology ℤ X (n + 2)) :=
  ⟨fun _ ↦ hl.higher, fun hv ↦ OrderedContraction.of_layers (layer_aspherical hl hs hv)⟩

/-- Nonzero first homology occupies the only positive degree available over every
field, and the universal cover of the path refinement is acyclic. -/
theorem CompactPointClosures.aspherical_hSpace [DimAtMostOneSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] (hc : CompactPointClosures X)
    (hs : LocalHomotopy.SemiContractible X) (hn : ¬TrivialFirstHomologySpace X) :
    AsphericalSpace X := by
  have hp := LiftedGroups.contract hs
  have hl := LiftedGroups.of_point_closures hc hp
  exact (hl.hSpace_aspherical_iff hp).mpr (hc.higher_hSpace hs hn)

end TopologyByExample
