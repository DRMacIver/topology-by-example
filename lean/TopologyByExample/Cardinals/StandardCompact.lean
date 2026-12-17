/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Cardinals.TinyBundle004
public import TopologyByExample.Cardinals.Operators
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Weight from networks and local bases

A separating family of pairs of disjoint open sets yields a base of the
same infinite size on any compact Hausdorff space. A network supplies
such a family, so network weight coincides with weight. This recovers
the weight of the one-point compactification.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.Cardinals.Standard

variable {X Y I : Type u} [TopologicalSpace X] [TopologicalSpace Y] {κ : Cardinal.{u}}

/-- Weight cannot increase under passage to an embedded space. -/
theorem weight_le_of_embedding {f : X → Y} (hf : IsEmbedding f) : weight X ≤ weight Y :=
  (weight_homeomorph hf.toHomeomorph).trans_le (weight_subtype_le _)

/-- A union of small bases on open subspaces gives a small base. -/
theorem weight_le_of_open_cover (hk : ℵ₀ ≤ κ) (hi : #I ≤ κ)
    (U : I → Set X) (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i)
    (hw : ∀ i, weight (U i) ≤ κ) : weight X ≤ κ := by
  choose B hb hs using fun i ↦ (weight_le_iff hk).mp (hw i)
  rw [weight_le_iff hk]
  refine ⟨_, isTopologicalBasis_of_cover ho (iUnion_eq_univ_iff.mpr hc) hb, ?_⟩
  exact (mk_iUnion_le _).trans ((mul_le_mul' hi (ciSup_le' fun i ↦
    mk_image_le.trans (hs i))).trans_eq (mul_eq_self hk))

