/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellDimension
public import TopologyByExample.Theorems.CWNormal
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Weak infinite dimension of CW-complexes

Disjoint sums admit partitions component by component. For a countable
closed cover, give each closed piece its own infinite subsequence of pairs
and extend the chosen separations using complete normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace WeaklyInfiniteDimensionalSpace

private theorem split [WeaklyInfiniteDimensionalSpace X] (A B : ℕ → Set X)
    (h : ∀ n, IsClosed (A n) ∧ IsClosed (B n) ∧ Disjoint (A n) (B n)) :
    ∃ U V : ℕ → Set X, (∀ n, IsOpen (U n) ∧ IsOpen (V n) ∧ Disjoint (U n) (V n) ∧
      A n ⊆ U n ∧ B n ⊆ V n) ∧ ∀ x, ∃ n, x ∈ U n ∪ V n := by
  obtain ⟨L, hl, he⟩ := out A B h
  choose U V hu hv hd ha hb hc using fun n ↦ (hl n).2
  refine ⟨U, V, fun n ↦ ⟨hu n, hv n, hd n, ha n, hb n⟩, fun x ↦ ?_⟩
  by_contra! hh
  have hx : x ∈ ⋂ n, L n := mem_iInter.mpr fun n ↦ by
    by_contra hn
    exact hh n ((hc n).symm ▸ (show x ∈ (L n)ᶜ from hn))
  exact (he ▸ hx : x ∈ (∅ : Set X))

private theorem gather (A B : ℕ → Set X) (U V : ℕ → Set X)
    (ho : ∀ n, IsOpen (U n) ∧ IsOpen (V n) ∧ Disjoint (U n) (V n) ∧ A n ⊆ U n ∧ B n ⊆ V n)
    (hc : ∀ x, ∃ n, x ∈ U n ∪ V n) :
    ∃ L : ℕ → Set X, (∀ n, IsPartitionBetween (L n) (A n) (B n)) ∧ ⋂ n, L n = ∅ := by
  refine ⟨fun n ↦ (U n ∪ V n)ᶜ, fun n ↦ ?_, eq_empty_iff_forall_notMem.mpr ?_⟩
  · obtain ⟨hu, hv, hd, ha, hb⟩ := ho n
    exact ⟨(hu.union hv).isClosed_compl, _, _, hu, hv, hd, ha, hb, (compl_compl _).symm⟩
  · intro x hx
    obtain ⟨n, hn⟩ := hc x
    exact mem_iInter.mp hx n hn

private theorem strip [DiscreteTopology X] (U : X → Set Y) (h : ∀ x, IsOpen (U x)) :
    IsOpen {p : X × Y | p.2 ∈ U p.1} := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro ⟨x, y⟩ hy
  refine ⟨{x} ×ˢ U x, ?_, (isOpen_discrete _).prod (h x), rfl, hy⟩
  rintro ⟨a, b⟩ ⟨ha, hb⟩
  obtain rfl : a = x := ha
  exact hb

/-- The product with a discrete space preserves weak infinite dimension. -/
theorem discrete_prod [DiscreteTopology X] [WeaklyInfiniteDimensionalSpace Y] :
    WeaklyInfiniteDimensionalSpace (X × Y) := by
  constructor
  intro A B h
  have hc (x : X) : Continuous (Prod.mk x : Y → X × Y) := continuous_const.prodMk continuous_id
  choose U V ho hcov using fun x ↦ split (fun n ↦ Prod.mk x ⁻¹' A n) (fun n ↦ Prod.mk x ⁻¹' B n)
    fun n ↦ ⟨(h n).1.preimage (hc x), (h n).2.1.preimage (hc x), (h n).2.2.preimage _⟩
  exact gather A B (fun n ↦ {p | p.2 ∈ U p.1 n}) (fun n ↦ {p | p.2 ∈ V p.1 n})
    (fun n ↦ ⟨strip _ fun x ↦ (ho x n).1, strip _ fun x ↦ (ho x n).2.1,
      disjoint_left.mpr fun {p} hx hy ↦ disjoint_left.mp (ho p.1 n).2.2.1 hx hy,
      fun p hx ↦ (ho p.1 n).2.2.2.1 hx, fun p hx ↦ (ho p.1 n).2.2.2.2 hx⟩)
    fun p ↦ hcov p.1 p.2

