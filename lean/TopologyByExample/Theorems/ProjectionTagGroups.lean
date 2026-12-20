/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionTag
import all TopologyByExample.Theorems.ProjectionGroups
import TopologyByExample.Spaces.Sphere
import TopologyByExample.Theorems.CompactOpenSaturatedCover

/-!
# Compact-open groups of sphere attachments

When the second summand is contractible, homeomorphisms preserve the
sphere. A compact-open test splits into two tests on the invariant closed
pieces. Restriction to each piece commutes with both group operations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter

namespace TopologyByExample.IndependentProjection.Tag

open WedgeAt HomeoGroups

section Restrict

attribute [local instance] compactOpenHomeoTopology

variable {Z A B : Type} [TopologicalSpace Z] [TopologicalSpace A] [TopologicalSpace B]
    {i : A → Z} {j : B → Z}

/-- A closed cover by two invariant subspaces with topological homeomorphism
groups gives a topological homeomorphism group on the whole space. -/
theorem closed_cover [CompactOpenHomeoGroup A] [CompactOpenHomeoGroup B]
    (hi : IsClosedEmbedding i) (hj : IsClosedEmbedding j) (hij : range i ∪ range j = univ)
    (ei : ∀ e : Z ≃ₜ Z, ∀ z, e z ∈ range i ↔ z ∈ range i)
    (ej : ∀ e : Z ≃ₜ Z, ∀ z, e z ∈ range j ↔ z ∈ range j) : CompactOpenHomeoGroup Z := by
  exact compactOpenHomeoGroup_of_saturated_cover hi.isEmbedding hj.isEmbedding hij
    (fun hk _ ↦ hi.isCompact_preimage hk) (fun hk _ ↦ hj.isCompact_preimage hk) ei ej

end Restrict

variable {X : Type} [TopologicalSpace X] {x : X} {s : S}
local notation "W" => WedgeAt S X s x

private theorem hits_left [ContractibleSpace X] (e : W ≃ₜ W) :
    ∃ a : S, e (inl a) ∉ range inr := by
  by_contra! hn
  let f : C(S, X) := ⟨fun a ↦ retractRight (e (inl a)),
    continuous_retractRight.comp (e.continuous.comp WedgeAt.continuous_inl)⟩
  let g : C(X, S) := ⟨fun y ↦ retractLeft (e.symm (inr y)),
    continuous_retractLeft.comp (e.symm.continuous.comp WedgeAt.continuous_inr)⟩
  have eq : g.comp ((ContinuousMap.id X).comp f) = ContinuousMap.id S := by
    ext1 a
    change retractLeft (e.symm (inr (retractRight (e (inl a))))) = a
    obtain ⟨y, hy⟩ := hn a
    rw [← hy, retractRight_inr, hy, Homeomorph.symm_apply_apply, retractLeft_inl]
  apply CWManifolds.sphere_not_contractible
  rw [contractible_iff_id_nullhomotopic, ← eq]
  exact ((id_nullhomotopic X).comp_left f).comp_right g

variable [T1Space X] [ContractibleSpace X]

private theorem sphere_invariant (e : W ≃ₜ W) (b : S) : e (inl b) ∈ range inl := by
  let f : S → W := fun a ↦ e (inl a)
  let U := (range (inr : X → W))ᶜ
  let V := (range (inl : S → W))ᶜ
  have hu : IsOpen U := (isClosedEmbedding_inr isClosed_singleton).isClosed_range.isOpen_compl
  have hv : IsOpen V := (isClosedEmbedding_inl isClosed_singleton).isClosed_range.isOpen_compl
  have hd : Disjoint U V := Set.disjoint_left.mpr fun z h k ↦ (parts z).elim k h
  let A := {a : S | f a ≠ glue}
  have ha : IsPreconnected A := by
    by_cases h : ∃ a, f a = glue
    · obtain ⟨a, h⟩ := h
      have inj : Function.Injective f := e.injective.comp inl_injective
      have eq : A = {a}ᶜ := by ext; simp [A, ← h, inj.eq_iff]
      rw [eq]
      simpa only [mem_singleton_iff, insert_eq_of_mem] using Sphere.isPreconnected_compl_pair a a
    have eq : A = univ := eq_univ_of_forall fun a he ↦ h ⟨a, he⟩
    have := CWManifolds.sphere_simplyConnected
    rw [eq]
    exact isPreconnected_univ
  have sub : f '' A ⊆ U ∪ V := by
    rintro _ ⟨a, ha', rfl⟩
    by_contra h
    rw [mem_union, not_or] at h
    have hm : f a ∈ range inl ∩ range inr := ⟨not_not.mp h.2, not_not.mp h.1⟩
    rw [WedgeAt.range_inl_inter_range_inr] at hm
    exact ha' hm
  obtain ⟨a, hu'⟩ := hits_left e
  have hm : (f '' A ∩ U).Nonempty :=
    ⟨_, ⟨a, fun h ↦ hu' ⟨x, inr_base.trans h.symm⟩, rfl⟩, hu'⟩
  by_contra hb
  have hb' : b ∈ A := fun h ↦ hb ⟨s, inl_base.trans h.symm⟩
  exact hd.le_bot ⟨(ha.image f (e.continuous.comp WedgeAt.continuous_inl).continuousOn
    |>.subset_left_of_subset_union hu hv hd sub hm) ⟨b, hb', rfl⟩, hb⟩


private theorem left_iff (e : W ≃ₜ W) (z : W) : e z ∈ range inl ↔ z ∈ range inl := by
  constructor
  · rintro ⟨a, ha⟩
    simpa only [ha, Homeomorph.symm_apply_apply] using sphere_invariant e.symm a
  rintro ⟨a, rfl⟩
  exact sphere_invariant e a

variable [Nontrivial X]

private theorem right_subset (e : W ≃ₜ W) (y : X) : e (inr y) ∈ range inr := by
  have hc : IsClosed ((e ∘ (inr : X → W)) ⁻¹' range inr) :=
    (isClosedEmbedding_inr isClosed_singleton).isClosed_range.preimage
      (e.continuous.comp WedgeAt.continuous_inr)
  have sub : {x}ᶜ ⊆ (e ∘ (inr : X → W)) ⁻¹' range inr := by
    intro u hu
    exact (parts (e (inr u))).resolve_left fun h ↦ by
      obtain ⟨v, hv⟩ := (left_iff e _).mp h
      exact hu (inl_eq_inr_iff.mp hv).2
  exact closure_minimal sub hc ((dense_compl_singleton x) y)

/-- Attaching a two-sphere preserves continuity of composition and inversion. -/
theorem compactOpen [CompactOpenHomeoGroup X] : CompactOpenHomeoGroup W := by
  have : CompactOpenHomeoGroup S := compact_t2_compactOpenHomeoGroup
  refine closed_cover (isClosedEmbedding_inl isClosed_singleton)
    (isClosedEmbedding_inr isClosed_singleton) WedgeAt.range_inl_union_range_inr left_iff ?_
  intro e z
  constructor
  · rintro ⟨a, ha⟩
    simpa only [ha, Homeomorph.symm_apply_apply] using right_subset e.symm a
  rintro ⟨a, rfl⟩
  exact right_subset e a

end TopologyByExample.IndependentProjection.Tag
