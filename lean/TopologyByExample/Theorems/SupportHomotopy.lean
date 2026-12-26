/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.InductiveDimension.Classes
public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Homotopies in finite support extensions of zero-dimensional spaces

In a finite chart, a clopen set disjoint from the indexing set separates
its base points from all the vertices. For a zero-dimensional T₁ space
this forces connected compact images in the extension to be finite. Thus
all sphere maps contract. A homotopy on a compact subset of the original
space must keep all but finitely many points fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.FiniteSupportExtension

variable {X : Type*} [TopologicalSpace X] [ZeroDimensionalSpace X] [T1Space X]

private theorem eq_base_of_preconnected {A : Finset X} {C : Set (FiniteSupportExtension X)}
    (hC : IsPreconnected C) (hc : C ⊆ chart A) {x : X} (hx : x ∉ A) (hb : base x ∈ C) :
    C ⊆ {base x} := by
  classical
  intro y hy
  by_contra he
  have hxy : x ∉ support y := by
    cases y with
    | base z =>
      intro h
      exact he (congrArg base (Finset.mem_singleton.mp h).symm)
    | vertex F => exact fun h ↦ hx ((vertex_mem_chart.mp (hc hy)) h)
  have hout : x ∈ ((A : Set X) ∪ (support y : Set X))ᶜ :=
    fun h ↦ h.elim hx hxy
  obtain ⟨U, hu, hxu, hsub⟩ := exists_isClopen_mem_of_isOpen
    ((A.finite_toSet.union (support y).finite_toSet).isClosed.isOpen_compl) hout
  let V := base '' U
  let W := {z : FiniteSupportExtension X | (support z : Set X) ⊆ Uᶜ}
  have hv : IsOpen V := isOpenEmbedding_base.isOpenMap _ hu.isOpen
  have hw : IsOpen W := isOpen_support_subset hu.isClosed.isOpen_compl
  have hcov : C ⊆ V ∪ W := by
    rintro (z | F) hz
    · by_cases hm : z ∈ U
      · exact Or.inl (mem_image_of_mem base hm)
      · exact Or.inr (show (support (base z) : Set X) ⊆ Uᶜ from by simpa using hm)
    · exact Or.inr fun _ h hu ↦ hsub hu (Or.inl (vertex_mem_chart.mp (hc hz) h))
  have hyw : y ∈ W := fun _ h hu ↦ hsub hu (Or.inr h)
  obtain ⟨_, _, ⟨z, hz, rfl⟩, he⟩ :=
    hC V W hv hw hcov ⟨_, hb, mem_image_of_mem base hxu⟩ ⟨_, hy, hyw⟩
  exact he (Finset.mem_singleton_self z) hz

/-- Every compact preconnected subset of the extension is finite. -/
theorem finite_of_compact_preconnected {K : Set (FiniteSupportExtension X)}
    (hk : IsCompact K) (hc : IsPreconnected K) : K.Finite := by
  obtain ⟨A, ha⟩ := exists_chart hk
  by_cases h : ∃ x ∉ A, base x ∈ K
  · obtain ⟨x, hx, hb⟩ := h
    exact (finite_singleton _).subset (eq_base_of_preconnected hc ha hx hb)
  refine ((A.finite_toSet.image base).union ((finite_vertices hk).image vertex)).subset ?_
  rintro (x | F) hx
  · exact Or.inl (mem_image_of_mem base (by_contra fun he ↦ h ⟨x, he, hx⟩))
  · exact Or.inr (mem_image_of_mem vertex hx)

/-- Every finite support extension of a zero-dimensional T₁ space is weakly contractible. -/
theorem weakContractible : LocalHomotopy.WeakContractible (FiniteSupportExtension X) := by
  classical
  refine ⟨inferInstance, fun n f ↦ ?_⟩
  have h : (range f).Finite := by
    cases n with
    | zero =>
      have : Finite (EuclSphere 0) := Finite.of_injective _ euclSphereZeroHomeomorphBool.injective
      exact finite_range f
    | succ n =>
      have := euclSphere_pathConnected n
      exact finite_of_compact_preconnected (isCompact_range f.continuous)
        (isPreconnected_range f.continuous)
  let A := h.toFinset.biUnion support
  refine ⟨vertex A, SpecializationContractions.homotopic_of_specializes fun t ↦
    specializes_vertex fun x hx ↦ ?_⟩
  exact Finset.mem_biUnion.mpr ⟨f t, h.mem_toFinset.mpr (mem_range_self t), hx⟩

/-- A homotopy of the inclusion of a neighbourhood to a constant would fix
all but finitely many points of every compact part of its base trace. -/
theorem discrete_of_semiContractible [LocallyCompactSpace X]
    (h : LocalHomotopy.SemiContractible (FiniteSupportExtension X)) : DiscreteTopology X := by
  classical
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  obtain ⟨S, hs, p, ⟨H⟩⟩ := h (base x)
  obtain ⟨K, hk, hks, hkc⟩ := LocallyCompactSpace.local_compact_nhds x _
    (continuous_base.continuousAt.preimage_mem_nhds hs)
  have : CompactSpace K := isCompact_iff_compactSpace.mp hkc
  let e (z : K) : S := ⟨base z.val, hks z.property⟩
  have he : Continuous e :=
    (continuous_base.comp continuous_subtypeVal).subtype_mk (fun z ↦ hks z.property)
  let F (z : I × K) := H (z.1, e z.2)
  have hF : Continuous F :=
    H.continuous.comp (continuous_fst.prodMk (he.comp continuous_snd))
  obtain ⟨A, ha⟩ := exists_chart (isCompact_range hF)
  apply isOpen_singleton_of_finite_mem_nhds x hk
  refine (A.finite_toSet.union (support p).finite_toSet).subset ?_
  intro y hy
  by_cases hya : y ∈ A
  · exact Or.inl hya
  let z : K := ⟨y, hy⟩
  let f (t : I) := F (t, z)
  have hf : Continuous f := hF.comp (continuous_id.prodMk continuous_const)
  have hc : range f ⊆ chart A := by
    rintro _ ⟨t, rfl⟩
    exact ha (mem_range_self (t, z))
  have h0 : f 0 = base y := H.map_zero_left (e z)
  have h1 : f 1 = p := H.map_one_left (e z)
  have hp : p = base y := eq_base_of_preconnected (isPreconnected_range hf) hc hya
    ⟨0, h0⟩ ⟨1, h1⟩
  exact Or.inr (by simp [hp])

end TopologyByExample.FiniteSupportExtension
