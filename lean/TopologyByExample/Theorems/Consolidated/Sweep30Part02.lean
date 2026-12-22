/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.OmegaOneTimesSuccessor
public import TopologyByExample.Spaces.TinyBundle004
public import TopologyByExample.Theorems.RightOrderOmegaOneTail
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.Sweep30Part02`

Consolidated from 3 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Sweep30E1Ops.lean
section _Consolidated_001

/-!
# Shared operator and transfer lemmas for SWEEP30 E1

Small transfer lemmas for products with the Sierpiński space `Prop` and the two-point indiscrete
space, general products, `WedgeAt`, `RightOrderOmegaOneTail`, attaching a single open point to a
basepoint (`AttachOpenPoint`), and wedging `LeftRay` at its bottom point onto a T₁ space.
The `IndiscreteBool` abbreviation and `not_t0Space_prod_indiscreteBool` duplicate lemmas pending
in pull request #358 (same contributor). Short arguments; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep30E1

open Set Filter Topology TopologicalSpace TopologyByExample

/-! ### Products with the two-point indiscrete space -/

/-- The two-point indiscrete space (duplicates a definition from pull request #358,
same contributor). -/
abbrev IndiscreteBool : Type := WithTopology Bool ⊤

/-- A product with the two-point indiscrete space is not T₀ (duplicates a lemma pending in pull
request #358, same contributor). -/
theorem not_t0Space_prod_indiscreteBool {X : Type*} [TopologicalSpace X] [Nonempty X] :
    ¬T0Space (X × IndiscreteBool) := fun h ↦
  IndiscreteTopology.not_t0Space (X := IndiscreteBool) (t0Space_prod_iff.1 h).2

/-! ### General product compactness transfer lemmas -/

section ProdCompact

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A product of a countably compact space with a compact space is countably compact: by the tube
lemma, any countable open cover reduces to a countable open cover of the first factor. -/
theorem countablyCompactSpace_prod_of_compactSpace_right [CountablyCompactSpace X]
    [CompactSpace Y] : CountablyCompactSpace (X × Y) := by
  refine ⟨isCountablyCompact_iff_countable_open_cover'.2 fun U hUo hcov ↦ ?_⟩
  have htube : ∀ x : X, ∃ (F : Finset ℕ) (V : Set X),
      IsOpen V ∧ x ∈ V ∧ V ×ˢ (univ : Set Y) ⊆ ⋃ i ∈ F, U i := by
    intro x
    have hc : IsCompact ({x} ×ˢ (univ : Set Y)) := isCompact_singleton.prod isCompact_univ
    obtain ⟨F, hF⟩ := hc.elim_finite_subcover U hUo fun p _ ↦ hcov (mem_univ p)
    have hopen : IsOpen (⋃ i ∈ F, U i) := isOpen_biUnion fun i _ ↦ hUo i
    obtain ⟨V, W, hVo, _, hxV, hW, hVW⟩ :=
      generalized_tube_lemma isCompact_singleton isCompact_univ hopen hF
    exact ⟨F, V, hVo, hxV rfl, (prod_mono_right hW).trans hVW⟩
  choose F V hVo hxV hFV using htube
  let W : Finset ℕ → Set X := fun s ↦ ⋃ (x : X) (_ : F x = s), V x
  have hWo : ∀ s : Finset ℕ, IsOpen (W s) := fun s ↦
    isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦ hVo x
  have hWcov : (univ : Set X) ⊆ ⋃ s : Finset ℕ, W s := fun x _ ↦
    mem_iUnion.2 ⟨F x, mem_iUnion₂.2 ⟨x, rfl, hxV x⟩⟩
  have hcc : IsCountablyCompact (univ : Set X) := CountablyCompactSpace.isCountablyCompact_univ
  obtain ⟨S, -, hSfin, hS⟩ := hcc.elim_finite_subcover_image (b := (univ : Set (Finset ℕ)))
    (Set.to_countable _) (fun s _ ↦ hWo s) (by simpa using hWcov)
  refine ⟨(hSfin.toFinset.biUnion id : Set ℕ), Finset.finite_toSet _, fun ⟨x, y⟩ _ ↦ ?_⟩
  obtain ⟨s, hsS, hxW⟩ := mem_iUnion₂.1 (hS (mem_univ x))
  obtain ⟨x', hx'F, hxV'⟩ := mem_iUnion₂.1 hxW
  have hxy : (x, y) ∈ ⋃ i ∈ F x', U i := hFV x' ⟨hxV', mem_univ y⟩
  obtain ⟨i, hiF, hiU⟩ := mem_iUnion₂.1 hxy
  rw [hx'F] at hiF
  exact mem_iUnion₂.2
    ⟨i, Finset.mem_coe.2 (Finset.mem_biUnion.2 ⟨s, hSfin.mem_toFinset.2 hsS, hiF⟩), hiU⟩

/-- A product of a compact space with a countably compact space is countably compact. -/
theorem countablyCompactSpace_prod_of_compactSpace_left [CompactSpace X]
    [CountablyCompactSpace Y] : CountablyCompactSpace (X × Y) := by
  have : CountablyCompactSpace (Y × X) := countablyCompactSpace_prod_of_compactSpace_right
  have hc : IsCountablyCompact (univ : Set (Y × X)) :=
    CountablyCompactSpace.isCountablyCompact_univ
  have himg := hc.image (Homeomorph.prodComm Y X).continuous
  rw [Set.image_univ, (Homeomorph.prodComm Y X).surjective.range_eq] at himg
  exact isCountablyCompact_univ_iff.1 himg

/-- If `X × Y` is countably compact and `Y` is nonempty, then `X` is countably compact. -/
theorem countablyCompactSpace_of_prod_left [Nonempty Y] [CountablyCompactSpace (X × Y)] :
    CountablyCompactSpace X := by
  have hc : IsCountablyCompact (univ : Set (X × Y)) :=
    CountablyCompactSpace.isCountablyCompact_univ
  have himg := hc.image continuous_fst
  rw [Set.image_univ, Prod.fst_surjective.range_eq] at himg
  exact isCountablyCompact_univ_iff.1 himg

/-- If `X × Y` is countably compact and `X` is nonempty, then `Y` is countably compact. -/
theorem countablyCompactSpace_of_prod_right [Nonempty X] [CountablyCompactSpace (X × Y)] :
    CountablyCompactSpace Y := by
  have hc : IsCountablyCompact (univ : Set (X × Y)) :=
    CountablyCompactSpace.isCountablyCompact_univ
  have himg := hc.image continuous_snd
  rw [Set.image_univ, Prod.snd_surjective.range_eq] at himg
  exact isCountablyCompact_univ_iff.1 himg

/-- If `X × Y` is sequentially compact and `Y` is nonempty, then `X` is sequentially compact. -/
theorem seqCompactSpace_of_prod_left [Nonempty Y] [SeqCompactSpace (X × Y)] :
    SeqCompactSpace X := by
  have h : IsSeqCompact (range (Prod.fst : X × Y → X)) :=
    IsSeqCompact.range continuous_fst.seqContinuous
  rw [Prod.fst_surjective.range_eq] at h
  exact ⟨h⟩

/-- If `X × Y` is sequentially compact and `X` is nonempty, then `Y` is sequentially compact. -/
theorem seqCompactSpace_of_prod_right [Nonempty X] [SeqCompactSpace (X × Y)] :
    SeqCompactSpace Y := by
  have h : IsSeqCompact (range (Prod.snd : X × Y → Y)) :=
    IsSeqCompact.range continuous_snd.seqContinuous
  rw [Prod.snd_surjective.range_eq] at h
  exact ⟨h⟩

/-- The product of a compact Hausdorff space with `ℝ` is normal (being regular and Lindelöf). -/
theorem normalSpace_prod_real_of_compact_t2 [CompactSpace X] [T2Space X] :
    NormalSpace (X × ℝ) := by
  have : RegularSpace (X × ℝ) := inferInstance
  have : SigmaCompactSpace (X × ℝ) := inferInstance
  have : LindelofSpace (X × ℝ) := inferInstance
  exact inferInstance

end ProdCompact

/-! ### Products with the Sierpiński space `Prop` -/

section ProdSierpinski

variable {X : Type*} [TopologicalSpace X]

/-- Every point of `Prop` specializes to `False`. -/
private theorem prop_specializes_false (p : Prop) : p ⤳ False := by
  by_cases hp : p
  · rw [eq_true hp]; exact Sierpinski.true_specializes False
  · rw [eq_false hp]

/-- The product of a normal space with the Sierpiński space `Prop` is normal: every closed set in
`X × Prop` is determined on `X × {False}` because `(x, p) ⤳ (x, False)`. -/
theorem normalSpace_prod_prop [NormalSpace X] : NormalSpace (X × Prop) := by
  refine ⟨fun s t hs ht hst ↦ ?_⟩
  let s₀ : Set X := {x | (x, False) ∈ s}
  let t₀ : Set X := {x | (x, False) ∈ t}
  have hs₀ : IsClosed s₀ := hs.preimage (continuous_id.prodMk continuous_const)
  have ht₀ : IsClosed t₀ := ht.preimage (continuous_id.prodMk continuous_const)
  have hdisj : Disjoint s₀ t₀ := Set.disjoint_left.2 fun x hx₁ hx₂ ↦
    Set.disjoint_left.1 hst hx₁ hx₂
  obtain ⟨u, v, hu, hv, hsu, htv, huv⟩ := normal_separation hs₀ ht₀ hdisj
  refine ⟨u ×ˢ univ, v ×ˢ univ, hu.prod isOpen_univ, hv.prod isOpen_univ, ?_, ?_, ?_⟩
  · rintro ⟨x, p⟩ hxp
    refine ⟨hsu ?_, trivial⟩
    have hsp : (x, p) ⤳ (x, False) :=
      specializes_prod.2 ⟨specializes_rfl, prop_specializes_false p⟩
    exact hsp.mem_closed hs hxp
  · rintro ⟨x, p⟩ hxp
    refine ⟨htv ?_, trivial⟩
    have hsp : (x, p) ⤳ (x, False) :=
      specializes_prod.2 ⟨specializes_rfl, prop_specializes_false p⟩
    exact hsp.mem_closed ht hxp
  · exact Set.disjoint_left.2 fun ⟨x, _⟩ ⟨hx₁, _⟩ ⟨hx₂, _⟩ ↦ Set.disjoint_left.1 huv hx₁ hx₂

/-- If `X` has a point `x` and a set `s` with `x ∈ closure s` and `Disjoint (closure {x}) s`,
then `X × Prop` is not completely normal. -/
theorem not_completelyNormalSpace_prod_prop_of_mem_closure_disjoint
    {x : X} {s : Set X} (hx : x ∈ closure s) (hd : Disjoint (closure ({x} : Set X)) s) :
    ¬CompletelyNormalSpace (X × Prop) := by
  intro hCN
  let A : Set (X × Prop) := {(x, True)}
  let B : Set (X × Prop) := s ×ˢ {False}
  have hAB : Disjoint (closure A) B := by
    rw [show A = {x} ×ˢ {True} by ext ⟨a, b⟩; simp [A], closure_prod_eq]
    exact Set.disjoint_left.2 fun ⟨a, _⟩ ⟨ha₁, _⟩ ⟨ha₂, _⟩ ↦ Set.disjoint_left.1 hd ha₁ ha₂
  have hBA : Disjoint A (closure B) := by
    rw [closure_prod_eq]
    have hcf : closure ({False} : Set Prop) = {False} := by
      have hc : IsClosed ({False} : Set Prop) := by
        rw [← isOpen_compl_iff]
        have : ({False} : Set Prop)ᶜ = {True} := by
          ext p; by_cases hp : p <;> simp [hp]
        rw [this]
        exact isOpen_singleton_true
      exact hc.closure_eq
    rw [hcf]
    exact Set.disjoint_left.2 fun ⟨a, b⟩ hab ⟨_, hbf⟩ ↦ by
      simp only [A, mem_singleton_iff, Prod.mk.injEq] at hab
      simp only [mem_singleton_iff] at hbf
      exact true_ne_false (hab.2.symm.trans hbf)
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ :=
    separatedNhds_iff_disjoint.2 (hCN.completely_normal hAB hBA)
  have hxU : (x, True) ∈ U := hAU (mem_singleton _)
  obtain ⟨W, W', hWo, _, hxW, hTW', hWW'⟩ := isOpen_prod_iff.1 hUo x True hxU
  obtain ⟨y, hyW, hys⟩ := mem_closure_iff.1 hx W hWo hxW
  have hyBV : (y, False) ∈ V := hBV ⟨hys, rfl⟩
  have hsp : (y, True) ⤳ (y, False) :=
    specializes_prod.2 ⟨specializes_rfl, Sierpinski.true_specializes False⟩
  have hyTV : (y, True) ∈ V := hsp.mem_open hVo hyBV
  have hyTU : (y, True) ∈ U := hWW' ⟨hyW, hTW'⟩
  exact Set.disjoint_left.1 hUV hyTU hyTV

/-- If `X` is a non-discrete T₁ space, then `X × Prop` is not completely normal. -/
theorem not_completelyNormalSpace_prod_prop_of_t1_not_discrete [T1Space X]
    (h : ¬DiscreteTopology X) : ¬CompletelyNormalSpace (X × Prop) := by
  have hex : ∃ x : X, ¬IsOpen ({x} : Set X) := by
    by_contra hall
    push Not at hall
    exact h (discreteTopology_iff_isOpen_singleton.2 hall)
  obtain ⟨x, hx⟩ := hex
  have hcl : x ∈ closure ({x}ᶜ : Set X) := by
    rw [mem_closure_iff]
    intro U hUo hxU
    by_contra hempty
    rw [Set.not_nonempty_iff_eq_empty] at hempty
    have hsub : U = {x} := by
      ext y
      constructor
      · intro hy
        by_contra hyx
        exact Set.notMem_empty y (hempty ▸ ⟨hy, hyx⟩)
      · rintro rfl; exact hxU
    exact hx (hsub ▸ hUo)
  refine not_completelyNormalSpace_prod_prop_of_mem_closure_disjoint hcl ?_
  rw [isClosed_singleton.closure_eq]
  exact disjoint_compl_right

/-- If `X` is T₁, connected, and nontrivial, then `X × Prop` is not completely normal. -/
theorem not_completelyNormalSpace_prod_prop_of_t1_connected [T1Space X] [PreconnectedSpace X]
    [Nontrivial X] : ¬CompletelyNormalSpace (X × Prop) := by
  refine not_completelyNormalSpace_prod_prop_of_t1_not_discrete fun h ↦ ?_
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  have hcl : IsClopen ({x} : Set X) := ⟨isClosed_singleton, isOpen_discrete _⟩
  have heq : ({x} : Set X) = univ := hcl.eq_univ ⟨x, rfl⟩
  exact hxy (mem_singleton_iff.1 (heq ▸ mem_univ y)).symm

/-- `X × Prop` is not T₁ whenever `X` is nonempty. -/
theorem not_t1Space_prod_prop [Nonempty X] : ¬T1Space (X × Prop) := fun h ↦
  Sierpinski.not_t1Space (t1Space_prod_iff.1 h).2

/-- `X × Prop` is not regular whenever `X` is nonempty. -/
theorem not_regularSpace_prod_prop [Nonempty X] : ¬RegularSpace (X × Prop) := fun h ↦ by
  have : RegularSpace Prop := (regularSpace_prod_iff.1 h).2
  have : T2Space Prop := inferInstance
  exact Sierpinski.not_t2Space inferInstance

/-- `X × Prop` is not completely regular whenever `X` is nonempty. -/
theorem not_completelyRegularSpace_prod_prop [Nonempty X] :
    ¬CompletelyRegularSpace (X × Prop) := fun _ ↦
  not_regularSpace_prod_prop (X := X) inferInstance

end ProdSierpinski

/-! ### Extra compactness and countability transfer lemmas for `WedgeAt` -/

section WedgeAtExtra

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {x₀ : X} {y₀ : Y}

/-- The ranges of `WedgeAt.inl` and `WedgeAt.inr` cover `WedgeAt X Y x₀ y₀`. -/
private theorem wedgeAt_union_univ {X Y : Type*} {x₀ : X} {y₀ : Y} :
    (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' univ) ∪
      (WedgeAt.inr (x₀ := x₀) (y₀ := y₀) '' univ) = univ := by
  ext z
  cases z with
  | glue => exact ⟨fun _ ↦ trivial, fun _ ↦ Or.inl ⟨x₀, trivial, WedgeAt.inl_base⟩⟩
  | left x => exact ⟨fun _ ↦ trivial, fun _ ↦ Or.inl ⟨x.val, trivial, WedgeAt.inl_of_ne x.property⟩⟩
  | right y =>
    exact ⟨fun _ ↦ trivial, fun _ ↦ Or.inr ⟨y.val, trivial, WedgeAt.inr_of_ne y.property⟩⟩

/-- A wedge of two countably compact spaces is countably compact. -/
theorem wedgeAt_countablyCompactSpace [CountablyCompactSpace X] [CountablyCompactSpace Y] :
    CountablyCompactSpace (WedgeAt X Y x₀ y₀) := by
  have hX : IsCountablyCompact (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' (univ : Set X)) :=
    CountablyCompactSpace.isCountablyCompact_univ.image WedgeAt.continuous_inl
  have hY : IsCountablyCompact (WedgeAt.inr (x₀ := x₀) (y₀ := y₀) '' (univ : Set Y)) :=
    CountablyCompactSpace.isCountablyCompact_univ.image WedgeAt.continuous_inr
  rw [← isCountablyCompact_univ_iff, ← wedgeAt_union_univ (x₀ := x₀) (y₀ := y₀)]
  exact hX.union hY

/-- A wedge of two sequentially compact spaces is sequentially compact. -/
theorem wedgeAt_seqCompactSpace [SeqCompactSpace X] [SeqCompactSpace Y] :
    SeqCompactSpace (WedgeAt X Y x₀ y₀) := by
  have hX : IsSeqCompact (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' (univ : Set X)) :=
    isSeqCompact_univ.image WedgeAt.continuous_inl.seqContinuous
  have hY : IsSeqCompact (WedgeAt.inr (x₀ := x₀) (y₀ := y₀) '' (univ : Set Y)) :=
    isSeqCompact_univ.image WedgeAt.continuous_inr.seqContinuous
  refine ⟨?_⟩
  rw [← wedgeAt_union_univ (x₀ := x₀) (y₀ := y₀)]
  exact IsSeqCompact.union hX hY

/-- A wedge of two weakly locally compact spaces at closed points is weakly locally compact. -/
theorem wedgeAt_weaklyLocallyCompactSpace (hx₀ : IsClosed ({x₀} : Set X))
    (hy₀ : IsClosed ({y₀} : Set Y))
    [WeaklyLocallyCompactSpace X] [WeaklyLocallyCompactSpace Y] :
    WeaklyLocallyCompactSpace (WedgeAt X Y x₀ y₀) := by
  refine ⟨fun z ↦ ?_⟩
  cases z with
  | glue =>
    obtain ⟨Kx, hKxc, hKxnhds⟩ := exists_compact_mem_nhds x₀
    obtain ⟨Ky, hKyc, hKynhds⟩ := exists_compact_mem_nhds y₀
    refine ⟨WedgeAt.inl '' Kx ∪ WedgeAt.inr '' Ky,
      (hKxc.image WedgeAt.continuous_inl).union (hKyc.image WedgeAt.continuous_inr), ?_⟩
    obtain ⟨Ux, hUxK, hUxo, hxUx⟩ := mem_nhds_iff.1 hKxnhds
    obtain ⟨Uy, hUyK, hUyo, hyUy⟩ := mem_nhds_iff.1 hKynhds
    refine mem_nhds_iff.2 ⟨WedgeAt.inl '' Ux ∪ WedgeAt.inr '' Uy,
      union_subset_union (image_mono hUxK) (image_mono hUyK), ?_,
      Or.inl ⟨x₀, hxUx, WedgeAt.inl_base⟩⟩
    rw [WedgeAt.isOpen_iff]
    refine ⟨?_, ?_⟩
    · have : WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ⁻¹'
          (WedgeAt.inl '' Ux ∪ WedgeAt.inr '' Uy) = Ux := by
        ext x
        simp only [mem_preimage, mem_union, mem_image, WedgeAt.inl_injective.eq_iff,
          exists_eq_right]
        constructor
        · rintro (h | ⟨y, _, h⟩)
          · exact h
          · rw [(WedgeAt.inl_eq_inr_iff.1 h.symm).1]; exact hxUx
        · exact Or.inl
      rw [this]; exact hUxo
    · have : WedgeAt.inr (x₀ := x₀) (y₀ := y₀) ⁻¹'
          (WedgeAt.inl '' Ux ∪ WedgeAt.inr '' Uy) = Uy := by
        ext y
        simp only [mem_preimage, mem_union, mem_image, WedgeAt.inr_injective.eq_iff,
          exists_eq_right]
        constructor
        · rintro (⟨x, _, h⟩ | h)
          · rw [(WedgeAt.inl_eq_inr_iff.1 h).2]; exact hyUy
          · exact h
        · exact Or.inr
      rw [this]; exact hUyo
  | left x =>
    obtain ⟨Kx, hKxc, hKxnhds⟩ := exists_compact_mem_nhds x.val
    refine ⟨WedgeAt.inl '' Kx, hKxc.image WedgeAt.continuous_inl, ?_⟩
    obtain ⟨Ux, hUxK, hUxo, hxUx⟩ := mem_nhds_iff.1 hKxnhds
    let U : Set X := Ux \ {x₀}
    have hUo : IsOpen U := hUxo.sdiff hx₀
    have hxU : x.val ∈ U := ⟨hxUx, x.property⟩
    refine mem_nhds_iff.2 ⟨WedgeAt.inl '' U, image_mono (sdiff_subset.trans hUxK), ?_,
      ⟨x.val, hxU, WedgeAt.inl_of_ne x.property⟩⟩
    rw [WedgeAt.isOpen_iff]
    refine ⟨?_, ?_⟩
    · rw [preimage_image_eq _ WedgeAt.inl_injective]; exact hUo
    · have : WedgeAt.inr (x₀ := x₀) (y₀ := y₀) ⁻¹' (WedgeAt.inl '' U) = ∅ := by
        ext y
        simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
        intro a ha h
        exact ha.2 (WedgeAt.inl_eq_inr_iff.1 h).1
      rw [this]; exact isOpen_empty
  | right y =>
    obtain ⟨Ky, hKyc, hKynhds⟩ := exists_compact_mem_nhds y.val
    refine ⟨WedgeAt.inr '' Ky, hKyc.image WedgeAt.continuous_inr, ?_⟩
    obtain ⟨Uy, hUyK, hUyo, hyUy⟩ := mem_nhds_iff.1 hKynhds
    let U : Set Y := Uy \ {y₀}
    have hUo : IsOpen U := hUyo.sdiff hy₀
    have hyU : y.val ∈ U := ⟨hyUy, y.property⟩
    refine mem_nhds_iff.2 ⟨WedgeAt.inr '' U, image_mono (sdiff_subset.trans hUyK), ?_,
      ⟨y.val, hyU, WedgeAt.inr_of_ne y.property⟩⟩
    rw [WedgeAt.isOpen_iff]
    refine ⟨?_, ?_⟩
    · have : WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ⁻¹' (WedgeAt.inr '' U) = ∅ := by
        ext x
        simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
        intro b hb h
        exact hb.2 (WedgeAt.inl_eq_inr_iff.1 h.symm).2
      rw [this]; exact isOpen_empty
    · rw [preimage_image_eq _ WedgeAt.inr_injective]; exact hUo

/-- If `WedgeAt X Y x₀ y₀` is compact, then `X` is compact. -/
theorem wedgeAt_compactSpace_left [CompactSpace (WedgeAt X Y x₀ y₀)] : CompactSpace X := by
  have h := isCompact_univ.image (WedgeAt.continuous_retractLeft (x₀ := x₀) (y₀ := y₀))
  have hsurj : Function.Surjective (WedgeAt.retractLeft (x₀ := x₀) (y₀ := y₀)) :=
    fun x ↦ ⟨WedgeAt.inl x, WedgeAt.retractLeft_inl x⟩
  rw [image_univ, hsurj.range_eq] at h
  exact ⟨h⟩

/-- If `WedgeAt X Y x₀ y₀` is compact, then `Y` is compact. -/
theorem wedgeAt_compactSpace_right [CompactSpace (WedgeAt X Y x₀ y₀)] : CompactSpace Y := by
  have h := isCompact_univ.image (WedgeAt.continuous_retractRight (x₀ := x₀) (y₀ := y₀))
  have hsurj : Function.Surjective (WedgeAt.retractRight (x₀ := x₀) (y₀ := y₀)) :=
    fun y ↦ ⟨WedgeAt.inr y, WedgeAt.retractRight_inr y⟩
  rw [image_univ, hsurj.range_eq] at h
  exact ⟨h⟩

/-- If `WedgeAt X Y x₀ y₀` is Lindelöf, then `X` is Lindelöf. -/
theorem wedgeAt_lindelofSpace_left [LindelofSpace (WedgeAt X Y x₀ y₀)] : LindelofSpace X := by
  have h := isLindelof_univ.image (WedgeAt.continuous_retractLeft (x₀ := x₀) (y₀ := y₀))
  have hsurj : Function.Surjective (WedgeAt.retractLeft (x₀ := x₀) (y₀ := y₀)) :=
    fun x ↦ ⟨WedgeAt.inl x, WedgeAt.retractLeft_inl x⟩
  rw [image_univ, hsurj.range_eq] at h
  exact isLindelof_univ_iff.1 h

/-- If `WedgeAt X Y x₀ y₀` is Lindelöf, then `Y` is Lindelöf. -/
theorem wedgeAt_lindelofSpace_right [LindelofSpace (WedgeAt X Y x₀ y₀)] : LindelofSpace Y := by
  have h := isLindelof_univ.image (WedgeAt.continuous_retractRight (x₀ := x₀) (y₀ := y₀))
  have hsurj : Function.Surjective (WedgeAt.retractRight (x₀ := x₀) (y₀ := y₀)) :=
    fun y ↦ ⟨WedgeAt.inr y, WedgeAt.retractRight_inr y⟩
  rw [image_univ, hsurj.range_eq] at h
  exact isLindelof_univ_iff.1 h

/-- If `WedgeAt X Y x₀ y₀` is countably compact, then `X` is countably compact. -/
theorem wedgeAt_countablyCompactSpace_left [CountablyCompactSpace (WedgeAt X Y x₀ y₀)] :
    CountablyCompactSpace X := by
  have h := CountablyCompactSpace.isCountablyCompact_univ.image
    (WedgeAt.continuous_retractLeft (x₀ := x₀) (y₀ := y₀))
  have hsurj : Function.Surjective (WedgeAt.retractLeft (x₀ := x₀) (y₀ := y₀)) :=
    fun x ↦ ⟨WedgeAt.inl x, WedgeAt.retractLeft_inl x⟩
  rw [image_univ, hsurj.range_eq] at h
  exact isCountablyCompact_univ_iff.1 h

/-- If `WedgeAt X Y x₀ y₀` is countably compact, then `Y` is countably compact. -/
theorem wedgeAt_countablyCompactSpace_right [CountablyCompactSpace (WedgeAt X Y x₀ y₀)] :
    CountablyCompactSpace Y := by
  have h := CountablyCompactSpace.isCountablyCompact_univ.image
    (WedgeAt.continuous_retractRight (x₀ := x₀) (y₀ := y₀))
  have hsurj : Function.Surjective (WedgeAt.retractRight (x₀ := x₀) (y₀ := y₀)) :=
    fun y ↦ ⟨WedgeAt.inr y, WedgeAt.retractRight_inr y⟩
  rw [image_univ, hsurj.range_eq] at h
  exact isCountablyCompact_univ_iff.1 h

/-- If `WedgeAt X Y x₀ y₀` is sequentially compact, then `X` is sequentially compact. -/
theorem wedgeAt_seqCompactSpace_left [SeqCompactSpace (WedgeAt X Y x₀ y₀)] :
    SeqCompactSpace X := by
  have h := IsSeqCompact.range
    (WedgeAt.continuous_retractLeft (x₀ := x₀) (y₀ := y₀)).seqContinuous
  have hsurj : Function.Surjective (WedgeAt.retractLeft (x₀ := x₀) (y₀ := y₀)) :=
    fun x ↦ ⟨WedgeAt.inl x, WedgeAt.retractLeft_inl x⟩
  rw [hsurj.range_eq] at h
  exact ⟨h⟩

/-- If `WedgeAt X Y x₀ y₀` is sequentially compact, then `Y` is sequentially compact. -/
theorem wedgeAt_seqCompactSpace_right [SeqCompactSpace (WedgeAt X Y x₀ y₀)] :
    SeqCompactSpace Y := by
  have h := IsSeqCompact.range
    (WedgeAt.continuous_retractRight (x₀ := x₀) (y₀ := y₀)).seqContinuous
  have hsurj : Function.Surjective (WedgeAt.retractRight (x₀ := x₀) (y₀ := y₀)) :=
    fun y ↦ ⟨WedgeAt.inr y, WedgeAt.retractRight_inr y⟩
  rw [hsurj.range_eq] at h
  exact ⟨h⟩

/-- If `WedgeAt X Y x₀ y₀` is first countable and `{y₀}` is closed, then `X` is first countable. -/
theorem wedgeAt_firstCountableTopology_left (hy₀ : IsClosed ({y₀} : Set Y))
    [FirstCountableTopology (WedgeAt X Y x₀ y₀)] : FirstCountableTopology X :=
  (WedgeAt.isClosedEmbedding_inl (x₀ := x₀) hy₀).isEmbedding.firstCountableTopology

/-- If `WedgeAt X Y x₀ y₀` is first countable and `{x₀}` is closed, then `Y` is first countable. -/
theorem wedgeAt_firstCountableTopology_right (hx₀ : IsClosed ({x₀} : Set X))
    [FirstCountableTopology (WedgeAt X Y x₀ y₀)] : FirstCountableTopology Y :=
  (WedgeAt.isClosedEmbedding_inr (y₀ := y₀) hx₀).isEmbedding.firstCountableTopology

end WedgeAtExtra

/-! ### Extra transfer lemmas for `RightOrderOmegaOneTail` -/

section RightOrderTailExtra

variable {X : Type*} [TopologicalSpace X]

/-- If `X` is separable and nonempty, then `RightOrderOmegaOneTail X` is separable. -/
theorem rot_separableSpace_of_nonempty [Nonempty X] [SeparableSpace X] :
    SeparableSpace (RightOrderOmegaOneTail X) := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  refine ⟨RightOrderOmegaOneTail.inl '' D, hDc.image _, ?_⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  rcases hUne with ⟨x | α, hx⟩
  · have hopen : IsOpen (RightOrderOmegaOneTail.inl ⁻¹' U) :=
      hUo.preimage RightOrderOmegaOneTail.continuous_inl
    obtain ⟨d, hdU, hdD⟩ := dense_iff_inter_open.1 hDd _ hopen ⟨x, hx⟩
    exact ⟨RightOrderOmegaOneTail.inl d, hdU, mem_image_of_mem _ hdD⟩
  · have hsub : range (RightOrderOmegaOneTail.inl : X → RightOrderOmegaOneTail X) ⊆ U := by
      rintro _ ⟨x, rfl⟩
      exact (RightOrderOmegaOneTail.specializes_inl_inr x α).mem_open hUo hx
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨d, _, hdD⟩ := dense_iff_inter_open.1 hDd univ isOpen_univ ⟨x, trivial⟩
    exact ⟨RightOrderOmegaOneTail.inl d, hsub ⟨d, rfl⟩, mem_image_of_mem _ hdD⟩

/-- If `X` is compact, then `RightOrderOmegaOneTail X` is weakly locally compact: `upTo α` is a
compact open neighbourhood of `inr α`, and `inl '' univ` is a compact open neighbourhood of every
`inl x`. -/
theorem rot_weaklyLocallyCompactSpace_of_compact [CompactSpace X] :
    WeaklyLocallyCompactSpace (RightOrderOmegaOneTail X) := by
  refine ⟨fun z ↦ ?_⟩
  cases z with
  | inl x =>
    refine ⟨range RightOrderOmegaOneTail.inl, ?_, ?_⟩
    · rw [← image_univ]
      exact isCompact_univ.image RightOrderOmegaOneTail.continuous_inl
    · exact RightOrderOmegaOneTail.isOpenEmbedding_inl.isOpen_range.mem_nhds ⟨x, rfl⟩
  | inr α =>
    have hmem : RightOrderOmegaOneTail.inr α ∈ RightOrderOmegaOneTail.upTo (X := X) α := by
      change α ≤ α; exact le_rfl
    refine ⟨RightOrderOmegaOneTail.upTo α, ?_, (RightOrderOmegaOneTail.isOpen_upTo α).mem_nhds hmem⟩
    rw [isCompact_iff_finite_subcover]
    intro ι U hUo hcov
    have hα : RightOrderOmegaOneTail.inr α ∈ ⋃ i, U i := hcov hmem
    obtain ⟨i, hi⟩ := mem_iUnion.1 hα
    refine ⟨{i}, fun w hw ↦ mem_iUnion₂.2 ⟨i, Finset.mem_singleton_self i, ?_⟩⟩
    cases w with
    | inl x => exact (RightOrderOmegaOneTail.specializes_inl_inr x α).mem_open (hUo i) hi
    | inr β =>
      have hβα : β ≤ α := hw
      exact (RightOrderOmegaOneTail.specializes_inr_inr hβα).mem_open (hUo i) hi

/-- If `X` is not first countable, then `RightOrderOmegaOneTail X` is not first countable. -/
theorem rot_not_firstCountableTopology (h : ¬FirstCountableTopology X) :
    ¬FirstCountableTopology (RightOrderOmegaOneTail X) := fun _ ↦
  h RightOrderOmegaOneTail.isOpenEmbedding_inl.isEmbedding.firstCountableTopology

end RightOrderTailExtra

/-! ### Attaching a single open point to a basepoint (`AttachOpenPoint`) -/

/-- `AttachOpenPoint B b₀` is the subspace `(B × {False}) ∪ {(b₀, True)}` of `B × Prop`, obtained
by attaching a single open point whose closure is `{openPt, base b₀}` to `b₀`. -/
def AttachOpenPoint (B : Type*) (b₀ : B) : Type _ :=
  ↥({p : B × Prop | p.snd = False ∨ p.fst = b₀} : Set (B × Prop))

namespace AttachOpenPoint

variable {B : Type*} {b₀ : B}

instance [TopologicalSpace B] : TopologicalSpace (AttachOpenPoint B b₀) :=
  inferInstanceAs (TopologicalSpace ↥({p : B × Prop | p.snd = False ∨ p.fst = b₀} : Set (B × Prop)))

/-- The embedded base space `B` inside `AttachOpenPoint B b₀`. -/
def base (b : B) : AttachOpenPoint B b₀ := ⟨(b, False), Or.inl rfl⟩

/-- The attached open point `(b₀, True)`. -/
def openPt : AttachOpenPoint B b₀ := ⟨(b₀, True), Or.inr rfl⟩

/-- The retraction `AttachOpenPoint B b₀ → B` forgetting the `Prop` coordinate. -/
def retract : AttachOpenPoint B b₀ → B := fun p ↦ p.val.fst

/-- `base` is continuous. -/
theorem continuous_base [TopologicalSpace B] : Continuous (base (b₀ := b₀)) :=
  Continuous.subtype_mk (continuous_id.prodMk continuous_const) _

/-- `retract` is continuous. -/
theorem continuous_retract [TopologicalSpace B] : Continuous (retract (b₀ := b₀)) :=
  continuous_fst.comp continuous_subtypeVal

/-- `retract` is surjective. -/
theorem retract_surjective : Function.Surjective (retract (b₀ := b₀)) :=
  fun b ↦ ⟨base b, rfl⟩

/-- `base` is a closed embedding. -/
theorem isClosedEmbedding_base [TopologicalSpace B] :
    IsClosedEmbedding (base (b₀ := b₀)) := by
  have hind : IsInducing (base (b₀ := b₀)) := by
    have h1 : IsInducing (Subtype.val ∘ base (b₀ := b₀)) :=
      (isEmbedding_prodMkLeft (X := B) False).isInducing
    exact (IsInducing.subtypeVal.of_comp_iff (f := base (b₀ := b₀))).1 h1
  have hinj : Function.Injective (base (b₀ := b₀)) := fun _ _ h ↦
    congrArg retract h
  refine ⟨⟨hind, hinj⟩, ?_⟩
  have hr : range (base (b₀ := b₀)) =
      Subtype.val ⁻¹' (Prod.snd ⁻¹' ({False} : Set Prop)) := by
    ext ⟨⟨b, p⟩, hp⟩
    constructor
    · rintro ⟨a, ha⟩
      exact (congrArg (fun q : AttachOpenPoint B b₀ ↦ q.val.snd) ha).symm
    · intro hpf
      exact ⟨b, Subtype.ext (Prod.ext rfl hpf.symm)⟩
  rw [hr]
  have hcf : IsClosed ({False} : Set Prop) := by
    rw [← isOpen_compl_iff]
    have : ({False} : Set Prop)ᶜ = {True} := by ext p; by_cases hp : p <;> simp [hp]
    rw [this]; exact isOpen_singleton_true
  exact (hcf.preimage continuous_snd).preimage continuous_subtypeVal

/-- The attached open point specializes to `base b₀`. -/
theorem openPt_specializes_base [TopologicalSpace B] :
    (openPt (b₀ := b₀)) ⤳ base b₀ := by
  rw [specializes_iff_forall_open]
  intro U hUo hbase
  obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hUo
  exact (specializes_prod.2 ⟨specializes_rfl, Sierpinski.true_specializes False⟩).mem_open hVo hbase

/-- The singleton `{openPt}` is open in `AttachOpenPoint B b₀`. -/
theorem isOpen_singleton_openPt [TopologicalSpace B] :
    IsOpen ({openPt (b₀ := b₀)} : Set (AttachOpenPoint B b₀)) := by
  have h : ({openPt (b₀ := b₀)} : Set (AttachOpenPoint B b₀)) =
      Subtype.val ⁻¹' (univ ×ˢ ({True} : Set Prop)) := by
    ext ⟨⟨b, p⟩, hp⟩
    constructor
    · intro heq
      have hp' : p = True := congrArg (fun q : AttachOpenPoint B b₀ ↦ q.val.snd) heq
      exact ⟨trivial, hp'⟩
    · rintro ⟨_, hpt⟩
      have hp' : p = True := hpt
      rcases hp with hf | rfl
      · exact absurd (hp'.symm.trans hf) true_ne_false
      · exact Subtype.ext (Prod.ext rfl hp')
  rw [h]
  exact (isOpen_univ.prod isOpen_singleton_true).preimage continuous_subtypeVal

/-- `AttachOpenPoint B b₀` is not regular: `openPt` specializes to `base b₀` while `{openPt}` is
open and `base b₀ ≠ openPt`. -/
theorem not_regularSpace [TopologicalSpace B] :
    ¬RegularSpace (AttachOpenPoint B b₀) := fun _ ↦ by
  have hne : (openPt (b₀ := b₀)) ≠ base b₀ := fun h ↦
    true_ne_false (congrArg (fun p : AttachOpenPoint B b₀ ↦ p.val.snd) h)
  have hsym := (openPt_specializes_base (b₀ := b₀)).symm
  have hmem : (base b₀ : AttachOpenPoint B b₀) ∈ ({openPt (b₀ := b₀)} : Set _) :=
    hsym.mem_open isOpen_singleton_openPt rfl
  exact hne hmem.symm

/-- `AttachOpenPoint B b₀` is not completely regular. -/
theorem not_completelyRegularSpace [TopologicalSpace B] :
    ¬CompletelyRegularSpace (AttachOpenPoint B b₀) := fun _ ↦
  not_regularSpace (b₀ := b₀) inferInstance

/-- If `B` is T₁ and completely normal, then `AttachOpenPoint B b₀` is completely normal. -/
theorem completelyNormalSpace [TopologicalSpace B] [T1Space B] [CompletelyNormalSpace B] :
    CompletelyNormalSpace (AttachOpenPoint B b₀) := by
  refine ⟨fun s t hst hts ↦ separatedNhds_iff_disjoint.1 ?_⟩
  let s₀ : Set B := base ⁻¹' s
  let t₀ : Set B := base ⁻¹' t
  have hs₀t₀ : Disjoint (closure s₀) t₀ := by
    rw [Set.disjoint_left]
    intro b hbs hbt
    have hb : base b ∈ closure s :=
      (isClosedEmbedding_base (b₀ := b₀)).isEmbedding.continuous.closure_preimage_subset s hbs
    exact Set.disjoint_left.1 hst hb hbt
  have ht₀s₀ : Disjoint s₀ (closure t₀) := by
    rw [Set.disjoint_left]
    intro b hbs hbt
    have hb : base b ∈ closure t :=
      (isClosedEmbedding_base (b₀ := b₀)).isEmbedding.continuous.closure_preimage_subset t hbt
    exact Set.disjoint_left.1 hts hbs hb
  obtain ⟨u, v, hu, hv, hsu, htv, huv⟩ :=
    separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal hs₀t₀ ht₀s₀)
  have open_lift : ∀ (W : Set B), IsOpen W → b₀ ∉ W →
      IsOpen (base (b₀ := b₀) '' W) := fun W hWo hbW ↦ by
    have : base (b₀ := b₀) '' W = retract ⁻¹' W := by
      ext ⟨⟨b, p⟩, hp⟩
      constructor
      · rintro ⟨a, haW, hab⟩
        have hba : a = b := congrArg retract hab
        exact hba ▸ haW
      · intro hbW'
        rcases hp with hpf | hbb
        · exact ⟨b, hbW', Subtype.ext (Prod.ext rfl hpf.symm)⟩
        · exact absurd (hbb ▸ hbW') hbW
    rw [this]
    exact hWo.preimage continuous_retract
  have open_lift_with : ∀ (W : Set B), IsOpen W →
      IsOpen (base (b₀ := b₀) '' W ∪ {openPt (b₀ := b₀)}) := fun W hWo ↦ by
    have : base (b₀ := b₀) '' W ∪ {openPt (b₀ := b₀)} =
        retract ⁻¹' W ∪ {openPt (b₀ := b₀)} := by
      ext ⟨⟨b, p⟩, hp⟩
      constructor
      · rintro (⟨a, haW, hab⟩ | hpt)
        · have hba : a = b := congrArg retract hab
          exact Or.inl (hba ▸ haW)
        · exact Or.inr hpt
      · rintro (hbW | hpt)
        · rcases hp with hpf | hbb
          · exact Or.inl ⟨b, hbW, Subtype.ext (Prod.ext rfl hpf.symm)⟩
          · by_cases hpt : p
            · exact Or.inr (Subtype.ext (Prod.ext hbb (eq_true hpt)))
            · exact Or.inl ⟨b, hbW, Subtype.ext (Prod.ext rfl (eq_false hpt).symm)⟩
        · exact Or.inr hpt
    rw [this]
    exact (hWo.preimage continuous_retract).union isOpen_singleton_openPt
  have hcover : ∀ p : AttachOpenPoint B b₀, p = openPt ∨ ∃ b, p = base b := by
    rintro ⟨⟨b, p⟩, hp⟩
    rcases hp with hpf | hbb
    · exact Or.inr ⟨b, Subtype.ext (Prod.ext rfl hpf)⟩
    · by_cases hpt : p
      · exact Or.inl (Subtype.ext (Prod.ext hbb (eq_true hpt)))
      · exact Or.inr ⟨b, Subtype.ext (Prod.ext rfl (eq_false hpt))⟩
  by_cases hspt : openPt ∈ s
  · have hb₀t : b₀ ∉ t₀ := fun hbt ↦
      Set.disjoint_left.1 hst
        (openPt_specializes_base.mem_closed isClosed_closure (subset_closure hspt)) hbt
    let v' := v \ {b₀}
    have hv'o : IsOpen v' := hv.sdiff isClosed_singleton
    refine ⟨base '' u ∪ {openPt}, base '' v', open_lift_with u hu, open_lift v' hv'o (by simp [v']),
      ?_, ?_, ?_⟩
    · intro p hp
      rcases hcover p with rfl | ⟨b, rfl⟩
      · exact Or.inr rfl
      · exact Or.inl ⟨b, hsu hp, rfl⟩
    · intro p hp
      rcases hcover p with rfl | ⟨b, rfl⟩
      · exact absurd (Set.disjoint_left.1 hst (subset_closure hspt) hp) id
      · refine ⟨b, ⟨htv hp, fun h ↦ hb₀t (h ▸ hp)⟩, rfl⟩
    · refine Set.disjoint_left.2 fun p hp₁ hp₂ ↦ ?_
      obtain ⟨b, ⟨hbv, _⟩, rfl⟩ := hp₂
      rcases hp₁ with ⟨a, hau, hab⟩ | hpt
      · have hba : a = b := congrArg retract hab
        exact Set.disjoint_left.1 huv (hba ▸ hau) hbv
      · exact true_ne_false (congrArg (fun q : AttachOpenPoint B b₀ ↦ q.val.snd) hpt.symm)
  · by_cases htpt : openPt ∈ t
    · have hb₀s : b₀ ∉ s₀ := fun hbs ↦
        Set.disjoint_left.1 hts hbs
          (openPt_specializes_base.mem_closed isClosed_closure (subset_closure htpt))
      let u' := u \ {b₀}
      have hu'o : IsOpen u' := hu.sdiff isClosed_singleton
      refine ⟨base '' u', base '' v ∪ {openPt}, open_lift u' hu'o (by simp [u']),
        open_lift_with v hv, ?_, ?_, ?_⟩
      · intro p hp
        rcases hcover p with rfl | ⟨b, rfl⟩
        · exact absurd hp hspt
        · exact ⟨b, ⟨hsu hp, fun h ↦ hb₀s (h ▸ hp)⟩, rfl⟩
      · intro p hp
        rcases hcover p with rfl | ⟨b, rfl⟩
        · exact Or.inr rfl
        · exact Or.inl ⟨b, htv hp, rfl⟩
      · refine Set.disjoint_left.2 fun p hp₁ hp₂ ↦ ?_
        obtain ⟨a, ⟨hau, _⟩, rfl⟩ := hp₁
        rcases hp₂ with ⟨b, hbv, hab⟩ | hpt
        · have hab' : b = a := congrArg retract hab
          exact Set.disjoint_left.1 huv hau (hab' ▸ hbv)
        · exact true_ne_false (congrArg (fun q : AttachOpenPoint B b₀ ↦ q.val.snd) hpt.symm)
    · by_cases hb₀u : b₀ ∈ u
      · have hb₀v : b₀ ∉ v := fun hv' ↦ Set.disjoint_left.1 huv hb₀u hv'
        refine ⟨base '' u ∪ {openPt}, base '' v, open_lift_with u hu, open_lift v hv hb₀v,
          ?_, ?_, ?_⟩
        · intro p hp
          rcases hcover p with rfl | ⟨b, rfl⟩
          · exact absurd hp hspt
          · exact Or.inl ⟨b, hsu hp, rfl⟩
        · intro p hp
          rcases hcover p with rfl | ⟨b, rfl⟩
          · exact absurd hp htpt
          · exact ⟨b, htv hp, rfl⟩
        · refine Set.disjoint_left.2 fun p hp₁ hp₂ ↦ ?_
          obtain ⟨b, hbv, rfl⟩ := hp₂
          rcases hp₁ with ⟨a, hau, hab⟩ | hpt
          · have hba : a = b := congrArg retract hab
            exact Set.disjoint_left.1 huv (hba ▸ hau) hbv
          · exact true_ne_false (congrArg (fun q : AttachOpenPoint B b₀ ↦ q.val.snd) hpt.symm)
      · refine ⟨base '' u, base '' v ∪ {openPt}, open_lift u hu hb₀u, open_lift_with v hv,
          ?_, ?_, ?_⟩
        · intro p hp
          rcases hcover p with rfl | ⟨b, rfl⟩
          · exact absurd hp hspt
          · exact ⟨b, hsu hp, rfl⟩
        · intro p hp
          rcases hcover p with rfl | ⟨b, rfl⟩
          · exact absurd hp htpt
          · exact Or.inl ⟨b, htv hp, rfl⟩
        · refine Set.disjoint_left.2 fun p hp₁ hp₂ ↦ ?_
          obtain ⟨a, hau, rfl⟩ := hp₁
          rcases hp₂ with ⟨b, hbv, hab⟩ | hpt
          · have hab' : b = a := congrArg retract hab
            exact Set.disjoint_left.1 huv hau (hab' ▸ hbv)
          · exact true_ne_false (congrArg (fun q : AttachOpenPoint B b₀ ↦ q.val.snd) hpt.symm)

/-- The base image and `{openPt}` cover `AttachOpenPoint B b₀`. -/
private theorem range_base_union_openPt :
    range (base (b₀ := b₀)) ∪ {openPt (b₀ := b₀)} = univ := by
  ext ⟨⟨b, q⟩, hq⟩
  refine ⟨fun _ ↦ trivial, fun _ ↦ ?_⟩
  rcases hq with hqf | hbb
  · exact Or.inl ⟨b, Subtype.ext (Prod.ext rfl hqf.symm)⟩
  · by_cases hqt : q
    · exact Or.inr (Subtype.ext (Prod.ext hbb (eq_true hqt)))
    · exact Or.inl ⟨b, Subtype.ext (Prod.ext rfl (eq_false hqt).symm)⟩

/-- If `B` is preconnected, then `AttachOpenPoint B b₀` is preconnected. -/
theorem preconnectedSpace [TopologicalSpace B] [PreconnectedSpace B] :
    PreconnectedSpace (AttachOpenPoint B b₀) := by
  have hB : IsPreconnected (range (base (b₀ := b₀))) := by
    rw [← image_univ]
    exact isPreconnected_univ.image _ continuous_base.continuousOn
  have hpt : IsPreconnected ({openPt (b₀ := b₀)} : Set (AttachOpenPoint B b₀)) :=
    isPreconnected_singleton
  refine ⟨?_⟩
  rw [← range_base_union_openPt (b₀ := b₀)]
  have hpc : IsPreconnected (insert (base b₀) ({openPt (b₀ := b₀)} : Set _)) := by
    refine hpt.subset_closure (subset_insert _ _) ?_
    rintro p (rfl | rfl)
    · exact openPt_specializes_base.mem_closed isClosed_closure (subset_closure rfl)
    · exact subset_closure rfl
  have hunion2 : range (base (b₀ := b₀)) ∪ {openPt (b₀ := b₀)} =
      range (base (b₀ := b₀)) ∪ insert (base b₀) {openPt (b₀ := b₀)} := by
    ext p
    simp only [mem_union, mem_insert_iff, mem_singleton_iff]
    constructor
    · rintro (h | h)
      · exact Or.inl h
      · exact Or.inr (Or.inr h)
    · rintro (h | rfl | h)
      · exact Or.inl h
      · exact Or.inl ⟨b₀, rfl⟩
      · exact Or.inr h
  rw [hunion2]
  exact hB.union (base b₀) ⟨b₀, rfl⟩ (Or.inl rfl) hpc

/-- If `B` is not path preconnected, then `AttachOpenPoint B b₀` is not path preconnected. -/
theorem not_pathPreconnectedSpace [TopologicalSpace B] (h : ¬PathPreconnectedSpace B) :
    ¬PathPreconnectedSpace (AttachOpenPoint B b₀) := fun _ ↦
  h (pathPreconnectedSpace_of_surjective (X := AttachOpenPoint B b₀)
    (retract_surjective (b₀ := b₀)) continuous_retract)

/-- If `B` is not Lindelöf, then `AttachOpenPoint B b₀` is not Lindelöf. -/
theorem not_lindelofSpace [TopologicalSpace B] (h : ¬LindelofSpace B) :
    ¬LindelofSpace (AttachOpenPoint B b₀) := fun _ ↦ by
  have hl := isLindelof_univ.image (continuous_retract (b₀ := b₀))
  rw [image_univ, retract_surjective.range_eq] at hl
  exact h (isLindelof_univ_iff.1 hl)

/-- If `B` is not compact, then `AttachOpenPoint B b₀` is not compact. -/
theorem not_compactSpace [TopologicalSpace B] (h : ¬CompactSpace B) :
    ¬CompactSpace (AttachOpenPoint B b₀) := fun _ ↦ by
  have hc := isCompact_univ.image (continuous_retract (b₀ := b₀))
  rw [image_univ, retract_surjective.range_eq] at hc
  exact h ⟨hc⟩

/-- If `B` is countably compact, then `AttachOpenPoint B b₀` is countably compact. -/
theorem countablyCompactSpace [TopologicalSpace B] [CountablyCompactSpace B] :
    CountablyCompactSpace (AttachOpenPoint B b₀) := by
  rw [← isCountablyCompact_univ_iff, ← range_base_union_openPt (b₀ := b₀)]
  have h1 : IsCountablyCompact (range (base (b₀ := b₀))) := by
    rw [← image_univ]
    exact CountablyCompactSpace.isCountablyCompact_univ.image continuous_base
  exact h1.union isCompact_singleton.isCountablyCompact

/-- If `B` is weakly locally compact, then `AttachOpenPoint B b₀` is weakly locally compact. -/
theorem weaklyLocallyCompactSpace [TopologicalSpace B] [WeaklyLocallyCompactSpace B] :
    WeaklyLocallyCompactSpace (AttachOpenPoint B b₀) := by
  refine ⟨fun p ↦ ?_⟩
  rcases p with ⟨⟨b, q⟩, hq⟩
  by_cases hqt : q
  · have hqeq : q = True := eq_true hqt
    subst hqeq
    rcases hq with hf | rfl
    · exact absurd hf true_ne_false
    · exact ⟨{openPt}, isCompact_singleton, isOpen_singleton_openPt.mem_nhds rfl⟩
  · have hqf : q = False := eq_false hqt
    subst hqf
    obtain ⟨K, hKc, hKnhds⟩ := exists_compact_mem_nhds b
    refine ⟨base '' K ∪ {openPt},
      (hKc.image continuous_base).union isCompact_singleton, ?_⟩
    obtain ⟨U, hUK, hUo, hbU⟩ := mem_nhds_iff.1 hKnhds
    refine mem_nhds_iff.2 ⟨retract ⁻¹' U, ?_, hUo.preimage continuous_retract, hbU⟩
    rintro ⟨⟨x, r⟩, hr⟩ hxU
    rcases hr with hrf | hxb
    · exact Or.inl ⟨x, hUK hxU, Subtype.ext (Prod.ext rfl hrf.symm)⟩
    · by_cases hrt : r
      · exact Or.inr (Subtype.ext (Prod.ext hxb (eq_true hrt)))
      · exact Or.inl ⟨x, hUK hxU, Subtype.ext (Prod.ext rfl (eq_false hrt).symm)⟩

end AttachOpenPoint

/-! ### Wedging `LeftRay` at `⊥` onto a T₁ space (`WedgeAt LeftRay Y ⊥ y₀`) -/

section LeftRayWedge

variable {Y : Type*} [TopologicalSpace Y] {y₀ : Y}

private theorem leftRayWedge_isOpen_no_glue {V : Set Y} (hVo : IsOpen V) (hyV : y₀ ∉ V) :
    IsOpen (WedgeAt.inr (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) '' V) := by
  rw [WedgeAt.isOpen_iff]
  refine ⟨?_, by rw [preimage_image_eq _ WedgeAt.inr_injective]; exact hVo⟩
  have : WedgeAt.inl (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) ⁻¹'
      (WedgeAt.inr (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) '' V) = ∅ := by
    ext α
    simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
    intro y hy h
    exact hyV ((WedgeAt.inl_eq_inr_iff.1 h.symm).2 ▸ hy)
  rw [this]; exact isOpen_empty

private theorem leftRayWedge_isOpen_with_ray {U : Set Y} (hUo : IsOpen U) (hyU : y₀ ∈ U) :
    IsOpen (WedgeAt.inr (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) '' U ∪
      range (WedgeAt.inl (X := LeftRay) (Y := Y) (x₀ := ⊥) (y₀ := y₀))) := by
  rw [WedgeAt.isOpen_iff]
  refine ⟨?_, ?_⟩
  · have : WedgeAt.inl (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) ⁻¹'
        (WedgeAt.inr (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) '' U ∪
          range (WedgeAt.inl (X := LeftRay) (Y := Y) (x₀ := ⊥) (y₀ := y₀))) = univ := by
      ext α; simp only [preimage_union, preimage_range, subset_univ, sup_of_le_right, mem_univ]
    rw [this]; exact isOpen_univ
  · have : WedgeAt.inr (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) ⁻¹'
        (WedgeAt.inr (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) '' U ∪
          range (WedgeAt.inl (X := LeftRay) (Y := Y) (x₀ := ⊥) (y₀ := y₀))) = U := by
      ext y
      simp only [mem_preimage, mem_union, mem_image, WedgeAt.inr_injective.eq_iff,
        exists_eq_right, mem_range, WedgeAt.inl_eq_inr_iff]
      constructor
      · rintro (h | ⟨α, hα, hy⟩)
        · exact h
        · exact hy ▸ hyU
      · exact Or.inl
    rw [this]; exact hUo

private theorem leftRayWedge_sep_ray_hit [T1Space Y] [CompletelyNormalSpace Y]
    {A B : Set (WedgeAt LeftRay Y ⊥ y₀)}
    (hAB : Disjoint (closure A) B) (hBA : Disjoint A (closure B))
    {α : LeftRay} (hαA : WedgeAt.inl α ∈ A) : SeparatedNhds A B := by
  have htail : ∀ (S : Set (WedgeAt LeftRay Y ⊥ y₀)) (γ : LeftRay),
      WedgeAt.inl γ ∈ S → ∀ β : LeftRay, γ ≤ β → WedgeAt.inl β ∈ closure S := fun S γ hγ β hγβ ↦
    ((LeftRay.specializes_iff.2 hγβ).map
      (WedgeAt.continuous_inl (X := LeftRay) (Y := Y) (x₀ := ⊥) (y₀ := y₀))).mem_closed
      isClosed_closure (subset_closure hγ)
  let AY : Set Y := WedgeAt.inr ⁻¹' A
  let BY : Set Y := WedgeAt.inr ⁻¹' B
  have hAYBY : Disjoint (closure AY) BY := Set.disjoint_left.2 fun y hyA hyB ↦
    Set.disjoint_left.1 hAB (WedgeAt.continuous_inr.closure_preimage_subset A hyA) hyB
  have hBYAY : Disjoint AY (closure BY) := Set.disjoint_left.2 fun y hyA hyB ↦
    Set.disjoint_left.1 hBA hyA (WedgeAt.continuous_inr.closure_preimage_subset B hyB)
  have hBray : ∀ β : LeftRay, WedgeAt.inl β ∉ B := fun β hβB ↦ by
    rcases le_total α β with h | h
    · exact Set.disjoint_left.1 hAB (htail A α hαA β h) hβB
    · exact Set.disjoint_left.1 hBA hαA (htail B β hβB α h)
  have hy₀B : y₀ ∉ closure BY := fun hyB ↦ by
    have hg : WedgeAt.glue ∈ closure B := by
      rw [← WedgeAt.inr_base (X := LeftRay) (x₀ := ⊥) (y₀ := y₀)]
      exact WedgeAt.continuous_inr.closure_preimage_subset B hyB
    have hαB : WedgeAt.inl α ∈ closure B := by
      have hsp0 : (⊥ : LeftRay) ⤳ α := LeftRay.specializes_iff.2 bot_le
      have hsp := hsp0.map (WedgeAt.continuous_inl (X := LeftRay) (Y := Y) (x₀ := ⊥) (y₀ := y₀))
      rw [WedgeAt.inl_base] at hsp
      exact hsp.mem_closed isClosed_closure hg
    exact Set.disjoint_left.1 hBA hαA hαB
  have h1 : Disjoint (closure (insert y₀ AY)) BY := by
    rw [insert_eq, closure_union, isClosed_singleton.closure_eq, Set.disjoint_union_left]
    exact ⟨Set.disjoint_singleton_left.2 fun h ↦ hy₀B (subset_closure h), hAYBY⟩
  have h2 : Disjoint (insert y₀ AY) (closure BY) := Set.disjoint_insert_left.2 ⟨hy₀B, hBYAY⟩
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ :=
    separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal h1 h2)
  have hyU : y₀ ∈ U := hAU (mem_insert _ _)
  have hyV : y₀ ∉ V := fun h ↦ Set.disjoint_left.1 hUV hyU h
  refine ⟨WedgeAt.inr '' U ∪ range WedgeAt.inl, WedgeAt.inr '' V,
    leftRayWedge_isOpen_with_ray hUo hyU, leftRayWedge_isOpen_no_glue hVo hyV, ?_, ?_, ?_⟩
  · intro z hz
    cases z with
    | glue => exact Or.inr ⟨⊥, WedgeAt.inl_base⟩
    | left x => exact Or.inr ⟨x.val, WedgeAt.inl_of_ne x.property⟩
    | right y =>
      exact Or.inl ⟨y.val, hAU (Or.inr (by simpa [AY, WedgeAt.inr_of_ne y.property] using hz)),
        WedgeAt.inr_of_ne y.property⟩
  · intro z hz
    cases z with
    | glue => exact absurd (WedgeAt.inl_base ▸ hz) (hBray ⊥)
    | left x => exact absurd (WedgeAt.inl_of_ne x.property ▸ hz) (hBray x.val)
    | right y =>
      exact ⟨y.val, hBV (by simpa [BY, WedgeAt.inr_of_ne y.property] using hz),
        WedgeAt.inr_of_ne y.property⟩
  · refine Set.disjoint_left.2 fun z hz₁ hz₂ ↦ ?_
    obtain ⟨y, hyV', rfl⟩ := hz₂
    rcases hz₁ with ⟨y', hy'U, hyy'⟩ | ⟨α', hα'⟩
    · exact Set.disjoint_left.1 hUV (WedgeAt.inr_injective hyy' ▸ hy'U) hyV'
    · exact hyV ((WedgeAt.inl_eq_inr_iff.1 hα').2 ▸ hyV')

/-- `WedgeAt LeftRay Y ⊥ y₀` is completely normal whenever `Y` is T₁ and completely normal. -/
theorem leftRayWedge_completelyNormalSpace [T1Space Y] [CompletelyNormalSpace Y] :
    CompletelyNormalSpace (WedgeAt LeftRay Y ⊥ y₀) := by
  refine ⟨fun A B hAB hBA ↦ separatedNhds_iff_disjoint.1 ?_⟩
  by_cases hAray : ∃ α : LeftRay, WedgeAt.inl α ∈ A
  · obtain ⟨α, hαA⟩ := hAray
    exact leftRayWedge_sep_ray_hit hAB hBA hαA
  · by_cases hBray : ∃ β : LeftRay, WedgeAt.inl β ∈ B
    · obtain ⟨β, hβB⟩ := hBray
      exact (leftRayWedge_sep_ray_hit hBA.symm hAB.symm hβB).symm
    · let AY : Set Y := WedgeAt.inr ⁻¹' A
      let BY : Set Y := WedgeAt.inr ⁻¹' B
      have hAYBY : Disjoint (closure AY) BY := Set.disjoint_left.2 fun y hyA hyB ↦
        Set.disjoint_left.1 hAB (WedgeAt.continuous_inr.closure_preimage_subset A hyA) hyB
      have hBYAY : Disjoint AY (closure BY) := Set.disjoint_left.2 fun y hyA hyB ↦
        Set.disjoint_left.1 hBA hyA (WedgeAt.continuous_inr.closure_preimage_subset B hyB)
      obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ :=
        separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal hAYBY hBYAY)
      by_cases hyU : y₀ ∈ U
      · have hyV : y₀ ∉ V := fun h ↦ Set.disjoint_left.1 hUV hyU h
        refine ⟨WedgeAt.inr '' U ∪ range WedgeAt.inl, WedgeAt.inr '' V,
          leftRayWedge_isOpen_with_ray hUo hyU, leftRayWedge_isOpen_no_glue hVo hyV, ?_, ?_, ?_⟩
        · intro z hz
          cases z with
          | glue => exact absurd ⟨⊥, WedgeAt.inl_base ▸ hz⟩ hAray
          | left x => exact absurd ⟨x.val, WedgeAt.inl_of_ne x.property ▸ hz⟩ hAray
          | right y =>
            exact Or.inl ⟨y.val, hAU (by simpa [AY, WedgeAt.inr_of_ne y.property] using hz),
              WedgeAt.inr_of_ne y.property⟩
        · intro z hz
          cases z with
          | glue => exact absurd ⟨⊥, WedgeAt.inl_base ▸ hz⟩ hBray
          | left x => exact absurd ⟨x.val, WedgeAt.inl_of_ne x.property ▸ hz⟩ hBray
          | right y =>
            exact ⟨y.val, hBV (by simpa [BY, WedgeAt.inr_of_ne y.property] using hz),
              WedgeAt.inr_of_ne y.property⟩
        · refine Set.disjoint_left.2 fun z hz₁ hz₂ ↦ ?_
          obtain ⟨y, hyV', rfl⟩ := hz₂
          rcases hz₁ with ⟨y', hy'U, hyy'⟩ | ⟨α', hα'⟩
          · exact Set.disjoint_left.1 hUV (WedgeAt.inr_injective hyy' ▸ hy'U) hyV'
          · exact hyV ((WedgeAt.inl_eq_inr_iff.1 hα').2 ▸ hyV')
      · by_cases hyV : y₀ ∈ V
        · refine ⟨WedgeAt.inr '' U, WedgeAt.inr '' V ∪ range WedgeAt.inl,
            leftRayWedge_isOpen_no_glue hUo hyU, leftRayWedge_isOpen_with_ray hVo hyV, ?_, ?_, ?_⟩
          · intro z hz
            cases z with
            | glue => exact absurd ⟨⊥, WedgeAt.inl_base ▸ hz⟩ hAray
            | left x => exact absurd ⟨x.val, WedgeAt.inl_of_ne x.property ▸ hz⟩ hAray
            | right y =>
              exact ⟨y.val, hAU (by simpa [AY, WedgeAt.inr_of_ne y.property] using hz),
                WedgeAt.inr_of_ne y.property⟩
          · intro z hz
            cases z with
            | glue => exact absurd ⟨⊥, WedgeAt.inl_base ▸ hz⟩ hBray
            | left x => exact absurd ⟨x.val, WedgeAt.inl_of_ne x.property ▸ hz⟩ hBray
            | right y =>
              exact Or.inl ⟨y.val, hBV (by simpa [BY, WedgeAt.inr_of_ne y.property] using hz),
                WedgeAt.inr_of_ne y.property⟩
          · refine Set.disjoint_left.2 fun z hz₁ hz₂ ↦ ?_
            obtain ⟨y, hyU', rfl⟩ := hz₁
            rcases hz₂ with ⟨y', hy'V, hyy'⟩ | ⟨α', hα'⟩
            · exact Set.disjoint_left.1 hUV hyU' (WedgeAt.inr_injective hyy' ▸ hy'V)
            · exact hyU ((WedgeAt.inl_eq_inr_iff.1 hα').2 ▸ hyU')
        · refine ⟨WedgeAt.inr '' U, WedgeAt.inr '' V,
            leftRayWedge_isOpen_no_glue hUo hyU, leftRayWedge_isOpen_no_glue hVo hyV, ?_, ?_, ?_⟩
          · intro z hz
            cases z with
            | glue => exact absurd ⟨⊥, WedgeAt.inl_base ▸ hz⟩ hAray
            | left x => exact absurd ⟨x.val, WedgeAt.inl_of_ne x.property ▸ hz⟩ hAray
            | right y =>
              exact ⟨y.val, hAU (by simpa [AY, WedgeAt.inr_of_ne y.property] using hz),
                WedgeAt.inr_of_ne y.property⟩
          · intro z hz
            cases z with
            | glue => exact absurd ⟨⊥, WedgeAt.inl_base ▸ hz⟩ hBray
            | left x => exact absurd ⟨x.val, WedgeAt.inl_of_ne x.property ▸ hz⟩ hBray
            | right y =>
              exact ⟨y.val, hBV (by simpa [BY, WedgeAt.inr_of_ne y.property] using hz),
                WedgeAt.inr_of_ne y.property⟩
          · refine Set.disjoint_left.2 fun z hz₁ hz₂ ↦ ?_
            obtain ⟨y, hyU', rfl⟩ := hz₁
            obtain ⟨y', hy'V, hyy'⟩ := hz₂
            exact Set.disjoint_left.1 hUV hyU' (WedgeAt.inr_injective hyy' ▸ hy'V)

/-- If `Y` is separable, then `WedgeAt LeftRay Y ⊥ y₀` is separable: the image of a countable
dense subset of `Y` together with `glue` is dense. -/
theorem leftRayWedge_separableSpace [SeparableSpace Y] :
    SeparableSpace (WedgeAt LeftRay Y ⊥ y₀) := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense Y
  refine ⟨insert WedgeAt.glue (WedgeAt.inr '' D), (hDc.image _).insert _, ?_⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  rcases hUne with ⟨z, hz⟩
  cases z with
  | glue => exact ⟨WedgeAt.glue, hz, mem_insert _ _⟩
  | left x =>
    have hsp : (⊥ : LeftRay) ⤳ x.val := LeftRay.specializes_iff.2 bot_le
    have hsp' := hsp.map (WedgeAt.continuous_inl (X := LeftRay) (Y := Y) (x₀ := ⊥) (y₀ := y₀))
    rw [WedgeAt.inl_base, WedgeAt.inl_of_ne x.property] at hsp'
    exact ⟨WedgeAt.glue, hsp'.mem_open hUo hz, mem_insert _ _⟩
  | right y =>
    have hUy : IsOpen (WedgeAt.inr (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) ⁻¹' U) :=
      ((WedgeAt.isOpen_iff U).1 hUo).2
    have hyU : y.val ∈ WedgeAt.inr (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) ⁻¹' U := by
      simpa only [ne_eq, mem_preimage, WedgeAt.inr_of_ne y.property, Subtype.coe_eta] using hz
    obtain ⟨d, hdU, hdD⟩ := dense_iff_inter_open.1 hDd _ hUy ⟨y.val, hyU⟩
    exact ⟨WedgeAt.inr d, hdU, Or.inr ⟨d, hdD, rfl⟩⟩

/-- If `Y` is first countable and T₁, then `WedgeAt LeftRay Y ⊥ y₀` is first countable. -/
theorem leftRayWedge_firstCountableTopology [T1Space Y] [FirstCountableTopology Y] :
    FirstCountableTopology (WedgeAt LeftRay Y ⊥ y₀) := by
  refine ⟨fun z ↦ ?_⟩
  have hy₀ : IsClosed ({y₀} : Set Y) := isClosed_singleton
  cases z with
  | right y =>
    obtain ⟨u, hsb⟩ := Filter.exists_antitone_basis (nhds y.val)
    have hopen : ∀ U : Set Y, IsOpen U → y₀ ∉ U →
        IsOpen (WedgeAt.inr (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) '' U) := fun U hUo hyU ↦ by
      rw [WedgeAt.isOpen_iff]
      refine ⟨?_, by rw [preimage_image_eq _ WedgeAt.inr_injective]; exact hUo⟩
      have : WedgeAt.inl (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) ⁻¹'
          (WedgeAt.inr (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) '' U) = ∅ := by
        ext α
        simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
        intro a ha h
        exact hyU ((WedgeAt.inl_eq_inr_iff.1 h.symm).2 ▸ ha)
      rw [this]; exact isOpen_empty
    have hbasis : (nhds (WedgeAt.right y : WedgeAt LeftRay Y ⊥ y₀)).HasBasis
        (fun _ : ℕ ↦ True) (fun n ↦ WedgeAt.inr '' (interior (u n) \ {y₀})) := by
      refine ⟨fun W ↦ ?_⟩
      constructor
      · intro hW
        obtain ⟨O, hOW, hOo, hyO⟩ := mem_nhds_iff.1 hW
        have hOy : WedgeAt.inr (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) ⁻¹' O ∈ nhds y.val :=
          ((WedgeAt.isOpen_iff O).1 hOo).2.mem_nhds
            (by simpa [WedgeAt.inr_of_ne y.property] using hyO)
        obtain ⟨n, -, hnO⟩ := hsb.toHasBasis.mem_iff.1 hOy
        refine ⟨n, trivial, ?_⟩
        rintro _ ⟨a, ⟨ha, _⟩, rfl⟩
        exact hOW (hnO (interior_subset ha))
      · rintro ⟨n, -, hnW⟩
        have hyn : y.val ∈ interior (u n) :=
          mem_interior_iff_mem_nhds.2 (hsb.toHasBasis.mem_of_mem trivial)
        refine mem_nhds_iff.2 ⟨WedgeAt.inr '' (interior (u n) \ {y₀}), hnW,
          hopen _ (isOpen_interior.sdiff hy₀) (by simp),
          ⟨y.val, ⟨hyn, y.property⟩, WedgeAt.inr_of_ne y.property⟩⟩
    exact hbasis.isCountablyGenerated
  | glue =>
    obtain ⟨u, hsb⟩ := Filter.exists_antitone_basis (nhds y₀)
    have hbasis : (nhds (WedgeAt.glue : WedgeAt LeftRay Y ⊥ y₀)).HasBasis
        (fun _ : ℕ ↦ True) (fun n ↦ WedgeAt.inr '' interior (u n)) := by
      refine ⟨fun W ↦ ?_⟩
      constructor
      · intro hW
        obtain ⟨O, hOW, hOo, hgO⟩ := mem_nhds_iff.1 hW
        have hOy : WedgeAt.inr (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) ⁻¹' O ∈ nhds y₀ :=
          ((WedgeAt.isOpen_iff O).1 hOo).2.mem_nhds (by simpa [WedgeAt.inr_base] using hgO)
        obtain ⟨n, -, hnO⟩ := hsb.toHasBasis.mem_iff.1 hOy
        refine ⟨n, trivial, ?_⟩
        rintro _ ⟨a, ha, rfl⟩
        exact hOW (hnO (interior_subset ha))
      · rintro ⟨n, -, hnW⟩
        have hyn : y₀ ∈ interior (u n) :=
          mem_interior_iff_mem_nhds.2 (hsb.toHasBasis.mem_of_mem trivial)
        refine mem_nhds_iff.2 ⟨WedgeAt.inr '' interior (u n), hnW, ?_,
          ⟨y₀, hyn, WedgeAt.inr_base⟩⟩
        rw [WedgeAt.isOpen_iff]
        refine ⟨?_, by rw [preimage_image_eq _ WedgeAt.inr_injective]; exact isOpen_interior⟩
        have : WedgeAt.inl (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) ⁻¹'
            (WedgeAt.inr (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) '' interior (u n)) = {⊥} := by
          ext α
          simp only [mem_preimage, mem_image, mem_singleton_iff]
          constructor
          · rintro ⟨a, _, h⟩
            exact (WedgeAt.inl_eq_inr_iff.1 h.symm).1
          · rintro rfl
            exact ⟨y₀, hyn, WedgeAt.inr_base.trans WedgeAt.inl_base.symm⟩
        rw [this]
        have hbot : ({(⊥ : LeftRay)} : Set LeftRay) = Set.Iic ⊥ := by ext α; simp only [
            mem_singleton_iff, Iic_bot]
        rw [hbot]
        exact Topology.IsLowerSet.isOpen_iff_isLowerSet.2 (IsLowerSet.Iic ⊥)
    exact hbasis.isCountablyGenerated
  | left x =>
    obtain ⟨u, hsb⟩ := Filter.exists_antitone_basis (nhds y₀)
    have hbasis : (nhds (WedgeAt.left x : WedgeAt LeftRay Y ⊥ y₀)).HasBasis
        (fun _ : ℕ ↦ True)
        (fun n ↦ WedgeAt.inr '' interior (u n) ∪ WedgeAt.inl '' Set.Iic x.val) := by
      refine ⟨fun W ↦ ?_⟩
      constructor
      · intro hW
        obtain ⟨O, hOW, hOo, hxO⟩ := mem_nhds_iff.1 hW
        have hIic : Set.Iic x.val ⊆
            WedgeAt.inl (X := LeftRay) (Y := Y) (x₀ := ⊥) (y₀ := y₀) ⁻¹' O :=
          fun α hα ↦ (LeftRay.specializes_iff.2 hα).mem_open ((WedgeAt.isOpen_iff O).1 hOo).1
            (by simpa [WedgeAt.inl_of_ne x.property] using hxO)
        have hgO : WedgeAt.glue ∈ O := by
          rw [← WedgeAt.inl_base (X := LeftRay) (Y := Y) (x₀ := ⊥) (y₀ := y₀)]
          exact hIic (mem_Iic.2 bot_le)
        have hOy : WedgeAt.inr (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) ⁻¹' O ∈ nhds y₀ :=
          ((WedgeAt.isOpen_iff O).1 hOo).2.mem_nhds (by simpa [WedgeAt.inr_base] using hgO)
        obtain ⟨n, -, hnO⟩ := hsb.toHasBasis.mem_iff.1 hOy
        refine ⟨n, trivial, ?_⟩
        rintro _ (⟨a, ha, rfl⟩ | ⟨α, hα, rfl⟩)
        · exact hOW (hnO (interior_subset ha))
        · exact hOW (hIic hα)
      · rintro ⟨n, -, hnW⟩
        have hyn : y₀ ∈ interior (u n) :=
          mem_interior_iff_mem_nhds.2 (hsb.toHasBasis.mem_of_mem trivial)
        refine mem_nhds_iff.2 ⟨WedgeAt.inr '' interior (u n) ∪ WedgeAt.inl '' Set.Iic x.val,
          hnW, ?_, Or.inr ⟨x.val, mem_Iic.2 le_rfl, WedgeAt.inl_of_ne x.property⟩⟩
        rw [WedgeAt.isOpen_iff]
        refine ⟨?_, ?_⟩
        · have : WedgeAt.inl (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) ⁻¹'
              (WedgeAt.inr '' interior (u n) ∪ WedgeAt.inl '' Set.Iic x.val) = Set.Iic x.val := by
            ext α
            simp only [mem_preimage, mem_union, mem_image, WedgeAt.inl_injective.eq_iff,
              exists_eq_right]
            constructor
            · rintro (⟨_, _, h⟩ | h)
              · rw [(WedgeAt.inl_eq_inr_iff.1 h.symm).1]; exact mem_Iic.2 bot_le
              · exact h
            · exact Or.inr
          rw [this]
          exact Topology.IsLowerSet.isOpen_iff_isLowerSet.2 (IsLowerSet.Iic x.val)
        · have : WedgeAt.inr (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) ⁻¹'
              (WedgeAt.inr '' interior (u n) ∪ WedgeAt.inl '' Set.Iic x.val) = interior (u n) := by
            ext y
            simp only [mem_preimage, mem_union, mem_image, WedgeAt.inr_injective.eq_iff,
              exists_eq_right]
            constructor
            · rintro (h | ⟨_, _, h⟩)
              · exact h
              · rw [(WedgeAt.inl_eq_inr_iff.1 h).2]; exact hyn
            · exact Or.inl
          rw [this]; exact isOpen_interior
    exact hbasis.isCountablyGenerated

/-- If `WedgeAt LeftRay Y ⊥ y₀` is first countable, then `Y` is first countable (`WedgeAt.inr` is
an embedding regardless of whether `{⊥}` is closed). -/
theorem leftRayWedge_firstCountableTopology_right
    [FirstCountableTopology (WedgeAt LeftRay Y ⊥ y₀)] : FirstCountableTopology Y := by
  have hind : IsInducing (WedgeAt.inr (X := LeftRay) (x₀ := ⊥) (y₀ := y₀)) := by
    rw [isInducing_iff]
    ext V
    constructor
    · intro hVo
      by_cases hyV : y₀ ∈ V
      · refine ⟨WedgeAt.inr (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) '' V ∪
            range (WedgeAt.inl (X := LeftRay) (Y := Y) (x₀ := ⊥) (y₀ := y₀)), ?_, ?_⟩
        · rw [WedgeAt.isOpen_iff]
          refine ⟨?_, ?_⟩
          · have : WedgeAt.inl (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) ⁻¹'
                (WedgeAt.inr '' V ∪ range WedgeAt.inl) = univ := by ext α; simp only [
                    preimage_union, preimage_range, subset_univ, sup_of_le_right, mem_univ]
            rw [this]; exact isOpen_univ
          · have : WedgeAt.inr (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) ⁻¹'
                (WedgeAt.inr '' V ∪ range WedgeAt.inl) = V := by
              ext y
              simp only [mem_preimage, mem_union, mem_image, WedgeAt.inr_injective.eq_iff,
                exists_eq_right, mem_range]
              exact ⟨fun h ↦ h.elim id fun ⟨_, h⟩ ↦
                (WedgeAt.inl_eq_inr_iff.1 h).2 ▸ hyV, Or.inl⟩
            rw [this]; exact hVo
        · ext y
          simp only [mem_preimage, mem_union, mem_image, WedgeAt.inr_injective.eq_iff,
            exists_eq_right, mem_range]
          exact ⟨fun h ↦ h.elim id fun ⟨_, h⟩ ↦ (WedgeAt.inl_eq_inr_iff.1 h).2 ▸ hyV, Or.inl⟩
      · refine ⟨WedgeAt.inr (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) '' V, ?_,
          preimage_image_eq _ WedgeAt.inr_injective⟩
        rw [WedgeAt.isOpen_iff]
        refine ⟨?_, by rw [preimage_image_eq _ WedgeAt.inr_injective]; exact hVo⟩
        have : WedgeAt.inl (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) ⁻¹'
            (WedgeAt.inr (X := LeftRay) (x₀ := ⊥) (y₀ := y₀) '' V) = ∅ := by
          ext α
          simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
          intro y hy h
          exact hyV ((WedgeAt.inl_eq_inr_iff.1 h.symm).2 ▸ hy)
        rw [this]; exact isOpen_empty
    · rintro ⟨U, hUo, rfl⟩
      exact ((WedgeAt.isOpen_iff U).1 hUo).2
  exact IsEmbedding.firstCountableTopology ⟨hind, WedgeAt.inr_injective⟩

end LeftRayWedge

end TopologyByExample.OpenProblems.Solutions.Sweep30E1

end
end _Consolidated_001

-- Source: Sweep30E1Witnesses.lean
section _Consolidated_002

/-!
# Shared witness constructions for SWEEP30 worker E1

This module provides four shared witness constructions used across multiple E1 open-row proofs:

1. `Sweep30E1.KPlane`: the two-dimensional K-topology on `ℝ × ℝ`, refining the Euclidean plane by
   declaring `K = {(1 / (n + 1), 0) | n : ℕ}` closed. It is Urysohn, locally connected, second
   countable, and σ-compact, but not regular (used for TBE-OP-5174 and TBE-OP-5222).
2. `Sweep30E1.seqCompactSpace_onePoint_openLongRay` and
   `Sweep30E1.not_normalSpace_longRay_prod_onePoint_openLongRay`: the long circle is sequentially
   compact and `LongRay × OnePoint OpenLongRay` contains `OmegaOne × OnePoint OmegaOne` as a closed
   subspace, hence is not normal (used for TBE-OP-5228 and TBE-OP-5232).
3. `Sweep30E1.PCompactConvex`: a `p`-compact convex subspace of `ContinuumCube` built by
   transfinite recursion of length `ω₁` from a countable dense subset. It is completely regular,
   locally connected, separable, countably compact, and of cardinality at most `𝔠 < 2 ^ 𝔠`, hence
   neither compact nor Lindelöf (used for TBE-OP-5159 and TBE-OP-5203).
4. `Sweep30E1.PruferHalf`: the Prüfer half-plane manifold obtained by blowing up each boundary
   point `(a, 0)` of the upper half-plane into a line of slopes. It is Hausdorff, regular,
   connected, locally connected, first countable, weakly locally compact, and separable, with a
   closed discrete set of cardinality `𝔠`, hence not normal (used for TBE-OP-5176 and TBE-OP-5204).

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open scoped OnePoint

namespace TopologyByExample.OpenProblems.Solutions.Sweep30E1

open TopologyByExample

/-! ### 1. The two-dimensional K-topology `KPlane` -/

/-- The sequence `{(1 / (n + 1), 0) | n : ℕ}` in the Euclidean plane. -/
noncomputable def kSet : Set (ℝ × ℝ) := Set.range fun n : ℕ ↦ ((1 : ℝ) / ((n : ℝ) + 1), (0 : ℝ))

/-- The two-dimensional K-topology carrier `ℝ × ℝ`. -/
structure KPlane : Type where
  /-- The underlying point of the Euclidean plane. -/
  toPlane : ℝ × ℝ

namespace KPlane

/-- Construct a point of `KPlane` from a point of `ℝ × ℝ`. -/
def ofPlane (p : ℝ × ℝ) : KPlane := ⟨p⟩

/-- Equivalence between `KPlane` and `ℝ × ℝ`. -/
def equivPlane : KPlane ≃ ℝ × ℝ where
  toFun := toPlane
  invFun := ofPlane
  left_inv := fun ⟨_⟩ ↦ rfl
  right_inv := fun _ ↦ rfl

private theorem toPlane_injective : Function.Injective toPlane := equivPlane.injective

/-- The 2D K-topology: open sets are `V ∪ (W \ kSet)` for Euclidean-open `V, W ⊆ ℝ × ℝ`. -/
instance : TopologicalSpace KPlane where
  IsOpen U := ∃ V W : Set (ℝ × ℝ), IsOpen V ∧ IsOpen W ∧ toPlane ⁻¹' (toPlane '' U) =
    toPlane ⁻¹' (V ∪ (W \ kSet))
  isOpen_univ := ⟨Set.univ, ∅, isOpen_univ, isOpen_empty, by ext p; simp⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    obtain ⟨V₁, W₁, hV₁, hW₁, heq₁⟩ := h₁
    obtain ⟨V₂, W₂, hV₂, hW₂, heq₂⟩ := h₂
    refine ⟨V₁ ∩ V₂, (V₁ ∩ W₂) ∪ (W₁ ∩ V₂) ∪ (W₁ ∩ W₂),
      hV₁.inter hV₂, ((hV₁.inter hW₂).union (hW₁.inter hV₂)).union (hW₁.inter hW₂), ?_⟩
    ext p
    have hp1 : p ∈ U₁ ↔ p.toPlane ∈ V₁ ∨ (p.toPlane ∈ W₁ ∧ p.toPlane ∉ kSet) := by
      have := Set.ext_iff.1 heq₁ p
      simpa only [Set.mem_preimage, toPlane_injective.mem_set_image, Set.preimage_union,
          Set.preimage_sdiff, Set.mem_union, Set.mem_sdiff] using this
    have hp2 : p ∈ U₂ ↔ p.toPlane ∈ V₂ ∨ (p.toPlane ∈ W₂ ∧ p.toPlane ∉ kSet) := by
      have := Set.ext_iff.1 heq₂ p
      simpa only [Set.mem_preimage, toPlane_injective.mem_set_image, Set.preimage_union,
          Set.preimage_sdiff, Set.mem_union, Set.mem_sdiff] using this
    simp only [Set.mem_preimage, toPlane_injective.mem_set_image, Set.mem_inter_iff,
      Set.mem_union, Set.mem_sdiff, hp1, hp2]
    tauto
  isOpen_sUnion S hS := by
    choose V W hVo hWo hEq using fun U : S ↦ hS U.val U.property
    refine ⟨⋃ U : S, V U, ⋃ U : S, W U, isOpen_iUnion hVo, isOpen_iUnion hWo, ?_⟩
    ext p
    simp only [Set.mem_preimage, toPlane_injective.mem_set_image, Set.mem_sUnion,
      Set.mem_union, Set.mem_sdiff, Set.mem_iUnion]
    constructor
    · rintro ⟨U, hUS, hpU⟩
      have := Set.ext_iff.1 (hEq ⟨U, hUS⟩) p
      simp only [Set.mem_preimage, toPlane_injective.mem_set_image, Set.mem_union,
        Set.mem_sdiff] at this
      rcases this.1 hpU with hV | ⟨hW, hK⟩
      · exact Or.inl ⟨⟨U, hUS⟩, hV⟩
      · exact Or.inr ⟨⟨⟨U, hUS⟩, hW⟩, hK⟩
    · rintro (⟨⟨U, hUS⟩, hV⟩ | ⟨⟨⟨U, hUS⟩, hW⟩, hK⟩)
      · have := Set.ext_iff.1 (hEq ⟨U, hUS⟩) p
        simp only [Set.mem_preimage, toPlane_injective.mem_set_image, Set.mem_union,
          Set.mem_sdiff] at this
        exact ⟨U, hUS, this.2 (Or.inl hV)⟩
      · have := Set.ext_iff.1 (hEq ⟨U, hUS⟩) p
        simp only [Set.mem_preimage, toPlane_injective.mem_set_image, Set.mem_union,
          Set.mem_sdiff] at this
        exact ⟨U, hUS, this.2 (Or.inr ⟨hW, hK⟩)⟩

/-- Characterization of open sets in `KPlane`. -/
theorem isOpen_iff {U : Set KPlane} :
    IsOpen U ↔ ∃ V W : Set (ℝ × ℝ), IsOpen V ∧ IsOpen W ∧ U = toPlane ⁻¹' (V ∪ (W \ kSet)) := by
  constructor
  · rintro ⟨V, W, hV, hW, heq⟩
    refine ⟨V, W, hV, hW, ?_⟩
    ext p
    have := Set.ext_iff.1 heq p
    simpa only [Set.preimage_union, Set.preimage_sdiff, Set.mem_union, Set.mem_preimage,
        Set.mem_sdiff, toPlane_injective.mem_set_image] using this
  · rintro ⟨V, W, hV, hW, rfl⟩
    refine ⟨V, W, hV, hW, ?_⟩
    ext p
    simp only [Set.preimage_union, Set.preimage_sdiff, Set.mem_preimage,
        toPlane_injective.mem_set_image, Set.mem_union, Set.mem_sdiff]

/-- The identity map `KPlane → ℝ × ℝ` is continuous. -/
theorem continuous_toPlane : Continuous toPlane := by
  rw [continuous_def]
  intro V hV
  rw [isOpen_iff]
  exact ⟨V, ∅, hV, isOpen_empty, by ext p; simp⟩

/-- `KPlane` is Urysohn (`T₂.₅`), as it admits a continuous injection to `ℝ × ℝ`. -/
theorem t25Space : T25Space KPlane := by
  refine t25Space_of_exists_nhds_disjoint_closure fun x y hxy ↦ ?_
  have hd : 0 < dist x.toPlane y.toPlane := dist_pos.2 fun h ↦ hxy (toPlane_injective h)
  let r : ℝ := dist x.toPlane y.toPlane / 3
  have hr : 0 < r := by positivity
  refine ⟨toPlane ⁻¹' Metric.ball x.toPlane r,
    (Metric.isOpen_ball.preimage continuous_toPlane).mem_nhds (Metric.mem_ball_self hr),
    toPlane ⁻¹' Metric.ball y.toPlane r,
    (Metric.isOpen_ball.preimage continuous_toPlane).mem_nhds (Metric.mem_ball_self hr), ?_⟩
  refine Set.disjoint_left.2 fun z hzx hzy ↦ ?_
  have h1 : z.toPlane ∈ Metric.closedBall x.toPlane r :=
    (Metric.isClosed_closedBall.preimage continuous_toPlane).closure_subset_iff.2
      (Set.preimage_mono Metric.ball_subset_closedBall) hzx
  have h2 : z.toPlane ∈ Metric.closedBall y.toPlane r :=
    (Metric.isClosed_closedBall.preimage continuous_toPlane).closure_subset_iff.2
      (Set.preimage_mono Metric.ball_subset_closedBall) hzy
  have htri : dist x.toPlane y.toPlane ≤
      dist x.toPlane z.toPlane + dist z.toPlane y.toPlane := dist_triangle _ _ _
  have h1' : dist x.toPlane z.toPlane ≤ r := by
    rw [dist_comm]; exact Metric.mem_closedBall.1 h1
  have h2' : dist z.toPlane y.toPlane ≤ r := Metric.mem_closedBall.1 h2
  dsimp only [r] at h1' h2'
  linarith

/-- `KPlane` is second countable. -/
theorem secondCountableTopology : SecondCountableTopology KPlane := by
  obtain ⟨B, hBcnt, _, hBbasis⟩ := TopologicalSpace.exists_countable_basis (ℝ × ℝ)
  let B' : Set (Set KPlane) :=
    (fun V ↦ toPlane ⁻¹' V) '' B ∪ (fun W ↦ toPlane ⁻¹' (W \ kSet)) '' B
  refine ⟨⟨B', (hBcnt.image _).union (hBcnt.image _), ?_⟩⟩
  refine TopologicalSpace.ext_iff.2 fun U ↦ ?_
  constructor
  · intro hU
    rw [isOpen_iff] at hU
    obtain ⟨V, W, hVo, hWo, rfl⟩ := hU
    have hVgen : TopologicalSpace.GenerateOpen B' (toPlane ⁻¹' V) := by
      rw [hBbasis.open_iff_eq_sUnion] at hVo
      obtain ⟨S, hSB, rfl⟩ := hVo
      have heq : toPlane ⁻¹' (⋃₀ S) = ⋃₀ ((fun A ↦ toPlane ⁻¹' A) '' S) := by ext p; simp only [
          Set.preimage_sUnion, Set.mem_iUnion, Set.mem_preimage, exists_prop, Set.sUnion_image]
      rw [heq]
      refine .sUnion _ ?_
      rintro _ ⟨A, hAS, rfl⟩
      exact .basic _ (Or.inl ⟨A, hSB hAS, rfl⟩)
    have hWgen : TopologicalSpace.GenerateOpen B' (toPlane ⁻¹' (W \ kSet)) := by
      rw [hBbasis.open_iff_eq_sUnion] at hWo
      obtain ⟨S, hSB, rfl⟩ := hWo
      have heq : toPlane ⁻¹' ((⋃₀ S) \ kSet) = ⋃₀ ((fun A ↦ toPlane ⁻¹' (A \ kSet)) '' S) := by
        ext p; simp; tauto
      rw [heq]
      refine .sUnion _ ?_
      rintro _ ⟨A, hAS, rfl⟩
      exact .basic _ (Or.inr ⟨A, hSB hAS, rfl⟩)
    have hunion : toPlane ⁻¹' (V ∪ (W \ kSet)) =
        ⋃₀ ({toPlane ⁻¹' V, toPlane ⁻¹' (W \ kSet)} : Set (Set KPlane)) := by
      ext p; simp only [Set.preimage_union, Set.preimage_sdiff, Set.mem_union, Set.mem_preimage,
          Set.mem_sdiff, Set.sUnion_insert, Set.sUnion_singleton]
    rw [hunion]
    refine .sUnion _ ?_
    rintro _ (rfl | rfl)
    · exact hVgen
    · exact hWgen
  · intro hU
    induction hU with
    | basic S hS =>
      rcases hS with ⟨V, hVB, rfl⟩ | ⟨W, hWB, rfl⟩
      · exact (hBbasis.isOpen hVB).preimage continuous_toPlane
      · exact isOpen_iff.2 ⟨∅, W, isOpen_empty, hBbasis.isOpen hWB, by ext p; simp⟩
    | univ => exact isOpen_univ
    | inter _ _ _ _ h1 h2 => exact h1.inter h2
    | sUnion _ _ ih => exact isOpen_sUnion ih

private theorem isClosed_kSet_union_zero : IsClosed (kSet ∪ {(0, 0)}) := by
  rw [← isOpen_compl_iff, Metric.isOpen_iff]
  rintro ⟨x, y⟩ hxy
  have hnot0 : (x, y) ≠ (0, 0) := fun h ↦ hxy (Or.inr h)
  have hnotK : (x, y) ∉ kSet := fun h ↦ hxy (Or.inl h)
  by_cases hy : y ≠ 0
  · refine ⟨|y|, abs_pos.2 hy, ?_⟩
    rintro ⟨a, b⟩ hab (⟨n, hkn⟩ | h0)
    · rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq] at hab
      have hb0 : b = 0 := (Prod.ext_iff.1 hkn).2.symm
      rw [hb0, zero_sub, abs_neg] at hab
      exact (lt_irrefl |y|) (lt_of_le_of_lt (le_max_right _ _) hab)
    · rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq] at hab
      have hb0 : b = 0 := (Prod.ext_iff.1 h0).2
      rw [hb0, zero_sub, abs_neg] at hab
      exact (lt_irrefl |y|) (lt_of_le_of_lt (le_max_right _ _) hab)
  · push Not at hy
    subst hy
    have hx0 : x ≠ 0 := fun h ↦ hnot0 (Prod.ext h rfl)
    by_cases hneg : x < 0
    · refine ⟨-x, neg_pos.2 hneg, ?_⟩
      rintro ⟨a, b⟩ hab (⟨n, hkn⟩ | h0)
      · rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq] at hab
        have ha : a = 1 / ((n : ℝ) + 1) := (Prod.ext_iff.1 hkn).1.symm
        have hpos : (0 : ℝ) < a := by rw [ha]; positivity
        have hlt : |a - x| < -x := lt_of_le_of_lt (le_max_left _ _) hab
        rw [abs_of_pos (by linarith)] at hlt
        linarith
      · rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq] at hab
        have ha : a = 0 := (Prod.ext_iff.1 h0).1
        have hlt : |a - x| < -x := lt_of_le_of_lt (le_max_left _ _) hab
        rw [ha, zero_sub, abs_neg, abs_of_neg hneg] at hlt
        exact lt_irrefl _ hlt
    · have hxpos : 0 < x := lt_of_le_of_ne (not_lt.1 hneg) hx0.symm
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt (half_pos hxpos)
      let F : Set (ℝ × ℝ) :=
        ((fun n : ℕ ↦ ((1 : ℝ) / ((n : ℝ) + 1), (0 : ℝ))) '' (Finset.range (N + 1) : Set ℕ)) ∪
          {(0, 0)}
      have hFcl : IsClosed F :=
        (((Finset.range (N + 1)).finite_toSet.image _).union (Set.finite_singleton _)).isClosed
      have hnotF : (x, (0 : ℝ)) ∉ F := by
        rintro (⟨n, _, hn⟩ | h0)
        · exact hnotK ⟨n, hn⟩
        · exact hnot0 h0
      obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hFcl.isOpen_compl (x, 0) hnotF
      refine ⟨min δ (x / 2), lt_min hδ (half_pos hxpos), ?_⟩
      rintro ⟨a, b⟩ hab (⟨n, hkn⟩ | h0)
      · have hδball : (a, b) ∈ Metric.ball (x, (0 : ℝ)) δ :=
          Metric.ball_subset_ball (min_le_left _ _) hab
        by_cases hn : n < N + 1
        · exact hball hδball (Or.inl ⟨n, Finset.mem_range.2 hn, hkn⟩)
        · have hn' : N + 1 ≤ n := not_lt.1 hn
          have ha : a = 1 / ((n : ℝ) + 1) := (Prod.ext_iff.1 hkn).1.symm
          have hle1 : (1 : ℝ) / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
            one_div_le_one_div_of_le (by positivity) (by exact_mod_cast (by omega : N + 1 ≤ n + 1))
          have ha_lt : a < x / 2 := ha ▸ lt_of_le_of_lt hle1 hN
          have hab2 : (a, b) ∈ Metric.ball (x, (0 : ℝ)) (x / 2) :=
            Metric.ball_subset_ball (min_le_right _ _) hab
          rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq] at hab2
          have hlt : |a - x| < x / 2 := lt_of_le_of_lt (le_max_left _ _) hab2
          rw [abs_of_neg (by linarith)] at hlt
          linarith
      · exact hball (Metric.ball_subset_ball (min_le_left _ _) hab) (Or.inr h0)

/-- `KPlane` is σ-compact: `kSet ∪ {(0, 0)}` is countable, and its complement is a countable union
of closed rational balls disjoint from `kSet`, on which the K-topology agrees with the Euclidean
topology. -/
theorem sigmaCompactSpace : SigmaCompactSpace KPlane := by
  let U₀ : Set (ℝ × ℝ) := (kSet ∪ {(0, 0)})ᶜ
  have hU₀open : IsOpen U₀ := isClosed_kSet_union_zero.isOpen_compl
  have hU₀comp : ∀ q : ℚ × ℚ, ∀ r : ℚ,
      0 < (r : ℝ) → Metric.closedBall ((q.1 : ℝ), (q.2 : ℝ)) (r : ℝ) ⊆ U₀ →
      IsCompact (toPlane ⁻¹' Metric.closedBall ((q.1 : ℝ), (q.2 : ℝ)) (r : ℝ)) := by
    intro q r _ hsub
    let C : Set (ℝ × ℝ) := Metric.closedBall ((q.1 : ℝ), (q.2 : ℝ)) (r : ℝ)
    rw [isCompact_iff_finite_subcover]
    intro ι S hSo hcov
    have hSo' : ∀ i : ι, ∃ W : Set (ℝ × ℝ), IsOpen W ∧
        (toPlane ⁻¹' C) ∩ S i = toPlane ⁻¹' (C ∩ W) := fun i ↦ by
      obtain ⟨V, W, hVo, hWo, hEq⟩ := isOpen_iff.1 (hSo i)
      refine ⟨V ∪ W, hVo.union hWo, ?_⟩
      ext p
      rw [hEq]
      simp only [Set.mem_inter_iff, Set.mem_preimage, Set.mem_union, Set.mem_sdiff]
      constructor
      · rintro ⟨hpC, hV | ⟨hW, _⟩⟩
        · exact ⟨hpC, Or.inl hV⟩
        · exact ⟨hpC, Or.inr hW⟩
      · rintro ⟨hpC, hV | hW⟩
        · exact ⟨hpC, Or.inl hV⟩
        · exact ⟨hpC, Or.inr ⟨hW, fun hK ↦ hsub hpC (Or.inl hK)⟩⟩
    choose W hWo hWeq using hSo'
    have hCcov : C ⊆ ⋃ i : ι, W i := fun x hxC ↦ by
      obtain ⟨i, hi⟩ := Set.mem_iUnion.1 (hcov (show ofPlane x ∈ toPlane ⁻¹' C from hxC))
      have hmem : ofPlane x ∈ toPlane ⁻¹' C ∩ S i := ⟨hxC, hi⟩
      rw [hWeq i] at hmem
      exact Set.mem_iUnion.2 ⟨i, hmem.2⟩
    obtain ⟨F, hF⟩ := (isCompact_closedBall ((q.1 : ℝ), (q.2 : ℝ)) (r : ℝ)).elim_finite_subcover
      W hWo hCcov
    refine ⟨F, fun p hpC ↦ ?_⟩
    obtain ⟨i, hiF, hpW⟩ := Set.mem_iUnion₂.1 (hF hpC)
    have hmem : p ∈ toPlane ⁻¹' (C ∩ W i) := ⟨hpC, hpW⟩
    rw [← hWeq i] at hmem
    exact Set.mem_iUnion₂.2 ⟨i, hiF, hmem.2⟩
  let A : Set KPlane := toPlane ⁻¹' (kSet ∪ {(0, 0)})
  have hAcnt : A.Countable :=
    ((Set.countable_range _).union (Set.countable_singleton _)).preimage toPlane_injective
  let idx := {t : (ℚ × ℚ) × ℚ // 0 < (t.2 : ℝ) ∧
    Metric.closedBall ((t.1.1 : ℝ), (t.1.2 : ℝ)) (t.2 : ℝ) ⊆ U₀}
  let fam : Option (A ⊕ idx) → Set KPlane
    | none => ∅
    | some (Sum.inl a) => {a.val}
    | some (Sum.inr t) => toPlane ⁻¹' Metric.closedBall ((t.val.1.1 : ℝ), (t.val.1.2 : ℝ)) t.val.2
  have : Countable A := hAcnt.to_subtype
  have : Countable (Option (A ⊕ idx)) := inferInstance
  have hfamComp : ∀ k, IsCompact (fam k) := by
    rintro (_ | (⟨a, _⟩ | ⟨⟨q, r⟩, hr, hsub⟩))
    · exact isCompact_empty
    · exact isCompact_singleton
    · exact hU₀comp q r hr hsub
  have hfamCov : (Set.univ : Set KPlane) = ⋃ k, fam k := by
    ext p
    simp only [Set.mem_univ, Set.mem_iUnion, true_iff]
    by_cases hp : p ∈ A
    · exact ⟨some (Sum.inl ⟨p, hp⟩), rfl⟩
    · have hpU : p.toPlane ∈ U₀ := hp
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU₀open p.toPlane hpU
      obtain ⟨q₁, hq₁1, hq₁2⟩ :=
        exists_rat_btwn (show p.toPlane.1 - ε / 4 < p.toPlane.1 by linarith)
      obtain ⟨q₂, hq₂1, hq₂2⟩ :=
        exists_rat_btwn (show p.toPlane.2 - ε / 4 < p.toPlane.2 by linarith)
      obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show ε / 3 < ε / 2 by linarith)
      have hrpos : 0 < (r : ℝ) := by linarith
      have hsub : Metric.closedBall ((q₁ : ℝ), (q₂ : ℝ)) (r : ℝ) ⊆ U₀ := by
        intro z hz
        apply hball
        rw [Metric.mem_closedBall, Prod.dist_eq, Real.dist_eq, Real.dist_eq] at hz
        rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
        have h1 : |z.1 - q₁| ≤ r := (le_max_left _ _).trans hz
        have h2 : |z.2 - q₂| ≤ r := (le_max_right _ _).trans hz
        rw [abs_le] at h1 h2
        exact max_lt (abs_lt.2 ⟨by linarith, by linarith⟩) (abs_lt.2 ⟨by linarith, by linarith⟩)
      refine ⟨some (Sum.inr ⟨((q₁, q₂), r), hrpos, hsub⟩), ?_⟩
      change dist p.toPlane ((q₁ : ℝ), (q₂ : ℝ)) ≤ (r : ℝ)
      rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
      exact max_le (abs_le.2 ⟨by linarith, by linarith⟩) (abs_le.2 ⟨by linarith, by linarith⟩)
  obtain ⟨e, he⟩ := exists_surjective_nat (Option (A ⊕ idx))
  refine ⟨⟨fun n ↦ fam (e n), fun n ↦ hfamComp (e n), ?_⟩⟩
  ext p
  simp only [Set.mem_iUnion, Set.mem_univ, iff_true]
  have hp : p ∈ ⋃ k, fam k := hfamCov ▸ Set.mem_univ p
  obtain ⟨k, hk⟩ := Set.mem_iUnion.1 hp
  obtain ⟨n, rfl⟩ := he k
  exact ⟨n, hk⟩

/-- `KPlane` is not regular: `(0, 0)` cannot be separated from the closed set `kSet`. -/
theorem not_regularSpace : ¬RegularSpace KPlane := by
  intro hReg
  have hKclosed : IsClosed (toPlane ⁻¹' kSet) := by
    rw [← isOpen_compl_iff, isOpen_iff]
    exact ⟨∅, Set.univ, isOpen_empty, isOpen_univ, by ext p; simp⟩
  have h0notK : ofPlane (0, 0) ∉ toPlane ⁻¹' kSet := by
    rintro ⟨n, hn⟩
    have h1 : (1 : ℝ) / ((n : ℝ) + 1) = 0 := (Prod.ext_iff.1 hn).1
    have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    linarith
  obtain ⟨F, ⟨hFnhd, hFcl⟩, hFsub⟩ :=
    (closed_nhds_basis (ofPlane (0, 0))).mem_iff.1 (hKclosed.isOpen_compl.mem_nhds h0notK)
  let U : Set KPlane := interior F
  let V : Set KPlane := Fᶜ
  have hUo : IsOpen U := isOpen_interior
  have hVo : IsOpen V := hFcl.isOpen_compl
  have h0U : ofPlane (0, 0) ∈ U := mem_interior_iff_mem_nhds.2 hFnhd
  have hKV : toPlane ⁻¹' kSet ⊆ V := fun p hpK hpF ↦ hFsub hpF hpK
  have hUV : Disjoint U V :=
    Set.disjoint_left.2 fun p hpU hpV ↦ hpV (interior_subset hpU)
  obtain ⟨V₁, W₁, hV₁o, hW₁o, hUeq⟩ := isOpen_iff.1 hUo
  have h0in : (0, (0 : ℝ)) ∈ V₁ ∪ W₁ := by
    rw [hUeq] at h0U
    rcases h0U with h | ⟨h, _⟩
    · exact Or.inl h
    · exact Or.inr h
  obtain ⟨ε, hε, hεball⟩ := Metric.isOpen_iff.1 (hV₁o.union hW₁o) (0, 0) h0in
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  let kn : ℝ × ℝ := ((1 : ℝ) / ((n : ℝ) + 1), 0)
  have hknV : ofPlane kn ∈ V := hKV ⟨n, rfl⟩
  obtain ⟨V₂, _, hV₂o, _, hVeq⟩ := isOpen_iff.1 hVo
  have hknV₂ : kn ∈ V₂ := by
    rw [hVeq] at hknV
    rcases hknV with h | ⟨_, hnot⟩
    · exact h
    · exact (hnot ⟨n, rfl⟩).elim
  obtain ⟨δ, hδ, hδball⟩ := Metric.isOpen_iff.1 hV₂o kn hknV₂
  let t : ℝ := min (δ / 2) (ε / 2)
  have htpos : 0 < t := lt_min (half_pos hδ) (half_pos hε)
  let pt : ℝ × ℝ := (kn.1, t)
  have hptNotK : pt ∉ kSet := by
    rintro ⟨m, hm⟩
    have : t = 0 := (Prod.ext_iff.1 hm).2.symm
    linarith
  have hptU : ofPlane pt ∈ U := by
    rw [hUeq]
    have hball : pt ∈ Metric.ball (0, (0 : ℝ)) ε := by
      rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
      simp only [pt, kn, sub_zero, abs_of_pos (by positivity : (0 : ℝ) < 1 / ((n : ℝ) + 1)),
        abs_of_pos htpos]
      exact max_lt (lt_trans hn (half_lt_self hε))
        (lt_of_le_of_lt (min_le_right _ _) (half_lt_self hε))
    rcases hεball hball with h1 | h2
    · exact Or.inl h1
    · exact Or.inr ⟨h2, hptNotK⟩
  have hptV : ofPlane pt ∈ V := by
    rw [hVeq]
    refine Or.inl (hδball ?_)
    rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
    change max |kn.1 - kn.1| |t - 0| < δ
    rw [sub_self, abs_zero, sub_zero, abs_of_pos htpos]
    exact max_lt hδ (lt_of_le_of_lt (min_le_left _ _) (half_lt_self hδ))
  exact Set.disjoint_left.1 hUV hptU hptV

private theorem continuousOn_ofPlane_of_disjoint_kSet {S : Set (ℝ × ℝ)}
    (hS : Disjoint S kSet) : ContinuousOn ofPlane S := by
  rw [continuousOn_iff]
  intro x _ U hUo hxU
  obtain ⟨V, W, hVo, hWo, rfl⟩ := isOpen_iff.1 hUo
  have hxVW : x ∈ V ∪ W := by
    rcases hxU with h | ⟨h, _⟩
    · exact Or.inl h
    · exact Or.inr h
  refine ⟨V ∪ W, hVo.union hWo, hxVW, fun y ⟨hyVW, hyS⟩ ↦ ?_⟩
  rcases hyVW with hV | hW
  · exact Or.inl hV
  · exact Or.inr ⟨hW, Set.disjoint_left.1 hS hyS⟩

private theorem isPreconnected_ball_half (ε : ℝ) (P : ℝ × ℝ → Prop)
    (hP : Convex ℝ {p : ℝ × ℝ | P p}) :
    IsPreconnected {p : ℝ × ℝ | p ∈ Metric.ball (0, (0 : ℝ)) ε ∧ P p} :=
  ((convex_ball (0, (0 : ℝ)) ε).inter hP).isPreconnected

private theorem isPreconnected_puncturedBall (ε : ℝ) (hε : 0 < ε) :
    IsPreconnected (toPlane ⁻¹' (Metric.ball (0, (0 : ℝ)) ε \ kSet)) := by
  let S : Set (ℝ × ℝ) := Metric.ball (0, (0 : ℝ)) ε \ (kSet ∪ {(0, 0)})
  have hSdisj : Disjoint S kSet :=
    Set.disjoint_left.2 fun x hx hK ↦ hx.2 (Or.inl hK)
  have hHpos : IsPreconnected {p : ℝ × ℝ | p ∈ Metric.ball (0, (0 : ℝ)) ε ∧ 0 < p.2} := by
    refine isPreconnected_ball_half ε (fun p ↦ 0 < p.2) fun x hx y hy a b ha hb hab ↦ ?_
    change 0 < a * x.2 + b * y.2
    have hx' : 0 < x.2 := hx
    have hy' : 0 < y.2 := hy
    rcases eq_or_lt_of_le ha with rfl | ha'
    · have hb1 : b = 1 := by linarith
      rw [hb1]; simpa only [zero_mul, one_mul, zero_add, gt_iff_lt] using hy'
    · nlinarith
  have hHneg : IsPreconnected {p : ℝ × ℝ | p ∈ Metric.ball (0, (0 : ℝ)) ε ∧ p.2 < 0} := by
    refine isPreconnected_ball_half ε (fun p ↦ p.2 < 0) fun x hx y hy a b ha hb hab ↦ ?_
    change a * x.2 + b * y.2 < 0
    have hx' : x.2 < 0 := hx
    have hy' : y.2 < 0 := hy
    rcases eq_or_lt_of_le ha with rfl | ha'
    · have hb1 : b = 1 := by linarith
      rw [hb1]; simpa only [zero_mul, one_mul, zero_add, gt_iff_lt] using hy'
    · nlinarith
  have hHleft : IsPreconnected {p : ℝ × ℝ | p ∈ Metric.ball (0, (0 : ℝ)) ε ∧ p.1 < 0} := by
    refine isPreconnected_ball_half ε (fun p ↦ p.1 < 0) fun x hx y hy a b ha hb hab ↦ ?_
    change a * x.1 + b * y.1 < 0
    have hx' : x.1 < 0 := hx
    have hy' : y.1 < 0 := hy
    rcases eq_or_lt_of_le ha with rfl | ha'
    · have hb1 : b = 1 := by linarith
      rw [hb1]; simpa only [zero_mul, one_mul, zero_add, gt_iff_lt] using hy'
    · nlinarith
  let q₁ : ℝ × ℝ := (-ε / 2, ε / 2)
  let q₂ : ℝ × ℝ := (-ε / 2, -ε / 2)
  have hq₁ball : q₁ ∈ Metric.ball (0, (0 : ℝ)) ε := by
    rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
    have h1 : |-ε / 2 - 0| = ε / 2 := by
      rw [sub_zero, neg_div, abs_neg, abs_of_pos (half_pos hε)]
    have h2 : |ε / 2 - 0| = ε / 2 := by rw [sub_zero, abs_of_pos (half_pos hε)]
    rw [show q₁.1 = -ε / 2 from rfl, show q₁.2 = ε / 2 from rfl, h1, h2]
    exact max_lt (half_lt_self hε) (half_lt_self hε)
  have hq₂ball : q₂ ∈ Metric.ball (0, (0 : ℝ)) ε := by
    rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq]
    change max |-ε / 2 - 0| |-ε / 2 - 0| < ε
    have h1 : |-ε / 2 - 0| = ε / 2 := by
      rw [sub_zero, neg_div, abs_neg, abs_of_pos (half_pos hε)]
    rw [h1]
    exact max_lt (half_lt_self hε) (half_lt_self hε)
  let C₀ : Set (ℝ × ℝ) :=
    {p | p ∈ Metric.ball (0, (0 : ℝ)) ε ∧ 0 < p.2} ∪
    {p | p ∈ Metric.ball (0, (0 : ℝ)) ε ∧ p.1 < 0} ∪
    {p | p ∈ Metric.ball (0, (0 : ℝ)) ε ∧ p.2 < 0}
  have hq₁pos : q₁ ∈ {p : ℝ × ℝ | p ∈ Metric.ball (0, (0 : ℝ)) ε ∧ 0 < p.2} :=
    ⟨hq₁ball, half_pos hε⟩
  have hq₁left : q₁ ∈ {p : ℝ × ℝ | p ∈ Metric.ball (0, (0 : ℝ)) ε ∧ p.1 < 0} :=
    ⟨hq₁ball, by change -ε / 2 < 0; linarith⟩
  have hq₂left : q₂ ∈ {p : ℝ × ℝ | p ∈ Metric.ball (0, (0 : ℝ)) ε ∧ p.1 < 0} :=
    ⟨hq₂ball, by change -ε / 2 < 0; linarith⟩
  have hq₂neg : q₂ ∈ {p : ℝ × ℝ | p ∈ Metric.ball (0, (0 : ℝ)) ε ∧ p.2 < 0} :=
    ⟨hq₂ball, by change -ε / 2 < 0; linarith⟩
  have hC₀conn : IsPreconnected C₀ :=
    (hHpos.union q₁ hq₁pos hq₁left hHleft).union q₂ (Or.inr hq₂left) hq₂neg hHneg
  have hC₀sub : C₀ ⊆ S := by
    rintro ⟨a, b⟩ ((⟨hb, h2⟩ | ⟨hb, h1⟩) | ⟨hb, h2⟩)
    · refine ⟨hb, ?_⟩
      rintro (⟨n, hn⟩ | h0)
      · have := (Prod.ext_iff.1 hn).2; linarith
      · have := (Prod.ext_iff.1 h0).2; linarith
    · refine ⟨hb, ?_⟩
      rintro (⟨n, hn⟩ | h0)
      · have h1' : (1 : ℝ) / ((n : ℝ) + 1) = a := (Prod.ext_iff.1 hn).1
        have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
        linarith
      · have := (Prod.ext_iff.1 h0).1; linarith
    · refine ⟨hb, ?_⟩
      rintro (⟨n, hn⟩ | h0)
      · have := (Prod.ext_iff.1 hn).2; linarith
      · have := (Prod.ext_iff.1 h0).2; linarith
  have hSconn : IsPreconnected S := by
    have hcl : S ⊆ closure C₀ := by
      rintro ⟨a, b⟩ ⟨hball, _⟩
      rw [Metric.mem_closure_iff]
      intro r hr
      have hb_lt : |b| < ε := by
        rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq] at hball
        exact lt_of_le_of_lt (le_max_right _ _) (by simpa using hball)
      let t : ℝ := min (r / 2) ((ε - |b|) / 2)
      have htpos : 0 < t := lt_min (half_pos hr) (half_pos (sub_pos.2 hb_lt))
      by_cases hb0 : b = 0
      · subst hb0
        refine ⟨(a, t), Or.inl (Or.inl ⟨?_, htpos⟩), ?_⟩
        · rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq] at hball ⊢
          simp only [sub_zero, abs_of_pos htpos] at hball ⊢
          exact max_lt (lt_of_le_of_lt (le_max_left _ _) hball)
            (lt_of_le_of_lt (min_le_right _ _) (by simpa using half_lt_self hε))
        · rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
          simp only [sub_self, abs_zero, zero_sub, abs_neg, abs_of_pos htpos]
          exact max_lt hr (lt_of_le_of_lt (min_le_left _ _) (half_lt_self hr))
      · refine ⟨(a, b), ?_, by simp only [dist_self, hr]⟩
        rcases lt_or_gt_of_ne hb0 with hlt | hgt
        · exact Or.inr ⟨hball, hlt⟩
        · exact Or.inl (Or.inl ⟨hball, hgt⟩)
    exact hC₀conn.subset_closure hC₀sub hcl
  have hImgConn : IsPreconnected (ofPlane '' S) :=
    hSconn.image ofPlane (continuousOn_ofPlane_of_disjoint_kSet hSdisj)
  have hzeroCl : ofPlane (0, 0) ∈ closure (ofPlane '' S) := by
    rw [mem_closure_iff]
    intro U hUo h0U
    obtain ⟨V, W, hVo, hWo, rfl⟩ := isOpen_iff.1 hUo
    have h0in : (0, (0 : ℝ)) ∈ V ∪ W := by
      rcases h0U with h | ⟨h, _⟩
      · exact Or.inl h
      · exact Or.inr h
    obtain ⟨δ, hδ, hδball⟩ := Metric.isOpen_iff.1 (hVo.union hWo) (0, 0) h0in
    let t : ℝ := min (δ / 2) (ε / 2)
    have htpos : 0 < t := lt_min (half_pos hδ) (half_pos hε)
    have htS : ((0 : ℝ), t) ∈ S := by
      refine ⟨?_, ?_⟩
      · rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
        simp only [sub_zero, abs_zero, abs_of_pos htpos]
        exact max_lt hε (lt_of_le_of_lt (min_le_right _ _) (half_lt_self hε))
      · rintro (⟨n, hn⟩ | h0)
        · have := (Prod.ext_iff.1 hn).2; linarith
        · have := (Prod.ext_iff.1 h0).2; linarith
    have htU : ofPlane ((0 : ℝ), t) ∈ toPlane ⁻¹' (V ∪ (W \ kSet)) := by
      have hball : ((0 : ℝ), t) ∈ Metric.ball (0, (0 : ℝ)) δ := by
        rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
        simp only [sub_zero, abs_zero, abs_of_pos htpos]
        exact max_lt hδ (lt_of_le_of_lt (min_le_left _ _) (half_lt_self hδ))
      rcases hδball hball with h1 | h2
      · exact Or.inl h1
      · exact Or.inr ⟨h2, fun hK ↦ htS.2 (Or.inl hK)⟩
    exact ⟨ofPlane (0, t), htU, ⟨(0, t), htS, rfl⟩⟩
  have heq : toPlane ⁻¹' (Metric.ball (0, (0 : ℝ)) ε \ kSet) =
      insert (ofPlane (0, 0)) (ofPlane '' S) := by
    ext ⟨x⟩
    simp only [Set.mem_preimage, Set.mem_sdiff, Set.mem_insert_iff, Set.mem_image]
    constructor
    · rintro ⟨hb, hnotK⟩
      by_cases hx0 : x = (0, 0)
      · exact Or.inl (congrArg ofPlane hx0)
      · exact Or.inr ⟨x, ⟨hb, fun h ↦ h.elim hnotK hx0⟩, rfl⟩
    · rintro (h | ⟨y, ⟨hb, hnot⟩, hy⟩)
      · have hx0 : x = (0, 0) := congrArg toPlane h
        subst hx0
        refine ⟨Metric.mem_ball_self hε, fun ⟨n, hn⟩ ↦ ?_⟩
        have h1 : (1 : ℝ) / ((n : ℝ) + 1) = 0 := (Prod.ext_iff.1 hn).1
        have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
        linarith
      · have hyx : y = x := congrArg toPlane hy
        subst hyx
        exact ⟨hb, fun hK ↦ hnot (Or.inl hK)⟩
  rw [heq]
  exact hImgConn.subset_closure (Set.subset_insert _ _)
    (Set.insert_subset hzeroCl subset_closure)

private theorem continuousOn_ofPlane_compl_zero :
    ContinuousOn ofPlane ({((0 : ℝ), (0 : ℝ))}ᶜ : Set (ℝ × ℝ)) := by
  rw [continuousOn_iff]
  intro x hx U hUo hxU
  obtain ⟨V, W, hVo, hWo, rfl⟩ := isOpen_iff.1 hUo
  rcases hxU with hV | ⟨hW, hnotK⟩
  · exact ⟨V, hVo, hV, fun y ⟨hyV, _⟩ ↦ Or.inl hyV⟩
  · refine ⟨W \ (kSet ∪ {(0, 0)}), hWo.sdiff isClosed_kSet_union_zero,
      ⟨hW, fun h ↦ h.elim hnotK hx⟩, fun y ⟨⟨hyW, hyNot⟩, _⟩ ↦
        Or.inr ⟨hyW, fun hK ↦ hyNot (Or.inl hK)⟩⟩

/-- `KPlane` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace KPlane := by
  refine ⟨fun p ↦ ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨S, ⟨hSo, hpS, _⟩, hSU⟩ ↦
    Filter.mem_of_superset (hSo.mem_nhds hpS) hSU⟩⟩⟩
  obtain ⟨O, hOU, hOo, hpO⟩ := mem_nhds_iff.1 hU
  obtain ⟨V, W, hVo, hWo, hOeq⟩ := isOpen_iff.1 hOo
  by_cases hp0 : p.toPlane = (0, 0)
  · have h0in : (0, (0 : ℝ)) ∈ V ∪ W := by
      rw [hOeq, Set.mem_preimage, hp0] at hpO
      rcases hpO with h | ⟨h, _⟩
      · exact Or.inl h
      · exact Or.inr h
    obtain ⟨ε, hε, hεball⟩ := Metric.isOpen_iff.1 (hVo.union hWo) (0, 0) h0in
    let B : Set KPlane := toPlane ⁻¹' (Metric.ball (0, (0 : ℝ)) ε \ kSet)
    have hBo : IsOpen B := isOpen_iff.2 ⟨∅, Metric.ball (0, 0) ε, isOpen_empty,
      Metric.isOpen_ball, by ext q; simp [B]⟩
    have hpB : p ∈ B := by
      refine ⟨hp0 ▸ Metric.mem_ball_self hε, fun ⟨n, hn⟩ ↦ ?_⟩
      have h1 : (1 : ℝ) / ((n : ℝ) + 1) = 0 := (Prod.ext_iff.1 (hp0 ▸ hn)).1
      have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
      linarith
    have hBO : B ⊆ O := fun q ⟨hqball, hqnotK⟩ ↦ by
      rw [hOeq]
      rcases hεball hqball with h1 | h2
      · exact Or.inl h1
      · exact Or.inr ⟨h2, hqnotK⟩
    exact ⟨B, ⟨hBo, hpB, ⟨⟨p, hpB⟩, isPreconnected_puncturedBall ε hε⟩⟩, hBO.trans hOU⟩
  · have hOpenOnCompl : ∃ G : Set (ℝ × ℝ), IsOpen G ∧ p.toPlane ∈ G ∧
        (0, (0 : ℝ)) ∉ G ∧ toPlane ⁻¹' G ⊆ O := by
      rw [hOeq] at hpO
      rcases hpO with hV | ⟨hW, hnotK⟩
      · exact ⟨V \ {(0, 0)}, hVo.sdiff isClosed_singleton, ⟨hV, hp0⟩, fun h ↦ h.2 rfl,
          fun q hq ↦ hOeq ▸ Or.inl hq.1⟩
      · exact ⟨W \ (kSet ∪ {(0, 0)}), hWo.sdiff isClosed_kSet_union_zero,
          ⟨hW, fun h ↦ h.elim hnotK hp0⟩, fun h ↦ h.2 (Or.inr rfl),
          fun q hq ↦ hOeq ▸ Or.inr ⟨hq.1, fun hK ↦ hq.2 (Or.inl hK)⟩⟩
    obtain ⟨G, hGo, hpG, h0notG, hGO⟩ := hOpenOnCompl
    obtain ⟨ε, hε, hεball⟩ := Metric.isOpen_iff.1 hGo p.toPlane hpG
    let B : Set KPlane := toPlane ⁻¹' Metric.ball p.toPlane ε
    have hBo : IsOpen B := Metric.isOpen_ball.preimage continuous_toPlane
    have hpB : p ∈ B := Metric.mem_ball_self hε
    have hBsub : Metric.ball p.toPlane ε ⊆ ({((0 : ℝ), (0 : ℝ))}ᶜ : Set (ℝ × ℝ)) :=
      fun x hx hx0 ↦ h0notG (hx0 ▸ hεball hx)
    have hBimg : B = ofPlane '' Metric.ball p.toPlane ε := by
      ext ⟨q⟩
      simp only [Set.mem_preimage, Metric.mem_ball, ofPlane, Set.mem_image, mk.injEq,
          exists_eq_right, B]
    have hBconn : IsPreconnected B := by
      rw [hBimg]
      exact (convex_ball p.toPlane ε).isPreconnected.image ofPlane
        (continuousOn_ofPlane_compl_zero.mono hBsub)
    exact ⟨B, ⟨hBo, hpB, ⟨⟨p, hpB⟩, hBconn⟩⟩, fun q hq ↦ hOU (hGO (hεball hq))⟩

end KPlane

/-! ### 2. Long circle sequential compactness and `LongRay × OnePoint OpenLongRay` non-normality -/

/-- The closed long ray `OnePoint LongRay` is sequentially compact. -/
theorem seqCompactSpace_onePoint_longRay : SeqCompactSpace (OnePoint LongRay) := by
  rw [seqCompactSpace_iff]
  intro u _
  by_cases hinf : Set.Infinite {n : ℕ | u n = ∞}
  · let step : ℕ → ℕ := fun m ↦ (hinf.exists_gt m).choose
    have hstep_gt : ∀ m, m < step m := fun m ↦ (hinf.exists_gt m).choose_spec.2
    have hstep_mem : ∀ m, u (step m) = ∞ := fun m ↦ (hinf.exists_gt m).choose_spec.1
    let φ : ℕ → ℕ := Nat.rec (hinf.nonempty.choose) (fun _ prev ↦ step prev)
    have hφ_mono : StrictMono φ := strictMono_nat_of_lt_succ fun k ↦ hstep_gt (φ k)
    have hφ_mem : ∀ k, u (φ k) = ∞ := by
      intro k
      cases k with
      | zero => exact hinf.nonempty.choose_spec
      | succ k => exact hstep_mem (φ k)
    refine ⟨∞, Set.mem_univ _, φ, hφ_mono, ?_⟩
    have heq : (u ∘ φ) = fun _ ↦ (∞ : OnePoint LongRay) := funext hφ_mem
    rw [heq]
    exact tendsto_const_nhds
  · have hfin : {n : ℕ | u n = ∞}.Finite := Set.not_infinite.1 hinf
    obtain ⟨N, hN⟩ : ∃ N : ℕ, ∀ n ≥ N, u n ≠ ∞ := by
      let F := hfin.toFinset
      exact ⟨F.sup id + 1, fun n hn h ↦ by
        have : n ≤ F.sup id := Finset.le_sup (f := id) (hfin.mem_toFinset.2 h)
        omega⟩
    have hval : ∀ k : ℕ, ∃ x : LongRay, u (N + k) = x := fun k ↦ by
      rcases h : u (N + k) with _ | x
      · exact (hN (N + k) (Nat.le_add_right N k) h).elim
      · exact ⟨x, rfl⟩
    choose x hx using hval
    obtain ⟨y, -, ψ, hψ, hlim⟩ :=
      (SeqCompactSpace.isSeqCompact_univ (X := LongRay)) (x := x) (fun _ ↦ Set.mem_univ _)
    refine ⟨(y : OnePoint LongRay), Set.mem_univ _, fun k ↦ N + ψ k,
      fun a b hab ↦ Nat.add_lt_add_left (hψ hab) N, ?_⟩
    have heq : (fun k ↦ u (N + ψ k)) = fun k ↦ (x (ψ k) : OnePoint LongRay) :=
      funext fun k ↦ hx (ψ k)
    change Filter.Tendsto (fun k ↦ u (N + ψ k)) Filter.atTop (nhds (y : OnePoint LongRay))
    rw [heq]
    exact (OnePoint.continuous_coe.tendsto y).comp hlim

/-- The long circle `OnePoint OpenLongRay` is sequentially compact, being a continuous surjective
image of the sequentially compact closed long ray `OnePoint LongRay`. -/
theorem seqCompactSpace_onePoint_openLongRay : SeqCompactSpace (OnePoint OpenLongRay) := by
  have : SeqCompactSpace (OnePoint LongRay) := seqCompactSpace_onePoint_longRay
  have hsurj : Function.Surjective LongCircle.ofClosedLongRay := fun z ↦ by
    induction z using OnePoint.rec with
    | infty => exact ⟨∞, rfl⟩
    | coe x =>
      exact ⟨(x.val : OnePoint LongRay), by
        have hxne : x.val ≠ ⊥ := ne_of_gt x.property
        simp [LongCircle.ofClosedLongRay, LongCircle.ofLongRay, hxne]⟩
  have hcomp : IsSeqCompact (Set.range LongCircle.ofClosedLongRay) := by
    simpa using isSeqCompact_univ.image LongCircle.continuous_ofClosedLongRay.seqContinuous
  rw [seqCompactSpace_iff, ← hsurj.range_eq]
  exact hcomp

private theorem isClosedEmbedding_longRay_ofOmegaOne :
    Topology.IsClosedEmbedding LongRay.ofOmegaOne := by
  refine ⟨⟨LongRay.isInducing_ofOmegaOne, LongRay.strictMono_ofOmegaOne.injective⟩, ?_⟩
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  rcases x with ⟨α, t⟩
  have htpos : (0 : ℝ) < (t : ℝ) := by
    have hne : t ≠ (⟨0, le_rfl, zero_lt_one⟩ : Set.Ico (0 : ℝ) 1) := fun h ↦ hx ⟨α, by
      change toLex (α, (⟨0, le_rfl, zero_lt_one⟩ : Set.Ico (0 : ℝ) 1)) = toLex (α, t)
      rw [h]⟩
    exact lt_of_le_of_ne t.property.1 (fun h ↦ hne (Subtype.ext h.symm))
  let a : LongRay := LongRay.ofOmegaOne α
  let b : LongRay := LongRay.ofOmegaOne (Order.succ α)
  have hlt1 : a < toLex (α, t) := Prod.Lex.toLex_lt_toLex.2 (Or.inr ⟨rfl, htpos⟩)
  have hlt2 : toLex (α, t) < b := Prod.Lex.toLex_lt_toLex.2 (Or.inl (Order.lt_succ α))
  refine Filter.mem_of_superset (isOpen_Ioo.mem_nhds ⟨hlt1, hlt2⟩) ?_
  rintro y ⟨h1, h2⟩ ⟨β, rfl⟩
  have hαβ : α < β := LongRay.strictMono_ofOmegaOne.lt_iff_lt.1 h1
  have hβα : β < Order.succ α := LongRay.strictMono_ofOmegaOne.lt_iff_lt.1 h2
  exact not_le_of_gt hβα (Order.succ_le_of_lt hαβ)

private noncomputable def halfPt : OpenLongRay :=
  ⟨toLex ((⊥ : OmegaOne), (⟨1 / 2, by norm_num, by norm_num⟩ : Set.Ico (0 : ℝ) 1)),
    Prod.Lex.toLex_lt_toLex.2 (Or.inr ⟨rfl, by change (0 : ℝ) < 1 / 2; norm_num⟩)⟩

private noncomputable def omegaOneToOpenLongRay (α : OmegaOne) : OpenLongRay := by
  classical
  exact if h : α = ⊥ then halfPt
    else ⟨LongRay.ofOmegaOne α, LongRay.strictMono_ofOmegaOne (bot_lt_iff_ne_bot.2 h)⟩

private noncomputable def omegaOneToLongCircle : OnePoint OmegaOne → OnePoint OpenLongRay
  | ∞ => ∞
  | (α : OmegaOne) => (omegaOneToOpenLongRay α : OnePoint OpenLongRay)

private theorem omegaOneToOpenLongRay_of_ne_bot {α : OmegaOne} (h : α ≠ ⊥) :
    omegaOneToOpenLongRay α =
      ⟨LongRay.ofOmegaOne α, LongRay.strictMono_ofOmegaOne (bot_lt_iff_ne_bot.2 h)⟩ := by
  classical
  simp only [omegaOneToOpenLongRay, h, ↓reduceDIte]

private theorem omegaOneToOpenLongRay_bot : omegaOneToOpenLongRay ⊥ = halfPt := by
  classical
  simp only [omegaOneToOpenLongRay, ↓reduceDIte]

private theorem isClosedEmbedding_omegaOneToLongCircle :
    Topology.IsClosedEmbedding omegaOneToLongCircle := by
  have : T2Space (OnePoint OpenLongRay) := t2Space_onePoint_iff.2 ⟨inferInstance, inferInstance⟩
  have hinj : Function.Injective omegaOneToLongCircle := by
    intro a b hab
    induction a using OnePoint.rec with
    | infty =>
      induction b using OnePoint.rec with
      | infty => rfl
      | coe β => exact (OnePoint.infty_ne_coe _ hab).elim
    | coe α =>
      induction b using OnePoint.rec with
      | infty => exact (OnePoint.coe_ne_infty _ hab).elim
      | coe β =>
        have h1 : omegaOneToOpenLongRay α = omegaOneToOpenLongRay β := OnePoint.coe_injective hab
        by_cases hα : α = ⊥
        · by_cases hβ : β = ⊥
          · rw [hα, hβ]
          · rw [hα, omegaOneToOpenLongRay_bot, omegaOneToOpenLongRay_of_ne_bot hβ] at h1
            have hfst : (⊥ : OmegaOne) = β :=
              congrArg (fun p : OpenLongRay ↦ (ofLex p.val).1) h1
            exact (hβ hfst.symm).elim
        · by_cases hβ : β = ⊥
          · rw [hβ, omegaOneToOpenLongRay_bot, omegaOneToOpenLongRay_of_ne_bot hα] at h1
            have hfst : α = ⊥ :=
              congrArg (fun p : OpenLongRay ↦ (ofLex p.val).1) h1
            exact (hα hfst).elim
          · rw [omegaOneToOpenLongRay_of_ne_bot hα, omegaOneToOpenLongRay_of_ne_bot hβ] at h1
            have h2 : LongRay.ofOmegaOne α = LongRay.ofOmegaOne β := congrArg Subtype.val h1
            exact congrArg OnePoint.some (LongRay.strictMono_ofOmegaOne.injective h2)
  have hcont : Continuous omegaOneToLongCircle := by
    rw [continuous_iff_continuousAt]
    intro p
    induction p using OnePoint.rec with
    | coe α =>
      by_cases hα : α = ⊥
      · subst hα
        have hopen : IsOpen ({((⊥ : OmegaOne) : OnePoint OmegaOne)} : Set (OnePoint OmegaOne)) := by
          have hbot : IsOpen ({(⊥ : OmegaOne)} : Set OmegaOne) := by
            have heq : ({(⊥ : OmegaOne)} : Set OmegaOne) = Set.Iio (Order.succ ⊥) := by
              ext x; simp only [Set.mem_singleton_iff, Order.Iio_succ, Set.Iic_bot]
            rw [heq]
            exact isOpen_Iio
          simpa only [Set.image_singleton] using OnePoint.isOpen_image_coe.2 hbot
        rw [ContinuousAt, Filter.tendsto_def]
        intro U hU
        exact Filter.mem_of_superset (hopen.mem_nhds rfl) fun x hx ↦ by
          rw [Set.mem_singleton_iff] at hx
          subst hx
          exact Set.mem_preimage.2 (mem_of_mem_nhds hU)
      · rw [← OnePoint.isOpenEmbedding_coe.continuousAt_iff]
        have hlt : ⊥ < α := bot_lt_iff_ne_bot.2 hα
        have hEq : (omegaOneToLongCircle ∘ ((↑) : OmegaOne → OnePoint OmegaOne)) =ᶠ[nhds α]
            (fun β : OmegaOne ↦
              if h : ⊥ < LongRay.ofOmegaOne β then
                ((⟨LongRay.ofOmegaOne β, h⟩ : OpenLongRay) : OnePoint OpenLongRay)
              else ∞) := by
          filter_upwards [isOpen_Ioi.mem_nhds hlt] with β hβ
          have hβne : β ≠ ⊥ := ne_of_gt hβ
          have hβpos : ⊥ < LongRay.ofOmegaOne β := LongRay.strictMono_ofOmegaOne hβ
          change (omegaOneToOpenLongRay β : OnePoint OpenLongRay) = _
          rw [omegaOneToOpenLongRay_of_ne_bot hβne]
          simp only [hβpos, ↓reduceDIte]
        have hlim1 : Filter.Tendsto (fun β : OmegaOne ↦ LongRay.ofOmegaOne β) (nhds α)
            (nhds (LongRay.ofOmegaOne α)) := LongRay.continuous_ofOmegaOne.continuousAt
        have hlim2 : Filter.Tendsto (omegaOneToLongCircle ∘ ((↑) : OmegaOne → OnePoint OmegaOne))
            (nhds α) (nhds ((omegaOneToOpenLongRay α : OpenLongRay) : OnePoint OpenLongRay)) := by
          rw [Filter.tendsto_congr' hEq, omegaOneToOpenLongRay_of_ne_bot hα, Filter.tendsto_def]
          intro U hU
          have hU' : ((↑) : OpenLongRay → OnePoint OpenLongRay) ⁻¹' U ∈
              nhds (⟨LongRay.ofOmegaOne α, LongRay.strictMono_ofOmegaOne hlt⟩ : OpenLongRay) :=
            OnePoint.continuous_coe.continuousAt hU
          rw [nhds_induced, Filter.mem_comap] at hU'
          obtain ⟨V, hV, hVU⟩ := hU'
          filter_upwards [isOpen_Ioi.mem_nhds hlt, hlim1 hV] with β hβ hβV
          have hβpos : ⊥ < LongRay.ofOmegaOne β := LongRay.strictMono_ofOmegaOne hβ
          change (if h : ⊥ < LongRay.ofOmegaOne β then
            ((⟨LongRay.ofOmegaOne β, h⟩ : OpenLongRay) : OnePoint OpenLongRay) else ∞) ∈ U
          simp only [hβpos, ↓reduceDIte]
          exact hVU hβV
        exact hlim2
    | infty =>
      rw [ContinuousAt]
      change Filter.Tendsto omegaOneToLongCircle (nhds ∞) (nhds ∞)
      rw [LongCircle.hasBasis_nhds_infty.tendsto_right_iff]
      rintro ⟨a, b⟩ _
      let γ : OmegaOne := Order.succ (ofLex b.val).1
      have hIicComp : IsCompact (Set.Iic γ) := by
        have : Set.Iic γ = Set.Icc ⊥ γ := by ext x; simp only [Set.mem_Iic, Set.Icc_bot]
        rw [this]
        exact isCompact_Icc
      have hnhd : (((↑) : OmegaOne → OnePoint OmegaOne) '' (Set.Iic γ)ᶜ ∪ {∞}) ∈
          nhds (∞ : OnePoint OmegaOne) :=
        OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨isClosed_Iic, hIicComp⟩
      refine Filter.mem_of_superset hnhd fun q hq ↦ ?_
      rcases hq with ⟨β, hβ, rfl⟩ | rfl
      · have hγlt : γ < β := not_le.1 hβ
        have hβne : β ≠ ⊥ := ne_of_gt (bot_le.trans_lt hγlt)
        have hb_lt : b < omegaOneToOpenLongRay β := by
          rw [omegaOneToOpenLongRay_of_ne_bot hβne]
          change b.val < toLex (β, (⟨0, le_rfl, zero_lt_one⟩ : Set.Ico (0 : ℝ) 1))
          exact Prod.Lex.toLex_lt_toLex.2 (Or.inl (lt_trans (Order.lt_succ _) hγlt))
        exact Or.inl ⟨omegaOneToOpenLongRay β, fun hIcc ↦ not_lt_of_ge hIcc.2 hb_lt, rfl⟩
      · exact Or.inr rfl
  exact hcont.isClosedEmbedding hinj

/-- `LongRay × OnePoint OpenLongRay` is not normal, as it contains `OmegaOne × OnePoint OmegaOne`
as a closed subspace. -/
theorem not_normalSpace_longRay_prod_onePoint_openLongRay :
    ¬NormalSpace (LongRay × OnePoint OpenLongRay) := fun _ ↦ by
  have hce : Topology.IsClosedEmbedding (Prod.map LongRay.ofOmegaOne omegaOneToLongCircle) :=
    isClosedEmbedding_longRay_ofOmegaOne.prodMap isClosedEmbedding_omegaOneToLongCircle
  exact OmegaOneTimesSuccessor.not_normalSpace hce.normalSpace

/-! ### 3. The `p`-compact convex subspace `PCompactConvex` of `ContinuumCube` -/

/-- A fixed nonprincipal ultrafilter on `ℕ` extending `atTop`. -/
noncomputable def freeUltra : Ultrafilter ℕ := Ultrafilter.of Filter.atTop

private theorem freeUltra_le_atTop : (freeUltra : Filter ℕ) ≤ Filter.atTop :=
  Ultrafilter.of_le Filter.atTop

/-- The `freeUltra`-limit of a sequence in `ContinuumCube`. -/
noncomputable def pLim (u : ℕ → ContinuumCube) : ContinuumCube :=
  letI : CompactSpace ContinuumCube := ContinuumCube.compactSpace
  (isCompact_univ.ultrafilter_le_nhds (freeUltra.map u) (by simp)).choose

private theorem tendsto_pLim (u : ℕ → ContinuumCube) :
    Filter.Tendsto u (freeUltra : Filter ℕ) (nhds (pLim u)) := by
  have : CompactSpace ContinuumCube := ContinuumCube.compactSpace
  exact (isCompact_univ.ultrafilter_le_nhds (freeUltra.map u) (by simp)).choose_spec.2

/-- Convex combination `(1 - t) • f + t • g` in `ContinuumCube`. -/
def convexComb (t : unitInterval) (f g : ContinuumCube) : ContinuumCube :=
  fun r ↦ ⟨(1 - (t : ℝ)) * (f r : ℝ) + (t : ℝ) * (g r : ℝ),
    add_nonneg (mul_nonneg (sub_nonneg.2 t.property.2) (f r).property.1)
      (mul_nonneg t.property.1 (g r).property.1),
    by nlinarith [t.property.1, t.property.2, (f r).property.1, (f r).property.2,
      (g r).property.1, (g r).property.2]⟩

/-- A fixed countable dense subset of `ContinuumCube`. -/
noncomputable def baseDense : Set ContinuumCube :=
  (ContinuumCube.separableSpace.exists_countable_dense).choose

private theorem countable_baseDense : baseDense.Countable :=
  (ContinuumCube.separableSpace.exists_countable_dense).choose_spec.1

private theorem dense_baseDense : Dense baseDense :=
  (ContinuumCube.separableSpace.exists_countable_dense).choose_spec.2

/-- One closure step: union with `baseDense`, all convex combinations, and all `pLim` limits. -/
noncomputable def closeStep (B : Set ContinuumCube) : Set ContinuumCube :=
  baseDense ∪ B ∪
    (Set.range fun q : unitInterval × B × B ↦ convexComb q.1 q.2.1.val q.2.2.val) ∪
    (Set.range fun u : ℕ → B ↦ pLim (fun n ↦ (u n).val))

private theorem mk_closeStep_le {B : Set ContinuumCube} (hB : Cardinal.mk B ≤ Cardinal.continuum) :
    Cardinal.mk (closeStep B) ≤ Cardinal.continuum := by
  have hD : Cardinal.mk baseDense ≤ Cardinal.continuum :=
    (Cardinal.mk_le_aleph0_iff.2 countable_baseDense.to_subtype).trans
      Cardinal.aleph0_lt_continuum.le
  have hI : Cardinal.mk unitInterval = Cardinal.continuum := Cardinal.mk_Icc_real zero_lt_one
  have h1 : Cardinal.mk (baseDense ∪ B : Set ContinuumCube) ≤ Cardinal.continuum :=
    (Cardinal.mk_union_le _ _).trans (Cardinal.add_le_of_le Cardinal.aleph0_lt_continuum.le hD hB)
  have h2 : Cardinal.mk (Set.range fun q : unitInterval × B × B ↦
      convexComb q.1 q.2.1.val q.2.2.val) ≤ Cardinal.continuum := by
    refine (Cardinal.mk_range_le).trans ?_
    rw [Cardinal.mk_prod, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, hI]
    simp only [Cardinal.lift_id]
    exact (mul_le_mul' le_rfl (mul_le_mul' hB hB)).trans (by
      rw [Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le,
        Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le])
  have h3 : Cardinal.mk (Set.range fun u : ℕ → B ↦ pLim (fun n ↦ (u n).val)) ≤
      Cardinal.continuum := by
    refine (Cardinal.mk_range_le).trans ?_
    rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id, Cardinal.mk_nat, Cardinal.lift_id]
    exact (Cardinal.power_le_power_right hB).trans (by rw [Cardinal.continuum_power_aleph0])
  refine (Cardinal.mk_union_le _ _).trans
    (Cardinal.add_le_of_le Cardinal.aleph0_lt_continuum.le ?_ h3)
  exact (Cardinal.mk_union_le _ _).trans
    (Cardinal.add_le_of_le Cardinal.aleph0_lt_continuum.le h1 h2)

/-- Transfinite hierarchy of length `ω₁` closing `baseDense` under convex combinations and
`freeUltra`-limits. -/
noncomputable def pStage : OmegaOne → Set ContinuumCube :=
  WellFoundedLT.fix fun α ih ↦ closeStep (⋃ β : {β : OmegaOne // β < α}, ih β.val β.property)

private theorem pStage_eq (α : OmegaOne) :
    pStage α = closeStep (⋃ β : {β : OmegaOne // β < α}, pStage β.val) :=
  WellFoundedLT.fix_eq _ α

private theorem mk_pStage_le : ∀ α : OmegaOne, Cardinal.mk (pStage α) ≤ Cardinal.continuum := by
  intro α
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    rw [pStage_eq]
    apply mk_closeStep_le
    have hcnt : Countable {β : OmegaOne // β < α} := (OmegaOne.countable_Iio α).to_subtype
    have hle : Cardinal.mk {β : OmegaOne // β < α} ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
    refine (Cardinal.mk_iUnion_le _).trans ?_
    refine (mul_le_mul' hle (ciSup_le' fun (β : {β : OmegaOne // β < α}) ↦
      ih β.val β.property)).trans ?_
    exact (mul_le_mul' Cardinal.aleph0_lt_continuum.le le_rfl).trans
      (by rw [Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le])

/-- The `p`-compact convex subspace of `ContinuumCube`. -/
abbrev PCompactConvex : Type :=
  {f : ContinuumCube // ∃ α : OmegaOne, f ∈ pStage α}

namespace PCompactConvex

private theorem baseDense_subset : ∀ f ∈ baseDense, ∃ α : OmegaOne, f ∈ pStage α := fun f hf ↦
  ⟨⊥, by rw [pStage_eq]; exact Or.inl (Or.inl (Or.inl hf))⟩

/-- `PCompactConvex` is completely regular (as a subspace of `ContinuumCube`). -/
theorem completelyRegularSpace : CompletelyRegularSpace PCompactConvex := by
  have : CompactSpace ContinuumCube := ContinuumCube.compactSpace
  have : T2Space ContinuumCube := ContinuumCube.t2Space
  infer_instance

/-- `PCompactConvex` is `T₁`. -/
theorem t1Space : T1Space PCompactConvex := by
  have : T2Space ContinuumCube := ContinuumCube.t2Space
  infer_instance

/-- `PCompactConvex` is separable, as it contains the countable dense subset `baseDense`. -/
theorem separableSpace : TopologicalSpace.SeparableSpace PCompactConvex := by
  refine ⟨⟨Subtype.val ⁻¹' baseDense, countable_baseDense.preimage Subtype.val_injective, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hUo
  obtain ⟨x, hx⟩ := hUne
  obtain ⟨y, hyV, hyD⟩ := dense_baseDense.inter_open_nonempty V hVo ⟨x.val, hx⟩
  exact ⟨⟨y, baseDense_subset y hyD⟩, hyV, hyD⟩

/-- `PCompactConvex` is countably compact, as every sequence has a `freeUltra`-limit in the
subspace. -/
theorem countablyCompactSpace : CountablyCompactSpace PCompactConvex := by
  refine ⟨isCountablyCompact_iff_countable_open_cover'.2 fun U hUo hcov ↦ ?_⟩
  by_contra hno
  push Not at hno
  have hex : ∀ n : ℕ, ∃ x : PCompactConvex, x ∉ ⋃ k ∈ Finset.range n, U k := fun n ↦ by
    by_contra hall
    push Not at hall
    exact hno (Finset.range n : Set ℕ) (Finset.range n).finite_toSet fun x _ ↦ hall x
  choose u hu using hex
  choose α hα using fun n ↦ (u n).property
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (Set.countable_range α)
  let δ : OmegaOne := Order.succ γ
  have hmemB : ∀ n : ℕ, (u n).val ∈ ⋃ β : {β : OmegaOne // β < δ}, pStage β.val := fun n ↦
    Set.mem_iUnion.2 ⟨⟨α n, lt_of_le_of_lt (hγ ⟨n, rfl⟩) (Order.lt_succ γ)⟩, hα n⟩
  let g : ContinuumCube := pLim (fun n ↦ (u n).val)
  have hgStage : g ∈ pStage δ := by
    rw [pStage_eq]
    exact Or.inr ⟨fun n ↦ ⟨(u n).val, hmemB n⟩, rfl⟩
  let gPt : PCompactConvex := ⟨g, ⟨δ, hgStage⟩⟩
  obtain ⟨m, hm⟩ := Set.mem_iUnion.1 (hcov (Set.mem_univ gPt))
  have hlim : Filter.Tendsto u (freeUltra : Filter ℕ) (nhds gPt) :=
    tendsto_subtype_rng.2 (tendsto_pLim fun n ↦ (u n).val)
  have hfreq1 : {n : ℕ | u n ∈ U m} ∈ (freeUltra : Filter ℕ) :=
    hlim ((hUo m).mem_nhds hm)
  have hfreq2 : {n : ℕ | m + 1 ≤ n} ∈ (freeUltra : Filter ℕ) :=
    freeUltra_le_atTop (Filter.eventually_ge_atTop (m + 1))
  obtain ⟨n, hnU, hnm⟩ := Filter.nonempty_of_mem (Filter.inter_mem hfreq1 hfreq2)
  have hnm' : m + 1 ≤ n := hnm
  exact hu n (Set.mem_iUnion₂.2 ⟨m, Finset.mem_range.2 (by omega), hnU⟩)

/-- `PCompactConvex` is locally connected (in fact locally path connected, being convex in
`ContinuumCube`). -/
theorem locallyConnectedSpace : LocallyConnectedSpace PCompactConvex := by
  have hconv : ∀ (x y : PCompactConvex) (t : unitInterval),
      ∃ α : OmegaOne, convexComb t x.val y.val ∈ pStage α := fun x y t ↦ by
    obtain ⟨α₁, hα₁⟩ := x.property
    obtain ⟨α₂, hα₂⟩ := y.property
    let γ : OmegaOne := Order.succ (max α₁ α₂)
    refine ⟨γ, ?_⟩
    rw [pStage_eq]
    refine Or.inl (Or.inr ⟨(t,
      ⟨x.val, Set.mem_iUnion.2 ⟨⟨α₁, lt_of_le_of_lt (le_max_left _ _) (Order.lt_succ _)⟩, hα₁⟩⟩,
      ⟨y.val, Set.mem_iUnion.2 ⟨⟨α₂, lt_of_le_of_lt (le_max_right _ _) (Order.lt_succ _)⟩, hα₂⟩⟩),
      rfl⟩)
  refine ⟨fun x ↦ ?_⟩
  let B : Set (Set PCompactConvex) :=
    {U | ∃ (F : Finset unitInterval) (a b : unitInterval → ℝ),
      (∀ r ∈ F, a r < (x.val r : ℝ) ∧ (x.val r : ℝ) < b r) ∧
      U = {y : PCompactConvex | ∀ r ∈ F, a r < (y.val r : ℝ) ∧ (y.val r : ℝ) < b r}}
  have hopen : ∀ U ∈ B, IsOpen U := by
    rintro U ⟨F, a, b, _, rfl⟩
    have heq : {y : PCompactConvex | ∀ r ∈ F, a r < (y.val r : ℝ) ∧ (y.val r : ℝ) < b r} =
        ⋂ r ∈ F, {y : PCompactConvex | a r < (y.val r : ℝ) ∧ (y.val r : ℝ) < b r} := by
      ext y; simp only [Subtype.forall, Set.mem_Icc, forall_and_index, Set.mem_ofPred_eq,
          Set.iInter_coe_set, Set.mem_iInter]
    rw [heq]
    refine isOpen_biInter_finset fun r _ ↦ ?_
    have hc : Continuous (fun y : PCompactConvex ↦ (y.val r : ℝ)) :=
      continuous_subtypeVal.comp ((continuous_apply r).comp continuous_subtypeVal)
    exact (isOpen_lt continuous_const hc).inter (isOpen_lt hc continuous_const)
  have hconn : ∀ U ∈ B, IsConnected U := by
    rintro U ⟨F, a, b, hF, rfl⟩
    have hpc : IsPathConnected
        {y : PCompactConvex | ∀ r ∈ F, a r < (y.val r : ℝ) ∧ (y.val r : ℝ) < b r} := by
      refine ⟨x, hF, fun y hy ↦ ?_⟩
      let γfun : unitInterval → PCompactConvex := fun t ↦ ⟨convexComb t x.val y.val, hconv x y t⟩
      have hcont : Continuous γfun := by
        refine Continuous.subtype_mk (continuous_pi fun r ↦ Continuous.subtype_mk ?_ _) _
        exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
          (continuous_subtypeVal.mul continuous_const)
      refine ⟨{
        toFun := γfun
        continuous_toFun := hcont
        source' := Subtype.ext (funext fun r ↦ Subtype.ext (by simp [γfun, convexComb]))
        target' := Subtype.ext (funext fun r ↦ Subtype.ext (by simp [γfun, convexComb])) },
        fun t r hr ↦ ?_⟩
      have hxr := hF r hr
      have hyr := hy r hr
      change a r < (1 - (t : ℝ)) * (x.val r : ℝ) + (t : ℝ) * (y.val r : ℝ) ∧
        (1 - (t : ℝ)) * (x.val r : ℝ) + (t : ℝ) * (y.val r : ℝ) < b r
      rcases eq_or_lt_of_le t.property.1 with ht0 | ht0
      · rw [← ht0]; simp only [sub_zero, one_mul, zero_mul, add_zero, hxr, and_self]
      · rcases eq_or_lt_of_le t.property.2 with ht1 | ht1
        · rw [ht1]; simp only [sub_self, zero_mul, one_mul, zero_add, hyr, and_self]
        · constructor <;> nlinarith
    exact hpc.isConnected
  refine ⟨fun W ↦ ⟨fun hW ↦ ?_, fun ⟨U, ⟨hUo, hxU, _⟩, hUW⟩ ↦
    Filter.mem_of_superset (hUo.mem_nhds hxU) hUW⟩⟩
  rw [nhds_induced, Filter.mem_comap] at hW
  obtain ⟨V, hV, hVW⟩ := hW
  rw [nhds_pi, Filter.mem_pi'] at hV
  obtain ⟨F, t, ht, hFt⟩ := hV
  have hstep : ∀ r : unitInterval, ∃ a b : ℝ,
      a < (x.val r : ℝ) ∧ (x.val r : ℝ) < b ∧
      ∀ s : unitInterval, a < (s : ℝ) → (s : ℝ) < b → s ∈ t r := fun r ↦ by
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 (ht r)
    refine ⟨(x.val r : ℝ) - ε, (x.val r : ℝ) + ε, by linarith, by linarith, fun s hs1 hs2 ↦ ?_⟩
    apply hball
    change |(s : ℝ) - (x.val r : ℝ)| < ε
    rw [abs_lt]
    constructor <;> linarith
  choose a b ha hb hab using hstep
  let U : Set PCompactConvex :=
    {y | ∀ r ∈ F, a r < (y.val r : ℝ) ∧ (y.val r : ℝ) < b r}
  have hUB : U ∈ B := ⟨F, a, b, fun r _ ↦ ⟨ha r, hb r⟩, rfl⟩
  refine ⟨U, ⟨hopen U hUB, fun r _ ↦ ⟨ha r, hb r⟩, hconn U hUB⟩, fun y hy ↦
    hVW (hFt fun r hr ↦ hab r (y.val r) (hy r hr).1 (hy r hr).2)⟩

/-- `PCompactConvex` has at most `𝔠` points. -/
theorem cardinalMk_le : Cardinal.mk PCompactConvex ≤ Cardinal.continuum := by
  have h1 : Cardinal.mk PCompactConvex = Cardinal.mk (⋃ α : OmegaOne, pStage α) :=
    Cardinal.mk_congr (Equiv.subtypeEquivRight fun _ ↦ Set.mem_iUnion.symm)
  rw [h1]
  refine (Cardinal.mk_iUnion_le _).trans ?_
  have hO : Cardinal.mk OmegaOne ≤ Cardinal.continuum := by
    change Cardinal.mk (Ordinal.omega 1 : Ordinal.{0}).ToType ≤ Cardinal.continuum
    rw [Cardinal.mk_toType, Ordinal.card_omega]
    exact Cardinal.aleph_one_le_continuum
  exact (mul_le_mul' hO (ciSup_le' mk_pStage_le)).trans
    (by rw [Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le])

/-- `PCompactConvex` is not compact: it is dense in `ContinuumCube`, yet has cardinality at most
`𝔠 < 2 ^ 𝔠 = #ContinuumCube`. -/
theorem not_compactSpace : ¬CompactSpace PCompactConvex := by
  intro hComp
  have : T2Space ContinuumCube := ContinuumCube.t2Space
  have hcl : IsClosed (Set.range (Subtype.val : PCompactConvex → ContinuumCube)) := by
    simpa using (isCompact_univ.image (continuous_subtypeVal (p := fun f : ContinuumCube ↦
      ∃ α : OmegaOne, f ∈ pStage α))).isClosed
  have hdense : Dense (Set.range (Subtype.val : PCompactConvex → ContinuumCube)) :=
    dense_baseDense.mono fun f hf ↦ ⟨⟨f, baseDense_subset f hf⟩, rfl⟩
  have hsurj : Set.range (Subtype.val : PCompactConvex → ContinuumCube) = Set.univ := by
    rw [← hcl.closure_eq, hdense.closure_eq]
  have hcard := cardinalMk_le
  have hge : Cardinal.mk ContinuumCube ≤ Cardinal.mk PCompactConvex := by
    have hsurj' : Function.Surjective (Subtype.val : PCompactConvex → ContinuumCube) :=
      Set.range_eq_univ.1 hsurj
    exact Cardinal.mk_le_of_surjective hsurj'
  have hlt : Cardinal.continuum < Cardinal.mk ContinuumCube := by
    rw [ContinuumCube.cardinality]
    exact Cardinal.cantor Cardinal.continuum
  exact not_lt_of_ge (hge.trans hcard) hlt

