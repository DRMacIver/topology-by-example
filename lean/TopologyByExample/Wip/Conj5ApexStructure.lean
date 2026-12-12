/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5ApexAvoidance

/-!
# Boundaries, finite punctures, and cut exhaustions at an apex

In a nontrivial regular `T₁` space with an apex, every nonempty open subspace
fails to be rim-countable. In a Polish biconnected space with an apex and no
dispersion point, the avoidance relation has infinitely many classes. The maps
on the complement of the apex restrict to any further finite puncture, and a
closed countable dispersion set can avoid the punctures and any given compact
subset of the remaining space.

A cut can be enlarged so that its remainder is the common boundary of its two
sides away from the apex. For a cut in this form that avoids a master set, the
fresh-cut property gives a sequence with pairwise disjoint remainders. These
remainders avoid the master set, the original remainder, and a prescribed
countable set. Their union with the original remainder is a closed countable
dispersion set in the complement of the apex. The two sides admit increasing
open exhaustions whose opposite stage closures are disjoint there.

This file was written by Gemini (Google's AI model) via Antigravity and Codex
(OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Filter
open TopologyByExample.Conj5Restoration
open TopologyByExample.Conj5ClosedCoreObstruction
open TopologyByExample.Conj5ApexObstruction
open TopologyByExample.Conj5ApexAvoidance

namespace TopologyByExample.Conj5ApexStructure

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A nonempty open set with proper closure has uncountable frontier if its
frontier misses the apex. -/
theorem not_countable_frontier_of_not_mem_frontier_of_isApexPoint
    {p : X} (hap : IsApexPoint X p) {U : Set X} (hUo : IsOpen U) (hUne : U.Nonempty)
    (hComplNe : (closure U)ᶜ.Nonempty) (hpfr : p ∉ frontier U) : ¬(frontier U).Countable := by
  by_cases hpcl : p ∈ closure U
  · have hpU : p ∈ U := by
      by_contra h
      exact hpfr ⟨hpcl, fun hp ↦ h (interior_subset hp)⟩
    let V := (closure U)ᶜ
    have hVo : IsOpen V := isClosed_closure.isOpen_compl
    have hclV : closure V ⊆ Uᶜ :=
      closure_minimal (compl_subset_compl.mpr subset_closure) hUo.isClosed_compl
    have hfrV : frontier V ⊆ frontier U := by
      intro x hx
      refine ⟨?_, fun hxU ↦ hclV hx.1 (interior_subset hxU)⟩
      by_contra h
      exact hx.2 (hVo.interior_eq.symm ▸ (show x ∈ V from h))
    exact fun hfc ↦
      not_countable_frontier_of_not_mem_closure_of_isApexPoint hap hVo hComplNe
        (fun hp ↦ hclV hp hpU) (hfc.mono hfrV)
  · exact not_countable_frontier_of_not_mem_closure_of_isApexPoint hap hUo hUne hpcl

/-- Every nonempty open subspace of a nontrivial regular `T₁` space with
an apex fails to be rim-countable. -/
theorem not_isRimCountable_isOpen_of_isApexPoint
    [RegularSpace X] [T1Space X] [Nontrivial X]
    {p : X} (hap : IsApexPoint X p) {V : Set X} (hVo : IsOpen V) (hVne : V.Nonempty) :
    ¬IsRimCountable V := by
  by_cases hpV : p ∈ V
  · rintro ⟨ℬ, hℬ, hℬc⟩
    obtain ⟨y, hyp⟩ := exists_ne p
    have hVy_open : IsOpen (V \ {y}) := hVo.sdiff isClosed_singleton
    have hpVy : p ∈ V \ {y} := ⟨hpV, fun h ↦ hyp h.symm⟩
    obtain ⟨T, hTnhds, hTcl, hTVy⟩ := exists_mem_nhds_isClosed_subset (hVy_open.mem_nhds hpVy)
    obtain ⟨W, hWT, hWo, hpW⟩ := mem_nhds_iff.mp hTnhds
    have hWcl : closure W ⊆ V \ {y} := (closure_minimal hWT hTcl).trans hTVy
    have hWsub_open : IsOpen (Subtype.val ⁻¹' W : Set V) := hWo.preimage continuous_subtypeVal
    obtain ⟨B, hBmem, hpB, hBW⟩ :=
      hℬ.exists_subset_of_mem_open (show (⟨p, hpV⟩ : V) ∈ Subtype.val ⁻¹' W from hpW) hWsub_open
    have hBo : IsOpen B := hℬ.isOpen hBmem
    let U : Set X := Subtype.val '' B
    have hUo : IsOpen U := hVo.isOpenMap_subtypeVal B hBo
    have hpU : p ∈ U := ⟨⟨p, hpV⟩, hpB, rfl⟩
    have hUsubW : U ⊆ W := by rintro _ ⟨z, hzB, rfl⟩; exact hBW hzB
    have hUclVy : closure U ⊆ V \ {y} := (closure_mono hUsubW).trans hWcl
    have hyCompl : y ∈ (closure U)ᶜ := fun hycl ↦ (hUclVy hycl).2 rfl
    have hpfr : p ∉ frontier U := fun h ↦ h.2 (hUo.interior_eq.symm ▸ hpU)
    have hfr_sub : frontier U ⊆ Subtype.val '' frontier B := by
      intro z ⟨hzCl, hzInt⟩
      have hzV : z ∈ V := (hUclVy hzCl).1
      refine ⟨⟨z, hzV⟩, ⟨?_, ?_⟩, rfl⟩
      · rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]; exact hzCl
      · rw [hBo.interior_eq]
        intro hzB
        exact hzInt (hUo.interior_eq.symm ▸ ⟨⟨z, hzV⟩, hzB, rfl⟩)
    exact not_countable_frontier_of_not_mem_frontier_of_isApexPoint hap hUo ⟨p, hpU⟩
      ⟨y, hyCompl⟩ hpfr (((hℬc B hBmem).image Subtype.val).mono hfr_sub)
  · exact not_isRimCountable_isOpen_compl_apex hap hVo hVne hpV

/-- Corollary: a regular `T₁` nontrivial space with an apex point is not rim-countable. -/
theorem not_isRimCountable_of_isApexPoint
    [RegularSpace X] [T1Space X] [Nontrivial X]
    {p : X} (hap : IsApexPoint X p) : ¬IsRimCountable X := by
  rintro ⟨ℬ, hℬ, hℬc⟩
  apply not_isRimCountable_isOpen_of_isApexPoint hap isOpen_univ univ_nonempty
  let e : (Set.univ : Set X) ≃ₜ X := Homeomorph.Set.univ X
  refine ⟨(fun U ↦ e ⁻¹' U) '' ℬ, ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨U, hU, rfl⟩; exact (hℬ.isOpen hU).preimage e.continuous
    · intro x W hxW hWo
      have heWo : IsOpen (e '' W) := e.isOpenMap W hWo
      obtain ⟨U, hUℬ, hxU, hUW⟩ :=
        hℬ.exists_subset_of_mem_open (show e x ∈ e '' W from ⟨x, hxW, rfl⟩) heWo
      refine ⟨e ⁻¹' U, ⟨U, hUℬ, rfl⟩, hxU, fun z hz ↦ ?_⟩
      obtain ⟨w, hwW, hwEq⟩ := hUW hz
      exact (e.injective hwEq) ▸ hwW
  · rintro _ ⟨U, hU, rfl⟩
    have hEq : frontier (e ⁻¹' U) = e ⁻¹' frontier U := (e.preimage_frontier U).symm
    rw [hEq]
    exact (hℬc U hU).preimage e.injective

/-- The avoidance relation has infinitely many classes in a Polish biconnected
space with an apex and no dispersion point. -/
theorem infinite_avoidsEquiv_quotient_of_isApexPoint
    [PolishSpace X] [BiconnectedSpace X] [Nontrivial X]
    (hnd : ¬HasDispersionPoint X) {p : X} (hap : IsApexPoint X p) :
    Infinite (Quotient (Setoid.mk (AvoidsEquiv X p) avoidsEquiv_equivalence)) := by
  let S : Setoid ({p}ᶜ : Set X) := Setoid.mk (AvoidsEquiv X p) avoidsEquiv_equivalence
  change Infinite (Quotient S)
  by_contra hnotInf
  have hFin : Finite (Quotient S) := not_infinite_iff_finite.mp hnotInf
  let : Fintype (Quotient S) := Fintype.ofFinite (Quotient S)
  obtain ⟨x, y, hxy⟩ := exists_not_avoidsEquiv hnd hap
  let cls (q : Quotient S) : Set ({p}ᶜ : Set X) :=
    Quotient.liftOn q (fun a ↦ {z : ({p}ᶜ : Set X) | AvoidsEquiv X p a z})
      (fun a b hab ↦ by
        ext z
        exact ⟨fun h ↦ avoidsEquiv_equivalence.trans (avoidsEquiv_equivalence.symm hab) h,
          fun h ↦ avoidsEquiv_equivalence.trans hab h⟩)
  have hcls_cl : ∀ q : Quotient S, IsClosed (cls q) := fun q ↦
    Quotient.inductionOn q fun a ↦ (isTotallyDisconnected_avoidsEquiv_class hnd hap a).1
  let qx : Quotient S := Quotient.mk S x
  have hqx_cl : IsClosed (cls qx) := hcls_cl qx
  have hqx_open : IsOpen (cls qx) := by
    have hEq : (cls qx)ᶜ = ⋃ (q : Quotient S) (_ : q ≠ qx), cls q := by
      ext z
      simp only [mem_compl_iff, mem_iUnion]
      constructor
      · intro hz
        refine ⟨Quotient.mk S z, fun hEq ↦ hz ?_, avoidsEquiv_equivalence.refl z⟩
        exact avoidsEquiv_equivalence.symm (Quotient.exact hEq)
      · rintro ⟨q, hqne, hzq⟩ hzx
        refine Quotient.inductionOn q (fun a hne hza ↦ hne ?_) hqne hzq
        exact Quotient.sound (avoidsEquiv_equivalence.trans hza (avoidsEquiv_equivalence.symm hzx))
    rw [← isClosed_compl_iff, hEq]
    exact isClosed_iUnion_of_finite fun q ↦ isClosed_iUnion_of_finite fun _ ↦ hcls_cl q
  have hYconn : IsPreconnected ({p}ᶜ : Set X) :=
    isPreconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion hnd (finite_singleton p)
  have : PreconnectedSpace ({p}ᶜ : Set X) := isPreconnected_iff_preconnectedSpace.mp hYconn
  have huniv : cls qx = Set.univ :=
    (isClopen_iff.mp ⟨hqx_cl, hqx_open⟩).resolve_left
      (Set.Nonempty.ne_empty ⟨x, avoidsEquiv_equivalence.refl x⟩)
  have hy_in : y ∈ cls qx := huniv ▸ mem_univ y
  exact hxy hy_in

/-- After removing the apex and finitely many further points, the complement
is nondegenerate and connected. It admits closed countable dispersion sets of
the apex complement avoiding arbitrary compact subsets of the puncture, and
continuous maps sending each nondegenerate connected subset onto the line and
densely into the countable power of the line, respectively. -/
theorem exists_maps_compl_finite_of_isApexPoint
    [PolishSpace X] [BiconnectedSpace X] [Nontrivial X]
    (hnd : ¬HasDispersionPoint X) {p : X} (hap : IsApexPoint X p)
    {B : Set X} (hB : B.Finite) :
    let U : Set X := {p}ᶜ \ B
    IsPreconnected U ∧ U.Nontrivial ∧
      (∀ K : Set X, K ⊆ U → IsCompact K →
        ∃ S : Set X, S ⊆ U ∧ IsClosed (Subtype.val ⁻¹' S : Set ({p}ᶜ : Set X)) ∧
          S.Countable ∧ IsTotallyDisconnected (({p} ∪ S)ᶜ : Set X) ∧ Disjoint K S) ∧
      (∃ f : U → ℝ, Continuous f ∧ range f = univ ∧
        ∀ M : Set X, M ⊆ U → IsPreconnected M → M.Nontrivial → f '' (Subtype.val ⁻¹' M) = univ) ∧
      (∃ F : U → (ℕ → ℝ), Continuous F ∧ Dense (range F) ∧
        ∀ M : Set X, M ⊆ U → IsPreconnected M → M.Nontrivial →
          Dense (F '' (Subtype.val ⁻¹' M))) := by
  intro U
  let Y : Set X := {p}ᶜ
  have hUY : U ⊆ Y := sdiff_subset
  have hU_eq : U = (insert p B)ᶜ := by ext x; simp [U, not_or]
  have hB' := hB.insert p
  have hUconn : IsPreconnected U := hU_eq.symm ▸
    isPreconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion hnd hB'
  have : Infinite X := infinite_of_t1_nontrivial_preconnected
  have hUnt : U.Nontrivial := hU_eq.symm ▸ hB'.infinite_compl.nontrivial
  obtain ⟨avoid, ⟨f, hf, hfimg⟩, ⟨F, hF, hFimg⟩⟩ := exists_global_maps_compl_apex hnd hap
  let e : U → Y := fun x ↦ ⟨x.val, hUY x.property⟩
  have he : Continuous e := continuous_subtypeVal.subtype_mk _
  have heimg (M : Set X) (hM : M ⊆ U) :
      e '' (Subtype.val ⁻¹' M : Set U) = (Subtype.val ⁻¹' M : Set Y) := by
    ext x
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact hz
    · intro hx
      exact ⟨⟨x.val, hM hx⟩, hx, Subtype.ext rfl⟩
  have restrictImage {Z : Type} (g : Y → Z) (M : Set X) (hM : M ⊆ U) :
      (g ∘ e) '' (Subtype.val ⁻¹' M) = g '' (Subtype.val ⁻¹' M) :=
    (image_image g e _).symm.trans (congrArg (fun s ↦ g '' s) (heimg M hM))
  have hfr (M : Set X) (hM : M ⊆ U) (hMc : IsPreconnected M) (hMn : M.Nontrivial) :
      (f ∘ e) '' (Subtype.val ⁻¹' M) = univ :=
    (restrictImage f M hM).trans (hfimg M (hM.trans hUY) hMc hMn)
  have hFr (M : Set X) (hM : M ⊆ U) (hMc : IsPreconnected M) (hMn : M.Nontrivial) :
      Dense ((F ∘ e) '' (Subtype.val ⁻¹' M)) :=
    (restrictImage F M hM).symm ▸ hFimg M (hM.trans hUY) hMc hMn
  have hpre : (Subtype.val ⁻¹' U : Set U) = univ := by ext x; simp
  refine ⟨hUconn, hUnt, ?_,
    ⟨f ∘ e, hf.comp he, by simpa only [hpre, image_univ] using hfr U Subset.rfl hUconn hUnt, hfr⟩,
    ⟨F ∘ e, hF.comp he, by simpa only [hpre, image_univ] using hFr U Subset.rfl hUconn hUnt, hFr⟩⟩
  intro K hKU hK
  obtain ⟨S, hSY, hScl, hSc, hStd, hd⟩ :=
    avoid (B ∩ Y) K inter_subset_right (hB.countable.mono inter_subset_left) (hKU.trans hUY) hK
  obtain ⟨hSB, hSK⟩ := disjoint_union_right.mp hd
  exact ⟨S, fun x hx ↦ ⟨hSY hx, fun hxB ↦ disjoint_left.mp hSB hx ⟨hxB, hSY hx⟩⟩,
    hScl, hSc, hStd, hSK.symm⟩

/-- Enlarge the two sides of a cut while preserving their closures so that
the remainder is their common boundary away from the apex. -/
theorem exists_boundary_apexCut_of_apexCut
    [PolishSpace X] [PreconnectedSpace X] [Nontrivial X]
    {p : X} (c : ApexCut X p) :
    ∃ c' : ApexCut X p,
      c.U ⊆ c'.U ∧ c.V ⊆ c'.V ∧ c'.rem ⊆ c.rem ∧
      c'.rem = (closure c'.U ∩ closure c'.V) \ {p} := by
  let U' : Set X := ({p}ᶜ : Set X) \ closure c.V
  let V' : Set X := ({p}ᶜ : Set X) \ closure c.U
  have hUU' : c.U ⊆ U' := fun x hxU ↦
    ⟨c.subset_compl_U hxU, fun hxcl ↦ by
      obtain ⟨w, hwU, hwV⟩ := mem_closure_iff.mp hxcl c.U c.isOpen_U hxU
      exact Set.disjoint_left.mp c.disjoint_UV hwU hwV⟩
  have hVV' : c.V ⊆ V' := fun x hxV ↦
    ⟨c.subset_compl_V hxV, fun hxcl ↦ by
      obtain ⟨w, hwV, hwU⟩ := mem_closure_iff.mp hxcl c.V c.isOpen_V hxV
      exact Set.disjoint_left.mp c.disjoint_UV hwU hwV⟩
  have hcl_univ : closure c.U ∪ closure c.V = Set.univ := by
    rw [← closure_union, c.union_eq_compl]
    exact (dense_compl_of_countable ((countable_singleton p).union c.countable_rem)).closure_eq
  have hU'sub_cl : U' ⊆ closure c.U := fun x ⟨_, hxV⟩ ↦
    (hcl_univ ▸ mem_univ x : x ∈ closure c.U ∪ closure c.V).resolve_right hxV
  have hV'sub_cl : V' ⊆ closure c.V := fun x ⟨_, hxU⟩ ↦
    (hcl_univ ▸ mem_univ x : x ∈ closure c.U ∪ closure c.V).resolve_left hxU
  have hclU' : closure U' = closure c.U :=
    Subset.antisymm (closure_minimal hU'sub_cl isClosed_closure) (closure_mono hUU')
  have hclV' : closure V' = closure c.V :=
    Subset.antisymm (closure_minimal hV'sub_cl isClosed_closure) (closure_mono hVV')
  have hrem_eq : (({p}ᶜ : Set X) \ (U' ∪ V')) = (closure c.U ∩ closure c.V) \ {p} := by
    ext x
    simp only [U', V', Set.mem_sdiff, mem_compl_iff, mem_singleton_iff, mem_union, mem_inter_iff]
    constructor
    · rintro ⟨hxp, hnot⟩
      refine ⟨⟨?_, ?_⟩, hxp⟩
      · by_contra h; exact hnot (Or.inr ⟨hxp, h⟩)
      · by_contra h; exact hnot (Or.inl ⟨hxp, h⟩)
    · rintro ⟨⟨hxU, hxV⟩, hxp⟩
      exact ⟨hxp, fun h ↦ h.elim (fun h1 ↦ h1.2 hxV) (fun h2 ↦ h2.2 hxU)⟩
  have hrem_sub : (({p}ᶜ : Set X) \ (U' ∪ V')) ⊆ c.rem := by
    rintro x ⟨hxp, hnot⟩
    exact ⟨hxp, fun h ↦ hnot (h.elim (fun hU ↦ Or.inl (hUU' hU)) (fun hV ↦ Or.inr (hVV' hV)))⟩
  let c' : ApexCut X p := {
    U := U', V := V',
    isOpen_U := isClosed_singleton.isOpen_compl.sdiff isClosed_closure,
    isOpen_V := isClosed_singleton.isOpen_compl.sdiff isClosed_closure,
    nonempty_U := c.nonempty_U.mono hUU',
    nonempty_V := c.nonempty_V.mono hVV',
    disjoint_UV := disjoint_left.mpr fun z ⟨_, hzV⟩ ⟨_, hzU⟩ ↦
      (hcl_univ ▸ mem_univ z : z ∈ closure c.U ∪ closure c.V).elim hzU hzV,
    subset_compl_U := sdiff_subset,
    subset_compl_V := sdiff_subset,
    countable_rem := c.countable_rem.mono hrem_sub
  }
  refine ⟨c', hUU', hVV', hrem_sub, ?_⟩
  change (({p}ᶜ : Set X) \ (U' ∪ V')) = (closure U' ∩ closure V') \ {p}
  rw [hclU', hclV', hrem_eq]

/-- Helper: diagonal subsequence extraction on `ℕ × ℕ → Bool`. -/
private theorem exists_subseq_eventually_const_bool (P : ℕ → ℕ → Bool) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ d : ℕ, ∃ N : ℕ, ∀ k ≥ N, P d (φ k) = P d (φ N) := by
  classical
  have hsplit : ∀ (d : ℕ) (I : Set ℕ), I.Infinite →
      ∃ b : Bool, (I ∩ {n | P d n = b}).Infinite := by
    intro d I hI
    have hcov : I = (I ∩ {n | P d n = false}) ∪ (I ∩ {n | P d n = true}) := by
      ext n; cases h : P d n <;> simp [h]
    rw [hcov, Set.infinite_union] at hI
    rcases hI with h0 | h1
    · exact ⟨false, h0⟩
    · exact ⟨true, h1⟩
  let Ipair : ℕ → {I : Set ℕ // I.Infinite} := fun d ↦
    Nat.rec ⟨Set.univ, Set.infinite_univ⟩
      (fun k ih ↦
        let hex := hsplit k ih.val ih.property
        ⟨ih.val ∩ {n | P k n = Classical.choose hex}, Classical.choose_spec hex⟩) d
  have hI_anti : Antitone (fun d ↦ (Ipair d).val) :=
    antitone_nat_of_succ_le fun k ↦ inter_subset_left
  have hI_const : ∀ d : ℕ, ∃ b : Bool, ∀ n ∈ (Ipair (d + 1)).val, P d n = b := fun d ↦
    ⟨Classical.choose (hsplit d (Ipair d).val (Ipair d).property), fun _ hn ↦ hn.2⟩
  have hpick : ∀ k m : ℕ, ∃ n > m, n ∈ (Ipair k).val := fun k m ↦ by
    obtain ⟨n, hnI, hnm⟩ := (Ipair k).property.exists_gt m
    exact ⟨n, hnm, hnI⟩
  let φ : ℕ → ℕ := fun k ↦
    Nat.rec (Classical.choose (hpick 0 0))
      (fun j prev ↦ Classical.choose (hpick (j + 1) prev)) k
  have hφ_strict : StrictMono φ := strictMono_nat_of_lt_succ fun j ↦
    (Classical.choose_spec (hpick (j + 1) (φ j))).1
  have hφ_mem : ∀ k : ℕ, φ k ∈ (Ipair k).val := by
    intro k
    cases k with
    | zero => exact (Classical.choose_spec (hpick 0 0)).2
    | succ j => exact (Classical.choose_spec (hpick (j + 1) (φ j))).2
  refine ⟨φ, hφ_strict, fun d ↦ ⟨d + 1, fun k hk ↦ ?_⟩⟩
  obtain ⟨b, hb⟩ := hI_const d
  rw [hb (φ k) (hI_anti hk (hφ_mem k)), hb (φ (d + 1)) (hφ_mem (d + 1))]

/-- Helper: given an approximating sequence `e_k` of cuts with pairwise disjoint remainders
avoiding `c.rem`, where every `d ∈ c.rem` has an eventually constant side and every point
of `c.U` (resp. `c.V`) has an open neighborhood eventually in `e_k.U` (resp. `e_k.V`),
extract a further subsequence whose stage closures cover all of `c.U ∪ S_U` and
`c.V ∪ S_V`. -/
private theorem exists_stage_subseq_of_approx_cuts
    [PolishSpace X] {p : X} {c : ApexCut X p}
    (hrem_bd : c.rem = (closure c.U ∩ closure c.V) \ {p})
    {e : ℕ → ApexCut X p}
    (hevent_U : ∀ y ∈ c.U, ∃ W : Set X, IsOpen W ∧ y ∈ W ∧ ∃ N, ∀ k ≥ N, W ⊆ (e k).U)
    (hevent_V : ∀ y ∈ c.V, ∃ W : Set X, IsOpen W ∧ y ∈ W ∧ ∃ N, ∀ k ≥ N, W ⊆ (e k).V)
    (hconst_rem : ∀ d ∈ c.rem, (∃ N, ∀ k ≥ N, d ∈ (e k).U) ∨ (∃ N, ∀ k ≥ N, d ∈ (e k).V)) :
    ∃ ψ : ℕ → ℕ, StrictMono ψ ∧
      (∀ d ∈ c.rem, (∃ N, ∀ k ≥ N, d ∈ (e k).U) →
        ∃ m, d ∈ closure (c.U ∩ ⋂ k ≥ m, (e (ψ k)).U)) ∧
      (∀ d ∈ c.rem, (∃ N, ∀ k ≥ N, d ∈ (e k).V) →
        ∃ m, d ∈ closure (c.V ∩ ⋂ k ≥ m, (e (ψ k)).V)) := by
  classical
  by_cases hrem_empty : c.rem = ∅
  · refine ⟨id, strictMono_id, ?_, ?_⟩ <;> (intro d hd; rw [hrem_empty] at hd; exact hd.elim)
  · have hrem_ne : c.rem.Nonempty := Set.ne_empty_iff_nonempty.mp hrem_empty
    have : Nonempty c.rem := hrem_ne.to_subtype
    have : Countable c.rem := c.countable_rem.to_subtype
    obtain ⟨enumR, henumR_surj⟩ := exists_surjective_nat c.rem
    -- Fix a countable antitone neighborhood basis `nb d : ℕ → Set X` at each `d ∈ c.rem`:
    let nb (d : c.rem) : ℕ → Set X :=
      Classical.choose (Filter.exists_antitone_basis (𝓝 d.val))
    have hnb : ∀ d : c.rem, Filter.HasAntitoneBasis (𝓝 d.val) (nb d) :=
      fun d ↦ Classical.choose_spec (Filter.exists_antitone_basis (𝓝 d.val))
    -- Given a finite prefix of chosen indices `prefixList : Fin k → ℕ`, pick a threshold `M`
    -- guaranteeing witnesses in `nb (enumR i) k` stay on the assigned side for all `n ≥ M`.
    have hstep_thresh : ∀ (k : ℕ) (prev : Fin k → ℕ),
        ∃ M : ℕ, (∀ j : Fin k, prev j < M) ∧
          ∀ i : Fin k,
            let d := enumR i.val
            ((∃ N, ∀ n ≥ N, d.val ∈ (e n).U) →
              ∃ w ∈ nb d k, w ∈ c.U ∧ (∀ j : Fin k, d.val ∈ (e (prev j)).U → w ∈ (e (prev j)).U) ∧
                ∀ n ≥ M, w ∈ (e n).U) ∧
            ((∃ N, ∀ n ≥ N, d.val ∈ (e n).V) →
              ∃ w ∈ nb d k, w ∈ c.V ∧ (∀ j : Fin k, d.val ∈ (e (prev j)).V → w ∈ (e (prev j)).V) ∧
                ∀ n ≥ M, w ∈ (e n).V) := by
      intro k prev
      have hsingle : ∀ i : Fin k, ∃ Mi : ℕ,
          let d := enumR i.val
          ((∃ N, ∀ n ≥ N, d.val ∈ (e n).U) →
            ∃ w ∈ nb d k, w ∈ c.U ∧ (∀ j : Fin k, d.val ∈ (e (prev j)).U → w ∈ (e (prev j)).U) ∧
              ∀ n ≥ Mi, w ∈ (e n).U) ∧
          ((∃ N, ∀ n ≥ N, d.val ∈ (e n).V) →
            ∃ w ∈ nb d k, w ∈ c.V ∧ (∀ j : Fin k, d.val ∈ (e (prev j)).V → w ∈ (e (prev j)).V) ∧
              ∀ n ≥ Mi, w ∈ (e n).V) := by
        intro i
        let d := enumR i.val
        have hd_bd : d.val ∈ closure c.U ∧ d.val ∈ closure c.V :=
          ((Set.ext_iff.mp hrem_bd d.val).mp d.property).1
        have hU_case : (∃ N, ∀ n ≥ N, d.val ∈ (e n).U) →
            ∃ MU : ℕ, ∃ w ∈ nb d k, w ∈ c.U ∧
              (∀ j : Fin k, d.val ∈ (e (prev j)).U → w ∈ (e (prev j)).U) ∧
              ∀ n ≥ MU, w ∈ (e n).U := by
          intro _
          let J : Set (Fin k) := {j | d.val ∈ (e (prev j)).U}
          have hWnhds : nb d k ∩ (⋂ j ∈ J, (e (prev j)).U) ∈ 𝓝 d.val :=
            Filter.inter_mem ((hnb d).toHasBasis.mem_of_mem (trivial : k ∈ Set.univ))
              ((Filter.biInter_mem (Set.toFinite J)).mpr
                fun j hj ↦ (e (prev j)).isOpen_U.mem_nhds hj)
          obtain ⟨w, hwW, hwU⟩ := mem_closure_iff_nhds.mp hd_bd.1 _ hWnhds
          obtain ⟨_, _, hw_in, N, hN⟩ := hevent_U w hwU
          exact ⟨N, w, hwW.1, hwU, fun j hj ↦ Set.mem_iInter₂.mp hwW.2 j hj,
            fun n hn ↦ hN n hn hw_in⟩
        have hV_case : (∃ N, ∀ n ≥ N, d.val ∈ (e n).V) →
            ∃ MV : ℕ, ∃ w ∈ nb d k, w ∈ c.V ∧
              (∀ j : Fin k, d.val ∈ (e (prev j)).V → w ∈ (e (prev j)).V) ∧
              ∀ n ≥ MV, w ∈ (e n).V := by
          intro _
          let J : Set (Fin k) := {j | d.val ∈ (e (prev j)).V}
          have hWnhds : nb d k ∩ (⋂ j ∈ J, (e (prev j)).V) ∈ 𝓝 d.val :=
            Filter.inter_mem ((hnb d).toHasBasis.mem_of_mem (trivial : k ∈ Set.univ))
              ((Filter.biInter_mem (Set.toFinite J)).mpr
                fun j hj ↦ (e (prev j)).isOpen_V.mem_nhds hj)
          obtain ⟨w, hwW, hwV⟩ := mem_closure_iff_nhds.mp hd_bd.2 _ hWnhds
          obtain ⟨_, _, hw_in, N, hN⟩ := hevent_V w hwV
          exact ⟨N, w, hwW.1, hwV, fun j hj ↦ Set.mem_iInter₂.mp hwW.2 j hj,
            fun n hn ↦ hN n hn hw_in⟩
        rcases hconst_rem d.val d.property with hU | hV
        · obtain ⟨MU, w, h1, h2, h3, h4⟩ := hU_case hU
          refine ⟨MU, fun _ ↦ ⟨w, h1, h2, h3, h4⟩, fun hV ↦ ?_⟩
          exfalso
          obtain ⟨N1, hN1⟩ := hU
          obtain ⟨N2, hN2⟩ := hV
          exact Set.disjoint_left.mp (e (max N1 N2)).disjoint_UV
            (hN1 _ (le_max_left _ _)) (hN2 _ (le_max_right _ _))
        · obtain ⟨MV, w, h1, h2, h3, h4⟩ := hV_case hV
          refine ⟨MV, fun hU ↦ ?_, fun _ ↦ ⟨w, h1, h2, h3, h4⟩⟩
          exfalso
          obtain ⟨N1, hN1⟩ := hU
          obtain ⟨N2, hN2⟩ := hV
          exact Set.disjoint_left.mp (e (max N1 N2)).disjoint_UV
            (hN1 _ (le_max_left _ _)) (hN2 _ (le_max_right _ _))
      let Mi (i : Fin k) : ℕ := Classical.choose (hsingle i)
      let M : ℕ := max (Finset.univ.sup (fun j : Fin k ↦ prev j + 1)) (Finset.univ.sup Mi)
      refine ⟨M, fun j ↦ lt_of_lt_of_le (Nat.lt_succ_self (prev j))
        ((Finset.le_sup (f := fun j : Fin k ↦ prev j + 1) (Finset.mem_univ j)).trans
          (le_max_left _ _)), fun i ↦ ?_⟩
      have hle : Mi i ≤ M := (Finset.le_sup (f := Mi) (Finset.mem_univ i)).trans (le_max_right _ _)
      have hsp := Classical.choose_spec (hsingle i)
      exact ⟨fun hU ↦
          let ⟨w, h1, h2, h3, h4⟩ := hsp.1 hU
          ⟨w, h1, h2, h3, fun n hn ↦ h4 n (hle.trans hn)⟩,
        fun hV ↦
          let ⟨w, h1, h2, h3, h4⟩ := hsp.2 hV
          ⟨w, h1, h2, h3, fun n hn ↦ h4 n (hle.trans hn)⟩⟩
    let ψ : ℕ → ℕ := WellFounded.fix wellFounded_lt fun k ih ↦
      Classical.choose (hstep_thresh k (fun j : Fin k ↦ ih j.val j.isLt))
    have hψ_spec : ∀ k,
        (∀ j : Fin k, ψ j.val < ψ k) ∧
        ∀ i : Fin k,
          let d := enumR i.val
          ((∃ N, ∀ n ≥ N, d.val ∈ (e n).U) →
            ∃ w ∈ nb d k, w ∈ c.U ∧ (∀ j : Fin k, d.val ∈ (e (ψ j.val)).U → w ∈ (e (ψ j.val)).U) ∧
              ∀ n ≥ ψ k, w ∈ (e n).U) ∧
          ((∃ N, ∀ n ≥ N, d.val ∈ (e n).V) →
            ∃ w ∈ nb d k, w ∈ c.V ∧ (∀ j : Fin k, d.val ∈ (e (ψ j.val)).V → w ∈ (e (ψ j.val)).V) ∧
              ∀ n ≥ ψ k, w ∈ (e n).V) := by
      intro k
      have hEq : ψ k = Classical.choose (hstep_thresh k (fun j : Fin k ↦ ψ j.val)) :=
        WellFounded.fix_eq wellFounded_lt _ k
      rw [hEq]
      exact Classical.choose_spec (hstep_thresh k (fun j : Fin k ↦ ψ j.val))
    have hψ_strict : StrictMono ψ := strictMono_nat_of_lt_succ fun k ↦
      (hψ_spec (k + 1)).1 ⟨k, Nat.lt_succ_self k⟩
    refine ⟨ψ, hψ_strict, ?_, ?_⟩
    · intro d hd ⟨N, hN⟩
      obtain ⟨i, hi⟩ := henumR_surj ⟨d, hd⟩
      refine ⟨N, ?_⟩
      rw [mem_closure_iff_nhds_basis (hnb ⟨d, hd⟩).toHasBasis]
      intro r _
      let k : ℕ := max (max r (i + 1)) N
      have hik : i < k := lt_of_lt_of_le (Nat.lt_succ_self i)
        ((le_max_right r (i + 1)).trans (le_max_left _ _))
      have hrk : r ≤ k := (le_max_left r (i + 1)).trans (le_max_left _ _)
      have hN' : ∃ N₀, ∀ n ≥ N₀, (enumR i).val ∈ (e n).U := ⟨N, by rw [hi]; exact hN⟩
      obtain ⟨w, hwnb, hwU, hwprev, hwlate⟩ := (hψ_spec k).2 ⟨i, hik⟩ |>.1 hN'
      refine ⟨w, ⟨hwU, ?_⟩, (hnb ⟨d, hd⟩).antitone hrk (by simpa [hi] using hwnb)⟩
      refine Set.mem_iInter₂.mpr fun j hjN ↦ ?_
      by_cases hjk : j < k
      · have hd_in : (enumR i).val ∈ (e (ψ j)).U := by
          rw [hi]; exact hN (ψ j) (hjN.trans (hψ_strict.id_le j))
        exact hwprev ⟨j, hjk⟩ hd_in
      · exact hwlate (ψ j) (hψ_strict.monotone (Nat.le_of_not_lt hjk))
    · intro d hd ⟨N, hN⟩
      obtain ⟨i, hi⟩ := henumR_surj ⟨d, hd⟩
      refine ⟨N, ?_⟩
      rw [mem_closure_iff_nhds_basis (hnb ⟨d, hd⟩).toHasBasis]
      intro r _
      let k : ℕ := max (max r (i + 1)) N
      have hik : i < k := lt_of_lt_of_le (Nat.lt_succ_self i)
        ((le_max_right r (i + 1)).trans (le_max_left _ _))
      have hrk : r ≤ k := (le_max_left r (i + 1)).trans (le_max_left _ _)
      have hN' : ∃ N₀, ∀ n ≥ N₀, (enumR i).val ∈ (e n).V := ⟨N, by rw [hi]; exact hN⟩
      obtain ⟨w, hwnb, hwV, hwprev, hwlate⟩ := (hψ_spec k).2 ⟨i, hik⟩ |>.2 hN'
      refine ⟨w, ⟨hwV, ?_⟩, (hnb ⟨d, hd⟩).antitone hrk (by simpa [hi] using hwnb)⟩
      refine Set.mem_iInter₂.mpr fun j hjN ↦ ?_
      by_cases hjk : j < k
      · have hd_in : (enumR i).val ∈ (e (ψ j)).V := by
          rw [hi]; exact hN (ψ j) (hjN.trans (hψ_strict.id_le j))
        exact hwprev ⟨j, hjk⟩ hd_in
      · exact hwlate (ψ j) (hψ_strict.monotone (Nat.le_of_not_lt hjk))

/-- Helper: build a pairwise-disjoint approximating sequence `e₁ : ℕ → ApexCut X p` avoiding
`M ∪ B ∪ c.rem`, eventually capturing a neighborhood of every point of `c.U` and `c.V`, and
assigning an eventually constant side to every point of `c.rem`. -/
private theorem exists_stabilized_approx_cuts_of_isApexPoint
    [PolishSpace X] {p : X}
    {ℬ : Set (Set ({p}ᶜ : Set X))} (hℬc : ℬ.Countable) (hℬ : IsTopologicalBasis ℬ)
    {M : Set X} (hMc : M.Countable) (hMsub : M ⊆ {p}ᶜ)
    (hfresh : ∀ (L₁ L₂ : Finset ℬ) (c : ApexCut X p),
      Disjoint c.rem M →
      (∀ b ∈ L₁, Subtype.val '' b.val ⊆ c.U) →
      (∀ b ∈ L₂, Subtype.val '' b.val ⊆ c.V) →
      ∀ B : Set X, B.Countable → B ⊆ {p}ᶜ →
        ∃ c' : ApexCut X p, Disjoint c'.rem B ∧
          (∀ b ∈ L₁, Subtype.val '' b.val ⊆ c'.U) ∧
          (∀ b ∈ L₂, Subtype.val '' b.val ⊆ c'.V))
    {c : ApexCut X p} (hcM : Disjoint c.rem M)
    {B : Set X} (hBc : B.Countable) (hBsub : B ⊆ {p}ᶜ) :
    ∃ e₁ : ℕ → ApexCut X p,
      (∀ n, Disjoint (e₁ n).rem (M ∪ B ∪ c.rem)) ∧
      Pairwise (fun m n ↦ Disjoint (e₁ m).rem (e₁ n).rem) ∧
      (∀ y ∈ c.U, ∃ W : Set X, IsOpen W ∧ y ∈ W ∧ ∃ N, ∀ k ≥ N, W ⊆ (e₁ k).U) ∧
      (∀ y ∈ c.V, ∃ W : Set X, IsOpen W ∧ y ∈ W ∧ ∃ N, ∀ k ≥ N, W ⊆ (e₁ k).V) ∧
      (∀ d ∈ c.rem, (∃ N, ∀ k ≥ N, d ∈ (e₁ k).U) ∨ (∃ N, ∀ k ≥ N, d ∈ (e₁ k).V)) := by
  classical
  have : Countable ℬ := hℬc.to_subtype
  let BU := {b : ℬ // Subtype.val '' b.val ⊆ c.U}
  let BV := {b : ℬ // Subtype.val '' b.val ⊆ c.V}
  have hBU_ne : Nonempty BU := by
    obtain ⟨u, hu⟩ := c.nonempty_U
    obtain ⟨G, hGℬ, _, hGU⟩ := hℬ.exists_subset_of_mem_open
      (show (⟨u, c.subset_compl_U hu⟩ : ({p}ᶜ : Set X)) ∈ Subtype.val ⁻¹' c.U from hu)
      (c.isOpen_U.preimage continuous_subtypeVal)
    exact ⟨⟨⟨G, hGℬ⟩, image_subset_iff.mpr hGU⟩⟩
  have hBV_ne : Nonempty BV := by
    obtain ⟨v, hv⟩ := c.nonempty_V
    obtain ⟨G, hGℬ, _, hGV⟩ := hℬ.exists_subset_of_mem_open
      (show (⟨v, c.subset_compl_V hv⟩ : ({p}ᶜ : Set X)) ∈ Subtype.val ⁻¹' c.V from hv)
      (c.isOpen_V.preimage continuous_subtypeVal)
    exact ⟨⟨⟨G, hGℬ⟩, image_subset_iff.mpr hGV⟩⟩
  obtain ⟨enumU, henumU⟩ := exists_surjective_nat BU
  obtain ⟨enumV, henumV⟩ := exists_surjective_nat BV
  let BaseForb : Set X := M ∪ B ∪ c.rem
  have hBFc : BaseForb.Countable := (hMc.union hBc).union c.countable_rem
  have hBFsub : BaseForb ⊆ {p}ᶜ := union_subset (union_subset hMsub hBsub) c.rem_subset_compl
  let stepRaw : ∀ k : ℕ, (∀ j < k, ApexCut X p) → ApexCut X p := fun k ih ↦ by
    let L₁ : Finset ℬ := (Finset.range (k + 1)).image (fun i ↦ (enumU i).val)
    let L₂ : Finset ℬ := (Finset.range (k + 1)).image (fun i ↦ (enumV i).val)
    have hL₁ : ∀ b ∈ L₁, Subtype.val '' b.val ⊆ c.U := by
      intro b hb; obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hb; exact (enumU i).property
    have hL₂ : ∀ b ∈ L₂, Subtype.val '' b.val ⊆ c.V := by
      intro b hb; obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hb; exact (enumV i).property
    let Forb : Set X := BaseForb ∪ ⋃ j : Fin k, (ih j.val j.isLt).rem
    have hFc : Forb.Countable :=
      hBFc.union (Set.countable_iUnion fun j ↦ (ih j.val j.isLt).countable_rem)
    have hFsub : Forb ⊆ {p}ᶜ :=
      union_subset hBFsub (Set.iUnion_subset fun j ↦ (ih j.val j.isLt).rem_subset_compl)
    exact Classical.choose (hfresh L₁ L₂ c hcM hL₁ hL₂ Forb hFc hFsub)
  let e₀ : ℕ → ApexCut X p := WellFounded.fix wellFounded_lt stepRaw
  have he₀_spec : ∀ k,
      Disjoint (e₀ k).rem (BaseForb ∪ ⋃ j : Fin k, (e₀ j.val).rem) ∧
      (∀ i ≤ k, Subtype.val '' (enumU i).val.val ⊆ (e₀ k).U) ∧
      (∀ i ≤ k, Subtype.val '' (enumV i).val.val ⊆ (e₀ k).V) := by
    intro k
    have hEq : e₀ k = stepRaw k (fun j _ ↦ e₀ j) := WellFounded.fix_eq wellFounded_lt stepRaw k
    rw [hEq]
    dsimp only [stepRaw]
    have hsp := Classical.choose_spec (hfresh
      ((Finset.range (k + 1)).image (fun i ↦ (enumU i).val))
      ((Finset.range (k + 1)).image (fun i ↦ (enumV i).val))
      c hcM
      (fun b hb ↦ by obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hb; exact (enumU i).property)
      (fun b hb ↦ by obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hb; exact (enumV i).property)
      (BaseForb ∪ ⋃ j : Fin k, (e₀ j.val).rem)
      (hBFc.union (Set.countable_iUnion fun j : Fin k ↦ (e₀ j.val).countable_rem))
      (union_subset hBFsub (Set.iUnion_subset fun j : Fin k ↦ (e₀ j.val).rem_subset_compl)))
    refine ⟨hsp.1,
      fun i hi ↦ hsp.2.1 _
        (Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr (Nat.lt_succ_of_le hi), rfl⟩),
      fun i hi ↦ hsp.2.2 _
        (Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr (Nat.lt_succ_of_le hi), rfl⟩)⟩
  have hdiag : ∃ φ : ℕ → ℕ, StrictMono φ ∧
      ∀ d ∈ c.rem, (∃ N, ∀ k ≥ N, d ∈ (e₀ (φ k)).U) ∨ (∃ N, ∀ k ≥ N, d ∈ (e₀ (φ k)).V) := by
    by_cases hre : c.rem = ∅
    · refine ⟨id, strictMono_id, fun d hd ↦ by rw [hre] at hd; exact hd.elim⟩
    · have : Nonempty c.rem := (Set.ne_empty_iff_nonempty.mp hre).to_subtype
      have : Countable c.rem := c.countable_rem.to_subtype
      obtain ⟨enumR, henumR⟩ := exists_surjective_nat c.rem
      obtain ⟨φ, hφ, hconst⟩ := exists_subseq_eventually_const_bool
        (fun i k ↦ if (enumR i).val ∈ (e₀ k).U then true else false)
      refine ⟨φ, hφ, fun d hd ↦ ?_⟩
      obtain ⟨i, hi⟩ := henumR ⟨d, hd⟩
      have hdi : (enumR i).val = d := congrArg Subtype.val hi
      obtain ⟨N, hN⟩ := hconst i
      by_cases hU : (enumR i).val ∈ (e₀ (φ N)).U
      · left
        refine ⟨N, fun k hk ↦ ?_⟩
        have hEq := hN k hk
        simp only [hU, ↓reduceIte] at hEq
        rw [hdi] at hEq
        by_contra hnot
        simp only [hnot, ↓reduceIte] at hEq
        exact Bool.false_ne_true hEq
      · right
        refine ⟨N, fun k hk ↦ ?_⟩
        have hEq := hN k hk
        simp only [hU, ↓reduceIte] at hEq
        rw [hdi] at hEq
        have hnotU : d ∉ (e₀ (φ k)).U := by
          intro hIn; simp only [hIn, ↓reduceIte] at hEq; exact Bool.false_ne_true hEq.symm
        have hnotR : d ∉ (e₀ (φ k)).rem := fun hR ↦
          Set.disjoint_left.mp ((he₀_spec (φ k)).1.mono_right subset_union_left) hR (Or.inr hd)
        have hUV : d ∈ (e₀ (φ k)).U ∪ (e₀ (φ k)).V := by
          rw [(e₀ (φ k)).union_eq_compl]
          rintro (h1 | h2)
          · exact c.rem_subset_compl hd h1
          · exact hnotR h2
        exact hUV.resolve_left hnotU
  obtain ⟨φ, hφ_strict, hconst_rem⟩ := hdiag
  refine ⟨fun k ↦ e₀ (φ k),
    fun n ↦ (he₀_spec (φ n)).1.mono_right subset_union_left,
    fun m n hne ↦ (lt_or_gt_of_ne hne).elim
      (fun hmn ↦ ((he₀_spec (φ n)).1.mono_right
        ((Set.subset_iUnion (fun j : Fin (φ n) ↦ (e₀ j.val).rem)
          ⟨φ m, hφ_strict hmn⟩).trans subset_union_right)).symm)
      (fun hnm ↦ (he₀_spec (φ m)).1.mono_right
        ((Set.subset_iUnion (fun j : Fin (φ m) ↦ (e₀ j.val).rem)
          ⟨φ n, hφ_strict hnm⟩).trans subset_union_right)),
    ?_, ?_, hconst_rem⟩
  · intro y hyU
    obtain ⟨G, hGℬ, hyG, hGU⟩ := hℬ.exists_subset_of_mem_open
      (show (⟨y, c.subset_compl_U hyU⟩ : ({p}ᶜ : Set X)) ∈ Subtype.val ⁻¹' c.U from hyU)
      (c.isOpen_U.preimage continuous_subtypeVal)
    obtain ⟨i, hi⟩ := henumU ⟨⟨G, hGℬ⟩, image_subset_iff.mpr hGU⟩
    refine ⟨Subtype.val '' G,
      isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal G (hℬ.isOpen hGℬ),
      ⟨⟨y, c.subset_compl_U hyU⟩, hyG, rfl⟩, i, fun k hk ↦ ?_⟩
    have hEq : (enumU i).val.val = G := congrArg (fun z : BU ↦ z.val.val) hi
    exact hEq ▸ (he₀_spec (φ k)).2.1 i (hk.trans (hφ_strict.id_le k))
  · intro y hyV
    obtain ⟨G, hGℬ, hyG, hGV⟩ := hℬ.exists_subset_of_mem_open
      (show (⟨y, c.subset_compl_V hyV⟩ : ({p}ᶜ : Set X)) ∈ Subtype.val ⁻¹' c.V from hyV)
      (c.isOpen_V.preimage continuous_subtypeVal)
    obtain ⟨i, hi⟩ := henumV ⟨⟨G, hGℬ⟩, image_subset_iff.mpr hGV⟩
    refine ⟨Subtype.val '' G,
      isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal G (hℬ.isOpen hGℬ),
      ⟨⟨y, c.subset_compl_V hyV⟩, hyG, rfl⟩, i, fun k hk ↦ ?_⟩
    have hEq : (enumV i).val.val = G := congrArg (fun z : BV ↦ z.val.val) hi
    exact hEq ▸ (he₀_spec (φ k)).2.2 i (hk.trans (hφ_strict.id_le k))

/-- Helper: single-side stage exhaustion properties for `U_m := c.U ∩ ⋂ k ≥ m, (cseq k).U`. -/
private theorem stage_exhaustion_side_props
    {p : X} {c : ApexCut X p} {cseq : ℕ → ApexCut X p}
    (hevent_U : ∀ y ∈ c.U, ∃ W : Set X, IsOpen W ∧ y ∈ W ∧ ∃ N, ∀ k ≥ N, W ⊆ (cseq k).U)
    (hconst : ∀ d ∈ c.rem,
      (∃ N, ∀ k ≥ N, d ∈ (cseq k).U) ∨ (∃ N, ∀ k ≥ N, d ∈ (cseq k).V)) :
    (∀ m, IsOpen (c.U ∩ ⋂ k ≥ m, (cseq k).U)) ∧
    (⋃ m, (c.U ∩ ⋂ k ≥ m, (cseq k).U)) = c.U ∧
    (∀ m, closure (c.U ∩ ⋂ k ≥ m, (cseq k).U) \ {p} ⊆
      c.U ∪ {d ∈ c.rem | ∃ N, ∀ k ≥ N, d ∈ (cseq k).U}) ∧
    (∀ m, frontier (c.U ∩ ⋂ k ≥ m, (cseq k).U) \ {p} ⊆ c.rem ∪ ⋃ n, (cseq n).rem) := by
  have hUm_open : ∀ m, IsOpen (c.U ∩ ⋂ k ≥ m, (cseq k).U) := fun m ↦ by
    rw [isOpen_iff_forall_mem_open]
    rintro y ⟨hyU, hyI⟩
    obtain ⟨W, hWo, hyW, N, hN⟩ := hevent_U y hyU
    let W' : Set X :=
      c.U ∩ W ∩ ⋂ k : Fin N, if m ≤ k.val then (cseq k.val).U else Set.univ
    refine ⟨W', ?_, (c.isOpen_U.inter hWo).inter (isOpen_iInter_of_finite fun k : Fin N ↦ by
      split_ifs
      · exact (cseq k.val).isOpen_U
      · exact isOpen_univ),
      ⟨⟨hyU, hyW⟩, Set.mem_iInter.mpr fun k ↦ by
        split_ifs with hmk
        · exact Set.mem_iInter₂.mp hyI k.val hmk
        · exact mem_univ _⟩⟩
    rintro z ⟨⟨hzU, hzW⟩, hzFin⟩
    refine ⟨hzU, Set.mem_iInter₂.mpr fun k hmk ↦ ?_⟩
    by_cases hk : k < N
    · have h := Set.mem_iInter.mp hzFin ⟨k, hk⟩
      simpa only [hmk, ↓reduceIte] using h
    · exact hN k (Nat.le_of_not_lt hk) hzW
  have hUm_union : (⋃ m, (c.U ∩ ⋂ k ≥ m, (cseq k).U)) = c.U := by
    ext y
    constructor
    · intro hy; obtain ⟨_, hU, _⟩ := Set.mem_iUnion.mp hy; exact hU
    · intro hyU
      obtain ⟨_, _, hyW, N, hN⟩ := hevent_U y hyU
      exact Set.mem_iUnion.mpr ⟨N, hyU, Set.mem_iInter₂.mpr fun k hk ↦ hN k hk hyW⟩
  have hUm_cl_sub : ∀ m, closure (c.U ∩ ⋂ k ≥ m, (cseq k).U) \ {p} ⊆
      c.U ∪ {d ∈ c.rem | ∃ N, ∀ k ≥ N, d ∈ (cseq k).U} := by
    rintro m z ⟨hzCl, hzp⟩
    have hzNotV : z ∉ c.V := fun hV ↦ by
      obtain ⟨w, hwV, hwU, _⟩ := mem_closure_iff.mp hzCl c.V c.isOpen_V hV
      exact Set.disjoint_left.mp c.disjoint_UV hwU hwV
    by_cases hzU : z ∈ c.U
    · exact Or.inl hzU
    · right
      have hzR : z ∈ c.rem := ⟨hzp, fun h ↦ h.elim hzU hzNotV⟩
      refine ⟨hzR, (hconst z hzR).resolve_right fun ⟨N, hN⟩ ↦ ?_⟩
      let k := max m N
      have hzVk : z ∈ (cseq k).V := hN k (le_max_right m N)
      obtain ⟨w, hwV, _, hwI⟩ := mem_closure_iff.mp hzCl (cseq k).V (cseq k).isOpen_V hzVk
      exact Set.disjoint_left.mp (cseq k).disjoint_UV
        (Set.mem_iInter₂.mp hwI k (le_max_left m N)) hwV
  refine ⟨hUm_open, hUm_union, hUm_cl_sub, fun m z ⟨⟨hzCl, hzInt⟩, hzp⟩ ↦ ?_⟩
  have hnotUm : z ∉ c.U ∩ ⋂ k ≥ m, (cseq k).U := fun h ↦
    hzInt ((hUm_open m).interior_eq.symm ▸ h)
  by_cases hzR : z ∈ c.rem
  · exact Or.inl hzR
  · right
    rcases hUm_cl_sub m ⟨hzCl, hzp⟩ with hzU | hzSU
    · have hnotAll : ¬∀ k ≥ m, z ∈ (cseq k).U := fun h ↦
        hnotUm ⟨hzU, Set.mem_iInter₂.mpr h⟩
      push Not at hnotAll
      obtain ⟨k, hkm, hzNotUk⟩ := hnotAll
      refine Set.mem_iUnion.mpr ⟨k, hzp, fun hUV ↦ hUV.elim hzNotUk fun hzVk ↦ ?_⟩
      obtain ⟨w, hwV, _, hwI⟩ := mem_closure_iff.mp hzCl (cseq k).V (cseq k).isOpen_V hzVk
      exact Set.disjoint_left.mp (cseq k).disjoint_UV (Set.mem_iInter₂.mp hwI k hkm) hwV
    · exact (hzR hzSU.1).elim

/-- Approximate a normalized cut that avoids a master set with the fresh-cut
property. The new remainders are pairwise disjoint and avoid the master set, the
original remainder, and the prescribed countable set. They are locally finite
off the original remainder, and their union with it is a closed countable
dispersion set in the complement of the apex.

The increasing open stages on each side exhaust that side. Away from the apex,
their frontiers lie in the union of the remainders and their closures are totally
disconnected. The two unions of stage closures partition the complement of the
apex, with each side enlarged by one part of a partition of the remainder. -/
theorem exists_cut_approximation_stage_exhaustion_of_isApexPoint
    [PolishSpace X] [BiconnectedSpace X]
    {p : X} (hap : IsApexPoint X p)
    {ℬ : Set (Set ({p}ᶜ : Set X))} (hℬc : ℬ.Countable) (hℬ : IsTopologicalBasis ℬ)
    {M : Set X} (hMc : M.Countable) (hMsub : M ⊆ {p}ᶜ)
    (hfresh : ∀ (L₁ L₂ : Finset ℬ) (c : ApexCut X p),
      Disjoint c.rem M →
      (∀ b ∈ L₁, Subtype.val '' b.val ⊆ c.U) →
      (∀ b ∈ L₂, Subtype.val '' b.val ⊆ c.V) →
      ∀ B : Set X, B.Countable → B ⊆ {p}ᶜ →
        ∃ c' : ApexCut X p, Disjoint c'.rem B ∧
          (∀ b ∈ L₁, Subtype.val '' b.val ⊆ c'.U) ∧
          (∀ b ∈ L₂, Subtype.val '' b.val ⊆ c'.V))
    {c : ApexCut X p} (hcM : Disjoint c.rem M)
    (hrem_bd : c.rem = (closure c.U ∩ closure c.V) \ {p})
    {B : Set X} (hBc : B.Countable) (hBsub : B ⊆ {p}ᶜ) :
    ∃ (cseq : ℕ → ApexCut X p) (S_U S_V : Set X),
      (∀ n, Disjoint (cseq n).rem (M ∪ B ∪ c.rem)) ∧
      Pairwise (fun m n ↦ Disjoint (cseq m).rem (cseq n).rem) ∧
      IsClosed (Subtype.val ⁻¹' (c.rem ∪ ⋃ n, (cseq n).rem) : Set ({p}ᶜ : Set X)) ∧
      (c.rem ∪ ⋃ n, (cseq n).rem).Countable ∧
      IsTotallyDisconnected (({p} ∪ (c.rem ∪ ⋃ n, (cseq n).rem))ᶜ : Set X) ∧
      LocallyFinite (fun n ↦ (Subtype.val ⁻¹' (cseq n).rem : Set ((c.U ∪ c.V) : Set X))) ∧
      S_U ∪ S_V = c.rem ∧ Disjoint S_U S_V ∧
      (∀ m, IsOpen (c.U ∩ ⋂ k ≥ m, (cseq k).U) ∧ IsOpen (c.V ∩ ⋂ k ≥ m, (cseq k).V)) ∧
      (⋃ m, (c.U ∩ ⋂ k ≥ m, (cseq k).U)) = c.U ∧
      (⋃ m, (c.V ∩ ⋂ k ≥ m, (cseq k).V)) = c.V ∧
      (∀ m, frontier (c.U ∩ ⋂ k ≥ m, (cseq k).U) \ {p} ⊆ c.rem ∪ ⋃ n, (cseq n).rem) ∧
      (∀ m, frontier (c.V ∩ ⋂ k ≥ m, (cseq k).V) \ {p} ⊆ c.rem ∪ ⋃ n, (cseq n).rem) ∧
      (∀ m, IsTotallyDisconnected (closure (c.U ∩ ⋂ k ≥ m, (cseq k).U) \ {p}) ∧
        IsTotallyDisconnected (closure (c.V ∩ ⋂ k ≥ m, (cseq k).V) \ {p})) ∧
      (∀ m k, Disjoint (closure (c.U ∩ ⋂ n ≥ m, (cseq n).U) \ {p})
        (closure (c.V ∩ ⋂ n ≥ k, (cseq n).V) \ {p})) ∧
      (⋃ m, (closure (c.U ∩ ⋂ k ≥ m, (cseq k).U) \ {p})) = c.U ∪ S_U ∧
      (⋃ m, (closure (c.V ∩ ⋂ k ≥ m, (cseq k).V) \ {p})) = c.V ∪ S_V := by
  classical
  obtain ⟨e₁, hforb₁, hpair₁, hevent_U, hevent_V, hconst_rem⟩ :=
    exists_stabilized_approx_cuts_of_isApexPoint hℬc hℬ hMc hMsub hfresh hcM hBc hBsub
  obtain ⟨ψ, hψ_strict, hcl_SU, hcl_SV⟩ :=
    exists_stage_subseq_of_approx_cuts hrem_bd hevent_U hevent_V hconst_rem
  let cseq (k : ℕ) : ApexCut X p := e₁ (ψ k)
  let S_U : Set X := {d ∈ c.rem | ∃ N, ∀ k ≥ N, d ∈ (cseq k).U}
  let S_V : Set X := {d ∈ c.rem | ∃ N, ∀ k ≥ N, d ∈ (cseq k).V}
  let T : Set X := c.rem ∪ ⋃ n, (cseq n).rem
  have hconst_cseq : ∀ d ∈ c.rem,
      (∃ N, ∀ k ≥ N, d ∈ (cseq k).U) ∨ (∃ N, ∀ k ≥ N, d ∈ (cseq k).V) := fun d hd ↦
    (hconst_rem d hd).elim
      (fun ⟨N, hN⟩ ↦ Or.inl ⟨N, fun k hk ↦ hN (ψ k) (hk.trans (hψ_strict.id_le k))⟩)
      (fun ⟨N, hN⟩ ↦ Or.inr ⟨N, fun k hk ↦ hN (ψ k) (hk.trans (hψ_strict.id_le k))⟩)
  have hforb : ∀ n, Disjoint (cseq n).rem (M ∪ B ∪ c.rem) := fun n ↦ hforb₁ (ψ n)
  have hpair : Pairwise (fun m n ↦ Disjoint (cseq m).rem (cseq n).rem) :=
    fun _ _ hne ↦ hpair₁ (hψ_strict.injective.ne hne)
  have hevent_U' : ∀ y ∈ c.U, ∃ W : Set X, IsOpen W ∧ y ∈ W ∧ ∃ N, ∀ k ≥ N, W ⊆ (cseq k).U :=
    fun y hy ↦ let ⟨W, hWo, hyW, N, hN⟩ := hevent_U y hy;
      ⟨W, hWo, hyW, N, fun k hk ↦ hN (ψ k) (hk.trans (hψ_strict.id_le k))⟩
  have hevent_V' : ∀ y ∈ c.V, ∃ W : Set X, IsOpen W ∧ y ∈ W ∧ ∃ N, ∀ k ≥ N, W ⊆ (cseq k).V :=
    fun y hy ↦ let ⟨W, hWo, hyW, N, hN⟩ := hevent_V y hy;
      ⟨W, hWo, hyW, N, fun k hk ↦ hN (ψ k) (hk.trans (hψ_strict.id_le k))⟩
  have hT_cl : IsClosed (Subtype.val ⁻¹' T : Set ({p}ᶜ : Set X)) := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro y hy
    have hyNotR : y.val ∉ c.rem := fun h ↦ hy (Or.inl h)
    have hyUV : y.val ∈ c.U ∪ c.V := by
      rw [c.union_eq_compl]
      exact fun h ↦ h.elim y.property hyNotR
    have hloc : ∃ W : Set X, IsOpen W ∧ y.val ∈ W ∧ W ⊆ c.U ∪ c.V ∧
        ∃ N, ∀ k ≥ N, Disjoint W (cseq k).rem := by
      rcases hyUV with hyU | hyV
      · obtain ⟨W, hWo, hyW, N, hN⟩ := hevent_U' y.val hyU
        refine ⟨W ∩ c.U, hWo.inter c.isOpen_U, ⟨hyW, hyU⟩,
          inter_subset_right.trans subset_union_left,
          N, fun k hk ↦ disjoint_left.mpr fun z ⟨hzW, _⟩ hzR ↦ hzR.2 (Or.inl (hN k hk hzW))⟩
      · obtain ⟨W, hWo, hyW, N, hN⟩ := hevent_V' y.val hyV
        refine ⟨W ∩ c.V, hWo.inter c.isOpen_V, ⟨hyW, hyV⟩,
          inter_subset_right.trans subset_union_right,
          N, fun k hk ↦ disjoint_left.mpr fun z ⟨hzW, _⟩ hzR ↦ hzR.2 (Or.inr (hN k hk hzW))⟩
    obtain ⟨W, hWo, hyW, hWUV, N, hN⟩ := hloc
    let V0 : Set ({p}ᶜ : Set X) :=
      Subtype.val ⁻¹' W \ ⋃ k : Fin N, Subtype.val ⁻¹' (cseq k.val).rem
    refine ⟨V0, ?_, (hWo.preimage continuous_subtypeVal).sdiff
      (isClosed_iUnion_of_finite fun k : Fin N ↦ (cseq k.val).isClosed_rem),
      ⟨hyW, fun h ↦ by
        obtain ⟨k, hk⟩ := Set.mem_iUnion.mp h
        exact hy (Or.inr (Set.mem_iUnion.mpr ⟨k.val, hk⟩))⟩⟩
    rintro z ⟨hzW, hzNotFin⟩ (hzR | hzU)
    · exact hzR.2 (hWUV hzW)
    · obtain ⟨k, hzk⟩ := Set.mem_iUnion.mp hzU
      by_cases hk : k < N
      · exact hzNotFin (Set.mem_iUnion.mpr ⟨⟨k, hk⟩, hzk⟩)
      · exact Set.disjoint_left.mp (hN k (Nat.le_of_not_lt hk)) hzW hzk
  have hTc : T.Countable :=
    c.countable_rem.union (Set.countable_iUnion fun n ↦ (cseq n).countable_rem)
  have hTtd : IsTotallyDisconnected (({p} ∪ T)ᶜ : Set X) := fun K hKsub hKconn ↦
    (c.structure hap).1 K
      (hKsub.trans fun _ h hbad ↦ h (hbad.elim Or.inl (fun h2 ↦ Or.inr (Or.inl h2))))
      hKconn
  have hlf : LocallyFinite
      (fun n ↦ (Subtype.val ⁻¹' (cseq n).rem : Set ((c.U ∪ c.V) : Set X))) := by
    intro y
    rcases y.property with hyU | hyV
    · obtain ⟨W, hWo, hyW, N, hN⟩ := hevent_U' y.val hyU
      refine ⟨Subtype.val ⁻¹' W, (hWo.preimage continuous_subtypeVal).mem_nhds hyW,
        (Set.finite_lt_nat N).subset fun n ⟨z, hzR, hzW⟩ ↦ ?_⟩
      by_contra hge
      exact hzR.2 (Or.inl (hN n (Nat.le_of_not_lt hge) hzW))
    · obtain ⟨W, hWo, hyW, N, hN⟩ := hevent_V' y.val hyV
      refine ⟨Subtype.val ⁻¹' W, (hWo.preimage continuous_subtypeVal).mem_nhds hyW,
        (Set.finite_lt_nat N).subset fun n ⟨z, hzR, hzW⟩ ↦ ?_⟩
      by_contra hge
      exact hzR.2 (Or.inr (hN n (Nat.le_of_not_lt hge) hzW))
  have hSU_union : S_U ∪ S_V = c.rem := by
    ext d
    exact ⟨fun h ↦ h.elim And.left And.left,
      fun hd ↦ (hconst_cseq d hd).elim (fun h ↦ Or.inl ⟨hd, h⟩) (fun h ↦ Or.inr ⟨hd, h⟩)⟩
  have hSU_disj : Disjoint S_U S_V := disjoint_left.mpr fun d ⟨_, N1, h1⟩ ⟨_, N2, h2⟩ ↦
    Set.disjoint_left.mp (cseq (max N1 N2)).disjoint_UV
      (h1 _ (le_max_left _ _)) (h2 _ (le_max_right _ _))
  obtain ⟨hUm_open, hUm_union, hUm_cl_sub, hUm_fr⟩ :=
    stage_exhaustion_side_props hevent_U' hconst_cseq
  obtain ⟨hVm_open, hVm_union, hVm_cl_sub, hVm_fr⟩ :=
    stage_exhaustion_side_props (c := c.symm) (cseq := fun k ↦ (cseq k).symm) hevent_V'
      (fun d hd ↦ (hconst_cseq d (c.rem_symm ▸ hd)).symm)
  rw [c.rem_symm] at hVm_cl_sub hVm_fr
  simp_rw [ApexCut.rem_symm] at hVm_fr
  change (⋃ m, (c.V ∩ ⋂ k ≥ m, (cseq k).V)) = c.V at hVm_union
  refine ⟨cseq, S_U, S_V, hforb, hpair, hT_cl, hTc, hTtd, hlf, hSU_union, hSU_disj,
    fun m ↦ ⟨hUm_open m, hVm_open m⟩, hUm_union, hVm_union, hUm_fr, hVm_fr, ?_, ?_, ?_, ?_⟩
  · intro m
    have hs := c.structure hap
    exact ⟨fun K hK hKc ↦ hs.2.2.2.2.2.1 K
        (hK.trans fun _ ⟨h1, h2⟩ ↦ ⟨closure_mono inter_subset_left h1, h2⟩) hKc,
      fun K hK hKc ↦ hs.2.2.2.2.2.2 K
        (hK.trans fun _ ⟨h1, h2⟩ ↦ ⟨closure_mono inter_subset_left h1, h2⟩) hKc⟩
  · intro m k
    refine Disjoint.mono (hUm_cl_sub m) (hVm_cl_sub k) ?_
    rw [disjoint_left]
    rintro z (hzU | hzSU) (hzV | hzSV)
    · exact Set.disjoint_left.mp c.disjoint_UV hzU hzV
    · exact hzSV.1.2 (Or.inl hzU)
    · exact hzSU.1.2 (Or.inr hzV)
    · exact Set.disjoint_left.mp hSU_disj hzSU hzSV
  · ext z
    constructor
    · intro hz; obtain ⟨m, hm⟩ := Set.mem_iUnion.mp hz; exact hUm_cl_sub m hm
    · rintro (hzU | ⟨hzR, ⟨N, hUev⟩⟩)
      · obtain ⟨m, hm⟩ := Set.mem_iUnion.mp (hUm_union.symm ▸ hzU)
        exact Set.mem_iUnion.mpr ⟨m, subset_closure hm, c.subset_compl_U hzU⟩
      · have hUev₁ : ∃ N₁, ∀ k ≥ N₁, z ∈ (e₁ k).U := (hconst_rem z hzR).resolve_right
          fun ⟨N₂, hN₂⟩ ↦ Set.disjoint_left.mp (cseq (max N N₂)).disjoint_UV
            (hUev _ (le_max_left _ _))
            (hN₂ (ψ (max N N₂)) ((le_max_right _ _).trans (hψ_strict.id_le _)))
        obtain ⟨m, hm⟩ := hcl_SU z hzR hUev₁
        exact Set.mem_iUnion.mpr ⟨m, hm, c.rem_subset_compl hzR⟩
  · ext z
    constructor
    · intro hz; obtain ⟨m, hm⟩ := Set.mem_iUnion.mp hz; exact hVm_cl_sub m hm
    · rintro (hzV | ⟨hzR, ⟨N, hVev⟩⟩)
      · obtain ⟨m, hm⟩ := Set.mem_iUnion.mp (hVm_union.symm ▸ hzV)
        exact Set.mem_iUnion.mpr ⟨m, subset_closure hm, c.subset_compl_V hzV⟩
      · have hVev₁ : ∃ N₁, ∀ k ≥ N₁, z ∈ (e₁ k).V := (hconst_rem z hzR).resolve_left
          fun ⟨N₂, hN₂⟩ ↦ Set.disjoint_left.mp (cseq (max N N₂)).disjoint_UV
            (hN₂ (ψ (max N N₂)) ((le_max_right _ _).trans (hψ_strict.id_le _)))
            (hVev _ (le_max_left _ _))
        obtain ⟨m, hm⟩ := hcl_SV z hzR hVev₁
        exact Set.mem_iUnion.mpr ⟨m, hm, c.rem_subset_compl hzR⟩

end TopologyByExample.Conj5ApexStructure
