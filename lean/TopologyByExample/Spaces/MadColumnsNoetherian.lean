/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties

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
