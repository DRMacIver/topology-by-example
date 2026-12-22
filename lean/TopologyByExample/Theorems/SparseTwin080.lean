/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Metrizable.ContinuousMap
public import TopologyByExample.Theorems.Morita.Pairs

/-!
# `TopologyByExample.Theorems.SparseTwin080`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.Morita.Compact
section _Consolidated_001

/-!
# A compact space satisfying the hypothesis of Morita's conjecture M(b) is metrizable

Write `MoritaBHyp X` for the hypothesis of Morita's conjecture M(b): the product `X × Y` is
normal for every normal `T₁` space `Y` whose products `Y × M` with metrizable spaces `M` are all
normal (we call such `Y` a test space). We prove:

* the hypothesis passes to closed subspaces and, for `T₁` spaces, to the square `X × X`: if `Y`
  is a test space, so is `X × Y`, because `(X × Y) × M` is homeomorphic to `X × (Y × M)` and
  `Y × M` is again a test space;
* a compact Hausdorff space `X` such that every family of open subsets of `X × X` has a countable
  subfamily with the same union is metrizable. The complement of the diagonal is a countable
  union of closed sets `F s` (regularity and the countable-subfamily property); Urysohn functions
  `f s` on `X × X`, vanishing on the diagonal and equal to `1` on `F s`, give a continuous
  injection `x ↦ (s ↦ f s (x, ·))` of `X` into a countable product of the metrizable spaces
  `C(X, ℝ)`, which is an embedding because `X` is compact;
* combining these with the hereditary Lindelöf property of compact spaces `Z` with
  `Z × BingH Omega1` normal (Bing's Example H is a test space), a compact Hausdorff space
  satisfying `MoritaBHyp` is metrizable.

## Main results

* `TopologyByExample.Morita.MoritaBHyp`: the hypothesis of Morita's conjecture M(b).
* `TopologyByExample.Morita.MoritaBHyp.prod_self`, `TopologyByExample.Morita.MoritaBHyp.subtype`.
* `TopologyByExample.Morita.metrizableSpace_of_countable_biUnion_prod`.
* `TopologyByExample.Morita.metrizableSpace_of_compact_of_moritaB_hyp`.

## References

The argument is our own reconstruction of Bing-type product arguments in the style of K. Chiba's
1985 thesis (read for its arguments on products with Bing-type spaces); nothing here is claimed to
be new. This file is used in the proof of Morita's conjecture M(b) (catalogue problem
TBE-OP-0042) in `TopologyByExample.OpenProblems.Solutions.Morita.ConjecturesBC`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Morita

/-- The hypothesis of Morita's conjecture M(b) on `X`: `X × Y` is normal for every normal `T₁`
space `Y` whose product with every metrizable space is normal. -/
def MoritaBHyp (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], NormalSpace Y → T1Space Y →
    (∀ (M : Type) [TopologicalSpace M], MetrizableSpace M → NormalSpace (Y × M)) →
    NormalSpace (X × Y)

