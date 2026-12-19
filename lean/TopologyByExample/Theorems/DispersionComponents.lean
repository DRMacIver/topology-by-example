/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.DispersionIsolated
public import Mathlib.Topology.LocallyConstant.Basic

/-!
# Countability of open components and isolated points

The image of a locally constant function is countable under weak Lindelöfness,
or under countable extent together with either the T₁ axiom or a countable
dispersion set. Apply this to the map
sending each point to its component. For isolated points alone, countable
extent suffices with the weaker R₀ axiom, since an isolated singleton is then
a whole component.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DispersionComponents

variable {X Y : Type*} [TopologicalSpace X]

/-- A partition into open sets in a weakly Lindelöf space has only countably many
nonempty parts. -/
theorem weak_partition [WeaklyLindelofSpace X] {f : X → Y} (hf : IsLocallyConstant f) :
    (range f).Countable := by
  let U (x : X) := {y | f y = f x}
  obtain ⟨s, hs, hd⟩ := WeaklyLindelofSpace.elim U (fun x ↦ hf.isOpen_fiber (f x))
    (fun x ↦ ⟨x, rfl⟩)
  refine (hs.image f).mono ?_
  rintro _ ⟨x, rfl⟩
  obtain ⟨y, hy, hys⟩ := dense_iff_inter_open.mp hd (U x) (hf.isOpen_fiber (f x)) ⟨x, rfl⟩
  obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.mp hys
  exact ⟨z, hz, (show f y = f z from hyz).symm.trans hy⟩

private theorem extent_partition_off {f : X → Y} (hf : IsLocallyConstant f)
    {D : Set Y} (hd : D.Countable) (hc : ∀ x, f x ∉ D → IsClosed ({x} : Set X))
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : (range f).Countable := by
  choose g hg using fun y : ↥(range f \ D) ↦ y.property.1
  have hs : (range g).Countable := by
    by_contra hn
    obtain ⟨x, hx⟩ := he _ hn
    let U := {y | f y = f x}
    have hu : U ∈ 𝓝 x := (hf.isOpen_fiber (f x)).mem_nhds rfl
    obtain ⟨y, ⟨hy, ⟨a, rfl⟩⟩, hne⟩ := accPt_iff_nhds.mp hx U hu
    have hcl := hc (g a) (by rw [hg]; exact a.property.2)
    have hv : U ∩ {g a}ᶜ ∈ 𝓝 x :=
      inter_mem hu (hcl.isOpen_compl.mem_nhds hne.symm)
    obtain ⟨z, ⟨⟨hz, hza⟩, ⟨b, rfl⟩⟩, _⟩ := accPt_iff_nhds.mp hx _ hv
    have hba : b = a := Subtype.ext <|
      (hg b).symm.trans ((show f (g b) = f x from hz).trans
        ((show f (g a) = f x from hy).symm.trans (hg a)))
    exact hza (congrArg g hba)
  refine (hd.union (hs.image f)).mono ?_
  intro y hy
  by_cases h : y ∈ D
  · exact Or.inl h
  let a : ↥(range f \ D) := ⟨y, hy, h⟩
  exact Or.inr ⟨g a, mem_range_self _, hg a⟩

/-- In a T₁ space of countable extent a partition into open sets has only
countably many nonempty parts. -/
theorem extent_partition [T1Space X] {f : X → Y} (hf : IsLocallyConstant f)
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : (range f).Countable :=
  extent_partition_off hf countable_empty (fun _ _ ↦ isClosed_singleton) he

/-- Countable dispersion also suffices in place of T₁. Every fibre missing
the dispersion set consists entirely of closed points. -/
theorem dispersion_partition [HasCountableDispersionSet X] {f : X → Y}
    (hf : IsLocallyConstant f) (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) :
    (range f).Countable := by
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
  refine extent_partition_off hf (hd.image f) ?_ he
  intro x hx
  have hs : closure ({x} : Set X) ⊆ Dᶜ := by
    have hu : closure ({x} : Set X) ⊆ {y | f y = f x} :=
      closure_minimal (singleton_subset_iff.mpr rfl) (hf.isClosed_fiber _)
    intro y hy hyD
    exact hx ⟨y, hyD, hu hy⟩
  exact isClosed_of_closure_subset fun _ hy ↦
    ht _ hs isPreconnected_singleton.closure hy (subset_closure (mem_singleton x))

private theorem component_map (h : LocalHomotopy.OpenComponents X) :
    IsLocallyConstant (connectedComponent : X → Set X) :=
  (IsLocallyConstant.iff_exists_open _).mpr fun x ↦
    ⟨_, LocalHomotopy.components_iff.mp h x, mem_connectedComponent,
      fun _ hy ↦ (connectedComponent_eq hy).symm⟩

private theorem path_map (h : LocalHomotopy.OpenPathComponents X) :
    IsLocallyConstant (pathComponent : X → Set X) :=
  (IsLocallyConstant.iff_exists_open _).mpr fun x ↦
    ⟨_, LocalHomotopy.paths_iff.mp h x, mem_pathComponent_self _, fun _ ↦ pathComponent_congr⟩

/-- Weak Lindelöfness bounds the number of components when they are open. -/
theorem weak_components [WeaklyLindelofSpace X] (h : LocalHomotopy.OpenComponents X) :
    (range (connectedComponent : X → Set X)).Countable :=
  weak_partition (component_map h)

