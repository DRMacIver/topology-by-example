/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CompactCircleCriteria
import TopologyByExample.Theorems.HomologyPairs
import TopologyByExample.Theorems.TinyBundle013
import TopologyByExample.Theorems.TinyBundle041
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Operators.KolmogorovQuotient
import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# Paths in strongly locally homogeneous spaces

If the path component of a point in an open neighbourhood fails to be a
neighbourhood, every motion supported there which fixes a point of the component
preserves it. This forces all its points to be topologically indistinguishable. In fact
it is the whole path component in the space. Thus strong local homogeneity and
open path components suffice for local path connectedness without separation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.StrongLocalPaths

variable {X : Type*} [TopologicalSpace X]

private theorem preserves {U V : Set X} {e : X ≃ₜ X}
    (hu : U ⊆ V) (he : ∀ z, z ∉ U → e z = z) : e '' V ⊆ V := by
  rintro _ ⟨x, hx, rfl⟩
  by_contra hn
  have h := he (e x) (fun h ↦ hn (hu h))
  apply hn
  rwa [e.injective h]

variable [StronglyLocallyHomogeneousSpace X] {V : Set X} {x y : X}

private theorem generalises (hv : IsOpen V) (hn : pathComponentIn V x ∉ 𝓝 x)
    (hj : JoinedIn V x y) : y ⤳ x := by
  refine specializes_iff_forall_open.mpr fun W hw hx ↦ ?_
  obtain ⟨U, ho, hxu, hu, ht⟩ := StronglyLocallyHomogeneousSpace.out x (W ∩ V)
    (hw.inter hv) ⟨hx, hj.source_mem⟩
  by_contra hy
  apply hn
  refine mem_of_superset (ho.mem_nhds hxu) fun z hz ↦ ?_
  obtain ⟨e, he, hs⟩ := ht x hxu z hz
  have hj' := (hj.map e.continuous.continuousOn).mono (preserves (hu.trans inter_subset_right) hs)
  rw [he, hs y (fun h ↦ hy (hu h).1)] at hj'
  exact hj.trans hj'.symm

private theorem reverse_generalisation (hv : IsOpen V) (hx : x ∈ V)
    (hn : pathComponentIn V x ∉ 𝓝 x) (hy : y ⤳ x) : x ⤳ y := by
  obtain ⟨U, ho, hxu, hu, ht⟩ := StronglyLocallyHomogeneousSpace.out x V hv hx
  obtain ⟨e, he, hs⟩ := ht y (hy.mem_open ho hxu) x hxu
  have hj := hy.joinedIn (hy.mem_open hv hx) hx
  have h := (hj.map e.continuous.continuousOn).mono (preserves hu hs)
  rw [he] at h
  have hs' := generalises hv hn h
  apply e.isEmbedding.isInducing.specializes_iff.mp
  rwa [he]

private theorem component_closure (hv : IsOpen V) (hx : x ∈ V)
    (hn : pathComponentIn V x ∉ 𝓝 x) : pathComponentIn V x = closure {x} := by
  ext y
  rw [← specializes_iff_mem_closure]
  constructor
  · exact fun hj ↦ reverse_generalisation hv hx hn (generalises hv hn hj)
  intro hy
  obtain ⟨U, ho, hyu, _, ht⟩ := StronglyLocallyHomogeneousSpace.out y univ isOpen_univ trivial
  obtain ⟨e, he, _⟩ := ht y hyu x (hy.mem_open ho hyu)
  have h := hy.map e.continuous
  rw [he] at h
  have hs : y ⤳ x := e.isEmbedding.isInducing.specializes_iff.mp (by
    rw [he]
    exact reverse_generalisation hv hx hn h)
  exact hy.joinedIn hx (hs.mem_open hv hx)

