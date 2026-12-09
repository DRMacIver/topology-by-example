/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Cofinality.Club
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN
public import TopologyByExample.Spaces.CompactSuslinInterval
public import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
public import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SigmaCompactZeroDimensional

/-!
# `σ`-centred NSV `γℕ` compactum and Bucket 11 Suslin–NSV witness spaces

This file strengthens the Nyikos–Soukup–Veličković (1995) `γℕ` compactum construction from
`MA(ℵ₁) ∧ ExistsNSVTower` to `MA(σ-centred) ∧ ¬CH ∧ ExistsSigmaCentredNSVTower`, which is
compatible with the existence of a binary Souslin tree (`ST`) in Model 6b:

1. **Stronger combinatorial axiom** (`OrdinalCombinatorics.ExistsSigmaCentredNSVTower`):
   existence of an increasing `ω₁`-tower `A` on `ℕ` such that every NSV poset `P(A, C)` over a
   club `C ⊆ ω₁` is `σ`-centred, together with `existsNSVTower_of_existsSigmaCentredNSVTower`.
2. **NSV Lemma 2.1 under `MA(σ-centred) ∧ ¬CH`**
   (`GammaNSpace.completelyNormalSpace_gammaN_of_maSigmaCentred`):
   for an increasing `ω₁`-tower `A` whose club posets `P(A, C)` are `σ`-centred, `GammaN A` (and
   hence its one-point compactification `OnePoint (GammaN A)`) is completely normal (`T₅*`).
3. **The `σ`-centred NSV `γℕ` compactum** (`NsvGammaNCompactSigmaCentred.Space`):
   `OnePoint (GammaN (tower hNSV))` with its complete compactum profile (compact, Hausdorff,
   `|X| ≤ 𝔠`, `w ≤ 𝔠`, scattered, zero-dimensional, separable, ccc, `T₅*`, radial, sequentially
   compact, has nontrivial convergent sequences, not countably tight, not hereditarily separable,
   not hereditarily paracompact, disconnected).