/-- Weak Lindelöfness bounds the number of path components when they are open. -/
theorem weak_paths [WeaklyLindelofSpace X] (h : LocalHomotopy.OpenPathComponents X) :
    (range (pathComponent : X → Set X)).Countable :=
  weak_partition (path_map h)

/-- Countable extent bounds the number of components when they are open in a T₁ space. -/
theorem extent_components [T1Space X] (h : LocalHomotopy.OpenComponents X)
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) :
    (range (connectedComponent : X → Set X)).Countable :=
  extent_partition (component_map h) he

/-- Countable extent bounds the number of path components when they are open in a T₁ space. -/
theorem extent_paths [T1Space X] (h : LocalHomotopy.OpenPathComponents X)
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) :
    (range (pathComponent : X → Set X)).Countable :=
  extent_partition (path_map h) he

/-- Countable dispersion and countable extent bound the number of open components. -/
theorem dispersion_components [HasCountableDispersionSet X] (h : LocalHomotopy.OpenComponents X)
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) :
    (range (connectedComponent : X → Set X)).Countable :=
  dispersion_partition (component_map h) he

/-- Countable dispersion and countable extent bound the number of open path components. -/
theorem dispersion_paths [HasCountableDispersionSet X] (h : LocalHomotopy.OpenPathComponents X)
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) :
    (range (pathComponent : X → Set X)).Countable :=
  dispersion_partition (path_map h) he

/-- Open singleton components are countable under weak Lindelöfness when all
components are open. No separation hypothesis is needed. -/
theorem weak_clopen_points [WeaklyLindelofSpace X] (h : LocalHomotopy.OpenComponents X) :
    {x : X | IsClopen ({x} : Set X)}.Countable := by
  refine MapsTo.countable_of_injOn (f := connectedComponent) (fun _ _ ↦ mem_range_self _)
    ?_ (weak_components h)
  intro x _ y hy hxy
  exact IsClopen.connectedComponent_subset hy rfl (connectedComponent_eq_iff_mem.mp hxy)

/-- Countable extent bounds the number of clopen singletons when all components are open. -/
theorem extent_clopen_points (h : LocalHomotopy.OpenComponents X)
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) :
    {x : X | IsClopen ({x} : Set X)}.Countable := by
  by_contra hn
  obtain ⟨x, hx⟩ := he _ hn
  obtain ⟨y, ⟨hy, ho⟩, hne⟩ := accPt_iff_nhds.mp hx _
    ((LocalHomotopy.components_iff.mp h x).mem_nhds mem_connectedComponent)
  exact hne.symm (IsClopen.connectedComponent_subset ho rfl
    (connectedComponent_eq_iff_mem.mp (connectedComponent_eq hy)))

/-- If all path components are open, weak Lindelöfness bounds the number of
singleton path components. -/
theorem weak_singleton_paths [WeaklyLindelofSpace X] (h : LocalHomotopy.OpenPathComponents X) :
    {x : X | pathComponent x = {x}}.Countable := by
  rw [DispersionIsolated.singleton_paths_eq h]
  exact weak_clopen_points (LocalHomotopy.components_of_paths h)

/-- If all path components are open, countable extent bounds singleton path components
even without separation. -/
theorem extent_singleton_paths (h : LocalHomotopy.OpenPathComponents X)
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) :
    {x : X | pathComponent x = {x}}.Countable := by
  rw [DispersionIsolated.singleton_paths_eq h]
  exact extent_clopen_points (LocalHomotopy.components_of_paths h) he

variable [R0Space X]

/-- In a weakly Lindelöf R₀ space with open components only countably many
points are isolated. -/
theorem weak_isolated [WeaklyLindelofSpace X] (h : LocalHomotopy.OpenComponents X) :
    {x : X | IsOpen ({x} : Set X)}.Countable := by
  change (DispersionIsolated.isolated X).Countable
  rw [DispersionIsolated.isolated_eq]
  exact weak_clopen_points h

/-- The isolated-point bound also holds for open path components. -/
theorem weak_paths_isolated [WeaklyLindelofSpace X] (h : LocalHomotopy.OpenPathComponents X) :
    {x : X | IsOpen ({x} : Set X)}.Countable :=
  weak_isolated (LocalHomotopy.components_of_paths h)

/-- For isolated points in spaces with open components and countable extent,
the R₀ axiom already suffices. -/
theorem extent_isolated (h : LocalHomotopy.OpenComponents X)
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) :
    {x : X | IsOpen ({x} : Set X)}.Countable := by
  change (DispersionIsolated.isolated X).Countable
  rw [DispersionIsolated.isolated_eq]
  exact extent_clopen_points h he

/-- Countable extent also bounds isolated points under open path components and R₀. -/
theorem extent_paths_isolated (h : LocalHomotopy.OpenPathComponents X)
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) :
    {x : X | IsOpen ({x} : Set X)}.Countable :=
  extent_isolated (LocalHomotopy.components_of_paths h) he

variable [LocallyConnectedSpace X] [HasCountableDispersionSet X]

/-- A locally connected weakly Lindelöf R₀ space with a countable dispersion
set is separable. -/
theorem weak_separable [WeaklyLindelofSpace X] : SeparableSpace X :=
  DispersionIsolated.separable (weak_isolated LocalHomotopy.components_of_local)

/-- For locally connected R₀ spaces with a countable dispersion set, countable
extent also suffices for separability. -/
theorem extent_separable (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) :
    SeparableSpace X :=
  DispersionIsolated.separable (extent_isolated LocalHomotopy.components_of_local he)

end TopologyByExample.DispersionComponents
