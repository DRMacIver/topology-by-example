/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubmaximalFiltered
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import Mathlib.Topology.AlexandrovDiscrete
import Mathlib.Tactic.TypeStar

/-!
# Small connected sets in submaximal spaces

Remove the boundary of the isolated part except for the base point. A compact
connected set through the base point in what remains consists of points
specialising to the base point. This controls the images of paths and loops.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.SubmaximalSpace

variable {X : Type*} [TopologicalSpace X]

private theorem small_connected (h : SubmaximalSpace X) (x : X) :
    ∃ U ∈ 𝓝 x, ∀ {S K : Set X}, IsCompact K → S ⊆ K → S ⊆ U → x ∈ S →
      IsPreconnected S → ∀ y ∈ S, y ⤳ x := by
  let I := {a : X | IsOpen ({a} : Set X)}
  have ho : IsOpen I := isOpen_iff_mem_nhds.mpr fun a ha ↦
    Filter.mem_of_superset (IsOpen.mem_nhds ha (mem_singleton a)) (singleton_subset_iff.mpr ha)
  have hb : interior (frontier I) = ∅ := by
    rw [← frontier_compl]
    exact interior_frontier ho.isClosed_compl
  have hu := iff_empty_interior.mp h (frontier I \ {x})
    (eq_empty_of_subset_empty ((interior_mono sdiff_subset).trans hb.le))
  refine ⟨_, hu.isOpen_compl.mem_nhds (by simp), ?_⟩
  intro S K hk hsk hsu hx hs
  have iso (y : X) (hy : y ∈ S) (hne : y ≠ x) : IsOpen ({y} : Set X) := by
    by_contra hn
    have hyc : y ∉ closure I := fun hm ↦ hsu hy
      ⟨by rw [ho.frontier_eq]; exact ⟨hm, hn⟩, hne⟩
    let F := (S \ I) \ {y}
    have hi : ∀ z ∈ F, ¬ IsOpen ({z} : Set X) := fun _ hz ↦ hz.1.2
    have hf : F.Finite := h.finite_nonisolated hk (fun _ hz ↦ hsk hz.1.1) hi
    have hc : IsClosed F := by
      simpa using hf.isClosed_biUnion (f := fun z ↦ ({z} : Set X))
        (fun z hz ↦ (h.tHalf z).resolve_left (hi z hz))
    have hyo : y ∈ (closure I ∪ F)ᶜ := fun hh ↦ hh.elim hyc fun hyf ↦ hyf.2 rfl
    have hcov : S ⊆ (closure I ∪ F)ᶜ ∪ {y}ᶜ := by
      intro z _
      by_cases he : z = y
      · exact Or.inl (he.symm ▸ hyo)
      exact Or.inr he
    obtain ⟨z, hz, hz', hzy⟩ := hs _ _ (isClosed_closure.union hc).isOpen_compl
      ((h.tHalf y).resolve_left hn).isOpen_compl hcov ⟨y, hy, hyo⟩ ⟨x, hx, hne.symm⟩
    exact hz' (.inr ⟨⟨hz, fun hi' ↦ hz' (.inl (subset_closure hi'))⟩, hzy⟩)
  intro y hy
  by_cases he : y = x
  · rw [he]
  by_contra hn
  have hcov : S ⊆ {y} ∪ (closure {y})ᶜ := by
    intro z hz
    by_cases he' : z = x
    · exact Or.inr (he'.symm ▸ (mt specializes_iff_mem_closure.mpr hn))
    by_cases hyz : z = y
    · exact Or.inl hyz
    exact Or.inr fun hm ↦ hyz
      ((specializes_iff_mem_closure.mpr hm).mem_open (iso z hz he') rfl).symm
  obtain ⟨z, _, hz, hz'⟩ := hs _ _ (iso y hy he) isClosed_closure.isOpen_compl
    hcov ⟨y, hy, rfl⟩ ⟨x, hx, mt specializes_iff_mem_closure.mpr hn⟩
  exact hz' (subset_closure hz)

/-- Every submaximal space is semilocally simply connected. -/
theorem semiSimple (h : SubmaximalSpace X) : LocalHomotopy.SemiSimple X := by
  intro x
  obtain ⟨U, hu, hs⟩ := h.small_connected x
  refine ⟨U, hu, fun p hp ↦ ?_⟩
  let S := {z : X | z ⤳ x}
  have hx : x ∈ S := specializes_refl x
  have ht : ∀ t, p t ∈ S := fun t ↦ hs (isCompact_range p.continuous) Subset.rfl
    (range_subset_iff.mpr hp) ⟨0, p.source⟩ (isPreconnected_range p.continuous) _ (mem_range_self t)
  have : HasFocalPoint S :=
    ⟨⟨⟨x, hx⟩, fun z ↦ (subtype_specializes_iff _ _).mpr z.property⟩⟩
  have : ContractibleSpace S := HasFocalPoint.contractible
  let q : Path (⟨x, hx⟩ : S) ⟨x, hx⟩ :=
    { toFun := fun t ↦ ⟨p t, ht t⟩
      continuous_toFun := p.continuous.subtype_mk _
      source' := Subtype.ext p.source
      target' := Subtype.ext p.target }
  have hc := (SimplyConnectedSpace.paths_homotopic q (Path.refl _)).map
    (⟨Subtype.val, continuous_subtypeVal⟩ : C(S, X))
  exact hc

/-- Local path connectedness forces a submaximal space to be Alexandrov. -/
theorem alexandrov [LocallyPathConnectedSpace X] (h : SubmaximalSpace X) :
    AlexandrovDiscrete X := by
  constructor
  intro 𝒰 ho
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨U, hu, hs⟩ := h.small_connected x
  obtain ⟨V, ⟨hv, hxv, hc⟩, hsub⟩ := (isOpen_isPathConnected_basis x).mem_iff.mp hu
  refine Filter.mem_of_superset (hv.mem_nhds hxv) fun y hy ↦ ?_
  obtain ⟨p, hp⟩ := hc.joinedIn x hxv y hy
  have he : y ⤳ x := hs (isCompact_range p.continuous) Subset.rfl
    ((range_subset_iff.mpr hp).trans hsub) ⟨0, p.source⟩ (isPreconnected_range p.continuous)
    y ⟨1, p.target⟩
  exact mem_sInter.mpr fun W hw ↦ he.mem_open (ho W hw) (mem_sInter.mp hx W hw)

/-- Compact neighbourhoods and local connectedness suffice for the same conclusion. -/
theorem alexandrov_of_weaklyLocallyCompact [LocallyConnectedSpace X]
    [WeaklyLocallyCompactSpace X] (h : SubmaximalSpace X) : AlexandrovDiscrete X := by
  constructor
  intro 𝒰 ho
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨K, hkc, hk⟩ := exists_compact_mem_nhds x
  obtain ⟨U, hu, hs⟩ := h.small_connected x
  obtain ⟨V, ⟨hv, hxv, hc⟩, hsub⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp (inter_mem hk hu)
  refine Filter.mem_of_superset (hv.mem_nhds hxv) fun y hy ↦ ?_
  have he := hs hkc (hsub.trans inter_subset_left) (hsub.trans inter_subset_right)
    hxv hc.isPreconnected y hy
  exact mem_sInter.mpr fun W hw ↦ he.mem_open (ho W hw) (mem_sInter.mp hx W hw)

/-- A submaximal T₁ space has only constant paths. -/
theorem totallyPathDisconnected [T1Space X] (h : SubmaximalSpace X) :
    TotallyPathDisconnectedSpace X := by
  constructor
  rintro x y ⟨p⟩
  have hp := isPreconnected_range p.continuous
  by_cases hi : ∃ z ∈ range p, IsOpen ({z} : Set X)
  · obtain ⟨z, hz, ho⟩ := hi
    have hs := hp.subset_isClopen (show IsClopen {z} from ⟨isClosed_singleton, ho⟩)
      ⟨z, hz, rfl⟩
    exact (mem_singleton_iff.mp (hs ⟨0, p.source⟩)).trans
      (mem_singleton_iff.mp (hs ⟨1, p.target⟩)).symm
  push Not at hi
  have hf := h.finite_nonisolated (isCompact_range p.continuous) Subset.rfl hi
  exact hp.isDiscrete_iff_subsingleton.mp hf.isDiscrete ⟨0, p.source⟩ ⟨1, p.target⟩

end TopologyByExample.SubmaximalSpace
