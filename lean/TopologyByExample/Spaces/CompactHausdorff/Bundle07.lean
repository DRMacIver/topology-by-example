/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.Compactification.StoneCech
import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Separation.GDelta
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Axioms.ConsolidatedPart01
import TopologyByExample.Operators.ConsolidatedPart01
import TopologyByExample.Spaces.CompactHausdorff.Bundle01
public import TopologyByExample.Spaces.CompactHausdorff.Bundle03
public import TopologyByExample.Spaces.CompactHausdorff.Bundle05
import TopologyByExample.Spaces.CompactHausdorff.Bundle06
public import TopologyByExample.Spaces.General.Bundle01
import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.General.Bundle20
import TopologyByExample.Spaces.StoneCechNaturals
import TopologyByExample.Theorems.CompactHausdorff.Bundle02
import TopologyByExample.Theorems.CompactHausdorff.Bundle03
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle04
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.General.Bundle04
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.Polish.Bundle07
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle07

/-!
# `TopologyByExample.Spaces.CompactHausdorff.Bundle07`

Consolidated from 3 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
section _Consolidated_001

/-!
# Batch 2 ZFC compact Hausdorff spaces

This file constructs five ZFC compact Hausdorff spaces, all with carrier types in `Type`, and
proves enough generating properties on each to determine all 28 properties of the Compact Hausdorff
spaces study:

1. `TopologyByExample.TychonoffCubeTwoToC.Space`: the Tychonoff cube `[0, 1]^{2^𝔠}`
   (`Set ℝ → unitInterval`), a connected dyadic compactum containing `βℕ` of weight `> 𝔠`.
2. `TopologyByExample.AlexandroffDuplicateCantor.Space`: the Alexandroff duplicate of the Cantor
   set `ℕ → Bool`, a zero-dimensional, first-countable, hereditarily paracompact Eberlein compactum
   of cardinality and weight `≤ 𝔠` that fails ccc, scatteredness, and linear orderability.
3. `TopologyByExample.CompactSupercontinuumStar.Space`: the one-point compactification of
   `2^𝔠`-many disjoint copies of `[0, 1)`, a connected, hereditarily paracompact Eberlein compactum
   of cardinality and weight `> 𝔠` that fails first countability, ccc, scatteredness, and
   zero-dimensionality.
4. `TopologyByExample.BetaHalfLineHighWeightRemainder.Space`: the Stone–Čech remainder of
   `[0, ∞) × [0, 1]^{2^𝔠}`, a connected compact Hausdorff F-space containing `βℕ` of weight `> 𝔠`
   that fails ccc.
5. `TopologyByExample.BetaHalfLineIdentifiedPair.Space`: the quotient of `β[0, ∞) \ [0, ∞)`
   identifying two distinct points inside a copy of `βℕ`, a connected compact Hausdorff space of
   weight `≤ 𝔠` containing `βℕ` that has no nontrivial convergent sequence, fails ccc, and is not
   an F-space.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function OnePoint
open scoped unitInterval

namespace TopologyByExample

/-! ### Shared cardinal and weight helpers -/

/-- `𝔠 < #(Set ℝ)` (in `Type`, `#(Set ℝ) = 2^𝔠`). -/
private theorem batch2_continuum_lt_mk_set_real : 𝔠 < #(Set ℝ) := by
  rw [Cardinal.mk_set, Cardinal.mk_real]
  exact Cardinal.cantor 𝔠

/-- `¬(#(Set ℝ) ≤ 𝔠)`. -/
private theorem batch2_not_mk_set_real_le_continuum : ¬(#(Set ℝ) ≤ 𝔠) :=
  not_le_of_gt batch2_continuum_lt_mk_set_real

/-- `Set ℝ` is uncountable. -/
private theorem batch2_not_countable_set_real : ¬Countable (Set ℝ) := fun _ ↦
  batch2_not_mk_set_real_le_continuum
    (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)

/-- `ℕ → Bool` is uncountable. -/
private theorem batch2_not_countable_cantor : ¬Countable (ℕ → Bool) := fun _ ↦ by
  have hle : #(ℕ → Bool) ≤ ℵ₀ := Cardinal.mk_le_aleph0
  have heq : #(ℕ → Bool) = 𝔠 := by
    rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.mk_bool, Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.two_power_aleph0]
  rw [heq] at hle
  exact Cardinal.aleph0_lt_continuum.not_ge hle

/-- If `#α ≤ 𝔠` (with `α : Type`), then `#(Finset α) ≤ 𝔠`. -/
private theorem batch2_mk_finset_le_continuum {α : Type} (hα : #α ≤ 𝔠) : #(Finset α) ≤ 𝔠 := by
  classical
  let φ : Finset α → (ℕ → Option α) := fun F n ↦
    if h : n < F.card then Option.some (F.equivFin.symm ⟨n, h⟩).val else none
  have hφ : Injective φ := by
    intro F₁ F₂ h
    ext a
    constructor
    · intro ha
      let i := F₁.equivFin ⟨a, ha⟩
      have hi := congrFun h i.val
      have hia : (F₁.equivFin.symm i).val = a :=
        congrArg Subtype.val (F₁.equivFin.symm_apply_apply _)
      simp only [φ, i.isLt, dite_true, Fin.eta, hia] at hi
      split_ifs at hi with h2
      have hval : a = (F₂.equivFin.symm ⟨i.val, h2⟩).val := Option.some.inj hi
      rw [hval]
      exact (F₂.equivFin.symm ⟨i.val, h2⟩).property
    · intro ha
      let i := F₂.equivFin ⟨a, ha⟩
      have hi := congrFun h i.val
      have hia : (F₂.equivFin.symm i).val = a :=
        congrArg Subtype.val (F₂.equivFin.symm_apply_apply _)
      simp only [φ, i.isLt, dite_true, Fin.eta, hia] at hi
      split_ifs at hi with h1
      have hval : (F₁.equivFin.symm ⟨i.val, h1⟩).val = a := Option.some.inj hi
      rw [← hval]
      exact (F₁.equivFin.symm ⟨i.val, h1⟩).property
  refine (Cardinal.mk_le_of_injective hφ).trans ?_
  rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.mk_option, Cardinal.lift_id, Cardinal.lift_id]
  have hopt : #α + 1 ≤ 𝔠 :=
    (add_le_add hα (le_of_lt (Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_continuum))).trans_eq
      (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le)
  calc
    (#α + 1) ^ ℵ₀ ≤ 𝔠 ^ ℵ₀ := Cardinal.power_le_power_right hopt
    _ = 𝔠 := by
      rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.mul_eq_self le_rfl]

