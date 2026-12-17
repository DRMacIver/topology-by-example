/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ThinProduct
public import TopologyByExample.Theorems.ThinProductSigma
public import TopologyByExample.Theorems.CompleteArcSpace
public import TopologyByExample.Theorems.DoubleJonesConnected
public import TopologyByExample.Theorems.LeafBundle009
public import TopologyByExample.Theorems.TinyBundle044
public import TopologyByExample.Spaces.PengWuZeroDim
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SparseTwin002
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin062
public import TopologyByExample.Theorems.SparseTwin074
public import TopologyByExample.Theorems.TinyBundle045

/-!
# Thin bridge products over the Peng–Wu group

Because both `ThinBridgeTree.Thin` and `ThinRim.Thin` are countable unions of continuous images
of second-countable spaces, their products with any regular hereditarily Lindelöf space remain
hereditarily Lindelöf and normal. Passing to the closed port-product quotient preserves
hereditary Lindelöfness, normality, and `T₁`, yielding perfectly normal, Lindelöf, ccc,
non-separable, countably tight, non-sequential biconnected spaces of cardinality continuum
with a countable dispersion set and no dispersion point, in both meagre
(`ThinProductPengWu.Meagre`) and second-category (`ThinProductPengWu.Baire`) variants.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function TopologicalSpace Cardinal Filter
open TopologyByExample.BiconnectedBridge TopologyByExample.BiconnectedBridgeTree
open TopologyByExample.UltrafilterCorkscrew

namespace TopologyByExample.ThinProductPengWu

/-! ### Hereditary Lindelöfness of products with countable-second-countable covers -/

