/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0058.Hull
public import TopologyByExample.Theorems.IndecomposableContinua
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Baire.Lemmas

/-!
# Induction on compact subsets of a dendroid

A minimal compact obstruction to a property that persists on a neighborhood
and glues over connected intersections must be indecomposable. A nondegenerate
subcontinuum of a dendroid cannot be indecomposable, since it is arc connected.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace unitInterval
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058

variable {X : Type} [MetricSpace X]

private theorem not_indecomposable [CompactSpace X] [ConnectedSpace X]
    [Nontrivial X] (hpath : ∀ x y : X, Joined x y) : ¬ IndecomposableSpace X := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨B, hb, hne, hbase⟩ := exists_countable_basis X
  let : Countable B := hb
  let K (b : B) := connectedComponentIn (b.val)ᶜ x
  have hc (b : B) : IsClosed (K b) := by
    by_cases hx : x ∈ b.valᶜ
    · rw [show K b = _ from connectedComponentIn_eq_image hx]
      exact (hbase.isOpen b.property).isClosed_compl.isClosedMap_subtypeVal _
        isClosed_connectedComponent
    · rw [show K b = ∅ from connectedComponentIn_eq_empty hx]
      exact isClosed_empty
  let : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have hcov : ⋃ b, K b = univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨p⟩ := hpath x y
    have hp := h.not_surjective_of_locallyConnected p.continuous
    unfold Function.Surjective at hp
    push Not at hp
    obtain ⟨z, hz⟩ := hp
    obtain ⟨U, hu, _, hus⟩ := hbase.exists_subset_of_mem_open
      (show z ∈ (range p)ᶜ from fun ⟨t, e⟩ ↦ hz t e)
      (isCompact_range p.continuous).isClosed.isOpen_compl
    exact mem_iUnion.mpr ⟨⟨U, hu⟩, (isPreconnected_range p.continuous).subset_connectedComponentIn
      p.source_mem_range (show range p ⊆ Uᶜ from fun _ hy e ↦ hus e hy) p.target_mem_range⟩
  obtain ⟨b, hi⟩ := nonempty_interior_of_iUnion_of_closed hc hcov
  have hn : K b ≠ univ := by
    intro e
    have hem : b.val = ∅ := eq_empty_iff_forall_notMem.mpr fun y hy ↦
      connectedComponentIn_subset (b.val)ᶜ x (show y ∈ K b by rw [e]; trivial) hy
    exact hne (hem ▸ b.property)
  exact hi.ne_empty (h.interior_eq_empty (hc b).isCompact isPreconnected_connectedComponentIn hn)

private theorem split_connected (hX : IsDendroid X) {K : Set X} (hk : IsCompact K)
    (hc : IsConnected K) (hne : K.Nontrivial) :
    ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ A ∪ B = K ∧ A ≠ K ∧ B ≠ K ∧
      IsPreconnected (A ∩ B) := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let : ConnectedSpace K := isConnected_iff_connectedSpace.mp hc
  let : Nontrivial K := by
    obtain ⟨x, hx, y, hy, hxy⟩ := hne
    exact ⟨⟨⟨x, hx⟩, ⟨y, hy⟩, fun e ↦ hxy (congrArg Subtype.val e)⟩⟩
  have hpath (x y : K) : Joined x y := by
    by_cases he : x.val = y.val
    · rw [Subtype.ext he]
    obtain ⟨p, hp⟩ := hX.2.1.exists_injective_path x.val y.val he
    have hs := arc_subset (hereditary hX) hk hc (p.continuous.isClosedEmbedding hp).isEmbedding
      (p.source.symm ▸ x.property) (p.target.symm ▸ y.property)
    exact ⟨⟨⟨fun t ↦ ⟨p t, hs (mem_range_self t)⟩, p.continuous.subtype_mk _⟩,
      Subtype.ext p.source, Subtype.ext p.target⟩⟩
  have h := not_indecomposable hpath
  unfold IndecomposableSpace at h
  push Not at h
  obtain ⟨A, B, ha, hpa, hb, hpb, hu, hna, hnb⟩ := h
  have hA := ha.image continuous_subtypeVal
  have hB := hb.image continuous_subtypeVal
  have hne' (U : Set K) (hn : U ≠ univ) : Subtype.val '' U ≠ K := by
    intro he
    apply hn
    apply eq_univ_of_forall
    intro x
    obtain ⟨y, hy, e⟩ := (show x.val ∈ Subtype.val '' U from he.symm ▸ x.property)
    exact (Subtype.ext e : y = x) ▸ hy
  exact ⟨_, _, hA.isClosed, hB.isClosed, by rw [← image_union, hu, image_univ, Subtype.range_val],
    hne' A hna, hne' B hnb, hereditary hX _ _ hA
      (hpa.image _ continuous_subtypeVal.continuousOn) hB
      (hpb.image _ continuous_subtypeVal.continuousOn)⟩

