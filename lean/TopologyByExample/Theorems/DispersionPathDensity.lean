/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionDensity
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.WeaklyLindelof
public import Mathlib.Topology.Sequences
import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# Sequential density of a dispersion set on nontrivial path components

Suppose that a point is not the limit of a sequence in the dispersion set. Its
singleton closure misses the dispersion set by the R₀ axiom, so is a singleton
by total disconnectedness. The fibre of this point under any path is thus closed.
At any time in the fibre there is a neighbourhood avoiding the dispersion set,
since the time interval is first countable. A connected neighbourhood inside it
maps constantly, so the fibre is open as well. Thus every path through the point
is constant.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.DispersionPathDensity

variable {X : Type*} [TopologicalSpace X] [R0Space X]

/-- A point joined to a distinct point by a path is a sequential limit of points
in any set with totally disconnected complement. -/
theorem mem_seqClosure {D : Set X} (hD : IsTotallyDisconnected Dᶜ)
    {x y : X} (hj : Joined x y) (hne : x ≠ y) : x ∈ seqClosure D := by
  by_contra hx
  have hd : closure ({x} : Set X) ⊆ Dᶜ := by
    intro z hz hzD
    exact hx ⟨fun _ ↦ z, fun _ ↦ hzD,
      tendsto_const_nhds.mono_right (specializes_iff_mem_closure.mpr hz).symm.nhds_le_nhds⟩
  have hc : IsClosed ({x} : Set X) := by
    apply isClosed_of_closure_subset
    intro z hz
    exact hD _ hd isPreconnected_singleton.closure hz (subset_closure (mem_singleton x))
  obtain ⟨p⟩ := hj
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have ho : IsOpen (p ⁻¹' {x}) := by
    refine isOpen_iff_mem_nhds.mpr fun t ht ↦ ?_
    have htx : p t = x := ht
    have htD : t ∉ closure (p ⁻¹' D) := by
      intro h
      obtain ⟨s, hs, hl⟩ := mem_closure_iff_seq_limit.mp h
      apply hx
      rw [← htx]
      exact ⟨p ∘ s, hs, (p.continuous.tendsto t).comp hl⟩
    obtain ⟨U, ⟨hu, htU, hconn⟩, hU⟩ :=
      (LocallyConnectedSpace.open_connected_basis t).mem_iff.mp
        (isClosed_closure.isOpen_compl.mem_nhds htD)
    have hs : p '' U ⊆ Dᶜ := by
      rintro _ ⟨u, hu', rfl⟩ hmem
      exact hU hu' (subset_closure hmem)
    have hsub := hD _ hs (hconn.isPreconnected.image p p.continuous.continuousOn)
    exact mem_of_superset (hu.mem_nhds htU) fun u hu' ↦
      (hsub (mem_image_of_mem _ hu') (mem_image_of_mem _ htU)).trans htx
  have he : p ⁻¹' ({x} : Set X) = univ :=
    IsClopen.eq_univ ⟨hc.preimage p.continuous, ho⟩ ⟨0, p.source⟩
  have h1 : p 1 = x := show (1 : I) ∈ p ⁻¹' ({x} : Set X) from he.symm ▸ mem_univ _
  exact hne (h1.symm.trans p.target)

variable [HasCountableDispersionSet X]

/-- One countable set suffices simultaneously for all nontrivial path components. -/
theorem exists_set :
    ∃ D : Set X, D.Countable ∧ ∀ ⦃x y : X⦄, Joined x y → x ≠ y → x ∈ seqClosure D := by
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  exact ⟨D, hc, fun _ _ ↦ mem_seqClosure hd⟩

private theorem of_paths (h : ∀ x : X, ∃ y, Joined x y ∧ x ≠ y) : SeparableSpace X := by
  obtain ⟨D, hc, hd⟩ := exists_set (X := X)
  refine ⟨⟨D, hc, fun x ↦ ?_⟩⟩
  obtain ⟨y, hj, hne⟩ := h x
  exact seqClosure_subset_closure (hd hj hne)

/-- Path connected R₀ spaces with countable dispersion are separable. -/
theorem separable_path [PathPreconnectedSpace X] : SeparableSpace X := by
  rcases subsingleton_or_nontrivial X with h | h
  · infer_instance
  apply of_paths
  intro x
  obtain ⟨y, hy⟩ := exists_ne x
  exact ⟨y, PathPreconnectedSpace.joined x y, hy.symm⟩

/-- Open path components suffice in the absence of isolated points. -/
theorem separable_open (ho : LocalHomotopy.OpenPathComponents X) (hi : ¬HasIsolatedPoint X) :
    SeparableSpace X := by
  apply of_paths
  intro x
  by_contra! hn
  have he : pathComponent x = {x} :=
    Subset.antisymm (fun y hy ↦ (hn y hy).symm)
      (singleton_subset_iff.mpr (mem_pathComponent_self x))
  exact hi ⟨x, he ▸ LocalHomotopy.paths_iff.mp ho x⟩

/-- A nonconstant path in a homogeneous R₀ space with countable dispersion
forces separability. -/
theorem separable_homogeneous [HomogeneousSpace X] (hn : ¬TotallyPathDisconnectedSpace X) :
    SeparableSpace X := by
  apply of_paths
  intro x
  by_contra! h
  apply hn
  refine ⟨fun y z hj ↦ ?_⟩
  obtain ⟨e, he⟩ := HomogeneousSpace.out y x
  have hj' := hj.map e.continuous
  rw [he] at hj'
  exact e.injective (he.trans (h _ hj'))

/-- Weak Lindelöfness provides countably many path component representatives
whose components have dense union. -/
theorem separable_weaklyLindelof [WeaklyLindelofSpace X]
    (ho : LocalHomotopy.OpenPathComponents X) : SeparableSpace X := by
  obtain ⟨s, hs, hd⟩ := WeaklyLindelofSpace.elim pathComponent (LocalHomotopy.paths_iff.mp ho)
    fun x ↦ ⟨x, mem_pathComponent_self x⟩
  obtain ⟨D, hc, hD⟩ := exists_set (X := X)
  refine ⟨⟨D ∪ s, hc.union hs, fun x ↦ closure_minimal ?_ isClosed_closure (hd x)⟩⟩
  intro x hx
  obtain ⟨y, hy, hj⟩ := mem_iUnion₂.mp hx
  by_cases he : x = y
  · exact subset_closure (Or.inr (he.symm ▸ hy))
  exact closure_mono subset_union_left (seqClosure_subset_closure (hD (Joined.symm hj) he))

end TopologyByExample.DispersionPathDensity