private theorem isLindelof_prod_continuous_image_secondCountable {A Y X : Type*}
    [TopologicalSpace A] [SecondCountableTopology A]
    [TopologicalSpace Y] [TopologicalSpace X] [HereditarilyLindelofSpace X]
    {f : A → Y} (hf : Continuous f) (S : Set (Y × X)) :
    IsLindelof (S ∩ (range f ×ˢ (univ : Set X))) := by
  have : HereditarilyLindelofSpace (X × A) :=
    SatW1.hereditarilyLindelofSpace_prod_of_secondCountable
  let emb : X × A → Y × X := fun p ↦ (f p.2, p.1)
  have hemb : Continuous emb := (hf.comp continuous_snd).prodMk continuous_fst
  have hsub : S ∩ (range f ×ˢ (univ : Set X)) = emb '' (emb ⁻¹' S) := by
    ext ⟨y, x⟩
    constructor
    · rintro ⟨hS, ⟨a, rfl⟩, -⟩
      exact ⟨(x, a), hS, rfl⟩
    · rintro ⟨⟨x', a⟩, hS, hEq⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj hEq
      exact ⟨hS, ⟨a, rfl⟩, trivial⟩
  rw [hsub]
  exact (HereditarilyLindelofSpace.isLindelof (emb ⁻¹' S)).image hemb

private theorem hereditarilyLindelof_bridge_prod {B X : Type}
    [TopologicalSpace B] [TopologicalSpace X] [HereditarilyLindelofSpace X]
    {C : Set (BiconnectedBridgeTree B)} {P : Set (BiconnectedBridgeTree B)}
    (hP : P.Countable) (hPsub : ∀ w ∈ P, ∀ z, copy w z ∈ C)
    (hcov : ∀ x : C, (∃ w ∈ P, x.val ∈ range (copy w)) ∨ ∃ b : B, x.val = base b)
    (hB : SecondCountableTopology B) :
    HereditarilyLindelofSpace (C × X) := by
  let _ : SecondCountableTopology B := hB
  let _ : SecondCountableTopology Z := inferInstance
  have : Countable P := hP.to_subtype
  refine ⟨fun S _ ↦ ?_⟩
  let gNeg (w : P) : Unit → C := fun _ ↦ ⟨copy w.val neg, hPsub w.val w.property neg⟩
  let gSlice (w : P) (n : ℕ) : Z → C :=
    fun z ↦ ⟨copy w.val (slice n z), hPsub w.val w.property _⟩
  let baseOpt : Set C := Subtype.val ⁻¹' range (base (B := B))
  have hS : S =
      (⋃ w : P, S ∩ (range (gNeg w) ×ˢ (univ : Set X))) ∪
      (⋃ w : P, ⋃ n : ℕ, S ∩ (range (gSlice w n) ×ˢ (univ : Set X))) ∪
      (S ∩ (baseOpt ×ˢ (univ : Set X))) := by
    ext ⟨c, x⟩
    constructor
    · intro hc
      rcases hcov c with ⟨w, hw, z, hz⟩ | ⟨b, hb⟩
      · rcases eq_neg_or_slice z with rfl | ⟨n, u, rfl⟩
        · exact Or.inl (Or.inl (mem_iUnion.mpr ⟨⟨w, hw⟩, hc, ⟨(), Subtype.ext hz⟩, trivial⟩))
        · exact Or.inl (Or.inr (mem_iUnion.mpr ⟨⟨w, hw⟩, mem_iUnion.mpr
            ⟨n, hc, ⟨u, Subtype.ext hz⟩, trivial⟩⟩))
      · exact Or.inr ⟨hc, ⟨b, hb.symm⟩, trivial⟩
    · rintro ((h1 | h2) | h3)
      · obtain ⟨_, h, -⟩ := mem_iUnion.mp h1; exact h
      · obtain ⟨_, h⟩ := mem_iUnion.mp h2
        obtain ⟨_, h', -⟩ := mem_iUnion.mp h; exact h'
      · exact h3.1
  rw [hS]
  refine ((isLindelof_iUnion fun w ↦ isLindelof_prod_continuous_image_secondCountable
      (f := gNeg w) continuous_const S).union
    (isLindelof_iUnion fun w ↦ isLindelof_iUnion fun n ↦
      isLindelof_prod_continuous_image_secondCountable (f := gSlice w n)
        (((continuous_copy w.val).comp (continuous_slice n)).subtype_mk _) S)).union ?_
  have hbase_sc : SecondCountableTopology baseOpt := by
    have he : IsEmbedding (Subtype.val : baseOpt → C) := IsEmbedding.subtypeVal
    let pb : baseOpt → B := fun c ↦ c.property.choose
    have hpb : ∀ c : baseOpt, base (pb c) = c.val.val := fun c ↦ c.property.choose_spec
    have hpb_emb : IsEmbedding pb := by
      have hcomp : base (B := B) ∘ pb = Subtype.val ∘ (Subtype.val : baseOpt → C) := by
        ext c; exact hpb c
      have hcont : Continuous (base (B := B) ∘ pb) := by
        rw [hcomp]; exact continuous_subtypeVal.comp continuous_subtypeVal
      exact isClosedEmbedding_base.isEmbedding.of_comp_iff.mp (by
        rw [hcomp]; exact IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal)
    exact hpb_emb.secondCountableTopology
  have hsub : S ∩ (baseOpt ×ˢ (univ : Set X)) =
      S ∩ (range (Subtype.val : baseOpt → C) ×ˢ (univ : Set X)) := by
    rw [Subtype.range_val]
  rw [hsub]
  exact isLindelof_prod_continuous_image_secondCountable continuous_subtypeVal S

private theorem hereditarilyLindelof_portProduct {B X : Type}
    [TopologicalSpace B] [TopologicalSpace X] [Nonempty X]
    (C : Set (BiconnectedBridgeTree B)) [HereditarilyLindelofSpace (C × X)] :
    HereditarilyLindelofSpace (PortProduct.Space (ThinProduct.ports C) X) := by
  refine ⟨fun S _ ↦ ?_⟩
  let f := PortProduct.glue (ThinProduct.ports C) X
  have hf : Continuous f := PortProduct.cont _ X
  have hsurj : Surjective f := PortProduct.surj _ X
  have h := (HereditarilyLindelofSpace.isLindelof (f ⁻¹' S)).image hf
  rwa [image_preimage_eq S hsurj] at h

private theorem normal_portProduct_of_hereditarilyLindelof {B X : Type}
    [TopologicalSpace B] [TopologicalSpace X] [Nonempty X] [RegularSpace X]
    (C : Set (BiconnectedBridgeTree B)) [RegularSpace C] [T2Space C]
    [HereditarilyLindelofSpace (C × X)] :
    NormalSpace (PortProduct.Space (ThinProduct.ports C) X) := by
  have : LindelofSpace (C × X) := inferInstance
  let f := PortProduct.glue (ThinProduct.ports C) X
  have hf := PortProduct.cont (ThinProduct.ports C) X
  have hc := PortProduct.closed (ThinProduct.ports C) X (ThinProduct.closed C)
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
    obtain ⟨w, rfl⟩ := PortProduct.surj (ThinProduct.ports C) X z
    exact disjoint_left.mp hdis (show w ∈ U by by_contra h; exact hz ⟨w, h, rfl⟩)
      (show w ∈ V by by_contra h; exact hw ⟨w, h, rfl⟩)

private theorem pengWu_hereditary : HereditarilyLindelofSpace PengWu.Space :=
  PengWu.hereditary

private theorem pengWu_zeroDim : ZeroDimensionalSpace PengWu.Space :=
  PengWuZeroDim.pengWu_zeroDimensionalSpace

private theorem pengWu_card_le : #PengWu.Space ≤ 𝔠 := by
  rw [PengWu.cardinality]
  exact aleph_one_le_continuum

/-! ### Countable tightness of products with `PengWu.Space` -/

private theorem countablyTight_prod_pengWu {Y : Type*} [TopologicalSpace Y]
    [CountablyTightSpace Y] : CountablyTightSpace (Y × PengWu.Space) := by
  classical
  have hzero : ∀ (S : Set (Y × PengWu.Space)) (y : Y), (y, (0 : PengWu.Space)) ∈ closure S →
      ∃ C ⊆ S, C.Countable ∧ (y, (0 : PengWu.Space)) ∈ closure C := by
    intro S y hy0
    have hstep : ∀ (β : OmegaOne),
        ∃ (C : Set (Y × PengWu.Space)), C ⊆ S ∧ C.Countable ∧
          ∀ (F : Finset OmegaOne) (k : ℕ), (∀ α ∈ F, α < β) →
            y ∈ closure (Prod.fst '' (C ∩ {p | ∀ α ∈ F, |p.2.val α| < 1 / ((k : ℝ) + 1)})) := by
      intro β
      have : Countable (Iio β) := (OmegaOne.countable_Iio β).to_subtype
      let box (F : Finset (Iio β)) (k : ℕ) : Set PengWu.Space :=
        {g | ∀ α ∈ F, |g.val α.val| < 1 / ((k : ℝ) + 1)}
      have hbox_open (F : Finset (Iio β)) (k : ℕ) : IsOpen (box F k) := by
        have heq : box F k = ⋂ α ∈ (F : Set (Iio β)),
            {g : PengWu.Space | |g.val α.val| < 1 / ((k : ℝ) + 1)} := by
          ext g; simp [box]
        rw [heq]
        refine (Finset.finite_toSet F).isOpen_biInter fun α _ ↦ ?_
        have hc : Continuous (fun g : PengWu.Space ↦ |g.val α.val|) :=
          continuous_abs.comp ((continuous_apply α.val).comp continuous_subtypeVal)
        exact isOpen_Iio.preimage hc
      have hfor : ∀ (p : Finset (Iio β) × ℕ), ∃ C : Set (Y × PengWu.Space),
          C ⊆ S ∩ (Set.univ ×ˢ box p.1 p.2) ∧ C.Countable ∧ y ∈ closure (Prod.fst '' C) := by
        rintro ⟨F, k⟩
        have hycl : y ∈ closure (Prod.fst '' (S ∩ (Set.univ ×ˢ box F k))) := by
          rw [mem_closure_iff]
          intro U hUo hyU
          have h0box : (0 : PengWu.Space) ∈ box F k := fun α _ ↦ by
            change |(0 : ℝ)| < 1 / ((k : ℝ) + 1)
            rw [abs_zero]
            positivity
          obtain ⟨⟨u, g⟩, ⟨huU, hgB⟩, hugS⟩ := mem_closure_iff.mp hy0
            (U ×ˢ box F k) (hUo.prod (hbox_open F k)) ⟨hyU, h0box⟩
          exact ⟨u, huU, ⟨(u, g), ⟨hugS, trivial, hgB⟩, rfl⟩⟩
        obtain ⟨A, hAsub, hAcnt, hyA⟩ := CountablyTightSpace.out _ y hycl
        have hex : ∀ a : A, ∃ q : Y × PengWu.Space,
            q ∈ S ∧ q.2 ∈ box F k ∧ q.1 = a.val := fun a ↦ by
          obtain ⟨q, ⟨hqS, _, hqB⟩, hqfst⟩ := hAsub a.property
          exact ⟨q, hqS, hqB, hqfst⟩
        choose q hqS hqB hqfst using hex
        have : Countable A := hAcnt.to_subtype
        refine ⟨range q, ?_, countable_range q, ?_⟩
        · rintro _ ⟨a, rfl⟩; exact ⟨hqS a, trivial, hqB a⟩
        · refine closure_mono ?_ hyA
          intro a ha
          exact ⟨q ⟨a, ha⟩, mem_range_self _, hqfst ⟨a, ha⟩⟩
      choose CF hCFsub hCFcnt hCFcl using hfor
      refine ⟨⋃ p : Finset (Iio β) × ℕ, CF p,
        iUnion_subset fun p ↦ (hCFsub p).trans inter_subset_left,
        countable_iUnion hCFcnt, fun F k hFβ ↦ ?_⟩
      let emb : {x : OmegaOne // x ∈ F} ↪ Iio β :=
        ⟨fun a ↦ ⟨a.val, hFβ a.val a.property⟩,
          fun _ _ h ↦ Subtype.ext (congrArg (Subtype.val : Iio β → OmegaOne) h)⟩
      let F' : Finset (Iio β) := F.attach.map emb
      refine closure_mono ?_ (hCFcl (F', k))
      rintro u ⟨q, hq, rfl⟩
      refine ⟨q, ⟨mem_iUnion.mpr ⟨(F', k), hq⟩, fun α hα ↦ ?_⟩, rfl⟩
      have hα' : (⟨α, hFβ α hα⟩ : Iio β) ∈ F' :=
        Finset.mem_map.mpr ⟨⟨α, hα⟩, Finset.mem_attach _ _, rfl⟩
      exact (hCFsub (F', k) hq).2.2 ⟨α, hFβ α hα⟩ hα'
    let supOf (g : PengWu.Space) : OmegaOne := (PengWu.bounded_support g).choose
    have hsupOf (g : PengWu.Space) : ∀ α ≥ supOf g, g.val α = 0 :=
      (PengWu.bounded_support g).choose_spec
    let stepFn (prev : {P : OmegaOne × Set (Y × PengWu.Space) // P.2 ⊆ S ∧ P.2.Countable}) :
        {P : OmegaOne × Set (Y × PengWu.Space) // P.2 ⊆ S ∧ P.2.Countable} :=
      let C' := (hstep prev.val.1).choose
      let hC' := (hstep prev.val.1).choose_spec
      let hbdd := OmegaOne.bddAbove_of_countable
        ((hC'.2.1.image (fun p : Y × PengWu.Space ↦ supOf p.2)).insert prev.val.1)
      ⟨(hbdd.choose, prev.val.2 ∪ C'), union_subset prev.property.1 hC'.1,
        prev.property.2.union hC'.2.1⟩
    let build : ℕ → {P : OmegaOne × Set (Y × PengWu.Space) // P.2 ⊆ S ∧ P.2.Countable} :=
      Nat.rec ⟨(⊥, ∅), empty_subset _, countable_empty⟩ (fun _ prev ↦ stepFn prev)
    have hβ_mono : Monotone fun n ↦ (build n).val.1 := by
      refine monotone_nat_of_le_succ fun n ↦ ?_
      exact (OmegaOne.bddAbove_of_countable
        (((hstep (build n).val.1).choose_spec.2.1.image
          (fun p : Y × PengWu.Space ↦ supOf p.2)).insert (build n).val.1)).choose_spec
        (mem_insert _ _)
    have hsupp : ∀ n (p : Y × PengWu.Space), p ∈ (hstep (build n).val.1).choose →
        ∀ α ≥ (build (n + 1)).val.1, p.2.val α = 0 := by
      intro n p hp α hα
      have hle : supOf p.2 ≤ (build (n + 1)).val.1 :=
        (OmegaOne.bddAbove_of_countable
          (((hstep (build n).val.1).choose_spec.2.1.image
            (fun q : Y × PengWu.Space ↦ supOf q.2)).insert (build n).val.1)).choose_spec
          (mem_insert_of_mem _ ⟨p, hp, rfl⟩)
      exact hsupOf p.2 α (hle.trans hα)
    let C : Set (Y × PengWu.Space) := ⋃ n, (build n).val.2
    refine ⟨C, iUnion_subset fun n ↦ (build n).property.1,
      countable_iUnion fun n ↦ (build n).property.2, ?_⟩
    rw [mem_closure_iff]
    intro W hWo hy0W
    obtain ⟨U, V, hUo, hVo, hyU, h0V, hUV⟩ := isOpen_prod_iff.mp hWo y 0 hy0W
    rw [isOpen_induced_iff] at hVo
    obtain ⟨V', hV'o, hV'eq⟩ := hVo
    have h0V' : (0 : OmegaOne → ℝ) ∈ V' := by rwa [← hV'eq] at h0V
    obtain ⟨F, t, ht, hFt⟩ := isOpen_pi_iff.mp hV'o 0 h0V'
    have heps : ∀ α : F, ∃ ε : ℝ, 0 < ε ∧ Metric.ball (0 : ℝ) ε ⊆ t α.val := fun α ↦
      Metric.isOpen_iff.mp (ht α.val α.property).1 0 (ht α.val α.property).2
    choose ε hε_pos hε_sub using heps
    let ε₀ : ℝ := if hne : F.Nonempty then
      (F.attach.image ε).min' (by
        obtain ⟨a, ha⟩ := hne
        exact ⟨ε ⟨a, ha⟩, Finset.mem_image_of_mem _ (Finset.mem_attach _ _)⟩)
      else 1
    have hε₀_pos : 0 < ε₀ := by
      dsimp only [ε₀]
      split_ifs with hne
      · obtain ⟨a, _, ha⟩ := Finset.mem_image.mp (Finset.min'_mem (F.attach.image ε) _)
        exact ha ▸ hε_pos a
      · norm_num
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε₀_pos
    let F₁ : Finset OmegaOne := F.filter fun α ↦ ∃ n : ℕ, α < (build n).val.1
    have hF₁_bound : ∃ N : ℕ, ∀ α ∈ F₁, α < (build N).val.1 := by
      have hex : ∀ α : F₁, ∃ n : ℕ, α.val < (build n).val.1 := fun α ↦
        (Finset.mem_filter.mp α.property).2
      choose idx hidx using hex
      refine ⟨F₁.attach.sup idx, fun α hα ↦ ?_⟩
      exact lt_of_lt_of_le (hidx ⟨α, hα⟩)
        (hβ_mono (Finset.le_sup (f := idx) (Finset.mem_attach _ ⟨α, hα⟩)))
    obtain ⟨N, hN⟩ := hF₁_bound
    have hcl := (hstep (build N).val.1).choose_spec.2.2 F₁ k hN
    obtain ⟨u, huU, ⟨p, ⟨hpC', hpF₁⟩, rfl⟩⟩ := mem_closure_iff.mp hcl U hUo hyU
    refine ⟨p, hUV ⟨huU, ?_⟩, mem_iUnion.mpr ⟨N + 1, Or.inr hpC'⟩⟩
    rw [← hV'eq]
    apply hFt
    intro α hα
    apply hε_sub ⟨α, hα⟩
    rw [Metric.mem_ball, Real.dist_eq, sub_zero]
    have hε₀_le : ε₀ ≤ ε ⟨α, hα⟩ := by
      dsimp only [ε₀]
      split_ifs with hne
      · exact Finset.min'_le _ _ (Finset.mem_image_of_mem _ (Finset.mem_attach _ ⟨α, hα⟩))
      · exact absurd ⟨α, hα⟩ hne
    by_cases hα₁ : α ∈ F₁
    · exact (hpF₁ α hα₁).trans (hk.trans_le hε₀_le)
    · have hge : (build (N + 1)).val.1 ≤ α := by
        by_contra hlt
        exact hα₁ (Finset.mem_filter.mpr ⟨hα, N + 1, not_le.mp hlt⟩)
      rw [hsupp N p hpC' α hge, abs_zero]
      exact hε_pos ⟨α, hα⟩
  constructor
  intro S ⟨y, x⟩ hyx
  let e : Y × PengWu.Space ≃ₜ Y × PengWu.Space :=
    (Homeomorph.refl Y).prodCongr (Homeomorph.subRight x)
  have he0 : e (y, x) = (y, 0) := Prod.ext rfl (sub_self x)
  have hcl : (y, (0 : PengWu.Space)) ∈ closure (e '' S) :=
    he0 ▸ image_closure_subset_closure_image e.continuous (mem_image_of_mem e hyx)
  obtain ⟨C, hCeS, hCc, h0C⟩ := hzero (e '' S) y hcl
  refine ⟨e ⁻¹' C, fun p hp ↦ ?_, hCc.preimage e.injective, ?_⟩
  · obtain ⟨q, hqS, hqe⟩ := hCeS hp
    exact e.injective hqe ▸ hqS
  · have hpre : e ⁻¹' closure C = closure (e ⁻¹' C) := e.preimage_closure C
    rw [← hpre, mem_preimage, he0]
    exact h0C

/-! ### Meagre space: `ThinProduct.Plain PengWu.Space` (Row 8398) -/

/-- The thin bridge product over the Peng–Wu group (meagre, Row 8398). -/
abbrev Meagre : Type := ThinProduct.Plain PengWu.Space

instance : Nonempty Meagre := ⟨PortProduct.glue _ _ (Classical.arbitrary _, Classical.arbitrary _)⟩

instance : Nontrivial Meagre := by
  have hnt : Nontrivial ThinBridgeTree.Thin := ThinProduct.nt _ ThinBridgeTree.size
  obtain ⟨a, b, hab⟩ := exists_pair_ne ThinBridgeTree.Thin
  exact ⟨⟨PortProduct.copy _ _ (Classical.arbitrary _) a,
    PortProduct.copy _ _ (Classical.arbitrary _) b,
    fun h ↦ hab (LeftInverse.injective (PortProduct.proj_copy _ _ _) h)⟩⟩

private theorem hl_plain_pengWu :
    HereditarilyLindelofSpace (ThinBridgeTree.Thin × PengWu.Space) := by
  let _ : HereditarilyLindelofSpace PengWu.Space := pengWu_hereditary
  have hPcnt : ThinBridgeTree.parents.Countable := by
    have : Countable (denseSeq BiconnectedBridge.Space '' Set.univ) :=
      (countable_univ.image _).to_subtype
    exact countable_range _
  refine hereditarilyLindelof_bridge_prod hPcnt
    (fun w hw z ↦ mem_iUnion₂.mpr ⟨w, hw, mem_range_self z⟩)
    (fun x ↦ Or.inl (by
      obtain ⟨w, hw, z, hz⟩ := mem_iUnion₂.mp x.property
      exact ⟨w, hw, z, hz⟩))
    inferInstance

/-- `Meagre` is T₁. -/
theorem meagre_t1 : T1Space Meagre :=
  PortProduct.t1 _ _ (ThinProduct.closed _)

/-- `Meagre` is hereditarily Lindelöf. -/
theorem meagre_hereditarilyLindelof : HereditarilyLindelofSpace Meagre := by
  have := hl_plain_pengWu
  exact hereditarilyLindelof_portProduct ThinBridgeTree.carrier

/-- `Meagre` is normal (hence regular, Hausdorff, paracompact, perfectly normal). -/
theorem meagre_normal : NormalSpace Meagre := by
  have := hl_plain_pengWu
  exact normal_portProduct_of_hereditarilyLindelof ThinBridgeTree.carrier

/-- `Meagre` is biconnected. -/
theorem meagre_biconnected : BiconnectedSpace Meagre := by
  let _ : ZeroDimensionalSpace PengWu.Space := pengWu_zeroDim
  have : Nontrivial ThinBridgeTree.Thin := ThinProduct.nt _ ThinBridgeTree.size
  exact ThinProduct.bic ThinBridgeTree.carrier PengWu.Space

/-- `Meagre` has no dispersion point. -/
theorem meagre_not_dispersionPoint : ¬HasDispersionPoint Meagre :=
  PortProduct.noPoint _ _ ThinBridgeTree.noPoint

/-- `Meagre` has a countable dispersion set. -/
theorem meagre_countableDispersionSet : HasCountableDispersionSet Meagre := by
  let _ : ZeroDimensionalSpace PengWu.Space := pengWu_zeroDim
  exact ThinProduct.disp ThinBridgeTree.carrier PengWu.Space

/-- `Meagre` is not separable. -/
theorem meagre_not_separable : ¬SeparableSpace Meagre :=
  fun h ↦ PengWu.not_separable ((ThinProduct.sep ThinBridgeTree.carrier PengWu.Space
    ThinBridgeTree.size).mp h)

/-- `Meagre` is countably tight. -/
theorem meagre_countablyTight : CountablyTightSpace Meagre := by
  have : CountablyTightSpace (ThinBridgeTree.Thin × PengWu.Space) := countablyTight_prod_pengWu
  exact ThinProductSigma.tight_of_prod ThinBridgeTree.carrier PengWu.Space

/-- `Meagre` is not sequential. -/
theorem meagre_not_sequential : ¬SequentialSpace Meagre :=
  (ThinProduct.limits _ _ ThinBridgeTree.notSeq ThinBridgeTree.notSD).1

/-- `Meagre` is not sequentially discrete. -/
theorem meagre_not_sequentiallyDiscrete : ¬SequentiallyDiscreteSpace Meagre :=
  (ThinProduct.limits _ _ ThinBridgeTree.notSeq ThinBridgeTree.notSD).2

/-- `Meagre` is meagre (not of second category). -/
theorem meagre_isMeagre : IsMeagre (univ : Set Meagre) :=
  PortProduct.meagre _ _ ThinBridgeTree.meagre

/-- `Meagre` has cardinality continuum. -/
theorem meagre_card : #Meagre = 𝔠 := by
  rw [PortProduct.size _ _ (ThinProduct.outside _ ThinBridgeTree.size) ThinBridgeTree.size]
  exact max_eq_right pengWu_card_le

/-! ### Second-category space: `ThinProduct.Rim (PengWu.Space ⊕ Unit)` (Row 8400) -/

/-- The Peng–Wu group with one isolated point adjoined. -/
abbrev PengWuPlus : Type := PengWu.Space ⊕ Unit

private theorem pengWuPlus_hereditary : HereditarilyLindelofSpace PengWuPlus := by
  let _ : HereditarilyLindelofSpace PengWu.Space := pengWu_hereditary
  refine ⟨fun S _ ↦ ?_⟩
  have hS : S = (Sum.inl '' (Sum.inl ⁻¹' S)) ∪ (Sum.inr '' (Sum.inr ⁻¹' S)) := by
    ext x
    cases x with
    | inl a => simp
    | inr u =>
      cases u
      constructor
      · intro h; exact Or.inr ⟨(), h, rfl⟩
      · rintro (⟨_, _, h⟩ | ⟨_, h, _⟩)
        · cases h
        · exact h
  rw [hS]
  exact ((HereditarilyLindelofSpace.isLindelof _).image continuous_inl).union
    ((to_countable _).isLindelof.image continuous_inr)

private theorem pengWuPlus_not_separable : ¬SeparableSpace PengWuPlus := by
  intro _
  have hopen : IsOpenEmbedding (Sum.inl : PengWu.Space → PengWuPlus) :=
    IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_inl Sum.inl_injective isOpenMap_inl
  have : SeparableSpace PengWu.Space := hopen.separableSpace
  exact PengWu.not_separable this

private theorem pengWuPlus_isolated : HasIsolatedPoint PengWuPlus :=
  ⟨Sum.inr (), by
    have : ({Sum.inr ()} : Set PengWuPlus) = range Sum.inr := by
      ext x; cases x <;> simp
    rw [this]; exact isOpen_range_inr⟩

private theorem pengWuPlus_card_le : #PengWuPlus ≤ 𝔠 := by
  rw [mk_sum, lift_id, lift_id, Cardinal.mk_eq_one Unit]
  exact (add_le_add pengWu_card_le (one_le_aleph0.trans aleph0_le_continuum)).trans_eq
    (add_eq_left aleph0_le_continuum le_rfl)

/-- The thin rim product over `PengWu.Space ⊕ Unit` (second category, Row 8400). -/
abbrev Baire : Type := ThinProduct.Rim PengWuPlus

instance : Nonempty Baire := ⟨PortProduct.glue _ _ (Classical.arbitrary _, Sum.inr ())⟩

instance : Nontrivial Baire := by
  have hnt : Nontrivial ThinRim.Thin := ThinProduct.nt _ ThinRim.size
  obtain ⟨a, b, hab⟩ := exists_pair_ne ThinRim.Thin
  exact ⟨⟨PortProduct.copy _ _ (Sum.inr ()) a, PortProduct.copy _ _ (Sum.inr ()) b,
    fun h ↦ hab (LeftInverse.injective (PortProduct.proj_copy _ _ _) h)⟩⟩

private theorem hl_rim_pengWuPlus : HereditarilyLindelofSpace (ThinRim.Thin × PengWuPlus) := by
  let _ : HereditarilyLindelofSpace PengWuPlus := pengWuPlus_hereditary
  have hPcnt : ThinRim.parents.Countable := by
    have hrim : rim.Countable := by
      have h : (fun z : Z ↦ z.val.1) '' rim ⊆ KnasterKuratowski.endpoints := by
        rintro _ ⟨z, hz, rfl⟩
        exact z.property.2.2.mpr ⟨0, Rat.cast_zero.trans (show z.val.2 = 0 from hz).symm⟩
      refine countable_of_injective_of_countable_image ?_
        (KnasterKuratowski.countable_endpoints.mono h)
      intro z hz y hy he
      exact Subtype.ext (Prod.ext he
        ((show z.val.2 = 0 from hz).trans (show y.val.2 = 0 from hy).symm))
    have : Countable ↥rim := hrim.to_subtype
    exact countable_range _
  refine hereditarilyLindelof_bridge_prod hPcnt
    (fun w hw z ↦ Or.inl (mem_iUnion₂.mpr ⟨w, hw, mem_range_self z⟩))
    (fun x ↦ by
      rcases x.property with hf | hb
      · obtain ⟨w, hw, z, hz⟩ := mem_iUnion₂.mp hf
        exact Or.inl ⟨w, hw, z, hz⟩
      · obtain ⟨b, hb⟩ := hb
        exact Or.inr ⟨b, hb.symm⟩)
    inferInstance

/-- `Baire` is T₁. -/
theorem baire_t1 : T1Space Baire :=
  PortProduct.t1 _ _ (ThinProduct.closed _)

/-- `Baire` is hereditarily Lindelöf. -/
theorem baire_hereditarilyLindelof : HereditarilyLindelofSpace Baire := by
  have := hl_rim_pengWuPlus
  exact hereditarilyLindelof_portProduct ThinRim.carrier

/-- `Baire` is normal (hence regular, Hausdorff, paracompact, perfectly normal). -/
theorem baire_normal : NormalSpace Baire := by
  have := hl_rim_pengWuPlus
  exact normal_portProduct_of_hereditarilyLindelof ThinRim.carrier

/-- `Baire` is biconnected. -/
theorem baire_biconnected : BiconnectedSpace Baire := by
  let _ : ZeroDimensionalSpace PengWu.Space := pengWu_zeroDim
  have : Nontrivial ThinRim.Thin := ThinProduct.nt _ ThinRim.size
  exact ThinProduct.bic ThinRim.carrier PengWuPlus

/-- `Baire` has no dispersion point. -/
theorem baire_not_dispersionPoint : ¬HasDispersionPoint Baire :=
  PortProduct.noPoint _ _ ThinRim.noPoint

/-- `Baire` has a countable dispersion set. -/
theorem baire_countableDispersionSet : HasCountableDispersionSet Baire := by
  let _ : ZeroDimensionalSpace PengWu.Space := pengWu_zeroDim
  exact ThinProduct.disp ThinRim.carrier PengWuPlus

/-- `Baire` is not separable. -/
theorem baire_not_separable : ¬SeparableSpace Baire :=
  fun h ↦ pengWuPlus_not_separable ((ThinProduct.sep ThinRim.carrier PengWuPlus
    ThinRim.size).mp h)

/-- `Baire` is countably tight. -/
theorem baire_countablyTight : CountablyTightSpace Baire := by
  have : CountablyTightSpace (ThinRim.Thin × PengWu.Space) := countablyTight_prod_pengWu
  have : CountablyTightSpace (ThinRim.Thin × Unit) :=
    countablyTightSpace_of_isInducing (Homeomorph.prodPUnit ThinRim.Thin).isInducing
  have : CountablyTightSpace (ThinRim.Thin × PengWuPlus) :=
    ThinProductSigma.countablyTight_prod_sum
  exact ThinProductSigma.tight_of_prod ThinRim.carrier PengWuPlus

/-- `Baire` is not sequential. -/
theorem baire_not_sequential : ¬SequentialSpace Baire :=
  (ThinProduct.limits _ _ ThinRim.notSeq ThinRim.notSD).1

/-- `Baire` is not sequentially discrete. -/
theorem baire_not_sequentiallyDiscrete : ¬SequentiallyDiscreteSpace Baire :=
  (ThinProduct.limits _ _ ThinRim.notSeq ThinRim.notSD).2

/-- `Baire` is of second category (not meagre). -/
theorem baire_not_meagre : ¬IsMeagre (univ : Set Baire) := by
  let _ : HasIsolatedPoint PengWuPlus := pengWuPlus_isolated
  exact ThinProduct.second ThinRim.carrier PengWuPlus ThinRim.size ThinRim.second

/-- `Baire` has cardinality continuum. -/
theorem baire_card : #Baire = 𝔠 := by
  rw [PortProduct.size _ _ (ThinProduct.outside _ ThinRim.size) ThinRim.size]
  exact max_eq_right pengWuPlus_card_le

end TopologyByExample.ThinProductPengWu
