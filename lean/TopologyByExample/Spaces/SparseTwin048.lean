/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.SparseTwin048`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.MadColumnsNoetherian
section _Consolidated_001

/-!
# A Noetherian sober space from a maximal almost disjoint family

Fix a maximal almost disjoint family `𝒜` of infinite subsets of `ℕ` containing the columns of
`ℕ ≅ ℕ × ℕ` (it exists by Zorn's lemma and is infinite). The points of the space are the natural
numbers, one point `b_A` for each `A ∈ 𝒜`, and a point `g`. The proper closed sets are the sets
`B_{A₁} ∪ ⋯ ∪ B_{Aₖ} ∪ F`, with `B_A = {b_A} ∪ A` and `F ⊆ ℕ` finite.

* Strictly descending chains of closed sets are finite: passing to a smaller proper closed set
  either drops a block point or (with the same block points) drops a natural number outside the
  blocks; both counts are finite.
* The space is sober: the closures of points are `{n}`, `B_A` and the whole space, all distinct,
  and an irreducible proper closed set lies in one of the finitely many closed pieces covering it.
* It is not radial: `g` lies in the closure of `ℕ`, but a subset of `ℕ`, in any linear order,
  cannot converge to `g`: if it has a largest element `m`, the neighbourhood `X \ {m}` of `g`
  fails; otherwise a cofinal sequence takes infinitely many values, maximality gives `A ∈ 𝒜`
  meeting them infinitely often, and the neighbourhood `X \ B_A` of `g` fails.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function TopologicalSpace

namespace TopologyByExample.MadColumnsNoetherian

/-! ### A maximal almost disjoint family -/

/-- The `k`-th column `{⟨k, j⟩ : j ∈ ℕ}` of `ℕ ≅ ℕ × ℕ`. -/
def column (k : ℕ) : Set ℕ := range (Nat.pair k)

/-- Almost disjoint families of infinite sets containing all columns. -/
def IsAD (𝒜 : Set (Set ℕ)) : Prop :=
  (∀ A ∈ 𝒜, A.Infinite) ∧ 𝒜.Pairwise (fun A B ↦ (A ∩ B).Finite) ∧ range column ⊆ 𝒜

/-- Columns are infinite. -/
theorem column_infinite (k : ℕ) : (column k).Infinite :=
  infinite_range_of_injective fun _ _ h ↦ (Nat.pair_eq_pair.1 h).2

/-- Columns are distinct for distinct indices. -/
theorem column_injective : Injective column := by
  intro k k' h
  have : Nat.pair k 0 ∈ column k' := h ▸ mem_range_self 0
  obtain ⟨j, hj⟩ := this
  exact (Nat.pair_eq_pair.1 hj).1.symm

/-- The columns form an almost disjoint family. -/
theorem isAD_columns : IsAD (range column) := by
  refine ⟨?_, ?_, subset_rfl⟩
  · rintro _ ⟨k, rfl⟩; exact column_infinite k
  · rintro _ ⟨k, rfl⟩ _ ⟨k', rfl⟩ hne
    convert finite_empty
    refine eq_empty_iff_forall_notMem.2 fun n ⟨⟨a, ha⟩, ⟨b, hb⟩⟩ ↦ hne ?_
    rw [(Nat.pair_eq_pair.1 (ha.trans hb.symm)).1]

/-- A maximal almost disjoint family containing the columns exists. -/
theorem exists_mad : ∃ 𝒜, Maximal IsAD 𝒜 := by
  have H : ∀ c ⊆ {𝒜 | IsAD 𝒜}, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ ub ∈ {𝒜 | IsAD 𝒜}, ∀ s ∈ c, s ⊆ ub := by
    intro c hc hchain hne
    refine ⟨⋃₀ c, ⟨?_, ?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    · rintro A ⟨𝒜, h𝒜, hA⟩; exact (hc h𝒜).1 A hA
    · rintro A ⟨𝒜, h𝒜, hA⟩ B ⟨ℬ, hℬ, hB⟩ hAB
      rcases hchain.total h𝒜 hℬ with h | h
      · exact (hc hℬ).2.1 (h hA) hB hAB
      · exact (hc h𝒜).2.1 hA (h hB) hAB
    · obtain ⟨𝒜, h𝒜⟩ := hne
      exact (hc h𝒜).2.2.trans (subset_sUnion_of_mem h𝒜)
  obtain ⟨m, -, hm⟩ := zorn_subset_nonempty {𝒜 | IsAD 𝒜} H (range column) isAD_columns
  exact ⟨m, hm⟩

/-- The chosen maximal almost disjoint family. -/
noncomputable def mad : Set (Set ℕ) := exists_mad.choose

/-- The chosen family is almost disjoint. -/
theorem isAD_mad : IsAD mad := exists_mad.choose_spec.1

/-- Every infinite set of naturals meets some member of the family in an infinite set. -/
theorem mad_maximal {T : Set ℕ} (hT : T.Infinite) : ∃ A ∈ mad, (A ∩ T).Infinite := by
  by_contra h
  push Not at h
  have hAD : IsAD (insert T mad) := by
    refine ⟨?_, ?_, isAD_mad.2.2.trans (subset_insert _ _)⟩
    · rintro A (rfl | hA)
      · exact hT
      · exact isAD_mad.1 A hA
    · refine pairwise_insert.2 ⟨isAD_mad.2.1, fun B hB _ ↦ ⟨?_, ?_⟩⟩
      · rw [inter_comm]; exact h B hB
      · exact h B hB
  have hT' : T ∈ mad := exists_mad.choose_spec.2 hAD (subset_insert _ _) (mem_insert _ _)
  exact hT (by simpa using h T hT')

/-- The chosen family is infinite. -/
theorem mad_infinite : mad.Infinite :=
  (infinite_range_of_injective column_injective).mono isAD_mad.2.2

/-- Members of the chosen family. -/
def Idx : Type := {A : Set ℕ // A ∈ mad}

/-- Distinct members of the family have finite intersection. -/
theorem Idx.inter_finite {A B : Idx} (h : A ≠ B) : (A.val ∩ B.val).Finite :=
  isAD_mad.2.1 A.property B.property fun h' ↦ h (Subtype.ext h')

/-! ### The space -/

/-- The points: naturals, one block point per member of the family, and a generic point. -/
inductive Pt : Type
  | nat : ℕ → Pt
  | blk : Idx → Pt
  | gen : Pt

/-- The naturals in a set of points. -/
def natsOf (C : Set Pt) : Set ℕ := {n | Pt.nat n ∈ C}

/-- The block points in a set of points. -/
def blocksOf (C : Set Pt) : Set Idx := {A | Pt.blk A ∈ C}

/-- The naturals of a set lying in none of its blocks. -/
def leftover (C : Set Pt) : Set ℕ := natsOf C \ ⋃ A ∈ blocksOf C, A.val

/-- Closed sets: the whole space, and sets avoiding the generic point with finitely many block
points, each with its whole block, and finitely many other naturals. -/
def IsClosedSet (C : Set Pt) : Prop :=
  C = univ ∨ (Pt.gen ∉ C ∧ (blocksOf C).Finite ∧ (∀ A ∈ blocksOf C, A.val ⊆ natsOf C) ∧
    (leftover C).Finite)

/-- A proper closed set meets a block whose point it omits in a finite set. -/
theorem IsClosedSet.inter_finite {C : Set Pt} (hC : IsClosedSet C) {A : Idx}
    (hA : Pt.blk A ∉ C) : (A.val ∩ natsOf C).Finite := by
  rcases hC with rfl | ⟨-, hF, -, hL⟩
  · exact absurd (mem_univ _) hA
  · have hfin : (leftover C ∪ ⋃ B ∈ blocksOf C, A.val ∩ B.val).Finite :=
      hL.union (hF.biUnion fun B hB ↦ Idx.inter_finite fun h ↦ by subst h; exact hA hB)
    refine hfin.subset ?_
    rintro n ⟨hnA, hnC⟩
    by_cases hn : n ∈ ⋃ B ∈ blocksOf C, B.val
    · obtain ⟨B, hB, hnB⟩ := mem_iUnion₂.1 hn
      exact Or.inr (mem_iUnion₂.2 ⟨B, hB, hnA, hnB⟩)
    · exact Or.inl ⟨hnC, hn⟩

/-- The empty set is closed. -/
theorem isClosedSet_empty : IsClosedSet ∅ :=
  Or.inr ⟨notMem_empty _, by simp [blocksOf], by simp [blocksOf], by simp [leftover, natsOf]⟩

/-- Unions of two closed sets are closed. -/
theorem IsClosedSet.union {C D : Set Pt} (hC : IsClosedSet C) (hD : IsClosedSet D) :
    IsClosedSet (C ∪ D) := by
  rcases hC with rfl | ⟨hC1, hC2, hC3, hC4⟩
  · exact Or.inl (univ_union _)
  rcases hD with rfl | ⟨hD1, hD2, hD3, hD4⟩
  · exact Or.inl (union_univ _)
  have hb : blocksOf (C ∪ D) = blocksOf C ∪ blocksOf D := rfl
  refine Or.inr ⟨fun h ↦ h.elim hC1 hD1, hb ▸ hC2.union hD2, ?_, ?_⟩
  · rintro A (hA | hA)
    · exact (hC3 A hA).trans fun n hn ↦ Or.inl hn
    · exact (hD3 A hA).trans fun n hn ↦ Or.inr hn
  · refine (hC4.union hD4).subset ?_
    rintro n ⟨hn | hn, hnb⟩
    · refine Or.inl ⟨hn, fun h ↦ hnb ?_⟩
      obtain ⟨A, hA, hnA⟩ := mem_iUnion₂.1 h
      exact mem_iUnion₂.2 ⟨A, Or.inl hA, hnA⟩
    · refine Or.inr ⟨hn, fun h ↦ hnb ?_⟩
      obtain ⟨A, hA, hnA⟩ := mem_iUnion₂.1 h
      exact mem_iUnion₂.2 ⟨A, Or.inr hA, hnA⟩

/-- Intersections of closed sets are closed. -/
theorem isClosedSet_sInter (𝒞 : Set (Set Pt)) (h𝒞 : 𝒞 ⊆ {C | IsClosedSet C}) :
    IsClosedSet (⋂₀ 𝒞) := by
  by_cases hall : ∀ C ∈ 𝒞, C = univ
  · exact Or.inl (sInter_eq_univ.2 hall)
  push Not at hall
  obtain ⟨C₀, hC₀, hne⟩ := hall
  obtain ⟨h1, h2, -, h4⟩ := (h𝒞 hC₀).resolve_left hne
  have hsub : ⋂₀ 𝒞 ⊆ C₀ := sInter_subset_of_mem hC₀
  have hbI : blocksOf (⋂₀ 𝒞) ⊆ blocksOf C₀ := fun A hA ↦ hsub hA
  refine Or.inr ⟨fun h ↦ h1 (hsub h), h2.subset hbI, ?_, ?_⟩
  · intro A hA n hn C hC
    rcases h𝒞 hC with rfl | ⟨-, -, h3, -⟩
    · exact mem_univ _
    · exact h3 A (hA C hC) hn
  · have hfin : ∀ A ∈ blocksOf C₀ \ blocksOf (⋂₀ 𝒞), (A.val ∩ natsOf (⋂₀ 𝒞)).Finite := by
      rintro A ⟨-, hA⟩
      simp only [blocksOf, mem_ofPred_eq, mem_sInter, not_forall] at hA
      obtain ⟨C, hC, hAC⟩ := hA
      exact ((h𝒞 hC).inter_finite hAC).subset
        (inter_subset_inter_right _ fun n hn ↦ hn C hC)
    refine (h4.union ((h2.sdiff).biUnion hfin)).subset ?_
    rintro n ⟨hn, hnb⟩
    by_cases h : n ∈ ⋃ A ∈ blocksOf C₀, A.val
    · obtain ⟨A, hA, hnA⟩ := mem_iUnion₂.1 h
      refine Or.inr (mem_iUnion₂.2 ⟨A, ⟨hA, fun hAI ↦ hnb ?_⟩, hnA, hn⟩)
      exact mem_iUnion₂.2 ⟨A, hAI, hnA⟩
    · exact Or.inl ⟨hsub hn, h⟩

/-- The topology whose closed sets are given by `IsClosedSet`. -/
instance : TopologicalSpace Pt :=
  TopologicalSpace.ofClosed {C | IsClosedSet C} isClosedSet_empty isClosedSet_sInter
    fun _ hC _ hD ↦ IsClosedSet.union hC hD

/-- The closed sets of the space. -/
theorem isClosed_iff {C : Set Pt} : IsClosed C ↔ IsClosedSet C := by
  rw [← isOpen_compl_iff]
  change Cᶜᶜ ∈ {C | IsClosedSet C} ↔ _
  rw [compl_compl]
  rfl

/-- The closed set `B_A` of a block. -/
def blockSet (A : Idx) : Set Pt := {z | z = Pt.blk A ∨ ∃ n ∈ A.val, z = Pt.nat n}

/-- The only block point of `B_A` is `b_A`. -/
theorem blocksOf_blockSet (A : Idx) : blocksOf (blockSet A) = {A} := by
  ext B; simp [blocksOf, blockSet]

/-- The naturals of `B_A` are those of `A`. -/
theorem natsOf_blockSet (A : Idx) : natsOf (blockSet A) = A.val := by
  ext n; simp [natsOf, blockSet]

/-- Block sets are closed. -/
theorem isClosed_blockSet (A : Idx) : IsClosed (blockSet A) := by
  rw [isClosed_iff]
  refine Or.inr ⟨by simp [blockSet], by simp [blocksOf_blockSet], ?_, ?_⟩
  · rw [blocksOf_blockSet, natsOf_blockSet]
    rintro B rfl
    exact subset_rfl
  · convert finite_empty
    simp [leftover, blocksOf_blockSet, natsOf_blockSet]

/-- Singletons of naturals are closed. -/
theorem isClosed_nat (n : ℕ) : IsClosed ({Pt.nat n} : Set Pt) := by
  rw [isClosed_iff]
  have hb : blocksOf {Pt.nat n} = ∅ := by ext; simp [blocksOf]
  refine Or.inr ⟨by simp, by simp [hb], by simp [hb], ?_⟩
  refine (finite_singleton n).subset ?_
  intro m hm
  simpa [natsOf] using hm.1

/-- A closed set containing a block point contains its block. -/
theorem blockSet_subset {A : Idx} {C : Set Pt} (hC : IsClosed C) (h : Pt.blk A ∈ C) :
    blockSet A ⊆ C := by
  rcases isClosed_iff.1 hC with rfl | ⟨-, -, h3, -⟩
  · exact subset_univ _
  · rintro z (rfl | ⟨n, hn, rfl⟩)
    · exact h
    · exact h3 A h hn

/-- A closed set containing the generic point is everything. -/
theorem eq_univ_of_gen_mem {C : Set Pt} (hC : IsClosed C) (h : Pt.gen ∈ C) : C = univ :=
  (isClosed_iff.1 hC).resolve_right fun h' ↦ h'.1 h

/-- Closure of a natural. -/
theorem closure_nat (n : ℕ) : closure ({Pt.nat n} : Set Pt) = {Pt.nat n} :=
  (isClosed_nat n).closure_eq

/-- Closure of a block point. -/
theorem closure_blk (A : Idx) : closure ({Pt.blk A} : Set Pt) = blockSet A :=
  subset_antisymm (closure_minimal (by simp [blockSet]) (isClosed_blockSet A))
    (blockSet_subset isClosed_closure (subset_closure rfl))

/-- Closure of the generic point. -/
theorem closure_gen : closure ({Pt.gen} : Set Pt) = univ :=
  eq_univ_of_gen_mem isClosed_closure (subset_closure rfl)

/-- The space is `T₀`. -/
instance : T0Space Pt := by
  rw [t0Space_iff_inseparable]
  intro x y hxy
  rw [inseparable_iff_closure_eq] at hxy
  have h1 : x ∈ closure {y} := hxy ▸ subset_closure (mem_singleton x)
  have h2 : y ∈ closure {x} := hxy.symm ▸ subset_closure (mem_singleton y)
  clear hxy
  cases x <;> cases y <;>
    simp_all [closure_nat, closure_blk, closure_gen, blockSet]

/-- The space is quasi-sober. -/
instance : QuasiSober Pt := by
  refine ⟨fun {S} hS hSc ↦ ?_⟩
  rcases isClosed_iff.1 hSc with rfl | ⟨hg, hF, -, hL⟩
  · exact ⟨Pt.gen, closure_gen⟩
  classical
  let 𝒮 : Finset (Set Pt) :=
    hF.toFinset.image blockSet ∪ hL.toFinset.image fun n ↦ ({Pt.nat n} : Set Pt)
  have hcl : ∀ z ∈ 𝒮, IsClosed z := by
    intro z hz
    rcases Finset.mem_union.1 hz with hz | hz
    · obtain ⟨A, -, rfl⟩ := Finset.mem_image.1 hz; exact isClosed_blockSet A
    · obtain ⟨n, -, rfl⟩ := Finset.mem_image.1 hz; exact isClosed_nat n
  have hcov : S ⊆ ⋃₀ (𝒮 : Set (Set Pt)) := by
    intro z hz
    cases z with
    | gen => exact absurd hz hg
    | blk A =>
      exact ⟨blockSet A, Finset.mem_union_left _ (Finset.mem_image_of_mem _
        (hF.mem_toFinset.2 hz)), Or.inl rfl⟩
    | nat n =>
      by_cases hn : n ∈ ⋃ A ∈ blocksOf S, A.val
      · obtain ⟨A, hA, hnA⟩ := mem_iUnion₂.1 hn
        exact ⟨blockSet A, Finset.mem_union_left _ (Finset.mem_image_of_mem _
          (hF.mem_toFinset.2 hA)), Or.inr ⟨n, hnA, rfl⟩⟩
      · exact ⟨{Pt.nat n}, Finset.mem_union_right _ (Finset.mem_image_of_mem _
          (hL.mem_toFinset.2 ⟨hz, hn⟩)), rfl⟩
  obtain ⟨z, hz, hSz⟩ := isIrreducible_iff_sUnion_isClosed.1 hS 𝒮 hcl hcov
  rcases Finset.mem_union.1 hz with hz | hz
  · obtain ⟨A, hA, rfl⟩ := Finset.mem_image.1 hz
    refine ⟨Pt.blk A, ?_⟩
    rw [IsGenericPoint, closure_blk]
    exact subset_antisymm (blockSet_subset hSc (hF.mem_toFinset.1 hA)) hSz
  · obtain ⟨n, -, rfl⟩ := Finset.mem_image.1 hz
    refine ⟨Pt.nat n, ?_⟩
    rw [IsGenericPoint, closure_nat]
    obtain ⟨w, hw⟩ := hS.nonempty
    have := hSz hw
    rw [mem_singleton_iff] at this
    subst this
    exact subset_antisymm (singleton_subset_iff.2 hw) hSz

/-- The space is sober. -/
theorem soberSpace : TopologyByExample.SoberSpace Pt := {}

/-! ### Noetherianity -/

/-- A measure on open sets, read off their closed complements: whether the complement is the whole
space, the number of its block points and the number of its leftover naturals. -/
noncomputable def measure (U : Opens Pt) : ℕ × ℕ × ℕ :=
  if (U : Set Pt)ᶜ = univ then (1, 0, 0)
  else (0, (blocksOf (U : Set Pt)ᶜ).ncard, (leftover (U : Set Pt)ᶜ).ncard)

/-- The measure decreases strictly (lexicographically) along strictly increasing open sets. -/
theorem measure_lt {U V : Opens Pt} (h : U < V) :
    Prod.Lex (· < ·) (Prod.Lex (· < ·) (· < ·)) (measure V) (measure U) := by
  have hDC : (V : Set Pt)ᶜ ⊂ (U : Set Pt)ᶜ :=
    compl_lt_compl_iff_lt.2 (SetLike.coe_ssubset_coe.2 h)
  have hD : IsClosedSet (V : Set Pt)ᶜ := isClosed_iff.1 V.isOpen.isClosed_compl
  have hC : IsClosedSet (U : Set Pt)ᶜ := isClosed_iff.1 U.isOpen.isClosed_compl
  have hDne : (V : Set Pt)ᶜ ≠ univ := fun h' ↦ hDC.2 (h' ▸ subset_univ _)
  unfold measure
  simp only [hDne, ite_false]
  by_cases hCu : (U : Set Pt)ᶜ = univ
  · simp only [hCu, ite_true]
    exact Prod.Lex.left _ _ zero_lt_one
  simp only [hCu, ite_false]
  obtain ⟨-, -, hD3, -⟩ := hD.resolve_left hDne
  obtain ⟨hC1, hC2, -, hC4⟩ := hC.resolve_left hCu
  have hb : blocksOf (V : Set Pt)ᶜ ⊆ blocksOf (U : Set Pt)ᶜ := fun A hA ↦ hDC.1 hA
  rcases hb.eq_or_ssubset with heq | hlt
  · refine Prod.Lex.right _ ?_
    rw [heq]
    refine Prod.Lex.right _ (ncard_lt_ncard ?_ hC4)
    rw [ssubset_iff_of_subset]
    · obtain ⟨z, hzC, hzD⟩ := exists_of_ssubset hDC
      cases z with
      | gen => exact absurd hzC hC1
      | blk A => exact absurd (heq ▸ hzC : A ∈ blocksOf (V : Set Pt)ᶜ) hzD
      | nat n =>
        refine ⟨n, ⟨hzC, fun hn ↦ hzD ?_⟩, fun hn ↦ hzD hn.1⟩
        obtain ⟨A, hA, hnA⟩ := mem_iUnion₂.1 hn
        exact hD3 A (heq ▸ hA) hnA
    · rintro n ⟨hn, hnb⟩
      exact ⟨hDC.1 hn, heq ▸ hnb⟩
  · exact Prod.Lex.right _ (Prod.Lex.left _ _ (ncard_lt_ncard hlt hC2))

/-- The space is Noetherian. -/
theorem noetherianSpace : NoetherianSpace Pt := by
  constructor
  have hwf : WellFounded (Prod.Lex (α := ℕ) (· < ·) (Prod.Lex (α := ℕ) (β := ℕ) (· < ·) (· < ·))) :=
    WellFounded.prod_lex wellFounded_lt (WellFounded.prod_lex wellFounded_lt wellFounded_lt)
  exact (Subrelation.wf (fun {_ _} h ↦ measure_lt h) (InvImage.wf measure hwf)).apply

/-! ### Failure of radiality -/

/-- The generic point lies in the closure of the naturals. -/
theorem gen_mem_closure : Pt.gen ∈ closure (range Pt.nat) := by
  rcases isClosed_iff.1 (isClosed_closure (s := range Pt.nat)) with h | ⟨-, hF, -, -⟩
  · rw [h]; exact mem_univ _
  · exfalso
    have hfin : (Subtype.val '' blocksOf (closure (range Pt.nat))).Finite := hF.image _
    obtain ⟨A, hAm, hAF⟩ := (mad_infinite.sdiff hfin).nonempty
    have hA : Pt.blk ⟨A, hAm⟩ ∉ closure (range Pt.nat) := fun h ↦ hAF ⟨_, h, rfl⟩
    have := (isClosed_iff.1 isClosed_closure).inter_finite hA
    exact isAD_mad.1 A hAm (this.subset fun n hn ↦ ⟨hn, subset_closure ⟨n, rfl⟩⟩)

/-- The space is not radial. -/
theorem not_radialSpace : ¬ TopologyByExample.RadialSpace Pt := by
  rintro ⟨h⟩
  obtain ⟨S, hne, _, _, hSA, hS⟩ := h (range Pt.nat) Pt.gen gen_mem_closure
  have hnat : ∀ s : S, ∃ k, (s : Pt) = Pt.nat k := fun s ↦ by
    obtain ⟨k, hk⟩ := hSA s.property; exact ⟨k, hk.symm⟩
  choose idx hidx using hnat
  have hinj : Injective idx := fun a b hab ↦ Subtype.ext (by rw [hidx a, hidx b, hab])
  have : Countable S := hinj.countable
  by_cases hmax : ∃ m : S, ∀ s : S, s ≤ m
  · obtain ⟨m, hm⟩ := hmax
    have hW : ({Pt.nat (idx m)}ᶜ : Set Pt) ∈ 𝓝 Pt.gen :=
      (isClosed_nat _).isOpen_compl.mem_nhds (by simp)
    obtain ⟨s₀, hs₀⟩ := eventually_atTop.1 (hS hW)
    exact hs₀ m (hm s₀) (hidx m)
  · push Not at hmax
    obtain ⟨e, he⟩ := exists_surjective_nat S
    let t : ℕ → S := fun n ↦ (Finset.range (n + 1)).sup' Finset.nonempty_range_add_one e
    have hmono : Monotone t := fun a b hab ↦
      Finset.sup'_mono e (Finset.range_subset_range.2 (by omega)) _
    have hle : ∀ n, e n ≤ t n := fun n ↦ Finset.le_sup' e (Finset.self_mem_range_succ n)
    set T : Set ℕ := range (idx ∘ t)
    have hT : T.Infinite := by
      intro hTf
      have hfin : (range t).Finite :=
        (hTf.preimage hinj.injOn).subset (by rintro _ ⟨n, rfl⟩; exact ⟨n, rfl⟩)
      obtain ⟨M, hM⟩ := hfin.bddAbove
      obtain ⟨s, hs⟩ := hmax M
      obtain ⟨k, rfl⟩ := he s
      exact lt_irrefl _ (hs.trans_le ((hle k).trans (hM ⟨k, rfl⟩)))
    obtain ⟨A, hAm, hAT⟩ := mad_maximal hT
    have hW : (blockSet ⟨A, hAm⟩)ᶜ ∈ 𝓝 Pt.gen :=
      (isClosed_blockSet _).isOpen_compl.mem_nhds (by simp [blockSet])
    obtain ⟨s₀, hs₀⟩ := eventually_atTop.1 (hS hW)
    obtain ⟨k, rfl⟩ := he s₀
    have hfin : ((idx ∘ t) '' Iio k).Finite := (finite_Iio k).image _
    obtain ⟨m, ⟨hmA, n, hn⟩, hm⟩ := (hAT.sdiff hfin).nonempty
    have hkn : k ≤ n := by
      by_contra hlt
      exact hm ⟨n, not_le.1 hlt, hn⟩
    refine hs₀ (t n) ((hle k).trans (hmono hkn)) ?_
    rw [hidx (t n)]
    rw [← hn] at hmA
    exact Or.inr ⟨idx (t n), hmA, rfl⟩

end TopologyByExample.MadColumnsNoetherian

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.TwoBottomChains
section _Consolidated_002

/-!
# A hereditarily paracompact meagre space that is not coherent

The witness is a countable Alexandrov space: two points `a` and `b` lie below every point of
countably many disjoint chains `c i 0 < c i 1 < ⋯`, and the open sets are the upward closed sets.

* A subspace containing `a` or `b` is compact. A subspace containing neither is the disjoint union
  of its traces on the chains; each trace is open and is contained in every open set containing
  its least element, so the traces form a locally finite open refinement of any open cover.
* No point is open-dense: every nonempty open set contains chain points of arbitrarily large
  height, which are not in the closure of a given point. So every singleton is nowhere dense and
  the countable space is meagre.
* The open sets `{b}ᶜ` and `{a}ᶜ` are saturated and compact (every open set containing `a`
  contains `{b}ᶜ`), but their intersection is the union of the chains, an infinite disjoint union
  of open sets, which is not compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.TwoBottomChains

/-- The points: two bottom points and the points `c i j` of countably many chains. -/
inductive Pt : Type
  | a
  | b
  | c (i j : ℕ)
  deriving DecidableEq

/-- A set is upward closed: it contains every chain point once it contains a bottom point, and it
is closed upwards along each chain. -/
def IsUp (U : Set Pt) : Prop :=
  (Pt.a ∈ U → ∀ i j, Pt.c i j ∈ U) ∧ (Pt.b ∈ U → ∀ i j, Pt.c i j ∈ U) ∧
    ∀ i j, Pt.c i j ∈ U → Pt.c i (j + 1) ∈ U

/-- The Alexandrov topology whose open sets are the upward closed sets. -/
instance : TopologicalSpace Pt where
  IsOpen := IsUp
  isOpen_univ := ⟨fun _ _ _ ↦ trivial, fun _ _ _ ↦ trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter s t hs ht :=
    ⟨fun h i j ↦ ⟨hs.1 h.1 i j, ht.1 h.2 i j⟩, fun h i j ↦ ⟨hs.2.1 h.1 i j, ht.2.1 h.2 i j⟩,
      fun i j h ↦ ⟨hs.2.2 i j h.1, ht.2.2 i j h.2⟩⟩
  isOpen_sUnion F hF := by
    refine ⟨?_, ?_, ?_⟩
    · rintro ⟨U, hU, ha⟩ i j
      exact ⟨U, hU, (hF U hU).1 ha i j⟩
    · rintro ⟨U, hU, hb⟩ i j
      exact ⟨U, hU, (hF U hU).2.1 hb i j⟩
    · rintro i j ⟨U, hU, h⟩
      exact ⟨U, hU, (hF U hU).2.2 i j h⟩

/-- Open sets are exactly the upward closed sets. -/
theorem isOpen_iff {U : Set Pt} : IsOpen U ↔ IsUp U := Iff.rfl

/-- The points form a countable type. -/
instance : Countable Pt := by
  let f : Pt → Option (Option (ℕ × ℕ)) := fun
    | .a => none
    | .b => some none
    | .c i j => some (some (i, j))
  refine Function.Injective.countable (f := f) ?_
  rintro (_ | _ | ⟨i, j⟩) (_ | _ | ⟨i', j'⟩) h <;> simp_all [f]

/-- Open sets are closed upwards along chains. -/
theorem chain_mem {U : Set Pt} (hU : IsOpen U) {i j k : ℕ} (h : Pt.c i j ∈ U) (hjk : j ≤ k) :
    Pt.c i k ∈ U := by
  induction hjk with
  | refl => exact h
  | step _ ih => exact hU.2.2 _ _ ih

/-- The height of a point: zero for the bottom points and `j` for `c i j`. -/
def height : Pt → ℕ
  | .a => 0
  | .b => 0
  | .c _ j => j

/-- The final segment of the chain `i` from height `n` on. -/
def tail (i n : ℕ) : Set Pt := {x | ∃ j, n ≤ j ∧ x = Pt.c i j}

/-- Final segments of chains are open. -/
theorem isOpen_tail (i n : ℕ) : IsOpen (tail i n) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro ⟨j, -, h⟩
    cases h
  · rintro ⟨j, -, h⟩
    cases h
  · rintro i' j ⟨k, hk, h⟩
    injection h with h1 h2
    subst h1 h2
    exact ⟨j + 1, by omega, rfl⟩

/-- Every nonempty open set contains a chain point. -/
theorem exists_c_mem {U : Set Pt} (hU : IsOpen U) {x : Pt} (hx : x ∈ U) :
    ∃ i j, Pt.c i j ∈ U := by
  cases x with
  | a => exact ⟨0, 0, hU.1 hx 0 0⟩
  | b => exact ⟨0, 0, hU.2.1 hx 0 0⟩
  | c i j => exact ⟨i, j, hx⟩

/-- Every singleton is nowhere dense. -/
theorem isNowhereDense_singleton (x : Pt) : IsNowhereDense ({x} : Set Pt) := by
  refine eq_empty_iff_forall_notMem.2 fun y hy ↦ ?_
  obtain ⟨i, j, hij⟩ := exists_c_mem isOpen_interior hy
  have hz : Pt.c i (j + height x + 1) ∈ interior (closure ({x} : Set Pt)) :=
    chain_mem isOpen_interior hij (by omega)
  obtain ⟨w, hw, rfl⟩ := mem_closure_iff.1 (interior_subset hz) (tail i (j + height x + 1))
    (isOpen_tail _ _) ⟨_, le_rfl, rfl⟩
  obtain ⟨k, hk, rfl⟩ := hw
  simp [height] at hk

/-- The space is meagre in itself. -/
theorem isMeagre_univ : IsMeagre (univ : Set Pt) := by
  have : (univ : Set Pt) = ⋃ x : Pt, {x} := by ext; simp
  rw [this]
  exact isMeagre_iUnion fun x ↦ (isNowhereDense_singleton x).isMeagre

/-- A set containing a point all of whose open neighbourhoods contain the set is compact. -/
theorem isCompact_of_forall_isOpen {X : Type*} [TopologicalSpace X] {S : Set X} {x : X}
    (hx : x ∈ S) (h : ∀ U : Set X, IsOpen U → x ∈ U → S ⊆ U) : IsCompact S := by
  intro f hf hfS
  refine ⟨x, hx, ?_⟩
  have hle : f ≤ 𝓝 x := (nhds_basis_opens x).ge_iff.2 fun U hU ↦
    mem_of_superset (le_principal_iff.1 hfS) (h U hU.2 hU.1)
  rw [ClusterPt, inf_eq_right.2 hle]
  exact hf

/-- Every subset not containing `b` but containing `a` is compact. -/
theorem isCompact_diff_b {S : Set Pt} (ha : Pt.a ∈ S) : IsCompact (S \ {Pt.b}) := by
  refine isCompact_of_forall_isOpen (x := Pt.a) ⟨ha, by simp⟩ fun U hU haU y hy ↦ ?_
  rcases y with _ | _ | ⟨i, j⟩
  · exact haU
  · exact (hy.2 rfl).elim
  · exact hU.1 haU i j

/-- Every subset not containing `a` but containing `b` is compact. -/
theorem isCompact_diff_a {S : Set Pt} (hb : Pt.b ∈ S) : IsCompact (S \ {Pt.a}) := by
  refine isCompact_of_forall_isOpen (x := Pt.b) ⟨hb, by simp⟩ fun U hU hbU y hy ↦ ?_
  rcases y with _ | _ | ⟨i, j⟩
  · exact (hy.2 rfl).elim
  · exact hbU
  · exact hU.2.1 hbU i j

/-- A subset containing a bottom point is compact. -/
theorem isCompact_of_bottom_mem {S : Set Pt} (h : Pt.a ∈ S ∨ Pt.b ∈ S) : IsCompact S := by
  rcases h with ha | hb
  · rw [← sdiff_union_inter S {Pt.b}]
    exact (isCompact_diff_b ha).union ((finite_singleton _).subset inter_subset_right).isCompact
  · rw [← sdiff_union_inter S {Pt.a}]
    exact (isCompact_diff_a hb).union ((finite_singleton _).subset inter_subset_right).isCompact

/-- The chain `i`. -/
def chain (i : ℕ) : Set Pt := tail i 0

/-- A subspace avoiding both bottom points is paracompact. -/
theorem paracompactSpace_of_chains {S : Set Pt} (ha : Pt.a ∉ S) (hb : Pt.b ∉ S) :
    ParacompactSpace S := by
  classical
  refine ⟨fun α s hso hsU ↦ ?_⟩
  let P : ℕ → Set S := fun i ↦ Subtype.val ⁻¹' chain i
  have hPo : ∀ i, IsOpen (P i) := fun i ↦ (isOpen_tail i 0).preimage continuous_subtypeVal
  have hmem : ∀ x : S, ∃ i j, x.val = Pt.c i j := by
    rintro ⟨_ | _ | ⟨i, j⟩, hx⟩
    · exact (ha hx).elim
    · exact (hb hx).elim
    · exact ⟨i, j, rfl⟩
  have hdisj : ∀ {i i' : ℕ} {x : S}, x ∈ P i → x ∈ P i' → i = i' := by
    rintro i i' x ⟨j, -, hj⟩ ⟨j', -, hj'⟩
    rw [hj] at hj'
    cases hj'
    rfl
  refine ⟨{i : ℕ // (P i).Nonempty}, fun i ↦ P i, fun i ↦ hPo i, ?_, ?_, ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, j, hx⟩ := hmem x
    exact mem_iUnion.2 ⟨⟨i, x, j, Nat.zero_le _, hx⟩, j, Nat.zero_le _, hx⟩
  · intro x
    obtain ⟨i, j, hx⟩ := hmem x
    have hxi : x ∈ P i := ⟨j, Nat.zero_le _, hx⟩
    refine ⟨P i, (hPo i).mem_nhds hxi, ?_⟩
    refine Subsingleton.finite fun k hk l hl ↦ ?_
    obtain ⟨y, hyk, hyi⟩ := hk
    obtain ⟨z, hzl, hzi⟩ := hl
    exact Subtype.ext ((hdisj hyk hyi).trans (hdisj hzl hzi).symm)
  · rintro ⟨i, hne⟩
    have hex : ∃ j, Pt.c i j ∈ S := by
      obtain ⟨⟨_, hy⟩, j, -, rfl⟩ := hne
      exact ⟨j, hy⟩
    let m : S := ⟨Pt.c i (Nat.find hex), Nat.find_spec hex⟩
    obtain ⟨a, ham⟩ := mem_iUnion.1 (hsU.symm ▸ mem_univ m : m ∈ ⋃ a, s a)
    refine ⟨a, ?_⟩
    obtain ⟨W, hW, hWs⟩ := isOpen_induced_iff.1 (hso a)
    rintro ⟨y, hy⟩ ⟨j, -, hyj⟩
    simp only at hyj
    subst hyj
    have hmW : Pt.c i (Nat.find hex) ∈ W := by
      have : m ∈ Subtype.val ⁻¹' W := hWs ▸ ham
      exact this
    have : Pt.c i j ∈ W := chain_mem hW hmW (Nat.find_min' hex hy)
    have : (⟨Pt.c i j, hy⟩ : S) ∈ Subtype.val ⁻¹' W := this
    rwa [hWs] at this

/-- The space is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace Pt := by
  refine ⟨fun S ↦ ?_⟩
  by_cases h : Pt.a ∈ S ∨ Pt.b ∈ S
  · have : CompactSpace S := isCompact_iff_compactSpace.1 (isCompact_of_bottom_mem h)
    infer_instance
  · push Not at h
    exact paracompactSpace_of_chains h.1 h.2

/-- The space is not coherent: `{b}ᶜ` and `{a}ᶜ` are compact and saturated, but their
intersection, the union of the chains, is not compact. -/
theorem not_coherentSpace : ¬ CoherentSpace Pt := by
  intro h
  have hopen1 : IsOpen ({Pt.b}ᶜ : Set Pt) := by
    refine ⟨fun _ _ _ ↦ by simp, fun h ↦ (h rfl).elim, fun _ _ _ ↦ by simp⟩
  have hopen2 : IsOpen ({Pt.a}ᶜ : Set Pt) := by
    refine ⟨fun h ↦ (h rfl).elim, fun _ _ _ ↦ by simp, fun _ _ _ ↦ by simp⟩
  have hc1 : IsCompact ({Pt.b}ᶜ : Set Pt) := by
    simpa [compl_eq_univ_sdiff] using isCompact_diff_b (S := univ) (mem_univ _)
  have hc2 : IsCompact ({Pt.a}ᶜ : Set Pt) := by
    simpa [compl_eq_univ_sdiff] using isCompact_diff_a (S := univ) (mem_univ _)
  have hK := h.isCompact_inter _ _ hc1 (TopologyByExample.IsOpen.isSaturated hopen1) hc2
    (TopologyByExample.IsOpen.isSaturated hopen2)
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun i ↦ chain i) (fun i ↦ isOpen_tail i 0)
    (by
      rintro (_ | _ | ⟨i, j⟩) hx
      · exact (hx.2 rfl).elim
      · exact (hx.1 rfl).elim
      · exact mem_iUnion.2 ⟨i, j, Nat.zero_le _, rfl⟩)
  have hmem : Pt.c (t.sup id + 1) 0 ∈ ({Pt.b}ᶜ ∩ {Pt.a}ᶜ : Set Pt) := by simp
  obtain ⟨i, hi, hci⟩ := mem_iUnion₂.1 (ht hmem)
  obtain ⟨j, -, hj⟩ := hci
  cases hj
  have : t.sup id + 1 ≤ t.sup id := Finset.le_sup (f := id) hi
  omega

end TopologyByExample.TwoBottomChains

end
end _Consolidated_002
