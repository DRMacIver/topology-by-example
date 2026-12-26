/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.AttachSplit

/-!
# Cutting closed subsets of attached spaces

Let `Space g` be a compact space `B` with compact blocks attached. A subset is described by its part
in `B` and its parts in the blocks. The main lemma `exists_cut` extends a closed partition of `B` to
a closed subset of `Space g` along prescribed closed partitions of all but finitely many blocks.

The file also contains the comparison of dimensions defined by finite open covers with the
large inductive dimension: a remainder of rank `k` in the sense of Arhangel'skii's dimension, or of
its version for covers with a bounded number of members, has large inductive dimension less than
`k`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter
open TopologyByExample.OpenProblems.Resolved.ClosedUnions

namespace TopologyByExample.OpenProblems.Resolved.Attach

variable {B : Type} [TopologicalSpace B] {ι : Type} {P : ι → Type} [∀ i, TopologicalSpace (P i)]
  {g : ∀ i, P i → B}

variable (g) in
/-- The subset with a given part in `B` and given parts in the blocks. -/
def glue (Z : Set B) (L : ∀ i, Set (P i)) : Set (Space g) :=
  {z | (∃ b ∈ Z, z = base g b) ∨ ∃ i, ∃ p ∈ L i, z = block g i p}

omit [TopologicalSpace B] [∀ i, TopologicalSpace (P i)] in
@[simp] theorem base_mem_glue {Z : Set B} {L : ∀ i, Set (P i)} {b : B} :
    base g b ∈ glue g Z L ↔ b ∈ Z := by
  constructor
  · rintro (⟨c, hc, h⟩ | ⟨i, p, -, h⟩)
    · rwa [base_injective g h]
    · exact (block_ne_base g i p b h.symm).elim
  · exact fun h ↦ Or.inl ⟨b, h, rfl⟩

omit [TopologicalSpace B] [∀ i, TopologicalSpace (P i)] in
@[simp] theorem block_mem_glue {Z : Set B} {L : ∀ i, Set (P i)} {i : ι} {p : P i} :
    block g i p ∈ glue g Z L ↔ p ∈ L i := by
  constructor
  · rintro (⟨c, -, h⟩ | ⟨j, q, hq, h⟩)
    · exact (block_ne_base g i p c h).elim
    · cases block_index g h
      rwa [block_injective g i h]
  · exact fun h ↦ Or.inr ⟨i, p, h, rfl⟩

omit [TopologicalSpace B] [∀ i, TopologicalSpace (P i)] in
theorem subset_iff {S T : Set (Space g)} : S ⊆ T ↔ (∀ b, base g b ∈ S → base g b ∈ T) ∧
    ∀ i p, block g i p ∈ S → block g i p ∈ T := by
  refine ⟨fun h ↦ ⟨fun _ hb ↦ h hb, fun _ _ hp ↦ h hp⟩, fun h z hz ↦ ?_⟩
  rcases cases g z with ⟨b, rfl⟩ | ⟨i, p, rfl⟩
  exacts [h.1 b hz, h.2 i p hz]

/-- Continuity of a function on an attached space. -/
theorem continuous_of_blocks [T2Space B] [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)]
    (hg : ∀ i, Continuous (g i)) {Y : Type} [TopologicalSpace Y] {f : Space g → Y}
    (hf : ∀ i, Continuous fun p ↦ f (block g i p))
    (h : ∀ b, ∀ G, IsOpen G → f (base g b) ∈ G → ∃ (O : Set B) (E : Finset ι), IsOpen O ∧ b ∈ O ∧
      (∀ c ∈ O, f (base g c) ∈ G) ∧ ∀ i ∉ E, ∀ p, g i p ∈ O → f (block g i p) ∈ G) :
    Continuous f :=
  ⟨fun G hG ↦ (isOpen_iff hg).2 ⟨fun i ↦ hG.preimage (hf i), fun b hb ↦ h b G hG hb⟩⟩

