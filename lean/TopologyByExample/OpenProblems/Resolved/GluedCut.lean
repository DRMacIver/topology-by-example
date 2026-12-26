/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GluedBlocks
import Mathlib.Tactic

/-!
# Subsets of large inductive dimension one in a space with glued blocks

Let blocks be glued to a compact Hausdorff space `B` along countable sets, and let a closed subset
consist of `B` and of one-dimensional closed subsets of the blocks. If disjoint closed subsets of
`B` have zero-dimensional partitions which avoid a given countable set and can be extended to all
blocks, then the closed subset has large inductive dimension at most one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Glued

open Attach ClosedUnions

variable {B : Type} {ι : Type} {P : ι → Type} {g : ∀ i, P i → B} {M : ∀ i, Set (P i)}
  [TopologicalSpace B] [∀ i, TopologicalSpace (P i)] [CompactSpace B] [T2Space B]
  [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)]

/-- Disjoint closed sets have disjoint projections, except for finitely many blocks. -/
theorem exists_finset (hg : ∀ i, Continuous (g i)) {A A' : Set (Glue g M)} (hA : IsClosed A)
    (hA' : IsClosed A') (h : Disjoint A A') :
    ∃ (N : Finset ι) (K K' : Set B), IsClosed K ∧ IsClosed K' ∧ Disjoint K K' ∧
      pt g M ⁻¹' A ⊆ K ∧ pt g M ⁻¹' A' ⊆ K' ∧ (∀ i ∉ N, ∀ p, blk g M i p ∈ A → g i p ∈ K) ∧
        ∀ i ∉ N, ∀ p, blk g M i p ∈ A' → g i p ∈ K' := by
  classical
  have := Attach.compactSpace hg
  let S (A : Set (Glue g M)) (N : Finset ι) : Set (Space g) :=
    mk g M ⁻¹' A \ ⋃ i ∈ N, range (block g i)
  have hS {A} (hA : IsClosed A) (N) : IsClosed (proj g '' S A N) := by
    refine (IsClosed.isCompact ?_).image (continuous_proj g) |>.isClosed
    exact (hA.preimage continuous_mk).sdiff
      (isOpen_biUnion fun i _ ↦ (isClopen_range_block hg i).2)
  have hS1 {A : Set (Glue g M)} {b : B} (hb : pt g M b ∉ A) (hA : IsClosed A) :
      ∃ (O : Set B) (E : Finset ι), IsOpen O ∧ b ∈ O ∧
        ∀ N, E ⊆ N → Disjoint O (proj g '' S A N) := by
    obtain ⟨O, E, hO, hbO, h1, h2⟩ := exists_nhds
      (hA.isOpen_compl.preimage (continuous_mk (M := M)))
      (show base g b ∈ mk g M ⁻¹' Aᶜ from hb)
    refine ⟨O, E, hO, hbO, fun N hN ↦ disjoint_left.2 ?_⟩
    rintro _ hx ⟨x, ⟨hxA, hxN⟩, rfl⟩
    rcases Attach.cases g x with ⟨c, rfl⟩ | ⟨i, p, rfl⟩
    · exact h1 c hx hxA
    · exact h2 i (fun hi ↦ hxN (mem_biUnion (hN hi) ⟨p, rfl⟩)) p hx hxA
  have hS2 (b : B) : ∃ (O : Set B) (E : Finset ι), IsOpen O ∧ b ∈ O ∧ ∀ N, E ⊆ N →
      Disjoint O (proj g '' S A N ∩ proj g '' S A' N) := by
    by_cases hb : pt g M b ∈ A
    · obtain ⟨O, E, h1, h2, h3⟩ := hS1 (fun h' ↦ h.le_bot ⟨hb, h'⟩) hA'
      exact ⟨O, E, h1, h2, fun N hN ↦ (h3 N hN).mono_right inter_subset_right⟩
    · obtain ⟨O, E, h1, h2, h3⟩ := hS1 hb hA
      exact ⟨O, E, h1, h2, fun N hN ↦ (h3 N hN).mono_right inter_subset_left⟩
  choose O E hO hbO hOE using hS2
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover O hO fun b _ ↦ mem_iUnion.2 ⟨b, hbO b⟩
  let N := t.biUnion E
  have h1 {A : Set (Glue g M)} {b : B} (hb : pt g M b ∈ A) : b ∈ proj g '' S A N := by
    refine ⟨base g b, ⟨hb, fun h ↦ ?_⟩, rfl⟩
    obtain ⟨i, -, p, hp⟩ := mem_iUnion₂.1 h
    exact block_ne_base g _ _ _ hp
  have h2 {A : Set (Glue g M)} {i : ι} (hi : i ∉ N) {p : P i} (hp : blk g M i p ∈ A) :
      g i p ∈ proj g '' S A N := by
    refine ⟨block g i p, ⟨hp, fun h ↦ ?_⟩, rfl⟩
    obtain ⟨j, hj, q, hq⟩ := mem_iUnion₂.1 h
    exact hi (block_index g hq ▸ hj)
  refine ⟨N, _, _, hS hA N, hS hA' N, disjoint_left.2 fun b hb hb' ↦ ?_, fun b hb ↦ h1 hb,
    fun b hb ↦ h1 hb, fun i hi p hp ↦ h2 hi hp, fun i hi p hp ↦ h2 hi hp⟩
  obtain ⟨c, hc, hbc⟩ := mem_iUnion₂.1 (ht (mem_univ b))
  exact (hOE c N (Finset.subset_biUnion_of_mem E hc)).le_bot ⟨hbc, hb, hb'⟩

/-- A criterion for large inductive dimension at most one. -/
theorem cut_two (hg : ∀ i, Continuous (g i)) (hM : ∀ i, IsClosed (M i))
    (hMc : ∀ i, (M i).Countable) {H : ∀ i, Set (P i)} (hH : ∀ i, IsClosed (H i))
    (hH2 : ∀ i, Cut 2 (H i))
    (hB : ∀ K K' : Set B, IsClosed K → IsClosed K' → Disjoint K K' → ∀ D : Set B, D.Countable →
      ∃ R R' : Set B, IsClosed R ∧ IsClosed R' ∧ R ∪ R' = univ ∧ Disjoint R K' ∧ Disjoint R' K ∧
        Cut 1 (R ∩ R') ∧ Disjoint (R ∩ R') D ∧ ∀ i, ∃ Q Q' : Set (P i), IsClosed Q ∧
          IsClosed Q' ∧ Q ⊆ g i ⁻¹' R ∧ Q' ⊆ g i ⁻¹' R' ∧ H i ⊆ Q ∪ Q' ∧
            M i ∩ g i ⁻¹' R ⊆ Q ∧ M i ∩ g i ⁻¹' R' ⊆ Q' ∧ Cut 1 (H i ∩ (Q ∩ Q'))) :
    Cut 2 (range (pt g M) ∪ ⋃ i, blk g M i '' H i) := by
  classical
  have := compactSpace (M := M) hg
  have := t2Space hg hM
  intro A A' hA hA' hAA
  obtain ⟨N, K, K', hK, hK', hKK, h1, h1', h2, h2'⟩ := exists_finset hg hA hA' hAA
  obtain ⟨R, R', hR, hR', hRR, hRK, hRK', hc, hD, hP⟩ := hB K K' hK hK' hKK
    (⋃ i ∈ N, g i '' M i) (N.countable_toSet.biUnion fun i _ ↦ (hMc i).image _)
  have hRu (b : B) : b ∈ R ∨ b ∈ R' := hRR.ge (mem_univ b)
  have key : ∀ i, ∃ Q Q' : Set (P i), IsClosed Q ∧ IsClosed Q' ∧ H i ⊆ Q ∪ Q' ∧
      (∀ p ∈ M i, p ∈ Q ↔ g i p ∈ R) ∧ (∀ p ∈ M i, p ∈ Q' ↔ g i p ∈ R') ∧
      (∀ p ∈ Q, blk g M i p ∉ A') ∧ (∀ p ∈ Q', blk g M i p ∉ A) ∧ Cut 1 (H i ∩ (Q ∩ Q')) ∧
        (i ∉ N → Q ⊆ g i ⁻¹' R ∧ Q' ⊆ g i ⁻¹' R') := by
    intro i
    by_cases hi : i ∈ N
    · have hMA {p} (hp : p ∈ M i) (h : blk g M i p ∈ A) : g i p ∈ K := h1 (by
        rw [blk_seam hp] at h
        exact h)
      have hMA' {p} (hp : p ∈ M i) (h : blk g M i p ∈ A') : g i p ∈ K' := h1' (by
        rw [blk_seam hp] at h
        exact h)
      have hMR {p} (hp : p ∈ M i) (h : g i p ∈ R) (h' : g i p ∈ R') : False :=
        hD.le_bot ⟨⟨h, h'⟩, mem_biUnion hi ⟨p, hp, rfl⟩⟩
      obtain ⟨Q, Q', hQ, hQ', hQQ, h3, h4, h5⟩ := hH2 i
        (blk g M i ⁻¹' A ∪ M i ∩ g i ⁻¹' R) (blk g M i ⁻¹' A' ∪ M i ∩ g i ⁻¹' R')
        ((hA.preimage (continuous_blk hg i)).union ((hM i).inter (hR.preimage (hg i))))
        ((hA'.preimage (continuous_blk hg i)).union ((hM i).inter (hR'.preimage (hg i)))) (by
          refine disjoint_left.2 ?_
          rintro p (hp | ⟨hp, hp1⟩) (hp' | ⟨hp', hp1'⟩)
          · exact hAA.le_bot ⟨hp, hp'⟩
          · exact hRK'.le_bot ⟨hp1', hMA hp' hp⟩
          · exact hRK.le_bot ⟨hp1, hMA' hp hp'⟩
          · exact hMR hp hp1 hp1')
      have h3' {p} (hp : p ∈ Q) (h : p ∈ M i) (h' : g i p ∈ R') : False :=
        h3.le_bot ⟨hp, .inr ⟨h, h'⟩⟩
      have h4' {p} (hp : p ∈ Q') (h : p ∈ M i) (h' : g i p ∈ R) : False :=
        h4.le_bot ⟨hp, .inr ⟨h, h'⟩⟩
      refine ⟨Q ∪ M i ∩ g i ⁻¹' R, Q' ∪ M i ∩ g i ⁻¹' R',
        hQ.union ((hM i).inter (hR.preimage (hg i))),
        hQ'.union ((hM i).inter (hR'.preimage (hg i))),
        hQQ.trans (union_subset_union subset_union_left subset_union_left), fun p hp ↦ ?_,
        fun p hp ↦ ?_, ?_, ?_, h5.mono ?_, fun h ↦ (h hi).elim⟩
      · refine ⟨?_, fun h ↦ .inr ⟨hp, h⟩⟩
        rintro (h | h)
        · exact (hRu _).resolve_right (h3' h hp)
        · exact h.2
      · refine ⟨?_, fun h ↦ .inr ⟨hp, h⟩⟩
        rintro (h | h)
        · exact (hRu _).resolve_left (h4' h hp)
        · exact h.2
      · rintro p (hp | ⟨hp, hp1⟩) h
        · exact h3.le_bot ⟨hp, .inl h⟩
        · exact hRK.le_bot ⟨hp1, hMA' hp h⟩
      · rintro p (hp | ⟨hp, hp1⟩) h
        · exact h4.le_bot ⟨hp, .inl h⟩
        · exact hRK'.le_bot ⟨hp1, hMA hp h⟩
      · rintro p ⟨hpH, hp | ⟨hp, hp1⟩, hp' | ⟨hp', hp1'⟩⟩
        · exact ⟨hpH, hp, hp'⟩
        · exact (h3' hp hp' hp1').elim
        · exact (h4' hp' hp hp1).elim
        · exact (hMR hp hp1 hp1').elim
    · obtain ⟨Q, Q', hQ, hQ', h3, h4, h5, h6, h7, h8⟩ := hP i
      exact ⟨Q, Q', hQ, hQ', h5, fun p hp ↦ ⟨fun h ↦ h3 h, fun h ↦ h6 ⟨hp, h⟩⟩,
        fun p hp ↦ ⟨fun h ↦ h4 h, fun h ↦ h7 ⟨hp, h⟩⟩,
        fun p hp h ↦ hRK.le_bot ⟨h3 hp, h2' i hi p h⟩,
        fun p hp h ↦ hRK'.le_bot ⟨h4 hp, h2 i hi p h⟩, h8, fun _ ↦ ⟨h3, h4⟩⟩
  choose Q Q' hQ hQ' hQQ hQM hQM' hQA hQA' hQc hQN using key
  have hF : IsClosed (range (pt g M) ∪ ⋃ i, blk g M i '' H i) := by
    rw [← image_univ]
    exact isClosed_union hg hM isClosed_univ hH ∅ fun i _ p _ ↦ mem_univ _
  have hT := isClosed_union (M := M) hg hM hR hQ N fun i hi ↦ (hQN i hi).1
  have hT' := isClosed_union (M := M) hg hM hR' hQ' N fun i hi ↦ (hQN i hi).2
  refine ⟨_, _, hT, hT', ?_, ?_, ?_, ?_⟩
  · rintro x (⟨b, rfl⟩ | hx)
    · exact (hRu b).imp (fun h ↦ .inl ⟨b, h, rfl⟩) fun h ↦ .inl ⟨b, h, rfl⟩
    · obtain ⟨i, p, hp, rfl⟩ := mem_iUnion.1 hx
      exact (hQQ i hp).imp (fun h ↦ .inr (mem_iUnion.2 ⟨i, p, h, rfl⟩))
        fun h ↦ .inr (mem_iUnion.2 ⟨i, p, h, rfl⟩)
  · refine disjoint_left.2 ?_
    rintro _ (⟨b, hb, rfl⟩ | hx) h
    · exact hRK.le_bot ⟨hb, h1' h⟩
    · obtain ⟨i, p, hp, rfl⟩ := mem_iUnion.1 hx
      exact hQA i p hp h
  · refine disjoint_left.2 ?_
    rintro _ (⟨b, hb, rfl⟩ | hx) h
    · exact hRK'.le_bot ⟨hb, h1 h⟩
    · obtain ⟨i, p, hp, rfl⟩ := mem_iUnion.1 hx
      exact hQA' i p hp h
  · refine cut_one hg hM (hF.inter (hT.inter hT')) (hc.mono ?_)
      (fun i ↦ (hH i).inter ((hQ i).inter (hQ' i))) hQc ?_
    · rintro b ⟨-, hb, hb'⟩
      exact ⟨pt_mem_union (fun i p hp h ↦ (hQM i p hp).1 h) hb,
        pt_mem_union (fun i p hp h ↦ (hQM' i p hp).1 h) hb'⟩
    · rintro i p hp ⟨h, h', h''⟩
      rw [← image_univ] at h
      exact ⟨blk_mem_union hp h, blk_mem_union hp h', blk_mem_union hp h''⟩

end TopologyByExample.OpenProblems.Resolved.Glued