/-- Weight at most `𝔠` is hereditary under inducing maps. -/
private theorem batch2_weightAtMostContinuum_of_isInducing {X Y : Type}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsInducing f)
    (hY : WeightAtMostContinuum Y) : WeightAtMostContinuum X := by
  obtain ⟨B, hB, hBc⟩ := hY.out
  refine ⟨⟨(fun U ↦ f ⁻¹' U) '' B, ?_, Cardinal.mk_image_le.trans hBc⟩⟩
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨U, hUB, rfl⟩
    exact (hB.isOpen hUB).preimage hf.continuous
  · intro x W hxW hWo
    obtain ⟨V, hVo, rfl⟩ := hf.isOpen_iff.1 hWo
    obtain ⟨U, hUB, hxU, hUV⟩ := hB.isOpen_iff.1 hVo (f x) hxW
    exact ⟨f ⁻¹' U, ⟨U, hUB, rfl⟩, hxU, preimage_mono hUV⟩

/-- Continuous surjections from compact spaces onto Hausdorff spaces do not increase weight
above `𝔠`. -/
private theorem batch2_weightAtMostContinuum_of_continuous_surjective_compact_t2 {X Y : Type}
    [TopologicalSpace X] [CompactSpace X] [TopologicalSpace Y] [T2Space Y]
    {f : X → Y} (hf : Continuous f) (hsurj : Surjective f)
    (hX : WeightAtMostContinuum X) : WeightAtMostContinuum Y := by
  classical
  obtain ⟨B, hB, hBc⟩ := hX.out
  let V : Finset B → Set Y := fun F ↦ (f '' (⋃ b ∈ F, b.val)ᶜ)ᶜ
  refine ⟨⟨range V, ?_, (Cardinal.mk_range_le).trans (batch2_mk_finset_le_continuum hBc)⟩⟩
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨F, rfl⟩
    have hUo : IsOpen (⋃ b ∈ F, b.val) := isOpen_biUnion fun b _ ↦ hB.isOpen b.property
    exact (hUo.isClosed_compl.isCompact.image hf).isClosed.isOpen_compl
  · intro y W hyW hWo
    have hK : IsCompact (f ⁻¹' {y}) := (isClosed_singleton.preimage hf).isCompact
    have hpre : IsOpen (f ⁻¹' W) := hWo.preimage hf
    have hcov : ∀ x : f ⁻¹' {y}, ∃ b : B, x.val ∈ b.val ∧ b.val ⊆ f ⁻¹' W := fun x ↦ by
      have hxW : x.val ∈ f ⁻¹' W := by
        change f x.val ∈ W
        rw [mem_singleton_iff.1 x.property]
        exact hyW
      obtain ⟨U, hUB, hxU, hUW⟩ := hB.isOpen_iff.1 hpre x.val hxW
      exact ⟨⟨U, hUB⟩, hxU, hUW⟩
    choose b hbmem hbsub using hcov
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun x : f ⁻¹' {y} ↦ (b x).val)
      (fun x ↦ hB.isOpen (b x).property) (fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, hbmem ⟨x, hx⟩⟩)
    let F : Finset B := t.image b
    refine ⟨V F, ⟨F, rfl⟩, ?_, ?_⟩
    · rintro ⟨x, hxnot, hfx⟩
      obtain ⟨x₀, hx₀t, hxx₀⟩ := mem_iUnion₂.1 (ht hfx)
      exact hxnot (mem_iUnion₂.2 ⟨b x₀, Finset.mem_image_of_mem b hx₀t, hxx₀⟩)
    · intro z hz
      obtain ⟨x, rfl⟩ := hsurj z
      have hxU : x ∈ ⋃ c ∈ F, c.val := by
        by_contra hnot
        exact hz ⟨x, hnot, rfl⟩
      obtain ⟨c, hcF, hxc⟩ := mem_iUnion₂.1 hxU
      rcases Finset.mem_image.1 hcF with ⟨x₀, _, rfl⟩
      exact hbsub x₀ hxc

/-! ### 1. Tychonoff cube `[0, 1]^{2^𝔠}` (`Set ℝ → unitInterval`) -/

namespace TychonoffCubeTwoToC

/-- The Tychonoff cube `[0, 1]^{2^𝔠}`, realized in `Type` as `Set ℝ → unitInterval`. -/
abbrev Space : Type := Set ℝ → unitInterval

/-- `[0, 1]^{2^𝔠}` is compact. -/
theorem compactSpace : CompactSpace Space := inferInstance

/-- `[0, 1]^{2^𝔠}` is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- `[0, 1]^{2^𝔠}` is nonempty. -/
theorem nonempty : Nonempty Space := ⟨fun _ ↦ 0⟩

/-- `[0, 1]^{2^𝔠}` is nontrivial. -/
theorem nontrivial : Nontrivial Space :=
  ⟨⟨fun _ ↦ 0, fun _ ↦ 1, fun h ↦ zero_ne_one (congrArg Subtype.val (congrFun h ∅))⟩⟩

/-- `[0, 1]^{2^𝔠}` is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace Space := inferInstance

/-- `[0, 1]^{2^𝔠}` is dyadic. -/
theorem dyadicSpace : DyadicSpace Space := by
  have hI : DyadicSpace unitInterval := CompactHausdorff.compact_metrizable_dyadic
  obtain ⟨_, _, hdyad⟩ := hI.out
  rcases hdyad with hemp | ⟨ι, g, hg_cont, hg_surj⟩
  · exact False.elim (hemp.false 0)
  let f : ((Set ℝ × ι) → Bool) → Space := fun h s ↦ g (fun i ↦ h (s, i))
  have hf_cont : Continuous f :=
    continuous_pi fun s ↦ hg_cont.comp (continuous_pi fun i ↦ continuous_apply (s, i))
  have hf_surj : Surjective f := fun φ ↦ by
    choose ψ hψ using fun s : Set ℝ ↦ hg_surj (φ s)
    exact ⟨fun p ↦ ψ p.fst p.snd, funext hψ⟩
  exact ⟨⟨inferInstance, inferInstance, Or.inr ⟨Set ℝ × ι, f, hf_cont, hf_surj⟩⟩⟩

/-- Embedding of the Cantor cube `2^{2^𝔠}` into the Tychonoff cube `[0, 1]^{2^𝔠}`. -/
private def fromCantor : CantorCubeTwoToC.Space → Space :=
  fun f s ↦ if f s then (1 : unitInterval) else 0

private theorem isEmbedding_fromCantor : IsEmbedding fromCantor := by
  have hcont : Continuous fromCantor :=
    continuous_pi fun s ↦
      (continuous_of_discreteTopology (f := fun b : Bool ↦
        if b then (1 : unitInterval) else 0)).comp (continuous_apply s)
  have hinj : Injective fromCantor := by
    intro f g hfg
    funext s
    have hs := congrFun hfg s
    cases hf : f s <;> cases hg : g s
    · rfl
    · simp only [fromCantor, hf, hg, ite_true] at hs
      exact False.elim (zero_ne_one (congrArg Subtype.val hs))
    · simp only [fromCantor, hf, hg, ite_true] at hs
      exact False.elim (one_ne_zero (congrArg Subtype.val hs))
    · rfl
  exact (hcont.isClosedEmbedding hinj).isEmbedding

/-- `[0, 1]^{2^𝔠}` contains a copy of `βℕ`. -/
theorem containsBetaNat : ContainsBetaNat Space := by
  obtain ⟨e, he⟩ := CantorCubeTwoToC.containsBetaNat.out
  exact ⟨⟨fromCantor ∘ e, isEmbedding_fromCantor.comp he⟩⟩

/-- `[0, 1]^{2^𝔠}` does not have weight at most `𝔠` (it contains `2^{2^𝔠}`). -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Space := fun hW ↦
  CantorCubeTwoToC.not_weightAtMostContinuum
    (batch2_weightAtMostContinuum_of_isInducing isEmbedding_fromCantor.isInducing hW)

end TychonoffCubeTwoToC

/-! ### 2. Alexandroff duplicate of the Cantor set (`AlexandroffDuplicate (ℕ → Bool)`) -/

namespace AlexandroffDuplicateCantor

/-- The Alexandroff duplicate of the Cantor set `ℕ → Bool`, realized in `Type`. -/
abbrev Space : Type := AlexandroffDuplicate (ℕ → Bool)

/-- The Alexandroff duplicate of the Cantor set is nonempty. -/
theorem nonempty : Nonempty Space := ⟨AlexandroffDuplicate.inner (fun _ ↦ false)⟩

/-- The Alexandroff duplicate of the Cantor set is nontrivial. -/
theorem nontrivial : Nontrivial Space :=
  ⟨⟨AlexandroffDuplicate.inner (fun _ ↦ false), AlexandroffDuplicate.outer (fun _ ↦ false),
    AlexandroffDuplicate.inner_ne_outer _ _⟩⟩

/-- The Alexandroff duplicate of the Cantor set is compact. -/
theorem compactSpace : CompactSpace Space := inferInstance

/-- The Alexandroff duplicate of the Cantor set is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- The Alexandroff duplicate of the Cantor set is first countable. -/
theorem firstCountableTopology : FirstCountableTopology Space := inferInstance

/-- The Alexandroff duplicate of the Cantor set is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace Space := by
  let B : Set (Set Space) :=
    (range fun x : ℕ → Bool ↦ ({AlexandroffDuplicate.outer x} : Set Space)) ∪
      {W : Set Space | ∃ (U : Set (ℕ → Bool)) (x : ℕ → Bool),
        IsClopen U ∧ W = AlexandroffDuplicate.fst ⁻¹' U ∩ {AlexandroffDuplicate.outer x}ᶜ}
  refine ZeroDimensionalSpace.of_isTopologicalBasis (u := B) ?_ ?_
  · rintro W (⟨x, rfl⟩ | ⟨U, x, hU, rfl⟩)
    · exact AlexandroffDuplicate.isClopen_singleton_outer x
    · exact (hU.preimage AlexandroffDuplicate.continuous_fst).inter
        (AlexandroffDuplicate.isClopen_singleton_outer x).compl
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro W (⟨x, rfl⟩ | ⟨U, x, hU, rfl⟩)
      · exact AlexandroffDuplicate.isOpen_singleton_outer x
      · exact (AlexandroffDuplicate.isOpen_fst_preimage hU.isOpen).inter
          (AlexandroffDuplicate.isOpen_compl_singleton_outer x)
    · intro p W hpW hWo
      induction p using AlexandroffDuplicate.induction with
      | outer x =>
        exact ⟨{AlexandroffDuplicate.outer x}, Or.inl ⟨x, rfl⟩, rfl, singleton_subset_iff.2 hpW⟩
      | inner x =>
        obtain ⟨V, hVnhds, hVW⟩ := AlexandroffDuplicate.mem_nhds_inner_iff.1 (hWo.mem_nhds hpW)
        obtain ⟨V₀, hV₀V, hV₀o, hxV₀⟩ := mem_nhds_iff.1 hVnhds
        obtain ⟨U, hUcl, hxU, hUV₀⟩ := exists_isClopen_mem_of_isOpen hV₀o hxV₀
        refine ⟨AlexandroffDuplicate.fst ⁻¹' U ∩ {AlexandroffDuplicate.outer x}ᶜ,
          Or.inr ⟨U, x, hUcl, rfl⟩, ⟨hxU, AlexandroffDuplicate.inner_ne_outer x x⟩, ?_⟩
        intro q ⟨hqU, hqne⟩
        exact hVW q (hV₀V (hUV₀ hqU)) hqne

/-- The Alexandroff duplicate of the Cantor set is Eberlein compact (embedding into
`c₀(ℕ ⊕ (ℕ → Bool))`). -/
theorem eberleinCompactSpace : EberleinCompactSpace Space := by
  classical
  let e : Space → (ℕ ⊕ (ℕ → Bool) → ℝ) := fun z k ↦ match k with
    | Sum.inl n => if AlexandroffDuplicate.fst z n then 1 / ((n : ℝ) + 1) else 0
    | Sum.inr y => if z = AlexandroffDuplicate.outer y then 1 else 0
  have he_cont : Continuous e := by
    refine continuous_pi fun k ↦ ?_
    cases k with
    | inl n =>
      exact (continuous_of_discreteTopology (f := fun b : Bool ↦
        if b then 1 / ((n : ℝ) + 1) else 0)).comp
        ((continuous_apply n).comp AlexandroffDuplicate.continuous_fst)
    | inr y =>
      rw [continuous_iff_continuousAt]
      intro z
      by_cases hzy : z = AlexandroffDuplicate.outer y
      · subst hzy
        have hev : (fun w ↦ e w (Sum.inr y)) =ᶠ[𝓝 (AlexandroffDuplicate.outer y)]
            fun _ ↦ (1 : ℝ) := by
          filter_upwards [(AlexandroffDuplicate.isOpen_singleton_outer y).mem_nhds rfl] with w hw
          have hw' : w = AlexandroffDuplicate.outer y := hw
          simp only [e, hw', ite_true]
        exact continuousAt_const.congr hev.symm
      · have hev : (fun w ↦ e w (Sum.inr y)) =ᶠ[𝓝 z] fun _ ↦ (0 : ℝ) := by
          filter_upwards [(AlexandroffDuplicate.isOpen_compl_singleton_outer y).mem_nhds hzy]
            with w hw
          have hw' : w ≠ AlexandroffDuplicate.outer y := hw
          simp only [e, hw', ite_false]
        exact continuousAt_const.congr hev.symm
  have he_inj : Injective e := by
    intro z₁ z₂ h
    have hfst : AlexandroffDuplicate.fst z₁ = AlexandroffDuplicate.fst z₂ := by
      funext n
      have hn := congrFun h (Sum.inl n)
      have hpos : (1 : ℝ) / ((n : ℝ) + 1) ≠ 0 := by positivity
      cases h1 : AlexandroffDuplicate.fst z₁ n <;> cases h2 : AlexandroffDuplicate.fst z₂ n
      · rfl
      · simp only [e, h1, h2, ite_true] at hn
        exact False.elim (hpos hn.symm)
      · simp only [e, h1, h2, ite_true] at hn
        exact False.elim (hpos hn)
      · rfl
    revert h hfst
    refine AlexandroffDuplicate.induction (fun p₁ ↦ ?_) (fun p₁ ↦ ?_) z₁
    · refine AlexandroffDuplicate.induction (fun p₂ _ hfst ↦ ?_) (fun p₂ h hfst ↦ ?_) z₂
      · exact congrArg AlexandroffDuplicate.inner hfst
      · have hp : p₁ = p₂ := hfst
        subst hp
        have hq := congrFun h (Sum.inr p₁)
        simp only [e, AlexandroffDuplicate.inner_ne_outer, ite_false, ite_true] at hq
        exact False.elim (zero_ne_one hq)
    · refine AlexandroffDuplicate.induction (fun p₂ h hfst ↦ ?_) (fun p₂ _ hfst ↦ ?_) z₂
      · have hp : p₁ = p₂ := hfst
        subst hp
        have hq := congrFun h (Sum.inr p₁)
        simp only [e, AlexandroffDuplicate.inner_ne_outer, ite_false, ite_true] at hq
        exact False.elim (one_ne_zero hq)
      · exact congrArg AlexandroffDuplicate.outer hfst
  have hc0 : ∀ (z : Space) (ε : ℝ), 0 < ε → {k | ε ≤ |e z k|}.Finite := by
    intro z ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    let F : Set (ℕ ⊕ (ℕ → Bool)) :=
      (Sum.inl '' {n : ℕ | n < N}) ∪ {Sum.inr (AlexandroffDuplicate.fst z)}
    have hFf : F.Finite := ((finite_lt_nat N).image Sum.inl).union (finite_singleton _)
    refine hFf.subset ?_
    rintro (n | y) hk
    · refine Or.inl ⟨n, ?_, rfl⟩
      by_contra hnot
      have hge : N ≤ n := le_of_not_gt hnot
      have hle : |e z (Sum.inl n)| ≤ 1 / ((N : ℝ) + 1) := by
        dsimp only [e]
        split_ifs
        · rw [abs_of_nonneg (by positivity)]
          exact one_div_le_one_div_of_le (Nat.cast_add_one_pos N)
            (by exact_mod_cast Nat.add_le_add_right hge 1)
        · rw [abs_zero]; positivity
      exact not_lt_of_ge (hk.trans hle) hN
    · by_contra hnot
      have hne : z ≠ AlexandroffDuplicate.outer y := fun heq ↦
        hnot (Or.inr (by rw [heq]; rfl))
      have : ε ≤ |(0 : ℝ)| := by simpa only [mem_ofPred_eq, e, hne, ite_false] using hk
      rw [abs_zero] at this
      exact not_lt_of_ge this hε
  exact ⟨⟨inferInstance, inferInstance, ℕ ⊕ (ℕ → Bool), e,
    (he_cont.isClosedEmbedding he_inj).isEmbedding, hc0⟩⟩

/-- The Alexandroff duplicate of the Cantor set is hereditarily paracompact (via Michael's
σ-locally finite criterion). -/
theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace Space := ⟨fun S ↦ by
  classical
  have : RegularSpace S := inferInstance
  refine paracompactSpace_of_sigma_locallyFinite fun U hUo hUcov ↦ ?_
  let innerS : Set S := {s : S | ∃ x : ℕ → Bool, s.val = AlexandroffDuplicate.inner x}
  have hemb_inner : IsEmbedding (AlexandroffDuplicate.inner : (ℕ → Bool) → Space) :=
    (AlexandroffDuplicate.continuous_inner.isClosedEmbedding fun _ _ h ↦
      AlexandroffDuplicate.inner_inj.1 h).isEmbedding
  have hinner_emb : IsEmbedding (fun s : innerS ↦ AlexandroffDuplicate.fst s.val.val) := by
    have heq : (AlexandroffDuplicate.inner : (ℕ → Bool) → Space) ∘
        (fun s : innerS ↦ AlexandroffDuplicate.fst s.val.val) =
        (Subtype.val : S → Space) ∘ (Subtype.val : innerS → S) := by
      funext ⟨s, x, hx⟩
      change AlexandroffDuplicate.inner (AlexandroffDuplicate.fst s.val) = s.val
      rw [hx]; rfl
    exact hemb_inner.of_comp_iff.1 (by rw [heq]; exact IsEmbedding.subtypeVal.comp .subtypeVal)
  have : SecondCountableTopology innerS := hinner_emb.isInducing.secondCountableTopology
  have : LindelofSpace innerS := inferInstance
  have hinner_lin : IsLindelof innerS := isLindelof_iff_lindelofSpace.2 inferInstance
  obtain ⟨Usub, hUsub_sub, hUsub_c, hUsub_cov⟩ :=
    hinner_lin.elim_countable_subcover_image (c := id) hUo (by
      simpa only [id_eq, ← sUnion_eq_biUnion, hUcov] using subset_univ innerS)
  have hUsub_cov' : innerS ⊆ ⋃₀ Usub := by
    simpa only [id_eq, ← sUnion_eq_biUnion] using hUsub_cov
  let covered : Set S := ⋃₀ Usub
  let outRem : Set S := {s : S | s ∉ covered}
  have hout_iso : ∀ s ∈ outRem, IsOpen ({s} : Set S) := by
    rintro ⟨z, hzS⟩ hs
    revert hzS hs
    refine AlexandroffDuplicate.induction (fun x hzS hs ↦ ?_) (fun x hzS _ ↦ ?_) z
    · exact False.elim (hs (hUsub_cov' ⟨x, rfl⟩))
    · rw [isOpen_induced_iff]
      refine ⟨{AlexandroffDuplicate.outer x}, AlexandroffDuplicate.isOpen_singleton_outer x, ?_⟩
      ext ⟨w, hwS⟩
      change w ∈ ({AlexandroffDuplicate.outer x} : Set Space) ↔
        (⟨w, hwS⟩ : S) ∈ ({⟨AlexandroffDuplicate.outer x, hzS⟩} : Set S)
      simp only [mem_singleton_iff, Subtype.ext_iff]
  let V : ℕ → Set (Set S) := fun n ↦ match n with
    | 0 => (fun s : S ↦ {s}) '' outRem
    | k + 1 =>
      if h : Usub.Nonempty then {((hUsub_c.exists_surjective h).choose k).val} else ∅
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · intro n W hW
    cases n with
    | zero =>
      obtain ⟨s, hs, rfl⟩ := hW
      exact hout_iso s hs
    | succ k =>
      by_cases h : Usub.Nonempty
      · simp only [V, h, dite_true, mem_singleton_iff] at hW
        rw [hW]
        exact hUo _ (hUsub_sub ((hUsub_c.exists_surjective h).choose k).property)
      · simp only [V, h, dite_false, mem_empty_iff_false] at hW
  · ext s
    simp only [mem_iUnion, mem_sUnion, mem_univ, iff_true]
    by_cases hs : s ∈ covered
    · obtain ⟨u, huUsub, hsu⟩ := mem_sUnion.1 hs
      have hne : Usub.Nonempty := ⟨u, huUsub⟩
      obtain ⟨k, hk⟩ := (hUsub_c.exists_surjective hne).choose_spec ⟨u, huUsub⟩
      refine ⟨k + 1, u, ?_, hsu⟩
      have hkeq : ((hUsub_c.exists_surjective hne).choose k).val = u := congrArg Subtype.val hk
      simp only [V, hne, dite_true, mem_singleton_iff, hkeq]
    · exact ⟨0, {s}, ⟨s, hs, rfl⟩, rfl⟩
  · intro n s
    cases n with
    | zero =>
      by_cases hs : s ∈ covered
      · obtain ⟨u, huUsub, hsu⟩ := mem_sUnion.1 hs
        refine ⟨u, (hUo u (hUsub_sub huUsub)).mem_nhds hsu, finite_empty.subset ?_⟩
        rintro ⟨W, t, ht, rfl⟩ ⟨x, hxt, hxu⟩
        rw [mem_singleton_iff.1 hxt] at hxu
        exact ht (mem_sUnion.2 ⟨u, huUsub, hxu⟩)
      · refine ⟨{s}, (hout_iso s hs).mem_nhds rfl, ?_⟩
        refine ((Set.finite_singleton ({s} : Set S)).preimage Subtype.val_injective.injOn).subset ?_
        rintro ⟨W, t, _, rfl⟩ ⟨x, hxt, hxs⟩
        change ({t} : Set S) = {s}
        rw [mem_singleton_iff.1 hxt] at hxs
        rw [mem_singleton_iff.1 hxs]
    | succ k =>
      refine ⟨Set.univ, Filter.univ_mem, ?_⟩
      by_cases h : Usub.Nonempty
      · refine ((Set.finite_singleton
            (((hUsub_c.exists_surjective h).choose k).val)).preimage
            Subtype.val_injective.injOn).subset fun v _ ↦ by
          have hv := v.property
          change v.val = ((hUsub_c.exists_surjective h).choose k).val
          simpa only [V, h, dite_true, mem_singleton_iff] using hv
      · exact finite_empty.subset fun v _ ↦ by
          have hv := v.property
          simp only [V, h, dite_false, mem_empty_iff_false] at hv
  · intro n W hW
    cases n with
    | zero =>
      obtain ⟨s, _, rfl⟩ := hW
      have hs : s ∈ ⋃₀ U := by rw [hUcov]; trivial
      obtain ⟨u, huU, hsu⟩ := mem_sUnion.1 hs
      exact ⟨u, huU, singleton_subset_iff.2 hsu⟩
    | succ k =>
      by_cases h : Usub.Nonempty
      · simp only [V, h, dite_true, mem_singleton_iff] at hW
        rw [hW]
        exact ⟨_, hUsub_sub ((hUsub_c.exists_surjective h).choose k).property, Subset.rfl⟩
      · simp only [V, h, dite_false, mem_empty_iff_false] at hW⟩

/-- The Alexandroff duplicate of the Cantor set does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable :=
  AlexandroffDuplicate.not_countableChainCondition batch2_not_countable_cantor

/-- The Alexandroff duplicate of the Cantor set is not scattered (its inner Cantor copy has no
isolated points). -/
theorem not_scatteredSpace : ¬ScatteredSpace Space := by
  classical
  intro h
  let K : Set Space := range (AlexandroffDuplicate.inner : (ℕ → Bool) → Space)
  have hKne : K.Nonempty := ⟨AlexandroffDuplicate.inner (fun _ ↦ false), ⟨_, rfl⟩⟩
  refine hKne.ne_empty (h.eq_empty_of_preperfect K ?_)
  rw [preperfect_iff_nhds]
  rintro _ ⟨x, rfl⟩ U hU
  obtain ⟨W, hWnhds, hWU⟩ := AlexandroffDuplicate.mem_nhds_inner_iff.1 hU
  obtain ⟨V, hVW, hVo, hxV⟩ := mem_nhds_iff.1 hWnhds
  obtain ⟨F, t, ht, hFt⟩ := isOpen_pi_iff.1 hVo x hxV
  obtain ⟨n, hnF⟩ := Infinite.exists_notMem_finset F
  let y : ℕ → Bool := fun m ↦ if m = n then !x m else x m
  have hyV : y ∈ V := hFt fun m hm ↦ by
    have hmn : m ≠ n := fun heq ↦ hnF (heq ▸ hm)
    simpa only [y, hmn, ite_false] using (ht m hm).2
  have hyx : y ≠ x := fun heq ↦ by
    have hxn := congrFun heq n
    simp only [y, ite_true] at hxn
    cases hx : x n <;> simp [hx] at hxn
  exact ⟨AlexandroffDuplicate.inner y,
    ⟨hWU (AlexandroffDuplicate.inner y) (hVW hyV) (AlexandroffDuplicate.inner_ne_outer y x),
      ⟨y, rfl⟩⟩,
    fun heq ↦ hyx (AlexandroffDuplicate.inner_inj.1 heq)⟩

/-- Helper: in a compact linearly ordered space, any order-convex set of isolated points is
countable. -/
private theorem countable_of_convex_isolated {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [LinearOrder X] [OrderTopology X] {F : Set X}
    (hconv : ∀ ⦃x y z : X⦄, x ∈ F → y ∈ F → x ≤ z → z ≤ y → z ∈ F)
    (hiso : ∀ z ∈ F, IsOpen ({z} : Set X)) : F.Countable := by
  classical
  rcases F.eq_empty_or_nonempty with rfl | ⟨x₀, hx₀⟩
  · exact countable_empty
  have hfinIcc : ∀ a ∈ F, ∀ b ∈ F, (Icc a b).Finite := by
    intro a ha b hb
    have hK : IsCompact (Icc a b) := isClosed_Icc.isCompact
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun z : Icc a b ↦ ({z.val} : Set X))
      (fun z ↦ hiso z.val (hconv ha hb z.property.1 z.property.2))
      (fun z hz ↦ mem_iUnion.2 ⟨⟨z, hz⟩, rfl⟩)
    exact (t.finite_toSet.biUnion fun z _ ↦ finite_singleton z.val).subset ht
  let R : Set X := {y ∈ F | x₀ ≤ y}
  let L : Set X := {y ∈ F | y ≤ x₀}
  have hRc : R.Countable := by
    let φ : R → ℕ := fun y ↦ (hfinIcc x₀ hx₀ y.val y.property.1).toFinset.card
    have hφ : Injective φ := by
      intro y₁ y₂ heq
      by_contra hne
      have hne' : y₁.val ≠ y₂.val := fun h ↦ hne (Subtype.ext h)
      rcases lt_or_gt_of_ne hne' with hlt | hgt
      · have hss : (hfinIcc x₀ hx₀ y₁.val y₁.property.1).toFinset ⊂
            (hfinIcc x₀ hx₀ y₂.val y₂.property.1).toFinset := by
          rw [Finset.ssubset_iff_of_subset]
          · exact ⟨y₂.val, (hfinIcc x₀ hx₀ y₂.val y₂.property.1).mem_toFinset.2
              ⟨y₂.property.2, le_rfl⟩,
              fun hm ↦ not_lt_of_ge ((hfinIcc x₀ hx₀ y₁.val y₁.property.1).mem_toFinset.1 hm).2 hlt⟩
          · intro z hz
            have hz' := (hfinIcc x₀ hx₀ y₁.val y₁.property.1).mem_toFinset.1 hz
            exact (hfinIcc x₀ hx₀ y₂.val y₂.property.1).mem_toFinset.2 ⟨hz'.1, hz'.2.trans hlt.le⟩
        exact (Finset.card_lt_card hss).ne heq
      · have hss : (hfinIcc x₀ hx₀ y₂.val y₂.property.1).toFinset ⊂
            (hfinIcc x₀ hx₀ y₁.val y₁.property.1).toFinset := by
          rw [Finset.ssubset_iff_of_subset]
          · exact ⟨y₁.val, (hfinIcc x₀ hx₀ y₁.val y₁.property.1).mem_toFinset.2
              ⟨y₁.property.2, le_rfl⟩,
              fun hm ↦ not_lt_of_ge ((hfinIcc x₀ hx₀ y₂.val y₂.property.1).mem_toFinset.1 hm).2 hgt⟩
          · intro z hz
            have hz' := (hfinIcc x₀ hx₀ y₂.val y₂.property.1).mem_toFinset.1 hz
            exact (hfinIcc x₀ hx₀ y₁.val y₁.property.1).mem_toFinset.2 ⟨hz'.1, hz'.2.trans hgt.le⟩
        exact (Finset.card_lt_card hss).ne heq.symm
    exact Set.countable_iff_exists_injective.2 ⟨φ, hφ⟩
  have hLc : L.Countable := by
    let φ : L → ℕ := fun y ↦ (hfinIcc y.val y.property.1 x₀ hx₀).toFinset.card
    have hφ : Injective φ := by
      intro y₁ y₂ heq
      by_contra hne
      have hne' : y₁.val ≠ y₂.val := fun h ↦ hne (Subtype.ext h)
      rcases lt_or_gt_of_ne hne' with hlt | hgt
      · have hss : (hfinIcc y₂.val y₂.property.1 x₀ hx₀).toFinset ⊂
            (hfinIcc y₁.val y₁.property.1 x₀ hx₀).toFinset := by
          rw [Finset.ssubset_iff_of_subset]
          · exact ⟨y₁.val, (hfinIcc y₁.val y₁.property.1 x₀ hx₀).mem_toFinset.2
              ⟨le_rfl, y₁.property.2⟩,
              fun hm ↦ not_lt_of_ge ((hfinIcc y₂.val y₂.property.1 x₀ hx₀).mem_toFinset.1 hm).1 hlt⟩
          · intro z hz
            have hz' := (hfinIcc y₂.val y₂.property.1 x₀ hx₀).mem_toFinset.1 hz
            exact (hfinIcc y₁.val y₁.property.1 x₀ hx₀).mem_toFinset.2 ⟨hlt.le.trans hz'.1, hz'.2⟩
        exact (Finset.card_lt_card hss).ne heq.symm
      · have hss : (hfinIcc y₁.val y₁.property.1 x₀ hx₀).toFinset ⊂
            (hfinIcc y₂.val y₂.property.1 x₀ hx₀).toFinset := by
          rw [Finset.ssubset_iff_of_subset]
          · exact ⟨y₂.val, (hfinIcc y₂.val y₂.property.1 x₀ hx₀).mem_toFinset.2
              ⟨le_rfl, y₂.property.2⟩,
              fun hm ↦ not_lt_of_ge ((hfinIcc y₁.val y₁.property.1 x₀ hx₀).mem_toFinset.1 hm).1 hgt⟩
          · intro z hz
            have hz' := (hfinIcc y₁.val y₁.property.1 x₀ hx₀).mem_toFinset.1 hz
            exact (hfinIcc y₂.val y₂.property.1 x₀ hx₀).mem_toFinset.2 ⟨hgt.le.trans hz'.1, hz'.2⟩
        exact (Finset.card_lt_card hss).ne heq
    exact Set.countable_iff_exists_injective.2 ⟨φ, hφ⟩
  refine (hRc.union hLc).mono fun y hy ↦ ?_
  rcases le_total x₀ y with hle | hge
  · exact Or.inl ⟨hy, hle⟩
  · exact Or.inr ⟨hy, hge⟩

/-- The Alexandroff duplicate of the Cantor set is not linearly orderable: under any compatible
linear order, its second-countable compact inner copy `K` has only countably many jumps, and each
gap of isolated outer points is order-convex and discrete, hence countable, contradicting
`|Kᶜ| = 𝔠`. -/
theorem not_linearlyOrderable :
    ¬∃ o : LinearOrder Space, @OrderTopology Space _ o.toPreorder := by
  classical
  rintro ⟨o, hOrd⟩
  let _ : LinearOrder Space := o
  have : OrderTopology Space := hOrd
  let K : Set Space := range (AlexandroffDuplicate.inner : (ℕ → Bool) → Space)
  let D : Set Space := Kᶜ
  have hemb : IsEmbedding (AlexandroffDuplicate.inner : (ℕ → Bool) → Space) :=
    (AlexandroffDuplicate.continuous_inner.isClosedEmbedding fun _ _ h ↦
      AlexandroffDuplicate.inner_inj.1 h).isEmbedding
  have hKcomp : IsCompact K := isCompact_range AlexandroffDuplicate.continuous_inner
  have hKclosed : IsClosed K := hKcomp.isClosed
  have hDiso : ∀ z ∈ D, IsOpen ({z} : Set Space) := by
    intro z hz
    induction z using AlexandroffDuplicate.induction with
    | inner x => exact False.elim (hz ⟨x, rfl⟩)
    | outer x => exact AlexandroffDuplicate.isOpen_singleton_outer x
  have : SecondCountableTopology K := by
    let e : (ℕ → Bool) ≃ₜ K := hemb.toHomeomorph
    exact e.symm.isInducing.secondCountableTopology
  obtain ⟨B, hBc, -, hBbas⟩ := TopologicalSpace.exists_countable_basis K
  let Fleft : Set Space := {p ∈ D | ∀ k ∈ K, p < k}
  let Fright : Set Space := {p ∈ D | ∀ k ∈ K, k < p}
  let Fgap : Set K → Set Space := fun W ↦
    {p ∈ D | ∃ a b : K, IsGreatest W a ∧ IsLeast {k : K | a.val < k.val} b ∧
      a.val < p ∧ p < b.val}
  have hFleft_c : Fleft.Countable := countable_of_convex_isolated
    (fun _ _ z _ hy _ hzy ↦
      ⟨fun hzK ↦ not_lt_of_ge hzy (hy.2 z hzK), fun k hk ↦ lt_of_le_of_lt hzy (hy.2 k hk)⟩)
    (fun z hz ↦ hDiso z hz.1)
  have hFright_c : Fright.Countable := countable_of_convex_isolated
    (fun _ _ z hx _ hxz _ ↦
      ⟨fun hzK ↦ not_lt_of_ge hxz (hx.2 z hzK), fun k hk ↦ lt_of_lt_of_le (hx.2 k hk) hxz⟩)
    (fun z hz ↦ hDiso z hz.1)
  have hFgap_c : ∀ W ∈ B, (Fgap W).Countable := by
    intro W _
    refine countable_of_convex_isolated (fun x y z hx hy hxz hzy ↦ ?_) (fun z hz ↦ hDiso z hz.1)
    obtain ⟨a₁, b₁, ha₁, hb₁, hax, hxb⟩ := hx.2
    obtain ⟨a₂, b₂, ha₂, hb₂, hay, hyb⟩ := hy.2
    have ha : a₁ = a₂ := ha₁.unique ha₂
    subst ha
    have hb : b₁ = b₂ := hb₁.unique hb₂
    subst hb
    have haz : a₁.val < z := lt_of_lt_of_le hax hxz
    have hzb : z < b₁.val := lt_of_le_of_lt hzy hyb
    have hzD : z ∈ D := fun hzK ↦
      not_lt_of_ge (show b₁.val ≤ z from
        hb₁.2 (show (⟨z, hzK⟩ : K) ∈ {k : K | a₁.val < k.val} from haz)) hzb
    exact ⟨hzD, a₁, b₁, ha₁, hb₁, haz, hzb⟩
  have hDsub : D ⊆ Fleft ∪ Fright ∪ ⋃ W ∈ B, Fgap W := by
    intro p hpD
    by_cases hL : (K ∩ Iic p).Nonempty
    · by_cases hR : (K ∩ Ici p).Nonempty
      · obtain ⟨a, ⟨haK, hap⟩, hamax⟩ := (hKcomp.inter_right isClosed_Iic).exists_isGreatest hL
        obtain ⟨b, ⟨hbK, hpb⟩, hbmin⟩ := (hKcomp.inter_right isClosed_Ici).exists_isLeast hR
        have hap' : a < p := lt_of_le_of_ne hap fun h ↦ hpD (h ▸ haK)
        have hpb' : p < b := lt_of_le_of_ne hpb fun h ↦ hpD (h ▸ hbK)
        have hnoK : ∀ k ∈ K, k ≤ a ∨ b ≤ k := by
          intro k hkK
          have hkp_ne : k ≠ p := fun h ↦ hpD (h ▸ hkK)
          rcases lt_or_gt_of_ne hkp_ne with hkp | hpk
          · exact Or.inl (hamax ⟨hkK, hkp.le⟩)
          · exact Or.inr (hbmin ⟨hkK, hpk.le⟩)
        have hUo : IsOpen {k : K | k.val < b} := isOpen_Iio.preimage continuous_subtypeVal
        have haU : (⟨a, haK⟩ : K) ∈ {k : K | k.val < b} := hap'.trans hpb'
        obtain ⟨W, hWB, haW, hWU⟩ := hBbas.isOpen_iff.1 hUo ⟨a, haK⟩ haU
        refine Or.inr (mem_iUnion₂.2 ⟨W, hWB, hpD, ⟨a, haK⟩, ⟨b, hbK⟩, ?_, ?_, hap', hpb'⟩)
        · refine ⟨haW, fun k hkW ↦ ?_⟩
          rcases hnoK k.val k.property with hka | hbk
          · exact hka
          · exact False.elim (not_lt_of_ge hbk (hWU hkW))
        · refine ⟨hap'.trans hpb', fun k hk ↦ ?_⟩
          rcases hnoK k.val k.property with hka | hbk
          · exact False.elim (not_lt_of_ge hka hk)
          · exact hbk
      · rw [not_nonempty_iff_eq_empty] at hR
        refine Or.inl (Or.inr ⟨hpD, fun k hkK ↦ ?_⟩)
        by_contra hge
        have hmem : k ∈ K ∩ Ici p := ⟨hkK, le_of_not_gt hge⟩
        rw [hR] at hmem
        exact notMem_empty k hmem
    · rw [not_nonempty_iff_eq_empty] at hL
      refine Or.inl (Or.inl ⟨hpD, fun k hkK ↦ ?_⟩)
      by_contra hle
      have hmem : k ∈ K ∩ Iic p := ⟨hkK, le_of_not_gt hle⟩
      rw [hL] at hmem
      exact notMem_empty k hmem
  have hDc : D.Countable := ((hFleft_c.union hFright_c).union (hBc.biUnion hFgap_c)).mono hDsub
  have houter_sub : range (AlexandroffDuplicate.outer : (ℕ → Bool) → Space) ⊆ D := by
    rintro _ ⟨x, rfl⟩ ⟨y, hy⟩
    exact AlexandroffDuplicate.inner_ne_outer y x hy
  have houter_inj : Injective (AlexandroffDuplicate.outer : (ℕ → Bool) → Space) :=
    fun _ _ h ↦ AlexandroffDuplicate.outer_inj.1 h
  have hcnt : (Set.univ : Set (ℕ → Bool)).Countable :=
    countable_of_injective_of_countable_image houter_inj.injOn
      (by simpa only [image_univ] using hDc.mono houter_sub)
  exact batch2_not_countable_cantor (countable_univ_iff.1 hcnt)

/-- The Alexandroff duplicate of the Cantor set has cardinality at most `𝔠`. -/
theorem cardinalityAtMostContinuum : #Space ≤ 𝔠 := by
  have heq : Space ≃ (ℕ → Bool) × Bool := Equiv.refl _
  rw [Cardinal.mk_congr heq, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
  have h1 : #(ℕ → Bool) = 𝔠 := by simp
  have h2 : #Bool ≤ 𝔠 :=
    Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_continuum.le
  rw [h1]
  exact (mul_le_mul_right h2 𝔠).trans_eq (Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le)

/-- The Alexandroff duplicate of the Cantor set has weight at most `𝔠`. -/
theorem weightAtMostContinuum : WeightAtMostContinuum Space :=
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight cardinalityAtMostContinuum

/-- The Alexandroff duplicate of the Cantor set is not connected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace Space :=
  AlexandroffDuplicate.not_preconnectedSpace

end AlexandroffDuplicateCantor

/-! ### 3. Compact supercontinuum star (`OnePoint (WithDiscreteTopology (Set ℝ) × [0, 1))`) -/

namespace CompactSupercontinuumStar

/-- The locally compact metrizable base: `2^𝔠`-many disjoint copies of `[0, 1)`. -/
abbrev Base : Type := WithDiscreteTopology (Set ℝ) × Set.Ico (0 : ℝ) 1

/-- The compact supercontinuum star: one-point compactification of `2^𝔠`-many copies of
`[0, 1)`. -/
abbrev Space : Type := OnePoint Base

private instance instWeaklyLocallyCompactIco : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) where
  exists_compact_mem_nhds x := by
    have hxb : x.val < (x.val + 1) / 2 := by linarith [x.property.2]
    have hb1 : (x.val + 1) / 2 < 1 := by linarith [x.property.2]
    let K : Set (Set.Ico (0 : ℝ) 1) := {y | y.val ≤ (x.val + 1) / 2}
    have hKcomp : IsCompact K := by
      have himg : Subtype.val '' K = Icc (0 : ℝ) ((x.val + 1) / 2) := by
        ext r
        constructor
        · rintro ⟨y, hy, rfl⟩; exact ⟨y.property.1, hy⟩
        · rintro ⟨h0, hrb⟩; exact ⟨⟨r, h0, hrb.trans_lt hb1⟩, hrb, rfl⟩
      rw [IsInducing.subtypeVal.isCompact_iff, himg]
      exact isCompact_Icc
    have hKnhds : K ∈ 𝓝 x := by
      have hopen : IsOpen {y : Set.Ico (0 : ℝ) 1 | y.val < (x.val + 1) / 2} :=
        isOpen_lt continuous_subtypeVal continuous_const
      exact Filter.mem_of_superset (hopen.mem_nhds hxb) fun y (hy : y.val < _) ↦ le_of_lt hy
    exact ⟨K, hKcomp, hKnhds⟩

/-- The compact supercontinuum star is nonempty. -/
theorem nonempty : Nonempty Space := ⟨OnePoint.infty⟩

/-- The compact supercontinuum star is nontrivial. -/
theorem nontrivial : Nontrivial Space :=
  ⟨⟨OnePoint.infty,
    OnePoint.some ((WithTopology.equiv (Set ℝ) ⊥).symm ∅, ⟨0, le_rfl, zero_lt_one⟩),
    (OnePoint.coe_ne_infty _).symm⟩⟩

/-- The compact supercontinuum star is compact. -/
theorem compactSpace : CompactSpace Space := inferInstance

/-- The compact supercontinuum star is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- Helper: every compact subset of `Base` is bounded strictly below `1` on each spike `r`. -/
private theorem exists_upper_bound_on_spike {K : Set Base} (hK : IsCompact K)
    (r : WithDiscreteTopology (Set ℝ)) :
    ∃ c : ℝ, 0 < c ∧ c < 1 ∧ ∀ u : Set.Ico (0 : ℝ) 1, (r, u) ∈ K → u.val < c := by
  let S : Set ℝ := (fun p : Base ↦ p.2.val) ''
    (K ∩ ({r} ×ˢ (univ : Set (Set.Ico (0 : ℝ) 1))))
  have hScomp : IsCompact S := by
    have hcl : IsClosed (({r} : Set (WithDiscreteTopology (Set ℝ))) ×ˢ
        (univ : Set (Set.Ico (0 : ℝ) 1))) := (isClosed_discrete {r}).prod isClosed_univ
    exact (hK.inter_right hcl).image (continuous_subtypeVal.comp continuous_snd)
  rcases S.eq_empty_or_nonempty with hSemp | hSne
  · refine ⟨1 / 2, by norm_num, by norm_num, fun u hu ↦ ?_⟩
    have hmem : u.val ∈ S := ⟨(r, u), ⟨hu, rfl, trivial⟩, rfl⟩
    rw [hSemp] at hmem
    exact hmem.elim
  · obtain ⟨m, hmS, hmmax⟩ := hScomp.exists_isMaxOn hSne continuousOn_id
    obtain ⟨⟨r', u'⟩, -, rfl⟩ := hmS
    refine ⟨(u'.val + 1) / 2, by linarith [u'.property.1], by linarith [u'.property.2],
      fun u hu ↦ ?_⟩
    have hle : u.val ≤ u'.val := hmmax ⟨(r, u), ⟨hu, rfl, trivial⟩, rfl⟩
    linarith [u'.property.2]

/-- The radial path from `OnePoint.some (r, u)` to `∞` along spike `r`. -/
private def radialPath (r : WithDiscreteTopology (Set ℝ)) (u : Set.Ico (0 : ℝ) 1) :
    Path (OnePoint.some (r, u) : Space) OnePoint.infty where
  toFun := fun t ↦
    if h : t.val < 1 then
      OnePoint.some (r, (⟨(1 - t.val) * u.val + t.val,
        by nlinarith [t.property.1, t.property.2, u.property.1],
        by nlinarith [t.property.1, u.property.2]⟩ : Set.Ico (0 : ℝ) 1))
    else OnePoint.infty
  continuous_toFun := by
    rw [continuous_iff_continuousAt]
    intro t₀
    by_cases ht₀ : t₀.val < 1
    · let f : unitInterval → Base := fun t ↦
        (r, ⟨min ((1 - t.val) * u.val + t.val) ((1 + ((1 - t₀.val) * u.val + t₀.val)) / 2),
          le_min (by nlinarith [t.property.1, t.property.2, u.property.1])
            (by nlinarith [t₀.property.1, t₀.property.2, u.property.1]),
          (min_le_right _ _).trans_lt (by nlinarith [t₀.property.1, u.property.2])⟩)
      have hf_cont : Continuous (fun t ↦ (OnePoint.some (f t) : Space)) :=
        OnePoint.continuous_coe.comp (continuous_const.prodMk (Continuous.subtype_mk
          ((((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
            continuous_subtypeVal).min continuous_const) _))
      have hlt_mid : (1 - t₀.val) * u.val + t₀.val <
          (1 + ((1 - t₀.val) * u.val + t₀.val)) / 2 := by nlinarith [t₀.property.1, u.property.2]
      have hopen : IsOpen {t : unitInterval | t.val < 1 ∧
          (1 - t.val) * u.val + t.val < (1 + ((1 - t₀.val) * u.val + t₀.val)) / 2} :=
        (isOpen_lt continuous_subtypeVal continuous_const).inter
          (isOpen_lt (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
            continuous_subtypeVal) continuous_const)
      refine (hf_cont.continuousAt (x := t₀)).congr ?_
      refine Filter.mem_of_superset (hopen.mem_nhds ⟨ht₀, hlt_mid⟩) fun t ⟨ht1, htmid⟩ ↦ ?_
      change (OnePoint.some (f t) : Space) = (if h : t.val < 1 then _ else OnePoint.infty)
      rw [dite_eq_left ht1]
      exact congrArg OnePoint.some (Prod.ext rfl (Subtype.ext (min_eq_left htmid.le)))
    · have ht₀1 : t₀.val = 1 := le_antisymm t₀.property.2 (not_lt.1 ht₀)
      have hval : (if h : t₀.val < 1 then
          (OnePoint.some (r, (⟨(1 - t₀.val) * u.val + t₀.val,
            by nlinarith [t₀.property.1, t₀.property.2, u.property.1],
            by nlinarith [t₀.property.1, u.property.2]⟩ : Set.Ico (0 : ℝ) 1)) : Space)
          else OnePoint.infty) = OnePoint.infty := dite_eq_right ht₀
      rw [ContinuousAt, hval, Filter.tendsto_def]
      intro W hW
      obtain ⟨W₀, hW₀W, hW₀o, hinfW₀⟩ := mem_nhds_iff.1 hW
      let K : Set Base := ((OnePoint.some : Base → Space) ⁻¹' W₀)ᶜ
      have hKc : IsCompact K := ((OnePoint.isOpen_iff_of_mem hinfW₀).1 hW₀o).2
      obtain ⟨c, -, hc1, hcK⟩ := exists_upper_bound_on_spike hKc r
      have hopen : IsOpen {t : unitInterval | c < (1 - t.val) * u.val + t.val} :=
        isOpen_lt continuous_const (((continuous_const.sub continuous_subtypeVal).mul
          continuous_const).add continuous_subtypeVal)
      have ht₀mem : t₀ ∈ {t : unitInterval | c < (1 - t.val) * u.val + t.val} := by
        change c < (1 - t₀.val) * u.val + t₀.val
        rw [ht₀1]; linarith
      refine Filter.mem_of_superset (hopen.mem_nhds ht₀mem) fun t ht ↦ hW₀W ?_
      change (if h : t.val < 1 then _ else OnePoint.infty) ∈ W₀
      split_ifs with hlt
      · by_contra hnotW₀
        have hltc := hcK _ hnotW₀
        change (1 - t.val) * u.val + t.val < c at hltc
        exact lt_asymm ht hltc
      · exact hinfW₀
  source' := by
    have h0 : (0 : unitInterval).val < 1 := by norm_num
    rw [dite_eq_left h0]
    exact congrArg OnePoint.some (Prod.ext rfl (Subtype.ext (by simp)))
  target' := by
    have h1 : ¬((1 : unitInterval).val < 1) := by norm_num
    rw [dite_eq_right h1]

/-- The compact supercontinuum star is path-connected, hence preconnected. -/
theorem preconnectedSpace : PreconnectedSpace Space := by
  have hjoin : ∀ x : Space, Joined x OnePoint.infty := fun x ↦ by
    induction x using OnePoint.rec with
    | infty => exact Joined.refl _
    | coe p => exact ⟨radialPath p.1 p.2⟩
  have : PathConnectedSpace Space := ⟨nonempty, fun x y ↦ (hjoin x).trans (hjoin y).symm⟩
  infer_instance

/-- The compact supercontinuum star is Eberlein compact (`some (r, t) ↦ (1 - t) · e_r`,
`∞ ↦ 0`). -/
theorem eberleinCompactSpace : EberleinCompactSpace Space := by
  classical
  let toSetR : WithDiscreteTopology (Set ℝ) ≃ Set ℝ := WithTopology.equiv (Set ℝ) ⊥
  let e : Space → (Set ℝ → ℝ) := fun z γ ↦ match z with
    | OnePoint.infty => 0
    | OnePoint.some ⟨r, t⟩ => if toSetR r = γ then 1 - t.val else 0
  have he_cont : Continuous e := by
    refine continuous_pi fun γ ↦ ?_
    rw [continuous_iff_continuousAt]
    rintro (_ | ⟨r, t⟩)
    · change Tendsto (fun z ↦ e z γ) (𝓝 OnePoint.infty) (𝓝 (e OnePoint.infty γ))
      rw [tendsto_nhds]
      intro U hUo h0U
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hUo 0 h0U
      let J : Set (Set.Ico (0 : ℝ) 1) := {b | b.val ≤ 1 - ε / 2}
      have hJc : IsCompact J := by
        have hsub : Subtype.val '' J = Set.Icc 0 (1 - ε / 2) := by
          ext x
          simp only [J, mem_image, mem_ofPred_eq, mem_Icc, Subtype.exists, mem_Ico]
          constructor
          · rintro ⟨a, ⟨ha0, _⟩, ha1, rfl⟩; exact ⟨ha0, ha1⟩
          · rintro ⟨hx0, hx1⟩; exact ⟨x, ⟨hx0, by linarith⟩, hx1, rfl⟩
        rw [IsInducing.subtypeVal.isCompact_iff, hsub]
        exact isCompact_Icc
      let K : Set Base := ({toSetR.symm γ} : Set (WithDiscreteTopology (Set ℝ))) ×ˢ J
      have hKc : IsCompact K := isCompact_singleton.prod hJc
      let W : Set Space := (OnePoint.some '' K)ᶜ
      have hWo : IsOpen W := (hKc.image OnePoint.continuous_coe).isClosed.isOpen_compl
      have hWinf : (OnePoint.infty : Space) ∈ W := by
        rintro ⟨p, _, h⟩; exact OnePoint.coe_ne_infty p h
      refine Filter.mem_of_superset (hWo.mem_nhds hWinf) ?_
      rintro (_ | ⟨a, b⟩) hw
      · exact h0U
      · by_cases hαγ : toSetR a = γ
        · have ha_eq : a = toSetR.symm γ := by rw [← hαγ, Equiv.symm_apply_apply]
          have hgt : 1 - ε / 2 < b.val := by
            by_contra hle
            exact hw ⟨(a, b), ⟨ha_eq, not_lt.1 hle⟩, rfl⟩
          have hval : e (OnePoint.some (a, b)) γ = 1 - b.val := by simp only [e, hαγ, ite_true]
          change e (OnePoint.some (a, b)) γ ∈ U
          rw [hval]
          refine hball ?_
          rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos (by linarith [b.property.2])]
          linarith
        · have hval : e (OnePoint.some (a, b)) γ = 0 := by simp only [e, hαγ, ite_false]
          change e (OnePoint.some (a, b)) γ ∈ U
          rw [hval]
          exact h0U
    · have hcomp : ContinuousAt (fun p : Base ↦ e (OnePoint.some p) γ) (r, t) := by
        have hopenP : IsOpen (({r} : Set (WithDiscreteTopology (Set ℝ))) ×ˢ
            (Set.univ : Set (Set.Ico (0 : ℝ) 1))) :=
          (isOpen_discrete {r}).prod isOpen_univ
        have hev : (fun p : Base ↦ e (OnePoint.some p) γ) =ᶠ[𝓝 (r, t)]
            fun p ↦ if toSetR r = γ then 1 - p.snd.val else 0 := by
          filter_upwards [hopenP.mem_nhds ⟨rfl, trivial⟩] with ⟨a, b⟩ ⟨har, _⟩
          have ha : a = r := har
          rw [ha]
        refine ContinuousAt.congr ?_ hev.symm
        by_cases hrg : toSetR r = γ
        · simp only [hrg, ite_true]
          exact (continuous_const.sub (continuous_subtypeVal.comp continuous_snd)).continuousAt
        · simp only [hrg, ite_false]
          exact continuousAt_const
      exact (OnePoint.isOpenEmbedding_coe.continuousAt_iff (x := (r, t))).1 hcomp
  have he_inj : Injective e := by
    rintro (_ | ⟨r₁, t₁⟩) (_ | ⟨r₂, t₂⟩) h
    · rfl
    · have h0 := congrFun h (toSetR r₂)
      simp only [e, ite_true] at h0
      linarith [t₂.property.2]
    · have h0 := congrFun h (toSetR r₁)
      simp only [e, ite_true] at h0
      linarith [t₁.property.2]
    · have h1 := congrFun h (toSetR r₁)
      simp only [e, ite_true] at h1
      have hr : toSetR r₁ = toSetR r₂ := by
        by_contra hne
        simp only [Ne.symm hne, ite_false] at h1
        linarith [t₁.property.2]
      have hr' : r₁ = r₂ := toSetR.injective hr
      have ht : t₁ = t₂ := by
        simp only [hr.symm, ite_true] at h1
        exact Subtype.ext (by linarith)
      rw [hr', ht]
  have hc0 : ∀ (z : Space) (ε : ℝ), 0 < ε → {γ | ε ≤ |e z γ|}.Finite := by
    rintro (_ | ⟨r, t⟩) ε hε
    · refine finite_empty.subset fun γ hγ ↦ ?_
      have : ε ≤ |(0 : ℝ)| := hγ
      rw [abs_zero] at this
      exact False.elim (not_lt_of_ge this hε)
    · refine (finite_singleton (toSetR r)).subset fun γ hγ ↦ ?_
      by_contra hne
      have : ε ≤ |(0 : ℝ)| := by simpa only [mem_ofPred_eq, e, Ne.symm hne, ite_false] using hγ
      rw [abs_zero] at this
      exact not_lt_of_ge this hε
  exact ⟨⟨inferInstance, inferInstance, Set ℝ, e,
    (he_cont.isClosedEmbedding he_inj).isEmbedding, hc0⟩⟩

/-- Helper: every subspace of `CompactSupercontinuumStar` containing `∞` is paracompact. -/
private theorem subspace_paracompact_of_mem_infty (S : Set Space)
    (hinf : (OnePoint.infty : Space) ∈ S) : ParacompactSpace S := by
  classical
  have : RegularSpace S := inferInstance
  refine paracompactSpace_of_sigma_locallyFinite fun U hUo hUcov ↦ ?_
  have hmem_inf : (⟨OnePoint.infty, hinf⟩ : S) ∈ ⋃₀ U := by rw [hUcov]; trivial
  obtain ⟨u₀, hu₀U, hinf_u₀⟩ := mem_sUnion.1 hmem_inf
  obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.1 (hUo u₀ hu₀U)
  have hinfW : (OnePoint.infty : Space) ∈ W := by
    have : (⟨OnePoint.infty, hinf⟩ : S) ∈ Subtype.val ⁻¹' W := hWeq.symm ▸ hinf_u₀
    exact this
  have hKc : IsCompact (OnePoint.some ⁻¹' Wᶜ : Set Base) :=
    ((OnePoint.isOpen_iff_of_mem hinfW).1 hWo).2
  have hF_fin : (Prod.fst '' (OnePoint.some ⁻¹' Wᶜ : Set Base)).Finite :=
    (hKc.image continuous_fst).finite_of_discrete
  let F : Finset (WithDiscreteTopology (Set ℝ)) := hF_fin.toFinset
  let R : Set S := {s : S | ∃ r ∈ F, ∃ t : Set.Ico (0 : ℝ) 1, s.val = OnePoint.some (r, t)}
  have hrem_sub : u₀ᶜ ⊆ R := by
    rintro ⟨_ | ⟨r, t⟩, hs⟩ hnot
    · exact False.elim (hnot hinf_u₀)
    · have hnotW : OnePoint.some (r, t) ∉ W := fun hW ↦ hnot (by
        change (⟨OnePoint.some (r, t), hs⟩ : S) ∈ u₀
        rw [← hWeq]; exact hW)
      exact ⟨r, hF_fin.mem_toFinset.2 ⟨(r, t), hnotW, rfl⟩, t, rfl⟩
  let proj : R → (F × Set.Ico (0 : ℝ) 1) := fun x ↦
    ⟨⟨x.property.choose, x.property.choose_spec.1⟩, x.property.choose_spec.2.choose⟩
  have hproj_emb : IsEmbedding proj := by
    let back : (F × Set.Ico (0 : ℝ) 1) → Space := fun p ↦ OnePoint.some (p.fst.val, p.snd)
    have hback : back ∘ proj = fun x : R ↦ x.val.val := by
      funext x; exact x.property.choose_spec.2.choose_spec.symm
    have hemb_back : IsEmbedding back :=
      OnePoint.isOpenEmbedding_coe.isEmbedding.comp
        (IsEmbedding.subtypeVal.prodMap IsEmbedding.id)
    exact hemb_back.of_comp_iff.1 (by rw [hback]; exact IsEmbedding.subtypeVal.comp .subtypeVal)
  have : SecondCountableTopology R := hproj_emb.isInducing.secondCountableTopology
  have : LindelofSpace R := inferInstance
  have hR_lin : IsLindelof R := isLindelof_iff_lindelofSpace.2 inferInstance
  obtain ⟨Usub, hUsub_sub, hUsub_c, hUsub_cov⟩ :=
    hR_lin.elim_countable_subcover_image (c := id) hUo (by
      simpa only [id_eq, ← sUnion_eq_biUnion, hUcov] using subset_univ R)
  have hUsub_cov' : R ⊆ ⋃₀ Usub := by
    simpa only [id_eq, ← sUnion_eq_biUnion] using hUsub_cov
  let Usub' : Set (Set S) := insert u₀ Usub
  have hUsub'_c : Usub'.Countable := hUsub_c.insert u₀
  have hUsub'_ne : Usub'.Nonempty := ⟨u₀, mem_insert _ _⟩
  let V : ℕ → Set (Set S) := fun n ↦ {((hUsub'_c.exists_surjective hUsub'_ne).choose n).val}
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · intro n v hv
    rw [mem_singleton_iff.1 hv]
    rcases mem_insert_iff.1 ((hUsub'_c.exists_surjective hUsub'_ne).choose n).property with
      hmem0 | hmem'
    · rw [hmem0]; exact hUo u₀ hu₀U
    · exact hUo _ (hUsub_sub hmem')
  · ext s
    simp only [mem_iUnion, mem_sUnion, mem_univ, iff_true]
    by_cases hs0 : s ∈ u₀
    · obtain ⟨n, hn⟩ := (hUsub'_c.exists_surjective hUsub'_ne).choose_spec ⟨u₀, mem_insert _ _⟩
      exact ⟨n, u₀, by simp [V, congrArg Subtype.val hn], hs0⟩
    · obtain ⟨u, huUsub, hsu⟩ := mem_sUnion.1 (hUsub_cov' (hrem_sub hs0))
      obtain ⟨n, hn⟩ := (hUsub'_c.exists_surjective hUsub'_ne).choose_spec
        ⟨u, mem_insert_of_mem _ huUsub⟩
      exact ⟨n, u, by simp [V, congrArg Subtype.val hn], hsu⟩
  · intro n _
    refine ⟨Set.univ, Filter.univ_mem, ?_⟩
    exact ((Set.finite_singleton
      (((hUsub'_c.exists_surjective hUsub'_ne).choose n).val)).preimage
      Subtype.val_injective.injOn).subset fun v _ ↦ by
        change v.val = ((hUsub'_c.exists_surjective hUsub'_ne).choose n).val
        exact v.property
  · intro n v hv
    rw [mem_singleton_iff.1 hv]
    rcases mem_insert_iff.1 ((hUsub'_c.exists_surjective hUsub'_ne).choose n).property with
      hmem0 | hmem'
    · rw [hmem0]; exact ⟨u₀, hu₀U, Subset.rfl⟩
    · exact ⟨_, hUsub_sub hmem', Subset.rfl⟩

/-- Helper: every subspace of `CompactSupercontinuumStar` avoiding `∞` is paracompact. -/
private theorem subspace_paracompact_of_notMem_infty (S : Set Space)
    (hinf : (OnePoint.infty : Space) ∉ S) : ParacompactSpace S := by
  classical
  have : RegularSpace S := inferInstance
  refine paracompactSpace_of_sigma_locallyFinite fun U hUo hUcov ↦ ?_
  let ray : WithDiscreteTopology (Set ℝ) → Set S := fun r ↦
    {s : S | ∃ t : Set.Ico (0 : ℝ) 1, s.val = OnePoint.some (r, t)}
  have hray_open : ∀ r, IsOpen (ray r) := fun r ↦ by
    rw [isOpen_induced_iff]
    refine ⟨OnePoint.some '' (({r} : Set (WithDiscreteTopology (Set ℝ))) ×ˢ Set.univ),
      OnePoint.isOpenEmbedding_coe.isOpenMap _ ((isOpen_discrete {r}).prod isOpen_univ), ?_⟩
    ext ⟨z, hs⟩
    cases z with
    | none =>
      simp only [ray, mem_preimage, mem_ofPred_eq]
      constructor
      · rintro ⟨p, _, h⟩; exact False.elim (OnePoint.coe_ne_infty p h)
      · rintro ⟨t, h⟩; exact False.elim (OnePoint.coe_ne_infty _ h.symm)
    | some p =>
      rcases p with ⟨a, b⟩
      simp only [ray, mem_preimage, mem_ofPred_eq]
      constructor
      · rintro ⟨⟨c, d⟩, ⟨hcr, _⟩, h⟩
        have h' := Prod.mk.inj (OnePoint.coe_injective h)
        have hcr' : c = r := hcr
        exact ⟨b, congrArg OnePoint.some (Prod.ext (h'.1.symm.trans hcr') rfl)⟩
      · rintro ⟨t, h⟩
        have h' := Prod.mk.inj (OnePoint.coe_injective h)
        exact ⟨(r, t), ⟨rfl, trivial⟩, congrArg OnePoint.some (Prod.ext h'.1.symm h'.2.symm)⟩
  have hray_lin : ∀ r, IsLindelof (ray r) := fun r ↦ by
    let proj : ray r → Set.Ico (0 : ℝ) 1 := fun x ↦ x.property.choose
    have hproj_emb : IsEmbedding proj := by
      have hback : (fun t : Set.Ico (0 : ℝ) 1 ↦ OnePoint.some (r, t)) ∘ proj =
          fun x : ray r ↦ x.val.val := by
        funext x; exact x.property.choose_spec.symm
      have hemb_back : IsEmbedding (fun t : Set.Ico (0 : ℝ) 1 ↦ OnePoint.some (r, t)) :=
        OnePoint.isOpenEmbedding_coe.isEmbedding.comp (CompactHausdorff.isEmbedding_prodMkRight r)
      exact hemb_back.of_comp_iff.1 (by rw [hback]; exact IsEmbedding.subtypeVal.comp .subtypeVal)
    have : SecondCountableTopology (ray r) := hproj_emb.isInducing.secondCountableTopology
    have : LindelofSpace (ray r) := inferInstance
    exact isLindelof_iff_lindelofSpace.2 inferInstance
  let subCover := fun r ↦ (hray_lin r).elim_countable_subcover_image (c := id) hUo
    (by simpa only [id_eq, ← sUnion_eq_biUnion, hUcov] using subset_univ (ray r))
  have hSubNe : ∀ r, (ray r).Nonempty → (subCover r).choose.Nonempty := fun r ⟨s, hs⟩ ↦ by
    obtain ⟨u, hu, _⟩ := mem_iUnion₂.1 ((subCover r).choose_spec.2.2 hs)
    exact ⟨u, hu⟩
  let pick (r : WithDiscreteTopology (Set ℝ)) (hne : (ray r).Nonempty) (n : ℕ) : Set S :=
    (((subCover r).choose_spec.2.1.exists_surjective (hSubNe r hne)).choose n).val
  let V : ℕ → Set (Set S) := fun n ↦
    {W | ∃ r : WithDiscreteTopology (Set ℝ), ∃ hne : (ray r).Nonempty, W = ray r ∩ pick r hne n}
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · rintro n _ ⟨r, hne, rfl⟩
    exact (hray_open r).inter (hUo _ ((subCover r).choose_spec.1
      (((subCover r).choose_spec.2.1.exists_surjective (hSubNe r hne)).choose n).property))
  · ext s
    simp only [mem_iUnion, mem_sUnion, mem_univ, iff_true]
    rcases s with ⟨z, hs⟩
    cases z with
    | none => exact False.elim (hinf hs)
    | some p =>
      rcases p with ⟨r, t⟩
      have hsr : (⟨OnePoint.some (r, t), hs⟩ : S) ∈ ray r := ⟨t, rfl⟩
      have hne : (ray r).Nonempty := ⟨_, hsr⟩
      obtain ⟨u, hu, hsu⟩ := mem_iUnion₂.1 ((subCover r).choose_spec.2.2 hsr)
      obtain ⟨n, hn⟩ :=
        ((subCover r).choose_spec.2.1.exists_surjective (hSubNe r hne)).choose_spec ⟨u, hu⟩
      refine ⟨n, ray r ∩ u, ⟨r, hne, ?_⟩, ⟨hsr, hsu⟩⟩
      have hpeq : pick r hne n = u := congrArg Subtype.val hn
      rw [hpeq]
  · intro n s
    rcases s with ⟨z, hs⟩
    cases z with
    | none => exact False.elim (hinf hs)
    | some p =>
      rcases p with ⟨r, t⟩
      refine ⟨ray r, (hray_open r).mem_nhds ⟨t, rfl⟩, ?_⟩
      have hsub : {v : V n | (v.val ∩ ray r).Nonempty} ⊆
          {v : V n | ∃ hne : (ray r).Nonempty, v.val = ray r ∩ pick r hne n} := by
        rintro ⟨W, r', hne', rfl⟩ ⟨⟨z', _⟩, ⟨⟨_, heq1⟩, _⟩, ⟨_, heq2⟩⟩
        have hrr' : r' = r :=
          (Prod.mk.inj (OnePoint.coe_injective (heq1.symm.trans heq2))).1
        subst hrr'
        exact ⟨hne', rfl⟩
      refine Set.Finite.subset ?_ hsub
      have hfin_set :
          {W : Set S | ∃ hne : (ray r).Nonempty, W = ray r ∩ pick r hne n}.Finite := by
        by_cases hne : (ray r).Nonempty
        · refine (Set.finite_singleton (ray r ∩ pick r hne n)).subset ?_
          rintro W ⟨_, rfl⟩; rfl
        · exact finite_empty.subset fun W ⟨h, _⟩ ↦ hne h
      exact hfin_set.preimage Subtype.val_injective.injOn
  · rintro n _ ⟨r, hne, rfl⟩
    exact ⟨pick r hne n, (subCover r).choose_spec.1
      (((subCover r).choose_spec.2.1.exists_surjective (hSubNe r hne)).choose n).property,
      inter_subset_right⟩

/-- The compact supercontinuum star is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace Space := ⟨fun S ↦ by
  by_cases hinf : (OnePoint.infty : Space) ∈ S
  · exact subspace_paracompact_of_mem_infty S hinf
  · exact subspace_paracompact_of_notMem_infty S hinf⟩

/-- The compact supercontinuum star does not have weight at most `𝔠`: its `2^𝔠` pairwise disjoint
open spikes require at least `2^𝔠` basis elements. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Space := by
  classical
  rintro ⟨⟨B, hB, hBc⟩⟩
  let toSetR : WithDiscreteTopology (Set ℝ) ≃ Set ℝ := WithTopology.equiv (Set ℝ) ⊥
  let pt : Set ℝ → Space := fun s ↦
    OnePoint.some (toSetR.symm s, ⟨0, left_mem_Ico.2 zero_lt_one⟩)
  let U : Set ℝ → Set Space := fun s ↦
    OnePoint.some '' (({toSetR.symm s} : Set (WithDiscreteTopology (Set ℝ))) ×ˢ Set.univ)
  have hpick : ∀ s : Set ℝ, ∃ b : B, pt s ∈ b.val ∧ b.val ⊆ U s := fun s ↦ by
    have hUo : IsOpen (U s) :=
      OnePoint.isOpenEmbedding_coe.isOpenMap _ ((isOpen_discrete {toSetR.symm s}).prod isOpen_univ)
    obtain ⟨V, hVB, hptV, hVU⟩ := hB.isOpen_iff.1 hUo (pt s)
      ⟨(toSetR.symm s, ⟨0, left_mem_Ico.2 zero_lt_one⟩), ⟨rfl, trivial⟩, rfl⟩
    exact ⟨⟨V, hVB⟩, hptV, hVU⟩
  choose b hbmem hbsub using hpick
  have hbinj : Injective b := by
    intro s₁ s₂ heq
    have hmem : pt s₁ ∈ U s₂ := hbsub s₂ (heq ▸ hbmem s₁)
    obtain ⟨⟨a, _⟩, ⟨ha, _⟩, hpt⟩ := hmem
    have h1 : a = toSetR.symm s₁ := (Prod.mk.inj (OnePoint.coe_injective hpt)).1
    exact toSetR.symm.injective (h1.symm.trans ha)
  exact batch2_not_mk_set_real_le_continuum ((Cardinal.mk_le_of_injective hbinj).trans hBc)

/-- The compact supercontinuum star has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum : ¬(#Space ≤ 𝔠) := fun hle ↦ by
  let toSetR : WithDiscreteTopology (Set ℝ) ≃ Set ℝ := WithTopology.equiv (Set ℝ) ⊥
  let emb : Set ℝ → Space := fun s ↦
    OnePoint.some (toSetR.symm s, ⟨0, left_mem_Ico.2 zero_lt_one⟩)
  have hemb_inj : Injective emb := fun s₁ s₂ h ↦
    toSetR.symm.injective (Prod.mk.inj (OnePoint.coe_injective h)).1
  exact batch2_not_mk_set_real_le_continuum ((Cardinal.mk_le_of_injective hemb_inj).trans hle)

/-- The compact supercontinuum star is not first countable (at `∞`). -/
theorem not_firstCountableTopology : ¬FirstCountableTopology Space := fun _ ↦ by
  let toSetR : WithDiscreteTopology (Set ℝ) ≃ Set ℝ := WithTopology.equiv (Set ℝ) ⊥
  obtain ⟨S, hS_bas, _⟩ := Filter.exists_antitone_basis (𝓝 (OnePoint.infty : Space))
  have hfin : ∀ n : ℕ, ∃ F : Finset (Set ℝ),
      ∀ s : Set ℝ, s ∉ F →
        OnePoint.some (toSetR.symm s, ⟨0, left_mem_Ico.2 zero_lt_one⟩) ∈ S n := by
    intro n
    obtain ⟨U, hUS, hUo, hinfU⟩ := mem_nhds_iff.1 (hS_bas.mem_of_mem (i := n) trivial)
    have hKc : IsCompact ((OnePoint.some : Base → Space) ⁻¹' Uᶜ) :=
      ((OnePoint.isOpen_iff_of_mem hinfU).1 hUo).2
    have hfin_set : (toSetR '' (Prod.fst '' ((OnePoint.some : Base → Space) ⁻¹' Uᶜ))).Finite :=
      ((hKc.image continuous_fst).finite_of_discrete).image toSetR
    refine ⟨hfin_set.toFinset, fun s hs ↦ hUS ?_⟩
    by_contra hnot
    refine hs (hfin_set.mem_toFinset.2 ⟨toSetR.symm s,
      ⟨(toSetR.symm s, ⟨0, left_mem_Ico.2 zero_lt_one⟩), hnot, rfl⟩, Equiv.apply_symm_apply _ _⟩)
  choose F hF using hfin
  have hUc : (⋃ n : ℕ, (F n : Set (Set ℝ))).Countable :=
    countable_iUnion fun n ↦ (F n).countable_toSet
  have hne : ((⋃ n : ℕ, (F n : Set (Set ℝ)))ᶜ).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hemp
    exact batch2_not_countable_set_real (Set.countable_univ_iff.1 (hemp ▸ hUc))
  obtain ⟨s, hs⟩ := hne
  let p : Base := (toSetR.symm s, ⟨0, left_mem_Ico.2 zero_lt_one⟩)
  let W : Set Space := ({OnePoint.some p})ᶜ
  have hWo : IsOpen W := isClosed_singleton.isOpen_compl
  have hWinf : (OnePoint.infty : Space) ∈ W := fun h ↦ OnePoint.coe_ne_infty p h.symm
  obtain ⟨n, _, hnW⟩ := hS_bas.mem_iff.1 (hWo.mem_nhds hWinf)
  have hsFn : s ∉ F n := fun h ↦ hs (mem_iUnion.2 ⟨n, h⟩)
  exact hnW (hF n s hsFn) rfl

/-- The compact supercontinuum star does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := fun hccc ↦ by
  let toSetR : WithDiscreteTopology (Set ℝ) ≃ Set ℝ := WithTopology.equiv (Set ℝ) ⊥
  let U : Set ℝ → Set Space := fun s ↦
    OnePoint.some '' (({toSetR.symm s} : Set (WithDiscreteTopology (Set ℝ))) ×ˢ Set.univ)
  have hU_inj : Injective U := by
    intro s₁ s₂ h
    have hmem : OnePoint.some (toSetR.symm s₁, ⟨0, left_mem_Ico.2 zero_lt_one⟩) ∈ U s₂ := by
      rw [← h]
      exact ⟨(toSetR.symm s₁, ⟨0, left_mem_Ico.2 zero_lt_one⟩), ⟨rfl, trivial⟩, rfl⟩
    obtain ⟨⟨a, _⟩, ⟨ha, _⟩, heq⟩ := hmem
    exact toSetR.symm.injective ((Prod.mk.inj (OnePoint.coe_injective heq)).1.symm.trans ha)
  have hS_c : (range U).Countable := by
    refine hccc (range U) ?_ ?_
    · rintro _ ⟨s, rfl⟩
      refine ⟨OnePoint.isOpenEmbedding_coe.isOpenMap _
          ((isOpen_discrete {toSetR.symm s}).prod isOpen_univ),
        ⟨OnePoint.some (toSetR.symm s, ⟨0, left_mem_Ico.2 zero_lt_one⟩),
          ⟨(toSetR.symm s, ⟨0, left_mem_Ico.2 zero_lt_one⟩), ⟨rfl, trivial⟩, rfl⟩⟩⟩
    · rintro _ ⟨s₁, rfl⟩ _ ⟨s₂, rfl⟩ hne
      rw [Function.onFun, id_eq, id_eq, disjoint_left]
      rintro _ ⟨⟨a, _⟩, ⟨ha, _⟩, rfl⟩ ⟨⟨c, _⟩, ⟨hc, _⟩, heq⟩
      have hac : c = a := (Prod.mk.inj (OnePoint.coe_injective heq)).1
      exact hne (congrArg U (toSetR.symm.injective (ha.symm.trans (hac.symm.trans hc))))
  have hU_univ : (Set.univ : Set (Set ℝ)).Countable := by
    simpa only [preimage_range] using hS_c.preimage hU_inj
  exact batch2_not_countable_set_real (Set.countable_univ_iff.1 hU_univ)

/-- The compact supercontinuum star is not scattered (it is connected, Hausdorff, and
nontrivial). -/
theorem not_scatteredSpace : ¬ScatteredSpace Space := fun h ↦ by
  have : ScatteredSpace Space := h
  have : TotallyDisconnectedSpace Space := inferInstance
  have : Nontrivial Space := nontrivial
  exact not_preconnectedSpace_of_nontrivial preconnectedSpace

/-- The compact supercontinuum star is not zero-dimensional (it is connected, Hausdorff, and
nontrivial). -/
theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace Space := fun h ↦ by
  have : ZeroDimensionalSpace Space := h
  have : TotallyDisconnectedSpace Space := inferInstance
  have : Nontrivial Space := nontrivial
  exact not_preconnectedSpace_of_nontrivial preconnectedSpace

end CompactSupercontinuumStar

/-! ### 4. High-weight connected compact F-space (`β([0, ∞) × [0, 1]^{2^𝔠}) \ base`) -/

namespace BetaHalfLineHighWeightRemainder

/-- The σ-compact locally compact product `[0, ∞) × [0, 1]^{2^𝔠}` in `Type`. -/
abbrev HalfProd : Type := Set.Ici (0 : ℝ) × (Set ℝ → unitInterval)

/-- The compact bounded initial cylinder `[0, r] × [0, 1]^{2^𝔠}` in `HalfProd`. -/
private def boundedSeg (r : ℝ) : Set HalfProd := {p : HalfProd | p.1.val ≤ r}

private theorem isCompact_boundedSeg (r : ℝ) : IsCompact (boundedSeg r) := by
  have hEq : boundedSeg r =
      (Subtype.val ⁻¹' Icc (0 : ℝ) r : Set (Set.Ici (0 : ℝ))) ×ˢ
        (Set.univ : Set (Set ℝ → unitInterval)) := by
    ext p
    simp only [boundedSeg, mem_ofPred_eq, mem_prod, mem_preimage, mem_Icc, mem_univ, and_true]
    exact ⟨fun h ↦ ⟨p.1.property, h⟩, fun h ↦ h.2⟩
  rw [hEq]
  exact (isClosed_Ici.isClosedEmbedding_subtypeVal.isCompact_preimage isCompact_Icc).prod
    isCompact_univ

/-- `HalfProd` is σ-compact. -/
private instance instSigmaCompactSpaceHalfProd : SigmaCompactSpace HalfProd where
  isSigmaCompact_univ := ⟨fun n : ℕ ↦ boundedSeg (n : ℝ), fun n ↦ isCompact_boundedSeg n, by
    ext p
    simp only [mem_iUnion, boundedSeg, mem_ofPred_eq, mem_univ, iff_true]
    exact exists_nat_ge p.1.val⟩

/-- `HalfProd` is normal (being regular and σ-compact, hence Lindelöf and paracompact). -/
private instance instNormalSpaceHalfProd : NormalSpace HalfProd := by
  have : ParacompactSpace HalfProd := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact normalSpace_of_paracompactSpace_of_regularSpace

/-- Helper: cutoff function on `HalfProd` equal to `0` at `x` and `1` when `p.1 ≥ x.1 + 1`. -/
private def cutoff (x : HalfProd) (p : HalfProd) : I :=
  Set.projIcc (0 : ℝ) 1 zero_le_one (p.1.val - x.1.val)

private theorem continuous_cutoff (x : HalfProd) : Continuous (cutoff x) :=
  continuous_projIcc.comp ((continuous_subtypeVal.comp continuous_fst).sub continuous_const)

/-- `range stoneCechUnit` is open in `StoneCech HalfProd`. -/
theorem isOpen_range_stoneCechUnit :
    IsOpen (range (stoneCechUnit : HalfProd → StoneCech HalfProd)) := by
  rw [isOpen_iff_forall_mem_open]
  rintro _ ⟨x, rfl⟩
  let Φ : StoneCech HalfProd → I := stoneCechExtend (continuous_cutoff x)
  have hΦ : Continuous Φ := continuous_stoneCechExtend (continuous_cutoff x)
  let W : Set (StoneCech HalfProd) := {z | (Φ z : ℝ) < 1}
  have hWo : IsOpen W := isOpen_lt (continuous_subtypeVal.comp hΦ) continuous_const
  have hxW : stoneCechUnit x ∈ W := by
    change ((stoneCechExtend (continuous_cutoff x) (stoneCechUnit x) : I) : ℝ) < 1
    rw [stoneCechExtend_stoneCechUnit]
    change (Set.projIcc (0 : ℝ) 1 zero_le_one (x.1.val - x.1.val) : ℝ) < 1
    rw [sub_self, Set.projIcc_left]
    exact zero_lt_one
  refine ⟨W, ?_, hWo, hxW⟩
  intro z hzW
  have hKclosed : IsClosed (stoneCechUnit '' boundedSeg (x.1.val + 1)) :=
    ((isCompact_boundedSeg (x.1.val + 1)).image continuous_stoneCechUnit).isClosed
  suffices hzK : z ∈ stoneCechUnit '' boundedSeg (x.1.val + 1) by
    rcases hzK with ⟨p, _, rfl⟩
    exact ⟨p, rfl⟩
  rw [← hKclosed.closure_eq, mem_closure_iff]
  intro U hUo hzU
  obtain ⟨_, ⟨hpU, hpW⟩, ⟨p, rfl⟩⟩ := denseRange_stoneCechUnit.inter_open_nonempty (U ∩ W)
    (hUo.inter hWo) ⟨z, hzU, hzW⟩
  refine ⟨stoneCechUnit p, hpU, p, ?_, rfl⟩
  change p.1.val ≤ x.1.val + 1
  by_contra hgt
  have hle : (1 : ℝ) ≤ p.1.val - x.1.val := by linarith
  have hval : (Φ (stoneCechUnit p) : ℝ) = 1 := by
    change ((stoneCechExtend (continuous_cutoff x) (stoneCechUnit p) : I) : ℝ) = 1
    rw [stoneCechExtend_stoneCechUnit]
    change (Set.projIcc (0 : ℝ) 1 zero_le_one (p.1.val - x.1.val) : ℝ) = 1
    rw [Set.projIcc_of_right_le zero_le_one hle]
  have hlt : (Φ (stoneCechUnit p) : ℝ) < 1 := hpW
  linarith

/-- The Stone–Čech remainder `β([0, ∞) × [0, 1]^{2^𝔠}) \ ([0, ∞) × [0, 1]^{2^𝔠})` in `Type`. -/
abbrev Space : Type := ↥((range (stoneCechUnit : HalfProd → StoneCech HalfProd))ᶜ)

/-- `Space` is compact. -/
instance instCompactSpaceSpace : CompactSpace Space :=
  isCompact_iff_compactSpace.1 isOpen_range_stoneCechUnit.isClosed_compl.isCompact

/-- `Space` is compact. -/
theorem compactSpace : CompactSpace Space := inferInstance

/-- `Space` is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- Helper: tail closures `K n := closure (stoneCechUnit '' {p | n ≤ p.1})` in
`StoneCech HalfProd`. -/
private def tailHull (n : ℕ) : Set (StoneCech HalfProd) :=
  closure (stoneCechUnit '' {p : HalfProd | (n : ℝ) ≤ p.1.val})

/-- The remainder `(range stoneCechUnit)ᶜ` equals `⋂ n, tailHull n`. -/
private theorem compl_range_eq_iInter_tailHull :
    (range (stoneCechUnit : HalfProd → StoneCech HalfProd))ᶜ = ⋂ n : ℕ, tailHull n := by
  ext z
  simp only [mem_compl_iff, mem_iInter]
  constructor
  · intro hz n
    rw [tailHull, mem_closure_iff]
    intro U hUo hzU
    have hKclosed : IsClosed (stoneCechUnit '' boundedSeg (n : ℝ)) :=
      ((isCompact_boundedSeg (n : ℝ)).image continuous_stoneCechUnit).isClosed
    have hzK : z ∉ stoneCechUnit '' boundedSeg (n : ℝ) := fun ⟨p, _, hp⟩ ↦ hz ⟨p, hp⟩
    obtain ⟨_, ⟨hpU, hpK⟩, ⟨p, rfl⟩⟩ := denseRange_stoneCechUnit.inter_open_nonempty
      (U ∩ (stoneCechUnit '' boundedSeg (n : ℝ))ᶜ) (hUo.inter hKclosed.isOpen_compl) ⟨z, hzU, hzK⟩
    refine ⟨stoneCechUnit p, hpU, p, ?_, rfl⟩
    change (n : ℝ) ≤ p.1.val
    by_contra hlt
    exact hpK ⟨p, le_of_not_ge hlt, rfl⟩
  · rintro hz ⟨x, rfl⟩
    obtain ⟨N, hN⟩ := exists_nat_ge (x.1.val + 1)
    let Φ : StoneCech HalfProd → I := stoneCechExtend (continuous_cutoff x)
    have hΦ : Continuous Φ := continuous_stoneCechExtend (continuous_cutoff x)
    let W : Set (StoneCech HalfProd) := {w | (Φ w : ℝ) < 1}
    have hWo : IsOpen W := isOpen_lt (continuous_subtypeVal.comp hΦ) continuous_const
    have hxW : stoneCechUnit x ∈ W := by
      change ((stoneCechExtend (continuous_cutoff x) (stoneCechUnit x) : I) : ℝ) < 1
      rw [stoneCechExtend_stoneCechUnit]
      change (Set.projIcc (0 : ℝ) 1 zero_le_one (x.1.val - x.1.val) : ℝ) < 1
      rw [sub_self, Set.projIcc_left]
      exact zero_lt_one
    obtain ⟨_, hW, ⟨p, hpN, rfl⟩⟩ := mem_closure_iff.1 (hz N) W hWo hxW
    have hpN' : (N : ℝ) ≤ p.1.val := hpN
    have hle : (1 : ℝ) ≤ p.1.val - x.1.val := by linarith
    have hval : (Φ (stoneCechUnit p) : ℝ) = 1 := by
      change ((stoneCechExtend (continuous_cutoff x) (stoneCechUnit p) : I) : ℝ) = 1
      rw [stoneCechExtend_stoneCechUnit]
      change (Set.projIcc (0 : ℝ) 1 zero_le_one (p.1.val - x.1.val) : ℝ) = 1
      rw [Set.projIcc_of_right_le zero_le_one hle]
    have hlt : (Φ (stoneCechUnit p) : ℝ) < 1 := hW
    linarith

/-- Every `tailHull n` is preconnected. -/
private theorem isPreconnected_tailHull (n : ℕ) : IsPreconnected (tailHull n) := by
  let g : ℝ → Set.Ici (0 : ℝ) := fun r ↦ ⟨max r 0, le_max_right _ _⟩
  have hg : Continuous g := (continuous_id.max continuous_const).subtype_mk _
  have himg : g '' Ici (n : ℝ) = {t : Set.Ici (0 : ℝ) | (n : ℝ) ≤ t.val} := by
    ext t
    constructor
    · rintro ⟨r, hr, rfl⟩; exact (le_max_left r 0).trans' hr
    · intro ht; exact ⟨t.val, ht, Subtype.ext (max_eq_left t.property)⟩
  have hpre1 : IsPreconnected ({t : Set.Ici (0 : ℝ) | (n : ℝ) ≤ t.val}) := by
    rw [← himg]
    exact isPreconnected_Ici.image g hg.continuousOn
  have hEq : {p : HalfProd | (n : ℝ) ≤ p.1.val} =
      {t : Set.Ici (0 : ℝ) | (n : ℝ) ≤ t.val} ×ˢ (Set.univ : Set (Set ℝ → unitInterval)) := by
    ext p; simp
  have hpre : IsPreconnected {p : HalfProd | (n : ℝ) ≤ p.1.val} := by
    rw [hEq]
    exact hpre1.prod isPreconnected_univ
  exact (hpre.image stoneCechUnit continuous_stoneCechUnit.continuousOn).closure

/-- `Space` is preconnected (decreasing intersection of compact connected sets). -/
theorem preconnectedSpace : PreconnectedSpace Space := by
  rw [preconnectedSpace_iff_clopen]
  intro S hSclopen
  by_contra hneither
  push Not at hneither
  obtain ⟨hSne, hSnu⟩ := hneither
  have hAne : (Subtype.val '' S : Set (StoneCech HalfProd)).Nonempty := hSne.image _
  have hBne : (Subtype.val '' Sᶜ : Set (StoneCech HalfProd)).Nonempty :=
    (Set.nonempty_compl.2 hSnu).image _
  have hAcl : IsClosed (Subtype.val '' S : Set (StoneCech HalfProd)) :=
    (isOpen_range_stoneCechUnit.isClosed_compl.isClosedEmbedding_subtypeVal).isClosedMap _
      hSclopen.isClosed
  have hBcl : IsClosed (Subtype.val '' Sᶜ : Set (StoneCech HalfProd)) :=
    (isOpen_range_stoneCechUnit.isClosed_compl.isClosedEmbedding_subtypeVal).isClosedMap _
      hSclopen.isOpen.isClosed_compl
  have hABdisj : Disjoint (Subtype.val '' S : Set (StoneCech HalfProd)) (Subtype.val '' Sᶜ) :=
    (disjoint_compl_right).image Subtype.val_injective.injOn (subset_univ _) (subset_univ _)
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUVdisj⟩ := normal_separation hAcl hBcl hABdisj
  have hunion : (⋂ n : ℕ, tailHull n) ⊆ U ∪ V := by
    rw [← compl_range_eq_iInter_tailHull]
    intro z hz
    by_cases hmem : (⟨z, hz⟩ : Space) ∈ S
    · exact Or.inl (hAU ⟨⟨z, hz⟩, hmem, rfl⟩)
    · exact Or.inr (hBV ⟨⟨z, hz⟩, hmem, rfl⟩)
  have hanti : Antitone fun n : ℕ ↦ tailHull n \ (U ∪ V) := by
    intro m n hmn
    refine sdiff_subset_sdiff (closure_mono (image_mono ?_)) Subset.rfl
    intro p hp
    change (n : ℝ) ≤ p.1.val at hp
    exact le_trans (Nat.cast_le.2 hmn) hp
  have hex : ∃ n : ℕ, tailHull n \ (U ∪ V) = ∅ := by
    by_contra hall
    push Not at hall
    obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ tailHull n \ (U ∪ V)) (fun n ↦ hanti (Nat.le_succ n))
      hall (isClosed_closure.sdiff (hUo.union hVo)).isCompact
      (fun n ↦ isClosed_closure.sdiff (hUo.union hVo))
    exact (mem_iInter.1 hz 0).2 (hunion (mem_iInter.2 fun n ↦ (mem_iInter.1 hz n).1))
  obtain ⟨N, hN⟩ := hex
  have hKNsub : tailHull N ⊆ U ∪ V := Set.sdiff_eq_empty.1 hN
  have hsubA : Subtype.val '' S ⊆ tailHull N := by
    rintro _ ⟨x, _, rfl⟩
    exact mem_iInter.1 (compl_range_eq_iInter_tailHull ▸ x.property) N
  have hsubB : Subtype.val '' Sᶜ ⊆ tailHull N := by
    rintro _ ⟨x, _, rfl⟩
    exact mem_iInter.1 (compl_range_eq_iInter_tailHull ▸ x.property) N
  obtain ⟨z, _, hzU, hzV⟩ := isPreconnected_tailHull N U V hUo hVo hKNsub
    (hAne.mono (subset_inter hsubA hAU)) (hBne.mono (subset_inter hsubB hBV))
  exact (disjoint_left.1 hUVdisj) hzU hzV

/-- Helper: locally finite closedness of unit-sliced subsets of `HalfProd`. -/
private theorem isClosed_iUnion_unitSlices {P : ℕ → Set HalfProd}
    (hPclosed : ∀ n, IsClosed (P n))
    (hPbound : ∀ n, P n ⊆ {p : HalfProd | (n : ℝ) ≤ p.1.val ∧ p.1.val ≤ (n : ℝ) + 1}) :
    IsClosed (⋃ n : ℕ, P n) := by
  have hlf : LocallyFinite P := by
    intro p
    refine ⟨{q : HalfProd | q.1.val < p.1.val + 1},
      (isOpen_lt (continuous_subtypeVal.comp continuous_fst) continuous_const).mem_nhds
        (show p.1.val < p.1.val + 1 by linarith), ?_⟩
    refine (finite_lt_nat (⌊p.1.val⌋₊ + 2)).subset fun n hn ↦ ?_
    obtain ⟨q, hqP, hqU⟩ := hn
    have hnq : (n : ℝ) ≤ q.1.val := (hPbound n hqP).1
    have hqp : q.1.val < p.1.val + 1 := hqU
    have hfl : p.1.val < (⌊p.1.val⌋₊ : ℝ) + 1 := Nat.lt_floor_add_one p.1.val
    have hlt : (n : ℝ) < ((⌊p.1.val⌋₊ + 2 : ℕ) : ℝ) := by push_cast; linarith
    exact_mod_cast hlt
  exact hlf.isClosed_iUnion hPclosed

/-- `Space` is an F-space. -/
theorem fSpace : FSpace Space := ⟨fun f g hdisj ↦ by
  let h : C(Space, ℝ) := ⟨fun x ↦ |f x| - |g x|, f.continuous.abs.sub g.continuous.abs⟩
  obtain ⟨H, _, hHext⟩ := h.exists_restrict_eq_forall_mem_of_closed (t := Set.univ)
    (fun _ ↦ trivial) ⟨0, trivial⟩ isOpen_range_stoneCechUnit.isClosed_compl
  let An : ℕ → Set HalfProd := fun n ↦
    {p : HalfProd | (n : ℝ) ≤ p.1.val ∧ p.1.val ≤ (n : ℝ) + 1 ∧
      1 / ((n : ℝ) + 1) ≤ H (stoneCechUnit p)}
  let Bn : ℕ → Set HalfProd := fun n ↦
    {p : HalfProd | (n : ℝ) ≤ p.1.val ∧ p.1.val ≤ (n : ℝ) + 1 ∧
      H (stoneCechUnit p) ≤ -(1 / ((n : ℝ) + 1))}
  have hAclosed : IsClosed (⋃ n : ℕ, An n) := by
    refine isClosed_iUnion_unitSlices (fun n ↦ ?_) (fun n _ h ↦ ⟨h.1, h.2.1⟩)
    exact (isClosed_le continuous_const (continuous_subtypeVal.comp continuous_fst)).inter
      ((isClosed_le (continuous_subtypeVal.comp continuous_fst) continuous_const).inter
        (isClosed_le continuous_const (H.continuous.comp continuous_stoneCechUnit)))
  have hBclosed : IsClosed (⋃ n : ℕ, Bn n) := by
    refine isClosed_iUnion_unitSlices (fun n ↦ ?_) (fun n _ h ↦ ⟨h.1, h.2.1⟩)
    exact (isClosed_le continuous_const (continuous_subtypeVal.comp continuous_fst)).inter
      ((isClosed_le (continuous_subtypeVal.comp continuous_fst) continuous_const).inter
        (isClosed_le (H.continuous.comp continuous_stoneCechUnit) continuous_const))
  have hABdisj : Disjoint (⋃ n : ℕ, An n) (⋃ n : ℕ, Bn n) := by
    rw [disjoint_left]
    intro p hpA hpB
    obtain ⟨m, hm⟩ := mem_iUnion.1 hpA
    obtain ⟨n, hn⟩ := mem_iUnion.1 hpB
    have h1 : (0 : ℝ) < 1 / ((m : ℝ) + 1) := one_div_pos.2 (Nat.cast_add_one_pos m)
    have h2 : (0 : ℝ) < 1 / ((n : ℝ) + 1) := one_div_pos.2 (Nat.cast_add_one_pos n)
    linarith [hm.2.2, hn.2.2]
  have hhulls := disjoint_stoneCech_hulls hAclosed hBclosed hABdisj
  have hsubA : Subtype.val '' {x : Space | f x ≠ 0} ⊆
      closure (stoneCechUnit '' ⋃ n : ℕ, An n) := by
    rintro _ ⟨x, hfx, rfl⟩
    have hgx : g x = 0 := by by_contra hne; exact (disjoint_left.1 hdisj) hfx hne
    have hHx : H x.val = |f x| := by
      have h1 : H x.val = h x := congrArg (fun φ : C(Space, ℝ) ↦ φ x) hHext
      simpa only [h, ContinuousMap.coe_mk, hgx, abs_zero, sub_zero] using h1
    have hpos : 0 < H x.val := by rw [hHx]; exact abs_pos.2 hfx
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hpos
    rw [mem_closure_iff]
    intro W hWo hxW
    let U : Set (StoneCech HalfProd) := {z | 1 / ((N : ℝ) + 1) < H z}
    have hUo : IsOpen U := isOpen_lt continuous_const H.continuous
    have hKcl : IsClosed (stoneCechUnit '' boundedSeg (N : ℝ)) :=
      ((isCompact_boundedSeg (N : ℝ)).image continuous_stoneCechUnit).isClosed
    have hxK : x.val ∉ stoneCechUnit '' boundedSeg (N : ℝ) := fun ⟨p, _, hp⟩ ↦ x.property ⟨p, hp⟩
    obtain ⟨_, ⟨⟨hpW, hpU⟩, hpK⟩, ⟨p, rfl⟩⟩ := denseRange_stoneCechUnit.inter_open_nonempty
      ((W ∩ U) ∩ (stoneCechUnit '' boundedSeg (N : ℝ))ᶜ)
      ((hWo.inter hUo).inter hKcl.isOpen_compl) ⟨x.val, ⟨hxW, hN⟩, hxK⟩
    have hNp : (N : ℝ) < p.1.val := by by_contra hle; exact hpK ⟨p, le_of_not_gt hle, rfl⟩
    let n : ℕ := ⌊p.1.val⌋₊
    have hNn : N ≤ n := Nat.le_floor hNp.le
    have hdiv : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
      one_div_le_one_div_of_le (Nat.cast_add_one_pos N)
        (by exact_mod_cast Nat.add_le_add_right hNn 1)
    exact ⟨stoneCechUnit p, hpW, p,
      mem_iUnion.2 ⟨n, Nat.floor_le p.1.property, (Nat.lt_floor_add_one p.1.val).le,
        hdiv.trans (le_of_lt hpU)⟩, rfl⟩
  have hsubB : Subtype.val '' {x : Space | g x ≠ 0} ⊆
      closure (stoneCechUnit '' ⋃ n : ℕ, Bn n) := by
    rintro _ ⟨x, hgx, rfl⟩
    have hfx : f x = 0 := by by_contra hne; exact (disjoint_left.1 hdisj) hne hgx
    have hHx : H x.val = -|g x| := by
      have h1 : H x.val = h x := congrArg (fun φ : C(Space, ℝ) ↦ φ x) hHext
      simpa only [h, ContinuousMap.coe_mk, hfx, abs_zero, zero_sub] using h1
    have hpos : 0 < -H x.val := by rw [hHx, neg_neg]; exact abs_pos.2 hgx
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hpos
    rw [mem_closure_iff]
    intro W hWo hxW
    let U : Set (StoneCech HalfProd) := {z | H z < -(1 / ((N : ℝ) + 1))}
    have hUo : IsOpen U := isOpen_lt H.continuous continuous_const
    have hKcl : IsClosed (stoneCechUnit '' boundedSeg (N : ℝ)) :=
      ((isCompact_boundedSeg (N : ℝ)).image continuous_stoneCechUnit).isClosed
    have hxK : x.val ∉ stoneCechUnit '' boundedSeg (N : ℝ) := fun ⟨p, _, hp⟩ ↦ x.property ⟨p, hp⟩
    obtain ⟨_, ⟨⟨hpW, hpU⟩, hpK⟩, ⟨p, rfl⟩⟩ := denseRange_stoneCechUnit.inter_open_nonempty
      ((W ∩ U) ∩ (stoneCechUnit '' boundedSeg (N : ℝ))ᶜ)
      ((hWo.inter hUo).inter hKcl.isOpen_compl)
      ⟨x.val, ⟨hxW, show H x.val < -(1 / ((N : ℝ) + 1)) by linarith⟩, hxK⟩
    have hNp : (N : ℝ) < p.1.val := by by_contra hle; exact hpK ⟨p, le_of_not_gt hle, rfl⟩
    let n : ℕ := ⌊p.1.val⌋₊
    have hNn : N ≤ n := Nat.le_floor hNp.le
    have hdiv : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
      one_div_le_one_div_of_le (Nat.cast_add_one_pos N)
        (by exact_mod_cast Nat.add_le_add_right hNn 1)
    have hpU' : H (stoneCechUnit p) < -(1 / ((N : ℝ) + 1)) := hpU
    exact ⟨stoneCechUnit p, hpW, p,
      mem_iUnion.2 ⟨n, Nat.floor_le p.1.property, (Nat.lt_floor_add_one p.1.val).le,
        by linarith⟩, rfl⟩
  rw [disjoint_left]
  intro x hx1 hx2
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image] at hx1 hx2
  exact (disjoint_left.1 hhulls)
    (closure_minimal hsubA isClosed_closure hx1)
    (closure_minimal hsubB isClosed_closure hx2)⟩

/-- Helper: discrete integer points along the zero-slice of `HalfProd`. -/
private def natHP (n : ℕ) : HalfProd := (⟨(n : ℝ), Nat.cast_nonneg n⟩, fun _ ↦ 0)

private theorem isClosed_natHP_image (S : Set ℕ) : IsClosed (natHP '' S) := by
  classical
  have hEq : natHP '' S = ⋃ n : ℕ, if n ∈ S then {natHP n} else ∅ := by
    ext p
    simp only [mem_image, mem_iUnion]
    constructor
    · rintro ⟨n, hnS, rfl⟩; exact ⟨n, by simp [hnS]⟩
    · rintro ⟨n, hn⟩
      split_ifs at hn with hnS
      · exact ⟨n, hnS, (mem_singleton_iff.1 hn).symm⟩
      · exact False.elim hn
  rw [hEq]
  refine isClosed_iUnion_unitSlices (fun n ↦ by split_ifs <;> simp) ?_
  intro n p hp
  split_ifs at hp
  · rw [mem_singleton_iff.1 hp]
    exact ⟨le_rfl, by dsimp [natHP]; linarith⟩
  · exact False.elim hp

/-- `Space` contains a copy of `βℕ`. -/
theorem containsBetaNat : ContainsBetaNat Space := by
  let natExt : Ultrafilter ℕ → StoneCech HalfProd :=
    Ultrafilter.extend (fun n : ℕ ↦ stoneCechUnit (natHP n))
  have hcont : Continuous natExt := continuous_ultrafilter_extend _
  have hinj : Injective natExt := by
    intro p q hpq
    by_contra hne
    obtain ⟨A, hAp, hAq⟩ := BetaNatIdentifiedPair.exists_mem_notMem_of_ne hne
    have hAcq : Aᶜ ∈ q := Ultrafilter.compl_mem_iff_notMem.2 hAq
    have hdisj : Disjoint (natHP '' A) (natHP '' Aᶜ) := by
      rw [disjoint_left]
      rintro _ ⟨m, hmA, rfl⟩ ⟨n, hnAc, hmn⟩
      have heq : m = n := by
        have h1 : (n : ℝ) = (m : ℝ) := congrArg (fun x : HalfProd ↦ x.1.val) hmn
        exact_mod_cast h1.symm
      exact hnAc (heq ▸ hmA)
    have hhulls := disjoint_stoneCech_hulls (isClosed_natHP_image A)
      (isClosed_natHP_image Aᶜ) hdisj
    have hmem_cl : ∀ (u : Ultrafilter ℕ) (B : Set ℕ), B ∈ u →
        natExt u ∈ closure (stoneCechUnit '' (natHP '' B)) := by
      intro u B hBu
      have hu : u ∈ closure ((pure : ℕ → Ultrafilter ℕ) '' B) := by
        rw [mem_closure_iff_nhds]
        intro W hW
        obtain ⟨_, ⟨C, rfl⟩, hCu, hCW⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.1 hW
        obtain ⟨n, hnC, hnB⟩ := Ultrafilter.nonempty_of_mem (inter_mem hCu hBu)
        exact ⟨pure n, hCW (by simpa using hnC), ⟨n, hnB, rfl⟩⟩
      refine closure_mono ?_ (image_closure_subset_closure_image hcont (mem_image_of_mem natExt hu))
      rintro _ ⟨_, ⟨n, hnB, rfl⟩, rfl⟩
      have hext := congrFun (ultrafilter_extend_extends (fun k : ℕ ↦ stoneCechUnit (natHP k))) n
      change natExt (pure n) ∈ _
      rw [show natExt (pure n) = stoneCechUnit (natHP n) from hext]
      exact ⟨natHP n, ⟨n, hnB, rfl⟩, rfl⟩
    exact (disjoint_left.1 hhulls) (hmem_cl p A hAp) (hpq ▸ hmem_cl q Aᶜ hAcq)
  have hrem : ∀ u : StoneCechRemainder, natExt u.val ∈
      (range (stoneCechUnit : HalfProd → StoneCech HalfProd))ᶜ := by
    intro u
    rw [compl_range_eq_iInter_tailHull, mem_iInter]
    intro N
    have htail : {n : ℕ | N ≤ n} ∈ u.val := by
      by_contra hnot
      have hlt : {n : ℕ | n < N} ∈ u.val :=
        mem_of_superset (Ultrafilter.compl_mem_iff_notMem.2 hnot) fun n (hn : ¬N ≤ n) ↦
          lt_of_not_ge hn
      exact StoneCechRemainder.notMem_of_finite u (finite_lt_nat N) hlt
    have hu_cl : u.val ∈ closure ((pure : ℕ → Ultrafilter ℕ) '' {n : ℕ | N ≤ n}) := by
      rw [mem_closure_iff_nhds]
      intro W hW
      obtain ⟨_, ⟨B, rfl⟩, hBu, hBW⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.1 hW
      obtain ⟨n, hnB, hnN⟩ := Ultrafilter.nonempty_of_mem (inter_mem hBu htail)
      exact ⟨pure n, hBW (by simpa using hnB), ⟨n, hnN, rfl⟩⟩
    refine closure_mono ?_
      (image_closure_subset_closure_image hcont (mem_image_of_mem natExt hu_cl))
    rintro _ ⟨_, ⟨n, hnN, rfl⟩, rfl⟩
    have hext := congrFun (ultrafilter_extend_extends (fun k : ℕ ↦ stoneCechUnit (natHP k))) n
    change natExt (pure n) ∈ _
    rw [show natExt (pure n) = stoneCechUnit (natHP n) from hext]
    exact ⟨natHP n, show (N : ℝ) ≤ (natHP n).1.val from Nat.cast_le.2 hnN, rfl⟩
  let emb : Ultrafilter ℕ → Space := fun v ↦
    ⟨natExt (StoneCechRemainder.betaEmbedding v).val, hrem (StoneCechRemainder.betaEmbedding v)⟩
  have hemb_cont : Continuous emb :=
    (hcont.comp (continuous_subtypeVal.comp StoneCechRemainder.continuous_betaEmbedding)).subtype_mk
      _
  have hemb_inj : Injective emb := fun u v huv ↦
    StoneCechRemainder.isClosedEmbedding_betaEmbedding.injective
      (Subtype.ext (hinj (congrArg Subtype.val huv)))
  exact ⟨⟨emb, (hemb_cont.isClosedEmbedding hemb_inj).isEmbedding⟩⟩

/-- `Space` is nonempty. -/
theorem nonempty : Nonempty Space := by
  obtain ⟨e, _⟩ := containsBetaNat.out
  exact ⟨e (pure 0)⟩

/-- `Space` is nontrivial. -/
theorem nontrivial : Nontrivial Space := by
  obtain ⟨e, he⟩ := containsBetaNat.out
  exact ⟨⟨e (pure 0), e (pure 1),
    fun h ↦ zero_ne_one (Ultrafilter.pure_injective (he.injective h))⟩⟩

/-- `Space` does not have weight at most `𝔠`: the second projection extends to a continuous
surjection from `Space` onto `[0, 1]^{2^𝔠}`. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Space := by
  intro hW
  let Φ : StoneCech HalfProd → TychonoffCubeTwoToC.Space := stoneCechExtend continuous_snd
  have hΦ : Continuous Φ := continuous_stoneCechExtend continuous_snd
  let f : Space → TychonoffCubeTwoToC.Space := fun x ↦ Φ x.val
  have hf_cont : Continuous f := hΦ.comp continuous_subtypeVal
  have hf_surj : Surjective f := by
    intro z
    let pt : ℕ → HalfProd := fun k ↦ (⟨(k : ℝ), Nat.cast_nonneg k⟩, z)
    let C : ℕ → Set (StoneCech HalfProd) := fun n ↦
      closure (stoneCechUnit '' (pt '' Ici n))
    have hCne : ∀ n, (C n).Nonempty := fun n ↦
      ⟨stoneCechUnit (pt n), subset_closure ⟨pt n, ⟨n, mem_Ici.2 le_rfl, rfl⟩, rfl⟩⟩
    have hCanti : ∀ n, C (n + 1) ⊆ C n := fun n ↦
      closure_mono (image_mono (image_mono (Ici_subset_Ici.2 (Nat.le_succ n))))
    obtain ⟨w, hw⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      C hCanti hCne isClosed_closure.isCompact (fun _ ↦ isClosed_closure)
    have hw_rem : w ∈ (range (stoneCechUnit : HalfProd → StoneCech HalfProd))ᶜ := by
      rw [compl_range_eq_iInter_tailHull, mem_iInter]
      intro n
      refine closure_mono (image_mono ?_) (mem_iInter.1 hw n)
      rintro _ ⟨k, hkn, rfl⟩
      exact (Nat.cast_le (α := ℝ)).2 (mem_Ici.1 hkn)
    have hΦw : Φ w = z := by
      have hEqOn : EqOn Φ (fun _ ↦ z) (stoneCechUnit '' (pt '' Ici 0)) := by
        rintro _ ⟨_, ⟨k, _, rfl⟩, rfl⟩
        change stoneCechExtend continuous_snd (stoneCechUnit (pt k)) = z
        rw [stoneCechExtend_stoneCechUnit]
      exact hEqOn.closure hΦ continuous_const (mem_iInter.1 hw 0)
    exact ⟨⟨w, hw_rem⟩, hΦw⟩
  exact TychonoffCubeTwoToC.not_weightAtMostContinuum
    (batch2_weightAtMostContinuum_of_continuous_surjective_compact_t2 hf_cont hf_surj hW)

/-- Helper: midpoint `k + 1/2` along the zero-slice of `HalfProd`. -/
private def halfPoint (k : ℕ) : HalfProd :=
  (⟨(k : ℝ) + 1 / 2, show (0 : ℝ) ≤ (k : ℝ) + 1 / 2 by positivity⟩, fun _ ↦ 0)

/-- Helper: given `A ⊆ ℕ`, build a continuous function `HalfProd → I` equal to `1` at
`halfPoint k` for `k ∈ A` and `0` on `[k, k + 1] × [0, 1]^{2^𝔠}` for `k ∉ A`. -/
private theorem exists_branch_bump (A : Set ℕ) :
    ∃ φ : HalfProd → I, Continuous φ ∧
      (∀ k ∈ A, φ (halfPoint k) = 1) ∧
      (∀ k ∉ A, ∀ p : HalfProd, (k : ℝ) ≤ p.1.val → p.1.val ≤ (k : ℝ) + 1 → φ p = 0) := by
  classical
  let P : Set HalfProd := halfPoint '' A
  let Q : Set HalfProd := ⋃ k : ℕ, if k ∈ A then ∅ else
    {p : HalfProd | (k : ℝ) ≤ p.1.val ∧ p.1.val ≤ (k : ℝ) + 1}
  have hPcl : IsClosed P := by
    have hEq : P = ⋃ k : ℕ, if k ∈ A then {halfPoint k} else ∅ := by
      ext p
      simp only [P, mem_image, mem_iUnion]
      constructor
      · rintro ⟨k, hkA, rfl⟩; exact ⟨k, by simp [hkA]⟩
      · rintro ⟨k, hk⟩
        split_ifs at hk with hkA
        · exact ⟨k, hkA, (mem_singleton_iff.1 hk).symm⟩
        · exact False.elim hk
    rw [hEq]
    refine isClosed_iUnion_unitSlices (fun k ↦ by split_ifs <;> simp) ?_
    intro k p hp
    split_ifs at hp
    · rw [mem_singleton_iff.1 hp]
      exact ⟨by dsimp [halfPoint]; linarith, by dsimp [halfPoint]; linarith⟩
    · exact False.elim hp
  have hQcl : IsClosed Q := by
    refine isClosed_iUnion_unitSlices (fun k ↦ ?_) (fun k p hp ↦ by
      split_ifs at hp
      · exact False.elim hp
      · exact hp)
    split_ifs
    · exact isClosed_empty
    · exact (isClosed_le continuous_const (continuous_subtypeVal.comp continuous_fst)).inter
        (isClosed_le (continuous_subtypeVal.comp continuous_fst) continuous_const)
  have hPQdisj : Disjoint Q P := by
    rw [disjoint_left]
    rintro p hpQ ⟨k, hkA, rfl⟩
    obtain ⟨m, hm⟩ := mem_iUnion.1 hpQ
    split_ifs at hm with hmA
    · exact False.elim hm
    · have h1 : (m : ℝ) ≤ (k : ℝ) + 1 / 2 := hm.1
      have h2 : (k : ℝ) + 1 / 2 ≤ (m : ℝ) + 1 := hm.2
      have hmk : m = k := by
        have hm1 : m < k + 1 := by exact_mod_cast (show (m : ℝ) < (k : ℝ) + 1 by linarith)
        have hk1 : k < m + 1 := by exact_mod_cast (show (k : ℝ) < (m : ℝ) + 1 by linarith)
        omega
      exact hmA (hmk ▸ hkA)
  obtain ⟨f, hf0, hf1, hfI⟩ := exists_continuous_zero_one_of_isClosed hQcl hPcl hPQdisj
  refine ⟨fun p ↦ ⟨f p, hfI p⟩, f.continuous.subtype_mk _, fun k hkA ↦ ?_, fun k hkA p h1 h2 ↦ ?_⟩
  · exact Subtype.ext (hf1 ⟨k, hkA, rfl⟩)
  · exact Subtype.ext (hf0 (mem_iUnion.2 ⟨k, by simp [hkA, h1, h2]⟩))

/-- `Space` does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  classical
  intro hccc
  let A : (ℕ → Bool) → Set ℕ := fun f ↦ range (StoneCechNaturals.branchCode f)
  choose φ hφ_cont hφ_one hφ_zero using fun f : ℕ → Bool ↦ exists_branch_bump (A f)
  let Φ : (ℕ → Bool) → StoneCech HalfProd → I := fun f ↦ stoneCechExtend (hφ_cont f)
  let U : (ℕ → Bool) → Set Space := fun f ↦ {x : Space | (1 / 2 : ℝ) < (Φ f x.val : ℝ)}
  have hUo : ∀ f, IsOpen (U f) := fun f ↦
    (isOpen_lt continuous_const
      (continuous_subtypeVal.comp (continuous_stoneCechExtend (hφ_cont f)))).preimage
      continuous_subtypeVal
  have hUne : ∀ f, (U f).Nonempty := by
    intro f
    have hAinf : (A f).Infinite :=
      infinite_range_of_injective (StoneCechNaturals.branchCode_injective f)
    let C : ℕ → Set (StoneCech HalfProd) := fun n ↦
      closure (stoneCechUnit '' (halfPoint '' (A f ∩ Ici n)))
    have hCne : ∀ n, (C n).Nonempty := fun n ↦ by
      obtain ⟨k, hkA, hkn⟩ := (hAinf.sdiff (finite_lt_nat n)).nonempty
      exact ⟨stoneCechUnit (halfPoint k),
        subset_closure ⟨halfPoint k, ⟨k, ⟨hkA, mem_Ici.2 (le_of_not_gt hkn)⟩, rfl⟩, rfl⟩⟩
    have hCanti : ∀ n, C (n + 1) ⊆ C n := fun n ↦
      closure_mono (image_mono (image_mono (inter_subset_inter_right _ (Ici_subset_Ici.2
        (Nat.le_succ n)))))
    obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      C hCanti hCne isClosed_closure.isCompact (fun _ ↦ isClosed_closure)
    have hz_rem : z ∈ (range (stoneCechUnit : HalfProd → StoneCech HalfProd))ᶜ := by
      rw [compl_range_eq_iInter_tailHull, mem_iInter]
      intro n
      refine closure_mono (image_mono ?_) (mem_iInter.1 hz n)
      rintro _ ⟨k, ⟨_, hkn⟩, rfl⟩
      have hkn' : (n : ℝ) ≤ (k : ℝ) := Nat.cast_le.2 hkn
      change (n : ℝ) ≤ (k : ℝ) + 1 / 2
      linarith
    have hval1 : (Φ f z : ℝ) = 1 := by
      have hEqOn : EqOn (fun w ↦ (Φ f w : ℝ)) (fun _ ↦ (1 : ℝ))
          (stoneCechUnit '' (halfPoint '' (A f ∩ Ici 0))) := by
        rintro _ ⟨_, ⟨k, ⟨hkA, _⟩, rfl⟩, rfl⟩
        change ((stoneCechExtend (hφ_cont f) (stoneCechUnit (halfPoint k)) : I) : ℝ) = 1
        rw [stoneCechExtend_stoneCechUnit]
        exact congrArg Subtype.val (hφ_one f k hkA)
      exact hEqOn.closure (continuous_subtypeVal.comp (continuous_stoneCechExtend (hφ_cont f)))
        continuous_const (mem_iInter.1 hz 0)
    exact ⟨⟨z, hz_rem⟩, by change (1 / 2 : ℝ) < (Φ f z : ℝ); rw [hval1]; norm_num⟩
  have hUdisj : Pairwise fun f g : ℕ → Bool ↦ Disjoint (U f) (U g) := by
    intro f g hfg
    rw [disjoint_left]
    intro x hxf hxg
    have hfin : (A f ∩ A g).Finite := StoneCechNaturals.finite_range_branchCode_inter hfg
    obtain ⟨M, hM⟩ := hfin.bddAbove
    let N : ℕ := M + 1
    let W : Set (StoneCech HalfProd) :=
      {z | (1 / 2 : ℝ) < (Φ f z : ℝ)} ∩ {z | (1 / 2 : ℝ) < (Φ g z : ℝ)} ∩
        (stoneCechUnit '' boundedSeg (N : ℝ))ᶜ
    have hKcl : IsClosed (stoneCechUnit '' boundedSeg (N : ℝ)) :=
      ((isCompact_boundedSeg (N : ℝ)).image continuous_stoneCechUnit).isClosed
    have hWo : IsOpen W :=
      ((isOpen_lt continuous_const
          (continuous_subtypeVal.comp (continuous_stoneCechExtend (hφ_cont f)))).inter
        (isOpen_lt continuous_const
          (continuous_subtypeVal.comp (continuous_stoneCechExtend (hφ_cont g))))).inter
        hKcl.isOpen_compl
    have hxW : x.val ∈ W := ⟨⟨hxf, hxg⟩, fun ⟨p, _, hp⟩ ↦ x.property ⟨p, hp⟩⟩
    obtain ⟨_, ⟨⟨hpf, hpg⟩, hpK⟩, ⟨p, rfl⟩⟩ :=
      denseRange_stoneCechUnit.inter_open_nonempty W hWo ⟨x.val, hxW⟩
    have hNp : (N : ℝ) < p.1.val := by by_contra hle; exact hpK ⟨p, le_of_not_gt hle, rfl⟩
    let k : ℕ := ⌊p.1.val⌋₊
    have hNk : N ≤ k := Nat.le_floor hNp.le
    have hk1 : (k : ℝ) ≤ p.1.val := Nat.floor_le p.1.property
    have hk2 : p.1.val ≤ (k : ℝ) + 1 := (Nat.lt_floor_add_one p.1.val).le
    have hkf : k ∈ A f := by
      by_contra hnot
      have h0 : (Φ f (stoneCechUnit p) : ℝ) = 0 := by
        change ((stoneCechExtend (hφ_cont f) (stoneCechUnit p) : I) : ℝ) = 0
        rw [stoneCechExtend_stoneCechUnit]
        exact congrArg Subtype.val (hφ_zero f k hnot p hk1 hk2)
      have hgt : (1 / 2 : ℝ) < (Φ f (stoneCechUnit p) : ℝ) := hpf
      linarith
    have hkg : k ∈ A g := by
      by_contra hnot
      have h0 : (Φ g (stoneCechUnit p) : ℝ) = 0 := by
        change ((stoneCechExtend (hφ_cont g) (stoneCechUnit p) : I) : ℝ) = 0
        rw [stoneCechExtend_stoneCechUnit]
        exact congrArg Subtype.val (hφ_zero g k hnot p hk1 hk2)
      have hgt : (1 / 2 : ℝ) < (Φ g (stoneCechUnit p) : ℝ) := hpg
      linarith
    have hleM : k ≤ M := hM ⟨hkf, hkg⟩
    omega
  have hUinj : Injective U := by
    intro f g hEq
    by_contra hfg
    have hd : Disjoint (U f) (U g) := hUdisj hfg
    rw [hEq] at hd
    exact (hUne g).ne_empty (disjoint_self.1 hd)
  have hrcnt : (range U).Countable := hccc (range U)
    (by rintro _ ⟨f, rfl⟩; exact ⟨hUo f, hUne f⟩)
    (by rintro _ ⟨f, rfl⟩ _ ⟨g, rfl⟩ hne; exact hUdisj fun h ↦ hne (congrArg U h))
  have hcnt : (Set.univ : Set (ℕ → Bool)).Countable :=
    countable_of_injective_of_countable_image hUinj.injOn (by simpa using hrcnt)
  exact batch2_not_countable_cantor (countable_univ_iff.1 hcnt)

end BetaHalfLineHighWeightRemainder

/-! ### 5. Quotient of `β[0, ∞) \ [0, ∞)` identifying two points -/

namespace BetaHalfLineIdentifiedPair

/-- A fixed topological embedding of `βℕ` into `β[0, ∞) \ [0, ∞)`. -/
def betaEmb : Ultrafilter ℕ → BetaHalfLineRemainder.Space :=
  Classical.choose BetaHalfLineRemainder.containsBetaNat.out

/-- `betaEmb` is a topological embedding. -/
theorem isEmbedding_betaEmb : IsEmbedding betaEmb :=
  Classical.choose_spec BetaHalfLineRemainder.containsBetaNat.out

/-- The first identified point in `β[0, ∞) \ [0, ∞)`. -/
def pointP : BetaHalfLineRemainder.Space := betaEmb BetaNatIdentifiedPair.pointP

/-- The second identified point in `β[0, ∞) \ [0, ∞)`. -/
def pointQ : BetaHalfLineRemainder.Space := betaEmb BetaNatIdentifiedPair.pointQ

private theorem pointP_nat_le_cofinite :
    (BetaNatIdentifiedPair.pointP : Filter ℕ) ≤ cofinite :=
  (@Ultrafilter.of_le ℕ (cofinite ⊓ 𝓟 BetaNatIdentifiedPair.mod4Zero)
    BetaNatIdentifiedPair.infinite_mod4Zero.cofinite_inf_principal_neBot).trans inf_le_left

private theorem pointQ_nat_le_cofinite :
    (BetaNatIdentifiedPair.pointQ : Filter ℕ) ≤ cofinite :=
  (@Ultrafilter.of_le ℕ (cofinite ⊓ 𝓟 BetaNatIdentifiedPair.mod4One)
    BetaNatIdentifiedPair.infinite_mod4One.cofinite_inf_principal_neBot).trans inf_le_left

private theorem mod4Zero_mem_pointP_nat :
    BetaNatIdentifiedPair.mod4Zero ∈ BetaNatIdentifiedPair.pointP :=
  (@Ultrafilter.of_le ℕ (cofinite ⊓ 𝓟 BetaNatIdentifiedPair.mod4Zero)
    BetaNatIdentifiedPair.infinite_mod4Zero.cofinite_inf_principal_neBot)
    (mem_inf_of_right (mem_principal_self _))

private theorem mod4One_mem_pointQ_nat :
    BetaNatIdentifiedPair.mod4One ∈ BetaNatIdentifiedPair.pointQ :=
  (@Ultrafilter.of_le ℕ (cofinite ⊓ 𝓟 BetaNatIdentifiedPair.mod4One)
    BetaNatIdentifiedPair.infinite_mod4One.cofinite_inf_principal_neBot)
    (mem_inf_of_right (mem_principal_self _))

private theorem pointP_nat_ne_pointQ_nat :
    BetaNatIdentifiedPair.pointP ≠ BetaNatIdentifiedPair.pointQ := by
  intro h
  obtain ⟨n, h0, h1⟩ :=
    Ultrafilter.nonempty_of_mem (inter_mem (h ▸ mod4Zero_mem_pointP_nat) mod4One_mem_pointQ_nat)
  change n % 4 = 0 at h0
  change n % 4 = 1 at h1
  omega

private theorem pointP_ne_pointQ : pointP ≠ pointQ :=
  fun h ↦ pointP_nat_ne_pointQ_nat (isEmbedding_betaEmb.injective h)

/-- Equivalence relation on `β[0, ∞) \ [0, ∞)` identifying only `pointP` and `pointQ`. -/
def pairSetoid : Setoid BetaHalfLineRemainder.Space where
  r x y := x = y ∨ (x = pointP ∧ y = pointQ) ∨ (x = pointQ ∧ y = pointP)
  iseqv :=
    { refl := fun _ ↦ Or.inl rfl
      symm := by
        rintro x y (rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
        · exact Or.inl rfl
        · exact Or.inr (Or.inr ⟨rfl, rfl⟩)
        · exact Or.inr (Or.inl ⟨rfl, rfl⟩)
      trans := by
        rintro x y z (rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) (rfl | ⟨h1, rfl⟩ | ⟨h1, rfl⟩)
        · exact Or.inl rfl
        · exact Or.inr (Or.inl ⟨h1, rfl⟩)
        · exact Or.inr (Or.inr ⟨h1, rfl⟩)
        · exact Or.inr (Or.inl ⟨rfl, rfl⟩)
        · exact False.elim (pointP_ne_pointQ h1.symm)
        · exact Or.inl rfl
        · exact Or.inr (Or.inr ⟨rfl, rfl⟩)
        · exact Or.inl rfl
        · exact False.elim (pointP_ne_pointQ h1) }

/-- The quotient of `β[0, ∞) \ [0, ∞)` identifying `pointP` and `pointQ`, in `Type`. -/
abbrev Space : Type := Quotient pairSetoid

/-- The quotient projection `β[0, ∞) \ [0, ∞) → Space`. -/
def proj : BetaHalfLineRemainder.Space → Space := Quotient.mk pairSetoid

private theorem proj_surjective : Surjective proj := fun x ↦ Quotient.exists_rep x

private theorem proj_pointP_eq_pointQ : proj pointP = proj pointQ :=
  Quotient.sound (Or.inr (Or.inl ⟨rfl, rfl⟩))

private theorem proj_eq_iff {x y : BetaHalfLineRemainder.Space} :
    proj x = proj y ↔ x = y ∨ (x = pointP ∧ y = pointQ) ∨ (x = pointQ ∧ y = pointP) :=
  Quotient.eq (r := pairSetoid)

private theorem preimage_image_proj_of_saturated {U : Set BetaHalfLineRemainder.Space}
    (hsat : pointP ∈ U ↔ pointQ ∈ U) : proj ⁻¹' (proj '' U) = U := by
  ext y
  constructor
  · rintro ⟨x, hx, hxy⟩
    rcases proj_eq_iff.1 hxy with rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact hx
    · exact hsat.1 hx
    · exact hsat.2 hx
  · intro hy
    exact ⟨y, hy, rfl⟩

private theorem isOpen_proj_image_of_saturated {U : Set BetaHalfLineRemainder.Space}
    (hUo : IsOpen U) (hsat : pointP ∈ U ↔ pointQ ∈ U) : IsOpen (proj '' U) := by
  have hq : IsQuotientMap proj := isQuotientMap_quotient_mk'
  rw [← hq.isOpen_preimage, preimage_image_proj_of_saturated hsat]
  exact hUo

/-- `Space` is nonempty. -/
theorem nonempty : Nonempty Space := ⟨proj pointP⟩

/-- `Space` is compact. -/
theorem compactSpace : CompactSpace Space := inferInstance

/-- `Space` is Hausdorff. -/
instance instT2SpaceSpace : T2Space Space := by
  refine ⟨fun a b hab ↦ ?_⟩
  obtain ⟨x, rfl⟩ := Quotient.exists_rep a
  obtain ⟨y, rfl⟩ := Quotient.exists_rep b
  have hxy : x ≠ y := fun h ↦ hab (congrArg proj h)
  have hPQcl : IsClosed ({pointP, pointQ} : Set BetaHalfLineRemainder.Space) :=
    isClosed_singleton.union isClosed_singleton
  by_cases hx : x = pointP ∨ x = pointQ
  · have hyp : y ≠ pointP := fun h ↦ hab (by
      rcases hx with rfl | rfl
      · exact congrArg proj h.symm
      · exact proj_pointP_eq_pointQ.symm.trans (congrArg proj h.symm))
    have hyq : y ≠ pointQ := fun h ↦ hab (by
      rcases hx with rfl | rfl
      · exact proj_pointP_eq_pointQ.trans (congrArg proj h.symm)
      · exact congrArg proj h.symm)
    have hdisj : Disjoint ({pointP, pointQ} : Set BetaHalfLineRemainder.Space) {y} := by
      rw [disjoint_singleton_right]
      rintro (rfl | rfl)
      · exact hyp rfl
      · exact hyq rfl
    obtain ⟨U, V, hUo, hVo, hPU, hYV, hUV⟩ := normal_separation hPQcl isClosed_singleton hdisj
    have hsatU : pointP ∈ U ↔ pointQ ∈ U :=
      iff_of_true (hPU (Or.inl rfl)) (hPU (Or.inr rfl))
    have hsatV : pointP ∈ V ↔ pointQ ∈ V :=
      iff_of_false (fun h ↦ (disjoint_left.1 hUV) (hPU (Or.inl rfl)) h)
        (fun h ↦ (disjoint_left.1 hUV) (hPU (Or.inr rfl)) h)
    refine ⟨proj '' U, proj '' V, isOpen_proj_image_of_saturated hUo hsatU,
      isOpen_proj_image_of_saturated hVo hsatV, ⟨x, hPU hx, rfl⟩, ⟨y, hYV rfl, rfl⟩, ?_⟩
    rw [disjoint_left]
    rintro _ ⟨u, hu, rfl⟩ ⟨v, hv, hvu⟩
    have hvU : v ∈ U := by
      have hpre : v ∈ proj ⁻¹' (proj '' U) := ⟨u, hu, hvu.symm⟩
      rwa [preimage_image_proj_of_saturated hsatU] at hpre
    exact (disjoint_left.1 hUV) hvU hv
  · by_cases hy : y = pointP ∨ y = pointQ
    · push Not at hx
      have hdisj : Disjoint ({pointP, pointQ} : Set BetaHalfLineRemainder.Space) {x} := by
        rw [disjoint_singleton_right]
        rintro (rfl | rfl)
        · exact hx.1 rfl
        · exact hx.2 rfl
      obtain ⟨U, V, hUo, hVo, hPU, hXV, hUV⟩ := normal_separation hPQcl isClosed_singleton hdisj
      have hsatU : pointP ∈ U ↔ pointQ ∈ U :=
        iff_of_true (hPU (Or.inl rfl)) (hPU (Or.inr rfl))
      have hsatV : pointP ∈ V ↔ pointQ ∈ V :=
        iff_of_false (fun h ↦ (disjoint_left.1 hUV) (hPU (Or.inl rfl)) h)
          (fun h ↦ (disjoint_left.1 hUV) (hPU (Or.inr rfl)) h)
      refine ⟨proj '' V, proj '' U, isOpen_proj_image_of_saturated hVo hsatV,
        isOpen_proj_image_of_saturated hUo hsatU, ⟨x, hXV rfl, rfl⟩, ⟨y, hPU hy, rfl⟩, ?_⟩
      rw [disjoint_left]
      rintro _ ⟨v, hv, rfl⟩ ⟨u, hu, huv⟩
      have hvU : v ∈ U := by
        have hpre : v ∈ proj ⁻¹' (proj '' U) := ⟨u, hu, huv⟩
        rwa [preimage_image_proj_of_saturated hsatU] at hpre
      exact (disjoint_left.1 hUV) hvU hv
    · push Not at hx hy
      obtain ⟨U₀, V₀, hU₀o, hV₀o, hxU₀, hyV₀, hUV₀⟩ := t2_separation hxy
      let U : Set BetaHalfLineRemainder.Space := U₀ ∩ ({pointP, pointQ} : Set _)ᶜ
      let V : Set BetaHalfLineRemainder.Space := V₀ ∩ ({pointP, pointQ} : Set _)ᶜ
      have hsatU : pointP ∈ U ↔ pointQ ∈ U :=
        iff_of_false (fun h ↦ h.2 (Or.inl rfl)) (fun h ↦ h.2 (Or.inr rfl))
      have hsatV : pointP ∈ V ↔ pointQ ∈ V :=
        iff_of_false (fun h ↦ h.2 (Or.inl rfl)) (fun h ↦ h.2 (Or.inr rfl))
      refine ⟨proj '' U, proj '' V,
        isOpen_proj_image_of_saturated (hU₀o.inter hPQcl.isOpen_compl) hsatU,
        isOpen_proj_image_of_saturated (hV₀o.inter hPQcl.isOpen_compl) hsatV,
        ⟨x, ⟨hxU₀, fun h ↦ by rcases h with rfl | rfl <;> simp_all⟩, rfl⟩,
        ⟨y, ⟨hyV₀, fun h ↦ by rcases h with rfl | rfl <;> simp_all⟩, rfl⟩, ?_⟩
      rw [disjoint_left]
      rintro _ ⟨u, hu, rfl⟩ ⟨v, hv, hvu⟩
      have hvU : v ∈ U := by
        have hpre : v ∈ proj ⁻¹' (proj '' U) := ⟨u, hu, hvu.symm⟩
        rwa [preimage_image_proj_of_saturated hsatU] at hpre
      exact (disjoint_left.1 hUV₀) hvU.1 hv.1

/-- `Space` is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- `Space` is preconnected (continuous image of connected `β[0, ∞) \ [0, ∞)`). -/
theorem preconnectedSpace : PreconnectedSpace Space := by
  have := BetaHalfLineRemainder.preconnectedSpace
  have himg : IsPreconnected (proj '' Set.univ) :=
    isPreconnected_univ.image proj continuous_quotient_mk'.continuousOn
  rw [image_univ, proj_surjective.range_eq] at himg
  exact ⟨himg⟩

/-- `Space` has weight at most `𝔠` (continuous image of compact `β[0, ∞) \ [0, ∞)`). -/
theorem weightAtMostContinuum : WeightAtMostContinuum Space :=
  batch2_weightAtMostContinuum_of_continuous_surjective_compact_t2
    continuous_quotient_mk' proj_surjective BetaHalfLineRemainder.weightAtMostContinuum

/-- `Space` contains a copy of `βℕ` (supported on `{4k + 2 | k : ℕ}` inside `betaEmb`). -/
theorem containsBetaNat : ContainsBetaNat Space := by
  let q : ℕ → ℕ := fun n ↦ 4 * n + 2
  have hq_inj : Injective q := fun a b h ↦ by dsimp [q] at h; omega
  let e : Ultrafilter ℕ → Space := fun u ↦ proj (betaEmb (u.map q))
  have he_cont : Continuous e :=
    continuous_quotient_mk'.comp
      (isEmbedding_betaEmb.continuous.comp (StoneCechNaturals.continuous_map_nat q))
  have hmem2 : ∀ u : Ultrafilter ℕ, BetaNatIdentifiedPair.mod4Two ∈ u.map q := fun u ↦
    Ultrafilter.mem_map.2 (mem_of_superset univ_mem fun n _ ↦ by change (4 * n + 2) % 4 = 2; omega)
  have hneP : ∀ u : Ultrafilter ℕ, betaEmb (u.map q) ≠ pointP := fun u h ↦ by
    have hu := isEmbedding_betaEmb.injective h
    obtain ⟨n, h2, h0⟩ :=
      Ultrafilter.nonempty_of_mem (inter_mem (hu ▸ hmem2 u) mod4Zero_mem_pointP_nat)
    change n % 4 = 2 at h2; change n % 4 = 0 at h0; omega
  have hneQ : ∀ u : Ultrafilter ℕ, betaEmb (u.map q) ≠ pointQ := fun u h ↦ by
    have hu := isEmbedding_betaEmb.injective h
    obtain ⟨n, h2, h1⟩ :=
      Ultrafilter.nonempty_of_mem (inter_mem (hu ▸ hmem2 u) mod4One_mem_pointQ_nat)
    change n % 4 = 2 at h2; change n % 4 = 1 at h1; omega
  have he_inj : Injective e := by
    intro u v huv
    rcases proj_eq_iff.1 huv with hEq | ⟨hP, _⟩ | ⟨hQ, _⟩
    · have hmapEq := isEmbedding_betaEmb.injective hEq
      obtain ⟨r, hr⟩ := hq_inj.hasLeftInverse
      have hmap := congrArg (Ultrafilter.map r) hmapEq
      simpa only [Ultrafilter.map_map, hr.comp_eq_id, Ultrafilter.map_id] using hmap
    · exact False.elim (hneP u hP)
    · exact False.elim (hneQ u hQ)
  exact ⟨⟨e, (he_cont.isClosedEmbedding he_inj).isEmbedding⟩⟩

/-- `Space` is nontrivial. -/
theorem nontrivial : Nontrivial Space := by
  obtain ⟨e, he⟩ := containsBetaNat.out
  exact ⟨⟨e (pure 0), e (pure 1),
    fun h ↦ zero_ne_one (Ultrafilter.pure_injective (he.injective h))⟩⟩

/-- Helper: if `proj ∘ u` converges to `proj pointP` for an injective sequence `u` in
`β[0, ∞) \ [0, ∞)`, a subsequence converges to `pointP` or `pointQ`, contradicting that
`β[0, ∞) \ [0, ∞)` has no nontrivial convergent sequence. -/
private theorem not_injective_tendsto_proj_pointP {u : ℕ → BetaHalfLineRemainder.Space}
    (hu_inj : Injective u) (htend : Tendsto (proj ∘ u) atTop (𝓝 (proj pointP))) : False := by
  obtain ⟨χ, hχ0, hχ1, _⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := pointP)) (isClosed_singleton (x := pointQ))
    (disjoint_singleton.2 pointP_ne_pointQ)
  have hχP : χ pointP = 0 := hχ0 rfl
  have hχQ : χ pointQ = 1 := hχ1 rfl
  let S₁ : Set ℕ := {n : ℕ | χ (u n) ≤ 1 / 2}
  let S₂ : Set ℕ := {n : ℕ | 1 / 2 < χ (u n)}
  have hsplit : S₁.Infinite ∨ S₂.Infinite := by
    by_contra h
    push Not at h
    have huniv : (Set.univ : Set ℕ) ⊆ S₁ ∪ S₂ := fun n _ ↦ le_or_gt (χ (u n)) (1 / 2)
    exact infinite_univ ((h.1.union h.2).subset huniv)
  rcases hsplit with h1 | h2
  · let φ : ℕ → ℕ := Nat.nth (· ∈ S₁)
    have hφ_mono : StrictMono φ := Nat.nth_strictMono h1
    have hφ_mem : ∀ k, χ (u (φ k)) ≤ 1 / 2 := Nat.nth_mem_of_infinite h1
    have htendP : Tendsto (u ∘ φ) atTop (𝓝 pointP) := by
      rw [tendsto_nhds]
      intro W hWo hpW
      let Vq : Set BetaHalfLineRemainder.Space := {z | 1 / 2 < χ z}
      have hVqo : IsOpen Vq := isOpen_lt continuous_const χ.continuous
      have hqVq : pointQ ∈ Vq := by change (1 / 2 : ℝ) < χ pointQ; rw [hχQ]; norm_num
      have hsat : pointP ∈ W ∪ Vq ↔ pointQ ∈ W ∪ Vq :=
        iff_of_true (Or.inl hpW) (Or.inr hqVq)
      have hopen : IsOpen (proj '' (W ∪ Vq)) :=
        isOpen_proj_image_of_saturated (hWo.union hVqo) hsat
      have hev : ∀ᶠ k in atTop, proj (u (φ k)) ∈ proj '' (W ∪ Vq) :=
        (tendsto_nhds.1 (htend.comp hφ_mono.tendsto_atTop)) _ hopen ⟨pointP, Or.inl hpW, rfl⟩
      refine hev.mono fun k hk ↦ ?_
      have hpre : u (φ k) ∈ W ∪ Vq := by
        have hmem : u (φ k) ∈ proj ⁻¹' (proj '' (W ∪ Vq)) := hk
        rwa [preimage_image_proj_of_saturated hsat] at hmem
      rcases hpre with hW | hVq
      · exact hW
      · exact False.elim (not_lt_of_ge (hφ_mem k) hVq)
    exact BetaHalfLineRemainder.not_hasNontrivialConvergentSequence
      ⟨⟨u ∘ φ, pointP, hu_inj.comp hφ_mono.injective, htendP⟩⟩
  · let φ : ℕ → ℕ := Nat.nth (· ∈ S₂)
    have hφ_mono : StrictMono φ := Nat.nth_strictMono h2
    have hφ_mem : ∀ k, 1 / 2 < χ (u (φ k)) := Nat.nth_mem_of_infinite h2
    have htendQ : Tendsto (u ∘ φ) atTop (𝓝 pointQ) := by
      rw [tendsto_nhds]
      intro W hWo hqW
      let Vp : Set BetaHalfLineRemainder.Space := {z | χ z < 1 / 2}
      have hVpo : IsOpen Vp := isOpen_lt χ.continuous continuous_const
      have hpVp : pointP ∈ Vp := by change χ pointP < (1 / 2 : ℝ); rw [hχP]; norm_num
      have hsat : pointP ∈ Vp ∪ W ↔ pointQ ∈ Vp ∪ W :=
        iff_of_true (Or.inl hpVp) (Or.inr hqW)
      have hopen : IsOpen (proj '' (Vp ∪ W)) :=
        isOpen_proj_image_of_saturated (hVpo.union hWo) hsat
      have hev : ∀ᶠ k in atTop, proj (u (φ k)) ∈ proj '' (Vp ∪ W) :=
        (tendsto_nhds.1 (htend.comp hφ_mono.tendsto_atTop)) _ hopen ⟨pointP, Or.inl hpVp, rfl⟩
      refine hev.mono fun k hk ↦ ?_
      have hpre : u (φ k) ∈ Vp ∪ W := by
        have hmem : u (φ k) ∈ proj ⁻¹' (proj '' (Vp ∪ W)) := hk
        rwa [preimage_image_proj_of_saturated hsat] at hmem
      rcases hpre with hVp | hW
      · exact False.elim (lt_asymm (hφ_mem k) hVp)
      · exact hW
    exact BetaHalfLineRemainder.not_hasNontrivialConvergentSequence
      ⟨⟨u ∘ φ, pointQ, hu_inj.comp hφ_mono.injective, htendQ⟩⟩

/-- `Space` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence : ¬HasNontrivialConvergentSequence Space := by
  classical
  rintro ⟨⟨f, y, hinj, hftend⟩⟩
  obtain ⟨N₀, hN₀⟩ : ∃ N₀ : ℕ, ∀ n ≥ N₀, f n ≠ proj pointP := by
    by_cases hex : ∃ n₀ : ℕ, f n₀ = proj pointP
    · obtain ⟨n₀, hn₀⟩ := hex
      exact ⟨n₀ + 1, fun n hn heq ↦ by have := hinj (heq.trans hn₀.symm); omega⟩
    · push Not at hex
      exact ⟨0, fun n _ ↦ hex n⟩
  let g : ℕ → Space := fun n ↦ f (n + N₀)
  have hginj : Injective g := fun a b h ↦ by have := hinj h; omega
  have hgtend : Tendsto g atTop (𝓝 y) := hftend.comp (tendsto_add_atTop_nat N₀)
  choose u hu using fun n : ℕ ↦ Quotient.exists_rep (g n)
  have hu_inj : Injective u := fun a b h ↦
    hginj ((hu a).symm.trans ((congrArg proj h).trans (hu b)))
  have hcomp : proj ∘ u = g := funext hu
  by_cases hy : y = proj pointP
  · rw [hy, ← hcomp] at hgtend
    exact not_injective_tendsto_proj_pointP hu_inj hgtend
  · obtain ⟨v, rfl⟩ := Quotient.exists_rep y
    have hvp : v ≠ pointP := fun h ↦ hy (congrArg proj h)
    have hvq : v ≠ pointQ := fun h ↦ hy ((congrArg proj h).trans proj_pointP_eq_pointQ.symm)
    have hPQcl : IsClosed ({pointP, pointQ} : Set BetaHalfLineRemainder.Space) :=
      isClosed_singleton.union isClosed_singleton
    have htendV : Tendsto u atTop (𝓝 v) := by
      rw [tendsto_nhds]
      intro W hWo hvW
      let U : Set BetaHalfLineRemainder.Space := W ∩ ({pointP, pointQ} : Set _)ᶜ
      have hsat : pointP ∈ U ↔ pointQ ∈ U :=
        iff_of_false (fun h ↦ h.2 (Or.inl rfl)) (fun h ↦ h.2 (Or.inr rfl))
      have hvU : v ∈ U := ⟨hvW, by rintro (rfl | rfl); exacts [hvp rfl, hvq rfl]⟩
      have hopen : IsOpen (proj '' U) :=
        isOpen_proj_image_of_saturated (hWo.inter hPQcl.isOpen_compl) hsat
      have hev : ∀ᶠ n in atTop, g n ∈ proj '' U :=
        (tendsto_nhds.1 hgtend) _ hopen ⟨v, hvU, rfl⟩
      refine hev.mono fun n hn ↦ ?_
      have hpre : u n ∈ proj ⁻¹' (proj '' U) := by
        have hgun : proj (u n) = g n := hu n
        change proj (u n) ∈ proj '' U
        rw [hgun]
        exact hn
      rw [preimage_image_proj_of_saturated hsat] at hpre
      exact hpre.1
    exact BetaHalfLineRemainder.not_hasNontrivialConvergentSequence ⟨⟨u, v, hu_inj, htendV⟩⟩

/-- Helper: unit-interval decaying function on `ℕ` supported on `S`. -/
private def decayingUnit (S : Set ℕ) (n : ℕ) : I :=
  open Classical in
  ⟨if n ∈ S then 1 / ((n : ℝ) + 1) else 0, by
    split_ifs
    · exact ⟨by positivity,
        div_le_one_of_le₀ (by linarith [Nat.cast_nonneg (α := ℝ) n]) (by positivity)⟩
    · exact ⟨le_rfl, zero_le_one⟩⟩

/-- Helper: continuous extension of `decayingUnit S` to `βℕ`. -/
private def decayingExt (S : Set ℕ) : Ultrafilter ℕ → ℝ :=
  fun u ↦ ((Ultrafilter.extend (decayingUnit S) u : I) : ℝ)

private theorem continuous_decayingExt (S : Set ℕ) : Continuous (decayingExt S) :=
  continuous_subtypeVal.comp (continuous_ultrafilter_extend (decayingUnit S))

private theorem decayingExt_pure (S : Set ℕ) (n : ℕ) :
    decayingExt S (pure n) = (decayingUnit S n : ℝ) := by
  dsimp only [decayingExt]
  exact congrArg Subtype.val (congrFun (ultrafilter_extend_extends (decayingUnit S)) n)

private theorem decayingExt_eq_zero_of_le_cofinite {S : Set ℕ} {u : Ultrafilter ℕ}
    (hu : (u : Filter ℕ) ≤ cofinite) : decayingExt S u = 0 := by
  classical
  have hnonneg : 0 ≤ decayingExt S u := (Ultrafilter.extend (decayingUnit S) u : I).property.1
  have hle_all : ∀ ε : ℝ, 0 < ε → decayingExt S u ≤ ε := by
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    let T : Set ℕ := {n : ℕ | N ≤ n}
    have hTu : T ∈ u := hu (by
      have hfin : Tᶜ.Finite := (finite_lt_nat N).subset fun n (hn : ¬N ≤ n) ↦ lt_of_not_ge hn
      simpa only [compl_compl] using hfin.compl_mem_cofinite)
    have hcl : u ∈ closure ((pure : ℕ → Ultrafilter ℕ) '' T) := by
      rw [mem_closure_iff_nhds]
      intro W hW
      obtain ⟨_, ⟨B, rfl⟩, hBu, hBW⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.1 hW
      obtain ⟨n, hnB, hnT⟩ := Ultrafilter.nonempty_of_mem (inter_mem hBu hTu)
      exact ⟨pure n, hBW (by simpa using hnB), ⟨n, hnT, rfl⟩⟩
    have hclosed : IsClosed {w : Ultrafilter ℕ | decayingExt S w ≤ ε} :=
      isClosed_le (continuous_decayingExt S) continuous_const
    have hsub : (pure : ℕ → Ultrafilter ℕ) '' T ⊆ {w : Ultrafilter ℕ | decayingExt S w ≤ ε} := by
      rintro _ ⟨n, hnT, rfl⟩
      change decayingExt S (pure n) ≤ ε
      rw [decayingExt_pure]
      change (if n ∈ S then 1 / ((n : ℝ) + 1) else 0) ≤ ε
      split_ifs
      · exact (one_div_le_one_div_of_le (Nat.cast_add_one_pos N)
          (by exact_mod_cast Nat.add_le_add_right hnT 1)).trans hN.le
      · exact hε.le
    exact closure_minimal hsub hclosed hcl
  apply le_antisymm _ hnonneg
  by_contra hpos
  linarith [hle_all (decayingExt S u / 2) (half_pos (lt_of_not_ge hpos))]

/-- `Space` is not an F-space: extending `decayingExt mod4Zero - decayingExt mod4One` from the
embedded copy of `βℕ` via Tietze extension and taking positive and negative parts yields disjoint
cozero sets on `Space` whose closures both contain `proj pointP = proj pointQ`. -/
theorem not_fSpace : ¬FSpace Space := by
  classical
  intro ⟨hF⟩
  let K : Set BetaHalfLineRemainder.Space := range betaEmb
  have hKcl : IsClosed K := (isCompact_range isEmbedding_betaEmb.continuous).isClosed
  let e : Ultrafilter ℕ ≃ₜ K := isEmbedding_betaEmb.toHomeomorph
  let hK : C(K, ℝ) :=
    ⟨fun x ↦ decayingExt BetaNatIdentifiedPair.mod4Zero (e.symm x) -
        decayingExt BetaNatIdentifiedPair.mod4One (e.symm x),
      ((continuous_decayingExt BetaNatIdentifiedPair.mod4Zero).sub
        (continuous_decayingExt BetaNatIdentifiedPair.mod4One)).comp e.symm.continuous⟩
  obtain ⟨H, _, hHext⟩ := hK.exists_restrict_eq_forall_mem_of_closed (t := Set.univ)
    (fun _ ↦ trivial) ⟨0, trivial⟩ hKcl
  have hH_on_beta : ∀ u : Ultrafilter ℕ, H (betaEmb u) =
      decayingExt BetaNatIdentifiedPair.mod4Zero u -
        decayingExt BetaNatIdentifiedPair.mod4One u := by
    intro u
    have h1 : H (betaEmb u) = hK (e u) := congrArg (fun φ : C(K, ℝ) ↦ φ (e u)) hHext
    simpa only [hK, ContinuousMap.coe_mk, e.symm_apply_apply] using h1
  have hHP : H pointP = 0 := by
    rw [pointP, hH_on_beta, decayingExt_eq_zero_of_le_cofinite pointP_nat_le_cofinite,
      decayingExt_eq_zero_of_le_cofinite pointP_nat_le_cofinite, sub_self]
  have hHQ : H pointQ = 0 := by
    rw [pointQ, hH_on_beta, decayingExt_eq_zero_of_le_cofinite pointQ_nat_le_cofinite,
      decayingExt_eq_zero_of_le_cofinite pointQ_nat_le_cofinite, sub_self]
  let Fup : BetaHalfLineRemainder.Space → ℝ := fun z ↦ max (H z) 0
  let Gup : BetaHalfLineRemainder.Space → ℝ := fun z ↦ max (-H z) 0
  have hFresp : ∀ x y, pairSetoid.r x y → Fup x = Fup y := by
    rintro x y (rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · rfl
    · simp only [Fup, hHP, hHQ]
    · simp only [Fup, hHP, hHQ]
  have hGresp : ∀ x y, pairSetoid.r x y → Gup x = Gup y := by
    rintro x y (rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · rfl
    · simp only [Gup, hHP, hHQ]
    · simp only [Gup, hHP, hHQ]
  have hq : IsQuotientMap proj := isQuotientMap_quotient_mk'
  let f : C(Space, ℝ) :=
    ⟨Quotient.lift Fup hFresp, hq.continuous_iff.2 (H.continuous.max continuous_const)⟩
  let g : C(Space, ℝ) :=
    ⟨Quotient.lift Gup hGresp, hq.continuous_iff.2 (H.continuous.neg.max continuous_const)⟩
  have hdisj : Disjoint {x : Space | f x ≠ 0} {x : Space | g x ≠ 0} := by
    rw [disjoint_left]
    intro x hfx hgx
    obtain ⟨z, rfl⟩ := Quotient.exists_rep x
    have hpos : 0 < H z := by
      by_contra hle; exact hfx (max_eq_right (not_lt.1 hle))
    have hneg : 0 < -H z := by
      by_contra hle; exact hgx (max_eq_right (not_lt.1 hle))
    linarith
  have hcl_disj := hF f g hdisj
  have hp_cl : proj pointP ∈ closure {x : Space | f x ≠ 0} := by
    have hp : BetaNatIdentifiedPair.pointP ∈
        closure ((pure : ℕ → Ultrafilter ℕ) '' BetaNatIdentifiedPair.mod4Zero) := by
      rw [mem_closure_iff_nhds]
      intro W hW
      obtain ⟨_, ⟨B, rfl⟩, hBp, hBW⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.1 hW
      obtain ⟨n, hnB, hn0⟩ := Ultrafilter.nonempty_of_mem (inter_mem hBp mod4Zero_mem_pointP_nat)
      exact ⟨pure n, hBW (by simpa using hnB), ⟨n, hn0, rfl⟩⟩
    have himg := image_closure_subset_closure_image
      (continuous_quotient_mk'.comp isEmbedding_betaEmb.continuous)
      (mem_image_of_mem (proj ∘ betaEmb) hp)
    refine closure_mono ?_ himg
    rintro _ ⟨_, ⟨n, hn0, rfl⟩, rfl⟩
    change max (H (betaEmb (pure n))) 0 ≠ 0
    have hn1 : n ∉ BetaNatIdentifiedPair.mod4One := fun h ↦ by
      change n % 4 = 0 at hn0; change n % 4 = 1 at h; omega
    have hval : H (betaEmb (pure n)) = 1 / ((n : ℝ) + 1) := by
      rw [hH_on_beta, decayingExt_pure, decayingExt_pure]
      change (if n ∈ BetaNatIdentifiedPair.mod4Zero then 1 / ((n : ℝ) + 1) else 0) -
        (if n ∈ BetaNatIdentifiedPair.mod4One then 1 / ((n : ℝ) + 1) else 0) = _
      simp [hn0, hn1]
    rw [hval, max_eq_left (by positivity)]
    positivity
  have hq_cl : proj pointQ ∈ closure {x : Space | g x ≠ 0} := by
    have hq' : BetaNatIdentifiedPair.pointQ ∈
        closure ((pure : ℕ → Ultrafilter ℕ) '' BetaNatIdentifiedPair.mod4One) := by
      rw [mem_closure_iff_nhds]
      intro W hW
      obtain ⟨_, ⟨B, rfl⟩, hBq, hBW⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.1 hW
      obtain ⟨n, hnB, hn1⟩ := Ultrafilter.nonempty_of_mem (inter_mem hBq mod4One_mem_pointQ_nat)
      exact ⟨pure n, hBW (by simpa using hnB), ⟨n, hn1, rfl⟩⟩
    have himg := image_closure_subset_closure_image
      (continuous_quotient_mk'.comp isEmbedding_betaEmb.continuous)
      (mem_image_of_mem (proj ∘ betaEmb) hq')
    refine closure_mono ?_ himg
    rintro _ ⟨_, ⟨n, hn1, rfl⟩, rfl⟩
    change max (-H (betaEmb (pure n))) 0 ≠ 0
    have hn0 : n ∉ BetaNatIdentifiedPair.mod4Zero := fun h ↦ by
      change n % 4 = 0 at h; change n % 4 = 1 at hn1; omega
    have hval : H (betaEmb (pure n)) = -(1 / ((n : ℝ) + 1)) := by
      rw [hH_on_beta, decayingExt_pure, decayingExt_pure]
      change (if n ∈ BetaNatIdentifiedPair.mod4Zero then 1 / ((n : ℝ) + 1) else 0) -
        (if n ∈ BetaNatIdentifiedPair.mod4One then 1 / ((n : ℝ) + 1) else 0) = _
      simp [hn0, hn1]
    rw [hval, neg_neg, max_eq_left (by positivity)]
    positivity
  rw [← proj_pointP_eq_pointQ] at hq_cl
  exact (disjoint_left.1 hcl_disj) hp_cl hq_cl

/-- `Space` does not satisfy the countable chain condition (a pairwise disjoint family of nonempty
open sets in `β[0, ∞) \ [0, ∞)` has at most two members meeting `{pointP, pointQ}`, and the
remaining members descend to pairwise disjoint nonempty open sets in `Space`). -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro hccc
  refine BetaHalfLineRemainder.not_countableChainCondition fun S hSopen hSdisj ↦ ?_
  let S' : Set (Set BetaHalfLineRemainder.Space) := {U ∈ S | pointP ∉ U ∧ pointQ ∉ U}
  have hSp_sub : ({U ∈ S | pointP ∈ U} : Set (Set BetaHalfLineRemainder.Space)).Subsingleton := by
    intro U₁ h1 U₂ h2
    by_contra hne
    exact (disjoint_left.1 (hSdisj h1.1 h2.1 hne)) h1.2 h2.2
  have hSq_sub : ({U ∈ S | pointQ ∈ U} : Set (Set BetaHalfLineRemainder.Space)).Subsingleton := by
    intro U₁ h1 U₂ h2
    by_contra hne
    exact (disjoint_left.1 (hSdisj h1.1 h2.1 hne)) h1.2 h2.2
  have himg_cnt : ((fun U ↦ proj '' U) '' S').Countable := by
    refine hccc ((fun U ↦ proj '' U) '' S') ?_ ?_
    · rintro _ ⟨U, ⟨hUS, hpU, hqU⟩, rfl⟩
      exact ⟨isOpen_proj_image_of_saturated (hSopen U hUS).1 (iff_of_false hpU hqU),
        (hSopen U hUS).2.image proj⟩
    · rintro _ ⟨U₁, ⟨hU₁S, hp₁, hq₁⟩, rfl⟩ _ ⟨U₂, ⟨hU₂S, hp₂, hq₂⟩, rfl⟩ hne
      rw [Function.onFun, id_eq, id_eq, disjoint_left]
      rintro _ ⟨x₁, hx₁, rfl⟩ ⟨x₂, hx₂, hx₂₁⟩
      have hU₁₂ : U₁ ≠ U₂ := fun h ↦ hne (congrArg (fun U ↦ proj '' U) h)
      rcases proj_eq_iff.1 hx₂₁ with rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact (disjoint_left.1 (hSdisj hU₁S hU₂S hU₁₂)) hx₁ hx₂
      · exact hp₂ hx₂
      · exact hq₂ hx₂
  have hinj : InjOn (fun U : Set BetaHalfLineRemainder.Space ↦ proj '' U) S' := by
    intro U₁ ⟨_, hp₁, hq₁⟩ U₂ ⟨_, hp₂, hq₂⟩ heq
    have h1 := preimage_image_proj_of_saturated (iff_of_false hp₁ hq₁)
    have h2 := preimage_image_proj_of_saturated (iff_of_false hp₂ hq₂)
    dsimp only at heq
    rw [← h1, ← h2, heq]
  have hS'cnt : S'.Countable := countable_of_injective_of_countable_image hinj himg_cnt
  refine (hS'cnt.union (hSp_sub.countable.union hSq_sub.countable)).mono fun U hUS ↦ ?_
  by_cases hp : pointP ∈ U
  · exact Or.inr (Or.inl ⟨hUS, hp⟩)
  · by_cases hq : pointQ ∈ U
    · exact Or.inr (Or.inr ⟨hUS, hq⟩)
    · exact Or.inl ⟨hUS, hp, hq⟩

end BetaHalfLineIdentifiedPair

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CompactHausdorffOstaszewski
section _Consolidated_002

/-!
# Ostaszewski's space and its one-point compactification under diamond

Under Jensen's diamond principle (`OrdinalCombinatorics.Diamond`), we construct Ostaszewski's
locally compact, Hausdorff, zero-dimensional, first-countable, scattered, perfectly normal,
hereditarily separable, countably compact (hence sequentially compact), non-compact space
`OstaszewskiSpace h` on `OrdinalCombinatorics.OmegaOne`, together with its one-point
compactification `OstaszewskiCompact h := OnePoint (OstaszewskiSpace h)`.

The topology is obtained by instantiating the ordinal-layer scattered refinement
`CHScattered.SpaceOf` over the trivial one-point metric space `Unit` using the diamond guessing
sequence from `Conj3ScatteredNormalZD.Diamond.exists_diamondData`, and transporting it along a
bijection `OmegaOne ≃ Conj3ScatteredNormalZD.Point`.

All 28 properties of the Compact Hausdorff spaces study are settled for `OstaszewskiCompact h`:
it is an uncountable, compact, Hausdorff, scattered, zero-dimensional, completely normal,
hereditarily separable, countably tight, sequentially compact space of cardinality and weight at
most `𝔠` (with a nontrivial convergent sequence) that is neither sequential, radial,
Fréchet–Urysohn, first countable, perfectly normal, hereditarily paracompact, linearly orderable,
dyadic, Eberlein compact, Corson compact, connected, extremally disconnected, an F-space, nor
containing `βℕ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Filter Topology TopologicalSpace Function OnePoint
open scoped Cardinal

namespace TopologyByExample.Ostaszewski

open OrdinalCombinatorics Conj3ScatteredNormalZD

/-- Bottom element on `OrdinalCombinatorics.OmegaOne` from its well-founded linear order. -/
local instance : OrderBot OrdinalCombinatorics.OmegaOne :=
  WellFoundedLT.toOrderBot OrdinalCombinatorics.OmegaOne
/-- Successor order on `OrdinalCombinatorics.OmegaOne` from its well-founded linear order. -/
local instance : SuccOrder OrdinalCombinatorics.OmegaOne :=
  SuccOrder.ofLinearWellFoundedLT OrdinalCombinatorics.OmegaOne

/-! ### Stage data over the one-point metric target -/

/-- The trivial stage data over `Unit` built from a diamond guessing sequence on `Point`. -/
def unitStageData (D : DiamondData) : CHScattered.StageData Unit where
  proj := fun _ ↦ ()
  guess := D.guess

/-- The raw Ostaszewski space on `Point` associated to `DiamondData`. -/
abbrev RawSpace (D : DiamondData) : Type := CHScattered.SpaceOf (unitStageData D)

/-- View a subset of `Point` as a subset of `RawSpace D`. -/
abbrev rawSet (D : DiamondData) (A : Set Point) : Set (RawSpace D) := A

/-- `RawSpace D` is first countable via its basic clopen neighbourhoods. -/
instance instFirstCountableTopologyRawSpace (D : DiamondData) :
    FirstCountableTopology (RawSpace D) where
  nhds_generated_countable p :=
    (CHScattered.nhds_hasBasis_nhdSet (unitStageData D) p).isCountablyGenerated

/-- `RawSpace D` is weakly locally compact since every basic neighbourhood is compact open. -/
instance instWeaklyLocallyCompactSpaceRawSpace (D : DiamondData) :
    WeaklyLocallyCompactSpace (RawSpace D) where
  exists_compact_mem_nhds p :=
    ⟨CHScattered.nhdSet (unitStageData D) p 0,
      CHScattered.isCompact_nhdSet (unitStageData D) p 0,
      (CHScattered.isOpen_nhdSet (unitStageData D) p 0).mem_nhds
        (CHScattered.mem_N (unitStageData D) p 0)⟩

/-! ### Closure helpers on `RawSpace D` -/

private theorem mem_closure_iff_nhdSet (D : DiamondData) {S : Set (RawSpace D)} {p : RawSpace D} :
    p ∈ closure S ↔ ∀ k : ℕ, (CHScattered.nhdSet (unitStageData D) p k ∩ S).Nonempty := by
  rw [mem_closure_iff_nhds_basis (CHScattered.nhds_hasBasis_nhdSet (unitStageData D) p)]
  simp only [true_imp_iff]
  exact forall_congr' fun k ↦
    ⟨fun ⟨y, hyS, hyN⟩ ↦ ⟨y, hyN, hyS⟩, fun ⟨y, hyN, hyS⟩ ↦ ⟨y, hyS, hyN⟩⟩

private theorem closureBelow_eq_closure_inter_below (D : DiamondData)
    (α : OrdinalCombinatorics.OmegaOne) (A : Set Point) :
    rawSet D (closureBelow (CHScattered.N (unitStageData D)) α A) =
      closure (rawSet D A) ∩ CHScattered.belowOf (unitStageData D) α := by
  ext w
  change (w ∈ below α ∧ ∀ k : ℕ, (CHScattered.N (unitStageData D) w k ∩ A).Nonempty) ↔
    w ∈ closure (rawSet D A) ∧ w ∈ CHScattered.belowOf (unitStageData D) α
  rw [mem_closure_iff_nhdSet]
  exact and_comm

private theorem mem_closure_of_hits_closureBelow (D : DiamondData)
    {α : OrdinalCombinatorics.OmegaOne} {A : Set Point}
    {p : Point}
    (h : ∀ k : ℕ, (CHScattered.N (unitStageData D) p k ∩
      closureBelow (CHScattered.N (unitStageData D)) α A).Nonempty) :
    (p : RawSpace D) ∈ closure (rawSet D A) := by
  let p' : RawSpace D := p
  change p' ∈ closure (rawSet D A)
  rw [mem_closure_iff_nhdSet]
  intro k
  obtain ⟨q, hqN, hqcl⟩ := h k
  obtain ⟨m, hm⟩ := CHScattered.open_like_N (unitStageData D) p k hqN
  obtain ⟨a, haN, haA⟩ := hqcl.2 m
  exact ⟨a, hm haN, haA⟩

/-! ### Countable closed sets are compact -/

/-- Every countable closed subset of `RawSpace D` is compact. -/
theorem isCompact_of_isClosed_of_countable (D : DiamondData) {E : Set (RawSpace D)}
    (hEcl : IsClosed E) (hEc : E.Countable) : IsCompact E := by
  by_contra hnc
  obtain ⟨β, hβ⟩ := exists_bound_below_of_countable (S := E) hEc
  obtain ⟨γ, hγg, hγgt⟩ := D.stationary E (isClub_Ioi β)
  change β < γ at hγgt
  have hγne : γ ≠ ⊥ := ne_of_gt (bot_le.trans_lt hγgt)
  have hE_sub_γ : (E : Set Point) ⊆ below γ := fun p hp ↦ (hβ hp).trans hγgt
  have hguess_eq : D.guess γ = E := hγg.trans (inter_eq_left.2 hE_sub_γ)
  have hcl_eq : closureBelow (CHScattered.N (unitStageData D)) γ ((unitStageData D).guess γ) = E :=
    by
    have h1 := closureBelow_eq_closure_inter_below D γ ((unitStageData D).guess γ)
    have h2 : rawSet D ((unitStageData D).guess γ) = E := hguess_eq
    rw [h2, hEcl.closure_eq] at h1
    exact h1.trans (inter_eq_left.2 hE_sub_γ)
  have hncNear : CHScattered.NonCompactNear (unitStageData D) (CHScattered.N (unitStageData D)) γ
      (closureBelow (CHScattered.N (unitStageData D)) γ ((unitStageData D).guess γ)) () := by
    rw [hcl_eq]
    intro s k _
    have hUcomp : IsCompact (⋃ w ∈ s, CHScattered.nhdSet (unitStageData D) w 0) :=
      (Finset.finite_toSet s).isCompact_biUnion fun w _ ↦
        CHScattered.isCompact_nhdSet (unitStageData D) w 0
    have hnotSub : ¬ E ⊆ ⋃ w ∈ s, CHScattered.nhdSet (unitStageData D) w 0 := fun hsub ↦
      hnc (hUcomp.of_isClosed_subset hEcl hsub)
    obtain ⟨a, haE, haNot⟩ := not_subset.1 hnotSub
    refine ⟨a, haE, haNot, ?_⟩
    simp only [unitStageData, dist_self]
    positivity
  let p : Point := ⟨γ, γ, 0, le_rfl⟩
  have hp_hits : ∀ k : ℕ, (CHScattered.N (unitStageData D) p k ∩
      closureBelow (CHScattered.N (unitStageData D)) γ ((unitStageData D).guess γ)).Nonempty :=
    fun k ↦ CHScattered.hits_closureBelow (unitStageData D) hγne le_rfl rfl hncNear k
  have hp_cl : (p : RawSpace D) ∈ closure E := by
    have h := mem_closure_of_hits_closureBelow D hp_hits
    have h2 : rawSet D ((unitStageData D).guess γ) = E := hguess_eq
    rwa [h2] at h
  rw [hEcl.closure_eq] at hp_cl
  exact lt_asymm hγgt (hβ hp_cl)

/-! ### Uncountable subsets have cocountable closures -/

private theorem persist_nonCompactNear (D : DiamondData) {γ : OrdinalCombinatorics.OmegaOne}
    (hγne : γ ≠ ⊥)
    (hbase : CHScattered.NonCompactNear (unitStageData D) (CHScattered.N (unitStageData D)) γ
      (closureBelow (CHScattered.N (unitStageData D)) γ ((unitStageData D).guess γ)) ()) :
    ∀ α : OrdinalCombinatorics.OmegaOne, γ ≤ α →
      CHScattered.NonCompactNear (unitStageData D) (CHScattered.N (unitStageData D)) α
        (closureBelow (CHScattered.N (unitStageData D)) α ((unitStageData D).guess γ)) () ∧
      ∀ p : Point, p.level = α → (p : RawSpace D) ∈ closure (rawSet D ((unitStageData D).guess γ))
    := by
  intro α
  refine wellFounded_lt.induction (C := fun α ↦ γ ≤ α →
    CHScattered.NonCompactNear (unitStageData D) (CHScattered.N (unitStageData D)) α
      (closureBelow (CHScattered.N (unitStageData D)) α ((unitStageData D).guess γ)) () ∧
    ∀ p : Point, p.level = α →
      (p : RawSpace D) ∈ closure (rawSet D ((unitStageData D).guess γ))) α fun α ih hγα ↦ ?_
  have hαne : α ≠ ⊥ := ne_of_gt (lt_of_lt_of_le (bot_lt_iff_ne_bot.2 hγne) hγα)
  have hnc_all : CHScattered.NonCompactNear (unitStageData D) (CHScattered.N (unitStageData D)) α
      (closureBelow (CHScattered.N (unitStageData D)) α ((unitStageData D).guess γ)) () := by
    intro s k hs
    rcases eq_or_lt_of_le hγα with rfl | hγlt
    · exact hbase s k hs
    · by_cases hlim : IsSuccLimit α
      · obtain ⟨δ, hδγ, hδα, hδs⟩ : ∃ δ, γ ≤ δ ∧ δ < α ∧ ∀ w ∈ s, w.level < δ := by
          rcases s.eq_empty_or_nonempty with rfl | hsne
          · exact ⟨γ, le_rfl, hγlt, by simp⟩
          · let m := max γ (Order.succ (s.sup' hsne Point.level))
            have hmα : m < α :=
              max_lt hγlt (hlim.succ_lt ((Finset.sup'_lt_iff hsne).2 fun w hw ↦ hs w hw))
            exact ⟨m, le_max_left _ _, hmα, fun w hw ↦
              (Order.lt_succ_of_le (Finset.le_sup' Point.level hw)).trans_le (le_max_right _ _)⟩
        let a : Point := ⟨δ, δ, 0, le_rfl⟩
        have ha_cl : (a : RawSpace D) ∈ closure (rawSet D ((unitStageData D).guess γ)) :=
          (ih δ hδα hδγ).2 a rfl
        have ha_mem : a ∈
            closureBelow (CHScattered.N (unitStageData D)) α ((unitStageData D).guess γ) := by
          have heq := closureBelow_eq_closure_inter_below D α ((unitStageData D).guess γ)
          change (a : RawSpace D) ∈
            rawSet D (closureBelow (CHScattered.N (unitStageData D)) α ((unitStageData D).guess γ))
          rw [heq]
          exact ⟨ha_cl, hδα⟩
        have ha_not : a ∉ ⋃ w ∈ s, CHScattered.N (unitStageData D) w 0 := by
          intro hmem
          obtain ⟨w, hws, haw⟩ := mem_iUnion₂.1 hmem
          have hle : a.level ≤ w.level := by
            rcases CHScattered.sub_below_N (unitStageData D) w 0 haw with hlt | rfl
            · exact le_of_lt hlt
            · exact le_rfl
          exact not_lt.2 hle (hδs w hws)
        refine ⟨a, ha_mem, ha_not, ?_⟩
        simp only [unitStageData, dist_self]
        positivity
      · have hnotmin : ¬ IsMin α := fun hmin ↦ hαne (le_antisymm (hmin bot_le) bot_le)
        have hex : ∃ β, CovBy β α := by
          by_contra hall
          push Not at hall
          exact hlim ⟨hnotmin, fun β hβα ↦ hall β hβα⟩
        obtain ⟨β, hβα⟩ := hex
        have hβlt : β < α := hβα.lt
        have hγβ : γ ≤ β := by
          by_contra h
          exact hβα.2 (not_le.1 h) hγlt
        let n : ℕ := s.sup Point.copy + 1
        let a : Point := ⟨β, β, n, le_rfl⟩
        have ha_cl : (a : RawSpace D) ∈ closure (rawSet D ((unitStageData D).guess γ)) :=
          (ih β hβlt hγβ).2 a rfl
        have ha_mem : a ∈
            closureBelow (CHScattered.N (unitStageData D)) α ((unitStageData D).guess γ) := by
          have heq := closureBelow_eq_closure_inter_below D α ((unitStageData D).guess γ)
          change (a : RawSpace D) ∈
            rawSet D (closureBelow (CHScattered.N (unitStageData D)) α ((unitStageData D).guess γ))
          rw [heq]
          exact ⟨ha_cl, hβlt⟩
        have ha_not : a ∉ ⋃ w ∈ s, CHScattered.N (unitStageData D) w 0 := by
          intro hmem
          obtain ⟨w, hws, haw⟩ := mem_iUnion₂.1 hmem
          have hwβ : w.level ≤ β := hβα.le_of_lt (hs w hws)
          rcases CHScattered.sub_below_N (unitStageData D) w 0 haw with hlt | rfl
          · exact not_lt.2 hwβ hlt
          · have hle : a.copy ≤ s.sup Point.copy := Finset.le_sup (f := Point.copy) hws
            dsimp only [a, n] at hle
            omega
        refine ⟨a, ha_mem, ha_not, ?_⟩
        simp only [unitStageData, dist_self]
        positivity
  refine ⟨hnc_all, fun p hp ↦ ?_⟩
  exact mem_closure_of_hits_closureBelow D fun k ↦
    CHScattered.hits_closureBelow (unitStageData D) hαne hγα hp hnc_all k

/-- Every uncountable subset `A` of `RawSpace D` has an initial segment `A ∩ belowOf γ` whose
closure contains the entire tail `(belowOf γ)ᶜ`. -/
theorem exists_countable_dense_tail (D : DiamondData) {A : Set (RawSpace D)} (hA : ¬ A.Countable) :
    ∃ γ : OrdinalCombinatorics.OmegaOne, (CHScattered.belowOf (unitStageData D) γ)ᶜ ⊆
      closure (A ∩ CHScattered.belowOf (unitStageData D) γ) := by
  classical
  have hunb : ∀ δ : OrdinalCombinatorics.OmegaOne, ∃ a ∈ A, δ ≤ Point.level a := by
    intro δ
    by_contra h
    push Not at h
    exact hA ((countable_below δ).mono fun a ha ↦ h a ha)
  choose pick hpickA hpickLe using hunb
  let f : OrdinalCombinatorics.OmegaOne → OrdinalCombinatorics.OmegaOne :=
    fun δ ↦ Order.succ (Point.level (pick δ))
  have hcf : Order.cof OrdinalCombinatorics.OmegaOne ≠ ℵ₀ := cof_omegaOne_ne_aleph0
  let C1 : Set OrdinalCombinatorics.OmegaOne := {α | ∀ δ < α, f δ < α}
  have hC1 : IsClub C1 := IsClub.diag hcf fun δ ↦ isClub_Ioi (f δ)
  let C : Set OrdinalCombinatorics.OmegaOne := C1 ∩ {α | IsSuccLimit α}
  have hC : IsClub C := hC1.inter hcf isClub_limitStages
  obtain ⟨γ, hγg, hγC1, hγlim⟩ := D.stationary A hC
  have hγne : γ ≠ ⊥ := ne_of_gt hγlim.bot_lt
  have hbase : CHScattered.NonCompactNear (unitStageData D) (CHScattered.N (unitStageData D)) γ
      (closureBelow (CHScattered.N (unitStageData D)) γ ((unitStageData D).guess γ)) () := by
    intro s k hs
    obtain ⟨δ, hδγ, hδs⟩ : ∃ δ < γ, ∀ w ∈ s, w.level < δ := by
      rcases s.eq_empty_or_nonempty with rfl | hsne
      · exact ⟨⊥, hγlim.bot_lt, by simp⟩
      · let m := s.sup' hsne Point.level
        have hmγ : m < γ := (Finset.sup'_lt_iff hsne).2 fun w hw ↦ hs w hw
        exact ⟨Order.succ m, hγlim.succ_lt hmγ, fun w hw ↦
          Order.lt_succ_of_le (Finset.le_sup' Point.level hw)⟩
    let a : Point := pick δ
    have ha_lt_γ : a.level < γ := (Order.lt_succ a.level).trans (hγC1 δ hδγ)
    have ha_mem : a ∈
        closureBelow (CHScattered.N (unitStageData D)) γ ((unitStageData D).guess γ) := by
      refine ⟨ha_lt_γ, fun m ↦ ⟨a, CHScattered.mem_N (unitStageData D) a m, ?_⟩⟩
      change a ∈ D.guess γ
      rw [hγg]
      exact ⟨hpickA δ, ha_lt_γ⟩
    have ha_not : a ∉ ⋃ w ∈ s, CHScattered.N (unitStageData D) w 0 := by
      intro hmem
      obtain ⟨w, hws, haw⟩ := mem_iUnion₂.1 hmem
      have hle : a.level ≤ w.level := by
        rcases CHScattered.sub_below_N (unitStageData D) w 0 haw with hlt | rfl
        · exact le_of_lt hlt
        · exact le_rfl
      exact not_lt.2 (hpickLe δ) (lt_of_le_of_lt hle (hδs w hws))
    refine ⟨a, ha_mem, ha_not, ?_⟩
    simp only [unitStageData, dist_self]
    positivity
  have hpersist := persist_nonCompactNear D hγne hbase
  refine ⟨γ, fun p hp ↦ ?_⟩
  have hγp : γ ≤ Point.level p := not_lt.1 hp
  have hmem := (hpersist (Point.level p) hγp).2 p rfl
  have heq : rawSet D ((unitStageData D).guess γ) = A ∩ CHScattered.belowOf (unitStageData D) γ :=
    hγg
  rwa [heq] at hmem

/-- Every closed subset of `RawSpace D` is either countable or contains a cocountable tail
`(belowOf γ)ᶜ`. -/
theorem countable_or_tail_subset_of_isClosed (D : DiamondData) {F : Set (RawSpace D)}
    (hF : IsClosed F) :
    F.Countable ∨
      ∃ γ : OrdinalCombinatorics.OmegaOne, (CHScattered.belowOf (unitStageData D) γ)ᶜ ⊆ F := by
  by_cases hFc : F.Countable
  · exact Or.inl hFc
  · obtain ⟨γ, hγ⟩ := exists_countable_dense_tail D hFc
    refine Or.inr ⟨γ, hγ.trans ?_⟩
    exact (closure_mono inter_subset_left).trans (hF.closure_eq.subset)

/-! ### Hereditary separability, normality, perfect normality, and sequential compactness -/

/-- `RawSpace D` is hereditarily separable. -/
instance instHereditarilySeparableSpaceRawSpace (D : DiamondData) :
    HereditarilySeparableSpace (RawSpace D) := ⟨fun A ↦ by
  by_cases hAc : A.Countable
  · have : Countable A := hAc.to_subtype
    infer_instance
  · obtain ⟨γ, hγ⟩ := exists_countable_dense_tail D hAc
    let C : Set A := Subtype.val ⁻¹' (A ∩ CHScattered.belowOf (unitStageData D) γ)
    have hCc : C.Countable :=
      ((countable_below γ).mono inter_subset_right).preimage Subtype.val_injective
    refine ⟨⟨C, hCc, dense_iff_inter_open.2 fun U hUo ⟨a, haU⟩ ↦ ?_⟩⟩
    rw [isOpen_induced_iff] at hUo
    rcases hUo with ⟨V, hVo, rfl⟩
    change a.val ∈ V at haU
    by_cases haγ : a.val ∈ CHScattered.belowOf (unitStageData D) γ
    · exact ⟨a, haU, a.property, haγ⟩
    · have haCl : a.val ∈ closure (A ∩ CHScattered.belowOf (unitStageData D) γ) := hγ haγ
      obtain ⟨y, hyV, hyA, hyγ⟩ := mem_closure_iff.1 haCl V hVo haU
      exact ⟨⟨y, hyA⟩, hyV, hyA, hyγ⟩⟩

private theorem separatedNhds_of_countable_isClosed (D : DiamondData) {K L : Set (RawSpace D)}
    (hKc : IsClosed K) (hKcnt : K.Countable) (hLc : IsClosed L) (hKL : Disjoint K L) :
    SeparatedNhds K L := by
  have hKcomp : IsCompact K := isCompact_of_isClosed_of_countable D hKc hKcnt
  have hsep : ∀ x : K, ∃ k : ℕ, Disjoint (CHScattered.nhdSet (unitStageData D) x.val k) L := by
    intro x
    have hxL : x.val ∉ L := disjoint_left.1 hKL x.property
    obtain ⟨k, _, hk⟩ := (CHScattered.nhds_hasBasis_nhdSet (unitStageData D) x.val).mem_iff.1
      (hLc.isOpen_compl.mem_nhds hxL)
    exact ⟨k, disjoint_left.2 fun z hz hzL ↦ hk hz hzL⟩
  choose k hk using hsep
  obtain ⟨s, hs⟩ := hKcomp.elim_finite_subcover
    (fun x : K ↦ CHScattered.nhdSet (unitStageData D) x.val (k x))
    (fun x ↦ CHScattered.isOpen_nhdSet (unitStageData D) x.val (k x))
    (fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, CHScattered.mem_N (unitStageData D) x (k ⟨x, hx⟩)⟩)
  let W : Set (RawSpace D) := ⋃ x ∈ s, CHScattered.nhdSet (unitStageData D) x.val (k x)
  have hWclop : IsClopen W :=
    s.finite_toSet.isClopen_biUnion fun x _ ↦
      CHScattered.isClopen_nhdSet (unitStageData D) x.val (k x)
  have hWL : Disjoint W L := disjoint_iUnion₂_left.2 fun x _ ↦ hk x
  exact ⟨W, Wᶜ, hWclop.isOpen, hWclop.isClosed.isOpen_compl, hs, hWL.subset_compl_left,
    disjoint_compl_right⟩

/-- `RawSpace D` is normal. -/
instance instNormalSpaceRawSpace (D : DiamondData) : NormalSpace (RawSpace D) where
  normal F₁ F₂ hF₁ hF₂ hdisj := by
    rcases countable_or_tail_subset_of_isClosed D hF₁ with h1 | ⟨γ₁, hγ₁⟩
    · exact separatedNhds_of_countable_isClosed D hF₁ h1 hF₂ hdisj
    · rcases countable_or_tail_subset_of_isClosed D hF₂ with h2 | ⟨γ₂, hγ₂⟩
      · exact (separatedNhds_of_countable_isClosed D hF₂ h2 hF₁ hdisj.symm).symm
      · exfalso
        let p : RawSpace D := (⟨max γ₁ γ₂, max γ₁ γ₂, 0, le_rfl⟩ : Point)
        have hp1 : p ∈ F₁ := hγ₁ (not_lt.2 (le_max_left γ₁ γ₂))
        have hp2 : p ∈ F₂ := hγ₂ (not_lt.2 (le_max_right γ₁ γ₂))
        exact disjoint_left.1 hdisj hp1 hp2

/-- `RawSpace D` is perfectly normal (hence completely normal). -/
instance instPerfectlyNormalSpaceRawSpace (D : DiamondData) :
    PerfectlyNormalSpace (RawSpace D) where
  closed_gdelta F hF := by
    rcases countable_or_tail_subset_of_isClosed D hF with hFc | ⟨γ, hγ⟩
    · obtain ⟨γ, hγ⟩ := exists_bound_below_of_countable (S := F) hFc
      have hFeq : F = CHScattered.belowOf (unitStageData D) γ ∩
          ⋂ x ∈ CHScattered.belowOf (unitStageData D) γ \ F, ({x} : Set (RawSpace D))ᶜ := by
        ext p
        simp only [mem_inter_iff, mem_iInter, mem_compl_iff, mem_singleton_iff]
        constructor
        · intro hpF
          exact ⟨hγ hpF, fun x ⟨_, hxF⟩ hpx ↦ hxF (hpx ▸ hpF)⟩
        · rintro ⟨hpγ, h2⟩
          by_contra hpF
          exact h2 p ⟨hpγ, hpF⟩ rfl
      rw [hFeq]
      exact (CHScattered.isOpen_belowOf (unitStageData D) γ).isGδ.inter
        (IsGδ.biInter_of_isOpen ((countable_below γ).mono sdiff_subset) fun _ _ ↦
          isClosed_singleton.isOpen_compl)
    · have hFc_cnt : Fᶜ.Countable := (countable_below γ).mono fun p hp ↦
        not_not.1 fun hnot ↦ hp (hγ hnot)
      have hFeq : F = ⋂ x ∈ Fᶜ, ({x} : Set (RawSpace D))ᶜ := by
        ext p
        simp only [mem_iInter, mem_compl_iff, mem_singleton_iff]
        exact ⟨fun hpF x hxF hpx ↦ hxF (hpx ▸ hpF), fun h ↦ not_not.1 fun hpF ↦ h p hpF rfl⟩
      rw [hFeq]
      exact IsGδ.biInter_of_isOpen hFc_cnt fun _ _ ↦ isClosed_singleton.isOpen_compl

/-- `RawSpace D` is sequentially compact. -/
instance instSeqCompactSpaceRawSpace (D : DiamondData) : SeqCompactSpace (RawSpace D) := by
  rw [seqCompactSpace_iff]
  intro u _
  by_cases hcl : ∃ x : RawSpace D, MapClusterPt x atTop u
  · obtain ⟨x, hx⟩ := hcl
    have hstep : ∀ (N k : ℕ), ∃ n ≥ N, u n ∈ CHScattered.nhdSet (unitStageData D) x k := by
      intro N k
      have hfreq : ∃ᶠ n in atTop, u n ∈ CHScattered.nhdSet (unitStageData D) x k :=
        mapClusterPt_iff_frequently.1 hx _
          ((CHScattered.isOpen_nhdSet (unitStageData D) x k).mem_nhds
            (CHScattered.mem_N (unitStageData D) x k))
      exact Filter.frequently_atTop.1 hfreq N
    let φ : ℕ → ℕ := Nat.rec (Classical.choose (hstep 0 0)) fun k prev ↦
      Classical.choose (hstep (prev + 1) (k + 1))
    have hφ_mono : StrictMono φ := strictMono_nat_of_lt_succ fun k ↦
      Nat.lt_of_succ_le (Classical.choose_spec (hstep (φ k + 1) (k + 1))).1
    have hφ_mem : ∀ k : ℕ, u (φ k) ∈ CHScattered.nhdSet (unitStageData D) x k := by
      intro k
      cases k with
      | zero => exact (Classical.choose_spec (hstep 0 0)).2
      | succ k => exact (Classical.choose_spec (hstep (φ k + 1) (k + 1))).2
    refine ⟨x, mem_univ x, φ, hφ_mono, ?_⟩
    rw [(CHScattered.nhds_hasBasis_nhdSet (unitStageData D) x).tendsto_right_iff]
    intro k _
    refine eventually_atTop.2 ⟨k, fun n hn ↦ ?_⟩
    exact CHScattered.anti_N (unitStageData D) x hn (hφ_mem n)
  · exfalso
    push Not at hcl
    have hrange_closed : IsClosed (range u) := by
      rw [← closure_subset_iff_isClosed]
      intro x hx
      by_contra hxnot
      apply hcl x
      rw [mapClusterPt_iff_frequently]
      intro U hU
      rw [Filter.frequently_atTop]
      intro N
      let F : Set (RawSpace D) := u '' {n : ℕ | n < N}
      have hFc : IsClosed F := ((finite_lt_nat N).image u).isClosed
      have hxF : x ∉ F := fun ⟨n, _, hne⟩ ↦ hxnot ⟨n, hne⟩
      have hV : U \ F ∈ 𝓝 x := inter_mem hU (hFc.isOpen_compl.mem_nhds hxF)
      obtain ⟨y, hyV, n, rfl⟩ := mem_closure_iff_nhds.1 hx (U \ F) hV
      refine ⟨n, ?_, hyV.1⟩
      by_contra hlt
      exact hyV.2 ⟨n, not_le.1 hlt, rfl⟩
    have hcomp : IsCompact (range u) :=
      isCompact_of_isClosed_of_countable D hrange_closed (countable_range u)
    obtain ⟨x, -, hx⟩ := hcomp.exists_clusterPt (f := Filter.map u atTop)
      (le_principal_iff.2 (Filter.mem_map.2 (Eventually.of_forall fun n ↦ mem_range_self n)))
    exact hcl x hx

/-- `RawSpace D` is not compact. -/
theorem not_compactSpace_rawSpace (D : DiamondData) : ¬ CompactSpace (RawSpace D) := by
  intro _
  have hcov : (univ : Set (RawSpace D)) ⊆
      ⋃ α : OrdinalCombinatorics.OmegaOne, CHScattered.belowOf (unitStageData D) α :=
    fun p _ ↦ mem_iUnion.2 ⟨Order.succ (Point.level p), Order.lt_succ (Point.level p)⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover
    (fun α : OrdinalCombinatorics.OmegaOne ↦ CHScattered.belowOf (unitStageData D) α)
    (fun α ↦ CHScattered.isOpen_belowOf (unitStageData D) α) hcov
  have hcnt : (univ : Set (RawSpace D)).Countable :=
    (s.countable_toSet.biUnion fun α _ ↦ countable_below α).mono hs
  have hle : #Point ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.2 (countable_univ_iff.1 hcnt)
  rw [cardinal_point] at hle
  exact Cardinal.aleph0_lt_aleph_one.not_ge hle

/-! ### Ostaszewski's space on `OmegaOne` and its one-point compactification -/

/-- Fixed bijection identifying `OrdinalCombinatorics.OmegaOne` with `Point`. -/
def omegaOneEquivPoint : OrdinalCombinatorics.OmegaOne ≃ Point :=
  Classical.choice <| Cardinal.eq.1 <| by
    have hmkO : #OrdinalCombinatorics.OmegaOne = ℵ₁ := by
      simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0
    exact hmkO.trans cardinal_point.symm

/-- Fixed `DiamondData` extracted from `Diamond`. -/
def chosenDiamondData (h : Diamond) : DiamondData :=
  Classical.choice (Diamond.exists_diamondData h)

/-- Ostaszewski's space on `OrdinalCombinatorics.OmegaOne : Type 0` constructed from `Diamond`. -/
def OstaszewskiSpace (_h : Diamond) : Type := OrdinalCombinatorics.OmegaOne

/-- The topology on `OstaszewskiSpace h`, transported from `RawSpace (chosenDiamondData h)`. -/
instance instTopologicalSpaceOstaszewskiSpace (h : Diamond) :
    TopologicalSpace (OstaszewskiSpace h) :=
  TopologicalSpace.induced omegaOneEquivPoint
    (CHScattered.instTopologicalSpaceSpaceOf (unitStageData (chosenDiamondData h)))

/-- The defining homeomorphism between `OstaszewskiSpace h` and `RawSpace (chosenDiamondData h)`. -/
def ostaszewskiHomeomorph (h : Diamond) :
    OstaszewskiSpace h ≃ₜ RawSpace (chosenDiamondData h) :=
  (show OstaszewskiSpace h ≃ RawSpace (chosenDiamondData h) from omegaOneEquivPoint)
    |>.toHomeomorphOfIsInducing ⟨rfl⟩

/-- The one-point compactification of Ostaszewski's space (`Type 0`). -/
abbrev OstaszewskiCompact (h : Diamond) : Type := OnePoint (OstaszewskiSpace h)

/-! ### Properties of `OstaszewskiSpace h` -/

/-- `OstaszewskiSpace h` is Hausdorff. -/
instance instT2SpaceOstaszewskiSpace (h : Diamond) : T2Space (OstaszewskiSpace h) :=
  (ostaszewskiHomeomorph h).isEmbedding.t2Space

/-- `OstaszewskiSpace h` is weakly locally compact. -/
instance instWeaklyLocallyCompactSpaceOstaszewskiSpace (h : Diamond) :
    WeaklyLocallyCompactSpace (OstaszewskiSpace h) :=
  have : LocallyCompactSpace (OstaszewskiSpace h) :=
    (ostaszewskiHomeomorph h).isOpenEmbedding.locallyCompactSpace
  inferInstance

/-- `OstaszewskiSpace h` is first countable. -/
instance instFirstCountableTopologyOstaszewskiSpace (h : Diamond) :
    FirstCountableTopology (OstaszewskiSpace h) :=
  (ostaszewskiHomeomorph h).isEmbedding.firstCountableTopology

/-- `OstaszewskiSpace h` is zero-dimensional. -/
instance instZeroDimensionalSpaceOstaszewskiSpace (h : Diamond) :
    ZeroDimensionalSpace (OstaszewskiSpace h) :=
  zeroDimensionalSpace_of_isInducing (ostaszewskiHomeomorph h).isInducing

/-- `OstaszewskiSpace h` is scattered. -/
instance instScatteredSpaceOstaszewskiSpace (h : Diamond) :
    ScatteredSpace (OstaszewskiSpace h) :=
  ScatteredSpace.of_injective (ostaszewskiHomeomorph h).injective
    (ostaszewskiHomeomorph h).continuous

/-- `OstaszewskiSpace h` is normal. -/
instance instNormalSpaceOstaszewskiSpace (h : Diamond) :
    NormalSpace (OstaszewskiSpace h) :=
  (Homeomorph.normalSpace_iff (ostaszewskiHomeomorph h)).2 inferInstance

/-- `OstaszewskiSpace h` is perfectly normal. -/
instance instPerfectlyNormalSpaceOstaszewskiSpace (h : Diamond) :
    PerfectlyNormalSpace (OstaszewskiSpace h) :=
  (Homeomorph.perfectlyNormalSpace_iff (ostaszewskiHomeomorph h)).2 inferInstance

/-- `OstaszewskiSpace h` is completely normal. -/
instance instCompletelyNormalSpaceOstaszewskiSpace (h : Diamond) :
    CompletelyNormalSpace (OstaszewskiSpace h) :=
  inferInstance

/-- `OstaszewskiSpace h` is hereditarily separable. -/
instance instHereditarilySeparableSpaceOstaszewskiSpace (h : Diamond) :
    HereditarilySeparableSpace (OstaszewskiSpace h) :=
  (Homeomorph.hereditarilySeparableSpace_iff (ostaszewskiHomeomorph h)).2 inferInstance

/-- `OstaszewskiSpace h` is sequentially compact. -/
instance instSeqCompactSpaceOstaszewskiSpace (h : Diamond) :
    SeqCompactSpace (OstaszewskiSpace h) :=
  (Homeomorph.seqCompactSpace_iff (ostaszewskiHomeomorph h)).2 inferInstance

/-- `OstaszewskiSpace h` is countably compact. -/
instance instCountablyCompactSpaceOstaszewskiSpace (h : Diamond) :
    CountablyCompactSpace (OstaszewskiSpace h) :=
  inferInstance

/-- `OstaszewskiSpace h` is not compact. -/
theorem not_compactSpace_ostaszewskiSpace (h : Diamond) : ¬ CompactSpace (OstaszewskiSpace h) :=
  fun _ ↦ not_compactSpace_rawSpace (chosenDiamondData h)
    ((Homeomorph.compactSpace_iff (ostaszewskiHomeomorph h)).1 inferInstance)

/-- `OstaszewskiSpace h` has cardinality `ℵ₁`. -/
theorem cardinal_ostaszewskiSpace (h : Diamond) : #(OstaszewskiSpace h) = ℵ₁ := by
  simpa only [OstaszewskiSpace, Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0

/-! ### All 28 Compact Hausdorff study properties of `OstaszewskiCompact h` -/

/-- `OstaszewskiCompact h` is compact (ambient). -/
theorem compactSpace_ostaszewskiCompact (h : Diamond) : CompactSpace (OstaszewskiCompact h) :=
  inferInstance

/-- `OstaszewskiCompact h` is Hausdorff (ambient). -/
theorem t2Space_ostaszewskiCompact (h : Diamond) : T2Space (OstaszewskiCompact h) :=
  t2Space_onePoint

/-- `OstaszewskiCompact h` is uncountable (property 2: `countable` = false). -/
theorem not_countable_ostaszewskiCompact (h : Diamond) : ¬ Countable (OstaszewskiCompact h) := by
  rw [countable_onePoint_iff]
  intro _
  have hle : #(OstaszewskiSpace h) ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [cardinal_ostaszewskiSpace h] at hle
  exact Cardinal.aleph0_lt_aleph_one.not_ge hle

/-- `OstaszewskiCompact h` is infinite (property 1: `finite` = false). -/
theorem not_finite_ostaszewskiCompact (h : Diamond) : ¬ Finite (OstaszewskiCompact h) :=
  fun _ ↦ not_countable_ostaszewskiCompact h inferInstance

/-- `OstaszewskiCompact h` has cardinality at most `𝔠` (property 3). -/
theorem cardinalityAtMostContinuum_ostaszewskiCompact (h : Diamond) :
    #(OstaszewskiCompact h) ≤ 𝔠 := by
  have hmk : #(OstaszewskiCompact h) = ℵ₁ := by
    change #(Option (OstaszewskiSpace h)) = ℵ₁
    rw [Cardinal.mk_option, cardinal_ostaszewskiSpace h,
      Cardinal.add_one_eq (Cardinal.aleph0_le_aleph 1)]
  rw [hmk]
  exact Cardinal.aleph_one_le_continuum

/-- `OstaszewskiCompact h` has weight at most `𝔠` (property 4). -/
theorem weightAtMostContinuum_ostaszewskiCompact (h : Diamond) :
    WeightAtMostContinuum (OstaszewskiCompact h) :=
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    (cardinalityAtMostContinuum_ostaszewskiCompact h)

/-- `OstaszewskiCompact h` is scattered (property 20). -/
theorem scatteredSpace_ostaszewskiCompact (h : Diamond) :
    ScatteredSpace (OstaszewskiCompact h) :=
  inferInstance

/-- `OstaszewskiCompact h` is zero-dimensional (property 21). -/
theorem zeroDimensionalSpace_ostaszewskiCompact (h : Diamond) :
    ZeroDimensionalSpace (OstaszewskiCompact h) :=
  inferInstance

/-- `OstaszewskiCompact h` is completely normal (property 18). -/
theorem completelyNormalSpace_ostaszewskiCompact (h : Diamond) :
    CompletelyNormalSpace (OstaszewskiCompact h) :=
  completelyNormalSpace_onePoint

/-- `OstaszewskiCompact h` is hereditarily separable (property 19). -/
instance instHereditarilySeparableSpaceOstaszewskiCompact (h : Diamond) :
    HereditarilySeparableSpace (OstaszewskiCompact h) := ⟨fun T ↦ by
  let S : Set (OstaszewskiSpace h) := ((↑) : OstaszewskiSpace h → OstaszewskiCompact h) ⁻¹' T
  have : SeparableSpace S := HereditarilySeparableSpace.out S
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense S
  let imgD : Set (OstaszewskiCompact h) :=
    insert (∞ : OstaszewskiCompact h)
      (((↑) : OstaszewskiSpace h → OstaszewskiCompact h) '' (Subtype.val '' D))
  let D' : Set T := Subtype.val ⁻¹' imgD
  have hD'c : D'.Countable :=
    (((hDc.image Subtype.val).image _).insert _).preimage Subtype.val_injective
  refine ⟨⟨D', hD'c, dense_iff_inter_open.2 fun U hUo ⟨⟨z, hzT⟩, hzU⟩ ↦ ?_⟩⟩
  rw [isOpen_induced_iff] at hUo
  rcases hUo with ⟨V, hVo, rfl⟩
  change z ∈ V at hzU
  induction z using OnePoint.rec with
  | infty =>
    exact ⟨⟨∞, hzT⟩, hzU, mem_insert _ _⟩
  | coe x =>
    have hxS : x ∈ S := hzT
    have hxV : x ∈ ((↑) : OstaszewskiSpace h → OstaszewskiCompact h) ⁻¹' V := hzU
    have hUo' : IsOpen (Subtype.val ⁻¹' (((↑) : OstaszewskiSpace h → OstaszewskiCompact h) ⁻¹' V) :
        Set S) :=
      (hVo.preimage OnePoint.continuous_coe).preimage continuous_subtypeVal
    obtain ⟨d, hdV, hdD⟩ := hDd.inter_open_nonempty _ hUo' ⟨⟨x, hxS⟩, hxV⟩
    refine ⟨⟨(d.val : OstaszewskiCompact h), d.property⟩, hdV, ?_⟩
    exact Or.inr ⟨d.val, ⟨d, hdD, rfl⟩, rfl⟩⟩

/-- `OstaszewskiCompact h` is hereditarily separable (property 19, theorem form). -/
theorem hereditarilySeparableSpace_ostaszewskiCompact (h : Diamond) :
    HereditarilySeparableSpace (OstaszewskiCompact h) :=
  inferInstance

/-- `OstaszewskiCompact h` is separable (property 6). -/
theorem separableSpace_ostaszewskiCompact (h : Diamond) :
    SeparableSpace (OstaszewskiCompact h) :=
  CompactHausdorff.hereditarilySeparable_separable

/-- `OstaszewskiCompact h` satisfies the countable chain condition (property 7). -/
theorem ccc_ostaszewskiCompact (h : Diamond) :
    ∀ S : Set (Set (OstaszewskiCompact h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have := separableSpace_ostaszewskiCompact h
  countableChainCondition_of_separableSpace

/-- `OstaszewskiCompact h` has countable tightness (property 11). -/
theorem countablyTightSpace_ostaszewskiCompact (h : Diamond) :
    CountablyTightSpace (OstaszewskiCompact h) :=
  CompactHausdorff.hereditarilySeparable_countablyTight

/-- `OstaszewskiCompact h` is sequentially compact (property 13). -/
theorem seqCompactSpace_ostaszewskiCompact (h : Diamond) :
    SeqCompactSpace (OstaszewskiCompact h) :=
  inferInstance

/-- `OstaszewskiCompact h` has a nontrivial convergent sequence (property 14). -/
theorem hasNontrivialConvergentSequence_ostaszewskiCompact (h : Diamond) :
    HasNontrivialConvergentSequence (OstaszewskiCompact h) :=
  CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence
    (not_finite_ostaszewskiCompact h)

/-- `OstaszewskiCompact h` is not sequential (property 10): `OstaszewskiSpace h` is sequentially
closed inside it (being sequentially compact) yet not closed (being non-compact). -/
theorem not_sequentialSpace_ostaszewskiCompact (h : Diamond) :
    ¬ SequentialSpace (OstaszewskiCompact h) := by
  intro _
  let S : Set (OstaszewskiCompact h) := range ((↑) : OstaszewskiSpace h → OstaszewskiCompact h)
  have hSseq : IsSeqClosed S := by
    intro u z hu huz
    choose v hv using hu
    obtain ⟨x, -, φ, hφ, hx⟩ :=
      SeqCompactSpace.isSeqCompact_univ (x := v) (fun _ ↦ mem_univ _)
    have h1 : Tendsto (u ∘ φ) atTop (𝓝 (x : OstaszewskiCompact h)) := by
      have hc := (OnePoint.continuous_coe.tendsto x).comp hx
      exact hc.congr fun n ↦ hv (φ n)
    have h2 : Tendsto (u ∘ φ) atTop (𝓝 z) := huz.comp hφ.tendsto_atTop
    have hzx : z = (x : OstaszewskiCompact h) := tendsto_nhds_unique h2 h1
    exact ⟨x, hzx.symm⟩
  have hSclosed : IsClosed S := hSseq.isClosed
  have hinf_open : IsOpen ({(∞ : OstaszewskiCompact h)} : Set (OstaszewskiCompact h)) := by
    have hEq : ({(∞ : OstaszewskiCompact h)} : Set (OstaszewskiCompact h)) = Sᶜ := by
      ext z
      induction z using OnePoint.rec with
      | infty =>
        simp only [mem_singleton_iff, mem_compl_iff, S, mem_range, true_iff]
        rintro ⟨x, hx⟩
        exact OnePoint.coe_ne_infty x hx
      | coe x =>
        simp only [mem_singleton_iff, mem_compl_iff, S, mem_range, OnePoint.coe_ne_infty,
          false_iff, not_not]
        exact ⟨x, rfl⟩
    rw [hEq]
    exact hSclosed.isOpen_compl
  have hcomp : IsCompact (univ : Set (OstaszewskiSpace h)) := by
    have h1 := (OnePoint.isOpen_iff_of_mem (mem_singleton (∞ : OstaszewskiCompact h))).1 hinf_open
    have hpre : (((↑) : OstaszewskiSpace h → OstaszewskiCompact h) ⁻¹' {∞})ᶜ = univ := by
      ext x
      simp
    simpa only [hpre] using h1.2
  exact not_compactSpace_ostaszewskiSpace h (isCompact_univ_iff.1 hcomp)

/-- `OstaszewskiCompact h` is not Fréchet–Urysohn (property 9). -/
theorem not_frechetUrysohnSpace_ostaszewskiCompact (h : Diamond) :
    ¬ FrechetUrysohnSpace (OstaszewskiCompact h) :=
  fun _ ↦ not_sequentialSpace_ostaszewskiCompact h inferInstance

/-- `OstaszewskiCompact h` is not first countable (property 8). -/
theorem not_firstCountableTopology_ostaszewskiCompact (h : Diamond) :
    ¬ FirstCountableTopology (OstaszewskiCompact h) :=
  fun _ ↦ not_countable_ostaszewskiCompact h
    CompactHausdorff.compact_t2_scattered_firstCountable_countable

/-- `OstaszewskiCompact h` is not metrizable (property 5). -/
theorem not_metrizableSpace_ostaszewskiCompact (h : Diamond) :
    ¬ MetrizableSpace (OstaszewskiCompact h) :=
  fun _ ↦ not_firstCountableTopology_ostaszewskiCompact h inferInstance

/-- `OstaszewskiCompact h` is not radial (property 12). -/
theorem not_radialSpace_ostaszewskiCompact (h : Diamond) :
    ¬ RadialSpace (OstaszewskiCompact h) := by
  intro _
  have := countablyTightSpace_ostaszewskiCompact h
  exact not_frechetUrysohnSpace_ostaszewskiCompact h
    CompactHausdorff.radial_countablyTight_frechetUrysohn

/-- `OstaszewskiCompact h` does not contain a copy of `βℕ` (property 15). -/
theorem not_containsBetaNat_ostaszewskiCompact (h : Diamond) :
    ¬ ContainsBetaNat (OstaszewskiCompact h) :=
  fun _ ↦ CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum
    (cardinalityAtMostContinuum_ostaszewskiCompact h)

/-- `OstaszewskiCompact h` is not perfectly normal (property 16). -/
theorem not_perfectlyNormalSpace_ostaszewskiCompact (h : Diamond) :
    ¬ PerfectlyNormalSpace (OstaszewskiCompact h) :=
  fun _ ↦ not_firstCountableTopology_ostaszewskiCompact h
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

/-- `OstaszewskiCompact h` is not hereditarily paracompact (property 17). -/
theorem not_hereditarilyParacompactSpace_ostaszewskiCompact (h : Diamond) :
    ¬ HereditarilyParacompactSpace (OstaszewskiCompact h) :=
  fun _ ↦ not_perfectlyNormalSpace_ostaszewskiCompact h
    (CompactHausdorff.hereditarilyParacompact_ccc_normal_t1_perfectlyNormal
      (ccc_ostaszewskiCompact h))

/-- `OstaszewskiCompact h` is not an F-space (property 23). -/
theorem not_fSpace_ostaszewskiCompact (h : Diamond) :
    ¬ FSpace (OstaszewskiCompact h) :=
  fun _ ↦ CompactHausdorff.fSpace_completelyRegular_t2_not_hasNontrivialConvergentSequence
    (hasNontrivialConvergentSequence_ostaszewskiCompact h)

/-- `OstaszewskiCompact h` is not extremally disconnected (property 22). -/
theorem not_extremallyDisconnected_ostaszewskiCompact (h : Diamond) :
    ¬ ExtremallyDisconnected (OstaszewskiCompact h) :=
  fun _ ↦ not_fSpace_ostaszewskiCompact h CompactHausdorff.extremallyDisconnected_fSpace

/-- `OstaszewskiCompact h` is not linearly orderable (property 24). -/
theorem not_linearlyOrderable_ostaszewskiCompact (h : Diamond) :
    ¬ ∃ o : LinearOrder (OstaszewskiCompact h),
      @OrderTopology (OstaszewskiCompact h) _ o.toPreorder :=
  fun ho ↦ not_radialSpace_ostaszewskiCompact h (CompactHausdorff.linearlyOrderable_radial ho)

/-- `OstaszewskiCompact h` is not dyadic (property 25). -/
theorem not_dyadicSpace_ostaszewskiCompact (h : Diamond) :
    ¬ DyadicSpace (OstaszewskiCompact h) :=
  fun _ ↦ not_countable_ostaszewskiCompact h CompactHausdorff.dyadic_scattered_countable

/-- `OstaszewskiCompact h` is not Corson compact (property 27). -/
theorem not_corsonCompactSpace_ostaszewskiCompact (h : Diamond) :
    ¬ CorsonCompactSpace (OstaszewskiCompact h) :=
  fun _ ↦ not_frechetUrysohnSpace_ostaszewskiCompact h
    CompactHausdorff.corsonCompact_frechetUrysohn

/-- `OstaszewskiCompact h` is not Eberlein compact (property 26). -/
theorem not_eberleinCompactSpace_ostaszewskiCompact (h : Diamond) :
    ¬ EberleinCompactSpace (OstaszewskiCompact h) :=
  fun _ ↦ not_corsonCompactSpace_ostaszewskiCompact h
    CompactHausdorff.eberleinCompact_corsonCompact

/-- `OstaszewskiCompact h` is not connected (property 28). -/
theorem not_preconnectedSpace_ostaszewskiCompact (h : Diamond) :
    ¬ PreconnectedSpace (OstaszewskiCompact h) := by
  intro _
  let D := chosenDiamondData h
  let p : RawSpace D := (⟨⊥, ⊥, 0, le_rfl⟩ : Point)
  let K : Set (OstaszewskiSpace h) :=
    (ostaszewskiHomeomorph h) ⁻¹' CHScattered.nhdSet (unitStageData D) p 0
  have hKc : IsCompact K :=
    (ostaszewskiHomeomorph h).isClosedEmbedding.isCompact_preimage
      (CHScattered.isCompact_nhdSet (unitStageData D) p 0)
  have hKclop : IsClopen K :=
    (CHScattered.isClopen_nhdSet (unitStageData D) p 0).preimage
      (ostaszewskiHomeomorph h).continuous
  have hKempty : K = ∅ := preconnectedSpace_onePoint_iff.1 inferInstance K hKclop hKc
  have hmem : (ostaszewskiHomeomorph h).symm p ∈ K := by
    change (ostaszewskiHomeomorph h) ((ostaszewskiHomeomorph h).symm p) ∈
      CHScattered.nhdSet (unitStageData D) p 0
    rw [(ostaszewskiHomeomorph h).apply_symm_apply]
    exact CHScattered.mem_N (unitStageData D) p 0
  rw [hKempty] at hmem
  exact hmem

/-- `OstaszewskiCompact h` is nontrivial (distinct points `∞` and a base point). -/
instance instNontrivialOstaszewskiCompact (h : Diamond) :
    Nontrivial (OstaszewskiCompact h) :=
  ⟨⟨(∞ : OstaszewskiCompact h),
    ((ostaszewskiHomeomorph h).symm ⟨⊥, ⊥, 0, le_rfl⟩ : OstaszewskiSpace h),
    OnePoint.infty_ne_coe _⟩⟩

end TopologyByExample.Ostaszewski

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.PuncturedFedorchuk
section _Consolidated_003

/-!
# Removing a point of Fedorchuk's compactum

A nonisolated point of a compact sequentially discrete Hausdorff space leaves
a noncompact countably compact space. Its compact-complement topology is
sequentially discrete as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample
open OrdinalCombinatorics
variable {X : Type*} [TopologicalSpace X] [T2Space X]

omit [T2Space X] in
/-- Deleting a point of a sequentially discrete compactum preserves countable compactness. -/
theorem countablyCompactSpace_puncture [CompactSpace X] [SequentiallyDiscreteSpace X] (p : X) :
    CountablyCompactSpace ({p}ᶜ : Set X) := by
  apply isCountablyCompact_iff_countablyCompactSpace.mp
  apply IsCountablyCompact.of_seq_clusterPt
  intro u hu
  have hn : ¬Tendsto u atTop (𝓝 p) := by
    intro ht
    obtain ⟨n, hn, he⟩ :=
      (hu.and (SequentiallyDiscreteSpace.eventually_eq_of_tendsto u p ht)).exists
    exact hn he
  rw [tendsto_nhds] at hn
  push Not at hn
  obtain ⟨U, ho, hp, h⟩ := hn
  have hf : ∃ᶠ n in atTop, u n ∈ Uᶜ := not_eventually.mp h
  obtain ⟨f, ht, hf⟩ := frequently_iff_seq_forall.mp hf
  obtain ⟨x, hx, hc⟩ := ho.isClosed_compl.isCompact.isCountablyCompact.seq_clusterPt
    (u ∘ f) (Eventually.of_forall hf)
  exact ⟨x, fun he ↦ hx (he.symm ▸ hp), hc.of_comp ht⟩

namespace CompactComplementCopy

/-- Local compactness and countable compactness place infinitely many terms of every
sequence in one compact set. This suffices to test sequential discreteness. -/
theorem sequentiallyDiscreteSpace_of_countablyCompact [SequentiallyDiscreteSpace X]
    [WeaklyLocallyCompactSpace X] [CountablyCompactSpace X] :
    SequentiallyDiscreteSpace (CompactComplementCopy X) where
  eventually_eq_of_tendsto u x hu := by
    by_contra h
    have hf : ∃ᶠ n in atTop, u n ≠ x := not_eventually.mp h
    obtain ⟨f, ht, hf⟩ := frequently_iff_seq_forall.mp hf
    obtain ⟨y, -, hy⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt
      (of.symm ∘ u ∘ f) (Eventually.of_forall fun _ ↦ mem_univ _)
    obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds y
    have hfreq : ∃ᶠ n in atTop, of.symm (u (f n)) ∈ K :=
      hy.frequently (p := (· ∈ K)) hn
    obtain ⟨g, hg, hK⟩ := frequently_iff_seq_forall.mp hfreq
    let L := insert (of.symm x) K
    have hx : x ∈ of '' L := ⟨_, mem_insert _ _, of.apply_symm_apply x⟩
    have hu' : Tendsto (u ∘ f ∘ g) atTop (𝓝[of '' L] x) :=
      tendsto_nhdsWithin_iff.mpr ⟨hu.comp (ht.comp hg), Eventually.of_forall fun n ↦
        ⟨_, mem_insert_of_mem _ (hK n), of.apply_symm_apply _⟩⟩
    obtain ⟨n, he⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
      ((continuousOn_symm (hk.insert _) x hx).tendsto.comp hu')).exists
    exact hf (g n) (of.symm.injective he)

theorem hereditarilySeparableSpace [HereditarilySeparableSpace X] :
    HereditarilySeparableSpace (CompactComplementCopy X) where
  out A := by
    let B := of ⁻¹' A
    have : SeparableSpace B := HereditarilySeparableSpace.out B
    let f : B → A := fun x ↦ ⟨of x, x.property⟩
    have hs : Function.Surjective f := by
      rintro ⟨x, hx⟩
      exact ⟨⟨of.symm x, by simpa [B]⟩, Subtype.ext (of.apply_symm_apply x)⟩
    exact hs.denseRange.separableSpace
      ((continuous_of.comp continuous_subtypeVal).subtype_mk _)

end CompactComplementCopy

namespace PuncturedFedorchuk
variable (d : Diamond)

theorem exists_point : ∃ p : Fedorchuk.Space d, ¬IsOpen {p} := by
  by_contra! h
  have : DiscreteTopology (Fedorchuk.Space d) := discreteTopology_iff_isOpen_singleton.mpr h
  exact Fedorchuk.not_finite d finite_of_compact_of_discrete

/-- A nonisolated point of the compactum. -/
def point := (exists_point d).choose

/-- Fedorchuk's compactum with a nonisolated point removed. -/
abbrev Space := ↥({point d}ᶜ : Set (Fedorchuk.Space d))

theorem t2Space : T2Space (Space d) := inferInstance

instance locallyCompactSpace : LocallyCompactSpace (Space d) :=
  isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal.locallyCompactSpace

theorem not_compactSpace : ¬CompactSpace (Space d) := by
  intro h
  exact (exists_point d).choose_spec
    (isClosed_compl_iff.mp (isCompact_iff_compactSpace.mpr h).isClosed)

instance sequentiallyDiscreteAmbient : SequentiallyDiscreteSpace (Fedorchuk.Space d) :=
  CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
    Fedorchuk.not_hasNontrivialConvergentSequence

instance countablyCompactSpace : CountablyCompactSpace (Space d) :=
  countablyCompactSpace_puncture (point d)

instance sequentiallyDiscreteSpace : SequentiallyDiscreteSpace (Space d) where
  eventually_eq_of_tendsto u x hu :=
    (SequentiallyDiscreteSpace.eventually_eq_of_tendsto (Subtype.val ∘ u) x.val
      (continuous_subtypeVal.continuousAt.tendsto.comp hu)).mono fun _ he ↦ Subtype.ext he

instance hereditarilySeparableSpace : HereditarilySeparableSpace (Space d) where
  out A := by
    have he : IsEmbedding (fun x : A ↦ x.val.val) :=
      IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
    exact (Homeomorph.separableSpace_iff he.toHomeomorph).mpr
      (HereditarilySeparableSpace.out _)

theorem countablyTightSpace : CountablyTightSpace (Space d) :=
  CompactHausdorff.hereditarilySeparable_countablyTight

/-- The same puncture with compact complements as nonempty open sets. -/
abbrev CoSpace := CompactComplementCopy (Space d)

theorem coCompactSpace : CompactSpace (CoSpace d) := inferInstance
theorem coLocallyCompactSpace : LocallyCompactSpace (CoSpace d) := inferInstance
theorem coCoherentSpace : CoherentSpace (CoSpace d) := inferInstance

theorem coSequentiallyDiscreteSpace : SequentiallyDiscreteSpace (CoSpace d) :=
  CompactComplementCopy.sequentiallyDiscreteSpace_of_countablyCompact

theorem coNot_kcSpace : ¬KCSpace (CoSpace d) :=
  CompactComplementCopy.not_kcSpace (not_compactSpace d)

theorem coCountablyTightSpace : CountablyTightSpace (CoSpace d) := by
  have : HereditarilySeparableSpace (CoSpace d) := CompactComplementCopy.hereditarilySeparableSpace
  exact CompactHausdorff.hereditarilySeparable_countablyTight

end PuncturedFedorchuk
end TopologyByExample

end

end _Consolidated_003