private theorem extend [CompletelyNormalSpace X] {S A B : Set X} (hs : IsClosed S)
    (ha : IsClosed A) (hb : IsClosed B) (hd : Disjoint A B) {P Q : Set S}
    (hp : IsOpen P) (hq : IsOpen Q) (hpq : Disjoint P Q)
    (hap : Subtype.val ⁻¹' A ⊆ P) (hbq : Subtype.val ⁻¹' B ⊆ Q) :
    ∃ U V : Set X, (IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ A ⊆ U ∧ B ⊆ V) ∧
      ∀ x ∈ P ∪ Q, x.val ∈ U ∪ V := by
  have aux (C D : Set X) (hc : IsClosed C) (hcd : Disjoint C D) (R T : Set S)
      (ht : IsOpen T) (hrt : Disjoint R T) (hcr : Subtype.val ⁻¹' C ⊆ R)
      (hdt : Subtype.val ⁻¹' D ⊆ T) :
      Disjoint (closure (C ∪ Subtype.val '' R)) (D ∪ Subtype.val '' T) := by
    rw [closure_union, hc.closure_eq, hs.isClosedEmbedding_subtypeVal.closure_image_eq]
    refine Disjoint.union_left (Disjoint.union_right hcd ?_) (Disjoint.union_right ?_ ?_)
    · apply disjoint_left.mpr
      rintro _ hx ⟨y, hy, rfl⟩
      exact disjoint_left.mp hrt (hcr (a := y) hx) hy
    · apply disjoint_left.mpr
      rintro _ ⟨y, hy, rfl⟩ hx
      exact disjoint_left.mp (hrt.closure_left ht) hy (hdt hx)
    exact Set.disjoint_image_of_injective Subtype.val_injective (hrt.closure_left ht)
  have sep : SeparatedNhds (A ∪ Subtype.val '' P) (B ∪ Subtype.val '' Q) :=
    separatedNhds_iff_disjoint.mpr (completely_normal (aux A B ha hd P Q hq hpq hap hbq)
      (aux B A hb hd.symm Q P hp hpq.symm hbq hap).symm)
  obtain ⟨U, V, hu, hv, au, bv, duv⟩ := sep
  refine ⟨U, V, ⟨hu, hv, duv, subset_union_left.trans au, subset_union_left.trans bv⟩, ?_⟩
  rintro x (hx | hx)
  · exact .inl (au (.inr (mem_image_of_mem _ hx)))
  · exact .inr (bv (.inr (mem_image_of_mem _ hx)))

/-- In a completely normal space, weak infinite dimension passes from a
countable closed cover to the whole space. -/
theorem of_closed_cover [CompletelyNormalSpace X] (D : ℕ → Set X) (hc : univ ⊆ ⋃ k, D k)
    (hd : ∀ k, IsClosed (D k)) (hw : ∀ k, WeaklyInfiniteDimensionalSpace (D k)) :
    WeaklyInfiniteDimensionalSpace X := by
  constructor
  intro A B h
  have step (k : ℕ) : ∃ U V : ℕ → Set X, (∀ n, IsOpen (U n) ∧ IsOpen (V n) ∧
      Disjoint (U n) (V n) ∧ A (Nat.pair k n) ⊆ U n ∧ B (Nat.pair k n) ⊆ V n) ∧
      ∀ x ∈ D k, ∃ n, x ∈ U n ∪ V n := by
    let f : D k → X := Subtype.val
    have hf : Continuous f := continuous_subtypeVal
    have := hw k
    obtain ⟨P, Q, ho, he⟩ := split (fun n ↦ f ⁻¹' A (Nat.pair k n))
      (fun n ↦ f ⁻¹' B (Nat.pair k n)) fun n ↦ ⟨(h _).1.preimage hf,
        (h _).2.1.preimage hf, (h _).2.2.preimage _⟩
    choose U V hu hcov using fun n ↦ extend (hd k) (h (Nat.pair k n)).1 (h _).2.1 (h _).2.2
      (ho n).1 (ho n).2.1 (ho n).2.2.1 (ho n).2.2.2.1 (ho n).2.2.2.2
    refine ⟨U, V, hu, fun x hx ↦ ?_⟩
    obtain ⟨n, hn⟩ := he ⟨x, hx⟩
    exact ⟨n, hcov n _ hn⟩
  choose U V ho he using step
  refine gather A B (fun m ↦ U m.unpair.1 m.unpair.2) (fun m ↦ V m.unpair.1 m.unpair.2) ?_ ?_
  · intro m
    simpa only [Nat.pair_unpair] using ho m.unpair.1 m.unpair.2
  intro x
  obtain ⟨k, hx⟩ := mem_iUnion.mp (hc (mem_univ x))
  obtain ⟨n, hn⟩ := he k x hx
  exact ⟨Nat.pair k n, by simpa only [Nat.unpair_pair] using hn⟩

end WeaklyInfiniteDimensionalSpace

/-- Every CW-complex is weakly infinite-dimensional. -/
theorem CWComplexes.weaklyInfiniteDimensional [h : CWComplexSpace X] :
    WeaklyInfiniteDimensionalSpace X := by
  have : T2Space X := h.t2
  have : PerfectlyNormalSpace X := CWComplexes.cw_perfectlyNormal
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  obtain ⟨D, hd, he⟩ := CWComplexes.closed_layer_cover (X := X)
  apply WeaklyInfiniteDimensionalSpace.of_closed_cover D hd (fun k ↦ (he k).1)
  intro k
  obtain ⟨_, n, K, _, t, ht, ⟨e⟩⟩ := he k
  have : EuclideanEmbeddable K := ⟨Fin n, inferInstance, _, IsEmbedding.subtypeVal⟩
  have : CountableDimensionalSpace K := EuclideanEmbeddable.countableDimensional
  have : WeaklyInfiniteDimensionalSpace K :=
    PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional
  exact (Homeomorph.weaklyInfiniteDimensionalSpace_iff e).mp
    WeaklyInfiniteDimensionalSpace.discrete_prod

end TopologyByExample
