/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.General.Bundle18
public import TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN
public import TopologyByExample.Spaces.CompactHausdorff.Bundle10
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.General.Bundle21
public import TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.CWComplexes.Bundle01
public import TopologyByExample.Spaces.Polish.Bundle09
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.General.Bundle30
public import TopologyByExample.Theorems.CompactHausdorff.Bundle03
public import TopologyByExample.Theorems.CompactHausdorff.Bundle05
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Separation

/-!
# `TopologyByExample.Theorems.CompactHausdorff.Bundle08`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA
section _Consolidated_001

/-!
# Nyikos–Soukup–Veličković `OCA` tightness and sequential compactness theorems

This file formalizes the complete ZFC reduction of Nyikos–Soukup–Veličković (1995, Theorems 0.10
and 1.1) and combines it with `CompactHausdorff.oca_not_completelyNormal_gammaN` to prove:

* `oca_compact_t2_separable_completelyNormal_countablyTight`: under `SetTheory.OCA`, every compact
  Hausdorff separable completely normal (`T₅*`) space has countable tightness.
* `compact_t2_completelyNormal_sequentiallyCompact_of_oca_and_mooreMrowka`: under `SetTheory.OCA`
  together with the Moore–Mrówka property (`Compact ∧ T₂ ∧ CountablyTight ⇒ Sequential`), every
  compact Hausdorff completely normal (`T₅*`) space is sequentially compact.

## Structure of the proof

1. **Closed images of `T₅*` spaces** (`completelyNormalSpace_of_isClosedMap_surjective`).
2. **Isolating the complement of a closed set** (`DiscreteOutside` and
   `completelyNormalSpace_discreteOutside`).
3. **Free sequence to compact `T₂` separable `T₅*` with a closed copy of `OnePoint OmegaOne`**
   (`exists_compact_t2_separable_completelyNormal_with_onePointOmegaOne_of_not_countablyTight`).
4. **`γℕ`-space characterization and continuous-map inheritance**:
   * `completelyNormalSpace_gammaN_of_continuous_embedding`: any `GammaN A` admitting a continuous
     map to a `T₅*` space that embeds `OmegaOne` is itself `CompletelyNormalSpace`.
   * `exists_homeomorph_gammaN_of_gammaNSpace` and `oca_not_completelyNormal_of_gammaNSpace`.
5. **Sequential compactness from countable tightness + Moore–Mrówka**:
   * `seqCompactSpace_of_compactSpace_t2_sequentialSpace`.
   * `compact_t2_completelyNormal_sequentiallyCompact_of_tightness_and_mooreMrowka`.
6. **ZFC construction of a continuous map from a `γℕ`-space into a separable `T₅*` compactum
   containing `OnePoint OmegaOne`**
   (`exists_completelyNormal_gammaN_of_compact_t2_separable_with_onePointOmegaOne`), yielding
   `oca_compact_t2_separable_completelyNormal_countablyTight` and
   `compact_t2_completelyNormal_sequentiallyCompact_of_oca_and_mooreMrowka`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function Order
open scoped TopologyByExample OnePoint Ordinal

namespace TopologyByExample.CompactHausdorff

universe u v

/-! ## Section 1: Closed continuous images preserve complete normality -/

