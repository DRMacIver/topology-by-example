/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.Theorems.DomainTheoryCore
public import Mathlib.Topology.Sequences

/-!
# Sequential products of countable kω spaces

A sequentially closed set in the product is closed on each compact
rectangle. Around a point outside the set we construct nested compact
rectangles avoiding it. At each step both sides expand to neighborhoods
inside finitely many pieces of the determining covers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.IdealGroups

open QagtPartQ3

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem open_union {K P : ℕ → Set X}
    (hfinal : ∀ F : Set X, (∀ i, IsClosed ((Subtype.val : K i → X) ⁻¹' F)) → IsClosed F)
    (hm : Monotone P)
    (hstep : ∀ n, ∃ U, IsOpen U ∧ P n ⊆ U ∧ (⋃ i ∈ Iic n, K i) ∩ U ⊆ P (n + 1)) :
    IsOpen (⋃ n, P n) := by
  refine isClosed_compl_iff.mp (hfinal _ fun i ↦ ?_)
  rw [preimage_compl, isClosed_compl_iff]
  refine isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
  obtain ⟨n, hn⟩ := mem_iUnion.mp (show z.val ∈ ⋃ n, P n from hz)
  obtain ⟨U, hu, hsub, he⟩ := hstep (max i n)
  have hz' : z ∈ (Subtype.val : K i → X) ⁻¹' U := hsub (hm (le_max_right i n) hn)
  refine mem_of_superset ((hu.preimage continuous_subtypeVal).mem_nhds hz') fun y hy ↦ ?_
  exact mem_iUnion.mpr ⟨_, he ⟨mem_iUnion₂.mpr ⟨i, le_max_left i n, y.property⟩, hy⟩⟩

private structure Box (F : Set (X × Y)) where
  left : Set X
  right : Set Y
  hleft : IsCompact left
  hright : IsCompact right
  avoid : left ×ˢ right ⊆ Fᶜ

private theorem closed_part [Countable X] [T2Space X] {C F : Set X}
    (hc : IsCompact C) (hf : IsSeqClosed F) : IsClosed (C ∩ F) := by
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc
  have : SecondCountableTopology C :=
    secondCountableTopology_of_countable_of_locallyCompact_of_t2
  have h := hc.isClosed.isClosedEmbedding_subtypeVal.isClosedMap (Subtype.val ⁻¹' F)
    (hf.preimage continuous_subtypeVal.seqContinuous).isClosed
  rwa [Subtype.image_preimage_coe] at h

variable [Countable X] [Countable Y] [T3Space X] [T3Space Y]

private theorem enlarge {F : Set (X × Y)} (hf : IsSeqClosed F) (B : Box F)
    {K : Set X} {L : Set Y} (hk : IsCompact K) (hl : IsCompact L) :
    ∃ C : Box F, B.left ⊆ C.left ∧ B.right ⊆ C.right ∧
      (∃ U, IsOpen U ∧ B.left ⊆ U ∧ K ∩ U ⊆ C.left) ∧
      (∃ V, IsOpen V ∧ B.right ⊆ V ∧ L ∩ V ⊆ C.right) := by
  have h := closed_part ((B.hleft.union hk).prod (B.hright.union hl)) hf
  obtain ⟨U, V, hu, hv, hbu, hbv, huv⟩ :=
    generalized_tube_lemma B.hleft B.hright h.isOpen_compl
      (fun _ hp hs ↦ B.avoid hp hs.2)
  obtain ⟨u, ho, hbu', hcu⟩ := B.hleft.exists_isOpen_closure_subset
    (hu.mem_nhdsSet.mpr hbu)
  obtain ⟨v, ho', hbv', hcv⟩ := B.hright.exists_isOpen_closure_subset
    (hv.mem_nhdsSet.mpr hbv)
  refine ⟨⟨_, _, (B.hleft.union hk).inter_right isClosed_closure,
    (B.hright.union hl).inter_right isClosed_closure, ?_⟩,
    fun _ hx ↦ ⟨Or.inl hx, subset_closure (hbu' hx)⟩,
    fun _ hy ↦ ⟨Or.inl hy, subset_closure (hbv' hy)⟩,
    ⟨u, ho, hbu', fun _ hx ↦ ⟨Or.inr hx.1, subset_closure hx.2⟩⟩,
    ⟨v, ho', hbv', fun _ hy ↦ ⟨Or.inr hy.1, subset_closure hy.2⟩⟩⟩
  exact fun _ hp hs ↦ huv ⟨hcu hp.1.2, hcv hp.2.2⟩ ⟨⟨hp.1.1, hp.2.1⟩, hs⟩

/-- The product of countable regular Hausdorff kω spaces is sequential. -/
theorem komega_product (hx : IsKOmegaSpace X) (hy : IsKOmegaSpace Y) :
    SequentialSpace (X × Y) := by
  obtain ⟨K, hk, _, hK⟩ := hx
  obtain ⟨L, hl, _, hL⟩ := hy
  refine ⟨fun F hf ↦ isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_)⟩
  rintro ⟨x, y⟩ hxy
  have hK' (n : ℕ) : IsCompact (⋃ i ∈ Iic n, K i) :=
    (finite_Iic n).isCompact_biUnion fun i _ ↦ hk i
  have hL' (n : ℕ) : IsCompact (⋃ i ∈ Iic n, L i) :=
    (finite_Iic n).isCompact_biUnion fun i _ ↦ hl i
  choose nextBox hn using fun n B ↦ enlarge hf B (hK' n) (hL' n)
  let init : Box F := ⟨{x}, {y}, isCompact_singleton, isCompact_singleton, by
    rintro ⟨a, b⟩ ⟨ha, hb⟩
    rw [show a = x from ha, show b = y from hb]
    exact hxy⟩
  let Z : ℕ → Box F := Nat.rec init nextBox
  have hm : Monotone (fun n ↦ (Z n).left) := monotone_nat_of_le_succ fun n ↦ (hn n (Z n)).1
  have hm' : Monotone (fun n ↦ (Z n).right) :=
    monotone_nat_of_le_succ fun n ↦ (hn n (Z n)).2.1
  have hu := open_union hK hm fun n ↦ (hn n (Z n)).2.2.1
  have hv := open_union hL hm' fun n ↦ (hn n (Z n)).2.2.2
  have hmem : (x, y) ∈ (⋃ n, (Z n).left) ×ˢ (⋃ n, (Z n).right) :=
    ⟨mem_iUnion.mpr ⟨0, mem_singleton x⟩, mem_iUnion.mpr ⟨0, mem_singleton y⟩⟩
  refine mem_of_superset ((hu.prod hv).mem_nhds hmem) fun p hp ↦ ?_
  obtain ⟨n, han⟩ := mem_iUnion.mp hp.1
  obtain ⟨m, hbm⟩ := mem_iUnion.mp hp.2
  exact (Z (max n m)).avoid ⟨hm (le_max_left n m) han, hm' (le_max_right n m) hbm⟩

/-- A metrizable or kω classification rules out a nonsequential square. -/
theorem op239
    (h : ∀ (G : Type) [Group G] [TopologicalSpace G], Countable G → IsTopologicalGroup G →
      T2Space G → SequentialSpace G → MetrizableSpace G ∨ IsKOmegaSpace G) :
    ¬ HrusakShibakovCountableNonFrechetSeqGroupNonSeqSquare := by
  rintro ⟨G, _, _, hc, hg, ht, hs, hn, hp⟩
  rcases h G hc hg ht hs with hm | hk
  · exact hn inferInstance
  exact hp (komega_product hk hk)

end TopologyByExample.OpenProblems.Resolved.IdealGroups
