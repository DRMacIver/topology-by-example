/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteBooleanPower
public import TopologyByExample.Spaces.LeafBundle021
public import TopologyByExample.Spaces.ReverseNatExtensionBernstein
public import TopologyByExample.Spaces.SigmaProductCantorCube
public import TopologyByExample.Spaces.TinyBundle003
public import TopologyByExample.Theorems.Consolidated.Dimension
public import TopologyByExample.Theorems.ThinProduct

/-!
# Thin bridge and thin rim products over σ-products of Cantor cubes

We prove that the product `Y × SigmaProduct ι` of any countably tight space `Y` with the
σ-product `SigmaProduct ι` of `{0, 1}^ι` is countably tight, and that `ThinProduct.Plain` and
`ThinProduct.Rim` preserve Lindelöfness and normality for σ-compact regular Hausdorff labels.

Instantiating on `SigmaProduct κ` and `SigmaProduct κ ⊕ Unit` for `κ ∈ {ℝ, Set ℝ, Set (Set ℝ)}`
yields six Lindelöf, non-separable, ccc, normal, non-completely-normal, countably tight,
non-sequential, biconnected spaces with a countable dispersion set and no dispersion point,
in both meagre and second-category regimes across all three cardinality tiers (`𝔠`, `2^𝔠`, `> 2^𝔠`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function TopologicalSpace Cardinal Filter
open TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube

namespace TopologyByExample.ThinProductSigma

/-! ### 1. Countable tightness of `Y × SigmaProduct ι` -/

private theorem flip_homeomorph {ι : Type} (x : SigmaProduct ι) :
    ∃ e : SigmaProduct ι ≃ₜ SigmaProduct ι, e x = ⟨fun _ ↦ false, by
      change {i : ι | (fun _ : ι ↦ false) i = true}.Finite; simp⟩ := by
  classical
  let f : SigmaProduct ι → SigmaProduct ι := fun y ↦
    ⟨fun i ↦ xor (y.val i) (x.val i), by
      have hsub : {i : ι | xor (y.val i) (x.val i) = true} ⊆
          {i : ι | y.val i = true} ∪ {i : ι | x.val i = true} := by
        intro i hi
        by_cases hy : y.val i = true
        · exact Or.inl hy
        · right
          have hyf : y.val i = false := Bool.eq_false_iff.mpr hy
          simpa [hyf] using hi
      exact (y.property.union x.property).subset hsub⟩
  have hf_inv : ∀ y, f (f y) = y := fun y ↦ Subtype.ext (funext fun i ↦ by
    dsimp [f]; cases y.val i <;> cases x.val i <;> rfl)
  have hf_cont : Continuous f := by
    apply Continuous.subtype_mk
    refine continuous_pi fun i ↦ ?_
    have hc : Continuous (fun y : SigmaProduct ι ↦ y.val i) :=
      (continuous_apply i).comp continuous_subtypeVal
    exact (continuous_of_discreteTopology (f := fun b : Bool ↦ xor b (x.val i))).comp hc
  let e : SigmaProduct ι ≃ₜ SigmaProduct ι :=
    { toFun := f, invFun := f, left_inv := hf_inv, right_inv := hf_inv,
      continuous_toFun := hf_cont, continuous_invFun := hf_cont }
  refine ⟨e, ?_⟩
  apply Subtype.ext; funext i; dsimp [e, f]; cases x.val i <;> rfl

/-- Product of any countably tight space with `SigmaProduct ι` is countably tight. -/
theorem countablyTight_prod_sigmaProduct {Y : Type*} {ι : Type} [TopologicalSpace Y]
    [CountablyTightSpace Y] : CountablyTightSpace (Y × SigmaProduct ι) := by
  classical
  let zero : SigmaProduct ι := ⟨fun _ ↦ false, by change {i : ι | false = true}.Finite; simp⟩
  have hzero : ∀ (S : Set (Y × SigmaProduct ι)) (y : Y), (y, zero) ∈ closure S →
      ∃ C ⊆ S, C.Countable ∧ (y, zero) ∈ closure C := by
    intro S y hy0
    have hstep : ∀ (J : Set ι), J.Countable →
        ∃ (C : Set (Y × SigmaProduct ι)), C ⊆ S ∧ C.Countable ∧
          ∀ F : Finset ι, (F : Set ι) ⊆ J →
            y ∈ closure (Prod.fst '' (C ∩ {p | ∀ i ∈ F, p.2.val i = false})) := by
      intro J hJ
      let FSet : Set (Finset ι) := {F : Finset ι | (F : Set ι) ⊆ J}
      have hFSet_cnt : FSet.Countable := by
        have : Countable J := hJ.to_subtype
        let emb : Finset J → Finset ι := fun s ↦ s.map ⟨Subtype.val, Subtype.val_injective⟩
        have hsub : FSet ⊆ range emb := by
          intro F hFJ
          let f : {x : ι // x ∈ F} ↪ J :=
            ⟨fun a ↦ ⟨a.val, hFJ (Finset.mem_coe.mpr a.property)⟩,
              fun _ _ h ↦ Subtype.ext (congrArg (Subtype.val : J → ι) h)⟩
          let s : Finset J := F.attach.map f
          refine ⟨s, ?_⟩
          ext i
          simp only [emb, s, f, Finset.mem_map, Function.Embedding.coeFn_mk, Subtype.exists]
          constructor
          · rintro ⟨a, _, ⟨b, hb, -, hEq⟩, rfl⟩
            have h1 : b = a := congrArg (Subtype.val : J → ι) hEq
            exact h1 ▸ hb
          · intro hi
            exact ⟨i, hFJ (Finset.mem_coe.mpr hi), ⟨i, hi, Finset.mem_attach _ _, rfl⟩, rfl⟩
        exact (countable_range emb).mono hsub
      have hforF : ∀ F : FSet, ∃ C : Set (Y × SigmaProduct ι),
          C ⊆ S ∩ {p | ∀ i ∈ F.val, p.2.val i = false} ∧ C.Countable ∧
          y ∈ closure (Prod.fst '' C) := by
        intro F
        let WF : Set (SigmaProduct ι) := {g | ∀ i ∈ F.val, g.val i = false}
        have hWFo : IsOpen WF := by
          have heq : WF = ⋂ i ∈ (F.val : Set ι), {g : SigmaProduct ι | g.val i = false} := by
            ext g; simp [WF]
          rw [heq]
          exact Set.Finite.isOpen_biInter (Finset.finite_toSet F.val) fun i _ ↦ by
            have hc : Continuous (fun g : SigmaProduct ι ↦ g.val i) :=
              (continuous_apply i).comp continuous_subtypeVal
            exact (isOpen_discrete ({false} : Set Bool)).preimage hc
        have hycl : y ∈ closure (Prod.fst '' (S ∩ (Set.univ ×ˢ WF))) := by
          rw [mem_closure_iff]
          intro U hUo hyU
          obtain ⟨⟨u, g⟩, ⟨huU, hgW⟩, hugS⟩ := mem_closure_iff.mp hy0 (U ×ˢ WF) (hUo.prod hWFo)
            ⟨hyU, fun _ _ ↦ rfl⟩
          exact ⟨u, huU, ⟨(u, g), ⟨hugS, trivial, hgW⟩, rfl⟩⟩
        obtain ⟨A, hAsub, hAcnt, hyA⟩ := CountablyTightSpace.out _ y hycl
        have hex : ∀ a : A, ∃ p : Y × SigmaProduct ι,
            p ∈ S ∧ (∀ i ∈ F.val, p.2.val i = false) ∧ p.1 = a.val := fun a ↦ by
          obtain ⟨p, ⟨hpS, _, hpW⟩, hpfst⟩ := hAsub a.property
          exact ⟨p, hpS, hpW, hpfst⟩
        choose p hpS hpWF hpfst using hex
        have : Countable A := hAcnt.to_subtype
        refine ⟨range p, ?_, countable_range p, ?_⟩
        · rintro _ ⟨a, rfl⟩; exact ⟨hpS a, hpWF a⟩
        · refine closure_mono ?_ hyA
          intro a ha
          exact ⟨p ⟨a, ha⟩, mem_range_self _, hpfst ⟨a, ha⟩⟩
      choose CF hCFsub hCFcnt hCFcl using hforF
      have : Countable FSet := hFSet_cnt.to_subtype
      refine ⟨⋃ F : FSet, CF F, iUnion_subset fun F ↦ (hCFsub F).trans inter_subset_left,
        countable_iUnion hCFcnt, fun F hFJ ↦ ?_⟩
      refine closure_mono ?_ (hCFcl ⟨F, hFJ⟩)
      rintro u ⟨p, hp, rfl⟩
      exact ⟨p, ⟨mem_iUnion.mpr ⟨⟨F, hFJ⟩, hp⟩, (hCFsub ⟨F, hFJ⟩ hp).2⟩, rfl⟩
    let stepFn (prev : {P : Set ι × Set (Y × SigmaProduct ι) // P.1.Countable ∧ P.2 ⊆ S ∧
        P.2.Countable}) :
        {P : Set ι × Set (Y × SigmaProduct ι) // P.1.Countable ∧ P.2 ⊆ S ∧ P.2.Countable} :=
      let J := prev.val.1
      let hJ := prev.property.1
      let C' := (hstep J hJ).choose
      let hC' := (hstep J hJ).choose_spec
      let J' := J ∪ ⋃ p ∈ C', {i : ι | p.2.val i = true}
      have hJ' : J'.Countable :=
        hJ.union (hC'.2.1.biUnion fun p _ ↦ p.2.property.countable)
      ⟨(J', prev.val.2 ∪ C'), hJ', union_subset prev.property.2.1 hC'.1,
        prev.property.2.2.union hC'.2.1⟩
    let build : ℕ → {P : Set ι × Set (Y × SigmaProduct ι) // P.1.Countable ∧ P.2 ⊆ S ∧
        P.2.Countable} := Nat.rec ⟨(∅, ∅), countable_empty, empty_subset _, countable_empty⟩
      (fun _ prev ↦ stepFn prev)
    let C : Set (Y × SigmaProduct ι) := ⋃ n, (build n).val.2
    let J : Set ι := ⋃ n, (build n).val.1
    have hJmono : Monotone fun n ↦ (build n).val.1 := by
      refine monotone_nat_of_le_succ fun n ↦ subset_union_left
    refine ⟨C, iUnion_subset fun n ↦ (build n).property.2.1,
      countable_iUnion fun n ↦ (build n).property.2.2, ?_⟩
    rw [mem_closure_iff]
    intro W hWo hy0W
    obtain ⟨U, V, hUo, hVo, hyU, h0V, hUV⟩ := isOpen_prod_iff.mp hWo y zero hy0W
    obtain ⟨V', hV'o, hV'eq⟩ := isOpen_induced_iff.mp hVo
    have h0V' : zero.val ∈ V' := by simpa [← hV'eq] using h0V
    obtain ⟨E, G, hG, hGE⟩ := isOpen_pi_iff.mp hV'o zero.val h0V'
    let F : Finset ι := E.filter fun i ↦ i ∈ J
    have hFJ : ∀ i ∈ F, ∃ n, i ∈ (build n).val.1 := fun i hi ↦
      mem_iUnion.mp (Finset.mem_filter.mp hi).2
    choose nOf hnOf using fun i : F ↦ hFJ i.val i.property
    let N : ℕ := F.attach.sup nOf
    have hFN : (F : Set ι) ⊆ (build N).val.1 := fun i hi ↦
      hJmono (Finset.le_sup (f := nOf) (Finset.mem_attach F ⟨i, hi⟩)) (hnOf ⟨i, hi⟩)
    let C' := (hstep (build N).val.1 (build N).property.1).choose
    have hC'spec := (hstep (build N).val.1 (build N).property.1).choose_spec
    have hycl := hC'spec.2.2 F hFN
    obtain ⟨u, huU, ⟨p, ⟨hpC', hpF⟩, hpu⟩⟩ := mem_closure_iff.mp hycl U hUo hyU
    refine ⟨p, hUV ⟨hpu.symm ▸ huU, ?_⟩, mem_iUnion.mpr ⟨N + 1, Or.inr hpC'⟩⟩
    rw [← hV'eq]
    refine hGE fun i hiE ↦ ?_
    have hgi : p.2.val i = false := by
      by_cases hiJ : i ∈ J
      · exact hpF i (Finset.mem_filter.mpr ⟨hiE, hiJ⟩)
      · by_contra hne
        have htrue : p.2.val i = true := by cases h : p.2.val i <;> simp_all
        have hiN1 : i ∈ (build (N + 1)).val.1 := Or.inr (mem_iUnion₂.mpr ⟨p, hpC', htrue⟩)
        exact hiJ (mem_iUnion.mpr ⟨N + 1, hiN1⟩)
    change p.2.val i ∈ G i
    rw [hgi]
    exact (hG i hiE).2
  refine ⟨fun S ⟨y, x⟩ hyx ↦ ?_⟩
  obtain ⟨e, hex⟩ := flip_homeomorph x
  let Φ : (Y × SigmaProduct ι) ≃ₜ (Y × SigmaProduct ι) := Homeomorph.prodCongr (Homeomorph.refl Y) e
  have hmem : (y, zero) ∈ closure (Φ '' S) := by
    rw [← Φ.image_closure]
    exact ⟨(y, x), hyx, Prod.ext rfl hex⟩
  obtain ⟨C, hCsub, hCcnt, hCcl⟩ := hzero (Φ '' S) y hmem
  refine ⟨Φ ⁻¹' C, ?_, hCcnt.preimage Φ.injective, ?_⟩
  · intro p hp
    obtain ⟨q, hqS, hqeq⟩ := hCsub hp
    exact (Φ.injective hqeq) ▸ hqS
  · have heq : Φ '' (Φ ⁻¹' C) = C := image_preimage_eq C Φ.surjective
    have h1 : Φ (y, x) ∈ closure (Φ '' (Φ ⁻¹' C)) := by
      rw [heq]; exact (Prod.ext rfl hex : Φ (y, x) = (y, zero)).symm ▸ hCcl
    rw [← Φ.image_closure] at h1
    obtain ⟨q, hq, hqeq⟩ := h1
    exact (Φ.injective hqeq) ▸ hq

/-- Product of `Y` with a disjoint sum `A ⊕ B` is countably tight if both factors are. -/
theorem countablyTight_prod_sum {Y A B : Type*} [TopologicalSpace Y] [TopologicalSpace A]
    [TopologicalSpace B] [CountablyTightSpace (Y × A)] [CountablyTightSpace (Y × B)] :
    CountablyTightSpace (Y × (A ⊕ B)) := by
  let e : (Y × (A ⊕ B)) ≃ₜ ((Y × A) ⊕ (Y × B)) :=
    { toFun := fun p ↦ match p.2 with | .inl a => .inl (p.1, a) | .inr b => .inr (p.1, b)
      invFun := fun q ↦ match q with | .inl p => (p.1, .inl p.2) | .inr p => (p.1, .inr p.2)
      left_inv := fun ⟨_, z⟩ ↦ by cases z <;> rfl
      right_inv := fun q ↦ by cases q <;> rfl
      continuous_toFun := by
        rw [continuous_def]
        intro U hUo
        have heq : (fun p : Y × (A ⊕ B) ↦ match p.2 with
            | .inl a => Sum.inl (p.1, a) | .inr b => Sum.inr (p.1, b)) ⁻¹' U =
            ((Prod.map id Sum.inl) '' (Sum.inl ⁻¹' U)) ∪
            ((Prod.map id Sum.inr) '' (Sum.inr ⁻¹' U)) := by
          ext ⟨y, z⟩
          cases z <;> simp
        rw [heq]
        exact ((Topology.IsOpenEmbedding.id.prodMap Topology.IsOpenEmbedding.inl).isOpenMap _
            (isOpen_sum_iff.mp hUo).1).union
          ((Topology.IsOpenEmbedding.id.prodMap Topology.IsOpenEmbedding.inr).isOpenMap _
            (isOpen_sum_iff.mp hUo).2)
      continuous_invFun := continuous_sum_dom.mpr
        ⟨continuous_fst.prodMk (continuous_inl.comp continuous_snd),
         continuous_fst.prodMk (continuous_inr.comp continuous_snd)⟩ }
  have hsum : CountablyTightSpace ((Y × A) ⊕ (Y × B)) := by
    refine ⟨fun S p hp ↦ ?_⟩
    cases p with
    | inl a =>
      have ha : a ∈ closure (Sum.inl ⁻¹' S) := by
        rw [mem_closure_iff]
        intro U hUo haU
        obtain ⟨z, hzU, hzS⟩ := mem_closure_iff.mp hp (Sum.inl '' U)
          (Topology.IsOpenEmbedding.inl.isOpenMap U hUo) ⟨a, haU, rfl⟩
        obtain ⟨a', ha'U, rfl⟩ := hzU
        exact ⟨a', ha'U, hzS⟩
      obtain ⟨C, hCsub, hCcnt, hCcl⟩ := CountablyTightSpace.out _ a ha
      refine ⟨Sum.inl '' C, image_subset_iff.mpr hCsub, hCcnt.image _,
        image_closure_subset_closure_image continuous_inl ⟨a, hCcl, rfl⟩⟩
    | inr b =>
      have hb : b ∈ closure (Sum.inr ⁻¹' S) := by
        rw [mem_closure_iff]
        intro U hUo hbU
        obtain ⟨z, hzU, hzS⟩ := mem_closure_iff.mp hp (Sum.inr '' U)
          (Topology.IsOpenEmbedding.inr.isOpenMap U hUo) ⟨b, hbU, rfl⟩
        obtain ⟨b', hb'U, rfl⟩ := hzU
        exact ⟨b', hb'U, hzS⟩
      obtain ⟨C, hCsub, hCcnt, hCcl⟩ := CountablyTightSpace.out _ b hb
      refine ⟨Sum.inr '' C, image_subset_iff.mpr hCsub, hCcnt.image _,
        image_closure_subset_closure_image continuous_inr ⟨b, hCcl, rfl⟩⟩
  exact CompactHausdorff.countablyTightSpace_of_isClosedMap_surjective e.symm.continuous
    e.symm.isClosedMap e.symm.surjective

/-! ### 2. `ThinProduct` transfers for σ-compact labels -/

section ThinSigma

open TopologyByExample.BiconnectedBridgeTree TopologyByExample.ThinProduct

variable {B : Type} [TopologicalSpace B] (C : Set (BiconnectedBridgeTree B))
variable (X : Type*) [TopologicalSpace X]

theorem lind_sigma [LindelofSpace C] [SigmaCompactSpace X] [Nonempty X] :
    LindelofSpace (PortProduct.Space (ports C) X) := by
  have : LindelofSpace (C × X) := Dimension.lindelofSpace_prod_of_sigmaCompactSpace
  have h := isLindelof_univ.image (PortProduct.cont (ports C) X)
  rw [image_univ, (PortProduct.surj (ports C) X).range_eq] at h
  exact ⟨h⟩

theorem normal_sigma [LindelofSpace C] [RegularSpace C] [SigmaCompactSpace X]
    [RegularSpace X] [Nonempty X] :
    NormalSpace (PortProduct.Space (ports C) X) := by
  have : LindelofSpace (C × X) := Dimension.lindelofSpace_prod_of_sigmaCompactSpace
  let f := PortProduct.glue (ports C) X
  have hf := PortProduct.cont (ports C) X
  have hc := PortProduct.closed (ports C) X (ThinProduct.closed C)
  constructor
  intro s t hs ht hd
  obtain ⟨U, V, hu, hv, hsu, htv, hdis⟩ :=
    normal_separation (hs.preimage hf) (ht.preimage hf) (hd.preimage f)
  refine ⟨(f '' Uᶜ)ᶜ, (f '' Vᶜ)ᶜ, (hc _ hu.isClosed_compl).isOpen_compl,
    (hc _ hv.isClosed_compl).isOpen_compl, ?_, ?_, ?_⟩
  · rintro _ h ⟨z, hz, rfl⟩; exact hz (hsu h)
  · rintro _ h ⟨z, hz, rfl⟩; exact hz (htv h)
  · rw [disjoint_left]
    intro z hz hw
    obtain ⟨w, rfl⟩ := PortProduct.surj (ports C) X z
    exact disjoint_left.mp hdis
      (show w ∈ U by by_contra h; exact hz ⟨w, h, rfl⟩)
      (show w ∈ V by by_contra h; exact hw ⟨w, h, rfl⟩)

theorem tight_of_prod [CountablyTightSpace (C × X)] [Nonempty X] :
    CountablyTightSpace (PortProduct.Space (ports C) X) :=
  CompactHausdorff.countablyTightSpace_of_isClosedMap_surjective (PortProduct.cont _ X)
    (PortProduct.closed _ X (ThinProduct.closed C)) (PortProduct.surj _ X)

end ThinSigma

/-! ### 3. Six concrete spaces (`Plain` on `SigmaProduct κ` and `Rim` on `SigmaProduct κ ⊕ Unit`) -/

/-- Meagre thin bridge product over `SigmaProduct κ`. -/
abbrev PlainSigma (κ : Type) : Type := ThinProduct.Plain (SigmaProduct κ)

/-- Second-category thin rim product over `SigmaProduct κ ⊕ Unit`. -/
abbrev RimSigma (κ : Type) : Type := ThinProduct.Rim (SigmaProduct κ ⊕ Unit)

private instance instSigmaCompactSigma (κ : Type) : SigmaCompactSpace (SigmaProduct κ) :=
  OpenProblemFrontierSpaces.sigmaCompact_sigmaProduct κ

private instance instSigmaCompactSigmaUnit (κ : Type) :
    SigmaCompactSpace (SigmaProduct κ ⊕ Unit) := by
  refine ⟨⟨fun n ↦ (Sum.inl '' compactCovering (SigmaProduct κ) n) ∪ (Sum.inr '' Set.univ),
    fun n ↦ ((isCompact_compactCovering _ n).image continuous_inl).union
      (isCompact_univ.image continuous_inr), ?_⟩⟩
  ext x
  simp only [mem_iUnion, mem_union, mem_image, mem_univ, true_and, iff_true]
  cases x with
  | inl a =>
    have ha : a ∈ ⋃ n, compactCovering (SigmaProduct κ) n := by
      rw [iUnion_compactCovering]; trivial
    obtain ⟨n, hn⟩ := mem_iUnion.mp ha
    exact ⟨n, Or.inl ⟨a, hn, rfl⟩⟩
  | inr u => exact ⟨0, Or.inr ⟨u, rfl⟩⟩

private instance instTD_sigma (κ : Type) : TotallyDisconnectedSpace (SigmaProduct κ) :=
  inferInstance

private instance instTD_sigmaUnit (κ : Type) :
    TotallyDisconnectedSpace (SigmaProduct κ ⊕ Unit) := by
  refine ⟨fun s _ hs x hx y hy ↦ ?_⟩
  cases x with
  | inl a =>
    cases y with
    | inl b =>
      have hsub : s ⊆ range Sum.inl := by
        by_contra hnot
        have hcl : IsClopen (range (Sum.inl : SigmaProduct κ → SigmaProduct κ ⊕ Unit)) :=
          ⟨isClosed_range_inl, isOpen_range_inl⟩
        have h1 : (s ∩ range Sum.inl).Nonempty := ⟨Sum.inl a, hx, ⟨a, rfl⟩⟩
        have h2 : (s ∩ (range Sum.inl)ᶜ).Nonempty := by
          obtain ⟨z, hzs, hzn⟩ := Set.not_subset.mp hnot
          exact ⟨z, hzs, hzn⟩
        obtain ⟨z, _, hz1, hz2⟩ := hs (range Sum.inl) (range Sum.inl)ᶜ
          hcl.isOpen hcl.isClosed.isOpen_compl (fun w _ ↦ em _) h1 h2
        exact hz2 hz1
      have hpre : IsPreconnected (Sum.inl ⁻¹' s) := by
        have himg : Sum.inl '' (Sum.inl ⁻¹' s) = s := image_preimage_eq_iff.mpr hsub
        have hinl : IsOpenEmbedding (Sum.inl : SigmaProduct κ → SigmaProduct κ ⊕ Unit) :=
          Topology.IsOpenEmbedding.inl
        exact (hinl.isInducing.isPreconnected_image (s := Sum.inl ⁻¹' s)).mp (himg.symm ▸ hs)
      exact congrArg Sum.inl (isTotallyDisconnected_of_totallyDisconnectedSpace _ _ (subset_univ _)
        hpre hx hy)
    | inr u =>
      have hcl : IsClopen (range (Sum.inl : SigmaProduct κ → SigmaProduct κ ⊕ Unit)) :=
        ⟨isClosed_range_inl, isOpen_range_inl⟩
      obtain ⟨z, _, hz1, hz2⟩ := hs (range Sum.inl) (range Sum.inl)ᶜ
        hcl.isOpen hcl.isClosed.isOpen_compl (fun w _ ↦ em _)
        ⟨Sum.inl a, hx, ⟨a, rfl⟩⟩ ⟨Sum.inr u, hy, by simp⟩
      exact (hz2 hz1).elim
  | inr u =>
    cases y with
    | inl a =>
      have hcl : IsClopen (range (Sum.inl : SigmaProduct κ → SigmaProduct κ ⊕ Unit)) :=
        ⟨isClosed_range_inl, isOpen_range_inl⟩
      obtain ⟨z, _, hz1, hz2⟩ := hs (range Sum.inl) (range Sum.inl)ᶜ
        hcl.isOpen hcl.isClosed.isOpen_compl (fun w _ ↦ em _)
        ⟨Sum.inl a, hy, ⟨a, rfl⟩⟩ ⟨Sum.inr u, hx, by simp⟩
      exact (hz2 hz1).elim
    | inr v => exact congrArg Sum.inr (Subsingleton.elim u v)

private theorem ccc_sigmaUnit (κ : Type) : ThinProduct.CCC (SigmaProduct κ ⊕ Unit) := by
  intro S hSo hSd
  let S1 := {s ∈ S | (Sum.inl ⁻¹' s).Nonempty}
  let S2 := {s ∈ S | Sum.inr () ∈ s}
  have hcov : S ⊆ S1 ∪ S2 := by
    intro s hs
    obtain ⟨_, ⟨x, hxs⟩⟩ := hSo s hs
    cases x with
    | inl a => exact Or.inl ⟨hs, a, hxs⟩
    | inr u => exact Or.inr ⟨hs, Subsingleton.elim () u ▸ hxs⟩
  have hS2 : S2.Subsingleton := fun s1 h1 s2 h2 ↦ by
    by_contra hne
    exact disjoint_left.mp (hSd h1.1 h2.1 hne) h1.2 h2.2
  have hS1 : S1.Countable := by
    let g : S1 → Set (SigmaProduct κ) := fun s ↦ Sum.inl ⁻¹' s.val
    have hginj : Function.Injective g := fun s1 s2 h ↦ Subtype.ext (by
      by_contra hne
      obtain ⟨a, ha⟩ := s1.property.2
      have ha2 : a ∈ g s2 := h ▸ ha
      exact disjoint_left.mp (hSd s1.property.1 s2.property.1 hne) ha ha2)
    have hcnt := OpenProblems.Solutions.SigmaProductCantorCube.ccc (ι := κ) (range g)
      (by rintro _ ⟨s, rfl⟩
          exact ⟨(hSo s.val s.property.1).1.preimage continuous_inl, s.property.2⟩)
      (by rintro _ ⟨s1, rfl⟩ _ ⟨s2, rfl⟩ hne
          exact (hSd s1.property.1 s2.property.1 fun h ↦
            hne (congrArg g (Subtype.ext h))).preimage _)
    exact countable_coe_iff.mp ((countable_coe_iff.mpr hcnt).of_equiv _
      (Equiv.ofInjective g hginj).symm)
  exact (hS1.union hS2.countable).mono hcov

private theorem not_sep_sigmaUnit {κ : Type} [Uncountable κ] :
    ¬SeparableSpace (SigmaProduct κ ⊕ Unit) := by
  intro hsep
  have hinl : IsOpenEmbedding (Sum.inl : SigmaProduct κ → SigmaProduct κ ⊕ Unit) :=
    Topology.IsOpenEmbedding.inl
  have : SeparableSpace (SigmaProduct κ) := hinl.separableSpace
  exact FiniteBooleanPower.not_separable this

private theorem not_t5_sigmaUnit {κ : Type} [Uncountable κ] :
    ¬CompletelyNormalSpace (SigmaProduct κ ⊕ Unit) := by
  intro ht5
  have hinl : IsOpenEmbedding (Sum.inl : SigmaProduct κ → SigmaProduct κ ⊕ Unit) :=
    Topology.IsOpenEmbedding.inl
  exact FiniteBooleanPower.not_completelyNormal (ι := κ)
    hinl.isEmbedding.isInducing.completelyNormalSpace

private instance instHasIso_sigmaUnit (κ : Type) : HasIsolatedPoint (SigmaProduct κ ⊕ Unit) :=
  ⟨⟨Sum.inr (), by
    have heq : ({Sum.inr ()} : Set (SigmaProduct κ ⊕ Unit)) = range Sum.inr := by
      ext x; cases x <;> simp
    rw [heq]; exact isOpen_range_inr⟩⟩

private theorem card_sigmaUnit {κ : Type} [Infinite κ] :
    #(SigmaProduct κ ⊕ Unit) = #κ := by
  rw [mk_sum, lift_id, lift_id, FiniteBooleanPower.cardinal, mk_punit]
  exact add_eq_left (Cardinal.aleph0_le_mk_iff.mpr inferInstance)
    (one_le_aleph0.trans (Cardinal.aleph0_le_mk_iff.mpr inferInstance))

/-! #### `PlainSigma κ` theorems -/

theorem plain_t1 (κ : Type) : T1Space (PlainSigma κ) :=
  PortProduct.t1 _ _ (ThinProduct.closed ThinBridgeTree.carrier)

theorem plain_lindelof (κ : Type) : LindelofSpace (PlainSigma κ) :=
  lind_sigma ThinBridgeTree.carrier (SigmaProduct κ)

theorem plain_normal (κ : Type) : NormalSpace (PlainSigma κ) :=
  normal_sigma ThinBridgeTree.carrier (SigmaProduct κ)

theorem plain_biconnected (κ : Type) : BiconnectedSpace (PlainSigma κ) := by
  have : Nontrivial ThinBridgeTree.carrier :=
    ThinProduct.nt ThinBridgeTree.carrier ThinBridgeTree.size
  exact ThinProduct.bic ThinBridgeTree.carrier (SigmaProduct κ)

theorem plain_cdisp (κ : Type) : HasCountableDispersionSet (PlainSigma κ) :=
  ThinProduct.disp ThinBridgeTree.carrier (SigmaProduct κ)

theorem plain_noDisp (κ : Type) : ¬HasDispersionPoint (PlainSigma κ) :=
  PortProduct.noPoint _ _ ThinBridgeTree.noPoint

theorem plain_meagre (κ : Type) : IsMeagre (Set.univ : Set (PlainSigma κ)) :=
  PortProduct.meagre _ _ ThinBridgeTree.meagre

theorem plain_ccc (κ : Type) : ThinProduct.CCC (PlainSigma κ) :=
  (ThinProduct.ccc ThinBridgeTree.carrier (SigmaProduct κ) ThinBridgeTree.size).mpr
    OpenProblems.Solutions.SigmaProductCantorCube.ccc

theorem plain_not_sep {κ : Type} [Uncountable κ] : ¬SeparableSpace (PlainSigma κ) := fun h ↦
  FiniteBooleanPower.not_separable (ι := κ)
    ((ThinProduct.sep ThinBridgeTree.carrier (SigmaProduct κ) ThinBridgeTree.size).mp h)

theorem plain_not_t5 {κ : Type} [Uncountable κ] : ¬CompletelyNormalSpace (PlainSigma κ) := fun h ↦
  FiniteBooleanPower.not_completelyNormal (ι := κ)
    ((ThinProduct.reflect ThinBridgeTree.carrier (SigmaProduct κ) ThinBridgeTree.size).1 h)

theorem plain_tight (κ : Type) : CountablyTightSpace (PlainSigma κ) := by
  have : CountablyTightSpace (ThinBridgeTree.carrier × SigmaProduct κ) :=
    countablyTight_prod_sigmaProduct
  exact tight_of_prod ThinBridgeTree.carrier (SigmaProduct κ)

theorem plain_not_seq (κ : Type) : ¬SequentialSpace (PlainSigma κ) :=
  (ThinProduct.limits ThinBridgeTree.carrier (SigmaProduct κ)
    ThinBridgeTree.notSeq ThinBridgeTree.notSD).1

theorem plain_card_reals : #(PlainSigma ℝ) = 𝔠 := by
  rw [PortProduct.size _ _ (ThinProduct.outside _ ThinBridgeTree.size) ThinBridgeTree.size,
    FiniteBooleanPower.cardinal_real, max_self]

theorem plain_card_power : #(PlainSigma (Set ℝ)) = 2 ^ 𝔠 := by
  rw [PortProduct.size _ _ (ThinProduct.outside _ ThinBridgeTree.size) ThinBridgeTree.size,
    FiniteBooleanPower.cardinal, mk_set, mk_real, max_eq_left (cantor 𝔠).le]

theorem plain_not_card_le_two_to_c : ¬(#(PlainSigma (Set (Set ℝ))) ≤ 2 ^ 𝔠) := by
  rw [PortProduct.size _ _ (ThinProduct.outside _ ThinBridgeTree.size) ThinBridgeTree.size,
    FiniteBooleanPower.cardinal, mk_set, mk_set, mk_real,
    max_eq_left ((cantor 𝔠).le.trans (cantor (2 ^ 𝔠)).le)]
  exact not_le_of_gt (cantor (2 ^ 𝔠))

/-! #### `RimSigma κ` theorems -/

theorem rim_t1 (κ : Type) : T1Space (RimSigma κ) :=
  PortProduct.t1 _ _ (ThinProduct.closed ThinRim.carrier)

theorem rim_lindelof (κ : Type) : LindelofSpace (RimSigma κ) :=
  lind_sigma ThinRim.carrier (SigmaProduct κ ⊕ Unit)

theorem rim_normal (κ : Type) : NormalSpace (RimSigma κ) :=
  normal_sigma ThinRim.carrier (SigmaProduct κ ⊕ Unit)

theorem rim_biconnected (κ : Type) : BiconnectedSpace (RimSigma κ) := by
  have : Nontrivial ThinRim.carrier := ThinProduct.nt ThinRim.carrier ThinRim.size
  exact ThinProduct.bic ThinRim.carrier (SigmaProduct κ ⊕ Unit)

theorem rim_cdisp (κ : Type) : HasCountableDispersionSet (RimSigma κ) :=
  ThinProduct.disp ThinRim.carrier (SigmaProduct κ ⊕ Unit)

theorem rim_noDisp (κ : Type) : ¬HasDispersionPoint (RimSigma κ) :=
  PortProduct.noPoint _ _ ThinRim.noPoint

theorem rim_second (κ : Type) : ¬IsMeagre (Set.univ : Set (RimSigma κ)) :=
  ThinProduct.second ThinRim.carrier (SigmaProduct κ ⊕ Unit) ThinRim.size ThinRim.second

theorem rim_ccc (κ : Type) : ThinProduct.CCC (RimSigma κ) :=
  (ThinProduct.ccc ThinRim.carrier (SigmaProduct κ ⊕ Unit) ThinRim.size).mpr (ccc_sigmaUnit κ)

theorem rim_not_sep {κ : Type} [Uncountable κ] : ¬SeparableSpace (RimSigma κ) := fun h ↦
  not_sep_sigmaUnit
    ((ThinProduct.sep ThinRim.carrier (SigmaProduct κ ⊕ Unit) ThinRim.size).mp h)

theorem rim_not_t5 {κ : Type} [Uncountable κ] : ¬CompletelyNormalSpace (RimSigma κ) := fun h ↦
  not_t5_sigmaUnit
    ((ThinProduct.reflect ThinRim.carrier (SigmaProduct κ ⊕ Unit) ThinRim.size).1 h)

theorem rim_tight (κ : Type) : CountablyTightSpace (RimSigma κ) := by
  have : CountablyTightSpace (ThinRim.carrier × SigmaProduct κ) :=
    countablyTight_prod_sigmaProduct
  have : CountablyTightSpace (ThinRim.carrier × Unit) :=
    CompactHausdorff.countablyTightSpace_of_isClosedMap_surjective
      (Homeomorph.prodPUnit ThinRim.carrier).symm.continuous
      (Homeomorph.prodPUnit ThinRim.carrier).symm.isClosedMap
      (Homeomorph.prodPUnit ThinRim.carrier).symm.surjective
  have : CountablyTightSpace (ThinRim.carrier × (SigmaProduct κ ⊕ Unit)) :=
    countablyTight_prod_sum
  exact tight_of_prod ThinRim.carrier (SigmaProduct κ ⊕ Unit)

theorem rim_not_seq (κ : Type) : ¬SequentialSpace (RimSigma κ) :=
  (ThinProduct.limits ThinRim.carrier (SigmaProduct κ ⊕ Unit)
    ThinRim.notSeq ThinRim.notSD).1

theorem rim_card_reals : #(RimSigma ℝ) = 𝔠 := by
  rw [PortProduct.size _ _ (ThinProduct.outside _ ThinRim.size) ThinRim.size,
    card_sigmaUnit, mk_real, max_self]

theorem rim_card_power : #(RimSigma (Set ℝ)) = 2 ^ 𝔠 := by
  rw [PortProduct.size _ _ (ThinProduct.outside _ ThinRim.size) ThinRim.size,
    card_sigmaUnit, mk_set, mk_real, max_eq_left (cantor 𝔠).le]

theorem rim_not_card_le_two_to_c : ¬(#(RimSigma (Set (Set ℝ))) ≤ 2 ^ 𝔠) := by
  rw [PortProduct.size _ _ (ThinProduct.outside _ ThinRim.size) ThinRim.size,
    card_sigmaUnit, mk_set, mk_set, mk_real,
    max_eq_left ((cantor 𝔠).le.trans (cantor (2 ^ 𝔠)).le)]
  exact not_le_of_gt (cantor (2 ^ 𝔠))

end TopologyByExample.ThinProductSigma