/-- Every closed continuous surjective image of a completely normal space is completely normal. -/
theorem completelyNormalSpace_of_isClosedMap_surjective {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [hCN : CompletelyNormalSpace X]
    {q : X → Y} (hq : Continuous q) (hclosed : IsClosedMap q) (hsurj : Surjective q) :
    CompletelyNormalSpace Y := by
  refine ⟨fun s t hst hts ↦ ?_⟩
  have h1 : Disjoint (closure (q ⁻¹' s)) (q ⁻¹' t) := by
    rw [disjoint_left]
    intro x hxcl hxt
    exact disjoint_left.1 hst (hq.closure_preimage_subset s hxcl) hxt
  have h2 : Disjoint (q ⁻¹' s) (closure (q ⁻¹' t)) := by
    rw [disjoint_left]
    intro x hxs hxcl
    exact disjoint_left.1 hts hxs (hq.closure_preimage_subset t hxcl)
  obtain ⟨U', V', hU'o, hV'o, hsU', htV', hU'V'⟩ :=
    separatedNhds_iff_disjoint.2 (hCN.completely_normal h1 h2)
  let U : Set Y := (q '' U'ᶜ)ᶜ
  let V : Set Y := (q '' V'ᶜ)ᶜ
  have hUo : IsOpen U := (hclosed U'ᶜ hU'o.isClosed_compl).isOpen_compl
  have hVo : IsOpen V := (hclosed V'ᶜ hV'o.isClosed_compl).isOpen_compl
  have hsU : s ⊆ U := by
    rintro y hys ⟨x, hxU', rfl⟩
    exact hxU' (hsU' hys)
  have htV : t ⊆ V := by
    rintro y hyt ⟨x, hxV', rfl⟩
    exact hxV' (htV' hyt)
  have hUV : Disjoint U V := by
    rw [disjoint_left]
    intro y hyU hyV
    obtain ⟨x, rfl⟩ := hsurj y
    have hxU' : x ∈ U' := by
      by_contra h
      exact hyU ⟨x, h, rfl⟩
    have hxV' : x ∈ V' := by
      by_contra h
      exact hyV ⟨x, h, rfl⟩
    exact disjoint_left.1 hU'V' hxU' hxV'
  exact separatedNhds_iff_disjoint.1 ⟨U, V, hUo, hVo, hsU, htV, hUV⟩

/-! ## Section 2: Isolating points outside a closed set preserves complete normality -/

/-- Type wrapper for `Z` equipped with the finer topology in which every point outside `C` is
isolated while points of `C` retain their original neighborhood filter. -/
structure DiscreteOutside {Z : Type u} [TopologicalSpace Z] (C : Set Z) : Type u where
  /-- The underlying point in `Z`. -/
  val : Z

namespace DiscreteOutside

variable {Z : Type u} [TopologicalSpace Z] {C : Set Z}

/-- Coercion from `Z` to `DiscreteOutside C`. -/
def of (C : Set Z) (z : Z) : DiscreteOutside C := ⟨z⟩

@[simp] theorem val_of (z : Z) : (of C z).val = z := rfl
@[simp] theorem of_val (z : DiscreteOutside C) : of C z.val = z := rfl

theorem val_injective : Injective (val : DiscreteOutside C → Z) := fun a b h ↦ by
  cases a; cases b; cases h; rfl

theorem of_injective : Injective (of C : Z → DiscreteOutside C) := fun _ _ h ↦
  congrArg val h

instance instTopologicalSpace (C : Set Z) : TopologicalSpace (DiscreteOutside C) where
  IsOpen U := ∃ O : Set Z, IsOpen O ∧ val ⁻¹' O ⊆ U ∧ U ∩ val ⁻¹' C ⊆ val ⁻¹' O
  isOpen_univ := ⟨Set.univ, isOpen_univ, Subset.rfl, inter_subset_left⟩
  isOpen_inter U₁ U₂ := by
    rintro ⟨O₁, hO₁o, hO₁sub, hO₁C⟩ ⟨O₂, hO₂o, hO₂sub, hO₂C⟩
    refine ⟨O₁ ∩ O₂, hO₁o.inter hO₂o, inter_subset_inter hO₁sub hO₂sub, ?_⟩
    intro x ⟨⟨hx₁, hx₂⟩, hxC⟩
    exact ⟨hO₁C ⟨hx₁, hxC⟩, hO₂C ⟨hx₂, hxC⟩⟩
  isOpen_sUnion 𝒮 h𝒮 := by
    classical
    choose O hOo hOsub hOC using fun s : 𝒮 ↦ h𝒮 s.val s.property
    refine ⟨⋃ s : 𝒮, O s, isOpen_iUnion hOo, ?_, ?_⟩
    · intro x hx
      obtain ⟨s, hxs⟩ := mem_iUnion.1 hx
      exact mem_sUnion.2 ⟨s.val, s.property, hOsub s hxs⟩
    · rintro x ⟨hxU, hxC⟩
      obtain ⟨U, hU𝒮, hxU⟩ := mem_sUnion.1 hxU
      exact mem_iUnion.2 ⟨⟨U, hU𝒮⟩, hOC ⟨U, hU𝒮⟩ ⟨hxU, hxC⟩⟩

/-- The underlying-point map `DiscreteOutside C → Z` is continuous. -/
theorem continuous_val : Continuous (val : DiscreteOutside C → Z) := by
  rw [continuous_def]
  intro O hOo
  exact ⟨O, hOo, Subset.rfl, inter_subset_left⟩

/-- Any subset disjoint from `val ⁻¹' C` is open in `DiscreteOutside C`. -/
theorem isOpen_of_subset_compl {S : Set (DiscreteOutside C)} (hS : S ⊆ (val ⁻¹' C)ᶜ) :
    IsOpen S :=
  ⟨∅, isOpen_empty, empty_subset _, fun _x ⟨hxS, hxC⟩ ↦ (hS hxS hxC).elim⟩

/-- Every point outside `C` is isolated in `DiscreteOutside C`. -/
theorem isOpen_singleton_of_notMem {d : Z} (hd : d ∉ C) :
    IsOpen ({of C d} : Set (DiscreteOutside C)) :=
  isOpen_of_subset_compl (singleton_subset_iff.2 hd)

/-- Points of `C` have the exact same neighborhood filter in `DiscreteOutside C` as in `Z`. -/
theorem mem_nhds_iff_of_mem {x : Z} (hxC : x ∈ C) {U : Set Z} :
    (val ⁻¹' U : Set (DiscreteOutside C)) ∈ 𝓝 (of C x) ↔ U ∈ 𝓝 x := by
  constructor
  · intro hU
    obtain ⟨V, hVU, ⟨O, hOo, hOV, hOC⟩, hxV⟩ := mem_nhds_iff.1 hU
    refine mem_nhds_iff.2 ⟨O, fun y hyO ↦ hVU (hOV (show (of C y).val ∈ O from hyO)), hOo,
      hOC ⟨hxV, hxC⟩⟩
  · intro hU
    exact continuous_val.continuousAt hU

/-- Closure on `C` agrees between `DiscreteOutside C` and `Z`. -/
theorem mem_closure_iff_of_mem {x : Z} (hxC : x ∈ C) {A : Set (DiscreteOutside C)} :
    of C x ∈ closure A ↔ x ∈ closure (val '' A) := by
  simp only [mem_closure_iff_nhds]
  constructor
  · intro h U hU
    obtain ⟨y, hyU, hyA⟩ := h (val ⁻¹' U) ((mem_nhds_iff_of_mem hxC).2 hU)
    exact ⟨y.val, hyU, y, hyA, rfl⟩
  · intro h U hU
    obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.1 hU
    have hVpre : val ⁻¹' (val '' V) = V := preimage_image_eq V val_injective
    have hVnhds : val '' V ∈ 𝓝 x :=
      (mem_nhds_iff_of_mem hxC).1 (hVpre.symm ▸ hVo.mem_nhds hxV)
    obtain ⟨z, ⟨y, hyV, rfl⟩, ⟨a, haA, hza⟩⟩ := h (val '' V) hVnhds
    have hya : y = a := val_injective hza.symm
    exact ⟨a, hVU (hya ▸ hyV), haA⟩

/-- `DiscreteOutside C` is Hausdorff whenever `Z` is Hausdorff. -/
theorem t2Space [T2Space Z] : T2Space (DiscreteOutside C) :=
  T2Space.of_injective_continuous val_injective continuous_val

/-- Compact subsets of `C` remain compact in `DiscreteOutside C`. -/
theorem isCompact_of_subset {K : Set Z} (hKC : K ⊆ C) (hK : IsCompact K) :
    IsCompact (val ⁻¹' K : Set (DiscreteOutside C)) := by
  rw [isCompact_iff_finite_subcover]
  intro ι U hUo hKcov
  have hUo' : ∀ i, ∃ O : Set Z, IsOpen O ∧ val ⁻¹' O ⊆ U i ∧ U i ∩ val ⁻¹' C ⊆ val ⁻¹' O := hUo
  choose O hOo hOsub hOC using hUo'
  have hKcovO : K ⊆ ⋃ i, O i := fun x hxK ↦ by
    obtain ⟨i, hxi⟩ := mem_iUnion.1 (hKcov (show (of C x).val ∈ K from hxK))
    exact mem_iUnion.2 ⟨i, hOC i ⟨hxi, hKC hxK⟩⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover O hOo hKcovO
  refine ⟨t, fun x hxK ↦ ?_⟩
  obtain ⟨i, hit, hxi⟩ := mem_iUnion₂.1 (ht hxK)
  exact mem_iUnion₂.2 ⟨i, hit, hOsub i hxi⟩

/-- Isolating the complement of a closed set `C` preserves complete normality. -/
theorem completelyNormalSpace [hCN : CompletelyNormalSpace Z] (hC : IsClosed C) :
    CompletelyNormalSpace (DiscreteOutside C) := by
  refine ⟨fun A B hAB hBA ↦ ?_⟩
  let A' : Set Z := val '' A
  let B' : Set Z := val '' B
  have hsep1 : Disjoint (closure A') (B' ∩ C) := by
    rw [disjoint_left]
    rintro x hxcl ⟨⟨b, hbB, rfl⟩, hxC⟩
    exact disjoint_left.1 hAB ((mem_closure_iff_of_mem hxC).2 hxcl) hbB
  have hsep1' : Disjoint A' (closure (B' ∩ C)) := by
    rw [disjoint_left]
    rintro _ ⟨a, haA, rfl⟩ hxcl
    have hxC : a.val ∈ C := closure_minimal inter_subset_right hC hxcl
    have hsub : B' ∩ C ⊆ val '' B := inter_subset_left
    have hxcl' : a ∈ closure B := (mem_closure_iff_of_mem hxC).2 (closure_mono hsub hxcl)
    exact disjoint_left.1 hBA haA hxcl'
  obtain ⟨U₁, V₁, hU₁o, hV₁o, hAU₁, hBCV₁, hUV₁⟩ :=
    separatedNhds_iff_disjoint.2 (hCN.completely_normal hsep1 hsep1')
  have hsep2 : Disjoint (closure (A' ∩ C)) B' := by
    rw [disjoint_left]
    rintro x hxcl ⟨b, hbB, rfl⟩
    have hxC : b.val ∈ C := closure_minimal inter_subset_right hC hxcl
    have hsub : A' ∩ C ⊆ val '' A := inter_subset_left
    have hxcl' : b ∈ closure A := (mem_closure_iff_of_mem hxC).2 (closure_mono hsub hxcl)
    exact disjoint_left.1 hAB hxcl' hbB
  have hsep2' : Disjoint (A' ∩ C) (closure B') := by
    rw [disjoint_left]
    rintro _ ⟨⟨a, haA, rfl⟩, hxC⟩ hxcl
    exact disjoint_left.1 hBA haA ((mem_closure_iff_of_mem hxC).2 hxcl)
  obtain ⟨U₂, V₂, hU₂o, hV₂o, hACU₂, hBV₂, hUV₂⟩ :=
    separatedNhds_iff_disjoint.2 (hCN.completely_normal hsep2 hsep2')
  let U : Set (DiscreteOutside C) := (val ⁻¹' (U₁ ∩ U₂)) ∪ (A ∩ (val ⁻¹' C)ᶜ)
  let V : Set (DiscreteOutside C) := (val ⁻¹' (V₁ ∩ V₂)) ∪ (B ∩ (val ⁻¹' C)ᶜ)
  have hUo : IsOpen U :=
    ((hU₁o.inter hU₂o).preimage continuous_val).union (isOpen_of_subset_compl inter_subset_right)
  have hVo : IsOpen V :=
    ((hV₁o.inter hV₂o).preimage continuous_val).union (isOpen_of_subset_compl inter_subset_right)
  have hAU : A ⊆ U := fun x hxA ↦ by
    by_cases hxC : x.val ∈ C
    · exact Or.inl ⟨hAU₁ ⟨x, hxA, rfl⟩, hACU₂ ⟨⟨x, hxA, rfl⟩, hxC⟩⟩
    · exact Or.inr ⟨hxA, hxC⟩
  have hBV : B ⊆ V := fun x hxB ↦ by
    by_cases hxC : x.val ∈ C
    · exact Or.inl ⟨hBCV₁ ⟨⟨x, hxB, rfl⟩, hxC⟩, hBV₂ ⟨x, hxB, rfl⟩⟩
    · exact Or.inr ⟨hxB, hxC⟩
  have hUV : Disjoint U V := by
    rw [disjoint_left]
    rintro x (⟨hxU₁, hxU₂⟩ | ⟨hxA, _⟩) (⟨hxV₁, hxV₂⟩ | ⟨hxB, _⟩)
    · exact disjoint_left.1 hUV₁ hxU₁ hxV₁
    · exact disjoint_left.1 hUV₂ hxU₂ (hBV₂ ⟨x, hxB, rfl⟩)
    · exact disjoint_left.1 hUV₁ (hAU₁ ⟨x, hxA, rfl⟩) hxV₁
    · exact disjoint_left.1 hAB (subset_closure hxA) hxB
  exact separatedNhds_iff_disjoint.1 ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩

end DiscreteOutside

/-! ## Section 3: Free sequence to compact `T₂` separable `T₅*` containing `OnePoint OmegaOne` -/

section FreeSequenceQuotient

private theorem ord_add_lt_omega_one {a b : Ordinal.{0}} (ha : a < ω₁) (hb : b < ω₁) :
    a + b < ω₁ :=
  Ordinal.isPrincipal_add_omega 1 ha hb

/-- Order-preserving shift of `OmegaOne` starting strictly above `α₀`. -/
private def omegaShift (α₀ : OmegaOne) (α : OmegaOne) : OmegaOne :=
  OmegaOne.mk ⟨OmegaOne.toOrd (Order.succ α₀) + OmegaOne.toOrd α,
    ord_add_lt_omega_one (OmegaOne.toOrd_lt_omega_one _) (OmegaOne.toOrd_lt_omega_one _)⟩

private theorem omegaShift_strictMono (α₀ : OmegaOne) : StrictMono (omegaShift α₀) := by
  intro α β hαβ
  rw [← OmegaOne.toOrd_lt_toOrd]
  simp only [omegaShift, OmegaOne.toOrd_mk]
  exact (add_lt_add_iff_left _).mpr (OmegaOne.toOrd_lt_toOrd.2 hαβ)

private theorem succ_le_omegaShift (α₀ α : OmegaOne) : Order.succ α₀ ≤ omegaShift α₀ α := by
  rw [← OmegaOne.toOrd_le_toOrd]
  simp only [omegaShift, OmegaOne.toOrd_mk]
  exact le_self_add

/-- Quotient carrier collapsing each compact fiber `E α` of a free sequence to `ord (some α)` and
`L' ∪ F α₀` to `ord ∞`, while leaving points outside `Z' ∪ L' ∪ F α₀` untouched. -/
private inductive FreeSeqQuot (X : Type u) (R : Set X) : Type u
  | out : ↥Rᶜ → FreeSeqQuot X R
  | ord : OnePoint OmegaOne → FreeSeqQuot X R

/-- Packaged shifted `ω₁`-free sequence and countable dense sequence in a compact `T₂` space,
used to build the closed quotient onto a space containing a closed copy of `OnePoint OmegaOne`. -/
private structure FreeSeqData (X : Type u) [TopologicalSpace X] where
  x' : OmegaOne → X
  d : ℕ → X
  F₀α₀ : Set X
  hx' : ∀ α : OmegaOne, Disjoint (closure (x' '' Iio α)) (closure (x' '' Ici α))
  hd_dense : Dense (range d)
  hF₀_closed : IsClosed F₀α₀
  hF_disj_F₀ : ∀ α : OmegaOne, Disjoint (closure (x' '' Iic α)) F₀α₀
  hd_Z_sub : ∀ n : ℕ, d n ∈ (⋃ α : OmegaOne, closure (x' '' Iic α)) → d n ∈ F₀α₀

namespace FreeSeqData

variable {X : Type u} [TopologicalSpace X]

private def F (D : FreeSeqData X) (α : OmegaOne) : Set X := closure (D.x' '' Iic α)
private def G (D : FreeSeqData X) (α : OmegaOne) : Set X := closure (D.x' '' Ioi α)
private def Z (D : FreeSeqData X) : Set X := ⋃ α : OmegaOne, D.F α
private def L (D : FreeSeqData X) : Set X := ⋂ α : OmegaOne, D.G α
private def K_inf (D : FreeSeqData X) : Set X := D.L ∪ D.F₀α₀
private def R (D : FreeSeqData X) : Set X := D.Z ∪ D.K_inf

private lemma FG_disj (D : FreeSeqData X) (α : OmegaOne) : Disjoint (D.F α) (D.G α) := by
  have hIic : Iic α = Iio (Order.succ α) := by ext β; simp
  have hIoi : Ioi α = Ici (Order.succ α) := by ext β; simp
  simpa only [F, G, hIic, hIoi] using D.hx' (Order.succ α)

private lemma F_mono (D : FreeSeqData X) : Monotone D.F := fun _ _ h ↦
  closure_mono (image_mono (Iic_subset_Iic.2 h))

private lemma G_anti (D : FreeSeqData X) : Antitone D.G := fun _ _ h ↦
  closure_mono (image_mono (Ioi_subset_Ioi h))

private lemma F_closed (D : FreeSeqData X) (α : OmegaOne) : IsClosed (D.F α) := isClosed_closure
private lemma G_closed (D : FreeSeqData X) (α : OmegaOne) : IsClosed (D.G α) := isClosed_closure
private lemma L_closed (D : FreeSeqData X) : IsClosed D.L := isClosed_iInter D.G_closed
private lemma K_inf_closed (D : FreeSeqData X) : IsClosed D.K_inf := D.L_closed.union D.hF₀_closed

private lemma Z_sub_FG (D : FreeSeqData X) (α : OmegaOne) : D.Z ⊆ D.F α ∪ D.G α := by
  intro z hz
  obtain ⟨β, hzβ⟩ := mem_iUnion.1 hz
  rcases le_or_gt β α with hβα | hαβ
  · exact Or.inl (D.F_mono hβα hzβ)
  · have hsplit : D.x' '' Iic β = (D.x' '' Iic α) ∪ (D.x' '' (Ioi α ∩ Iic β)) := by
      ext y
      simp only [mem_image, mem_Iic, mem_union, mem_inter_iff, mem_Ioi]
      constructor
      · rintro ⟨γ, hγβ, rfl⟩
        rcases le_or_gt γ α with hγα | hαγ
        · exact Or.inl ⟨γ, hγα, rfl⟩
        · exact Or.inr ⟨γ, ⟨hαγ, hγβ⟩, rfl⟩
      · rintro (⟨γ, hγα, rfl⟩ | ⟨γ, ⟨_, hγβ⟩, rfl⟩)
        · exact ⟨γ, hγα.trans hαβ.le, rfl⟩
        · exact ⟨γ, hγβ, rfl⟩
    have hcl : D.F β = D.F α ∪ closure (D.x' '' (Ioi α ∩ Iic β)) := by
      simp only [F, hsplit, closure_union]
    rw [hcl] at hzβ
    rcases hzβ with h1 | h2
    · exact Or.inl h1
    · exact Or.inr (closure_mono (image_mono inter_subset_left) h2)

private lemma Z_inter_Gcompl (D : FreeSeqData X) (α : OmegaOne) : D.Z ∩ (D.G α)ᶜ = D.F α := by
  ext z
  constructor
  · rintro ⟨hzZ, hzG⟩
    exact (D.Z_sub_FG α hzZ).resolve_right hzG
  · intro hzF
    exact ⟨mem_iUnion.2 ⟨α, hzF⟩, disjoint_left.1 (D.FG_disj α) hzF⟩

private lemma Z_disj_L (D : FreeSeqData X) : Disjoint D.Z D.L := by
  rw [disjoint_left]
  intro z hzZ hzL
  obtain ⟨α, hzF⟩ := mem_iUnion.1 hzZ
  exact disjoint_left.1 (D.FG_disj α) hzF (mem_iInter.1 hzL α)

private lemma Z_disj_F₀ (D : FreeSeqData X) : Disjoint D.Z D.F₀α₀ := by
  rw [disjoint_left]
  intro z hzZ hzF₀
  obtain ⟨α, hzF⟩ := mem_iUnion.1 hzZ
  exact disjoint_left.1 (D.hF_disj_F₀ α) hzF hzF₀

private lemma Z_disj_K_inf (D : FreeSeqData X) : Disjoint D.Z D.K_inf :=
  D.Z_disj_L.union_right D.Z_disj_F₀

private lemma ZL_closed (D : FreeSeqData X) : IsClosed (D.Z ∪ D.L) := by
  rw [← closure_subset_iff_isClosed]
  intro y hy
  by_cases hyL : y ∈ D.L
  · exact Or.inr hyL
  · simp only [L, mem_iInter, not_forall] at hyL
    obtain ⟨α, hyG⟩ := hyL
    have hsub : D.Z ∪ D.L ⊆ D.F α ∪ D.G α :=
      union_subset (D.Z_sub_FG α) ((iInter_subset D.G α).trans subset_union_right)
    have hyFG : y ∈ D.F α ∪ D.G α :=
      closure_minimal hsub ((D.F_closed α).union (D.G_closed α)) hy
    exact Or.inl (mem_iUnion.2 ⟨α, hyFG.resolve_right hyG⟩)

private lemma R_closed (D : FreeSeqData X) : IsClosed D.R := by
  have hEq : D.R = (D.Z ∪ D.L) ∪ D.F₀α₀ := by ext z; simp [R, K_inf, or_assoc]
  rw [hEq]
  exact D.ZL_closed.union D.hF₀_closed

private lemma L_nonempty (D : FreeSeqData X) [CompactSpace X] : D.L.Nonempty :=
  IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed D.G
    (fun α β ↦ ⟨max α β, D.G_anti (le_max_left α β), D.G_anti (le_max_right α β)⟩)
    (fun α ↦ ⟨D.x' (Order.succ α), subset_closure ⟨Order.succ α, Order.lt_succ α, rfl⟩⟩)
    (fun α ↦ (D.G_closed α).isCompact) D.G_closed

private def rank (D : FreeSeqData X) (z : X) (hz : z ∈ D.Z) : OmegaOne :=
  wellFounded_lt.min {α : OmegaOne | z ∈ D.F α} (mem_iUnion.1 hz)

private lemma rank_mem (D : FreeSeqData X) (z : X) (hz : z ∈ D.Z) : z ∈ D.F (D.rank z hz) :=
  wellFounded_lt.min_mem {α : OmegaOne | z ∈ D.F α} (mem_iUnion.1 hz)

private lemma rank_le (D : FreeSeqData X) (z : X) (hz : z ∈ D.Z) {α : OmegaOne} (hα : z ∈ D.F α) :
    D.rank z hz ≤ α :=
  le_of_not_gt fun hlt ↦ wellFounded_lt.not_lt_min {β : OmegaOne | z ∈ D.F β} hα hlt

private lemma x'_mem_Z (D : FreeSeqData X) (α : OmegaOne) : D.x' α ∈ D.Z :=
  mem_iUnion.2 ⟨α, subset_closure ⟨α, mem_Iic.2 le_rfl, rfl⟩⟩

private lemma rank_x' (D : FreeSeqData X) (α : OmegaOne) : D.rank (D.x' α) (D.x'_mem_Z α) = α := by
  apply le_antisymm
  · exact D.rank_le (D.x' α) (D.x'_mem_Z α) (subset_closure ⟨α, mem_Iic.2 le_rfl, rfl⟩)
  · by_contra hlt
    exact disjoint_left.1 (D.FG_disj (D.rank (D.x' α) (D.x'_mem_Z α)))
      (D.rank_mem (D.x' α) (D.x'_mem_Z α)) (subset_closure ⟨α, lt_of_not_ge hlt, rfl⟩)

private def q (D : FreeSeqData X) : X → FreeSeqQuot X D.R :=
  open Classical in
  fun z ↦
    if hzZ : z ∈ D.Z then FreeSeqQuot.ord (D.rank z hzZ : OnePoint OmegaOne)
    else if hzR : z ∈ D.R then FreeSeqQuot.ord (∞ : OnePoint OmegaOne)
    else FreeSeqQuot.out ⟨z, hzR⟩

private abbrev topQuot (D : FreeSeqData X) : TopologicalSpace (FreeSeqQuot X D.R) :=
  TopologicalSpace.coinduced D.q inferInstance

private lemma q_val_Z (D : FreeSeqData X) (z : X) (hz : z ∈ D.Z) :
    D.q z = FreeSeqQuot.ord (D.rank z hz : OnePoint OmegaOne) := by
  classical
  dsimp only [q]
  exact dite_eq_left_of_eq_true (eq_true hz)

private lemma q_val_K_inf (D : FreeSeqData X) {z : X} (hz : z ∈ D.K_inf) :
    D.q z = FreeSeqQuot.ord (∞ : OnePoint OmegaOne) := by
  classical
  have hzZ : z ∉ D.Z := disjoint_right.1 D.Z_disj_K_inf hz
  have hzR : z ∈ D.R := Or.inr hz
  dsimp only [q]
  rw [dite_eq_right_of_eq_false (eq_false hzZ), dite_eq_left_of_eq_true (eq_true hzR)]

private lemma q_val_out (D : FreeSeqData X) {z : X} (hzR : z ∉ D.R) :
    D.q z = FreeSeqQuot.out ⟨z, hzR⟩ := by
  classical
  have hzZ : z ∉ D.Z := fun h ↦ hzR (Or.inl h)
  dsimp only [q]
  rw [dite_eq_right_of_eq_false (eq_false hzZ), dite_eq_right_of_eq_false (eq_false hzR)]

private lemma q_eq_out_imp (D : FreeSeqData X) {u v : X} (huR : u ∉ D.R)
    (hquv : D.q v = D.q u) : v = u := by
  have hvR : v ∉ D.R := by
    intro hvR
    by_cases hvZ : v ∈ D.Z
    · rw [D.q_val_Z v hvZ, D.q_val_out huR] at hquv; exact nomatch hquv
    · rw [D.q_val_K_inf (hvR.resolve_left hvZ), D.q_val_out huR] at hquv; exact nomatch hquv
  rw [D.q_val_out hvR, D.q_val_out huR] at hquv
  exact congrArg Subtype.val (FreeSeqQuot.out.inj hquv)

private lemma q_eq_Z_imp (D : FreeSeqData X) {u v : X} (huZ : u ∈ D.Z)
    (hquv : D.q v = D.q u) : ∃ hvZ : v ∈ D.Z, D.rank v hvZ = D.rank u huZ := by
  have hvZ : v ∈ D.Z := by
    by_contra hvnotZ
    by_cases hvR : v ∈ D.R
    · rw [D.q_val_Z u huZ, D.q_val_K_inf (hvR.resolve_left hvnotZ)] at hquv
      exact OnePoint.coe_ne_infty _ (FreeSeqQuot.ord.inj hquv).symm
    · rw [D.q_val_Z u huZ, D.q_val_out hvR] at hquv
      exact nomatch hquv
  refine ⟨hvZ, ?_⟩
  rw [D.q_val_Z v hvZ, D.q_val_Z u huZ] at hquv
  exact OnePoint.coe_injective (FreeSeqQuot.ord.inj hquv)

private lemma q_surjective (D : FreeSeqData X) [CompactSpace X] : Surjective D.q := by
  rintro (⟨z, hzR⟩ | y)
  · exact ⟨z, D.q_val_out hzR⟩
  · cases y with
    | infty =>
      obtain ⟨z, hzL⟩ := D.L_nonempty
      exact ⟨z, D.q_val_K_inf (Or.inl hzL)⟩
    | coe α =>
      exact ⟨D.x' α, by rw [D.q_val_Z (D.x' α) (D.x'_mem_Z α), D.rank_x' α]⟩

private lemma q_closed_caseZ (D : FreeSeqData X) [CompactSpace X] {H : Set X} (hHc : IsClosed H)
    {w : X} (hw_not : D.q w ∉ D.q '' H) (hwZ : w ∈ D.Z) :
    ∃ O ⊆ (D.q ⁻¹' (D.q '' H))ᶜ, IsOpen O ∧ w ∈ O := by
  classical
  let γ : OmegaOne := D.rank w hwZ
  have hE_disj : ∀ z (hz : z ∈ D.Z), D.rank z hz = γ → z ∉ H := fun z hz hr hzH ↦
    hw_not ⟨z, hzH, by rw [D.q_val_Z z hz, D.q_val_Z w hwZ, hr]⟩
  let O₀ : Set X := Hᶜ ∩ D.K_infᶜ
  have hO₀o : IsOpen O₀ := hHc.isOpen_compl.inter D.K_inf_closed.isOpen_compl
  have hK_comp : IsCompact (D.F γ \ O₀) := ((D.F_closed γ).isCompact).diff hO₀o
  have hK_cov : D.F γ \ O₀ ⊆ ⋃ β : Iio γ, (D.G β.val)ᶜ := by
    intro z ⟨hzF, hzO₀⟩
    have hzZ : z ∈ D.Z := mem_iUnion.2 ⟨γ, hzF⟩
    have hzH : z ∈ H := by
      by_contra h
      exact hzO₀ ⟨h, disjoint_left.1 D.Z_disj_K_inf hzZ⟩
    have hlt : D.rank z hzZ < γ := lt_of_le_of_ne (D.rank_le z hzZ hzF) fun hEq ↦
      hE_disj z hzZ hEq hzH
    exact mem_iUnion.2 ⟨⟨D.rank z hzZ, hlt⟩, disjoint_left.1 (D.FG_disj _) (D.rank_mem z hzZ)⟩
  obtain ⟨t, ht⟩ := hK_comp.elim_finite_subcover (fun β : Iio γ ↦ (D.G β.val)ᶜ)
    (fun β ↦ (D.G_closed β.val).isOpen_compl) hK_cov
  by_cases htne : t.Nonempty
  · let β₀ : OmegaOne := (t.image Subtype.val).max' (htne.image _)
    have hβ₀_lt : β₀ < γ := by
      rw [Finset.max'_lt_iff]
      intro β hβ
      obtain ⟨β', _, rfl⟩ := Finset.mem_image.1 hβ
      exact β'.property
    have hdiff_sub : D.F γ \ D.F β₀ ⊆ O₀ := by
      intro z ⟨hzFγ, hznotβ₀⟩
      by_contra hznotO₀
      obtain ⟨β, hβt, hzGβ⟩ := mem_iUnion₂.1 (ht ⟨hzFγ, hznotO₀⟩)
      have hβle : β.val ≤ β₀ :=
        Finset.le_max' (t.image Subtype.val) β.val (Finset.mem_image.2 ⟨β, hβt, rfl⟩)
      have hzGβ₀ : z ∉ D.G β₀ := fun h ↦ hzGβ (D.G_anti hβle h)
      exact hznotβ₀ ((D.Z_inter_Gcompl β₀) ▸ ⟨mem_iUnion.2 ⟨γ, hzFγ⟩, hzGβ₀⟩)
    let O : Set X := O₀ ∩ (D.F β₀)ᶜ ∩ (D.G γ)ᶜ
    have hOo : IsOpen O :=
      (hO₀o.inter (D.F_closed β₀).isOpen_compl).inter (D.G_closed γ).isOpen_compl
    refine ⟨O, ?_, hOo, ?_⟩
    · rintro u ⟨⟨huO₀, hunotFβ₀⟩, hunotGγ⟩ ⟨v, hvH, hquv⟩
      by_cases huZ : u ∈ D.Z
      · have huFγ : u ∈ D.F γ := (D.Z_inter_Gcompl γ) ▸ ⟨huZ, hunotGγ⟩
        have hru_le : D.rank u huZ ≤ γ := D.rank_le u huZ huFγ
        have hru_gt : β₀ < D.rank u huZ := lt_of_not_ge fun hle ↦
          hunotFβ₀ (D.F_mono hle (D.rank_mem u huZ))
        obtain ⟨hvZ, hrv_eq⟩ := D.q_eq_Z_imp huZ hquv
        have hvFγ : v ∈ D.F γ := D.F_mono (hrv_eq ▸ hru_le) (D.rank_mem v hvZ)
        have hvnotFβ₀ : v ∉ D.F β₀ := fun hvβ₀ ↦
          (hrv_eq ▸ hru_gt).not_ge (D.rank_le v hvZ hvβ₀)
        exact (hdiff_sub ⟨hvFγ, hvnotFβ₀⟩).1 hvH
      · have huR : u ∉ D.R := fun h ↦ huO₀.2 (h.resolve_left huZ)
        exact huO₀.1 (D.q_eq_out_imp huR hquv ▸ hvH)
    · exact ⟨⟨⟨fun hwH ↦ hw_not ⟨w, hwH, rfl⟩, disjoint_left.1 D.Z_disj_K_inf hwZ⟩,
        fun hwFβ₀ ↦ hβ₀_lt.not_ge (D.rank_le w hwZ hwFβ₀)⟩,
        disjoint_left.1 (D.FG_disj γ) (D.rank_mem w hwZ)⟩
  · have hFγ_sub : D.F γ ⊆ O₀ := fun z hzFγ ↦ by
      by_contra hznotO₀
      obtain ⟨β, hβt, _⟩ := mem_iUnion₂.1 (ht ⟨hzFγ, hznotO₀⟩)
      exact htne ⟨β, hβt⟩
    let O : Set X := O₀ ∩ (D.G γ)ᶜ
    refine ⟨O, ?_, hO₀o.inter (D.G_closed γ).isOpen_compl, ?_⟩
    · rintro u ⟨huO₀, hunotGγ⟩ ⟨v, hvH, hquv⟩
      by_cases huZ : u ∈ D.Z
      · have hru_le : D.rank u huZ ≤ γ := D.rank_le u huZ ((D.Z_inter_Gcompl γ) ▸ ⟨huZ, hunotGγ⟩)
        obtain ⟨hvZ, hrv_eq⟩ := D.q_eq_Z_imp huZ hquv
        exact (hFγ_sub (D.F_mono (hrv_eq ▸ hru_le) (D.rank_mem v hvZ))).1 hvH
      · have huR : u ∉ D.R := fun h ↦ huO₀.2 (h.resolve_left huZ)
        exact huO₀.1 (D.q_eq_out_imp huR hquv ▸ hvH)
    · exact ⟨⟨fun hwH ↦ hw_not ⟨w, hwH, rfl⟩, disjoint_left.1 D.Z_disj_K_inf hwZ⟩,
        disjoint_left.1 (D.FG_disj γ) (D.rank_mem w hwZ)⟩

private lemma q_closed_caseKinf (D : FreeSeqData X) [CompactSpace X] {H : Set X} (hHc : IsClosed H)
    {w : X} (hw_not : D.q w ∉ D.q '' H) (hwKinf : w ∈ D.K_inf) :
    ∃ O ⊆ (D.q ⁻¹' (D.q '' H))ᶜ, IsOpen O ∧ w ∈ O := by
  classical
  have hHKinf : Disjoint H D.K_inf := by
    rw [disjoint_left]
    intro z hzH hzK
    exact hw_not ⟨z, hzH, by rw [D.q_val_K_inf hzK, D.q_val_K_inf hwKinf]⟩
  have hH_cov : H ⊆ ⋃ α : OmegaOne, (D.G α)ᶜ := fun z hzH ↦ by
    have hznotL : z ∉ D.L := fun hzL ↦ disjoint_left.1 hHKinf hzH (Or.inl hzL)
    simp only [L, mem_iInter, not_forall] at hznotL
    obtain ⟨α, hzG⟩ := hznotL
    exact mem_iUnion.2 ⟨α, hzG⟩
  obtain ⟨t, ht⟩ := hHc.isCompact.elim_finite_subcover (fun α : OmegaOne ↦ (D.G α)ᶜ)
    (fun α ↦ (D.G_closed α).isOpen_compl) hH_cov
  let α₁ : OmegaOne := t.sup id
  have hHGα₁ : Disjoint H (D.G α₁) := by
    rw [disjoint_left]
    intro z hzH hzGα₁
    obtain ⟨α, hαt, hznotGα⟩ := mem_iUnion₂.1 (ht hzH)
    exact hznotGα (D.G_anti (Finset.le_sup (f := id) hαt) hzGα₁)
  let O : Set X := Hᶜ ∩ (D.F α₁)ᶜ
  refine ⟨O, ?_, hHc.isOpen_compl.inter (D.F_closed α₁).isOpen_compl, ?_⟩
  · rintro u ⟨huH, hunotFα₁⟩ ⟨v, hvH, hquv⟩
    have hvnotKinf : v ∉ D.K_inf := disjoint_left.1 hHKinf hvH
    by_cases hvZ : v ∈ D.Z
    · have hvFα₁ : v ∈ D.F α₁ :=
        (D.Z_inter_Gcompl α₁) ▸ ⟨hvZ, disjoint_left.1 hHGα₁ hvH⟩
      obtain ⟨huZ, hru_eq⟩ := D.q_eq_Z_imp hvZ hquv.symm
      exact hunotFα₁ (D.F_mono (hru_eq ▸ D.rank_le v hvZ hvFα₁) (D.rank_mem u huZ))
    · have hvR : v ∉ D.R := fun h ↦ hvnotKinf (h.resolve_left hvZ)
      exact huH ((D.q_eq_out_imp hvR hquv.symm).symm ▸ hvH)
  · refine ⟨disjoint_right.1 hHKinf hwKinf, ?_⟩
    rcases hwKinf with hwL | hwF₀
    · exact disjoint_right.1 (D.FG_disj α₁) (mem_iInter.1 hwL α₁)
    · exact disjoint_right.1 (D.hF_disj_F₀ α₁) hwF₀

private lemma q_isClosedMap (D : FreeSeqData X) [CompactSpace X] :
    @IsClosedMap X (FreeSeqQuot X D.R) _ D.topQuot D.q := by
  let _ : TopologicalSpace (FreeSeqQuot X D.R) := D.topQuot
  intro H hHc
  rw [isClosed_coinduced, ← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro w hw
  by_cases hwZ : w ∈ D.Z
  · exact D.q_closed_caseZ hHc hw hwZ
  · by_cases hwR : w ∈ D.R
    · exact D.q_closed_caseKinf hHc hw (hwR.resolve_left hwZ)
    · refine ⟨D.Rᶜ ∩ Hᶜ, ?_, D.R_closed.isOpen_compl.inter hHc.isOpen_compl,
        ⟨hwR, fun hwH ↦ hw ⟨w, hwH, rfl⟩⟩⟩
      rintro u ⟨huR, huH⟩ ⟨v, hvH, hquv⟩
      exact huH (D.q_eq_out_imp huR hquv ▸ hvH)

private lemma t2Space_quot (D : FreeSeqData X) [CompactSpace X] [T2Space X] :
    @T2Space (FreeSeqQuot X D.R) D.topQuot := by
  let _ : TopologicalSpace (FreeSeqQuot X D.R) := D.topQuot
  have hq_cont : Continuous D.q := continuous_coinduced_rng
  have hq_closed : IsClosedMap D.q := D.q_isClosedMap
  have hq_surj : Surjective D.q := D.q_surjective
  have hfib_closed : ∀ y : FreeSeqQuot X D.R, IsClosed (D.q ⁻¹' {y}) := by
    intro y
    obtain ⟨z, rfl⟩ := hq_surj y
    have hEq : D.q ⁻¹' {D.q z} = D.q ⁻¹' (D.q '' {z}) := by simp
    rw [hEq]
    exact (hq_closed {z} isClosed_singleton).preimage hq_cont
  refine ⟨fun y₁ y₂ hne ↦ ?_⟩
  have hdisj : Disjoint (D.q ⁻¹' {y₁}) (D.q ⁻¹' {y₂}) := by
    rw [disjoint_left]
    intro z hz1 hz2
    exact hne ((mem_singleton_iff.1 hz1).symm.trans (mem_singleton_iff.1 hz2))
  obtain ⟨U', V', hU'o, hV'o, h1U', h2V', hU'V'⟩ :=
    normal_separation (hfib_closed y₁) (hfib_closed y₂) hdisj
  refine ⟨(D.q '' U'ᶜ)ᶜ, (D.q '' V'ᶜ)ᶜ,
    (hq_closed U'ᶜ hU'o.isClosed_compl).isOpen_compl,
    (hq_closed V'ᶜ hV'o.isClosed_compl).isOpen_compl,
    fun ⟨z, hzU', hqz⟩ ↦ hzU' (h1U' hqz),
    fun ⟨z, hzV', hqz⟩ ↦ hzV' (h2V' hqz), ?_⟩
  rw [disjoint_left]
  intro y hyU hyV
  obtain ⟨z, rfl⟩ := hq_surj y
  have hzU' : z ∈ U' := by by_contra h; exact hyU ⟨z, h, rfl⟩
  have hzV' : z ∈ V' := by by_contra h; exact hyV ⟨z, h, rfl⟩
  exact disjoint_left.1 hU'V' hzU' hzV'

private lemma dense_D (D : FreeSeqData X) [CompactSpace X] :
    @Dense (FreeSeqQuot X D.R) D.topQuot (D.q '' (range D.d ∩ D.Rᶜ)) := by
  let _ : TopologicalSpace (FreeSeqQuot X D.R) := D.topQuot
  have hq_cont : Continuous D.q := continuous_coinduced_rng
  have hq_surj : Surjective D.q := D.q_surjective
  have hpick_from_open : ∀ {U : Set (FreeSeqQuot X D.R)} {w : X},
      IsOpen U → D.q w ∈ U → w ∉ D.K_inf →
      (U ∩ D.q '' (range D.d ∩ D.Rᶜ)).Nonempty := by
    intro U w hUo hwU hwKinf
    obtain ⟨z, ⟨hzU, hzKinf⟩, ⟨n, rfl⟩⟩ :=
      dense_iff_inter_open.1 D.hd_dense (D.q ⁻¹' U ∩ D.K_infᶜ)
        ((hUo.preimage hq_cont).inter D.K_inf_closed.isOpen_compl) ⟨w, hwU, hwKinf⟩
    have hdn_notZ : D.d n ∉ D.Z := fun hdnZ ↦ hzKinf (Or.inr (D.hd_Z_sub n hdnZ))
    have hdn_notR : D.d n ∉ D.R := fun h ↦ hzKinf (h.resolve_left hdn_notZ)
    exact ⟨D.q (D.d n), hzU, D.d n, ⟨⟨n, rfl⟩, hdn_notR⟩, rfl⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨y, hyU⟩
  obtain ⟨w, rfl⟩ := hq_surj y
  by_cases hwR : w ∈ D.R
  · by_cases hwZ : w ∈ D.Z
    · exact hpick_from_open hUo hyU (disjoint_left.1 D.Z_disj_K_inf hwZ)
    · have hwKinf : w ∈ D.K_inf := hwR.resolve_left hwZ
      have hLsub : D.L ⊆ D.q ⁻¹' U := fun z hzL ↦ by
        change D.q z ∈ U
        rw [D.q_val_K_inf (Or.inl hzL), ← D.q_val_K_inf hwKinf]
        exact hyU
      have hG_not_disj : ∃ α : OmegaOne, (D.x' '' Ioi α ∩ D.q ⁻¹' U).Nonempty := by
        by_contra hall
        push Not at hall
        have hGsub : ∀ α : OmegaOne, D.G α ⊆ (D.q ⁻¹' U)ᶜ := fun α ↦
          closure_minimal (disjoint_left.1 (Set.disjoint_iff_inter_eq_empty.2 (hall α)))
            (hUo.preimage hq_cont).isClosed_compl
        obtain ⟨z, hzL⟩ := D.L_nonempty
        exact hGsub ⊥ (mem_iInter.1 hzL ⊥) (hLsub hzL)
      obtain ⟨_, _, ⟨β, -, rfl⟩, hx'U⟩ := hG_not_disj
      exact hpick_from_open hUo hx'U (disjoint_left.1 D.Z_disj_K_inf (D.x'_mem_Z β))
  · obtain ⟨z, ⟨hzU, hzR⟩, ⟨n, rfl⟩⟩ :=
      dense_iff_inter_open.1 D.hd_dense (D.q ⁻¹' U ∩ D.Rᶜ)
        ((hUo.preimage hq_cont).inter D.R_closed.isOpen_compl) ⟨w, hyU, hwR⟩
    exact ⟨D.q (D.d n), hzU, D.d n, ⟨⟨n, rfl⟩, hzR⟩, rfl⟩

private lemma continuous_ord (D : FreeSeqData X) [CompactSpace X] :
    @Continuous (OnePoint OmegaOne) (FreeSeqQuot X D.R) _ D.topQuot FreeSeqQuot.ord := by
  classical
  let _ : TopologicalSpace (FreeSeqQuot X D.R) := D.topQuot
  have hq_cont : Continuous D.q := continuous_coinduced_rng
  rw [continuous_def]
  intro U hUo
  have hpre_o : IsOpen (D.q ⁻¹' U) := hUo.preimage hq_cont
  rw [isOpen_iff_forall_mem_open]
  intro y hy
  cases y with
  | coe α =>
    have hKcomp : IsCompact (D.F α \ D.q ⁻¹' U) := ((D.F_closed α).isCompact).diff hpre_o
    have hKcov : D.F α \ D.q ⁻¹' U ⊆ ⋃ β : Iio α, (D.G β.val)ᶜ := by
      intro z ⟨hzF, hznotU⟩
      have hzZ : z ∈ D.Z := mem_iUnion.2 ⟨α, hzF⟩
      have hlt : D.rank z hzZ < α := lt_of_le_of_ne (D.rank_le z hzZ hzF) fun hEq ↦ by
        apply hznotU
        change D.q z ∈ U
        rw [D.q_val_Z z hzZ, hEq]
        exact hy
      exact mem_iUnion.2 ⟨⟨D.rank z hzZ, hlt⟩, disjoint_left.1 (D.FG_disj _) (D.rank_mem z hzZ)⟩
    obtain ⟨t, ht⟩ := hKcomp.elim_finite_subcover (fun β : Iio α ↦ (D.G β.val)ᶜ)
      (fun β ↦ (D.G_closed β.val).isOpen_compl) hKcov
    by_cases htne : t.Nonempty
    · let β₀ : OmegaOne := (t.image Subtype.val).max' (htne.image _)
      have hβ₀_lt : β₀ < α := by
        rw [Finset.max'_lt_iff]
        intro β hβ
        obtain ⟨β', _, rfl⟩ := Finset.mem_image.1 hβ
        exact β'.property
      refine ⟨((↑) : OmegaOne → OnePoint OmegaOne) '' Ioc β₀ α, ?_, ?_,
        ⟨α, ⟨hβ₀_lt, le_rfl⟩, rfl⟩⟩
      · rintro _ ⟨γ, ⟨hβ₀γ, hγα⟩, rfl⟩
        have hx'γF : D.x' γ ∈ D.F α := D.F_mono hγα (subset_closure ⟨γ, mem_Iic.2 le_rfl, rfl⟩)
        have hx'γU : D.x' γ ∈ D.q ⁻¹' U := by
          by_contra hnot
          obtain ⟨β, hβt, hzGβ⟩ := mem_iUnion₂.1 (ht ⟨hx'γF, hnot⟩)
          have hβle : β.val ≤ β₀ :=
            Finset.le_max' (t.image Subtype.val) β.val (Finset.mem_image.2 ⟨β, hβt, rfl⟩)
          exact hzGβ (subset_closure ⟨γ, hβle.trans_lt hβ₀γ, rfl⟩)
        change FreeSeqQuot.ord (γ : OnePoint OmegaOne) ∈ U
        rwa [← D.rank_x' γ, ← D.q_val_Z (D.x' γ) (D.x'_mem_Z γ)]
      · exact OnePoint.isOpenEmbedding_coe.isOpenMap _
          ((isOpen_Ioi (a := β₀)).inter (OmegaOne.isOpen_Iic α))
    · refine ⟨((↑) : OmegaOne → OnePoint OmegaOne) '' Iic α, ?_, ?_, ⟨α, mem_Iic.2 le_rfl, rfl⟩⟩
      · rintro _ ⟨γ, hγα, rfl⟩
        have hx'γF : D.x' γ ∈ D.F α := D.F_mono hγα (subset_closure ⟨γ, mem_Iic.2 le_rfl, rfl⟩)
        have hx'γU : D.x' γ ∈ D.q ⁻¹' U := by
          by_contra hnot
          obtain ⟨β, hβt, _⟩ := mem_iUnion₂.1 (ht ⟨hx'γF, hnot⟩)
          exact htne ⟨β, hβt⟩
        change FreeSeqQuot.ord (γ : OnePoint OmegaOne) ∈ U
        rwa [← D.rank_x' γ, ← D.q_val_Z (D.x' γ) (D.x'_mem_Z γ)]
      · exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (OmegaOne.isOpen_Iic α)
  | infty =>
    have hLsub : D.L ⊆ D.q ⁻¹' U := fun z hzL ↦ by
      change D.q z ∈ U
      rw [D.q_val_K_inf (Or.inl hzL)]
      exact hy
    have hHcov : (D.q ⁻¹' U)ᶜ ⊆ ⋃ α : OmegaOne, (D.G α)ᶜ := fun z hznotU ↦ by
      have hznotL : z ∉ D.L := fun hzL ↦ hznotU (hLsub hzL)
      simp only [L, mem_iInter, not_forall] at hznotL
      obtain ⟨α, hzG⟩ := hznotL
      exact mem_iUnion.2 ⟨α, hzG⟩
    obtain ⟨t, ht⟩ := hpre_o.isClosed_compl.isCompact.elim_finite_subcover
      (fun α : OmegaOne ↦ (D.G α)ᶜ) (fun α ↦ (D.G_closed α).isOpen_compl) hHcov
    let α₁ : OmegaOne := t.sup id
    let V : Set (OnePoint OmegaOne) := (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic α₁)ᶜ
    refine ⟨V, ?_, ?_, by simp [V]⟩
    · intro y' hy'
      cases y' with
      | infty => exact hy
      | coe γ =>
        have hα₁γ : α₁ < γ := lt_of_not_ge fun hle ↦ hy' ⟨γ, hle, rfl⟩
        have hx'γU : D.x' γ ∈ D.q ⁻¹' U := by
          by_contra hnot
          obtain ⟨α, hαt, hx'notG⟩ := mem_iUnion₂.1 (ht hnot)
          exact hx'notG (subset_closure ⟨γ, (Finset.le_sup (f := id) hαt).trans_lt hα₁γ, rfl⟩)
        change FreeSeqQuot.ord (γ : OnePoint OmegaOne) ∈ U
        rwa [← D.rank_x' γ, ← D.q_val_Z (D.x' γ) (D.x'_mem_Z γ)]
    · rw [OnePoint.isOpen_iff_of_mem (by simp [V])]
      have hEq : ((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' V = (Iic α₁)ᶜ := by ext γ; simp [V]
      rw [hEq, compl_compl]
      exact ⟨(OmegaOne.isCompact_Iic α₁).isClosed, OmegaOne.isCompact_Iic α₁⟩

end FreeSeqData

/-- Every compact Hausdorff separable completely normal space that is not countably tight maps
via a closed continuous surjection onto a compact Hausdorff separable completely normal space `Y`
containing a closed topological copy of `OnePoint OmegaOne` disjoint from a countable dense
subset. -/
theorem exists_compact_t2_separable_completelyNormal_with_onePointOmegaOne_of_not_countablyTight
    {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X] [SeparableSpace X]
    [CompletelyNormalSpace X] (hnt : ¬CountablyTightSpace X) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y),
      CompactSpace Y ∧ T2Space Y ∧ SeparableSpace Y ∧ CompletelyNormalSpace Y ∧
      ∃ (e : OnePoint OmegaOne → Y) (D : Set Y),
        IsClosedEmbedding e ∧ D.Countable ∧ Dense D ∧ Disjoint D (range e) := by
  classical
  obtain ⟨x, hx⟩ := compact_t2_not_countablyTight_exists_free_sequence hnt
  have : Nonempty X := ⟨x ⊥⟩
  obtain ⟨d, hd_dense⟩ := TopologicalSpace.exists_dense_seq X
  let F₀ : OmegaOne → Set X := fun α ↦ closure (x '' Iio α)
  let Z₀ : Set X := ⋃ α : OmegaOne, F₀ α
  let S : Set ℕ := {n : ℕ | d n ∈ Z₀}
  have hS_ex : ∀ n : S, ∃ α : OmegaOne, d n.val ∈ F₀ α := fun n ↦ mem_iUnion.1 n.property
  choose αS hαS using hS_ex
  obtain ⟨α₀, hα₀⟩ := OmegaOne.bddAbove_of_countable (countable_range αS)
  have hdZ₀ : ∀ n : ℕ, d n ∈ Z₀ → d n ∈ F₀ α₀ := fun n hn ↦
    closure_mono (image_mono (Iio_subset_Iio (hα₀ ⟨⟨n, hn⟩, rfl⟩))) (hαS ⟨n, hn⟩)
  let x' : OmegaOne → X := fun α ↦ x (omegaShift α₀ α)
  let data : FreeSeqData X :=
    { x' := x'
      d := d
      F₀α₀ := F₀ α₀
      hx' := fun α ↦ by
        have h1 : x' '' Iio α ⊆ x '' Iio (omegaShift α₀ α) := by
          rintro _ ⟨β, hβα, rfl⟩
          exact ⟨omegaShift α₀ β, omegaShift_strictMono α₀ hβα, rfl⟩
        have h2 : x' '' Ici α ⊆ x '' Ici (omegaShift α₀ α) := by
          rintro _ ⟨β, hαβ, rfl⟩
          exact ⟨omegaShift α₀ β, (omegaShift_strictMono α₀).monotone hαβ, rfl⟩
        exact (hx (omegaShift α₀ α)).mono (closure_mono h1) (closure_mono h2)
      hd_dense := hd_dense
      hF₀_closed := isClosed_closure
      hF_disj_F₀ := fun α ↦ by
        have hsub1 : closure (x' '' Iic α) ⊆ closure (x '' Ici (Order.succ α₀)) := by
          refine closure_mono ?_
          rintro _ ⟨β, -, rfl⟩
          exact ⟨omegaShift α₀ β, succ_le_omegaShift α₀ β, rfl⟩
        have hsub2 : F₀ α₀ ⊆ F₀ (Order.succ α₀) :=
          closure_mono (image_mono (Iio_subset_Iio (Order.lt_succ α₀).le))
        exact (hx (Order.succ α₀)).symm.mono hsub1 hsub2
      hd_Z_sub := fun n hn ↦ by
        obtain ⟨α, hdnF⟩ := mem_iUnion.1 hn
        have hsub : closure (x' '' Iic α) ⊆ F₀ (Order.succ (omegaShift α₀ α)) := by
          refine closure_mono ?_
          rintro _ ⟨β, hβα, rfl⟩
          exact ⟨omegaShift α₀ β,
            ((omegaShift_strictMono α₀).monotone hβα).trans_lt (Order.lt_succ _), rfl⟩
        exact hdZ₀ n (mem_iUnion.2 ⟨Order.succ (omegaShift α₀ α), hsub hdnF⟩) }
  let Y := FreeSeqQuot X data.R
  let _ : TopologicalSpace Y := data.topQuot
  have hq_cont : Continuous data.q := continuous_coinduced_rng
  have hY_comp : CompactSpace Y := by
    rw [← isCompact_univ_iff, ← data.q_surjective.range_eq, ← image_univ]
    exact isCompact_univ.image hq_cont
  have hY_t2 : T2Space Y := data.t2Space_quot
  have hY_cn : CompletelyNormalSpace Y :=
    completelyNormalSpace_of_isClosedMap_surjective hq_cont data.q_isClosedMap data.q_surjective
  let D : Set Y := data.q '' (range d ∩ data.Rᶜ)
  have hD_cnt : D.Countable := ((countable_range d).mono inter_subset_left).image data.q
  have hD_dense : Dense D := data.dense_D
  have hD_disj : Disjoint D (range (FreeSeqQuot.ord : OnePoint OmegaOne → Y)) := by
    rw [disjoint_left]
    rintro _ ⟨z, ⟨_, hzR⟩, rfl⟩ ⟨y, hy⟩
    rw [data.q_val_out hzR] at hy
    exact nomatch hy
  have hord_emb : IsClosedEmbedding (FreeSeqQuot.ord : OnePoint OmegaOne → Y) :=
    data.continuous_ord.isClosedEmbedding fun _ _ h ↦ FreeSeqQuot.ord.inj h
  exact ⟨Y, data.topQuot, hY_comp, hY_t2, ⟨⟨D, hD_cnt, hD_dense⟩⟩, hY_cn,
    FreeSeqQuot.ord, D, hord_emb, hD_cnt, hD_dense, hD_disj⟩

end FreeSequenceQuotient

/-! ## Section 4: `γℕ`-space characterization and continuous-map `T₅*` inheritance -/

section GammaNTools

open OrdinalCombinatorics GammaNSpace

/-- If `GammaN A` admits a continuous map `φ : GammaN A → Y` into a completely normal space `Y`
whose restriction `φ ∘ idx : OmegaOne → Y` is a topological embedding, then `GammaN A` is
completely normal. -/
theorem completelyNormalSpace_gammaN_of_continuous_embedding {A : OmegaOne → Set ℕ}
    (hA : IsIncreasingOmega1Tower A) {Y : Type u} [TopologicalSpace Y]
    [hCN : CompletelyNormalSpace Y] {φ : GammaN A → Y} (hφ : Continuous φ)
    (hemb : IsEmbedding (φ ∘ (idx : OmegaOne → GammaN A))) :
    CompletelyNormalSpace (GammaN A) := by
  refine ⟨fun E F hEF hFE ↦ ?_⟩
  let E₀ : Set OmegaOne := {α | idx α ∈ E}
  let F₀ : Set OmegaOne := {α | idx α ∈ F}
  let E₁ : Set (GammaN A) := E ∩ range (nat : ℕ → GammaN A)
  let F₁ : Set (GammaN A) := F ∩ range (nat : ℕ → GammaN A)
  have hE₀F₀ : Disjoint (closure (φ '' (idx '' E₀))) (φ '' (idx '' F₀)) := by
    rw [disjoint_left]
    rintro _ hxcl ⟨_, ⟨β, hβF, rfl⟩, rfl⟩
    have hβcl : β ∈ closure E₀ := by
      have hEq : φ '' (idx '' E₀) = (φ ∘ idx) '' E₀ := (image_comp φ idx E₀).symm
      rw [hEq] at hxcl
      rw [mem_closure_iff]
      intro U hUo hβU
      rw [hemb.isInducing.isOpen_iff] at hUo
      obtain ⟨V, hVo, rfl⟩ := hUo
      obtain ⟨_, hyV, ⟨α, hαE, rfl⟩⟩ := mem_closure_iff.1 hxcl V hVo hβU
      exact ⟨α, hyV, hαE⟩
    have hidx_cl : idx β ∈ closure E := by
      have hsub : idx '' E₀ ⊆ E := by rintro _ ⟨α, hα, rfl⟩; exact hα
      exact closure_mono hsub
        (image_closure_subset_closure_image (continuous_idx hA) ⟨β, hβcl, rfl⟩)
    exact disjoint_left.1 hEF hidx_cl hβF
  have hF₀E₀ : Disjoint (φ '' (idx '' E₀)) (closure (φ '' (idx '' F₀))) := by
    rw [disjoint_left]
    rintro _ ⟨_, ⟨α, hαE, rfl⟩, rfl⟩ hxcl
    have hαcl : α ∈ closure F₀ := by
      have hEq : φ '' (idx '' F₀) = (φ ∘ idx) '' F₀ := (image_comp φ idx F₀).symm
      rw [hEq] at hxcl
      rw [mem_closure_iff]
      intro U hUo hαU
      rw [hemb.isInducing.isOpen_iff] at hUo
      obtain ⟨V, hVo, rfl⟩ := hUo
      obtain ⟨_, hyV, ⟨β, hβF, rfl⟩⟩ := mem_closure_iff.1 hxcl V hVo hαU
      exact ⟨β, hyV, hβF⟩
    have hidx_cl : idx α ∈ closure F := by
      have hsub : idx '' F₀ ⊆ F := by rintro _ ⟨β, hβ, rfl⟩; exact hβ
      exact closure_mono hsub
        (image_closure_subset_closure_image (continuous_idx hA) ⟨α, hαcl, rfl⟩)
    exact disjoint_left.1 hFE hαE hidx_cl
  obtain ⟨U₀, V₀, hU₀o, hV₀o, hEU₀, hFV₀, hUV₀⟩ :=
    separatedNhds_iff_disjoint.2 (hCN.completely_normal hE₀F₀ hF₀E₀)
  let U : Set (GammaN A) := (φ ⁻¹' U₀ \ closure F₁) ∪ E₁
  let V : Set (GammaN A) := (φ ⁻¹' V₀ \ closure E₁) ∪ F₁
  have hE₁o : IsOpen E₁ := by
    have hEq : E₁ = nat '' {n : ℕ | nat n ∈ E} := by
      ext x; cases x with | nat n => simp [E₁] | idx α => simp [E₁]
    rw [hEq]; exact isOpen_image_nat hA _
  have hF₁o : IsOpen F₁ := by
    have hEq : F₁ = nat '' {n : ℕ | nat n ∈ F} := by
      ext x; cases x with | nat n => simp [F₁] | idx α => simp [F₁]
    rw [hEq]; exact isOpen_image_nat hA _
  have hUo : IsOpen U := ((hU₀o.preimage hφ).sdiff isClosed_closure).union hE₁o
  have hVo : IsOpen V := ((hV₀o.preimage hφ).sdiff isClosed_closure).union hF₁o
  have hEU : E ⊆ U := fun x hxE ↦ by
    cases x with
    | nat n => exact Or.inr ⟨hxE, n, rfl⟩
    | idx α =>
      refine Or.inl ⟨hEU₀ ⟨idx α, ⟨α, hxE, rfl⟩, rfl⟩, fun hcl ↦ ?_⟩
      exact disjoint_left.1 hFE hxE (closure_mono inter_subset_left hcl)
  have hFV : F ⊆ V := fun x hxF ↦ by
    cases x with
    | nat n => exact Or.inr ⟨hxF, n, rfl⟩
    | idx β =>
      refine Or.inl ⟨hFV₀ ⟨idx β, ⟨β, hxF, rfl⟩, rfl⟩, fun hcl ↦ ?_⟩
      exact disjoint_left.1 hEF (closure_mono inter_subset_left hcl) hxF
  have hUV : Disjoint U V := by
    rw [disjoint_left]
    rintro x (⟨hxU₀, hxnotF₁⟩ | hxE₁) (⟨hxV₀, hxnotE₁⟩ | hxF₁)
    · exact disjoint_left.1 hUV₀ hxU₀ hxV₀
    · exact hxnotF₁ (subset_closure hxF₁)
    · exact hxnotE₁ (subset_closure hxE₁)
    · exact disjoint_left.1 hEF (subset_closure hxE₁.1) hxF₁.1
  exact separatedNhds_iff_disjoint.1 ⟨U, V, hUo, hVo, hEU, hFV, hUV⟩

private lemma gammaN_compactOpen_nhds {Γ : Type u} [TopologicalSpace Γ]
    [LocallyCompactSpace Γ] [T2Space Γ]
    {M : Set Γ} (hM_open : IsOpen M) (hM_disc : DiscreteTopology M)
    (eRem : ↥Mᶜ ≃ₜ OmegaOne) (α : OmegaOne) :
    ∃ K : Set Γ, IsCompact K ∧ IsOpen K ∧
      (fun β ↦ (eRem.symm β).val) '' Iic α ⊆ K ∧
      Disjoint K ((fun β ↦ (eRem.symm β).val) '' Ioi α) := by
  classical
  let ordPt (β : OmegaOne) : Γ := (eRem.symm β).val
  have hordPt_emb : IsClosedEmbedding ordPt :=
    IsClosedEmbedding.subtypeVal hM_open.isClosed_compl |>.comp eRem.symm.isClosedEmbedding
  have hIic_comp : IsCompact (ordPt '' Iic α) :=
    (OmegaOne.isCompact_Iic α).image hordPt_emb.continuous
  have hIoi_closed : IsClosed (ordPt '' Ioi α) := by
    have hIoi_c : IsClosed (Ioi α) := compl_Iic (a := α) ▸ (OmegaOne.isOpen_Iic α).isClosed_compl
    exact hordPt_emb.isClosedMap _ hIoi_c
  have hcover : ∀ x ∈ ordPt '' Iic α, ∃ W : Set Γ, IsOpen W ∧ x ∈ W ∧
      IsCompact (closure W) ∧ Disjoint (closure W) (ordPt '' Ioi α) := by
    rintro _ ⟨β, hβα, rfl⟩
    have hx_not : ordPt β ∉ ordPt '' Ioi α := by
      rintro ⟨γ, hαγ, hEq⟩
      exact hαγ.not_ge (mem_Iic.1 (hordPt_emb.injective hEq ▸ hβα))
    obtain ⟨L, hLnhd, hLsub, hLcomp⟩ :=
      local_compact_nhds (hIoi_closed.isOpen_compl.mem_nhds hx_not)
    obtain ⟨W, hWL, hWo, hxW⟩ := mem_nhds_iff.1 hLnhd
    refine ⟨W, hWo, hxW, hLcomp.of_isClosed_subset isClosed_closure
      (closure_minimal hWL hLcomp.isClosed), ?_⟩
    exact disjoint_compl_left.mono_left ((closure_minimal hWL hLcomp.isClosed).trans hLsub)
  choose W hWo hxW hWcomp hWdisj using hcover
  obtain ⟨t, ht⟩ := hIic_comp.elim_finite_subcover
    (fun x : ↥(ordPt '' Iic α) ↦ W x.val x.property)
    (fun x ↦ hWo x.val x.property)
    (fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, hxW x hx⟩)
  let U : Set Γ := ⋃ x ∈ t, W x.val x.property
  let K : Set Γ := ⋃ x ∈ t, closure (W x.val x.property)
  have hUo : IsOpen U := isOpen_biUnion fun x _ ↦ hWo x.val x.property
  have hKcomp : IsCompact K := t.isCompact_biUnion fun x _ ↦ hWcomp x.val x.property
  have hKdisj : Disjoint K (ordPt '' Ioi α) := by
    rw [disjoint_left]
    intro z hzK hzIoi
    obtain ⟨x, _, hzx⟩ := mem_iUnion₂.1 hzK
    exact disjoint_left.1 (hWdisj x.val x.property) hzx hzIoi
  have hKsubU : K \ U ⊆ M := by
    intro z ⟨hzK, hzU⟩
    by_contra hznotM
    have hrem_z : z = ordPt (eRem ⟨z, hznotM⟩) := by simp [ordPt]
    rcases le_or_gt (eRem ⟨z, hznotM⟩) α with hγα | hαγ
    · exact hzU (ht ⟨eRem ⟨z, hznotM⟩, hγα, hrem_z.symm⟩)
    · exact disjoint_left.1 hKdisj hzK ⟨eRem ⟨z, hznotM⟩, hαγ, hrem_z.symm⟩
  have hsing_open : ∀ m ∈ M, IsOpen ({m} : Set Γ) := fun m hm ↦ by
    have h1 : IsOpen ((Subtype.val : M → Γ) '' ({⟨m, hm⟩} : Set M)) :=
      hM_open.isOpenMap_subtypeVal _ (isOpen_discrete _)
    simpa using h1
  have hKdiff_open : IsOpen (K \ U) := by
    have hEq : K \ U = ⋃ z ∈ K \ U, ({z} : Set Γ) := by ext z; simp
    rw [hEq]
    exact isOpen_biUnion fun z hz ↦ hsing_open z (hKsubU hz)
  have hKo : IsOpen K := by
    have hEq : K = U ∪ (K \ U) := by
      ext z; constructor
      · intro hz; by_cases h : z ∈ U <;> simp [h, hz]
      · rintro (hzU | ⟨hzK, _⟩)
        · obtain ⟨x, hxt, hzx⟩ := mem_iUnion₂.1 hzU
          exact mem_iUnion₂.2 ⟨x, hxt, subset_closure hzx⟩
        · exact hzK
    rw [hEq]
    exact hUo.union hKdiff_open
  refine ⟨K, hKcomp, hKo, ?_, hKdisj⟩
  intro z hz
  obtain ⟨x, hxt, hzx⟩ := mem_iUnion₂.1 (ht hz)
  exact mem_iUnion₂.2 ⟨x, hxt, subset_closure hzx⟩

private lemma gammaN_compact_sub_M_finite {Γ : Type u} [TopologicalSpace Γ]
    {M : Set Γ} (hM_open : IsOpen M) (hM_disc : DiscreteTopology M)
    {S : Set Γ} (hSc : IsCompact S) (hSM : S ⊆ M) : S.Finite := by
  have hsing_open : ∀ m ∈ M, IsOpen ({m} : Set Γ) := fun m hm ↦ by
    have h1 : IsOpen ((Subtype.val : M → Γ) '' ({⟨m, hm⟩} : Set M)) :=
      hM_open.isOpenMap_subtypeVal _ (isOpen_discrete _)
    simpa using h1
  obtain ⟨t, ht⟩ := hSc.elim_finite_subcover (fun x : ↥S ↦ ({x.val} : Set Γ))
    (fun x ↦ hsing_open x.val (hSM x.property)) (fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, rfl⟩)
  exact (t.finite_toSet.image Subtype.val).subset fun x hx ↦ by
    obtain ⟨y, hyt, hxy⟩ := mem_iUnion₂.1 (ht hx)
    exact ⟨y, hyt, (mem_singleton_iff.1 hxy).symm⟩

private lemma gammaN_tower_of_compactOpen {Γ : Type u} [TopologicalSpace Γ] [T2Space Γ]
    {M : Set Γ} (hM_open : IsOpen M) (hM_disc : DiscreteTopology M) (hM_dense : Dense M)
    (eRem : ↥Mᶜ ≃ₜ OmegaOne) (eN : ℕ ≃ M)
    {K : OmegaOne → Set Γ} (hKcomp : ∀ α, IsCompact (K α)) (hKo : ∀ α, IsOpen (K α))
    (hKIic : ∀ α, (fun β ↦ (eRem.symm β).val) '' Iic α ⊆ K α)
    (hKIoi : ∀ α, Disjoint (K α) ((fun β ↦ (eRem.symm β).val) '' Ioi α)) :
    IsIncreasingOmega1Tower (fun α ↦ {n : ℕ | (eN n).val ∈ K α}) := by
  let A : OmegaOne → Set ℕ := fun α ↦ {n : ℕ | (eN n).val ∈ K α}
  let ordPt (β : OmegaOne) : Γ := (eRem.symm β).val
  have hordPt_mem : ∀ β, ordPt β ∈ Mᶜ := fun β ↦ (eRem.symm β).property
  refine ⟨fun α ↦ ?_, fun α β hαβ ↦ ⟨?_, ?_⟩⟩
  · intro hfin
    have hfin_img : ((fun n ↦ (eN n).val) '' A α).Finite := hfin.image _
    let O : Set Γ := K α \ ((fun n ↦ (eN n).val) '' A α)
    have hO_ne : O.Nonempty := ⟨ordPt α, hKIic α ⟨α, mem_Iic.2 le_rfl, rfl⟩, by
      rintro ⟨n, -, hEq⟩; exact hordPt_mem α (hEq ▸ (eN n).property)⟩
    obtain ⟨z, ⟨hzK, hznot⟩, hzM⟩ :=
      dense_iff_inter_open.1 hM_dense O ((hKo α).sdiff hfin_img.isClosed) hO_ne
    let n := eN.symm ⟨z, hzM⟩
    exact hznot ⟨n, by simpa [A, n] using hzK, by simp [n]⟩
  · have hSM : K α \ K β ⊆ M := fun z ⟨hzα, hzβ⟩ ↦ by
      by_contra hznotM
      let γ := eRem ⟨z, hznotM⟩
      have hzEq : z = ordPt γ := by simp [ordPt, γ]
      rcases le_or_gt γ α with hγα | hαγ
      · exact hzβ (hKIic β ⟨γ, hγα.trans hαβ.le, hzEq.symm⟩)
      · exact disjoint_left.1 (hKIoi α) hzα ⟨γ, hαγ, hzEq.symm⟩
    have hfin := gammaN_compact_sub_M_finite hM_open hM_disc ((hKcomp α).diff (hKo β)) hSM
    exact (hfin.preimage (Subtype.val_injective.comp eN.injective).injOn).subset fun n ⟨h1, h2⟩ ↦
      ⟨h1, h2⟩
  · intro hfin
    have hfin_img : ((fun n ↦ (eN n).val) '' (A β \ A α)).Finite := hfin.image _
    let O : Set Γ := (K β \ K α) \ ((fun n ↦ (eN n).val) '' (A β \ A α))
    have hOo : IsOpen O := ((hKo β).sdiff (hKcomp α).isClosed).sdiff hfin_img.isClosed
    have hO_ne : O.Nonempty := ⟨ordPt β, ⟨hKIic β ⟨β, mem_Iic.2 le_rfl, rfl⟩,
        disjoint_right.1 (hKIoi α) ⟨β, hαβ, rfl⟩⟩, by
      rintro ⟨n, -, hEq⟩; exact hordPt_mem β (hEq ▸ (eN n).property)⟩
    obtain ⟨z, ⟨⟨hzβ, hzα⟩, hznot⟩, hzM⟩ := dense_iff_inter_open.1 hM_dense O hOo hO_ne
    let n := eN.symm ⟨z, hzM⟩
    exact hznot ⟨n, by simpa [A, n] using ⟨hzβ, hzα⟩, by simp [n]⟩

private noncomputable def gammaN_homeomorph_of_compactOpen {Γ : Type u} [TopologicalSpace Γ]
    [T2Space Γ] {M : Set Γ} (hM_open : IsOpen M) (hM_disc : DiscreteTopology M)
    (eRem : ↥Mᶜ ≃ₜ OmegaOne) (eN : ℕ ≃ M)
    {K : OmegaOne → Set Γ} (hKcomp : ∀ α, IsCompact (K α)) (hKo : ∀ α, IsOpen (K α))
    (hKIic : ∀ α, (fun β ↦ (eRem.symm β).val) '' Iic α ⊆ K α)
    (hKIoi : ∀ α, Disjoint (K α) ((fun β ↦ (eRem.symm β).val) '' Ioi α))
    (hA_tower : IsIncreasingOmega1Tower (fun α ↦ {n : ℕ | (eN n).val ∈ K α})) :
    Γ ≃ₜ GammaN (fun α ↦ {n : ℕ | (eN n).val ∈ K α}) := by
  classical
  let A : OmegaOne → Set ℕ := fun α ↦ {n : ℕ | (eN n).val ∈ K α}
  let ordPt (β : OmegaOne) : Γ := (eRem.symm β).val
  have hordPt_emb : IsClosedEmbedding ordPt :=
    IsClosedEmbedding.subtypeVal hM_open.isClosed_compl |>.comp eRem.symm.isClosedEmbedding
  have hsing_open : ∀ m ∈ M, IsOpen ({m} : Set Γ) := fun m hm ↦ by
    have h1 : IsOpen ((Subtype.val : M → Γ) '' ({⟨m, hm⟩} : Set M)) :=
      hM_open.isOpenMap_subtypeVal _ (isOpen_discrete _)
    simpa using h1
  let e : Γ ≃ GammaN A :=
    { toFun := fun x ↦ if hx : x ∈ M then nat (eN.symm ⟨x, hx⟩) else idx (eRem ⟨x, hx⟩)
      invFun := fun
        | Sum.inl n => (eN n).val
        | Sum.inr α => ordPt α
      left_inv := fun x ↦ by dsimp only; split_ifs with hx <;> simp [ordPt]
      right_inv := fun y ↦ by
        cases y with
        | nat n => simp [(eN n).property]
        | idx α =>
          have hnotM : ordPt α ∉ M := (eRem.symm α).property
          simp [ordPt, hnotM] }
  let gSet : WithBot OmegaOne → Set Γ
    | ⊥ => ∅
    | (γ : OmegaOne) => K γ
  have he_basic_eq : ∀ (g : WithBot OmegaOne) (α : OmegaOne) (F : Finset ℕ),
      e ⁻¹' basic A g α F =
        ((K α \ gSet g) \ ((fun n : ℕ ↦ (eN n).val) '' (F : Set ℕ))) := by
    intro g α F
    ext x
    by_cases hxM : x ∈ M
    · have hex : e x = nat (eN.symm ⟨x, hxM⟩) := dite_eq_left_of_eq_true (eq_true hxM)
      simp only [mem_preimage, hex, nat_mem_basic, Set.mem_sdiff, mem_image, Finset.mem_coe]
      cases g with
      | bot =>
        simp only [lowA_bot, gSet, mem_empty_iff_false, not_false_eq_true, true_and, and_true,
          not_exists, not_and, A, Set.mem_ofPred_eq, Equiv.apply_symm_apply]
        constructor
        · rintro ⟨hxK, hxF⟩
          refine ⟨hxK, fun n hnF hEq ↦ hxF ?_⟩
          have : eN.symm ⟨x, hxM⟩ = n := eN.symm_apply_eq.2 (Subtype.ext hEq.symm)
          rwa [this]
        · rintro ⟨hxK, hxnot⟩
          exact ⟨hxK, fun hmem ↦ hxnot (eN.symm ⟨x, hxM⟩) hmem (by simp)⟩
      | coe γ =>
        simp only [lowA_coe, gSet, A, Set.mem_ofPred_eq, Equiv.apply_symm_apply, not_exists,
          not_and]
        constructor
        · rintro ⟨hxKα, hxnotKγ, hxF⟩
          refine ⟨⟨hxKα, hxnotKγ⟩, fun n hnF hEq ↦ hxF ?_⟩
          have : eN.symm ⟨x, hxM⟩ = n := eN.symm_apply_eq.2 (Subtype.ext hEq.symm)
          rwa [this]
        · rintro ⟨⟨hxKα, hxnotKγ⟩, hxnot⟩
          exact ⟨hxKα, hxnotKγ, fun hmem ↦ hxnot (eN.symm ⟨x, hxM⟩) hmem (by simp)⟩
    · have hex : e x = idx (eRem ⟨x, hxM⟩) := dite_eq_right_of_eq_false (eq_false hxM)
      let δ : OmegaOne := eRem ⟨x, hxM⟩
      have hxEq : x = ordPt δ := by simp [ordPt, δ]
      have hxnotF : x ∉ (fun n : ℕ ↦ (eN n).val) '' (F : Set ℕ) := by
        rintro ⟨n, -, hEq⟩; exact hxM (hEq ▸ (eN n).property)
      have hxK : ∀ β : OmegaOne, x ∈ K β ↔ δ ≤ β := fun β ↦ by
        constructor
        · intro hxKβ
          by_contra hlt
          exact disjoint_left.1 (hKIoi β) hxKβ ⟨δ, lt_of_not_ge hlt, hxEq.symm⟩
        · intro hle
          exact hKIic β ⟨δ, hle, hxEq.symm⟩
      simp only [mem_preimage, hex, idx_mem_basic, Set.mem_sdiff, hxnotF, not_false_eq_true,
        and_true]
      cases g with
      | bot => simpa [δ, gSet] using (hxK α).symm
      | coe γ =>
        simp only [gSet, WithBot.coe_lt_coe, hxK α, hxK γ, not_le]
        exact and_comm
  have he_cont : Continuous e := by
    rw [continuous_iff_continuousAt]
    intro x
    by_cases hxM : x ∈ M
    · rw [ContinuousAt, nhds_eq_nhdsFilter hA_tower]
      have hex : e x = nat (eN.symm ⟨x, hxM⟩) := dite_eq_left_of_eq_true (eq_true hxM)
      rw [hex]
      change Tendsto e (𝓝 x) (pure (nat (eN.symm ⟨x, hxM⟩)))
      rw [tendsto_pure]
      filter_upwards [(hsing_open x hxM).mem_nhds rfl] with y hy
      rw [mem_singleton_iff.1 hy, hex]
    · let α : OmegaOne := eRem ⟨x, hxM⟩
      have hex : e x = idx α := dite_eq_right_of_eq_false (eq_false hxM)
      rw [ContinuousAt, hex, (hasBasis_nhds_idx hA_tower α).tendsto_right_iff]
      rintro ⟨g, F⟩ hgα
      change e ⁻¹' basic A g α F ∈ 𝓝 x
      rw [he_basic_eq g α F]
      have h1 : IsClosed (gSet g) := by
        cases g with | bot => exact isClosed_empty | coe γ => exact (hKcomp γ).isClosed
      refine (((hKo α).sdiff h1).sdiff (F.finite_toSet.image _).isClosed).mem_nhds ?_
      rw [← he_basic_eq g α F]
      simpa [hex] using And.intro hgα (le_rfl : α ≤ α)
  have he_symm_cont : Continuous e.symm := by
    rw [continuous_iff_continuousAt]
    intro y
    cases y with
    | nat n =>
      rw [ContinuousAt, nhds_eq_nhdsFilter hA_tower]
      exact tendsto_pure_left.2 fun _ hs ↦ mem_of_mem_nhds hs
    | idx α =>
      rw [ContinuousAt, (hasBasis_nhds_idx hA_tower α).tendsto_left_iff]
      intro U hU
      obtain ⟨O, hOU, hOo, hαO⟩ := mem_nhds_iff.1 hU
      have hpre_O : IsOpen (ordPt ⁻¹' O) := hOo.preimage hordPt_emb.continuous
      have hIoc : ∃ g : WithBot OmegaOne, g < α ∧ ∀ β : OmegaOne, g < β → β ≤ α → ordPt β ∈ O := by
        by_cases hαbot : α = ⊥
        · subst hαbot
          refine ⟨⊥, WithBot.bot_lt_coe ⊥, fun β _ hle ↦ ?_⟩
          exact (le_antisymm hle bot_le) ▸ hαO
        · obtain ⟨γ, hγα, hsub⟩ :=
            exists_Ioc_subset_of_mem_nhds (hpre_O.mem_nhds hαO) ⟨⊥, bot_lt_iff_ne_bot.2 hαbot⟩
          exact ⟨γ, WithBot.coe_lt_coe.2 hγα, fun β h1 h2 ↦ hsub ⟨WithBot.coe_lt_coe.1 h1, h2⟩⟩
      obtain ⟨g, hgα, hgO⟩ := hIoc
      let B : Set Γ := K α \ gSet g
      have hBcomp : IsCompact B := by
        have h1 : IsOpen (gSet g) := by
          cases g with | bot => exact isOpen_empty | coe γ => exact hKo γ
        exact (hKcomp α).diff h1
      have hBM : B \ O ⊆ M := fun z ⟨hzB, hznotO⟩ ↦ by
        by_contra hznotM
        let β : OmegaOne := eRem ⟨z, hznotM⟩
        have hzEq : z = ordPt β := by simp [ordPt, β]
        have hβα : β ≤ α := by
          by_contra hlt
          exact disjoint_left.1 (hKIoi α) hzB.1 ⟨β, lt_of_not_ge hlt, hzEq.symm⟩
        have hgβ : g < β := by
          cases g with
          | bot => exact WithBot.bot_lt_coe β
          | coe γ =>
            rw [WithBot.coe_lt_coe]
            by_contra hle
            exact hzB.2 (hKIic γ ⟨β, le_of_not_gt hle, hzEq.symm⟩)
        exact hznotO (hzEq ▸ hgO β hgβ hβα)
      have hfin : (B \ O).Finite :=
        gammaN_compact_sub_M_finite hM_open hM_disc (hBcomp.diff hOo) hBM
      let Fset : Set ℕ := (fun n : ℕ ↦ (eN n).val) ⁻¹' (B \ O)
      have hFfin : Fset.Finite :=
        hfin.preimage (Subtype.val_injective.comp eN.injective).injOn
      refine ⟨(g, hFfin.toFinset), hgα, fun z hz ↦ hOU ?_⟩
      have h1 : e.symm z ∈ e ⁻¹' basic A g α hFfin.toFinset := by
        simpa [mem_preimage] using hz
      rw [he_basic_eq g α hFfin.toFinset] at h1
      by_contra hnotO
      have hmemBO : e.symm z ∈ B \ O := ⟨h1.1, hnotO⟩
      let n : ℕ := eN.symm ⟨e.symm z, hBM hmemBO⟩
      exact h1.2 ⟨n, hFfin.mem_toFinset.2 (by simpa [Fset, n] using hmemBO), by simp [n]⟩
  exact { e with continuous_toFun := he_cont, continuous_invFun := he_symm_cont }

/-- Every `γℕ`-space — a locally compact Hausdorff space `Γ` with a countable dense open discrete
subset `M` whose complement is homeomorphic to `OmegaOne` — is homeomorphic to `GammaN A` for some
increasing `ω₁`-tower `A`. -/
theorem exists_homeomorph_gammaN_of_gammaNSpace {Γ : Type u} [TopologicalSpace Γ]
    [LocallyCompactSpace Γ] [T2Space Γ]
    {M : Set Γ} (hM_cnt : M.Countable) (hM_open : IsOpen M) (hM_disc : DiscreteTopology M)
    (hM_dense : Dense M) (hrem : Nonempty (↥Mᶜ ≃ₜ OmegaOne)) :
    ∃ A : OmegaOne → Set ℕ, IsIncreasingOmega1Tower A ∧ Nonempty (Γ ≃ₜ GammaN A) := by
  classical
  obtain ⟨eRem⟩ := hrem
  have hM_inf : M.Infinite := by
    intro hMfin
    have hMuniv : M = Set.univ := hMfin.isClosed.closure_eq ▸ hM_dense.closure_eq
    have hE : IsEmpty (↥Mᶜ) := ⟨fun x ↦ x.property (hMuniv.symm ▸ mem_univ x.val)⟩
    exact eRem.symm.isEmpty.false ⊥
  have : Countable M := hM_cnt.to_subtype
  have : Infinite M := hM_inf.to_subtype
  obtain ⟨eN0⟩ := Cardinal.eq.1 (show #(ULift.{u} ℕ) = #M by
    rw [Cardinal.mk_uLift, Cardinal.mk_nat, Cardinal.lift_aleph0]
    exact le_antisymm (Cardinal.aleph0_le_mk M) (Cardinal.mk_le_aleph0))
  let eN : ℕ ≃ M := Equiv.ulift.symm.trans eN0
  choose K hKcomp hKo hKIic hKIoi using gammaN_compactOpen_nhds hM_open hM_disc eRem
  have hA_tower := gammaN_tower_of_compactOpen hM_open hM_disc hM_dense eRem eN
    hKcomp hKo hKIic hKIoi
  exact ⟨fun α ↦ {n : ℕ | (eN n).val ∈ K α}, hA_tower,
    ⟨gammaN_homeomorph_of_compactOpen hM_open hM_disc eRem eN hKcomp hKo hKIic hKIoi hA_tower⟩⟩

/-- Under `OCA`, no `γℕ`-space is completely normal. -/
theorem oca_not_completelyNormal_of_gammaNSpace (hOCA : SetTheory.OCA)
    {Γ : Type u} [TopologicalSpace Γ] [LocallyCompactSpace Γ] [T2Space Γ]
    {M : Set Γ} (hM_cnt : M.Countable) (hM_open : IsOpen M) (hM_disc : DiscreteTopology M)
    (hM_dense : Dense M) (hrem : Nonempty (↥Mᶜ ≃ₜ OmegaOne)) :
    ¬CompletelyNormalSpace Γ := by
  intro hCN
  obtain ⟨A, hA, ⟨e⟩⟩ :=
    exists_homeomorph_gammaN_of_gammaNSpace hM_cnt hM_open hM_disc hM_dense hrem
  exact oca_not_completelyNormal_gammaN hOCA A hA (e.symm.isInducing.completelyNormalSpace)

end GammaNTools

/-! ## Section 5: Sequential compactness from countable tightness and Moore–Mrówka -/

section SequentialCompactness

/-- Every compact Hausdorff sequential space is sequentially compact. -/
theorem seqCompactSpace_of_compactSpace_t2_sequentialSpace {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [SequentialSpace X] : SeqCompactSpace X := by
  classical
  rw [seqCompactSpace_iff]
  intro f _
  by_cases hrep : ∃ x : X, {n : ℕ | f n = x}.Infinite
  · obtain ⟨x, hx⟩ := hrep
    let φ : ℕ → ℕ := Nat.nth (fun n ↦ f n = x)
    have hφ : StrictMono φ := Nat.nth_strictMono hx
    refine ⟨x, mem_univ x, φ, hφ, ?_⟩
    have hconst : f ∘ φ = fun _ ↦ x := funext fun k ↦ Nat.nth_mem_of_infinite hx k
    rw [hconst]
    exact tendsto_const_nhds
  · push Not at hrep
    have hrange_inf : (range f).Infinite := by
      intro hfin
      have hcov : (Set.univ : Set ℕ) = ⋃ x ∈ range f, {n : ℕ | f n = x} := by
        ext n; simp
      have hnat_fin : (Set.univ : Set ℕ).Finite := hcov ▸ hfin.biUnion fun x _ ↦ hrep x
      exact Set.infinite_univ hnat_fin
    have hnot_all_closed : ∃ B ⊆ range f, ¬IsClosed B := by
      by_contra hall
      push Not at hall
      have hrange_closed : IsClosed (range f) := hall (range f) Subset.rfl
      have hrange_comp : IsCompact (range f) := hrange_closed.isCompact
      have hsing_open : ∀ a ∈ range f, IsOpen ({a} : Set X) ∨
          ∃ U : Set X, IsOpen U ∧ U ∩ range f = {a} := fun a ha ↦ by
        refine Or.inr ⟨(range f \ {a})ᶜ, (hall (range f \ {a}) sdiff_subset).isOpen_compl, ?_⟩
        ext x; simp only [mem_inter_iff, mem_compl_iff, Set.mem_sdiff, mem_singleton_iff, not_and,
          not_not]
        exact ⟨fun ⟨h1, h2⟩ ↦ h1 h2, fun h ↦ ⟨fun _ ↦ h, h ▸ ha⟩⟩
      have hU_ex : ∀ a : ↥(range f), ∃ U : Set X, IsOpen U ∧ U ∩ range f = {a.val} := fun a ↦ by
        rcases hsing_open a.val a.property with h | h
        · exact ⟨{a.val}, h, by simp [a.property]⟩
        · exact h
      choose U hUo hUeq using hU_ex
      obtain ⟨t, ht⟩ := hrange_comp.elim_finite_subcover U hUo fun x hx ↦
        mem_iUnion.2 ⟨⟨x, hx⟩, by
          have : x ∈ U ⟨x, hx⟩ ∩ range f := (hUeq ⟨x, hx⟩).symm ▸ mem_singleton x
          exact this.1⟩
      have hfin : (range f).Finite := (t.finite_toSet.image Subtype.val).subset fun x hx ↦ by
        obtain ⟨a, hat, hxa⟩ := mem_iUnion₂.1 (ht hx)
        have hEq : x = a.val := mem_singleton_iff.1 (hUeq a ▸ ⟨hxa, hx⟩)
        exact ⟨a, hat, hEq.symm⟩
      exact hrange_inf hfin
    obtain ⟨B, hBrange, hBnotcl⟩ := hnot_all_closed
    have hBnotseq : ¬IsSeqClosed B := fun hseq ↦ hBnotcl hseq.isClosed
    simp only [IsSeqClosed, not_forall] at hBnotseq
    obtain ⟨g, y, hgB, hgy, hynotB⟩ := hBnotseq
    have hgne : ∀ k : ℕ, g k ≠ y := fun k hEq ↦ hynotB (hEq ▸ hgB k)
    have hidx : ∀ k : ℕ, ∃ n : ℕ, f n = g k := fun k ↦ hBrange (hgB k)
    have hstep : ∀ (K N : ℕ), ∃ k > K, ∀ n ≤ N, f n ≠ g k := by
      intro K N
      let Fset : Set X := ((Finset.range (N + 1)).image f : Set X) \ {y}
      have hFc : IsClosed Fset := (((Finset.range (N + 1)).image f).finite_toSet.sdiff).isClosed
      have hyFc : y ∈ Fsetᶜ := fun h ↦ h.2 rfl
      obtain ⟨M, hM⟩ := eventually_atTop.1 (hgy.eventually (hFc.isOpen_compl.mem_nhds hyFc))
      refine ⟨max (K + 1) M, lt_of_lt_of_le (Nat.lt_succ_self K) (le_max_left _ _),
        fun n hn hEq ↦ ?_⟩
      apply hM (max (K + 1) M) (le_max_right _ _)
      refine ⟨Finset.mem_coe.2 (Finset.mem_image.2
        ⟨n, Finset.mem_range.2 (Nat.lt_succ_of_le hn), hEq⟩), hgne (max (K + 1) M)⟩
    let pick : ℕ → ℕ × ℕ := Nat.rec (0, Classical.choose (hidx 0)) fun _ prev ↦
      let k := Classical.choose (hstep prev.1 prev.2)
      (k, Classical.choose (hidx k))
    have hpick_f : ∀ m : ℕ, f (pick m).2 = g (pick m).1 := by
      intro m
      cases m with
      | zero => exact Classical.choose_spec (hidx 0)
      | succ m => exact Classical.choose_spec (hidx _)
    have hpick_k : StrictMono (fun m ↦ (pick m).1) :=
      strictMono_nat_of_lt_succ fun m ↦ (Classical.choose_spec (hstep (pick m).1 (pick m).2)).1
    have hpick_n : StrictMono (fun m ↦ (pick m).2) := by
      refine strictMono_nat_of_lt_succ fun m ↦ ?_
      by_contra hle
      have hspec := (Classical.choose_spec (hstep (pick m).1 (pick m).2)).2
      exact hspec (pick (m + 1)).2 (le_of_not_gt hle) (hpick_f (m + 1))
    refine ⟨y, mem_univ y, fun m ↦ (pick m).2, hpick_n, ?_⟩
    have hcomp : f ∘ (fun m ↦ (pick m).2) = g ∘ (fun m ↦ (pick m).1) := funext hpick_f
    rw [hcomp]
    exact hgy.comp hpick_k.tendsto_atTop

/-- Given that every compact Hausdorff separable completely normal space is countably tight,
together with the Moore–Mrówka property (`Compact ∧ T₂ ∧ CountablyTight ⇒ Sequential`), every
compact Hausdorff completely normal space is sequentially compact. -/
theorem compact_t2_completelyNormal_sequentiallyCompact_of_tightness_and_mooreMrowka
    {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X] [CompletelyNormalSpace X]
    (hTight : ∀ (Y : Type u) [TopologicalSpace Y],
      CompactSpace Y → T2Space Y → SeparableSpace Y → CompletelyNormalSpace Y →
      CountablyTightSpace Y)
    (hMM : ∀ (Y : Type u) [TopologicalSpace Y],
      CompactSpace Y → T2Space Y → CountablyTightSpace Y → SequentialSpace Y) :
    SeqCompactSpace X := by
  rw [seqCompactSpace_iff]
  intro s _
  let K : Set X := closure (range s)
  have hKc : IsClosed K := isClosed_closure
  have : CompactSpace K := isCompact_iff_compactSpace.1 hKc.isCompact
  have : T2Space K := inferInstance
  have : CompletelyNormalSpace K := IsEmbedding.subtypeVal.isInducing.completelyNormalSpace
  have : SeparableSpace K := by
    let D : Set K := range fun n : ℕ ↦ (⟨s n, subset_closure ⟨n, rfl⟩⟩ : K)
    refine ⟨⟨D, countable_range _, ?_⟩⟩
    rw [dense_iff_closure_eq]
    ext ⟨x, hx⟩
    simp only [mem_univ, iff_true]
    rw [mem_closure_iff]
    intro U hUo hxU
    obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hUo
    obtain ⟨_, hyV, ⟨n, rfl⟩⟩ := mem_closure_iff.1 hx V hVo hxU
    exact ⟨⟨s n, subset_closure ⟨n, rfl⟩⟩, hyV, n, rfl⟩
  have hct : CountablyTightSpace K :=
    hTight K inferInstance inferInstance inferInstance inferInstance
  have hseq : SequentialSpace K := hMM K inferInstance inferInstance hct
  have hseqComp : SeqCompactSpace K := seqCompactSpace_of_compactSpace_t2_sequentialSpace
  let sK : ℕ → K := fun n ↦ ⟨s n, subset_closure ⟨n, rfl⟩⟩
  obtain ⟨y, -, φ, hφ, hy⟩ := hseqComp.isSeqCompact_univ (x := sK) (fun _ ↦ mem_univ _)
  exact ⟨y.val, mem_univ y.val, φ, hφ, continuous_subtypeVal.continuousAt.tendsto.comp hy⟩

end SequentialCompactness

/-! ## Section 6: ZFC construction of a `T₅*` `γℕ`-space and the NSV `OCA` theorems -/

section NSVReduction

open OrdinalCombinatorics GammaNSpace

/-! ### Accumulation points of a sequence -/

private def accSet {Y : Type u} [TopologicalSpace Y] (d : ℕ → Y) (S : Set ℕ) : Set Y :=
  {y : Y | ∀ O : Set Y, IsOpen O → y ∈ O → {n ∈ S | d n ∈ O}.Infinite}

private lemma accSet_nonempty_of_infinite {Y : Type u} [TopologicalSpace Y] [CompactSpace Y]
    (d : ℕ → Y) {S : Set ℕ} (hS : S.Infinite) : (accSet d S).Nonempty := by
  classical
  by_contra hne
  rw [Set.not_nonempty_iff_eq_empty] at hne
  have hex : ∀ y : Y, ∃ O : Set Y, IsOpen O ∧ y ∈ O ∧ {n ∈ S | d n ∈ O}.Finite := by
    intro y
    have hy : y ∉ accSet d S := hne.symm ▸ notMem_empty y
    simp only [accSet, Set.mem_ofPred_eq, not_forall] at hy
    obtain ⟨O, hOo, hyO, hfin⟩ := hy
    exact ⟨O, hOo, hyO, Set.not_infinite.1 hfin⟩
  choose O hOo hyO hOfin using hex
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover O hOo fun y _ ↦ mem_iUnion.2 ⟨y, hyO y⟩
  have hSsub : S ⊆ ⋃ y ∈ t, {n ∈ S | d n ∈ O y} := fun n hn ↦ by
    obtain ⟨y, hyt, hdn⟩ := mem_iUnion₂.1 (ht (mem_univ (d n)))
    exact mem_iUnion₂.2 ⟨y, hyt, hn, hdn⟩
  exact hS ((t.finite_toSet.biUnion fun y _ ↦ hOfin y).subset hSsub)

private lemma accSet_mono {Y : Type u} [TopologicalSpace Y] (d : ℕ → Y)
    {S₁ S₂ : Set ℕ} (h : S₁ ⊆ S₂) : accSet d S₁ ⊆ accSet d S₂ := fun _ hy O hOo hyO ↦
  Set.Infinite.mono (s := {n ∈ S₁ | d n ∈ O}) (t := {n ∈ S₂ | d n ∈ O})
    (fun _ hn ↦ ⟨h hn.1, hn.2⟩) (hy O hOo hyO)

private lemma accSet_union {Y : Type u} [TopologicalSpace Y] (d : ℕ → Y)
    (S₁ S₂ : Set ℕ) : accSet d (S₁ ∪ S₂) = accSet d S₁ ∪ accSet d S₂ := by
  ext y
  constructor
  · intro hy
    by_contra hnot
    rw [mem_union, not_or] at hnot
    obtain ⟨h1, h2⟩ := hnot
    simp only [accSet, Set.mem_ofPred_eq, not_forall, Set.not_infinite] at h1 h2
    obtain ⟨O₁, hO₁o, hyO₁, hfin₁⟩ := h1
    obtain ⟨O₂, hO₂o, hyO₂, hfin₂⟩ := h2
    have hfin : {n ∈ S₁ ∪ S₂ | d n ∈ O₁ ∩ O₂}.Finite :=
      (hfin₁.union hfin₂).subset fun n ⟨hn, hdn₁, hdn₂⟩ ↦ by
        rcases hn with hn₁ | hn₂
        · exact Or.inl ⟨hn₁, hdn₁⟩
        · exact Or.inr ⟨hn₂, hdn₂⟩
    exact hy (O₁ ∩ O₂) (hO₁o.inter hO₂o) ⟨hyO₁, hyO₂⟩ hfin
  · rintro (h1 | h2)
    · exact accSet_mono d subset_union_left h1
    · exact accSet_mono d subset_union_right h2

private lemma accSet_biUnion_finset {Y : Type u} [TopologicalSpace Y] (d : ℕ → Y)
    {ι : Type*} (t : Finset ι) (S : ι → Set ℕ) :
    accSet d (⋃ i ∈ t, S i) = ⋃ i ∈ t, accSet d (S i) := by
  classical
  induction t using Finset.induction_on with
  | empty =>
    ext y
    simp only [Finset.notMem_empty, iUnion_false, iUnion_empty, mem_empty_iff_false, iff_false]
    intro hy
    have hinf := hy Set.univ isOpen_univ (mem_univ y)
    exact hinf (by simp)
  | insert a s ha ih =>
    have h1 : (⋃ i ∈ insert a s, S i) = S a ∪ ⋃ i ∈ s, S i := by
      ext n; simp
    have h2 : (⋃ i ∈ insert a s, accSet d (S i)) =
        accSet d (S a) ∪ ⋃ i ∈ s, accSet d (S i) := by
      ext y; simp
    rw [h1, h2, accSet_union, ih]

private lemma accSet_finite {Y : Type u} [TopologicalSpace Y] (d : ℕ → Y)
    {S : Set ℕ} (hS : S.Finite) : accSet d S = ∅ := by
  ext y
  simp only [mem_empty_iff_false, iff_false]
  intro hy
  exact hy Set.univ isOpen_univ (mem_univ y) (hS.subset fun _ h ↦ h.1)

private lemma accSet_sdiff_finite {Y : Type u} [TopologicalSpace Y] (d : ℕ → Y)
    (S F : Set ℕ) (hF : F.Finite) : accSet d (S \ F) = accSet d S := by
  apply Subset.antisymm (accSet_mono d sdiff_subset)
  have hsub : S ⊆ (S \ F) ∪ F := fun n hn ↦ by
    by_cases h : n ∈ F
    · exact Or.inr h
    · exact Or.inl ⟨hn, h⟩
  calc accSet d S ⊆ accSet d ((S \ F) ∪ F) := accSet_mono d hsub
    _ = accSet d (S \ F) ∪ accSet d F := accSet_union d _ _
    _ = accSet d (S \ F) := by rw [accSet_finite d hF, union_empty]

private lemma accSet_subset_closure {Y : Type u} [TopologicalSpace Y] (d : ℕ → Y)
    (S : Set ℕ) : accSet d S ⊆ closure (d '' S) := fun y hy ↦ by
  rw [mem_closure_iff]
  intro O hOo hyO
  obtain ⟨n, hnS, hdnO⟩ := (hy O hOo hyO).nonempty
  exact ⟨d n, hdnO, n, hnS, rfl⟩

private lemma closure_image_subset_union_accSet {Y : Type u} [TopologicalSpace Y] [T2Space Y]
    (d : ℕ → Y) (S : Set ℕ) : closure (d '' S) ⊆ d '' S ∪ accSet d S := by
  intro y hy
  by_cases hyimg : y ∈ d '' S
  · exact Or.inl hyimg
  · refine Or.inr fun O hOo hyO hfin ↦ ?_
    let F : Set Y := d '' {n ∈ S | d n ∈ O}
    have hFc : IsClosed F := (hfin.image d).isClosed
    have hyF : y ∉ F := fun ⟨n, ⟨hnS, _⟩, hEq⟩ ↦ hyimg ⟨n, hnS, hEq⟩
    obtain ⟨_, ⟨hzO, hzF⟩, n, hnS, rfl⟩ :=
      mem_closure_iff.1 hy (O \ F) (hOo.sdiff hFc) ⟨hyO, hyF⟩
    exact hzF ⟨n, ⟨hnS, hzO⟩, rfl⟩

private lemma finite_sdiff_of_accSet_subset_open {Y : Type u} [TopologicalSpace Y] [CompactSpace Y]
    (d : ℕ → Y) {S : Set ℕ} {O : Set Y} (hOo : IsOpen O) (hacc : accSet d S ⊆ O) :
    {n ∈ S | d n ∉ O}.Finite := by
  by_contra hinf
  have hinf' : {n ∈ S | d n ∉ O}.Infinite := hinf
  obtain ⟨y, hy⟩ := accSet_nonempty_of_infinite d hinf'
  have hyO : y ∈ O := hacc (accSet_mono d (sep_subset S _) hy)
  obtain ⟨n, ⟨_, hnotO⟩, hdnO⟩ := (hy O hOo hyO).nonempty
  exact hnotO hdnO

private lemma normal_separation_closure {Y : Type u} [TopologicalSpace Y] [NormalSpace Y]
    {A B : Set Y} (hAc : IsClosed A) (hBc : IsClosed B) (hAB : Disjoint A B) :
    ∃ O G : Set Y, IsOpen O ∧ IsOpen G ∧ A ⊆ O ∧ B ⊆ G ∧ Disjoint (closure O) (closure G) := by
  obtain ⟨O, G', hOo, hG'o, hAO, hBG', hOG'⟩ := normal_separation hAc hBc hAB
  have hclO_disj : Disjoint (closure O) B :=
    disjoint_compl_left.mono (closure_minimal hOG'.subset_compl_right hG'o.isClosed_compl) hBG'
  obtain ⟨O', G, hO'o, hGo, hclOO', hBG, hO'G⟩ :=
    normal_separation isClosed_closure hBc hclO_disj
  have hdisj : Disjoint (closure O) (closure G) :=
    (disjoint_compl_right.mono_right (closure_minimal hO'G.subset_compl_left hO'o.isClosed_compl)
      ).mono_left hclOO'
  exact ⟨O, G, hOo, hGo, hAO, hBG, hdisj⟩

/-! ### Step A: Club of nonzero limit ordinals in `OmegaOne` -/

private lemma omega0_mul_one_add_lt_omega_one (α : OmegaOne) :
    Ordinal.omega0 * (1 + α.toOrd) < ω₁ := by
  have h1lt : (1 : Ordinal.{0}) < ω₁ := by
    rw [← Cardinal.ord_aleph 1, Cardinal.lt_ord, Ordinal.card_one]
    exact one_lt_aleph0.trans Cardinal.aleph0_lt_aleph_one
  have h1 : (1 : Ordinal.{0}) + α.toOrd < ω₁ :=
    Ordinal.isPrincipal_add_omega 1 h1lt (OmegaOne.toOrd_lt_omega_one α)
  have hcard1 : ((1 : Ordinal.{0}) + α.toOrd).card < ℵ₁ := by
    rw [← Cardinal.lt_ord, Cardinal.ord_aleph]
    exact h1
  rw [← Cardinal.ord_aleph 1, Cardinal.lt_ord, Ordinal.card_mul, Ordinal.card_omega0]
  exact Cardinal.mul_lt_of_lt (Cardinal.aleph0_le_aleph 1) Cardinal.aleph0_lt_aleph_one hcard1

private def limitClub (α : OmegaOne) : OmegaOne :=
  OmegaOne.mk ⟨Ordinal.omega0 * (1 + α.toOrd), omega0_mul_one_add_lt_omega_one α⟩

private lemma limitClub_toOrd (α : OmegaOne) :
    (limitClub α).toOrd = Ordinal.omega0 * (1 + α.toOrd) := by
  simp [limitClub]

private lemma limitClub_strictMono : StrictMono limitClub := by
  intro α β hαβ
  rw [← OmegaOne.toOrd_lt_toOrd, limitClub_toOrd, limitClub_toOrd]
  exact (Ordinal.isNormal_mul_right Ordinal.omega0_pos).strictMono
    ((add_lt_add_iff_left 1).mpr (OmegaOne.toOrd_lt_toOrd.2 hαβ))

private lemma le_limitClub (α : OmegaOne) : α ≤ limitClub α := by
  rw [← OmegaOne.toOrd_le_toOrd, limitClub_toOrd]
  have h1 : α.toOrd ≤ 1 + α.toOrd := by simp
  have h2 : 1 + α.toOrd ≤ Ordinal.omega0 * (1 + α.toOrd) :=
    Ordinal.le_mul_right (1 + α.toOrd) Ordinal.omega0_pos
  exact h1.trans h2

private lemma toOrd_succ_iter (α : OmegaOne) (n : ℕ) :
    ((Order.succ^[n] α)).toOrd = α.toOrd + n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply', OmegaOne.toOrd_succ, ih, Nat.cast_succ, add_assoc]

private lemma limitClub_bot_toOrd : (limitClub ⊥).toOrd = Ordinal.omega0 := by
  rw [limitClub_toOrd]
  have hbot : (⊥ : OmegaOne).toOrd = 0 := by simp [OmegaOne.toOrd, Bot.bot]
  rw [hbot, add_zero, mul_one]

private lemma limitClub_succ_toOrd (β : OmegaOne) :
    (limitClub (Order.succ β)).toOrd = (limitClub β).toOrd + Ordinal.omega0 := by
  rw [limitClub_toOrd, limitClub_toOrd, OmegaOne.toOrd_succ, ← add_assoc, mul_add, mul_one]

private def limitClubOnePoint : OnePoint OmegaOne → OnePoint OmegaOne
  | ∞ => ∞
  | (α : OmegaOne) => (limitClub α : OnePoint OmegaOne)

private lemma limitClubOnePoint_injective : Injective limitClubOnePoint := by
  rintro (a | a) (b | b) h
  · rfl
  · exact (OnePoint.coe_ne_infty (limitClub b) h.symm).elim
  · exact (OnePoint.coe_ne_infty (limitClub a) h).elim
  · exact congrArg ((↑) : OmegaOne → OnePoint OmegaOne)
      (limitClub_strictMono.injective (OnePoint.coe_injective h))

private lemma limitClub_continuous : Continuous limitClub := by
  rw [continuous_iff_continuousAt]
  intro α
  by_cases hbot : α = ⊥
  · subst hbot
    rw [ContinuousAt, tendsto_def]
    have hsing : ({⊥} : Set OmegaOne) ∈ 𝓝 (⊥ : OmegaOne) := by
      have hEq : ({⊥} : Set OmegaOne) = Iic ⊥ := by ext x; simp
      rw [hEq]
      exact (OmegaOne.isOpen_Iic ⊥).mem_nhds (mem_Iic.2 le_rfl)
    intro U hU
    filter_upwards [hsing] with x hx
    rw [mem_preimage, mem_singleton_iff.1 hx]
    exact mem_of_mem_nhds hU
  · by_cases hsucc : ∃ β : OmegaOne, α = Order.succ β
    · obtain ⟨β, rfl⟩ := hsucc
      have hsing : ({Order.succ β} : Set OmegaOne) ∈ 𝓝 (Order.succ β) := by
        have hEq : ({Order.succ β} : Set OmegaOne) = Ioc β (Order.succ β) := by
          ext x
          simp only [mem_singleton_iff, mem_Ioc]
          exact ⟨fun h ↦ by subst h; exact ⟨Order.lt_succ β, le_rfl⟩,
            fun ⟨h1, h2⟩ ↦ le_antisymm h2 (Order.succ_le_of_lt h1)⟩
        rw [hEq]
        exact ((isOpen_Ioi (a := β)).inter (OmegaOne.isOpen_Iic (Order.succ β))).mem_nhds
          ⟨Order.lt_succ β, mem_Iic.2 le_rfl⟩
      rw [ContinuousAt, tendsto_def]
      intro U hU
      filter_upwards [hsing] with x hx
      rw [mem_preimage, mem_singleton_iff.1 hx]
      exact mem_of_mem_nhds hU
    · -- `α` is a nonzero limit ordinal.
      push Not at hsucc
      rw [ContinuousAt, tendsto_def]
      intro U hU
      have hlim_pos : ⊥ < limitClub α := by
        have hpos : (⊥ : OmegaOne) < α := bot_lt_iff_ne_bot.2 hbot
        exact bot_le.trans_lt (limitClub_strictMono hpos)
      obtain ⟨δ, hδlt, hδsub⟩ := exists_Ioc_subset_of_mem_nhds hU ⟨⊥, hlim_pos⟩
      have hδord : δ.toOrd < Ordinal.omega0 * (1 + α.toOrd) := by
        rw [← limitClub_toOrd]
        exact OmegaOne.toOrd_lt_toOrd.2 hδlt
      let q : Ordinal.{0} := δ.toOrd / Ordinal.omega0
      let r : Ordinal.{0} := δ.toOrd % Ordinal.omega0
      have hdiv : Ordinal.omega0 * q + r = δ.toOrd := Ordinal.div_add_mod δ.toOrd Ordinal.omega0
      have hr : r < Ordinal.omega0 := Ordinal.mod_lt δ.toOrd Ordinal.omega0_ne_zero
      have hq_lt : q < 1 + α.toOrd := by
        by_contra hge
        have h1 : Ordinal.omega0 * (1 + α.toOrd) ≤ Ordinal.omega0 * q :=
          (Ordinal.isNormal_mul_right Ordinal.omega0_pos).monotone (le_of_not_gt hge)
        have h2 : Ordinal.omega0 * q ≤ δ.toOrd := hdiv ▸ le_self_add
        exact hδord.not_ge (h1.trans h2)
      have hexβ : ∃ β < α, δ < limitClub β := by
        by_cases hq0 : q < 1
        · refine ⟨⊥, bot_lt_iff_ne_bot.2 hbot, ?_⟩
          rw [← OmegaOne.toOrd_lt_toOrd, limitClub_bot_toOrd, ← hdiv]
          have hqeq : q = 0 := by
            have hle : q ≤ 0 := Order.le_of_lt_succ (by simpa using hq0)
            exact le_antisymm hle zero_le
          simpa [hqeq] using hr
        · have h1q : (1 : Ordinal.{0}) ≤ q := le_of_not_gt hq0
          let q' : Ordinal.{0} := q - 1
          have h1q' : 1 + q' = q := Ordinal.add_sub_cancel_of_le h1q
          have hq'lt : q' < α.toOrd := (add_lt_add_iff_left 1).mp (h1q'.symm ▸ hq_lt)
          let γ : OmegaOne := OmegaOne.mk ⟨q', hq'lt.trans (OmegaOne.toOrd_lt_omega_one α)⟩
          have hγα : γ < α := OmegaOne.toOrd_lt_toOrd.1 (by simpa [γ] using hq'lt)
          have hsγα : Order.succ γ < α :=
            lt_of_le_of_ne (Order.succ_le_of_lt hγα) fun hEq ↦ hsucc γ hEq.symm
          refine ⟨Order.succ γ, hsγα, ?_⟩
          rw [← OmegaOne.toOrd_lt_toOrd, limitClub_toOrd, OmegaOne.toOrd_succ, ← add_assoc,
            show (1 : Ordinal.{0}) + γ.toOrd = q by simpa [γ] using h1q', mul_add, mul_one, ← hdiv]
          exact (add_lt_add_iff_left _).mpr hr
      obtain ⟨β, hβα, hδβ⟩ := hexβ
      filter_upwards [((isOpen_Ioi (a := β)).inter (OmegaOne.isOpen_Iic α)).mem_nhds
        ⟨hβα, mem_Iic.2 le_rfl⟩] with x ⟨hβx, hxα⟩
      exact hδsub ⟨hδβ.trans (limitClub_strictMono hβx), limitClub_strictMono.monotone hxα⟩

private lemma isClosedEmbedding_limitClubOnePoint : IsClosedEmbedding limitClubOnePoint := by
  have hcont : Continuous limitClubOnePoint := by
    rw [continuous_iff_continuousAt]
    intro y
    cases y with
    | coe α =>
      rw [ContinuousAt, tendsto_def]
      intro U hU
      rw [← OnePoint.isOpenEmbedding_coe.map_nhds_eq α, Filter.mem_map]
      exact (OnePoint.continuous_coe.comp limitClub_continuous).continuousAt hU
    | infty =>
      rw [ContinuousAt, tendsto_def]
      intro U hU
      obtain ⟨O, hOU, hOo, hmem⟩ := mem_nhds_iff.1 hU
      rw [OnePoint.isOpen_iff_of_mem hmem] at hOo
      obtain ⟨_, hKcomp⟩ := hOo
      have hK_cov : (((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' O)ᶜ ⊆ ⋃ α : OmegaOne, Iic α :=
        fun α _ ↦ mem_iUnion.2 ⟨α, mem_Iic.2 le_rfl⟩
      obtain ⟨t, ht⟩ := hKcomp.elim_finite_subcover Iic OmegaOne.isOpen_Iic hK_cov
      let α₁ : OmegaOne := t.sup id
      let V : Set (OnePoint OmegaOne) := (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic α₁)ᶜ
      have hVo : IsOpen V := by
        rw [OnePoint.isOpen_iff_of_mem (by simp [V])]
        have hEq : ((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' V = (Iic α₁)ᶜ := by ext γ; simp [V]
        rw [hEq, compl_compl]
        exact ⟨(OmegaOne.isCompact_Iic α₁).isClosed, OmegaOne.isCompact_Iic α₁⟩
      have hinfV : (∞ : OnePoint OmegaOne) ∈ V := by simp [V]
      filter_upwards [hVo.mem_nhds hinfV] with z hz
      cases z with
      | infty => exact hOU hmem
      | coe γ =>
        have hα₁γ : α₁ < γ := lt_of_not_ge fun hle ↦ hz ⟨γ, hle, rfl⟩
        have hnotK : limitClub γ ∉ (((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' O)ᶜ := by
          intro hK
          obtain ⟨α, hαt, hle⟩ := mem_iUnion₂.1 (ht hK)
          exact (hα₁γ.trans_le (le_limitClub γ)).not_ge (hle.trans (Finset.le_sup (f := id) hαt))
        exact hOU (not_not.1 hnotK)
  exact hcont.isClosedEmbedding limitClubOnePoint_injective

private lemma exists_seq_tendsto_limitClub_bot :
    ∃ ξ : ℕ → OmegaOne, StrictMono ξ ∧ Tendsto ξ atTop (𝓝 (limitClub ⊥)) := by
  let ξ : ℕ → OmegaOne := fun n ↦ Order.succ^[n] ⊥
  have hbot : (⊥ : OmegaOne).toOrd = 0 := by simp [OmegaOne.toOrd, Bot.bot]
  have hord : ∀ n : ℕ, (ξ n).toOrd = n := fun n ↦ by
    rw [toOrd_succ_iter, hbot, zero_add]
  have hmono : StrictMono ξ := fun m n hmn ↦ by
    rw [← OmegaOne.toOrd_lt_toOrd, hord, hord]
    exact Nat.cast_lt.2 hmn
  refine ⟨ξ, hmono, ?_⟩
  rw [tendsto_iff_forall_eventually_mem]
  intro U hU
  have hpos : (⊥ : OmegaOne) < limitClub ⊥ := by
    rw [← OmegaOne.toOrd_lt_toOrd, hbot, limitClub_bot_toOrd]
    exact Ordinal.omega0_pos
  obtain ⟨δ, hδlt, hδsub⟩ := exists_Ioc_subset_of_mem_nhds hU ⟨⊥, hpos⟩
  have hδord : δ.toOrd < Ordinal.omega0 := by
    rw [← limitClub_bot_toOrd]
    exact OmegaOne.toOrd_lt_toOrd.2 hδlt
  obtain ⟨N, hN⟩ := Ordinal.lt_omega0.1 hδord
  filter_upwards [eventually_ge_atTop (N + 1)] with n hn
  refine hδsub ⟨?_, ?_⟩
  · rw [← OmegaOne.toOrd_lt_toOrd, hord, hN]
    exact Nat.cast_lt.2 (Nat.lt_of_succ_le hn)
  · rw [← OmegaOne.toOrd_le_toOrd, hord, limitClub_bot_toOrd]
    exact (Ordinal.lt_omega0.2 ⟨n, rfl⟩).le

private lemma exists_seq_tendsto_limitClub_succ (β : OmegaOne) :
    ∃ ξ : ℕ → OmegaOne, StrictMono ξ ∧ Tendsto ξ atTop (𝓝 (limitClub (Order.succ β))) := by
  let ξ : ℕ → OmegaOne := fun n ↦ Order.succ^[n + 1] (limitClub β)
  have hord : ∀ n : ℕ, (ξ n).toOrd = (limitClub β).toOrd + (n + 1 : ℕ) := fun n ↦ by
    rw [toOrd_succ_iter]
  have hmono : StrictMono ξ := fun m n hmn ↦ by
    rw [← OmegaOne.toOrd_lt_toOrd, hord, hord]
    exact (add_lt_add_iff_left _).mpr (Nat.cast_lt.2 (Nat.succ_lt_succ hmn))
  refine ⟨ξ, hmono, ?_⟩
  rw [tendsto_iff_forall_eventually_mem]
  intro U hU
  have hpos : (⊥ : OmegaOne) < limitClub (Order.succ β) :=
    bot_le.trans_lt (limitClub_strictMono (Order.lt_succ β))
  obtain ⟨δ, hδlt, hδsub⟩ := exists_Ioc_subset_of_mem_nhds hU ⟨⊥, hpos⟩
  have hδord : δ.toOrd < (limitClub β).toOrd + Ordinal.omega0 := by
    rw [← limitClub_succ_toOrd]
    exact OmegaOne.toOrd_lt_toOrd.2 hδlt
  have hsub_lt : δ.toOrd - (limitClub β).toOrd < Ordinal.omega0 := by
    by_contra hge
    have h1 : (limitClub β).toOrd + Ordinal.omega0 ≤
        (limitClub β).toOrd + (δ.toOrd - (limitClub β).toOrd) :=
      add_le_add (le_refl _) (le_of_not_gt hge)
    have h2 : (limitClub β).toOrd + (δ.toOrd - (limitClub β).toOrd) ≤
        max (limitClub β).toOrd δ.toOrd := by
      rcases le_total (limitClub β).toOrd δ.toOrd with hle | hle
      · rw [Ordinal.add_sub_cancel_of_le hle, max_eq_right hle]
      · rw [Ordinal.sub_eq_zero_iff_le.2 hle, add_zero, max_eq_left hle]
    have h3 : max (limitClub β).toOrd δ.toOrd < (limitClub β).toOrd + Ordinal.omega0 :=
      max_lt (by simp [Ordinal.omega0_pos]) hδord
    exact h3.not_ge (h1.trans h2)
  obtain ⟨N, hN⟩ := Ordinal.lt_omega0.1 hsub_lt
  filter_upwards [eventually_ge_atTop N] with n hn
  refine hδsub ⟨?_, ?_⟩
  · rw [← OmegaOne.toOrd_lt_toOrd, hord]
    have hle : δ.toOrd ≤ (limitClub β).toOrd + (N : Ordinal.{0}) := by
      rcases le_total (limitClub β).toOrd δ.toOrd with h1 | h1
      · rw [← hN, Ordinal.add_sub_cancel_of_le h1]
      · exact h1.trans le_self_add
    exact hle.trans_lt ((add_lt_add_iff_left _).mpr (Nat.cast_lt.2 (Nat.lt_succ_of_le hn)))
  · rw [← OmegaOne.toOrd_le_toOrd, hord, limitClub_succ_toOrd]
    exact add_le_add (le_refl _) (Ordinal.lt_omega0.2 ⟨n + 1, rfl⟩).le

/-! ### Step B: Convergent sequence in `D` at any limit ordinal -/

private lemma exists_convergent_seq_at_limit {Y : Type u} [TopologicalSpace Y]
    [CompactSpace Y] [T2Space Y] [CompletelyNormalSpace Y]
    {e : OnePoint OmegaOne → Y} (he : IsClosedEmbedding e)
    {d : ℕ → Y} (hd_dense : Dense (range d))
    {lam : OmegaOne} {ξ : ℕ → OmegaOne} (hξ_mono : StrictMono ξ)
    (hξ_lim : Tendsto ξ atTop (𝓝 lam))
    {K : Set Y} (hKc : IsClosed K) (hK_not : e (lam : OnePoint OmegaOne) ∉ K) :
    ∃ B : Set ℕ, B.Infinite ∧ Disjoint (closure (d '' B)) K ∧
      accSet d B ⊆ {e (lam : OnePoint OmegaOne)} := by
  classical
  have hξ_lt : ∀ n : ℕ, ξ n < lam := by
    intro n
    by_contra hge
    have hlt : lam < ξ (n + 1) := (le_of_not_gt hge).trans_lt (hξ_mono (Nat.lt_succ_self n))
    obtain ⟨N, hN⟩ := eventually_atTop.1
      (hξ_lim.eventually ((OmegaOne.isOpen_Iic lam).mem_nhds (mem_Iic.2 le_rfl)))
    exact (hlt.trans_le (hξ_mono.monotone (le_max_left (n + 1) N))).not_ge
      (hN (max (n + 1) N) (le_max_right _ _))
  obtain ⟨M, M', hMo, hM'o, hlamM, hKM', hMM'⟩ :=
    normal_separation isClosed_singleton hKc (disjoint_singleton_left.2 hK_not)
  have hM_disj_K : Disjoint (closure M) K :=
    disjoint_compl_left.mono (closure_minimal hMM'.subset_compl_right hM'o.isClosed_compl) hKM'
  have hx_lim0 : Tendsto (fun n ↦ e (ξ n : OnePoint OmegaOne)) atTop
      (𝓝 (e (lam : OnePoint OmegaOne))) :=
    (he.continuous.comp OnePoint.continuous_coe).continuousAt.tendsto.comp hξ_lim
  obtain ⟨N₀, hN₀⟩ := eventually_atTop.1
    (hx_lim0.eventually (hMo.mem_nhds (hlamM rfl)))
  let ξ' : ℕ → OmegaOne := fun n ↦ ξ (n + N₀)
  let x : ℕ → Y := fun n ↦ e (ξ' n : OnePoint OmegaOne)
  have hξ'_mono : StrictMono ξ' := fun m n hmn ↦ hξ_mono (Nat.add_lt_add_right hmn N₀)
  have hξ'_lt : ∀ n : ℕ, ξ' n < lam := fun n ↦ hξ_lt (n + N₀)
  have hx_M : ∀ n : ℕ, x n ∈ M := fun n ↦ hN₀ (n + N₀) (Nat.le_add_left N₀ n)
  have hx_lim : Tendsto x atTop (𝓝 (e (lam : OnePoint OmegaOne))) :=
    hx_lim0.comp (tendsto_add_atTop_nat N₀)
  have hsep : ∀ n : ℕ, ∃ O G : Set Y, IsOpen O ∧ IsOpen G ∧
      e '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic (ξ' n)) ⊆ O ∧
      e '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic (ξ' n))ᶜ ⊆ G ∧
      Disjoint (closure O) (closure G) := by
    intro n
    have hC₁c : IsClosed (e '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic (ξ' n))) :=
      (((OmegaOne.isCompact_Iic (ξ' n)).image OnePoint.continuous_coe).image he.continuous).isClosed
    have hC₂c : IsClosed (e '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic (ξ' n))ᶜ) :=
      he.isClosedMap _
        (OnePoint.isOpenEmbedding_coe.isOpenMap _ (OmegaOne.isOpen_Iic (ξ' n))).isClosed_compl
    have hdisj : Disjoint (e '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic (ξ' n)))
        (e '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic (ξ' n))ᶜ) := by
      rw [disjoint_left]
      rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hEq⟩
      exact hb (he.injective hEq ▸ ha)
    exact normal_separation_closure hC₁c hC₂c hdisj
  choose O G hOo hGo hC₁O hC₂G hOG_disj using hsep
  let W : ℕ → Set Y := fun n ↦ M ∩ O n ∩ ⋂ m ∈ Finset.range n, G m
  have hWo : ∀ n : ℕ, IsOpen (W n) := fun n ↦
    (hMo.inter (hOo n)).inter (isOpen_biInter_finset fun m _ ↦ hGo m)
  have hxW : ∀ n : ℕ, x n ∈ W n := fun n ↦ by
    refine ⟨⟨hx_M n, hC₁O n ⟨(ξ' n : OnePoint OmegaOne), ⟨ξ' n, mem_Iic.2 le_rfl, rfl⟩, rfl⟩⟩, ?_⟩
    simp only [mem_iInter, Finset.mem_range]
    intro m hmn
    refine hC₂G m ⟨(ξ' n : OnePoint OmegaOne), ?_, rfl⟩
    rintro ⟨γ, hγ, hEq⟩
    exact (hξ'_mono hmn).not_ge (OnePoint.coe_injective hEq ▸ hγ)
  have hW_disj : Pairwise fun m n ↦ Disjoint (W m) (W n) := by
    intro m n hmn
    rcases lt_or_gt_of_ne hmn with hlt | hgt
    · rw [disjoint_left]
      intro y hym hyn
      have hyO : y ∈ O m := hym.1.2
      have hyG : y ∈ G m := mem_iInter₂.1 hyn.2 m (Finset.mem_range.2 hlt)
      exact disjoint_left.1 (hOG_disj m) (subset_closure hyO) (subset_closure hyG)
    · rw [disjoint_left]
      intro y hym hyn
      have hyO : y ∈ O n := hyn.1.2
      have hyG : y ∈ G n := mem_iInter₂.1 hym.2 n (Finset.mem_range.2 hgt)
      exact disjoint_left.1 (hOG_disj n) (subset_closure hyO) (subset_closure hyG)
  have hW_tail_G : ∀ n k : ℕ, n + 1 ≤ k → W k ⊆ G n := fun n k hnk y hyk ↦
    mem_iInter₂.1 hyk.2 n (Finset.mem_range.2 (Nat.lt_of_succ_le hnk))
  let P : Set Y := range x
  let T : Set Y := ⋂ k : ℕ, closure (⋃ m ≥ k, W m)
  let Q : Set Y := T \ {e (lam : OnePoint OmegaOne)}
  have hclP : closure P ⊆ P ∪ {e (lam : OnePoint OmegaOne)} := by
    intro y hy
    by_contra hnot
    simp only [mem_union, mem_singleton_iff, not_or] at hnot
    obtain ⟨U₁, U₂, hU₁o, hU₂o, hyU₁, hlamU₂, hU₁U₂⟩ := t2_separation hnot.2
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hx_lim.eventually (hU₂o.mem_nhds hlamU₂))
    let Fset : Set Y := x '' (Finset.range N : Set ℕ)
    have hFc : IsClosed Fset := ((Finset.range N).finite_toSet.image x).isClosed
    have hyF : y ∉ Fset := fun ⟨n, _, hEq⟩ ↦ hnot.1 ⟨n, hEq⟩
    obtain ⟨_, ⟨hzU₁, hzF⟩, n, rfl⟩ :=
      mem_closure_iff.1 hy (U₁ \ Fset) (hU₁o.sdiff hFc) ⟨hyU₁, hyF⟩
    by_cases hn : n < N
    · exact hzF ⟨n, Finset.mem_coe.2 (Finset.mem_range.2 hn), rfl⟩
    · exact disjoint_left.1 hU₁U₂ hzU₁ (hN n (le_of_not_gt hn))
  have hT_sub_clG : ∀ n : ℕ, T ⊆ closure (G n) := fun n ↦
    (iInter_subset _ (n + 1)).trans (closure_mono (iUnion₂_subset fun k hk ↦ hW_tail_G n k hk))
  have hx_not_clQ : ∀ n : ℕ, x n ∉ closure Q := fun n hcl ↦ by
    have hclQ : closure Q ⊆ closure (G n) :=
      closure_minimal (sdiff_subset.trans (hT_sub_clG n)) isClosed_closure
    exact disjoint_left.1 (hOG_disj n) (subset_closure (hxW n).1.2) (hclQ hcl)
  have hPQ : Disjoint (closure P) Q := by
    rw [disjoint_left]
    intro y hyP hyQ
    rcases hclP hyP with ⟨n, rfl⟩ | rfl
    · exact hx_not_clQ n (subset_closure hyQ)
    · exact hyQ.2 rfl
  have hQP : Disjoint P (closure Q) := by
    rw [disjoint_left]
    rintro _ ⟨n, rfl⟩ hyQ
    exact hx_not_clQ n hyQ
  obtain ⟨U, V, hUo, hVo, hPU, hQV, hUV⟩ :=
    separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal hPQ hQP)
  have hpick : ∀ n : ℕ, ∃ j : ℕ, d j ∈ W n ∩ U := fun n ↦ by
    obtain ⟨_, hmem, j, rfl⟩ := dense_iff_inter_open.1 hd_dense (W n ∩ U) ((hWo n).inter hUo)
      ⟨x n, hxW n, hPU ⟨n, rfl⟩⟩
    exact ⟨j, hmem⟩
  choose j hj using hpick
  have hj_inj : Injective j := fun m n hEq ↦ by
    by_contra hne
    exact disjoint_left.1 (hW_disj hne) (hj m).1 (hEq ▸ (hj n).1)
  refine ⟨range j, infinite_range_of_injective hj_inj, ?_, ?_⟩
  · have hsub : d '' range j ⊆ M := by
      rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
      exact (hj n).1.1.1
    exact hM_disj_K.mono_left (closure_mono hsub)
  · intro y hy
    have hyT : y ∈ T := by
      refine mem_iInter.2 fun k ↦ ?_
      have hsplit : range j = (j '' (Finset.range k : Set ℕ)) ∪ (j '' {m : ℕ | k ≤ m}) := by
        ext a
        simp only [mem_range, mem_union, mem_image, Finset.mem_coe, Finset.mem_range,
          Set.mem_ofPred_eq]
        constructor
        · rintro ⟨m, rfl⟩
          by_cases hm : m < k
          · exact Or.inl ⟨m, hm, rfl⟩
          · exact Or.inr ⟨m, le_of_not_gt hm, rfl⟩
        · rintro (⟨m, _, rfl⟩ | ⟨m, _, rfl⟩) <;> exact ⟨m, rfl⟩
      have hy' : y ∈ accSet d (j '' {m : ℕ | k ≤ m}) := by
        rw [hsplit, accSet_union, accSet_finite d ((Finset.range k).finite_toSet.image j),
          empty_union] at hy
        exact hy
      have hsub : d '' (j '' {m : ℕ | k ≤ m}) ⊆ ⋃ m ≥ k, W m := by
        rintro _ ⟨_, ⟨m, hmk, rfl⟩, rfl⟩
        exact mem_iUnion₂.2 ⟨m, hmk, (hj m).1⟩
      exact closure_mono hsub (accSet_subset_closure d _ hy')
    have hyUcl : y ∈ closure U := by
      have hsub : d '' range j ⊆ U := by
        rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
        exact (hj n).2
      exact closure_mono hsub (accSet_subset_closure d _ hy)
    have hynotV : y ∉ V := fun hyV ↦ by
      obtain ⟨z, hzV, hzU⟩ := mem_closure_iff.1 hyUcl V hVo hyV
      exact disjoint_left.1 hUV hzU hzV
    by_contra hne
    exact hynotV (hQV ⟨hyT, hne⟩)

/-! ### Step C: Transfinite recursion building the tower `A : OmegaOne → Set ℕ` -/

private def StepProp {Y : Type u} [TopologicalSpace Y] (d : ℕ → Y)
    (e' : OnePoint OmegaOne → Y) (α : OmegaOne) (f : ∀ β < α, Set ℕ) (S : Set ℕ) : Prop :=
  S.Infinite ∧
  (∀ β (h : β < α), (f β h \ S).Finite ∧ (S \ f β h).Infinite) ∧
  accSet d S ⊆ e' '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic α) ∧
  (∀ β (h : β < α), Disjoint (closure (d '' (S \ f β h)))
    (e' '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic β)))

private lemma tower_step_bot {Y : Type u} [TopologicalSpace Y]
    [CompactSpace Y] [T2Space Y] [CompletelyNormalSpace Y]
    {e : OnePoint OmegaOne → Y} (he : IsClosedEmbedding e)
    {d : ℕ → Y} (hd_dense : Dense (range d))
    (f : ∀ β < (⊥ : OmegaOne), Set ℕ) :
    ∃ S : Set ℕ, StepProp d (e ∘ limitClubOnePoint) ⊥ f S := by
  obtain ⟨ξ, hξ_mono, hξ_lim⟩ := exists_seq_tendsto_limitClub_bot
  obtain ⟨B, hBinf, -, hBacc⟩ :=
    exists_convergent_seq_at_limit he hd_dense hξ_mono hξ_lim isClosed_empty (notMem_empty _)
  refine ⟨B, hBinf, fun β h ↦ (not_lt_bot h).elim, ?_, fun β h ↦ (not_lt_bot h).elim⟩
  intro y hy
  have hyEq : y = e (limitClub ⊥ : OnePoint OmegaOne) := hBacc hy
  exact ⟨((⊥ : OmegaOne) : OnePoint OmegaOne), ⟨⊥, mem_Iic.2 le_rfl, rfl⟩, hyEq.symm⟩

private lemma tower_step_succ {Y : Type u} [TopologicalSpace Y]
    [CompactSpace Y] [T2Space Y] [CompletelyNormalSpace Y]
    {e : OnePoint OmegaOne → Y} (he : IsClosedEmbedding e)
    {d : ℕ → Y} (hd_dense : Dense (range d))
    (hd_disj : Disjoint (range d) (range e))
    (β : OmegaOne) (f : ∀ γ < Order.succ β, Set ℕ)
    (hf : StepProp d (e ∘ limitClubOnePoint) β
      (fun γ h ↦ f γ (h.trans (Order.lt_succ β))) (f β (Order.lt_succ β))) :
    ∃ S : Set ℕ, StepProp d (e ∘ limitClubOnePoint) (Order.succ β) f S := by
  let e' : OnePoint OmegaOne → Y := e ∘ limitClubOnePoint
  let Aβ : Set ℕ := f β (Order.lt_succ β)
  let K : Set Y :=
    closure (d '' Aβ) ∪ e '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic (limitClub β))
  have hKc : IsClosed K := isClosed_closure.union
    ((((OmegaOne.isCompact_Iic (limitClub β)).image OnePoint.continuous_coe).image
      he.continuous).isClosed)
  have hK_not : e (limitClub (Order.succ β) : OnePoint OmegaOne) ∉ K := by
    rintro (hcl | ⟨_, ⟨γ, hγle, rfl⟩, hEq⟩)
    · rcases closure_image_subset_union_accSet d Aβ hcl with ⟨n, -, hdn⟩ | hacc
      · exact disjoint_left.1 hd_disj ⟨n, hdn⟩ ⟨(limitClub (Order.succ β) : OnePoint OmegaOne), rfl⟩
      · obtain ⟨_, ⟨γ, hγle, rfl⟩, hEq⟩ := hf.2.2.1 hacc
        have h1 : limitClub γ = limitClub (Order.succ β) :=
          OnePoint.coe_injective (he.injective hEq)
        exact (Order.lt_succ β).not_ge (limitClub_strictMono.injective h1 ▸ hγle)
    · have h1 : γ = limitClub (Order.succ β) := OnePoint.coe_injective (he.injective hEq)
      exact (limitClub_strictMono (Order.lt_succ β)).not_ge (h1 ▸ hγle)
  obtain ⟨ξ, hξ_mono, hξ_lim⟩ := exists_seq_tendsto_limitClub_succ β
  obtain ⟨B, hBinf, hBdisjK, hBacc⟩ :=
    exists_convergent_seq_at_limit he hd_dense hξ_mono hξ_lim hKc hK_not
  have hBAβ : Disjoint B Aβ := by
    rw [disjoint_left]
    intro n hnB hnAβ
    exact disjoint_left.1 hBdisjK (subset_closure ⟨n, hnB, rfl⟩)
      (Or.inl (subset_closure ⟨n, hnAβ, rfl⟩))
  have hBdisjIic : Disjoint (closure (d '' B))
      (e' '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic β)) := by
    refine hBdisjK.mono_right fun y hy ↦ Or.inr ?_
    obtain ⟨_, ⟨γ, hγle, rfl⟩, rfl⟩ := hy
    exact ⟨(limitClub γ : OnePoint OmegaOne),
      ⟨limitClub γ, limitClub_strictMono.monotone hγle, rfl⟩, rfl⟩
  refine ⟨Aβ ∪ B, hBinf.mono subset_union_right, fun γ hγ ↦ ?_, ?_, fun γ hγ ↦ ?_⟩
  · have hγle : γ ≤ β := Order.le_of_lt_succ hγ
    rcases eq_or_lt_of_le hγle with rfl | hγlt
    · refine ⟨show (Aβ \ (Aβ ∪ B)).Finite by
        rw [sdiff_eq_empty.2 subset_union_left]; exact finite_empty, ?_⟩
      have hEq : (Aβ ∪ B) \ Aβ = B := by
        ext n; simp only [Set.mem_sdiff, mem_union]
        exact ⟨fun ⟨h1, h2⟩ ↦ h1.resolve_left h2, fun hB ↦ ⟨Or.inr hB, disjoint_left.1 hBAβ hB⟩⟩
      exact hEq.symm ▸ hBinf
    · obtain ⟨hfin, _⟩ := hf.2.1 γ hγlt
      refine ⟨hfin.subset fun n ⟨hnγ, hnot⟩ ↦ ⟨hnγ, fun hAβ ↦ hnot (Or.inl hAβ)⟩, ?_⟩
      have hsub : B \ (f γ hγ \ Aβ) ⊆ (Aβ ∪ B) \ f γ hγ := fun n ⟨hnB, hnot⟩ ↦
        ⟨Or.inr hnB, fun hnγ ↦ hnot ⟨hnγ, disjoint_left.1 hBAβ hnB⟩⟩
      exact (hBinf.sdiff hfin).mono hsub
  · rw [accSet_union]
    refine union_subset
      (hf.2.2.1.trans (image_mono (image_mono (Iic_subset_Iic.2 (Order.lt_succ β).le)))) ?_
    intro y hy
    have hyEq : y = e' ((Order.succ β : OmegaOne) : OnePoint OmegaOne) := hBacc hy
    exact ⟨((Order.succ β : OmegaOne) : OnePoint OmegaOne),
      ⟨Order.succ β, mem_Iic.2 le_rfl, rfl⟩, hyEq.symm⟩
  · have hγle : γ ≤ β := Order.le_of_lt_succ hγ
    rcases eq_or_lt_of_le hγle with rfl | hγlt
    · have hsub : (Aβ ∪ B) \ Aβ ⊆ B := fun n ⟨h1, h2⟩ ↦ h1.resolve_left h2
      exact hBdisjIic.mono_left (closure_mono (image_mono hsub))
    · have hsub : (Aβ ∪ B) \ f γ hγ ⊆ (Aβ \ f γ hγ) ∪ B := fun n ⟨h1, h2⟩ ↦ by
        rcases h1 with hA | hB
        · exact Or.inl ⟨hA, h2⟩
        · exact Or.inr hB
      have hcl : closure (d '' ((Aβ ∪ B) \ f γ hγ)) ⊆
          closure (d '' (Aβ \ f γ hγ)) ∪ closure (d '' B) := by
        rw [← closure_union, ← image_union]
        exact closure_mono (image_mono hsub)
      exact ((hf.2.2.2 γ hγlt).union_left
        (hBdisjIic.mono_right (image_mono (image_mono (Iic_subset_Iic.2 hγlt.le))))).mono_left hcl

private lemma exists_cofinal_seq_of_limit {lam : OmegaOne} (hbot : lam ≠ ⊥)
    (hlim : ∀ γ : OmegaOne, Order.succ γ ≠ lam) :
    ∃ β : ℕ → OmegaOne, StrictMono β ∧ (∀ n, β n < lam) ∧ ∀ γ < lam, ∃ n, γ ≤ β n := by
  classical
  have hne : (Iio lam).Nonempty := ⟨⊥, bot_lt_iff_ne_bot.2 hbot⟩
  have : Nonempty (Iio lam) := hne.to_subtype
  have : Countable (Iio lam) := (OmegaOne.countable_Iio lam).to_subtype
  obtain ⟨g, hg_surj⟩ := exists_surjective_nat (Iio lam)
  let β : ℕ → OmegaOne := Nat.rec (g 0).val fun k prev ↦ max (Order.succ prev) (g (k + 1)).val
  have hβ_lt : ∀ n : ℕ, β n < lam := by
    intro n
    induction n with
    | zero => exact (g 0).property
    | succ k ih =>
      exact max_lt (lt_of_le_of_ne (Order.succ_le_of_lt ih) (hlim (β k))) (g (k + 1)).property
  have hβ_mono : StrictMono β := strictMono_nat_of_lt_succ fun k ↦
    (Order.lt_succ (β k)).trans_le (le_max_left _ _)
  refine ⟨β, hβ_mono, hβ_lt, fun γ hγ ↦ ?_⟩
  obtain ⟨n, hn⟩ := hg_surj ⟨γ, hγ⟩
  refine ⟨n, ?_⟩
  cases n with
  | zero => exact (congrArg Subtype.val hn).symm.le
  | succ k => exact (congrArg Subtype.val hn).symm.le.trans (le_max_right _ _)

private lemma tower_limit_open_sep {Y : Type u} [TopologicalSpace Y]
    [CompactSpace Y] [T2Space Y]
    {e' : OnePoint OmegaOne → Y} (he' : IsClosedEmbedding e') (γ : OmegaOne) :
    ∃ V : Set Y, IsOpen V ∧
      e' '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic γ) ⊆ V ∧
      Disjoint (closure V) (e' '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic γ)ᶜ) := by
  have hC₁c : IsClosed (e' '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic γ)) :=
    (((OmegaOne.isCompact_Iic γ).image OnePoint.continuous_coe).image he'.continuous).isClosed
  have hC₂c : IsClosed (e' '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic γ)ᶜ) :=
    he'.isClosedMap _
      (OnePoint.isOpenEmbedding_coe.isOpenMap _ (OmegaOne.isOpen_Iic γ)).isClosed_compl
  have hdisj : Disjoint (e' '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic γ))
      (e' '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic γ)ᶜ) := by
    rw [disjoint_left]
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hEq⟩
    exact hb (he'.injective hEq ▸ ha)
  obtain ⟨V, V', hVo, hV'o, hC₁V, hC₂V', hVV'⟩ := normal_separation hC₁c hC₂c hdisj
  exact ⟨V, hVo, hC₁V,
    disjoint_compl_left.mono (closure_minimal hVV'.subset_compl_right hV'o.isClosed_compl) hC₂V'⟩

private lemma tower_limit_union_cover {Aβ : ℕ → Set ℕ} {B : ℕ → Set ℕ}
    (hB0 : B 0 = Aβ 0)
    (hBs : ∀ k, B (k + 1) = Aβ (k + 1) \ ⋃ j ∈ Finset.range (k + 1), Aβ j) :
    ∀ k : ℕ, Aβ k ⊆ ⋃ i ∈ Finset.range (k + 1), B i := by
  intro k
  induction k using Nat.strong_induction_on with
  | ind k ih =>
    cases k with
    | zero => intro n hn; exact mem_iUnion₂.2 ⟨0, by simp, hB0.symm ▸ hn⟩
    | succ k =>
      intro n hn
      by_cases hprev : n ∈ ⋃ j ∈ Finset.range (k + 1), Aβ j
      · obtain ⟨j, hj, hnj⟩ := mem_iUnion₂.1 hprev
        have hjlt : j < k + 1 := Finset.mem_range.1 hj
        obtain ⟨i, hi, hni⟩ := mem_iUnion₂.1 (ih j hjlt hnj)
        exact mem_iUnion₂.2
          ⟨i, Finset.mem_range.2
            ((Finset.mem_range.1 hi).trans_le (Nat.le_succ_of_le (Nat.succ_le_of_lt hjlt))), hni⟩
      · exact mem_iUnion₂.2 ⟨k + 1, Finset.mem_range.2 (Nat.lt_succ_self _),
          (hBs k).symm ▸ ⟨hn, hprev⟩⟩

private lemma tower_step_limit {Y : Type u} [TopologicalSpace Y]
    [CompactSpace Y] [T2Space Y] [CompletelyNormalSpace Y]
    {e : OnePoint OmegaOne → Y} (he : IsClosedEmbedding e)
    {d : ℕ → Y} (hd_disj : Disjoint (range d) (range e))
    {lam : OmegaOne} (hbot : lam ≠ ⊥) (hlim : ∀ γ : OmegaOne, Order.succ γ ≠ lam)
    (f : ∀ γ < lam, Set ℕ)
    (hf : ∀ γ (hγ : γ < lam),
      StepProp d (e ∘ limitClubOnePoint) γ (fun δ hδ ↦ f δ (hδ.trans hγ)) (f γ hγ)) :
    ∃ S : Set ℕ, StepProp d (e ∘ limitClubOnePoint) lam f S := by
  classical
  let e' : OnePoint OmegaOne → Y := e ∘ limitClubOnePoint
  have he' : IsClosedEmbedding e' := he.comp isClosedEmbedding_limitClubOnePoint
  obtain ⟨β, hβ_mono, hβ_lt, hβ_cof⟩ := exists_cofinal_seq_of_limit hbot hlim
  let Aβ (k : ℕ) : Set ℕ := f (β k) (hβ_lt k)
  let B : ℕ → Set ℕ
    | 0 => Aβ 0
    | k + 1 => Aβ (k + 1) \ ⋃ j ∈ Finset.range (k + 1), Aβ j
  have hB_sub : ∀ k : ℕ, B k ⊆ Aβ k := fun k ↦ by
    cases k with
    | zero => exact Subset.rfl
    | succ k => exact sdiff_subset
  have hB_inf : ∀ k : ℕ, (B k).Infinite := fun k ↦ by
    cases k with
    | zero => exact (hf (β 0) (hβ_lt 0)).1
    | succ k =>
      have hinf1 : (Aβ (k + 1) \ Aβ k).Infinite :=
        ((hf (β (k + 1)) (hβ_lt (k + 1))).2.1 (β k) (hβ_mono (Nat.lt_succ_self k))).2
      have hfin_prev : (⋃ j ∈ Finset.range k, (Aβ j \ Aβ k)).Finite :=
        (Finset.range k).finite_toSet.biUnion fun j hj ↦
          ((hf (β k) (hβ_lt k)).2.1 (β j) (hβ_mono (Finset.mem_range.1 hj))).1
      refine Set.Infinite.mono
        (s := (Aβ (k + 1) \ Aβ k) \ ⋃ j ∈ Finset.range k, (Aβ j \ Aβ k))
        (t := B (k + 1)) (fun n hn ↦ ⟨hn.1.1, fun hun ↦ ?_⟩) (hinf1.sdiff hfin_prev)
      obtain ⟨j, hj, hnj⟩ := mem_iUnion₂.1 hun
      rcases lt_or_eq_of_le (Nat.lt_succ_iff.1 (Finset.mem_range.1 hj)) with hjk | rfl
      · exact hn.2 (mem_iUnion₂.2 ⟨j, Finset.mem_range.2 hjk, hnj, hn.1.2⟩)
      · exact hn.1.2 hnj
  have hAβ_sub_B : ∀ k : ℕ, Aβ k ⊆ ⋃ i ∈ Finset.range (k + 1), B i :=
    tower_limit_union_cover rfl fun _ ↦ rfl
  choose V hVo hIicV hclV_disj using fun j ↦ tower_limit_open_sep he' (β j)
  let E (k : ℕ) : Set ℕ := ⋃ j ∈ Finset.range k, {n ∈ B k | d n ∈ closure (V j)}
  have hE_fin : ∀ k : ℕ, (E k).Finite := fun k ↦ by
    refine (Finset.range k).finite_toSet.biUnion fun j hj ↦ ?_
    have hjk : j < k := Finset.mem_range.1 hj
    have hBk_sub_diff : B k ⊆ Aβ k \ Aβ j := by
      cases k with
      | zero => exact (Nat.not_lt_zero j hjk).elim
      | succ m =>
        intro n ⟨hn1, hn2⟩
        exact ⟨hn1, fun hnj ↦ hn2 (mem_iUnion₂.2 ⟨j, Finset.mem_range.2 hjk, hnj⟩)⟩
    have hacc_sub : accSet d (B k) ⊆ (closure (V j))ᶜ := fun y hy ↦ by
      have hyIic : y ∈ e' '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic (β k)) :=
        (hf (β k) (hβ_lt k)).2.2.1 (accSet_mono d (hB_sub k) hy)
      have hynotj : y ∉ e' '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic (β j)) :=
        disjoint_left.1 ((hf (β k) (hβ_lt k)).2.2.2 (β j) (hβ_mono hjk))
          (closure_mono (image_mono hBk_sub_diff) (accSet_subset_closure d (B k) hy))
      obtain ⟨z, hz, rfl⟩ := hyIic
      refine disjoint_right.1 (hclV_disj j) ⟨z, ?_, rfl⟩
      intro hzj
      exact hynotj ⟨z, hzj, rfl⟩
    simpa only [mem_compl_iff, not_not] using
      finite_sdiff_of_accSet_subset_open d isClosed_closure.isOpen_compl hacc_sub
  let B' (k : ℕ) : Set ℕ := B k \ E k
  let B'U : Set ℕ := ⋃ k : ℕ, B' k
  have hB'_acc : ∀ k : ℕ, accSet d (B' k) ⊆
      e' '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic (β k)) := fun k ↦ by
    rw [accSet_sdiff_finite d (B k) (E k) (hE_fin k)]
    exact (accSet_mono d (hB_sub k)).trans (hf (β k) (hβ_lt k)).2.2.1
  have hB'_tail_disj : ∀ j : ℕ, Disjoint (closure (d '' ⋃ k > j, B' k)) (V j) := by
    intro j
    have hdisj : Disjoint (d '' ⋃ k > j, B' k) (V j) := by
      rw [disjoint_left]
      rintro _ ⟨n, hn, rfl⟩ hdnV
      obtain ⟨k, hkj, hnBk, hnnotE⟩ := mem_iUnion₂.1 hn
      exact hnnotE (mem_iUnion₂.2 ⟨j, Finset.mem_range.2 hkj, hnBk, subset_closure hdnV⟩)
    exact disjoint_compl_left.mono_left
      (closure_minimal hdisj.subset_compl_right (hVo j).isClosed_compl)
  -- Separate `P = e' '' (coe '' Iio lam)` from `L = accSet d B'U \ e' '' (coe '' Iic lam)`.
  let P : Set Y := e' '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iio lam)
  let L : Set Y := accSet d B'U \ e' '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic lam)
  have hPL : Disjoint (closure P) L := by
    have hIic_c : IsClosed (e' '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic lam)) :=
      (((OmegaOne.isCompact_Iic lam).image OnePoint.continuous_coe).image he'.continuous).isClosed
    have hPsub : closure P ⊆ e' '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic lam) :=
      closure_minimal (image_mono (image_mono Iio_subset_Iic_self)) hIic_c
    exact disjoint_left.2 fun _ hyP hyL ↦ hyL.2 (hPsub hyP)
  have hLP : Disjoint P (closure L) := by
    rw [disjoint_left]
    rintro _ ⟨_, ⟨γ, hγlt, rfl⟩, rfl⟩ hclL
    obtain ⟨j, hγj⟩ := hβ_cof γ hγlt
    have hmemVj : e' (γ : OnePoint OmegaOne) ∈ V j :=
      hIicV j ⟨(γ : OnePoint OmegaOne), ⟨γ, hγj, rfl⟩, rfl⟩
    obtain ⟨y, hyVj, hyL⟩ := mem_closure_iff.1 hclL (V j) (hVo j) hmemVj
    have hsplit : B'U = (⋃ k ∈ Finset.range (j + 1), B' k) ∪ (⋃ k > j, B' k) := by
      ext n
      simp only [B'U, mem_iUnion, mem_union, Finset.mem_range]
      constructor
      · rintro ⟨k, hk⟩
        by_cases hkj : k < j + 1
        · exact Or.inl ⟨k, hkj, hk⟩
        · exact Or.inr ⟨k, Nat.lt_of_succ_le (le_of_not_gt hkj), hk⟩
      · rintro (⟨k, _, hk⟩ | ⟨k, _, hk⟩) <;> exact ⟨k, hk⟩
    have hyacc := hyL.1
    rw [hsplit, accSet_union, accSet_biUnion_finset] at hyacc
    rcases hyacc with hy1 | hy2
    · obtain ⟨k, _, hyk⟩ := mem_iUnion₂.1 hy1
      exact hyL.2 (image_mono (image_mono (Iic_subset_Iic.2 (hβ_lt k).le)) (hB'_acc k hyk))
    · exact disjoint_left.1 (hB'_tail_disj j) (accSet_subset_closure d _ hy2) hyVj
  obtain ⟨U, Vsep, hUo, hVsepo, hPU, hLVsep, hUVsep⟩ :=
    separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal hPL hLP)
  let F (k : ℕ) : Set ℕ := {n ∈ B' k | d n ∉ U}
  have hF_fin : ∀ k : ℕ, (F k).Finite := fun k ↦
    finite_sdiff_of_accSet_subset_open d hUo
      ((hB'_acc k).trans ((image_mono (image_mono (Iic_subset_Iio.2 (hβ_lt k)))).trans hPU))
  let S : Set ℕ := ⋃ k : ℕ, (B' k \ F k)
  have hAβ_diff_S_fin : ∀ k : ℕ, (Aβ k \ S).Finite := fun k ↦ by
    have hsub : Aβ k \ S ⊆ ⋃ i ∈ Finset.range (k + 1), (E i ∪ F i) := by
      intro n ⟨hnA, hnnotS⟩
      obtain ⟨i, hi, hnBi⟩ := mem_iUnion₂.1 (hAβ_sub_B k hnA)
      refine mem_iUnion₂.2 ⟨i, hi, ?_⟩
      by_cases hnEi : n ∈ E i
      · exact Or.inl hnEi
      · refine Or.inr ?_
        by_contra hnnotFi
        exact hnnotS (mem_iUnion.2 ⟨i, ⟨hnBi, hnEi⟩, hnnotFi⟩)
    exact ((Finset.range (k + 1)).finite_toSet.biUnion fun i _ ↦ (hE_fin i).union (hF_fin i)).subset
      hsub
  have hpiece_inf : ∀ k : ℕ, (B' k \ F k).Infinite := fun k ↦
    ((hB_inf k).sdiff (hE_fin k)).sdiff (hF_fin k)
  have hS_inf : S.Infinite := (hpiece_inf 0).mono (subset_iUnion (fun k ↦ B' k \ F k) 0)
  refine ⟨S, hS_inf, fun γ hγ ↦ ?_, ?_, fun γ hγ ↦ ?_⟩
  · obtain ⟨k, hγk⟩ := hβ_cof γ hγ
    have hfin1 : (f γ hγ \ Aβ k).Finite := by
      rcases eq_or_lt_of_le hγk with rfl | hlt
      · simp [Aβ]
      · exact ((hf (β k) (hβ_lt k)).2.1 γ hlt).1
    refine ⟨(hfin1.union (hAβ_diff_S_fin k)).subset fun n ⟨hnγ, hnnotS⟩ ↦ ?_, ?_⟩
    · by_cases hnk : n ∈ Aβ k
      · exact Or.inr ⟨hnk, hnnotS⟩
      · exact Or.inl ⟨hnγ, hnk⟩
    · have hsub : (B' (k + 1) \ F (k + 1)) \ (f γ hγ \ Aβ k) ⊆ S \ f γ hγ := by
        intro n ⟨hn1, hnnot⟩
        refine ⟨mem_iUnion.2 ⟨k + 1, hn1⟩, fun hnγ ↦ hnnot ⟨hnγ, fun hnk ↦ ?_⟩⟩
        exact hn1.1.1.2 (mem_iUnion₂.2 ⟨k, Finset.mem_range.2 (Nat.lt_succ_self k), hnk⟩)
      exact ((hpiece_inf (k + 1)).sdiff hfin1).mono hsub
  · intro y hy
    have hyB'U : y ∈ accSet d B'U :=
      accSet_mono d (iUnion_mono fun k ↦ sdiff_subset) hy
    have hdSU : d '' S ⊆ U := by
      rintro _ ⟨n, hnS, rfl⟩
      obtain ⟨k, hnB'k, hnnotFk⟩ := mem_iUnion.1 hnS
      by_contra hnotU
      exact hnnotFk ⟨hnB'k, hnotU⟩
    have hyUcl : y ∈ closure U := closure_mono hdSU (accSet_subset_closure d S hy)
    have hynotVsep : y ∉ Vsep := fun hyV ↦ by
      obtain ⟨z, hzV, hzU⟩ := mem_closure_iff.1 hyUcl Vsep hVsepo hyV
      exact disjoint_left.1 hUVsep hzU hzV
    by_contra hnotIic
    exact hynotVsep (hLVsep ⟨hyB'U, hnotIic⟩)
  · obtain ⟨j, hγj⟩ := hβ_cof γ hγ
    let S₁ : Set ℕ := ⋃ k ∈ Finset.range j, (Aβ k \ Aβ j)
    let S₂ : Set ℕ := Aβ j \ f γ hγ
    let S₃ : Set ℕ := ⋃ k > j, B' k
    have hsub : S \ f γ hγ ⊆ S₁ ∪ S₂ ∪ S₃ := by
      intro n ⟨hnS, hnnotγ⟩
      obtain ⟨k, hnB'k, _⟩ := mem_iUnion.1 hnS
      rcases lt_trichotomy k j with hkj | rfl | hjk
      · have hnAk : n ∈ Aβ k := hB_sub k hnB'k.1
        by_cases hnAj : n ∈ Aβ j
        · exact Or.inl (Or.inr ⟨hnAj, hnnotγ⟩)
        · exact Or.inl (Or.inl (mem_iUnion₂.2 ⟨k, Finset.mem_range.2 hkj, hnAk, hnAj⟩))
      · exact Or.inl (Or.inr ⟨hB_sub k hnB'k.1, hnnotγ⟩)
      · exact Or.inr (mem_iUnion₂.2 ⟨k, hjk, hnB'k⟩)
    have hcl_sub : closure (d '' (S \ f γ hγ)) ⊆
        closure (d '' S₁) ∪ closure (d '' S₂) ∪ closure (d '' S₃) := by
      rw [← closure_union, ← closure_union, ← image_union, ← image_union]
      exact closure_mono (image_mono hsub)
    have hS₁_fin : S₁.Finite := (Finset.range j).finite_toSet.biUnion fun k hk ↦
      ((hf (β j) (hβ_lt j)).2.1 (β k) (hβ_mono (Finset.mem_range.1 hk))).1
    have hd1 : Disjoint (closure (d '' S₁))
        (e' '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic γ)) := by
      rw [(hS₁_fin.image d).isClosed.closure_eq]
      exact hd_disj.mono (image_subset_range d S₁) (by
        rintro _ ⟨z, _, rfl⟩
        exact ⟨limitClubOnePoint z, rfl⟩)
    have hd2 : Disjoint (closure (d '' S₂))
        (e' '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic γ)) := by
      rcases eq_or_lt_of_le hγj with rfl | hlt
      · simp [S₂, Aβ]
      · exact (hf (β j) (hβ_lt j)).2.2.2 γ hlt
    have hd3 : Disjoint (closure (d '' S₃))
        (e' '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic γ)) :=
      (hB'_tail_disj j).mono_right
        ((image_mono (image_mono (Iic_subset_Iic.2 hγj))).trans (hIicV j))
    exact ((hd1.union_left hd2).union_left hd3).mono_left hcl_sub

/-! ### Step D: Constructing `φ : GammaN A → Y` and deriving the NSV `OCA` theorems -/

/-- Any compact Hausdorff separable completely normal space containing a closed copy of
`OnePoint OmegaOne` disjoint from a countable dense subset admits a completely normal
`γℕ`-space `GammaN A`. -/
theorem exists_completelyNormal_gammaN_of_compact_t2_separable_with_onePointOmegaOne
    {Y : Type u} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] [CompletelyNormalSpace Y]
    {e : OnePoint OmegaOne → Y} (he : IsClosedEmbedding e)
    {D : Set Y} (hD_cnt : D.Countable) (hD_dense : Dense D) (hD_disj : Disjoint D (range e)) :
    ∃ A : OmegaOne → Set ℕ, IsIncreasingOmega1Tower A ∧ CompletelyNormalSpace (GammaN A) := by
  classical
  have hD_inf : D.Infinite := by
    intro hDfin
    have hDuniv : D = Set.univ := hDfin.isClosed.closure_eq ▸ hD_dense.closure_eq
    exact disjoint_left.1 hD_disj (hDuniv.symm ▸ mem_univ (e ∞)) ⟨∞, rfl⟩
  have : Countable D := hD_cnt.to_subtype
  have : Infinite D := hD_inf.to_subtype
  obtain ⟨eN0⟩ := Cardinal.eq.1 (show #(ULift.{u} ℕ) = #D by
    rw [Cardinal.mk_uLift, Cardinal.mk_nat, Cardinal.lift_aleph0]
    exact le_antisymm (Cardinal.aleph0_le_mk D) (Cardinal.mk_le_aleph0))
  let eN : ℕ ≃ D := Equiv.ulift.symm.trans eN0
  let d : ℕ → Y := fun n ↦ (eN n).val
  have hd_range : range d = D := by
    ext y
    exact ⟨fun ⟨n, hn⟩ ↦ hn ▸ (eN n).property, fun hy ↦ ⟨eN.symm ⟨y, hy⟩, by simp [d]⟩⟩
  have hd_dense : Dense (range d) := hd_range.symm ▸ hD_dense
  have hd_disj : Disjoint (range d) (range e) := hd_range.symm ▸ hD_disj
  let e' : OnePoint OmegaOne → Y := e ∘ limitClubOnePoint
  have he' : IsClosedEmbedding e' := he.comp isClosedEmbedding_limitClubOnePoint
  let recStep (α : OmegaOne) (f : ∀ β < α, Set ℕ) : Set ℕ :=
    if h : ∃ S, StepProp d e' α f S then Classical.choose h else ∅
  let A : OmegaOne → Set ℕ := wellFounded_lt.fix recStep
  have hA_step : ∀ α : OmegaOne, StepProp d e' α (fun β _ ↦ A β) (A α) := by
    intro α
    refine wellFounded_lt.induction (C := fun α ↦ StepProp d e' α (fun β _ ↦ A β) (A α)) α
      fun α ih ↦ ?_
    have hex : ∃ S, StepProp d e' α (fun β _ ↦ A β) S := by
      by_cases hbot : α = ⊥
      · subst hbot
        exact tower_step_bot he hd_dense (fun β _ ↦ A β)
      · by_cases hsucc : ∃ β : OmegaOne, α = Order.succ β
        · obtain ⟨β, rfl⟩ := hsucc
          exact tower_step_succ he hd_dense hd_disj β (fun γ _ ↦ A γ) (ih β (Order.lt_succ β))
        · push Not at hsucc
          exact tower_step_limit he hd_disj hbot (fun γ hEq ↦ hsucc γ hEq.symm)
            (fun γ _ ↦ A γ) ih
    change StepProp d e' α (fun β _ ↦ A β) (wellFounded_lt.fix recStep α)
    rw [wellFounded_lt.fix_eq recStep α]
    dsimp only [recStep]
    rw [dite_eq_left_of_eq_true (eq_true hex)]
    exact Classical.choose_spec hex
  have hA_tower : IsIncreasingOmega1Tower A :=
    ⟨fun α ↦ (hA_step α).1, fun α β hαβ ↦ (hA_step β).2.1 α hαβ⟩
  let φ : GammaN A → Y
    | Sum.inl n => d n
    | Sum.inr α => e' (α : OnePoint OmegaOne)
  have hφ_emb : IsEmbedding (φ ∘ (idx : OmegaOne → GammaN A)) :=
    he'.isEmbedding.comp OnePoint.isOpenEmbedding_coe.isEmbedding
  have hφ_cont : Continuous φ := by
    rw [continuous_iff_continuousAt]
    intro x
    cases x with
    | nat n =>
      rw [ContinuousAt, nhds_eq_nhdsFilter hA_tower]
      exact tendsto_pure_left.2 fun _ hs ↦ mem_of_mem_nhds hs
    | idx α =>
      rw [ContinuousAt, (hasBasis_nhds_idx hA_tower α).tendsto_left_iff]
      intro W hW
      obtain ⟨O, hOW, hOo, hαO⟩ := mem_nhds_iff.1 hW
      have hpre_O : IsOpen ((φ ∘ idx) ⁻¹' O) := hOo.preimage hφ_emb.continuous
      have hIoc : ∃ g : WithBot OmegaOne, g < α ∧
          ∀ β : OmegaOne, g < β → β ≤ α → e' (β : OnePoint OmegaOne) ∈ O := by
        by_cases hαbot : α = ⊥
        · subst hαbot
          refine ⟨⊥, WithBot.bot_lt_coe ⊥, fun β _ hle ↦ ?_⟩
          exact (le_antisymm hle bot_le) ▸ hαO
        · obtain ⟨γ, hγα, hsub⟩ :=
            exists_Ioc_subset_of_mem_nhds (hpre_O.mem_nhds hαO) ⟨⊥, bot_lt_iff_ne_bot.2 hαbot⟩
          exact ⟨γ, WithBot.coe_lt_coe.2 hγα, fun β h1 h2 ↦ hsub ⟨WithBot.coe_lt_coe.1 h1, h2⟩⟩
      obtain ⟨g, hgα, hgO⟩ := hIoc
      let Fset : Set ℕ := {n ∈ A α \ lowA A g | d n ∉ O}
      have hFfin : Fset.Finite := by
        by_contra hinf
        have hinf' : Fset.Infinite := hinf
        obtain ⟨p, hp⟩ := accSet_nonempty_of_infinite d hinf'
        have hpIic : p ∈ e' '' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic α) :=
          (hA_step α).2.2.1 (accSet_mono d (fun _ (h : _ ∈ Fset) ↦ h.1.1) hp)
        obtain ⟨_, ⟨β, hβα, rfl⟩, rfl⟩ := hpIic
        have hgβ : g < β := by
          cases g with
          | bot => exact WithBot.bot_lt_coe β
          | coe γ =>
            rw [WithBot.coe_lt_coe]
            by_contra hle
            have hγlt : γ < α := WithBot.coe_lt_coe.1 hgα
            have hcl : e' (β : OnePoint OmegaOne) ∈ closure (d '' (A α \ A γ)) :=
              closure_mono (image_mono fun _ (h : _ ∈ Fset) ↦ h.1) (accSet_subset_closure d Fset hp)
            exact disjoint_left.1 ((hA_step α).2.2.2 γ hγlt) hcl
              ⟨(β : OnePoint OmegaOne), ⟨β, le_of_not_gt hle, rfl⟩, rfl⟩
        have hpO : e' (β : OnePoint OmegaOne) ∈ O := hgO β hgβ hβα
        obtain ⟨n, ⟨_, hnotO⟩, hdnO⟩ := (hp O hOo hpO).nonempty
        exact hnotO hdnO
      refine ⟨(g, hFfin.toFinset), hgα, fun z hz ↦ hOW ?_⟩
      cases z with
      | nat n =>
        rw [nat_mem_basic] at hz
        by_contra hnotO
        exact hz.2.2 (hFfin.mem_toFinset.2 ⟨⟨hz.1, hz.2.1⟩, hnotO⟩)
      | idx β =>
        rw [idx_mem_basic] at hz
        exact hgO β hz.1 hz.2
  exact ⟨A, hA_tower, completelyNormalSpace_gammaN_of_continuous_embedding hA_tower hφ_cont hφ_emb⟩

/-- **Nyikos–Soukup–Veličković (1995, Theorems 0.10 & 1.1)**: under `SetTheory.OCA`, every compact
Hausdorff separable completely normal (`T₅*`) space has countable tightness. -/
theorem oca_compact_t2_separable_completelyNormal_countablyTight (hOCA : SetTheory.OCA)
    {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X] [SeparableSpace X]
    [CompletelyNormalSpace X] : CountablyTightSpace X := by
  by_contra hnt
  obtain ⟨Y, instY, hYc, hYt2, _, hYcn, e, D, he, hD_cnt, hD_dense, hD_disj⟩ :=
    exists_compact_t2_separable_completelyNormal_with_onePointOmegaOne_of_not_countablyTight hnt
  let _ : TopologicalSpace Y := instY
  obtain ⟨A, hA, hCN⟩ :=
    exists_completelyNormal_gammaN_of_compact_t2_separable_with_onePointOmegaOne he
      hD_cnt hD_dense hD_disj
  exact oca_not_completelyNormal_gammaN hOCA A hA hCN

/-- Under `SetTheory.OCA` and the Moore–Mrówka property (`Compact ∧ T₂ ∧ CountablyTight ⇒
Sequential`), every compact Hausdorff completely normal (`T₅*`) space is sequentially compact. -/
theorem compact_t2_completelyNormal_sequentiallyCompact_of_oca_and_mooreMrowka
    (hOCA : SetTheory.OCA)
    {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X] [CompletelyNormalSpace X]
    (hMM : ∀ (Y : Type u) [TopologicalSpace Y],
      CompactSpace Y → T2Space Y → CountablyTightSpace Y → SequentialSpace Y) :
    SeqCompactSpace X :=
  compact_t2_completelyNormal_sequentiallyCompact_of_tightness_and_mooreMrowka
    (fun Y _ _ _ _ _ ↦ oca_compact_t2_separable_completelyNormal_countablyTight hOCA (X := Y)) hMM

end NSVReduction

end TopologyByExample.CompactHausdorff

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
section _Consolidated_002

/-!
# Batch 2 harvest of Compact Hausdorff study properties

This file settles remaining missing Compact Hausdorff study properties on existing canonical and
conditional compact Hausdorff spaces:

* General non-orderability lemmas (`not_linearlyOrderable_of_circle_embedding`,
  `not_linearlyOrderable_of_not_atMostTwoPunctureComponents`) and applications to the torus,
  two-sphere, Hilbert cube, Hawaiian earring, real projective plane, Ważewski universal dendrite,
  and the Suslin Cantor cone.
* `suslinCantorCone_not_corsonCompact` and `suslinCantorCone_not_linearlyOrderable` on the
  conditional Suslin Cantor cone.
* `filippovDisk_hereditarilySeparable`, `filippovDisk_separable`,
  `filippovDisk_not_linearlyOrderable`, and `filippovDisk_not_corsonCompact` on Filippov's blown-up
  disk under CH.
* General orderability of compact subspaces of linearly ordered spaces
  (`compact_subspace_linearlyOrderable`, `linearlyOrderable_of_compact_continuous_injective`) and
  applications to the closure of the fourteen-set example, the closed interval with two isolated
  points, and the disjoint sums of two and three closed intervals.

This file was written by Gemini (Google's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function OnePoint

namespace TopologyByExample.CompactHausdorff

universe u v

/-! ### 1. General circle and branch-point non-orderability lemmas -/

/-- Removing any single point from `Circle` leaves a preconnected subspace. -/
private theorem isPreconnected_circle_sdiff_singleton (p : Circle) :
    IsPreconnected ((Set.univ : Set Circle) \ {p}) := by
  obtain ⟨e⟩ := TopologyByExample.Circle.nonempty_onePoint_real_homeomorph
  let g : ℝ → Circle := fun x ↦ p * (e ∞)⁻¹ * e (OnePoint.some x)
  have hg_cont : Continuous g :=
    continuous_const.mul (e.continuous.comp OnePoint.continuous_coe)
  have hrange : range g = (Set.univ : Set Circle) \ {p} := by
    ext z
    constructor
    · rintro ⟨x, rfl⟩
      refine ⟨trivial, fun h ↦ ?_⟩
      have h1 : p * ((e ∞)⁻¹ * e (OnePoint.some x)) = p * 1 := by
        rw [mul_one, ← mul_assoc]
        exact h
      have h2 : (e ∞)⁻¹ * e (OnePoint.some x) = 1 := mul_left_cancel h1
      have h3 : e (OnePoint.some x) = e ∞ := (eq_of_inv_mul_eq_one h2).symm
      exact OnePoint.coe_ne_infty x (e.injective h3)
    · rintro ⟨_, hz⟩
      have hne : z ≠ p := hz
      cases hw : e.symm (e ∞ * p⁻¹ * z) with
      | infty =>
        have h1 : e ∞ * p⁻¹ * z = e ∞ := by
          have := congrArg e hw
          simpa using this
        have h2 : e ∞ * (p⁻¹ * z) = e ∞ * 1 := by
          rw [mul_one, ← mul_assoc]
          exact h1
        have h3 : p⁻¹ * z = 1 := mul_left_cancel h2
        exact False.elim (hne (eq_of_inv_mul_eq_one h3).symm)
      | coe x =>
        refine ⟨x, ?_⟩
        have hx : e (OnePoint.some x) = e ∞ * p⁻¹ * z := by
          have := congrArg e hw
          simpa using this.symm
        dsimp only [g]
        rw [hx]
        group
  rw [← hrange]
  exact isPreconnected_range hg_cont

/-- Any topological space into which `Circle` embeds is not linearly orderable. -/
theorem not_linearlyOrderable_of_circle_embedding {X : Type u} [TopologicalSpace X]
    (f : Circle → X) (hf : Topology.IsEmbedding f) :
    ¬∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  let c₁ : Circle := 1
  let c₂ : Circle := -1
  let c₃ : Circle := ⟨Complex.I, by simp [Submonoid.unitSphere]⟩
  have h12 : c₁ ≠ c₂ := TopologyByExample.Circle.one_ne_neg_one
  have h23 : c₂ ≠ c₃ := fun h ↦ by
    have hv := congrArg (fun z : Circle ↦ (z : ℂ).im) h
    norm_num [c₂, c₃, Circle.coe_neg] at hv
  have h13 : c₁ ≠ c₃ := fun h ↦ by
    have hv := congrArg (fun z : Circle ↦ (z : ℂ).im) h
    norm_num [c₁, c₃] at hv
  refine not_linearlyOrderable_of_connected_no_cutPoint (C := range f)
    (a := f c₁) (b := f c₂) (c := f c₃)
    (mem_range_self c₁) (mem_range_self c₂) (mem_range_self c₃)
    (hf.injective.ne h12) (hf.injective.ne h23) (hf.injective.ne h13) ?_
  rintro _ ⟨p, rfl⟩
  have heq : range f \ {f p} = f '' ((Set.univ : Set Circle) \ {p}) := by
    ext x
    constructor
    · rintro ⟨⟨q, rfl⟩, hne⟩
      exact ⟨q, ⟨trivial, fun h ↦ hne (congrArg f h)⟩, rfl⟩
    · rintro ⟨q, ⟨_, hne⟩, rfl⟩
      exact ⟨⟨q, rfl⟩, fun h ↦ hne (hf.injective h)⟩
  rw [heq]
  exact (isPreconnected_circle_sdiff_singleton p).image f hf.continuous.continuousOn

/-- Helper: in a preconnected linearly ordered space, every closed interval `[a, b]` is
preconnected. -/
private theorem isPreconnected_Icc_of_preconnectedSpace {X : Type u} [TopologicalSpace X]
    [LinearOrder X] [OrderTopology X] [PreconnectedSpace X] {a b : X} (hab : a ≤ b) :
    IsPreconnected (Icc a b) := by
  have aux : ∀ U V : Set X, IsOpen U → IsOpen V → Icc a b ⊆ U ∪ V →
      a ∈ U → (Icc a b ∩ V).Nonempty → (Icc a b ∩ (U ∩ V)).Nonempty := by
    intro U V hUo hVo hcov haU ⟨y, hyIcc, hyV⟩
    by_contra hdisj
    have hdisj' : ∀ z ∈ Icc a b, ¬(z ∈ U ∧ z ∈ V) := fun z hz hUV ↦ hdisj ⟨z, hz, hUV⟩
    by_cases hbU : b ∈ U
    · let U' : Set X := U ∪ Iio a ∪ Ioi b
      let V' : Set X := V ∩ Ioo a b
      have hU'o : IsOpen U' := (hUo.union isOpen_Iio).union isOpen_Ioi
      have hV'o : IsOpen V' := hVo.inter isOpen_Ioo
      have hcov' : (Set.univ : Set X) ⊆ U' ∪ V' := by
        intro z _
        rcases lt_trichotomy z a with hza | rfl | haz
        · exact Or.inl (Or.inl (Or.inr hza))
        · exact Or.inl (Or.inl (Or.inl haU))
        · rcases lt_trichotomy z b with hzb | rfl | hbz
          · rcases hcov ⟨haz.le, hzb.le⟩ with hzU | hzV
            · exact Or.inl (Or.inl (Or.inl hzU))
            · exact Or.inr ⟨hzV, haz, hzb⟩
          · exact Or.inl (Or.inl (Or.inl hbU))
          · exact Or.inl (Or.inr hbz)
      have hya : y ≠ a := fun h ↦ hdisj' a ⟨le_rfl, hab⟩ ⟨haU, h ▸ hyV⟩
      have hyb : y ≠ b := fun h ↦ hdisj' b ⟨hab, le_rfl⟩ ⟨hbU, h ▸ hyV⟩
      have hyV' : y ∈ V' := ⟨hyV, lt_of_le_of_ne hyIcc.1 hya.symm, lt_of_le_of_ne hyIcc.2 hyb⟩
      obtain ⟨z, _, hzU', hzV'⟩ := isPreconnected_univ U' V' hU'o hV'o hcov'
        ⟨a, trivial, Or.inl (Or.inl haU)⟩ ⟨y, trivial, hyV'⟩
      rcases hzU' with (hzU | hza) | hzb
      · exact hdisj' z ⟨hzV'.2.1.le, hzV'.2.2.le⟩ ⟨hzU, hzV'.1⟩
      · exact lt_asymm hza hzV'.2.1
      · exact lt_asymm hzb hzV'.2.2
    · have hbV : b ∈ V := (hcov ⟨hab, le_rfl⟩).resolve_left hbU
      have hab_lt : a < b := lt_of_le_of_ne hab (fun h ↦ hbU (h ▸ haU))
      let U' : Set X := (U ∩ Iio b) ∪ Iio a
      let V' : Set X := (V ∩ Ioi a) ∪ Ioi b
      have hU'o : IsOpen U' := (hUo.inter isOpen_Iio).union isOpen_Iio
      have hV'o : IsOpen V' := (hVo.inter isOpen_Ioi).union isOpen_Ioi
      have hcov' : (Set.univ : Set X) ⊆ U' ∪ V' := by
        intro z _
        rcases lt_trichotomy z a with hza | rfl | haz
        · exact Or.inl (Or.inr hza)
        · exact Or.inl (Or.inl ⟨haU, hab_lt⟩)
        · rcases lt_trichotomy z b with hzb | rfl | hbz
          · rcases hcov ⟨haz.le, hzb.le⟩ with hzU | hzV
            · exact Or.inl (Or.inl ⟨hzU, hzb⟩)
            · exact Or.inr (Or.inl ⟨hzV, haz⟩)
          · exact Or.inr (Or.inl ⟨hbV, hab_lt⟩)
          · exact Or.inr (Or.inr hbz)
      obtain ⟨z, _, hzU', hzV'⟩ := isPreconnected_univ U' V' hU'o hV'o hcov'
        ⟨a, trivial, Or.inl ⟨haU, hab_lt⟩⟩ ⟨b, trivial, Or.inl ⟨hbV, hab_lt⟩⟩
      rcases hzU' with ⟨hzU, hzb⟩ | hza
      · rcases hzV' with ⟨hzV, haz⟩ | hbz
        · exact hdisj' z ⟨haz.le, hzb.le⟩ ⟨hzU, hzV⟩
        · exact lt_asymm hzb hbz
      · rcases hzV' with ⟨_, haz⟩ | hbz
        · exact lt_asymm hza haz
        · exact lt_asymm (hza.trans hab_lt) hbz
  intro U V hUo hVo hcov hneU hneV
  rcases hcov ⟨le_rfl, hab⟩ with haU | haV
  · exact aux U V hUo hVo hcov haU hneV
  · obtain ⟨z, hz, hzV, hzU⟩ := aux V U hVo hUo (by rwa [union_comm]) haV hneU
    exact ⟨z, hz, hzU, hzV⟩

/-- In a preconnected linearly ordered space, every lower open ray `Iio c` is preconnected. -/
private theorem isPreconnected_Iio_of_preconnectedSpace {X : Type u} [TopologicalSpace X]
    [LinearOrder X] [OrderTopology X] [PreconnectedSpace X] (c : X) :
    IsPreconnected (Iio c) := by
  intro U V hUo hVo hcov ⟨x, hxc, hxU⟩ ⟨y, hyc, hyV⟩
  rcases le_total x y with hxy | hyx
  · have hsub : Icc x y ⊆ Iio c := fun z hz ↦ lt_of_le_of_lt hz.2 hyc
    obtain ⟨z, hz, hzUV⟩ := isPreconnected_Icc_of_preconnectedSpace hxy U V hUo hVo
      (hsub.trans hcov) ⟨x, ⟨le_rfl, hxy⟩, hxU⟩ ⟨y, ⟨hxy, le_rfl⟩, hyV⟩
    exact ⟨z, hsub hz, hzUV⟩
  · have hsub : Icc y x ⊆ Iio c := fun z hz ↦ lt_of_le_of_lt hz.2 hxc
    obtain ⟨z, hz, hzUV⟩ := isPreconnected_Icc_of_preconnectedSpace hyx U V hUo hVo
      (hsub.trans hcov) ⟨x, ⟨hyx, le_rfl⟩, hxU⟩ ⟨y, ⟨le_rfl, hyx⟩, hyV⟩
    exact ⟨z, hsub hz, hzUV⟩

/-- In a preconnected linearly ordered space, every upper open ray `Ioi c` is preconnected. -/
private theorem isPreconnected_Ioi_of_preconnectedSpace {X : Type u} [TopologicalSpace X]
    [LinearOrder X] [OrderTopology X] [PreconnectedSpace X] (c : X) :
    IsPreconnected (Ioi c) := by
  intro U V hUo hVo hcov ⟨x, hcx, hxU⟩ ⟨y, hcy, hyV⟩
  rcases le_total x y with hxy | hyx
  · have hsub : Icc x y ⊆ Ioi c := fun z hz ↦ lt_of_lt_of_le hcx hz.1
    obtain ⟨z, hz, hzUV⟩ := isPreconnected_Icc_of_preconnectedSpace hxy U V hUo hVo
      (hsub.trans hcov) ⟨x, ⟨le_rfl, hxy⟩, hxU⟩ ⟨y, ⟨hxy, le_rfl⟩, hyV⟩
    exact ⟨z, hsub hz, hzUV⟩
  · have hsub : Icc y x ⊆ Ioi c := fun z hz ↦ lt_of_lt_of_le hcy hz.1
    obtain ⟨z, hz, hzUV⟩ := isPreconnected_Icc_of_preconnectedSpace hyx U V hUo hVo
      (hsub.trans hcov) ⟨x, ⟨hyx, le_rfl⟩, hxU⟩ ⟨y, ⟨le_rfl, hyx⟩, hyV⟩
    exact ⟨z, hsub hz, hzUV⟩

/-- A preconnected space having a point whose complement has more than two connected components is
not linearly orderable. -/
theorem not_linearlyOrderable_of_not_atMostTwoPunctureComponents {X : Type u}
    [TopologicalSpace X] [PreconnectedSpace X] {c : X}
    (hc : ¬DendriteTheory.AtMostTwoPunctureComponents c) :
    ¬∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  rintro ⟨o, hOrd⟩
  let _ : LinearOrder X := o
  have : OrderTopology X := hOrd
  have hcov : DendriteTheory.TwoPreconnectedCover ({c}ᶜ : Set X) := by
    refine ⟨Iio c, Ioi c, isPreconnected_Iio_of_preconnectedSpace c,
      isPreconnected_Ioi_of_preconnectedSpace c, ?_⟩
    ext x
    simp only [mem_union, mem_Iio, mem_Ioi, mem_compl_iff, mem_singleton_iff]
    exact ⟨fun h ↦ h.elim ne_of_lt ne_of_gt, lt_or_gt_of_ne⟩
  exact hc hcov.atMostTwo

/-! ### 2. Applications to canonical spaces -/

/-- The torus `Circle × Circle` is not linearly orderable: it contains an embedded circle. -/
theorem torus_not_linearlyOrderable :
    ¬∃ o : LinearOrder (Circle × Circle), @OrderTopology (Circle × Circle) _ o.toPreorder := by
  let f : Circle → Circle × Circle := fun z ↦ (z, 1)
  have hf_cont : Continuous f := continuous_id.prodMk continuous_const
  have hf_inj : Injective f := fun _ _ h ↦ (Prod.mk.inj h).1
  exact not_linearlyOrderable_of_circle_embedding f (hf_cont.isClosedEmbedding hf_inj).isEmbedding

/-- The two-sphere `S²` is not linearly orderable: its equator is an embedded circle. -/
theorem sphere_not_linearlyOrderable :
    ¬∃ o : LinearOrder (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1),
      @OrderTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) _ o.toPreorder := by
  let v : Circle → EuclideanSpace ℝ (Fin 3) := fun z ↦
    (EuclideanSpace.equiv (Fin 3) ℝ).symm ![((z : ℂ).re), ((z : ℂ).im), 0]
  have hv_mem : ∀ z : Circle, v z ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 := fun z ↦ by
    rw [mem_sphere_zero_iff_norm, EuclideanSpace.norm_eq]
    have hns : (z : ℂ).re ^ 2 + (z : ℂ).im ^ 2 = 1 := by
      have h := Circle.normSq_coe z
      rw [Complex.normSq_apply] at h
      nlinarith
    simp [v, Fin.sum_univ_three, hns]
  let f : Circle → Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 := fun z ↦ ⟨v z, hv_mem z⟩
  have hf_cont : Continuous f := by
    refine Continuous.subtype_mk ?_ hv_mem
    refine (EuclideanSpace.equiv (Fin 3) ℝ).symm.continuous.comp ?_
    refine continuous_pi fun i ↦ ?_
    fin_cases i
    · exact Complex.continuous_re.comp continuous_subtypeVal
    · exact Complex.continuous_im.comp continuous_subtypeVal
    · exact continuous_const
  have hf_inj : Injective f := fun z₁ z₂ h ↦ by
    have hval := congrArg Subtype.val h
    have h0 := congrArg (fun x : EuclideanSpace ℝ (Fin 3) ↦ x 0) hval
    have h1 := congrArg (fun x : EuclideanSpace ℝ (Fin 3) ↦ x 1) hval
    exact Subtype.ext (Complex.ext (by simpa [f, v] using h0) (by simpa [f, v] using h1))
  exact not_linearlyOrderable_of_circle_embedding f (hf_cont.isClosedEmbedding hf_inj).isEmbedding

/-- The Hilbert cube `ℕ → unitInterval` is not linearly orderable: every separable metrizable space
(in particular `Circle`) embeds in it. -/
theorem hilbertCube_not_linearlyOrderable :
    ¬∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder := by
  obtain ⟨f, hf⟩ := HilbertCube.exists_isEmbedding Circle
  exact not_linearlyOrderable_of_circle_embedding f hf

/-- The Hawaiian earring is not linearly orderable: its outermost circle embeds `Circle`. -/
theorem hawaiianEarring_not_linearlyOrderable :
    ¬∃ o : LinearOrder HawaiianEarring, @OrderTopology HawaiianEarring _ o.toPreorder := by
  have hmem : ∀ z : Circle, ((z : ℂ).re + 1, (z : ℂ).im) ∈ Earring.earring := fun z ↦ by
    refine mem_iUnion.2 ⟨0, ?_⟩
    have hns : (z : ℂ).re ^ 2 + (z : ℂ).im ^ 2 = 1 := by
      have h := Circle.normSq_coe z
      rw [Complex.normSq_apply] at h
      nlinarith
    simp only [Earring.circle, Earring.radius, Nat.cast_zero, zero_add, div_one, mem_ofPred_eq]
    nlinarith
  let f : Circle → HawaiianEarring := fun z ↦ ⟨((z : ℂ).re + 1, (z : ℂ).im), hmem z⟩
  have hf_cont : Continuous f := by
    refine Continuous.subtype_mk ?_ hmem
    exact ((Complex.continuous_re.comp continuous_subtypeVal).add continuous_const).prodMk
      (Complex.continuous_im.comp continuous_subtypeVal)
  have hf_inj : Injective f := fun z₁ z₂ h ↦ by
    have hval := congrArg Subtype.val h
    have hre : (z₁ : ℂ).re = (z₂ : ℂ).re :=
      add_right_cancel (congrArg Prod.fst hval)
    have him : (z₁ : ℂ).im = (z₂ : ℂ).im := congrArg Prod.snd hval
    exact Subtype.ext (Complex.ext hre him)
  exact not_linearlyOrderable_of_circle_embedding f (hf_cont.isClosedEmbedding hf_inj).isEmbedding

/-- The real projective plane `ℝP²` is not linearly orderable: the lines through
`(Re z, Im z, 1)` form an embedded circle. -/
theorem realProjectivePlane_not_linearlyOrderable :
    ¬∃ o : LinearOrder RealProjectivePlane,
      @OrderTopology RealProjectivePlane _ o.toPreorder := by
  let v : Circle → EuclideanSpace ℝ (Fin 3) := fun z ↦
    (EuclideanSpace.equiv (Fin 3) ℝ).symm ![((z : ℂ).re), ((z : ℂ).im), 1]
  have hv_ne : ∀ z : Circle, v z ≠ 0 := fun z h ↦ by
    have h2 := congrArg (fun x : EuclideanSpace ℝ (Fin 3) ↦ x 2) h
    norm_num [v] at h2
  have hv_cont : Continuous v := by
    refine (EuclideanSpace.equiv (Fin 3) ℝ).symm.continuous.comp ?_
    refine continuous_pi fun i ↦ ?_
    fin_cases i
    · exact Complex.continuous_re.comp continuous_subtypeVal
    · exact Complex.continuous_im.comp continuous_subtypeVal
    · exact continuous_const
  let f : Circle → RealProjectivePlane := fun z ↦ Projectivization.mk ℝ (v z) (hv_ne z)
  have hf_cont : Continuous f := Projectivization.continuous_mk hv_cont hv_ne
  have hf_inj : Injective f := fun z₁ z₂ h ↦ by
    obtain ⟨a, ha⟩ := (Projectivization.mk_eq_mk_iff' ℝ (v z₁) (v z₂) (hv_ne z₁) (hv_ne z₂)).1 h
    have h2 : a = 1 := by
      have := congrArg (fun x : EuclideanSpace ℝ (Fin 3) ↦ x 2) ha
      simpa [v] using this
    subst h2
    have h0 := congrArg (fun x : EuclideanSpace ℝ (Fin 3) ↦ x 0) ha
    have h1 := congrArg (fun x : EuclideanSpace ℝ (Fin 3) ↦ x 1) ha
    exact Subtype.ext (Complex.ext (by simpa [v] using h0.symm) (by simpa [v] using h1.symm))
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  exact not_linearlyOrderable_of_circle_embedding f (hf_cont.isClosedEmbedding hf_inj).isEmbedding

/-- Ważewski's universal dendrite is not linearly orderable: it is connected and has a branch point
whose complement has infinitely many connected components. -/
theorem wazewskiUniversalDendrite_not_linearlyOrderable :
    ¬∃ o : LinearOrder UniversalDendriteConstruction.Space,
      @OrderTopology UniversalDendriteConstruction.Space _ o.toPreorder := by
  let c : UniversalDendriteConstruction.Space :=
    UniversalDendriteConstruction.retained 0 ((UniversalDendriteConstruction.stage 0).port 0)
  have hinf : Infinite (ConnectedComponents ({c}ᶜ : Set UniversalDendriteConstruction.Space)) :=
    UniversalDendriteConstruction.infinite_components_at_port 0 0
  have hnot2 : ¬DendriteTheory.AtMostTwoPunctureComponents c := fun h2 ↦
    hinf.not_finite h2.finite
  exact not_linearlyOrderable_of_not_atMostTwoPunctureComponents hnot2

/-! ### 3. Conditional Suslin Cantor cone -/

/-- The Suslin Cantor cone is not Corson compact: every radial fibre embeds the non-Corson compact
Suslin interval. -/
theorem suslinCantorCone_not_corsonCompact (h : SuslinLine.ExistsBinarySouslinTree) :
    ¬CorsonCompactSpace (SuslinCantorCone.ConditionalSpace h) := fun _ ↦ by
  let c₀ : ℕ → Bool := fun _ ↦ false
  let f : SuslinProductCone.Interval h → SuslinCantorCone.ConditionalSpace h := fun s ↦
    SuslinCantorCone.collapse (ℕ → Bool) (SuslinProductCone.Interval h) (c₀, s)
  have hf_cont : Continuous f := SuslinCantorCone.continuous_radial c₀
  have hf_inj : Injective f := fun s₁ s₂ heq ↦ by
    have hht := congrArg SuslinCantorCone.height heq
    simpa [f] using hht
  exact compactSuslinInterval_not_corsonCompact h <|
    corsonCompactSpace_of_isEmbedding (hf_cont.isClosedEmbedding hf_inj).isEmbedding

/-- The Suslin Cantor cone is not linearly orderable: it is connected, yet removing its apex leaves
infinitely many (in fact continuum many) connected components. -/
theorem suslinCantorCone_not_linearlyOrderable (h : SuslinLine.ExistsBinarySouslinTree) :
    ¬∃ o : LinearOrder (SuslinCantorCone.ConditionalSpace h),
      @OrderTopology (SuslinCantorCone.ConditionalSpace h) _ o.toPreorder := by
  let C := ℕ → Bool
  let H := SuslinProductCone.Interval h
  let X := SuslinCantorCone.ConditionalSpace h
  have ht_ne : (⊤ : H) ≠ ⊥ := by
    intro heq
    have := SuslinCantorCone.default_lt_upper (SuslinLine.chosenLine h)
    exact this.ne (congrArg Subtype.val heq).symm
  let c₁ : C := fun _ ↦ false
  let c₂ : C := fun n ↦ decide (n = 0)
  let c₃ : C := fun n ↦ decide (n = 1)
  let p (c : C) : ({(∞ : X)}ᶜ : Set X) :=
    ⟨OnePoint.some ⟨(c, (⊤ : H)), ht_ne⟩, OnePoint.coe_ne_infty _⟩
  let e : ({(∞ : X)}ᶜ : Set X) → ↥(SuslinCantorCone.bottomFiber C H)ᶜ := fun z ↦
    match z with
    | ⟨OnePoint.infty, hz⟩ => False.elim (hz rfl)
    | ⟨OnePoint.some y, _⟩ => y
  have he_eq : ((↑) : ↥(SuslinCantorCone.bottomFiber C H)ᶜ → X) ∘ e = Subtype.val := by
    funext z
    rcases z with ⟨_ | y, hz⟩
    · exact False.elim (hz rfl)
    · rfl
  have he_cont : Continuous e := by
    rw [(OnePoint.isOpenEmbedding_coe
      (X := ↥(SuslinCantorCone.bottomFiber C H)ᶜ)).isInducing.continuous_iff, he_eq]
    exact continuous_subtypeVal
  let q : ({(∞ : X)}ᶜ : Set X) → C := fun z ↦ (e z).val.1
  have hq_cont : Continuous q := (continuous_fst.comp continuous_subtypeVal).comp he_cont
  have hnot2 : ¬DendriteTheory.AtMostTwoPunctureComponents (∞ : X) := by
    intro h2
    have hsep : ∀ {x y : ({(∞ : X)}ᶜ : Set X)},
        ConnectedComponents.mk x = ConnectedComponents.mk y → q x = q y := fun {x y} hxy ↦ by
      have hconn : x ∈ connectedComponent y := ConnectedComponents.coe_eq_coe'.1 hxy
      have him : IsPreconnected (q '' connectedComponent y) :=
        isPreconnected_connectedComponent.image q hq_cont.continuousOn
      exact TotallyDisconnectedSpace.isTotallyDisconnected_univ (q '' connectedComponent y)
        (subset_univ _) him ⟨x, hconn, rfl⟩ ⟨y, mem_connectedComponent, rfl⟩
    rcases h2 (ConnectedComponents.mk (p c₁)) (ConnectedComponents.mk (p c₂))
        (ConnectedComponents.mk (p c₃)) with h12 | h13 | h23
    · have := congrFun (hsep h12) 0
      simp [q, e, p, c₁, c₂] at this
    · have := congrFun (hsep h13) 1
      simp [q, e, p, c₁, c₃] at this
    · have := congrFun (hsep h23) 0
      simp [q, e, p, c₂, c₃] at this
  exact not_linearlyOrderable_of_not_atMostTwoPunctureComponents hnot2

/-! ### 4. Conditional Filippov blown-up disk under CH -/

/-- Lifting a circle fibre at a Luzin point `p ∈ L` is continuous. -/
private theorem continuous_liftOn {L : Set ℂ} (hL : L ⊆ Metric.ball (0 : ℂ) 1) (p : L) :
    Continuous (FilippovDiskConstructions.liftOn hL p) := by
  classical
  refine Continuous.subtype_mk (continuous_const.prodMk (continuous_pi fun p' ↦ ?_)) _
  by_cases h : p' = p
  · subst h
    simp only [↓reduceDIte]
    exact continuous_id
  · have heq : (fun u : FilippovDiskConstructions.S1 ↦
        if h' : p' = p then u
        else FilippovDiskConstructions.unitDir p'.val p.val
          (fun heq ↦ h' (Subtype.ext heq.symm))) =
        fun _ ↦ FilippovDiskConstructions.unitDir p'.val p.val
          (fun heq ↦ h (Subtype.ext heq.symm)) := by
      funext u
      exact dite_eq_right h
    simpa [FilippovDiskConstructions.liftOn, heq] using continuous_const

/-- For any subset `P ⊆ ℂ`, nonempty open `A ⊆ S¹`, and `r > 0`, the set of points `q ∈ P` whose
open sector `planeSector q A r` misses `P` is nowhere dense in `ℂ`. -/
private theorem isNowhereDense_badSector (P : Set ℂ) {A : Set FilippovDiskConstructions.S1}
    (hAo : IsOpen A) (hAne : A.Nonempty) {r : ℝ} (hr : 0 < r) :
    IsNowhereDense { q ∈ P | Disjoint (FilippovDiskConstructions.planeSector q A r) P } := by
  let Bad : Set ℂ := { q ∈ P | Disjoint (FilippovDiskConstructions.planeSector q A r) P }
  rw [IsNowhereDense]
  ext c
  simp only [mem_empty_iff_false, iff_false]
  intro hc
  obtain ⟨δ, hδ, hδsub⟩ := Metric.isOpen_iff.mp isOpen_interior c hc
  have hball_cl : Metric.ball c δ ⊆ closure Bad := hδsub.trans interior_subset
  obtain ⟨q, hqBad, hqB⟩ :=
    (mem_closure_iff_nhds_basis Metric.nhds_basis_ball).mp
      (hball_cl (Metric.mem_ball_self hδ)) δ hδ
  obtain ⟨w, hwS, hwB⟩ := FilippovDiskConstructions.planeSector_inter_ball_nonempty hAne hr hqB
  have hWo : IsOpen (FilippovDiskConstructions.planeSector q A r ∩ Metric.ball c δ) :=
    (FilippovDiskConstructions.isOpen_planeSector q hAo r).inter Metric.isOpen_ball
  obtain ⟨e, heW, heBad⟩ :=
    (mem_closure_iff_nhds.mp (hball_cl hwB)) _ (hWo.mem_nhds ⟨hwS, hwB⟩)
  exact disjoint_left.mp hqBad.2 heW.1 heBad.1

/-- Filippov's blown-up disk is hereditarily separable under CH: for every subset `S`, the points
of `L` that are isolated from `π(S)` in some rational sector form a countable set by the Luzin
property, and combining a countable dense subset of `π(S)` with countable dense subsets on those
countably many fibres gives a countable dense subset of `S`. -/
theorem filippovDisk_hereditarilySeparable (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    HereditarilySeparableSpace (FilippovDisk hCH) := by
  classical
  refine ⟨fun S ↦ ?_⟩
  set L := FilippovDiskConstructions.luzinSet hCH
  have hLball : L ⊆ Metric.ball (0 : ℂ) 1 := FilippovDiskConstructions.luzinSet_subset_ball hCH
  let P : Set ℂ := (fun z : FilippovDisk hCH ↦ z.val.1.val) '' S
  obtain ⟨ℬ_S1, hℬS1_cnt, -, hℬS1⟩ := exists_countable_basis FilippovDiskConstructions.S1
  let 𝒜 : Set (Set FilippovDiskConstructions.S1) := { A ∈ ℬ_S1 | A.Nonempty }
  have h𝒜_cnt : 𝒜.Countable := hℬS1_cnt.mono fun _ h ↦ h.1
  have : Countable 𝒜 := h𝒜_cnt.to_subtype
  let rad : ℕ → ℝ := fun k ↦ 1 / ((k : ℝ) + 1)
  have hrad_pos : ∀ k, 0 < rad k := fun k ↦ by dsimp only [rad]; positivity
  let Bad : 𝒜 → ℕ → Set ℂ := fun A k ↦
    { q ∈ P | Disjoint (FilippovDiskConstructions.planeSector q A.val (rad k)) P }
  have hBad_cnt : ∀ (A : 𝒜) (k : ℕ), (L ∩ Bad A k).Countable := fun A k ↦
    FilippovDiskConstructions.luzinSet_countable_inter_isNowhereDense hCH
      (isNowhereDense_badSector P (hℬS1.isOpen A.property.1) A.property.2 (hrad_pos k))
  let B_bad : Set ℂ := ⋃ (A : 𝒜) (k : ℕ), L ∩ Bad A k
  have hB_bad_cnt : B_bad.Countable :=
    countable_iUnion fun A ↦ countable_iUnion fun k ↦ hBad_cnt A k
  have hB_bad_subL : B_bad ⊆ L := by
    intro q hq
    obtain ⟨A, hq⟩ := mem_iUnion.1 hq
    obtain ⟨k, hq⟩ := mem_iUnion.1 hq
    exact hq.1
  -- Countable dense subset `E` of `P ⊆ ℂ`, lifted to `D₀ ⊆ S`.
  obtain ⟨E₀, hE₀_cnt, hE₀_dense⟩ := exists_countable_dense P
  let E : Set ℂ := Subtype.val '' E₀
  have hE_sub : E ⊆ P := by rintro _ ⟨q, _, rfl⟩; exact q.property
  have hE_cnt : E.Countable := hE₀_cnt.image _
  have hP_cl_E : P ⊆ closure E := by
    rintro q hqP
    rw [mem_closure_iff]
    intro U hUo hqU
    obtain ⟨w, hwU, hwE₀⟩ := hE₀_dense.inter_open_nonempty (Subtype.val ⁻¹' U)
      (hUo.preimage continuous_subtypeVal) ⟨⟨q, hqP⟩, hqU⟩
    exact ⟨w.val, hwU, ⟨w, hwE₀, rfl⟩⟩
  have hE_lift : ∀ q : E, ∃ z ∈ S, z.val.1.val = q.val := fun q ↦ hE_sub q.property
  choose lift hlift_S hlift_proj using hE_lift
  let D₀ : Set (FilippovDisk hCH) := range lift
  have hD₀_sub : D₀ ⊆ S := by rintro _ ⟨q, rfl⟩; exact hlift_S q
  have hD₀_cnt : D₀.Countable := by
    have : Countable E := hE_cnt.to_subtype
    exact countable_range lift
  -- Countable dense subsets on the countably many fibres over `B_bad`.
  have hfib_dense : ∀ q : B_bad, ∃ C : Set FilippovDiskConstructions.S1,
      C.Countable ∧
      (∀ u ∈ C, FilippovDiskConstructions.liftOn hLball ⟨q.val, hB_bad_subL q.property⟩ u ∈ S) ∧
      ∀ u : FilippovDiskConstructions.S1,
        FilippovDiskConstructions.liftOn hLball ⟨q.val, hB_bad_subL q.property⟩ u ∈ S →
        u ∈ closure C := by
    intro q
    let p : L := ⟨q.val, hB_bad_subL q.property⟩
    let Uq : Set FilippovDiskConstructions.S1 :=
      { u | FilippovDiskConstructions.liftOn hLball p u ∈ S }
    obtain ⟨C₀, hC₀_cnt, hC₀_dense⟩ := exists_countable_dense Uq
    refine ⟨Subtype.val '' C₀, hC₀_cnt.image _, ?_, ?_⟩
    · rintro _ ⟨u, _, rfl⟩
      exact u.property
    · intro u huUq
      rw [mem_closure_iff]
      intro V hVo huV
      obtain ⟨w, hwV, hwC₀⟩ := hC₀_dense.inter_open_nonempty (Subtype.val ⁻¹' V)
        (hVo.preimage continuous_subtypeVal) ⟨⟨u, huUq⟩, huV⟩
      exact ⟨w.val, hwV, ⟨w, hwC₀, rfl⟩⟩
  choose C_fib hC_fib_cnt hC_fib_S hC_fib_cl using hfib_dense
  let D₁ : Set (FilippovDisk hCH) :=
    ⋃ q : B_bad,
      FilippovDiskConstructions.liftOn hLball ⟨q.val, hB_bad_subL q.property⟩ '' C_fib q
  have hD₁_sub : D₁ ⊆ S := by
    rintro _ h
    obtain ⟨q, u, huC, rfl⟩ := mem_iUnion.1 h
    exact hC_fib_S q u huC
  have hD₁_cnt : D₁.Countable := by
    have : Countable B_bad := hB_bad_cnt.to_subtype
    exact countable_iUnion fun q ↦ (hC_fib_cnt q).image _
  let D : Set (FilippovDisk hCH) := D₀ ∪ D₁
  have hD_sub : D ⊆ S := union_subset hD₀_sub hD₁_sub
  have hD_cnt : D.Countable := hD₀_cnt.union hD₁_cnt
  -- Show `S ⊆ closure D` in `FilippovDisk hCH`.
  have hS_cl : S ⊆ closure D := by
    intro z hzS
    rw [mem_closure_iff]
    intro W hWo hzW
    have hbasic := FilippovDiskConstructions.exists_basic_nbhd_subset hWo hzW
    by_cases hzL : z.val.1.val ∈ L
    · let p : L := ⟨z.val.1.val, hzL⟩
      by_cases hbad : z.val.1.val ∈ B_bad
      · let qb : B_bad := ⟨z.val.1.val, hbad⟩
        have hzeq : z = FilippovDiskConstructions.liftOn hLball p (z.val.2 p) :=
          FilippovDiskConstructions.eq_liftOn hLball rfl
        have huS : FilippovDiskConstructions.liftOn hLball p (z.val.2 p) ∈ S := hzeq ▸ hzS
        have hucl : z.val.2 p ∈ closure (C_fib qb) := hC_fib_cl qb (z.val.2 p) huS
        have hcont := continuous_liftOn hLball p
        have hzcl : z ∈ closure (FilippovDiskConstructions.liftOn hLball p '' C_fib qb) := by
          rw [hzeq]
          exact image_closure_subset_closure_image hcont (mem_image_of_mem _ hucl)
        obtain ⟨d, hdW, hdC⟩ := mem_closure_iff.1 hzcl W hWo hzW
        exact ⟨d, hdW, Or.inr (mem_iUnion.2 ⟨qb, hdC⟩)⟩
      · obtain ⟨A₀, r₀, hA₀o, hzA₀, hr₀, hsec_sub⟩ := hbasic.2 p rfl
        obtain ⟨A, hAB, hzA, hAsub⟩ := hℬS1.isOpen_iff.1 hA₀o (z.val.2 p) hzA₀
        obtain ⟨k, hk⟩ := exists_nat_one_div_lt hr₀
        let A' : 𝒜 := ⟨A, hAB, ⟨z.val.2 p, hzA⟩⟩
        have hnotbad : p.val ∉ Bad A' k := fun hmem ↦
          hbad (mem_iUnion.2 ⟨A', mem_iUnion.2 ⟨k, ⟨hzL, hmem⟩⟩⟩)
        have hpP : p.val ∈ P := ⟨z, hzS, rfl⟩
        have hnotdisj : ¬Disjoint (FilippovDiskConstructions.planeSector p.val A (rad k)) P :=
          fun hd ↦ hnotbad ⟨hpP, hd⟩
        rw [Set.not_disjoint_iff] at hnotdisj
        obtain ⟨w, hwsec, hwP⟩ := hnotdisj
        have hseco : IsOpen (FilippovDiskConstructions.planeSector p.val A (rad k)) :=
          FilippovDiskConstructions.isOpen_planeSector p.val (hℬS1.isOpen hAB) (rad k)
        obtain ⟨q, hqsec, hqE⟩ := mem_closure_iff.1 (hP_cl_E hwP) _ hseco hwsec
        let qe : E := ⟨q, hqE⟩
        have hlift_sec : lift qe ∈ FilippovDiskConstructions.sectorNbhd p A (rad k) :=
          FilippovDiskConstructions.mem_sectorNbhd_of_mem_planeSector (by rwa [hlift_proj qe])
        have hlift_W : lift qe ∈ W := hsec_sub
          ⟨Metric.ball_subset_ball hk.le hlift_sec.1, hAsub hlift_sec.2⟩
        exact ⟨lift qe, hlift_W, Or.inl (mem_range_self qe)⟩
    · obtain ⟨r, hr, hrsub⟩ := hbasic.1 hzL
      have hzP : z.val.1.val ∈ P := ⟨z, hzS, rfl⟩
      obtain ⟨q, hqB, hqE⟩ := mem_closure_iff.1 (hP_cl_E hzP) (Metric.ball z.val.1.val r)
        Metric.isOpen_ball (Metric.mem_ball_self hr)
      let qe : E := ⟨q, hqE⟩
      have hlift_W : lift qe ∈ W := hrsub (by
        change (lift qe).val.1.val ∈ Metric.ball z.val.1.val r
        rwa [hlift_proj qe])
      exact ⟨lift qe, hlift_W, Or.inl (mem_range_self qe)⟩
  -- Pull `D` back to a countable dense subset of `S`.
  let D' : Set S := Subtype.val ⁻¹' D
  refine ⟨⟨D', hD_cnt.preimage Subtype.val_injective, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.1 hUo
  obtain ⟨d, hdW, hdD⟩ := mem_closure_iff.1 (hS_cl x.property) W hWo hxU
  exact ⟨⟨d, hD_sub hdD⟩, hdW, hdD⟩

/-- Filippov's blown-up disk is separable under CH. -/
theorem filippovDisk_separable (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    SeparableSpace (FilippovDisk hCH) := by
  have hHS := filippovDisk_hereditarilySeparable hCH
  have : SeparableSpace (Set.univ : Set (FilippovDisk hCH)) := hHS.out Set.univ
  exact (Homeomorph.Set.univ (FilippovDisk hCH)).surjective.denseRange.separableSpace
    (Homeomorph.Set.univ (FilippovDisk hCH)).continuous

/-- Filippov's blown-up disk is not linearly orderable under CH: each blown-up fibre over a Luzin
point embeds `Circle`. -/
theorem filippovDisk_not_linearlyOrderable (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬∃ o : LinearOrder (FilippovDisk hCH),
      @OrderTopology (FilippovDisk hCH) _ o.toPreorder := by
  set L := FilippovDiskConstructions.luzinSet hCH
  have hLne : L.Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty] at hemp
    have hcnt : L.Countable := hemp ▸ countable_empty
    exact FilippovDiskConstructions.luzinSet_not_countable hCH hcnt
  obtain ⟨p₀, hp₀L⟩ := hLne
  let p : L := ⟨p₀, hp₀L⟩
  have hLball : L ⊆ Metric.ball (0 : ℂ) 1 := FilippovDiskConstructions.luzinSet_subset_ball hCH
  let circleToS1 : Circle → FilippovDiskConstructions.S1 := fun z ↦
    ⟨(z : ℂ), mem_sphere_zero_iff_norm.2 (Circle.norm_coe z)⟩
  have hcs_cont : Continuous circleToS1 := continuous_subtypeVal.subtype_mk _
  let f : Circle → FilippovDisk hCH := fun z ↦
    FilippovDiskConstructions.liftOn hLball p (circleToS1 z)
  have hf_cont : Continuous f := (continuous_liftOn hLball p).comp hcs_cont
  have hf_inj : Injective f := fun z₁ z₂ heq ↦ by
    have h2 : (f z₁).val.2 p = (f z₂).val.2 p :=
      congrArg (fun w : FilippovDisk hCH ↦ w.val.2 p) heq
    have h3 : circleToS1 z₁ = circleToS1 z₂ := by
      simpa [f, FilippovDiskConstructions.liftOn] using h2
    exact Subtype.ext (congrArg Subtype.val h3)
  have : T2Space (FilippovDisk hCH) := FilippovDisk.t2Space hCH
  exact not_linearlyOrderable_of_circle_embedding f (hf_cont.isClosedEmbedding hf_inj).isEmbedding

/-- Filippov's blown-up disk is not Corson compact under CH (it is separable and non-metrizable). -/
theorem filippovDisk_not_corsonCompact (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬CorsonCompactSpace (FilippovDisk hCH) := fun _ ↦ by
  have : SeparableSpace (FilippovDisk hCH) := filippovDisk_separable hCH
  exact FilippovDisk.not_metrizableSpace hCH corsonCompact_separable_metrizable

/-! ### 5. Orderability of compact subspaces of linearly ordered spaces -/

/-- Type synonym carrying the order topology of a linear order. -/
private structure OrdCopy (α : Type u) where
  /-- The underlying value. -/
  val : α

private instance {α : Type u} [LinearOrder α] : LinearOrder (OrdCopy α) :=
  LinearOrder.lift' OrdCopy.val fun a b h ↦ by cases a; cases b; congr

private instance {α : Type u} [LinearOrder α] : TopologicalSpace (OrdCopy α) :=
  Preorder.topology (OrdCopy α)

private instance {α : Type u} [LinearOrder α] : OrderTopology (OrdCopy α) := ⟨rfl⟩

/-- Every compact subspace of a linearly ordered topological space carries the order topology of
its inherited linear order. -/
theorem compact_subspace_linearlyOrderable {X : Type u} [TopologicalSpace X]
    [LinearOrder X] [OrderTopology X] {K : Set X} (hK : IsCompact K) :
    ∃ o : LinearOrder K, @OrderTopology K _ o.toPreorder := by
  have : CompactSpace K := isCompact_iff_compactSpace.1 hK
  let f : K ≃ OrdCopy K := ⟨OrdCopy.mk, OrdCopy.val, fun _ ↦ rfl, fun _ ↦ rfl⟩
  have hf_cont : Continuous f := by
    rw [continuous_generateFrom_iff]
    rintro _ ⟨a, rfl | rfl⟩
    · exact isOpen_Ioi.preimage continuous_subtypeVal
    · exact isOpen_Iio.preimage continuous_subtypeVal
  let e : K ≃ₜ OrdCopy K := hf_cont.homeoOfEquivCompactToT2 (f := f)
  exact (Homeomorph.linearlyOrderable_iff e).2 ⟨inferInstance, inferInstance⟩

/-- Any compact space admitting a continuous injection into a linearly ordered topological space is
linearly orderable. -/
theorem linearlyOrderable_of_compact_continuous_injective {Y : Type v} {X : Type u}
    [TopologicalSpace Y] [CompactSpace Y] [TopologicalSpace X] [LinearOrder X]
    [OrderTopology X] {f : Y → X} (hf_cont : Continuous f) (hf_inj : Injective f) :
    ∃ o : LinearOrder Y, @OrderTopology Y _ o.toPreorder := by
  let e : Y ≃ₜ range f :=
    (hf_cont.subtype_mk mem_range_self).homeoOfEquivCompactToT2 (f := Equiv.ofInjective f hf_inj)
  exact (Homeomorph.linearlyOrderable_iff e).2
    (compact_subspace_linearlyOrderable (isCompact_range hf_cont))

/-- The closure of the fourteen-set example is linearly orderable (it is a compact subspace of
`ℝ`). -/
theorem closureFourteenSetExample_linearlyOrderable :
    ∃ o : LinearOrder ClosureComplementSubsets.ClosureSpace,
      @OrderTopology ClosureComplementSubsets.ClosureSpace _ o.toPreorder :=
  compact_subspace_linearlyOrderable
    (isCompact_iff_compactSpace.2 ClosureComplementSubsets.compact_closure)

/-- The closed interval with two isolated points is linearly orderable (it embeds continuously into
`ℝ`). -/
theorem closedIntervalTwoPoints_linearlyOrderable :
    ∃ o : LinearOrder IntervalTwoPoints.Space,
      @OrderTopology IntervalTwoPoints.Space _ o.toPreorder :=
  linearlyOrderable_of_compact_continuous_injective
    IntervalTwoPoints.continuous_firstMap IntervalTwoPoints.firstMap_injective

/-- The disjoint sum of two closed intervals is linearly orderable. -/
theorem twoClosedIntervals_linearlyOrderable :
    ∃ o : LinearOrder (unitInterval ⊕ unitInterval),
      @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder := by
  let f : unitInterval ⊕ unitInterval → ℝ :=
    Sum.elim (fun x ↦ (x : ℝ)) (fun x ↦ (x : ℝ) + 2)
  have hf_cont : Continuous f :=
    continuous_sum_dom.2 ⟨continuous_subtypeVal, continuous_subtypeVal.add_const 2⟩
  have hf_inj : Injective f := by
    rintro (x | x) (y | y) h
    · exact congrArg Sum.inl (Subtype.ext h)
    · exfalso; dsimp only [f, Sum.elim_inl, Sum.elim_inr] at h
      linarith [x.property.2, y.property.1]
    · exfalso; dsimp only [f, Sum.elim_inl, Sum.elim_inr] at h
      linarith [x.property.1, y.property.2]
    · exact congrArg Sum.inr (Subtype.ext (by
        dsimp only [f, Sum.elim_inr] at h; linarith))
  exact linearlyOrderable_of_compact_continuous_injective hf_cont hf_inj

/-- The disjoint sum of three closed intervals is linearly orderable. -/
theorem threeClosedIntervals_linearlyOrderable :
    ∃ o : LinearOrder ((unitInterval ⊕ unitInterval) ⊕ unitInterval),
      @OrderTopology ((unitInterval ⊕ unitInterval) ⊕ unitInterval) _ o.toPreorder := by
  let f : (unitInterval ⊕ unitInterval) ⊕ unitInterval → ℝ :=
    Sum.elim (Sum.elim (fun x ↦ (x : ℝ)) (fun x ↦ (x : ℝ) + 2)) (fun x ↦ (x : ℝ) + 4)
  have hf_cont : Continuous f :=
    continuous_sum_dom.2
      ⟨continuous_sum_dom.2 ⟨continuous_subtypeVal, continuous_subtypeVal.add_const 2⟩,
        continuous_subtypeVal.add_const 4⟩
  have hf_inj : Injective f := by
    rintro ((x | x) | x) ((y | y) | y) h
    · exact congrArg (Sum.inl ∘ Sum.inl) (Subtype.ext h)
    · exfalso; dsimp only [f, Sum.elim_inl, Sum.elim_inr] at h
      linarith [x.property.2, y.property.1]
    · exfalso; dsimp only [f, Sum.elim_inl, Sum.elim_inr] at h
      linarith [x.property.2, y.property.1]
    · exfalso; dsimp only [f, Sum.elim_inl, Sum.elim_inr] at h
      linarith [x.property.1, y.property.2]
    · exact congrArg (Sum.inl ∘ Sum.inr) (Subtype.ext (by
        dsimp only [f, Sum.elim_inl, Sum.elim_inr] at h; linarith))
    · exfalso; dsimp only [f, Sum.elim_inl, Sum.elim_inr] at h
      linarith [x.property.2, y.property.1]
    · exfalso; dsimp only [f, Sum.elim_inl, Sum.elim_inr] at h
      linarith [x.property.1, y.property.2]
    · exfalso; dsimp only [f, Sum.elim_inl, Sum.elim_inr] at h
      linarith [x.property.1, y.property.2]
    · exact congrArg Sum.inr (Subtype.ext (by
        dsimp only [f, Sum.elim_inr] at h; linarith))
  exact linearlyOrderable_of_compact_continuous_injective hf_cont hf_inj

end TopologyByExample.CompactHausdorff

end

end _Consolidated_002
