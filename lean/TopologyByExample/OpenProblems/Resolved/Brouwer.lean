/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.Resolved.Splits
import Mathlib.Tactic

/-!
# Brouwer's Dimensionsgrad

For closed subsets of a space we describe Brouwer's Dimensionsgrad by a recursion, in the same way
as the large inductive dimension. A partition is a cut, so the Dimensionsgrad is at most the large
inductive dimension. We also describe the dimension of closed embeddings.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Brouwer

open ClosedUnions

/-- `Dg k S` says that the Dimensionsgrad of the closed set `S` is less than `k`. -/
def Dg {X : Type} [TopologicalSpace X] : ℕ → Set X → Prop
  | 0, S => S = ∅
  | k + 1, S => ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      ∃ C : Set X, IsClosed C ∧ Disjoint C A ∧ Disjoint C B ∧
        (∀ K ⊆ S, IsCompact K → IsConnected K → (K ∩ A).Nonempty → (K ∩ B).Nonempty →
          (K ∩ C).Nonempty) ∧ Dg k (S ∩ C)

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

theorem Dg.mono {k : ℕ} : ∀ {S T : Set X}, Dg k S → T ⊆ S → Dg k T := by
  induction k with
  | zero => exact fun h hT ↦ subset_empty_iff.1 (hT.trans (h : _ = ∅).subset)
  | succ k ih =>
    intro S T h hT A B hA hB hAB
    obtain ⟨C, hC, h1, h2, h3, h4⟩ := h A B hA hB hAB
    exact ⟨C, hC, h1, h2, fun K hK ↦ h3 K (hK.trans hT), ih h4 (inter_subset_inter_left _ hT)⟩

/-- A connected set which meets both sides of a partition meets the partition. -/
theorem meets_inter {S P Q A B K : Set X} (hP : IsClosed P) (hQ : IsClosed Q) (hS : S ⊆ P ∪ Q)
    (hPB : Disjoint P B) (hQA : Disjoint Q A) (hK : K ⊆ S) (hKc : IsPreconnected K)
    (hA : (K ∩ A).Nonempty) (hB : (K ∩ B).Nonempty) : (K ∩ (P ∩ Q)).Nonempty := by
  obtain ⟨a, haK, ha⟩ := hA
  obtain ⟨b, hbK, hb⟩ := hB
  refine isPreconnected_closed_iff.1 hKc P Q hP hQ (hK.trans hS) ⟨a, haK, ?_⟩ ⟨b, hbK, ?_⟩
  · exact (hS (hK haK)).resolve_right fun h ↦ hQA.le_bot ⟨h, ha⟩
  · exact (hS (hK hbK)).resolve_left fun h ↦ hPB.le_bot ⟨h, hb⟩

/-- The Dimensionsgrad is at most the large inductive dimension. -/
theorem dg_of_cut {k : ℕ} : ∀ {S : Set X}, Cut k S → Dg k S := by
  induction k with
  | zero => exact id
  | succ k ih =>
    intro S h A B hA hB hAB
    obtain ⟨P, Q, hP, hQ, hS, hPB, hQA, hk⟩ := h A B hA hB hAB
    exact ⟨P ∩ Q, hP.inter hQ, hQA.mono_left inter_subset_right, hPB.mono_left inter_subset_left,
      fun K hK _ hKc hKA hKB ↦ meets_inter hP hQ hS hPB hQA hK hKc.isPreconnected hKA hKB, ih hk⟩

/-- A closed set of Dimensionsgrad zero contains no nondegenerate continuum. -/
theorem eq_of_dg_one [T1Space X] {S : Set X} (h : Dg 1 S) {K : Set X} (hK : K ⊆ S)
    (hKc : IsCompact K) (hKp : IsPreconnected K) {x y : X} (hx : x ∈ K) (hy : y ∈ K) : x = y := by
  by_contra hxy
  obtain ⟨C, -, -, -, h1, h2⟩ := h {x} {y} isClosed_singleton isClosed_singleton
    (disjoint_singleton.2 hxy)
  obtain ⟨z, hz, hzC⟩ := h1 K hK hKc ⟨⟨x, hx⟩, hKp⟩ ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
  exact (show S ∩ C = ∅ from h2).le ⟨hK hz, hzC⟩

