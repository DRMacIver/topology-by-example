/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SourceVariants
public import TopologyByExample.Spaces.RSWPol

/-!
# TBE-OP-11751: Pol's compactum and transfinite dimensions

Pol's compactum is compact metrizable, has a transfinite covering dimension, and has no
transfinite small inductive dimension. Since it is compact, each of its Hausdorff
compactifications is homeomorphic to it.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Resolved.TbeOp11751

/-- A compact weakly infinite-dimensional Hausdorff space has a transfinite covering dimension. -/
theorem exists_trdim (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [WeaklyInfiniteDimensionalSpace X] :
    ∃ α : Ordinal.{0}, PearlTopologyProceedings1.TransfiniteCoveringDimLe α X := by
  let Pair := {p : Set X × Set X // IsClosed p.1 ∧ IsClosed p.2 ∧ Disjoint p.1 p.2}
  let IsEssential (σ : Set Pair) : Prop :=
    σ.Finite ∧ ¬ ∃ U V : Pair → Set X,
      (∀ p ∈ σ, IsOpen (U p) ∧ IsOpen (V p) ∧ Disjoint (U p) (V p) ∧
        p.val.1 ⊆ U p ∧ p.val.2 ⊆ V p) ∧
      (⋂ p ∈ σ, (U p ∪ V p)ᶜ) = ∅
  let R : Set Pair → Set Pair → Prop := fun τ σ ↦
    σ.Finite ∧ ∃ a ∉ σ, τ = insert a σ ∧ IsEssential τ
  have hwf : WellFounded R := by
    rw [wellFounded_iff_isEmpty_descending_chain]
    refine ⟨fun ⟨s, hs⟩ ↦ ?_⟩
    choose hfin a ha heq hess using hs
    have hmono : Monotone s := monotone_nat_of_le_succ fun n ↦ by
      rw [heq n]; exact subset_insert _ _
    have hamem : ∀ n m, n < m → a n ∈ s m := fun n m h ↦
      hmono (Nat.succ_le_of_lt h) (heq n ▸ mem_insert _ _)
    have hinj : Injective a := by
      intro n m h
      rcases lt_trichotomy n m with hlt | he | hlt
      · exact absurd (h ▸ hamem n m hlt) (ha m)
      · exact he
      · exact absurd (h ▸ hamem m n hlt) (ha n)
    obtain ⟨L, hL, hLe⟩ := WeaklyInfiniteDimensionalSpace.out (fun n ↦ (a n).val.1)
      (fun n ↦ (a n).val.2) (fun n ↦ (a n).property)
    obtain ⟨u, hu⟩ := isCompact_univ.elim_finite_subfamily_closed L (fun n ↦ (hL n).1)
      (by rw [hLe]; exact disjoint_bot_right)
    obtain ⟨N, hN⟩ := u.exists_nat_subset_range
    choose _ U V hU hV hUV hAU hBV hcompl using hL
    have hnorm : ∀ p : Pair, ∃ G H : Set X, IsOpen G ∧ IsOpen H ∧ p.val.1 ⊆ G ∧
        p.val.2 ⊆ H ∧ Disjoint G H := fun p ↦
      normal_separation p.property.1 p.property.2.1 p.property.2.2
    choose G H hG hH hAG hBH hGH using hnorm
    classical
    refine (hess N).2 ⟨fun p ↦ if h : ∃ n, a n = p then U h.choose else G p,
      fun p ↦ if h : ∃ n, a n = p then V h.choose else H p, fun p _ ↦ ?_, ?_⟩
    · by_cases h : ∃ n, a n = p
      · simp only [dite_eq_left h]
        have e := h.choose_spec
        refine ⟨hU _, hV _, hUV _, ?_, ?_⟩
        · exact (congrArg (fun q : Pair ↦ q.val.1) e).symm.subset.trans (hAU _)
        · exact (congrArg (fun q : Pair ↦ q.val.2) e).symm.subset.trans (hBV _)
      · simp only [dite_eq_right h]
        exact ⟨hG p, hH p, hGH p, hAG p, hBH p⟩
    · refine eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_
      have hxL : x ∈ ⋂ n ∈ u, L n := by
        refine mem_iInter₂.2 fun n hn ↦ ?_
        have hmem : a n ∈ s (N + 1) :=
          hamem n (N + 1) (Nat.lt_succ_of_lt (Finset.mem_range.1 (hN hn)))
        have h : ∃ k, a k = a n := ⟨n, rfl⟩
        have hk : h.choose = n := hinj h.choose_spec
        have := mem_iInter₂.1 hx (a n) hmem
        simp only [dite_eq_left h, hk] at this
        rw [hcompl n, compl_compl] at this
        exact this
      exact disjoint_left.1 hu (mem_univ x) hxL
  have : WellFounded R := hwf
  refine ⟨WellFounded.rank R ∅, WellFounded.rank R, le_rfl, fun σ a hσ ha he ↦ ?_⟩
  exact WellFounded.rank_lt_of_rel ⟨hσ, a, ha, rfl, he⟩

/-- A second countable space with a transfinite small inductive dimension is
countable-dimensional. -/
theorem countableDimensional_of_trind (K : Type) [TopologicalSpace K]
    [SecondCountableTopology K] (α : Ordinal.{0})
    (h : PearlTopologyProceedings1.TransfiniteSmallIndLe α K) : CountableDimensionalSpace K := by
  have key : ∃ A : ℕ → Set K, (univ : Set K) ⊆ ⋃ n, A n ∧ ∀ n, ZeroDimensionalSpace (A n) := by
    refine h (fun _ S ↦ ∃ A : ℕ → Set K, S ⊆ ⋃ n, A n ∧ ∀ n, ZeroDimensionalSpace (A n))
      fun γ S hS ↦ ?_
    let bd : Set K → Set K := fun V ↦ (S ∩ closure (S ∩ V)) \ V
    let 𝒱 : Set (Set K) := {V | IsOpen V ∧
      ∃ A : ℕ → Set K, bd V ⊆ ⋃ n, A n ∧ ∀ n, ZeroDimensionalSpace (A n)}
    have h𝒱 : ∀ x ∈ S, ∀ U : Set K, IsOpen U → x ∈ U → ∃ V ∈ 𝒱, x ∈ V ∧ V ⊆ U := by
      intro x hx U hU hxU
      obtain ⟨V, hVo, hxV, hVU, hbd⟩ := hS x hx U hU hxU
      refine ⟨V, ⟨hVo, ?_⟩, hxV, hVU⟩
      rcases hbd with he | ⟨β, _, hP⟩
      · refine ⟨fun _ ↦ ∅, ?_, fun _ ↦ inferInstance⟩
        change (S ∩ closure (S ∩ V)) \ V ⊆ _
        rw [he]; exact empty_subset _
      · exact hP
    have hcount : ∀ b : countableBasis K, ∃ T : Set (Set K), T.Countable ∧
        T ⊆ {V | V ∈ 𝒱 ∧ V ⊆ b.val} ∧ ⋃₀ T = ⋃₀ {V | V ∈ 𝒱 ∧ V ⊆ b.val} := by
      intro b
      obtain ⟨T, hTc, hTs, hTu⟩ :=
        isOpen_sUnion_countable {V | V ∈ 𝒱 ∧ V ⊆ b.val} fun V hV ↦ hV.1.1
      exact ⟨T, hTc, hTs, hTu⟩
    choose T hTc hTs hTu using hcount
    have : Countable (countableBasis K) := (countable_countableBasis K).to_subtype
    let 𝒲 : Set (Set K) := ⋃ b, T b
    have h𝒲c : 𝒲.Countable := countable_iUnion hTc
    have h𝒲𝒱 : 𝒲 ⊆ 𝒱 := iUnion_subset fun b V hV ↦ (hTs b hV).1
    have h𝒲 : ∀ x ∈ S, ∀ U : Set K, IsOpen U → x ∈ U → ∃ W ∈ 𝒲, x ∈ W ∧ W ⊆ U := by
      intro x hx U hU hxU
      obtain ⟨b, hb, hxb, hbU⟩ := (isBasis_countableBasis K).exists_subset_of_mem_open hxU hU
      obtain ⟨V, hV, hxV, hVb⟩ := h𝒱 x hx b ((isBasis_countableBasis K).isOpen hb) hxb
      have : x ∈ ⋃₀ T ⟨b, hb⟩ := by
        rw [hTu]; exact ⟨V, ⟨hV, hVb⟩, hxV⟩
      obtain ⟨W, hW, hxW⟩ := this
      exact ⟨W, mem_iUnion.2 ⟨_, hW⟩, hxW, (hTs _ hW).2.trans hbU⟩
    let Z : Set K := S \ ⋃ W ∈ 𝒲, bd W
    have hZ : ZeroDimensionalSpace Z := by
      refine ZeroDimensionalSpace.of_isTopologicalBasis
        (u := (fun W : Set K ↦ (Subtype.val ⁻¹' W : Set Z)) '' 𝒲) ?_ ?_
      · rintro _ ⟨W, hW, rfl⟩
        refine ⟨?_, (h𝒲𝒱 hW).1.preimage continuous_subtypeVal⟩
        refine isClosed_of_closure_subset fun z hz ↦ ?_
        by_contra hzW
        refine z.property.2 (mem_iUnion₂.2 ⟨W, hW, ⟨z.property.1, ?_⟩, hzW⟩)
        have := continuous_subtypeVal.closure_preimage_subset W hz
        rw [mem_preimage] at this
        refine mem_closure_iff.2 fun O hO hzO ↦ ?_
        obtain ⟨y, hyO, hyW⟩ := mem_closure_iff.1 hz (Subtype.val ⁻¹' O)
          (hO.preimage continuous_subtypeVal) hzO
        exact ⟨y, hyO, y.property.1, hyW⟩
      · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
        · rintro _ ⟨W, hW, rfl⟩
          exact (h𝒲𝒱 hW).1.preimage continuous_subtypeVal
        · intro z O hzO hO
          obtain ⟨O', hO', rfl⟩ := isOpen_induced_iff.1 hO
          obtain ⟨W, hW, hzW, hWO⟩ := h𝒲 z.val z.property.1 O' hO' hzO
          exact ⟨_, ⟨W, hW, rfl⟩, hzW, preimage_mono hWO⟩
    have : Countable 𝒲 := h𝒲c.to_subtype
    have hbd : ∀ W : 𝒲, ∃ A : ℕ → Set K, bd W.val ⊆ ⋃ n, A n ∧
        ∀ n, ZeroDimensionalSpace (A n) := fun W ↦ (h𝒲𝒱 W.property).2
    choose A hAc hAz using hbd
    let F : Option (𝒲 × ℕ) → Set K := fun o ↦ o.elim Z fun p ↦ A p.1 p.2
    obtain ⟨f, hf⟩ := exists_surjective_nat (Option (𝒲 × ℕ))
    refine ⟨fun n ↦ F (f n), ?_, fun n ↦ ?_⟩
    · have hcov : S ⊆ ⋃ o, F o := by
        intro x hx
        by_cases hxb : x ∈ ⋃ W ∈ 𝒲, bd W
        · obtain ⟨W, hW, hxW⟩ := mem_iUnion₂.1 hxb
          obtain ⟨n, hn⟩ := mem_iUnion.1 (hAc ⟨W, hW⟩ hxW)
          exact mem_iUnion.2 ⟨some (⟨W, hW⟩, n), hn⟩
        · exact mem_iUnion.2 ⟨none, hx, hxb⟩
      exact hcov.trans (iUnion_subset fun o ↦ by
        obtain ⟨n, rfl⟩ := hf o
        exact subset_iUnion (fun n ↦ F (f n)) n)
    · change ZeroDimensionalSpace (F (f n))
      rcases f n with _ | p
      · exact hZ
      · exact hAz p.1 p.2
  obtain ⟨A, hA, hz⟩ := key
  exact ⟨⟨A, univ_subset_iff.1 hA, hz⟩⟩

/-- There is a metrizable space with `trdim` none of whose compactifications has `trind`. -/
theorem proved : SourceVariants.MetrizableTrdimNoCompactificationWithTrind := by
  have := polCompactum_compact
  have := polCompactum_metrizable
  have := polCompactum_weaklyInfiniteDimensional
  obtain ⟨α, hα⟩ := exists_trdim PolCompactum
  refine ⟨PolCompactum, inferInstance, α, polCompactum_metrizable, hα,
    fun K _ e hK hK2 he hd β hβ ↦ ?_⟩
  have hsurj : Surjective e := by
    rw [← range_eq_univ, ← (isCompact_range he.continuous).isClosed.closure_eq]
    exact hd.closure_eq
  let h : PolCompactum ≃ₜ K := he.toHomeomorphOfSurjective hsurj
  have : SecondCountableTopology K := h.symm.isEmbedding.secondCountableTopology
  have := countableDimensional_of_trind K β hβ
  exact polCompactum_not_countableDimensional
    (PolishSpaces.countableDimensionalSpace_of_isEmbedding he)

end TopologyByExample.OpenProblems.Resolved.TbeOp11751
