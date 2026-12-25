/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.AttachSplit
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Tactic

/-!
# Large inductive dimension of closed subsets of attached spaces

Let blocks be attached to a compact metrizable space `B`, such that each block is mapped to a
sequence converging to a point `c i` of `B`. A closed set `Y` has dimension at most `k` if its parts
in the blocks have, and if disjoint closed subsets of `B` have partitions which meet `Y ∩ B` in a
set of dimension at most `k - 1` and do not contain any of the points `c i` of `Y`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Filter
open TopologyByExample.OpenProblems.Resolved.ClosedUnions

namespace TopologyByExample.OpenProblems.Resolved.Attach

variable {B : Type} [TopologicalSpace B] {ι : Type} {P : ι → Type} [∀ i, TopologicalSpace (P i)]
  {g : ∀ i, P i → B} [T2Space B] [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)]

/-- A criterion for a set to be closed. -/
theorem isClosed_pieces (hg : ∀ i, Continuous (g i)) {L : Set B} {R : ∀ i, Set (P i)}
    (hR : ∀ i, IsClosed (R i)) (h : ∀ b ∉ L, ∃ (O : Set B) (E : Finset ι), IsOpen O ∧ b ∈ O ∧
      (∀ c ∈ O, c ∉ L) ∧ ∀ i ∉ E, ∀ p, g i p ∈ O → p ∉ R i) :
    IsClosed (base g '' L ∪ ⋃ i, block g i '' R i) := by
  have hb : ∀ b, base g b ∈ base g '' L ∪ ⋃ i, block g i '' R i ↔ b ∈ L := fun b ↦ by
    constructor
    · rintro (⟨c, hc, h⟩ | h)
      · exact base_injective g h ▸ hc
      · obtain ⟨i, p, -, hp⟩ := mem_iUnion.1 h
        exact (block_ne_base g i p b hp).elim
    · exact fun h ↦ Or.inl ⟨b, h, rfl⟩
  have hp : ∀ i p, block g i p ∈ base g '' L ∪ ⋃ i, block g i '' R i ↔ p ∈ R i := fun i p ↦ by
    constructor
    · rintro (⟨c, hc, h⟩ | h)
      · exact (block_ne_base g i p c h.symm).elim
      · obtain ⟨j, q, hq, h⟩ := mem_iUnion.1 h
        cases block_index g h
        exact block_injective g i h ▸ hq
    · exact fun h ↦ Or.inr (mem_iUnion.2 ⟨i, p, h, rfl⟩)
  rw [← isOpen_compl_iff, isOpen_iff hg]
  constructor
  · intro i
    convert (hR i).isOpen_compl using 1
    ext p
    exact not_congr (hp i p)
  · intro b hbL
    obtain ⟨O, E, hO, hbO, h1, h2⟩ := h b fun h' ↦ hbL ((hb b).2 h')
    exact ⟨O, E, hO, hbO, fun c hc h' ↦ h1 c hc ((hb c).1 h'),
      fun i hi p hpO h' ↦ h2 i hi p hpO ((hp i p).1 h')⟩

variable [CompactSpace B]