/-- `PCompactConvex` is not Lindelöf (being regular, countably compact, and noncompact). -/
theorem not_lindelofSpace : ¬LindelofSpace PCompactConvex := fun _ ↦ by
  have : CompletelyRegularSpace PCompactConvex := completelyRegularSpace
  have : CountablyCompactSpace PCompactConvex := countablyCompactSpace
  have : ParacompactSpace PCompactConvex := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace

end PCompactConvex

/-! ### 4. The Prüfer half-plane manifold -/

/-- The Prüfer half-plane: the open upper half-plane `{(x, y) ∈ ℝ² | y > 0}` together with a
boundary `ℝ × ℝ` where `(a, u)` represents `(a, 0)` approached along slope `u`. -/
inductive PruferHalf : Type
  | upper (x y : ℝ) (hy : 0 < y)
  | bdy (a u : ℝ)

namespace PruferHalf

/-- The local chart `φ_a : ℝ × [0, ∞) → PruferHalf` sending `(u, y)` with `y > 0` to
`(a + u * y, y)` and `(u, 0)` to the boundary point `(a, u)`. -/
noncomputable def chart (a : ℝ) (p : ℝ × Set.Ici (0 : ℝ)) : PruferHalf :=
  if h : 0 < (p.2 : ℝ) then .upper (a + p.1 * (p.2 : ℝ)) (p.2 : ℝ) h
  else .bdy a p.1

