/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Separation.PerfectlyNormal
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.RightOrderOmegaOneTail
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.WithTopology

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
      ext α; simp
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
      simpa [WedgeAt.inr_of_ne y.property] using hz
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
        have hbot : ({(⊥ : LeftRay)} : Set LeftRay) = Set.Iic ⊥ := by ext α; simp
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
                (WedgeAt.inr '' V ∪ range WedgeAt.inl) = univ := by ext α; simp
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