/-- Two closed sets which cover `Y` and have a small common part, outside finitely many blocks, are
corrected in these blocks. -/
theorem cut_of_pieces (hg : ∀ i, Continuous (g i)) {k : ℕ} {Y : Set (Space g)} (hY : IsClosed Y)
    (hP : ∀ i, Cut (k + 1) (block g i ⁻¹' Y)) {A C : Set (Space g)} (hA : IsClosed A)
    (hC : IsClosed C) (hAC : Disjoint A C) {P₀ Q₀ : Set (Space g)} (hP₀ : IsClosed P₀)
    (hQ₀ : IsClosed Q₀) (hPQ : Y ⊆ P₀ ∪ Q₀) (hPC : ∀ b, base g b ∈ P₀ → base g b ∉ C)
    (hQA : ∀ b, base g b ∈ Q₀ → base g b ∉ A) (hk : Cut k (base g ⁻¹' (Y ∩ (P₀ ∩ Q₀))))
    (hd : ∀ i p, block g i p ∈ Y → ¬ (block g i p ∈ P₀ ∧ block g i p ∈ Q₀)) :
    ∃ P Q : Set (Space g), IsClosed P ∧ IsClosed Q ∧ Y ⊆ P ∪ Q ∧ Disjoint P C ∧ Disjoint Q A ∧
      Cut k (Y ∩ (P ∩ Q)) := by
  classical
  obtain ⟨E, hE⟩ := exists_finset_of_base_subset (hP₀.inter hC).isOpen_compl
    fun b h ↦ hPC b h.1 h.2
  obtain ⟨E', hE'⟩ := exists_finset_of_base_subset (hQ₀.inter hA).isOpen_compl
    fun b h ↦ hQA b h.1 h.2
  let N := E ∪ E'
  choose K₁ K₂ hK₁ hK₂ hK h₁ h₂ hKk using fun i ↦ hP i (block g i ⁻¹' A) (block g i ⁻¹' C)
    (hA.preimage (continuous_block hg i)) (hC.preimage (continuous_block hg i))
    (hAC.preimage (block g i))
  let D : Set (Space g) := ⋃ i ∈ N, range (block g i)
  have hD : IsOpen D := isOpen_biUnion fun i _ ↦ (isClopen_range_block hg i).2
  have hcl : ∀ L : ∀ i, Set (P i), (∀ i, IsClosed (L i)) →
      IsClosed (⋃ i ∈ N, block g i '' L i) := fun L hL ↦
    isClosed_biUnion_finset fun i _ ↦ (isClosedEmbedding_block hg i).isClosedMap _ (hL i)
  have hDN : ∀ {i p}, i ∈ N → block g i p ∈ D := fun hi ↦ mem_biUnion hi ⟨_, rfl⟩
  have hYi : ∀ i, IsClosed (block g i ⁻¹' Y) := fun i ↦ hY.preimage (continuous_block hg i)
  refine ⟨(P₀ \ D) ∪ ⋃ i ∈ N, block g i '' K₁ i, (Q₀ \ D) ∪ ⋃ i ∈ N, block g i '' K₂ i,
    (hP₀.sdiff hD).union (hcl _ hK₁), (hQ₀.sdiff hD).union (hcl _ hK₂), fun z hz ↦ ?_, ?_, ?_, ?_⟩
  · by_cases hzD : z ∈ D
    · obtain ⟨i, hi, p, rfl⟩ := mem_iUnion₂.1 hzD
      exact (hK i hz).imp (fun h ↦ Or.inr (mem_biUnion hi ⟨p, h, rfl⟩))
        fun h ↦ Or.inr (mem_biUnion hi ⟨p, h, rfl⟩)
    · exact (hPQ hz).imp (fun h ↦ Or.inl ⟨h, hzD⟩) fun h ↦ Or.inl ⟨h, hzD⟩
  · rw [disjoint_left]
    rintro z (⟨hz, hzD⟩ | hz) hzC
    · rcases cases g z with ⟨b, rfl⟩ | ⟨i, p, rfl⟩
      · exact hPC b hz hzC
      · exact hE i (fun hi ↦ hzD (hDN (Finset.mem_union_left _ hi))) p ⟨hz, hzC⟩
    · obtain ⟨i, -, p, hp, rfl⟩ := mem_iUnion₂.1 hz
      exact disjoint_left.1 (h₁ i) hp hzC
  · rw [disjoint_left]
    rintro z (⟨hz, hzD⟩ | hz) hzA
    · rcases cases g z with ⟨b, rfl⟩ | ⟨i, p, rfl⟩
      · exact hQA b hz hzA
      · exact hE' i (fun hi ↦ hzD (hDN (Finset.mem_union_right _ hi))) p ⟨hz, hzA⟩
    · obtain ⟨i, -, p, hp, rfl⟩ := mem_iUnion₂.1 hz
      exact disjoint_left.1 (h₂ i) hp hzA
  · have hKc : ∀ i, IsClosed (block g i ⁻¹' Y ∩ (K₁ i ∩ K₂ i)) := fun i ↦
      (hYi i).inter ((hK₁ i).inter (hK₂ i))
    refine (Cut.disjoint_union (cut_image isClosedEmbedding_base hk)
      (cut_blocks hg hKc hKk N) ?_ (hcl _ hKc) ?_).mono ?_
    · exact isClosedEmbedding_base.isClosedMap _
        ((hY.inter (hP₀.inter hQ₀)).preimage (continuous_base g))
    · rw [disjoint_left]
      rintro _ ⟨b, -, rfl⟩ h
      obtain ⟨i, -, p, -, hp⟩ := mem_iUnion₂.1 h
      exact block_ne_base g i p b hp
    · have hsub : ∀ L : ∀ i, Set (P i), ⋃ i ∈ N, block g i '' L i ⊆ D := fun L ↦
        iUnion₂_mono fun i _ ↦ image_subset_range _ _
      rintro z ⟨hzY, ⟨hz, hzD⟩ | hz, ⟨hz', hzD'⟩ | hz'⟩
      · rcases cases g z with ⟨b, rfl⟩ | ⟨i, p, rfl⟩
        · exact Or.inl ⟨b, ⟨hzY, hz, hz'⟩, rfl⟩
        · exact (hd i p hzY ⟨hz, hz'⟩).elim
      · exact (hzD (hsub _ hz')).elim
      · exact (hzD' (hsub _ hz)).elim
      · obtain ⟨i, hi, p, hp, rfl⟩ := mem_iUnion₂.1 hz
        obtain ⟨j, -, q, hq, h⟩ := mem_iUnion₂.1 hz'
        cases block_index g h
        cases block_injective g i h
        exact Or.inr (mem_biUnion hi ⟨_, ⟨hzY, hp, hq⟩, rfl⟩)

/-- The criterion described in the introduction. -/
theorem cut_of_base [MetrizableSpace B] (hg : ∀ i, Continuous (g i)) {c : ι → B}
    (hc : ∀ i, ∀ M ∈ 𝓝 (c i), IsClopen (g i ⁻¹' M)) {k : ℕ} {Y : Set (Space g)} (hY : IsClosed Y)
    (hP : ∀ i, Cut (k + 1) (block g i ⁻¹' Y))
    (h : ∀ A C : Set B, IsClosed A → IsClosed C → Disjoint A C → ∃ P₀ Q₀ : Set B, IsClosed P₀ ∧
      IsClosed Q₀ ∧ P₀ ∪ Q₀ = univ ∧ Disjoint P₀ C ∧ Disjoint Q₀ A ∧
      Cut k (base g ⁻¹' Y ∩ (P₀ ∩ Q₀)) ∧
      ∀ i p, block g i p ∈ Y → c i ∈ P₀ ∩ Q₀ → base g (c i) ∉ Y) :
    Cut (k + 1) Y := by
  classical
  intro A C hA hC hAC
  let _ : MetricSpace B := metrizableSpaceMetric B
  obtain ⟨P₀, Q₀, hP₀, hQ₀, hPQ, hPC, hQA, hk, hlim⟩ := h (base g ⁻¹' A) (base g ⁻¹' C)
    (hA.preimage (continuous_base g)) (hC.preimage (continuous_base g)) (hAC.preimage _)
  let L := base g ⁻¹' Y
  have hL : IsClosed L := hY.preimage (continuous_base g)
  have hor : ∀ x, x ∈ P₀ ∨ x ∈ Q₀ := fun x ↦ (hPQ ▸ mem_univ x : x ∈ P₀ ∪ Q₀)
  have hT : ∀ i, ∃ T : Set (P i), IsClopen T ∧
      (∀ p ∈ T, block g i p ∈ Y → g i p ∈ P₀ ∨
        (c i ∈ P₀ ∧ ∀ l ∈ L, 2 * dist (g i p) (c i) ≤ dist l (c i))) ∧
      ∀ p ∉ T, block g i p ∈ Y → g i p ∉ P₀ := by
    intro i
    by_cases hi : ∃ p, block g i p ∈ Y
    swap
    · exact ⟨univ, isClopen_univ, fun p _ hp ↦ (hi ⟨p, hp⟩).elim, fun p hp ↦ (hp trivial).elim⟩
    obtain ⟨p₀, hp₀⟩ := hi
    by_cases h1 : c i ∈ P₀
    · by_cases h2 : c i ∈ Q₀
      · have h3 : c i ∉ L := hlim i p₀ hp₀ ⟨h1, h2⟩
        obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hL.isOpen_compl _ h3
        refine ⟨g i ⁻¹' (P₀ ∪ Metric.ball (c i) (ε / 2)), hc i _ (mem_of_superset
          (Metric.ball_mem_nhds _ (half_pos hε)) subset_union_right), fun p hp _ ↦ ?_,
          fun p hp _ h ↦ hp (Or.inl h)⟩
        refine hp.imp id fun hp ↦ ⟨h1, fun l hl ↦ ?_⟩
        have h4 : dist (g i p) (c i) < ε / 2 := hp
        have h5 : ε ≤ dist l (c i) := not_lt.1 fun h ↦ hball h hl
        linarith
      · exact ⟨g i ⁻¹' P₀, hc i _ (mem_of_superset (hQ₀.isOpen_compl.mem_nhds h2)
          fun x hx ↦ (hor x).resolve_right hx), fun p hp _ ↦ Or.inl hp, fun p hp _ ↦ hp⟩
    · exact ⟨g i ⁻¹' P₀, isClopen_compl_iff.1 (hc i P₀ᶜ (hP₀.isOpen_compl.mem_nhds h1)),
        fun p hp _ ↦ Or.inl hp, fun p hp _ ↦ hp⟩
  choose T hTc hT1 hT2 using hT
  have hYi : ∀ i, IsClosed (block g i ⁻¹' Y) := fun i ↦ hY.preimage (continuous_block hg i)
  have hout : ∀ b ∉ L, ∃ (O : Set B) (E : Finset ι), IsOpen O ∧ b ∈ O ∧ (∀ c ∈ O, c ∉ L) ∧
      ∀ i ∉ E, ∀ p, g i p ∈ O → block g i p ∉ Y := fun b hb ↦
    exists_nhds hY.isOpen_compl hb
  let P' : Set (Space g) := base g '' (L ∩ P₀) ∪ ⋃ i, block g i '' (T i ∩ block g i ⁻¹' Y)
  let Q' : Set (Space g) := base g '' (L ∩ Q₀) ∪ ⋃ i, block g i '' ((T i)ᶜ ∩ block g i ⁻¹' Y)
  have hP' : IsClosed P' := by
    refine isClosed_pieces hg (fun i ↦ (hTc i).1.inter (hYi i)) fun b hb ↦ ?_
    by_cases hbL : b ∈ L
    · have hbP : b ∉ P₀ := fun h ↦ hb ⟨hbL, h⟩
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hP₀.isOpen_compl _ hbP
      refine ⟨Metric.ball b (ε / 2), ∅, Metric.isOpen_ball, Metric.mem_ball_self (half_pos hε),
        fun x hx h ↦ hball (Metric.ball_subset_ball (by linarith) hx) h.2, fun i _ p hp h ↦ ?_⟩
      rcases hT1 i p h.1 h.2 with h1 | ⟨h1, h2⟩
      · exact hball (Metric.ball_subset_ball (by linarith) hp) h1
      · have h3 := h2 b hbL
        have h4 : dist (g i p) b < ε / 2 := hp
        have h5 := dist_triangle b (g i p) (c i)
        rw [dist_comm b (g i p)] at h5
        refine hball ?_ h1
        rw [Metric.mem_ball, dist_comm]
        linarith
    · obtain ⟨O, E, hO, hbO, h1, h2⟩ := hout b hbL
      exact ⟨O, E, hO, hbO, fun x hx h ↦ h1 x hx h.1, fun i hi p hp h ↦ h2 i hi p hp h.2⟩
  have hQ' : IsClosed Q' := by
    refine isClosed_pieces hg (fun i ↦ (hTc i).2.isClosed_compl.inter (hYi i)) fun b hb ↦ ?_
    by_cases hbL : b ∈ L
    · have hbQ : b ∉ Q₀ := fun h ↦ hb ⟨hbL, h⟩
      exact ⟨Q₀ᶜ, ∅, hQ₀.isOpen_compl, hbQ, fun x hx h ↦ hx h.2,
        fun i _ p hp h ↦ hT2 i p h.1 h.2 ((hor _).resolve_right hp)⟩
    · obtain ⟨O, E, hO, hbO, h1, h2⟩ := hout b hbL
      exact ⟨O, E, hO, hbO, fun x hx h ↦ h1 x hx h.1, fun i hi p hp h ↦ h2 i hi p hp h.2⟩
  have hbase : ∀ (S : Set B) (R : ∀ i, Set (P i)) b,
      base g b ∈ base g '' S ∪ ⋃ i, block g i '' R i → b ∈ S := by
    rintro S R b (⟨x, hx, h⟩ | h)
    · exact base_injective g h ▸ hx
    · obtain ⟨i, p, -, hp⟩ := mem_iUnion.1 h
      exact (block_ne_base g i p b hp).elim
  have hblock : ∀ (S : Set B) (R : ∀ i, Set (P i)) i p,
      block g i p ∈ base g '' S ∪ ⋃ i, block g i '' R i → p ∈ R i := by
    rintro S R i p (⟨x, hx, h⟩ | h)
    · exact (block_ne_base g i p x h.symm).elim
    · obtain ⟨j, q, hq, h⟩ := mem_iUnion.1 h
      cases block_index g h
      exact block_injective g i h ▸ hq
  refine cut_of_pieces hg hY hP hA hC hAC hP' hQ' (fun z hz ↦ ?_)
    (fun b hb ↦ disjoint_left.1 hPC (hbase _ _ b hb).2)
    (fun b hb ↦ disjoint_left.1 hQA (hbase _ _ b hb).2)
    (hk.mono fun b hb ↦ ⟨hb.1, (hbase _ _ b hb.2.1).2, (hbase _ _ b hb.2.2).2⟩)
    fun i p _ hp ↦ (hblock _ _ i p hp.2).1 (hblock _ _ i p hp.1).1
  rcases cases g z with ⟨b, rfl⟩ | ⟨i, p, rfl⟩
  · exact (hor b).imp (fun h ↦ Or.inl ⟨b, ⟨hz, h⟩, rfl⟩) fun h ↦ Or.inl ⟨b, ⟨hz, h⟩, rfl⟩
  · by_cases hp : p ∈ T i
    · exact Or.inl (Or.inr (mem_iUnion.2 ⟨i, p, ⟨hp, hz⟩, rfl⟩))
    · exact Or.inr (Or.inr (mem_iUnion.2 ⟨i, p, ⟨hp, hz⟩, rfl⟩))

end TopologyByExample.OpenProblems.Resolved.Attach