private theorem chart_injective (a : ℝ) : Function.Injective (chart a) := by
  intro p q hpq
  by_cases hp : 0 < (p.2 : ℝ) <;> by_cases hq : 0 < (q.2 : ℝ)
  · simp only [chart, dite_eq_left hp, dite_eq_left hq] at hpq
    injection hpq with hx hy
    have h2 : p.2 = q.2 := Subtype.ext hy
    have h1 : p.1 = q.1 := by
      rw [hy] at hx
      have hmul : p.1 * (q.2 : ℝ) = q.1 * (q.2 : ℝ) := add_left_cancel hx
      exact mul_right_cancel₀ hq.ne' hmul
    exact Prod.ext h1 h2
  · simp only [chart, dite_eq_left hp, dite_eq_right hq] at hpq
    cases hpq
  · simp only [chart, dite_eq_right hp, dite_eq_left hq] at hpq
    cases hpq
  · simp only [chart, dite_eq_right hp, dite_eq_right hq] at hpq
    injection hpq with _ h1
    have hp0 : (p.2 : ℝ) = 0 := le_antisymm (not_lt.1 hp) p.2.property
    have hq0 : (q.2 : ℝ) = 0 := le_antisymm (not_lt.1 hq) q.2.property
    exact Prod.ext h1 (Subtype.ext (hp0.trans hq0.symm))

