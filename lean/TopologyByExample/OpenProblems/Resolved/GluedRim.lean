/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GluedCut
import Mathlib.Tactic

/-!
# Large inductive dimension one for rims in spaces with glued blocks

A closed set in a space with glued blocks, whose parts in the base and in the blocks have large
inductive dimension at most one, has this property as well, provided that in almost all blocks each
partition of the part in the base can be lifted to a partition of the part in the block.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved

open ClosedUnions

/-- Partitions of a set `F` in `B` can be lifted to partitions of a set `H` along `g`. -/
def Lifts {B P : Type} [TopologicalSpace B] [TopologicalSpace P] (g : P → B) (F : Set B)
    (H : Set P) : Prop :=
  ∀ R R' : Set B, IsClosed R → IsClosed R' → F ⊆ R ∪ R' → Cut 1 (F ∩ (R ∩ R')) →
    ∃ Q Q' : Set P, IsClosed Q ∧ IsClosed Q' ∧ Q ⊆ g ⁻¹' R ∧ Q' ⊆ g ⁻¹' R' ∧ H ⊆ Q ∪ Q' ∧
      Cut 1 (H ∩ (Q ∩ Q'))

theorem Lifts.of_cut_one {B P : Type} [TopologicalSpace B] [TopologicalSpace P] {g : P → B}
    (hg : Continuous g) {F : Set B} {H : Set P} (hH : Cut 1 H) (hHF : H ⊆ g ⁻¹' F) :
    Lifts g F H := fun R R' hR hR' h _ ↦
  ⟨g ⁻¹' R, g ⁻¹' R', hR.preimage hg, hR'.preimage hg, subset_rfl, subset_rfl,
    fun _ hp ↦ h (hHF hp), hH.mono inter_subset_left⟩

namespace Glued

open Attach

variable {B : Type} {ι : Type} {P : ι → Type} {g : ∀ i, P i → B} {M : ∀ i, Set (P i)}
  [TopologicalSpace B] [∀ i, TopologicalSpace (P i)] [CompactSpace B] [T2Space B]
  [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)]

theorem cut_two_rim (hg : ∀ i, Continuous (g i)) (hM : ∀ i, IsClosed (M i)) {F : Set B}
    (hF : IsClosed F) (hF2 : Cut 2 F) {H : ∀ i, Set (P i)} (hH : ∀ i, IsClosed (H i))
    (hH2 : ∀ i, Cut 2 (H i)) (hMs : ∀ i, (M i ∩ H i).Subsingleton)
    (hMF : ∀ i, ∀ p ∈ M i ∩ H i, g i p ∈ F) (E : Finset ι) (hHF : ∀ i ∉ E, H i ⊆ g i ⁻¹' F)
    (hs : ∀ i ∉ E, Lifts (g i) F (H i)) : Cut 2 (pt g M '' F ∪ ⋃ i, blk g M i '' H i) := by
  classical
  have := compactSpace (M := M) hg
  have := t2Space hg hM
  intro A A' hA hA' hAA
  obtain ⟨N₀, K, K', hK, hK', hKK, h1, h1', h2, h2'⟩ := exists_finset hg hA hA' hAA
  let N := N₀ ∪ E
  obtain ⟨R, R', hR, hR', hRR, hRK, hRK', hc⟩ := hF2 K K' hK hK' hKK
  have key : ∀ i, ∃ Q Q' : Set (P i), IsClosed Q ∧ IsClosed Q' ∧ H i ⊆ Q ∪ Q' ∧
      Q ⊆ H i ∧ Q' ⊆ H i ∧ (∀ p ∈ M i, p ∈ Q → g i p ∈ R ∩ F) ∧
      (∀ p ∈ M i, p ∈ Q' → g i p ∈ R' ∩ F) ∧ (∀ p ∈ Q, blk g M i p ∉ A') ∧
        (∀ p ∈ Q', blk g M i p ∉ A) ∧ Cut 1 (Q ∩ Q') ∧
          (i ∉ N → Q ⊆ g i ⁻¹' (R ∩ F) ∧ Q' ⊆ g i ⁻¹' (R' ∩ F)) := by
    intro i
    by_cases hi : i ∈ N
    · have hMA {p} (hp : p ∈ M i) (h : blk g M i p ∈ A) : g i p ∈ K := h1 (by
        rw [blk_seam hp] at h
        exact h)
      have hMA' {p} (hp : p ∈ M i) (h : blk g M i p ∈ A') : g i p ∈ K' := h1' (by
        rw [blk_seam hp] at h
        exact h)
      let D := M i ∩ H i ∩ g i ⁻¹' R
      let D' := (M i ∩ H i) \ g i ⁻¹' R
      have hD : IsClosed D := ((hMs i).anti inter_subset_left).isClosed
      have hD' : IsClosed D' := ((hMs i).anti sdiff_subset).isClosed
      obtain ⟨Q, Q', hQ, hQ', hQQ, h3, h4, h5⟩ := hH2 i (blk g M i ⁻¹' A ∪ D)
        (blk g M i ⁻¹' A' ∪ D') ((hA.preimage (continuous_blk hg i)).union hD)
        ((hA'.preimage (continuous_blk hg i)).union hD') (by
          refine disjoint_left.2 ?_
          rintro p (hp | hp) (hp' | hp')
          · exact hAA.le_bot ⟨hp, hp'⟩
          · exact ((hRR (hMF i p hp'.1)).resolve_left hp'.2 |> fun h ↦
              hRK'.le_bot ⟨h, hMA hp'.1.1 hp⟩)
          · exact hRK.le_bot ⟨hp.2, hMA' hp.1.1 hp'⟩
          · exact hp'.2 hp.2)
      refine ⟨Q ∩ H i, Q' ∩ H i, hQ.inter (hH i), hQ'.inter (hH i), fun p hp ↦
        (hQQ hp).imp (fun h ↦ ⟨h, hp⟩) fun h ↦ ⟨h, hp⟩, inter_subset_right, inter_subset_right,
        fun p hpM hp ↦ ⟨?_, hMF i p ⟨hpM, hp.2⟩⟩, fun p hpM hp ↦ ⟨?_, hMF i p ⟨hpM, hp.2⟩⟩,
        fun p hp h ↦ h3.le_bot ⟨hp.1, .inl h⟩, fun p hp h ↦ h4.le_bot ⟨hp.1, .inl h⟩,
        h5.mono fun p hp ↦ ⟨hp.1.2, hp.1.1, hp.2.1⟩, fun h ↦ (h hi).elim⟩
      · by_contra h
        exact h3.le_bot ⟨hp.1, .inr ⟨⟨hpM, hp.2⟩, h⟩⟩
      · exact (hRR (hMF i p ⟨hpM, hp.2⟩)).resolve_left fun h ↦
          h4.le_bot ⟨hp.1, .inr ⟨⟨hpM, hp.2⟩, h⟩⟩
    · have hiE : i ∉ E := fun h ↦ hi (Finset.mem_union_right _ h)
      have hiN : i ∉ N₀ := fun h ↦ hi (Finset.mem_union_left _ h)
      obtain ⟨Q, Q', hQ, hQ', h3, h4, h5, h6⟩ := hs i hiE R R' hR hR' hRR hc
      have h7 := hHF i hiE
      exact ⟨Q ∩ H i, Q' ∩ H i, hQ.inter (hH i), hQ'.inter (hH i), fun p hp ↦
        (h5 hp).imp (fun h ↦ ⟨h, hp⟩) fun h ↦ ⟨h, hp⟩, inter_subset_right, inter_subset_right,
        fun p _ hp ↦ ⟨h3 hp.1, h7 hp.2⟩, fun p _ hp ↦ ⟨h4 hp.1, h7 hp.2⟩,
        fun p hp h ↦ hRK.le_bot ⟨h3 hp.1, h2' i hiN p h⟩,
        fun p hp h ↦ hRK'.le_bot ⟨h4 hp.1, h2 i hiN p h⟩,
        h6.mono fun p hp ↦ ⟨hp.1.2, hp.1.1, hp.2.1⟩, fun _ ↦
          ⟨fun p hp ↦ ⟨h3 hp.1, h7 hp.2⟩, fun p hp ↦ ⟨h4 hp.1, h7 hp.2⟩⟩⟩
  choose Q Q' hQ hQ' hQQ hQH hQH' hQM hQM' hQA hQA' hQc hQN using key
  have hT := isClosed_union (M := M) hg hM (hR.inter hF) hQ N fun i hi ↦ (hQN i hi).1
  have hT' := isClosed_union (M := M) hg hM (hR'.inter hF) hQ' N fun i hi ↦ (hQN i hi).2
  refine ⟨_, _, hT, hT', ?_, ?_, ?_, ?_⟩
  · rintro x (⟨b, hb, rfl⟩ | hx)
    · exact (hRR hb).imp (fun h ↦ .inl ⟨b, ⟨h, hb⟩, rfl⟩) fun h ↦ .inl ⟨b, ⟨h, hb⟩, rfl⟩
    · obtain ⟨i, p, hp, rfl⟩ := mem_iUnion.1 hx
      exact (hQQ i hp).imp (fun h ↦ .inr (mem_iUnion.2 ⟨i, p, h, rfl⟩))
        fun h ↦ .inr (mem_iUnion.2 ⟨i, p, h, rfl⟩)
  · refine disjoint_left.2 ?_
    rintro _ (⟨b, hb, rfl⟩ | hx) h
    · exact hRK.le_bot ⟨hb.1, h1' h⟩
    · obtain ⟨i, p, hp, rfl⟩ := mem_iUnion.1 hx
      exact hQA i p hp h
  · refine disjoint_left.2 ?_
    rintro _ (⟨b, hb, rfl⟩ | hx) h
    · exact hRK'.le_bot ⟨hb.1, h1 h⟩
    · obtain ⟨i, p, hp, rfl⟩ := mem_iUnion.1 hx
      exact hQA' i p hp h
  · refine Cut.mono (cut_one hg hM (hT.inter hT') (hc.mono ?_)
      (fun i ↦ (hQ i).inter (hQ' i)) hQc ?_) inter_subset_right
    · rintro b ⟨hb, hb'⟩
      have h3 := pt_mem_union hQM hb
      exact ⟨h3.2, h3.1, (pt_mem_union hQM' hb').1⟩
    · rintro i p hp ⟨h, h'⟩
      exact ⟨blk_mem_union hp h, blk_mem_union hp h'⟩

/-- The criterion for spaces with attached blocks. -/
theorem cut_two_attached (hg : ∀ i, Continuous (g i)) {Y : Set (Space g)} (hY : IsClosed Y)
    (hF2 : Cut 2 (base g ⁻¹' Y)) (hH2 : ∀ i, Cut 2 (block g i ⁻¹' Y)) (E : Finset ι)
    (hHF : ∀ i ∉ E, block g i ⁻¹' Y ⊆ g i ⁻¹' (base g ⁻¹' Y))
    (hs : ∀ i ∉ E, Lifts (g i) (base g ⁻¹' Y) (block g i ⁻¹' Y)) : Cut 2 Y := by
  let M : ∀ i, Set (P i) := fun _ ↦ ∅
  have hM (i) : IsClosed (M i) := isClosed_empty
  have := Attach.compactSpace hg
  have := t2Space hg hM
  have h1 : IsClosedEmbedding (mk g M) := continuous_mk.isClosedEmbedding fun x y h ↦ by
    refine (mk_eq.1 h).elim id fun ⟨⟨h2, h3⟩, h4⟩ ↦ ?_
    rcases Attach.cases g x with ⟨b, rfl⟩ | ⟨i, p, rfl⟩
    · rcases Attach.cases g y with ⟨c, rfl⟩ | ⟨i, p, rfl⟩
      · exact congrArg (base g) h4
      · exact (block_mem_seam.1 h3).elim
    · exact (block_mem_seam.1 h2).elim
  refine Splits.cut_preimage h1 ((cut_two_rim hg hM (hY.preimage (continuous_base g)) hF2
    (fun i ↦ hY.preimage (continuous_block hg i)) hH2 (fun i ↦ by simp [M])
    (fun i p hp ↦ hp.1.elim) E hHF hs).mono ?_)
  rintro _ ⟨x, hx, rfl⟩
  rcases Attach.cases g x with ⟨b, rfl⟩ | ⟨i, p, rfl⟩
  · exact .inl ⟨b, hx, rfl⟩
  · exact .inr (mem_iUnion.2 ⟨i, p, hx, rfl⟩)

end Glued

end TopologyByExample.OpenProblems.Resolved
