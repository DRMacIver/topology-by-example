/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.DispersionDensity
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.CountableOpenOrbits

/-!
# Isolated points and the density of spaces with countable dispersion

In a locally connected space the union of a dispersion set and the isolated points
is dense. With open components, the points whose singletons are clopen form a
clopen discrete subspace, so every permutation of these points acts on the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace Topology Cardinal

namespace TopologyByExample.DispersionIsolated

open Cardinals

variable {X : Type*} [TopologicalSpace X]

/-- All isolated points, whether closed or not. -/
def isolated (X : Type*) [TopologicalSpace X] : Set X := {x | IsOpen ({x} : Set X)}

/-- The countable chain condition bounds the number of isolated points. -/
theorem countable_of_ccc
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : (isolated X).Countable := by
  refine countable_of_injective_of_countable_image
    (f := fun x : X ↦ ({x} : Set X)) singleton_injective.injOn (h _ ?_ ?_)
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨hx, singleton_nonempty x⟩
  · rintro _ ⟨x, _, rfl⟩ _ ⟨y, _, rfl⟩ hne
    exact disjoint_singleton.mpr fun hxy ↦ hne (congrArg (fun z ↦ ({z} : Set X)) hxy)

section Density

variable [LocallyConnectedSpace X]

/-- Each nonempty open set contains either a point of the dispersion set or an isolated point. -/
theorem dense_union {D : Set X} (hd : IsTotallyDisconnected Dᶜ) :
    Dense (D ∪ isolated X) := by
  refine dense_iff_inter_open.mpr ?_
  rintro U ho ⟨x, hx⟩
  obtain ⟨V, hVU, hv, hxv, hvconn⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp ‹LocallyConnectedSpace X›
      x U (ho.mem_nhds hx)
  by_contra he
  have hs := hd V (fun y hy hyD ↦ he ⟨y, hVU hy, Or.inl hyD⟩) hvconn.isPreconnected
  have heq : V = {x} :=
    Subset.antisymm (fun _ hy ↦ hs hy hxv) (singleton_subset_iff.mpr hxv)
  exact he ⟨x, hx, Or.inr (show IsOpen ({x} : Set X) from heq ▸ hv)⟩

variable [HasCountableDispersionSet X]

/-- With countable dispersion, the number of isolated points determines the density. -/
theorem density_eq : density X = max ℵ₀ #(isolated X) := by
  refine le_antisymm ?_ (max_le (aleph0_le_density X) ?_)
  · obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
    have h : ℵ₀ ≤ max ℵ₀ #(isolated X) := le_max_left _ _
    refine (density_le_iff h).mpr ⟨D ∪ isolated X, dense_union hd, ?_⟩
    exact (mk_union_le _ _).trans ((add_le_add
      ((le_aleph0_iff_set_countable.mpr hc).trans h) (le_max_right _ _)).trans_eq (add_eq_self h))
  · obtain ⟨D, hd, hD⟩ := exists_dense_mk_le_density X
    refine (mk_le_mk_of_subset (show isolated X ⊆ D from ?_)).trans hD
    intro x hx
    obtain ⟨y, hy, hyD⟩ := hd.inter_open_nonempty {x} hx (singleton_nonempty x)
    exact (mem_singleton_iff.mp hy) ▸ hyD

/-- The continuum bound on the density is equivalent to the bound on isolated points. -/
theorem density_le_continuum_iff : density X ≤ 𝔠 ↔ #(isolated X) ≤ 𝔠 := by
  rw [density_eq, max_le_iff, and_iff_right aleph0_le_continuum]

/-- A countable set of isolated points suffices for separability. -/
theorem separable (hi : (isolated X).Countable) : SeparableSpace X := by
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  exact ⟨⟨D ∪ isolated X, hc.union hi, dense_union hd⟩⟩

/-- A locally connected space with countable dispersion satisfying the countable chain
condition is separable. -/
theorem separable_of_ccc
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : SeparableSpace X :=
  separable (countable_of_ccc h)

end Density

/-- In a space with open components, all clopen singletons together form a clopen subspace. -/
theorem isClopen_clopen_points (ho : LocalHomotopy.OpenComponents X) :
    IsClopen {x : X | IsClopen ({x} : Set X)} := by
  constructor
  · refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun x hx ↦
      ⟨connectedComponent x, ?_, LocalHomotopy.components_iff.mp ho x, mem_connectedComponent⟩)
    intro y hy hyc
    have hxy : x ∈ ({y} : Set X) :=
      isPreconnected_connectedComponent.subset_isClopen hyc
        ⟨y, hy, mem_singleton y⟩ mem_connectedComponent
    exact hx ((mem_singleton_iff.mp hxy).symm ▸ hyc)
  · exact isOpen_iff_forall_mem_open.mpr fun x hx ↦
      ⟨{x}, singleton_subset_iff.mpr hx, hx.isOpen, mem_singleton x⟩

open HomeoGroups

/-- An infinite clopen discrete set gives uncountably many homeomorphisms, some of
infinite order and some not commuting. -/
theorem finite_of_clopen_discrete {s : Set X} (hs : IsClopen s) [DiscreteTopology s]
    (h : CountableHomeomorphismGroup X ∨ TorsionHomeomorphismGroup X ∨
      AbelianHomeomorphismGroup X) : s.Finite := by
  classical
  let e : s ⊕ ↥(sᶜ) ≃ₜ X := (Equiv.Set.sumCompl s).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩)
    (isOpenMap_sum.mpr ⟨hs.isOpen.isOpenMap_subtypeVal, hs.compl.isOpen.isOpenMap_subtypeVal⟩)
  rcases h with h | h | h
  · have := countableHomeo_of_isClopen hs
    exact discrete_countableHomeo_finite (X := s)
  · have := (Homeomorph.torsionHomeomorphismGroup_iff e).mpr h
    have := (sum_torsion_reflects (X := s) (Y := ↥(sᶜ))).1
    exact discrete_torsionHomeo_finite (X := s)
  · have := (Homeomorph.abelianHomeomorphismGroup_iff e).mpr h
    have := (sum_abelian_reflects (X := s) (Y := ↥(sᶜ))).1
    exact discrete_abelianHomeo_finite (X := s)

