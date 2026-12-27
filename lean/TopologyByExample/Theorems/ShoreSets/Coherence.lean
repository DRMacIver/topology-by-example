/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Hereditary unicoherence under gluing at one point

If two closed sets meet in at most one point, a connected subset of their union
has connected or empty intersection with each of them. In particular hereditary
unicoherence passes to a union of two compacta meeting in at most one point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ShoreSets

variable {X : Type*} [TopologicalSpace X] {S T A B : Set X}

/-- Hereditary unicoherence for a subset of an ambient space. -/
def Coherent (S : Set X) : Prop :=
  ∀ ⦃A B : Set X⦄, A ⊆ S → B ⊆ S → IsCompact A → IsPreconnected A →
    IsCompact B → IsPreconnected B → IsPreconnected (A ∩ B)

/-- In a closed cover meeting at most at one point, connected sets meet each half
in a connected set or the empty set. -/
theorem preconnected_inter (hs : IsClosed S) (ht : IsClosed T)
    (h : (S ∩ T).Subsingleton) (ha : IsPreconnected A) (hA : A ⊆ S ∪ T) :
    IsPreconnected (A ∩ S) := by
  apply isPreconnected_closed_iff.mpr
  intro U V hu hv hc h₁ h₂
  have hcov : A ⊆ (S ∩ U) ∪ ((S ∩ V) ∪ T) := by
    intro x hx
    rcases hA hx with hx' | hx'
    · exact (hc ⟨hx, hx'⟩).elim (fun hu ↦ Or.inl ⟨hx', hu⟩)
        (fun hv ↦ Or.inr (Or.inl ⟨hx', hv⟩))
    · exact Or.inr (Or.inr hx')
  have hcov' : A ⊆ ((S ∩ U) ∪ T) ∪ (S ∩ V) := by
    intro x hx
    rcases hcov hx with h | h | h
    · exact Or.inl (Or.inl h)
    · exact Or.inr h
    · exact Or.inl (Or.inr h)
  obtain ⟨u, ⟨huA, huS⟩, huU⟩ := h₁
  obtain ⟨v, ⟨hvA, hvS⟩, hvV⟩ := h₂
  obtain ⟨x, hxA, ⟨hxS, hxU⟩, hxV | hxT⟩ := isPreconnected_closed_iff.mp ha _ _
    (hs.inter hu) ((hs.inter hv).union ht) hcov
    ⟨u, huA, huS, huU⟩ ⟨v, hvA, Or.inl ⟨hvS, hvV⟩⟩
  · exact ⟨x, ⟨hxA, hxS⟩, hxU, hxV.2⟩
  obtain ⟨y, hyA, hyU | hyT, hyS, hyV⟩ := isPreconnected_closed_iff.mp ha _ _
    ((hs.inter hu).union ht) (hs.inter hv) hcov'
    ⟨u, huA, Or.inl ⟨huS, huU⟩⟩ ⟨v, hvA, hvS, hvV⟩
  · exact ⟨y, ⟨hyA, hyS⟩, hyU.2, hyV⟩
  have he := h ⟨hxS, hxT⟩ ⟨hyS, hyT⟩
  exact ⟨x, ⟨hxA, hxS⟩, hxU, he.symm ▸ hyV⟩

/-- Hereditary unicoherence passes to a closed union with at most one common point. -/
theorem Coherent.union (hS : Coherent S) (hT : Coherent T) (hs : IsClosed S)
    (ht : IsClosed T) (h : (S ∩ T).Subsingleton) : Coherent (S ∪ T) := by
  intro A B hA hB ha pa hb pb
  have left : IsPreconnected ((A ∩ B) ∩ S) := by
    rw [show (A ∩ B) ∩ S = (A ∩ S) ∩ (B ∩ S) by ext; simp; tauto]
    exact hS inter_subset_right inter_subset_right (ha.inter_right hs)
      (preconnected_inter hs ht h pa hA) (hb.inter_right hs)
      (preconnected_inter hs ht h pb hB)
  have right : IsPreconnected ((A ∩ B) ∩ T) := by
    have h' : (T ∩ S).Subsingleton := inter_comm S T ▸ h
    have hA' : A ⊆ T ∪ S := union_comm S T ▸ hA
    have hB' : B ⊆ T ∪ S := union_comm S T ▸ hB
    rw [show (A ∩ B) ∩ T = (A ∩ T) ∩ (B ∩ T) by ext; simp; tauto]
    exact hT inter_subset_right inter_subset_right (ha.inter_right ht)
      (preconnected_inter ht hs h' pa hA') (hb.inter_right ht)
      (preconnected_inter ht hs h' pb hB')
  have he : A ∩ B = ((A ∩ B) ∩ S) ∪ ((A ∩ B) ∩ T) := by
    rw [← inter_union_distrib_left, inter_eq_self_of_subset_left
      (inter_subset_left.trans hA)]
  rcases ((A ∩ B) ∩ S).eq_empty_or_nonempty with hem | ⟨u, ⟨hua, hub⟩, hus⟩
  · rwa [he, hem, empty_union]
  rcases ((A ∩ B) ∩ T).eq_empty_or_nonempty with hem | ⟨v, ⟨hva, hvb⟩, hvt⟩
  · rwa [he, hem, union_empty]
  obtain ⟨x, hxa, hx⟩ :=
    isPreconnected_closed_iff.mp pa S T hs ht hA ⟨u, hua, hus⟩ ⟨v, hva, hvt⟩
  obtain ⟨y, hyb, hy⟩ :=
    isPreconnected_closed_iff.mp pb S T hs ht hB ⟨u, hub, hus⟩ ⟨v, hvb, hvt⟩
  have hxb : x ∈ B := (h hx hy).symm ▸ hyb
  rw [he]
  exact IsPreconnected.union x ⟨⟨hxa, hxb⟩, hx.1⟩ ⟨⟨hxa, hxb⟩, hx.2⟩ left right

/-- The continuous injective image of a closed real interval is hereditarily
unicoherent, including the degenerate case. -/
theorem coherent_interval_image [T2Space X] {g : ℝ → X} (hg : Continuous g) {a b : ℝ}
    (hi : InjOn g (Icc a b)) : Coherent (g '' Icc a b) := by
  let f : Icc a b → X := fun t ↦ g t
  have hf : IsEmbedding f :=
    ((hg.comp continuous_subtypeVal).isClosedEmbedding hi.injective).isEmbedding
  have he {L : Set X} (hl : L ⊆ g '' Icc a b) : f '' (f ⁻¹' L) = L := by
    apply image_preimage_eq_of_subset
    rintro x hx
    obtain ⟨t, ht, rfl⟩ := hl hx
    exact ⟨⟨t, ht⟩, rfl⟩
  intro A B hA hB _ pa _ pb
  have ho {L : Set X} (hl : L ⊆ g '' Icc a b) (hp : IsPreconnected L) :
      OrdConnected (Subtype.val '' (f ⁻¹' L)) := by
    apply isPreconnected_iff_ordConnected.mp
    apply IsInducing.subtypeVal.isPreconnected_image.mpr
    apply hf.isInducing.isPreconnected_image.mp
    rwa [he hl]
  rw [← he (inter_subset_left.trans hA : A ∩ B ⊆ _), preimage_inter]
  apply hf.isInducing.isPreconnected_image.mpr
  apply IsInducing.subtypeVal.isPreconnected_image.mp
  rw [image_inter Subtype.val_injective]
  exact isPreconnected_iff_ordConnected.mpr ((ho hA pa).inter (ho hB pb))

end TopologyByExample.ShoreSets
