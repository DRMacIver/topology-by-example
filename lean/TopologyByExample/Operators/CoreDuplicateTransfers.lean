/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import TopologyByExample.Operators.DuplicateKC
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase

/-!
# Core transfer theorems and counterexamples for the Alexandroff duplicate

Establishes preservation, reflection, and anti-transfer results for `AlexandroffDuplicate X`
across separation, connectedness, metrizability, tightness, dispersion, and covering properties,
together with counterexample witnesses for the non-transferring directions.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.AlexandroffDuplicate

variable {X : Type*} [TopologicalSpace X]

/-! ### Basic open blocks -/

private def block (U F : Set X) : Set (AlexandroffDuplicate X) :=
  (fst ⁻¹' U) \ (outer '' F)

private theorem isOpen_block {U F : Set X} (hu : IsOpen U) (hf : F.Finite) :
    IsOpen (block U F) := by
  apply (isOpen_fst_preimage hu).sdiff
  rw [← biUnion_of_singleton (outer '' F)]
  exact (hf.image outer).isClosed_biUnion
    (by rintro _ ⟨x, _, rfl⟩; exact (isClopen_singleton_outer x).1)

private theorem exists_block {W : Set (AlexandroffDuplicate X)} (hw : IsOpen W)
    {x : X} (hx : inner x ∈ W) :
    ∃ U F : Set X, IsOpen U ∧ x ∈ U ∧ F.Finite ∧ block U F ⊆ W := by
  change GenerateOpen (generators X) W at hw
  induction hw with
  | basic W h =>
    rcases h with (⟨U, hu, rfl⟩ | ⟨y, rfl⟩) | ⟨y, rfl⟩
    · exact ⟨U, ∅, hu, hx, finite_empty, sdiff_subset⟩
    · exact (inner_ne_outer x y hx).elim
    · exact ⟨univ, {y}, isOpen_univ, trivial, finite_singleton y, fun _ h he ↦
        h.2 ⟨y, rfl, (show _ = outer y from he).symm⟩⟩
  | univ => exact ⟨univ, ∅, isOpen_univ, trivial, finite_empty, subset_univ _⟩
  | inter A B _ _ ha hb =>
    obtain ⟨U, F, hu, hxu, hf, huA⟩ := ha hx.1
    obtain ⟨V, G, hv, hxv, hg, hvB⟩ := hb hx.2
    refine ⟨U ∩ V, F ∪ G, hu.inter hv, ⟨hxu, hxv⟩, hf.union hg, fun p hp ↦ ?_⟩
    exact ⟨huA ⟨hp.1.1, fun h ↦ hp.2 (image_mono subset_union_left h)⟩,
      hvB ⟨hp.1.2, fun h ↦ hp.2 (image_mono subset_union_right h)⟩⟩
  | sUnion S _ ih =>
    obtain ⟨W, hw, hx⟩ := hx
    obtain ⟨U, F, hu, hxu, hf, h⟩ := ih W hw hx
    exact ⟨U, F, hu, hxu, hf, h.trans (subset_sUnion_of_mem hw)⟩

private theorem subset_range_inner_of_isPreconnected {C : Set (AlexandroffDuplicate X)}
    (hC : IsPreconnected C) {x : X} (hx : inner x ∈ C) :
    C ⊆ range inner := by
  intro p hp
  induction p using induction with
  | inner y => exact ⟨y, rfl⟩
  | outer y =>
    have hcl : IsClopen ({outer y} : Set (AlexandroffDuplicate X)) := isClopen_singleton_outer y
    have hne : (C ∩ {outer y}).Nonempty := ⟨outer y, hp, rfl⟩
    have hsub : C ⊆ {outer y} := hC.subset_isClopen hcl hne
    exact (inner_ne_outer x y (hsub hx)).elim

/-! ### Metrizability, perfect normality, and σ-locally finite bases (reflection) -/

/-- Metrizability passes from the duplicate to the base space. -/
theorem metrizableSpace_of_duplicate (h : MetrizableSpace (AlexandroffDuplicate X)) :
    MetrizableSpace X :=
  innerEmbedding.metrizableSpace

/-- Complete metrizability passes from the duplicate to the base space. -/
theorem isCompletelyMetrizableSpace_of_duplicate
    (h : IsCompletelyMetrizableSpace (AlexandroffDuplicate X)) :
    IsCompletelyMetrizableSpace X :=
  closedInnerEmbedding.IsCompletelyMetrizableSpace

/-- Perfect normality passes from the duplicate to the base space. -/
theorem perfectlyNormalSpace_of_duplicate
    (h : PerfectlyNormalSpace (AlexandroffDuplicate X)) :
    PerfectlyNormalSpace X := by
  let : NormalSpace (AlexandroffDuplicate X) := h.toNormalSpace
  let : NormalSpace X := closedInnerEmbedding.normalSpace
  refine ⟨fun s hs ↦ ?_⟩
  have hcl : IsClosed (inner '' s) := closedInnerEmbedding.isClosedMap s hs
  have hgd : IsGδ (inner '' s) := h.closed_gdelta hcl
  have hpre : inner ⁻¹' (inner '' s) = s := preimage_image_eq s innerEmbedding.injective
  rw [← hpre]
  exact hgd.preimage continuous_inner

/-- Having a σ-locally finite base passes from the duplicate to the base space. -/
theorem sigmaLocallyFiniteBase_of_duplicate
    (h : SigmaLocallyFiniteBase (AlexandroffDuplicate X)) :
    SigmaLocallyFiniteBase X :=
  sigmaLocallyFiniteBase_of_isInducing innerEmbedding.isInducing

/-! ### Full T₄ and full normality (reflection) -/

/-- Full `T₄` passes from the duplicate to the base space. -/
theorem fullyT4Space_of_duplicate (h : FullyT4Space (AlexandroffDuplicate X)) :
    FullyT4Space X :=
  fullyT4Space_of_isClosedEmbedding closedInnerEmbedding

/-- Full normality passes from the duplicate to the base space. -/
theorem fullyNormalSpace_of_duplicate (h : FullyNormalSpace (AlexandroffDuplicate X)) :
    FullyNormalSpace X :=
  ⟨fullyT4Space_of_duplicate h.1, t1Space_iff.mp h.2⟩

/-! ### Extremal disconnectedness (reflection) -/

/-- Extremal disconnectedness passes from the duplicate to the base space. -/
theorem extremallyDisconnected_of_duplicate
    (h : ExtremallyDisconnected (AlexandroffDuplicate X)) :
    ExtremallyDisconnected X := by
  refine ⟨fun U hU ↦ ?_⟩
  have hW : IsOpen (closure (fst ⁻¹' U : Set (AlexandroffDuplicate X))) :=
    h.open_closure _ (isOpen_fst_preimage hU)
  have heq : inner ⁻¹' closure (fst ⁻¹' U : Set (AlexandroffDuplicate X)) = closure U := by
    ext x
    constructor
    · intro hx
      have h1 : fst (inner x) ∈ fst '' closure (fst ⁻¹' U) := mem_image_of_mem fst hx
      have h2 : fst '' closure (fst ⁻¹' U) ⊆ closure (fst '' (fst ⁻¹' U)) :=
        image_closure_subset_closure_image continuous_fst
      have h3 : closure (fst '' (fst ⁻¹' U)) ⊆ closure U :=
        closure_mono (image_preimage_subset fst U)
      exact h3 (h2 h1)
    · intro hx
      have h1 : inner x ∈ inner '' closure U := mem_image_of_mem inner hx
      have h2 : inner '' closure U ⊆ closure (inner '' U) :=
        image_closure_subset_closure_image continuous_inner
      have h3 : closure (inner '' U) ⊆ closure (fst ⁻¹' U) :=
        closure_mono (by rintro _ ⟨y, hy, rfl⟩; exact hy)
      exact h3 (h2 h1)
  rw [← heq]
  exact hW.preimage continuous_inner

/-! ### Local connectedness properties (reflection) -/

/-- Local connectedness passes from the duplicate to the base space. -/
theorem locallyConnectedSpace_of_duplicate
    (h : LocallyConnectedSpace (AlexandroffDuplicate X)) :
    LocallyConnectedSpace X := by
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun x U hU ↦ ?_
  obtain ⟨W, hWnhds, hWconn, hWU⟩ :=
    locallyConnectedSpace_iff_connected_subsets.mp h (inner x) (fst ⁻¹' U)
      (continuous_fst.continuousAt.preimage_mem_nhds hU)
  refine ⟨fst '' W, ?_, hWconn.image fst continuous_fst.continuousOn, image_subset_iff.mpr hWU⟩
  exact Filter.mem_of_superset (continuous_inner.continuousAt.preimage_mem_nhds hWnhds)
    fun z hz ↦ ⟨inner z, hz, rfl⟩

/-- Local path connectedness passes from the duplicate to the base space. -/
theorem locallyPathConnectedSpace_of_duplicate
    (h : LocallyPathConnectedSpace (AlexandroffDuplicate X)) :
    LocallyPathConnectedSpace X := by
  refine ⟨fun x ↦ ?_⟩
  rw [Filter.hasBasis_self]
  intro U hU
  obtain ⟨W, hWnhds, hWpc, hWU⟩ :=
    (Filter.hasBasis_self.mp (h.path_connected_basis (inner x))) (fst ⁻¹' U)
      (continuous_fst.continuousAt.preimage_mem_nhds hU)
  refine ⟨fst '' W, ?_, hWpc.image continuous_fst, image_subset_iff.mpr hWU⟩
  exact Filter.mem_of_superset (continuous_inner.continuousAt.preimage_mem_nhds hWnhds)
    fun z hz ↦ ⟨inner z, hz, rfl⟩

/-- Local injective path connectedness passes from the duplicate to the base space. -/
theorem locallyInjectivelyPathConnectedSpace_of_duplicate
    (h : LocallyInjectivelyPathConnectedSpace (AlexandroffDuplicate X)) :
    LocallyInjectivelyPathConnectedSpace X := by
  refine ⟨fun x U hU hxU ↦ ?_⟩
  obtain ⟨W, hW, hxW, hWU, hWarc⟩ :=
    h.exists_open (inner x) (fst ⁻¹' U) (isOpen_fst_preimage hU) hxU
  let : InjectivelyPathConnectedSpace W := hWarc
  let : Nonempty W := ⟨⟨inner x, hxW⟩⟩
  have hWpc : IsPreconnected W :=
    (isPathConnected_iff_pathConnectedSpace.mpr
      PathPreconnectedSpace.pathConnectedSpace).isConnected.isPreconnected
  have hsub : W ⊆ range inner := subset_range_inner_of_isPreconnected hWpc hxW
  refine ⟨inner ⁻¹' W, hW.preimage continuous_inner, hxW, fun y hy ↦ hWU hy, ?_⟩
  have hinv_mem : ∀ p : W, fst p.val ∈ inner ⁻¹' W := fun p ↦ by
    obtain ⟨z, hz⟩ := hsub p.property
    have hp : p.val = inner z := hz.symm
    simpa [hp] using p.property
  let e : (inner ⁻¹' W : Set X) ≃ₜ W :=
    { toFun := fun y ↦ ⟨inner y.val, y.property⟩
      invFun := fun p ↦ ⟨fst p.val, hinv_mem p⟩
      left_inv := fun y ↦ by ext; rfl
      right_inv := fun p ↦ by
        ext
        obtain ⟨z, hz⟩ := hsub p.property
        have hp : p.val = inner z := hz.symm
        simp [hp]
      continuous_toFun := (continuous_inner.comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := (continuous_fst.comp continuous_subtypeVal).subtype_mk hinv_mem }
  exact (Homeomorph.injectivelyPathConnectedSpace_iff e).mpr hWarc

/-! ### Countable tightness (iff) -/

/-- Countable tightness passes in both directions for the Alexandroff duplicate. -/
theorem countablyTightSpace_iff :
    CountablyTightSpace (AlexandroffDuplicate X) ↔ CountablyTightSpace X := by
  constructor
  · intro h
    refine ⟨fun A x hx ↦ ?_⟩
    have hx' : inner x ∈ closure (inner '' A) :=
      image_closure_subset_closure_image continuous_inner (mem_image_of_mem inner hx)
    obtain ⟨C, hCA, hCc, hxC⟩ := h.out (inner '' A) (inner x) hx'
    refine ⟨inner ⁻¹' C, fun y hy ↦ ?_, hCc.preimage innerEmbedding.injective, ?_⟩
    · obtain ⟨z, hzA, hzy⟩ := hCA hy
      exact (inner_inj.mp hzy) ▸ hzA
    · have h1 : fst (inner x) ∈ fst '' closure C := mem_image_of_mem fst hxC
      have h2 : fst '' closure C ⊆ closure (fst '' C) :=
        image_closure_subset_closure_image continuous_fst
      have h3 : fst '' C ⊆ inner ⁻¹' C := by
        rintro _ ⟨p, hpC, rfl⟩
        obtain ⟨z, _, rfl⟩ := hCA hpC
        simpa using hpC
      exact closure_mono h3 (h2 h1)
  · intro h
    classical
    refine ⟨fun S p hp ↦ ?_⟩
    induction p using induction with
    | outer x =>
      have hxS : outer x ∈ S := by
        rw [mem_closure_iff] at hp
        obtain ⟨q, hq1, hq2⟩ := hp {outer x} (isOpen_singleton_outer x) rfl
        exact (mem_singleton_iff.mp hq1) ▸ hq2
      exact ⟨{outer x}, singleton_subset_iff.mpr hxS, countable_singleton _,
        subset_closure (mem_singleton _)⟩
    | inner x =>
      by_cases hxi : x ∈ closure (inner ⁻¹' S)
      · obtain ⟨C, hCS, hCc, hxC⟩ := h.out (inner ⁻¹' S) x hxi
        refine ⟨inner '' C, image_subset_iff.mpr hCS, hCc.image _, ?_⟩
        exact image_closure_subset_closure_image continuous_inner (mem_image_of_mem inner hxC)
      · obtain ⟨U₀, hU₀, hxU₀, hU₀disj⟩ :
            ∃ U₀ : Set X, IsOpen U₀ ∧ x ∈ U₀ ∧ Disjoint U₀ (inner ⁻¹' S) := by
          rw [mem_closure_iff] at hxi
          push Not at hxi
          obtain ⟨U₀, hU₀, hxU₀, hempty⟩ := hxi
          exact ⟨U₀, hU₀, hxU₀, disjoint_iff_inter_eq_empty.mpr hempty⟩
        let B : Set X := outer ⁻¹' S
        have hB : ∀ F : Set X, F.Finite → x ∈ closure (B \ F) := by
          intro F hF
          rw [mem_closure_iff]
          intro U hU hxU
          have hblk : IsOpen (block (U ∩ U₀) F) := isOpen_block (hU.inter hU₀) hF
          have hmem : inner x ∈ block (U ∩ U₀) F := ⟨⟨hxU, hxU₀⟩, by simp⟩
          obtain ⟨q, hqblk, hqS⟩ := mem_closure_iff.mp hp _ hblk hmem
          induction q using induction with
          | inner y =>
            exact (Set.disjoint_left.mp hU₀disj hqblk.1.2 hqS).elim
          | outer y =>
            refine ⟨y, hqblk.1.1, hqS, fun hyF ↦ hqblk.2 ⟨y, hyF, rfl⟩⟩
        have hD : ∀ F : Set X, F.Finite → ∃ D ⊆ B \ F, D.Countable ∧ x ∈ closure D :=
          fun F hF ↦ h.out (B \ F) x (hB F hF)
        choose! D hDB hDc hxD using hD
        let step : Set X → Set X := fun A ↦
          A ∪ ⋃ F ∈ {F : Set X | F ⊆ A ∧ F.Finite}, D F
        let seq : ℕ → Set X := fun n ↦ step^[n] ∅
        have hseq_sub : ∀ n, seq n ⊆ B := by
          intro n
          induction n with
          | zero => exact empty_subset B
          | succ n ih =>
            rw [show seq (n + 1) = step (seq n) from Function.iterate_succ_apply' step n ∅]
            refine union_subset ih (iUnion₂_subset fun F hF ↦ ?_)
            exact (hDB F hF.2).trans sdiff_subset
        have hseq_cnt : ∀ n, (seq n).Countable := by
          intro n
          induction n with
          | zero => exact countable_empty
          | succ n ih =>
            rw [show seq (n + 1) = step (seq n) from Function.iterate_succ_apply' step n ∅]
            refine ih.union ?_
            have hfin_cnt : {F : Set X | F ⊆ seq n ∧ F.Finite}.Countable := by
              have hsub : {F : Set X | F ⊆ seq n ∧ F.Finite} ⊆
                  (fun s : Finset (seq n) ↦ (Subtype.val '' (s : Set (seq n)))) '' univ := by
                intro F ⟨hFA, hFf⟩
                refine ⟨hFf.toFinset.attach.map
                  ⟨fun a ↦ ⟨a.val, hFA (hFf.mem_toFinset.mp a.property)⟩,
                    fun a b hab ↦ Subtype.ext (Subtype.mk.inj hab)⟩,
                  mem_univ _, ?_⟩
                ext y
                simp only [mem_image, Finset.mem_coe, Finset.mem_map, Finset.mem_attach,
                  true_and, Subtype.exists]
                constructor
                · rintro ⟨w, _, ⟨z, hz, hze⟩, rfl⟩
                  have hzw : z = w := Subtype.mk.inj hze
                  exact hzw ▸ hFf.mem_toFinset.mp hz
                · intro hy
                  exact ⟨y, hFA hy, ⟨y, hFf.mem_toFinset.mpr hy, rfl⟩, rfl⟩
              let : Countable (seq n) := ih.to_subtype
              exact (countable_univ.image _).mono hsub
            exact hfin_cnt.biUnion fun F hF ↦ hDc F hF.2
        have hseq_mono : Monotone seq := monotone_nat_of_le_succ fun n ↦ by
          rw [show seq (n + 1) = step (seq n) from Function.iterate_succ_apply' step n ∅]
          exact subset_union_left
        let C : Set X := ⋃ n, seq n
        have hCB : C ⊆ B := iUnion_subset hseq_sub
        have hCc : C.Countable := countable_iUnion hseq_cnt
        refine ⟨outer '' C, image_subset_iff.mpr hCB, hCc.image _, ?_⟩
        rw [mem_closure_iff]
        intro W hW hxW
        obtain ⟨U, F, hU, hxU, hF, hblkW⟩ := exists_block hW hxW
        let F' : Set X := F ∩ C
        have hF'fin : F'.Finite := hF.subset inter_subset_left
        have hF'ex : ∃ n, F' ⊆ seq n := by
          have hmem : ∀ y ∈ F', ∃ n, y ∈ seq n := fun y hy ↦ mem_iUnion.mp hy.2
          choose idx hidx using hmem
          refine ⟨hF'fin.toFinset.sup (fun y ↦ if hy : y ∈ F' then idx y hy else 0),
            fun y hy ↦ hseq_mono ?_ (hidx y hy)⟩
          have hle := Finset.le_sup (f := fun y ↦ if hy : y ∈ F' then idx y hy else 0)
            (hF'fin.mem_toFinset.mpr hy)
          simpa [hy] using hle
        obtain ⟨n, hF'n⟩ := hF'ex
        have hDF'sub : D F' ⊆ C := by
          refine Subset.trans ?_ (subset_iUnion seq (n + 1))
          rw [show seq (n + 1) = step (seq n) from Function.iterate_succ_apply' step n ∅]
          exact subset_union_of_subset_right
            (subset_biUnion_of_mem (show F' ∈ {G : Set X | G ⊆ seq n ∧ G.Finite} from
              ⟨hF'n, hF'fin⟩)) _
        obtain ⟨y, hyU, hyD⟩ := mem_closure_iff.mp (hxD F' hF'fin) U hU hxU
        have hyC : y ∈ C := hDF'sub hyD
        have hyNotF : y ∉ F := fun hyF ↦ (hDB F' hF'fin hyD).2 ⟨hyF, hyC⟩
        refine ⟨outer y, hblkW ⟨hyU, fun h ↦ ?_⟩, mem_image_of_mem outer hyC⟩
        obtain ⟨z, hzF, hzy⟩ := h
        exact hyNotF (outer_inj.mp hzy ▸ hzF)

/-! ### Functionally Hausdorff (iff) -/

/-- Functional Hausdorffness passes in both directions for the Alexandroff duplicate. -/
theorem functionallyHausdorffSpace_iff :
    FunctionallyHausdorffSpace (AlexandroffDuplicate X) ↔ FunctionallyHausdorffSpace X := by
  constructor
  · intro h
    refine ⟨fun x y hxy ↦ ?_⟩
    obtain ⟨f, hf0, hf1⟩ := h.exists_continuousMap (inner x) (inner y) (mt inner_inj.mp hxy)
    exact ⟨f.comp ⟨inner, continuous_inner⟩, hf0, hf1⟩
  · intro h
    classical
    refine ⟨fun p q hpq ↦ ?_⟩
    induction p using induction with
    | outer x =>
      let f : AlexandroffDuplicate X → unitInterval :=
        fun r ↦ if r = outer x then 0 else 1
      have hf : Continuous f := by
        refine continuous_iff_isClosed.mpr fun s _ ↦ ?_
        by_cases h0 : (0 : unitInterval) ∈ s <;> by_cases h1 : (1 : unitInterval) ∈ s
        · convert isClosed_univ
          ext r; by_cases hr : r = outer x <;> simp [f, hr, h0, h1]
        · convert (isClopen_singleton_outer x).1
          ext r; by_cases hr : r = outer x <;> simp [f, hr, h0, h1]
        · convert (isClopen_singleton_outer x).2.isClosed_compl
          ext r; by_cases hr : r = outer x <;> simp [f, hr, h0, h1]
        · convert isClosed_empty
          ext r; by_cases hr : r = outer x <;> simp [f, hr, h0, h1]
      exact ⟨⟨f, hf⟩, by simp [f], by simp [f, hpq.symm]⟩
    | inner x =>
      induction q using induction with
      | outer y =>
        let f : AlexandroffDuplicate X → unitInterval :=
          fun r ↦ if r = outer y then 1 else 0
        have hf : Continuous f := by
          refine continuous_iff_isClosed.mpr fun s _ ↦ ?_
          by_cases h0 : (0 : unitInterval) ∈ s <;> by_cases h1 : (1 : unitInterval) ∈ s
          · convert isClosed_univ
            ext r; by_cases hr : r = outer y <;> simp [f, hr, h0, h1]
          · convert (isClopen_singleton_outer y).2.isClosed_compl
            ext r; by_cases hr : r = outer y <;> simp [f, hr, h0, h1]
          · convert (isClopen_singleton_outer y).1
            ext r; by_cases hr : r = outer y <;> simp [f, hr, h0, h1]
          · convert isClosed_empty
            ext r; by_cases hr : r = outer y <;> simp [f, hr, h0, h1]
        exact ⟨⟨f, hf⟩, by simp [f, hpq], by simp [f]⟩
      | inner y =>
        obtain ⟨f, hf0, hf1⟩ := h.exists_continuousMap x y (mt inner_inj.mpr hpq)
        exact ⟨f.comp ⟨fst, continuous_fst⟩, hf0, hf1⟩

/-! ### Countable dispersion set (iff) -/

/-- Having a countable dispersion set passes in both directions for the Alexandroff duplicate. -/
theorem hasCountableDispersionSet_iff :
    HasCountableDispersionSet (AlexandroffDuplicate X) ↔ HasCountableDispersionSet X := by
  constructor
  · intro h
    obtain ⟨S, hSc, hSt⟩ := h.exists_set
    refine ⟨inner ⁻¹' S, hSc.preimage innerEmbedding.injective, ?_⟩
    intro C hC hCconn
    have himg : inner '' C ⊆ Sᶜ := by
      rintro _ ⟨x, hx, rfl⟩
      exact hC hx
    have hsub : (inner '' C).Subsingleton :=
      hSt (inner '' C) himg (hCconn.image inner continuous_inner.continuousOn)
    intro x hx y hy
    exact innerEmbedding.injective (hsub (mem_image_of_mem inner hx) (mem_image_of_mem inner hy))
  · intro h
    obtain ⟨D, hDc, hDt⟩ := h.exists_set
    refine ⟨inner '' D, hDc.image _, ?_⟩
    intro C hC hCconn
    by_cases hne : C.Nonempty
    · obtain ⟨p, hp⟩ := hne
      induction p using induction with
      | outer x =>
        exact subsingleton_singleton.anti
          (hCconn.subset_isClopen (isClopen_singleton_outer x) ⟨outer x, hp, rfl⟩)
      | inner x =>
        have hsub : C ⊆ range inner := subset_range_inner_of_isPreconnected hCconn hp
        have hfsub : fst '' C ⊆ Dᶜ := by
          rintro _ ⟨q, hqC, rfl⟩ hqD
          obtain ⟨z, rfl⟩ := hsub hqC
          exact hC hqC ⟨z, hqD, rfl⟩
        have hfsing : (fst '' C).Subsingleton :=
          hDt (fst '' C) hfsub (hCconn.image fst continuous_fst.continuousOn)
        intro a ha b hb
        obtain ⟨y, rfl⟩ := hsub ha
        obtain ⟨z, rfl⟩ := hsub hb
        exact congrArg inner (hfsing (mem_image_of_mem fst ha) (mem_image_of_mem fst hb))
    · rw [not_nonempty_iff_eq_empty.mp hne]
      exact subsingleton_empty

/-! ### KC square (iff) -/

/-- Having a KC square passes in both directions for the Alexandroff duplicate. -/
theorem kcSquare_iff :
    KCSquare (AlexandroffDuplicate X) ↔ KCSquare X := by
  constructor
  · intro h
    rw [TopologyByExample.kcSquare_iff] at h ⊢
    intro K hK
    have ⟨hcl, ht2⟩ := h (inner '' K) (hK.image continuous_inner)
    refine ⟨?_, ?_⟩
    · simpa only [preimage_image_eq _ innerEmbedding.injective] using hcl.preimage continuous_inner
    · let f : K → (inner '' K : Set (AlexandroffDuplicate X)) :=
        fun x ↦ ⟨inner x.val, mem_image_of_mem inner x.property⟩
      have hf : Continuous f := (continuous_inner.comp continuous_subtypeVal).subtype_mk _
      have hinj : Function.Injective f := fun a b hab ↦
        Subtype.ext (inner_inj.mp (congrArg Subtype.val hab))
      exact T2Space.of_injective_continuous hinj hf
  · intro h
    have hKC : KCSpace (AlexandroffDuplicate X) :=
      kcSpace_iff.mpr (kcSpace_of_kcSquare (X := X))
    rw [TopologyByExample.kcSquare_iff] at h ⊢
    intro K hK
    refine ⟨hKC.isClosed_of_isCompact K hK, ?_⟩
    have hbaseT2 : T2Space (fst '' K : Set X) := (h (fst '' K) (hK.image continuous_fst)).2
    refine ⟨fun a b hab ↦ ?_⟩
    rcases a with ⟨p, hp⟩
    rcases b with ⟨q, hq⟩
    have hpq : p ≠ q := fun heq ↦ hab (Subtype.ext heq)
    induction p using induction with
    | outer x =>
      refine ⟨Subtype.val ⁻¹' {outer x}, Subtype.val ⁻¹' {outer x}ᶜ,
        (isOpen_singleton_outer x).preimage continuous_subtypeVal,
        (isOpen_compl_singleton_outer x).preimage continuous_subtypeVal,
        rfl, hpq.symm, disjoint_compl_right.preimage _⟩
    | inner x =>
      induction q using induction with
      | outer y =>
        refine ⟨Subtype.val ⁻¹' {outer y}ᶜ, Subtype.val ⁻¹' {outer y},
          (isOpen_compl_singleton_outer y).preimage continuous_subtypeVal,
          (isOpen_singleton_outer y).preimage continuous_subtypeVal,
          hpq, rfl, disjoint_compl_left.preimage _⟩
      | inner y =>
        have hxy : (⟨x, ⟨inner x, hp, rfl⟩⟩ : (fst '' K : Set X)) ≠
            ⟨y, ⟨inner y, hq, rfl⟩⟩ := fun heq ↦ hpq (congrArg inner (congrArg Subtype.val heq))
        obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hxy
        let g : K → (fst '' K : Set X) := fun r ↦ ⟨fst r.val, mem_image_of_mem fst r.property⟩
        have hg : Continuous g := (continuous_fst.comp continuous_subtypeVal).subtype_mk _
        exact ⟨g ⁻¹' U, g ⁻¹' V, hU.preimage hg, hV.preimage hg, hxU, hyV, hUV.preimage g⟩

/-! ### Semiregularity (preservation) -/

/-- Semiregularity passes from the base space to its Alexandroff duplicate. -/
theorem semiregularSpace_of_base (h : SemiregularSpace X) :
    SemiregularSpace (AlexandroffDuplicate X) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds ?_ ?_⟩
  · intro W hW
    rw [← hW]
    exact isOpen_interior
  · intro p W hp hW
    induction p using induction with
    | outer x =>
      refine ⟨{outer x}, ?_, rfl, singleton_subset_iff.mpr hp⟩
      change interior (closure ({outer x} : Set (AlexandroffDuplicate X))) = {outer x}
      rw [(isClopen_singleton_outer x).1.closure_eq, (isClopen_singleton_outer x).2.interior_eq]
    | inner x =>
      obtain ⟨U, F, hU, hxU, hF, hblk⟩ := exists_block hW hp
      obtain ⟨V, hVreg, hxV, hVU⟩ := h.isTopologicalBasis.exists_subset_of_mem_open hxU hU
      have hVo : IsOpen V := by rw [← hVreg]; exact isOpen_interior
      refine ⟨block V F, ?_, ⟨hxV, by simp⟩,
        (sdiff_subset_sdiff (preimage_mono hVU) subset_rfl).trans hblk⟩
      refine Subset.antisymm ?_ (interior_maximal subset_closure (isOpen_block hVo hF))
      intro q hq
      induction q using induction with
      | outer y =>
        have hcl : outer y ∈ closure (block V F) := interior_subset hq
        obtain ⟨r, hr1, hr2⟩ := mem_closure_iff.mp hcl {outer y} (isOpen_singleton_outer y) rfl
        exact (mem_singleton_iff.mp hr1) ▸ hr2
      | inner y =>
        have hO : IsOpen (inner ⁻¹' interior (closure (block V F))) :=
          isOpen_interior.preimage continuous_inner
        have hOsub : inner ⁻¹' interior (closure (block V F)) ⊆ closure V := by
          intro z hz
          have hcl : inner z ∈ closure (block V F) := interior_subset hz
          have h1 : fst (inner z) ∈ fst '' closure (block V F) := mem_image_of_mem fst hcl
          have h2 : fst '' closure (block V F) ⊆ closure (fst '' block V F) :=
            image_closure_subset_closure_image continuous_fst
          have h3 : fst '' block V F ⊆ V := by
            rintro _ ⟨r, hr, rfl⟩
            exact hr.1
          exact closure_mono h3 (h2 h1)
        have hyV : y ∈ V := by
          rw [← hVreg]
          exact interior_maximal hOsub hO hq
        exact ⟨hyV, by simp⟩

/-! ### Total disconnectedness and total path disconnectedness (iff) -/

/-- Total disconnectedness passes in both directions for the Alexandroff duplicate. -/
theorem totallyDisconnectedSpace_iff :
    TotallyDisconnectedSpace (AlexandroffDuplicate X) ↔ TotallyDisconnectedSpace X := by
  constructor
  · intro h
    refine ⟨fun C _ hC ↦ ?_⟩
    have hsub : (inner '' C).Subsingleton :=
      h.isTotallyDisconnected_univ _ (subset_univ _) (hC.image inner continuous_inner.continuousOn)
    intro x hx y hy
    exact innerEmbedding.injective (hsub (mem_image_of_mem inner hx) (mem_image_of_mem inner hy))
  · intro h
    refine ⟨fun C _ hC ↦ ?_⟩
    by_cases hne : C.Nonempty
    · obtain ⟨p, hp⟩ := hne
      induction p using induction with
      | outer x =>
        exact subsingleton_singleton.anti
          (hC.subset_isClopen (isClopen_singleton_outer x) ⟨outer x, hp, rfl⟩)
      | inner x =>
        have hsub : C ⊆ range inner := subset_range_inner_of_isPreconnected hC hp
        have hfsing : (fst '' C).Subsingleton :=
          h.isTotallyDisconnected_univ _ (subset_univ _) (hC.image fst continuous_fst.continuousOn)
        intro a ha b hb
        obtain ⟨y, rfl⟩ := hsub ha
        obtain ⟨z, rfl⟩ := hsub hb
        exact congrArg inner (hfsing (mem_image_of_mem fst ha) (mem_image_of_mem fst hb))
    · rw [not_nonempty_iff_eq_empty.mp hne]
      exact subsingleton_empty

/-- Total path disconnectedness passes in both directions for the Alexandroff duplicate. -/
theorem totallyPathDisconnectedSpace_iff :
    TotallyPathDisconnectedSpace (AlexandroffDuplicate X) ↔ TotallyPathDisconnectedSpace X := by
  constructor
  · intro h
    refine ⟨fun x y hxy ↦ ?_⟩
    exact inner_inj.mp (h.eq_of_joined (inner x) (inner y) (hxy.map continuous_inner))
  · intro h
    refine ⟨fun p q hpq ↦ ?_⟩
    obtain ⟨γ⟩ := hpq
    have hC : IsPreconnected (range γ) := by
      simpa [image_univ] using isPreconnected_univ.image γ γ.continuous.continuousOn
    induction p using induction with
    | outer x =>
      have hsub : range γ ⊆ {outer x} :=
        hC.subset_isClopen (isClopen_singleton_outer x) ⟨outer x, ⟨0, γ.source⟩, rfl⟩
      exact (hsub ⟨1, γ.target⟩).symm
    | inner x =>
      have hsub : range γ ⊆ range inner :=
        subset_range_inner_of_isPreconnected hC ⟨0, γ.source⟩
      obtain ⟨y, hy⟩ := hsub ⟨1, γ.target⟩
      have hq : q = inner y := hy.symm
      subst hq
      have hxy : Joined x y := ⟨γ.map continuous_fst⟩
      exact congrArg inner (h.eq_of_joined x y hxy)

/-! ### Ultraconnectedness (anti-transfer) -/

/-- No Alexandroff duplicate of a nonempty space is ultraconnected. -/
theorem not_ultraconnectedSpace [Nonempty X] :
    ¬ UltraconnectedSpace (AlexandroffDuplicate X) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨p, hp1, hp2⟩ := h.closure_inter_closure_nonempty (inner x) (outer x)
  have hout : closure ({outer x} : Set (AlexandroffDuplicate X)) = {outer x} :=
    (isClopen_singleton_outer x).1.closure_eq
  rw [hout, mem_singleton_iff] at hp2
  subst hp2
  have hcl : closure ({inner x} : Set (AlexandroffDuplicate X)) ⊆ {outer x}ᶜ :=
    closure_minimal (singleton_subset_iff.mpr (inner_ne_outer x x))
      (isClopen_singleton_outer x).2.isClosed_compl
  exact hcl hp1 rfl

/-! ### Urysohn (`T25Space`) and zero-dimensionality (iff) -/

/-- Being Urysohn (`T25Space`) passes in both directions for the Alexandroff duplicate. -/
theorem t25Space_iff :
    T25Space (AlexandroffDuplicate X) ↔ T25Space X := by
  constructor
  · intro h
    refine ⟨fun x y hxy ↦ ?_⟩
    obtain ⟨U, hU, V, hV, hUV⟩ := exists_nhds_disjoint_closure (mt inner_inj.mp hxy)
    rw [(𝓝 x).basis_sets.lift'_closure.disjoint_iff (𝓝 y).basis_sets.lift'_closure]
    refine ⟨inner ⁻¹' U, continuous_inner.continuousAt.preimage_mem_nhds hU,
      inner ⁻¹' V, continuous_inner.continuousAt.preimage_mem_nhds hV, ?_⟩
    rw [Set.disjoint_left]
    intro z hzU hzV
    have h1 : inner z ∈ closure U :=
      (closure_mono (image_preimage_subset inner U))
        (image_closure_subset_closure_image continuous_inner (mem_image_of_mem inner hzU))
    have h2 : inner z ∈ closure V :=
      (closure_mono (image_preimage_subset inner V))
        (image_closure_subset_closure_image continuous_inner (mem_image_of_mem inner hzV))
    exact Set.disjoint_left.mp hUV h1 h2
  · intro h
    refine ⟨fun p q hpq ↦ ?_⟩
    rw [(𝓝 p).basis_sets.lift'_closure.disjoint_iff (𝓝 q).basis_sets.lift'_closure]
    induction p using induction with
    | outer x =>
      refine ⟨{outer x}, (isOpen_singleton_outer x).mem_nhds rfl,
        {outer x}ᶜ, (isOpen_compl_singleton_outer x).mem_nhds hpq.symm, ?_⟩
      simp only [id_eq]
      rw [(isClopen_singleton_outer x).1.closure_eq,
        (isClopen_singleton_outer x).2.isClosed_compl.closure_eq]
      exact disjoint_compl_right
    | inner x =>
      induction q using induction with
      | outer y =>
        refine ⟨{outer y}ᶜ, (isOpen_compl_singleton_outer y).mem_nhds hpq,
          {outer y}, (isOpen_singleton_outer y).mem_nhds rfl, ?_⟩
        simp only [id_eq]
        rw [(isClopen_singleton_outer y).2.isClosed_compl.closure_eq,
          (isClopen_singleton_outer y).1.closure_eq]
        exact disjoint_compl_left
      | inner y =>
        obtain ⟨U, hU, V, hV, hUV⟩ := exists_nhds_disjoint_closure (mt inner_inj.mpr hpq)
        refine ⟨fst ⁻¹' U, continuous_fst.continuousAt.preimage_mem_nhds hU,
          fst ⁻¹' V, continuous_fst.continuousAt.preimage_mem_nhds hV, ?_⟩
        exact (hUV.preimage fst).mono (continuous_fst.closure_preimage_subset U)
          (continuous_fst.closure_preimage_subset V)

/-- Zero-dimensionality passes in both directions for the Alexandroff duplicate. -/
theorem zeroDimensionalSpace_iff :
    ZeroDimensionalSpace (AlexandroffDuplicate X) ↔ ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen,
    zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  constructor
  · intro h
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hcl ↦ hcl.2) fun x U hxU hU ↦ ?_
    obtain ⟨W, hWcl, hxW, hWU⟩ :=
      h.exists_subset_of_mem_open (show inner x ∈ fst ⁻¹' U from hxU) (isOpen_fst_preimage hU)
    exact ⟨inner ⁻¹' W, hWcl.preimage continuous_inner, hxW, fun y hy ↦ hWU hy⟩
  · intro h
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hcl ↦ hcl.2) fun p W hp hW ↦ ?_
    induction p using induction with
    | outer x =>
      exact ⟨{outer x}, isClopen_singleton_outer x, rfl, singleton_subset_iff.mpr hp⟩
    | inner x =>
      obtain ⟨U, F, hU, hxU, hF, hblk⟩ := exists_block hW hp
      obtain ⟨V, hVcl, hxV, hVU⟩ := h.exists_subset_of_mem_open hxU hU
      have hopenF : IsOpen (outer '' F) := by
        rw [← biUnion_of_singleton (outer '' F)]
        exact isOpen_biUnion fun _ ⟨y, _, hy⟩ ↦ hy ▸ isOpen_singleton_outer y
      have hcl : IsClopen (block V F) :=
        ⟨(hVcl.1.preimage continuous_fst).sdiff hopenF, isOpen_block hVcl.2 hF⟩
      exact ⟨block V F, hcl, ⟨hxV, by simp⟩,
        (sdiff_subset_sdiff (preimage_mono hVU) subset_rfl).trans hblk⟩

/-! ### Counterexamples for non-transferring directions -/

/-- The Alexandroff duplicate of the cofinite topology on `ℕ` is not extremally disconnected. -/
theorem not_extremallyDisconnected_cofiniteNat :
    ¬ ExtremallyDisconnected (AlexandroffDuplicate (CofiniteTopology ℕ)) := by
  intro h
  let E : Set (CofiniteTopology ℕ) := {n | Even (CofiniteTopology.of.symm n)}
  let U : Set (AlexandroffDuplicate (CofiniteTopology ℕ)) := outer '' E
  have hUo : IsOpen U := by
    rw [← biUnion_of_singleton U]
    exact isOpen_biUnion fun _ ⟨n, _, hn⟩ ↦ hn ▸ isOpen_singleton_outer n
  have hcl_open : IsOpen (closure U) := h.open_closure U hUo
  have h0cl : inner (CofiniteTopology.of 0) ∈ closure U := by
    rw [mem_closure_iff]
    intro W hW h0W
    obtain ⟨V, F, hVo, h0V, hF, hblk⟩ := exists_block hW h0W
    have hVfin : Vᶜ.Finite := (CofiniteTopology.isOpen_iff.mp hVo) ⟨_, h0V⟩
    have hEvInf : E.Infinite :=
      Set.infinite_of_injective_forall_mem (f := fun k : ℕ ↦ CofiniteTopology.of (2 * k))
        (fun a b hab ↦ by
          have := congrArg CofiniteTopology.of.symm hab
          simp only [Equiv.symm_apply_apply] at this
          omega)
        (fun k ↦ ⟨k, by simp [two_mul]⟩)
    obtain ⟨n, hnE, hnNot⟩ := (hEvInf.sdiff (hVfin.union hF)).nonempty
    have hnV : n ∈ V := by_contra fun hnv ↦ hnNot (Or.inl hnv)
    have hnF : n ∉ F := fun hnf ↦ hnNot (Or.inr hnf)
    exact ⟨outer n, hblk ⟨hnV, fun ⟨m, hmF, hmn⟩ ↦ hnF (outer_inj.mp hmn ▸ hmF)⟩,
      mem_image_of_mem outer hnE⟩
  obtain ⟨V, F, hVo, h0V, hF, hblk⟩ := exists_block hcl_open h0cl
  have hVfin : Vᶜ.Finite := (CofiniteTopology.isOpen_iff.mp hVo) ⟨_, h0V⟩
  have hOddInf : Eᶜ.Infinite :=
    Set.infinite_of_injective_forall_mem (f := fun k : ℕ ↦ CofiniteTopology.of (2 * k + 1))
      (fun a b hab ↦ by
        have := congrArg CofiniteTopology.of.symm hab
        simp only [Equiv.symm_apply_apply] at this
        omega)
      (fun k ⟨m, hm⟩ ↦ by
        have : 2 * k + 1 = m + m := by simpa using hm
        omega)
  obtain ⟨n, hnOdd, hnNot⟩ := (hOddInf.sdiff (hVfin.union hF)).nonempty
  have hnV : n ∈ V := by_contra fun hnv ↦ hnNot (Or.inl hnv)
  have hnF : n ∉ F := fun hnf ↦ hnNot (Or.inr hnf)
  have hmem : outer n ∈ closure U :=
    hblk ⟨hnV, fun ⟨m, hmF, hmn⟩ ↦ hnF (outer_inj.mp hmn ▸ hmF)⟩
  obtain ⟨r, hr1, hr2⟩ := mem_closure_iff.mp hmem {outer n} (isOpen_singleton_outer n) rfl
  rw [mem_singleton_iff.mp hr1] at hr2
  obtain ⟨m, hmE, hmn⟩ := hr2
  exact hnOdd (outer_inj.mp hmn ▸ hmE)

/-- The Alexandroff duplicate of the indiscrete real line is not first countable. -/
theorem not_firstCountableTopology_indiscreteReal :
    ¬ FirstCountableTopology (AlexandroffDuplicate (WithTopology ℝ ⊤)) := by
  intro h
  let x₀ : WithTopology ℝ ⊤ := (WithTopology.equiv ℝ ⊤).symm (0 : ℝ)
  let : (𝓝 (inner x₀)).IsCountablyGenerated := h.nhds_generated_countable (inner x₀)
  obtain ⟨b, hb⟩ := Filter.exists_antitone_basis (𝓝 (inner x₀))
  have hF : ∀ n, ∃ F : Set (WithTopology ℝ ⊤), F.Finite ∧ block univ F ⊆ b n := by
    intro n
    obtain ⟨W, hWb, hWo, h0W⟩ := mem_nhds_iff.mp (hb.mem_iff.mpr ⟨n, Subset.rfl⟩)
    obtain ⟨U, F, hUo, h0U, hF, hblk⟩ := exists_block hWo h0W
    have hUuniv : U = univ := by
      have hUo' : @IsOpen ℝ ⊤ ((WithTopology.equiv ℝ ⊤).symm ⁻¹' U) :=
        (WithTopology.isOpen_iff (t := ⊤)).mp hUo
      rcases (TopologicalSpace.isOpen_top_iff _).mp hUo' with hE | hU
      · have : (0 : ℝ) ∈ (WithTopology.equiv ℝ ⊤).symm ⁻¹' U := h0U
        rw [hE] at this
        exact this.elim
      · ext z
        simp only [mem_univ, iff_true]
        have : WithTopology.equiv ℝ ⊤ z ∈ (WithTopology.equiv ℝ ⊤).symm ⁻¹' U :=
          hU ▸ mem_univ _
        exact (Equiv.symm_apply_apply (WithTopology.equiv ℝ ⊤) z) ▸ this
    exact ⟨F, hF, hUuniv ▸ hblk.trans hWb⟩
  choose F hFfin hFsub using hF
  have hcnt : (⋃ n, F n).Countable := countable_iUnion fun n ↦ (hFfin n).countable
  have hunc : ¬ (univ : Set (WithTopology ℝ ⊤)).Countable := by
    intro hc
    have hct : Countable (WithTopology ℝ ⊤) := countable_univ_iff.mp hc
    exact Cardinal.not_countable_real
      (countable_univ_iff.mpr (WithTopology.equiv ℝ ⊤).symm.injective.countable)
  obtain ⟨y, _, hy⟩ := Set.not_subset.mp fun hsub ↦ hunc (hcnt.mono hsub)
  have hnhd : ({outer y}ᶜ : Set (AlexandroffDuplicate (WithTopology ℝ ⊤))) ∈ 𝓝 (inner x₀) :=
    (isOpen_compl_singleton_outer y).mem_nhds (inner_ne_outer _ _)
  obtain ⟨n, hn⟩ := hb.mem_iff.mp hnhd
  have hout : outer y ∈ block univ (F n) :=
    ⟨trivial, fun ⟨z, hzF, hzy⟩ ↦ hy (mem_iUnion.mpr ⟨n, outer_inj.mp hzy ▸ hzF⟩)⟩
  exact hn (hFsub n hout) rfl

private theorem isRegularOpen_block_of_infinite_diff {B F : Set X} (hBo : IsOpen B) (hF : F.Finite)
    (hinf : ∀ y ∉ B, ∀ O : Set X, IsOpen O → y ∈ O → (O \ B).Infinite) :
    interior (closure (block B F)) = block B F := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure (isOpen_block hBo hF))
  intro p hp
  induction p using induction with
  | outer y =>
    obtain ⟨r, hr1, hr2⟩ :=
      mem_closure_iff.mp (interior_subset hp) {outer y} (isOpen_singleton_outer y) rfl
    exact (mem_singleton_iff.mp hr1) ▸ hr2
  | inner y =>
    by_contra hy
    have hyB : y ∉ B := fun hyB ↦ hy ⟨hyB, by simp⟩
    obtain ⟨O, G, hOo, hyO, hG, hblk⟩ := exists_block isOpen_interior hp
    obtain ⟨z, ⟨hzO, hzB⟩, hzG⟩ := ((hinf y hyB O hOo hyO).sdiff hG).nonempty
    have hcl : outer z ∈ closure (block B F) :=
      interior_subset (hblk ⟨hzO, fun ⟨w, hwG, hwz⟩ ↦ hzG (outer_inj.mp hwz ▸ hwG)⟩)
    obtain ⟨r, hr1, hr2⟩ := mem_closure_iff.mp hcl {outer z} (isOpen_singleton_outer z) rfl
    rw [mem_singleton_iff.mp hr1] at hr2
    exact hzB hr2.1

/-- The Alexandroff duplicate of the indiscrete irrational extension of `ℝ` is semiregular,
even though the base space is not. -/
theorem semiregularSpace_indiscreteIrrationalExtension :
    SemiregularSpace (AlexandroffDuplicate IndiscreteIrrationalExtension) := by
  let D : Set ℝ := {x : ℝ | Irrational x}
  have hDdense : Dense D := dense_irrational
  have hDcdense : Dense Dᶜ := by
    have : Dᶜ = range (Rat.cast : ℚ → ℝ) := by
      ext x
      simp [D, Irrational]
    rw [this]
    exact Rat.denseRange_cast
  have hinf_dense : ∀ {S : Set ℝ}, Dense S → ∀ {a b : ℝ}, a < b → (S ∩ Ioo a b).Infinite := by
    intro S hS a b hab hfin
    have hopen : IsOpen (Ioo a b \ (S ∩ Ioo a b)) := isOpen_Ioo.sdiff hfin.isClosed
    have hne : (Ioo a b \ (S ∩ Ioo a b)).Nonempty := by
      by_contra hempty
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hempty
      exact (Set.Ioo_infinite hab) (hfin.subset hempty)
    obtain ⟨x, hx1, hx2⟩ := hS.inter_open_nonempty _ hopen hne
    exact hx1.2 ⟨hx2, hx1.1⟩
  have hpre_inf : ∀ {S : Set ℝ}, S.Infinite →
      (IndiscreteExtension.toReal ⁻¹' S : Set IndiscreteIrrationalExtension).Infinite :=
    fun hS ↦ hS.preimage (fun x _ ↦ IndiscreteExtension.toReal.surjective x)
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ by rw [← h]; exact isOpen_interior) ?_⟩
  intro p W hp hW
  induction p using induction with
  | outer x =>
    refine ⟨{outer x}, ?_, rfl, singleton_subset_iff.mpr hp⟩
    change interior (closure ({outer x} :
        Set (AlexandroffDuplicate IndiscreteIrrationalExtension))) = {outer x}
    rw [(isClopen_singleton_outer x).1.closure_eq, (isClopen_singleton_outer x).2.interior_eq]
  | inner x =>
    obtain ⟨U, F, hUo, hxU, hF, hblk⟩ := exists_block hW hp
    by_cases hxD : IndiscreteExtension.toReal x ∈ D
    · obtain ⟨V, hVnhd, hVU⟩ := IndiscreteExtension.exists_subset_of_mem_nhds (hUo.mem_nhds hxU)
      obtain ⟨a, b, hab_mem, hab_sub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hVnhd
      let B : Set IndiscreteIrrationalExtension :=
        IndiscreteExtension.toReal ⁻¹' (D ∩ Ioo a b)
      have hBo : IsOpen B := IndiscreteExtension.isOpen_preimage_inter isOpen_Ioo
      have hBsub : B ⊆ U := fun z hz ↦ hVU ⟨hz.1, hab_sub hz.2⟩
      refine ⟨block B F, isRegularOpen_block_of_infinite_diff hBo hF ?_,
        ⟨⟨hxD, hab_mem⟩, by simp⟩,
        (sdiff_subset_sdiff (preimage_mono hBsub) subset_rfl).trans hblk⟩
      intro y hyB O hOo hyO
      by_cases hyIoo : IndiscreteExtension.toReal y ∈ Ioo a b
      · have hyNotD : IndiscreteExtension.toReal y ∉ D := fun h ↦ hyB ⟨h, hyIoo⟩
        have hnhd : O ∈ @nhds IndiscreteIrrationalExtension
            (induced IndiscreteExtension.toReal inferInstance) y := by
          have h1 : O ∈ 𝓝 y := hOo.mem_nhds hyO
          have h2 : 𝓝 y = @nhds IndiscreteIrrationalExtension
              (induced IndiscreteExtension.toReal inferInstance) y ⊓
              @nhds IndiscreteIrrationalExtension
                (generateFrom {IndiscreteExtension.toReal ⁻¹' D}) y :=
            nhds_inf (t₁ := induced IndiscreteExtension.toReal inferInstance)
              (t₂ := generateFrom {IndiscreteExtension.toReal ⁻¹' D})
          have h3 : @nhds IndiscreteIrrationalExtension
              (generateFrom {IndiscreteExtension.toReal ⁻¹' D}) y = ⊤ := by
            rw [nhds_generateFrom]
            refine iInf₂_eq_top.mpr fun s ⟨hys, hs⟩ ↦ ?_
            rw [mem_singleton_iff.mp hs] at hys
            exact (hyNotD hys).elim
          rw [h2, h3, inf_top_eq] at h1
          exact h1
        rw [nhds_induced] at hnhd
        obtain ⟨V', hV'nhd, hV'O⟩ := mem_comap.mp hnhd
        obtain ⟨c, d, hcd_mem, hcd_sub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hV'nhd
        have hcd : c < d := lt_trans hcd_mem.1 hcd_mem.2
        have hsub : IndiscreteExtension.toReal ⁻¹' (Dᶜ ∩ Ioo c d) ⊆ O \ B := by
          intro z ⟨hzDc, hzIoo⟩
          exact ⟨hV'O (hcd_sub hzIoo), fun hzB ↦ hzDc hzB.1⟩
        exact (hpre_inf (hinf_dense hDcdense hcd)).mono hsub
      · obtain ⟨V', hV'nhd, hV'O⟩ :=
          IndiscreteExtension.exists_subset_of_mem_nhds (hOo.mem_nhds hyO)
        obtain ⟨c, d, hcd_mem, hcd_sub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hV'nhd
        have hle : IndiscreteExtension.toReal y ≤ a ∨ b ≤ IndiscreteExtension.toReal y := by
          simp only [mem_Ioo, not_and_or, not_lt] at hyIoo
          exact hyIoo
        rcases hle with hya | hby
        · have hsub : IndiscreteExtension.toReal ⁻¹' (D ∩ Ioo c (IndiscreteExtension.toReal y)) ⊆
              O \ B := by
            intro z ⟨hzD, hzIoo⟩
            exact ⟨hV'O ⟨hzD, hcd_sub ⟨hzIoo.1, lt_trans hzIoo.2 hcd_mem.2⟩⟩,
              fun hzB ↦ not_lt.mpr hya (lt_trans hzB.2.1 hzIoo.2)⟩
          exact (hpre_inf (hinf_dense hDdense hcd_mem.1)).mono hsub
        · have hsub : IndiscreteExtension.toReal ⁻¹' (D ∩ Ioo (IndiscreteExtension.toReal y) d) ⊆
              O \ B := by
            intro z ⟨hzD, hzIoo⟩
            exact ⟨hV'O ⟨hzD, hcd_sub ⟨lt_trans hcd_mem.1 hzIoo.1, hzIoo.2⟩⟩,
              fun hzB ↦ not_lt.mpr hby (lt_trans hzIoo.1 hzB.2.2)⟩
          exact (hpre_inf (hinf_dense hDdense hcd_mem.2)).mono hsub
    · have hnhd : U ∈ @nhds IndiscreteIrrationalExtension
          (induced IndiscreteExtension.toReal inferInstance) x := by
        have h1 : U ∈ 𝓝 x := hUo.mem_nhds hxU
        have h2 : 𝓝 x = @nhds IndiscreteIrrationalExtension
            (induced IndiscreteExtension.toReal inferInstance) x ⊓
            @nhds IndiscreteIrrationalExtension
              (generateFrom {IndiscreteExtension.toReal ⁻¹' D}) x :=
          nhds_inf (t₁ := induced IndiscreteExtension.toReal inferInstance)
            (t₂ := generateFrom {IndiscreteExtension.toReal ⁻¹' D})
        have h3 : @nhds IndiscreteIrrationalExtension
            (generateFrom {IndiscreteExtension.toReal ⁻¹' D}) x = ⊤ := by
          rw [nhds_generateFrom]
          refine iInf₂_eq_top.mpr fun s ⟨hxs, hs⟩ ↦ ?_
          rw [mem_singleton_iff.mp hs] at hxs
          exact (hxD hxs).elim
        rw [h2, h3, inf_top_eq] at h1
        exact h1
      rw [nhds_induced] at hnhd
      obtain ⟨V, hVnhd, hVU⟩ := mem_comap.mp hnhd
      obtain ⟨a, b, hab_mem, hab_sub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hVnhd
      let B : Set IndiscreteIrrationalExtension := IndiscreteExtension.toReal ⁻¹' Ioo a b
      have hBo : IsOpen B := isOpen_Ioo.preimage IndiscreteExtension.continuous_toReal
      have hBsub : B ⊆ U := fun z hz ↦ hVU (hab_sub hz)
      refine ⟨block B F, isRegularOpen_block_of_infinite_diff hBo hF ?_,
        ⟨hab_mem, by simp⟩,
        (sdiff_subset_sdiff (preimage_mono hBsub) subset_rfl).trans hblk⟩
      intro y hyB O hOo hyO
      obtain ⟨V', hV'nhd, hV'O⟩ :=
        IndiscreteExtension.exists_subset_of_mem_nhds (hOo.mem_nhds hyO)
      obtain ⟨c, d, hcd_mem, hcd_sub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hV'nhd
      have hle : IndiscreteExtension.toReal y ≤ a ∨ b ≤ IndiscreteExtension.toReal y := by
        simp only [B, mem_preimage, mem_Ioo, not_and_or, not_lt] at hyB
        exact hyB
      rcases hle with hya | hby
      · have hsub : IndiscreteExtension.toReal ⁻¹' (D ∩ Ioo c (IndiscreteExtension.toReal y)) ⊆
            O \ B := by
          intro z ⟨hzD, hzIoo⟩
          exact ⟨hV'O ⟨hzD, hcd_sub ⟨hzIoo.1, lt_trans hzIoo.2 hcd_mem.2⟩⟩,
            fun hzB ↦ not_lt.mpr hya (lt_trans hzB.1 hzIoo.2)⟩
        exact (hpre_inf (hinf_dense hDdense hcd_mem.1)).mono hsub
      · have hsub : IndiscreteExtension.toReal ⁻¹' (D ∩ Ioo (IndiscreteExtension.toReal y) d) ⊆
            O \ B := by
          intro z ⟨hzD, hzIoo⟩
          exact ⟨hV'O ⟨hzD, hcd_sub ⟨lt_trans hcd_mem.1 hzIoo.1, hzIoo.2⟩⟩,
            fun hzB ↦ not_lt.mpr hby (lt_trans hzIoo.1 hzB.2)⟩
        exact (hpre_inf (hinf_dense hDdense hcd_mem.2)).mono hsub

end TopologyByExample.AlexandroffDuplicate
