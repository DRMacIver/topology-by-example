/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JoinedGolombExamples
public import TopologyByExample.Theorems.CWComplexProperties
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.HighLeverageImplications
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.PathComponentTorsion
public import TopologyByExample.Theorems.FiniteComponentHomology
import TopologyByExample.Theorems.HawaiianEarringGroups
import TopologyByExample.Theorems.HomotopyMoreCross
import TopologyByExample.Spaces.CWManifoldLandmarks

/-!
# Path components of the joined Golomb spaces

The projection onto the positive integers is constant on each path.
The two path-connected summands of interest on the first layer
therefore give entire path components of the joined space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.JoinedGolomb

open ArithProgSpace GolombSpace

private theorem layer_component {A : Type} [TopologicalSpace A] [PathConnectedSpace A]
    {e : A → Labels} (ho : IsOpenEmbedding e) (hc : IsClosedEmbedding e) (x : A) :
    Nonempty (A ≃ₜ pathComponent (layer one (e x))) := by
  let f := layer one (Y := Labels)
  let C := pathComponent (f (e x))
  have hs : C ⊆ range f := by
    intro z hz
    have he : one = z.num := ((mem_pathComponent_iff.mp hz).map continuous_num).eq_of_countable
    exact ⟨z.label, by rw [show f = layer one from rfl, layer, he, sheet_num]⟩
  have hp : IsPathConnected (f ⁻¹' C) := by
    rw [closedEmbedding_labels.isEmbedding.isInducing.isPathConnected_iff,
      image_preimage_eq_of_subset hs]
    exact isPathConnected_pathComponent
  have hcl : IsClopen (range e) := ⟨hc.isClosedMap.isClosed_range, ho.isOpenMap.isOpen_range⟩
  have ht : f ⁻¹' C ⊆ range e :=
    (hp.isConnected.isPreconnected.subset_connectedComponent
      (show e x ∈ f ⁻¹' C from mem_pathComponent_self _)).trans
        (hcl.connectedComponent_subset (mem_range_self _))
  have he : range (f ∘ e) = C := by
    refine Subset.antisymm ?_ ?_
    · rintro _ ⟨y, rfl⟩
      exact (PathConnectedSpace.joined x y).map
        (closedEmbedding_labels.continuous.comp ho.continuous)
    intro z hz
    obtain ⟨y, rfl⟩ := hs hz
    obtain ⟨a, rfl⟩ := ht hz
    exact mem_range_self a
  exact ⟨(closedEmbedding_labels.isEmbedding.comp ho.isEmbedding).toHomeomorph.trans
    (Homeomorph.setCongr he)⟩

/-- The layer over one contains a path component homeomorphic to the Hawaiian earring. -/
theorem earring_component : ∃ x : Example, Nonempty (HawaiianEarring ≃ₜ pathComponent x) := by
  let x := HawaiianEarring.origin
  let e : HawaiianEarring → Labels := Sum.inr ∘ Sum.inl
  have := HawaiianEarring.pathPreconnectedSpace
  exact ⟨layer one (e x), layer_component (e := e) (IsOpenEmbedding.inr.comp IsOpenEmbedding.inl)
    (IsClosedEmbedding.inr.comp IsClosedEmbedding.inl) x⟩

/-- The real projective plane also occurs as a path component. -/
theorem plane_component : ∃ x : Example, Nonempty (RealProjectivePlane ≃ₜ pathComponent x) := by
  obtain ⟨x⟩ := RealProjectivePlane.nonempty
  let e : RealProjectivePlane → Labels := Sum.inr ∘ Sum.inr
  have := RealProjectivePlane.pathPreconnectedSpace
  have : Nonempty RealProjectivePlane := ⟨x⟩
  have : PathConnectedSpace RealProjectivePlane := PathPreconnectedSpace.pathConnectedSpace
  exact ⟨layer one (e x), layer_component (e := e) (IsOpenEmbedding.inr.comp IsOpenEmbedding.inr)
    (IsClosedEmbedding.inr.comp IsClosedEmbedding.inr) x⟩

/-- The earring component has noncommuting loops. -/
theorem not_abelianFundamentalGroupSpace : ¬ AbelianFundamentalGroupSpace Example := by
  intro h
  obtain ⟨x, ⟨e⟩⟩ := earring_component
  exact HawaiianEarring.not_abelianFundamentalGroupSpace
    ((Homeomorph.abelianFundamentalGroupSpace_iff e).mpr
      (abelianFundamentalGroupSpace_pathComponent x))

/-- The earring component has a fundamental group that is not finitely generated. -/
theorem not_finitelyGeneratedFundamentalGroupSpace :
    ¬ FinitelyGeneratedFundamentalGroupSpace Example := by
  intro h
  obtain ⟨x, ⟨e⟩⟩ := earring_component
  exact HawaiianEarring.not_finitelyGeneratedFundamentalGroupSpace
    ((Homeomorph.finitelyGeneratedFundamentalGroupSpace_iff e).mpr
      (fgFundamentalGroupSpace_pathComponent x))

/-- The projective plane component gives torsion in a fundamental group. -/
theorem not_torsionFreeFundamentalGroupSpace : ¬ TorsionFreeFundamentalGroupSpace Example := by
  intro h
  obtain ⟨x, ⟨e⟩⟩ := plane_component
  exact CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup
    ((Homeomorph.torsionFreeFundamentalGroupSpace_iff e).mpr
      (torsionFreeFundamentalGroupSpace_pathComponent x))

/-- The projective plane component obstructs asphericity. -/
theorem not_asphericalSpace : ¬ AsphericalSpace Example := by
  intro h
  obtain ⟨x, ⟨e⟩⟩ := plane_component
  exact CWManifolds.realProjectivePlane_not_aspherical
    ((Homeomorph.asphericalSpace_iff e).mpr (asphericalSpace_pathComponent x))

private theorem semiSimple_component {X : Type*} [TopologicalSpace X]
    (h : LocalHomotopy.SemiSimple X) (x : X) :
    LocalHomotopy.SemiSimple (pathComponent x) := by
  intro y
  obtain ⟨U, hu, hs⟩ := h y.val
  refine ⟨_, continuous_subtypeVal.continuousAt.preimage_mem_nhds hu, fun p hp ↦ ?_⟩
  obtain ⟨H⟩ := hs (p.map continuous_subtypeVal) hp
  have hm (u : I × I) : H u ∈ pathComponent x := by
    let γ := H.eval u.1
    have hj : Joined (γ 0) (γ u.2) := ⟨γ.subpath 0 u.2⟩
    rw [γ.source] at hj
    exact hj.mem_pathComponent y.property
  exact ⟨{
    toFun := fun u ↦ ⟨H u, hm u⟩
    continuous_toFun := H.continuous.subtype_mk _
    map_zero_left := fun t ↦ Subtype.ext (H.apply_zero t)
    map_one_left := fun t ↦ Subtype.ext (H.apply_one t)
    prop' := fun s t ht ↦ Subtype.ext (H.prop' s t ht)
  }⟩

/-- A based homotopy cannot leave the earring component. -/
theorem not_semiSimple : ¬ LocalHomotopy.SemiSimple Example := by
  intro h
  obtain ⟨x, ⟨e⟩⟩ := earring_component
  exact HomotopyMore.earring ((LocalHomotopy.SemiSimple.congr e).mpr (semiSimple_component h x))

open HighLeverage

private theorem firstHomology_torsion : ∃ a : SingularHomology ℤ Example 1,
    a ≠ 0 ∧ ∃ n : ℕ, n ≠ 0 ∧ n • a = 0 := by
  obtain ⟨x, ⟨e⟩⟩ := plane_component
  have := (Homeomorph.abelianFundamentalGroupSpace_iff e).mp
    CWManifolds.realProjectivePlane_abelianFundamentalGroup
  by_contra h
  apply CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup
  apply (Homeomorph.torsionFreeFundamentalGroupSpace_iff e).mpr
  refine ⟨fun y g n hn hg ↦ ?_⟩
  let φ := abelianPi1EquivComponentH1 y
  let z := Multiplicative.toAdd (φ g)
  let i := (singularH1Incl x).comp (singularH1Incl y)
  have hz : n • z = 0 := by
    have he : φ (g ^ n) = 1 := by rw [hg, map_one]
    rw [map_pow] at he
    exact he
  have hi : i z = 0 := by
    by_contra he
    exact h ⟨i z, he, n, hn, by rw [← map_nsmul, hz, map_zero]⟩
  apply φ.injective
  rw [map_one]
  have hinj : Function.Injective i :=
    (singularH1Incl_injective x).comp (singularH1Incl_injective y)
  exact hinj (hi.trans (map_zero i).symm)

/-- The nonzero class from the projective plane survives in the first homology group. -/
theorem not_trivialFirstHomologySpace : ¬ TrivialFirstHomologySpace Example := by
  intro h
  obtain ⟨a, ha, -⟩ := firstHomology_torsion
  exact ha (h.out.elim a 0)

/-- The projective plane contributes a nonzero torsion class. -/
theorem not_torsionFreeHomologySpace : ¬ TorsionFreeHomologySpace Example := by
  intro h
  obtain ⟨a, ha, n, hn, he⟩ := firstHomology_torsion
  exact ha (h.out 1 a n hn he)

end TopologyByExample.JoinedGolomb
