/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.TinyBundle011
import all TopologyByExample.Theorems.TinyBundle011

/-!
# Joining injective paths in a P-space

An injective path can be cut short and its endpoint specialised to reach
any other point of the closure of its range. This permits splicing paths
at the last contact with this closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {x y z : X}

/-- An endpoint can be replaced by a specialisation outside the path. -/
private theorem replace_target (p : Path x y) (hp : Function.Injective p)
    (hyz : y ⤳ z) (hz : z ∉ range p) :
    ∃ q : Path x z, Function.Injective q ∧ range q ⊆ insert z (range p) := by
  classical
  let f (t : I) := if t = 1 then z else p t
  have hf : Continuous f := by
    rw [continuous_def]
    intro U hU
    by_cases h : z ∈ U
    · have he : f ⁻¹' U = p ⁻¹' U := by
        ext t
        by_cases ht : t = 1
        · subst t
          simp only [mem_preimage, f, ite_true, h, p.target, hyz.mem_open hU h]
        · simp only [mem_preimage, f, ite_eq_right ht]
      rw [he]
      exact hU.preimage p.continuous
    · have he : f ⁻¹' U = p ⁻¹' U \ {1} := by
        ext t
        by_cases ht : t = 1 <;> simp [f, ht, h]
      rw [he]
      exact (hU.preimage p.continuous).sdiff isClosed_singleton
  refine ⟨⟨⟨f, hf⟩, by simp [f], by simp [f]⟩, ?_, ?_⟩
  · change Function.Injective f
    intro s t hst
    unfold f at hst
    split_ifs at hst with hs ht ht
    · exact hs.trans ht.symm
    · exact (hz ⟨t, hst.symm⟩).elim
    · exact (hz ⟨s, hst⟩).elim
    · exact hp hst
  · rintro _ ⟨t, rfl⟩
    change f t ∈ insert z (range p)
    unfold f
    split
    · exact mem_insert _ _
    · exact mem_insert_of_mem _ (mem_range_self _)

variable [PSpace X]

/-- In a P-space every point in the closure of the path is a specialisation of
a point reached at a positive time. -/
private theorem specializes_of_mem_path_closure (p : Path x y) (hz : z ∈ closure (range p)) :
    ∃ t : I, t ≠ 0 ∧ p t ⤳ z := by
  obtain ⟨D, hD, hc, hd⟩ := (dense_compl_singleton (0 : I)).exists_countable_dense_subset
  have : Countable D := hc.to_subtype
  let C := ⋃ t : D, closure ({p t} : Set X)
  have hC : IsClosed C := by
    unfold C
    rw [← isOpen_compl_iff, compl_iUnion]
    exact PSpace.isOpen_iInter _ fun _ ↦ isClosed_closure.isOpen_compl
  have hsub : range p ⊆ C := by
    rintro _ ⟨t, rfl⟩
    have hD' : D ⊆ p ⁻¹' C :=
      fun s hs ↦ mem_iUnion.mpr ⟨⟨s, hs⟩, subset_closure rfl⟩
    exact closure_minimal hD' (hC.preimage p.continuous) (hd t)
  obtain ⟨t, ht⟩ := mem_iUnion.mp (show z ∈ C from closure_minimal hsub hC hz)
  exact ⟨t, hD t.property, specializes_iff_mem_closure.mpr ht⟩

/-- The closure of an injective path in a P-space can be reached by
injective paths from its starting point, staying inside that closure. -/
theorem PSpace.injective_path_to_closure (p : Path x y) (hp : Function.Injective p)
    (hz : z ∈ closure (range p)) (hne : x ≠ z) :
    ∃ q : Path x z, Function.Injective q ∧ range q ⊆ closure (range p) := by
  have hsub (t : I) : range (p.subpath 0 t) ⊆ range p := by
    rw [Path.range_subpath]
    exact image_subset_range _ _
  by_cases h : z ∈ range p
  · obtain ⟨t, rfl⟩ := h
    have ht : 0 ≠ t := fun he ↦ hne (p.source.symm.trans (congrArg p he))
    exact ⟨(p.subpath 0 t).cast p.source.symm rfl, injective_subpath p hp ht,
      (hsub t).trans subset_closure⟩
  obtain ⟨t, ht, hs⟩ := specializes_of_mem_path_closure p hz
  obtain ⟨q, hq, hq'⟩ := replace_target ((p.subpath 0 t).cast p.source.symm rfl)
    (injective_subpath p hp ht.symm) hs (fun he ↦ h (hsub t he))
  exact ⟨q, hq, hq'.trans (insert_subset hz ((hsub t).trans subset_closure))⟩

