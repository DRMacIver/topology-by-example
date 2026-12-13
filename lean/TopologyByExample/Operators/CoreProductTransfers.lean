/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Sequences
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
public import TopologyByExample.Spaces.OpcRationalsSquare
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.SingleUltrafilter
public import TopologyByExample.Spaces.VanMillPolBaire.BaireStationary
public import TopologyByExample.Spaces.VanMillPolBaire.Product
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Remaining transfer theorems and counterexamples for binary products

Proves the remaining positive transfer rules for binary products:
* Preservation and reflection (`iff-all`, for nonempty factors): anticompactness, unique sequential
  limits, KC square, semiregularity, sequential compactness.
* Reflection (`implies-all`, for nonempty factors): biconnectedness, having a dispersion point,
  having a countable dispersion set.

Also proves the negative counterexamples refuting product preservation for:
* KC (`OnePoint ℚ × OnePoint ℚ`);
* extremal disconnectedness (`SingleUltrafilter (Filter.hyperfilter ℕ)` squared);
* sequentiality and Fréchet–Urysohn (`SequentialFan × ℚ`);
* coherence (`CoherentFan × OnePoint ℕ`);
* second category (`SupSpace B × SupSpace Bᶜ` from the van Mill–Pol Baire space);
* countable tightness (`SequentialFan × ContinuumSequentialFan`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CoreProductTransfers

section TransferTheorems

variable {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Anticompactness -/

/-- A binary product of anticompact spaces is anticompact. -/
theorem anticompactSpace_prod [AnticompactSpace X] [AnticompactSpace Y] :
    AnticompactSpace (X × Y) where
  finite_of_isCompact s hs := by
    have h₁ : (Prod.fst '' s).Finite :=
      AnticompactSpace.finite_of_isCompact _ (hs.image continuous_fst)
    have h₂ : (Prod.snd '' s).Finite :=
      AnticompactSpace.finite_of_isCompact _ (hs.image continuous_snd)
    refine (h₁.prod h₂).subset fun p hp ↦ ⟨mem_image_of_mem _ hp, mem_image_of_mem _ hp⟩

/-- If `X × Y` is anticompact and `Y` is nonempty, then `X` is anticompact. -/
theorem anticompactSpace_of_prod_left [Nonempty Y] [AnticompactSpace (X × Y)] :
    AnticompactSpace X where
  finite_of_isCompact s hs := by
    obtain ⟨y₀⟩ := ‹Nonempty Y›
    have hcont : Continuous (fun x : X ↦ (x, y₀)) := continuous_id.prodMk continuous_const
    have hfin : ((fun x : X ↦ (x, y₀)) '' s).Finite :=
      AnticompactSpace.finite_of_isCompact _ (hs.image hcont)
    exact hfin.of_finite_image (fun _ _ _ _ h ↦ (Prod.ext_iff.mp h).1)

/-- If `X × Y` is anticompact and `X` is nonempty, then `Y` is anticompact. -/
theorem anticompactSpace_of_prod_right [Nonempty X] [AnticompactSpace (X × Y)] :
    AnticompactSpace Y where
  finite_of_isCompact s hs := by
    obtain ⟨x₀⟩ := ‹Nonempty X›
    have hcont : Continuous (fun y : Y ↦ (x₀, y)) := continuous_const.prodMk continuous_id
    have hfin : ((fun y : Y ↦ (x₀, y)) '' s).Finite :=
      AnticompactSpace.finite_of_isCompact _ (hs.image hcont)
    exact hfin.of_finite_image (fun _ _ _ _ h ↦ (Prod.ext_iff.mp h).2)

/-- A product of two nonempty spaces is anticompact iff both factors are. -/
theorem anticompactSpace_prod_iff [Nonempty X] [Nonempty Y] :
    AnticompactSpace (X × Y) ↔ AnticompactSpace X ∧ AnticompactSpace Y :=
  ⟨fun _ ↦ ⟨anticompactSpace_of_prod_left (Y := Y), anticompactSpace_of_prod_right (X := X)⟩,
   fun ⟨_, _⟩ ↦ anticompactSpace_prod⟩

/-! ### Unique sequential limits -/

/-- A binary product of spaces with unique sequential limits has unique sequential limits. -/
theorem uniqueSequentialLimitsSpace_prod [UniqueSequentialLimitsSpace X]
    [UniqueSequentialLimitsSpace Y] : UniqueSequentialLimitsSpace (X × Y) where
  eq_of_tendsto {_ a b} ha hb := Prod.ext
    (UniqueSequentialLimitsSpace.eq_of_tendsto
      ((continuous_fst.tendsto a).comp ha) ((continuous_fst.tendsto b).comp hb))
    (UniqueSequentialLimitsSpace.eq_of_tendsto
      ((continuous_snd.tendsto a).comp ha) ((continuous_snd.tendsto b).comp hb))

/-- If `X × Y` has unique sequential limits and `Y` is nonempty, then `X` has unique sequential
limits. -/
theorem uniqueSequentialLimitsSpace_of_prod_left [Nonempty Y]
    [UniqueSequentialLimitsSpace (X × Y)] : UniqueSequentialLimitsSpace X where
  eq_of_tendsto {_ a b} ha hb := by
    obtain ⟨y₀⟩ := ‹Nonempty Y›
    have hcont : Continuous (fun x : X ↦ (x, y₀)) := continuous_id.prodMk continuous_const
    have h := UniqueSequentialLimitsSpace.eq_of_tendsto
      ((hcont.tendsto a).comp ha) ((hcont.tendsto b).comp hb)
    exact (Prod.ext_iff.mp h).1

/-- If `X × Y` has unique sequential limits and `X` is nonempty, then `Y` has unique sequential
limits. -/
theorem uniqueSequentialLimitsSpace_of_prod_right [Nonempty X]
    [UniqueSequentialLimitsSpace (X × Y)] : UniqueSequentialLimitsSpace Y where
  eq_of_tendsto {_ a b} ha hb := by
    obtain ⟨x₀⟩ := ‹Nonempty X›
    have hcont : Continuous (fun y : Y ↦ (x₀, y)) := continuous_const.prodMk continuous_id
    have h := UniqueSequentialLimitsSpace.eq_of_tendsto
      ((hcont.tendsto a).comp ha) ((hcont.tendsto b).comp hb)
    exact (Prod.ext_iff.mp h).2

/-- A product of two nonempty spaces has unique sequential limits iff both factors do. -/
theorem uniqueSequentialLimitsSpace_prod_iff [Nonempty X] [Nonempty Y] :
    UniqueSequentialLimitsSpace (X × Y) ↔
      UniqueSequentialLimitsSpace X ∧ UniqueSequentialLimitsSpace Y :=
  ⟨fun _ ↦ ⟨uniqueSequentialLimitsSpace_of_prod_left (Y := Y),
     uniqueSequentialLimitsSpace_of_prod_right (X := X)⟩,
   fun ⟨_, _⟩ ↦ uniqueSequentialLimitsSpace_prod⟩

/-! ### KC square -/

private theorem isEmbedding_prodMk_left (y₀ : Y) : IsEmbedding (fun x : X ↦ (x, y₀)) :=
  ⟨IsInducing.of_comp (continuous_id.prodMk continuous_const) continuous_fst IsInducing.id,
   fun _ _ h ↦ (Prod.ext_iff.mp h).1⟩

private theorem isEmbedding_prodMk_right (x₀ : X) : IsEmbedding (fun y : Y ↦ (x₀, y)) :=
  ⟨IsInducing.of_comp (continuous_const.prodMk continuous_id) continuous_snd IsInducing.id,
   fun _ _ h ↦ (Prod.ext_iff.mp h).2⟩

/-- A binary product of spaces with KC square has KC square. -/
theorem kcSquare_prod [hX : KCSquare X] [hY : KCSquare Y] : KCSquare (X × Y) := by
  rw [kcSquare_iff]
  intro s hs
  obtain ⟨hc₁, ht₁⟩ := (kcSquare_iff.mp hX) _ (hs.image continuous_fst)
  obtain ⟨hc₂, ht₂⟩ := (kcSquare_iff.mp hY) _ (hs.image continuous_snd)
  have he : IsClosedEmbedding (Prod.map (Subtype.val : (Prod.fst '' s) → X)
      (Subtype.val : (Prod.snd '' s) → Y)) :=
    hc₁.isClosedEmbedding_subtypeVal.prodMap hc₂.isClosedEmbedding_subtypeVal
  have hsub : s ⊆ range (Prod.map (Subtype.val : (Prod.fst '' s) → X)
      (Subtype.val : (Prod.snd '' s) → Y)) :=
    fun p hp ↦ ⟨(⟨p.fst, mem_image_of_mem _ hp⟩, ⟨p.snd, mem_image_of_mem _ hp⟩), rfl⟩
  have hclosed : IsClosed s := by
    rw [he.isClosed_iff_preimage_isClosed hsub]
    apply IsCompact.isClosed
    rwa [he.isEmbedding.isCompact_iff, image_preimage_eq_of_subset hsub]
  have ht2 : T2Space s := by
    let f : s → ↥(Prod.fst '' s) × ↥(Prod.snd '' s) :=
      fun p ↦ (⟨p.val.fst, mem_image_of_mem _ p.property⟩,
               ⟨p.val.snd, mem_image_of_mem _ p.property⟩)
    have hf_cont : Continuous f :=
      (continuous_fst.comp continuous_subtypeVal).subtype_mk _ |>.prodMk
        ((continuous_snd.comp continuous_subtypeVal).subtype_mk _)
    have hf_inj : Function.Injective f := fun a b h ↦ by
      apply Subtype.ext
      apply Prod.ext
      · exact congrArg (fun q ↦ q.fst.val) h
      · exact congrArg (fun q ↦ q.snd.val) h
    exact T2Space.of_injective_continuous hf_inj hf_cont
  exact ⟨hclosed, ht2⟩

/-- If `X × Y` has KC square and `Y` is nonempty, then `X` has KC square. -/
theorem kcSquare_of_prod_left [Nonempty Y] [h : KCSquare (X × Y)] : KCSquare X := by
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  let f : X × X → (X × Y) × (X × Y) := fun p ↦ ((p.fst, y₀), (p.snd, y₀))
  have hf_emb : IsEmbedding f :=
    (isEmbedding_prodMk_left y₀).prodMap (isEmbedding_prodMk_left y₀)
  refine ⟨⟨fun s hs ↦ ?_⟩⟩
  have hc : IsClosed (f '' s) :=
    KCSpace.isClosed_of_isCompact (self := h.kc) _ (hs.image hf_emb.continuous)
  simpa only [preimage_image_eq _ hf_emb.injective] using hc.preimage hf_emb.continuous

/-- If `X × Y` has KC square and `X` is nonempty, then `Y` has KC square. -/
theorem kcSquare_of_prod_right [Nonempty X] [h : KCSquare (X × Y)] : KCSquare Y := by
  obtain ⟨x₀⟩ := ‹Nonempty X›
  let f : Y × Y → (X × Y) × (X × Y) := fun p ↦ ((x₀, p.fst), (x₀, p.snd))
  have hf_emb : IsEmbedding f :=
    (isEmbedding_prodMk_right x₀).prodMap (isEmbedding_prodMk_right x₀)
  refine ⟨⟨fun s hs ↦ ?_⟩⟩
  have hc : IsClosed (f '' s) :=
    KCSpace.isClosed_of_isCompact (self := h.kc) _ (hs.image hf_emb.continuous)
  simpa only [preimage_image_eq _ hf_emb.injective] using hc.preimage hf_emb.continuous

/-- A product of two nonempty spaces has KC square iff both factors do. -/
theorem kcSquare_prod_iff [Nonempty X] [Nonempty Y] :
    KCSquare (X × Y) ↔ KCSquare X ∧ KCSquare Y :=
  ⟨fun _ ↦ ⟨kcSquare_of_prod_left (Y := Y), kcSquare_of_prod_right (X := X)⟩,
   fun ⟨_, _⟩ ↦ kcSquare_prod⟩

/-! ### Semiregularity reflection -/

/-- If `X × Y` is semiregular and `Y` is nonempty, then `X` is semiregular. -/
theorem semiregularSpace_of_prod_left [Nonempty Y] [h : SemiregularSpace (X × Y)] :
    SemiregularSpace X := by
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  rw [semiregularSpace_iff]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ by rw [← hs]; exact isOpen_interior) ?_
  intro x U hxU hUo
  have hprod_open : IsOpen (U ×ˢ (univ : Set Y)) := hUo.prod isOpen_univ
  have hmem_prod : (x, y₀) ∈ U ×ˢ (univ : Set Y) := ⟨hxU, mem_univ y₀⟩
  obtain ⟨W, hWreg, hWxy, hWU⟩ :=
    h.isTopologicalBasis.exists_subset_of_mem_open hmem_prod hprod_open
  have hWo : IsOpen W := by rw [← hWreg]; exact isOpen_interior
  obtain ⟨A, B, hAo, hBo, hxA, hyB, hABW⟩ := isOpen_prod_iff.mp hWo x y₀ hWxy
  refine ⟨interior (closure A), ?_, ?_, ?_⟩
  · exact subset_antisymm
      (interior_mono (closure_minimal interior_subset isClosed_closure))
      (interior_maximal subset_closure isOpen_interior)
  · exact interior_maximal subset_closure hAo hxA
  · intro x' hx'
    have hy' : y₀ ∈ interior (closure B) := interior_maximal subset_closure hBo hyB
    have hmem : (x', y₀) ∈ interior (closure (A ×ˢ B)) := by
      rw [closure_prod_eq, interior_prod_eq]
      exact ⟨hx', hy'⟩
    have hmemW : (x', y₀) ∈ W := by
      rw [← hWreg]
      exact interior_mono (closure_mono hABW) hmem
    exact (hWU hmemW).1

/-- If `X × Y` is semiregular and `X` is nonempty, then `Y` is semiregular. -/
theorem semiregularSpace_of_prod_right [Nonempty X] [SemiregularSpace (X × Y)] :
    SemiregularSpace Y := by
  have : SemiregularSpace (Y × X) :=
    (TopologyByExample.Homeomorph.semiregularSpace_iff (_root_.Homeomorph.prodComm X Y)).mp ‹_›
  exact semiregularSpace_of_prod_left (Y := X)

/-- A product of two nonempty spaces is semiregular iff both factors are. -/
theorem semiregularSpace_prod_iff [Nonempty X] [Nonempty Y] :
    SemiregularSpace (X × Y) ↔ SemiregularSpace X ∧ SemiregularSpace Y :=
  ⟨fun _ ↦ ⟨semiregularSpace_of_prod_left (Y := Y), semiregularSpace_of_prod_right (X := X)⟩,
   fun ⟨_, _⟩ ↦ inferInstance⟩

/-! ### Sequential compactness reflection -/

/-- If `X × Y` is sequentially compact and `Y` is nonempty, then `X` is sequentially compact. -/
theorem seqCompactSpace_of_prod_left [Nonempty Y] [SeqCompactSpace (X × Y)] :
    SeqCompactSpace X := by
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  rw [← isSeqCompact_univ_iff]
  intro u _
  obtain ⟨⟨a, b⟩, _, φ, hφ, ht⟩ :=
    isSeqCompact_univ (x := fun n ↦ (u n, y₀)) (fun _ ↦ mem_univ _)
  exact ⟨a, mem_univ a, φ, hφ, (continuous_fst.tendsto (a, b)).comp ht⟩

/-- If `X × Y` is sequentially compact and `X` is nonempty, then `Y` is sequentially compact. -/
theorem seqCompactSpace_of_prod_right [Nonempty X] [SeqCompactSpace (X × Y)] :
    SeqCompactSpace Y := by
  obtain ⟨x₀⟩ := ‹Nonempty X›
  rw [← isSeqCompact_univ_iff]
  intro u _
  obtain ⟨⟨a, b⟩, _, φ, hφ, ht⟩ :=
    isSeqCompact_univ (x := fun n ↦ (x₀, u n)) (fun _ ↦ mem_univ _)
  exact ⟨b, mem_univ b, φ, hφ, (continuous_snd.tendsto (a, b)).comp ht⟩

/-- A product of two nonempty spaces is sequentially compact iff both factors are. -/
theorem seqCompactSpace_prod_iff [Nonempty X] [Nonempty Y] :
    SeqCompactSpace (X × Y) ↔ SeqCompactSpace X ∧ SeqCompactSpace Y :=
  ⟨fun _ ↦ ⟨seqCompactSpace_of_prod_left (Y := Y), seqCompactSpace_of_prod_right (X := X)⟩,
   fun ⟨_, _⟩ ↦ TopologyByExample.instSeqCompactSpaceProd⟩

/-! ### Biconnectedness reflection -/

/-- If `X × Y` is biconnected and `Y` is nonempty, then `X` is biconnected. -/
theorem biconnectedSpace_of_prod_left [Nonempty Y] [h : BiconnectedSpace (X × Y)] :
    BiconnectedSpace X := by
  have : PreconnectedSpace X := preconnectedSpace_of_prod_left (Y := Y)
  refine ⟨fun s t hs ht hdisj hunion ↦ ?_⟩
  by_cases hX : Nonempty X
  · have : PreconnectedSpace Y := preconnectedSpace_of_prod_right (X := X)
    have hpart := h.partition_subsingleton (s ×ˢ univ) (t ×ˢ univ)
      (hs.prod isPreconnected_univ) (ht.prod isPreconnected_univ)
      (by
        rw [Set.disjoint_left]
        rintro ⟨x, y⟩ ⟨hx, _⟩ ⟨hx', _⟩
        exact Set.disjoint_left.mp hdisj hx hx')
      (by rw [← union_prod, hunion, univ_prod_univ])
    obtain ⟨y₀⟩ := ‹Nonempty Y›
    rcases hpart with hs' | ht'
    · left
      intro a ha b hb
      have := hs' (show (a, y₀) ∈ s ×ˢ univ from ⟨ha, mem_univ _⟩)
        (show (b, y₀) ∈ s ×ˢ univ from ⟨hb, mem_univ _⟩)
      exact (Prod.ext_iff.mp this).1
    · right
      intro a ha b hb
      have := ht' (show (a, y₀) ∈ t ×ˢ univ from ⟨ha, mem_univ _⟩)
        (show (b, y₀) ∈ t ×ˢ univ from ⟨hb, mem_univ _⟩)
      exact (Prod.ext_iff.mp this).1
  · left
    intro a ha
    exact (hX ⟨a⟩).elim

/-- If `X × Y` is biconnected and `X` is nonempty, then `Y` is biconnected. -/
theorem biconnectedSpace_of_prod_right [Nonempty X] [BiconnectedSpace (X × Y)] :
    BiconnectedSpace Y := by
  have : BiconnectedSpace (Y × X) :=
    (TopologyByExample.Homeomorph.biconnectedSpace_iff (_root_.Homeomorph.prodComm X Y)).mp ‹_›
  exact biconnectedSpace_of_prod_left (Y := X)

/-! ### Dispersion point reflection -/

/-- If `X × Y` has a dispersion point, then `X` has a dispersion point. -/
theorem hasDispersionPoint_of_prod_left [h : HasDispersionPoint (X × Y)] :
    HasDispersionPoint X := by
  obtain ⟨⟨p, q⟩, hpq⟩ := h.exists_point
  have : Nonempty Y := ⟨q⟩
  have : PreconnectedSpace X := preconnectedSpace_of_prod_left (Y := Y)
  refine ⟨⟨p, fun s hs hsc ↦ ?_⟩⟩
  have hcont : Continuous (fun x : X ↦ (x, q)) := continuous_id.prodMk continuous_const
  have himg_sub : (fun x : X ↦ (x, q)) '' s ⊆ ({(p, q)}ᶜ : Set (X × Y)) := by
    rintro _ ⟨x, hx, rfl⟩ hmem
    exact hs hx (Prod.ext_iff.mp hmem).1
  have hsub := hpq _ himg_sub (hsc.image _ hcont.continuousOn)
  intro a ha b hb
  have := hsub (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
  exact (Prod.ext_iff.mp this).1

/-- If `X × Y` has a dispersion point, then `Y` has a dispersion point. -/
theorem hasDispersionPoint_of_prod_right [HasDispersionPoint (X × Y)] :
    HasDispersionPoint Y := by
  have : HasDispersionPoint (Y × X) :=
    (TopologyByExample.Homeomorph.hasDispersionPoint_iff (_root_.Homeomorph.prodComm X Y)).mp ‹_›
  exact hasDispersionPoint_of_prod_left (Y := X)

/-! ### Countable dispersion set reflection -/

/-- If `X × Y` has a countable dispersion set and `Y` is nonempty, then `X` has a countable
dispersion set. -/
theorem hasCountableDispersionSet_of_prod_left [Nonempty Y]
    [h : HasCountableDispersionSet (X × Y)] : HasCountableDispersionSet X := by
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  obtain ⟨D, hDc, hDt⟩ := h.exists_set
  let f : X → X × Y := fun x ↦ (x, y₀)
  have hf_inj : Function.Injective f := fun _ _ hab ↦ (Prod.ext_iff.mp hab).1
  have hf_cont : Continuous f := continuous_id.prodMk continuous_const
  refine ⟨⟨f ⁻¹' D, hDc.preimage hf_inj, fun s hs hsc ↦ ?_⟩⟩
  have himg_sub : f '' s ⊆ Dᶜ := by
    rintro _ ⟨x, hx, rfl⟩ hmem
    exact hs hx hmem
  have hsub := hDt _ himg_sub (hsc.image _ hf_cont.continuousOn)
  intro a ha b hb
  exact hf_inj (hsub (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))

/-- If `X × Y` has a countable dispersion set and `X` is nonempty, then `Y` has a countable
dispersion set. -/
theorem hasCountableDispersionSet_of_prod_right [Nonempty X]
    [HasCountableDispersionSet (X × Y)] : HasCountableDispersionSet Y := by
  have : HasCountableDispersionSet (Y × X) :=
    (TopologyByExample.Homeomorph.hasCountableDispersionSet_iff
      (_root_.Homeomorph.prodComm X Y)).mp ‹_›
  exact hasCountableDispersionSet_of_prod_left (Y := X)

end TransferTheorems

/-! ### Counterexample 1: `OnePoint ℚ × OnePoint ℚ` is not KC -/

/-- `OnePoint ℚ × OnePoint ℚ` is not KC: since `OnePoint ℚ` is compact and not Hausdorff, its
diagonal is compact but not closed. -/
theorem opcRationalsSquare_not_kcSpace : ¬ KCSpace (OnePoint ℚ × OnePoint ℚ) := by
  intro hkc
  have ht2 : T2Space (OnePoint ℚ) := t2Space_of_compactSpace_of_kcSquare (h := ⟨hkc⟩)
  exact OpcRationals.not_semiregularSpace inferInstance

/-! ### Counterexample 2: `SingleUltrafilter (Filter.hyperfilter ℕ)` squared is not extremally
disconnected -/

/-- The square of the single ultrafilter space is not extremally disconnected: the diagonal of
`ℕ × ℕ` is open, its closure adds `(point, point)`, and that closure is not open. -/
theorem singleUltrafilterSquare_not_extremallyDisconnected :
    ¬ ExtremallyDisconnected
      (SingleUltrafilter (Filter.hyperfilter ℕ) × SingleUltrafilter (Filter.hyperfilter ℕ)) := by
  intro hed
  set F := Filter.hyperfilter ℕ
  let U : Set (SingleUltrafilter F × SingleUltrafilter F) :=
    {p | ∃ n : ℕ, p = (SingleUltrafilter.nat F n, SingleUltrafilter.nat F n)}
  have hU_open : IsOpen U := by
    have : U = ⋃ n : ℕ, {SingleUltrafilter.nat F n} ×ˢ {SingleUltrafilter.nat F n} := by
      ext ⟨x, y⟩
      simp [U, eq_comm]
    rw [this]
    refine isOpen_iUnion fun n ↦ (SingleUltrafilter.isOpen_singleton_nat (F := F) n).prod
      (SingleUltrafilter.isOpen_singleton_nat (F := F) n)
  have hcl_open : IsOpen (closure U) := hed.open_closure U hU_open
  have hp_mem : (SingleUltrafilter.point F, SingleUltrafilter.point F) ∈ closure U := by
    rw [mem_closure_iff]
    intro W hWo hpW
    obtain ⟨A, B, hAo, hBo, hpA, hpB, hAB⟩ := isOpen_prod_iff.mp hWo _ _ hpW
    have hAF : SingleUltrafilter.nat F ⁻¹' A ∈ F := (SingleUltrafilter.isOpen_iff.mp hAo) hpA
    have hBF : SingleUltrafilter.nat F ⁻¹' B ∈ F := (SingleUltrafilter.isOpen_iff.mp hBo) hpB
    have hne : (SingleUltrafilter.nat F ⁻¹' A ∩ SingleUltrafilter.nat F ⁻¹' B).Nonempty :=
      F.nonempty_of_mem (F.inter_sets hAF hBF)
    obtain ⟨n, hnA, hnB⟩ := hne
    exact ⟨(SingleUltrafilter.nat F n, SingleUltrafilter.nat F n), hAB ⟨hnA, hnB⟩, n, rfl⟩
  obtain ⟨A, B, hAo, hBo, hpA, hpB, hAB⟩ := isOpen_prod_iff.mp hcl_open _ _ hp_mem
  have hAF : SingleUltrafilter.nat F ⁻¹' A ∈ F := (SingleUltrafilter.isOpen_iff.mp hAo) hpA
  have hBF : SingleUltrafilter.nat F ⁻¹' B ∈ F := (SingleUltrafilter.isOpen_iff.mp hBo) hpB
  have hinf : (SingleUltrafilter.nat F ⁻¹' A ∩ SingleUltrafilter.nat F ⁻¹' B).Infinite := by
    intro hfin
    have hmem : (SingleUltrafilter.nat F ⁻¹' A ∩ SingleUltrafilter.nat F ⁻¹' B)ᶜ ∈ F :=
      Filter.hyperfilter_le_cofinite (Filter.mem_cofinite.mpr (by simpa using hfin))
    have h := F.inter_sets (F.inter_sets hAF hBF) hmem
    rw [inter_compl_self] at h
    exact F.empty_notMem h
  obtain ⟨m, hm⟩ := hinf.nonempty
  obtain ⟨n, hn, hnm⟩ := (hinf.sdiff (finite_singleton m)).nonempty
  have hmn : m ≠ n := fun h ↦ hnm (h ▸ mem_singleton m)
  have hcl_mn : (SingleUltrafilter.nat F m, SingleUltrafilter.nat F n) ∈ closure U :=
    hAB ⟨hm.1, hn.2⟩
  have hopen_mn : IsOpen ({SingleUltrafilter.nat F m} ×ˢ {SingleUltrafilter.nat F n} :
      Set (SingleUltrafilter F × SingleUltrafilter F)) :=
    (SingleUltrafilter.isOpen_singleton_nat (F := F) m).prod
      (SingleUltrafilter.isOpen_singleton_nat (F := F) n)
  obtain ⟨_, ⟨hx, hy⟩, k, hk⟩ :=
    (mem_closure_iff.mp hcl_mn) _ hopen_mn ⟨rfl, rfl⟩
  simp only [mem_singleton_iff] at hx hy
  rw [hk] at hx hy
  have hkm : k = m := SingleUltrafilter.nat_injective hx
  have hkn : k = n := SingleUltrafilter.nat_injective hy
  exact hmn (hkm.symm.trans hkn)

/-! ### Counterexample 3: `SequentialFan × ℚ` is not sequential (hence not Fréchet–Urysohn) -/

theorem ratApprox_lt_bound (m n : ℕ) :
    Real.sqrt 2 / (m + 1 : ℝ) < Real.sqrt 2 / (m + 1 : ℝ) + 1 / (n + 1 : ℝ) := by
  have h : (0 : ℝ) < 1 / (n + 1 : ℝ) := by positivity
  linarith

/-- For each `m, n : ℕ`, a rational number within `1 / (n + 1)` of `√2 / (m + 1)`. -/
noncomputable def ratApprox (m n : ℕ) : ℚ :=
  (exists_rat_btwn (ratApprox_lt_bound m n)).choose

theorem ratApprox_gt (m n : ℕ) :
    Real.sqrt 2 / (m + 1 : ℝ) < (ratApprox m n : ℝ) :=
  (exists_rat_btwn (ratApprox_lt_bound m n)).choose_spec.1

theorem ratApprox_lt (m n : ℕ) :
    (ratApprox m n : ℝ) < Real.sqrt 2 / (m + 1 : ℝ) + 1 / (n + 1 : ℝ) :=
  (exists_rat_btwn (ratApprox_lt_bound m n)).choose_spec.2

theorem tendsto_ratApprox (m : ℕ) :
    Tendsto (fun n ↦ (ratApprox m n : ℝ)) atTop (𝓝 (Real.sqrt 2 / (m + 1 : ℝ))) := by
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds ?_
    (fun n ↦ (ratApprox_gt m n).le) (fun n ↦ (ratApprox_lt m n).le)
  have h0 : Tendsto (fun n : ℕ ↦ (1 : ℝ) / (n + 1 : ℝ)) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  simpa using tendsto_const_nhds.add h0

/-- `SequentialFan × ℚ` is not sequential: the set `{(pt m n, ratApprox m n)}` is sequentially
closed but has `(vertex, 0)` in its closure. -/
theorem sequentialFanTimesRationals_not_sequentialSpace :
    ¬ SequentialSpace (SequentialFan × ℚ) := by
  classical
  intro hseq
  let C : Set (SequentialFan × ℚ) :=
    {p | ∃ m n : ℕ, p = (SequentialFan.pt m n, ratApprox m n)}
  have hC_seqClosed : IsSeqClosed C := by
    intro u p hu ht
    rcases p with ⟨x, y⟩
    cases x with
    | some mn =>
      obtain ⟨m, n⟩ := mn
      have hopen : IsOpen ({SequentialFan.pt m n} ×ˢ (univ : Set ℚ)) :=
        (SequentialFan.isOpen_singleton_pt m n).prod isOpen_univ
      have hev : ∀ᶠ k in atTop, u k ∈ ({SequentialFan.pt m n} ×ˢ (univ : Set ℚ)) :=
        ht.eventually (hopen.mem_nhds ⟨rfl, mem_univ y⟩)
      obtain ⟨k₀, hk₀⟩ := hev.exists_forall_of_atTop
      have hu_const : ∀ k ≥ k₀, u k = (SequentialFan.pt m n, ratApprox m n) := by
        intro k hk
        obtain ⟨m', n', hEq⟩ := hu k
        have h1 : (u k).fst = SequentialFan.pt m n := (hk₀ k hk).1
        rw [hEq] at h1
        obtain ⟨rfl, rfl⟩ := SequentialFan.pt_inj.mp h1
        exact hEq
      have hlim : Tendsto u atTop (𝓝 (SequentialFan.pt m n, ratApprox m n)) :=
        tendsto_atTop_of_eventually_const hu_const
      have heq : (SequentialFan.pt m n, y) = (SequentialFan.pt m n, ratApprox m n) :=
        tendsto_nhds_unique ht hlim
      change (SequentialFan.pt m n, y) ∈ C
      rw [heq]
      exact ⟨m, n, rfl⟩
    | none =>
      choose m n hmn using hu
      have ht_fst : Tendsto (fun k ↦ SequentialFan.pt (m k) (n k)) atTop
          (𝓝 SequentialFan.vertex) := by
        have h1 := (continuous_fst.tendsto (SequentialFan.vertex, y)).comp ht
        refine h1.congr fun k ↦ ?_
        simp [hmn k]
      have ht_snd : Tendsto (fun k ↦ (ratApprox (m k) (n k) : ℝ)) atTop (𝓝 (y : ℝ)) := by
        have h2 := (continuous_snd.tendsto (SequentialFan.vertex, y)).comp ht
        have hcast : Continuous ((↑) : ℚ → ℝ) :=
          Metric.continuous_iff.mpr fun q ε hε ↦ ⟨ε, hε, fun r hr ↦ by
            simpa [Real.dist_eq, Rat.dist_eq] using hr⟩
        have h3 := (hcast.tendsto y).comp h2
        refine h3.congr fun k ↦ ?_
        simp [hmn k]
      have hrange_fin : (range m).Finite := by
        by_contra hinf
        have hinf' : (range m).Infinite := hinf
        let S : Set SequentialFan :=
          {z | ∃ a, ∃ h : a ∈ range m, z = SequentialFan.pt a (n h.choose)}
        have hSc_open : IsOpen Sᶜ := by
          rw [SequentialFan.isOpen_iff]
          intro _ a
          refine (finite_singleton (if h : a ∈ range m then n h.choose else 0)).subset ?_
          intro b hb
          have hb' : SequentialFan.pt a b ∈ S := by
            by_contra hnot
            exact hb hnot
          obtain ⟨a', ha', hEq⟩ := hb'
          obtain ⟨rfl, rfl⟩ := SequentialFan.pt_inj.mp hEq
          simp only [ha', ↓reduceDIte, mem_singleton_iff]
        have hv_mem : SequentialFan.vertex ∈ Sᶜ := by
          rintro ⟨a, ha, hEq⟩
          exact SequentialFan.vertex_ne_pt _ _ hEq
        have hev : ∀ᶠ k in atTop, SequentialFan.pt (m k) (n k) ∈ Sᶜ :=
          ht_fst.eventually (hSc_open.mem_nhds hv_mem)
        obtain ⟨K, hK⟩ := eventually_atTop.mp hev
        have hsub : range m ⊆ m '' (Iio K) := by
          rintro a ha
          by_contra hnot
          have hkge : K ≤ ha.choose := by
            by_contra hlt
            push Not at hlt
            exact hnot ⟨ha.choose, hlt, ha.choose_spec⟩
          have hmemS : SequentialFan.pt (m ha.choose) (n ha.choose) ∈ S := by
            refine ⟨a, ha, ?_⟩
            rw [ha.choose_spec]
          exact hK ha.choose hkge hmemS
        exact hinf' (((finite_Iio K).image m).subset hsub)
      obtain ⟨m₀, hm₀_inf⟩ : ∃ m₀, {k : ℕ | m k = m₀}.Infinite := by
        by_contra hall
        push Not at hall
        have huniv : (univ : Set ℕ) = ⋃ a ∈ range m, {k : ℕ | m k = a} := by
          ext k; simp
        have hfin_univ : (univ : Set ℕ).Finite := by
          rw [huniv]
          exact hrange_fin.biUnion fun a _ ↦ hall a
        exact infinite_univ hfin_univ
      let φ : ℕ → ℕ := Nat.nth (fun k ↦ m k = m₀)
      have hφ_strict : StrictMono φ := Nat.nth_strictMono hm₀_inf
      have hφ_eq : ∀ j, m (φ j) = m₀ := fun j ↦ Nat.nth_mem_of_infinite hm₀_inf j
      have hn_tendsto : Tendsto (fun j ↦ n (φ j)) atTop atTop := by
        rw [tendsto_atTop_atTop]
        intro N
        let U : Set SequentialFan :=
          {z | ∀ b < N, z ≠ SequentialFan.pt m₀ b}
        have hUo : IsOpen U := by
          rw [SequentialFan.isOpen_iff]
          intro _ a
          refine (finite_Iio N).subset ?_
          intro b hb
          have hb' : ¬ ∀ b' < N, SequentialFan.pt a b ≠ SequentialFan.pt m₀ b' := hb
          push Not at hb'
          obtain ⟨b', hb'N, hEq⟩ := hb'
          obtain ⟨rfl, rfl⟩ := SequentialFan.pt_inj.mp hEq
          exact hb'N
        have hvU : SequentialFan.vertex ∈ U := fun b _ ↦ SequentialFan.vertex_ne_pt m₀ b
        have hev := (ht_fst.comp hφ_strict.tendsto_atTop).eventually (hUo.mem_nhds hvU)
        obtain ⟨J, hJ⟩ := eventually_atTop.mp hev
        refine ⟨J, fun j hj ↦ ?_⟩
        by_contra hlt
        push Not at hlt
        have := hJ j hj (n (φ j)) hlt
        simp only [Function.comp_apply, hφ_eq j] at this
        exact this rfl
      have hlim₁ : Tendsto (fun j ↦ (ratApprox m₀ (n (φ j)) : ℝ)) atTop
          (𝓝 (Real.sqrt 2 / (m₀ + 1 : ℝ))) :=
        (tendsto_ratApprox m₀).comp hn_tendsto
      have hlim₂ : Tendsto (fun j ↦ (ratApprox m₀ (n (φ j)) : ℝ)) atTop (𝓝 (y : ℝ)) := by
        have := ht_snd.comp hφ_strict.tendsto_atTop
        refine this.congr fun j ↦ ?_
        simp [hφ_eq j]
      have heq : Real.sqrt 2 / (m₀ + 1 : ℝ) = (y : ℝ) := tendsto_nhds_unique hlim₁ hlim₂
      have hirr : Irrational (Real.sqrt 2 / (m₀ + 1 : ℝ)) := by
        have hpos : (m₀ + 1 : ℕ) ≠ 0 := Nat.succ_ne_zero m₀
        simpa [Nat.cast_add, Nat.cast_one] using irrational_sqrt_two.div_natCast hpos
      exact (hirr ⟨y, heq.symm⟩).elim
  have hC_closed : IsClosed C := hC_seqClosed.isClosed
  have hmem_cl : (SequentialFan.vertex, (0 : ℚ)) ∈ closure C := by
    rw [mem_closure_iff]
    intro W hWo hpW
    obtain ⟨U, V, hUo, hVo, hvU, h0V, hUV⟩ := isOpen_prod_iff.mp hWo _ _ hpW
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hVo 0 h0V
    obtain ⟨m, hm⟩ := exists_nat_gt (Real.sqrt 2 / (ε / 2))
    have hm_lt : Real.sqrt 2 / (m + 1 : ℝ) < ε / 2 := by
      have hm1 : (0 : ℝ) < (m : ℝ) + 1 := by positivity
      have hε2 : (0 : ℝ) < ε / 2 := by positivity
      rw [div_lt_iff₀ hm1]
      have h1 : Real.sqrt 2 < (ε / 2) * (m : ℝ) := by
        rwa [div_lt_iff₀ hε2, mul_comm] at hm
      linarith
    obtain ⟨N₁, hN₁⟩ := exists_nat_gt (1 / (ε / 2))
    have hfin : {n : ℕ | SequentialFan.pt m n ∉ U}.Finite :=
      (SequentialFan.isOpen_iff.mp hUo) hvU m
    obtain ⟨N₂, _, hN₂⟩ := hfin.bddAbove.exists_ge N₁
    set n := max N₁ (N₂ + 1)
    have hnU : SequentialFan.pt m n ∈ U := by
      by_contra hnot
      have hle : n ≤ N₂ := hN₂ n hnot
      omega
    have hn_dist : dist (ratApprox m n) (0 : ℚ) < ε := by
      rw [Rat.dist_eq, Rat.cast_zero, sub_zero, abs_of_pos (by
        have h0 : (0 : ℝ) < Real.sqrt 2 / (m + 1 : ℝ) := by positivity
        exact h0.trans (ratApprox_gt m n))]
      have h1n : (1 : ℝ) / (n + 1 : ℝ) < ε / 2 := by
        have hn1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
        have hε2 : (0 : ℝ) < ε / 2 := by positivity
        rw [div_lt_iff₀ hn1]
        have hle : (N₁ : ℝ) ≤ (n : ℝ) := by exact_mod_cast le_max_left N₁ (N₂ + 1)
        have h1 : (1 : ℝ) < (ε / 2) * (N₁ : ℝ) := by
          rwa [div_lt_iff₀ hε2, mul_comm] at hN₁
        nlinarith
      linarith [ratApprox_lt m n]
    have hnV : ratApprox m n ∈ V := hball hn_dist
    exact ⟨(SequentialFan.pt m n, ratApprox m n), hUV ⟨hnU, hnV⟩, m, n, rfl⟩
  rw [hC_closed.closure_eq] at hmem_cl
  obtain ⟨m, n, hEq⟩ := hmem_cl
  exact SequentialFan.vertex_ne_pt m n (Prod.ext_iff.mp hEq).1

/-! ### Counterexample 4: `CoherentFan × OnePoint ℕ` is not coherent -/

/-- The sequence `((pt i 0), (i : OnePoint ℕ))` in `CoherentFan × OnePoint ℕ` is not compact,
since its second projection is `ℕ ⊆ OnePoint ℕ`. -/
private theorem not_isCompact_coherentFan_seq :
    ¬ IsCompact {p : CoherentFan × OnePoint ℕ |
      ∃ i : ℕ, p = (CoherentFan.pt i 0, (i : OnePoint ℕ))} := by
  intro hc
  have himg : IsCompact (Prod.snd ''
      {p : CoherentFan × OnePoint ℕ | ∃ i : ℕ, p = (CoherentFan.pt i 0, (i : OnePoint ℕ))}) :=
    hc.image continuous_snd
  have heq : Prod.snd ''
      {p : CoherentFan × OnePoint ℕ | ∃ i : ℕ, p = (CoherentFan.pt i 0, (i : OnePoint ℕ))} =
      range ((↑) : ℕ → OnePoint ℕ) := by
    ext y
    simp only [mem_image, mem_ofPred_eq, mem_range]
    constructor
    · rintro ⟨_, ⟨i, rfl⟩, rfl⟩; exact ⟨i, rfl⟩
    · rintro ⟨i, rfl⟩; exact ⟨(CoherentFan.pt i 0, (i : OnePoint ℕ)), ⟨i, rfl⟩, rfl⟩
  rw [heq] at himg
  have hcov : range ((↑) : ℕ → OnePoint ℕ) ⊆ ⋃ i : ℕ, {((i : ℕ) : OnePoint ℕ)} := by
    rintro _ ⟨i, rfl⟩
    exact mem_iUnion.mpr ⟨i, rfl⟩
  have hopen_pt : ∀ i : ℕ, IsOpen ({((i : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ)) := fun i ↦ by
    simpa only [image_singleton] using
      OnePoint.isOpenEmbedding_coe.isOpenMap {i} (isOpen_discrete {i})
  obtain ⟨t, ht⟩ := himg.elim_finite_subcover (fun i : ℕ ↦ {((i : ℕ) : OnePoint ℕ)}) hopen_pt hcov
  obtain ⟨k, hk⟩ := Infinite.exists_notMem_finset t
  have hmem : ((k : ℕ) : OnePoint ℕ) ∈ ⋃ i ∈ t, {((i : ℕ) : OnePoint ℕ)} :=
    ht ⟨k, rfl⟩
  simp only [mem_iUnion, mem_singleton_iff] at hmem
  obtain ⟨i, hit, hik⟩ := hmem
  have : k = i := OnePoint.coe_injective hik
  exact hk (this ▸ hit)

/-- Adding `(CoherentFan.pt 0 j, ∞)` to `{((pt i 0), i)}` produces a compact set in
`CoherentFan × OnePoint ℕ`. -/
private theorem isCompact_insert_coherentFan_seq (j : ℕ) :
    IsCompact (insert (CoherentFan.pt 0 j, (OnePoint.infty : OnePoint ℕ))
      {p : CoherentFan × OnePoint ℕ | ∃ i : ℕ, p = (CoherentFan.pt i 0, (i : OnePoint ℕ))}) := by
  refine isCompact_iff_finite_subcover.mpr fun {ι} U hUo hcov ↦ ?_
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_insert _ _))
  obtain ⟨A, B, hAo, hBo, hpA, hpB, hAB⟩ :=
    isOpen_prod_iff.mp (hUo i₀) _ _ hi₀
  obtain ⟨N, _, hNA⟩ :=
    (CoherentFan.hasBasis_nhds (CoherentFan.pt 0 j)).mem_iff.mp (hAo.mem_nhds hpA)
  obtain ⟨K, ⟨_, hK⟩, hKB⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.mp (hBo.mem_nhds hpB)
  have hfin : {i : ℕ | ((i : ℕ) : OnePoint ℕ) ∉ B}.Finite :=
    hK.finite_of_discrete.subset fun i hi ↦ by
      by_contra hiK
      exact hi (hKB (Or.inl ⟨i, hiK, rfl⟩))
  let bad : Set (CoherentFan × OnePoint ℕ) :=
    {p | ∃ i : ℕ, (i < N ∨ ((i : ℕ) : OnePoint ℕ) ∉ B) ∧
      p = (CoherentFan.pt i 0, (i : OnePoint ℕ))}
  have hbad_fin : bad.Finite := by
    refine (((finite_Iio N).union hfin).image
      (fun i : ℕ ↦ (CoherentFan.pt i 0, (i : OnePoint ℕ)))).subset ?_
    rintro _ ⟨i, hi, rfl⟩
    exact ⟨i, hi, rfl⟩
  have hbad_cov : bad ⊆ ⋃ i, U i := by
    intro p hp
    exact hcov (Or.inr (by rcases hp with ⟨i, _, rfl⟩; exact ⟨i, rfl⟩))
  obtain ⟨t, ht⟩ := hbad_fin.isCompact.elim_finite_subcover U hUo hbad_cov
  classical
  refine ⟨insert i₀ t, ?_⟩
  rintro p (rfl | ⟨i, rfl⟩)
  · exact mem_biUnion (Finset.mem_insert_self i₀ t) hi₀
  · by_cases hi : i < N ∨ ((i : ℕ) : OnePoint ℕ) ∉ B
    · have hmem := ht ⟨i, hi, rfl⟩
      simp only [mem_iUnion] at hmem ⊢
      obtain ⟨k, hk, hpk⟩ := hmem
      exact ⟨k, Finset.mem_insert_of_mem hk, hpk⟩
    · push Not at hi
      refine mem_biUnion (Finset.mem_insert_self i₀ t) (hAB ⟨hNA ?_, hi.2⟩)
      exact Or.inr ⟨i, 0, rfl, Or.inl hi.1⟩

/-- `CoherentFan × OnePoint ℕ` is not coherent: `K₁` and `K₂` are compact saturated subsets whose
intersection is `{((pt i 0), i)}`, which is not compact. -/
theorem coherentFanTimesOpcNaturals_not_coherentSpace :
    ¬ CoherentSpace (CoherentFan × OnePoint ℕ) := by
  intro hcoh
  let T : Set (CoherentFan × OnePoint ℕ) :=
    {p | ∃ i : ℕ, p = (CoherentFan.pt i 0, (i : OnePoint ℕ))}
  let K₁ := insert (CoherentFan.pt 0 0, (OnePoint.infty : OnePoint ℕ)) T
  let K₂ := insert (CoherentFan.pt 0 1, (OnePoint.infty : OnePoint ℕ)) T
  have hsat : ∀ S : Set (CoherentFan × OnePoint ℕ), IsSaturated S := by
    intro S
    rw [IsSaturated, saturation]
    ext x
    simp only [mem_sInter, mem_ofPred_eq]
    refine ⟨fun h ↦ ?_, fun h U ⟨_, hSU⟩ ↦ hSU h⟩
    by_contra hx
    exact h {x}ᶜ ⟨isOpen_compl_singleton, fun y hy hxy ↦ hx (hxy ▸ hy)⟩ rfl
  have hinter : K₁ ∩ K₂ = T := by
    ext p
    simp only [K₁, K₂, mem_inter_iff, mem_insert_iff]
    constructor
    · rintro ⟨rfl | hp, h2 | hp'⟩
      · exact absurd (Prod.ext_iff.mp h2).1 (fun h ↦ by cases h)
      · exact hp'
      · exact hp
      · exact hp
    · intro hp
      exact ⟨Or.inr hp, Or.inr hp⟩
  have hT_comp : IsCompact T := by
    rw [← hinter]
    exact hcoh.isCompact_inter K₁ K₂ (isCompact_insert_coherentFan_seq 0) (hsat K₁)
      (isCompact_insert_coherentFan_seq 1) (hsat K₂)
  exact not_isCompact_coherentFan_seq hT_comp

/-! ### Counterexample 5: `SupSpace B × SupSpace Bᶜ` is not second category -/

/-- The chosen stationary co-stationary subset of `ω₁` used for the complementary van Mill–Pol
sequence spaces. -/
noncomputable def vanMillPolStationary : Set OmegaOne :=
  FirstCountableCorsonNonEberlein.exists_ulam_partition.choose

theorem vanMillPolStationary_isStationary :
    FirstCountableCorsonNonEberlein.IsStationary vanMillPolStationary :=
  FirstCountableCorsonNonEberlein.exists_ulam_partition.choose_spec.choose_spec.1

theorem vanMillPolStationary_compl_isStationary :
    FirstCountableCorsonNonEberlein.IsStationary vanMillPolStationaryᶜ := by
  obtain ⟨A, -, hA, hdisj, -⟩ :=
    FirstCountableCorsonNonEberlein.exists_ulam_partition.choose_spec
  exact fun C hC ↦
    (hA 0 C hC).mono (inter_subset_inter_right _ fun _ hx ↦ disjoint_left.1 (hdisj 0).symm hx)

/-- The product of the two Baire summands of the van Mill–Pol Baire space is meagre, hence not of
second category. -/
theorem vanMillPolStationaryProduct_isMeagre_univ :
    IsMeagre (Set.univ : Set
      (OpenProblems.Solutions.StationaryBaire.SupSpace vanMillPolStationary ×
       OpenProblems.Solutions.StationaryBaire.SupSpace vanMillPolStationaryᶜ)) := by
  have hB : OpenProblems.Solutions.StationaryBaire.Unbounded vanMillPolStationary :=
    OpenProblems.Solutions.StationaryBaire.unbounded_of_isStationary
      vanMillPolStationary_isStationary
  have hBc : OpenProblems.Solutions.StationaryBaire.Unbounded vanMillPolStationaryᶜ :=
    OpenProblems.Solutions.StationaryBaire.unbounded_of_isStationary
      vanMillPolStationary_compl_isStationary
  have huniv : (Set.univ : Set _) = ⋃ n : ℕ,
      (OpenProblems.Solutions.StationaryBaire.interleave vanMillPolStationary
        vanMillPolStationaryᶜ n)ᶜ := by
    rw [← compl_iInter,
      OpenProblems.Solutions.StationaryBaire.iInter_interleave_eq_empty disjoint_compl_right,
      compl_empty]
  rw [huniv]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  change interior (closure _) = ∅
  have hcl : IsClosed (OpenProblems.Solutions.StationaryBaire.interleave vanMillPolStationary
      vanMillPolStationaryᶜ n)ᶜ :=
    (OpenProblems.Solutions.StationaryBaire.isOpen_interleave _ _ n).isClosed_compl
  rw [hcl.closure_eq, interior_compl,
    (OpenProblems.Solutions.StationaryBaire.dense_interleave hB hBc n).closure_eq, compl_univ]

/-- Negated form matching `¬ (¬ IsMeagre Set.univ)` for `second-category: false`. -/
theorem vanMillPolStationaryProduct_not_secondCategory :
    ¬ (¬ IsMeagre (Set.univ : Set
      (OpenProblems.Solutions.StationaryBaire.SupSpace vanMillPolStationary ×
       OpenProblems.Solutions.StationaryBaire.SupSpace vanMillPolStationaryᶜ))) :=
  not_not.mpr vanMillPolStationaryProduct_isMeagre_univ

/-- `SupSpace vanMillPolStationary` is nonempty. -/
instance vanMillPolStationaryFactor_nonempty :
    Nonempty (OpenProblems.Solutions.StationaryBaire.SupSpace vanMillPolStationary) := by
  obtain ⟨α, hα⟩ := (OpenProblems.Solutions.StationaryBaire.unbounded_of_isStationary
    vanMillPolStationary_isStationary).exists_gt_list [] ⊥
  exact ⟨⟨fun _ ↦ OpenProblems.Solutions.StationaryBaire.DOmega.toOmega.symm α, by
    simpa [OpenProblems.Solutions.StationaryBaire.seqSup] using hα.1⟩⟩

/-- `SupSpace vanMillPolStationaryᶜ` is nonempty. -/
instance vanMillPolCostationaryFactor_nonempty :
    Nonempty (OpenProblems.Solutions.StationaryBaire.SupSpace vanMillPolStationaryᶜ) := by
  obtain ⟨α, hα⟩ := (OpenProblems.Solutions.StationaryBaire.unbounded_of_isStationary
    vanMillPolStationary_compl_isStationary).exists_gt_list [] ⊥
  exact ⟨⟨fun _ ↦ OpenProblems.Solutions.StationaryBaire.DOmega.toOmega.symm α, by
    simpa [OpenProblems.Solutions.StationaryBaire.seqSup] using hα.1⟩⟩

/-- `SupSpace vanMillPolStationary` is a Baire space. -/
theorem vanMillPolStationaryFactor_baire :
    BaireSpace (OpenProblems.Solutions.StationaryBaire.SupSpace vanMillPolStationary) :=
  OpenProblems.Solutions.StationaryBaire.baireSpace_supSpace vanMillPolStationary_isStationary

/-- `SupSpace vanMillPolStationaryᶜ` is a Baire space. -/
theorem vanMillPolCostationaryFactor_baire :
    BaireSpace (OpenProblems.Solutions.StationaryBaire.SupSpace vanMillPolStationaryᶜ) :=
  OpenProblems.Solutions.StationaryBaire.baireSpace_supSpace
    vanMillPolStationary_compl_isStationary

/-! ### Counterexample 6: `SequentialFan × ContinuumSequentialFan` is not countably tight -/

/-- The continuum sequential fan `S_𝔠`, obtained from `ℕ → ℕ` copies of a convergent sequence by
identifying their limits to a single vertex. -/
def ContinuumSequentialFan : Type := Option ((ℕ → ℕ) × ℕ)

namespace ContinuumSequentialFan

/-- The vertex of the continuum sequential fan. -/
def vertex : ContinuumSequentialFan := (none : Option ((ℕ → ℕ) × ℕ))

/-- The `n`-th point of the `f`-th spine. -/
def pt (f : ℕ → ℕ) (n : ℕ) : ContinuumSequentialFan := (some (f, n) : Option ((ℕ → ℕ) × ℕ))

instance : Inhabited ContinuumSequentialFan := ⟨vertex⟩

theorem pt_ne_vertex (f : ℕ → ℕ) (n : ℕ) : pt f n ≠ vertex := Option.some_ne_none _

theorem vertex_ne_pt (f : ℕ → ℕ) (n : ℕ) : vertex ≠ pt f n := (pt_ne_vertex f n).symm

@[simp]
theorem pt_inj {f f' : ℕ → ℕ} {n n' : ℕ} : pt f n = pt f' n' ↔ f = f' ∧ n = n' :=
  Option.some_inj.trans Prod.ext_iff

/-- The filter of sets containing all but finitely many points of every spine. -/
def spineFilter : Filter ContinuumSequentialFan :=
  ⨆ f : ℕ → ℕ, Filter.map (pt f) cofinite

theorem mem_spineFilter {s : Set ContinuumSequentialFan} :
    s ∈ spineFilter ↔ ∀ f : ℕ → ℕ, {n | pt f n ∉ s}.Finite := by
  simp only [spineFilter, Filter.mem_iSup, Filter.mem_map, Filter.mem_cofinite]
  rfl

instance : TopologicalSpace ContinuumSequentialFan :=
  nhdsAdjoint vertex spineFilter

theorem isOpen_iff {U : Set ContinuumSequentialFan} :
    IsOpen U ↔ (vertex ∈ U → ∀ f : ℕ → ℕ, {n | pt f n ∉ U}.Finite) :=
  imp_congr_right fun _ ↦ mem_spineFilter

theorem isOpen_singleton_pt (f : ℕ → ℕ) (n : ℕ) : IsOpen ({pt f n} : Set ContinuumSequentialFan) :=
  isOpen_iff.mpr fun h ↦ (vertex_ne_pt f n h).elim

/-- The continuum sequential fan is Fréchet–Urysohn (hence countably tight). -/
instance : FrechetUrysohnSpace ContinuumSequentialFan where
  closure_subset_seqClosure s x hx := by
    cases x with
    | some fn =>
      obtain ⟨f, n⟩ := fn
      have hmem : pt f n ∈ s := by
        obtain ⟨y, hyU, hys⟩ := (mem_closure_iff.mp hx) {pt f n} (isOpen_singleton_pt f n) rfl
        exact (mem_singleton_iff.mp hyU) ▸ hys
      exact subset_seqClosure hmem
    | none =>
      by_cases hv : vertex ∈ s
      · exact subset_seqClosure hv
      · have hex : ∃ f : ℕ → ℕ, {n : ℕ | pt f n ∈ s}.Infinite := by
          by_contra hall
          push Not at hall
          have hsc_open : IsOpen sᶜ := by
            rw [isOpen_iff]
            intro _ f
            simpa using hall f
          obtain ⟨y, hyc, hys⟩ := (mem_closure_iff.mp hx) sᶜ hsc_open hv
          exact hyc hys
        obtain ⟨f, hf_inf⟩ := hex
        let φ : ℕ → ℕ := Nat.nth (fun n ↦ pt f n ∈ s)
        have hφ_strict : StrictMono φ := Nat.nth_strictMono hf_inf
        refine ⟨fun k ↦ pt f (φ k), fun k ↦ Nat.nth_mem_of_infinite hf_inf k, ?_⟩
        change Tendsto (fun k ↦ pt f (φ k)) atTop (𝓝 vertex)
        rw [tendsto_nhds]
        intro U hUo hvU
        have hfin : {n : ℕ | pt f n ∉ U}.Finite := (isOpen_iff.mp hUo) hvU f
        obtain ⟨N, _, hN⟩ := hfin.bddAbove.exists_ge 0
        change ∀ᶠ k in atTop, pt f (φ k) ∈ U
        rw [eventually_atTop]
        refine ⟨N + 1, fun k hk ↦ ?_⟩
        by_contra hnot
        have hle : φ k ≤ N := hN (φ k) hnot
        have hge : k ≤ φ k := hφ_strict.id_le k
        omega

end ContinuumSequentialFan

/-- `SequentialFan × ContinuumSequentialFan` is not countably tight. -/
theorem sequentialFanTimesContinuumFan_not_countablyTightSpace :
    ¬ CountablyTightSpace (SequentialFan × ContinuumSequentialFan) := by
  intro hct
  let A : Set (SequentialFan × ContinuumSequentialFan) :=
    {p | ∃ (f : ℕ → ℕ) (m n : ℕ), n ≤ f m ∧
      p = (SequentialFan.pt m n, ContinuumSequentialFan.pt f m)}
  have hv_cl : (SequentialFan.vertex, ContinuumSequentialFan.vertex) ∈ closure A := by
    rw [mem_closure_iff]
    intro W hWo hvW
    obtain ⟨U, V, hUo, hVo, hvU, hvV, hUV⟩ := isOpen_prod_iff.mp hWo _ _ hvW
    have hU_cof : ∀ m : ℕ, {n : ℕ | SequentialFan.pt m n ∉ U}.Finite :=
      fun m ↦ (SequentialFan.isOpen_iff.mp hUo) hvU m
    let g : ℕ → ℕ := fun m ↦ ((hU_cof m).bddAbove.exists_ge 0).choose + 1
    have hg : ∀ m n, g m ≤ n → SequentialFan.pt m n ∈ U := by
      intro m n hle
      by_contra hnot
      have h1 : n ≤ ((hU_cof m).bddAbove.exists_ge 0).choose :=
        ((hU_cof m).bddAbove.exists_ge 0).choose_spec.2 n hnot
      dsimp [g] at hle
      omega
    have hV_cof : {k : ℕ | ContinuumSequentialFan.pt g k ∉ V}.Finite :=
      (ContinuumSequentialFan.isOpen_iff.mp hVo) hvV g
    obtain ⟨M, _, hM⟩ := hV_cof.bddAbove.exists_ge 0
    set m := M + 1
    have hmV : ContinuumSequentialFan.pt g m ∈ V := by
      by_contra hnot
      have h1 : m ≤ M := hM m hnot
      omega
    exact ⟨(SequentialFan.pt m (g m), ContinuumSequentialFan.pt g m),
      hUV ⟨hg m (g m) le_rfl, hmV⟩, g, m, g m, le_rfl, rfl⟩
  obtain ⟨C, hCA, hCc, hvC⟩ := hct.out A _ hv_cl
  let F : Set (ℕ → ℕ) :=
    {f | ∃ m n : ℕ, (SequentialFan.pt m n, ContinuumSequentialFan.pt f m) ∈ C}
  have hFc : F.Countable := by
    have hsub : F ⊆ (fun p : SequentialFan × ContinuumSequentialFan ↦
        match p.snd with
        | some (f, _) => f
        | none => fun _ ↦ 0) '' C := by
      rintro f ⟨m, n, hmem⟩
      exact ⟨(SequentialFan.pt m n, ContinuumSequentialFan.pt f m), hmem, rfl⟩
    exact (hCc.image _).mono hsub
  by_cases hFne : F.Nonempty
  · obtain ⟨e, he⟩ := hFc.exists_eq_range hFne
    let g : ℕ → ℕ := fun m ↦ ((Finset.range (m + 1)).sup (fun j ↦ e j m)) + 1
    classical
    let H : (ℕ → ℕ) → ℕ := fun f ↦ if h : ∃ j, e j = f then h.choose else 0
    let U : Set SequentialFan :=
      insert SequentialFan.vertex {z | ∃ m n, g m ≤ n ∧ z = SequentialFan.pt m n}
    let V : Set ContinuumSequentialFan :=
      insert ContinuumSequentialFan.vertex
        {w | ∃ f k, H f ≤ k ∧ w = ContinuumSequentialFan.pt f k}
    have hUo : IsOpen U := by
      rw [SequentialFan.isOpen_iff]
      intro _ m
      refine (finite_Iio (g m)).subset fun n hn ↦ ?_
      by_contra hge
      simp only [mem_Iio, not_lt] at hge
      exact hn (Or.inr ⟨m, n, hge, rfl⟩)
    have hVo : IsOpen V := by
      rw [ContinuumSequentialFan.isOpen_iff]
      intro _ f
      refine (finite_Iio (H f)).subset fun k hk ↦ ?_
      by_contra hge
      simp only [mem_Iio, not_lt] at hge
      exact hk (Or.inr ⟨f, k, hge, rfl⟩)
    obtain ⟨p, hpUV, hpC⟩ :=
      (mem_closure_iff.mp hvC) (U ×ˢ V) (hUo.prod hVo) ⟨mem_insert _ _, mem_insert _ _⟩
    obtain ⟨f, m, n, hnle, rfl⟩ := hCA hpC
    have hfF : f ∈ F := ⟨m, n, hpC⟩
    have hf_ex : ∃ j, e j = f := by
      rw [he] at hfF
      exact hfF
    have hH_eq : e (H f) = f := by
      dsimp [H]
      simp only [hf_ex, ↓reduceDIte]
      exact hf_ex.choose_spec
    have hgn : g m ≤ n := by
      rcases hpUV.1 with h1 | ⟨m', n', hle, hEq⟩
      · exact (SequentialFan.pt_ne_vertex m n h1).elim
      · obtain ⟨rfl, rfl⟩ := SequentialFan.pt_inj.mp hEq
        exact hle
    have hHm : H f ≤ m := by
      rcases hpUV.2 with h2 | ⟨f', k', hle, hEq⟩
      · exact (ContinuumSequentialFan.pt_ne_vertex f m h2).elim
      · obtain ⟨rfl, rfl⟩ := ContinuumSequentialFan.pt_inj.mp hEq
        exact hle
    have hsup : e (H f) m ≤ (Finset.range (m + 1)).sup (fun j ↦ e j m) :=
      Finset.le_sup (f := fun j ↦ e j m) (Finset.mem_range.mpr (Nat.lt_succ_of_le hHm))
    rw [hH_eq] at hsup
    dsimp [g] at hgn
    omega
  · have hCempty : C = ∅ := by
      ext p
      simp only [mem_empty_iff_false, iff_false]
      intro hpC
      obtain ⟨f, m, n, _, rfl⟩ := hCA hpC
      exact hFne ⟨f, m, n, hpC⟩
    rw [hCempty, closure_empty] at hvC
    exact hvC

end TopologyByExample.CoreProductTransfers
