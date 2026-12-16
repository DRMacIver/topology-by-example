/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Cofinality.Club
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Axioms.ConsolidatedPart02
public import TopologyByExample.Spaces.CompactHausdorff.Bundle02
public import TopologyByExample.Spaces.CompactHausdorff.Bundle04
public import TopologyByExample.Spaces.CompactHausdorff.Bundle07
public import TopologyByExample.Spaces.CompactHausdorff.Bundle10
public import TopologyByExample.Spaces.CompactHausdorff.Bundle11
public import TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN
public import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
public import TopologyByExample.Spaces.General.Bundle24
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle08
public import TopologyByExample.Spaces.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.CompactHausdorff.Bundle02
public import TopologyByExample.Theorems.CompactHausdorff.Bundle03
public import TopologyByExample.Theorems.CompactHausdorff.Bundle05
public import TopologyByExample.Theorems.CompactHausdorff.Bundle06
public import TopologyByExample.Theorems.CompactHausdorff.Bundle07
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Compactness.Bundle05
public import TopologyByExample.Theorems.Connectedness.Bundle03
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.MetricAndDimension.Bundle05
public import TopologyByExample.Theorems.Separation

/-!
# `TopologyByExample.Spaces.CompactHausdorff.Bundle12`

Consolidated from 3 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV
section _Consolidated_001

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

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
section _Consolidated_002

/-!
# Batch 8 Worker 8A: Quotient transfers, Helly quotient, cones, and Fedorchuk cone variants

This file establishes five groups of results for the Compact Hausdorff spaces study:

1. **General ZFC quotient and transfer lemmas** (`TopologyByExample.CompactHausdorff`):
   * `frechetUrysohn_of_isClosedMap_surjective` and
     `frechetUrysohn_of_continuous_surjective_compact_t2`: continuous closed surjections preserve
     the Fréchet–Urysohn property.
   * `completelyNormal_of_isClosedMap_surjective` and
     `completelyNormal_of_continuous_surjective_compact_t2`: continuous closed surjections preserve
     complete normality (`T₅*`).
   * `countablyTightSpace_of_isClosedMap_surjective` and
     `countablyTightSpace_of_continuous_surjective_compact_t2`: continuous closed surjections
     preserve countable tightness.
   * `weightAtMostContinuum_of_continuous_surjective_compact_t2`: continuous surjections from
     compact spaces onto Hausdorff spaces preserve weight at most `𝔠`.
   * `hereditarilySeparable_prod_secondCountable` and `hereditarilySeparable_uniformCone`:
     products with second-countable spaces and uniform cones preserve hereditary separability.
   * `ClosedQuotient X F`: the quotient of `X` collapsing a closed subset `F` to a single point,
     with compactness, Hausdorffness, connectedness, separability, Fréchet–Urysohn, complete
     normality, cardinality `≤ 𝔠`, weight `≤ 𝔠`, open embedding of `X \ F`, and failure of first
     countability when `F` is not `G_δ`.
2. **Helly space modulo the embedded Double Arrow** (`TopologyByExample.HellyModDoubleArrow`):
   * `HellyModDoubleArrow.Space`: ZFC compact Hausdorff connected separable Fréchet–Urysohn space
     of cardinality and weight `≤ 𝔠` that is not first countable, not hereditarily separable, and
     not completely normal.
3. **Uniform cone over `OnePointTodorcevicStrongS` under `𝔟 = ℵ₁`**
   (`TopologyByExample.TodorcevicStrongSCone`):
   * `frechetUrysohn_onePointTodorcevicStrongS_prod_firstCountable`: under `𝔟 = ℵ₁`, the product
     of `OnePointTodorcevicStrongS` with any first-countable space (in particular `unitInterval`)
     is Fréchet–Urysohn.
   * `TodorcevicStrongSCone.Space`: `UniformCone OnePointTodorcevicStrongS`, which under `𝔟 = ℵ₁`
     is compact Hausdorff, connected, hereditarily separable, Fréchet–Urysohn, of cardinality and
     weight `≤ 𝔠`, not first countable, and not completely normal.
4. **Reduced cone `OnePoint (L × (0, 1])` and connected Nyikos–Bella space under `CH`**
   (`TopologyByExample.ReducedCone`, `TopologyByExample.NyikosBellaChRadialConnected`):
   * `ReducedCone L`: one-point compactification of `L × (0, 1]`, preserving radiality when `L` is
     locally compact, Hausdorff, first countable, and `OnePoint L` is radial, while embedding
     `OnePoint L` as a closed subspace.
   * `NyikosBellaChRadialConnected.Space hCH`: under `CH`, a compact Hausdorff connected separable
     radial space of cardinality and weight `≤ 𝔠` that is not countably tight and not completely
     normal.
5. **`PointedCone` transfers and Fedorchuk cone duplicate variants under `◇`**
   (`TopologyByExample.PointedCone`, `TopologyByExample.FedorchukConeDuplicate`,
   `TopologyByExample.FedorchukConePartialDuplicate`):
   * `PointedCone.countablyTightSpace`, `PointedCone.not_ccc_left`, and
     `PointedCone.not_completelyNormal_left`.
   * `FedorchukConeDuplicate.Space h` and `FedorchukConePartialDuplicate.Space h`: under `◇`,
     connected countably tight non-`ccc` non-`Conv` non-`T₅*` compacta of cardinality `> 𝔠`, with
     weight `> 𝔠` and `≤ 𝔠` respectively.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function
open scoped TopologyByExample OnePoint unitInterval

namespace TopologyByExample

universe u v

/-! ## Part 1: General ZFC quotient and transfer lemmas -/

namespace CompactHausdorff