/-- In a compact space the first members of a separating family of pairs
of disjoint open sets form a subbase. -/
theorem weight_le_of_separating_pairs [CompactSpace X] (hk : ℵ₀ ≤ κ) (hi : #I ≤ κ)
    (U V : I → Set X) (ho : ∀ i, IsOpen (U i) ∧ IsOpen (V i) ∧ Disjoint (U i) (V i))
    (hs : ∀ x y : X, x ≠ y → ∃ i, x ∈ U i ∧ y ∈ V i) : weight X ≤ κ := by
  let B (s : Finset I) := ⋂ i ∈ s, U i
  rw [weight_le_iff hk]
  refine ⟨range B, ?_, mk_range_le.trans ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨s, rfl⟩
      exact isOpen_biInter_finset fun i _ ↦ (ho i).1
    intro x W hx hw
    let J := {i : I // x ∈ U i}
    have hcov : Wᶜ ⊆ ⋃ j : J, V j.val := by
      intro y hy
      obtain ⟨i, hu, hv⟩ := hs x y (fun e ↦ hy (e ▸ hx))
      exact mem_iUnion.mpr ⟨⟨i, hu⟩, hv⟩
    obtain ⟨t, ht⟩ := hw.isClosed_compl.isCompact.elim_finite_subcover _
      (fun j : J ↦ (ho j.val).2.1) hcov
    classical
    refine ⟨B (t.image Subtype.val), mem_range_self _, ?_, ?_⟩
    · refine mem_iInter₂.mpr fun i hi ↦ ?_
      obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hi
      exact j.property
    · intro y hy
      by_contra hn
      obtain ⟨j, hj, hv⟩ := mem_iUnion₂.mp (ht hn)
      exact Set.disjoint_left.mp (ho j.val).2.2
        (mem_iInter₂.mp hy _ (Finset.mem_image_of_mem _ hj)) hv
  · rcases finite_or_infinite I with h | h
    · exact (mk_le_aleph0 (α := Finset I)).trans hk
    · exact (mk_finset_of_infinite I).trans_le hi

/-- A compact Hausdorff space has weight at most its network weight. -/
theorem weight_le_networkWeight_of_compact (X : Type u) [TopologicalSpace X]
    [CompactSpace X] [T2Space X] : weight X ≤ networkWeight X := by
  obtain ⟨N, hn, hs⟩ := exists_network_mk_le_networkWeight X
  let P (p : N × N) (U V : Set X) :=
    IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ p.1.val ⊆ U ∧ p.2.val ⊆ V
  let I := {p : N × N // ∃ U V, P p U V}
  choose U V h using fun i : I ↦ i.property
  have hκ := aleph0_le_networkWeight X
  refine weight_le_of_separating_pairs hκ ?_ U V
    (fun i ↦ ⟨(h i).1, (h i).2.1, (h i).2.2.1⟩) ?_
  · refine (mk_subtype_le _).trans ?_
    rw [mk_prod, lift_id]
    exact (mul_le_mul' hs hs).trans_eq (mul_eq_self hκ)
  · intro x y hxy
    obtain ⟨A, B, ha, hb, hx, hy, hd⟩ := t2_separation hxy
    obtain ⟨a, hna, hxa, haA⟩ := hn x A ha hx
    obtain ⟨b, hnb, hyb, hbB⟩ := hn y B hb hy
    let i : I := ⟨(⟨a, hna⟩, ⟨b, hnb⟩), A, B, ha, hb, hd, haA, hbB⟩
    exact ⟨i, (h i).2.2.2.1 hxa, (h i).2.2.2.2 hyb⟩

/-- In compact Hausdorff spaces weight and network weight coincide. -/
theorem weight_eq_networkWeight_of_compact (X : Type u) [TopologicalSpace X]
    [CompactSpace X] [T2Space X] : weight X = networkWeight X :=
  le_antisymm (weight_le_networkWeight_of_compact X) (networkWeight_le_weight X)

/-- Adjoining the point at infinity does not increase the network weight. -/
theorem networkWeight_onePoint_le (X : Type u) [TopologicalSpace X] :
    networkWeight (OnePoint X) ≤ networkWeight X := by
  obtain ⟨N, hn, hs⟩ := exists_network_mk_le_networkWeight X
  have hκ := aleph0_le_networkWeight X
  rw [networkWeight_le_iff hκ]
  refine ⟨(image OnePoint.some '' N) ∪ {{OnePoint.infty}}, ?_, ?_⟩
  · rintro (_ | x) U ho hx
    · exact ⟨_, Or.inr rfl, rfl, singleton_subset_iff.mpr hx⟩
    · obtain ⟨A, ha, hxa, hs⟩ := hn x _ (ho.preimage OnePoint.continuous_coe) hx
      exact ⟨_, Or.inl (mem_image_of_mem _ ha), mem_image_of_mem _ hxa, image_subset_iff.mpr hs⟩
  · exact (mk_union_le _ _).trans ((add_le_add (mk_image_le.trans hs)
      ((le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans hκ)).trans_eq
      (add_eq_self hκ))

/-- One-point compactification does not increase weight in the locally compact Hausdorff case. -/
theorem weight_onePoint_le (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X]
    [T2Space X] : weight (OnePoint X) ≤ weight X :=
  (weight_le_networkWeight_of_compact _).trans
    ((networkWeight_onePoint_le X).trans (networkWeight_le_weight X))

/-- The original space embeds in the compactification, giving equality. -/
theorem weight_onePoint (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X]
    [T2Space X] : weight (OnePoint X) = weight X :=
  le_antisymm (weight_onePoint_le X)
    (weight_le_of_embedding OnePoint.isOpenEmbedding_coe.isEmbedding)

/-- Choose a point in each local π-base element from any prescribed dense range. -/
theorem exists_small_accumulating_image {f : I → X} (hf : DenseRange f) (x : X) :
    ∃ S : Set I, #S ≤ piCharacter X ∧ x ∈ closure (f '' S) := by
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ :=
    (piCharacter_le_iff (aleph0_le_piCharacter X)).mp le_rfl x
  have hex (b : B) : ∃ i, f i ∈ b.val := by
    obtain ⟨_, ⟨i, rfl⟩, h⟩ :=
      (show Dense (range f) from hf).exists_mem_open (ho _ b.property).1 (ho _ b.property).2
    exact ⟨i, h⟩
  choose g hg using hex
  refine ⟨range g, mk_range_le.trans hb, mem_closure_iff.mpr ?_⟩
  intro U hu hx
  obtain ⟨b, h, hs⟩ := hr _ hu hx
  exact ⟨_, hs (hg ⟨b, h⟩), mem_image_of_mem _ (mem_range_self _)⟩

/-- If every countable subset lies in a compact closed set, infinity in
the one-point compactification has uncountable π-character. -/
theorem aleph_one_le_piCharacter_onePoint (X : Type u) [TopologicalSpace X] [NoncompactSpace X]
    (h : ∀ S : Set X, S.Countable → ∃ K : Set X, IsClosed K ∧ IsCompact K ∧ S ⊆ K) :
    ℵ₁ ≤ piCharacter (OnePoint X) := by
  rw [aleph_one_le_iff]
  by_contra! hc
  obtain ⟨S, hs, hx⟩ := exists_small_accumulating_image OnePoint.denseRange_coe
    (OnePoint.infty : OnePoint X)
  obtain ⟨K, hk, hkc, hsk⟩ := h _ (le_aleph0_iff_set_countable.mp (hs.trans hc))
  have ho := OnePoint.isOpen_compl_image_coe.mpr ⟨hk, hkc⟩
  obtain ⟨_, hn, hm⟩ := mem_closure_iff.mp hx _ ho (by simp)
  exact hn (image_mono hsk hm)

assert_standard_axioms weight_onePoint
assert_standard_axioms aleph_one_le_piCharacter_onePoint

end TopologyByExample.Cardinals.Standard