theorem isClosed_glue [T2Space B] [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)]
    (hg : ∀ i, Continuous (g i)) {Z : Set B} {L : ∀ i, Set (P i)} (hZ : IsClosed Z)
    (hL : ∀ i, IsClosed (L i)) (E : Finset ι) (h : ∀ i ∉ E, ∀ p ∈ L i, g i p ∈ Z) :
    IsClosed (glue g Z L) := by
  refine isOpen_compl_iff.1 ((isOpen_iff hg).2 ⟨fun i ↦ ?_, fun b hb ↦ ?_⟩)
  · convert (hL i).isOpen_compl using 1
    ext p
    exact not_congr block_mem_glue
  · refine ⟨Zᶜ, E, hZ.isOpen_compl, fun h ↦ hb (base_mem_glue.2 h),
      fun c hc h ↦ hc (base_mem_glue.1 h), fun i hi p hp hpL ↦ hp ?_⟩
    exact h i hi p (block_mem_glue.1 hpL)

/-- Finite sets have dimension zero. -/
theorem cut_finite {X : Type} [TopologicalSpace X] [T1Space X] {S : Set X} (hS : S.Finite) (k : ℕ) :
    Cut (k + 1) S := by
  intro A C hA hC hAC
  refine ⟨S \ C, S ∩ C, hS.sdiff.isClosed, (hS.inter_of_left _).isClosed,
    (sdiff_union_inter _ _).symm.subset, disjoint_sdiff_left,
    hAC.symm.mono_left inter_subset_right, ?_⟩
  refine (cut_empty k).mono ?_
  rintro x ⟨-, h, h'⟩
  exact h.2 h'.2

/-- A set which is finite in `B`, small in finitely many blocks, and disjoint from all others. -/
theorem cut_glue_finite [T2Space B] [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)]
    (hg : ∀ i, Continuous (g i)) {k : ℕ} {Z : Set B} (hZ : Z.Finite) {L : ∀ i, Set (P i)}
    (hL : ∀ i, IsClosed (L i)) (hk : ∀ i, Cut (k + 1) (L i)) (N : Finset ι)
    (h : ∀ i ∉ N, L i = ∅) : Cut (k + 1) (glue g Z L) := by
  have hc : IsClosed (⋃ i ∈ N, block g i '' L i) := isClosed_biUnion_finset fun i _ ↦
    (isClosedEmbedding_block hg i).isClosedMap _ (hL i)
  refine ((cut_finite (hZ.image (base g)) k).disjoint_union (cut_blocks hg hL hk N)
    (hZ.image _).isClosed hc ?_).mono ?_
  · rw [disjoint_left]
    rintro _ ⟨b, -, rfl⟩ h
    obtain ⟨i, -, p, -, hp⟩ := mem_iUnion₂.1 h
    exact block_ne_base g i p b hp
  · rintro z (⟨b, hb, rfl⟩ | ⟨i, p, hp, rfl⟩)
    · exact Or.inl ⟨b, hb, rfl⟩
    · refine Or.inr (mem_biUnion (by_contra fun hi ↦ ?_) ⟨p, hp, rfl⟩)
      rw [h i hi] at hp
      exact hp