private theorem split_disconnected {K : Set X} (hk : IsClosed K) (hn : ¬ IsPreconnected K) :
    ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ A ∪ B = K ∧ A ≠ K ∧ B ≠ K ∧
      IsPreconnected (A ∩ B) := by
  rw [isPreconnected_closed_iff] at hn
  push Not at hn
  obtain ⟨U, V, hu, hv, hs, ⟨x, hx, hxu⟩, ⟨y, hy, hyv⟩, he⟩ := hn
  have he := not_nonempty_iff_eq_empty.mpr he
  refine ⟨K ∩ U, K ∩ V, hk.inter hu, hk.inter hv, ?_, ?_, ?_, ?_⟩
  · rw [← inter_union_distrib_left, inter_eq_self_of_subset_left hs]
  · intro e
    exact he ⟨y, hy, (show y ∈ K ∩ U from e.symm ▸ hy).2, hyv⟩
  · intro e
    exact he ⟨x, hx, hxu, (show x ∈ K ∩ V from e.symm ▸ hx).2⟩
  · apply Set.Subsingleton.isPreconnected
    exact fun _ h ↦ (he ⟨_, h.1.1, h.1.2, h.2.2⟩).elim

/-- Induction by gluing compact pieces along preconnected intersections, for
properties persistent under small enlargement of a closed subset. -/
theorem compact_induction (hX : IsDendroid X) (D : Set X) (hD : IsClosed D)
    (P : Set X → Prop) (hsmall : ∀ K ⊆ D, K.Subsingleton → P K)
    (hpaste : ∀ A B : Set X, A ⊆ D → B ⊆ D → IsClosed A → IsClosed B →
      IsPreconnected (A ∩ B) → P A → P B → P (A ∪ B))
    (hopen : ∀ K ⊆ D, P K → ∃ U, IsOpen U ∧ K ⊆ U ∧ ∀ A ⊆ U, A ⊆ D → P A) : P D := by
  let : CompactSpace X := hX.1.1.2.1
  by_contra hn
  let S := {K | K ⊆ D ∧ IsClosed K ∧ ¬ P K}
  have chain (C : Set (Set X)) (hc : C ⊆ S) (hch : IsChain (· ⊆ ·) C) (hne : C.Nonempty) :
      ∃ L ∈ S, ∀ K ∈ C, L ⊆ K := by
    obtain ⟨K, hk⟩ := hne
    have hs : ⋂₀ C ⊆ D := (sInter_subset_of_mem hk).trans (hc hk).1
    refine ⟨⋂₀ C, ⟨hs, isClosed_sInter (fun _ h ↦ (hc h).2.1), ?_⟩,
      fun _ h ↦ sInter_subset_of_mem h⟩
    intro h
    obtain ⟨U, hu, hsu, hall⟩ := hopen _ hs h
    let : Nonempty C := ⟨⟨K, hk⟩⟩
    let T (A : C) := A.val \ U
    have ht (A : C) : IsClosed (T A) := (hc A.property).2.1.sdiff hu
    have hd : Directed (· ⊇ ·) T := by
      intro A B
      rcases hch.total A.property B.property with e | e
      · exact ⟨A, Subset.rfl, fun _ hx ↦ ⟨e hx.1, hx.2⟩⟩
      · exact ⟨B, fun _ hx ↦ ⟨e hx.1, hx.2⟩, Subset.rfl⟩
    have hne (A : C) : (T A).Nonempty := by
      have hA := hc A.property
      exact not_subset.mp (fun e ↦ hA.2.2 (hall _ e hA.1))
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      T hd hne (fun A ↦ (ht A).isCompact) ht
    exact (mem_iInter.mp hx ⟨K, hk⟩).2
      (hsu (mem_sInter.mpr fun L hl ↦ (mem_iInter.mp hx ⟨L, hl⟩).1))
  obtain ⟨K, hkd, hmin⟩ := zorn_superset_nonempty S chain D ⟨Subset.rfl, hD, hn⟩
  have hk := hmin.1.2.1
  have hnt : K.Nontrivial := not_subsingleton_iff.mp (fun h ↦ hmin.1.2.2 (hsmall _ hkd h))
  obtain ⟨A, B, ha, hb, he, hna, hnb, hpre⟩ :
      ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ A ∪ B = K ∧ A ≠ K ∧ B ≠ K ∧
        IsPreconnected (A ∩ B) := by
    by_cases hc : IsPreconnected K
    · exact split_connected hX hk.isCompact ⟨hnt.nonempty, hc⟩ hnt
    exact split_disconnected hk hc
  have good (L : Set X) (hl : IsClosed L) (hs : L ⊆ K) (hne : L ≠ K) : P L := by
    by_contra hn'
    exact hne (hs.antisymm (hmin.2 (show L ∈ S from ⟨hs.trans hkd, hl, hn'⟩) hs))
  have hak : A ⊆ K := he ▸ subset_union_left
  have hbk : B ⊆ K := he ▸ subset_union_right
  exact hmin.1.2.2 (he ▸ hpaste A B (hak.trans hkd) (hbk.trans hkd) ha hb hpre
    (good A ha hak hna) (good B hb hbk hnb))

end TopologyByExample.OpenProblems.Solutions.TbeOp0058