/-- Joining by injective paths is transitive in a P-space. -/
theorem ArcJoined.trans_of_pSpace (hxy : ArcJoined x y) (hyz : ArcJoined y z) :
    ArcJoined x z := by
  by_cases he : x = y
  · exact he.symm ▸ hyz
  by_cases he' : y = z
  · exact he' ▸ hxy
  obtain ⟨p, hp⟩ := hxy he
  obtain ⟨q, hq⟩ := hyz he'
  intro hxz
  let F := q ⁻¹' closure (range p)
  have hF : IsClosed F := isClosed_closure.preimage q.continuous
  have h₀ : 0 ∈ F := subset_closure ⟨1, p.target.trans q.source.symm⟩
  obtain ⟨a, ha⟩ := hF.isCompact.exists_isGreatest ⟨0, h₀⟩
  by_cases ha₁ : a = 1
  · have h : z ∈ closure (range p) := (ha₁ ▸ q.target : q a = z) ▸ ha.1
    obtain ⟨r, hr, -⟩ := PSpace.injective_path_to_closure p hp h hxz
    exact ⟨r, hr⟩
  let s := (q.subpath a 1).cast rfl q.target.symm
  have hs : Function.Injective s := injective_subpath q hq ha₁
  by_cases heq : x = q a
  · exact ⟨s.cast heq rfl, hs⟩
  obtain ⟨r, hr, hr'⟩ := PSpace.injective_path_to_closure p hp ha.1 heq
  refine ⟨r.trans s, injective_path_trans r s hr hs ?_⟩
  intro i j hij
  have hj : Icc.convexComb a 1 j ∈ F := show s j ∈ closure (range p) from
    hij ▸ hr' (mem_range_self i)
  have hj' : s j = q a := congrArg q
    (le_antisymm (ha.2 hj) (Icc.le_convexComb (le_top : a ≤ 1) j))
  exact ⟨hr (hij.trans (hj'.trans r.target.symm)), hs (hj'.trans s.source.symm)⟩

/-- Local injective path connectedness suffices globally in a connected P-space. -/
theorem injectivelyPathConnectedSpace_of_pSpace_preconnected_locally
    [PreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] :
    InjectivelyPathConnectedSpace X := by
  have hopen (x : X) : IsOpen {y | ArcJoined x y} := by
    rw [isOpen_iff_mem_nhds]
    intro y hy
    obtain ⟨U, ho, hu, -, hc⟩ :=
      LocallyInjectivelyPathConnectedSpace.exists_open y univ isOpen_univ trivial
    apply Filter.mem_of_superset (ho.mem_nhds hu)
    intro z hz
    have h : ArcJoined (⟨y, hu⟩ : U) ⟨z, hz⟩ := hc.exists_injective_path _ _
    exact ArcJoined.trans_of_pSpace hy (h.map continuous_subtypeVal Subtype.val_injective)
  refine ⟨fun x y ↦ ?_⟩
  let S := {z | ArcJoined x z}
  have hself (z : X) : ArcJoined z z := fun h ↦ (h rfl).elim
  have hcl : IsClopen S := by
    refine ⟨isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_), hopen x⟩
    intro z hz
    apply Filter.mem_of_superset ((hopen z).mem_nhds (hself z))
    intro w hw hxw
    exact hz (ArcJoined.trans_of_pSpace hxw (ArcJoined.symm hw))
  exact (show y ∈ S by rw [hcl.eq_univ ⟨x, hself x⟩]; trivial)

end TopologyByExample