open Classical in
/-- Closed partitions of `B` and of all but finitely many blocks are combined to a closed partition
of a closed subset of the attached space. The remaining blocks are cut separately. -/
theorem exists_cut [CompactSpace B] [T2Space B] [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)]
    (hg : ∀ i, Continuous (g i)) {k : ℕ} {S A C : Set (Space g)} (hScl : IsClosed S)
    (hS : ∀ i, Cut (k + 1) (block g i ⁻¹' S))
    (hA : IsClosed A) (hC : IsClosed C) (hAC : Disjoint A C) {P₀ Q₀ : Set B}
    (hP₀ : IsClosed P₀) (hQ₀ : IsClosed Q₀) (hSB : ∀ b, base g b ∈ S → b ∈ P₀ ∪ Q₀)
    (hPC : ∀ b ∈ P₀, base g b ∉ C) (hQA : ∀ b ∈ Q₀, base g b ∉ A) (N₀ : Finset ι)
    (P' Q' : ∀ i, Set (P i)) (hP' : ∀ i, IsClosed (P' i)) (hQ' : ∀ i, IsClosed (Q' i))
    (hSi : ∀ i ∉ N₀, ∀ p, block g i p ∈ S → p ∈ P' i ∪ Q' i)
    (hPg : ∀ i ∉ N₀, ∀ p ∈ P' i, g i p ∈ P₀) (hQg : ∀ i ∉ N₀, ∀ p ∈ Q' i, g i p ∈ Q₀) :
    ∃ (N : Finset ι) (K : ∀ i, Set (P i)) (R T : Set (Space g)), (∀ i, IsClosed (K i)) ∧
      (∀ i, Cut k (K i)) ∧ IsClosed R ∧ IsClosed T ∧ S ⊆ R ∪ T ∧ Disjoint R C ∧ Disjoint T A ∧
      S ∩ (R ∩ T) ⊆ glue g (P₀ ∩ Q₀) fun i ↦ if i ∈ N then K i else P' i ∩ Q' i := by
  obtain ⟨O, E, -, hO, -, hE⟩ := exists_uniform_nhds hC.isOpen_compl hP₀ hPC
  obtain ⟨O', E', -, hO', -, hE'⟩ := exists_uniform_nhds hA.isOpen_compl hQ₀ hQA
  let N := N₀ ∪ (E ∪ E')
  have hN : ∀ i ∉ N, i ∉ N₀ ∧ i ∉ E ∧ i ∉ E' := fun i hi ↦ by
    simpa only [N, Finset.mem_union, not_or] using hi
  choose K₁ K₂ hK₁ hK₂ hK h₁ h₂ hk using fun i ↦ hS i (block g i ⁻¹' A) (block g i ⁻¹' C)
    (hA.preimage (continuous_block hg i)) (hC.preimage (continuous_block hg i))
    (hAC.preimage (block g i))
  have hcl : ∀ (U V : ∀ i, Set (P i)), (∀ i, IsClosed (U i)) → (∀ i, IsClosed (V i)) →
      ∀ i, IsClosed (if i ∈ N then U i else V i) := fun U V hU hV i ↦ by
    split_ifs
    exacts [hU i, hV i]
  refine ⟨N, fun i ↦ block g i ⁻¹' S ∩ (K₁ i ∩ K₂ i),
    glue g P₀ fun i ↦ if i ∈ N then K₁ i else P' i,
    glue g Q₀ fun i ↦ if i ∈ N then K₂ i else Q' i,
    fun i ↦ (hScl.preimage (continuous_block hg i)).inter ((hK₁ i).inter (hK₂ i)), hk,
    isClosed_glue hg hP₀ (hcl _ _ hK₁ hP') N fun i hi p hp ↦ ?_,
    isClosed_glue hg hQ₀ (hcl _ _ hK₂ hQ') N fun i hi p hp ↦ ?_, ?_, ?_, ?_, ?_⟩
  · rw [ite_eq_right hi] at hp
    exact hPg i (hN i hi).1 p hp
  · rw [ite_eq_right hi] at hp
    exact hQg i (hN i hi).1 p hp
  · refine subset_iff.2 ⟨fun b hb ↦ (hSB b hb).imp base_mem_glue.2 base_mem_glue.2, fun i p hp ↦ ?_⟩
    by_cases hi : i ∈ N
    · refine (hK i hp).imp (fun h ↦ block_mem_glue.2 ?_) fun h ↦ block_mem_glue.2 ?_
      · rwa [ite_eq_left hi]
      · rwa [ite_eq_left hi]
    · refine (hSi i (hN i hi).1 p hp).imp (fun h ↦ block_mem_glue.2 ?_) fun h ↦ block_mem_glue.2 ?_
      · rwa [ite_eq_right hi]
      · rwa [ite_eq_right hi]
  · rw [disjoint_left]
    rintro z (⟨b, hb, rfl⟩ | ⟨i, p, hp, rfl⟩) hz
    · exact hPC b hb hz
    dsimp only at hp
    by_cases hi : i ∈ N
    · rw [ite_eq_left hi] at hp
      exact disjoint_left.1 (h₁ i) hp hz
    · rw [ite_eq_right hi] at hp
      exact hE i (hN i hi).2.1 p (hO (hPg i (hN i hi).1 p hp)) hz
  · rw [disjoint_left]
    rintro z (⟨b, hb, rfl⟩ | ⟨i, p, hp, rfl⟩) hz
    · exact hQA b hb hz
    dsimp only at hp
    by_cases hi : i ∈ N
    · rw [ite_eq_left hi] at hp
      exact disjoint_left.1 (h₂ i) hp hz
    · rw [ite_eq_right hi] at hp
      exact hE' i (hN i hi).2.2 p (hO' (hQg i (hN i hi).1 p hp)) hz
  · refine subset_iff.2 ⟨fun b hb ↦ ?_, fun i p hp ↦ ?_⟩
    · exact base_mem_glue.2 ⟨base_mem_glue.1 hb.2.1, base_mem_glue.1 hb.2.2⟩
    · have h1 := block_mem_glue.1 hp.2.1
      have h2 := block_mem_glue.1 hp.2.2
      refine block_mem_glue.2 ?_
      by_cases hi : i ∈ N
      · rw [ite_eq_left hi] at h1 h2 ⊢
        exact ⟨hp.1, h1, h2⟩
      · rw [ite_eq_right hi] at h1 h2 ⊢
        exact ⟨h1, h2⟩

/-! ### Comparison with the dimensions defined by finite covers -/

theorem cut_of_range {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : IsClosedEmbedding f) {k : ℕ} : ∀ {S : Set X}, Cut k (f '' S) → Cut k S := by
  induction k with
  | zero => exact fun h ↦ image_eq_empty.1 h
  | succ k ih =>
    intro S h A C hA hC hAC
    obtain ⟨P, Q, hP, hQ, hS, hPC, hQA, hk⟩ := h (f '' A) (f '' C) (hf.isClosedMap _ hA)
      (hf.isClosedMap _ hC) ((disjoint_image_iff hf.injective).2 hAC)
    refine ⟨f ⁻¹' P, f ⁻¹' Q, hP.preimage hf.continuous, hQ.preimage hf.continuous,
      fun x hx ↦ hS ⟨x, hx, rfl⟩, ?_, ?_, ih ?_⟩
    · exact disjoint_left.2 fun x hx hx' ↦ disjoint_left.1 hPC hx ⟨x, hx', rfl⟩
    · exact disjoint_left.2 fun x hx hx' ↦ disjoint_left.1 hQA hx ⟨x, hx', rfl⟩
    · rwa [← preimage_inter, image_inter_preimage]

/-- A closed subset of rank `k` for covers with at most `m` members has large inductive
dimension less than `k`. -/
theorem cut_of_rank {X : Type} [TopologicalSpace X] [NormalSpace X] {m : ℕ} (hm : 2 ≤ m)
    {R : ℕ → Set X → Prop} (h0 : ∀ S : Set X, R 0 S → S = ∅)
    (hR : ∀ (k : ℕ) (S : Set X), R (k + 1) S →
      ∀ (r : ℕ) (U : Fin r → Set X), r ≤ m → (∀ i, IsOpen (U i)) → S ⊆ ⋃ i, U i →
        ∃ (s : ℕ) (V : Fin s → Set X), (∀ j, IsOpen (V j) ∧ ∃ i, S ∩ V j ⊆ U i) ∧
          Pairwise (fun j₁ j₂ => Disjoint (S ∩ V j₁) (S ∩ V j₂)) ∧ R k (S \ ⋃ j, V j)) (k : ℕ) :
    ∀ S : Set X, IsClosed S → R k S → Cut k S := by
  induction k with
  | zero => exact fun S _ h ↦ h0 S h
  | succ k ih =>
    intro S hS hRS A C hA hC hAC
    obtain ⟨A', hA', hAA', hAC₁⟩ := normal_exists_closure_subset hA hC.isOpen_compl
      (subset_compl_iff_disjoint_right.2 hAC)
    obtain ⟨C', hC', hCC', hAC₂⟩ := normal_exists_closure_subset hC
      (isClosed_closure (s := A')).isOpen_compl (subset_compl_comm.1 hAC₁)
    have hAC' : Disjoint (closure A') (closure C') := (subset_compl_iff_disjoint_left.1 hAC₂)
    obtain ⟨s, V, hV, hVd, hVk⟩ := hR k S hRS 2 ![(closure C')ᶜ, (closure A')ᶜ] hm (fun i ↦ by
      fin_cases i
      exacts [isClosed_closure.isOpen_compl, isClosed_closure.isOpen_compl]) fun x _ ↦ by
        by_cases h : x ∈ closure C'
        · exact mem_iUnion.2 ⟨1, disjoint_right.1 hAC' h⟩
        · exact mem_iUnion.2 ⟨0, h⟩
    let I₁ : Set (Fin s) := {j | S ∩ V j ⊆ (closure C')ᶜ}
    let O₁ := ⋃ j ∈ I₁, V j
    let O₂ := ⋃ j ∈ I₁ᶜ, V j
    have hO₁ : IsOpen O₁ := isOpen_biUnion fun j _ ↦ (hV j).1
    have hO₂ : IsOpen O₂ := isOpen_biUnion fun j _ ↦ (hV j).1
    have h1 : ∀ x ∈ S, x ∈ O₁ → x ∉ C' ∧ x ∉ O₂ := by
      intro x hx h
      obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 h
      refine ⟨fun h ↦ hj ⟨hx, hxj⟩ (subset_closure h), fun h ↦ ?_⟩
      obtain ⟨j', hj', hxj'⟩ := mem_iUnion₂.1 h
      have : j ≠ j' := fun h ↦ hj' (h ▸ hj)
      exact disjoint_left.1 (hVd this) ⟨hx, hxj⟩ ⟨hx, hxj'⟩
    have h2 : ∀ x ∈ S, x ∈ O₂ → x ∉ A' := by
      intro x hx h hxA
      obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 h
      obtain ⟨i, hi⟩ := (hV j).2
      fin_cases i
      · exact hj hi
      · exact hi ⟨hx, hxj⟩ (subset_closure hxA)
    refine ⟨(S \ O₂) \ C', (S \ O₁) \ A', (hS.sdiff hO₂).sdiff hC', (hS.sdiff hO₁).sdiff hA',
      ?_, ?_, ?_,
      (ih _ (hS.sdiff (isOpen_iUnion fun j ↦ (hV j).1)) hVk).mono ?_⟩
    · intro x hx
      by_cases hx1 : x ∈ O₁
      · exact Or.inl ⟨⟨hx, (h1 x hx hx1).2⟩, (h1 x hx hx1).1⟩
      · by_cases hxA : x ∈ A'
        · refine Or.inl ⟨⟨hx, fun h ↦ h2 x hx h hxA⟩, fun h ↦ ?_⟩
          exact disjoint_left.1 hAC' (subset_closure hxA) (subset_closure h)
        · exact Or.inr ⟨⟨hx, hx1⟩, hxA⟩
    · exact disjoint_left.2 fun x hx hxC ↦ hx.2 (hCC' hxC)
    · exact disjoint_left.2 fun x hx hxA ↦ hx.2 (hAA' hxA)
    · rintro x ⟨hx, ⟨⟨-, h⟩, -⟩, ⟨-, h'⟩, -⟩
      refine ⟨hx, fun hxV ↦ ?_⟩
      obtain ⟨j, hj⟩ := mem_iUnion.1 hxV
      by_cases hjI : j ∈ I₁
      · exact h' (mem_biUnion hjI hj)
      · exact h (mem_biUnion hjI hj)

end TopologyByExample.OpenProblems.Resolved.Attach