/-- A path component in an open neighbourhood which fails to be a neighbourhood
is the whole path component, and its points are indistinguishable. -/
theorem obstruction (hv : IsOpen V) (hx : x ∈ V) (hn : pathComponentIn V x ∉ 𝓝 x) :
    pathComponentIn V x = pathComponent x ∧ ∀ y, Joined x y → Inseparable x y := by
  have hc : IsClosed (pathComponentIn V x) := by
    rw [component_closure hv hx hn]
    exact isClosed_closure
  have hall (y : X) (hj : Joined x y) : JoinedIn V x y := by
    obtain ⟨p⟩ := hj
    have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
    have ho : IsOpen (p ⁻¹' pathComponentIn V x) := by
      refine isOpen_iff_mem_nhds.mpr fun t (ht : JoinedIn V x (p t)) ↦ ?_
      have ht' : t ∈ p ⁻¹' V := ht.target_mem
      refine mem_of_superset (pathComponentIn_mem_nhds
        ((hv.preimage p.continuous).mem_nhds ht')) ?_
      intro s hs
      exact ht.trans ((JoinedIn.map hs p.continuous.continuousOn).mono (image_preimage_subset _ _))
    have h0 : (0 : I) ∈ p ⁻¹' pathComponentIn V x := by
      rw [mem_preimage, p.source]
      exact mem_pathComponentIn_self hx
    have hu := IsClopen.eq_univ ⟨hc.preimage p.continuous, ho⟩ ⟨0, h0⟩
    have h1 : (1 : I) ∈ p ⁻¹' pathComponentIn V x := hu.symm ▸ mem_univ _
    rwa [mem_preimage, p.target] at h1
  refine ⟨Subset.antisymm (fun _ h ↦ JoinedIn.joined h) (fun y ↦ hall y), fun y hj ↦ ?_⟩
  have h := generalises hv hn (hall y hj)
  exact (reverse_generalisation hv hx hn h).antisymm h

/-- With strong local homogeneity, open path components suffice for local path
connectedness, without separation or global homogeneity. -/
theorem of_open_paths (h : LocalHomotopy.OpenPathComponents X) : LocallyPathConnectedSpace X := by
  apply locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.mpr
  intro x V hv hx
  by_contra hn
  exact hn ((obstruction hv hx hn).1.symm ▸
    (LocalHomotopy.paths_iff.mp h x).mem_nhds (mem_pathComponent_self x))

/-- Every path connected strongly locally homogeneous space is locally path connected. -/
theorem of_path_connected [PathPreconnectedSpace X] : LocallyPathConnectedSpace X :=
  of_open_paths LocalHomotopy.paths_of_connected

variable [HomogeneousSpace X]

/-- For a homogeneous strongly locally homogeneous space a single path between
distinguishable points suffices for local path connectedness. -/
theorem of_distinguishable (hj : Joined x y) (hd : ¬Inseparable x y) :
    LocallyPathConnectedSpace X := by
  apply locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.mpr
  intro z V hv hz
  by_contra hn
  obtain ⟨e, he⟩ := HomogeneousSpace.out x z
  have he' := hj.map e.continuous
  rw [he] at he'
  apply hd
  apply e.isEmbedding.isInducing.inseparable_iff.mp
  rw [he]
  exact (obstruction hv hz hn).2 _ he'

/-- A nonconstant path suffices in the T₀ case. -/
theorem of_not_pathless [T0Space X] (h : ¬TotallyPathDisconnectedSpace X) :
    LocallyPathConnectedSpace X := by
  by_contra hn
  apply h
  refine ⟨fun x y hj ↦ Inseparable.eq ?_⟩
  by_contra hd
  exact hn (of_distinguishable hj hd)

/-- Strict specialisation gives a path between distinguishable points. -/
theorem of_not_r0 (h : ¬R0Space X) : LocallyPathConnectedSpace X := by
  by_contra hn
  apply h
  refine ⟨⟨fun x y hs ↦ ?_⟩⟩
  by_contra ht
  exact hn (of_distinguishable (hs.joinedIn (mem_univ x) (mem_univ y)).joined
    (fun h ↦ ht h.specializes'))

open SeparationQuotient

/-- If local path connectedness fails, every path in the Kolmogorov quotient
is constant. -/
theorem pathless_quotient (hn : ¬LocallyPathConnectedSpace X) :
    TotallyPathDisconnectedSpace (SeparationQuotient X) := by
  let s := surjInv (surjective_mk (X := X))
  have hs (z : SeparationQuotient X) : mk (s z) = z := surjInv_eq surjective_mk z
  have hc : Continuous s := isInducing_mk.continuous_iff.mpr
    (show Continuous (mk ∘ s) by rw [show mk ∘ s = id from funext hs]; exact continuous_id)
  refine ⟨fun x y hj ↦ ?_⟩
  have hi : Inseparable (s x) (s y) := by
    by_contra hd
    exact hn (of_distinguishable (hj.map hc) hd)
  exact (hs x).symm.trans ((mk_eq_mk.mpr hi).trans (hs y))

/-- An infinite fundamental group rules out the alternative with pathless quotient. -/
theorem of_infinite_fundamental (h : ¬FiniteFundamentalGroupSpace X) :
    LocallyPathConnectedSpace X := by
  by_contra hn
  have := pathless_quotient hn
  exact h (KolmogorovQuotient.finiteFundamentalGroupSpace_iff.mp
    TotallyPathDisconnectedSpace.finiteFundamentalGroupSpace)

/-- Higher homotopy also detects local path connectedness. -/
theorem of_not_aspherical (h : ¬AsphericalSpace X) : LocallyPathConnectedSpace X := by
  by_contra hn
  have := pathless_quotient hn
  exact h (KolmogorovQuotient.asphericalSpace_iff.mp TotallyPathDisconnectedSpace.asphericalSpace)

/-- A torsion element in a fundamental group detects local path connectedness. -/
theorem of_torsion_fundamental (h : ¬TorsionFreeFundamentalGroupSpace X) :
    LocallyPathConnectedSpace X := by
  by_contra hn
  have := pathless_quotient hn
  exact h (KolmogorovQuotient.torsionFreeFundamentalGroupSpace_iff.mp
    TotallyPathDisconnectedSpace.torsionFreeFundamentalGroupSpace)

/-- Torsion in integral homology detects local path connectedness. -/
theorem of_torsion_homology (h : ¬TorsionFreeHomologySpace X) :
    LocallyPathConnectedSpace X := by
  by_contra hn
  have := pathless_quotient hn
  exact h ((CWComplexes.torsionFreeHomologySpace_iff_of_homotopyEquiv
    (LocalHomotopy.separationEquiv X).some).mpr
    TotallyPathDisconnectedSpace.torsionFreeHomologySpace)

/-- Finite generation of total integral homology suffices, since a totally path
disconnected quotient would then be finite and discrete. -/
theorem of_fg_homology [h : FinitelyGeneratedHomologySpace X] :
    LocallyPathConnectedSpace X := by
  by_contra hn
  have := pathless_quotient hn
  have := (CWComplexes.finitelyGeneratedHomologySpace_iff_of_homotopyEquiv
    (LocalHomotopy.separationEquiv X).some).mp h
  have : Finite (SeparationQuotient X) :=
    TotallyPathDisconnectedSpace.finite_of_finitelyGeneratedHomology
  have : DiscreteTopology (SeparationQuotient X) := inferInstance
  apply hn
  apply KolmogorovQuotient.locallyPathConnectedSpace_iff.mp
  exact locallyPathConnectedSpace_iff_isOpen_pathComponentIn.mpr fun _ _ _ ↦ isOpen_discrete _

end TopologyByExample.StrongLocalPaths
