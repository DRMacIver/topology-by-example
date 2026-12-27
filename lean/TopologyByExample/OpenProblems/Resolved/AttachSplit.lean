/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Attach
public import TopologyByExample.OpenProblems.Resolved.ClosedUnions

/-!
# Zero-dimensional subsets and closed partitions in attached spaces

Let `Space g` be a compact space `B` with compact blocks attached.

* `Splits A` says that disjoint relatively closed subsets of `A` are separated by a relatively
  clopen subset of `A`. We give a criterion for a subset of `Space g` which splits in every block.
* If disjoint closed subsets of `B` are separated by finite sets and every block has large
  inductive dimension at most `k`, then `Space g` has large inductive dimension at most `k + 1`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter
open TopologyByExample.OpenProblems.Resolved.ClosedUnions

namespace TopologyByExample.OpenProblems.Resolved.Attach

/-- A set covered by two open sets can be divided into two relatively clopen parts, contained in
the first and in the second set. -/
def Splits {X : Type} [TopologicalSpace X] (A : Set X) : Prop :=
  ∀ U U' : Set X, IsOpen U → IsOpen U' → A ⊆ U ∪ U' → ∃ W : Set X, ∀ x ∈ A,
    (x ∈ W → x ∈ U) ∧ (x ∉ W → x ∈ U') ∧ ∀ᶠ y in 𝓝[A] x, (y ∈ W ↔ x ∈ W)

/-- Every open cover of the set has a refinement by pairwise disjoint open sets. -/
def Refines {X : Type} [TopologicalSpace X] (Y : Set X) : Prop :=
  ∀ (ι : Type) (O : ι → Set X), (∀ i, IsOpen (O i)) → Y ⊆ ⋃ i, O i →
    ∃ H : ι → Set X, (∀ i, IsOpen (H i)) ∧ (∀ i, H i ⊆ O i) ∧ Y ⊆ ⋃ i, H i ∧
      ∀ i j x, x ∈ H i → x ∈ H j → i = j

theorem splits_of_discrete {X : Type} [TopologicalSpace X] [DiscreteTopology X] (A : Set X) :
    Splits A := by
  intro U U' _ _ h
  refine ⟨U, fun x hx ↦ ⟨id, fun hU ↦ (h hx).resolve_left hU, ?_⟩⟩
  exact mem_nhdsWithin_of_mem_nhds (by simp)

theorem Splits.largeInductiveDimLe {X : Type} [TopologicalSpace X] {A : Set X} (h : Splits A) :
    LargeInductiveDimLe 0 A := by
  intro F U hF hU hFU
  obtain ⟨G, hG, hGF⟩ := isOpen_induced_iff.1 hF.isOpen_compl
  obtain ⟨O, hO, hOU⟩ := isOpen_induced_iff.1 hU
  obtain ⟨W, hW⟩ := h O G hO hG fun x hx ↦ by
    by_cases hxF : (⟨x, hx⟩ : A) ∈ F
    · exact Or.inl (show (⟨x, hx⟩ : A) ∈ ((↑) : A → X) ⁻¹' O from hOU ▸ hFU hxF)
    · exact Or.inr (show (⟨x, hx⟩ : A) ∈ ((↑) : A → X) ⁻¹' G from hGF ▸ hxF)
  have hloc : ∀ x : A, ∀ᶠ y : A in 𝓝 x, ((y : X) ∈ W ↔ (x : X) ∈ W) := fun x ↦ by
    have := (hW x x.property).2.2
    rw [nhdsWithin_eq_map_subtypeVal x.property, eventually_map] at this
    exact this
  have hc : IsClopen (((↑) : A → X) ⁻¹' W) := by
    constructor
    · refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun x hx ↦ ?_)
      filter_upwards [hloc x] with y hy
      exact fun h ↦ hx (hy.1 h)
    · refine isOpen_iff_mem_nhds.2 fun x hx ↦ ?_
      filter_upwards [hloc x] with y hy
      exact hy.2 hx
  refine ⟨((↑) : A → X) ⁻¹' W, hc.isOpen, fun x hx ↦ ?_, fun x hx ↦ ?_, hc.frontier_eq⟩
  · by_contra hxW
    have h1 : x ∈ ((↑) : A → X) ⁻¹' G := (hW x x.property).2.1 hxW
    rw [hGF] at h1
    exact h1 hx
  · have h1 : x ∈ ((↑) : A → X) ⁻¹' O := (hW x x.property).1 hx
    rwa [hOU] at h1

variable {B : Type} [TopologicalSpace B] {ι : Type} {P : ι → Type} [∀ i, TopologicalSpace (P i)]
  {g : ∀ i, P i → B}

/-- Basic neighbourhoods of the points of `B`. -/
theorem nhds_base [T2Space B] [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)]
    (hg : ∀ i, Continuous (g i)) {O : Set B} (hO : IsOpen O) {b : B} (hb : b ∈ O) (E : Finset ι) :
    {z : Space g | proj g z ∈ O ∧ ∀ i ∈ E, z ∉ range (block g i)} ∈ 𝓝 (base g b) := by
  have h1 : proj g ⁻¹' O ∈ 𝓝 (base g b) :=
    (hO.preimage (continuous_proj g)).mem_nhds (show proj g (base g b) ∈ O from hb)
  have h2 : (⋂ i ∈ E, (range (block g i))ᶜ) ∈ 𝓝 (base g b) := by
    refine (biInter_finset_mem E).2 fun i _ ↦ ?_
    exact (isClopen_range_block hg i).1.isOpen_compl.mem_nhds
      fun ⟨p, hp⟩ ↦ block_ne_base g i p b hp
  filter_upwards [h1, h2] with z hz hz'
  exact ⟨hz, fun i hi ↦ mem_iInter₂.1 hz' i hi⟩

/-- A criterion for splitting in an attached space. -/
theorem splits_of_blocks [T2Space B] [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)]
    (hg : ∀ i, Continuous (g i)) {A : Set (Space g)} (hY : Refines (base g ⁻¹' A))
    (hP : ∀ i, Splits (block g i ⁻¹' A))
    (h : ∀ i p, block g i p ∈ A → base g (g i p) ∈ A ∨
      ∀ᶠ q in 𝓝[block g i ⁻¹' A] p, g i q = g i p) :
    Splits A := by
  classical
  intro U U' hU hU' hA
  have key : ∀ y : base g ⁻¹' A, ∃ (l : Prop) (O : Set B) (E : Finset ι), IsOpen O ∧ y.val ∈ O ∧
      (l → (∀ c ∈ O, base g c ∈ U) ∧ ∀ i ∉ E, ∀ p, g i p ∈ O → block g i p ∈ U) ∧
      (¬ l → (∀ c ∈ O, base g c ∈ U') ∧ ∀ i ∉ E, ∀ p, g i p ∈ O → block g i p ∈ U') := by
    rintro ⟨y, hy⟩
    rcases hA hy with h | h
    · obtain ⟨O, E, hO, hyO, h1, h2⟩ := exists_nhds hU h
      exact ⟨True, O, E, hO, hyO, fun _ ↦ ⟨h1, h2⟩, fun h ↦ (h trivial).elim⟩
    · obtain ⟨O, E, hO, hyO, h1, h2⟩ := exists_nhds hU' h
      exact ⟨False, O, E, hO, hyO, fun h ↦ h.elim, fun _ ↦ ⟨h1, h2⟩⟩
  choose l O E hO hyO hl hl' using key
  obtain ⟨H, hH, hHO, hHY, hHd⟩ := hY _ O hO fun y hy ↦ mem_iUnion.2 ⟨⟨y, hy⟩, hyO _⟩
  choose V hV using fun i ↦ hP i (block g i ⁻¹' U) (block g i ⁻¹' U')
    (hU.preimage (continuous_block hg i)) (hU'.preimage (continuous_block hg i)) fun p hp ↦ hA hp
  let R : ∀ i, P i → Prop := fun i p ↦ ∃ y, l y ∧ i ∉ E y ∧ g i p ∈ H y
  let R' : ∀ i, P i → Prop := fun i p ↦ ∃ y, ¬ l y ∧ i ∉ E y ∧ g i p ∈ H y
  let W : Set (Space g) := {z | (∃ b y, z = base g b ∧ l y ∧ b ∈ H y) ∨
    ∃ i p, z = block g i p ∧ (R i p ∨ ¬ R' i p ∧ p ∈ V i)}
  have hWb : ∀ b, base g b ∈ W ↔ ∃ y, l y ∧ b ∈ H y := by
    intro b
    constructor
    · rintro (⟨c, y, hc, hy, hcy⟩ | ⟨i, p, hp, -⟩)
      · cases base_injective g hc
        exact ⟨y, hy, hcy⟩
      · exact (block_ne_base g i p b hp.symm).elim
    · rintro ⟨y, hy, hb⟩
      exact Or.inl ⟨b, y, rfl, hy, hb⟩
  have hWp : ∀ i p, block g i p ∈ W ↔ (R i p ∨ ¬ R' i p ∧ p ∈ V i) := by
    intro i p
    constructor
    · rintro (⟨c, y, hc, -⟩ | ⟨j, q, hq, h⟩)
      · exact (block_ne_base g i p c hc).elim
      · cases block_index g hq
        cases block_injective g i hq
        exact h
    · exact fun h ↦ Or.inr ⟨i, p, rfl, h⟩
  refine ⟨W, fun z hz ↦ ?_⟩
  rcases cases g z with ⟨b, rfl⟩ | ⟨i, p, rfl⟩
  · obtain ⟨y, hy⟩ := mem_iUnion.1 (hHY hz)
    have hb : base g b ∈ W ↔ l y := by
      rw [hWb]
      constructor
      · rintro ⟨y', hl, hy'⟩
        rwa [hHd _ _ _ hy hy']
      · exact fun h ↦ ⟨y, h, hy⟩
    refine ⟨fun h ↦ (hl y (hb.1 h)).1 b (hHO y hy), fun h ↦
      (hl' y fun h' ↦ h (hb.2 h')).1 b (hHO y hy), mem_nhdsWithin_of_mem_nhds ?_⟩
    filter_upwards [nhds_base hg (hH y) hy (E y)] with w ⟨hw, hwE⟩
    rw [hb]
    rcases cases g w with ⟨c, rfl⟩ | ⟨i, p, rfl⟩
    · rw [hWb]
      constructor
      · rintro ⟨y', hl, hy'⟩
        rwa [hHd _ _ _ hw hy']
      · exact fun h ↦ ⟨y, h, hw⟩
    · have hi : i ∉ E y := fun hi ↦ hwE i hi ⟨p, rfl⟩
      rw [hWp]
      constructor
      · rintro (⟨y', hl, -, hy'⟩ | ⟨h, -⟩)
        · rwa [hHd _ _ _ hw hy']
        · by_contra hly
          exact h ⟨y, hly, hi, hw⟩
      · exact fun h ↦ Or.inl ⟨y, h, hi, hw⟩
  · obtain ⟨h1, h2, h3⟩ := hV i p hz
    have hloc : ∀ᶠ q in 𝓝[block g i ⁻¹' A] p, ∀ y, g i q ∈ H y ↔ g i p ∈ H y := by
      rcases h i p hz with h | h
      · obtain ⟨y, hy⟩ := mem_iUnion.1 (hHY h)
        filter_upwards [mem_nhdsWithin_of_mem_nhds (((hH y).preimage (hg i)).mem_nhds hy)]
          with q hq y'
        exact ⟨fun h ↦ hHd _ _ _ hq h ▸ hy, fun h ↦ hHd _ _ _ hy h ▸ hq⟩
      · filter_upwards [h] with q hq y
        rw [hq]
    refine ⟨fun h ↦ ?_, fun h ↦ ?_, ?_⟩
    · rcases (hWp i p).1 h with ⟨y, hy, hi, hp⟩ | ⟨-, h⟩
      · exact (hl y hy).2 i hi p (hHO y hp)
      · exact h1 h
    · rw [hWp, not_or, not_and] at h
      by_cases hp : p ∈ V i
      · by_cases hR : R' i p
        · obtain ⟨y, hy, hi, hp⟩ := hR
          exact (hl' y hy).2 i hi p (hHO y hp)
        · exact (hR (by by_contra h'; exact h.2 h' hp)).elim
      · exact h2 hp
    · have hm := eventually_nhdsWithin_iff.1 (h3.and hloc)
      rw [eventually_nhdsWithin_iff, ← (isOpenEmbedding_block hg i).map_nhds_eq, eventually_map]
      filter_upwards [hm] with q hq hqA
      obtain ⟨hq1, hq2⟩ := hq hqA
      rw [hWp, hWp]
      simp only [R, R', hq1, hq2]

/-! ### Closed partitions -/

theorem cut_empty {X : Type} [TopologicalSpace X] : ∀ k : ℕ, Cut k (∅ : Set X)
  | 0 => rfl
  | k + 1 => fun _ _ _ _ _ ↦ ⟨∅, ∅, isClosed_empty, isClosed_empty, empty_subset _,
      empty_disjoint _, empty_disjoint _, by simpa using cut_empty k⟩

theorem cut_image {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : IsClosedEmbedding f) {k : ℕ} : ∀ {K : Set X}, Cut k K → Cut k (f '' K) := by
  induction k with
  | zero => exact fun h ↦ image_eq_empty.2 h
  | succ k ih =>
    intro K h A C hA hC hAC
    obtain ⟨P, Q, hP, hQ, hK, hPC, hQA, hk⟩ := h (f ⁻¹' A) (f ⁻¹' C) (hA.preimage hf.continuous)
      (hC.preimage hf.continuous) (hAC.preimage f)
    refine ⟨f '' P, f '' Q, hf.isClosedMap _ hP, hf.isClosedMap _ hQ, ?_, ?_, ?_, ?_⟩
    · rw [← image_union]
      exact image_mono hK
    · exact disjoint_image_left.2 hPC
    · exact disjoint_image_left.2 hQA
    · rw [← image_inter hf.injective, ← image_inter hf.injective]
      exact ih hk

theorem cut_blocks [T2Space B] [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)]
    (hg : ∀ i, Continuous (g i)) {k : ℕ} {K : ∀ i, Set (P i)} (hK : ∀ i, IsClosed (K i))
    (h : ∀ i, Cut k (K i)) (N : Finset ι) : Cut k (⋃ i ∈ N, block g i '' K i) := by
  classical
  induction N using Finset.induction_on with
  | empty => simpa using cut_empty k
  | insert i N hi ih =>
    rw [Finset.set_biUnion_insert]
    have hc : ∀ j, IsClosed (block g j '' K j) := fun j ↦
      (isClosedEmbedding_block hg j).isClosedMap _ (hK j)
    refine (cut_image (isClosedEmbedding_block hg i) (h i)).disjoint_union ih (hc i)
      (isClosed_biUnion_finset fun j _ ↦ hc j) ?_
    rw [disjoint_iUnion₂_right]
    intro j hj
    rw [disjoint_left]
    rintro _ ⟨p, -, rfl⟩ ⟨q, -, hq⟩
    exact hi (block_index g hq ▸ hj)

/-- A closed partition of a part of `B` extends to the space: it is pulled back to all but finitely
many blocks, and the remaining blocks are cut separately. -/
theorem exists_step [CompactSpace B] [T2Space B] [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)]
    (hg : ∀ i, Continuous (g i)) {k : ℕ} (hP : ∀ i, Cut (k + 1) (univ : Set (P i)))
    {A C : Set (Space g)} (hA : IsClosed A) (hC : IsClosed C) (hAC : Disjoint A C) {P₀ Q₀ : Set B}
    (hP₀ : IsClosed P₀) (hQ₀ : IsClosed Q₀) (hPC : ∀ b ∈ P₀, base g b ∉ C)
    (hQA : ∀ b ∈ Q₀, base g b ∉ A) (N₀ : Finset ι) :
    ∃ (N : Finset ι) (K : ∀ i, Set (P i)) (P' Q' : Set (Space g)), (∀ i, IsClosed (K i)) ∧
      (∀ i, Cut k (K i)) ∧ IsClosed P' ∧ IsClosed Q' ∧
      (proj g ⁻¹' (P₀ ∪ Q₀) ∪ ⋃ i ∈ N₀, range (block g i)) ⊆ P' ∪ Q' ∧ Disjoint P' C ∧
      Disjoint Q' A ∧ P' ∩ Q' ⊆ proj g ⁻¹' (P₀ ∩ Q₀) ∪ ⋃ i ∈ N, block g i '' K i := by
  classical
  obtain ⟨O, E, -, hO, -, hE⟩ := exists_uniform_nhds hC.isOpen_compl hP₀ hPC
  obtain ⟨O', E', -, hO', -, hE'⟩ := exists_uniform_nhds hA.isOpen_compl hQ₀ hQA
  let N := N₀ ∪ (E ∪ E')
  choose K₁ K₂ hK₁ hK₂ hK h₁ h₂ hk using fun i ↦ hP i (block g i ⁻¹' A) (block g i ⁻¹' C)
    (hA.preimage (continuous_block hg i)) (hC.preimage (continuous_block hg i))
    (hAC.preimage (block g i))
  let D : Set (Space g) := ⋃ i ∈ N, range (block g i)
  have hD : IsOpen D := isOpen_biUnion fun i _ ↦ (isClopen_range_block hg i).2
  have hcl : ∀ L : ∀ i, Set (P i), (∀ i, IsClosed (L i)) →
      IsClosed (⋃ i ∈ N, block g i '' L i) := fun L hL ↦
    isClosed_biUnion_finset fun i _ ↦ (isClosedEmbedding_block hg i).isClosedMap _ (hL i)
  have hDN : ∀ {i p}, i ∈ N → block g i p ∈ D := fun hi ↦ mem_biUnion hi ⟨_, rfl⟩
  refine ⟨N, fun i ↦ K₁ i ∩ K₂ i, (proj g ⁻¹' P₀ \ D) ∪ ⋃ i ∈ N, block g i '' K₁ i,
    (proj g ⁻¹' Q₀ \ D) ∪ ⋃ i ∈ N, block g i '' K₂ i, fun i ↦ (hK₁ i).inter (hK₂ i),
    fun i ↦ by simpa using hk i,
    ((hP₀.preimage (continuous_proj g)).sdiff hD).union (hcl _ hK₁),
    ((hQ₀.preimage (continuous_proj g)).sdiff hD).union (hcl _ hK₂), ?_, ?_, ?_, ?_⟩
  · intro z hz
    by_cases hzD : z ∈ D
    · obtain ⟨i, hi, p, rfl⟩ := mem_iUnion₂.1 hzD
      rcases hK i (mem_univ p) with h | h
      · exact Or.inl (Or.inr (mem_biUnion hi ⟨p, h, rfl⟩))
      · exact Or.inr (Or.inr (mem_biUnion hi ⟨p, h, rfl⟩))
    · rcases hz with (h | h) | h
      · exact Or.inl (Or.inl ⟨h, hzD⟩)
      · exact Or.inr (Or.inl ⟨h, hzD⟩)
      · obtain ⟨i, hi, p, rfl⟩ := mem_iUnion₂.1 h
        exact (hzD (hDN (Finset.mem_union_left _ hi))).elim
  · rw [disjoint_left]
    rintro z (⟨hz, hzD⟩ | hz) hzC
    · rcases cases g z with ⟨b, rfl⟩ | ⟨i, p, rfl⟩
      · exact hPC b hz hzC
      · refine hE i (fun hi ↦ hzD (hDN ?_)) p (hO hz) hzC
        exact Finset.mem_union_right _ (Finset.mem_union_left _ hi)
    · obtain ⟨i, -, p, hp, rfl⟩ := mem_iUnion₂.1 hz
      exact disjoint_left.1 (h₁ i) hp hzC
  · rw [disjoint_left]
    rintro z (⟨hz, hzD⟩ | hz) hzA
    · rcases cases g z with ⟨b, rfl⟩ | ⟨i, p, rfl⟩
      · exact hQA b hz hzA
      · refine hE' i (fun hi ↦ hzD (hDN ?_)) p (hO' hz) hzA
        exact Finset.mem_union_right _ (Finset.mem_union_right _ hi)
    · obtain ⟨i, -, p, hp, rfl⟩ := mem_iUnion₂.1 hz
      exact disjoint_left.1 (h₂ i) hp hzA
  · have hsub : ∀ L : ∀ i, Set (P i), ⋃ i ∈ N, block g i '' L i ⊆ D := fun L ↦
      iUnion₂_mono fun i _ ↦ image_subset_range _ _
    rintro z ⟨⟨hz, hzD⟩ | hz, ⟨hz', hzD'⟩ | hz'⟩
    · exact Or.inl ⟨hz, hz'⟩
    · exact (hzD (hsub _ hz')).elim
    · exact (hzD' (hsub _ hz)).elim
    · obtain ⟨i, hi, p, hp, rfl⟩ := mem_iUnion₂.1 hz
      obtain ⟨j, -, q, hq, h⟩ := mem_iUnion₂.1 hz'
      cases block_index g h
      cases block_injective g i h
      exact Or.inr (mem_biUnion hi ⟨_, ⟨hp, hq⟩, rfl⟩)

/-- If disjoint closed subsets of `B` are separated by finite sets, then attaching blocks raises
the bound for the large inductive dimension of the blocks by at most one. -/
theorem cut_space [CompactSpace B] [T2Space B] [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)]
    (hg : ∀ i, Continuous (g i)) {k : ℕ} (hP : ∀ i, Cut (k + 1) (univ : Set (P i)))
    (hB : ∀ A C : Set B, IsClosed A → IsClosed C → Disjoint A C → ∃ P₀ Q₀ : Set B, IsClosed P₀ ∧
      IsClosed Q₀ ∧ P₀ ∪ Q₀ = univ ∧ Disjoint P₀ C ∧ Disjoint Q₀ A ∧ (P₀ ∩ Q₀).Finite) :
    Cut (k + 2) (univ : Set (Space g)) := by
  intro A C hA hC hAC
  obtain ⟨P₀, Q₀, hP₀, hQ₀, hPQ, h₁, h₂, hfin⟩ := hB (base g ⁻¹' A) (base g ⁻¹' C)
    (hA.preimage (continuous_base g)) (hC.preimage (continuous_base g)) (hAC.preimage _)
  obtain ⟨N, K, P', Q', -, -, hP', hQ', hU, hPC, hQA, hI⟩ := exists_step hg hP hA hC hAC hP₀ hQ₀
    (fun b hb ↦ disjoint_left.1 h₁ hb) (fun b hb ↦ disjoint_left.1 h₂ hb) ∅
  refine ⟨P', Q', hP', hQ', fun z _ ↦ hU (Or.inl (hPQ ▸ mem_univ _)), hPC, hQA, ?_⟩
  have hS : Cut (k + 1) (proj g ⁻¹' (P₀ ∩ Q₀) ∪ ⋃ i ∈ N, range (block g i)) := by
    intro A' C' hA' hC' hAC'
    obtain ⟨N', K', P'', Q'', hK', hk', hP'', hQ'', hU', hPC', hQA', hI'⟩ :=
      exists_step hg hP hA' hC' hAC' (P₀ := (P₀ ∩ Q₀) \ base g ⁻¹' C')
        (Q₀ := (P₀ ∩ Q₀) ∩ base g ⁻¹' C') hfin.sdiff.isClosed (hfin.inter_of_left _).isClosed
        (fun b hb ↦ hb.2) (fun b hb h ↦ disjoint_left.1 hAC' h hb.2) N
    rw [sdiff_union_inter] at hU'
    refine ⟨P'', Q'', hP'', hQ'', hU', hPC', hQA', (cut_blocks hg hK' hk' N').mono ?_⟩
    rintro z ⟨-, hz⟩
    rcases hI' hz with ⟨h, h'⟩ | h
    · exact (h.2 h'.2).elim
    · exact h
  refine hS.mono ?_
  rintro z ⟨-, hz⟩
  exact (hI hz).imp id fun h ↦ iUnion₂_mono (fun i _ ↦ image_subset_range _ _) h

end TopologyByExample.OpenProblems.Resolved.Attach