4. **Two new Bucket 11 conditional witness spaces** under
   `ST ∧ MA(σ-centred) ∧ ¬CH ∧ ExistsSigmaCentredNSVTower`:
   * `SuslinIntervalPlusNsvGammaN.Space`:
     `SuslinProductCone.Interval hST ⊕ NsvGammaNCompactSigmaCentred.Space hMA hNotCH hNSV`
     (`|X| ≤ 𝔠`, `w ≤ 𝔠`, `ccc`, `¬Sep`, `Rad`, `¬(t ≤ ω)`, `SeqC`, `Conv`, `T₅*`, `¬ZD`, `¬C`).
   * `SuslinDoubleArrowPlusNsvGammaN.Space`:
     `SuslinDoubleArrow.ConditionalSpace hST ⊕ NsvGammaNCompactSigmaCentred.Space hMA hNotCH hNSV`
     (`|X| ≤ 𝔠`, `w ≤ 𝔠`, `ccc`, `¬Sep`, `Rad`, `¬(t ≤ ω)`, `SeqC`, `Conv`, `T₅*`, `ZD`, `¬C`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function Order
open scoped TopologyByExample OnePoint

/-! ## Section 1: `σ`-centred NSV tower axiom and `MA(σ-centred)` cofinal form -/

namespace TopologyByExample.OrdinalCombinatorics

/-- Existence of an increasing `ω₁`-tower `A` on `ℕ` such that the NSV poset `P(A, C)` is
`σ`-centred for every club `C ⊆ ω₁`. -/
def ExistsSigmaCentredNSVTower : Prop :=
  ∃ A : _root_.TopologyByExample.OmegaOne → Set ℕ,
    IsIncreasingOmega1Tower A ∧
    ∀ C : Set _root_.TopologyByExample.OmegaOne, IsClub C →
      SetTheory.IsSigmaCentred (nsvPoset A C)

/-- Every `σ`-centred NSV tower is in particular a ccc NSV tower. -/
theorem existsNSVTower_of_existsSigmaCentredNSVTower
    (h : ExistsSigmaCentredNSVTower) : ExistsNSVTower := by
  obtain ⟨A, hA, hSC⟩ := h
  exact ⟨A, hA, fun C hC ↦ SetTheory.isSigmaCentred_ccc (hSC C hC)⟩

end TopologyByExample.OrdinalCombinatorics

namespace TopologyByExample.SetTheory

/-- `MA(σ-centred)` at cardinal `κ` is equivalent to the version requiring only dense
(`IsCofinal`) subsets. -/
theorem martinsAxiomSigmaCentred_iff_cofinal (κ : Cardinal.{0}) :
    MartinsAxiomSigmaCentred κ ↔
      ∀ (P : Type) [Preorder P] [Nonempty P], IsSigmaCentred P → ∀ D : Set (Set P),
        (∀ d ∈ D, IsCofinal d) → #D ≤ κ → ∃ G : Set P, IsGenericFilter D G := by
  constructor
  · intro h P _ _ hsc D hD hle
    let up (d : Set P) : Set P := {p | ∃ q ∈ d, q ≤ p}
    have hD' : ∀ d' ∈ up '' D, IsUpperSet d' ∧ IsCofinal d' := by
      rintro _ ⟨d, hd, rfl⟩
      exact ⟨fun p q hpq ⟨r, hrd, hrp⟩ ↦ ⟨r, hrd, hrp.trans hpq⟩,
        fun p ↦ by obtain ⟨q, hqd, hpq⟩ := hD d hd p; exact ⟨q, ⟨q, hqd, le_rfl⟩, hpq⟩⟩
    obtain ⟨G, hG, hmeet⟩ := h P hsc (up '' D) hD' (Cardinal.mk_image_le.trans hle)
    refine ⟨G, hG, fun d hd ↦ ?_⟩
    obtain ⟨p, hpG, q, hqd, hqp⟩ := hmeet (up d) (mem_image_of_mem up hd)
    exact ⟨q, hG.2.2 hqp hpG, hqd⟩
  · intro h P _ _ hsc D hD hle
    exact h P hsc D (fun d hd ↦ (hD d hd).2) hle

end TopologyByExample.SetTheory

/-! ## Section 2: NSV Lemma 2.1 under `MA(σ-centred) ∧ ¬CH` -/

namespace TopologyByExample.GammaNSpace

open OrdinalCombinatorics

variable {A : OmegaOne → Set ℕ}

private theorem countable_downSet' (α : OmegaOne) :
    (downSet A α).Countable := by
  have hsub : downSet A α ⊆ idx '' Iic α ∪ range nat := by
    rintro (n | β) hx
    · exact Or.inr ⟨n, rfl⟩
    · exact Or.inl ⟨β, (idx_mem_basic.1 hx).2, rfl⟩
  have hIic : (Iic α).Countable := by
    have hEq : Iic α = insert α (Iio α) := by
      ext β; simp [le_iff_eq_or_lt]
    rw [hEq]
    exact (OmegaOne.countable_Iio α).insert α
  exact ((hIic.image idx).union (countable_range nat)).mono hsub

private theorem sep_in_downSet' (hA : IsIncreasingOmega1Tower A) (α : OmegaOne)
    {E F : Set (GammaN A)} (hEsub : E ⊆ downSet A α) (hFsub : F ⊆ downSet A α)
    (hEF : Disjoint (closure E) F) (hFE : Disjoint E (closure F)) :
    ∃ U V : Set (GammaN A), IsOpen U ∧ IsOpen V ∧ E ⊆ U ∧ F ⊆ V ∧ Disjoint U V := by
  classical
  have : T2Space (GammaN A) := t2Space hA
  have : LocallyCompactSpace (GammaN A) := locallyCompactSpace hA
  have : RegularSpace (GammaN A) := inferInstance
  have hEcnt : E.Countable := (countable_downSet' α).mono hEsub
  have hFcnt : F.Countable := (countable_downSet' α).mono hFsub
  rcases E.eq_empty_or_nonempty with rfl | hEne
  · exact ⟨∅, univ, isOpen_empty, isOpen_univ, Subset.rfl, subset_univ _, Set.empty_disjoint _⟩
  rcases F.eq_empty_or_nonempty with rfl | hFne
  · exact ⟨univ, ∅, isOpen_univ, isOpen_empty, subset_univ _, Subset.rfl, Set.disjoint_empty _⟩
  obtain ⟨e, he_surj⟩ := hEcnt.exists_eq_range hEne
  obtain ⟨f, hf_surj⟩ := hFcnt.exists_eq_range hFne
  have hpickU : ∀ n : ℕ, ∃ W : Set (GammaN A), IsOpen W ∧ e n ∈ W ∧ Disjoint (closure W) F := by
    intro n
    have hen : e n ∉ closure F := disjoint_left.1 hFE (he_surj ▸ mem_range_self n)
    obtain ⟨K, hKnhds, hKc, hKF⟩ :=
      exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds hen)
    obtain ⟨W, hWK, hWo, heW⟩ := mem_nhds_iff.1 hKnhds
    refine ⟨W, hWo, heW, disjoint_left.2 fun z hzW hzF ↦ ?_⟩
    exact hKF (closure_minimal hWK hKc hzW) (subset_closure hzF)
  have hpickV : ∀ n : ℕ, ∃ W : Set (GammaN A), IsOpen W ∧ f n ∈ W ∧ Disjoint (closure W) E := by
    intro n
    have hfn : f n ∉ closure E := disjoint_right.1 hEF (hf_surj ▸ mem_range_self n)
    obtain ⟨K, hKnhds, hKc, hKE⟩ :=
      exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds hfn)
    obtain ⟨W, hWK, hWo, hfW⟩ := mem_nhds_iff.1 hKnhds
    refine ⟨W, hWo, hfW, disjoint_left.2 fun z hzW hzE ↦ ?_⟩
    exact hKE (closure_minimal hWK hKc hzW) (subset_closure hzE)
  choose U hUo heU hUF using hpickU
  choose V hVo hfV hVE using hpickV
  refine MrowkaQSetConstruction.separated_of_countable_open_covers hUo hVo ?_ ?_ hUF hVE
  · intro x hx
    rw [he_surj] at hx
    obtain ⟨n, rfl⟩ := hx
    exact mem_iUnion.2 ⟨n, heU n⟩
  · intro x hx
    rw [hf_surj] at hx
    obtain ⟨n, rfl⟩ := hx
    exact mem_iUnion.2 ⟨n, hfV n⟩

private theorem disjoint_basic_of_disjoint_nsvBasicSet' (hA : IsIncreasingOmega1Tower A)
    {ξ₀ α₀ ξ₁ α₁ : OmegaOne} {k₀ k₁ : ℕ}
    (hd : Disjoint (nsvBasicSet A ξ₀ α₀ k₀) (nsvBasicSet A ξ₁ α₁ k₁)) :
    Disjoint (basic A ξ₀ α₀ (Finset.range k₀)) (basic A ξ₁ α₁ (Finset.range k₁)) := by
  rw [disjoint_left]
  rintro (n | γ) hx₀ hx₁
  · have h0 : n ∈ nsvBasicSet A ξ₀ α₀ k₀ := by
      have := nat_mem_basic.1 hx₀
      exact ⟨⟨this.1, this.2.1⟩, this.2.2⟩
    have h1 : n ∈ nsvBasicSet A ξ₁ α₁ k₁ := by
      have := nat_mem_basic.1 hx₁
      exact ⟨⟨this.1, this.2.1⟩, this.2.2⟩
    exact disjoint_left.1 hd h0 h1
  · have h0 := idx_mem_basic.1 hx₀
    have h1 := idx_mem_basic.1 hx₁
    have hξ₀γ : ξ₀ < γ := WithBot.coe_lt_coe.1 h0.1
    have hξ₁γ : ξ₁ < γ := WithBot.coe_lt_coe.1 h1.1
    let ξ : OmegaOne := max ξ₀ ξ₁
    have hξγ : ξ < γ := max_lt hξ₀γ hξ₁γ
    have hinf : (A γ \ A ξ).Infinite := (hA.2 ξ γ hξγ).2
    have hbad : ((A γ \ A α₀) ∪ (A γ \ A α₁) ∪ (A ξ₀ \ A ξ) ∪ (A ξ₁ \ A ξ) ∪
        (Finset.range k₀ : Set ℕ) ∪ (Finset.range k₁ : Set ℕ)).Finite :=
      (((((tower_almostSubset_le hA h0.2).union (tower_almostSubset_le hA h1.2)).union
        (tower_almostSubset_le hA (le_max_left ξ₀ ξ₁))).union
        (tower_almostSubset_le hA (le_max_right ξ₀ ξ₁))).union
        (Finset.range k₀).finite_toSet).union (Finset.range k₁).finite_toSet
    obtain ⟨n, ⟨hnγ, hnξ⟩, hnbad⟩ := (hinf.sdiff hbad).nonempty
    simp only [mem_union, Set.mem_sdiff, not_or, not_and, not_not] at hnbad
    obtain ⟨⟨⟨⟨⟨hnα₀, hnα₁⟩, hnξ₀⟩, hnξ₁⟩, hnk₀⟩, hnk₁⟩ := hnbad
    have hmem0 : n ∈ nsvBasicSet A ξ₀ α₀ k₀ :=
      ⟨⟨hnα₀ hnγ, fun h ↦ hnξ (hnξ₀ h)⟩, hnk₀⟩
    have hmem1 : n ∈ nsvBasicSet A ξ₁ α₁ k₁ :=
      ⟨⟨hnα₁ hnγ, fun h ↦ hnξ (hnξ₁ h)⟩, hnk₁⟩
    exact disjoint_left.1 hd hmem0 hmem1

private theorem sep_of_bddAbove_ord' (hA : IsIncreasingOmega1Tower A)
    {E' F' : Set (GammaN A)} (hE'F' : Disjoint (closure E') F')
    (hF'E' : Disjoint E' (closure F')) {β₀ : OmegaOne}
    (hβ₀ : ∀ α, idx α ∈ E' → α ≤ β₀) :
    ∃ U₁ V₁ : Set (GammaN A), IsOpen U₁ ∧ IsOpen V₁ ∧ E' ⊆ U₁ ∧ F' ⊆ V₁ ∧ Disjoint U₁ V₁ := by
  let W : Set (GammaN A) := downSet A β₀
  have hWo : IsOpen W := isOpen_downSet hA β₀
  have hWc : IsClosed W := isClosed_basic hA ⊥ β₀ ∅
  obtain ⟨Ua, Va, hUao, hVao, hEUa, hFVa, hUVa⟩ :=
    sep_in_downSet' hA β₀ inter_subset_right inter_subset_right
      (hE'F'.mono (closure_mono inter_subset_left) inter_subset_left)
      (hF'E'.mono inter_subset_left (closure_mono inter_subset_left))
  have hE'out_open : IsOpen (E' ∩ Wᶜ) := by
    have hEq : E' ∩ Wᶜ = nat '' {n : ℕ | nat n ∈ E' ∩ Wᶜ} := by
      ext x
      cases x with
      | nat n => simp
      | idx α =>
        simp only [mem_image, nat_ne_idx, and_false, exists_false, iff_false]
        rintro ⟨hxE', hxW⟩
        exact hxW (idx_mem_basic.2 ⟨WithBot.bot_lt_coe α, hβ₀ α hxE'⟩)
    rw [hEq]
    exact isOpen_image_nat hA _
  let Ub : Set (GammaN A) := E' ∩ Wᶜ
  let Vb : Set (GammaN A) := Wᶜ ∩ (closure E')ᶜ
  refine ⟨(Ua ∩ W) ∪ Ub, (Va ∩ W) ∪ Vb, (hUao.inter hWo).union hE'out_open,
    (hVao.inter hWo).union (hWc.isOpen_compl.inter isClosed_closure.isOpen_compl), ?_, ?_, ?_⟩
  · intro x hx
    by_cases hxW : x ∈ W
    · exact Or.inl ⟨hEUa ⟨hx, hxW⟩, hxW⟩
    · exact Or.inr ⟨hx, hxW⟩
  · intro x hx
    by_cases hxW : x ∈ W
    · exact Or.inl ⟨hFVa ⟨hx, hxW⟩, hxW⟩
    · exact Or.inr ⟨hxW, disjoint_right.1 hE'F' hx⟩
  · rw [disjoint_left]
    rintro x (⟨hxU, hxW⟩ | ⟨hxE', hxW⟩) (⟨hxV, hxW'⟩ | ⟨hxW', hxNotCl⟩)
    · exact disjoint_left.1 hUVa hxU hxV
    · exact hxW' hxW
    · exact hxW hxW'
    · exact hxNotCl (subset_closure hxE')

private theorem isClub_common_closure' (hA : IsIncreasingOmega1Tower A)
    {E' F' : Set (GammaN A)}
    (hE₁_bdd : ¬BddAbove {α : OmegaOne | idx α ∈ E'})
    (hF₁_bdd : ¬BddAbove {α : OmegaOne | idx α ∈ F'}) :
    IsClub {α : OmegaOne | idx α ∈ closure E' ∧ idx α ∈ closure F'} := by
  classical
  let E₁ : Set OmegaOne := {α : OmegaOne | idx α ∈ E'}
  let F₁ : Set OmegaOne := {α : OmegaOne | idx α ∈ F'}
  let C : Set OmegaOne := {α : OmegaOne | idx α ∈ closure E' ∧ idx α ∈ closure F'}
  have hC_closed : IsClosed C :=
    (isClosed_closure.preimage (continuous_idx hA)).inter
      (isClosed_closure.preimage (continuous_idx hA))
  refine ⟨?_, ?_⟩
  · intro s hsC hSne _ α hα
    exact hC_closed.closure_subset (closure_mono hsC (hα.mem_closure hSne))
  · intro β
    have hE_gt : ∀ γ : OmegaOne, ∃ δ ∈ E₁, γ < δ := fun γ ↦ by
      by_contra hall; push Not at hall; exact hE₁_bdd ⟨γ, fun δ hδ ↦ hall δ hδ⟩
    have hF_gt : ∀ γ : OmegaOne, ∃ δ ∈ F₁, γ < δ := fun γ ↦ by
      by_contra hall; push Not at hall; exact hF₁_bdd ⟨γ, fun δ hδ ↦ hall δ hδ⟩
    let step : ℕ → OmegaOne → OmegaOne := fun n γ ↦
      if n % 2 = 0 then Classical.choose (hE_gt γ) else Classical.choose (hF_gt γ)
    let seq : ℕ → OmegaOne := Nat.rec (Classical.choose (hE_gt β)) step
    have hseq_lt : ∀ n, seq n < seq (n + 1) := fun n ↦ by
      change seq n < step n (seq n)
      dsimp only [step]
      split_ifs
      · exact (Classical.choose_spec (hE_gt (seq n))).2
      · exact (Classical.choose_spec (hF_gt (seq n))).2
    have hseq_mono : StrictMono seq := strictMono_nat_of_lt_succ hseq_lt
    have hseq_even : ∀ k, seq (2 * k + 1) ∈ E₁ := fun k ↦ by
      change step (2 * k) (seq (2 * k)) ∈ E₁
      simp only [step, Nat.mul_mod_right, ↓reduceIte]
      exact (Classical.choose_spec (hE_gt (seq (2 * k)))).1
    have hseq_odd : ∀ k, seq (2 * k + 2) ∈ F₁ := fun k ↦ by
      change step (2 * k + 1) (seq (2 * k + 1)) ∈ F₁
      have hmod : (2 * k + 1) % 2 ≠ 0 := by omega
      simp only [step, hmod, ↓reduceIte]
      exact (Classical.choose_spec (hF_gt (seq (2 * k + 1)))).1
    have hbdd : BddAbove (range seq) := OmegaOne.bddAbove_of_countable (countable_range seq)
    let lam : OmegaOne := sSup (range seq)
    have hle_lam : ∀ n, seq n ≤ lam := fun n ↦ le_csSup hbdd ⟨n, rfl⟩
    have hβ_le : β ≤ lam := (Classical.choose_spec (hE_gt β)).2.le.trans (hle_lam 0)
    have hlam_mem : lam ∈ C := by
      constructor
      · rw [mem_closure_iff_nhds_basis (hasBasis_nhds_idx hA lam)]
        rintro ⟨g, K⟩ hglam
        cases g with
        | bot =>
          exact ⟨idx (seq 1), by simpa [E₁] using hseq_even 0,
            idx_mem_basic.2 ⟨WithBot.bot_lt_coe _, hle_lam 1⟩⟩
        | coe γ =>
          have hγlt : γ < lam := WithBot.coe_lt_coe.1 hglam
          have hnotub : ¬∀ n, seq n ≤ γ := fun hub ↦
            hγlt.not_ge (csSup_le (range_nonempty seq) (forall_mem_range.2 hub))
          push Not at hnotub
          obtain ⟨m, hm⟩ := hnotub
          have hlt' : γ < seq (2 * m + 1) :=
            hm.trans_le (hseq_mono.monotone (show m ≤ 2 * m + 1 by omega))
          exact ⟨idx (seq (2 * m + 1)), hseq_even m,
            idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 hlt', hle_lam (2 * m + 1)⟩⟩
      · rw [mem_closure_iff_nhds_basis (hasBasis_nhds_idx hA lam)]
        rintro ⟨g, K⟩ hglam
        cases g with
        | bot =>
          exact ⟨idx (seq 2), by simpa [F₁] using hseq_odd 0,
            idx_mem_basic.2 ⟨WithBot.bot_lt_coe _, hle_lam 2⟩⟩
        | coe γ =>
          have hγlt : γ < lam := WithBot.coe_lt_coe.1 hglam
          have hnotub : ¬∀ n, seq n ≤ γ := fun hub ↦
            hγlt.not_ge (csSup_le (range_nonempty seq) (forall_mem_range.2 hub))
          push Not at hnotub
          obtain ⟨m, hm⟩ := hnotub
          have hlt' : γ < seq (2 * m + 2) :=
            hm.trans_le (hseq_mono.monotone (show m ≤ 2 * m + 2 by omega))
          exact ⟨idx (seq (2 * m + 2)), hseq_odd m,
            idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 hlt', hle_lam (2 * m + 2)⟩⟩
    exact ⟨lam, hlam_mem, hβ_le⟩

private theorem nsv_exists_extending_triple' (hA : IsIncreasingOmega1Tower A)
    {C : Set OmegaOne} (hC_closed : IsClosed C) {F' : Set (GammaN A)}
    {α : OmegaOne} (hα_gt : ⊥ < α) (hα_notC : α ∉ C) (hα_notclF : idx α ∉ closure F')
    (H : Finset (nsvTriples C)) (hH : ∀ t ∈ H, α ∉ Ioc t.val.1 t.val.2.1) :
    ∃ t₀ : nsvTriples C, t₀.val.2.1 = α ∧
      Disjoint (Ioc t₀.val.1 t₀.val.2.1) {γ : OmegaOne | idx γ ∈ F'} ∧
      Disjoint (nsvBasicSet A t₀.val.1 t₀.val.2.1 t₀.val.2.2) {n : ℕ | nat n ∈ F'} ∧
      ∀ t₁ ∈ H, Disjoint (nsvBasicSet A t₀.val.1 t₀.val.2.1 t₀.val.2.2)
        (nsvBasicSet A t₁.val.1 t₁.val.2.1 t₁.val.2.2) := by
  classical
  have hU_C : Cᶜ ∈ 𝓝 α := hC_closed.isOpen_compl.mem_nhds hα_notC
  obtain ⟨ξ₁, hξ₁α, hξ₁C⟩ : ∃ ξ₁ < α, ∀ β ∈ C, ¬(ξ₁ < β ∧ β ≤ α) := by
    obtain ⟨ξ₁, hξ₁α, hsub⟩ := exists_Ioc_subset_of_mem_nhds hU_C ⟨⊥, hα_gt⟩
    exact ⟨ξ₁, hξ₁α, fun β hβC hβIoc ↦ hsub hβIoc hβC⟩
  obtain ⟨⟨g₂, K₂⟩, hg₂α, hK₂sub⟩ :=
    (hasBasis_nhds_idx hA α).mem_iff.1 (isClosed_closure.isOpen_compl.mem_nhds hα_notclF)
  let ξ₂ : OmegaOne := match g₂ with | ⊥ => ⊥ | (γ : OmegaOne) => γ
  have hξ₂α : ξ₂ < α := by
    cases g₂ with
    | bot => exact hα_gt
    | coe γ => exact WithBot.coe_lt_coe.1 hg₂α
  have hξ₂_ge : g₂ ≤ ξ₂ := by
    cases g₂ with
    | bot => exact bot_le
    | coe γ => exact le_rfl
  obtain ⟨K₂', _, hK₂'sub⟩ := exists_basic_subset hA hξ₂_ge le_rfl K₂ (α := α)
  let k₂ : ℕ := K₂'.sup id + 1
  have hK₂'_sub_range : K₂' ⊆ Finset.range k₂ := fun n hn ↦
    Finset.mem_range.2 (Nat.lt_succ_of_le (Finset.le_sup (f := id) hn))
  have hbase_disj_F : Disjoint (basic A ξ₂ α (Finset.range k₂)) F' :=
    disjoint_left.2 fun x hx hxF' ↦
      hK₂sub (hK₂'sub (basic_anti hK₂'_sub_range hx)) (subset_closure hxF')
  let ξp : OmegaOne := H.sup fun t ↦ if t.val.2.1 < α then t.val.2.1 else ⊥
  have hξp_lt : ξp < α := by
    rw [Finset.sup_lt_iff hα_gt]
    intro t _
    split_ifs with hlt
    · exact hlt
    · exact hα_gt
  let ξ : OmegaOne := max (max ξ₁ ξ₂) ξp
  have hξα : ξ < α := max_lt (max_lt hξ₁α hξ₂α) hξp_lt
  have hξ₁_le : ξ₁ ≤ ξ := (le_max_left ξ₁ ξ₂).trans (le_max_left _ _)
  have hξ₂_le : ξ₂ ≤ ξ := (le_max_right ξ₁ ξ₂).trans (le_max_left _ _)
  have hξp_le : ξp ≤ ξ := le_max_right _ _
  have hfin_bad : ((A ξ₂ \ A ξ) ∪ ⋃ t ∈ H,
      ((A α \ A ξ) ∩ (A t.val.2.1 \ A t.val.1))).Finite := by
    refine (tower_almostSubset_le hA hξ₂_le).union (H.finite_toSet.biUnion fun t ht ↦ ?_)
    have hα_notIoc : α ∉ Ioc t.val.1 t.val.2.1 := hH t ht
    by_cases hlt : t.val.2.1 < α
    · have hle : t.val.2.1 ≤ ξ :=
        (show t.val.2.1 ≤ ξp from by
          have := Finset.le_sup (f := fun s : nsvTriples C ↦
            if s.val.2.1 < α then s.val.2.1 else ⊥) ht
          simpa [hlt] using this).trans hξp_le
      exact (tower_almostSubset_le hA hle).subset fun n ⟨⟨_, hnξ⟩, ⟨hnt, _⟩⟩ ↦ ⟨hnt, hnξ⟩
    · have hα_le_t1 : α ≤ t.val.1 := by
        by_contra hgt
        exact hα_notIoc ⟨lt_of_not_ge hgt, le_of_not_gt hlt⟩
      exact (tower_almostSubset_le hA hα_le_t1).subset fun n ⟨⟨hnα, _⟩, ⟨_, hnt1⟩⟩ ↦ ⟨hnα, hnt1⟩
  let k : ℕ := max k₂ (hfin_bad.toFinset.sup id + 1)
  let t₀ : nsvTriples C := ⟨(ξ, α, k), hξα, fun β hβC ⟨hξβ, hβα⟩ ↦
    hξ₁C β hβC ⟨hξ₁_le.trans_lt hξβ, hβα⟩⟩
  refine ⟨t₀, rfl, ?_, ?_, ?_⟩
  · refine disjoint_left.2 fun γ ⟨hξγ, hγα⟩ hγF₁ ↦ disjoint_left.1 hbase_disj_F ?_ hγF₁
    exact idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 (hξ₂_le.trans_lt hξγ), hγα⟩
  · refine disjoint_left.2 fun n ⟨⟨hnα, hnξ⟩, hnk⟩ hnF₀ ↦ disjoint_left.1 hbase_disj_F ?_ hnF₀
    have hnk₂ : n ∉ Finset.range k₂ := fun h ↦ hnk
      (Finset.mem_range.2 ((Finset.mem_range.1 h).trans_le (le_max_left _ _)))
    have hnξ₂ : n ∉ A ξ₂ := fun h ↦ by
      have hmem : n ∈ hfin_bad.toFinset := hfin_bad.mem_toFinset.2 (Or.inl ⟨h, hnξ⟩)
      have hlt_k : n < k :=
        (Nat.lt_succ_of_le (Finset.le_sup (f := id) hmem)).trans_le (le_max_right _ _)
      exact hnk (Finset.mem_range.2 hlt_k)
    exact nat_mem_basic.2 ⟨hnα, hnξ₂, hnk₂⟩
  · intro t₁ ht₁
    refine disjoint_left.2 fun n ⟨⟨hnα, hnξ⟩, hnk⟩ ⟨⟨hnt₁, hnt₁'⟩, _⟩ ↦ ?_
    have hmem : n ∈ hfin_bad.toFinset :=
      hfin_bad.mem_toFinset.2 (Or.inr (mem_iUnion₂.2 ⟨t₁, ht₁, ⟨hnα, hnξ⟩, ⟨hnt₁, hnt₁'⟩⟩))
    have hlt_k : n < k :=
      (Nat.lt_succ_of_le (Finset.le_sup (f := id) hmem)).trans_le (le_max_right _ _)
    exact hnk (Finset.mem_range.2 hlt_k)

/-- **NSV Lemma 2.1 under `MA(σ-centred) ∧ ¬CH`**: if `A` is an increasing `ω₁`-tower such that
`nsvPoset A C` is `σ`-centred for every club `C ⊆ ω₁`, then `GammaN A` is completely normal
(`T₅*`). -/
theorem completelyNormalSpace_gammaN_of_maSigmaCentred
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hNotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    (hA : IsIncreasingOmega1Tower A)
    (hSC : ∀ C : Set OmegaOne, IsClub C → SetTheory.IsSigmaCentred (nsvPoset A C)) :
    CompletelyNormalSpace (GammaN A) := by
  classical
  have : T2Space (GammaN A) := t2Space hA
  have hMA1 : SetTheory.MartinsAxiomSigmaCentred (aleph 1) :=
    hMA (aleph 1) (lt_of_le_of_ne Cardinal.aleph_one_le_continuum hNotCH.symm)
  refine ⟨fun E F hEF hFE ↦ separatedNhds_iff_disjoint.1 ?_⟩
  let W₀ : Set (GammaN A) := downSet A ⊥
  have hW₀o : IsOpen W₀ := isOpen_downSet hA ⊥
  have hW₀c : IsClosed W₀ := isClosed_basic hA ⊥ ⊥ ∅
  obtain ⟨U₀, V₀, hU₀o, hV₀o, hEU₀, hFV₀, hUV₀⟩ :=
    sep_in_downSet' hA ⊥ inter_subset_right inter_subset_right
      (hEF.mono (closure_mono inter_subset_left) inter_subset_left)
      (hFE.mono inter_subset_left (closure_mono inter_subset_left))
  suffices hrest : ∃ U₁ V₁ : Set (GammaN A), IsOpen U₁ ∧ IsOpen V₁ ∧
      E ∩ W₀ᶜ ⊆ U₁ ∧ F ∩ W₀ᶜ ⊆ V₁ ∧ Disjoint U₁ V₁ by
    obtain ⟨U₁, V₁, hU₁o, hV₁o, hEU₁, hFV₁, hUV₁⟩ := hrest
    refine ⟨(U₀ ∩ W₀) ∪ (U₁ ∩ W₀ᶜ), (V₀ ∩ W₀) ∪ (V₁ ∩ W₀ᶜ),
      (hU₀o.inter hW₀o).union (hU₁o.inter hW₀c.isOpen_compl),
      (hV₀o.inter hW₀o).union (hV₁o.inter hW₀c.isOpen_compl), ?_, ?_, ?_⟩
    · intro x hx
      by_cases hxW : x ∈ W₀
      · exact Or.inl ⟨hEU₀ ⟨hx, hxW⟩, hxW⟩
      · exact Or.inr ⟨hEU₁ ⟨hx, hxW⟩, hxW⟩
    · intro x hx
      by_cases hxW : x ∈ W₀
      · exact Or.inl ⟨hFV₀ ⟨hx, hxW⟩, hxW⟩
      · exact Or.inr ⟨hFV₁ ⟨hx, hxW⟩, hxW⟩
    · rw [disjoint_left]
      rintro x (⟨hxU, hxW⟩ | ⟨hxU, hxW⟩) (⟨hxV, hxW'⟩ | ⟨hxV, hxW'⟩)
      · exact disjoint_left.1 hUV₀ hxU hxV
      · exact hxW' hxW
      · exact hxW hxW'
      · exact disjoint_left.1 hUV₁ hxU hxV
  let E' : Set (GammaN A) := E ∩ W₀ᶜ
  let F' : Set (GammaN A) := F ∩ W₀ᶜ
  have hE'F' : Disjoint (closure E') F' :=
    hEF.mono (closure_mono inter_subset_left) inter_subset_left
  have hF'E' : Disjoint E' (closure F') :=
    hFE.mono inter_subset_left (closure_mono inter_subset_left)
  let E₁ : Set OmegaOne := {α : OmegaOne | idx α ∈ E'}
  let F₁ : Set OmegaOne := {α : OmegaOne | idx α ∈ F'}
  let E₀ : Set ℕ := {n : ℕ | nat n ∈ E'}
  let F₀ : Set ℕ := {n : ℕ | nat n ∈ F'}
  have hE₁_gt : ∀ α ∈ E₁, ⊥ < α := fun α hα ↦ by
    refine bot_lt_iff_ne_bot.2 fun hbot ↦ hα.2 ?_
    rw [hbot]; exact idx_mem_basic.2 ⟨WithBot.bot_lt_coe ⊥, le_rfl⟩
  have hF₁_gt : ∀ α ∈ F₁, ⊥ < α := fun α hα ↦ by
    refine bot_lt_iff_ne_bot.2 fun hbot ↦ hα.2 ?_
    rw [hbot]; exact idx_mem_basic.2 ⟨WithBot.bot_lt_coe ⊥, le_rfl⟩
  by_cases hE₁_bdd : BddAbove E₁
  · obtain ⟨β₀, hβ₀⟩ := hE₁_bdd
    exact sep_of_bddAbove_ord' hA hE'F' hF'E' hβ₀
  by_cases hF₁_bdd : BddAbove F₁
  · obtain ⟨β₀, hβ₀⟩ := hF₁_bdd
    obtain ⟨V₁, U₁, hV₁o, hU₁o, hFV₁, hEU₁, hVU₁⟩ :=
      sep_of_bddAbove_ord' hA hF'E'.symm hE'F'.symm hβ₀
    exact ⟨U₁, V₁, hU₁o, hV₁o, hEU₁, hFV₁, hVU₁.symm⟩
  let C : Set OmegaOne := {α : OmegaOne | idx α ∈ closure E' ∧ idx α ∈ closure F'}
  have hC_closed : IsClosed C :=
    (isClosed_closure.preimage (continuous_idx hA)).inter
      (isClosed_closure.preimage (continuous_idx hA))
  have hC_club : IsClub C := isClub_common_closure' hA hE₁_bdd hF₁_bdd
  let S₀ : Set (nsvTriples C) :=
    {t | Disjoint (Ioc t.val.1 t.val.2.1) F₁ ∧
      Disjoint (nsvBasicSet A t.val.1 t.val.2.1 t.val.2.2) F₀}
  let S₁ : Set (nsvTriples C) :=
    {t | Disjoint (Ioc t.val.1 t.val.2.1) E₁ ∧
      Disjoint (nsvBasicSet A t.val.1 t.val.2.1 t.val.2.2) E₀}
  let Q : Type := {p : nsvPoset A C // (∀ t ∈ p.val.1, t ∈ S₀) ∧ (∀ t ∈ p.val.2, t ∈ S₁)}
  let : Preorder Q := Preorder.lift Subtype.val
  let : Nonempty Q := ⟨⟨⟨(∅, ∅), fun _ ht ↦ by simp at ht⟩, fun _ ht ↦ by simp at ht,
    fun _ ht ↦ by simp at ht⟩⟩
  have hQ_sc : SetTheory.IsSigmaCentred Q := by
    obtain ⟨𝒞, h𝒞cnt, h𝒞cen, h𝒞cov⟩ := hSC C hC_club
    refine ⟨(fun c : Set (nsvPoset A C) ↦ Subtype.val ⁻¹' c) '' 𝒞,
      h𝒞cnt.image _, ?_, ?_⟩
    · rintro _ ⟨c, hc𝒞, rfl⟩ G hG
      have hGimg : ((G.image Subtype.val : Finset (nsvPoset A C)) : Set (nsvPoset A C)) ⊆ c := by
        intro x hx
        obtain ⟨q, hqG, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hx)
        exact hG (Finset.mem_coe.2 hqG)
      obtain ⟨r, hr⟩ := h𝒞cen c hc𝒞 (G.image Subtype.val) hGimg
      have hdisj : ∀ t₀ ∈ G.biUnion (fun q ↦ q.val.val.1),
          ∀ t₁ ∈ G.biUnion (fun q ↦ q.val.val.2),
            Disjoint (nsvBasicSet A t₀.val.1 t₀.val.2.1 t₀.val.2.2)
              (nsvBasicSet A t₁.val.1 t₁.val.2.1 t₁.val.2.2) := by
        intro t₀ ht₀ t₁ ht₁
        obtain ⟨q₀, hq₀G, ht₀q⟩ := Finset.mem_biUnion.1 ht₀
        obtain ⟨q₁, hq₁G, ht₁q⟩ := Finset.mem_biUnion.1 ht₁
        have hq₀r : q₀.val ≤ r := hr q₀.val (Finset.mem_image_of_mem _ hq₀G)
        have hq₁r : q₁.val ≤ r := hr q₁.val (Finset.mem_image_of_mem _ hq₁G)
        exact r.property t₀ (hq₀r.1 ht₀q) t₁ (hq₁r.2 ht₁q)
      let r' : Q := ⟨⟨(G.biUnion (fun q ↦ q.val.val.1), G.biUnion (fun q ↦ q.val.val.2)), hdisj⟩,
        fun t ht ↦ let ⟨q, _, htq⟩ := Finset.mem_biUnion.1 ht; q.property.1 t htq,
        fun t ht ↦ let ⟨q, _, htq⟩ := Finset.mem_biUnion.1 ht; q.property.2 t htq⟩
      exact ⟨r', fun q hqG ↦ ⟨Finset.subset_biUnion_of_mem (fun q : Q ↦ q.val.val.1) hqG,
        Finset.subset_biUnion_of_mem (fun q : Q ↦ q.val.val.2) hqG⟩⟩
    · refine eq_univ_of_forall fun q ↦ ?_
      have hmem : q.val ∈ ⋃₀ 𝒞 := h𝒞cov ▸ mem_univ q.val
      obtain ⟨c, hc𝒞, hqc⟩ := mem_sUnion.1 hmem
      exact mem_sUnion.2 ⟨Subtype.val ⁻¹' c, ⟨c, hc𝒞, rfl⟩, hqc⟩
  let D₀ (α : OmegaOne) : Set Q := {p | ∃ t ∈ p.val.val.1, t.val.2.1 = α}
  let D₁ (β : OmegaOne) : Set Q := {p | ∃ t ∈ p.val.val.2, t.val.2.1 = β}
  have hD₀_cof : ∀ α ∈ E₁, IsCofinal (D₀ α) := fun α hα p ↦ by
    obtain ⟨t₀, ht₀α, hIoc, hNat, hdisj⟩ :=
      nsv_exists_extending_triple' hA hC_closed (hE₁_gt α hα)
        (fun hC ↦ disjoint_left.1 hF'E' hα hC.2) (disjoint_left.1 hF'E' hα) p.val.val.2
        (fun t ht ↦ disjoint_right.1 (p.property.2 t ht).1 hα)
    refine ⟨⟨⟨(insert t₀ p.val.val.1, p.val.val.2), fun s₀ hs₀ s₁ hs₁ ↦
      (Finset.mem_insert.1 hs₀).elim (fun h ↦ h ▸ hdisj s₁ hs₁)
        (fun hs₀' ↦ p.val.property s₀ hs₀' s₁ hs₁)⟩,
      fun s hs ↦ (Finset.mem_insert.1 hs).elim (fun h ↦ h ▸ ⟨hIoc, hNat⟩) (p.property.1 s),
      p.property.2⟩, ⟨t₀, Finset.mem_insert_self _ _, ht₀α⟩,
      ⟨Finset.subset_insert _ _, subset_rfl⟩⟩
  have hD₁_cof : ∀ β ∈ F₁, IsCofinal (D₁ β) := fun β hβ p ↦ by
    obtain ⟨t₁, ht₁β, hIoc, hNat, hdisj⟩ :=
      nsv_exists_extending_triple' hA hC_closed (hF₁_gt β hβ)
        (fun hC ↦ disjoint_right.1 hE'F' hβ hC.1) (disjoint_right.1 hE'F' hβ) p.val.val.1
        (fun t ht ↦ disjoint_right.1 (p.property.1 t ht).1 hβ)
    refine ⟨⟨⟨(p.val.val.1, insert t₁ p.val.val.2), fun s₀ hs₀ s₁ hs₁ ↦
      (Finset.mem_insert.1 hs₁).elim (fun h ↦ h ▸ (hdisj s₀ hs₀).symm)
        (fun hs₁' ↦ p.val.property s₀ hs₀ s₁ hs₁')⟩,
      p.property.1,
      fun s hs ↦ (Finset.mem_insert.1 hs).elim (fun h ↦ h ▸ ⟨hIoc, hNat⟩) (p.property.2 s)⟩,
      ⟨t₁, Finset.mem_insert_self _ _, ht₁β⟩, ⟨subset_rfl, Finset.subset_insert _ _⟩⟩
  let 𝒟 : Set (Set Q) := (D₀ '' E₁) ∪ (D₁ '' F₁)
  have h𝒟_cof : ∀ d ∈ 𝒟, IsCofinal d := by
    rintro d (⟨α, hα, rfl⟩ | ⟨β, hβ, rfl⟩)
    · exact hD₀_cof α hα
    · exact hD₁_cof β hβ
  have h𝒟_card : #𝒟 ≤ aleph 1 := by
    have hΩ : #OmegaOne = aleph 1 := TodorcevicStrongSSpace.cardinality
    have h1 : #(D₀ '' E₁) ≤ aleph 1 :=
      calc #(D₀ '' E₁) ≤ #E₁ := Cardinal.mk_image_le
        _ ≤ #(univ : Set OmegaOne) := Cardinal.mk_le_mk_of_subset (subset_univ E₁)
        _ = aleph 1 := by rw [Cardinal.mk_univ, hΩ]
    have h2 : #(D₁ '' F₁) ≤ aleph 1 :=
      calc #(D₁ '' F₁) ≤ #F₁ := Cardinal.mk_image_le
        _ ≤ #(univ : Set OmegaOne) := Cardinal.mk_le_mk_of_subset (subset_univ F₁)
        _ = aleph 1 := by rw [Cardinal.mk_univ, hΩ]
    exact (Cardinal.mk_union_le _ _).trans
      ((add_le_add h1 h2).trans (Cardinal.add_eq_self (aleph0_le_aleph 1)).le)
  obtain ⟨G, hGfilt, hGmeet⟩ :=
    (SetTheory.martinsAxiomSigmaCentred_iff_cofinal (aleph 1)).1 hMA1 Q hQ_sc 𝒟 h𝒟_cof h𝒟_card
  let U : Set (GammaN A) :=
    (⋃ p ∈ G, ⋃ t ∈ p.val.val.1, basic A t.val.1 t.val.2.1 (Finset.range t.val.2.2)) ∪
      nat '' E₀
  let V : Set (GammaN A) :=
    (⋃ p ∈ G, ⋃ t ∈ p.val.val.2, basic A t.val.1 t.val.2.1 (Finset.range t.val.2.2)) ∪
      nat '' F₀
  refine ⟨U, V, ?_, ?_, ?_, ?_, ?_⟩
  · exact (isOpen_biUnion fun p _ ↦ isOpen_biUnion fun t _ ↦ isOpen_basic hA _ _ _).union
      (isOpen_image_nat hA E₀)
  · exact (isOpen_biUnion fun p _ ↦ isOpen_biUnion fun t _ ↦ isOpen_basic hA _ _ _).union
      (isOpen_image_nat hA F₀)
  · rintro (n | α) hx
    · exact Or.inr ⟨n, hx, rfl⟩
    · obtain ⟨p, hpG, t, ht, htα⟩ := hGmeet (D₀ α) (Or.inl ⟨α, hx, rfl⟩)
      refine Or.inl (mem_iUnion₂.2 ⟨p, hpG, mem_iUnion₂.2 ⟨t, ht, ?_⟩⟩)
      exact idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 (htα ▸ t.property.1), le_of_eq htα.symm⟩
  · rintro (n | β) hx
    · exact Or.inr ⟨n, hx, rfl⟩
    · obtain ⟨p, hpG, t, ht, htβ⟩ := hGmeet (D₁ β) (Or.inr ⟨β, hx, rfl⟩)
      refine Or.inl (mem_iUnion₂.2 ⟨p, hpG, mem_iUnion₂.2 ⟨t, ht, ?_⟩⟩)
      exact idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 (htβ ▸ t.property.1), le_of_eq htβ.symm⟩
  · rw [disjoint_left]
    rintro x (hxU | ⟨n, hnE₀, rfl⟩) (hxV | ⟨m, hmF₀, hEq⟩)
    · obtain ⟨p, hpG, hxU'⟩ := mem_iUnion₂.1 hxU
      obtain ⟨t₀, ht₀, hx₀⟩ := mem_iUnion₂.1 hxU'
      obtain ⟨q, hqG, hxV'⟩ := mem_iUnion₂.1 hxV
      obtain ⟨t₁, ht₁, hx₁⟩ := mem_iUnion₂.1 hxV'
      obtain ⟨r, -, hpr, hqr⟩ := hGfilt.2.1 p hpG q hqG
      have hd := r.val.property t₀ (hpr.1 ht₀) t₁ (hqr.2 ht₁)
      exact disjoint_left.1 (disjoint_basic_of_disjoint_nsvBasicSet' hA hd) hx₀ hx₁
    · subst hEq
      obtain ⟨p, hpG, hxU'⟩ := mem_iUnion₂.1 hxU
      obtain ⟨t₀, ht₀, hx₀⟩ := mem_iUnion₂.1 hxU'
      have hmem : m ∈ nsvBasicSet A t₀.val.1 t₀.val.2.1 t₀.val.2.2 := by
        have := nat_mem_basic.1 hx₀; exact ⟨⟨this.1, this.2.1⟩, this.2.2⟩
      exact disjoint_left.1 (p.property.1 t₀ ht₀).2 hmem hmF₀
    · obtain ⟨p, hpG, hxV'⟩ := mem_iUnion₂.1 hxV
      obtain ⟨t₁, ht₁, hx₁⟩ := mem_iUnion₂.1 hxV'
      have hmem : n ∈ nsvBasicSet A t₁.val.1 t₁.val.2.1 t₁.val.2.2 := by
        have := nat_mem_basic.1 hx₁; exact ⟨⟨this.1, this.2.1⟩, this.2.2⟩
      exact disjoint_left.1 (p.property.2 t₁ ht₁).2 hmem hnE₀
    · have hnm : n = m := nat_injective hEq.symm
      subst hnm
      exact disjoint_left.1 hE'F' (subset_closure hnE₀) hmF₀

/-- Under `MA(σ-centred) ∧ ¬CH`, if `A` is an increasing `ω₁`-tower whose club posets `P(A, C)`
are `σ`-centred, then `OnePoint (GammaN A)` is completely normal. -/
theorem completelyNormalSpace_onePoint_gammaN_of_maSigmaCentred
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hNotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    (hA : IsIncreasingOmega1Tower A)
    (hSC : ∀ C : Set OmegaOne, IsClub C → SetTheory.IsSigmaCentred (nsvPoset A C)) :
    CompletelyNormalSpace (OnePoint (GammaN A)) := by
  have : T2Space (GammaN A) := GammaNSpace.t2Space hA
  have : LocallyCompactSpace (GammaN A) := GammaNSpace.locallyCompactSpace hA
  have : CompletelyNormalSpace (GammaN A) :=
    completelyNormalSpace_gammaN_of_maSigmaCentred hMA hNotCH hA hSC
  exact MrowkaQSetConstruction.completelyNormalSpace_onePoint_of_locallyCompact_t2 (X := GammaN A)

end TopologyByExample.GammaNSpace

/-! ## Section 3: The `σ`-centred NSV `γℕ` compactum `NsvGammaNCompactSigmaCentred.Space` -/

namespace TopologyByExample.NsvGammaNCompactSigmaCentred

open OrdinalCombinatorics GammaNSpace

/-- The chosen `σ`-centred NSV tower witness from `ExistsSigmaCentredNSVTower`. -/
def tower (hNSV : ExistsSigmaCentredNSVTower) : OmegaOne → Set ℕ :=
  Classical.choose hNSV

theorem tower_isIncreasing (hNSV : ExistsSigmaCentredNSVTower) :
    IsIncreasingOmega1Tower (tower hNSV) :=
  (Classical.choose_spec hNSV).1

theorem tower_isSigmaCentred (hNSV : ExistsSigmaCentredNSVTower) (C : Set OmegaOne)
    (hC : IsClub C) : SetTheory.IsSigmaCentred (nsvPoset (tower hNSV) C) :=
  (Classical.choose_spec hNSV).2 C hC

/-- The Alexandroff one-point compactification of the NSV `T₅*` `γℕ`-space under
`MA(σ-centred) ∧ ¬CH ∧ ExistsSigmaCentredNSVTower`. -/
def Space (_hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (_hNotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    (hNSV : ExistsSigmaCentredNSVTower) : Type :=
  OnePoint (GammaN (tower hNSV))

section Properties

variable (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
  (hNotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
  (hNSV : ExistsSigmaCentredNSVTower)

instance instTopologicalSpace : TopologicalSpace (Space hMA hNotCH hNSV) :=
  inferInstanceAs (TopologicalSpace (OnePoint (GammaN (tower hNSV))))

theorem compactSpace : CompactSpace (Space hMA hNotCH hNSV) :=
  inferInstanceAs (CompactSpace (OnePoint (GammaN (tower hNSV))))

theorem t2Space : T2Space (Space hMA hNotCH hNSV) := by
  have : T2Space (GammaN (tower hNSV)) := GammaNSpace.t2Space (tower_isIncreasing hNSV)
  have : LocallyCompactSpace (GammaN (tower hNSV)) :=
    GammaNSpace.locallyCompactSpace (tower_isIncreasing hNSV)
  exact inferInstanceAs (T2Space (OnePoint (GammaN (tower hNSV))))

theorem nonempty : Nonempty (Space hMA hNotCH hNSV) :=
  ⟨(∞ : OnePoint (GammaN (tower hNSV)))⟩

theorem nontrivial : Nontrivial (Space hMA hNotCH hNSV) :=
  ⟨⟨(∞ : OnePoint (GammaN (tower hNSV))),
    ((GammaNSpace.nat 0 : GammaN (tower hNSV)) : OnePoint _),
    OnePoint.infty_ne_coe _⟩⟩

theorem cardinalityAtMostContinuum : CardinalityAtMostContinuum (Space hMA hNotCH hNSV) := by
  change #(Option (ℕ ⊕ OmegaOne)) ≤ 𝔠
  have hΩ : #OmegaOne = aleph 1 := TodorcevicStrongSSpace.cardinality
  have h1 : #(ℕ ⊕ OmegaOne) ≤ 𝔠 := by
    rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_denumerable, hΩ]
    exact (add_le_add Cardinal.aleph0_lt_continuum.le Cardinal.aleph_one_le_continuum).trans
      (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le).le
  rw [Cardinal.mk_option]
  exact (add_le_add h1 (one_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)).trans
    (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le).le

theorem weightAtMostContinuum : WeightAtMostContinuum (Space hMA hNotCH hNSV) := by
  have := compactSpace hMA hNotCH hNSV
  have := t2Space hMA hNotCH hNSV
  exact CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    (cardinalityAtMostContinuum hMA hNotCH hNSV)

theorem scatteredSpace : ScatteredSpace (Space hMA hNotCH hNSV) := by
  have hA := tower_isIncreasing hNSV
  let L := GammaN (tower hNSV)
  rw [scatteredSpace_iff_exists_isolated]
  intro S hSne
  by_cases hsub : (S ∩ range ((↑) : L → OnePoint L)).Nonempty
  · let T : Set L := ((↑) : L → OnePoint L) ⁻¹' S
    have hTne : T.Nonempty := by rcases hsub with ⟨_, hS, x, rfl⟩; exact ⟨x, hS⟩
    obtain ⟨x₀, hx₀T, U, hU, hUsub⟩ :=
      scatteredSpace_iff_exists_isolated.1 (GammaNSpace.scatteredSpace hA) T hTne
    obtain ⟨W, hWU, hWo, hx₀W⟩ := mem_nhds_iff.1 hU
    have hWopen : IsOpen ((OnePoint.some '' W : Set (OnePoint L)) : Set (Space hMA hNotCH hNSV)) :=
      (OnePoint.isOpen_iff_of_notMem
        (by rintro ⟨_, _, h⟩; exact OnePoint.coe_ne_infty _ h)).2
        (by simpa [preimage_image_eq W OnePoint.coe_injective] using hWo)
    refine ⟨(x₀ : OnePoint L), hx₀T, (OnePoint.some '' W : Set (OnePoint L)),
      hWopen.mem_nhds ⟨x₀, hx₀W, rfl⟩, ?_⟩
    rintro _ ⟨⟨x, hxW, rfl⟩, hxS⟩
    exact congrArg ((↑) : L → OnePoint L) (hUsub ⟨hWU hxW, hxS⟩)
  · have hSinf : S = {(∞ : OnePoint L)} := by
      ext z
      constructor
      · intro hz
        cases z with
        | none => rfl
        | some x => exact False.elim (hsub ⟨(x : OnePoint L), hz, x, rfl⟩)
      · rintro rfl
        obtain ⟨z, hz⟩ := hSne
        cases z with
        | none => exact hz
        | some x => exact False.elim (hsub ⟨(x : OnePoint L), hz, x, rfl⟩)
    subst hSinf
    exact ⟨(∞ : OnePoint L), rfl, Set.univ, univ_mem, by rw [univ_inter]; exact Subset.rfl⟩

theorem zeroDimensionalSpace : ZeroDimensionalSpace (Space hMA hNotCH hNSV) := by
  have := compactSpace hMA hNotCH hNSV
  have := t2Space hMA hNotCH hNSV
  have := scatteredSpace hMA hNotCH hNSV
  have : TotallyDisconnectedSpace (Space hMA hNotCH hNSV) := ScatteredSpace.totallyDisconnectedSpace
  have : TotallySeparatedSpace (Space hMA hNotCH hNSV) := inferInstance
  exact SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace

theorem separableSpace : SeparableSpace (Space hMA hNotCH hNSV) := by
  have hA := tower_isIncreasing hNSV
  let L := GammaN (tower hNSV)
  let N : Set (Space hMA hNotCH hNSV) := range fun n : ℕ ↦ ((GammaNSpace.nat n : L) : OnePoint L)
  refine ⟨⟨N, countable_range _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  cases x with
  | some y =>
    have hV : IsOpen (((↑) : L → OnePoint L) ⁻¹' U) := hUo.preimage OnePoint.continuous_coe
    obtain ⟨z, hzV, n, rfl⟩ := (GammaNSpace.dense_range_nat hA).inter_open_nonempty _ hV ⟨y, hxU⟩
    exact ⟨((GammaNSpace.nat n : L) : OnePoint L), hzV, n, rfl⟩
  | none =>
    obtain ⟨K, ⟨_, hKk⟩, hKsub⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.1 (hUo.mem_nhds hxU)
    obtain ⟨α, F, hKF⟩ := GammaNSpace.exists_compact_bound hA hKk
    have hinf : (tower hNSV (Order.succ α) \ tower hNSV α).Infinite :=
      (hA.2 α (Order.succ α) (Order.lt_succ α)).2
    obtain ⟨n, ⟨_, hnA⟩, hnF⟩ := (hinf.sdiff F.finite_toSet).nonempty
    have hnotK : (GammaNSpace.nat n : L) ∉ K := fun h ↦ by
      rcases hKF h with h1 | ⟨m, hmF, hEq⟩
      · exact hnA (GammaNSpace.nat_mem_basic.1 h1).1
      · exact hnF ((Sum.inl.inj hEq) ▸ hmF)
    exact ⟨((GammaNSpace.nat n : L) : OnePoint L), hKsub (Or.inl ⟨_, hnotK, rfl⟩), n, rfl⟩

theorem countableChainCondition :
    ∀ S : Set (Set (Space hMA hNotCH hNSV)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have := separableSpace hMA hNotCH hNSV
  exact countableChainCondition_of_separableSpace

theorem completelyNormalSpace : CompletelyNormalSpace (Space hMA hNotCH hNSV) :=
  GammaNSpace.completelyNormalSpace_onePoint_gammaN_of_maSigmaCentred
    hMA hNotCH (tower_isIncreasing hNSV) (tower_isSigmaCentred hNSV)

theorem radialSpace : RadialSpace (Space hMA hNotCH hNSV) := by
  classical
  have hA := tower_isIncreasing hNSV
  let L := GammaN (tower hNSV)
  have : FirstCountableTopology L := GammaNSpace.firstCountableTopology hA
  refine RadialSpace.of_net fun S x hx ↦ ?_
  cases x with
  | some y =>
    have hcg : (𝓝 (y : OnePoint L)).IsCountablyGenerated := by
      have : Filter.map ((↑) : L → OnePoint L) (𝓝 y) = 𝓝 (y : OnePoint L) :=
        OnePoint.isOpenEmbedding_coe.map_nhds_eq y
      rw [← this]; infer_instance
    obtain ⟨U, hU⟩ := Filter.exists_antitone_basis (𝓝 (y : OnePoint L))
    have hpick : ∀ n : ℕ, ∃ a ∈ S, a ∈ U n := fun n ↦ by
      obtain ⟨a, haU, haS⟩ := mem_closure_iff_nhds.1 hx (U n) (hU.mem n)
      exact ⟨a, haS, haU⟩
    choose a haS haU using hpick
    exact ⟨ℕ, inferInstance, inferInstance, inferInstance, a, haS,
      hU.tendsto_right_iff.2 fun n _ ↦
        eventually_ge_atTop n |>.mono fun m hm ↦ hU.antitone hm (haU m)⟩
  | none =>
    by_cases hinf : (∞ : OnePoint L) ∈ S
    · exact ⟨ℕ, inferInstance, inferInstance, inferInstance, fun _ ↦ (∞ : OnePoint L),
        fun _ ↦ hinf, tendsto_const_nhds⟩
    let S₀ : Set ℕ := {n : ℕ | ((GammaNSpace.nat n : L) : OnePoint L) ∈ S}
    let T : Set OmegaOne := {α : OmegaOne | ((GammaNSpace.idx α : L) : OnePoint L) ∈ S}
    by_cases hT_unb : ∀ β : OmegaOne, ∃ α ∈ T, β < α
    · let g : OmegaOne → OmegaOne := fun β ↦ Classical.choose (hT_unb β)
      have hg_spec : ∀ ξ, g ξ ∈ T ∧ ξ < g ξ := fun ξ ↦ Classical.choose_spec (hT_unb ξ)
      refine ⟨OmegaOne, inferInstance, inferInstance, inferInstance,
        fun ξ ↦ ((GammaNSpace.idx (g ξ) : L) : OnePoint L), fun ξ ↦ (hg_spec ξ).1, ?_⟩
      refine OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_
      obtain ⟨α, F, hKF⟩ := GammaNSpace.exists_compact_bound hA hK.2
      filter_upwards [eventually_ge_atTop α] with ξ hξ
      refine Or.inl ⟨GammaNSpace.idx (g ξ), fun hmem ↦ ?_, rfl⟩
      rcases hKF hmem with h1 | ⟨_, _, hEq⟩
      · exact (hξ.trans_lt (hg_spec ξ).2).not_ge (GammaNSpace.idx_mem_basic.1 h1).2
      · exact Sum.inl_ne_inr hEq
    · push Not at hT_unb
      obtain ⟨β₀, hβ₀⟩ := hT_unb
      have hS₀_inf : ∀ α : OmegaOne, (S₀ \ tower hNSV α).Infinite := by
        intro α hfin
        let γ : OmegaOne := max α β₀
        have hK_fin : (S₀ \ tower hNSV γ).Finite :=
          (hfin.union (GammaNSpace.tower_almostSubset_le hA (le_max_left α β₀))).subset
            fun n ⟨hnS, hnγ⟩ ↦
              if hnα : n ∈ tower hNSV α then Or.inr ⟨hnα, hnγ⟩ else Or.inl ⟨hnS, hnα⟩
        let K : Set L := GammaNSpace.downSet (tower hNSV) γ ∪
          GammaNSpace.nat '' (S₀ \ tower hNSV γ)
        have hKk : IsCompact K :=
          (GammaNSpace.isCompact_downSet hA γ).union
            (hK_fin.image GammaNSpace.nat).isCompact
        have : T2Space L := GammaNSpace.t2Space hA
        have hnhd : (((↑) : L → OnePoint L) '' Kᶜ ∪ {∞} : Set (OnePoint L)) ∈ 𝓝 ∞ :=
          OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKk.isClosed, hKk⟩
        obtain ⟨z, hz, hzS⟩ := mem_closure_iff_nhds.1 hx _ hnhd
        rcases hz with ⟨y, hyK, rfl⟩ | rfl
        · rcases y with n | δ
          · by_cases hnγ : n ∈ tower hNSV γ
            · exact hyK (Or.inl (GammaNSpace.nat_mem_basic.2 ⟨hnγ, by simp, by simp⟩))
            · exact hyK (Or.inr ⟨n, ⟨hzS, hnγ⟩, rfl⟩)
          · have hδ : δ ≤ β₀ := hβ₀ δ hzS
            exact hyK (Or.inl (GammaNSpace.idx_mem_basic.2
              ⟨WithBot.bot_lt_coe δ, hδ.trans (le_max_right α β₀)⟩))
        · exact hinf hzS
      -- Use `MA(σ-centred) ∧ ¬CH` (`𝔭 = 𝔠 > ℵ₁`) on `ℱ = range (fun α ↦ S₀ \ tower hNSV α)`.
      let ℱ : Set (Set ℕ) := range fun α : OmegaOne ↦ S₀ \ tower hNSV α
      have hℱ_sfip : CardinalCharacteristics.HasSFIP ℱ := by
        intro G hG
        by_cases hGne : G.Nonempty
        · have hpick : ∀ X : G, ∃ α : OmegaOne, S₀ \ tower hNSV α = X.val := fun X ↦
            hG (Finset.mem_coe.2 X.property)
          choose αOf hαOf using hpick
          let αmax : OmegaOne := G.attach.sup αOf
          have hdiff : (⋃ X ∈ G.attach, tower hNSV (αOf X) \ tower hNSV αmax).Finite :=
            G.attach.finite_toSet.biUnion fun X hX ↦
              GammaNSpace.tower_almostSubset_le hA (Finset.le_sup (f := αOf) hX)
          refine ((hS₀_inf αmax).sdiff hdiff).mono ?_
          rintro n ⟨⟨hnS, hnmax⟩, hnot⟩
          refine mem_iInter₂.2 fun X hXG ↦ ?_
          have hXeq : S₀ \ tower hNSV (αOf ⟨X, hXG⟩) = X := hαOf ⟨X, hXG⟩
          rw [← hXeq]
          refine ⟨hnS, fun hmem ↦ hnot
            (mem_iUnion₂.2 ⟨⟨X, hXG⟩, Finset.mem_attach _ _, hmem, hnmax⟩)⟩
        · rw [Finset.not_nonempty_iff_eq_empty.1 hGne]
          simpa using infinite_univ
      have hℱ_lt : #ℱ < CardinalCharacteristics.pseudoIntersectionNumber := by
        have hcard : #ℱ ≤ aleph 1 :=
          calc #ℱ ≤ #OmegaOne := Cardinal.mk_range_le
            _ = aleph 1 := TodorcevicStrongSSpace.cardinality
        have hp : CardinalCharacteristics.pseudoIntersectionNumber = 𝔠 :=
          SetTheory.pseudoIntersectionNumber_eq_continuum_of_maSigmaCentred hMA
        rw [hp]
        exact hcard.trans_lt (lt_of_le_of_ne Cardinal.aleph_one_le_continuum hNotCH.symm)
      obtain ⟨P, hPinf, hPpi⟩ : CardinalCharacteristics.HasPseudoIntersection ℱ := by
        by_contra hno
        exact hℱ_lt.not_ge
          (CardinalCharacteristics.pseudoIntersectionNumber_le_of_witness hℱ_sfip hno)
      let R' : Set ℕ := P ∩ S₀
      have hR'inf : R'.Infinite := by
        have hfin : (P \ S₀).Finite :=
          (hPpi (S₀ \ tower hNSV ⊥) ⟨⊥, rfl⟩).subset fun n ⟨hnP, hnS⟩ ↦ ⟨hnP, fun h ↦ hnS h.1⟩
        refine (hPinf.sdiff hfin).mono ?_
        rintro n ⟨hnP, hnot⟩
        exact ⟨hnP, by by_contra hnS; exact hnot ⟨hnP, hnS⟩⟩
      have hR'ad : ∀ α : OmegaOne, (R' ∩ tower hNSV α).Finite := fun α ↦
        (hPpi (S₀ \ tower hNSV α) ⟨α, rfl⟩).subset fun n ⟨⟨hnP, _⟩, hnα⟩ ↦
          ⟨hnP, fun h ↦ h.2 hnα⟩
      have hne : ∀ k : ℕ, ∃ n ∈ R', k < n := fun k ↦ hR'inf.exists_gt k
      let seq : ℕ → ℕ := Nat.rec (Classical.choose (hne 0))
        fun _ prev ↦ Classical.choose (hne prev)
      have hseq_mem : ∀ m, seq m ∈ R' := by
        intro m; cases m with
        | zero => exact (Classical.choose_spec (hne 0)).1
        | succ m => exact (Classical.choose_spec (hne (seq m))).1
      have hseq_mono : StrictMono seq :=
        strictMono_nat_of_lt_succ fun m ↦ (Classical.choose_spec (hne (seq m))).2
      refine ⟨ℕ, inferInstance, inferInstance, inferInstance,
        fun m ↦ ((GammaNSpace.nat (seq m) : L) : OnePoint L),
        fun m ↦ (hseq_mem m).2, ?_⟩
      refine OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_
      obtain ⟨α, F, hKF⟩ := GammaNSpace.exists_compact_bound hA hK.2
      have hbad : ({m : ℕ | seq m ∈ tower hNSV α ∪ (F : Set ℕ)}).Finite := by
        have hfin : (R' ∩ (tower hNSV α ∪ (F : Set ℕ))).Finite := by
          rw [inter_union_distrib_left]
          exact (hR'ad α).union (F.finite_toSet.inter_of_right R')
        exact (hfin.preimage hseq_mono.injective.injOn).subset fun m hm ↦ ⟨hseq_mem m, hm⟩
      obtain ⟨M, hM⟩ := hbad.bddAbove
      filter_upwards [eventually_ge_atTop (M + 1)] with m hm
      refine Or.inl ⟨GammaNSpace.nat (seq m), fun hmem ↦ ?_, rfl⟩
      have hnot : seq m ∉ tower hNSV α ∪ (F : Set ℕ) := fun h ↦ by
        have hle : m ≤ M := hM h
        omega
      rcases hKF hmem with h1 | ⟨k, hkF, hEq⟩
      · exact hnot (Or.inl (GammaNSpace.nat_mem_basic.1 h1).1)
      · exact hnot (Or.inr ((Sum.inl.inj hEq) ▸ hkF))

theorem seqCompactSpace : SeqCompactSpace (Space hMA hNotCH hNSV) := by
  have := compactSpace hMA hNotCH hNSV
  have := t2Space hMA hNotCH hNSV
  have := scatteredSpace hMA hNotCH hNSV
  exact CompactHausdorff.compact_t2_scattered_seqCompact

theorem hasNontrivialConvergentSequence :
    HasNontrivialConvergentSequence (Space hMA hNotCH hNSV) := by
  have := seqCompactSpace hMA hNotCH hNSV
  have hinf : Infinite (Space hMA hNotCH hNSV) :=
    Infinite.of_injective (fun n : ℕ ↦ ((GammaNSpace.nat n : GammaN (tower hNSV)) : OnePoint _))
      (OnePoint.coe_injective.comp GammaNSpace.nat_injective)
  exact CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence
    (not_finite_iff_infinite.2 hinf)

theorem not_countablyTightSpace : ¬CountablyTightSpace (Space hMA hNotCH hNSV) := by
  intro hct
  have hA := tower_isIncreasing hNSV
  let L := GammaN (tower hNSV)
  let infPt : Space hMA hNotCH hNSV := (∞ : OnePoint L)
  let S : Set (Space hMA hNotCH hNSV) :=
    range fun α : OmegaOne ↦ ((GammaNSpace.idx α : L) : OnePoint L)
  have hinf_cl : infPt ∈ closure S := by
    rw [mem_closure_iff_nhds]
    intro U hU
    obtain ⟨K, ⟨_, hKk⟩, hKsub⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.1 hU
    obtain ⟨α, F, hKF⟩ := GammaNSpace.exists_compact_bound hA hKk
    refine ⟨((GammaNSpace.idx (Order.succ α) : L) : OnePoint L),
      hKsub (Or.inl ⟨_, fun hmem ↦ ?_, rfl⟩), Order.succ α, rfl⟩
    rcases hKF hmem with h1 | ⟨_, _, hEq⟩
    · exact (Order.lt_succ α).not_ge (GammaNSpace.idx_mem_basic.1 h1).2
    · exact Sum.inl_ne_inr hEq
  obtain ⟨C, hCS, hCcnt, hinfC⟩ := hct.out S infPt hinf_cl
  let I : Set OmegaOne := {α : OmegaOne | ((GammaNSpace.idx α : L) : OnePoint L) ∈ C}
  have hIcnt : I.Countable := hCcnt.preimage (OnePoint.coe_injective.comp Sum.inr_injective)
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hIcnt
  let K : Set L := GammaNSpace.downSet (tower hNSV) β
  have hKk : IsCompact K := GammaNSpace.isCompact_downSet hA β
  have : T2Space L := GammaNSpace.t2Space hA
  have hnhd : (((↑) : L → OnePoint L) '' Kᶜ ∪ {∞} : Set (OnePoint L)) ∈ 𝓝 infPt :=
    OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKk.isClosed, hKk⟩
  obtain ⟨z, hz, hzC⟩ := mem_closure_iff_nhds.1 hinfC _ hnhd
  obtain ⟨α, rfl⟩ := hCS hzC
  rcases hz with ⟨y, hyK, hyEq⟩ | hEq
  · have hy : y = GammaNSpace.idx α := OnePoint.coe_injective hyEq
    subst hy
    exact hyK (GammaNSpace.idx_mem_basic.2 ⟨WithBot.bot_lt_coe α, hβ hzC⟩)
  · exact OnePoint.coe_ne_infty _ hEq

theorem not_hereditarilySeparableSpace : ¬HereditarilySeparableSpace (Space hMA hNotCH hNSV) := by
  intro hhs
  have hA := tower_isIncreasing hNSV
  let L := GammaN (tower hNSV)
  let S : Set (Space hMA hNotCH hNSV) :=
    range fun α : OmegaOne ↦ ((GammaNSpace.idx α : L) : OnePoint L)
  have : SeparableSpace S := hhs.out S
  obtain ⟨E, hEcnt, hEdense⟩ := exists_countable_dense S
  let I : Set OmegaOne := {α : OmegaOne | ∃ e ∈ E, e.val = ((GammaNSpace.idx α : L) : OnePoint L)}
  have hIcnt : I.Countable := by
    have hinj : Injective (fun α : OmegaOne ↦ ((GammaNSpace.idx α : L) : OnePoint L)) :=
      OnePoint.coe_injective.comp Sum.inr_injective
    have hsub : I ⊆ (fun α : OmegaOne ↦ ((GammaNSpace.idx α : L) : OnePoint L)) ⁻¹'
        (Subtype.val '' E) := by
      rintro α ⟨e, heE, heEq⟩; exact ⟨e, heE, heEq⟩
    exact ((hEcnt.image Subtype.val).preimage hinj).mono hsub
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hIcnt
  let γ : OmegaOne := Order.succ β
  let U : Set (Space hMA hNotCH hNSV) :=
    ((↑) : L → OnePoint L) '' GammaNSpace.basic (tower hNSV) β γ ∅
  have hUpre : ((↑) : L → OnePoint L) ⁻¹' U = GammaNSpace.basic (tower hNSV) β γ ∅ :=
    preimage_image_eq _ OnePoint.coe_injective
  have hUo : IsOpen U :=
    (OnePoint.isOpen_iff_of_notMem (by rintro ⟨_, _, h⟩; exact OnePoint.coe_ne_infty _ h)).2
      (hUpre ▸ GammaNSpace.isOpen_basic hA β γ ∅)
  have hγ_mem : (⟨((GammaNSpace.idx γ : L) : OnePoint L), γ, rfl⟩ : S) ∈ Subtype.val ⁻¹' U :=
    ⟨GammaNSpace.idx γ,
      GammaNSpace.idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 (Order.lt_succ β), le_rfl⟩, rfl⟩
  obtain ⟨e, heU, heE⟩ := hEdense.inter_open_nonempty (Subtype.val ⁻¹' U)
    (hUo.preimage continuous_subtypeVal) ⟨_, hγ_mem⟩
  rcases e.property with ⟨α, hα⟩
  rcases heU with ⟨y, hyB, hyEq⟩
  have hy : y = GammaNSpace.idx α := OnePoint.coe_injective (hyEq.trans hα.symm)
  subst hy
  have hβα : β < α := WithBot.coe_lt_coe.1 (GammaNSpace.idx_mem_basic.1 hyB).1
  have hαβ : α ≤ β := hβ ⟨e, heE, hα.symm⟩
  exact hβα.not_ge hαβ

theorem not_hereditarilyParacompactSpace :
    ¬HereditarilyParacompactSpace (Space hMA hNotCH hNSV) := by
  intro hhp
  have hA := tower_isIncreasing hNSV
  let L := GammaN (tower hNSV)
  let Nset : Set (Space hMA hNotCH hNSV) :=
    range fun n : ℕ ↦ ((GammaNSpace.nat n : L) : OnePoint L)
  let SuccSet : Set (Space hMA hNotCH hNSV) :=
    range fun α : OmegaOne ↦ ((GammaNSpace.idx (Order.succ α) : L) : OnePoint L)
  let Y : Set (Space hMA hNotCH hNSV) := Nset ∪ SuccSet
  have : ParacompactSpace Y := hhp.out Y
  have hYsep : SeparableSpace Y := by
    let D : Set Y := {y : Y | y.val ∈ Nset}
    refine ⟨⟨D, ?_, ?_⟩⟩
    · exact (countable_range _).preimage Subtype.val_injective
    · rw [dense_iff_inter_open]
      rintro U hUo ⟨⟨x, hxY⟩, hxU⟩
      rw [isOpen_induced_iff] at hUo
      obtain ⟨V, hVo, rfl⟩ := hUo
      rcases hxY with ⟨n, rfl⟩ | ⟨α, rfl⟩
      · exact ⟨⟨((GammaNSpace.nat n : L) : OnePoint L), Or.inl ⟨n, rfl⟩⟩, hxU, ⟨n, rfl⟩⟩
      · have hV' : IsOpen (((↑) : L → OnePoint L) ⁻¹' V) := hVo.preimage OnePoint.continuous_coe
        obtain ⟨z, hzV, n, rfl⟩ :=
          (GammaNSpace.dense_range_nat hA).inter_open_nonempty _ hV'
            ⟨GammaNSpace.idx (Order.succ α), hxU⟩
        exact ⟨⟨((GammaNSpace.nat n : L) : OnePoint L), Or.inl ⟨n, rfl⟩⟩, hzV, ⟨n, rfl⟩⟩
  let Lsub : Set Y := {y : Y | y.val ∈ SuccSet}
  have hLclosed : IsClosed Lsub := by
    have hcomp : Lsubᶜ = Subtype.val ⁻¹' Nset := by
      ext ⟨x, hxY⟩
      simp only [mem_compl_iff, mem_ofPred_eq, mem_preimage, Lsub]
      constructor
      · intro hnot; exact hxY.resolve_right hnot
      · rintro ⟨n, rfl⟩ ⟨α, hEq⟩
        exact Sum.inl_ne_inr (OnePoint.coe_injective hEq.symm)
    rw [← isOpen_compl_iff, hcomp]
    have hNopen : IsOpen Nset := by
      have hNpre : ((↑) : L → OnePoint L) ⁻¹' Nset = range GammaNSpace.nat := by
        ext x
        simp only [mem_range, Nset]
        exact ⟨fun ⟨n, h⟩ ↦ ⟨n, OnePoint.coe_injective h⟩, fun ⟨n, h⟩ ↦ ⟨n, congrArg _ h⟩⟩
      refine (OnePoint.isOpen_iff_of_notMem
        (by rintro ⟨n, h⟩; exact OnePoint.coe_ne_infty _ h)).2 ?_
      rw [hNpre, ← image_univ]
      exact GammaNSpace.isOpen_image_nat hA univ
    exact hNopen.preimage continuous_subtypeVal
  have hLdisc : DiscreteTopology Lsub := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨⟨x, hxY⟩, ⟨α, hxα⟩⟩
    let U : Set (Space hMA hNotCH hNSV) :=
      ((↑) : L → OnePoint L) '' GammaNSpace.basic (tower hNSV) α (Order.succ α) ∅
    have hUpre : ((↑) : L → OnePoint L) ⁻¹' U = GammaNSpace.basic (tower hNSV) α (Order.succ α) ∅ :=
      preimage_image_eq _ OnePoint.coe_injective
    have hUo : IsOpen U :=
      (OnePoint.isOpen_iff_of_notMem (by rintro ⟨_, _, h⟩; exact OnePoint.coe_ne_infty _ h)).2
        (hUpre ▸ GammaNSpace.isOpen_basic hA α (Order.succ α) ∅)
    rw [isOpen_induced_iff]
    refine ⟨Subtype.val ⁻¹' U, hUo.preimage continuous_subtypeVal, ?_⟩
    ext ⟨⟨z, hzY⟩, ⟨β, hzβ⟩⟩
    simp only [mem_preimage, mem_singleton_iff]
    constructor
    · rintro ⟨y, hyB, hyEq⟩
      have hy : y = GammaNSpace.idx (Order.succ β) := OnePoint.coe_injective (hyEq.trans hzβ.symm)
      subst hy
      have h1 := GammaNSpace.idx_mem_basic.1 hyB
      have hαβ : α < Order.succ β := WithBot.coe_lt_coe.1 h1.1
      have hβα : Order.succ β ≤ Order.succ α := h1.2
      have hle1 : Order.succ α ≤ Order.succ β := Order.succ_le_of_lt hαβ
      have hzx : z = x := by
        have hz' : z = ((GammaNSpace.idx (Order.succ β) : L) : OnePoint L) := hzβ.symm
        have hx' : x = ((GammaNSpace.idx (Order.succ α) : L) : OnePoint L) := hxα.symm
        rw [hz', hx']
        exact congrArg (fun γ ↦ ((GammaNSpace.idx γ : L) : OnePoint L)) (le_antisymm hβα hle1)
      exact Subtype.ext (Subtype.ext hzx)
    · intro hEq
      have hzx : z = x := congrArg (fun p : Lsub ↦ p.val.val) hEq
      have hsucc : Order.succ β = Order.succ α :=
        Sum.inr_injective (OnePoint.coe_injective (hzβ.trans (hzx.trans hxα.symm)))
      have hz_eq : z = (((GammaNSpace.idx (Order.succ α) : L) : OnePoint L) :
          Space hMA hNotCH hNSV) := by
        have hz' : z = (((GammaNSpace.idx (Order.succ β) : L) : OnePoint L) :
            Space hMA hNotCH hNSV) := hzβ.symm
        rw [hz', hsucc]
      rw [hz_eq]
      exact ⟨GammaNSpace.idx (Order.succ α),
        GammaNSpace.idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 (Order.lt_succ α), le_rfl⟩, rfl⟩
  have hLcnt : Lsub.Countable :=
    MrowkaQSetConstruction.countable_of_closed_discrete_of_separable_paracompact hLclosed hLdisc
  have hΩcnt : (univ : Set OmegaOne).Countable := by
    let f : OmegaOne → Y := fun α ↦
      ⟨((GammaNSpace.idx (Order.succ α) : L) : OnePoint L), Or.inr ⟨α, rfl⟩⟩
    have hf_inj : Injective f := fun α β h ↦ by
      have h1 : Order.succ α = Order.succ β :=
        Sum.inr_injective (OnePoint.coe_injective (congrArg Subtype.val h))
      exact Order.succ_injective h1
    have hsub : (univ : Set OmegaOne) ⊆ f ⁻¹' Lsub := fun α _ ↦ ⟨α, rfl⟩
    exact (hLcnt.preimage hf_inj).mono hsub
  have hΩcard : #OmegaOne = aleph 1 := TodorcevicStrongSSpace.cardinality
  have hle : #OmegaOne ≤ ℵ₀ :=
    Cardinal.mk_le_aleph0_iff.2 (countable_univ_iff.1 hΩcnt)
  rw [hΩcard] at hle
  exact (Cardinal.aleph0_lt_aleph_one).not_ge hle

theorem not_preconnectedSpace : ¬PreconnectedSpace (Space hMA hNotCH hNSV) := by
  have := t2Space hMA hNotCH hNSV
  have := nontrivial hMA hNotCH hNSV
  have := scatteredSpace hMA hNotCH hNSV
  intro hconn
  have : TotallyDisconnectedSpace (Space hMA hNotCH hNSV) := ScatteredSpace.totallyDisconnectedSpace
  obtain ⟨x, y, hxy⟩ := ‹Nontrivial (Space hMA hNotCH hNSV)›
  exact hxy (TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
    isPreconnected_univ (mem_univ x) (mem_univ y))

end Properties

end TopologyByExample.NsvGammaNCompactSigmaCentred

/-! ## Section 4: Bucket 11 witness spaces -/

namespace TopologyByExample

private theorem sum_completelyNormalSpace {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompletelyNormalSpace X] [CompletelyNormalSpace Y] :
    CompletelyNormalSpace (X ⊕ Y) := by
  refine ⟨fun E F hEF hFE ↦ separatedNhds_iff_disjoint.1 ?_⟩
  let EX : Set X := Sum.inl ⁻¹' E
  let FX : Set X := Sum.inl ⁻¹' F
  let EY : Set Y := Sum.inr ⁻¹' E
  let FY : Set Y := Sum.inr ⁻¹' F
  have hEXFX : Disjoint (closure EX) FX := disjoint_left.2 fun x hx1 hx2 ↦ by
    have hcl : closure EX = Sum.inl ⁻¹' closure (Sum.inl '' EX : Set (X ⊕ Y)) :=
      (IsOpenEmbedding.inl (Y := Y)).isInducing.closure_eq_preimage_closure_image EX
    rw [hcl] at hx1
    exact disjoint_left.1 hEF (closure_mono (image_preimage_subset Sum.inl E) hx1) hx2
  have hFXEX : Disjoint EX (closure FX) := disjoint_left.2 fun x hx1 hx2 ↦ by
    have hcl : closure FX = Sum.inl ⁻¹' closure (Sum.inl '' FX : Set (X ⊕ Y)) :=
      (IsOpenEmbedding.inl (Y := Y)).isInducing.closure_eq_preimage_closure_image FX
    rw [hcl] at hx2
    exact disjoint_left.1 hFE hx1 (closure_mono (image_preimage_subset Sum.inl F) hx2)
  have hEYFY : Disjoint (closure EY) FY := disjoint_left.2 fun y hy1 hy2 ↦ by
    have hcl : closure EY = Sum.inr ⁻¹' closure (Sum.inr '' EY : Set (X ⊕ Y)) :=
      (IsOpenEmbedding.inr (X := X)).isInducing.closure_eq_preimage_closure_image EY
    rw [hcl] at hy1
    exact disjoint_left.1 hEF (closure_mono (image_preimage_subset Sum.inr E) hy1) hy2
  have hFYEY : Disjoint EY (closure FY) := disjoint_left.2 fun y hy1 hy2 ↦ by
    have hcl : closure FY = Sum.inr ⁻¹' closure (Sum.inr '' FY : Set (X ⊕ Y)) :=
      (IsOpenEmbedding.inr (X := X)).isInducing.closure_eq_preimage_closure_image FY
    rw [hcl] at hy2
    exact disjoint_left.1 hFE hy1 (closure_mono (image_preimage_subset Sum.inr F) hy2)
  obtain ⟨UX, VX, hUXo, hVXo, hEXU, hFXV, hUVX⟩ :=
    separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal hEXFX hFXEX)
  obtain ⟨UY, VY, hUYo, hVYo, hEYU, hFYV, hUVY⟩ :=
    separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal hEYFY hFYEY)
  refine ⟨Sum.inl '' UX ∪ Sum.inr '' UY, Sum.inl '' VX ∪ Sum.inr '' VY,
    (IsOpenEmbedding.inl.isOpenMap _ hUXo).union (IsOpenEmbedding.inr.isOpenMap _ hUYo),
    (IsOpenEmbedding.inl.isOpenMap _ hVXo).union (IsOpenEmbedding.inr.isOpenMap _ hVYo),
    ?_, ?_, ?_⟩
  · rintro (x | y) h
    · exact Or.inl ⟨x, hEXU h, rfl⟩
    · exact Or.inr ⟨y, hEYU h, rfl⟩
  · rintro (x | y) h
    · exact Or.inl ⟨x, hFXV h, rfl⟩
    · exact Or.inr ⟨y, hFYV h, rfl⟩
  · rw [disjoint_left]
    rintro z (⟨x, hxU, rfl⟩ | ⟨y, hyU, rfl⟩) (⟨x', hx'V, hEq⟩ | ⟨y', hy'V, hEq⟩)
    · exact disjoint_left.1 hUVX hxU (Sum.inl.inj hEq ▸ hx'V)
    · exact Sum.inr_ne_inl hEq
    · exact Sum.inl_ne_inr hEq
    · exact disjoint_left.1 hUVY hyU (Sum.inr.inj hEq ▸ hy'V)

private theorem sum_countableChainCondition {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : ∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
    (hY : ∀ S : Set (Set Y),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    ∀ S : Set (Set (X ⊕ Y)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro S hSopen hSdisj
  let SX : Set (Set (X ⊕ Y)) := {U ∈ S | (Sum.inl ⁻¹' U).Nonempty}
  let SY : Set (Set (X ⊕ Y)) := {U ∈ S | (Sum.inr ⁻¹' U).Nonempty}
  have hScov : S ⊆ SX ∪ SY := fun U hUS ↦ by
    obtain ⟨z, hzU⟩ := (hSopen U hUS).2
    cases z with
    | inl x => exact Or.inl ⟨hUS, ⟨x, hzU⟩⟩
    | inr y => exact Or.inr ⟨hUS, ⟨y, hzU⟩⟩
  have hSXcnt : SX.Countable := by
    have himg : ((fun U : Set (X ⊕ Y) ↦ Sum.inl ⁻¹' U) '' SX).Countable := by
      refine hX _ ?_ ?_
      · rintro _ ⟨U, ⟨hUS, hne⟩, rfl⟩
        exact ⟨(hSopen U hUS).1.preimage continuous_inl, hne⟩
      · rintro _ ⟨U, ⟨hUS, _⟩, rfl⟩ _ ⟨V, ⟨hVS, _⟩, rfl⟩ hne
        have hUV : U ≠ V := fun h ↦ hne (congrArg _ h)
        exact (hSdisj hUS hVS hUV).preimage Sum.inl
    have : Countable ((fun U : Set (X ⊕ Y) ↦ Sum.inl ⁻¹' U) '' SX) := himg.to_subtype
    have hinj : Injective (fun U : SX ↦
        (⟨Sum.inl ⁻¹' U.val, ⟨U.val, U.property, rfl⟩⟩ :
          ((fun U : Set (X ⊕ Y) ↦ Sum.inl ⁻¹' U) '' SX))) := by
      intro U V hEq
      apply Subtype.ext
      have hEq' : Sum.inl ⁻¹' U.val = Sum.inl ⁻¹' V.val := congrArg Subtype.val hEq
      by_contra hUV
      obtain ⟨x, hxU⟩ := U.property.2
      have hxV : Sum.inl x ∈ V.val := by
        change x ∈ Sum.inl ⁻¹' V.val; rw [← hEq']; exact hxU
      exact disjoint_left.1 (hSdisj U.property.1 V.property.1 hUV) hxU hxV
    exact Set.countable_coe_iff.1 (Function.Injective.countable hinj)
  have hSYcnt : SY.Countable := by
    have himg : ((fun U : Set (X ⊕ Y) ↦ Sum.inr ⁻¹' U) '' SY).Countable := by
      refine hY _ ?_ ?_
      · rintro _ ⟨U, ⟨hUS, hne⟩, rfl⟩
        exact ⟨(hSopen U hUS).1.preimage continuous_inr, hne⟩
      · rintro _ ⟨U, ⟨hUS, _⟩, rfl⟩ _ ⟨V, ⟨hVS, _⟩, rfl⟩ hne
        have hUV : U ≠ V := fun h ↦ hne (congrArg _ h)
        exact (hSdisj hUS hVS hUV).preimage Sum.inr
    have : Countable ((fun U : Set (X ⊕ Y) ↦ Sum.inr ⁻¹' U) '' SY) := himg.to_subtype
    have hinj : Injective (fun U : SY ↦
        (⟨Sum.inr ⁻¹' U.val, ⟨U.val, U.property, rfl⟩⟩ :
          ((fun U : Set (X ⊕ Y) ↦ Sum.inr ⁻¹' U) '' SY))) := by
      intro U V hEq
      apply Subtype.ext
      have hEq' : Sum.inr ⁻¹' U.val = Sum.inr ⁻¹' V.val := congrArg Subtype.val hEq
      by_contra hUV
      obtain ⟨y, hyU⟩ := U.property.2
      have hyV : Sum.inr y ∈ V.val := by
        change y ∈ Sum.inr ⁻¹' V.val; rw [← hEq']; exact hyU
      exact disjoint_left.1 (hSdisj U.property.1 V.property.1 hUV) hyU hyV
    exact Set.countable_coe_iff.1 (Function.Injective.countable hinj)
  exact (hSXcnt.union hSYcnt).mono hScov

private theorem sum_not_separable_of_left {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : ¬SeparableSpace X) : ¬SeparableSpace (X ⊕ Y) := fun hsep ↦ by
  obtain ⟨D, hDcnt, hDdense⟩ := hsep.exists_countable_dense
  apply hX
  refine ⟨⟨Sum.inl ⁻¹' D, hDcnt.preimage Sum.inl_injective, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  obtain ⟨z, hzU, hzD⟩ := hDdense.inter_open_nonempty (Sum.inl '' U)
    (IsOpenEmbedding.inl.isOpenMap U hUo) ⟨Sum.inl x, x, hxU, rfl⟩
  obtain ⟨x', hx'U, rfl⟩ := hzU
  exact ⟨x', hx'U, hzD⟩

private theorem sum_not_preconnected {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [Nonempty X] [Nonempty Y] : ¬PreconnectedSpace (X ⊕ Y) := fun h ↦ by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  have hcl : IsClopen (range (Sum.inl : X → X ⊕ Y)) :=
    ⟨isClosed_range_inl, isOpen_range_inl⟩
  rcases isClopen_iff.1 hcl with h0 | h1
  · exact (Set.eq_empty_iff_forall_notMem.1 h0 (Sum.inl x)) ⟨x, rfl⟩
  · have : Sum.inr y ∈ range (Sum.inl : X → X ⊕ Y) := h1 ▸ mem_univ _
    obtain ⟨x', hx'⟩ := this
    exact Sum.inl_ne_inr hx'

private theorem sum_zeroDimensionalSpace {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] :
    ZeroDimensionalSpace (X ⊕ Y) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  have hBX : IsTopologicalBasis {U : Set X | IsClopen U} :=
    zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 inferInstance
  have hBY : IsTopologicalBasis {V : Set Y | IsClopen V} :=
    zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 inferInstance
  refine isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs.isOpen) fun z U hzU hUo ↦ ?_
  cases z with
  | inl x =>
    have hxU : x ∈ Sum.inl ⁻¹' U := hzU
    obtain ⟨W, hWcl, hxW, hWU⟩ := hBX.exists_subset_of_mem_open hxU (hUo.preimage continuous_inl)
    refine ⟨Sum.inl '' W, ⟨IsClosedEmbedding.inl.isClosedMap _ hWcl.isClosed,
      IsOpenEmbedding.inl.isOpenMap _ hWcl.isOpen⟩, ⟨x, hxW, rfl⟩, ?_⟩
    rintro _ ⟨a, haW, rfl⟩
    exact hWU haW
  | inr y =>
    have hyU : y ∈ Sum.inr ⁻¹' U := hzU
    obtain ⟨W, hWcl, hyW, hWU⟩ := hBY.exists_subset_of_mem_open hyU (hUo.preimage continuous_inr)
    refine ⟨Sum.inr '' W, ⟨IsClosedEmbedding.inr.isClosedMap _ hWcl.isClosed,
      IsOpenEmbedding.inr.isOpenMap _ hWcl.isOpen⟩, ⟨y, hyW, rfl⟩, ?_⟩
    rintro _ ⟨b, hbW, rfl⟩
    exact hWU hbW

/-! ### 4.1 Bucket 11 witness (`¬ZD ∧ ¬C`): `CompactSuslinInterval ⊕ NsvGammaNCompact` -/

namespace SuslinIntervalPlusNsvGammaN

/-- Disjoint union of the compact Suslin interval and the `σ`-centred NSV `γℕ` compactum.
Witnesses Bucket 11 (`|X| ≤ 𝔠, w ≤ 𝔠, ccc, ¬Sep, Rad, ¬(t ≤ ω), SeqC, Conv, T₅*, ¬ZD, ¬C`). -/
abbrev Space (hST : SuslinLine.ExistsBinarySouslinTree)
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hNotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    (hNSV : OrdinalCombinatorics.ExistsSigmaCentredNSVTower) : Type :=
  SuslinProductCone.Interval hST ⊕ NsvGammaNCompactSigmaCentred.Space hMA hNotCH hNSV

section Properties

variable (hST : SuslinLine.ExistsBinarySouslinTree)
  (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
  (hNotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
  (hNSV : OrdinalCombinatorics.ExistsSigmaCentredNSVTower)

private abbrev X := SuslinProductCone.Interval hST
private abbrev Y := NsvGammaNCompactSigmaCentred.Space hMA hNotCH hNSV

theorem compactSpace : CompactSpace (Space hST hMA hNotCH hNSV) := by
  have : CompactSpace (Y hMA hNotCH hNSV) :=
    NsvGammaNCompactSigmaCentred.compactSpace hMA hNotCH hNSV
  exact compactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩

theorem t2Space : T2Space (Space hST hMA hNotCH hNSV) := by
  have : T2Space (Y hMA hNotCH hNSV) := NsvGammaNCompactSigmaCentred.t2Space hMA hNotCH hNSV
  infer_instance

theorem nonempty : Nonempty (Space hST hMA hNotCH hNSV) :=
  ⟨Sum.inr (NsvGammaNCompactSigmaCentred.nonempty hMA hNotCH hNSV).some⟩

theorem nontrivial : Nontrivial (Space hST hMA hNotCH hNSV) :=
  ⟨⟨Sum.inl (inferInstance : Nonempty (X hST)).some,
    Sum.inr (NsvGammaNCompactSigmaCentred.nonempty hMA hNotCH hNSV).some,
    Sum.inl_ne_inr⟩⟩

theorem cardinalityAtMostContinuum :
    CardinalityAtMostContinuum (Space hST hMA hNotCH hNSV) := by
  have hXcard : CardinalityAtMostContinuum (X hST) :=
    CompactHausdorff.arhangelskii_firstCountable_compact_t2
  exact CompactHausdorff.cardinalityAtMostContinuum_sum_iff.2
    ⟨hXcard, NsvGammaNCompactSigmaCentred.cardinalityAtMostContinuum hMA hNotCH hNSV⟩

theorem weightAtMostContinuum : WeightAtMostContinuum (Space hST hMA hNotCH hNSV) := by
  have := compactSpace hST hMA hNotCH hNSV
  have := t2Space hST hMA hNotCH hNSV
  exact CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    (cardinalityAtMostContinuum hST hMA hNotCH hNSV)

theorem countableChainCondition :
    ∀ S : Set (Set (Space hST hMA hNotCH hNSV)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  let L := SuslinLine.chosenLine hST
  have hXccc : ∀ S : Set (Set (X hST)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    ccc_of_continuous_surjective (SuslinDoubleArrow.continuous_proj L)
      (SuslinDoubleArrow.surjective_proj L) (SuslinDoubleArrow.countableChainCondition L)
  exact sum_countableChainCondition hXccc
    (NsvGammaNCompactSigmaCentred.countableChainCondition hMA hNotCH hNSV)

theorem not_separableSpace : ¬SeparableSpace (Space hST hMA hNotCH hNSV) :=
  sum_not_separable_of_left (SuslinProductCone.interval_not_separable hST)

theorem radialSpace : RadialSpace (Space hST hMA hNotCH hNSV) := by
  have hXrad : RadialSpace (X hST) := CompactHausdorff.frechetUrysohn_radial
  exact CompactHausdorff.radialSpace_sum_iff.2
    ⟨hXrad, NsvGammaNCompactSigmaCentred.radialSpace hMA hNotCH hNSV⟩

theorem not_countablyTightSpace : ¬CountablyTightSpace (Space hST hMA hNotCH hNSV) := fun h ↦
  NsvGammaNCompactSigmaCentred.not_countablyTightSpace hMA hNotCH hNSV
    (CompactHausdorff.countablyTightSpace_sum_iff.1 h).2

theorem seqCompactSpace : SeqCompactSpace (Space hST hMA hNotCH hNSV) := by
  have : SeqCompactSpace (X hST) := inferInstance
  have : SeqCompactSpace (Y hMA hNotCH hNSV) :=
    NsvGammaNCompactSigmaCentred.seqCompactSpace hMA hNotCH hNSV
  exact seqCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩

theorem hasNontrivialConvergentSequence :
    HasNontrivialConvergentSequence (Space hST hMA hNotCH hNSV) :=
  CompactHausdorff.hasNontrivialConvergentSequence_sum_iff.2
    (Or.inr (NsvGammaNCompactSigmaCentred.hasNontrivialConvergentSequence hMA hNotCH hNSV))

theorem completelyNormalSpace : CompletelyNormalSpace (Space hST hMA hNotCH hNSV) := by
  have : CompletelyNormalSpace (X hST) := inferInstance
  have : CompletelyNormalSpace (Y hMA hNotCH hNSV) :=
    NsvGammaNCompactSigmaCentred.completelyNormalSpace hMA hNotCH hNSV
  exact sum_completelyNormalSpace

theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace (Space hST hMA hNotCH hNSV) := fun h ↦ by
  have : T2Space (Space hST hMA hNotCH hNSV) := t2Space hST hMA hNotCH hNSV
  have hbasis := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 h
  obtain ⟨a, b, hab⟩ := (inferInstance : Nontrivial (X hST))
  have hne : (Sum.inl a : Space hST hMA hNotCH hNSV) ≠ Sum.inl b := fun hEq ↦
    hab (Sum.inl.inj hEq)
  have hUopen : IsOpen (({Sum.inl b} : Set (Space hST hMA hNotCH hNSV))ᶜ) :=
    (isClosed_singleton (x := (Sum.inl b : Space hST hMA hNotCH hNSV))).isOpen_compl
  obtain ⟨W, hWcl, haW, hWb⟩ := hbasis.exists_subset_of_mem_open hne hUopen
  have hWpre : IsClopen (Sum.inl ⁻¹' W : Set (X hST)) :=
    ⟨hWcl.isClosed.preimage continuous_inl, hWcl.isOpen.preimage continuous_inl⟩
  rcases isClopen_iff.1 hWpre with h0 | h1
  · exact (Set.eq_empty_iff_forall_notMem.1 h0 a) haW
  · have hbW : Sum.inl b ∈ W := by
      change b ∈ Sum.inl ⁻¹' W; rw [h1]; exact mem_univ b
    exact hWb hbW rfl

theorem not_preconnectedSpace : ¬PreconnectedSpace (Space hST hMA hNotCH hNSV) := by
  have : Nonempty (Y hMA hNotCH hNSV) := NsvGammaNCompactSigmaCentred.nonempty hMA hNotCH hNSV
  exact sum_not_preconnected

end Properties

end SuslinIntervalPlusNsvGammaN

/-! ### 4.2 Bucket 11 witness (`ZD`): `SuslinDoubleArrow ⊕ NsvGammaNCompactSigmaCentred` -/

namespace SuslinDoubleArrowPlusNsvGammaN

/-- Disjoint union of the Suslin double arrow (`ZD` Suslin compactum) and the `σ`-centred NSV `γℕ`
compactum. Witnesses Bucket 11
(`|X| ≤ 𝔠, w ≤ 𝔠, ccc, ¬Sep, Rad, ¬(t ≤ ω), SeqC, Conv, T₅*, ZD, ¬C`). -/
abbrev Space (hST : SuslinLine.ExistsBinarySouslinTree)
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hNotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    (hNSV : OrdinalCombinatorics.ExistsSigmaCentredNSVTower) : Type :=
  SuslinDoubleArrow.ConditionalSpace hST ⊕ NsvGammaNCompactSigmaCentred.Space hMA hNotCH hNSV

section Properties

variable (hST : SuslinLine.ExistsBinarySouslinTree)
  (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
  (hNotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
  (hNSV : OrdinalCombinatorics.ExistsSigmaCentredNSVTower)

private abbrev X := SuslinDoubleArrow.ConditionalSpace hST
private abbrev Y := NsvGammaNCompactSigmaCentred.Space hMA hNotCH hNSV

theorem compactSpace : CompactSpace (Space hST hMA hNotCH hNSV) := by
  have : CompactSpace (X hST) := SuslinDoubleArrow.Conditional.compactSpace
  have : CompactSpace (Y hMA hNotCH hNSV) :=
    NsvGammaNCompactSigmaCentred.compactSpace hMA hNotCH hNSV
  exact compactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩

theorem t2Space : T2Space (Space hST hMA hNotCH hNSV) := by
  have : T2Space (X hST) := SuslinDoubleArrow.Conditional.t2Space
  have : T2Space (Y hMA hNotCH hNSV) := NsvGammaNCompactSigmaCentred.t2Space hMA hNotCH hNSV
  infer_instance

theorem nonempty : Nonempty (Space hST hMA hNotCH hNSV) :=
  ⟨Sum.inr (NsvGammaNCompactSigmaCentred.nonempty hMA hNotCH hNSV).some⟩

theorem nontrivial : Nontrivial (Space hST hMA hNotCH hNSV) :=
  ⟨⟨Sum.inl (SuslinDoubleArrow.Conditional.nonempty (h := hST)).some,
    Sum.inr (NsvGammaNCompactSigmaCentred.nonempty hMA hNotCH hNSV).some,
    Sum.inl_ne_inr⟩⟩

theorem cardinalityAtMostContinuum :
    CardinalityAtMostContinuum (Space hST hMA hNotCH hNSV) := by
  have : CompactSpace (X hST) := SuslinDoubleArrow.Conditional.compactSpace
  have : T2Space (X hST) := SuslinDoubleArrow.Conditional.t2Space
  have : FirstCountableTopology (X hST) := SuslinDoubleArrow.Conditional.firstCountableTopology
  have hXcard : CardinalityAtMostContinuum (X hST) :=
    CompactHausdorff.arhangelskii_firstCountable_compact_t2
  exact CompactHausdorff.cardinalityAtMostContinuum_sum_iff.2
    ⟨hXcard, NsvGammaNCompactSigmaCentred.cardinalityAtMostContinuum hMA hNotCH hNSV⟩

theorem weightAtMostContinuum : WeightAtMostContinuum (Space hST hMA hNotCH hNSV) := by
  have := compactSpace hST hMA hNotCH hNSV
  have := t2Space hST hMA hNotCH hNSV
  exact CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    (cardinalityAtMostContinuum hST hMA hNotCH hNSV)

theorem countableChainCondition :
    ∀ S : Set (Set (Space hST hMA hNotCH hNSV)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  sum_countableChainCondition (SuslinDoubleArrow.Conditional.countableChainCondition (h := hST))
    (NsvGammaNCompactSigmaCentred.countableChainCondition hMA hNotCH hNSV)

theorem not_separableSpace : ¬SeparableSpace (Space hST hMA hNotCH hNSV) :=
  sum_not_separable_of_left (SuslinDoubleArrow.Conditional.not_separableSpace (h := hST))

theorem radialSpace : RadialSpace (Space hST hMA hNotCH hNSV) := by
  have : FirstCountableTopology (X hST) := SuslinDoubleArrow.Conditional.firstCountableTopology
  have hXrad : RadialSpace (X hST) := CompactHausdorff.frechetUrysohn_radial
  exact CompactHausdorff.radialSpace_sum_iff.2
    ⟨hXrad, NsvGammaNCompactSigmaCentred.radialSpace hMA hNotCH hNSV⟩

theorem not_countablyTightSpace : ¬CountablyTightSpace (Space hST hMA hNotCH hNSV) := fun h ↦
  NsvGammaNCompactSigmaCentred.not_countablyTightSpace hMA hNotCH hNSV
    (CompactHausdorff.countablyTightSpace_sum_iff.1 h).2

theorem seqCompactSpace : SeqCompactSpace (Space hST hMA hNotCH hNSV) := by
  have : CompactSpace (X hST) := SuslinDoubleArrow.Conditional.compactSpace
  have : FirstCountableTopology (X hST) := SuslinDoubleArrow.Conditional.firstCountableTopology
  have : SeqCompactSpace (X hST) := inferInstance
  have : SeqCompactSpace (Y hMA hNotCH hNSV) :=
    NsvGammaNCompactSigmaCentred.seqCompactSpace hMA hNotCH hNSV
  exact seqCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩

theorem hasNontrivialConvergentSequence :
    HasNontrivialConvergentSequence (Space hST hMA hNotCH hNSV) :=
  CompactHausdorff.hasNontrivialConvergentSequence_sum_iff.2
    (Or.inr (NsvGammaNCompactSigmaCentred.hasNontrivialConvergentSequence hMA hNotCH hNSV))

theorem completelyNormalSpace : CompletelyNormalSpace (Space hST hMA hNotCH hNSV) := by
  have : PerfectlyNormalSpace (X hST) := SuslinDoubleArrow.Conditional.perfectlyNormalSpace
  have : CompletelyNormalSpace (X hST) := inferInstance
  have : CompletelyNormalSpace (Y hMA hNotCH hNSV) :=
    NsvGammaNCompactSigmaCentred.completelyNormalSpace hMA hNotCH hNSV
  exact sum_completelyNormalSpace

theorem zeroDimensionalSpace : ZeroDimensionalSpace (Space hST hMA hNotCH hNSV) := by
  have : ZeroDimensionalSpace (X hST) := SuslinDoubleArrow.Conditional.zeroDimensionalSpace
  have : ZeroDimensionalSpace (Y hMA hNotCH hNSV) :=
    NsvGammaNCompactSigmaCentred.zeroDimensionalSpace hMA hNotCH hNSV
  exact sum_zeroDimensionalSpace

theorem not_preconnectedSpace : ¬PreconnectedSpace (Space hST hMA hNotCH hNSV) := by
  have : Nonempty (X hST) := SuslinDoubleArrow.Conditional.nonempty
  have : Nonempty (Y hMA hNotCH hNSV) := NsvGammaNCompactSigmaCentred.nonempty hMA hNotCH hNSV
  exact sum_not_preconnected

end Properties

end SuslinDoubleArrowPlusNsvGammaN

end TopologyByExample