/-- If all products of `Y` with metrizable spaces are normal, the same holds for `Y × M` with
`M` metrizable. -/
theorem normalSpace_prod_prod_of_metrizable {Y M : Type} [TopologicalSpace Y]
    [TopologicalSpace M] [MetrizableSpace M]
    (hY : ∀ (M : Type) [TopologicalSpace M], MetrizableSpace M → NormalSpace (Y × M))
    (M' : Type) [TopologicalSpace M'] [MetrizableSpace M'] : NormalSpace ((Y × M) × M') :=
  have := hY (M × M') inferInstance
  (Homeomorph.prodAssoc Y M M').symm.normalSpace

namespace MoritaBHyp

variable {X : Type} [TopologicalSpace X]

/-- If `X` satisfies the hypothesis of M(b) and `Y` is a test space, then all products of
`X × Y` with metrizable spaces are normal. -/
theorem normalSpace_prod_prod (hX : MoritaBHyp X) {Y : Type} [TopologicalSpace Y]
    [T1Space Y]
    (hY : ∀ (M : Type) [TopologicalSpace M], MetrizableSpace M → NormalSpace (Y × M))
    (M : Type) [TopologicalSpace M] [MetrizableSpace M] : NormalSpace ((X × Y) × M) :=
  have := hX (Y × M) (hY M inferInstance) inferInstance fun M' _ _ ↦
    normalSpace_prod_prod_of_metrizable hY M'
  (Homeomorph.prodAssoc X Y M).symm.normalSpace

/-- For a `T₁` space, the hypothesis of M(b) passes to the square. -/
theorem prod_self [T1Space X] (hX : MoritaBHyp X) : MoritaBHyp (X × X) := by
  intro Y _ hNY hTY hY
  have hXY : NormalSpace (X × Y) := hX Y hNY hTY hY
  have := hX (X × Y) hXY inferInstance fun M _ _ ↦ hX.normalSpace_prod_prod hY M
  exact (Homeomorph.prodAssoc X X Y).symm.normalSpace

/-- The hypothesis of M(b) passes to closed subspaces. -/
theorem subtype (hX : MoritaBHyp X) {K : Set X} (hK : IsClosed K) : MoritaBHyp K := by
  intro Y _ hNY hTY hY
  have := hX Y hNY hTY hY
  exact (hK.isClosedEmbedding_subtypeVal.prodMap IsClosedEmbedding.id).normalSpace

end MoritaBHyp

/-- A compact Hausdorff space `X` such that every family of open subsets of `X × X` has a
countable subfamily with the same union is metrizable. -/
theorem metrizableSpace_of_countable_biUnion_prod {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X]
    (h : ∀ (ι : Type) (U : ι → Set (X × X)), (∀ i, IsOpen (U i)) →
      ∃ s : Set ι, s.Countable ∧ ⋃ i ∈ s, U i = ⋃ i, U i) : MetrizableSpace X := by
  classical
  let O : Set (X × X) := (diagonal X)ᶜ
  have hO : IsOpen O := isClosed_diagonal.isOpen_compl
  have hF : ∀ w : O, ∃ t ∈ 𝓝 (w : X × X), IsClosed t ∧ t ⊆ O := fun w ↦
    exists_mem_nhds_isClosed_subset (hO.mem_nhds w.property)
  choose F hFw hFc hFO using hF
  obtain ⟨s, hs, hsU⟩ := h O (fun w ↦ interior (F w)) fun _ ↦ isOpen_interior
  have hcov : ∀ x y : X, x ≠ y → ∃ w ∈ s, (x, y) ∈ F w := by
    intro x y hxy
    have hmem : (x, y) ∈ ⋃ w : O, interior (F w) :=
      mem_iUnion.2 ⟨⟨(x, y), hxy⟩, mem_interior_iff_mem_nhds.2 (hFw ⟨(x, y), hxy⟩)⟩
    rw [← hsU] at hmem
    obtain ⟨w, hw, hxyw⟩ := mem_iUnion₂.1 hmem
    exact ⟨w, hw, interior_subset hxyw⟩
  have hf : ∀ w : O, ∃ f : C(X × X, ℝ), EqOn f 0 (diagonal X) ∧ EqOn f 1 (F w) := by
    intro w
    obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed isClosed_diagonal (hFc w)
      (disjoint_compl_right.mono_right (hFO w))
    exact ⟨f, hf0, hf1⟩
  choose f hf0 hf1 using hf
  have := hs.to_subtype
  let G : X → (s → C(X, ℝ)) := fun x w ↦ (f w).curry x
  have hG : Continuous G := continuous_pi fun w ↦ (f w).curry.continuous
  have hGi : Function.Injective G := by
    intro x y hxy
    by_contra hne
    obtain ⟨w, hw, hxyw⟩ := hcov x y hne
    have he := congrArg (fun φ : s → C(X, ℝ) ↦ φ ⟨w, hw⟩ y) hxy
    have h1 : f w (x, y) = 1 := hf1 w hxyw
    have h0 : f w (y, y) = 0 := hf0 w (mem_diagonal y)
    simp only [G, ContinuousMap.curry_apply] at he
    rw [h1, h0] at he
    exact one_ne_zero he
  exact (hG.isClosedEmbedding hGi).isEmbedding.metrizableSpace

/-- **A compact Hausdorff space satisfying the hypothesis of M(b) is metrizable.** -/
theorem metrizableSpace_of_compact_of_moritaB_hyp {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hX : MoritaBHyp X) : MetrizableSpace X := by
  have hN : NormalSpace ((X × X) × BingH Omega1) :=
    hX.prod_self (BingH Omega1) inferInstance inferInstance fun M _ _ ↦
      BingH.normalSpace_prod_metrizable M
  exact metrizableSpace_of_countable_biUnion_prod fun _ U hU ↦
    exists_countable_biUnion_eq_iUnion hN U hU

end TopologyByExample.Morita

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.Morita.Defs
section _Consolidated_002

/-!
# Morita P-spaces, nonshrinking ω₁-covers, and two statements

This file fixes the shared interfaces for the second half of the argument for Morita's conjecture
M(b).

* `IsMoritaPSpace Z`: `Z` is a P-space in the sense of K. Morita. For every set `I` and every family
  `U σ` of open sets indexed by finite sequences `σ` of elements of `I`, increasing along prefixes,
  there are closed sets `F σ ⊆ U σ` such that for every infinite sequence `ψ`, if the sets
  `U (ψ 0, …, ψ (n - 1))` cover `Z`, so do the sets `F (ψ 0, …, ψ (n - 1))`. Finite sequences are
  lists, the order is the prefix order `List.IsPrefix` (written `σ <+: τ`), and the initial segment
  of length `n` of `ψ : ℕ → I` is `List.ofFn fun i : Fin n => ψ i`.
* `NonshrinkingCover κ Z`: an increasing open cover `W μ` (`μ < ω₁`) of `Z`, continuous at limit
  stages (every point of `W μ` lies in some `W (succ ν)` with `ν < μ`), such that no family of at
  most `κ` closed sets, each inside some `W μ`, covers `Z`.
* `BaloghSpaces`: the statement that for every cardinal `κ ≥ ℵ₁` there is a normal `T₁` Morita
  P-space with a nonshrinking ω₁-cover for `κ` (Z. Balogh's theorem).
* `MoritaPTheorem`: the statement that the product of a normal Morita P-space with a metrizable
  space is normal (one direction of K. Morita's characterization).

The last two are statements only; nothing here proves them.

## References

* K. Morita, Products of normal spaces with metric spaces, Math. Ann. 154 (1964) 365–382.
* Z. Balogh, Nonshrinking open covers and K. Morita's duality conjectures, Topology Appl. 115
  (2001) 333–341, Definition 2.2 (the form of the P-space condition used here).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set
open scoped Cardinal

namespace TopologyByExample.Morita

/-- `Z` is a Morita P-space: for every family `U σ` of open sets indexed by finite sequences
(lists) of elements of a set `I`, increasing along the prefix order, there are closed sets
`F σ ⊆ U σ` such that whenever the sets `U` along the initial segments of an infinite sequence
`ψ` cover `Z`, so do the sets `F` along the same initial segments. -/
def IsMoritaPSpace (Z : Type) [TopologicalSpace Z] : Prop :=
  ∀ (I : Type) (U : List I → Set Z), (∀ σ, IsOpen (U σ)) → (∀ σ τ, σ <+: τ → U σ ⊆ U τ) →
    ∃ F : List I → Set Z, (∀ σ, IsClosed (F σ) ∧ F σ ⊆ U σ) ∧
      ∀ ψ : ℕ → I, (⋃ n, U (List.ofFn fun i : Fin n => ψ i)) = univ →
        (⋃ n, F (List.ofFn fun i : Fin n => ψ i)) = univ

/-- An increasing open cover of `Z` indexed by `ω₁`, continuous at limit stages, that has no
cover by at most `κ` closed sets each contained in some member. -/
structure NonshrinkingCover (κ : Cardinal.{0}) (Z : Type) [TopologicalSpace Z] where
  /-- The members of the cover. -/
  W : Omega1 → Set Z
  /-- Every member is open. -/
  isOpen : ∀ μ, IsOpen (W μ)
  /-- The cover is increasing. -/
  mono : Monotone W
  /-- The members cover `Z`. -/
  cover : ⋃ μ, W μ = univ
  /-- Continuity at limits: every point of `W μ` lies in `W (succ ν)` for some `ν < μ`. -/
  cont : ∀ x μ, x ∈ W μ → ∃ ν < μ, x ∈ W (Order.succ ν)
  /-- No family of at most `κ` closed sets, each inside some member, covers `Z`. -/
  noRefine : ∀ (ι : Type) (F : ι → Set Z), #ι ≤ κ → (∀ i, IsClosed (F i)) →
    (∀ i, ∃ μ, F i ⊆ W μ) → ⋃ i, F i ≠ univ

/-- Statement of Balogh's theorem, in the form proved in §§1–4 of his paper: for every cardinal
`κ ≥ ℵ₁` there is a normal `T₁` Morita P-space with a nonshrinking ω₁-cover for `κ` (clause (a)
of his Theorem 1 then follows by `MoritaPTheorem`). -/
def BaloghSpaces : Prop :=
  ∀ κ : Cardinal.{0}, ℵ₁ ≤ κ → ∃ (Z : Type) (_ : TopologicalSpace Z), T1Space Z ∧
    NormalSpace Z ∧ IsMoritaPSpace Z ∧ Nonempty (NonshrinkingCover κ Z)

/-- Statement of (one direction of) Morita's theorem: the product of a normal Morita P-space with
a metrizable space is normal. -/
def MoritaPTheorem : Prop :=
  ∀ (Z : Type) [TopologicalSpace Z], NormalSpace Z → IsMoritaPSpace Z → ∀ (M : Type)
    [TopologicalSpace M], TopologicalSpace.MetrizableSpace M → NormalSpace (Z × M)

end TopologyByExample.Morita

end
end _Consolidated_002