/-- With open components, each of the three group restrictions forces only finitely
many clopen singletons. -/
theorem finite_clopen_points (ho : LocalHomotopy.OpenComponents X)
    (h : CountableHomeomorphismGroup X ∨ TorsionHomeomorphismGroup X ∨
      AbelianHomeomorphismGroup X) : {x : X | IsClopen ({x} : Set X)}.Finite := by
  have : DiscreteTopology {x : X | IsClopen ({x} : Set X)} :=
    discreteTopology_subtype_iff'.mpr fun x hx ↦
      ⟨{x}, hx.isOpen, inter_eq_self_of_subset_left (singleton_subset_iff.mpr hx)⟩
  exact finite_of_clopen_discrete (isClopen_clopen_points ho) h

/-- Singleton path components are precisely the clopen singletons if all path
components are open. No separation axiom is needed. -/
theorem singleton_paths_eq (ho : LocalHomotopy.OpenPathComponents X) :
    {x : X | pathComponent x = {x}} = {x : X | IsClopen ({x} : Set X)} := by
  ext x
  change pathComponent x = {x} ↔ IsClopen ({x} : Set X)
  constructor
  · intro hx
    refine ⟨isClosed_of_closure_subset fun y hy ↦ ?_, hx ▸ LocalHomotopy.paths_iff.mp ho x⟩
    have hyx := (specializes_iff_mem_closure.mpr hy).joinedIn (mem_univ x) (mem_univ y)
    exact hx ▸ (show y ∈ pathComponent x from hyx.joined)
  · exact fun hx ↦ Subset.antisymm
      (isPathConnected_pathComponent.isConnected.isPreconnected.subset_isClopen hx
        ⟨x, mem_pathComponent_self x, mem_singleton x⟩)
      (singleton_subset_iff.mpr (mem_pathComponent_self x))

/-- Under the countable chain condition, at most countably many path components
can be open singletons. -/
theorem countable_singleton_paths (ho : LocalHomotopy.OpenPathComponents X)
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : {x : X | pathComponent x = {x}}.Countable := by
  rw [singleton_paths_eq ho]
  exact (countable_of_ccc h).mono fun _ hx ↦ hx.isOpen

/-- The group restrictions force only finitely many singleton path components. -/
theorem finite_singleton_paths (ho : LocalHomotopy.OpenPathComponents X)
    (h : CountableHomeomorphismGroup X ∨ TorsionHomeomorphismGroup X ∨
      AbelianHomeomorphismGroup X) : {x : X | pathComponent x = {x}}.Finite := by
  rw [singleton_paths_eq ho]
  exact finite_clopen_points (LocalHomotopy.components_of_paths ho) h

section Separated

variable [R0Space X]

/-- In an R₀ space every isolated point is closed. -/
theorem isolated_eq : isolated X = {x : X | IsClopen ({x} : Set X)} := by
  ext x
  change IsOpen ({x} : Set X) ↔ IsClopen ({x} : Set X)
  refine ⟨fun hx ↦ ⟨isClosed_of_closure_subset fun y hy ↦ ?_, hx⟩, IsClopen.isOpen⟩
  exact (specializes_iff_mem_closure.mpr hy).symm.mem_open hx (mem_singleton x)

/-- Countably many homeomorphisms force finitely many isolated points. -/
theorem finite_of_countableHomeo [CountableHomeomorphismGroup X]
    (ho : LocalHomotopy.OpenComponents X) : (isolated X).Finite := by
  rw [isolated_eq]
  exact finite_clopen_points ho (.inl inferInstance)

/-- Periodicity of every homeomorphism forces finitely many isolated points. -/
theorem finite_of_torsionHomeo [TorsionHomeomorphismGroup X]
    (ho : LocalHomotopy.OpenComponents X) : (isolated X).Finite := by
  rw [isolated_eq]
  exact finite_clopen_points ho (.inr (.inl inferInstance))

/-- Commutativity of all homeomorphisms forces finitely many isolated points. -/
theorem finite_of_abelianHomeo [AbelianHomeomorphismGroup X]
    (ho : LocalHomotopy.OpenComponents X) : (isolated X).Finite := by
  rw [isolated_eq]
  exact finite_clopen_points ho (.inr (.inr inferInstance))

variable [LocallyConnectedSpace X] [HasCountableDispersionSet X]

/-- Separability from countably many homeomorphisms. -/
theorem separable_of_countableHomeo [CountableHomeomorphismGroup X] : SeparableSpace X :=
  separable (finite_of_countableHomeo LocalHomotopy.components_of_local).countable

/-- Separability from periodicity of all homeomorphisms. -/
theorem separable_of_torsionHomeo [TorsionHomeomorphismGroup X] : SeparableSpace X :=
  separable (finite_of_torsionHomeo LocalHomotopy.components_of_local).countable

/-- Separability from commutativity of all homeomorphisms. -/
theorem separable_of_abelianHomeo [AbelianHomeomorphismGroup X] : SeparableSpace X :=
  separable (finite_of_abelianHomeo LocalHomotopy.components_of_local).countable

end Separated

end TopologyByExample.DispersionIsolated
