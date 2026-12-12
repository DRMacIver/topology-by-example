/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0058.Extension
public import Mathlib.Analysis.Convex.PathConnected

/-!
# Finite arc hulls inside dendroids

The union of the arcs from one point to finitely many others is a finite tree.
We check this using local connectedness of a quotient and the characterization
of endpoints by interior points of embedded arcs.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch18To37

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058

variable {X : Type*} [MetricSpace X]

/-- The two formulations of hereditary unicoherence agree on a dendroid. -/
theorem hereditary (hX : IsDendroid X) : HereditarilyUnicoherentSpace X := by
  intro A B hA ha hB hb
  rcases A.eq_empty_or_nonempty with rfl | h
  · simpa using ha
  rcases B.eq_empty_or_nonempty with rfl | k
  · simpa using hb
  exact hX.2.2.2 A B ⟨hA, h, ha⟩ ⟨hB, k, hb⟩

/-- A compact connected subset of a dendroid contains every arc between its points. -/
theorem arc_subset (hX : HereditarilyUnicoherentSpace X) {D : Set X}
    (hD : IsCompact D) (hc : IsConnected D) {p : I → X} (hp : IsEmbedding p)
    (ha : p 0 ∈ D) (hb : p 1 ∈ D) : range p ⊆ D := by
  have h : IsPreconnected (p ⁻¹' D) := hp.isInducing.isPreconnected_image.mp (by
    rw [image_preimage_eq_inter_range]
    exact hX _ _ hD hc.isPreconnected (isCompact_range hp.continuous)
      (isPreconnected_range hp.continuous))
  rintro _ ⟨t, rfl⟩
  exact h.ordConnected.out (show (0 : I) ∈ p ⁻¹' D from ha)
    (show (1 : I) ∈ p ⁻¹' D from hb) (show t ∈ Icc (0 : I) 1 from ⟨bot_le, le_top⟩)

private theorem singleton_extension (x : X) : SubtreeExtension {x} := by
  intro A hA _ ha
  rw [ha.nonempty.subset_singleton_iff.mp hA]
  exact extendsInto_singleton x

private theorem rooted_union (hX : HereditarilyUnicoherentSpace X)
    {ι : Type*} (a : X) (D : ι → Set X) (ha : ∀ i, a ∈ D i)
    (hd : ∀ i, IsCompact (D i)) (hc : ∀ i, IsConnected (D i))
    (he : ∀ i, SubtreeExtension (D i)) (s : Set ι) (hs : s.Finite) :
    IsCompact ({a} ∪ ⋃ i ∈ s, D i) ∧ IsConnected ({a} ∪ ⋃ i ∈ s, D i) ∧
      SubtreeExtension ({a} ∪ ⋃ i ∈ s, D i) := by
  induction s, hs using Set.Finite.induction_on with
  | empty =>
    simp only [biUnion_empty, union_empty]
    exact ⟨isCompact_singleton, isConnected_singleton, singleton_extension a⟩
  | @insert i s _ _ ih =>
    rw [biUnion_insert, union_left_comm]
    have h : (D i ∩ ({a} ∪ ⋃ j ∈ s, D j)).Nonempty := ⟨a, ha i, .inl rfl⟩
    exact ⟨(hd i).union ih.1, IsConnected.union h (hc i) ih.2.1,
      (he i).union hX ih.2.2 (hd i) ih.1 (hc i) ih.2.1⟩

private theorem locallyConnected_union {ι : Type*} [Finite ι] (p : ι → I → X)
    (hp : ∀ i, Continuous (p i)) : LocallyConnectedSpace (↥(⋃ i, range (p i))) := by
  let T := ⋃ i, range (p i)
  let : TopologicalSpace ι := ⊥
  let : DiscreteTopology ι := ⟨rfl⟩
  let : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  let q : ι × I → T := fun ⟨i, t⟩ ↦ ⟨p i t, mem_iUnion.mpr ⟨i, mem_range_self t⟩⟩
  have hq : Continuous q := continuous_prod_of_discrete_left.mpr fun i ↦
    (hp i).subtype_mk _
  have hs : Function.Surjective q := by
    intro x
    obtain ⟨i, t, ht⟩ := mem_iUnion.mp x.property
    exact ⟨(i, t), Subtype.ext ht⟩
  exact (hq.isClosedMap.isQuotientMap hq hs).isCoinducing.locallyConnectedSpace

private theorem finite_endpoints {ι : Type*} [Finite ι] (p : ι → I → X)
    (hp : ∀ i, IsEmbedding (p i) ∨ ∀ t, p i t = p i 0) :
    {x : ↥(⋃ i, range (p i)) | IsEndpointInDendroid x}.Finite := by
  let T := ⋃ i, range (p i)
  have h : (range (fun i ↦ p i 0) ∪ range (fun i ↦ p i 1)).Finite :=
    (finite_range _).union (finite_range _)
  refine (h.preimage (f := (Subtype.val : T → X)) Subtype.val_injective.injOn).subset ?_
  intro x hx
  obtain ⟨i, t, ht⟩ := mem_iUnion.mp x.property
  rcases hp i with hi | hi
  · have hsub : ∀ s, p i s ∈ T := fun s ↦ mem_iUnion.mpr ⟨i, mem_range_self s⟩
    rcases hx _ (hi.codRestrict T hsub) t (Subtype.ext ht) with rfl | rfl
    · exact .inl ⟨i, ht⟩
    · exact .inr ⟨i, ht⟩
  · exact .inl ⟨i, (hi t).symm.trans ht⟩

/-- A finite nonempty family of points in a subcontinuum of a dendroid lies on a
finite tree in that subcontinuum, with extension into each of its subcontinua. -/
theorem finite_hull (hX : IsDendroid X) {D : Set X} (hD : IsCompact D)
    (hc : IsConnected D) {ι : Type*} [Finite ι] [Nonempty ι] (b : ι → X) (hb : ∀ i, b i ∈ D) :
    ∃ T ⊆ D, IsCompact T ∧ IsFiniteTreeSpace ↥T ∧ SubtreeExtension T ∧ ∀ i, b i ∈ T := by
  obtain ⟨a, ha⟩ := hc.nonempty
  have paths : ∀ i, ∃ p : I → X, Continuous p ∧ p 0 = a ∧ p 1 = b i ∧
      (IsEmbedding p ∨ ∀ t, p t = p 0) ∧ range p ⊆ D := by
    intro i
    by_cases h : a = b i
    · exact ⟨fun _ ↦ a, continuous_const, rfl, h, .inr (fun _ ↦ rfl), by simpa⟩
    obtain ⟨p, hp⟩ := hX.2.1.exists_injective_path a (b i) h
    have he := (p.continuous.isClosedEmbedding hp).isEmbedding
    exact ⟨p, p.continuous, p.source, p.target, .inl he, arc_subset (hereditary hX) hD hc he
      (p.source.symm ▸ ha) (p.target.symm ▸ hb i)⟩
  choose p hp hp0 hp1 he hsub using paths
  let T := ⋃ i, range (p i)
  have hext : ∀ i, SubtreeExtension (range (p i)) := by
    intro i
    rcases he i with hi | hi
    · exact fun _ hs _ h ↦ extendsInto_subarc hi h hs
    · have h : range (p i) = {a} := by
        rw [show p i = fun _ ↦ a from funext fun t ↦ (hi t).trans (hp0 i)]
        exact range_const
      rw [h]
      exact singleton_extension a
  have hm : ∀ i, a ∈ range (p i) := fun i ↦ ⟨0, hp0 i⟩
  obtain ⟨i⟩ := ‹Nonempty ι›
  have h := rooted_union (hereditary hX) a (fun i ↦ range (p i)) hm
    (fun i ↦ isCompact_range (hp i)) (fun i ↦ isConnected_range (hp i)) hext univ (toFinite _)
  have h₀ : a ∈ T := mem_iUnion.mpr ⟨i, hm i⟩
  rw [biUnion_univ, union_eq_self_of_subset_left (singleton_subset_iff.mpr h₀)] at h
  refine ⟨T, iUnion_subset hsub, h.1, ⟨?_, finite_endpoints p he⟩, h.2.2, ?_⟩
  · exact ⟨isCompact_iff_compactSpace.mp h.1, inferInstance,
      isConnected_iff_connectedSpace.mp h.2.1, locallyConnected_union p hp,
      ((hereditary hX).subtype T).noSimpleClosedCurve⟩
  · exact fun j ↦ mem_iUnion.mpr ⟨j, 1, hp1 j⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0058