/-- The manifold topology on `PruferHalf`: a set is open iff its preimage under every chart `φ_a`
is open in `ℝ × [0, ∞)`. -/
instance instTopologicalSpace : TopologicalSpace PruferHalf where
  IsOpen V := ∀ a : ℝ, IsOpen (chart a ⁻¹' V)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ hs ht a := (hs a).inter (ht a)
  isOpen_sUnion S hS a := by
    rw [Set.preimage_sUnion]
    exact isOpen_biUnion fun s hs ↦ hS s hs a

private theorem continuous_chart (a : ℝ) : Continuous (chart a) :=
  continuous_def.2 fun _ hV ↦ hV a

private theorem isOpenMap_chart (a : ℝ) : IsOpenMap (chart a) := by
  intro U hU b
  by_cases hba : b = a
  · subst hba
    rwa [Set.preimage_image_eq U (chart_injective b)]
  · let T : Set (ℝ × Set.Ici (0 : ℝ)) := {p | 0 < (p.2 : ℝ)}
    let g : ℝ × Set.Ici (0 : ℝ) → ℝ × Set.Ici (0 : ℝ) :=
      fun p ↦ (p.1 + (b - a) / (p.2 : ℝ), p.2)
    have hpre : chart b ⁻¹' (chart a '' U) = T ∩ g ⁻¹' U := by
      ext p
      constructor
      · rintro ⟨q, hqU, hqp⟩
        by_cases hp : 0 < (p.2 : ℝ)
        · by_cases hq : 0 < (q.2 : ℝ)
          · simp only [chart, dite_eq_left hp, dite_eq_left hq] at hqp
            injection hqp with hx hy
            refine ⟨hp, ?_⟩
            have hgp : g p = q := by
              apply Prod.ext
              · dsimp only [g]
                have hy' : (p.2 : ℝ) ≠ 0 := hp.ne'
                have : a + q.1 * (p.2 : ℝ) = b + p.1 * (p.2 : ℝ) := by rw [hy] at hx; exact hx
                field_simp [hy']
                linarith
              · exact Subtype.ext hy.symm
            rwa [Set.mem_preimage, hgp]
          · simp only [chart, dite_eq_left hp, dite_eq_right hq] at hqp
            cases hqp
        · by_cases hq : 0 < (q.2 : ℝ)
          · simp only [chart, dite_eq_right hp, dite_eq_left hq] at hqp
            cases hqp
          · simp only [chart, dite_eq_right hp, dite_eq_right hq] at hqp
            injection hqp with hab _
            exact (hba hab.symm).elim
      · rintro ⟨hp, hgpU⟩
        refine ⟨g p, hgpU, ?_⟩
        have hp' : 0 < (p.2 : ℝ) := hp
        have hgp2 : (g p).2 = p.2 := rfl
        simp only [chart, hgp2, dite_eq_left hp']
        congr 1
        dsimp only [g]
        have hy' : (p.2 : ℝ) ≠ 0 := hp'.ne'
        field_simp [hy']
        ring
    rw [hpre]
    have hT : IsOpen T := isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_snd)
    have hg : ContinuousOn g T := by
      refine ContinuousOn.prodMk ?_ continuous_snd.continuousOn
      refine continuous_fst.continuousOn.add ?_
      exact continuousOn_const.div (continuous_subtypeVal.comp continuous_snd).continuousOn
        fun p hp ↦ (hp : 0 < (p.2 : ℝ)).ne'
    exact hg.isOpen_inter_preimage hT hU

private theorem isOpenEmbedding_chart (a : ℝ) : Topology.IsOpenEmbedding (chart a) := by
  refine ⟨⟨⟨?_⟩, chart_injective a⟩, ?_⟩
  · ext U
    constructor
    · intro hU
      exact ⟨chart a '' U, isOpenMap_chart a U hU, Set.preimage_image_eq U (chart_injective a)⟩
    · rintro ⟨V, hV, rfl⟩
      exact hV a
  · rw [← Set.image_univ]
    exact isOpenMap_chart a Set.univ isOpen_univ

private theorem mem_range_chart_upper (a x y : ℝ) (hy : 0 < y) :
    PruferHalf.upper x y hy = chart a ((x - a) / y, ⟨y, hy.le⟩) := by
  simp only [chart, dite_eq_left hy]
  congr 1
  field_simp [hy.ne']
  ring

private theorem exists_chart_eq (p : PruferHalf) :
    ∃ (a : ℝ) (q : ℝ × Set.Ici (0 : ℝ)), chart a q = p := by
  cases p with
  | upper x y hy => exact ⟨0, ((x - 0) / y, ⟨y, hy.le⟩), (mem_range_chart_upper 0 x y hy).symm⟩
  | bdy a u =>
    refine ⟨a, (u, ⟨0, le_rfl⟩), ?_⟩
    simp only [chart, lt_self_iff_false, ↓reduceDIte]

/-- `PruferHalf` is first countable, being covered by open embeddings of `ℝ × [0, ∞)`. -/
theorem firstCountableTopology : FirstCountableTopology PruferHalf := by
  refine ⟨fun p ↦ ?_⟩
  obtain ⟨a, q, rfl⟩ := exists_chart_eq p
  rw [← (isOpenEmbedding_chart a).map_nhds_eq q]
  infer_instance

/-- `PruferHalf` is weakly locally compact, being covered by open embeddings of `ℝ × [0, ∞)`. -/
theorem weaklyLocallyCompactSpace : WeaklyLocallyCompactSpace PruferHalf := by
  refine ⟨fun p ↦ ?_⟩
  obtain ⟨a, q, rfl⟩ := exists_chart_eq p
  have : WeaklyLocallyCompactSpace (Set.Ici (0 : ℝ)) := isClosed_Ici.weaklyLocallyCompactSpace
  obtain ⟨K, hK, hKq⟩ := exists_compact_mem_nhds q
  exact ⟨chart a '' K, hK.image (continuous_chart a),
    (isOpenEmbedding_chart a).isOpenMap.image_mem_nhds hKq⟩

/-- `PruferHalf` is locally connected, being covered by open embeddings of `ℝ × [0, ∞)`. -/
theorem locallyConnectedSpace : LocallyConnectedSpace PruferHalf := by
  have : LocallyConnectedSpace (Set.Ici (0 : ℝ)) := by
    refine ⟨fun y ↦ ⟨fun U ↦ ⟨fun hU ↦ ?_, ?_⟩⟩⟩
    · rw [nhds_induced] at hU
      obtain ⟨W, hW, hWU⟩ := hU
      obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.1 hW
      let V : Set (Set.Ici (0 : ℝ)) :=
        (Subtype.val : Set.Ici (0 : ℝ) → ℝ) ⁻¹' Metric.ball (y : ℝ) r
      have hVo : IsOpen V := Metric.isOpen_ball.preimage continuous_subtypeVal
      have hyV : y ∈ V := Metric.mem_ball_self hr
      have hVc : IsConnected V := by
        refine ⟨⟨y, hyV⟩, ?_⟩
        have himg : (Subtype.val : Set.Ici (0 : ℝ) → ℝ) '' V =
            Set.Ici (0 : ℝ) ∩ Metric.ball (y : ℝ) r := by
          ext z
          simp only [V, Set.mem_image, Set.mem_preimage, Set.mem_inter_iff]
          exact ⟨fun ⟨w, hw, hwz⟩ ↦ hwz ▸ ⟨w.property, hw⟩, fun ⟨hz, hzb⟩ ↦ ⟨⟨z, hz⟩, hzb, rfl⟩⟩
        have hconv : Convex ℝ (Set.Ici (0 : ℝ) ∩ Metric.ball (y : ℝ) r) :=
          (convex_Ici (0 : ℝ)).inter (convex_ball (y : ℝ) r)
        have hpre : IsPreconnected ((Subtype.val : Set.Ici (0 : ℝ) → ℝ) '' V) :=
          himg ▸ hconv.isPreconnected
        exact Topology.IsInducing.subtypeVal.isPreconnected_image.1 hpre
      exact ⟨V, ⟨hVo, hyV, hVc⟩, fun z hz ↦ hWU (hball hz)⟩
    · rintro ⟨V, ⟨hVo, hyV, _⟩, hVU⟩
      exact Filter.mem_of_superset (hVo.mem_nhds hyV) hVU
  refine ⟨fun p ↦ ⟨fun U ↦ ⟨fun hU ↦ ?_, ?_⟩⟩⟩
  · obtain ⟨a, q, rfl⟩ := exists_chart_eq p
    have hpre : chart a ⁻¹' U ∈ nhds q := (continuous_chart a).continuousAt hU
    obtain ⟨V, ⟨hVo, hqV, hVc⟩, hVU⟩ :=
      (LocallyConnectedSpace.open_connected_basis q).mem_iff.1 hpre
    refine ⟨chart a '' V,
      ⟨isOpenMap_chart a V hVo, ⟨q, hqV, rfl⟩,
        hVc.image (chart a) (continuous_chart a).continuousOn⟩,
      Set.image_subset_iff.2 hVU⟩
  · rintro ⟨V, ⟨hVo, hpV, _⟩, hVU⟩
    exact Filter.mem_of_superset (hVo.mem_nhds hpV) hVU

private theorem denseRange_chart_zero : DenseRange (chart 0) := by
  rw [denseRange_iff_closure_range]
  ext p
  simp only [Set.mem_univ, iff_true, mem_closure_iff]
  intro V hVo hpV
  cases p with
  | upper x y hy =>
    exact ⟨.upper x y hy, hpV, ((x - 0) / y, ⟨y, hy.le⟩), (mem_range_chart_upper 0 x y hy).symm⟩
  | bdy a u =>
    have hpre : IsOpen (chart a ⁻¹' V) := hVo a
    have hmem : (u, (⟨0, le_rfl⟩ : Set.Ici (0 : ℝ))) ∈ chart a ⁻¹' V := by
      simpa only [Set.mem_preimage, chart, lt_self_iff_false, ↓reduceDIte] using hpV
    have hnhds : chart a ⁻¹' V ∈ nhds (u, (⟨0, le_rfl⟩ : Set.Ici (0 : ℝ))) := hpre.mem_nhds hmem
    rw [nhds_prod_eq] at hnhds
    obtain ⟨U₁, hU₁, U₂, hU₂, hsub⟩ := Filter.mem_prod_iff.1 hnhds
    rw [nhds_induced] at hU₂
    obtain ⟨W, hW, hWU₂⟩ := hU₂
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hW
    let y : Set.Ici (0 : ℝ) := ⟨ε / 2, by change (0 : ℝ) ≤ ε / 2; linarith⟩
    have hypos : 0 < (y : ℝ) := by dsimp only [y]; linarith
    have hyU₂ : y ∈ U₂ := hWU₂ (hball (by
      rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos hypos]
      dsimp only [y]; linarith))
    have hpt : chart a (u, y) ∈ V := hsub ⟨mem_of_mem_nhds hU₁, hyU₂⟩
    have hchart : chart a (u, y) = .upper (a + u * (y : ℝ)) (y : ℝ) hypos := by
      simp only [chart, dite_eq_left hypos]
    refine ⟨chart a (u, y), hpt, ?_⟩
    rw [hchart, mem_range_chart_upper 0]
    exact ⟨_, rfl⟩

/-- `PruferHalf` is connected, as the image of `chart 0` is connected and dense. -/
theorem preconnectedSpace : PreconnectedSpace PruferHalf := by
  have : PreconnectedSpace (Set.Ici (0 : ℝ)) :=
    isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ici
  exact denseRange_chart_zero.preconnectedSpace (continuous_chart 0)

/-- `PruferHalf` is separable, as `chart 0` has dense range from the separable space
`ℝ × [0, ∞)`. -/
theorem separableSpace : TopologicalSpace.SeparableSpace PruferHalf :=
  denseRange_chart_zero.separableSpace (continuous_chart 0)

/-- `PruferHalf` is Hausdorff. -/
theorem t2Space : T2Space PruferHalf := by
  have hsepChart : ∀ (a : ℝ) (q₁ q₂ : ℝ × Set.Ici (0 : ℝ)), q₁ ≠ q₂ →
      ∃ U V, IsOpen U ∧ IsOpen V ∧ chart a q₁ ∈ U ∧ chart a q₂ ∈ V ∧ Disjoint U V := by
    intro a q₁ q₂ hne
    obtain ⟨U, V, hUo, hVo, h1, h2, hdisj⟩ := t2_separation hne
    exact ⟨chart a '' U, chart a '' V, isOpenMap_chart a U hUo, isOpenMap_chart a V hVo,
      ⟨q₁, h1, rfl⟩, ⟨q₂, h2, rfl⟩, Set.disjoint_image_of_injective (chart_injective a) hdisj⟩
  refine ⟨fun p₁ p₂ hne ↦ ?_⟩
  cases p₁ with
  | upper x₁ y₁ hy₁ =>
    cases p₂ with
    | upper x₂ y₂ hy₂ =>
      rw [mem_range_chart_upper 0 x₁ y₁ hy₁, mem_range_chart_upper 0 x₂ y₂ hy₂] at hne ⊢
      exact hsepChart 0 _ _ fun h ↦ hne (congrArg (chart 0) h)
    | bdy a u =>
      have h1 := mem_range_chart_upper a x₁ y₁ hy₁
      have h2 : PruferHalf.bdy a u = chart a (u, ⟨0, le_rfl⟩) := by simp only [chart,
          lt_self_iff_false, ↓reduceDIte]
      rw [h1, h2] at hne ⊢
      exact hsepChart a _ _ fun h ↦ hne (congrArg (chart a) h)
  | bdy a u =>
    cases p₂ with
    | upper x₂ y₂ hy₂ =>
      have h1 : PruferHalf.bdy a u = chart a (u, ⟨0, le_rfl⟩) := by simp only [chart,
          lt_self_iff_false, ↓reduceDIte]
      have h2 := mem_range_chart_upper a x₂ y₂ hy₂
      rw [h1, h2] at hne ⊢
      exact hsepChart a _ _ fun h ↦ hne (congrArg (chart a) h)
    | bdy b v =>
      by_cases hab : a = b
      · subst hab
        have h1 : PruferHalf.bdy a u = chart a (u, ⟨0, le_rfl⟩) := by simp only [chart,
            lt_self_iff_false, ↓reduceDIte]
        have h2 : PruferHalf.bdy a v = chart a (v, ⟨0, le_rfl⟩) := by simp only [chart,
            lt_self_iff_false, ↓reduceDIte]
        rw [h1, h2] at hne ⊢
        exact hsepChart a _ _ fun h ↦ hne (congrArg (chart a) h)
      · let δ : ℝ := |a - b|
        have hδ : 0 < δ := abs_pos.2 (sub_ne_zero.2 hab)
        let M : ℝ := max |u| |v| + 1
        have hM : 0 < M := by positivity
        let ε : ℝ := δ / (3 * M)
        have hε : 0 < ε := by positivity
        let U₀ : Set (ℝ × Set.Ici (0 : ℝ)) :=
          Set.Ioo (u - 1) (u + 1) ×ˢ {y : Set.Ici (0 : ℝ) | (y : ℝ) < ε}
        let V₀ : Set (ℝ × Set.Ici (0 : ℝ)) :=
          Set.Ioo (v - 1) (v + 1) ×ˢ {y : Set.Ici (0 : ℝ) | (y : ℝ) < ε}
        have hU₀ : IsOpen U₀ :=
          isOpen_Ioo.prod (isOpen_lt continuous_subtypeVal continuous_const)
        have hV₀ : IsOpen V₀ :=
          isOpen_Ioo.prod (isOpen_lt continuous_subtypeVal continuous_const)
        refine ⟨chart a '' U₀, chart b '' V₀, isOpenMap_chart a U₀ hU₀, isOpenMap_chart b V₀ hV₀,
          ⟨(u, ⟨0, le_rfl⟩), ⟨⟨by linarith, by linarith⟩, hε⟩, by simp [chart]⟩,
          ⟨(v, ⟨0, le_rfl⟩), ⟨⟨by linarith, by linarith⟩, hε⟩, by simp [chart]⟩, ?_⟩
        rw [Set.disjoint_left]
        rintro z ⟨p, ⟨⟨hp1l, hp1r⟩, hp2⟩, rfl⟩ ⟨q, ⟨⟨hq1l, hq1r⟩, hq2⟩, hqp⟩
        by_cases hp : 0 < (p.2 : ℝ) <;> by_cases hq : 0 < (q.2 : ℝ)
        · simp only [chart, dite_eq_left hp, dite_eq_left hq] at hqp
          injection hqp with hx hy
          have hsub : a - b = (q.1 - p.1) * (p.2 : ℝ) := by rw [hy] at hx; linarith
          have hp1M : |p.1| ≤ M := by
            have : |p.1| ≤ |u| + 1 :=
              abs_le.2 ⟨by linarith [neg_abs_le u], by linarith [le_abs_self u]⟩
            exact this.trans (by linarith [le_max_left |u| |v|])
          have hq1M : |q.1| ≤ M := by
            have : |q.1| ≤ |v| + 1 :=
              abs_le.2 ⟨by linarith [neg_abs_le v], by linarith [le_abs_self v]⟩
            exact this.trans (by linarith [le_max_right |u| |v|])
          have hqpM : |q.1 - p.1| ≤ 2 * M := by
            calc |q.1 - p.1| ≤ |q.1| + |p.1| := abs_sub _ _
              _ ≤ M + M := add_le_add hq1M hp1M
              _ = 2 * M := by ring
          have hlt : δ < δ := by
            calc δ = |a - b| := rfl
              _ = |(q.1 - p.1) * (p.2 : ℝ)| := by rw [hsub]
              _ = |q.1 - p.1| * (p.2 : ℝ) := by rw [abs_mul, abs_of_pos hp]
              _ ≤ (2 * M) * (p.2 : ℝ) := mul_le_mul_of_nonneg_right hqpM hp.le
              _ < (2 * M) * ε := mul_lt_mul_of_pos_left hp2 (by positivity)
              _ = (2 / 3) * δ := by dsimp only [ε]; field_simp [hM.ne']
              _ < δ := by linarith
          exact lt_irrefl _ hlt
        · simp only [chart, dite_eq_left hp, dite_eq_right hq] at hqp
          cases hqp
        · simp only [chart, dite_eq_right hp, dite_eq_left hq] at hqp
          cases hqp
        · simp only [chart, dite_eq_right hp, dite_eq_right hq] at hqp
          injection hqp with hab' _
          exact hab hab'.symm

/-- `PruferHalf` is regular, being Hausdorff and weakly locally compact. -/
theorem regularSpace : RegularSpace PruferHalf := by
  have : T2Space PruferHalf := t2Space
  have : WeaklyLocallyCompactSpace PruferHalf := weaklyLocallyCompactSpace
  infer_instance

/-- `PruferHalf` is not normal: it is separable and contains `{bdy a 0 | a : ℝ}` as a closed
discrete subset of cardinality `𝔠`, contradicting Jones's lemma. -/
theorem not_normalSpace : ¬NormalSpace PruferHalf := by
  have : TopologicalSpace.SeparableSpace PruferHalf := separableSpace
  let D : Set PruferHalf := Set.range fun a : ℝ ↦ PruferHalf.bdy a 0
  have hDclosed : IsClosed D := by
    rw [← isOpen_compl_iff]
    intro b
    have hpre : chart b ⁻¹' Dᶜ = ({(0, (⟨0, le_rfl⟩ : Set.Ici (0 : ℝ)))} : Set _)ᶜ := by
      ext p
      simp only [Set.mem_preimage, Set.mem_compl_iff, Set.mem_singleton_iff, D, Set.mem_range]
      constructor
      · intro h hp
        apply h
        refine ⟨b, ?_⟩
        rw [hp]
        simp only [chart, lt_self_iff_false, ↓reduceDIte]
      · rintro h ⟨a, ha⟩
        apply h
        by_cases hp : 0 < (p.2 : ℝ)
        · simp only [chart, dite_eq_left hp] at ha
          cases ha
        · simp only [chart, dite_eq_right hp] at ha
          injection ha with _ hu
          exact Prod.ext hu.symm (Subtype.ext (le_antisymm (not_lt.1 hp) p.2.property))
    rw [hpre]
    exact isClosed_singleton.isOpen_compl
  have hDdisc : IsDiscrete D := by
    rw [isDiscrete_iff_discreteTopology, discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, a, rfl⟩
    have hU : IsOpen (Set.range (chart a)) := (isOpenEmbedding_chart a).isOpen_range
    have heq : ({⟨PruferHalf.bdy a 0, ⟨a, rfl⟩⟩} : Set D) =
        (Subtype.val : D → PruferHalf) ⁻¹' Set.range (chart a) := by
      ext ⟨_, b, rfl⟩
      simp only [Set.mem_singleton_iff, Set.mem_preimage, Set.mem_range]
      constructor
      · intro h
        have h' : PruferHalf.bdy b 0 = PruferHalf.bdy a 0 := congrArg Subtype.val h
        injection h' with hab _
        subst hab
        exact ⟨(0, ⟨0, le_rfl⟩), by simp only [chart, lt_self_iff_false, ↓reduceDIte]⟩
      · rintro ⟨p, hp⟩
        by_cases hpos : 0 < (p.2 : ℝ)
        · simp only [chart, dite_eq_left hpos] at hp
          cases hp
        · simp only [chart, dite_eq_right hpos] at hp
          injection hp with hab _
          exact Subtype.ext (by rw [hab])
    rw [heq]
    exact hU.preimage continuous_subtypeVal
  have hDcard : Cardinal.continuum ≤ Cardinal.mk D := by
    have hinj : Function.Injective (fun a : ℝ ↦ PruferHalf.bdy a 0) := fun _ _ h ↦ by
      injection h
    rw [Cardinal.mk_range_eq _ hinj, Cardinal.mk_real]
  exact not_normalSpace_of_exists_closed_discrete_continuum_le ⟨D, hDclosed, hDdisc, hDcard⟩

end PruferHalf

end TopologyByExample.OpenProblems.Solutions.Sweep30E1

end
end _Consolidated_002

-- Source: Sweep30E2Constructions.lean
section _Consolidated_003

/-!
# Shared constructions and lemmas for Sweep30 E2

This module provides seven constructions and lemmas closing the non-wedge rows of Sweep30 E2:

1. `PointedTail A x₀ B`: attaches a space `B` above a closed point `x₀ : A`, with open sets `U`
   having `inl ⁻¹' U` open in `A`, `inr ⁻¹' U` open in `B`, and `(∃ b, inr b ∈ U) → inl x₀ ∈ U`.
2. Properties of `ℕ → LeftRay` (ultraconnected, sequentially compact, locally path connected, not
   weakly locally compact) and `CofiniteTopology ℕ` (sequentially compact, not LPC).
3. Local path connectedness of `ConnectedEberleinComb.Space`.
4. Local connectedness of `CompactHausdorff.ClosedQuotient` (and `HellyModDoubleArrow.Space`).
5. Failure of complete normality for `DoubleArrow × DoubleArrow`.
6. `SigmaUnitInterval`: the `Σ`-product `{f : OmegaOne → unitInterval | {α | f α ≠ 0}.Countable}`,
   which is `T₁`, locally connected, sequentially compact, and not weakly locally compact.
7. `ContinuumCubePunctured`: `ContinuumCube \ {0}`, which is `T₃.₅`, weakly locally compact,
   locally path connected, separable, and not normal (via Jones's lemma).

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open scoped unitInterval Cardinal

namespace TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

open TopologyByExample

/-! ### 1. Pointed tail attachment `PointedTail A x₀ B` -/

/-- Attaching `B` above a basepoint `x₀ : A` so that open sets meeting `B` must contain `inl x₀`. -/
def PointedTail (A : Type*) (_x₀ : A) (B : Type*) : Type _ := A ⊕ B

namespace PointedTail

variable {A B : Type*} {x₀ : A}

/-- Inclusion of `A` into `PointedTail A x₀ B`. -/
def inl (a : A) : PointedTail A x₀ B := Sum.inl a

/-- Inclusion of `B` into `PointedTail A x₀ B`. -/
def inr (b : B) : PointedTail A x₀ B := Sum.inr b

/-- Retraction collapsing `B` onto `x₀`. -/
def retract : PointedTail A x₀ B → A
  | Sum.inl a => a
  | Sum.inr _ => x₀

/-- `inl` is injective. -/
theorem inl_injective : Injective (inl (x₀ := x₀) (B := B)) := Sum.inl_injective

/-- `inr` is injective. -/
theorem inr_injective : Injective (inr (x₀ := x₀) (B := B)) := Sum.inr_injective

/-- `inl` and `inr` have disjoint ranges. -/
theorem inl_ne_inr (a : A) (b : B) : (inl a : PointedTail A x₀ B) ≠ inr b := Sum.inl_ne_inr

/-- `retract` is left inverse to `inl`. -/
@[simp] theorem retract_inl (a : A) : retract (x₀ := x₀) (B := B) (inl a) = a := rfl

/-- `retract` sends every `inr b` to `x₀`. -/
@[simp] theorem retract_inr (b : B) : retract (x₀ := x₀) (B := B) (inr b) = x₀ := rfl

/-- `retract` is surjective. -/
theorem retract_surjective : Surjective (retract (x₀ := x₀) (B := B)) :=
  fun a ↦ ⟨inl a, rfl⟩

/-- `PointedTail A x₀ B` is nonempty whenever `A` has `x₀`. -/
instance instNonempty : Nonempty (PointedTail A x₀ B) := ⟨inl x₀⟩

variable [TopologicalSpace A] [TopologicalSpace B]

/-- Open-set predicate for `PointedTail A x₀ B`. -/
def IsOpenSet (U : Set (PointedTail A x₀ B)) : Prop :=
  IsOpen (inl ⁻¹' U) ∧ IsOpen (inr ⁻¹' U) ∧ ((∃ b : B, inr b ∈ U) → inl x₀ ∈ U)

instance instTopologicalSpace : TopologicalSpace (PointedTail A x₀ B) where
  IsOpen := IsOpenSet
  isOpen_univ := ⟨isOpen_univ, isOpen_univ, fun _ ↦ trivial⟩
  isOpen_inter U V hU hV :=
    ⟨hU.1.inter hV.1, hU.2.1.inter hV.2.1,
      fun ⟨b, hbU, hbV⟩ ↦ ⟨hU.2.2 ⟨b, hbU⟩, hV.2.2 ⟨b, hbV⟩⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_, fun ⟨b, hb⟩ ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).2.1
    · obtain ⟨U, hU, hbU⟩ := mem_sUnion.1 hb
      exact mem_sUnion.2 ⟨U, hU, (hS U hU).2.2 ⟨b, hbU⟩⟩

/-- Characterisation of open sets in `PointedTail A x₀ B`. -/
theorem isOpen_iff {U : Set (PointedTail A x₀ B)} : IsOpen U ↔ IsOpenSet U := Iff.rfl

/-- `inl` is continuous. -/
theorem continuous_inl : Continuous (inl : A → PointedTail A x₀ B) :=
  continuous_def.2 fun _ hU ↦ hU.1

/-- `inr` is continuous. -/
theorem continuous_inr : Continuous (inr : B → PointedTail A x₀ B) :=
  continuous_def.2 fun _ hU ↦ hU.2.1

/-- `inl` is an open embedding. -/
theorem isOpenEmbedding_inl : IsOpenEmbedding (inl : A → PointedTail A x₀ B) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_inl inl_injective
    fun U hU ↦ ⟨?_, ?_, ?_⟩
  · rwa [preimage_image_eq U inl_injective]
  · convert isOpen_empty
    ext b
    simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
    intro a _
    exact inl_ne_inr a b
  · rintro ⟨b, a, -, h⟩
    exact (inl_ne_inr a b h).elim

/-- `inr` is a closed embedding. -/
theorem isClosedEmbedding_inr : IsClosedEmbedding (inr : B → PointedTail A x₀ B) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_inr inr_injective
    fun F hF ↦ ?_
  rw [← isOpen_compl_iff]
  refine ⟨?_, ?_, fun _ ↦ ?_⟩
  · convert isOpen_univ
    ext a
    simp only [mem_preimage, mem_compl_iff, mem_image, mem_univ, iff_true, not_exists, not_and]
    intro b _
    exact (inl_ne_inr a b).symm
  · convert hF.isOpen_compl
    ext b
    simp only [mem_preimage, mem_compl_iff, mem_image]
    constructor
    · intro h hbF
      exact h ⟨b, hbF, rfl⟩
    · rintro hb ⟨b', hb'F, hEq⟩
      exact hb (inr_injective hEq ▸ hb'F)
  · rintro ⟨b, -, h⟩
    exact inl_ne_inr x₀ b h.symm

/-- `retract` is continuous. -/
theorem continuous_retract : Continuous (retract (x₀ := x₀) (B := B)) := by
  rw [continuous_def]
  intro W hW
  refine ⟨?_, ?_, fun ⟨b, hb⟩ ↦ ?_⟩
  · exact hW
  · by_cases hx₀ : x₀ ∈ W
    · convert isOpen_univ
      ext b
      exact iff_true_intro hx₀
    · convert isOpen_empty
      ext b
      exact iff_false_intro hx₀
  · exact hb

/-- `inl x₀` specializes to every point `inr b`. -/
theorem specializes_inl_inr (b : B) : (inl x₀ : PointedTail A x₀ B) ⤳ inr b := by
  rw [specializes_iff_forall_open]
  intro U hU hbU
  exact hU.2.2 ⟨b, hbU⟩

/-- If `U ⊆ A` is open with `x₀ ∈ U` and `V ⊆ B` is open, then `inl '' U ∪ inr '' V` is open. -/
theorem isOpen_union_image {U : Set A} {V : Set B} (hU : IsOpen U) (hV : IsOpen V)
    (hx₀ : x₀ ∈ U) : IsOpen (inl '' U ∪ inr '' V : Set (PointedTail A x₀ B)) := by
  refine ⟨?_, ?_, fun _ ↦ Or.inl ⟨x₀, hx₀, rfl⟩⟩
  · convert hU
    ext a
    simp only [mem_preimage, mem_union, mem_image]
    constructor
    · rintro (⟨a', ha', hEq⟩ | ⟨b, -, hEq⟩)
      · exact inl_injective hEq ▸ ha'
      · exact (inl_ne_inr a b hEq.symm).elim
    · exact fun ha ↦ Or.inl ⟨a, ha, rfl⟩
  · convert hV
    ext b
    simp only [mem_preimage, mem_union, mem_image]
    constructor
    · rintro (⟨a, -, hEq⟩ | ⟨b', hb', hEq⟩)
      · exact (inl_ne_inr a b hEq).elim
      · exact inr_injective hEq ▸ hb'
    · exact fun hb ↦ Or.inr ⟨b, hb, rfl⟩

/-- `PointedTail A x₀ B` is `T₀` whenever `A` and `B` are `T₀`. -/
theorem t0Space [T0Space A] [T0Space B] : T0Space (PointedTail A x₀ B) := by
  refine ⟨fun z₁ z₂ hin ↦ ?_⟩
  rcases z₁ with a₁ | b₁ <;> rcases z₂ with a₂ | b₂
  · exact congrArg inl ((isOpenEmbedding_inl.isEmbedding.inseparable_iff.1 hin).eq)
  · have h := (inseparable_iff_forall_isOpen.1 hin (inl '' univ)
      (isOpenEmbedding_inl.isOpenMap univ isOpen_univ)).1 ⟨a₁, trivial, rfl⟩
    rcases h with ⟨a, -, ha⟩
    exact (inl_ne_inr a b₂ ha).elim
  · have h := (inseparable_iff_forall_isOpen.1 hin (inl '' univ)
      (isOpenEmbedding_inl.isOpenMap univ isOpen_univ)).2 ⟨a₂, trivial, rfl⟩
    rcases h with ⟨a, -, ha⟩
    exact (inl_ne_inr a b₁ ha).elim
  · exact congrArg inr ((isClosedEmbedding_inr.isEmbedding.inseparable_iff.1 hin).eq)

/-- `PointedTail A x₀ B` is never `T₁` when `B` is nonempty. -/
theorem not_t1Space [Nonempty B] : ¬T1Space (PointedTail A x₀ B) := fun _ ↦ by
  obtain ⟨b⟩ := ‹Nonempty B›
  exact inl_ne_inr x₀ b (specializes_inl_inr (x₀ := x₀) b).eq

/-- `PointedTail A x₀ B` is never `T₂` when `B` is nonempty. -/
theorem not_t2Space [Nonempty B] : ¬T2Space (PointedTail A x₀ B) := fun _ ↦
  not_t1Space (x₀ := x₀) (B := B) inferInstance

/-- `PointedTail A x₀ B` is normal whenever `{x₀}` is closed in normal `A` and `B` is
ultraconnected and nonempty. -/
theorem normalSpace [NormalSpace A] [UltraconnectedSpace B] [Nonempty B]
    (hx₀ : IsClosed ({x₀} : Set A)) : NormalSpace (PointedTail A x₀ B) := by
  refine ⟨fun F G hFc hGc hFG ↦ ?_⟩
  have hBdisj : Disjoint (inr ⁻¹' F) (inr ⁻¹' G) := hFG.preimage inr
  have hempty : inr ⁻¹' F = ∅ ∨ inr ⁻¹' G = ∅ := by
    by_contra h
    push Not at h
    obtain ⟨b₁, hb₁⟩ := h.1
    obtain ⟨b₂, hb₂⟩ := h.2
    obtain ⟨b, hb₁', hb₂'⟩ := UltraconnectedSpace.closure_inter_closure_nonempty b₁ b₂
    have hFcl : IsClosed (inr ⁻¹' F) := hFc.preimage continuous_inr
    have hGcl : IsClosed (inr ⁻¹' G) := hGc.preimage continuous_inr
    exact disjoint_left.1 hBdisj
      (closure_minimal (singleton_subset_iff.2 hb₁) hFcl hb₁')
      (closure_minimal (singleton_subset_iff.2 hb₂) hGcl hb₂')
  have sep_right : ∀ {P Q : Set (PointedTail A x₀ B)}, IsClosed P → IsClosed Q → Disjoint P Q →
      inr ⁻¹' Q = ∅ → ∃ U V, IsOpen U ∧ IsOpen V ∧ P ⊆ U ∧ Q ⊆ V ∧ Disjoint U V := by
    intro P Q hPc hQc hPQ hQempty
    have hx₀_notQ : inl x₀ ∉ Q := fun hxQ ↦ by
      obtain ⟨b⟩ := ‹Nonempty B›
      have hbQ : inr b ∈ Q := hQc.closure_subset_iff.2 (singleton_subset_iff.2 hxQ)
        (specializes_inl_inr b).mem_closure
      have : b ∈ (∅ : Set B) := hQempty ▸ hbQ
      exact this
    have hP1 : IsClosed (inl ⁻¹' P ∪ {x₀}) := (hPc.preimage continuous_inl).union hx₀
    have hQ1 : IsClosed (inl ⁻¹' Q) := hQc.preimage continuous_inl
    have hdisj1 : Disjoint (inl ⁻¹' P ∪ {x₀}) (inl ⁻¹' Q) := by
      rw [disjoint_union_left]
      exact ⟨hPQ.preimage inl, disjoint_singleton_left.2 hx₀_notQ⟩
    obtain ⟨U, V, hUo, hVo, hPU, hQV, hUV⟩ := normal_separation hP1 hQ1 hdisj1
    refine ⟨inl '' U ∪ inr '' univ, inl '' V,
      isOpen_union_image hUo isOpen_univ (hPU (Or.inr rfl)),
      isOpenEmbedding_inl.isOpenMap V hVo, ?_, ?_, ?_⟩
    · rintro (a | b) hz
      · exact Or.inl ⟨a, hPU (Or.inl hz), rfl⟩
      · exact Or.inr ⟨b, trivial, rfl⟩
    · rintro (a | b) hz
      · exact ⟨a, hQV hz, rfl⟩
      · have : b ∈ (∅ : Set B) := hQempty ▸ hz
        exact this.elim
    · rw [disjoint_union_left]
      refine ⟨disjoint_image_of_injective inl_injective hUV, ?_⟩
      rw [disjoint_left]
      rintro _ ⟨b, -, rfl⟩ ⟨a, -, h⟩
      exact inl_ne_inr a b h
  rcases hempty with hFempty | hGempty
  · obtain ⟨U, V, hUo, hVo, hGU, hFV, hUV⟩ := sep_right hGc hFc hFG.symm hFempty
    exact ⟨V, U, hVo, hUo, hFV, hGU, hUV.symm⟩
  · exact sep_right hFc hGc hFG hGempty

/-- `PointedTail A x₀ B` is completely normal whenever `{x₀}` is closed in completely normal `A`
and any two points of `B` are comparable in specialization. -/
theorem completelyNormalSpace [CompletelyNormalSpace A]
    (hx₀ : IsClosed ({x₀} : Set A)) (hBtot : ∀ b₁ b₂ : B, b₁ ⤳ b₂ ∨ b₂ ⤳ b₁) :
    CompletelyNormalSpace (PointedTail A x₀ B) := by
  refine ⟨fun F G hFG hGF ↦ separatedNhds_iff_disjoint.1 ?_⟩
  have hno_both : inr ⁻¹' F = ∅ ∨ inr ⁻¹' G = ∅ := by
    by_contra h
    push Not at h
    obtain ⟨b₁, hb₁⟩ := h.1
    obtain ⟨b₂, hb₂⟩ := h.2
    rcases hBtot b₁ b₂ with h12 | h21
    · have hmem : inr b₂ ∈ closure F :=
        closure_mono (singleton_subset_iff.2 (show inr b₁ ∈ F from hb₁))
          (h12.map continuous_inr).mem_closure
      exact disjoint_left.1 hFG hmem hb₂
    · have hmem : inr b₁ ∈ closure G :=
        closure_mono (singleton_subset_iff.2 (show inr b₂ ∈ G from hb₂))
          (h21.map continuous_inr).mem_closure
      exact disjoint_right.1 hGF hmem hb₁
  have sep_both_empty : inr ⁻¹' F = ∅ → inr ⁻¹' G = ∅ →
      ∃ U V, IsOpen U ∧ IsOpen V ∧ F ⊆ U ∧ G ⊆ V ∧ Disjoint U V := by
    intro hFe hGe
    have h1 : Disjoint (closure (inl ⁻¹' F)) (inl ⁻¹' G) :=
      (hFG.preimage inl).mono_left (continuous_inl.closure_preimage_subset F)
    have h2 : Disjoint (inl ⁻¹' F) (closure (inl ⁻¹' G)) :=
      (hGF.preimage inl).mono_right (continuous_inl.closure_preimage_subset G)
    obtain ⟨U, V, hUo, hVo, hFU, hGV, hUV⟩ := separatedNhds_iff_disjoint.2 (completely_normal h1 h2)
    refine ⟨inl '' U, inl '' V, isOpenEmbedding_inl.isOpenMap U hUo,
      isOpenEmbedding_inl.isOpenMap V hVo, ?_, ?_, disjoint_image_of_injective inl_injective hUV⟩
    · rintro (a | b) hz
      · exact ⟨a, hFU hz, rfl⟩
      · exact (show b ∈ (∅ : Set B) from hFe ▸ hz).elim
    · rintro (a | b) hz
      · exact ⟨a, hGV hz, rfl⟩
      · exact (show b ∈ (∅ : Set B) from hGe ▸ hz).elim
  have sep_one_empty : ∀ {P Q : Set (PointedTail A x₀ B)},
      Disjoint (closure P) Q → Disjoint P (closure Q) →
      (inr ⁻¹' P).Nonempty → inr ⁻¹' Q = ∅ →
      ∃ U V, IsOpen U ∧ IsOpen V ∧ P ⊆ U ∧ Q ⊆ V ∧ Disjoint U V := by
    intro P Q hPQ hQP ⟨b₀, hb₀P⟩ hQe
    have hx₀_notclQ : x₀ ∉ closure (inl ⁻¹' Q) := fun hxcl ↦ by
      have h1 : inl x₀ ∈ closure Q := by
        have hsub : (inl : A → PointedTail A x₀ B) '' closure (inl ⁻¹' Q) ⊆
            closure ((inl : A → PointedTail A x₀ B) '' (inl ⁻¹' Q)) :=
          image_closure_subset_closure_image continuous_inl
        exact closure_mono (image_preimage_subset inl Q) (hsub ⟨x₀, hxcl, rfl⟩)
      have h2 : inr b₀ ∈ closure Q :=
        isClosed_closure.closure_subset_iff.2 (singleton_subset_iff.2 h1)
          (specializes_inl_inr b₀).mem_closure
      exact disjoint_left.1 hQP hb₀P h2
    have h1 : Disjoint (closure (inl ⁻¹' P ∪ {x₀})) (inl ⁻¹' Q) := by
      rw [closure_union, hx₀.closure_eq, disjoint_union_left]
      refine ⟨(hPQ.preimage inl).mono_left (continuous_inl.closure_preimage_subset P), ?_⟩
      rw [disjoint_singleton_left]
      exact fun hxQ ↦ hx₀_notclQ (subset_closure hxQ)
    have h2 : Disjoint (inl ⁻¹' P ∪ {x₀}) (closure (inl ⁻¹' Q)) := by
      rw [disjoint_union_left]
      exact ⟨(hQP.preimage inl).mono_right (continuous_inl.closure_preimage_subset Q),
        disjoint_singleton_left.2 hx₀_notclQ⟩
    obtain ⟨U, V, hUo, hVo, hPU, hQV, hUV⟩ := separatedNhds_iff_disjoint.2 (completely_normal h1 h2)
    refine ⟨inl '' U ∪ inr '' univ, inl '' V,
      isOpen_union_image hUo isOpen_univ (hPU (Or.inr rfl)),
      isOpenEmbedding_inl.isOpenMap V hVo, ?_, ?_, ?_⟩
    · rintro (a | b) hz
      · exact Or.inl ⟨a, hPU (Or.inl hz), rfl⟩
      · exact Or.inr ⟨b, trivial, rfl⟩
    · rintro (a | b) hz
      · exact ⟨a, hQV hz, rfl⟩
      · exact (show b ∈ (∅ : Set B) from hQe ▸ hz).elim
    · rw [disjoint_union_left]
      refine ⟨disjoint_image_of_injective inl_injective hUV, ?_⟩
      rw [disjoint_left]
      rintro _ ⟨b, -, rfl⟩ ⟨a, -, h⟩
      exact inl_ne_inr a b h
  rcases hno_both with hFe | hGe
  · rcases (inr ⁻¹' G).eq_empty_or_nonempty with hGe | hGne
    · exact sep_both_empty hFe hGe
    · obtain ⟨U, V, hUo, hVo, hGU, hFV, hUV⟩ := sep_one_empty hGF.symm hFG.symm hGne hFe
      exact ⟨V, U, hVo, hUo, hFV, hGU, hUV.symm⟩
  · rcases (inr ⁻¹' F).eq_empty_or_nonempty with hFe | hFne
    · exact sep_both_empty hFe hGe
    · exact sep_one_empty hFG hGF hFne hGe

/-- `PointedTail A x₀ B` is connected whenever `A` and `B` are connected (and `B` is nonempty). -/
theorem preconnectedSpace [PreconnectedSpace A] [PreconnectedSpace B] [Nonempty B] :
    PreconnectedSpace (PointedTail A x₀ B) := by
  obtain ⟨b₀⟩ := ‹Nonempty B›
  refine ⟨?_⟩
  have hU : (univ : Set (PointedTail A x₀ B)) =
      (inl '' univ ∪ {inr b₀}) ∪ (inr '' univ) := by
    ext (a | b)
    · exact ⟨fun _ ↦ Or.inl (Or.inl ⟨a, trivial, rfl⟩), fun _ ↦ trivial⟩
    · exact ⟨fun _ ↦ Or.inr ⟨b, trivial, rfl⟩, fun _ ↦ trivial⟩
  rw [hU]
  have h1 : IsPreconnected
      ((inl '' (univ : Set A) ∪ {inr b₀}) : Set (PointedTail A x₀ B)) := by
    refine IsPreconnected.subset_closure (isPreconnected_univ.image inl continuous_inl.continuousOn)
      subset_union_left ?_
    refine union_subset subset_closure (singleton_subset_iff.2 ?_)
    exact closure_mono (singleton_subset_iff.2 (⟨x₀, trivial, rfl⟩ : inl x₀ ∈ inl '' univ))
      (specializes_inl_inr b₀).mem_closure
  have h2 : IsPreconnected ((inr '' (univ : Set B)) : Set (PointedTail A x₀ B)) :=
    isPreconnected_univ.image inr continuous_inr.continuousOn
  exact h1.union (inr b₀) (Or.inr rfl) ⟨b₀, trivial, rfl⟩ h2

/-- `PointedTail A x₀ B` is path connected whenever `A` is path connected. -/
theorem pathPreconnectedSpace [PathPreconnectedSpace A] :
    PathPreconnectedSpace (PointedTail A x₀ B) := by
  refine ⟨fun z₁ z₂ ↦ ?_⟩
  have hto : ∀ z : PointedTail A x₀ B, Joined (inl x₀) z := fun z ↦ by
    rcases z with a | b
    · exact (PathPreconnectedSpace.joined x₀ a).map continuous_inl
    · exact joinedIn_univ.1 ((specializes_inl_inr b).joinedIn (mem_univ _) (mem_univ _))
  exact (hto z₁).symm.trans (hto z₂)

/-- Failure of path connectedness in `A` passes to `PointedTail A x₀ B`. -/
theorem not_pathPreconnectedSpace (h : ¬PathPreconnectedSpace A) :
    ¬PathPreconnectedSpace (PointedTail A x₀ B) := fun _ ↦
  h ⟨fun a₁ a₂ ↦ (PathPreconnectedSpace.joined (inl a₁ : PointedTail A x₀ B) (inl a₂)).map
    continuous_retract⟩

/-- `PointedTail A x₀ B` is locally connected whenever `A` and `B` are locally connected. -/
theorem locallyConnectedSpace [LocallyConnectedSpace A] [LocallyConnectedSpace B] :
    LocallyConnectedSpace (PointedTail A x₀ B) := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro z W hW
  obtain ⟨W', hW'W, hW'o, hzW'⟩ := mem_nhds_iff.1 hW
  rcases z with a | b
  · obtain ⟨U, hUW', hUo, haU, hUc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 ‹_› a (inl ⁻¹' W')
        (hW'o.1.mem_nhds hzW')
    exact ⟨inl '' U, (image_subset_iff.2 hUW').trans hW'W,
      isOpenEmbedding_inl.isOpenMap U hUo, ⟨a, haU, rfl⟩,
      hUc.image inl continuous_inl.continuousOn⟩
  · have hx₀W' : x₀ ∈ inl ⁻¹' W' := hW'o.2.2 ⟨b, hzW'⟩
    obtain ⟨U, hUW', hUo, hx₀U, hUc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 ‹_› x₀ (inl ⁻¹' W')
        (hW'o.1.mem_nhds hx₀W')
    obtain ⟨V, hVW', hVo, hbV, hVc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 ‹_› b (inr ⁻¹' W')
        (hW'o.2.1.mem_nhds hzW')
    refine ⟨inl '' U ∪ inr '' V,
      (union_subset (image_subset_iff.2 hUW') (image_subset_iff.2 hVW')).trans hW'W,
      isOpen_union_image hUo hVo hx₀U, Or.inr ⟨b, hbV, rfl⟩, ?_⟩
    have h1 : IsPreconnected (inl '' U ∪ {inr b} : Set (PointedTail A x₀ B)) := by
      refine IsPreconnected.subset_closure
        (hUc.isPreconnected.image inl continuous_inl.continuousOn)
        subset_union_left (union_subset subset_closure (singleton_subset_iff.2 ?_))
      exact closure_mono (singleton_subset_iff.2 (⟨x₀, hx₀U, rfl⟩ : inl x₀ ∈ inl '' U))
        (specializes_inl_inr b).mem_closure
    have h2 : IsPreconnected (inr '' V : Set (PointedTail A x₀ B)) :=
      hVc.isPreconnected.image inr continuous_inr.continuousOn
    have hEq : (inl '' U ∪ {inr b} : Set (PointedTail A x₀ B)) ∪ inr '' V =
        inl '' U ∪ inr '' V := by
      ext w
      simp only [mem_union, mem_singleton_iff]
      constructor
      · rintro ((h | rfl) | h)
        · exact Or.inl h
        · exact Or.inr ⟨b, hbV, rfl⟩
        · exact Or.inr h
      · rintro (h | h)
        · exact Or.inl (Or.inl h)
        · exact Or.inr h
    refine ⟨⟨inr b, Or.inr ⟨b, hbV, rfl⟩⟩, ?_⟩
    rw [← hEq]
    exact h1.union (inr b) (Or.inr rfl) ⟨b, hbV, rfl⟩ h2

/-- Failure of local connectedness in `A` passes to `PointedTail A x₀ B`. -/
theorem not_locallyConnectedSpace (h : ¬LocallyConnectedSpace A) :
    ¬LocallyConnectedSpace (PointedTail A x₀ B) := fun _ ↦
  h (isOpenEmbedding_inl (x₀ := x₀) (B := B)).locallyConnectedSpace

/-- Failure of local path connectedness in `A` passes to `PointedTail A x₀ B`. -/
theorem not_locallyPathConnectedSpace (h : ¬LocallyPathConnectedSpace A) :
    ¬LocallyPathConnectedSpace (PointedTail A x₀ B) := fun _ ↦
  h (isOpenEmbedding_inl (x₀ := x₀) (B := B)).locallyPathConnectedSpace

/-- `PointedTail A x₀ B` is first countable whenever `A` and `B` are first countable. -/
theorem firstCountableTopology [FirstCountableTopology A] [FirstCountableTopology B] :
    FirstCountableTopology (PointedTail A x₀ B) := by
  refine ⟨fun z ↦ ?_⟩
  rcases z with a | b
  · change (𝓝 (inl a : PointedTail A x₀ B)).IsCountablyGenerated
    rw [← isOpenEmbedding_inl.map_nhds_eq a]
    exact inferInstance
  · obtain ⟨U, hUanti, hUbas⟩ := (nhds_basis_opens x₀).exists_antitone_subbasis
    obtain ⟨V, hVanti, hVbas⟩ := (nhds_basis_opens b).exists_antitone_subbasis
    have hbasis : (𝓝 (inr b : PointedTail A x₀ B)).HasBasis (fun _ : ℕ ↦ True)
        (fun n ↦ inl '' U n ∪ inr '' V n) := by
      refine ⟨fun S ↦ ?_⟩
      constructor
      · intro hS
        obtain ⟨W, hWS, hWo, hbW⟩ := mem_nhds_iff.1 hS
        obtain ⟨n₁, hn₁⟩ := hUbas.mem_iff.1 (hWo.1.mem_nhds (hWo.2.2 ⟨b, hbW⟩))
        obtain ⟨n₂, hn₂⟩ := hVbas.mem_iff.1 (hWo.2.1.mem_nhds hbW)
        refine ⟨max n₁ n₂, trivial, Subset.trans (union_subset ?_ ?_) hWS⟩
        · exact image_subset_iff.2 ((hUbas.antitone (le_max_left n₁ n₂)).trans hn₁)
        · exact image_subset_iff.2 ((hVbas.antitone (le_max_right n₁ n₂)).trans hn₂)
      · rintro ⟨n, -, hn⟩
        exact mem_of_superset
          ((isOpen_union_image (hUanti n).2 (hVanti n).2 (hUanti n).1).mem_nhds
            (Or.inr ⟨b, (hVanti n).1, rfl⟩)) hn
    change (𝓝 (inr b : PointedTail A x₀ B)).IsCountablyGenerated
    exact hbasis.isCountablyGenerated

/-- `PointedTail A x₀ B` is separable whenever `A` is separable. -/
theorem separableSpace [SeparableSpace A] : SeparableSpace (PointedTail A x₀ B) := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense A
  refine ⟨⟨inl '' D, hDc.image _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨z, hzU⟩
  have hne : (inl ⁻¹' U).Nonempty := by
    rcases z with a | b
    · exact ⟨a, hzU⟩
    · exact ⟨x₀, hUo.2.2 ⟨b, hzU⟩⟩
  obtain ⟨d, hdU, hdD⟩ := hDd.inter_open_nonempty (inl ⁻¹' U) hUo.1 hne
  exact ⟨inl d, hdU, mem_image_of_mem _ hdD⟩

/-- `PointedTail A x₀ B` is countably compact whenever `A` and `B` are countably compact. -/
theorem countablyCompactSpace [CountablyCompactSpace A] [CountablyCompactSpace B] :
    CountablyCompactSpace (PointedTail A x₀ B) := by
  refine ⟨isCountablyCompact_iff_countable_open_cover'.2 fun U hUo hUcov ↦ ?_⟩
  have hAcov : (univ : Set A) ⊆ ⋃ n, inl ⁻¹' U n := fun a _ ↦ by
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hUcov (mem_univ (inl a)))
    exact mem_iUnion.2 ⟨n, hn⟩
  have hBcov : (univ : Set B) ⊆ ⋃ n, inr ⁻¹' U n := fun b _ ↦ by
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hUcov (mem_univ (inr b)))
    exact mem_iUnion.2 ⟨n, hn⟩
  obtain ⟨tA, htAf, htA⟩ :=
    isCountablyCompact_iff_countable_open_cover'.1
      (CountablyCompactSpace.isCountablyCompact_univ (E := A))
      (fun n ↦ inl ⁻¹' U n) (fun n ↦ (hUo n).1) hAcov
  obtain ⟨tB, htBf, htB⟩ :=
    isCountablyCompact_iff_countable_open_cover'.1
      (CountablyCompactSpace.isCountablyCompact_univ (E := B))
      (fun n ↦ inr ⁻¹' U n) (fun n ↦ (hUo n).2.1) hBcov
  refine ⟨tA ∪ tB, htAf.union htBf, fun z _ ↦ ?_⟩
  rcases z with a | b
  · obtain ⟨n, hn, ha⟩ := mem_iUnion₂.1 (htA (mem_univ a))
    exact mem_iUnion₂.2 ⟨n, Or.inl hn, ha⟩
  · obtain ⟨n, hn, hb⟩ := mem_iUnion₂.1 (htB (mem_univ b))
    exact mem_iUnion₂.2 ⟨n, Or.inr hn, hb⟩

/-- Failure of countable compactness in `A` passes to `PointedTail A x₀ B`. -/
theorem not_countablyCompactSpace (h : ¬CountablyCompactSpace A) :
    ¬CountablyCompactSpace (PointedTail A x₀ B) := fun hcc ↦ by
  apply h
  rw [← isCountablyCompact_univ_iff, ← retract_surjective (x₀ := x₀) (B := B) |>.range_eq,
    ← image_univ]
  exact hcc.isCountablyCompact_univ.image continuous_retract

/-- `PointedTail A x₀ B` is sequentially compact whenever `A` and `B` are sequentially compact. -/
theorem seqCompactSpace [SeqCompactSpace A] [SeqCompactSpace B] :
    SeqCompactSpace (PointedTail A x₀ B) := by
  classical
  refine ⟨fun f _ ↦ ?_⟩
  by_cases hA : {n : ℕ | ∃ a : A, f n = inl a}.Infinite
  · let φ : ℕ → ℕ := Nat.nth (fun n ↦ ∃ a : A, f n = inl a)
    have hφ : StrictMono φ := Nat.nth_strictMono hA
    have hφmem : ∀ k, ∃ a : A, f (φ k) = inl a := fun k ↦ Nat.nth_mem_of_infinite hA k
    choose g hg using hφmem
    obtain ⟨a, -, ψ, hψ, ha⟩ := SeqCompactSpace.isSeqCompact_univ (x := g) (fun _ ↦ mem_univ _)
    refine ⟨inl a, mem_univ _, φ ∘ ψ, hφ.comp hψ, ?_⟩
    have hcomp : f ∘ (φ ∘ ψ) = inl ∘ (g ∘ ψ) := funext fun k ↦ hg (ψ k)
    rw [hcomp]
    exact (continuous_inl.tendsto a).comp ha
  · have hB : {n : ℕ | ∃ b : B, f n = inr b}.Infinite := by
      have hfin : {n : ℕ | ∃ a : A, f n = inl a}.Finite := Set.not_infinite.1 hA
      have hcompl : ({n : ℕ | ∃ a : A, f n = inl a})ᶜ.Infinite := hfin.infinite_compl
      exact hcompl.mono fun n hn ↦ by
        rcases hf : f n with a | b
        · exact (hn ⟨a, hf⟩).elim
        · exact ⟨b, hf⟩
    let φ : ℕ → ℕ := Nat.nth (fun n ↦ ∃ b : B, f n = inr b)
    have hφ : StrictMono φ := Nat.nth_strictMono hB
    have hφmem : ∀ k, ∃ b : B, f (φ k) = inr b := fun k ↦ Nat.nth_mem_of_infinite hB k
    choose g hg using hφmem
    obtain ⟨b, -, ψ, hψ, hb⟩ := SeqCompactSpace.isSeqCompact_univ (x := g) (fun _ ↦ mem_univ _)
    refine ⟨inr b, mem_univ _, φ ∘ ψ, hφ.comp hψ, ?_⟩
    have hcomp : f ∘ (φ ∘ ψ) = inr ∘ (g ∘ ψ) := funext fun k ↦ hg (ψ k)
    rw [hcomp]
    exact (continuous_inr.tendsto b).comp hb

/-- Failure of sequential compactness in `A` passes to `PointedTail A x₀ B`. -/
theorem not_seqCompactSpace (h : ¬SeqCompactSpace A) :
    ¬SeqCompactSpace (PointedTail A x₀ B) := fun hsc ↦ by
  apply h
  refine ⟨fun g _ ↦ ?_⟩
  obtain ⟨z, -, φ, hφ, hz⟩ := hsc.isSeqCompact_univ (x := inl ∘ g) (fun _ ↦ mem_univ _)
  exact ⟨retract z, mem_univ _, φ, hφ, by
    simpa only [Function.comp_def, retract_inl] using (continuous_retract.tendsto z).comp hz⟩

/-- `PointedTail A x₀ B` is weakly locally compact whenever `A` and `B` are. -/
theorem weaklyLocallyCompactSpace [WeaklyLocallyCompactSpace A] [WeaklyLocallyCompactSpace B] :
    WeaklyLocallyCompactSpace (PointedTail A x₀ B) := by
  refine ⟨fun z ↦ ?_⟩
  rcases z with a | b
  · obtain ⟨K, hKc, hKnhd⟩ := exists_compact_mem_nhds a
    refine ⟨inl '' K, hKc.image continuous_inl, ?_⟩
    change inl '' K ∈ 𝓝 (inl a)
    rw [← isOpenEmbedding_inl.map_nhds_eq a]
    exact Filter.image_mem_map hKnhd
  · obtain ⟨KA, hKAc, hKAnhd⟩ := exists_compact_mem_nhds x₀
    obtain ⟨KB, hKBc, hKBnhd⟩ := exists_compact_mem_nhds b
    obtain ⟨U, hUKA, hUo, hx₀U⟩ := mem_nhds_iff.1 hKAnhd
    obtain ⟨V, hVKB, hVo, hbV⟩ := mem_nhds_iff.1 hKBnhd
    refine ⟨inl '' KA ∪ inr '' KB,
      (hKAc.image continuous_inl).union (hKBc.image continuous_inr),
      mem_of_superset ((isOpen_union_image hUo hVo hx₀U).mem_nhds (Or.inr ⟨b, hbV, rfl⟩))
        (union_subset_union (image_mono hUKA) (image_mono hVKB))⟩

/-- Failure of weak local compactness in `B` passes to `PointedTail A x₀ B`. -/
theorem not_weaklyLocallyCompactSpace_right (h : ¬WeaklyLocallyCompactSpace B) :
    ¬WeaklyLocallyCompactSpace (PointedTail A x₀ B) := fun _ ↦
  h (isClosedEmbedding_inr (x₀ := x₀) (B := B)).weaklyLocallyCompactSpace

/-- Failure of Lindelöfness in `B` passes to `PointedTail A x₀ B`. -/
theorem not_lindelofSpace_right (h : ¬LindelofSpace B) :
    ¬LindelofSpace (PointedTail A x₀ B) := fun _ ↦ by
  apply h
  rw [← isLindelof_univ_iff,
    (isClosedEmbedding_inr (x₀ := x₀) (B := B)).isInducing.isLindelof_iff, image_univ]
  exact (isClosedEmbedding_inr (x₀ := x₀) (B := B)).isClosed_range.isLindelof

/-- Failure of compactness in `B` passes to `PointedTail A x₀ B`. -/
theorem not_compactSpace_right (h : ¬CompactSpace B) :
    ¬CompactSpace (PointedTail A x₀ B) := fun _ ↦
  h (isClosedEmbedding_inr (x₀ := x₀) (B := B)).compactSpace

/-- Failure of σ-compactness in `B` passes to `PointedTail A x₀ B`. -/
theorem not_sigmaCompactSpace_right (h : ¬SigmaCompactSpace B) :
    ¬SigmaCompactSpace (PointedTail A x₀ B) := fun _ ↦
  h (isClosedEmbedding_inr (x₀ := x₀) (B := B)).sigmaCompactSpace

end PointedTail

/-! ### 2. Countable power `ℕ → LeftRay` -/

/-- Any two points in `LeftRay` are comparable in specialization. -/
theorem leftRay_specializes_total (a b : LeftRay) : a ⤳ b ∨ b ⤳ a := by
  rcases le_total a b with hab | hba
  · exact Or.inl (LeftRay.specializes_iff.2 hab)
  · exact Or.inr (LeftRay.specializes_iff.2 hba)

/-- `LeftRay` is ultraconnected. -/
theorem leftRay_ultraconnectedSpace : UltraconnectedSpace LeftRay := by
  rw [ultraconnectedSpace_iff_exists_specializes]
  intro a b
  exact ⟨max a b, LeftRay.specializes_iff.2 (le_max_left a b),
    LeftRay.specializes_iff.2 (le_max_right a b)⟩

/-- `ℕ → LeftRay` is ultraconnected (hence normal, connected, and path connected). -/
theorem piNat_leftRay_ultraconnectedSpace : UltraconnectedSpace (ℕ → LeftRay) := by
  rw [ultraconnectedSpace_iff_exists_specializes]
  intro f g
  refine ⟨fun k ↦ max (f k) (g k), ?_, ?_⟩
  · rw [specializes_pi]
    intro k
    exact LeftRay.specializes_iff.2 (le_max_left _ _)
  · rw [specializes_pi]
    intro k
    exact LeftRay.specializes_iff.2 (le_max_right _ _)

/-- `ℕ → LeftRay` is sequentially compact (every sequence converges to its coordinatewise upper
bound). -/
theorem piNat_leftRay_seqCompactSpace : SeqCompactSpace (ℕ → LeftRay) := by
  refine ⟨fun f _ ↦ ?_⟩
  have hbdd : ∀ k : ℕ, ∃ β : LeftRay, ∀ n : ℕ, f n k ≤ β := fun k ↦
    let ⟨β, hβ⟩ := LeftRay.bddAbove_of_countable (countable_range fun n ↦ f n k)
    ⟨β, fun n ↦ hβ ⟨n, rfl⟩⟩
  choose g hg using hbdd
  refine ⟨g, mem_univ _, id, strictMono_id, ?_⟩
  rw [tendsto_pi_nhds]
  intro k
  rw [tendsto_nhds]
  intro U hUo hgkU
  refine Filter.Eventually.of_forall fun n ↦ ?_
  exact (LeftRay.specializes_iff.2 (hg k n)).mem_open hUo hgkU

/-- `ℕ → LeftRay` is not weakly locally compact (every compact neighbourhood projects surjectively
onto almost all coordinates, which would make `LeftRay` compact). -/
theorem piNat_leftRay_not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace (ℕ → LeftRay) := by
  intro h
  obtain ⟨K, hKc, hKnhd⟩ := h.exists_compact_mem_nhds (fun _ ↦ (⊥ : LeftRay))
  rw [nhds_pi, Filter.mem_pi'] at hKnhd
  obtain ⟨J, t, ht, hsub⟩ := hKnhd
  obtain ⟨j, hj⟩ : ∃ j : ℕ, j ∉ J := Infinite.exists_notMem_finset J
  have hsurj : (fun f : ℕ → LeftRay ↦ f j) '' K = univ := by
    refine eq_univ_of_forall fun α ↦ ?_
    refine ⟨Function.update (fun _ ↦ (⊥ : LeftRay)) j α, hsub ?_, by simp only [update_self]⟩
    intro i hi
    have hij : i ≠ j := fun hEq ↦ hj (hEq ▸ hi)
    simp only [Function.update_of_ne hij]
    exact mem_of_mem_nhds (ht i)
  have hcomp : CompactSpace LeftRay := by
    rw [← isCompact_univ_iff, ← hsurj]
    exact hKc.image (continuous_apply j)
  exact LeftRay.not_compactSpace hcomp

/-- `ℕ → LeftRay` is locally path connected: every basic open box is closed downward under
specialization, so any two points in it join via their coordinatewise minimum. -/
theorem piNat_leftRay_locallyPathConnectedSpace : LocallyPathConnectedSpace (ℕ → LeftRay) := by
  refine ⟨fun f ↦ ⟨fun W ↦ ⟨fun hW ↦ ?_, fun ⟨U, ⟨hUnhd, _⟩, hUW⟩ ↦ mem_of_superset hUnhd hUW⟩⟩⟩
  rw [nhds_pi, Filter.mem_pi'] at hW
  obtain ⟨J, t, ht, hJt⟩ := hW
  have hopen : ∀ k : ℕ, ∃ u : Set LeftRay, u ⊆ t k ∧ IsOpen u ∧ f k ∈ u := fun k ↦
    mem_nhds_iff.1 (ht k)
  choose u huSub huOpen hfu using hopen
  let U : Set (ℕ → LeftRay) := (J : Set ℕ).pi u
  have hUo : IsOpen U := isOpen_set_pi J.finite_toSet fun k _ ↦ huOpen k
  have hfU : f ∈ U := fun k _ ↦ hfu k
  have hUW : U ⊆ W := fun g hg ↦ hJt fun k hk ↦ huSub k (hg k hk)
  refine ⟨U, ⟨hUo.mem_nhds hfU, ⟨f, hfU, fun g hg ↦ ?_⟩⟩, hUW⟩
  let h : ℕ → LeftRay := fun k ↦ min (f k) (g k)
  have hhU : h ∈ U := fun k hk ↦
    (LeftRay.specializes_iff.2 (min_le_left (f k) (g k))).mem_open (huOpen k) (hfu k)
  have hhf : h ⤳ f := specializes_pi.2 fun k ↦ LeftRay.specializes_iff.2 (min_le_left (f k) (g k))
  have hhg : h ⤳ g := specializes_pi.2 fun k ↦ LeftRay.specializes_iff.2 (min_le_right (f k) (g k))
  exact (hhf.joinedIn hhU hfU).symm.trans (hhg.joinedIn hhU hg)

/-- `ℕ → LeftRay` is separable: the constant-`⊥` function specializes to every point, so its
singleton is dense. -/
theorem piNat_leftRay_separableSpace : SeparableSpace (ℕ → LeftRay) := by
  refine ⟨⟨{fun _ : ℕ ↦ (⊥ : LeftRay)}, countable_singleton _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨g, hgU⟩
  have hspec : (fun _ : ℕ ↦ (⊥ : LeftRay)) ⤳ g :=
    specializes_pi.2 fun k ↦ LeftRay.specializes_iff.2 bot_le
  exact ⟨fun _ ↦ (⊥ : LeftRay), hspec.mem_open hUo hgU, rfl⟩

/-- `CofiniteTopology ℕ` is sequentially compact. -/
theorem cofiniteNat_seqCompactSpace : SeqCompactSpace (CofiniteTopology ℕ) := by
  classical
  refine ⟨fun f _ ↦ ?_⟩
  by_cases h : ∃ a : CofiniteTopology ℕ, {n : ℕ | f n = a}.Infinite
  · obtain ⟨a, hinf⟩ := h
    let φ : ℕ → ℕ := Nat.nth (fun n ↦ f n = a)
    refine ⟨a, mem_univ _, φ, Nat.nth_strictMono hinf, ?_⟩
    have hconst : f ∘ φ = fun _ ↦ a := funext fun k ↦ Nat.nth_mem_of_infinite hinf k
    rw [hconst]
    exact tendsto_const_nhds
  · push Not at h
    refine ⟨CofiniteTopology.of 0, mem_univ _, id, strictMono_id, ?_⟩
    rw [tendsto_nhds]
    intro U hUo h0U
    have hcomplFin : Uᶜ.Finite :=
      CofiniteTopology.isOpen_iff.1 hUo ⟨_, h0U⟩
    have hbadFin : (f ⁻¹' Uᶜ).Finite := by
      have hEq : f ⁻¹' Uᶜ = ⋃ a ∈ Uᶜ, {n : ℕ | f n = a} := by
        ext n
        simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_iUnion, mem_ofPred_eq,
            exists_prop, exists_eq_right']
      rw [hEq]
      exact hcomplFin.biUnion fun a _ ↦ h a
    change ∀ᶠ n in atTop, f n ∈ U
    rw [Filter.eventually_atTop]
    obtain ⟨N, hN⟩ := hbadFin.bddAbove
    refine ⟨N + 1, fun n hn ↦ ?_⟩
    by_contra hnot
    exact (Nat.lt_succ_of_le (hN hnot)).not_ge hn

/-- `CofiniteTopology ℕ` is not locally path connected, since every nonempty open set is infinite
while every path component is a singleton. -/
theorem cofiniteNat_not_locallyPathConnectedSpace :
    ¬LocallyPathConnectedSpace (CofiniteTopology ℕ) := by
  intro h
  have hmem : (univ : Set (CofiniteTopology ℕ)) ∈ 𝓝 (CofiniteTopology.of 0) := univ_mem
  obtain ⟨U, ⟨hUnhd, hUpc⟩, -⟩ :=
    (h.path_connected_basis (CofiniteTopology.of 0)).mem_iff.1 hmem
  obtain ⟨V, hVU, hVo, h0V⟩ := mem_nhds_iff.1 hUnhd
  have hVinf : V.Infinite := by
    simpa only [compl_compl] using (CofiniteTopology.isOpen_iff.1 hVo ⟨_, h0V⟩).infinite_compl
  obtain ⟨x, hxV, hxne⟩ := (hVinf.sdiff (finite_singleton (CofiniteTopology.of 0))).nonempty
  have hjoin : Joined (CofiniteTopology.of 0) x :=
    (hUpc.joinedIn _ (hVU h0V) _ (hVU hxV)).joined
  have hxmem : x ∈ pathComponent (CofiniteTopology.of 0) := hjoin
  rw [CofiniteNat.pathComponent_eq_singleton] at hxmem
  exact hxne hxmem

/-! ### 3. Local path connectedness of `ConnectedEberleinComb.Space` -/

/-- Moving along a single hair `{t} × [0, 1]` in `ConnectedEberleinComb.Space` is continuous. -/
private theorem connectedEberleinComb_continuous_hair (t : I) :
    Continuous (fun s : I ↦ (⟨t, s⟩ : ConnectedEberleinComb.Space)) := by
  rw [ConnectedEberleinComb.isEmbedding_emb.continuous_iff]
  refine continuous_pi fun γ ↦ ?_
  cases γ with
  | none => exact (continuous_const : Continuous fun _ : I ↦ (t : ℝ))
  | some u =>
    by_cases hu : u = t
    · simpa [ConnectedEberleinComb.emb, hu] using
        (continuous_subtypeVal : Continuous (Subtype.val : I → ℝ))
    · simpa only [comp_apply, ConnectedEberleinComb.emb, hu, ↓reduceIte] using continuous_const

/-- Moving along the base line `[0, 1] × {0}` in `ConnectedEberleinComb.Space` is continuous. -/
private theorem connectedEberleinComb_continuous_baseLine :
    Continuous (fun t : I ↦ (⟨t, 0⟩ : ConnectedEberleinComb.Space)) := by
  rw [ConnectedEberleinComb.isEmbedding_emb.continuous_iff]
  refine continuous_pi fun γ ↦ ?_
  cases γ with
  | none => exact continuous_subtypeVal
  | some u =>
    have hEq : (fun t : I ↦ ConnectedEberleinComb.emb ⟨t, 0⟩ (some u)) = fun _ ↦ (0 : ℝ) := by
      ext t
      simp only [ConnectedEberleinComb.emb, Icc.coe_zero, ite_self]
    change Continuous (fun t : I ↦ ConnectedEberleinComb.emb ⟨t, 0⟩ (some u))
    rw [hEq]
    exact continuous_const

/-- `ConnectedEberleinComb.Space` is locally path connected: above the base line each hair
`{t} × (0, 1]` is open and locally Euclidean, while every basic open box around `(t₀, 0)` is
star-shaped along hairs down to the base and horizontally along the base to `(t₀, 0)`. -/
theorem connectedEberleinComb_locallyPathConnectedSpace :
    LocallyPathConnectedSpace ConnectedEberleinComb.Space := by
  classical
  refine ⟨fun x ↦ ⟨fun W ↦ ⟨fun hW' ↦ ?_, fun ⟨U, ⟨hUnhd, _⟩, hUW⟩ ↦ mem_of_superset hUnhd hUW⟩⟩⟩
  rw [ConnectedEberleinComb.isEmbedding_emb.nhds_eq_comap, nhds_pi, Filter.mem_comap] at hW'
  obtain ⟨S, hS, hSW⟩ := hW'
  rw [Filter.mem_pi'] at hS
  obtain ⟨F, t, ht, hFt⟩ := hS
  let F' : Finset (Option I) := insert none (insert (some x.base) F)
  have hFball : ∀ γ : Option I, ∃ δ : ℝ, 0 < δ ∧
      Metric.ball (ConnectedEberleinComb.emb x γ) δ ⊆ t γ := fun γ ↦
    Metric.mem_nhds_iff.1 (ht γ)
  choose δ hδpos hδsub using hFball
  let ε₀ : ℝ := F'.inf' (Finset.insert_nonempty _ _) δ
  have hε₀pos : 0 < ε₀ := (Finset.lt_inf'_iff _).2 fun γ _ ↦ hδpos γ
  have hε₀le : ∀ γ ∈ F', ε₀ ≤ δ γ := fun γ hγ ↦ Finset.inf'_le δ hγ
  by_cases hh : (x.height : ℝ) = 0
  · let U : Set ConnectedEberleinComb.Space :=
      ConnectedEberleinComb.emb ⁻¹'
        Set.pi (F' : Set (Option I)) (fun γ ↦ Metric.ball (ConnectedEberleinComb.emb x γ) ε₀)
    have hUo : IsOpen U :=
      (isOpen_set_pi F'.finite_toSet fun _ _ ↦ Metric.isOpen_ball).preimage
        ConnectedEberleinComb.continuous_emb
    have hxU : x ∈ U := fun _ _ ↦ Metric.mem_ball_self hε₀pos
    have hUW : U ⊆ W := fun y hy ↦ hSW (hFt fun γ hγ ↦
      hδsub γ (Metric.ball_subset_ball (hε₀le γ (Finset.mem_insert_of_mem
        (Finset.mem_insert_of_mem hγ))) (hy γ (Finset.mem_insert_of_mem
        (Finset.mem_insert_of_mem hγ)))))
    refine ⟨U, ⟨hUo.mem_nhds hxU, ⟨x, hxU, fun y hy ↦ ?_⟩⟩, hUW⟩
    have hx0 : x = ⟨x.base, 0⟩ := by
      cases x with | mk b h =>
        simp only [ConnectedEberleinComb.Space.mk.injEq, true_and]
        exact Subtype.ext hh
    have h1 : JoinedIn U y ⟨y.base, 0⟩ := by
      let f : I → ConnectedEberleinComb.Space := fun u ↦
        ⟨y.base, ⟨(1 - (u : ℝ)) * (y.height : ℝ),
          mul_nonneg (sub_nonneg.2 u.property.2) y.height.property.1,
          by nlinarith [u.property.1, u.property.2, y.height.property.1, y.height.property.2]⟩⟩
      have hfcont : Continuous f :=
        (connectedEberleinComb_continuous_hair y.base).comp
          (Continuous.subtype_mk
            ((continuous_const.sub continuous_subtypeVal).mul continuous_const) _)
      refine ⟨⟨⟨f, hfcont⟩, ?_, ?_⟩, fun u ↦ ?_⟩
      · cases y; simp only [Icc.coe_zero, sub_zero, one_mul, Subtype.coe_eta, f]
      · simp only [Icc.coe_one, sub_self, zero_mul, Icc.mk_zero, f]
      · intro γ hγ
        have hyγ : dist (ConnectedEberleinComb.emb y γ) (ConnectedEberleinComb.emb x γ) < ε₀ :=
          hy γ hγ
        cases γ with
        | none => simpa only [ConnectedEberleinComb.emb, Path.coe_mk', ContinuousMap.coe_mk,
            Metric.mem_ball, gt_iff_lt, f] using hyγ
        | some v =>
          rw [Metric.mem_ball, Real.dist_eq]
          rw [Real.dist_eq] at hyγ
          have hxγ : ConnectedEberleinComb.emb x (some v) = 0 := by
            simp only [ConnectedEberleinComb.emb, hh, ite_self]
          rw [hxγ, sub_zero] at hyγ ⊢
          by_cases hv : v = y.base
          · simp only [Path.coe_mk_mk, f, ConnectedEberleinComb.emb, hv, ↓reduceIte] at hyγ ⊢
            have hnn : 0 ≤ (1 - (u : ℝ)) * (y.height : ℝ) :=
              mul_nonneg (sub_nonneg.2 u.property.2) y.height.property.1
            rw [abs_of_nonneg hnn]
            rw [abs_of_nonneg y.height.property.1] at hyγ
            calc (1 - (u : ℝ)) * (y.height : ℝ) ≤ 1 * (y.height : ℝ) :=
                  mul_le_mul_of_nonneg_right (by linarith [u.property.1]) y.height.property.1
              _ = (y.height : ℝ) := one_mul _
              _ < ε₀ := hyγ
          · simpa only [ConnectedEberleinComb.emb, Path.coe_mk', ContinuousMap.coe_mk, hv,
              ↓reduceIte, abs_zero, gt_iff_lt, f] using hε₀pos
    have h2 : JoinedIn U ⟨y.base, 0⟩ x := by
      let g : I → ConnectedEberleinComb.Space := fun u ↦
        ⟨⟨(1 - (u : ℝ)) * (y.base : ℝ) + (u : ℝ) * (x.base : ℝ),
          add_nonneg (mul_nonneg (sub_nonneg.2 u.property.2) y.base.property.1)
            (mul_nonneg u.property.1 x.base.property.1),
          by nlinarith [u.property.1, u.property.2, y.base.property.2, x.base.property.2]⟩, 0⟩
      have hgcont : Continuous g :=
        connectedEberleinComb_continuous_baseLine.comp
          (Continuous.subtype_mk
            (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
              (continuous_subtypeVal.mul continuous_const)) _)
      refine ⟨⟨⟨g, hgcont⟩, ?_, ?_⟩, fun u ↦ ?_⟩
      · simp only [Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero, Subtype.coe_eta, g]
      · simpa [g] using hx0.symm
      · intro γ hγ
        cases γ with
        | none =>
          have hynone : |(y.base : ℝ) - (x.base : ℝ)| < ε₀ := by
            simpa [ConnectedEberleinComb.emb, Real.dist_eq] using
              hy none (Finset.mem_insert_self _ _)
          rw [Metric.mem_ball, Real.dist_eq]
          simp only [Path.coe_mk_mk, g, ConnectedEberleinComb.emb]
          have hEq : (1 - (u : ℝ)) * (y.base : ℝ) + (u : ℝ) * (x.base : ℝ) - (x.base : ℝ) =
              (1 - (u : ℝ)) * ((y.base : ℝ) - (x.base : ℝ)) := by ring
          rw [hEq, abs_mul, abs_of_nonneg (sub_nonneg.2 u.property.2)]
          calc (1 - (u : ℝ)) * |(y.base : ℝ) - (x.base : ℝ)|
              ≤ 1 * |(y.base : ℝ) - (x.base : ℝ)| :=
                mul_le_mul_of_nonneg_right (by linarith [u.property.1]) (abs_nonneg _)
            _ = |(y.base : ℝ) - (x.base : ℝ)| := one_mul _
            _ < ε₀ := hynone
        | some v =>
          rw [Metric.mem_ball, Real.dist_eq]
          simp only [ConnectedEberleinComb.emb, Path.coe_mk', ContinuousMap.coe_mk, Icc.coe_zero,
              ite_self, hh, sub_self, abs_zero, hε₀pos, g]
    exact (h1.trans h2).symm
  · have hhpos : 0 < (x.height : ℝ) := lt_of_le_of_ne x.height.property.1 (Ne.symm hh)
    let ε : ℝ := min ε₀ (x.height : ℝ)
    have hεpos : 0 < ε := lt_min hε₀pos hhpos
    let U : Set ConnectedEberleinComb.Space :=
      ConnectedEberleinComb.emb ⁻¹'
        Set.pi (F' : Set (Option I)) (fun γ ↦ Metric.ball (ConnectedEberleinComb.emb x γ) ε)
    have hUo : IsOpen U :=
      (isOpen_set_pi F'.finite_toSet fun _ _ ↦ Metric.isOpen_ball).preimage
        ConnectedEberleinComb.continuous_emb
    have hxU : x ∈ U := fun _ _ ↦ Metric.mem_ball_self hεpos
    have hUW : U ⊆ W := fun y hy ↦ hSW (hFt fun γ hγ ↦
      hδsub γ (Metric.ball_subset_ball ((min_le_left _ _).trans
        (hε₀le γ (Finset.mem_insert_of_mem (Finset.mem_insert_of_mem hγ))))
        (hy γ (Finset.mem_insert_of_mem (Finset.mem_insert_of_mem hγ)))))
    refine ⟨U, ⟨hUo.mem_nhds hxU, ⟨x, hxU, fun y hy ↦ ?_⟩⟩, hUW⟩
    have hbase : y.base = x.base := by
      have hmem := hy (some x.base) (Finset.mem_insert_of_mem (Finset.mem_insert_self _ _))
      rw [Metric.mem_ball, Real.dist_eq] at hmem
      by_contra hne
      have hy0 : ConnectedEberleinComb.emb y (some x.base) = 0 := by
        simp only [ConnectedEberleinComb.emb, Ne.symm hne, ↓reduceIte]
      have hx1 : ConnectedEberleinComb.emb x (some x.base) = (x.height : ℝ) := by
        simp only [ConnectedEberleinComb.emb, ↓reduceIte]
      rw [hy0, hx1, zero_sub, abs_neg, abs_of_pos hhpos] at hmem
      exact (min_le_right ε₀ (x.height : ℝ)).not_gt hmem
    let f : I → ConnectedEberleinComb.Space := fun u ↦
      ⟨x.base, ⟨(1 - (u : ℝ)) * (x.height : ℝ) + (u : ℝ) * (y.height : ℝ),
        add_nonneg (mul_nonneg (sub_nonneg.2 u.property.2) x.height.property.1)
          (mul_nonneg u.property.1 y.height.property.1),
        by nlinarith [u.property.1, u.property.2, x.height.property.2, y.height.property.2]⟩⟩
    have hfcont : Continuous f :=
      (connectedEberleinComb_continuous_hair x.base).comp
        (Continuous.subtype_mk
          (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
            (continuous_subtypeVal.mul continuous_const)) _)
    refine ⟨⟨⟨f, hfcont⟩, ?_, ?_⟩, fun u ↦ ?_⟩
    · cases x; simp only [Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero, Subtype.coe_eta, f]
    · cases y with | mk yb yh =>
        have hbase' : x.base = yb := hbase.symm
        simp only [hbase', Icc.coe_one, sub_self, zero_mul, one_mul, zero_add, Subtype.coe_eta, f]
    · intro γ hγ
      cases γ with
      | none =>
        rw [Metric.mem_ball, Real.dist_eq]
        simp only [ConnectedEberleinComb.emb, Path.coe_mk', ContinuousMap.coe_mk, sub_self,
            abs_zero, hεpos, f]
      | some v =>
        by_cases hv : v = x.base
        · have hyh : |(y.height : ℝ) - (x.height : ℝ)| < ε := by
            have hmem := hy (some x.base) (Finset.mem_insert_of_mem (Finset.mem_insert_self _ _))
            simpa only [gt_iff_lt, ConnectedEberleinComb.emb, ↓reduceIte, hbase, Metric.mem_ball,
                Real.dist_eq] using hmem
          rw [Metric.mem_ball, Real.dist_eq]
          simp only [Path.coe_mk_mk, f, ConnectedEberleinComb.emb, hv, ↓reduceIte]
          have hEq : (1 - (u : ℝ)) * (x.height : ℝ) + (u : ℝ) * (y.height : ℝ) - (x.height : ℝ) =
              (u : ℝ) * ((y.height : ℝ) - (x.height : ℝ)) := by ring
          rw [hEq, abs_mul, abs_of_nonneg u.property.1]
          calc (u : ℝ) * |(y.height : ℝ) - (x.height : ℝ)|
              ≤ 1 * |(y.height : ℝ) - (x.height : ℝ)| :=
                mul_le_mul_of_nonneg_right u.property.2 (abs_nonneg _)
            _ = |(y.height : ℝ) - (x.height : ℝ)| := one_mul _
            _ < ε := hyh
        · rw [Metric.mem_ball, Real.dist_eq]
          simpa only [ConnectedEberleinComb.emb, Path.coe_mk', ContinuousMap.coe_mk, hv,
              ↓reduceIte, sub_self, abs_zero, f] using hεpos

/-! ### 4. Local connectedness of `ClosedQuotient` and `HellyModDoubleArrow` -/

/-- Collapsing a nonempty closed subset `F` of a locally connected space `X` to a point yields a
locally connected space. -/
theorem closedQuotient_locallyConnectedSpace {X : Type*} [TopologicalSpace X]
    [LocallyConnectedSpace X] {F : Set X} (hFc : IsClosed F) (hFne : F.Nonempty) :
    LocallyConnectedSpace (CompactHausdorff.ClosedQuotient X F) := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro z W' hW'
  obtain ⟨W, hWW', hWo, hzW⟩ := mem_nhds_iff.1 hW'
  have hUo : IsOpen (CompactHausdorff.ClosedQuotient.quot (F := F) ⁻¹' W) :=
    (CompactHausdorff.ClosedQuotient.isOpen_iff W).1 hWo
  cases z with
  | none =>
    have hFU : F ⊆ CompactHausdorff.ClosedQuotient.quot (F := F) ⁻¹' W := fun x hx ↦ by
      change CompactHausdorff.ClosedQuotient.quot (F := F) x ∈ W
      rw [(CompactHausdorff.ClosedQuotient.quot_eq_pt_iff x).2 hx]
      exact hzW
    let V : Set X := ⋃ x ∈ F, connectedComponentIn
      (CompactHausdorff.ClosedQuotient.quot (F := F) ⁻¹' W) x
    have hVo : IsOpen V := isOpen_biUnion fun x _ ↦ hUo.connectedComponentIn
    have hFV : F ⊆ V := fun x hx ↦
      mem_biUnion hx (mem_connectedComponentIn (hFU hx))
    have hVU : V ⊆ CompactHausdorff.ClosedQuotient.quot (F := F) ⁻¹' W :=
      iUnion₂_subset fun _ _ ↦ connectedComponentIn_subset _ _
    have hpre : CompactHausdorff.ClosedQuotient.quot (F := F) ⁻¹'
        (CompactHausdorff.ClosedQuotient.quot (F := F) '' V) = V := by
      ext y
      constructor
      · rintro ⟨x, hxV, hxy⟩
        by_cases hyF : y ∈ F
        · exact hFV hyF
        · have hxF : x ∉ F := fun hxF ↦
            hyF ((CompactHausdorff.ClosedQuotient.quot_eq_pt_iff y).1
              (hxy.symm.trans ((CompactHausdorff.ClosedQuotient.quot_eq_pt_iff x).2 hxF)))
          have hEq : x = y := by
            rw [CompactHausdorff.ClosedQuotient.quot_of_notMem hxF,
              CompactHausdorff.ClosedQuotient.quot_of_notMem hyF] at hxy
            exact congrArg Subtype.val (CompactHausdorff.ClosedQuotient.of_injective hxy)
          exact hEq ▸ hxV
      · exact fun hyV ↦ ⟨y, hyV, rfl⟩
    refine ⟨CompactHausdorff.ClosedQuotient.quot (F := F) '' V,
      (image_subset_iff.2 hVU).trans hWW', ?_, ?_, ?_⟩
    · rw [CompactHausdorff.ClosedQuotient.isOpen_iff, hpre]
      exact hVo
    · obtain ⟨x₀, hx₀F⟩ := hFne
      exact ⟨x₀, hFV hx₀F, (CompactHausdorff.ClosedQuotient.quot_eq_pt_iff x₀).2 hx₀F⟩
    · obtain ⟨x₀, hx₀F⟩ := hFne
      let S : Set (Set (CompactHausdorff.ClosedQuotient X F)) :=
        (fun x : X ↦ CompactHausdorff.ClosedQuotient.quot (F := F) ''
          connectedComponentIn (CompactHausdorff.ClosedQuotient.quot (F := F) ⁻¹' W) x) '' F
      have hEq : CompactHausdorff.ClosedQuotient.quot (F := F) '' V = ⋃₀ S := by
        ext w
        simp only [V, S, mem_image, mem_iUnion, mem_sUnion, exists_prop]
        constructor
        · rintro ⟨x, ⟨i, hi, hx⟩, rfl⟩
          exact ⟨_, ⟨i, hi, rfl⟩, x, hx, rfl⟩
        · rintro ⟨_, ⟨i, hi, rfl⟩, x, hx, rfl⟩
          exact ⟨x, ⟨i, hi, hx⟩, rfl⟩
      rw [hEq]
      refine ⟨⟨CompactHausdorff.ClosedQuotient.pt, mem_sUnion.2 ⟨_, ⟨x₀, hx₀F, rfl⟩,
        ⟨x₀, mem_connectedComponentIn (hFU hx₀F),
          (CompactHausdorff.ClosedQuotient.quot_eq_pt_iff x₀).2 hx₀F⟩⟩⟩, ?_⟩
      refine isPreconnected_sUnion CompactHausdorff.ClosedQuotient.pt S ?_ ?_
      · rintro _ ⟨x, hxF, rfl⟩
        exact ⟨x, mem_connectedComponentIn (hFU hxF),
          (CompactHausdorff.ClosedQuotient.quot_eq_pt_iff x).2 hxF⟩
      · rintro _ ⟨x, hxF, rfl⟩
        exact (isConnected_connectedComponentIn_iff.2 (hFU hxF)).isPreconnected.image _
          CompactHausdorff.ClosedQuotient.continuous_quot.continuousOn
  | some y =>
    have hO : IsOpen (CompactHausdorff.ClosedQuotient.quot (F := F) ⁻¹' W \ F) := hUo.sdiff hFc
    have hyO : y.val ∈ CompactHausdorff.ClosedQuotient.quot (F := F) ⁻¹' W \ F := by
      refine ⟨?_, y.property⟩
      change CompactHausdorff.ClosedQuotient.quot (F := F) y.val ∈ W
      rw [CompactHausdorff.ClosedQuotient.quot_of_notMem y.property]
      exact hzW
    let V : Set X :=
      connectedComponentIn (CompactHausdorff.ClosedQuotient.quot (F := F) ⁻¹' W \ F) y.val
    have hVo : IsOpen V := hO.connectedComponentIn
    have hVO : V ⊆ CompactHausdorff.ClosedQuotient.quot (F := F) ⁻¹' W \ F :=
      connectedComponentIn_subset _ _
    have hpre : CompactHausdorff.ClosedQuotient.quot (F := F) ⁻¹'
        (CompactHausdorff.ClosedQuotient.quot (F := F) '' V) = V := by
      ext u
      constructor
      · rintro ⟨v, hvV, hvu⟩
        have hvF : v ∉ F := (hVO hvV).2
        have huF : u ∉ F := fun huF ↦
          hvF ((CompactHausdorff.ClosedQuotient.quot_eq_pt_iff v).1
            (hvu.trans ((CompactHausdorff.ClosedQuotient.quot_eq_pt_iff u).2 huF)))
        rw [CompactHausdorff.ClosedQuotient.quot_of_notMem hvF,
          CompactHausdorff.ClosedQuotient.quot_of_notMem huF] at hvu
        have hEq : v = u := congrArg Subtype.val (CompactHausdorff.ClosedQuotient.of_injective hvu)
        exact hEq ▸ hvV
      · exact fun huV ↦ ⟨u, huV, rfl⟩
    refine ⟨CompactHausdorff.ClosedQuotient.quot (F := F) '' V,
      (image_subset_iff.2 (hVO.trans sdiff_subset)).trans hWW', ?_, ?_, ?_⟩
    · rw [CompactHausdorff.ClosedQuotient.isOpen_iff, hpre]
      exact hVo
    · exact ⟨y.val, mem_connectedComponentIn hyO,
        CompactHausdorff.ClosedQuotient.quot_of_notMem y.property⟩
    · exact (isConnected_connectedComponentIn_iff.2 hyO).image _
        CompactHausdorff.ClosedQuotient.continuous_quot.continuousOn

/-- `HellyModDoubleArrow.Space` is locally connected. -/
theorem hellyModDoubleArrow_locallyConnectedSpace :
    LocallyConnectedSpace HellyModDoubleArrow.Space := by
  have := Helly.locallyInjectivelyPathConnectedSpace
  exact closedQuotient_locallyConnectedSpace HellyModDoubleArrow.isClosed_doubleArrow
    HellyModDoubleArrow.nonempty_doubleArrow

/-! ### 5. `DoubleArrow × DoubleArrow` is not completely normal -/

/-- `DoubleArrow × DoubleArrow` is not completely normal: it is separable, yet the antidiagonal
`{(upper x, upper (1 - x)) | x ∈ (0, 1)}` is a discrete subspace of cardinality continuum. -/
theorem doubleArrow_prod_not_completelyNormalSpace :
    ¬CompletelyNormalSpace (DoubleArrow × DoubleArrow) := by
  let mkI (x : Ioo (0 : ℝ) 1) : I := ⟨x.val, x.property.1.le, x.property.2.le⟩
  let mkI' (x : Ioo (0 : ℝ) 1) : I :=
    ⟨1 - x.val, by linarith [x.property.2], by linarith [x.property.1]⟩
  have hlt1 : ∀ x : Ioo (0 : ℝ) 1, mkI x < 1 := fun x ↦ Subtype.coe_lt_coe.2 x.property.2
  have hgt0 : ∀ x : Ioo (0 : ℝ) 1, 0 < mkI x := fun x ↦ Subtype.coe_lt_coe.2 x.property.1
  have hlt1' : ∀ x : Ioo (0 : ℝ) 1, mkI' x < 1 := fun x ↦
    Subtype.coe_lt_coe.2 (show (1 - x.val : ℝ) < 1 by linarith [x.property.1])
  have hgt0' : ∀ x : Ioo (0 : ℝ) 1, 0 < mkI' x := fun x ↦
    Subtype.coe_lt_coe.2 (show (0 : ℝ) < 1 - x.val by linarith [x.property.2])
  let f : Ioo (0 : ℝ) 1 → DoubleArrow × DoubleArrow := fun x ↦
    (DoubleArrow.upper (mkI x) (hlt1 x), DoubleArrow.upper (mkI' x) (hlt1' x))
  have hfinj : Injective f := by
    intro x y h
    have h1 := congrArg (fun p : DoubleArrow × DoubleArrow ↦ DoubleArrow.proj p.1) h
    simp only [f, DoubleArrow.proj_upper] at h1
    have h1val : (mkI x : ℝ) = (mkI y : ℝ) := congrArg Subtype.val h1
    exact Subtype.ext h1val
  let S : Set (DoubleArrow × DoubleArrow) := range f
  have hSdisc : DiscreteTopology S := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨p, x, rfl⟩
    rw [isOpen_induced_iff]
    refine ⟨Ioi (DoubleArrow.lower (mkI x) (hgt0 x)) ×ˢ Ioi (DoubleArrow.lower (mkI' x) (hgt0' x)),
      isOpen_Ioi.prod isOpen_Ioi, ?_⟩
    ext ⟨q, y, rfl⟩
    simp only [mem_preimage, mem_prod, mem_Ioi, mem_singleton_iff]
    constructor
    · rintro ⟨hp1, hp2⟩
      have hle1 : x.val ≤ y.val := by
        have hlt : toLex (mkI x, false) < toLex (mkI y, true) := hp1
        rcases Prod.Lex.toLex_lt_toLex.1 hlt with h1 | ⟨h1, _⟩
        · exact (Subtype.coe_lt_coe.1 h1).le
        · exact (congrArg Subtype.val h1).le
      have hle2 : 1 - x.val ≤ 1 - y.val := by
        have hlt : toLex (mkI' x, false) < toLex (mkI' y, true) := hp2
        rcases Prod.Lex.toLex_lt_toLex.1 hlt with h1 | ⟨h1, _⟩
        · exact (Subtype.coe_lt_coe.1 h1).le
        · exact (congrArg Subtype.val h1).le
      have hxy : y = x := Subtype.ext (by linarith)
      exact Subtype.ext (congrArg f hxy)
    · intro hEq
      obtain rfl : y = x := hfinj (congrArg Subtype.val hEq)
      exact ⟨Prod.Lex.toLex_lt_toLex.2 (Or.inr ⟨rfl, Bool.false_lt_true⟩),
        Prod.Lex.toLex_lt_toLex.2 (Or.inr ⟨rfl, Bool.false_lt_true⟩)⟩
  have hcard : 𝔠 ≤ #S := by
    rw [Cardinal.mk_range_eq f hfinj, Cardinal.mk_Ioo_real zero_lt_one]
  exact not_completelyNormalSpace_of_continuum_le_mk (s := S) hcard

/-! ### 6. The `Σ`-product `SigmaUnitInterval` inside `[0, 1]^{ω₁}` -/

/-- The `Σ`-product of `[0, 1]` indexed by `ω₁`: functions `OmegaOne → unitInterval` with countable
support, equipped with the subspace topology from the product topology. -/
abbrev SigmaUnitInterval : Type :=
  {f : OmegaOne → I // {α : OmegaOne | f α ≠ 0}.Countable}

namespace SigmaUnitInterval

/-- The zero function belongs to `SigmaUnitInterval`. -/
def zero : SigmaUnitInterval :=
  ⟨fun _ ↦ 0, by simp only [ne_eq, not_true_eq_false, ofPred_false, countable_empty]⟩

instance instNonempty : Nonempty SigmaUnitInterval := ⟨zero⟩

/-- `SigmaUnitInterval` is locally connected (every basic open box is convex, hence path
connected). -/
theorem locallyConnectedSpace : LocallyConnectedSpace SigmaUnitInterval := by
  classical
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x W hW'
  rw [nhds_subtype_eq_comap, nhds_pi, Filter.mem_comap] at hW'
  obtain ⟨S, hS, hSW⟩ := hW'
  rw [Filter.mem_pi'] at hS
  obtain ⟨F, t, ht, hFt⟩ := hS
  have hball : ∀ α : OmegaOne, ∃ δ : ℝ, 0 < δ ∧ Metric.ball (x.val α) δ ⊆ t α := fun α ↦
    Metric.mem_nhds_iff.1 (ht α)
  choose δ hδpos hδsub using hball
  let U : Set SigmaUnitInterval :=
    Subtype.val ⁻¹' Set.pi (F : Set OmegaOne) (fun α ↦ Metric.ball (x.val α) (δ α))
  have hUo : IsOpen U :=
    (isOpen_set_pi F.finite_toSet fun _ _ ↦ Metric.isOpen_ball).preimage continuous_subtypeVal
  have hxU : x ∈ U := fun α _ ↦ Metric.mem_ball_self (hδpos α)
  have hUW : U ⊆ W := fun y hy ↦ hSW (hFt fun α hα ↦ hδsub α (hy α hα))
  refine ⟨U, hUW, hUo, hxU, IsPathConnected.isConnected ⟨x, hxU, fun y hy ↦ ?_⟩⟩
  let γ : I → SigmaUnitInterval := fun u ↦
    ⟨fun α ↦ ⟨(1 - (u : ℝ)) * (x.val α : ℝ) + (u : ℝ) * (y.val α : ℝ),
      add_nonneg (mul_nonneg (sub_nonneg.2 u.property.2) (x.val α).property.1)
        (mul_nonneg u.property.1 (y.val α).property.1),
      by nlinarith [u.property.1, u.property.2, (x.val α).property.2, (y.val α).property.2]⟩,
      (x.property.union y.property).mono fun α hα ↦ by
        by_contra h
        rcases not_or.1 h with ⟨h1, h2⟩
        simp only [mem_ofPred_eq, not_not] at h1 h2
        apply hα
        ext
        simp only [ne_eq, h1, Icc.coe_zero, mul_zero, h2, add_zero]⟩
  have hγcont : Continuous γ := by
    refine Continuous.subtype_mk (continuous_pi fun α ↦ Continuous.subtype_mk ?_ _) _
    exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
      (continuous_subtypeVal.mul continuous_const)
  refine ⟨⟨⟨γ, hγcont⟩, ?_, ?_⟩, fun u α hα ↦ ?_⟩
  · ext α; simp only [Icc.coe_zero, sub_zero, ne_eq, one_mul, zero_mul, add_zero, γ]
  · ext α; simp only [Icc.coe_one, sub_self, ne_eq, zero_mul, one_mul, zero_add, γ]
  · have hyα : |(y.val α : ℝ) - (x.val α : ℝ)| < δ α := by
      simpa only [ne_eq, Metric.mem_ball, Subtype.dist_eq, Real.dist_eq] using hy α hα
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    change |(1 - (u : ℝ)) * (x.val α : ℝ) + (u : ℝ) * (y.val α : ℝ) - (x.val α : ℝ)| < δ α
    have hEq : (1 - (u : ℝ)) * (x.val α : ℝ) + (u : ℝ) * (y.val α : ℝ) - (x.val α : ℝ) =
        (u : ℝ) * ((y.val α : ℝ) - (x.val α : ℝ)) := by ring
    rw [hEq, abs_mul, abs_of_nonneg u.property.1]
    calc (u : ℝ) * |(y.val α : ℝ) - (x.val α : ℝ)|
        ≤ 1 * |(y.val α : ℝ) - (x.val α : ℝ)| :=
          mul_le_mul_of_nonneg_right u.property.2 (abs_nonneg _)
      _ = |(y.val α : ℝ) - (x.val α : ℝ)| := one_mul _
      _ < δ α := hyα

/-- `SigmaUnitInterval` is sequentially compact: the union of supports of a sequence is countable,
so the sequence lives in a compact metrizable cube `[0, 1]^S`. -/
theorem seqCompactSpace : SeqCompactSpace SigmaUnitInterval := by
  classical
  refine ⟨fun f _ ↦ ?_⟩
  let S : Set OmegaOne := ⋃ n : ℕ, {α : OmegaOne | (f n).val α ≠ 0}
  have hSc : S.Countable := countable_iUnion fun n ↦ (f n).property
  have : Countable S := hSc.to_subtype
  have : FirstCountableTopology (S → I) := inferInstance
  let g : ℕ → (S → I) := fun n α ↦ (f n).val α.val
  obtain ⟨lim, -, φ, hφ, hlim⟩ := SeqCompactSpace.isSeqCompact_univ (x := g) (fun _ ↦ mem_univ _)
  let L : SigmaUnitInterval :=
    ⟨fun α ↦ if h : α ∈ S then lim ⟨α, h⟩ else 0, hSc.mono fun α hα ↦ by
      by_contra hnot
      exact hα (by simp only [hnot, ↓reduceDIte])⟩
  refine ⟨L, mem_univ _, φ, hφ, ?_⟩
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro α
  by_cases hα : α ∈ S
  · have hcoord := (tendsto_pi_nhds.1 hlim) ⟨α, hα⟩
    simpa [L, hα, g, Function.comp_def] using hcoord
  · have hzero : ∀ k, (f (φ k)).val α = 0 := fun k ↦ by
      by_contra hne
      exact hα (mem_iUnion.2 ⟨φ k, hne⟩)
    have hEq : (fun k ↦ (f (φ k)).val α) = fun _ ↦ L.val α := funext fun k ↦ by
      simp only [ne_eq, hzero k, hα, ↓reduceDIte, L]
    simpa only [Function.comp_def, hEq] using tendsto_const_nhds

/-- `SigmaUnitInterval` is not weakly locally compact: any compact neighbourhood of `0` is closed
in the Hausdorff cube `[0, 1]^{ω₁}`, yet its closure contains the function equal to `0` on a finite
set `F` and `1` everywhere else, which has uncountable support. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace SigmaUnitInterval := by
  classical
  intro h
  obtain ⟨K, hKc, hKnhd⟩ := h.exists_compact_mem_nhds zero
  rw [nhds_subtype_eq_comap, nhds_pi, Filter.mem_comap] at hKnhd
  obtain ⟨S, hS, hSK⟩ := hKnhd
  rw [Filter.mem_pi'] at hS
  obtain ⟨F, t, ht, hFt⟩ := hS
  let target : OmegaOne → I := fun α ↦ if α ∈ F then 0 else 1
  have hcl : target ∈ closure ((Subtype.val : SigmaUnitInterval → OmegaOne → I) '' K) := by
    rw [mem_closure_iff_nhds]
    intro W hW
    rw [nhds_pi, Filter.mem_pi'] at hW
    obtain ⟨G, u, hu, hGu⟩ := hW
    let y : SigmaUnitInterval :=
      ⟨fun α ↦ if α ∈ G \ F then 1 else 0,
        ((G \ F).finite_toSet.countable).mono fun α hα ↦ by
          by_contra hnot
          have hnot' : α ∉ G \ F := hnot
          exact hα (by simp only [hnot', ↓reduceIte])⟩
    have hyK : y ∈ K := hSK (hFt fun α hαF ↦ by
      have hnot : α ∉ G \ F := fun h ↦ (Finset.mem_sdiff.1 h).2 hαF
      have hy0 : y.val α = 0 := by simp only [hnot, ↓reduceIte, y]
      rw [hy0]
      exact mem_of_mem_nhds (ht α))
    refine ⟨y.val, hGu fun α hαG ↦ ?_, ⟨y, hyK, rfl⟩⟩
    have hαG' : α ∈ G := Finset.mem_coe.1 hαG
    have hEq : y.val α = target α := by
      by_cases hαF : α ∈ F
      · simp only [Finset.mem_sdiff, hαF, not_true_eq_false, and_false, ↓reduceIte, target, y]
      · simp only [Finset.mem_sdiff, hαG', hαF, not_false_eq_true, and_self, ↓reduceIte, target, y]
    rw [hEq]
    exact mem_of_mem_nhds (hu α)
  have hclosed : IsClosed ((Subtype.val : SigmaUnitInterval → OmegaOne → I) '' K) :=
    (hKc.image continuous_subtypeVal).isClosed
  rw [hclosed.closure_eq] at hcl
  obtain ⟨z, -, hzEq⟩ := hcl
  have hct : {α : OmegaOne | target α ≠ 0}.Countable := hzEq ▸ z.property
  have hsub : (F : Set OmegaOne)ᶜ ⊆ {α : OmegaOne | target α ≠ 0} := fun α hα ↦ by
    have hα' : α ∉ F := hα
    change (if α ∈ F then (0 : I) else 1) ≠ 0
    simp only [hα', ↓reduceIte, ne_eq, one_ne_zero, not_false_eq_true]
  have hcompl_ct : ((F : Set OmegaOne)ᶜ).Countable := hct.mono hsub
  have huniv_ct : (univ : Set OmegaOne).Countable := by
    rw [← union_compl_self (F : Set OmegaOne)]
    exact F.finite_toSet.countable.union hcompl_ct
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable huniv_ct
  obtain ⟨γ, hγ⟩ := exists_gt β
  exact hγ.not_ge (hβ (mem_univ γ))

end SigmaUnitInterval

/-! ### 7. Punctured continuum cube `ContinuumCube \ {0}` and Jones's lemma -/

/-- **Jones's lemma** for normal spaces: a separable normal space has no closed discrete subspace
of cardinality at least `𝔠`. -/
theorem not_normalSpace_of_closed_discrete_continuum {X : Type*} [TopologicalSpace X]
    [SeparableSpace X] {s : Set X} (hs : IsClosed s) [DiscreteTopology s] (hmk : 𝔠 ≤ #s) :
    ¬NormalSpace X := by
  intro _
  obtain ⟨d, hd_ct, hd_dense⟩ := exists_countable_dense X
  have hcl : ∀ t : Set X, t ⊆ s → IsClosed t := fun t hts ↦ by
    rw [← closure_subset_iff_isClosed]
    exact fun x hx ↦ closure_inter_subset_of_discreteTopology hts
      ⟨hx, hs.closure_subset_iff.2 hts hx⟩
  have hsep (t : 𝒫 s) : SeparatedNhds t.val (s \ t.val) :=
    normal_separation (hcl t.val t.property) (hcl (s \ t.val) sdiff_subset)
      disjoint_sdiff_self_right
  choose U V hU hV hUs hVs hUV using hsep
  have hUd {t₁ t₂ : 𝒫 s} (h : U t₁ ∩ d = U t₂ ∩ d) : t₁.val ⊆ t₂.val := by
    by_contra ht
    rw [← sdiff_nonempty] at ht
    have hUVd := hd_dense.inter_open_nonempty _ ((hU t₁).inter (hV t₂)) <| ht.mono <|
      subset_inter (sdiff_subset.trans (hUs t₁))
        ((sdiff_subset_sdiff_left t₁.property).trans (hVs t₂))
    rw [inter_right_comm, h] at hUVd
    exact hUVd.not_disjoint <| disjoint_of_subset_left inter_subset_left (hUV t₂)
  have h_inj : Injective (U · ∩ d) := fun _ _ h ↦
    SetCoe.ext <| (hUd h).antisymm (hUd h.symm)
  have hpow : (2 : Cardinal) ^ #s ≤ 𝔠 := by
    calc (2 : Cardinal) ^ #s
        = #(𝒫 s) := (Cardinal.mk_powerset s).symm
      _ = #(range (U · ∩ d)) := (Cardinal.mk_range_eq _ h_inj).symm
      _ ≤ #(𝒫 d) := Cardinal.mk_le_mk_of_subset (range_subset_iff.2 fun _ ↦ inter_subset_right)
      _ = 2 ^ #d := Cardinal.mk_powerset d
      _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left two_ne_zero hd_ct.le_aleph0
      _ = 𝔠 := Cardinal.two_power_aleph0
  exact ((#s).cantor.trans_le hpow).not_ge hmk

/-- The punctured continuum cube `ContinuumCube \ {0}`. -/
abbrev ContinuumCubePunctured : Type :=
  {x : ContinuumCube // x ≠ fun _ ↦ 0}

namespace ContinuumCubePunctured

/-- `{x : ContinuumCube | x ≠ 0}` is open in `ContinuumCube`. -/
theorem isOpen_carrier : IsOpen ({x : ContinuumCube | x ≠ fun _ ↦ 0}) :=
  isClosed_singleton.isOpen_compl

/-- `ContinuumCubePunctured` is weakly locally compact (open subspace of compact Hausdorff
`ContinuumCube`). -/
theorem weaklyLocallyCompactSpace : WeaklyLocallyCompactSpace ContinuumCubePunctured := by
  have : LocallyCompactSpace ContinuumCubePunctured :=
    isOpen_carrier.locallyCompactSpace
  infer_instance

/-- `ContinuumCubePunctured` is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace ContinuumCubePunctured := by
  have : LocallyInjectivelyPathConnectedSpace ContinuumCube
      := ContinuumCube.locallyInjectivelyPathConnectedSpace
  exact isOpen_carrier.isOpenEmbedding_subtypeVal.locallyPathConnectedSpace

/-- `ContinuumCubePunctured` is separable. -/
theorem separableSpace : SeparableSpace ContinuumCubePunctured := by
  have : SeparableSpace ContinuumCube := ContinuumCube.separableSpace
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense ContinuumCube
  refine ⟨⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  have hVo : IsOpen ((Subtype.val : ContinuumCubePunctured → ContinuumCube) '' U) :=
    isOpen_carrier.isOpenEmbedding_subtypeVal.isOpenMap U hUo
  obtain ⟨y, ⟨z, hzU, rfl⟩, hyD⟩ := hDd.inter_open_nonempty _ hVo ⟨x.val, x, hxU, rfl⟩
  exact ⟨z, hzU, hyD⟩

/-- `ContinuumCubePunctured` is not normal: the standard basis vectors `{e_t | t ∈ [0, 1]}` form a
closed discrete subspace of cardinality continuum inside a separable space. -/
theorem not_normalSpace : ¬NormalSpace ContinuumCubePunctured := by
  classical
  have : SeparableSpace ContinuumCubePunctured := separableSpace
  let f : I → ContinuumCubePunctured := fun t ↦
    ⟨fun u ↦ if u = t then 1 else 0, fun h ↦ by
      have ht := congrFun h t
      simp only [↓reduceIte, one_ne_zero] at ht⟩
  have hfinj : Injective f := fun t₁ t₂ h ↦ by
    have hval := congrFun (congrArg Subtype.val h) t₁
    by_contra hne
    simp only [↓reduceIte, hne, one_ne_zero, f] at hval
  let s : Set ContinuumCubePunctured := range f
  have hopen_coord : ∀ t : I, IsOpen {y : ContinuumCubePunctured | y.val t ≠ 0} := fun t ↦
    isClosed_singleton.isOpen_compl.preimage ((continuous_apply t).comp continuous_subtypeVal)
  have hsClosed : IsClosed s := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    have hne : ∃ t : I, x.val t ≠ 0 := by
      by_contra hall
      push Not at hall
      exact x.property (funext hall)
    obtain ⟨t, ht⟩ := hne
    refine ⟨{y : ContinuumCubePunctured | y.val t ≠ 0} \ {f t}, ?_,
      (hopen_coord t).sdiff isClosed_singleton, ⟨ht, fun hEq ↦ hx ⟨t, hEq.symm⟩⟩⟩
    rintro y ⟨hyt, hyne⟩ ⟨u, rfl⟩
    by_cases hut : u = t
    · exact hyne (congrArg f hut)
    · exact hyt (by simp only [Ne.symm hut, ↓reduceIte, f])
  have hsDisc : DiscreteTopology s := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, t, rfl⟩
    rw [isOpen_induced_iff]
    refine ⟨{y : ContinuumCubePunctured | y.val t ≠ 0}, hopen_coord t, ?_⟩
    ext ⟨_, u, rfl⟩
    simp only [mem_preimage, mem_ofPred_eq, mem_singleton_iff]
    constructor
    · intro hne
      by_contra hut
      exact hne (by simp only [Ne.symm (fun h ↦ hut (Subtype.ext (congrArg f h))), ↓reduceIte, f])
    · intro hEq
      obtain rfl : u = t := hfinj (congrArg Subtype.val hEq)
      simp only [↓reduceIte, ne_eq, one_ne_zero, not_false_eq_true, f]
  have hcard : 𝔠 ≤ #s := by
    rw [Cardinal.mk_range_eq f hfinj, Cardinal.mk_unitInterval]
  exact not_normalSpace_of_closed_discrete_continuum hsClosed hcard

end ContinuumCubePunctured

end TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

end
end _Consolidated_003
