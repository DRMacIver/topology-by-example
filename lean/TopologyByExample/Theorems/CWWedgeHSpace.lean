/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWWedgeSummands
public import TopologyByExample.Theorems.SparseTwin029
import TopologyByExample.Theorems.CWHopf
import TopologyByExample.Theorems.SparseTwin030
import TopologyByExample.Theorems.WedgeRegions

/-!
# Splitting a compact connected CW H-space at a point

Each summand inherits the multiplication up to pointed homotopy.
The Hopf obstruction leaves each summand with Euler characteristic
zero or one. Mayer–Vietoris on the two summands enlarged by contracting
neighbourhoods forces exactly one of them to be contractible if the
whole space is noncontractible.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.CWComplexes

open WedgeAt

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  [CWComplexSpace X] [CWComplexSpace Y] [CompactSpace X] [CompactSpace Y]

omit [CWComplexSpace X] [CWComplexSpace Y] [CompactSpace X] [CompactSpace Y] in
/-- Additivity of Euler characteristic when the two identified points admit
open neighbourhoods contracting relative to their centres. -/
theorem hasEuler_wedge_of_contractions [T2Space X] [T2Space Y] {m n : ℤ}
    (hX : HasEuler X m) (hY : HasEuler Y n) {x : X} {y : Y}
    {A : Set X} {B : Set Y} (hA : IsOpen A) (hB : IsOpen B)
    (hx : x ∈ A) (hy : y ∈ B) (cA : PointedContraction (⟨x, hx⟩ : A))
    (cB : PointedContraction (⟨y, hy⟩ : B)) :
    HasEuler (WedgeAt X Y x y) (m + n - 1) := by
  have hU : IsOpen (wedgeRegion x y univ B) :=
    isOpen_univ.inter (hB.preimage continuous_retractRight)
  have hV : IsOpen (wedgeRegion x y A univ) :=
    (hA.preimage continuous_retractLeft).inter isOpen_univ
  have : ContractibleSpace
      (wedgeRegion x y univ B ∩ wedgeRegion x y A univ : Set (WedgeAt X Y x y)) :=
    region_inter (x := x) (y := y) (A := A) (B := B) ▸ regionContractible hx hy cA cB
  refine HasEulerOver.union hU hV (region_cover hx hy)
    (HasEulerOver.of_equiv ?_ hX) (HasEulerOver.of_equiv ?_ hY) ?_
  · exact homotopyEquivSingularHomologyEquiv ℚ (regionHomotopyEquivLeft (x := x) hy cB)
  · exact homotopyEquivSingularHomologyEquiv ℚ
      (regionSwap.toHomotopyEquiv.trans (regionHomotopyEquivLeft (x := y) hx cA))
  · have : RationallyAcyclicSpace
        (wedgeRegion x y univ B ∩ wedgeRegion x y A univ : Set (WedgeAt X Y x y)) :=
      contractible_rationallyAcyclic
    exact HasEulerOver.of_acyclic

/-- Additivity of Euler characteristic for a one-point union of compact
CW-complexes, with arbitrary choices of the two points. -/
theorem hasEuler_wedge {m n : ℤ} (hX : HasEuler X m) (hY : HasEuler Y n) (x : X) (y : Y) :
    HasEuler (WedgeAt X Y x y) (m + n - 1) := by
  have : T2Space X := CWComplexSpace.t2
  have : T2Space Y := CWComplexSpace.t2
  obtain ⟨A, hA, hx, ⟨cA⟩⟩ := exists_pointedContraction X x
  obtain ⟨B, hB, hy, ⟨cB⟩⟩ := exists_pointedContraction Y y
  exact hasEuler_wedge_of_contractions hX hY hA hB hx hy cA cB

private theorem hSpace_cases [PreconnectedSpace X] [AdmitsHSpaceStructure X] :
    (ContractibleSpace X ∧ HasEuler X 1) ∨
    (¬RationallyAcyclicSpace X ∧ EulerCharacteristicZeroSpace X ∧ HasEuler X 0) := by
  by_cases h : RationallyAcyclicSpace X
  · exact Or.inl ⟨cw_compact_hSpace_rationallyAcyclic_contractible, HasEulerOver.of_acyclic⟩
  obtain ⟨z, hz⟩ := cw_compact_hasEuler_all X
  have he := cw_compact_connected_hSpace_not_rationallyAcyclic_eulerZero h
  have heq : z = 0 := (hz ℚ).zero_iff.mp he
  exact Or.inr ⟨h, he, heq ▸ hz ℚ⟩

/-- For a compact CW-complex of Euler characteristic zero admitting an
H-space structure, a splitting at a point into two connected CW summands
has one contractible summand. The other is itself an H-space of Euler
characteristic zero with nonzero reduced rational homology. -/
theorem hSpace_splitting [PreconnectedSpace X] [AdmitsHSpaceStructure X]
    [EulerCharacteristicZeroSpace X] {A B : Set X} [CWComplexSpace A] [CWComplexSpace B]
    (ha : IsClosed A) (hb : IsClosed B) (hc : A ∪ B = univ) {x : X}
    (hx : x ∈ A) (hy : x ∈ B) (hi : ∀ z ∈ A, z ∈ B → z = x) :
    AdmitsHSpaceStructure A ∧ AdmitsHSpaceStructure B ∧
      ((ContractibleSpace A ∧ ¬RationallyAcyclicSpace B ∧ EulerCharacteristicZeroSpace B) ∨
        (ContractibleSpace B ∧ ¬RationallyAcyclicSpace A ∧ EulerCharacteristicZeroSpace A)) := by
  have : T2Space X := CWComplexSpace.t2
  have : Nonempty X := ⟨x⟩
  have : CompactSpace A := isCompact_iff_compactSpace.mp ha.isCompact
  have : CompactSpace B := isCompact_iff_compactSpace.mp hb.isCompact
  let a : A := ⟨x, hx⟩
  let b : B := ⟨x, hy⟩
  let W := WedgeAt A B a b
  let e : W ≃ₜ X := ofClosedCover ha hb hc hx hy hi
  have : PathConnectedSpace X := cw_connected_nonempty_pathConnected
  have : PathConnectedSpace W := e.symm.pathConnectedSpace
  obtain ⟨hap, hbp⟩ := WedgeAt.pathPreconnectedSpace_iff.mp
    (inferInstance : PathPreconnectedSpace W)
  have : PathConnectedSpace A := ⟨⟨a⟩, hap.joined⟩
  have : PathConnectedSpace B := ⟨⟨b⟩, hbp.joined⟩
  obtain ⟨hA, hB⟩ := WedgeAt.cw_summands ((Homeomorph.admitsHSpaceStructure_iff e).mpr
    inferInstance)
  have hzero : EulerCharacteristicZeroSpace W :=
    (Homeomorph.eulerCharacteristicZeroSpace_iff e).mpr inferInstance
  refine ⟨hA, hB, ?_⟩
  rcases hSpace_cases (X := A) with ⟨h₁, h₂⟩ | ⟨h₁, h₂, h₃⟩ <;>
    rcases hSpace_cases (X := B) with ⟨h₄, h₅⟩ | ⟨h₄, h₅, h₆⟩
  · have := (hasEuler_wedge h₂ h₅ a b).zero_iff.mp hzero
    norm_num at this
  · exact Or.inl ⟨h₁, h₄, h₅⟩
  · exact Or.inr ⟨h₄, h₁, h₂⟩
  · have := (hasEuler_wedge h₃ h₆ a b).zero_iff.mp hzero
    norm_num at this

end TopologyByExample.CWComplexes
