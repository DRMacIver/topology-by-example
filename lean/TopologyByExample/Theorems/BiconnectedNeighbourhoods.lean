/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle010
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Totally disconnected neighbourhoods in a biconnected space

The interior of a proper closed set in a preconnected space contains no
nonempty relatively clopen set. Apply this to closed totally disconnected
neighbourhoods, which in a Urysohn biconnected space exist with at most one
exception.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample

open Set Topology

variable {X : Type*} [TopologicalSpace X]

/-- A nonempty relatively clopen set in a proper closed subset of a preconnected
space must meet the boundary. -/
theorem clopen_meets_frontier [PreconnectedSpace X] {F : Set X}
    (hc : IsClosed F) (hp : F ≠ univ) {A : Set F} (ha : IsClopen A) (hn : A.Nonempty) :
    ∃ a ∈ A, (a : X) ∈ frontier F := by
  by_contra! h
  have hsub : ∀ a ∈ A, (a : X) ∈ interior F := by
    intro a ha
    exact of_not_not fun he ↦ h a ha ⟨subset_closure a.property, he⟩
  have hopen : IsOpen (Subtype.val '' A : Set X) := by
    obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp ha.isOpen
    have heq : (Subtype.val '' A : Set X) = V ∩ interior F := by
      ext x
      constructor
      · rintro ⟨a, ha, rfl⟩
        exact ⟨show a ∈ Subtype.val ⁻¹' V by rwa [he], hsub a ha⟩
      · rintro ⟨hx, hi⟩
        refine ⟨⟨x, interior_subset hi⟩, ?_, rfl⟩
        rw [← he]
        exact hx
    exact heq.symm ▸ hv.inter isOpen_interior
  have hcl : IsClopen (Subtype.val '' A : Set X) :=
    ⟨hc.isClosedEmbedding_subtypeVal.isClosedMap _ ha.isClosed, hopen⟩
  apply hp
  apply eq_univ_of_forall
  intro x
  have hx : x ∈ (Subtype.val '' A : Set X) := by
    rw [hcl.eq_univ (hn.image _)]
    trivial
  obtain ⟨a, -, rfl⟩ := hx
  exact a.property

/-- A proper closed neighbourhood in a preconnected space is never zero-dimensional. -/
theorem not_zeroDimensionalSpace_of_closed_nhds [PreconnectedSpace X] {F : Set X} {x : X}
    (hc : IsClosed F) (hp : F ≠ univ) (hx : F ∈ 𝓝 x) : ¬ ZeroDimensionalSpace F := by
  intro h
  let a : F := ⟨x, mem_of_mem_nhds hx⟩
  have ha : Subtype.val ⁻¹' interior F ∈ 𝓝 a :=
    (isOpen_interior.preimage continuous_subtypeVal).mem_nhds (mem_interior_iff_mem_nhds.mpr hx)
  obtain ⟨A, ⟨hA, haA⟩, hsub⟩ :=
    (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp h a).mem_iff.mp ha
  obtain ⟨b, hb, hf⟩ := clopen_meets_frontier hc hp hA ⟨a, haA⟩
  exact hf.2 (hsub hb)

namespace BiconnectedSpace

variable [BiconnectedSpace X]

/-- At least one of two disjoint sets is totally disconnected. -/
theorem totallyDisconnected_or {U V : Set X} (hd : Disjoint U V) :
    IsTotallyDisconnected U ∨ IsTotallyDisconnected V := by
  by_cases h : IsTotallyDisconnected U
  · exact Or.inl h
  unfold IsTotallyDisconnected at h
  push Not at h
  obtain ⟨s, hs, hp, hn⟩ := h
  refine Or.inr fun t ht hq ↦ ?_
  exact (subsingleton_or_subsingleton hp hq (hd.mono hs ht)).resolve_left hn.not_subsingleton

/-- In the Hausdorff case at most one point lacks a totally disconnected open neighbourhood. -/
theorem exceptional_open [T2Space X] :
    {x : X | ¬ ∃ U ∈ 𝓝 x, IsOpen U ∧ IsTotallyDisconnected U}.Subsingleton := by
  intro x hx y hy
  by_contra hne
  obtain ⟨U, V, hu, hv, hxu, hyv, hd⟩ := t2_separation hne
  rcases totallyDisconnected_or hd with h | h
  · exact hx ⟨U, hu.mem_nhds hxu, hu, h⟩
  · exact hy ⟨V, hv.mem_nhds hyv, hv, h⟩

/-- In the Urysohn case at most one point lacks a totally disconnected closed neighbourhood. -/
theorem exceptional_closed [T25Space X] :
    {x : X | ¬ ∃ F ∈ 𝓝 x, IsClosed F ∧ IsTotallyDisconnected F}.Subsingleton := by
  intro x hx y hy
  by_contra hne
  obtain ⟨U, hu, V, hv, hd⟩ := exists_nhds_disjoint_closure hne
  rcases totallyDisconnected_or hd with h | h
  · exact hx ⟨_, Filter.mem_of_superset hu subset_closure, isClosed_closure, h⟩
  · exact hy ⟨_, Filter.mem_of_superset hv subset_closure, isClosed_closure, h⟩

variable [Nontrivial X]

private theorem proper {F : Set X} (h : IsTotallyDisconnected F) : F ≠ univ := by
  rintro rfl
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  exact hxy (h univ Subset.rfl isPreconnected_univ (mem_univ x) (mem_univ y))

/-- No point of a nondegenerate Hausdorff biconnected space has a compact neighbourhood. -/
theorem compact_notMem_nhds [T2Space X] {K : Set X} (hk : IsCompact K) (x : X) :
    K ∉ 𝓝 x := by
  intro hx
  have hd := isTotallyDisconnected_of_isCompact_of_biconnectedSpace hk
  let : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let : TotallyDisconnectedSpace K := totallyDisconnectedSpace_subtype_iff.mpr hd
  exact not_zeroDimensionalSpace_of_closed_nhds hk.isClosed (proper hd) hx inferInstance

/-- Every nondegenerate countably compact Urysohn biconnected space contains a closed
countably compact totally disconnected subspace with nonempty interior which is not
zero-dimensional. -/
theorem exists_closed_not_zeroDimensionalSpace [T25Space X] [CountablyCompactSpace X] :
    ∃ F : Set X, IsClosed F ∧ (interior F).Nonempty ∧ CountablyCompactSpace F ∧
      TotallyDisconnectedSpace F ∧ ¬ ZeroDimensionalSpace F := by
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  have hex : ∃ z : X, ∃ F ∈ 𝓝 z, IsClosed F ∧ IsTotallyDisconnected F := by
    by_contra h
    exact hxy (exceptional_closed (fun hx ↦ h ⟨x, hx⟩) (fun hy ↦ h ⟨y, hy⟩))
  obtain ⟨z, F, hz, hc, hd⟩ := hex
  exact ⟨F, hc, ⟨z, mem_interior_iff_mem_nhds.mpr hz⟩,
    isCountablyCompact_iff_countablyCompactSpace.mp hc.isCountablyCompact,
    totallyDisconnectedSpace_subtype_iff.mpr hd,
    not_zeroDimensionalSpace_of_closed_nhds hc (proper hd) hz⟩

end BiconnectedSpace

end TopologyByExample