theorem dg_image {f : X → Y} (hf : IsClosedEmbedding f) {k : ℕ} :
    ∀ {S : Set X}, Dg k S → Dg k (f '' S) := by
  induction k with
  | zero =>
    intro S h
    rw [show S = ∅ from h, image_empty]
    rfl
  | succ k ih =>
    intro S h A B hA hB hAB
    obtain ⟨C, hC, h1, h2, h3, h4⟩ := h _ _ (hA.preimage hf.continuous)
      (hB.preimage hf.continuous) (hAB.preimage f)
    refine ⟨f '' C, hf.isClosedMap _ hC, ?_, ?_, fun K hK hKc hKp hKA hKB ↦ ?_, ?_⟩
    · refine disjoint_left.2 ?_
      rintro _ ⟨x, hx, rfl⟩ hxA
      exact h1.le_bot ⟨hx, hxA⟩
    · refine disjoint_left.2 ?_
      rintro _ ⟨x, hx, rfl⟩ hxB
      exact h2.le_bot ⟨hx, hxB⟩
    · have hr : K ⊆ range f := hK.trans (image_subset_range _ _)
      have hi : f '' (f ⁻¹' K) = K := image_preimage_eq_of_subset hr
      have hn {A : Set Y} (hA : (K ∩ A).Nonempty) : (f ⁻¹' K ∩ f ⁻¹' A).Nonempty := by
        obtain ⟨y, hy, hyA⟩ := hA
        obtain ⟨x, rfl⟩ := hr hy
        exact ⟨x, hy, hyA⟩
      have h5 : f ⁻¹' K ⊆ S := fun x hx ↦ by
        obtain ⟨x', hx', h⟩ := hK hx
        rwa [← hf.injective h]
      have h6 : IsConnected (f ⁻¹' K) := by
        refine ⟨(hn hKA).mono inter_subset_left, ?_⟩
        rw [← hf.isInducing.isPreconnected_image, hi]
        exact hKp.isPreconnected
      obtain ⟨x, hx, hxC⟩ := h3 (f ⁻¹' K) h5 (hf.isCompact_preimage hKc) h6 (hn hKA) (hn hKB)
      exact ⟨f x, hx, x, hxC, rfl⟩
    · rw [← image_inter hf.injective]
      exact ih h4

theorem dg_preimage {f : X → Y} (hf : IsClosedEmbedding f) {k : ℕ} :
    ∀ {S : Set X}, Dg k (f '' S) → Dg k S := by
  induction k with
  | zero => exact fun h ↦ image_eq_empty.1 h
  | succ k ih =>
    intro S h A B hA hB hAB
    obtain ⟨C, hC, h1, h2, h3, h4⟩ := h _ _ (hf.isClosedMap _ hA) (hf.isClosedMap _ hB)
      ((disjoint_image_iff hf.injective).2 hAB)
    refine ⟨f ⁻¹' C, hC.preimage hf.continuous, ?_, ?_, fun K hK hKc hKp hKA hKB ↦ ?_, ih ?_⟩
    · exact disjoint_left.2 fun x hx hxA ↦ h1.le_bot ⟨hx, x, hxA, rfl⟩
    · exact disjoint_left.2 fun x hx hxB ↦ h2.le_bot ⟨hx, x, hxB, rfl⟩
    · obtain ⟨a, haK, ha⟩ := hKA
      obtain ⟨b, hbK, hb⟩ := hKB
      obtain ⟨_, ⟨x, hx, rfl⟩, hxC⟩ := h3 (f '' K) (image_mono hK) (hKc.image hf.continuous)
        (hKp.image f hf.continuous.continuousOn) ⟨f a, ⟨a, haK, rfl⟩, a, ha, rfl⟩
        ⟨f b, ⟨b, hbK, rfl⟩, b, hb, rfl⟩
      exact ⟨x, hx, hxC⟩
    · rwa [image_inter_preimage]

/-- The recursion describes the Dimensionsgrad of the catalogue. -/
theorem brouwerDgLe_iff {n : ℕ} :
    Opit2Ch57To70.BrouwerDgLe n X ↔ Dg (n + 1) (univ : Set X) := by
  constructor
  · rintro ⟨R, h, h0, h1⟩
    have key : ∀ k (S : Set X), IsClosed S → R k S → Dg k S := by
      intro k
      induction k with
      | zero => exact fun S _ hS ↦ h0 S hS
      | succ k ih =>
        intro S hS hR A B hA hB hAB
        obtain ⟨C, hC, h2, h3, h4, h5⟩ := h1 k S hR A B hA hB
          (hAB.mono inter_subset_right inter_subset_right)
        refine ⟨S ∩ C, hS.inter hC, ?_, ?_, fun K hK hKc hKp hKA hKB ↦ ?_, ?_⟩
        · exact disjoint_left.2 fun x hx hxA ↦ h2.le_bot ⟨hx, hx.1, hxA⟩
        · exact disjoint_left.2 fun x hx hxB ↦ h3.le_bot ⟨hx, hx.1, hxB⟩
        · obtain ⟨x, hx, hxC⟩ := h4 K hK hKc hKp hKA hKB
          exact ⟨x, hx, hK hx, hxC⟩
        · rw [← inter_assoc, inter_self]
          exact ih _ (hS.inter hC) h5
    exact key _ _ isClosed_univ h
  · intro h
    refine ⟨fun k S ↦ IsClosed S ∧ Dg k S, ⟨isClosed_univ, h⟩, fun S hS ↦ hS.2, ?_⟩
    rintro k S ⟨hS, hD⟩ A B hA hB hAB
    obtain ⟨C, hC, h1, h2, h3, h4⟩ := hD _ _ (hS.inter hA) (hS.inter hB) hAB
    refine ⟨C, hC, h1.mono_left inter_subset_right, h2.mono_left inter_subset_right,
      fun K hK hKc hKp hKA hKB ↦ h3 K hK hKc hKp ?_ ?_, hS.inter hC, h4⟩
    · obtain ⟨x, hx, hxA⟩ := hKA
      exact ⟨x, hx, hK hx, hxA⟩
    · obtain ⟨x, hx, hxA⟩ := hKB
      exact ⟨x, hx, hK hx, hxA⟩

/-- The union of two disjoint closed sets. -/
theorem Dg.disjoint_union {k : ℕ} : ∀ {S T : Set X}, Dg k S → Dg k T → IsClosed S → IsClosed T →
    Disjoint S T → Dg k (S ∪ T) := by
  induction k with
  | zero => exact fun h h' _ _ _ ↦ union_empty_iff.2 ⟨h, h'⟩
  | succ k ih =>
    intro S T h h' hS hT hST A B hA hB hAB
    obtain ⟨C, hC, h1, h2, h3, h4⟩ := h A B hA hB hAB
    obtain ⟨C', hC', h1', h2', h3', h4'⟩ := h' A B hA hB hAB
    refine ⟨S ∩ C ∪ T ∩ C', (hS.inter hC).union (hT.inter hC'), ?_, ?_, fun K hK hKc hKp hA hB ↦ ?_,
      ?_⟩
    · exact (h1.mono_left inter_subset_right).union_left (h1'.mono_left inter_subset_right)
    · exact (h2.mono_left inter_subset_right).union_left (h2'.mono_left inter_subset_right)
    · by_cases hKS : (K ∩ S).Nonempty
      · have hKS' : K ⊆ S := by
          by_contra hc
          obtain ⟨x, hx, hxS⟩ := not_subset.1 hc
          obtain ⟨y, -, hy, hy'⟩ := isPreconnected_closed_iff.1 hKp.isPreconnected S T hS hT hK hKS
            ⟨x, hx, (hK hx).resolve_left hxS⟩
          exact hST.le_bot ⟨hy, hy'⟩
        obtain ⟨x, hx, hxC⟩ := h3 K hKS' hKc hKp hA hB
        exact ⟨x, hx, .inl ⟨hKS' hx, hxC⟩⟩
      · have hKT : K ⊆ T := fun x hx ↦ (hK hx).resolve_left fun hxS ↦ hKS ⟨x, hx, hxS⟩
        obtain ⟨x, hx, hxC⟩ := h3' K hKT hKc hKp hA hB
        exact ⟨x, hx, .inr ⟨hKT hx, hxC⟩⟩
    · refine (ih h4 h4' (hS.inter hC) (hT.inter hC')
        (hST.mono inter_subset_left inter_subset_left)).mono ?_
      exact inter_subset_right

end TopologyByExample.OpenProblems.Resolved.Brouwer