/-- Every continuous closed surjection preserves the Fréchet–Urysohn property (ZFC). -/
theorem frechetUrysohn_of_isClosedMap_surjective {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [FrechetUrysohnSpace X]
    {f : X → Y} (hf : Continuous f) (hclosed : IsClosedMap f) (hsurj : Surjective f) :
    FrechetUrysohnSpace Y := ⟨fun A y hy ↦ by
  have hex : ∃ x ∈ closure (f ⁻¹' A), f x = y := by
    by_contra hno
    push Not at hno
    have hsub : A ⊆ f '' closure (f ⁻¹' A) := fun a ha ↦ by
      obtain ⟨x, rfl⟩ := hsurj a
      exact ⟨x, subset_closure ha, rfl⟩
    have hcl : IsClosed (f '' closure (f ⁻¹' A)) := hclosed _ isClosed_closure
    have hymem : y ∈ f '' closure (f ⁻¹' A) := closure_minimal hsub hcl hy
    obtain ⟨x, hxcl, hfx⟩ := hymem
    exact hno x hxcl hfx
  obtain ⟨x, hxcl, rfl⟩ := hex
  obtain ⟨u, huA, hutend⟩ := FrechetUrysohnSpace.closure_subset_seqClosure (f ⁻¹' A) hxcl
  exact ⟨f ∘ u, huA, (hf.continuousAt.tendsto).comp hutend⟩⟩

/-- Every continuous surjection from a compact Fréchet–Urysohn space onto a Hausdorff space
produces a Fréchet–Urysohn space (ZFC). -/
theorem frechetUrysohn_of_continuous_surjective_compact_t2 {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [T2Space Y]
    [FrechetUrysohnSpace X] {f : X → Y} (hf : Continuous f) (hsurj : Surjective f) :
    FrechetUrysohnSpace Y :=
  frechetUrysohn_of_isClosedMap_surjective hf hf.isClosedMap hsurj

/-- Every continuous closed surjection preserves complete normality `T₅*` (ZFC). -/
theorem completelyNormal_of_isClosedMap_surjective {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [CompletelyNormalSpace X]
    {f : X → Y} (hf : Continuous f) (hclosed : IsClosedMap f) (hsurj : Surjective f) :
    CompletelyNormalSpace Y where
  completely_normal {s t} hst hts := by
    have h1 : Disjoint (closure (f ⁻¹' s)) (f ⁻¹' t) :=
      (hst.preimage f).mono_left (hf.closure_preimage_subset s)
    have h2 : Disjoint (f ⁻¹' s) (closure (f ⁻¹' t)) :=
      (hts.preimage f).mono_right (hf.closure_preimage_subset t)
    obtain ⟨U', V', hU'o, hV'o, hsU', htV', hdisj'⟩ :=
      separatedNhds_iff_disjoint.2 (completely_normal h1 h2)
    refine separatedNhds_iff_disjoint.1 ⟨(f '' U'ᶜ)ᶜ, (f '' V'ᶜ)ᶜ,
      (hclosed _ hU'o.isClosed_compl).isOpen_compl,
      (hclosed _ hV'o.isClosed_compl).isOpen_compl, ?_, ?_, ?_⟩
    · intro y hy ⟨x, hxU', hfx⟩
      exact hxU' (hsU' (by simpa [mem_preimage, hfx] using hy))
    · intro y hy ⟨x, hxV', hfx⟩
      exact hxV' (htV' (by simpa [mem_preimage, hfx] using hy))
    · rw [disjoint_left]
      intro y hyU hyV
      obtain ⟨x, rfl⟩ := hsurj y
      have hxU' : x ∈ U' := by
        by_contra h
        exact hyU ⟨x, h, rfl⟩
      have hxV' : x ∈ V' := by
        by_contra h
        exact hyV ⟨x, h, rfl⟩
      exact disjoint_left.1 hdisj' hxU' hxV'

/-- Every continuous surjection from a compact completely normal space onto a Hausdorff space
produces a completely normal space (ZFC). -/
theorem completelyNormal_of_continuous_surjective_compact_t2 {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [T2Space Y]
    [CompletelyNormalSpace X] {f : X → Y} (hf : Continuous f) (hsurj : Surjective f) :
    CompletelyNormalSpace Y :=
  completelyNormal_of_isClosedMap_surjective hf hf.isClosedMap hsurj

/-- Every continuous closed surjection preserves countable tightness (ZFC). -/
theorem countablyTightSpace_of_isClosedMap_surjective {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [hX : CountablyTightSpace X]
    {f : X → Y} (hf : Continuous f) (hclosed : IsClosedMap f) (hsurj : Surjective f) :
    CountablyTightSpace Y := ⟨fun A y hy ↦ by
  have hex : ∃ x ∈ closure (f ⁻¹' A), f x = y := by
    by_contra hno
    push Not at hno
    have hsub : A ⊆ f '' closure (f ⁻¹' A) := fun a ha ↦ by
      obtain ⟨x, rfl⟩ := hsurj a
      exact ⟨x, subset_closure ha, rfl⟩
    obtain ⟨x, hxcl, hfx⟩ := closure_minimal hsub (hclosed _ isClosed_closure) hy
    exact hno x hxcl hfx
  obtain ⟨x, hxcl, rfl⟩ := hex
  obtain ⟨C, hCsub, hCcnt, hxC⟩ := hX.out (f ⁻¹' A) x hxcl
  refine ⟨f '' C, ?_, hCcnt.image f, image_closure_subset_closure_image hf ⟨x, hxC, rfl⟩⟩
  rintro _ ⟨a, ha, rfl⟩
  exact hCsub ha⟩

/-- Every continuous surjection from a compact countably tight space onto a Hausdorff space
produces a countably tight space (ZFC). -/
theorem countablyTightSpace_of_continuous_surjective_compact_t2 {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [T2Space Y]
    [CountablyTightSpace X] {f : X → Y} (hf : Continuous f) (hsurj : Surjective f) :
    CountablyTightSpace Y :=
  countablyTightSpace_of_isClosedMap_surjective hf hf.isClosedMap hsurj

/-- Every continuous surjection from a compact space of weight `≤ 𝔠` onto a Hausdorff space
produces a space of weight `≤ 𝔠` (ZFC). -/
theorem weightAtMostContinuum_of_continuous_surjective_compact_t2 {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [T2Space Y]
    [hX : WeightAtMostContinuum X] {f : X → Y} (hf : Continuous f) (hsurj : Surjective f) :
    WeightAtMostContinuum Y := by
  classical
  obtain ⟨B, hB, hBcard⟩ := hX.out
  let mkOpen : Finset B → Set Y := fun S ↦ (f '' (⋃ b ∈ S, b.val)ᶜ)ᶜ
  let C : Set (Set Y) := range mkOpen
  refine ⟨⟨C, ?_, ?_⟩⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨S, rfl⟩
      have hUo : IsOpen (⋃ b ∈ S, b.val) :=
        isOpen_biUnion fun b _ ↦ hB.isOpen b.property
      exact (hf.isClosedMap _ hUo.isClosed_compl).isOpen_compl
    · intro y W hyW hWo
      have hfib : IsCompact (f ⁻¹' {y}) := (isClosed_singleton.preimage hf).isCompact
      have hpre : IsOpen (f ⁻¹' W) := hWo.preimage hf
      have hcov : f ⁻¹' {y} ⊆ ⋃ b : {b : B // b.val ⊆ f ⁻¹' W}, b.val.val := by
        intro x hx
        have hxW : x ∈ f ⁻¹' W := by simpa [mem_preimage, mem_singleton_iff.1 hx] using hyW
        obtain ⟨U, hUB, hxU, hUW⟩ := hB.isOpen_iff.1 hpre x hxW
        exact mem_iUnion.2 ⟨⟨⟨U, hUB⟩, hUW⟩, hxU⟩
      obtain ⟨F, hF⟩ := hfib.elim_finite_subcover
        (fun b : {b : B // b.val ⊆ f ⁻¹' W} ↦ b.val.val)
        (fun b ↦ hB.isOpen b.val.property) hcov
      let S : Finset B := F.image Subtype.val
      refine ⟨mkOpen S, ⟨S, rfl⟩, ?_, ?_⟩
      · rintro ⟨x, hxnot, hfx⟩
        obtain ⟨b, hbF, hxb⟩ := mem_iUnion₂.1 (hF (mem_preimage.2 (mem_singleton_iff.2 hfx)))
        exact hxnot (mem_iUnion₂.2 ⟨b.val, Finset.mem_image_of_mem _ hbF, hxb⟩)
      · intro z hz
        obtain ⟨x, rfl⟩ := hsurj z
        have hxS : x ∈ ⋃ b ∈ S, b.val := by
          by_contra hnot
          exact hz ⟨x, hnot, rfl⟩
        obtain ⟨b, hbS, hxb⟩ := mem_iUnion₂.1 hxS
        obtain ⟨b', _, rfl⟩ := Finset.mem_image.1 hbS
        exact b'.property hxb
  · have hfin : #(Finset B) ≤ (𝔠 : Cardinal.{u}) := by
      rcases finite_or_infinite B with hfinB | hinfB
      · have : Finite (Finset B) := inferInstance
        exact (Cardinal.mk_le_aleph0).trans Cardinal.aleph0_lt_continuum.le
      · rw [Cardinal.mk_finset_of_infinite]
        exact hBcard
    have h1 : Cardinal.lift.{u, v} #C ≤ Cardinal.lift.{v, u} #(Finset B) := by
      have hsurjC : Surjective (fun S : Finset B ↦ (⟨mkOpen S, ⟨S, rfl⟩⟩ : C)) := by
        rintro ⟨_, S, rfl⟩; exact ⟨S, rfl⟩
      exact Cardinal.lift_mk_le'.2 ⟨⟨Function.surjInv hsurjC, Function.injective_surjInv hsurjC⟩⟩
    have h2 : Cardinal.lift.{v, u} #(Finset B) ≤ (𝔠 : Cardinal.{max u v}) := by
      simpa only [Cardinal.lift_continuum] using Cardinal.lift_le.{v, u}.2 hfin
    have h3 := h1.trans h2
    rw [← Cardinal.lift_continuum.{u, v}] at h3
    exact Cardinal.lift_le.{u, v}.1 h3

/-- The product of a hereditarily separable space with a second-countable space is hereditarily
separable (ZFC). -/
theorem hereditarilySeparable_prod_secondCountable {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    [hX : HereditarilySeparableSpace X] [SecondCountableTopology Y] :
    HereditarilySeparableSpace (X × Y) := ⟨fun S ↦ by
  classical
  obtain ⟨B, hBcnt, _, hBbas⟩ := exists_countable_basis Y
  have hslice : ∀ V : B, ∃ D : Set S, D.Countable ∧
      ∀ p : S, p.val.2 ∈ V.val → ∀ U : Set X, IsOpen U → p.val.1 ∈ U →
        ∃ d ∈ D, d.val.1 ∈ U ∧ d.val.2 ∈ V.val := by
    intro V
    let A : Set X := {x : X | ∃ y ∈ V.val, (x, y) ∈ S}
    have : SeparableSpace A := hX.out A
    obtain ⟨E, hEcnt, hEdense⟩ := exists_countable_dense A
    have hpick : ∀ a : A, ∃ y ∈ V.val, (a.val, y) ∈ S := fun a ↦ a.property
    choose y hyV hyS using hpick
    let f : A → S := fun a ↦ ⟨(a.val, y a), hyS a⟩
    refine ⟨f '' E, hEcnt.image f, fun p hpV U hUo hpU ↦ ?_⟩
    have hpA : p.val.1 ∈ A := ⟨p.val.2, hpV, p.property⟩
    have hUsub : IsOpen ((Subtype.val : A → X) ⁻¹' U) := hUo.preimage continuous_subtypeVal
    obtain ⟨a, haU, haE⟩ := hEdense.inter_open_nonempty _ hUsub ⟨⟨p.val.1, hpA⟩, hpU⟩
    exact ⟨f a, ⟨a, haE, rfl⟩, haU, hyV a⟩
  choose D hDcnt hDprop using hslice
  have : Countable B := hBcnt.to_subtype
  let Dtot : Set S := ⋃ V : B, D V
  refine ⟨⟨Dtot, countable_iUnion hDcnt, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro W hWo ⟨p, hpW⟩
  rw [isOpen_induced_iff] at hWo
  obtain ⟨O, hOo, rfl⟩ := hWo
  obtain ⟨U, U', hUo, hU'o, hpU, hpU', hsub⟩ := isOpen_prod_iff.1 hOo p.val.1 p.val.2 hpW
  obtain ⟨V, hVB, hpV, hVU'⟩ := hBbas.isOpen_iff.1 hU'o p.val.2 hpU'
  obtain ⟨d, hdD, hdU, hdV⟩ := hDprop ⟨V, hVB⟩ p hpV U hUo hpU
  exact ⟨d, hsub ⟨hdU, hVU' hdV⟩, mem_iUnion.2 ⟨⟨V, hVB⟩, hdD⟩⟩⟩

/-- The uniform-height cone over any hereditarily separable space is hereditarily separable
(ZFC). -/
theorem hereditarilySeparable_uniformCone {X : Type u} [TopologicalSpace X]
    [HereditarilySeparableSpace X] : HereditarilySeparableSpace (UniformCone X) := ⟨fun S ↦ by
  classical
  have hprod : HereditarilySeparableSpace (X × ConeHeight) :=
    hereditarilySeparable_prod_secondCountable
  let T : Set (X × ConeHeight) := UniformCone.of ⁻¹' S
  have : SeparableSpace T := hprod.out T
  obtain ⟨E, hEcnt, hEdense⟩ := exists_countable_dense T
  let f : T → S := fun t ↦ ⟨UniformCone.of t.val, t.property⟩
  have hf : Continuous f :=
    Continuous.subtype_mk (UniformCone.continuous_of.comp continuous_subtypeVal) _
  let D : Set S :=
    if h : UniformCone.apex ∈ S then insert ⟨UniformCone.apex, h⟩ (f '' E) else f '' E
  have hDcnt : D.Countable := by
    dsimp only [D]
    split_ifs
    · exact (hEcnt.image f).insert _
    · exact hEcnt.image f
  refine ⟨⟨D, hDcnt, ?_⟩⟩
  intro z
  rcases z with ⟨w, hwS⟩
  cases w with
  | none =>
    apply subset_closure
    have hmem : UniformCone.apex ∈ S := hwS
    change (⟨UniformCone.apex, hmem⟩ : S) ∈ D
    simp [D, hmem]
  | some p =>
    have hsub : f '' E ⊆ D := by
      dsimp only [D]
      split_ifs
      · exact subset_insert _ _
      · exact Subset.rfl
    have hcl : (⟨p, hwS⟩ : T) ∈ closure E := hEdense _
    exact closure_mono hsub (image_closure_subset_closure_image hf ⟨⟨p, hwS⟩, hcl, rfl⟩)⟩

/-! ### Collapsing a closed subset `F ⊆ X` to a single point (`ClosedQuotient`) -/

/-- The quotient of `X` obtained by collapsing a subset `F ⊆ X` to a single point,
realized as `Option {x : X // x ∉ F}`. -/
def ClosedQuotient (X : Type u) (F : Set X) : Type u :=
  Option {x : X // x ∉ F}

namespace ClosedQuotient

variable {X : Type u} {F : Set X}

/-- The collapsed point representing `F`. -/
def pt : ClosedQuotient X F := none

/-- A point outside `F`. -/
def of (x : {x : X // x ∉ F}) : ClosedQuotient X F := some x

/-- The canonical quotient map `X → ClosedQuotient X F` collapsing `F` to `pt`. -/
def quot (x : X) : ClosedQuotient X F := by
  classical
  exact if h : x ∈ F then pt else of ⟨x, h⟩

theorem of_injective : Injective (of : {x : X // x ∉ F} → ClosedQuotient X F) :=
  Option.some_injective _

theorem of_ne_pt (x : {x : X // x ∉ F}) : of x ≠ pt :=
  Option.some_ne_none x

theorem quot_eq_pt_iff (x : X) : quot (F := F) x = pt ↔ x ∈ F := by
  classical
  dsimp only [quot]
  split_ifs with h
  · simp [h]
  · exact ⟨fun heq ↦ False.elim (of_ne_pt ⟨x, h⟩ heq), fun hx ↦ False.elim (h hx)⟩

theorem quot_of_notMem {x : X} (hx : x ∉ F) : quot (F := F) x = of ⟨x, hx⟩ := by
  classical
  simp [quot, hx]

theorem quot_preimage_pt : (quot (F := F)) ⁻¹' {pt} = F := by
  ext x
  exact quot_eq_pt_iff x

theorem quot_comp_subtypeVal :
    (quot (F := F)) ∘ (Subtype.val : {x : X // x ∉ F} → X) = of := by
  funext ⟨x, hx⟩
  exact quot_of_notMem hx

theorem quot_surjective (hFne : F.Nonempty) : Surjective (quot (F := F)) := by
  intro z
  cases z with
  | none =>
    obtain ⟨x₀, hx₀⟩ := hFne
    exact ⟨x₀, (quot_eq_pt_iff x₀).2 hx₀⟩
  | some x =>
    exact ⟨x.val, quot_of_notMem x.property⟩

theorem nonempty : Nonempty (ClosedQuotient X F) := ⟨pt⟩

theorem nontrivial {x : X} (hx : x ∉ F) : Nontrivial (ClosedQuotient X F) :=
  ⟨⟨pt, of ⟨x, hx⟩, (of_ne_pt _).symm⟩⟩

section Topology

variable [TopologicalSpace X]

/-- Quotient topology on `ClosedQuotient X F` coinduced by `quot`. -/
instance instTopologicalSpace : TopologicalSpace (ClosedQuotient X F) :=
  TopologicalSpace.coinduced (quot (F := F)) inferInstance

theorem isOpen_iff (U : Set (ClosedQuotient X F)) :
    IsOpen U ↔ IsOpen ((quot (F := F)) ⁻¹' U) :=
  isOpen_coinduced

theorem isClosed_iff (C : Set (ClosedQuotient X F)) :
    IsClosed C ↔ IsClosed ((quot (F := F)) ⁻¹' C) := by
  rw [← isOpen_compl_iff, ← isOpen_compl_iff, isOpen_iff, preimage_compl]

theorem continuous_quot : Continuous (quot (F := F)) :=
  continuous_coinduced_rng

theorem continuous_of : Continuous (of : {x : X // x ∉ F} → ClosedQuotient X F) := by
  rw [← quot_comp_subtypeVal]
  exact continuous_quot.comp continuous_subtypeVal

theorem isClosedMap_quot (hF : IsClosed F) : IsClosedMap (quot (F := F)) := by
  intro C hC
  rw [isClosed_iff]
  by_cases hdisj : Disjoint C F
  · have hEq : quot (F := F) ⁻¹' (quot (F := F) '' C) = C := by
      ext x
      constructor
      · rintro ⟨y, hyC, hxy⟩
        have hyF : y ∉ F := disjoint_left.1 hdisj hyC
        have hxF : x ∉ F := fun hx ↦
          hyF ((quot_eq_pt_iff y).1 (hxy.trans ((quot_eq_pt_iff x).2 hx)))
        rw [quot_of_notMem hyF, quot_of_notMem hxF] at hxy
        have hEq' : y = x := congrArg Subtype.val (of_injective hxy)
        exact hEq' ▸ hyC
      · exact fun hxC ↦ ⟨x, hxC, rfl⟩
    rw [hEq]
    exact hC
  · rw [Set.not_disjoint_iff] at hdisj
    obtain ⟨y₀, hy₀C, hy₀F⟩ := hdisj
    have hEq : quot (F := F) ⁻¹' (quot (F := F) '' C) = C ∪ F := by
      ext x
      constructor
      · rintro ⟨y, hyC, hxy⟩
        by_cases hxF : x ∈ F
        · exact Or.inr hxF
        · have hyF : y ∉ F := fun hy ↦ hxF ((quot_eq_pt_iff x).1 (hxy.symm.trans
            ((quot_eq_pt_iff y).2 hy)))
          rw [quot_of_notMem hyF, quot_of_notMem hxF] at hxy
          have hEq' : y = x := congrArg Subtype.val (of_injective hxy)
          exact Or.inl (hEq' ▸ hyC)
      · rintro (hxC | hxF)
        · exact ⟨x, hxC, rfl⟩
        · exact ⟨y₀, hy₀C, ((quot_eq_pt_iff y₀).2 hy₀F).trans ((quot_eq_pt_iff x).2 hxF).symm⟩
    rw [hEq]
    exact hC.union hF

theorem isOpen_image_of (hF : IsClosed F) {W : Set ({x : X // x ∉ F})} (hW : IsOpen W) :
    IsOpen (of '' W) := by
  rw [isOpen_iff]
  rw [isOpen_induced_iff] at hW
  obtain ⟨V, hVo, rfl⟩ := hW
  have hEq : quot (F := F) ⁻¹' (of '' (Subtype.val ⁻¹' V)) = V ∩ Fᶜ := by
    ext x
    constructor
    · rintro ⟨⟨y, hyF⟩, hyV, hxy⟩
      have hxF : x ∉ F := fun hx ↦ of_ne_pt ⟨y, hyF⟩ (hxy.trans ((quot_eq_pt_iff x).2 hx))
      rw [quot_of_notMem hxF] at hxy
      have hEq' : y = x := congrArg Subtype.val (of_injective hxy)
      exact ⟨hEq' ▸ hyV, hxF⟩
    · rintro ⟨hxV, hxF⟩
      exact ⟨⟨x, hxF⟩, hxV, (quot_of_notMem hxF).symm⟩
  rw [hEq]
  exact hVo.inter hF.isOpen_compl

theorem isOpenEmbedding_of (hF : IsClosed F) :
    IsOpenEmbedding (of : {x : X // x ∉ F} → ClosedQuotient X F) :=
  .of_continuous_injective_isOpenMap continuous_of of_injective (fun _ ↦ isOpen_image_of hF)

theorem compactSpace [CompactSpace X] (hFne : F.Nonempty) :
    CompactSpace (ClosedQuotient X F) :=
  (quot_surjective hFne).compactSpace continuous_quot

theorem t2Space [CompactSpace X] [T2Space X] (hF : IsClosed F) :
    T2Space (ClosedQuotient X F) where
  t2 z₁ z₂ hne := by
    have hopen_disj : ∀ U : Set X, IsOpen U → Disjoint U F →
        IsOpen (quot (F := F) '' U) ∧ quot (F := F) ⁻¹' (quot (F := F) '' U) = U := by
      intro U hUo hdisj
      have hpre : quot (F := F) ⁻¹' (quot (F := F) '' U) = U := by
        ext x
        constructor
        · rintro ⟨y, hyU, hxy⟩
          have hyF : y ∉ F := disjoint_left.1 hdisj hyU
          have hxF : x ∉ F := fun hx ↦ hyF ((quot_eq_pt_iff y).1
            (hxy.trans ((quot_eq_pt_iff x).2 hx)))
          rw [quot_of_notMem hyF, quot_of_notMem hxF] at hxy
          have hEq : y = x := congrArg Subtype.val (of_injective hxy)
          exact hEq ▸ hyU
        · exact fun hxU ↦ ⟨x, hxU, rfl⟩
      exact ⟨(isOpen_iff _).2 (hpre.symm ▸ hUo), hpre⟩
    have hopen_sup : ∀ V : Set X, IsOpen V → F ⊆ V →
        IsOpen (insert pt (quot (F := F) '' V)) ∧
          quot (F := F) ⁻¹' (insert pt (quot (F := F) '' V)) = V := by
      intro V hVo hFV
      have hpre : quot (F := F) ⁻¹' (insert pt (quot (F := F) '' V)) = V := by
        ext x
        constructor
        · rintro (hpt | ⟨y, hyV, hxy⟩)
          · exact hFV ((quot_eq_pt_iff x).1 hpt)
          · by_cases hxF : x ∈ F
            · exact hFV hxF
            · have hyF : y ∉ F := fun hy ↦ hxF ((quot_eq_pt_iff x).1
                (hxy.symm.trans ((quot_eq_pt_iff y).2 hy)))
              rw [quot_of_notMem hyF, quot_of_notMem hxF] at hxy
              have hEq : y = x := congrArg Subtype.val (of_injective hxy)
              exact hEq ▸ hyV
        · exact fun hxV ↦ Or.inr ⟨x, hxV, rfl⟩
      exact ⟨(isOpen_iff _).2 (hpre.symm ▸ hVo), hpre⟩
    cases z₁ with
    | none =>
      cases z₂ with
      | none => exact False.elim (hne rfl)
      | some x =>
        obtain ⟨U, V, hUo, hVo, hFU, hxV, hdisj⟩ :=
          normal_separation hF isClosed_singleton (disjoint_singleton_right.2 x.property)
        have hVdisj : Disjoint V F := hdisj.symm.mono_right hFU
        obtain ⟨hVo', _⟩ := hopen_disj V hVo hVdisj
        obtain ⟨hUo', _⟩ := hopen_sup U hUo hFU
        refine ⟨insert pt (quot (F := F) '' U), quot (F := F) '' V, hUo', hVo',
          Or.inl rfl, ⟨x.val, hxV rfl, quot_of_notMem x.property⟩, ?_⟩
        rw [disjoint_left]
        rintro z (rfl | ⟨a, haU, rfl⟩) ⟨b, hbV, hba⟩
        · exact disjoint_left.1 hVdisj hbV ((quot_eq_pt_iff b).1 hba)
        · have hbF : b ∉ F := disjoint_left.1 hVdisj hbV
          have haF : a ∉ F := fun ha ↦ hbF ((quot_eq_pt_iff b).1
            (hba.trans ((quot_eq_pt_iff a).2 ha)))
          rw [quot_of_notMem hbF, quot_of_notMem haF] at hba
          have hEq : b = a := congrArg Subtype.val (of_injective hba)
          exact disjoint_left.1 hdisj haU (hEq ▸ hbV)
    | some x =>
      cases z₂ with
      | none =>
        obtain ⟨U, V, hUo, hVo, hFU, hxV, hdisj⟩ :=
          normal_separation hF isClosed_singleton (disjoint_singleton_right.2 x.property)
        have hVdisj : Disjoint V F := hdisj.symm.mono_right hFU
        obtain ⟨hVo', _⟩ := hopen_disj V hVo hVdisj
        obtain ⟨hUo', _⟩ := hopen_sup U hUo hFU
        refine ⟨quot (F := F) '' V, insert pt (quot (F := F) '' U), hVo', hUo',
          ⟨x.val, hxV rfl, quot_of_notMem x.property⟩, Or.inl rfl, ?_⟩
        rw [disjoint_left]
        rintro z ⟨b, hbV, rfl⟩ (hpt | ⟨a, haU, hab⟩)
        · exact disjoint_left.1 hVdisj hbV ((quot_eq_pt_iff b).1 hpt)
        · have hbF : b ∉ F := disjoint_left.1 hVdisj hbV
          have haF : a ∉ F := fun ha ↦ hbF ((quot_eq_pt_iff b).1
            (hab.symm.trans ((quot_eq_pt_iff a).2 ha)))
          rw [quot_of_notMem haF, quot_of_notMem hbF] at hab
          have hEq : a = b := congrArg Subtype.val (of_injective hab)
          exact disjoint_left.1 hdisj haU (hEq.symm ▸ hbV)
      | some y =>
        have hxy : x ≠ y := fun h ↦ hne (congrArg of h)
        obtain ⟨U, V, hUo, hVo, hxU, hyV, hdisj⟩ := t2_separation hxy
        refine ⟨of '' U, of '' V, isOpen_image_of hF hUo, isOpen_image_of hF hVo,
          mem_image_of_mem of hxU, mem_image_of_mem of hyV,
          hdisj.image of_injective.injOn (subset_univ _) (subset_univ _)⟩

theorem preconnectedSpace [PreconnectedSpace X] (hFne : F.Nonempty) :
    PreconnectedSpace (ClosedQuotient X F) := by
  refine ⟨?_⟩
  rw [← (quot_surjective hFne).range_eq, ← image_univ]
  exact isPreconnected_univ.image _ continuous_quot.continuousOn

theorem separableSpace [SeparableSpace X] (hFne : F.Nonempty) :
    SeparableSpace (ClosedQuotient X F) :=
  (quot_surjective hFne).denseRange.separableSpace continuous_quot

theorem frechetUrysohnSpace [FrechetUrysohnSpace X] (hF : IsClosed F) (hFne : F.Nonempty) :
    FrechetUrysohnSpace (ClosedQuotient X F) :=
  frechetUrysohn_of_isClosedMap_surjective continuous_quot (isClosedMap_quot hF)
    (quot_surjective hFne)

theorem completelyNormalSpace [CompletelyNormalSpace X] (hF : IsClosed F) (hFne : F.Nonempty) :
    CompletelyNormalSpace (ClosedQuotient X F) :=
  completelyNormal_of_isClosedMap_surjective continuous_quot (isClosedMap_quot hF)
    (quot_surjective hFne)

omit [TopologicalSpace X] in
theorem cardinalityAtMostContinuum (hX : #X ≤ 𝔠) (hFne : F.Nonempty) :
    #(ClosedQuotient X F) ≤ 𝔠 :=
  (Cardinal.mk_le_of_surjective (quot_surjective hFne)).trans hX

theorem weightAtMostContinuum [CompactSpace X] [T2Space X] [WeightAtMostContinuum X]
    (hF : IsClosed F) (hFne : F.Nonempty) : WeightAtMostContinuum (ClosedQuotient X F) := by
  have := t2Space hF
  exact weightAtMostContinuum_of_continuous_surjective_compact_t2 continuous_quot
    (quot_surjective hFne)

/-- If `F` is not a `G_δ` set in `X`, then `ClosedQuotient X F` is not first countable at `pt`. -/
theorem not_firstCountableTopology [CompactSpace X] [T2Space X]
    (hF : IsClosed F) (hnotGδ : ¬IsGδ F) :
    ¬FirstCountableTopology (ClosedQuotient X F) := by
  intro hfc
  have : T2Space (ClosedQuotient X F) := t2Space hF
  have hcg : (𝓝 (pt : ClosedQuotient X F)).IsCountablyGenerated := hfc.nhds_generated_countable pt
  obtain ⟨V, hV⟩ := Filter.exists_antitone_basis (𝓝 (pt : ClosedQuotient X F))
  have hopen : ∀ n : ℕ, ∃ W : Set (ClosedQuotient X F), IsOpen W ∧ pt ∈ W ∧ W ⊆ V n := fun n ↦ by
    obtain ⟨W, hWV, hWo, hptW⟩ := mem_nhds_iff.1 (hV.mem n)
    exact ⟨W, hWo, hptW, hWV⟩
  choose W hWo hptW hWV using hopen
  have hInter : ⋂ n : ℕ, W n = {pt} := by
    ext z
    simp only [mem_iInter, mem_singleton_iff]
    constructor
    · intro hz
      by_contra hne
      have hnhd : ({z}ᶜ : Set (ClosedQuotient X F)) ∈ 𝓝 pt :=
        isClosed_singleton.isOpen_compl.mem_nhds (fun h ↦ hne (mem_singleton_iff.1 h).symm)
      obtain ⟨n, hn⟩ := hV.mem_iff.1 hnhd
      exact hn (hWV n (hz n)) rfl
    · rintro rfl n
      exact hptW n
  have hFeq : ⋂ n : ℕ, quot (F := F) ⁻¹' W n = F := by
    rw [← preimage_iInter, hInter, quot_preimage_pt]
  apply hnotGδ
  rw [← hFeq]
  exact IsGδ.iInter_of_isOpen fun n ↦ (hWo n).preimage continuous_quot

/-- Form of `not_firstCountableTopology` from non-representability as a countable intersection of
open sets. -/
theorem not_firstCountableTopology_of_not_iInter [CompactSpace X] [T2Space X]
    (hF : IsClosed F) (hnot : ∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) → (⋂ n, U n) ≠ F) :
    ¬FirstCountableTopology (ClosedQuotient X F) := by
  refine not_firstCountableTopology hF fun hGδ ↦ ?_
  obtain ⟨S, hSo, hScnt, rfl⟩ := hGδ
  by_cases hSe : S = ∅
  · subst hSe
    exact hnot (fun _ ↦ Set.univ) (fun _ ↦ isOpen_univ) (by simp)
  have hSne : S.Nonempty := Set.ne_empty_iff_nonempty.1 hSe
  have : Countable S := hScnt.to_subtype
  have : Nonempty S := hSne.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat S
  refine hnot (fun n ↦ (e n).val) (fun n ↦ hSo _ (e n).property) ?_
  ext x
  simp only [mem_iInter, mem_sInter]
  exact ⟨fun hx U hU ↦ by
      obtain ⟨n, hn⟩ := he ⟨U, hU⟩
      have hEq : (e n).val = U := congrArg Subtype.val hn
      exact hEq ▸ hx n,
    fun hx n ↦ hx _ (e n).property⟩

end Topology

end ClosedQuotient

end CompactHausdorff

/-! ## Part 2: Helly space modulo the embedded Double Arrow (ZFC) -/

namespace HellyModDoubleArrow

/-- The closed embedded Double Arrow inside Helly space: `{0, 1}`-valued monotone functions. -/
def doubleArrow : Set Helly.Space :=
  {f : Helly.Space | ∀ t : unitInterval, f.val t = 0 ∨ f.val t = 1}

/-- The quotient of Helly space collapsing the embedded Double Arrow to a single point. -/
def Space : Type :=
  CompactHausdorff.ClosedQuotient Helly.Space doubleArrow

theorem isClosed_doubleArrow : IsClosed doubleArrow := by
  have hEq : doubleArrow = ⋂ t : unitInterval,
      (fun f : Helly.Space ↦ f.val t) ⁻¹' ({0, 1} : Set unitInterval) := by
    ext f
    simp [doubleArrow]
  rw [hEq]
  refine isClosed_iInter fun t ↦ ?_
  have hcl : IsClosed ({0, 1} : Set unitInterval) :=
    (isClosed_singleton (x := (0 : unitInterval))).union isClosed_singleton
  exact hcl.preimage ((continuous_apply t).comp continuous_subtypeVal)

theorem nonempty_doubleArrow : doubleArrow.Nonempty :=
  ⟨⟨fun _ ↦ 0, monotone_const⟩, fun _ ↦ Or.inl rfl⟩

private theorem jump_notMem_doubleArrow (t : unitInterval) : Helly.jump t ∉ doubleArrow := by
  intro h
  have hmid : (Helly.jump t).val t = Helly.mid := by
    simp [Helly.jump]
  rcases h t with h0 | h1
  · have hval : (1 / 2 : ℝ) = 0 := congrArg Subtype.val (hmid.symm.trans h0)
    norm_num at hval
  · have hval : (1 / 2 : ℝ) = 1 := congrArg Subtype.val (hmid.symm.trans h1)
    norm_num at hval

/-- Every uncountable subset `S ⊆ unitInterval` has a point `t* ∈ S` approached strictly from the
right by points of `S`. -/
private theorem exists_right_accumulation_of_uncountable {S : Set unitInterval}
    (hS : ¬S.Countable) :
    ∃ tstar ∈ S, ∀ ε : ℝ, 0 < ε → ∃ t ∈ S, tstar < t ∧ t.val < tstar.val + ε := by
  classical
  let L : Set unitInterval :=
    {s ∈ S | ∃ ε : ℝ, 0 < ε ∧ ∀ t ∈ S, s < t → s.val + ε ≤ t.val}
  have hLcnt : L.Countable := by
    have hq : ∀ s : L, ∃ q : ℚ, s.val.val < (q : ℝ) ∧
        ∀ t ∈ S, s.val < t → (q : ℝ) < t.val := fun s ↦ by
      obtain ⟨ε, hε, hsep⟩ := s.property.2
      obtain ⟨q, hsq, hqε⟩ := exists_rat_btwn (lt_add_of_pos_right s.val.val hε)
      exact ⟨q, hsq, fun t ht hst ↦ hqε.trans_le (hsep t ht hst)⟩
    choose q hsq hqt using hq
    have hqinj : Injective q := by
      intro s₁ s₂ hEq
      by_contra hne
      have hne' : s₁.val ≠ s₂.val := fun h ↦ hne (Subtype.ext h)
      rcases lt_or_gt_of_ne hne' with hlt | hgt
      · have h1 : (q s₁ : ℝ) < s₂.val.val := hqt s₁ s₂.val s₂.property.1 hlt
        have h2 : s₂.val.val < (q s₂ : ℝ) := hsq s₂
        rw [hEq] at h1
        exact lt_asymm h1 h2
      · have h1 : (q s₂ : ℝ) < s₁.val.val := hqt s₂ s₁.val s₁.property.1 hgt
        have h2 : s₁.val.val < (q s₁ : ℝ) := hsq s₁
        rw [hEq] at h2
        exact lt_asymm h1 h2
    exact Set.countable_coe_iff.1 hqinj.countable
  have hne : (S \ L).Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
    exact hS (hLcnt.mono hemp)
  obtain ⟨tstar, htstarS, htstarL⟩ := hne
  refine ⟨tstar, htstarS, fun ε hε ↦ ?_⟩
  by_contra hno
  push Not at hno
  exact htstarL ⟨htstarS, ε, hε, hno⟩

/-- The embedded Double Arrow is not a `G_δ` subset of Helly space. -/
theorem not_isGδ_doubleArrow : ¬IsGδ doubleArrow := by
  intro hGδ
  obtain ⟨𝒲, h𝒲o, h𝒲cnt, h𝒲eq⟩ := hGδ
  have hcov : (Set.univ : Set unitInterval) ⊆ ⋃ W ∈ 𝒲, {t : unitInterval | Helly.jump t ∉ W} := by
    intro t _
    have hnot : Helly.jump t ∉ ⋂₀ 𝒲 := h𝒲eq.symm ▸ jump_notMem_doubleArrow t
    simp only [mem_sInter, not_forall] at hnot
    obtain ⟨W, hW𝒲, htW⟩ := hnot
    exact mem_iUnion₂.2 ⟨W, hW𝒲, htW⟩
  have hunc : ¬(Set.univ : Set unitInterval).Countable := by
    intro hcnt
    have hle : #unitInterval ≤ ℵ₀ := by
      have : Countable unitInterval := Set.countable_univ_iff.1 hcnt
      exact Cardinal.mk_le_aleph0
    rw [mk_unitInterval] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  have hex : ∃ W ∈ 𝒲, ¬({t : unitInterval | Helly.jump t ∉ W}).Countable := by
    by_contra hall
    push Not at hall
    exact hunc ((h𝒲cnt.biUnion hall).mono hcov)
  obtain ⟨W, hW𝒲, hSunc⟩ := hex
  let S : Set unitInterval := {t : unitInterval | Helly.jump t ∉ W}
  obtain ⟨tstar, -, hacc⟩ := exists_right_accumulation_of_uncountable (S := S) hSunc
  have hpick : ∀ k : ℕ, ∃ t ∈ S, tstar < t ∧ t.val < tstar.val + 1 / ((k : ℝ) + 1) := fun k ↦
    hacc (1 / ((k : ℝ) + 1)) (by positivity)
  choose t htS htgt htlt using hpick
  -- Limit step function `g(x) = 0` for `x ≤ tstar` and `1` for `x > tstar`.
  let g : Helly.Space := ⟨fun x ↦ if x ≤ tstar then 0 else 1, by
    intro x y hxy
    dsimp only
    split_ifs with hx hy hy
    · exact le_rfl
    · exact bot_le
    · exact False.elim (hx (hxy.trans hy))
    · exact le_rfl⟩
  have hgF : g ∈ doubleArrow := fun x ↦ by
    dsimp only [g]
    split_ifs <;> simp
  have hgW : g ∈ W := (h𝒲eq ▸ hgF) W hW𝒲
  have htend : Tendsto (fun k ↦ Helly.jump (t k)) atTop (𝓝 g) := by
    rw [tendsto_subtype_rng, tendsto_pi_nhds]
    intro x
    by_cases hx : x ≤ tstar
    · refine tendsto_const_nhds.congr' (Eventually.of_forall fun k ↦ ?_)
      have hxlt : x < t k := hx.trans_lt (htgt k)
      simp [g, hx, Helly.jump, hxlt]
    · have hgt : tstar.val < x.val := lt_of_not_ge hx
      have hpos : 0 < x.val - tstar.val := sub_pos.2 hgt
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hpos
      refine tendsto_const_nhds.congr' ((eventually_ge_atTop N).mono fun k hk ↦ ?_)
      have htk_lt : (t k).val < x.val := by
        have h1 : 1 / ((k : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
          one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hk 1)
        linarith [htlt k, hN, h1]
      have hx_not_lt : ¬(x < t k) := not_lt.2 (Subtype.mk_le_mk.2 htk_lt.le)
      have hx_ne : x ≠ t k := fun h ↦ htk_lt.ne (congrArg Subtype.val h).symm
      simp [g, hx, Helly.jump, hx_not_lt, hx_ne]
  have hev : ∀ᶠ k in atTop, Helly.jump (t k) ∈ W :=
    (tendsto_nhds.1 htend) W (h𝒲o W hW𝒲) hgW
  obtain ⟨k, hk⟩ := hev.exists
  exact htS k hk

instance instTopologicalSpace : TopologicalSpace Space :=
  inferInstanceAs (TopologicalSpace (CompactHausdorff.ClosedQuotient Helly.Space doubleArrow))

theorem compactSpace : CompactSpace Space :=
  CompactHausdorff.ClosedQuotient.compactSpace nonempty_doubleArrow

instance instCompactSpace : CompactSpace Space := compactSpace

theorem t2Space : T2Space Space :=
  CompactHausdorff.ClosedQuotient.t2Space isClosed_doubleArrow

instance instT2Space : T2Space Space := t2Space

theorem nonempty : Nonempty Space := CompactHausdorff.ClosedQuotient.nonempty

instance instNonempty : Nonempty Space := nonempty

theorem nontrivial : Nontrivial Space :=
  CompactHausdorff.ClosedQuotient.nontrivial (jump_notMem_doubleArrow 0)

instance instNontrivial : Nontrivial Space := nontrivial

theorem preconnectedSpace : PreconnectedSpace Space := by
  have hpc : PathConnectedSpace Helly.Space :=
    { nonempty := ⟨⟨fun _ ↦ 0, monotone_const⟩⟩
      joined := fun x y ↦ by
        by_cases hxy : x = y
        · exact hxy ▸ Joined.refl x
        · obtain ⟨p, _⟩ := Helly.injectivelyPathConnectedSpace.exists_injective_path x y hxy
          exact ⟨p⟩ }
  have : PreconnectedSpace Helly.Space := inferInstance
  exact CompactHausdorff.ClosedQuotient.preconnectedSpace nonempty_doubleArrow

theorem separableSpace : SeparableSpace Space :=
  CompactHausdorff.ClosedQuotient.separableSpace nonempty_doubleArrow

theorem cardinalityAtMostContinuum : #Space ≤ 𝔠 :=
  CompactHausdorff.ClosedQuotient.cardinalityAtMostContinuum
    (le_of_eq Helly.cardinalityContinuum) nonempty_doubleArrow

theorem weightAtMostContinuum : WeightAtMostContinuum Space :=
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight cardinalityAtMostContinuum

theorem frechetUrysohnSpace : FrechetUrysohnSpace Space :=
  CompactHausdorff.ClosedQuotient.frechetUrysohnSpace isClosed_doubleArrow nonempty_doubleArrow

theorem not_firstCountableTopology : ¬FirstCountableTopology Space :=
  CompactHausdorff.ClosedQuotient.not_firstCountableTopology isClosed_doubleArrow
    not_isGδ_doubleArrow

/-- Embedding of `unitInterval` as a discrete continuum-sized subspace of `Space`. -/
private def jumpEmb (t : unitInterval) : Space :=
  CompactHausdorff.ClosedQuotient.of ⟨Helly.jump t, jump_notMem_doubleArrow t⟩

private theorem jumpEmb_injective : Injective jumpEmb := fun t₁ t₂ h ↦ by
  have h1 : Helly.jump t₁ = Helly.jump t₂ :=
    congrArg Subtype.val (CompactHausdorff.ClosedQuotient.of_injective h)
  by_contra hne
  have hmid : (Helly.jump t₁).val t₁ = Helly.mid := by simp [Helly.jump]
  have hval : (Helly.jump t₂).val t₁ = Helly.mid := by rw [← h1]; exact hmid
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have : (Helly.jump t₂).val t₁ = 0 := by simp [Helly.jump, hlt]
    have h0 : (1 / 2 : ℝ) = 0 := congrArg Subtype.val (hval.symm.trans this)
    norm_num at h0
  · have : (Helly.jump t₂).val t₁ = 1 := by simp [Helly.jump, hgt.not_gt, hne]
    have h1' : (1 / 2 : ℝ) = 1 := congrArg Subtype.val (hval.symm.trans this)
    norm_num at h1'

private theorem discrete_range_jumpEmb : DiscreteTopology (range jumpEmb) := by
  let e : range jumpEmb ≃ₜ range Helly.jump :=
    { toFun := fun z ↦
        ⟨Helly.jump (Classical.choose z.property), ⟨Classical.choose z.property, rfl⟩⟩
      invFun := fun y ↦
        ⟨jumpEmb (Classical.choose y.property), ⟨Classical.choose y.property, rfl⟩⟩
      left_inv := fun z ↦ by
        apply Subtype.ext
        have hz := Classical.choose_spec z.property
        have h1 : Helly.jump (Classical.choose
            (⟨Classical.choose z.property, rfl⟩ : Helly.jump (Classical.choose z.property) ∈
              range Helly.jump)) = Helly.jump (Classical.choose z.property) :=
          Classical.choose_spec
            (⟨Classical.choose z.property, rfl⟩ : Helly.jump (Classical.choose z.property) ∈
              range Helly.jump)
        have h2 : Classical.choose
            (⟨Classical.choose z.property, rfl⟩ : Helly.jump (Classical.choose z.property) ∈
              range Helly.jump) = Classical.choose z.property :=
          jumpEmb_injective (by
            dsimp only [jumpEmb]
            exact congrArg CompactHausdorff.ClosedQuotient.of (Subtype.ext h1))
        dsimp only
        rw [h2]
        exact hz
      right_inv := fun y ↦ by
        apply Subtype.ext
        have hy := Classical.choose_spec y.property
        have h1 : jumpEmb (Classical.choose
            (⟨Classical.choose y.property, rfl⟩ : jumpEmb (Classical.choose y.property) ∈
              range jumpEmb)) = jumpEmb (Classical.choose y.property) :=
          Classical.choose_spec
            (⟨Classical.choose y.property, rfl⟩ : jumpEmb (Classical.choose y.property) ∈
              range jumpEmb)
        have h2 := jumpEmb_injective h1
        dsimp only
        rw [h2]
        exact hy
      continuous_toFun := by
        have hopen := CompactHausdorff.ClosedQuotient.isOpenEmbedding_of isClosed_doubleArrow
        rw [continuous_induced_rng]
        have hcomp : ((Subtype.val : range Helly.jump → Helly.Space) ∘
            fun z : range jumpEmb ↦
              (⟨Helly.jump (Classical.choose z.property),
                ⟨Classical.choose z.property, rfl⟩⟩ : range Helly.jump)) =
            (Subtype.val : {f : Helly.Space // f ∉ doubleArrow} → Helly.Space) ∘
              (fun z : range jumpEmb ↦
                ⟨Helly.jump (Classical.choose z.property),
                  jump_notMem_doubleArrow (Classical.choose z.property)⟩) := rfl
        rw [hcomp]
        refine continuous_subtypeVal.comp ?_
        rw [hopen.isEmbedding.continuous_iff]
        have hEq : (CompactHausdorff.ClosedQuotient.of ∘
            fun z : range jumpEmb ↦
              (⟨Helly.jump (Classical.choose z.property),
                jump_notMem_doubleArrow (Classical.choose z.property)⟩ :
                {f : Helly.Space // f ∉ doubleArrow})) = Subtype.val := by
          funext z
          exact Classical.choose_spec z.property
        rw [hEq]
        exact continuous_subtypeVal
      continuous_invFun := by
        rw [continuous_induced_rng]
        have hEq : ((Subtype.val : range jumpEmb → Space) ∘
            fun y : range Helly.jump ↦
              (⟨jumpEmb (Classical.choose y.property),
                ⟨Classical.choose y.property, rfl⟩⟩ : range jumpEmb)) =
            CompactHausdorff.ClosedQuotient.of ∘
              (fun y : range Helly.jump ↦
                ⟨y.val, by
                  have hy := Classical.choose_spec y.property
                  rw [← hy]
                  exact jump_notMem_doubleArrow _⟩) := by
          funext y
          dsimp only [Function.comp_apply, jumpEmb]
          congr 1
          apply Subtype.ext
          exact Classical.choose_spec y.property
        rw [hEq]
        exact (CompactHausdorff.ClosedQuotient.continuous_of).comp
          (Continuous.subtype_mk continuous_subtypeVal _) }
  have : DiscreteTopology (range Helly.jump) := inferInstance
  exact e.discreteTopology_iff.2 inferInstance

private theorem mk_range_jumpEmb : #(range jumpEmb) = 𝔠 :=
  (Cardinal.mk_range_eq _ jumpEmb_injective).trans mk_unitInterval

theorem not_hereditarilySeparableSpace : ¬HereditarilySeparableSpace Space := by
  intro hhs
  have : DiscreteTopology (range jumpEmb) := discrete_range_jumpEmb
  have : SeparableSpace (range jumpEmb) := hhs.out (range jumpEmb)
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense (range jumpEmb)
  have hDall : D = Set.univ := by
    ext x
    simp only [mem_univ, iff_true]
    obtain ⟨y, hyx, hyD⟩ := hDdense.inter_open_nonempty {x} (isOpen_discrete _) ⟨x, rfl⟩
    exact (mem_singleton_iff.1 hyx) ▸ hyD
  have hcnt : Countable (range jumpEmb) := Set.countable_univ_iff.1 (hDall ▸ hDcnt)
  exact Cardinal.aleph0_lt_continuum.not_ge (mk_range_jumpEmb ▸ Cardinal.mk_le_aleph0)

theorem not_completelyNormalSpace : ¬CompletelyNormalSpace Space := by
  have : SeparableSpace Space := separableSpace
  have : DiscreteTopology (range jumpEmb) := discrete_range_jumpEmb
  exact not_completelyNormalSpace_of_continuum_le_mk mk_range_jumpEmb.ge

end HellyModDoubleArrow

/-! ## Part 3: Uniform cone over `OnePointTodorcevicStrongS` under `𝔟 = ℵ₁` -/

namespace CompactHausdorff

/-- Helper: if `C ⊆ TodorcevicStrongSSpace` is coordinatewise bounded by `g : ℕ → ℕ` under
`𝔟 = ℵ₁`, then `C` is countable. -/
private theorem todorcevicStrongS_countable_of_coord_bounded
    (hb : CardinalCharacteristics.boundingNumber = aleph 1)
    {C : Set TodorcevicStrongSSpace} {g : ℕ → ℕ}
    (hg : ∀ x ∈ C, ∀ k : ℕ, TodorcevicStrongS.chosenScale x k ≤ g k) :
    C.Countable := by
  let f := TodorcevicStrongS.chosenScale
  have hspec := TodorcevicStrongS.chosenScale_spec hb
  have hexβ : ∃ β : OmegaOne, ¬(f β ≤ᶠ[atTop] g) := by
    by_contra hall
    push Not at hall
    exact hspec.2.2 ⟨g, fun h hh ↦ let ⟨β, hβ⟩ := hh; hβ ▸ hall β⟩
  obtain ⟨β, hβ⟩ := hexβ
  have hfreq : ∃ᶠ n in atTop, g n < f β n :=
    (Filter.not_eventually.1 hβ).mono fun n hn ↦ lt_of_not_ge hn
  have hsub : ∀ α : OmegaOne, α ∈ C → α ∈ Iic β := by
    intro α hα
    by_contra hgt
    have hβα : β < α := lt_of_not_ge (mem_Iic.not.1 hgt)
    have hinc : ∀ᶠ n in atTop, f β n < f α n := hspec.2.1 β α hβα
    obtain ⟨n, hgn, hβαn⟩ := (hfreq.and_eventually hinc).exists
    exact not_lt_of_ge (hg α hα n) (lt_trans hgn hβαn)
  exact (OmegaOne.countable_Iic β).mono hsub

/-- Under `𝔟 = ℵ₁`, the product of `OnePointTodorcevicStrongS` with any first-countable space `Y`
is Fréchet–Urysohn. -/
theorem frechetUrysohn_onePointTodorcevicStrongS_prod_firstCountable
    {Y : Type u} [TopologicalSpace Y] [FirstCountableTopology Y]
    (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    FrechetUrysohnSpace (OnePointTodorcevicStrongS × Y) := by
  classical
  let X := TodorcevicStrongSSpace
  let f := TodorcevicStrongS.chosenScale
  have : T2Space X := TodorcevicStrongSSpace.t2Space hb
  have : LocallyCompactSpace X := TodorcevicStrongSSpace.locallyCompactSpace hb
  have : FirstCountableTopology X := TodorcevicStrongSSpace.firstCountableTopology
  refine ⟨fun A p hp ↦ ?_⟩
  rcases p with ⟨x, y⟩
  cases x with
  | some x₀ =>
    have hcgX : (𝓝 (x₀ : OnePoint X)).IsCountablyGenerated := by
      have : Filter.map ((↑) : X → OnePoint X) (𝓝 x₀) = 𝓝 (x₀ : OnePoint X) :=
        OnePoint.isOpenEmbedding_coe.map_nhds_eq x₀
      rw [← this]; infer_instance
    have hcg : (𝓝 ((x₀ : OnePoint X), y)).IsCountablyGenerated := by
      rw [nhds_prod_eq]; infer_instance
    obtain ⟨U, hU⟩ := Filter.exists_antitone_basis (𝓝 ((x₀ : OnePoint X), y))
    have hpick : ∀ n : ℕ, ∃ a ∈ A, a ∈ U n := fun n ↦ by
      obtain ⟨a, haU, haA⟩ := mem_closure_iff_nhds.1 hp (U n) (hU.mem n)
      exact ⟨a, haA, haU⟩
    choose a haA haU using hpick
    exact ⟨a, haA, hU.tendsto_right_iff.2 fun n _ ↦
      eventually_ge_atTop n |>.mono fun m hm ↦ hU.antitone hm (haU m)⟩
  | none =>
    obtain ⟨V, hV⟩ := Filter.exists_antitone_basis (𝓝 y)
    by_cases hslice_Y : ∀ m : ℕ, ∃ w ∈ V m, ((∞ : OnePoint X), w) ∈ A
    · choose w hwV hwA using hslice_Y
      refine ⟨fun m ↦ (∞, w m), hwA, tendsto_const_nhds.prodMk_nhds ?_⟩
      exact hV.tendsto_right_iff.2 fun M _ ↦
        (eventually_ge_atTop M).mono fun m hm ↦ hV.antitone hm (hwV m)
    push Not at hslice_Y
    obtain ⟨M₀, hM₀⟩ := hslice_Y
    -- For `m : ℕ`, define `B m := {a : X | ∃ w ∈ V (max m M₀), (↑a, w) ∈ A}`.
    let B : ℕ → Set X := fun m ↦
      {a : X | ∃ w ∈ V (max m M₀), ((a : OnePoint X), w) ∈ A}
    have hB_anti : Antitone B := fun m₁ m₂ hle a ⟨w, hw, ha⟩ ↦
      ⟨w, hV.antitone (max_le_max_right M₀ hle) hw, ha⟩
    have hB_not_compact : ∀ (m : ℕ) (K : Set X), IsClosed K → IsCompact K →
        ∃ a ∈ B m, a ∉ K := by
      intro m K hKc hKk
      have hU1 : ((↑) '' Kᶜ ∪ {∞} : Set (OnePoint X)) ∈ 𝓝 ∞ :=
        OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKc, hKk⟩
      have hU2 : V (max m M₀) ∈ 𝓝 y := hV.mem (max m M₀)
      obtain ⟨⟨z, w⟩, ⟨hz, hw⟩, hzwA⟩ := mem_closure_iff_nhds.1 hp _ (prod_mem_nhds hU1 hU2)
      rcases hz with ⟨a, haK, rfl⟩ | rfl
      · exact ⟨a, ⟨w, hw, hzwA⟩, haK⟩
      · exact False.elim (hM₀ w (hV.antitone (le_max_right m M₀) hw) hzwA)
    -- Split on whether some coordinate `f · k` is unbounded on every tail `B m`.
    by_cases hunb : ∃ k : ℕ, ∀ m : ℕ, ∃ a ∈ B m, m ≤ f a k
    · obtain ⟨k, hk⟩ := hunb
      choose a haB ham using hk
      have hw_ex : ∀ m : ℕ, ∃ w ∈ V (max m M₀), ((a m : OnePoint X), w) ∈ A := haB
      choose w hwV hwA using hw_ex
      refine ⟨fun m ↦ ((a m : OnePoint X), w m), hwA, ?_⟩
      refine (OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_).prodMk_nhds ?_
      · have hcont : Continuous (fun z : X ↦ f z k) :=
          (continuous_apply k).comp (TodorcevicStrongS.Space.continuous_code f f)
        have hfin : ((fun z : X ↦ f z k) '' K).Finite :=
          (hK.2.image hcont).finite_of_discrete
        obtain ⟨M, hM⟩ := hfin.bddAbove
        filter_upwards [eventually_ge_atTop (M + 1)] with m hm
        refine Or.inl ⟨a m, fun haK ↦ ?_, rfl⟩
        have hle : f (a m) k ≤ M := hM ⟨a m, haK, rfl⟩
        have hge : m ≤ f (a m) k := ham m
        omega
      · exact hV.tendsto_right_iff.2 fun M _ ↦
          (eventually_ge_atTop M).mono fun m hm ↦
            hV.antitone (hm.trans (le_max_left m M₀)) (hwV m)
    · push Not at hunb
      choose g hg using hunb
      let C : Set X := ⋂ m : ℕ, closure (B m)
      have hC_bd : ∀ z ∈ C, ∀ k : ℕ, f z k ≤ g k := by
        intro z hz k
        have hzcl : z ∈ closure (B (g k)) := mem_iInter.1 hz (g k)
        have hcont : Continuous (fun w : X ↦ f w k) :=
          (continuous_apply k).comp (TodorcevicStrongS.Space.continuous_code f f)
        have hclosed : IsClosed {w : X | f w k ≤ g k} :=
          (isClosed_discrete {r : ℕ | r ≤ g k}).preimage hcont
        exact closure_minimal (fun a ha ↦ (hg k a ha).le) hclosed hzcl
      have hC_cnt : C.Countable := todorcevicStrongS_countable_of_coord_bounded hb hC_bd
      have hbasis := (TodorcevicStrongS.compact_clopen_basis hb).2
      have hK_ex : ∃ K : ℕ → Set X, (∀ n, IsCompact (K n)) ∧ (∀ n, IsOpen (K n)) ∧
          Monotone K ∧ C ⊆ ⋃ n : ℕ, K n := by
        by_cases hCe : C = ∅
        · exact ⟨fun _ ↦ ∅, fun _ ↦ isCompact_empty, fun _ ↦ isOpen_empty,
            fun _ _ _ ↦ Subset.rfl, by simp [hCe]⟩
        have hCne : C.Nonempty := Set.ne_empty_iff_nonempty.1 hCe
        have : Countable C := hC_cnt.to_subtype
        have : Nonempty C := hCne.to_subtype
        obtain ⟨e, he⟩ := exists_surjective_nat C
        let U : ℕ → Set X := fun k ↦ TodorcevicStrongS.Space.basic f f (e k).val 0
        refine ⟨fun n ↦ ⋃ k ≤ n, U k,
          fun n ↦ (finite_le_nat n).isCompact_biUnion fun k _ ↦ (hbasis (e k).val 0).2.1,
          fun n ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ (hbasis (e k).val 0).2.2.isOpen,
          fun n₁ n₂ hle z hz ↦ by
            obtain ⟨k, hk, hzk⟩ := mem_iUnion₂.1 hz
            exact mem_iUnion₂.2 ⟨k, le_trans hk hle, hzk⟩,
          fun z hz ↦ ?_⟩
        obtain ⟨k, hk⟩ := he ⟨z, hz⟩
        have hval : (e k).val = z := congrArg Subtype.val hk
        exact mem_iUnion.2 ⟨k, mem_iUnion₂.2 ⟨k, le_rfl,
          hval ▸ TodorcevicStrongS.self_mem_basicSet f f (e k).val 0⟩⟩
      obtain ⟨K, hKk, hKo, hKmono, hCcov⟩ := hK_ex
      have hpick : ∀ n : ℕ, ∃ a ∈ B n, a ∉ K n := fun n ↦
        hB_not_compact n (K n) (hKk n).isClosed (hKk n)
      choose a haB haK using hpick
      have hw_ex : ∀ n : ℕ, ∃ w ∈ V (max n M₀), ((a n : OnePoint X), w) ∈ A := haB
      choose w hwV hwA using hw_ex
      refine ⟨fun n ↦ ((a n : OnePoint X), w n), hwA, ?_⟩
      refine (OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun L hL ↦ ?_).prodMk_nhds ?_
      · have hLC : IsCompact (L ∩ C) :=
          hL.2.inter_right (isClosed_iInter fun _ ↦ isClosed_closure)
        obtain ⟨F, hF⟩ := hLC.elim_finite_subcover K hKo (inter_subset_right.trans hCcov)
        let N : ℕ := F.sup id
        have hLCsub : L ∩ C ⊆ K N := fun z hz ↦ by
          obtain ⟨r, hrF, hzr⟩ := mem_iUnion₂.1 (hF hz)
          exact hKmono (Finset.le_sup (f := id) hrF) hzr
        have hdiff_k : IsCompact (L \ K N) := hL.2.diff (hKo N)
        have hdiff_cov : L \ K N ⊆ ⋃ m : ℕ, (closure (B m))ᶜ := fun z ⟨hzL, hzK⟩ ↦ by
          by_contra hnot
          simp only [mem_iUnion, mem_compl_iff, not_exists, not_not] at hnot
          exact hzK (hLCsub ⟨hzL, mem_iInter.2 hnot⟩)
        obtain ⟨G, hG⟩ := hdiff_k.elim_finite_subcover (fun m ↦ (closure (B m))ᶜ)
          (fun _ ↦ isClosed_closure.isOpen_compl) hdiff_cov
        let M : ℕ := G.sup id
        filter_upwards [eventually_ge_atTop (max N M)] with n hn
        refine Or.inl ⟨a n, fun haL ↦ ?_, rfl⟩
        have haKN : a n ∉ K N := fun h ↦ haK n (hKmono ((le_max_left N M).trans hn) h)
        obtain ⟨m, hmG, ham⟩ := mem_iUnion₂.1 (hG ⟨haL, haKN⟩)
        have hm_le : m ≤ n := (Finset.le_sup (f := id) hmG).trans ((le_max_right N M).trans hn)
        exact ham (subset_closure (hB_anti hm_le (haB n)))
      · exact hV.tendsto_right_iff.2 fun M _ ↦
          (eventually_ge_atTop M).mono fun n hn ↦
            hV.antitone (hn.trans (le_max_left n M₀)) (hwV n)

/-- Under `𝔟 = ℵ₁`, `OnePointTodorcevicStrongS × unitInterval` is Fréchet–Urysohn. -/
theorem frechetUrysohn_onePointTodorcevicStrongS_prod_unitInterval
    (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    FrechetUrysohnSpace (OnePointTodorcevicStrongS × unitInterval) :=
  frechetUrysohn_onePointTodorcevicStrongS_prod_firstCountable hb

end CompactHausdorff

namespace TodorcevicStrongSCone

/-- The uniform-height cone over `OnePointTodorcevicStrongS`, realizing a connected hereditarily
separable Fréchet–Urysohn non-`C₁` non-`T₅*` compactum under `𝔟 = ℵ₁`. -/
def Space : Type := UniformCone OnePointTodorcevicStrongS

instance instTopologicalSpace : TopologicalSpace Space :=
  inferInstanceAs (TopologicalSpace (UniformCone OnePointTodorcevicStrongS))

theorem compactSpace : CompactSpace Space :=
  UniformCone.compactSpace

instance instCompactSpace : CompactSpace Space := compactSpace

theorem t2Space (hb : CardinalCharacteristics.boundingNumber = aleph 1) : T2Space Space := by
  have := TodorcevicStrongSSpace.t2Space hb
  have := TodorcevicStrongSSpace.locallyCompactSpace hb
  exact inferInstanceAs (T2Space (UniformCone OnePointTodorcevicStrongS))

theorem nonempty : Nonempty Space := UniformCone.instNonempty

instance instNonempty : Nonempty Space := nonempty

theorem nontrivial : Nontrivial Space := UniformCone.nontrivial

instance instNontrivial : Nontrivial Space := nontrivial

theorem preconnectedSpace : PreconnectedSpace Space := by
  have : PathConnectedSpace (UniformCone OnePointTodorcevicStrongS) :=
    { nonempty := ⟨UniformCone.apex⟩
      joined := fun x y ↦ by
        by_cases hxy : x = y
        · exact hxy ▸ Joined.refl x
        · obtain ⟨p, _⟩ := UniformCone.injectivelyPathConnectedSpace_any.exists_injective_path x y
            hxy
          exact ⟨p⟩ }
  exact inferInstanceAs (PreconnectedSpace (UniformCone OnePointTodorcevicStrongS))

theorem hereditarilySeparableSpace (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    HereditarilySeparableSpace Space := by
  have := onePoint_todorcevicStrongS_hereditarilySeparable hb
  exact CompactHausdorff.hereditarilySeparable_uniformCone

theorem separableSpace (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    SeparableSpace Space := by
  have := hereditarilySeparableSpace hb
  exact CompactHausdorff.hereditarilySeparable_separable

theorem frechetUrysohnSpace (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    FrechetUrysohnSpace Space := by
  have := t2Space hb
  have := CompactHausdorff.frechetUrysohn_onePointTodorcevicStrongS_prod_unitInterval hb
  exact CompactHausdorff.frechetUrysohn_of_continuous_surjective_compact_t2
    (f := (UniformCone.collapse : OnePointTodorcevicStrongS × unitInterval → Space))
    UniformCone.continuous_collapse UniformCone.surjective_collapse

theorem cardinalityAtMostContinuum : #Space ≤ 𝔠 :=
  CompactHausdorff.uniformCone_cardinalityAtMostContinuum_iff.2
    onePoint_todorcevicStrongS_cardinalityAtMostContinuum

theorem weightAtMostContinuum (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    WeightAtMostContinuum Space := by
  have := compactSpace
  have := t2Space hb
  exact CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight cardinalityAtMostContinuum

theorem not_firstCountableTopology (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    ¬FirstCountableTopology Space := by
  intro hfc
  exact onePoint_todorcevicStrongS_not_firstCountable hb
    (CompactHausdorff.uniformCone_firstCountable_iff.1 hfc)

theorem not_completelyNormalSpace (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    ¬CompletelyNormalSpace Space := by
  have := TodorcevicStrongSSpace.t2Space hb
  have := TodorcevicStrongSSpace.locallyCompactSpace hb
  have hnpn : ¬PerfectlyNormalSpace OnePointTodorcevicStrongS := fun hpn ↦ by
    have hfc : FirstCountableTopology OnePointTodorcevicStrongS :=
      firstCountableTopology_of_regularSpace_of_isGδ_closure
        (fun x ↦ by rw [isClosed_singleton.closure_eq]; exact hpn.closed_gdelta isClosed_singleton)
        (fun _ ↦ ⟨Set.univ, univ_mem, isCompact_univ.isCountablyCompact⟩)
    exact onePoint_todorcevicStrongS_not_firstCountable hb hfc
  exact CompactHausdorff.uniformCone_not_completelyNormal_of_not_perfectlyNormal hnpn

end TodorcevicStrongSCone

/-! ## Part 4: Reduced cone `OnePoint (L × (0, 1])` and connected Nyikos–Bella space under `CH` -/

/-- The reduced cone over a locally compact space `L`, defined as the one-point compactification
`OnePoint (L × (0, 1])`. -/
def ReducedCone (L : Type u) : Type u :=
  OnePoint (L × ConeHeight)

namespace ReducedCone

variable {L : Type u} [TopologicalSpace L]

instance instTopologicalSpace : TopologicalSpace (ReducedCone L) :=
  inferInstanceAs (TopologicalSpace (OnePoint (L × ConeHeight)))

/-- `ConeHeight = (0, 1]` is locally compact (open in the compact interval `[0, 1]`, or locally
closed in `ℝ`). -/
private instance instLocallyCompactConeHeight : LocallyCompactSpace ConeHeight :=
  (isOpen_Ioi.isLocallyClosed.inter isClosed_Iic.isLocallyClosed).locallyCompactSpace

theorem compactSpace : CompactSpace (ReducedCone L) :=
  inferInstanceAs (CompactSpace (OnePoint (L × ConeHeight)))

theorem t2Space [LocallyCompactSpace L] [T2Space L] : T2Space (ReducedCone L) :=
  inferInstanceAs (T2Space (OnePoint (L × ConeHeight)))

omit [TopologicalSpace L] in
theorem nonempty : Nonempty (ReducedCone L) := ⟨(∞ : OnePoint (L × ConeHeight))⟩

omit [TopologicalSpace L] in
theorem nontrivial [Nonempty L] : Nontrivial (ReducedCone L) :=
  ⟨⟨(∞ : OnePoint (L × ConeHeight)),
    (((Classical.arbitrary L, (⟨1, zero_lt_one, le_rfl⟩ : ConeHeight)) : L × ConeHeight) :
      OnePoint (L × ConeHeight)),
    OnePoint.infty_ne_coe _⟩⟩

/-- Every compact subset of `L × (0, 1]` has heights bounded below by some `ε > 0`. -/
private theorem exists_pos_le_snd_of_isCompact {K : Set (L × ConeHeight)} (hK : IsCompact K) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ p ∈ K, ε ≤ p.2.val := by
  by_cases hKne : K.Nonempty
  · have hcont : Continuous (fun p : L × ConeHeight ↦ p.2.val) :=
      continuous_subtypeVal.comp continuous_snd
    obtain ⟨p₀, hp₀K, hp₀min⟩ := hK.exists_isMinOn hKne hcont.continuousOn
    exact ⟨p₀.2.val, p₀.2.property.1, fun p hp ↦ hp₀min hp⟩
  · rw [Set.not_nonempty_iff_eq_empty] at hKne
    exact ⟨1, zero_lt_one, fun p hp ↦ by rw [hKne] at hp; exact hp.elim⟩

/-- Vertical ray `t ↦ (x, t)` (with `0 ↦ ∞`) in `ReducedCone L`. -/
def ray (x : L) (t : unitInterval) : ReducedCone L :=
  if ht : 0 < t.val then
    (((x, ⟨t.val, ht, t.property.2⟩) : L × ConeHeight) : OnePoint (L × ConeHeight))
  else
    (∞ : OnePoint (L × ConeHeight))

omit [TopologicalSpace L] in
private theorem ray_of_pos (x : L) {t : unitInterval} (ht : 0 < t.val) :
    (ray x t : OnePoint (L × ConeHeight)) =
      (((x, ⟨t.val, ht, t.property.2⟩) : L × ConeHeight) : OnePoint (L × ConeHeight)) := by
  change (if h : 0 < t.val then
    (((x, ⟨t.val, h, t.property.2⟩) : L × ConeHeight) : OnePoint (L × ConeHeight))
    else (∞ : OnePoint (L × ConeHeight))) = _
  rw [dite_eq_left ht]

omit [TopologicalSpace L] in
private theorem ray_of_not_pos (x : L) {t : unitInterval} (ht : ¬0 < t.val) :
    (ray x t : OnePoint (L × ConeHeight)) = (∞ : OnePoint (L × ConeHeight)) := by
  change (if h : 0 < t.val then
    (((x, ⟨t.val, h, t.property.2⟩) : L × ConeHeight) : OnePoint (L × ConeHeight))
    else (∞ : OnePoint (L × ConeHeight))) = _
  rw [dite_eq_right ht]

theorem continuous_ray (x : L) : Continuous (ray x) := by
  rw [continuous_iff_continuousAt]
  intro t
  by_cases ht : 0 < t.val
  · have hU : {s : unitInterval | 0 < s.val} ∈ 𝓝 t :=
      (isOpen_lt continuous_const continuous_subtypeVal).mem_nhds ht
    have hcontOn : ContinuousOn (ray x : unitInterval → OnePoint (L × ConeHeight))
        {s : unitInterval | 0 < s.val} := by
      rw [continuousOn_iff_continuous_domRestrict]
      have hmap : Continuous (fun s : {s : unitInterval | 0 < s.val} ↦
          (((x, (⟨s.val.val, s.property, s.val.property.2⟩ : ConeHeight)) : L × ConeHeight) :
            OnePoint (L × ConeHeight))) :=
        OnePoint.continuous_coe.comp
          (continuous_const.prodMk
            ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _))
      have hEq : Set.domRestrict {s : unitInterval | 0 < s.val}
          (ray x : unitInterval → OnePoint (L × ConeHeight)) =
          fun s : {s : unitInterval | 0 < s.val} ↦
            (((x, (⟨s.val.val, s.property, s.val.property.2⟩ : ConeHeight)) : L × ConeHeight) :
              OnePoint (L × ConeHeight)) := by
        funext s
        exact ray_of_pos x s.property
      rw [hEq]
      exact hmap
    exact hcontOn.continuousAt hU
  · have ht0 : t.val = 0 := le_antisymm (not_lt.1 ht) t.property.1
    have hray0 : (ray x t : OnePoint (L × ConeHeight)) = (∞ : OnePoint (L × ConeHeight)) :=
      ray_of_not_pos x ht
    rw [continuousAt_def, hray0]
    intro U hU
    obtain ⟨K, ⟨_, hKk⟩, hKU⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.1 hU
    obtain ⟨ε, hε, hεK⟩ := exists_pos_le_snd_of_isCompact hKk
    have hnhd : {s : unitInterval | s.val < ε} ∈ 𝓝 t :=
      (isOpen_lt continuous_subtypeVal continuous_const).mem_nhds
        (show t.val < ε by rw [ht0]; exact hε)
    refine Filter.mem_of_superset hnhd fun s hs ↦ hKU ?_
    change s.val < ε at hs
    change (if ht : 0 < s.val then
      (((x, ⟨s.val, ht, s.property.2⟩) : L × ConeHeight) : OnePoint (L × ConeHeight))
      else (∞ : OnePoint (L × ConeHeight))) ∈ _
    split_ifs with hpos
    · refine Or.inl ⟨(x, ⟨s.val, hpos, s.property.2⟩), fun hmem ↦ ?_, rfl⟩
      exact hs.not_ge (hεK _ hmem)
    · exact Or.inr rfl

theorem preconnectedSpace : PreconnectedSpace (ReducedCone L) := by
  refine ⟨?_⟩
  let ℱ : Set (Set (ReducedCone L)) :=
    { {(∞ : OnePoint (L × ConeHeight))} } ∪ range (fun x : L ↦ range (ray x))
  have hcov : (Set.univ : Set (ReducedCone L)) = ⋃₀ ℱ := by
    ext z
    simp only [mem_univ, mem_sUnion, ℱ, mem_union, mem_singleton_iff, mem_range, true_iff]
    cases z with
    | none => exact ⟨{(∞ : OnePoint (L × ConeHeight))}, Or.inl rfl, rfl⟩
    | some p =>
      refine ⟨range (ray p.1), Or.inr ⟨p.1, rfl⟩,
        ⟨p.2.val, p.2.property.1.le, p.2.property.2⟩, ?_⟩
      simp [ray, p.2.property.1]
      rfl
  rw [hcov]
  refine isPreconnected_sUnion (∞ : OnePoint (L × ConeHeight)) ℱ ?_ ?_
  · rintro S (rfl | ⟨x, rfl⟩)
    · exact rfl
    · exact ⟨0, by simp [ray]; rfl⟩
  · rintro S (rfl | ⟨x, rfl⟩)
    · exact isPreconnected_singleton
    · have h1 := isPreconnected_univ.image (ray x) (continuous_ray x).continuousOn
      rwa [image_univ] at h1

theorem separableSpace [SeparableSpace L] : SeparableSpace (ReducedCone L) := by
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense (L × ConeHeight)
  let D' : Set (ReducedCone L) :=
    insert (∞ : OnePoint (L × ConeHeight)) (((↑) : L × ConeHeight → OnePoint _) '' D)
  refine ⟨⟨D', (hDcnt.image _).insert _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨z, hzU⟩
  cases z with
  | none => exact ⟨(∞ : OnePoint (L × ConeHeight)), hzU, mem_insert _ _⟩
  | some p =>
    have hpre : IsOpen (((↑) : L × ConeHeight → OnePoint _) ⁻¹' U) :=
      hUo.preimage OnePoint.continuous_coe
    obtain ⟨q, hqU, hqD⟩ := hDdense.inter_open_nonempty _ hpre ⟨p, hzU⟩
    exact ⟨(q : OnePoint (L × ConeHeight)), hqU, mem_insert_of_mem _ ⟨q, hqD, rfl⟩⟩

omit [TopologicalSpace L] in
theorem cardinalityAtMostContinuum (hL : #L ≤ 𝔠) : #(ReducedCone L) ≤ 𝔠 := by
  change #(Option (L × ConeHeight)) ≤ 𝔠
  have hCH : #ConeHeight ≤ (𝔠 : Cardinal.{0}) := by
    have hle : #ConeHeight ≤ #ℝ := Cardinal.mk_subtype_le _
    exact hle.trans (le_of_eq Cardinal.mk_real)
  have hCH' : Cardinal.lift.{u, 0} #ConeHeight ≤ (𝔠 : Cardinal.{u}) := by
    simpa only [Cardinal.lift_continuum] using Cardinal.lift_le.{u, 0}.2 hCH
  have hL' : Cardinal.lift.{0, u} #L ≤ (𝔠 : Cardinal.{u}) := by
    simpa only [Cardinal.lift_continuum] using Cardinal.lift_le.{0, u}.2 hL
  have hprod : #(L × ConeHeight) ≤ (𝔠 : Cardinal.{u}) := by
    rw [Cardinal.mk_prod]
    exact (mul_le_mul' hL' hCH').trans (Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le).le
  rw [Cardinal.mk_option]
  exact (add_le_add hprod (one_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)).trans
    (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le).le

theorem weightAtMostContinuum [LocallyCompactSpace L] [T2Space L]
    (hL : #L ≤ 𝔠) : WeightAtMostContinuum (ReducedCone L) := by
  have := compactSpace (L := L)
  have := t2Space (L := L)
  exact CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    (cardinalityAtMostContinuum hL)

/-- Canonical closed embedding `OnePoint L → ReducedCone L` sending `↑x ↦ ↑(x, 1)` and `∞ ↦ ∞`. -/
def topEmb : OnePoint L → ReducedCone L
  | none => (∞ : OnePoint (L × ConeHeight))
  | some x => (((x, (⟨1, zero_lt_one, le_rfl⟩ : ConeHeight)) : L × ConeHeight) :
      OnePoint (L × ConeHeight))

omit [TopologicalSpace L] in
theorem topEmb_injective : Injective (topEmb : OnePoint L → ReducedCone L) := by
  intro a b h
  cases a with
  | infty =>
    cases b with
    | infty => rfl
    | coe y => exact False.elim (OnePoint.infty_ne_coe _ h)
  | coe x =>
    cases b with
    | infty => exact False.elim (OnePoint.coe_ne_infty _ h)
    | coe y =>
      have h1 := OnePoint.coe_injective h
      exact congrArg some (congrArg Prod.fst h1)

theorem continuous_topEmb [T2Space L] : Continuous (topEmb : OnePoint L → ReducedCone L) := by
  rw [continuous_iff_continuousAt]
  intro z
  cases z with
  | coe x =>
    have hU : range ((↑) : L → OnePoint L) ∈ 𝓝 (x : OnePoint L) :=
      OnePoint.isOpenEmbedding_coe.isOpen_range.mem_nhds ⟨x, rfl⟩
    have hcontOn : ContinuousOn (topEmb : OnePoint L → ReducedCone L)
        (range ((↑) : L → OnePoint L)) := by
      have hcomp : Continuous (fun y : L ↦ topEmb (y : OnePoint L)) :=
        OnePoint.continuous_coe.comp (continuous_id.prodMk continuous_const)
      rw [continuousOn_iff_continuous_domRestrict]
      let g : range ((↑) : L → OnePoint L) → L := fun w ↦ Classical.choose w.property
      have hg_spec : ∀ w : range ((↑) : L → OnePoint L), (g w : OnePoint L) = w.val :=
        fun w ↦ Classical.choose_spec w.property
      have hg_cont : Continuous g := by
        rw [OnePoint.isOpenEmbedding_coe.isEmbedding.continuous_iff]
        have hEq : (((↑) : L → OnePoint L) ∘ g) = Subtype.val := funext hg_spec
        rw [hEq]
        exact continuous_subtypeVal
      have hEq : Set.domRestrict (range ((↑) : L → OnePoint L))
          (topEmb : OnePoint L → ReducedCone L) =
          (fun y : L ↦ topEmb (y : OnePoint L)) ∘ g := by
        funext w
        dsimp only [Set.domRestrict_apply, Function.comp_apply]
        rw [hg_spec w]
      rw [hEq]
      exact hcomp.comp hg_cont
    exact hcontOn.continuousAt hU
  | infty =>
    rw [continuousAt_def]
    intro U hU
    obtain ⟨K, ⟨_, hKk⟩, hKU⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.1 hU
    let K₁ : Set L := Prod.fst '' K
    have hK₁k : IsCompact K₁ := hKk.image continuous_fst
    have hnhd : (((↑) : L → OnePoint L) '' K₁ᶜ ∪ {∞} : Set (OnePoint L)) ∈ 𝓝 ∞ :=
      OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hK₁k.isClosed, hK₁k⟩
    refine Filter.mem_of_superset hnhd fun w hw ↦ hKU ?_
    rcases hw with ⟨x, hxK₁, rfl⟩ | rfl
    · refine Or.inl ⟨(x, ⟨1, zero_lt_one, le_rfl⟩), fun hmem ↦ hxK₁ ⟨_, hmem, rfl⟩, rfl⟩
    · exact Or.inr rfl

theorem isClosedEmbedding_topEmb [LocallyCompactSpace L] [T2Space L] :
    IsClosedEmbedding (topEmb : OnePoint L → ReducedCone L) := by
  have := t2Space (L := L)
  exact continuous_topEmb.isClosedEmbedding topEmb_injective

/-- If `L` is locally compact, Hausdorff, first countable, and `OnePoint L` is radial, then
`ReducedCone L` is radial (ZFC). -/
theorem radialSpace [T2Space L] [FirstCountableTopology L]
    [hR : RadialSpace (OnePoint L)] : RadialSpace (ReducedCone L) := by
  classical
  refine RadialSpace.of_net.{u, u} fun A z hz ↦ ?_
  cases z with
  | some p =>
    have hcg : (𝓝 (p : OnePoint (L × ConeHeight))).IsCountablyGenerated := by
      have : Filter.map ((↑) : L × ConeHeight → OnePoint (L × ConeHeight)) (𝓝 p) =
          𝓝 (p : OnePoint (L × ConeHeight)) :=
        OnePoint.isOpenEmbedding_coe.map_nhds_eq p
      rw [← this]; infer_instance
    obtain ⟨U, hU⟩ := Filter.exists_antitone_basis (𝓝 (p : OnePoint (L × ConeHeight)))
    have hpick : ∀ n : ℕ, ∃ a ∈ A, a ∈ U n := fun n ↦ by
      obtain ⟨a, haU, haA⟩ := mem_closure_iff_nhds.1 hz (U n) (hU.mem n)
      exact ⟨a, haA, haU⟩
    choose a haA haU using hpick
    exact ⟨ULift.{u} ℕ, inferInstance, inferInstance, inferInstance, fun n ↦ a n.down,
      fun n ↦ haA n.down,
      hU.tendsto_right_iff.2 fun n _ ↦
        (eventually_ge_atTop (ULift.up n)).mono fun m hm ↦ hU.antitone hm (haU m.down)⟩
  | none =>
    by_cases hinf : (∞ : OnePoint (L × ConeHeight)) ∈ A
    · exact ⟨ULift.{u} ℕ, inferInstance, inferInstance, inferInstance,
        fun _ ↦ (∞ : OnePoint (L × ConeHeight)), fun _ ↦ hinf, tendsto_const_nhds⟩
    by_cases hsmall : ∀ n : ℕ, ∃ p : L × ConeHeight,
        (p : OnePoint (L × ConeHeight)) ∈ A ∧ p.2.val < 1 / ((n : ℝ) + 1)
    · choose p hpA hpSmall using hsmall
      refine ⟨ULift.{u} ℕ, inferInstance, inferInstance, inferInstance,
        fun n ↦ (p n.down : OnePoint (L × ConeHeight)), fun n ↦ hpA n.down, ?_⟩
      refine OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_
      obtain ⟨ε, hε, hεK⟩ := exists_pos_le_snd_of_isCompact hK.2
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      filter_upwards [eventually_ge_atTop (ULift.up N)] with n hn
      refine Or.inl ⟨p n.down, fun hmem ↦ ?_, rfl⟩
      have h1 : 1 / ((n.down : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
        one_div_le_one_div_of_le (by positivity)
          (by exact_mod_cast Nat.add_le_add_right (show N ≤ n.down from hn) 1)
      have h2 : (p n.down).2.val < ε := (hpSmall n.down).trans (h1.trans_lt hN)
      exact h2.not_ge (hεK _ hmem)
    · push Not at hsmall
      obtain ⟨N₀, hN₀⟩ := hsmall
      let ε : ℝ := 1 / ((N₀ : ℝ) + 1)
      have hε : 0 < ε := by positivity
      let B : Set (OnePoint L) :=
        {w : OnePoint L | ∃ (x : L) (t : ConeHeight),
          w = (x : OnePoint L) ∧ (((x, t) : L × ConeHeight) : OnePoint (L × ConeHeight)) ∈ A}
      have hinf_cl : (∞ : OnePoint L) ∈ closure B := by
        rw [mem_closure_iff_nhds]
        intro U hU
        obtain ⟨K₁, ⟨_, hK₁k⟩, hK₁U⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.1 hU
        let J : Set ConeHeight := {t : ConeHeight | ε ≤ t.val}
        have hJk : IsCompact J := by
          have hsub : J = (fun r : Icc ε 1 ↦
              (⟨r.val, hε.trans_le r.property.1, r.property.2⟩ : ConeHeight)) '' Set.univ := by
            ext t
            simp only [J, mem_ofPred_eq, image_univ, mem_range]
            exact ⟨fun h ↦ ⟨⟨t.val, h, t.property.2⟩, rfl⟩,
              fun ⟨r, hr⟩ ↦ by rw [← hr]; exact r.property.1⟩
          rw [hsub]
          exact isCompact_univ.image (continuous_subtypeVal.subtype_mk _)
        let K : Set (L × ConeHeight) := K₁ ×ˢ J
        have hKk : IsCompact K := hK₁k.prod hJk
        have hnhd : (((↑) : L × ConeHeight → OnePoint _) '' Kᶜ ∪ {∞} :
            Set (OnePoint (L × ConeHeight))) ∈ 𝓝 ∞ :=
          OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKk.isClosed, hKk⟩
        obtain ⟨a, haNhd, haA⟩ := mem_closure_iff_nhds.1 hz _ hnhd
        rcases haNhd with ⟨⟨x, t⟩, hxtK, rfl⟩ | rfl
        · have htε : ε ≤ t.val := hN₀ (x, t) haA
          have hxK₁ : x ∉ K₁ := fun hx ↦ hxtK ⟨hx, htε⟩
          exact ⟨(x : OnePoint L), hK₁U (Or.inl ⟨x, hxK₁, rfl⟩), x, t, rfl, haA⟩
        · exact False.elim (hinf haA)
      obtain ⟨S, hSne, hSlo, hSwf, hSB, hStend⟩ := hR.out B (∞ : OnePoint L) hinf_cl
      let _ : LinearOrder S := hSlo
      have : WellFoundedLT S := hSwf
      have : Nonempty S := hSne
      have hpick : ∀ s : S, ∃ (x : L) (t : ConeHeight),
          s.val = (x : OnePoint L) ∧
            (((x, t) : L × ConeHeight) : OnePoint (L × ConeHeight)) ∈ A :=
        fun s ↦ hSB s.property
      choose x t hxEq hxtA using hpick
      refine ⟨S, inferInstance, inferInstance, inferInstance,
        fun s ↦ (((x s, t s) : L × ConeHeight) : OnePoint (L × ConeHeight)), hxtA, ?_⟩
      refine OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_
      let K₁ : Set L := Prod.fst '' K
      have hK₁k : IsCompact K₁ := hK.2.image continuous_fst
      have hnhd : (((↑) : L → OnePoint L) '' K₁ᶜ ∪ {∞} : Set (OnePoint L)) ∈ 𝓝 ∞ :=
        OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hK₁k.isClosed, hK₁k⟩
      filter_upwards [hStend hnhd] with s hs
      refine Or.inl ⟨(x s, t s), fun hmem ↦ ?_, rfl⟩
      rcases hs with ⟨y, hyK₁, hyEq⟩ | hEq
      · have hyx : y = x s := OnePoint.coe_injective (hyEq.trans (hxEq s))
        exact hyK₁ (hyx ▸ ⟨(x s, t s), hmem, rfl⟩)
      · exact OnePoint.coe_ne_infty (x s) ((hxEq s).symm.trans hEq)

end ReducedCone

namespace NyikosBellaChRadialConnected

/-- The connected Nyikos–Bella `CH` radial separable non-countably-tight compactum, built as the
reduced cone `OnePoint (L × (0, 1])` over the locally compact carrier `L` of
`NyikosBellaChRadial.Space hCH`. -/
def Space (hCH : Cardinal.continuum.{0} = aleph 1) : Type :=
  ReducedCone (NyikosBellaChRadial.LocalSpace (NyikosBellaChRadial.data hCH))

instance instTopologicalSpace (hCH : Cardinal.continuum.{0} = aleph 1) :
    TopologicalSpace (Space hCH) :=
  inferInstanceAs (TopologicalSpace
    (ReducedCone (NyikosBellaChRadial.LocalSpace (NyikosBellaChRadial.data hCH))))

theorem compactSpace (hCH : Cardinal.continuum.{0} = aleph 1) : CompactSpace (Space hCH) :=
  ReducedCone.compactSpace

instance instCompactSpace (hCH : Cardinal.continuum.{0} = aleph 1) : CompactSpace (Space hCH) :=
  compactSpace hCH

theorem t2Space (hCH : Cardinal.continuum.{0} = aleph 1) : T2Space (Space hCH) :=
  ReducedCone.t2Space

instance instT2Space (hCH : Cardinal.continuum.{0} = aleph 1) : T2Space (Space hCH) :=
  t2Space hCH

theorem nonempty (hCH : Cardinal.continuum.{0} = aleph 1) : Nonempty (Space hCH) :=
  ReducedCone.nonempty

theorem nontrivial (hCH : Cardinal.continuum.{0} = aleph 1) : Nontrivial (Space hCH) := by
  have : Nonempty (NyikosBellaChRadial.LocalSpace (NyikosBellaChRadial.data hCH)) :=
    ⟨NyikosBellaChRadial.LocalSpace.nat 0⟩
  exact ReducedCone.nontrivial

theorem preconnectedSpace (hCH : Cardinal.continuum.{0} = aleph 1) :
    PreconnectedSpace (Space hCH) :=
  ReducedCone.preconnectedSpace

theorem separableSpace (hCH : Cardinal.continuum.{0} = aleph 1) :
    SeparableSpace (Space hCH) := by
  have : SeparableSpace (NyikosBellaChRadial.LocalSpace (NyikosBellaChRadial.data hCH)) :=
    ⟨⟨range NyikosBellaChRadial.LocalSpace.nat, countable_range _,
      NyikosBellaChRadial.LocalSpace.dense_range_nat _⟩⟩
  exact ReducedCone.separableSpace

private theorem cardinality_localSpace (hCH : Cardinal.continuum.{0} = aleph 1) :
    #(NyikosBellaChRadial.LocalSpace (NyikosBellaChRadial.data hCH)) ≤ 𝔠 := by
  change #(ℕ ⊕ OmegaOne) ≤ 𝔠
  have hΩ : #OmegaOne = aleph 1 := TodorcevicStrongSSpace.cardinality
  rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_denumerable, hΩ]
  exact (add_le_add Cardinal.aleph0_lt_continuum.le (hCH ▸ le_rfl)).trans
    (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le).le

theorem cardinalityAtMostContinuum (hCH : Cardinal.continuum.{0} = aleph 1) :
    #(Space hCH) ≤ 𝔠 :=
  ReducedCone.cardinalityAtMostContinuum (cardinality_localSpace hCH)

theorem weightAtMostContinuum (hCH : Cardinal.continuum.{0} = aleph 1) :
    WeightAtMostContinuum (Space hCH) :=
  ReducedCone.weightAtMostContinuum (cardinality_localSpace hCH)

theorem radialSpace (hCH : Cardinal.continuum.{0} = aleph 1) : RadialSpace (Space hCH) := by
  have : RadialSpace (OnePoint (NyikosBellaChRadial.LocalSpace (NyikosBellaChRadial.data hCH))) :=
    NyikosBellaChRadial.radialSpace hCH
  exact ReducedCone.radialSpace

theorem not_countablyTightSpace (hCH : Cardinal.continuum.{0} = aleph 1) :
    ¬CountablyTightSpace (Space hCH) := by
  intro hct
  let f : NyikosBellaChRadial.Space hCH → Space hCH := ReducedCone.topEmb
  have hemb : IsClosedEmbedding f := ReducedCone.isClosedEmbedding_topEmb
  have hct' : CountablyTightSpace (NyikosBellaChRadial.Space hCH) := ⟨fun S a ha ↦ by
    have ha' : f a ∈ closure (f '' S) := by
      rw [hemb.isEmbedding.isInducing.closure_eq_preimage_closure_image] at ha
      exact ha
    obtain ⟨C, hCsub, hCc, haC⟩ := hct.out (f '' S) (f a) ha'
    refine ⟨f ⁻¹' C, fun x hx ↦ ?_,
      hCc.preimage hemb.isEmbedding.injective, ?_⟩
    · obtain ⟨y, hyS, hyx⟩ := hCsub hx
      exact hemb.isEmbedding.injective hyx ▸ hyS
    · rw [hemb.isEmbedding.isInducing.closure_eq_preimage_closure_image]
      have hEq : f '' (f ⁻¹' C) = C := by
        ext b
        exact ⟨fun ⟨x, hx, hxb⟩ ↦ hxb ▸ hx,
          fun hb ↦ let ⟨x, _, hxb⟩ := hCsub hb; ⟨x, by simpa [mem_preimage, hxb] using hb, hxb⟩⟩
      change f a ∈ closure (f '' (f ⁻¹' C))
      rwa [hEq]⟩
  exact NyikosBellaChRadial.not_countablyTightSpace hCH hct'

theorem not_completelyNormalSpace (hCH : Cardinal.continuum.{0} = aleph 1) :
    ¬CompletelyNormalSpace (Space hCH) := by
  intro hcn
  have : CompletelyNormalSpace
      (ReducedCone (NyikosBellaChRadial.LocalSpace (NyikosBellaChRadial.data hCH))) := hcn
  have hemb : IsClosedEmbedding (ReducedCone.topEmb :
      NyikosBellaChRadial.Space hCH →
        ReducedCone (NyikosBellaChRadial.LocalSpace (NyikosBellaChRadial.data hCH))) :=
    ReducedCone.isClosedEmbedding_topEmb
  exact NyikosBellaChRadial.not_completelyNormalSpace hCH
    hemb.isEmbedding.isInducing.completelyNormalSpace

end NyikosBellaChRadialConnected

/-! ## Part 5: `PointedCone` transfers and Fedorchuk cone duplicate variants under `◇` -/

namespace PointedCone

variable {X : Type u} {Y : Type v} {y₀ : Y} [TopologicalSpace X] [TopologicalSpace Y]

/-- If `X` and `Y` are compact Hausdorff and countably tight (with `X` nonempty), then
`PointedCone X Y y₀` is countably tight (via Malykhin's theorem and closed-map transfer). -/
theorem countablyTightSpace [CompactSpace X] [T2Space X] [CompactSpace Y] [T2Space Y]
    [Nonempty X] [CountablyTightSpace X] [CountablyTightSpace Y] :
    CountablyTightSpace (PointedCone X Y y₀) := by
  have : CountablyTightSpace (X × Y) := CompactHausdorff.product_countablyTight_of_compact_t2
  have : T2Space (PointedCone X Y y₀) := PointedCone.t2Space
  exact CompactHausdorff.countablyTightSpace_of_continuous_surjective_compact_t2
    PointedCone.continuous_quot PointedCone.quot_surjective

/-- If `X` fails the countable chain condition and `Y` has a point `y₁ ≠ y₀`, then
`PointedCone X Y y₀` fails the countable chain condition. -/
theorem not_ccc_left
    (hX : ¬∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
    (y₁ : Y) (hy₁ : y₁ ≠ y₀) :
    ¬∀ S : Set (Set (PointedCone X Y y₀)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  apply hX
  intro S hSo hSdisj
  let lift : Set X → Set (PointedCone X Y y₀) :=
    fun U ↦ PointedCone.of '' (U ×ˢ (Set.univ : Set {y : Y // y ≠ y₀}))
  have hlift_inj : InjOn lift S := by
    intro U₁ hU₁ U₂ hU₂ hEq
    ext x
    constructor
    · intro hx
      have hmem : PointedCone.of (x, ⟨y₁, hy₁⟩) ∈ lift U₁ :=
        ⟨(x, ⟨y₁, hy₁⟩), ⟨hx, trivial⟩, rfl⟩
      rw [hEq] at hmem
      obtain ⟨p, ⟨hp1, _⟩, hpEq⟩ := hmem
      have hEq1 : p.1 = x := congrArg Prod.fst (PointedCone.of_injective hpEq)
      exact hEq1 ▸ hp1
    · intro hx
      have hmem : PointedCone.of (x, ⟨y₁, hy₁⟩) ∈ lift U₂ :=
        ⟨(x, ⟨y₁, hy₁⟩), ⟨hx, trivial⟩, rfl⟩
      rw [← hEq] at hmem
      obtain ⟨p, ⟨hp1, _⟩, hpEq⟩ := hmem
      have hEq1 : p.1 = x := congrArg Prod.fst (PointedCone.of_injective hpEq)
      exact hEq1 ▸ hp1
  have hTcnt : (lift '' S).Countable := by
    refine hccc (lift '' S) ?_ ?_
    · rintro _ ⟨U, hUS, rfl⟩
      obtain ⟨hUo, x, hxU⟩ := hSo U hUS
      exact ⟨PointedCone.isOpen_image_of (hUo.prod isOpen_univ),
        ⟨PointedCone.of (x, ⟨y₁, hy₁⟩), ⟨(x, ⟨y₁, hy₁⟩), ⟨hxU, trivial⟩, rfl⟩⟩⟩
    · rintro _ ⟨U₁, hU₁, rfl⟩ _ ⟨U₂, hU₂, rfl⟩ hne
      have hUne : U₁ ≠ U₂ := fun h ↦ hne (congrArg lift h)
      have hdisj : Disjoint U₁ U₂ := hSdisj hU₁ hU₂ hUne
      change Disjoint (lift U₁) (lift U₂)
      rw [disjoint_left]
      rintro _ ⟨p₁, ⟨hp₁, _⟩, rfl⟩ ⟨p₂, ⟨hp₂, _⟩, hpEq⟩
      have hEq : p₂ = p₁ := PointedCone.of_injective hpEq
      exact disjoint_left.1 hdisj hp₁ (hEq ▸ hp₂)
  have : Countable (lift '' S) := hTcnt.to_subtype
  have hinj : Injective (fun u : S ↦ (⟨lift u.val, ⟨u.val, u.property, rfl⟩⟩ : lift '' S)) :=
    fun u₁ u₂ h ↦ Subtype.ext (hlift_inj u₁.property u₂.property (congrArg Subtype.val h))
  exact Set.countable_coe_iff.1 hinj.countable

/-- If `X` is not perfectly normal and `Y` is compact, Hausdorff, connected, and nontrivial, then
`PointedCone X Y y₀` is not completely normal (by Katětov's theorem on `X × K` for an infinite
compact neighbourhood `K ⊆ Y \ {y₀}`). -/
theorem not_completelyNormal_left
    (hX : ¬PerfectlyNormalSpace X)
    [CompactSpace Y] [T2Space Y] [PreconnectedSpace Y] [Nontrivial Y] :
    ¬CompletelyNormalSpace (PointedCone X Y y₀) := by
  intro hcn
  obtain ⟨y₁, hy₁⟩ := exists_ne y₀
  obtain ⟨K, hKnhd, hKc, hKsub⟩ :=
    exists_mem_nhds_isClosed_subset (isClosed_singleton.isOpen_compl.mem_nhds hy₁)
  have hKinf : ¬Finite K := by
    intro hKfin
    let U : Set Y := interior K
    have hy₁U : y₁ ∈ U := mem_interior_iff_mem_nhds.2 hKnhd
    have hUfin : U.Finite := (Set.finite_coe_iff.1 hKfin).subset interior_subset
    have hUclop : IsClopen U := ⟨hUfin.isClosed, isOpen_interior⟩
    rcases isClopen_iff.1 hUclop with hUemp | hUuniv
    · exact (Set.ne_empty_iff_nonempty.2 ⟨y₁, hy₁U⟩) hUemp
    · have hy₀U : y₀ ∈ U := by rw [hUuniv]; exact mem_univ y₀
      exact hKsub (interior_subset hy₀U) rfl
  have : CompactSpace K := isCompact_iff_compactSpace.1 hKc.isCompact
  let emb : X × K → PointedCone X Y y₀ :=
    fun p ↦ PointedCone.of (p.1, ⟨p.2.val, fun h ↦ hKsub p.2.property h⟩)
  have hemb : IsEmbedding emb := by
    have hemb1 : IsEmbedding (fun k : K ↦
        (⟨k.val, fun h ↦ hKsub k.property h⟩ : {y : Y // y ≠ y₀})) :=
      IsEmbedding.of_comp (Continuous.subtype_mk continuous_subtypeVal _) continuous_subtypeVal
        IsEmbedding.subtypeVal
    exact PointedCone.isOpenEmbedding_of.isEmbedding.comp (IsEmbedding.id.prodMap hemb1)
  have : CompletelyNormalSpace (X × K) := hemb.isInducing.completelyNormalSpace
  exact hX (CompactHausdorff.product_completelyNormal_compact_t1_infinite_perfectlyNormal hKinf)

/-- If `#X > 𝔠` and `y₁ ≠ y₀`, then `#(PointedCone X Y y₀) > 𝔠`. -/
theorem not_cardinalityAtMostContinuum_left
    (hX : ¬(#X ≤ (𝔠 : Cardinal.{u}))) (y₁ : Y) (hy₁ : y₁ ≠ y₀) :
    ¬(#(PointedCone X Y y₀) ≤ (𝔠 : Cardinal.{max u v})) := by
  intro hle
  apply hX
  have hinj := (PointedCone.isEmbedding_slice (X := X) (Y := Y) (y₀ := y₀) y₁ hy₁).injective
  have h1 : Cardinal.lift.{max u v, u} #X ≤ Cardinal.lift.{u, max u v} #(PointedCone X Y y₀) :=
    Cardinal.lift_mk_le'.2 ⟨⟨_, hinj⟩⟩
  have h2 : Cardinal.lift.{u, max u v} #(PointedCone X Y y₀) ≤ (𝔠 : Cardinal.{max u v}) := by
    simpa only [Cardinal.lift_continuum] using Cardinal.lift_le.{u, max u v}.2 hle
  have h3 := h1.trans h2
  rw [← Cardinal.lift_continuum.{max u v, u}] at h3
  exact Cardinal.lift_le.{max u v, u}.1 h3

end PointedCone

section FedorchukConeDuplicates

open OrdinalCombinatorics

private theorem exists_ne_fedBasePt' (h : Diamond) :
    ∃ y₁ : ConnectedFedorchuk.Space h, y₁ ≠ fedBasePt h := by
  have := ConnectedFedorchuk.instNontrivial h
  exact exists_ne (fedBasePt h)

/-! ### Fedorchuk cone over `FedorchukDuplicate.Space h` under `◇` -/

namespace FedorchukConeDuplicate

/-- Underlying type of the Fedorchuk cone over `FedorchukDuplicate.Space h`. -/
def Space (h : Diamond) : Type :=
  PointedCone (FedorchukDuplicate.Space h) (ConnectedFedorchuk.Space h) (fedBasePt h)

instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (PointedCone _ _ _))

theorem compactSpace {h : Diamond} : CompactSpace (Space h) :=
  have := FedorchukDuplicate.instCompactSpace h
  have := FedorchukDuplicate.instNonempty h
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.compactSpace

instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

theorem t2Space {h : Diamond} : T2Space (Space h) :=
  have := FedorchukDuplicate.instT2Space h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.t2Space

instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

theorem nonempty {h : Diamond} : Nonempty (Space h) := PointedCone.nonempty

theorem nontrivial {h : Diamond} : Nontrivial (Space h) :=
  have := FedorchukDuplicate.instNonempty h
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt' h
  PointedCone.nontrivial y₁ hy₁

theorem preconnectedSpace {h : Diamond} : PreconnectedSpace (Space h) :=
  have := ConnectedFedorchuk.instPreconnectedSpace h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.preconnectedSpace

theorem not_weightAtMostContinuum {h : Diamond} : ¬WeightAtMostContinuum (Space h) :=
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt' h
  PointedCone.not_weightAtMostContinuum (FedorchukDuplicate.not_weightAtMostContinuum (h := h))
    y₁ hy₁

theorem not_ccc {h : Diamond} :
    ¬∀ S : Set (Set (Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt' h
  PointedCone.not_ccc_left (FedorchukDuplicate.not_ccc (h := h)) y₁ hy₁

theorem countablyTightSpace {h : Diamond} : CountablyTightSpace (Space h) :=
  have := FedorchukDuplicate.instCompactSpace h
  have := FedorchukDuplicate.instT2Space h
  have := FedorchukDuplicate.instNonempty h
  have := FedorchukDuplicate.instCountablyTightSpace h
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  have := ConnectedFedorchuk.countablyTightSpace (h := h)
  PointedCone.countablyTightSpace

theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬HasNontrivialConvergentSequence (Space h) :=
  have := FedorchukDuplicate.instT2Space h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.not_hasNontrivialConvergentSequence
    (FedorchukDuplicate.not_hasNontrivialConvergentSequence (h := h))
    (ConnectedFedorchuk.not_hasNontrivialConvergentSequence (h := h))

theorem not_completelyNormalSpace {h : Diamond} : ¬CompletelyNormalSpace (Space h) := by
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  have := ConnectedFedorchuk.instPreconnectedSpace h
  have := ConnectedFedorchuk.instNontrivial h
  have hnpn : ¬PerfectlyNormalSpace (FedorchukDuplicate.Space h) := fun hpn ↦ by
    have := FedorchukDuplicate.instCompactSpace h
    have := hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
      (X := FedorchukDuplicate.Space h)
    exact FedorchukDuplicate.not_ccc (h := h) countableChainCondition_of_hereditarilyLindelofSpace
  exact PointedCone.not_completelyNormal_left hnpn

end FedorchukConeDuplicate

/-! ### Fedorchuk cone over `FedorchukPartialDuplicate.Space h` under `◇` -/

namespace FedorchukConePartialDuplicate

/-- Underlying type of the Fedorchuk cone over `FedorchukPartialDuplicate.Space h`. -/
def Space (h : Diamond) : Type :=
  PointedCone (FedorchukPartialDuplicate.Space h) (ConnectedFedorchuk.Space h) (fedBasePt h)

instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (PointedCone _ _ _))

theorem compactSpace {h : Diamond} : CompactSpace (Space h) :=
  have := FedorchukPartialDuplicate.instCompactSpace h
  have := FedorchukPartialDuplicate.instNonempty h
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.compactSpace

instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

theorem t2Space {h : Diamond} : T2Space (Space h) :=
  have := FedorchukPartialDuplicate.instT2Space h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.t2Space

instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

theorem nonempty {h : Diamond} : Nonempty (Space h) := PointedCone.nonempty

theorem nontrivial {h : Diamond} : Nontrivial (Space h) :=
  have := FedorchukPartialDuplicate.instNonempty h
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt' h
  PointedCone.nontrivial y₁ hy₁

theorem preconnectedSpace {h : Diamond} : PreconnectedSpace (Space h) :=
  have := ConnectedFedorchuk.instPreconnectedSpace h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.preconnectedSpace

theorem weightAtMostContinuum {h : Diamond} : WeightAtMostContinuum (Space h) :=
  have := FedorchukPartialDuplicate.weightAtMostContinuum (h := h)
  have := ConnectedFedorchuk.weightAtMostContinuum (h := h)
  PointedCone.weightAtMostContinuum

theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬#(Space h) ≤ 𝔠 :=
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt' h
  PointedCone.not_cardinalityAtMostContinuum_left
    (FedorchukPartialDuplicate.not_cardinalityAtMostContinuum (h := h)) y₁ hy₁

theorem not_ccc {h : Diamond} :
    ¬∀ S : Set (Set (Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt' h
  PointedCone.not_ccc_left (FedorchukPartialDuplicate.not_ccc (h := h)) y₁ hy₁

theorem countablyTightSpace {h : Diamond} : CountablyTightSpace (Space h) :=
  have := FedorchukPartialDuplicate.instCompactSpace h
  have := FedorchukPartialDuplicate.instT2Space h
  have := FedorchukPartialDuplicate.instNonempty h
  have := FedorchukPartialDuplicate.instCountablyTightSpace h
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  have := ConnectedFedorchuk.countablyTightSpace (h := h)
  PointedCone.countablyTightSpace

theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬HasNontrivialConvergentSequence (Space h) :=
  have := FedorchukPartialDuplicate.instT2Space h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.not_hasNontrivialConvergentSequence
    (FedorchukPartialDuplicate.not_hasNontrivialConvergentSequence (h := h))
    (ConnectedFedorchuk.not_hasNontrivialConvergentSequence (h := h))

theorem not_completelyNormalSpace {h : Diamond} : ¬CompletelyNormalSpace (Space h) := by
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  have := ConnectedFedorchuk.instPreconnectedSpace h
  have := ConnectedFedorchuk.instNontrivial h
  have hnpn : ¬PerfectlyNormalSpace (FedorchukPartialDuplicate.Space h) := fun hpn ↦ by
    have := FedorchukPartialDuplicate.instCompactSpace h
    have := hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
      (X := FedorchukPartialDuplicate.Space h)
    exact FedorchukPartialDuplicate.not_ccc (h := h)
      countableChainCondition_of_hereditarilyLindelofSpace
  exact PointedCone.not_completelyNormal_left hnpn

end FedorchukConePartialDuplicate

end FedorchukConeDuplicates

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.FedorchukSpine
section _Consolidated_003

/-!
# Countable tightness for the compactified collapsed spine

If the base embeds in a compact Hausdorff space of countable tightness, and the compact
factor has countable tightness too, the compactified quotient has countable tightness.
Apply this to a point deletion from Fedorchuk's compactum and the compactum itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

namespace CollapsedSpine

private theorem countablyTight_of_countably_closed {X : Type*} [TopologicalSpace X]
    (h : ∀ A : Set X, (∀ B ⊆ A, B.Countable → closure B ⊆ A) → IsClosed A) :
    CountablyTightSpace X where
  out A x hx := by
    let S : Set X := {y | ∃ B ⊆ A, B.Countable ∧ y ∈ closure B}
    have hs : A ⊆ S := fun a ha ↦
      ⟨{a}, singleton_subset_iff.mpr ha, countable_singleton a, subset_closure rfl⟩
    refine closure_minimal hs (h _ ?_) hx
    intro B hB hc
    have : Countable B := hc.to_subtype
    choose D hd hcnt hm using fun b : B ↦ hB b.property
    have hsub : B ⊆ closure (⋃ b, D b) :=
      fun b hb ↦ closure_mono (subset_iUnion D ⟨b, hb⟩) (hm ⟨b, hb⟩)
    exact fun y hy ↦ ⟨_, iUnion_subset hd, countable_iUnion hcnt,
      closure_minimal hsub isClosed_closure hy⟩

variable {X Z F : Type*} [TopologicalSpace X] [TopologicalSpace Z] [TopologicalSpace F]
  [CountablyTightSpace F]

private theorem tight_of_embedding {e : Z → F} (he : IsEmbedding e) :
    CountablyTightSpace Z where
  out S x hx := by
    rw [he.closure_eq_preimage_closure_image] at hx
    obtain ⟨D, hd, hc, hm⟩ := CountablyTightSpace.out _ _ hx
    refine ⟨e ⁻¹' D, (preimage_mono hd).trans (preimage_image_eq _ he.injective).le,
      hc.preimage he.injective, ?_⟩
    rw [he.closure_eq_preimage_closure_image,
      image_preimage_eq_of_subset (hd.trans (image_subset_range _ _))]
    exact hm

/-- On a set admitting continuous coordinates in a compact Hausdorff space of countable
tightness, compactness follows from relative compactness of countable subsets. -/
private theorem compact_of_countable_parts [CompactSpace F] [T2Space F]
    {e : Z → F} (he : IsEmbedding e) {S : Set X} {f : X → Z} {g : Z → X}
    (hf : ContinuousOn f S) (hg : Continuous g) (hgf : Function.LeftInverse g f)
    (h : ∀ B ⊆ S, B.Countable → ∃ T ⊆ S, IsCompact T ∧ B ⊆ T) : IsCompact S := by
  have hi := he.injective.comp hgf.injective
  have hc : IsClosed ((e ∘ f) '' S) := by
    refine isClosed_of_closure_subset fun z hz ↦ ?_
    obtain ⟨D, hd, hcnt, hm⟩ := CountablyTightSpace.out _ _ hz
    obtain ⟨T, hT, ht, hs⟩ := h _ ((preimage_mono hd).trans (preimage_image_eq _ hi).le)
      (hcnt.preimage hi)
    have hct := ht.image_of_continuousOn (he.continuous.comp_continuousOn (hf.mono hT))
    have hD : D ⊆ (e ∘ f) '' T := by
      calc
        D = (e ∘ f) '' ((e ∘ f) ⁻¹' D) :=
          (image_preimage_eq_of_subset (hd.trans (image_subset_range _ _))).symm
        _ ⊆ _ := image_mono hs
    exact image_mono hT (closure_minimal hD hct.isClosed hm)
  rw [image_comp] at hc
  have ht := (he.isCompact_iff.mpr hc.isCompact).image hg
  simpa only [← image_comp, hgf.id, image_id] using ht

variable {Y K : Type*} [TopologicalSpace Y] [TopologicalSpace K] (y₀ : Y) (p : K)

/-- The usual product coordinates are continuous off the collapsed fibre. -/
private theorem continuousOn_coords [T1Space K] :
    ContinuousOn (fun z : Space y₀ p ↦ (z.base, z.height)) {z | z.height ≠ p} := by
  apply (continuousOn_open_iff
    (isClosed_singleton.isOpen_compl.preimage (continuous_height y₀ p))).mpr
  intro V hV
  apply isOpen_coinduced.mpr
  have he : collapse y₀ p ⁻¹'
      (Space.height ⁻¹' ({p}ᶜ : Set K) ∩ (fun z ↦ (z.base, z.height)) ⁻¹' V) =
      Prod.snd ⁻¹' ({p}ᶜ : Set K) ∩ V := by
    ext z
    by_cases hz : z.2 = p <;> simp [collapse, hz]
  rw [he]
  exact (isClosed_singleton.isOpen_compl.preimage continuous_snd).inter hV

variable [CompactSpace F] [T2Space F] [CompactSpace K] [T2Space K] [CountablyTightSpace K]

/-- Countable tightness passes to the one-point compactification of the quotient when
the base embeds in a compact Hausdorff space of countable tightness. -/
theorem countablyTightSpace_onePoint {e : Y → F} (he : IsEmbedding e) :
    CountablyTightSpace (OnePoint (Space y₀ p)) := by
  have : CountablyTightSpace (F × K) := CompactHausdorff.product_countablyTight_of_compact_t2
  have hi := he.prodMap (IsEmbedding.id (X := K))
  have : CountablyTightSpace (Y × K) := tight_of_embedding hi
  apply countablyTight_of_countably_closed
  intro A hA
  let j : Space y₀ p → OnePoint (Space y₀ p) := (↑)
  let S := j ⁻¹' A
  have hS : IsClosed S := by
    apply isClosed_coinduced.mpr
    apply isClosed_of_closure_subset
    intro z hz
    obtain ⟨D, hd, hc, hm⟩ := CountablyTightSpace.out _ _ hz
    have ht : Continuous (j ∘ collapse y₀ p) := continuous_coe.comp (continuous_collapse _ _)
    exact hA _ (image_subset_iff.mpr hd) (hc.image (j ∘ collapse y₀ p))
      (image_closure_subset_closure_image ht (mem_image_of_mem _ hm))
  by_cases ha : ∞ ∈ A
  · exact (isClosed_iff_of_mem ha).mpr hS
  refine (isClosed_iff_of_notMem ha).mpr ⟨hS, ?_⟩
  have haway (E : Set (Space y₀ p)) (heS : E ⊆ S) (hc : IsClosed E)
      (hn : apex y₀ p ∉ E) : IsCompact E := by
    have hsub : E ⊆ {z : Space y₀ p | z.height ≠ p} := by
      intro z hz heq
      exact hn ((show z = apex y₀ p from Space.ext (z.spine heq) heq) ▸ hz)
    refine compact_of_countable_parts hi ((continuousOn_coords y₀ p).mono hsub)
      (continuous_collapse _ _) (collapse_coords _ _) ?_
    intro B hb hcnt
    have hcl := hA (j '' B) (image_subset_iff.mpr (hb.trans heS)) (hcnt.image _)
    have hne : ∞ ∉ closure (j '' B) := fun h ↦ ha (hcl h)
    obtain ⟨_, hcomp⟩ := (isClosed_iff_of_notMem hne).mp isClosed_closure
    refine ⟨j ⁻¹' closure (j '' B), ?_, hcomp, fun z hz ↦ subset_closure (mem_image_of_mem _ hz)⟩
    rw [← IsEmbedding.closure_eq_preimage_closure_image isOpenEmbedding_coe.isEmbedding]
    exact closure_minimal hb hc
  by_cases hmem : apex y₀ p ∈ S
  · classical
    refine isCompact_iff_finite_subcover.mpr fun {ι} U ho hcov ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hmem)
    have hrem := haway (S ∩ (U i)ᶜ) inter_subset_left
      (hS.inter (ho i).isClosed_compl) (fun h ↦ h.2 hi)
    obtain ⟨t, ht⟩ := hrem.elim_finite_subcover U ho (inter_subset_left.trans hcov)
    refine ⟨insert i t, fun z hz ↦ ?_⟩
    by_cases hzi : z ∈ U i
    · exact mem_biUnion (Finset.mem_insert_self _ _) hzi
    obtain ⟨k, hk, hkz⟩ := mem_iUnion₂.mp (ht ⟨hz, hzi⟩)
    exact mem_biUnion (Finset.mem_insert_of_mem hk) hkz
  exact haway S Subset.rfl hS hmem

end CollapsedSpine

namespace FedorchukSpine

open OrdinalCombinatorics PuncturedFedorchuk
variable (d : Diamond)

/-- A representative in the punctured compactum for the collapsed fibre. -/
def chosen : PuncturedFedorchuk.Space d :=
  ⟨(exists_ne (point d)).choose, (exists_ne (point d)).choose_spec⟩

/-- The one-point compactification after collapsing the spine in the product of
Fedorchuk's punctured compactum and the compactum itself. -/
abbrev Space := OnePoint (CollapsedSpine.Space (chosen d) (point d))

/-- The one-point compactification is compact. -/
theorem compactSpace : CompactSpace (Space d) := inferInstance

/-- The compactification is KC by compact generation of the quotient. -/
theorem kcSpace : KCSpace (Space d) :=
  CollapsedSpine.kcSpace_onePoint _ _

/-- Sequential discreteness survives the collapse and the compactification. -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace (Space d) :=
  CollapsedSpine.sequentiallyDiscreteSpace_onePoint _ _

/-- Both factors embed in compact Hausdorff spaces of countable tightness. -/
theorem countablyTightSpace : CountablyTightSpace (Space d) := by
  have := Fedorchuk.countablyTightSpace d
  exact CollapsedSpine.countablyTightSpace_onePoint _ _ IsEmbedding.subtypeVal

/-- The chosen nonisolated point is approached by a countable set, preventing
local compactness at the collapsed fibre and Hausdorffness after compactification. -/
theorem not_t2Space : ¬T2Space (Space d) := by
  have hp : point d ∈ closure ({point d}ᶜ : Set (Fedorchuk.Space d)) := by
    rw [closure_compl, mem_compl_iff]
    intro h
    apply (exists_point d).choose_spec
    exact isOpen_iff_mem_nhds.mpr fun x hx ↦ by
      obtain rfl := mem_singleton_iff.mp hx
      exact mem_interior_iff_mem_nhds.mp h
  obtain ⟨B, hB, hc, hb⟩ := (Fedorchuk.countablyTightSpace d).out _ _ hp
  have hne : B.Nonempty := by
    by_contra! h
    simp [h] at hb
  obtain ⟨b, rfl⟩ := hc.exists_eq_range hne
  exact CollapsedSpine.not_t2Space_onePoint _ _ (PuncturedFedorchuk.not_compactSpace d)
    b (fun n ↦ hB (mem_range_self n)) hb

end FedorchukSpine
end TopologyByExample

end

end _Consolidated_003
