/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PortBouquetDispersion
public import TopologyByExample.Theorems.PseudocompactMeta
public import TopologyByExample.Spaces.SharpBouquetModels
public import TopologyByExample.Spaces.AmalgamBouquetValues
public import TopologyByExample.Spaces.SheetWedge
public import TopologyByExample.Spaces.SeqThinFamily
public import TopologyByExample.Spaces.SeqUniformBridgeTree
import TopologyByExample.Theorems.TinyBundle014

/-!
# Bouquets with a shared dispersion point and sequentially discrete bouquets

We form bouquets of copies of seven biconnected paracompact spaces over an arbitrary base. In the
first three models the copies share a dispersion point: the union of the rationally tilted sheets of
the Knaster–Kuratowski fan, and the norm-shell dispersion extensions of two sequence-split spaces.
The other four models are sequentially discrete trees of bridges, and the copies share a set of
apexes.

## Main definitions

* `TopologyByExample.SheetBouquet.Sharp`, `SheetBouquet.Final`: bouquets of the tilted sheets.
* `TopologyByExample.ShellBouquet.Meagre`, `ShellBouquet.Baire`: bouquets of the dispersion
  extensions.
* `TopologyByExample.SeqTreeBouquet.Thin`, `Rim`, `Uniform`, `Rich`: bouquets of the trees.

## Main results

* `TopologyByExample.SharpBouquet.port_separation`, `port_coverings`, `port_chains`: the transfer
  theorems, for all models at once.
* the theorems `separation`, `coverings`, `chains`, `dispersion` and `size` for each bouquet.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample

namespace SharpBouquet

open PortBouquet (Other)

variable {Y : Type} {P : Set Y} (B : Type*) (p₀ : P) (p₁ : Other p₀)
variable [TopologicalSpace Y] [TopologicalSpace B]

/-- Separation axioms and paracompactness of a sharp bouquet of copies of a paracompact space. -/
theorem port_separation [T35Space Y] [ParacompactSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) (hn : (𝓝[≠] p₀.val).NeBot) :
    (T1Space B → T1Space (Space B p₀ p₁ false)) ∧
    (T2Space B → T2Space (Space B p₀ p₁ false)) ∧
    (T25Space B → T25Space (Space B p₀ p₁ false)) ∧
    (T25Space (Space B p₀ p₁ false) → T25Space B) ∧
    (FunctionallyHausdorffSpace B → FunctionallyHausdorffSpace (Space B p₀ p₁ false)) ∧
    (FunctionallyHausdorffSpace (Space B p₀ p₁ false) → FunctionallyHausdorffSpace B) ∧
    (RegularSpace B → RegularSpace (Space B p₀ p₁ false)) ∧
    (RegularSpace (Space B p₀ p₁ false) → RegularSpace B) ∧
    (CompletelyRegularSpace B → CompletelyRegularSpace (Space B p₀ p₁ false)) ∧
    (CompletelyRegularSpace (Space B p₀ p₁ false) → CompletelyRegularSpace B) ∧
    (T2Space B → ParacompactSpace B → NormalSpace (Space B p₀ p₁ false)) ∧
    (NormalSpace (Space B p₀ p₁ false) → NormalSpace B) ∧
    (T2Space B → ParacompactSpace B → ParacompactSpace (Space B p₀ p₁ false)) ∧
    (ParacompactSpace (Space B p₀ p₁ false) → ParacompactSpace B) ∧
    SemiregularSpace (Space B p₀ p₁ false) := by
  have he := isClosedEmbedding_base B p₀ p₁ false hP
  obtain ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩ := separation_transfers B p₀ p₁ hP false
  exact ⟨fun _ ↦ t1Space B _ _ _ hP, fun _ ↦ t2Space B _ _ _ hP, h₁, h₂,
    (functionallyHausdorffSpace_iff B p₀ p₁ hP).mpr,
    (functionallyHausdorffSpace_iff B p₀ p₁ hP).mp, h₃, h₄, h₅, h₆,
    fun _ _ ↦ normalSpace B _ _ _ hP, fun _ ↦ he.normalSpace,
    fun _ _ ↦ paracompactSpace B _ _ _ hP, fun _ ↦ he.paracompactSpace,
    semiregularSpace B p₀ p₁ hP hn⟩

/-- Covering properties and sequences in a sharp bouquet of copies of a sequentially discrete
paracompact space. -/
theorem port_coverings [Nonempty B] [T2Space Y] [ParacompactSpace Y] [SequentiallyDiscreteSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) (hY : ContainsBetaNat Y) :
    (MetacompactSpace B → MetacompactSpace (Space B p₀ p₁ false)) ∧
    (MetacompactSpace (Space B p₀ p₁ false) → MetacompactSpace B) ∧
    (CountablyMetacompactSpace B → CountablyMetacompactSpace (Space B p₀ p₁ false)) ∧
    (CountablyMetacompactSpace (Space B p₀ p₁ false) → CountablyMetacompactSpace B) ∧
    (CountablyParacompactSpace (Space B p₀ p₁ false) → CountablyParacompactSpace B) ∧
    (SequentiallyDiscreteSpace B → SequentiallyDiscreteSpace (Space B p₀ p₁ false)) ∧
    (SequentiallyDiscreteSpace (Space B p₀ p₁ false) → SequentiallyDiscreteSpace B) ∧
    ContainsBetaNat (Space B p₀ p₁ false) := by
  have he := isClosedEmbedding_base B p₀ p₁ false hP
  refine ⟨(metacompactSpace_iff' B p₀ p₁ false hP).mpr, (metacompactSpace_iff' B p₀ p₁ false hP).mp,
    (countablyMetacompactSpace_iff' B p₀ p₁ false hP).mpr,
    (countablyMetacompactSpace_iff' B p₀ p₁ false hP).mp, fun _ ↦ he.countablyParacompactSpace,
    (sequentiallyDiscreteSpace_iff B p₀ p₁ false hP).mpr,
    (sequentiallyDiscreteSpace_iff B p₀ p₁ false hP).mp, ?_⟩
  obtain ⟨f, hf⟩ := hY.out
  exact ⟨_, (embedding_copy B p₀ p₁ false (Classical.arbitrary B)).comp hf⟩

/-- Bouquets of copies of a noncompact paracompact Hausdorff space that is connected and has more
than one point: chains, real-valued functions, and countability of the base. -/
theorem port_chains [Nonempty B] [T35Space Y] [ParacompactSpace Y] [Nontrivial Y]
    (hP : IsClosed P) (hn : (Pᶜ).Nonempty) (hY : ¬CompactSpace Y) :
    ¬PseudocompactSpace (Space B p₀ p₁ false) ∧ ¬StronglyConnectedSpace (Space B p₀ p₁ false) ∧
    ((∀ S : Set (Set (Space B p₀ p₁ false)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) → Countable B) ∧
    (LindelofSpace (Space B p₀ p₁ false) → Countable B) :=
  ⟨not_pseudocompactSpace B p₀ p₁ false fun _ ↦ hY compactSpace_of_pseudocompact_metacompact,
    not_stronglyConnectedSpace B p₀ p₁ false
      not_stronglyConnectedSpace_of_functionallyHausdorffSpace,
    countable_of_ccc B p₀ p₁ false hP hn, fun _ ↦ countable_of_lindelofSpace B p₀ p₁ false hP hn⟩

/-- A bouquet has no dispersion point if its model has none. -/
theorem not_hasDispersionPoint [Nonempty B] [PreconnectedSpace Y] [Nontrivial Y]
    (h : ¬HasDispersionPoint Y) : ¬HasDispersionPoint (Space B p₀ p₁ false) := by
  intro hw
  obtain ⟨w, hw⟩ := hw.exists_point
  have he := embedding_copy B p₀ p₁ false (Classical.arbitrary B)
  have key (y : Y) (hy : ∀ z, copy B p₀ p₁ false (Classical.arbitrary B) z = w → z = y) :
      HasDispersionPoint Y := by
    refine ⟨y, fun C hC hc x hx z hz ↦ he.injective (hw _ ?_
      (hc.image _ he.continuous.continuousOn) (mem_image_of_mem _ hx) (mem_image_of_mem _ hz))⟩
    rintro _ ⟨v, hv, rfl⟩ hvw
    exact hC hv (hy v hvw)
  by_cases hr : ∃ y, copy B p₀ p₁ false (Classical.arbitrary B) y = w
  · obtain ⟨y, rfl⟩ := hr
    exact h (key y fun z hz ↦ he.injective hz)
  · exact h (key (Classical.arbitrary Y) fun z hz ↦ (hr ⟨z, hz⟩).elim)

/-- A bouquet of copies of a space of the second category is of the second category, if the ports
are not isolated. -/
theorem not_isMeagre [Nonempty B] (hP : ∀ s ⊆ P, IsClosed s)
    (hn : ∀ p : P, (𝓝[≠] p.val).NeBot) (h : ¬IsMeagre (univ : Set Y)) :
    ¬IsMeagre (univ : Set (Space B p₀ p₁ false)) := by
  intro hm
  have ho := (hP P Subset.rfl).isOpen_compl
  let g : (Pᶜ : Set Y) → Space B p₀ p₁ false :=
    fun y ↦ copy B p₀ p₁ false (Classical.arbitrary B) y.val
  have hg : IsOpenMap g := fun U hU ↦ by
    rw [show g '' U = copy B p₀ p₁ false (Classical.arbitrary B) '' (Subtype.val '' U) by
      rw [← image_comp]
      rfl]
    refine open_copy B p₀ p₁ false _ (ho.isOpenMap_subtypeVal U hU) ?_
    rintro _ ⟨z, -, rfl⟩
    exact z.property
  have hc := hm.preimage_of_isOpenMap
    ((continuous_copy B p₀ p₁ false _).comp continuous_subtypeVal) hg
  rw [preimage_univ] at hc
  have hc' := IsInducing.subtypeVal.isMeagre_image hc
  rw [image_univ, Subtype.range_coe] at hc'
  have hPn : IsNowhereDense P := by
    rw [(hP P Subset.rfl).isNowhereDense_iff, eq_empty_iff_forall_notMem]
    intro x hx
    have hs : IsOpen ({x} : Set Y) := by
      convert isOpen_interior.sdiff (hP (interior P \ {x}) (sdiff_subset.trans interior_subset))
      rw [sdiff_sdiff_right_self, inter_eq_right.mpr (singleton_subset_iff.mpr hx)]
    exact (hn ⟨x, interior_subset hx⟩).ne ((isOpen_singleton_iff_punctured_nhds x).mp hs)
  exact h ((hc'.union hPn.isMeagre).mono (by rw [compl_union_self]))

end SharpBouquet

/-! ### Two ports -/

namespace TwoPorts

variable {Y : Type} [TopologicalSpace Y] [Nontrivial Y] (y : Y)

/-- A point other than `y`. -/
def foot : Y := (exists_ne y).choose

/-- The two ports: the point `y` and another point. -/
def ports : Set Y := {foot y, y}

/-- The port at which the copies are attached to the base. -/
def footPort : ports y := ⟨foot y, mem_insert _ _⟩

/-- The port `y`, which the copies share. -/
def apexPort : PortBouquet.Other (footPort y) :=
  ⟨⟨y, mem_insert_of_mem _ rfl⟩, fun h ↦ (exists_ne y).choose_spec (congrArg Subtype.val h).symm⟩

omit [TopologicalSpace Y] in
theorem apexPort_point : (apexPort y).point.val = y := rfl

theorem closed [T1Space Y] : ∀ s ⊆ ports y, IsClosed s := fun _ hs ↦
  ((toFinite ({foot y, y} : Set Y)).subset hs).isClosed

theorem outside [T1Space Y] [PreconnectedSpace Y] : ((ports y)ᶜ).Nonempty := by
  have : Infinite Y := PreconnectedSpace.infinite
  exact (toFinite ({foot y, y} : Set Y)).infinite_compl.nonempty

end TwoPorts

/-- A meagre nonempty compact Hausdorff space does not exist. -/
private theorem not_compactSpace_of_isMeagre {X : Type*} [TopologicalSpace X] [T2Space X]
    [Nonempty X] (h : IsMeagre (univ : Set X)) : ¬CompactSpace X := fun _ ↦
  not_isMeagre_univ_of_baireSpace h

/-- An infinite set all of whose subsets are closed excludes compactness. -/
private theorem not_compactSpace_of_closed {X : Type*} [TopologicalSpace X] {P : Set X}
    (hP : ∀ s ⊆ P, IsClosed s) (hi : P.Infinite) : ¬CompactSpace X := fun _ ↦ by
  have : DiscreteTopology P := discreteTopology_iff_isOpen_singleton.mpr fun x ↦ by
    have := (hP (P \ {x.val}) sdiff_subset).isOpen_compl.preimage
      (continuous_subtypeVal (p := (· ∈ P)))
    convert this
    ext ⟨z, hz⟩
    simp [Subtype.ext_iff]
  have : CompactSpace P := isCompact_iff_compactSpace.mp (hP P Subset.rfl).isCompact
  exact hi (finite_coe_iff.mp finite_of_compact_of_discrete)

/-! ### The tilted sheets -/

namespace SheetBouquet

open TwoPorts KnasterKuratowskiSheets

/-- The sharp bouquet of copies of the tilted sheets, with a shared dispersion point. -/
abbrev Sharp (B : Type*) :=
  SharpBouquet.Space B (footPort SheetWedge.center) (apexPort SheetWedge.center) false

/-- The bouquet of copies of the tilted sheets with the final topology. -/
abbrev Final (B : Type*) := PortBouquet.Space B (footPort SheetWedge.center)

/-- The bouquet contains the shared dispersion point, also over the empty base. -/
instance (B : Type*) : Nonempty (Final B) := ⟨PortBouquet.shared B _ (apexPort _)⟩

/-- The union of the sheets has the cardinality of the continuum. -/
theorem card_model : #Sheets = 𝔠 := by
  apply le_antisymm
  · exact (mk_subtype_le _).trans (by simp [mk_prod, mk_real, continuum_mul_self])
  · rw [← FanCardinality.punctured]
    refine mk_le_of_injective (f := fun z : PuncturedKnasterKuratowskiFan ↦
      (⟨sheetPt ⟨z.val, Or.inr z.property⟩ 0, ⟨(⟨z.val, Or.inr z.property⟩, 0), rfl⟩⟩ : Sheets))
      fun a b h ↦ ?_
    exact Subtype.ext (congrArg (fun u : Sheets ↦ u.val.1) h)

private theorem notCompact : ¬CompactSpace Sheets :=
  not_compactSpace_of_isMeagre SheetWedge.firstCategory

private theorem notSC : ¬StronglyConnectedSpace Sheets :=
  not_stronglyConnectedSpace_of_functionallyHausdorffSpace

private theorem notPC : ¬PseudocompactSpace Sheets := fun _ ↦
  notCompact compactSpace_of_pseudocompact_metacompact

private theorem notSD : ¬SequentiallyDiscreteSpace Sheets :=
  have : (𝓝[≠] SheetWedge.center).NeBot := neBot_of_preconnected _
  not_sequentiallyDiscreteSpace_of_neBot SheetWedge.center

private theorem point : IsTotallyDisconnected ({SheetWedge.center}ᶜ : Set Sheets) :=
  KnasterKuratowskiSheets.hasDispersionPoint.exists_point.choose_spec

variable (B : Type*) [TopologicalSpace B] [Nonempty B]

omit [Nonempty B] in
/-- Separation axioms of the sharp sheet bouquet. -/
theorem sharp_separation :
    (T1Space B → T1Space (Sharp B)) ∧ (T2Space B → T2Space (Sharp B)) ∧
    (T25Space B → T25Space (Sharp B)) ∧ (T25Space (Sharp B) → T25Space B) ∧
    (FunctionallyHausdorffSpace B → FunctionallyHausdorffSpace (Sharp B)) ∧
    (FunctionallyHausdorffSpace (Sharp B) → FunctionallyHausdorffSpace B) ∧
    (RegularSpace B → RegularSpace (Sharp B)) ∧ (RegularSpace (Sharp B) → RegularSpace B) ∧
    (CompletelyRegularSpace B → CompletelyRegularSpace (Sharp B)) ∧
    (CompletelyRegularSpace (Sharp B) → CompletelyRegularSpace B) ∧
    (T2Space B → ParacompactSpace B → NormalSpace (Sharp B)) ∧
    (NormalSpace (Sharp B) → NormalSpace B) ∧
    (T2Space B → ParacompactSpace B → ParacompactSpace (Sharp B)) ∧
    (ParacompactSpace (Sharp B) → ParacompactSpace B) ∧ SemiregularSpace (Sharp B) :=
  SharpBouquet.port_separation B (footPort SheetWedge.center) (apexPort SheetWedge.center)
    (closed _) (neBot_of_preconnected _)

/-- Bases, sequences and countable covers in the sharp sheet bouquet. -/
theorem sharp_convergence :
    (FirstCountableTopology B → FirstCountableTopology (Sharp B)) ∧
    (FirstCountableTopology (Sharp B) → FirstCountableTopology B) ∧
    (CountablyTightSpace B → CountablyTightSpace (Sharp B)) ∧
    (CountablyTightSpace (Sharp B) → CountablyTightSpace B) ∧
    (FrechetUrysohnSpace (Sharp B) → FrechetUrysohnSpace B) ∧
    (SequentialSpace (Sharp B) → SequentialSpace B) ∧
    (SigmaLocallyFiniteBase B → SigmaLocallyFiniteBase (Sharp B)) ∧
    (SigmaLocallyFiniteBase (Sharp B) → SigmaLocallyFiniteBase B) ∧
    ¬SequentiallyDiscreteSpace (Sharp B) := by
  obtain ⟨h₁, h₂, h₃, h₄⟩ := SharpBouquet.convergence_transfers B (footPort SheetWedge.center)
    (apexPort SheetWedge.center) (closed _) false
  exact ⟨(SharpBouquet.firstCountable_iff B _ _ (closed _)).mp,
    (SharpBouquet.firstCountable_iff B _ _ (closed _)).mpr, h₁, h₂, h₃, h₄,
    (SharpBouquet.sigmaLocallyFiniteBase_iff B _ _ (closed _)).mpr,
    (SharpBouquet.sigmaLocallyFiniteBase_iff B _ _ (closed _)).mp,
    SharpBouquet.notSD B _ _ false notSD⟩

omit [Nonempty B] in
/-- Covering properties and complete normality of the sharp sheet bouquet. -/
theorem sharp_coverings :
    (CompletelyNormalSpace B → CompletelyNormalSpace (Sharp B)) ∧
    (CompletelyNormalSpace (Sharp B) → CompletelyNormalSpace B) ∧
    (PerfectlyNormalSpace B → PerfectlyNormalSpace (Sharp B)) ∧
    (PerfectlyNormalSpace (Sharp B) → PerfectlyNormalSpace B) ∧
    (MetacompactSpace B → MetacompactSpace (Sharp B)) ∧
    (MetacompactSpace (Sharp B) → MetacompactSpace B) ∧
    (CountablyMetacompactSpace B → CountablyMetacompactSpace (Sharp B)) ∧
    (CountablyMetacompactSpace (Sharp B) → CountablyMetacompactSpace B) ∧
    (CountablyParacompactSpace B → CountablyParacompactSpace (Sharp B)) ∧
    (CountablyParacompactSpace (Sharp B) → CountablyParacompactSpace B) :=
  ⟨(SharpBouquet.completelyNormal_iff B _ _ false (closed _)).mp,
    (SharpBouquet.completelyNormal_iff B _ _ false (closed _)).mpr,
    (SharpBouquet.perfectlyNormal_iff B _ _ false (closed _)).mp,
    (SharpBouquet.perfectlyNormal_iff B _ _ false (closed _)).mpr,
    (SharpBouquet.metacompactSpace_iff B _ _ false (closed _)).mpr,
    (SharpBouquet.metacompactSpace_iff B _ _ false (closed _)).mp,
    (SharpBouquet.countablyMetacompactSpace_iff B _ _ false (closed _)).mpr,
    (SharpBouquet.countablyMetacompactSpace_iff B _ _ false (closed _)).mp,
    (SharpBouquet.countablyParacompactSpace_iff B _ _ false (closed _)).mpr,
    (SharpBouquet.countablyParacompactSpace_iff B _ _ false (closed _)).mp⟩

/-- Dispersion, category and chains in the sharp sheet bouquet. -/
theorem sharp_dispersion :
    (TotallyDisconnectedSpace B → HasDispersionPoint (Sharp B)) ∧
    IsMeagre (univ : Set (Sharp B)) ∧
    ¬PseudocompactSpace (Sharp B) ∧ ¬StronglyConnectedSpace (Sharp B) ∧
    ((∀ S : Set (Set (Sharp B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) → Countable B) ∧
    (LindelofSpace (Sharp B) → Countable B) ∧
    (Countable B → SeparableSpace (Sharp B)) ∧ (Countable B → LindelofSpace (Sharp B)) := by
  obtain ⟨h₁, h₂, h₃, h₄⟩ := SharpBouquet.port_chains B (footPort SheetWedge.center)
    (apexPort SheetWedge.center) (closed _ _ Subset.rfl) (outside _) notCompact
  exact ⟨fun _ ↦ SharpBouquet.hasDispersionPoint B _ _ false (closed _) (apexPort _) point,
    SharpBouquet.meagre B _ _ false SheetWedge.firstCategory, h₁, h₂, h₃, h₄,
    fun _ ↦ SharpBouquet.separableSpace B _ _ false, fun _ ↦ SharpBouquet.lindelofSpace B _ _ false⟩

omit [TopologicalSpace B] in
/-- Cardinality of the sharp sheet bouquet. -/
theorem sharp_size :
    (#B ≤ 𝔠 → #(Sharp B) = 𝔠) ∧ (#(Sharp B) ≤ 𝔠 → #B ≤ 𝔠) ∧
    (#B ≤ 2 ^ 𝔠 → #(Sharp B) ≤ 2 ^ 𝔠) ∧ (#(Sharp B) ≤ 2 ^ 𝔠 → #B ≤ 2 ^ 𝔠) := by
  have h : #(Sharp B) = max #B 𝔠 := SharpBouquet.size B _ _ false card_model
  rw [h]
  exact ⟨max_eq_right, (le_max_left _ _).trans, fun h ↦ max_le h (cantor _).le,
    (le_max_left _ _).trans⟩

/-- Separation axioms of the sheet bouquet with the final topology. -/
theorem final_separation :
    (T1Space B → T1Space (Final B)) ∧ (T2Space B → T2Space (Final B)) ∧
    (T25Space B → T25Space (Final B)) ∧ (T25Space (Final B) → T25Space B) ∧
    (FunctionallyHausdorffSpace B → FunctionallyHausdorffSpace (Final B)) ∧
    (FunctionallyHausdorffSpace (Final B) → FunctionallyHausdorffSpace B) ∧
    (RegularSpace B → RegularSpace (Final B)) ∧ (RegularSpace (Final B) → RegularSpace B) ∧
    (CompletelyRegularSpace B → CompletelyRegularSpace (Final B)) ∧
    (CompletelyRegularSpace (Final B) → CompletelyRegularSpace B) ∧
    (NormalSpace (Final B) → NormalSpace B) ∧
    (ParacompactSpace (Final B) → ParacompactSpace B) ∧ SemiregularSpace (Final B) :=
  ⟨fun _ ↦ PortAdjunction.t1Space (closed _),
    PortBouquet.separation_transfers B _ (closed _) (apexPort _) fun _ ↦ neBot_of_preconnected _⟩

omit [Nonempty B] in
/-- Normality and paracompactness of the sheet bouquet with the final topology. -/
theorem final_normality :
    (NormalSpace B → NormalSpace (Final B)) ∧
    (NormalSpace B → ParacompactSpace B → ParacompactSpace (Final B)) ∧
    (CompletelyNormalSpace B → CompletelyNormalSpace (Final B)) ∧
    (CompletelyNormalSpace (Final B) → CompletelyNormalSpace B) ∧
    (PerfectlyNormalSpace B → PerfectlyNormalSpace (Final B)) ∧
    (PerfectlyNormalSpace (Final B) → PerfectlyNormalSpace B) := by
  have he := (PortBouquet.isClosedEmbedding_base B (footPort SheetWedge.center)
    (closed _)).isInducing
  refine ⟨fun _ ↦ ?_, fun _ _ ↦ ?_, fun _ ↦ ?_, fun _ ↦ he.completelyNormalSpace, fun _ ↦ ?_,
    fun _ ↦ he.perfectlyNormalSpace⟩
  · let : NormalSpace (B ⊕ PortBouquet.Other (footPort SheetWedge.center)) :=
      normalSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
    exact PortAdjunction.normalSpace (closed _)
  · let : NormalSpace (B ⊕ PortBouquet.Other (footPort SheetWedge.center)) :=
      normalSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
    let : ParacompactSpace (B ⊕ PortBouquet.Other (footPort SheetWedge.center)) :=
      paracompactSpace_sum_iff.mpr ⟨inferInstance, paracompactSpace_of_pseudoMetrizableSpace⟩
    exact PortAdjunction.paracompactSpace (closed _)
  · have : CompletelyNormalSpace (B ⊕ PortBouquet.Other (footPort SheetWedge.center)) :=
      inferInstance
    exact PortAdjunction.completelyNormalSpace (closed _)
  · let : PerfectlyNormalSpace (B ⊕ PortBouquet.Other (footPort SheetWedge.center)) :=
      perfectlyNormalSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
    exact PortAdjunction.perfectlyNormalSpace (closed _)

/-- Sequences in the sheet bouquet with the final topology. -/
theorem final_convergence :
    (CountablyTightSpace B → CountablyTightSpace (Final B)) ∧
    (CountablyTightSpace (Final B) → CountablyTightSpace B) ∧
    (SequentialSpace B → SequentialSpace (Final B)) ∧
    (SequentialSpace (Final B) → SequentialSpace B) ∧
    (T1Space B → FrechetUrysohnSpace (Final B) → DiscreteTopology B) ∧
    (DiscreteTopology B → FrechetUrysohnSpace (Final B)) ∧
    (FirstCountableTopology (Final B) → Finite B) ∧ ¬SequentiallyDiscreteSpace (Final B) := by
  obtain ⟨h₁, h₂, h₃, h₄, h₅⟩ := PortBouquet.convergence_transfers B
    (footPort SheetWedge.center) (closed _) (neBot_of_preconnected _)
  refine ⟨h₁, h₂, h₃, h₄, h₅, fun _ ↦ PortBouquet.frechet B _ (closed _), fun h ↦ ?_,
    PortBouquet.notSD B _ notSD⟩
  by_contra hn
  have : Infinite B := not_finite_iff_infinite.mp hn
  refine PortBouquet.not_isCountablyGenerated_nhds_shared B _ (apexPort SheetWedge.center)
    (fun _ hV hq ↦ exists_notMem_of_isOpen (closed _) (fun x hx ↦ ?_) hV hq) inferInstance
  exact (neBot_of_preconnected x).ne ((isOpen_singleton_iff_punctured_nhds x).mp hx)

/-- Covering properties of the sheet bouquet with the final topology. -/
theorem final_coverings :
    (MetacompactSpace B → MetacompactSpace (Final B)) ∧
    (MetacompactSpace (Final B) → MetacompactSpace B) ∧
    (CountablyMetacompactSpace B → CountablyMetacompactSpace (Final B)) ∧
    (CountablyMetacompactSpace (Final B) → CountablyMetacompactSpace B) ∧
    (CountablyParacompactSpace B → CountablyParacompactSpace (Final B)) ∧
    (CountablyParacompactSpace (Final B) → CountablyParacompactSpace B) :=
  PortBouquet.covering_transfers B _ (closed _)

/-- Dispersion, category and chains in the sheet bouquet with the final topology. -/
theorem final_dispersion :
    (TotallyDisconnectedSpace B → HasDispersionPoint (Final B)) ∧
    IsMeagre (univ : Set (Final B)) ∧
    ¬PseudocompactSpace (Final B) ∧ ¬StronglyConnectedSpace (Final B) ∧
    ((∀ S : Set (Set (Final B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) → Countable B) ∧
    (LindelofSpace (Final B) → Countable B) := by
  let q := apexPort SheetWedge.center
  have hc := PortBouquet.continuous_toSharp B (footPort SheetWedge.center) q
  have hs := PortBouquet.surjective_toSharp B (footPort SheetWedge.center) q
  refine ⟨fun _ ↦ PortBouquet.hasDispersionPoint B _ (closed _) q point,
    PortBouquet.meagre B _ SheetWedge.firstCategory, PortBouquet.not_pseudocompactSpace B _ notPC,
    PortBouquet.not_stronglyConnectedSpace B _ notSC, fun h ↦ ?_, fun _ ↦ ?_⟩
  · exact SharpBouquet.countable_of_ccc B _ q false (closed _ _ Subset.rfl) (outside _)
      (ccc_of_continuous_surjective hc hs h)
  · have : LindelofSpace (Sharp B) := .of_continuous_surjective hc hs
    exact SharpBouquet.countable_of_lindelofSpace B _ q false (closed _ _ Subset.rfl) (outside _)

omit [TopologicalSpace B] in
/-- Cardinality of the sheet bouquet with the final topology. -/
theorem final_size :
    (#B ≤ 𝔠 → #(Final B) = 𝔠) ∧ (#(Final B) ≤ 𝔠 → #B ≤ 𝔠) ∧
    (#B ≤ 2 ^ 𝔠 → #(Final B) ≤ 2 ^ 𝔠) ∧ (#(Final B) ≤ 2 ^ 𝔠 → #B ≤ 2 ^ 𝔠) := by
  have h : #(Final B) = max #B 𝔠 := PortBouquet.size B _ card_model
  rw [h]
  exact ⟨max_eq_right, (le_max_left _ _).trans, fun h ↦ max_le h (cantor _).le,
    (le_max_left _ _).trans⟩

end SheetBouquet

/-! ### The norm-shell dispersion extensions -/

namespace ShellBouquet

open TwoPorts ErdosSplit

/-- The dispersion point of the meagre extension. -/
def meagreApex : DispersionMeagre := DispersionMeagre.hasDispersionPoint.exists_point.choose

/-- The dispersion point of the Baire extension. -/
def baireApex : DispersionBaire := DispersionBaire.hasDispersionPoint.exists_point.choose

/-- The sharp bouquet of copies of the meagre extension, with a shared dispersion point. -/
abbrev Meagre (B : Type*) :=
  SharpBouquet.Space B (footPort meagreApex) (apexPort meagreApex) false

/-- The sharp bouquet of copies of the Baire extension, with a shared dispersion point. -/
abbrev Baire (B : Type*) :=
  SharpBouquet.Space B (footPort baireApex) (apexPort baireApex) false

variable (B : Type*) [TopologicalSpace B] [Nonempty B]

omit [Nonempty B] in
/-- Separation axioms of the bouquet of the meagre extensions. -/
theorem meagre_separation :
    (T1Space B → T1Space (Meagre B)) ∧ (T2Space B → T2Space (Meagre B)) ∧
    (T25Space B → T25Space (Meagre B)) ∧ (T25Space (Meagre B) → T25Space B) ∧
    (FunctionallyHausdorffSpace B → FunctionallyHausdorffSpace (Meagre B)) ∧
    (FunctionallyHausdorffSpace (Meagre B) → FunctionallyHausdorffSpace B) ∧
    (RegularSpace B → RegularSpace (Meagre B)) ∧ (RegularSpace (Meagre B) → RegularSpace B) ∧
    (CompletelyRegularSpace B → CompletelyRegularSpace (Meagre B)) ∧
    (CompletelyRegularSpace (Meagre B) → CompletelyRegularSpace B) ∧
    (T2Space B → ParacompactSpace B → NormalSpace (Meagre B)) ∧
    (NormalSpace (Meagre B) → NormalSpace B) ∧
    (T2Space B → ParacompactSpace B → ParacompactSpace (Meagre B)) ∧
    (ParacompactSpace (Meagre B) → ParacompactSpace B) ∧ SemiregularSpace (Meagre B) :=
  SharpBouquet.port_separation B (footPort meagreApex)
    (apexPort meagreApex) (closed _) (neBot_of_preconnected _)

/-- Covering properties and sequences in the bouquet of the meagre extensions. -/
theorem meagre_coverings :
    (MetacompactSpace B → MetacompactSpace (Meagre B)) ∧
    (MetacompactSpace (Meagre B) → MetacompactSpace B) ∧
    (CountablyMetacompactSpace B → CountablyMetacompactSpace (Meagre B)) ∧
    (CountablyMetacompactSpace (Meagre B) → CountablyMetacompactSpace B) ∧
    (CountablyParacompactSpace (Meagre B) → CountablyParacompactSpace B) ∧
    (SequentiallyDiscreteSpace B → SequentiallyDiscreteSpace (Meagre B)) ∧
    (SequentiallyDiscreteSpace (Meagre B) → SequentiallyDiscreteSpace B) ∧
    ContainsBetaNat (Meagre B) :=
  SharpBouquet.port_coverings B (footPort meagreApex)
    (apexPort meagreApex) (closed _)
    DispersionMeagre.containsBetaNat

/-- Chains and real-valued functions on the bouquet of the meagre extensions. -/
theorem meagre_chains :
    ¬PseudocompactSpace (Meagre B) ∧ ¬StronglyConnectedSpace (Meagre B) ∧
    ((∀ S : Set (Set (Meagre B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) → Countable B) ∧
    (LindelofSpace (Meagre B) → Countable B) ∧
    (Countable B → SeparableSpace (Meagre B)) ∧ (Countable B → LindelofSpace (Meagre B)) := by
  obtain ⟨h₁, h₂, h₃, h₄⟩ := SharpBouquet.port_chains B (footPort meagreApex)
    (apexPort meagreApex) ((closed _) _ Subset.rfl) (outside _)
    fun _ ↦ DispersionMeagre.not_sigmaCompactSpace inferInstance
  exact ⟨h₁, h₂, h₃, h₄, fun _ ↦ SharpBouquet.separableSpace B _ _ false,
    fun _ ↦ SharpBouquet.lindelofSpace B _ _ false⟩

/-- Dispersion and category of the bouquet of the meagre extensions. -/
theorem meagre_dispersion :
    (TotallyDisconnectedSpace B → HasDispersionPoint (Meagre B)) ∧ IsMeagre (univ : Set (Meagre
      B)) :=
  ⟨fun _ ↦ SharpBouquet.hasDispersionPoint B _ _ false (closed _) (apexPort _)
      DispersionMeagre.hasDispersionPoint.exists_point.choose_spec,
    SharpBouquet.meagre B _ _ false DispersionMeagre.isMeagre_univ⟩

omit [TopologicalSpace B] in
/-- Cardinality of the bouquet of the meagre extensions. -/
theorem meagre_size :
    (#B ≤ 2 ^ 𝔠 → #(Meagre B) ≤ 2 ^ 𝔠) ∧ (#(Meagre B) ≤ 2 ^ 𝔠 → #B ≤ 2 ^ 𝔠) :=
  have h := SharpBouquet.size_le_two_pow_c B (footPort meagreApex)
    (apexPort meagreApex) false DispersionMeagre.card_le
  ⟨h.2.1, h.2.2.1⟩

omit [Nonempty B] in
/-- Separation axioms of the bouquet of the Baire extensions. -/
theorem baire_separation :
    (T1Space B → T1Space (Baire B)) ∧ (T2Space B → T2Space (Baire B)) ∧
    (T25Space B → T25Space (Baire B)) ∧ (T25Space (Baire B) → T25Space B) ∧
    (FunctionallyHausdorffSpace B → FunctionallyHausdorffSpace (Baire B)) ∧
    (FunctionallyHausdorffSpace (Baire B) → FunctionallyHausdorffSpace B) ∧
    (RegularSpace B → RegularSpace (Baire B)) ∧ (RegularSpace (Baire B) → RegularSpace B) ∧
    (CompletelyRegularSpace B → CompletelyRegularSpace (Baire B)) ∧
    (CompletelyRegularSpace (Baire B) → CompletelyRegularSpace B) ∧
    (T2Space B → ParacompactSpace B → NormalSpace (Baire B)) ∧
    (NormalSpace (Baire B) → NormalSpace B) ∧
    (T2Space B → ParacompactSpace B → ParacompactSpace (Baire B)) ∧
    (ParacompactSpace (Baire B) → ParacompactSpace B) ∧ SemiregularSpace (Baire B) :=
  SharpBouquet.port_separation B (footPort baireApex)
    (apexPort baireApex) (closed _) (neBot_of_preconnected _)

/-- Covering properties and sequences in the bouquet of the Baire extensions. -/
theorem baire_coverings :
    (MetacompactSpace B → MetacompactSpace (Baire B)) ∧
    (MetacompactSpace (Baire B) → MetacompactSpace B) ∧
    (CountablyMetacompactSpace B → CountablyMetacompactSpace (Baire B)) ∧
    (CountablyMetacompactSpace (Baire B) → CountablyMetacompactSpace B) ∧
    (CountablyParacompactSpace (Baire B) → CountablyParacompactSpace B) ∧
    (SequentiallyDiscreteSpace B → SequentiallyDiscreteSpace (Baire B)) ∧
    (SequentiallyDiscreteSpace (Baire B) → SequentiallyDiscreteSpace B) ∧
    ContainsBetaNat (Baire B) :=
  SharpBouquet.port_coverings B (footPort baireApex)
    (apexPort baireApex) (closed _)
    DispersionBaire.containsBetaNat

/-- Chains and real-valued functions on the bouquet of the Baire extensions. -/
theorem baire_chains :
    ¬PseudocompactSpace (Baire B) ∧ ¬StronglyConnectedSpace (Baire B) ∧
    ((∀ S : Set (Set (Baire B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) → Countable B) ∧
    (LindelofSpace (Baire B) → Countable B) ∧
    (Countable B → SeparableSpace (Baire B)) ∧ (Countable B → LindelofSpace (Baire B)) := by
  obtain ⟨h₁, h₂, h₃, h₄⟩ := SharpBouquet.port_chains B (footPort baireApex)
    (apexPort baireApex) ((closed _) _ Subset.rfl) (outside _)
    fun _ ↦ DispersionBaire.not_sigmaCompactSpace inferInstance
  exact ⟨h₁, h₂, h₃, h₄, fun _ ↦ SharpBouquet.separableSpace B _ _ false,
    fun _ ↦ SharpBouquet.lindelofSpace B _ _ false⟩

/-- Dispersion and category of the bouquet of the Baire extensions. -/
theorem baire_dispersion :
    (TotallyDisconnectedSpace B → HasDispersionPoint (Baire B)) ∧ ¬IsMeagre (univ : Set (Baire
      B)) :=
  ⟨fun _ ↦ SharpBouquet.hasDispersionPoint B _ _ false (closed _) (apexPort _)
      DispersionBaire.hasDispersionPoint.exists_point.choose_spec,
    SharpBouquet.not_isMeagre B _ _ (closed _) (fun _ ↦ neBot_of_preconnected _)
      DispersionBaire.secondCategory⟩

omit [TopologicalSpace B] in
/-- Cardinality of the bouquet of the Baire extensions. -/
theorem baire_size :
    (#B ≤ 2 ^ 𝔠 → #(Baire B) ≤ 2 ^ 𝔠) ∧ (#(Baire B) ≤ 2 ^ 𝔠 → #B ≤ 2 ^ 𝔠) :=
  have h := SharpBouquet.size_le_two_pow_c B (footPort baireApex)
    (apexPort baireApex) false DispersionBaire.card_le
  ⟨h.2.1, h.2.2.1⟩

end ShellBouquet

/-! ### The sequentially discrete trees -/

namespace SeqTreeBouquet

open LiphamBouquet SharpBouquet SeqThinFamily UltrafilterCorkscrew

private theorem outside_of_frame {J Y : Type} {U : Ultrafilter J} [TopologicalSpace Y]
    [PreconnectedSpace Y] [T1Space Y] [Nontrivial Y] (F : IndexedFrame U Y) :
    ((range F.a)ᶜ).Nonempty := by
  obtain ⟨x, -, h⟩ := exists_notMem_of_isOpen F.closed (fun x hx ↦
    (neBot_of_preconnected x).ne ((isOpen_singleton_iff_punctured_nhds x).mp hx)) isOpen_univ
    (mem_univ (Classical.arbitrary Y))
  exact ⟨x, h⟩

private theorem notCompact_of_frame {J Y : Type} {U : Ultrafilter J} [TopologicalSpace Y]
    (F : IndexedFrame U Y) : ¬CompactSpace Y := by
  have : Infinite J := not_finite_iff_infinite.mp fun _ ↦ by
    obtain ⟨j, hj⟩ := U.eq_pure_of_finite
    exact F.free j (hj ▸ mem_pure.mpr rfl)
  exact not_compactSpace_of_closed F.closed (infinite_range_of_injective F.inj)

/-- The thin bridge tree contains every apex. -/
theorem thin_mem (n : ℕ) : SeqBridgeTree.apex n ∈ ThinMeagre.carrier := by
  refine mem_iUnion₂.mpr ⟨_, ⟨(.inr n, []), rfl⟩, SeqBridge.neg, ?_⟩
  exact SeqBridgeTree.copy_neg _

/-- The thin rim tree contains every apex. -/
theorem rim_mem (n : ℕ) : SeqBridgeTree.apex n ∈ ThinBaire.carrier := by
  refine Or.inl (mem_iUnion₂.mpr ⟨_, ⟨(.inr n, []), rfl⟩, SeqBridge.neg, ?_⟩)
  exact SeqBridgeTree.copy_neg _

/-- No single index is large for the free ultrafilter. -/
theorem index_free (n : ℕ) : {n} ∉ freeU := fun h ↦
  (freeU.compl_notMem_iff.mpr h) (mem_freeU_of_cofinite (by simp))

/-- The apexes of the thin bridge tree. -/
def thinFrame : IndexedFrame freeU ThinMeagre.Space where
  a n := ⟨SeqBridgeTree.apex n, thin_mem n⟩
  free := index_free
  inj _ _ h := SeqBridgeTree.apex_injective (congrArg Subtype.val h)
  closed s hs := SeqPort.closed _ s fun _ hx ↦ by
    obtain ⟨n, rfl⟩ := hs hx
    exact ⟨n, rfl⟩
  large hc hn := mem_of_superset (SeqPort.large _ hc hn) fun _ ⟨_, hz, he⟩ ↦ by
    rw [mem_ofPred_eq]
    exact mem_of_eq_of_mem (Subtype.ext he.symm) hz

/-- The apexes of the thin rim tree. -/
def rimFrame : IndexedFrame freeU ThinBaire.Space where
  a n := ⟨SeqBridgeTree.apex n, rim_mem n⟩
  free := index_free
  inj _ _ h := SeqBridgeTree.apex_injective (congrArg Subtype.val h)
  closed s hs := SeqPort.closed _ s fun _ hx ↦ by
    obtain ⟨n, rfl⟩ := hs hx
    exact ⟨n, rfl⟩
  large hc hn := mem_of_superset (SeqPort.large _ hc hn) fun _ ⟨_, hz, he⟩ ↦ by
    rw [mem_ofPred_eq]
    exact mem_of_eq_of_mem (Subtype.ext he.symm) hz

open SeqUniformBridgeTree UniformUltrafilterOmegaOne in
/-- The apexes of the uniform bridge tree. -/
def uniformFrame : IndexedFrame ultra Tree where
  a := Tree.apex
  free j h := ultra.compl_notMem_iff.mpr h (Tree.large_ne j)
  inj := Tree.apex_injective
  closed _ := Tree.closed_subset_apex
  large := Tree.large_apex

open SeqUniformBridgeTree UniformUltrafilterOmegaOne in
/-- The apexes of the Baire uniform bridge tree. -/
def richFrame : IndexedFrame ultra Rich where
  a i := Rich.inl (Tree.apex i)
  free j h := ultra.compl_notMem_iff.mpr h (Tree.large_ne j)
  inj _ _ h := Tree.apex_injective (Rich.inl_injective h)
  closed _ := Rich.closed_subset_apex
  large := Rich.large_apex

/-- The sharp bouquet of copies of the thin bridge tree, with common apexes. -/
abbrev Thin (B : Type*) := SharpBouquet.Over thinFrame false B

/-- The sharp bouquet of copies of the thin rim tree, with common apexes. -/
abbrev Rim (B : Type*) := SharpBouquet.Over rimFrame false B

/-- The sharp bouquet of copies of the uniform bridge tree, with common apexes. -/
abbrev Uniform (B : Type*) := SharpBouquet.Over uniformFrame false B

/-- The sharp bouquet of copies of the Baire uniform bridge tree, with common apexes. -/
abbrev Rich (B : Type*) := SharpBouquet.Over richFrame false B

variable (B : Type*) [TopologicalSpace B] [Nonempty B]

omit [Nonempty B] in
/-- Separation axioms of the bouquet of copies of the thin bridge tree. -/
theorem thin_separation :
    (T1Space B → T1Space (Thin B)) ∧ (T2Space B → T2Space (Thin B)) ∧
    (T25Space B → T25Space (Thin B)) ∧ (T25Space (Thin B) → T25Space B) ∧
    (FunctionallyHausdorffSpace B → FunctionallyHausdorffSpace (Thin B)) ∧
    (FunctionallyHausdorffSpace (Thin B) → FunctionallyHausdorffSpace B) ∧
    (RegularSpace B → RegularSpace (Thin B)) ∧ (RegularSpace (Thin B) → RegularSpace B) ∧
    (CompletelyRegularSpace B → CompletelyRegularSpace (Thin B)) ∧
    (CompletelyRegularSpace (Thin B) → CompletelyRegularSpace B) ∧
    (T2Space B → ParacompactSpace B → NormalSpace (Thin B)) ∧
    (NormalSpace (Thin B) → NormalSpace B) ∧
    (T2Space B → ParacompactSpace B → ParacompactSpace (Thin B)) ∧
    (ParacompactSpace (Thin B) → ParacompactSpace B) ∧ SemiregularSpace (Thin B) :=
  SharpBouquet.port_separation B (port thinFrame) (secondPort thinFrame)
    thinFrame.closed (neBot_of_preconnected _)

/-- Covering properties and sequences in
the bouquet of copies of the thin bridge tree. -/
theorem thin_coverings :
    (MetacompactSpace B → MetacompactSpace (Thin B)) ∧
    (MetacompactSpace (Thin B) → MetacompactSpace B) ∧
    (CountablyMetacompactSpace B → CountablyMetacompactSpace (Thin B)) ∧
    (CountablyMetacompactSpace (Thin B) → CountablyMetacompactSpace B) ∧
    (CountablyParacompactSpace (Thin B) → CountablyParacompactSpace B) ∧
    (SequentiallyDiscreteSpace B → SequentiallyDiscreteSpace (Thin B)) ∧
    (SequentiallyDiscreteSpace (Thin B) → SequentiallyDiscreteSpace B) ∧
    ContainsBetaNat (Thin B) :=
  SharpBouquet.port_coverings B (port thinFrame) (secondPort thinFrame)
    thinFrame.closed ThinMeagre.containsBetaNat

/-- Chains and real-valued functions on
the bouquet of copies of the thin bridge tree. -/
theorem thin_chains :
    ¬PseudocompactSpace (Thin B) ∧ ¬StronglyConnectedSpace (Thin B) ∧
    ((∀ S : Set (Set (Thin B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) → Countable B) ∧
    (LindelofSpace (Thin B) → Countable B) ∧
    (Countable B → SeparableSpace (Thin B)) ∧ (Countable B → LindelofSpace (Thin B)) := by
  obtain ⟨h₁, h₂, h₃, h₄⟩ := SharpBouquet.port_chains B (port thinFrame) (secondPort thinFrame)
    (thinFrame.closed _ Subset.rfl) (outside_of_frame _) (notCompact_of_frame thinFrame)
  exact ⟨h₁, h₂, h₃, h₄, fun _ ↦ SharpBouquet.separableSpace B _ _ false,
    fun _ ↦ SharpBouquet.lindelofSpace B _ _ false⟩

/-- Dispersion and category of
the bouquet of copies of the thin bridge tree. -/
theorem thin_dispersion :
    (TotallyDisconnectedSpace B → BiconnectedSpace (Thin B)) ∧
    (TotallyDisconnectedSpace B → HasCountableDispersionSet (Thin B)) ∧
    ¬HasDispersionPoint (Thin B) ∧ IsMeagre (univ : Set (Thin B)) :=
  ⟨fun _ ↦ frame_biconnected thinFrame false B, fun _ ↦ frame_countableDispersion thinFrame false B,
    SharpBouquet.not_hasDispersionPoint B _ _ ThinMeagre.not_hasDispersionPoint,
    SharpBouquet.meagre B _ _ false ThinMeagre.isMeagre_univ⟩

omit [TopologicalSpace B] in
/-- Cardinality of the bouquet of copies of the thin bridge tree. -/
theorem thin_size :
    (#B ≤ 2 ^ 𝔠 → #(Thin B) ≤ 2 ^ 𝔠) ∧ (#(Thin B) ≤ 2 ^ 𝔠 → #B ≤ 2 ^ 𝔠) :=
  have h := SharpBouquet.size_le_two_pow_c B (port thinFrame) (secondPort thinFrame) false
    ThinMeagre.card_le
  ⟨h.2.1, h.2.2.1⟩

omit [Nonempty B] in
/-- Separation axioms of the bouquet of copies of the thin rim tree. -/
theorem rim_separation :
    (T1Space B → T1Space (Rim B)) ∧ (T2Space B → T2Space (Rim B)) ∧
    (T25Space B → T25Space (Rim B)) ∧ (T25Space (Rim B) → T25Space B) ∧
    (FunctionallyHausdorffSpace B → FunctionallyHausdorffSpace (Rim B)) ∧
    (FunctionallyHausdorffSpace (Rim B) → FunctionallyHausdorffSpace B) ∧
    (RegularSpace B → RegularSpace (Rim B)) ∧ (RegularSpace (Rim B) → RegularSpace B) ∧
    (CompletelyRegularSpace B → CompletelyRegularSpace (Rim B)) ∧
    (CompletelyRegularSpace (Rim B) → CompletelyRegularSpace B) ∧
    (T2Space B → ParacompactSpace B → NormalSpace (Rim B)) ∧
    (NormalSpace (Rim B) → NormalSpace B) ∧
    (T2Space B → ParacompactSpace B → ParacompactSpace (Rim B)) ∧
    (ParacompactSpace (Rim B) → ParacompactSpace B) ∧ SemiregularSpace (Rim B) :=
  SharpBouquet.port_separation B (port rimFrame) (secondPort rimFrame)
    rimFrame.closed (neBot_of_preconnected _)

/-- Covering properties and sequences in
the bouquet of copies of the thin rim tree. -/
theorem rim_coverings :
    (MetacompactSpace B → MetacompactSpace (Rim B)) ∧
    (MetacompactSpace (Rim B) → MetacompactSpace B) ∧
    (CountablyMetacompactSpace B → CountablyMetacompactSpace (Rim B)) ∧
    (CountablyMetacompactSpace (Rim B) → CountablyMetacompactSpace B) ∧
    (CountablyParacompactSpace (Rim B) → CountablyParacompactSpace B) ∧
    (SequentiallyDiscreteSpace B → SequentiallyDiscreteSpace (Rim B)) ∧
    (SequentiallyDiscreteSpace (Rim B) → SequentiallyDiscreteSpace B) ∧
    ContainsBetaNat (Rim B) :=
  SharpBouquet.port_coverings B (port rimFrame) (secondPort rimFrame)
    rimFrame.closed ThinBaire.containsBetaNat

/-- Chains and real-valued functions on
the bouquet of copies of the thin rim tree. -/
theorem rim_chains :
    ¬PseudocompactSpace (Rim B) ∧ ¬StronglyConnectedSpace (Rim B) ∧
    ((∀ S : Set (Set (Rim B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) → Countable B) ∧
    (LindelofSpace (Rim B) → Countable B) ∧
    (Countable B → SeparableSpace (Rim B)) ∧ (Countable B → LindelofSpace (Rim B)) := by
  obtain ⟨h₁, h₂, h₃, h₄⟩ := SharpBouquet.port_chains B (port rimFrame) (secondPort rimFrame)
    (rimFrame.closed _ Subset.rfl) (outside_of_frame _) (notCompact_of_frame rimFrame)
  exact ⟨h₁, h₂, h₃, h₄, fun _ ↦ SharpBouquet.separableSpace B _ _ false,
    fun _ ↦ SharpBouquet.lindelofSpace B _ _ false⟩

/-- Dispersion and category of
the bouquet of copies of the thin rim tree. -/
theorem rim_dispersion :
    (TotallyDisconnectedSpace B → BiconnectedSpace (Rim B)) ∧
    (TotallyDisconnectedSpace B → HasCountableDispersionSet (Rim B)) ∧
    ¬HasDispersionPoint (Rim B) ∧ ¬IsMeagre (univ : Set (Rim B)) :=
  ⟨fun _ ↦ frame_biconnected rimFrame false B, fun _ ↦ frame_countableDispersion rimFrame false B,
    SharpBouquet.not_hasDispersionPoint B _ _ ThinBaire.not_hasDispersionPoint,
    SharpBouquet.not_isMeagre B _ _ rimFrame.closed (fun _ ↦ neBot_of_preconnected _)
      ThinBaire.secondCategory⟩

omit [TopologicalSpace B] in
/-- Cardinality of the bouquet of copies of the thin rim tree. -/
theorem rim_size :
    (#B ≤ 2 ^ 𝔠 → #(Rim B) ≤ 2 ^ 𝔠) ∧ (#(Rim B) ≤ 2 ^ 𝔠 → #B ≤ 2 ^ 𝔠) :=
  have h := SharpBouquet.size_le_two_pow_c B (port rimFrame) (secondPort rimFrame) false
    ThinBaire.card_le
  ⟨h.2.1, h.2.2.1⟩

omit [Nonempty B] in
/-- Separation axioms of the bouquet of copies of the uniform bridge tree. -/
theorem uniform_separation :
    (T1Space B → T1Space (Uniform B)) ∧ (T2Space B → T2Space (Uniform B)) ∧
    (T25Space B → T25Space (Uniform B)) ∧ (T25Space (Uniform B) → T25Space B) ∧
    (FunctionallyHausdorffSpace B → FunctionallyHausdorffSpace (Uniform B)) ∧
    (FunctionallyHausdorffSpace (Uniform B) → FunctionallyHausdorffSpace B) ∧
    (RegularSpace B → RegularSpace (Uniform B)) ∧ (RegularSpace (Uniform B) → RegularSpace B) ∧
    (CompletelyRegularSpace B → CompletelyRegularSpace (Uniform B)) ∧
    (CompletelyRegularSpace (Uniform B) → CompletelyRegularSpace B) ∧
    (T2Space B → ParacompactSpace B → NormalSpace (Uniform B)) ∧
    (NormalSpace (Uniform B) → NormalSpace B) ∧
    (T2Space B → ParacompactSpace B → ParacompactSpace (Uniform B)) ∧
    (ParacompactSpace (Uniform B) → ParacompactSpace B) ∧ SemiregularSpace (Uniform B) :=
  SharpBouquet.port_separation B (port uniformFrame) (secondPort uniformFrame)
    uniformFrame.closed (neBot_of_preconnected _)

/-- Covering properties and sequences in
the bouquet of copies of the uniform bridge tree. -/
theorem uniform_coverings :
    (MetacompactSpace B → MetacompactSpace (Uniform B)) ∧
    (MetacompactSpace (Uniform B) → MetacompactSpace B) ∧
    (CountablyMetacompactSpace B → CountablyMetacompactSpace (Uniform B)) ∧
    (CountablyMetacompactSpace (Uniform B) → CountablyMetacompactSpace B) ∧
    (CountablyParacompactSpace (Uniform B) → CountablyParacompactSpace B) ∧
    (SequentiallyDiscreteSpace B → SequentiallyDiscreteSpace (Uniform B)) ∧
    (SequentiallyDiscreteSpace (Uniform B) → SequentiallyDiscreteSpace B) ∧
    ContainsBetaNat (Uniform B) :=
  SharpBouquet.port_coverings B (port uniformFrame) (secondPort uniformFrame)
    uniformFrame.closed SeqUniformBridgeTree.Tree.containsBetaNat

/-- Chains and real-valued functions on
the bouquet of copies of the uniform bridge tree. -/
theorem uniform_chains :
    ¬PseudocompactSpace (Uniform B) ∧ ¬StronglyConnectedSpace (Uniform B) ∧
    (¬∀ S : Set (Set (Uniform B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) ∧ ¬LindelofSpace (Uniform B) := by
  obtain ⟨h₁, h₂, -, -⟩ := SharpBouquet.port_chains B (port uniformFrame) (secondPort uniformFrame)
    (uniformFrame.closed _ Subset.rfl) (outside_of_frame _) (notCompact_of_frame uniformFrame)
  refine ⟨h₁, h₂, SharpBouquet.not_countableChainCondition B _ _ false fun h ↦
    SeqUniformBridgeTree.Tree.not_lindelofSpace (lindelofSpace_of_paracompactSpace_of_ccc h),
    fun _ ↦ ?_⟩
  exact SeqUniformBridgeTree.Tree.not_lindelofSpace (.of_continuous_surjective
    (SharpBouquet.continuous_project B (port uniformFrame) (secondPort uniformFrame) false)
    (SharpBouquet.surjective_project B (port uniformFrame) (secondPort uniformFrame) false))

/-- Dispersion and category of
the bouquet of copies of the uniform bridge tree. -/
theorem uniform_dispersion :
    (TotallyDisconnectedSpace B → BiconnectedSpace (Uniform B)) ∧
    ¬HasCountableDispersionSet (Uniform B) ∧ IsMeagre (univ : Set (Uniform B)) :=
  ⟨fun _ ↦ frame_biconnected uniformFrame false B,
    SharpBouquet.noCountable B _ _ false SeqUniformBridgeTree.Tree.not_hasCountableDispersionSet,
    SharpBouquet.meagre B _ _ false SeqUniformBridgeTree.Tree.isMeagre_univ⟩

omit [TopologicalSpace B] in
/-- Cardinality of the bouquet of copies of the uniform bridge tree. -/
theorem uniform_size :
    (#B ≤ 2 ^ 𝔠 → #(Uniform B) ≤ 2 ^ 𝔠) ∧ (#(Uniform B) ≤ 2 ^ 𝔠 → #B ≤ 2 ^ 𝔠) :=
  have h := SharpBouquet.size_le_two_pow_c B (port uniformFrame) (secondPort uniformFrame) false
    SeqUniformBridgeTree.Tree.card_le
  ⟨h.2.1, h.2.2.1⟩

omit [Nonempty B] in
/-- Separation axioms of the bouquet of copies of the Baire uniform bridge tree. -/
theorem rich_separation :
    (T1Space B → T1Space (Rich B)) ∧ (T2Space B → T2Space (Rich B)) ∧
    (T25Space B → T25Space (Rich B)) ∧ (T25Space (Rich B) → T25Space B) ∧
    (FunctionallyHausdorffSpace B → FunctionallyHausdorffSpace (Rich B)) ∧
    (FunctionallyHausdorffSpace (Rich B) → FunctionallyHausdorffSpace B) ∧
    (RegularSpace B → RegularSpace (Rich B)) ∧ (RegularSpace (Rich B) → RegularSpace B) ∧
    (CompletelyRegularSpace B → CompletelyRegularSpace (Rich B)) ∧
    (CompletelyRegularSpace (Rich B) → CompletelyRegularSpace B) ∧
    (T2Space B → ParacompactSpace B → NormalSpace (Rich B)) ∧
    (NormalSpace (Rich B) → NormalSpace B) ∧
    (T2Space B → ParacompactSpace B → ParacompactSpace (Rich B)) ∧
    (ParacompactSpace (Rich B) → ParacompactSpace B) ∧ SemiregularSpace (Rich B) :=
  SharpBouquet.port_separation B (port richFrame) (secondPort richFrame)
    richFrame.closed (neBot_of_preconnected _)

/-- Covering properties and sequences in
the bouquet of copies of the Baire uniform bridge tree. -/
theorem rich_coverings :
    (MetacompactSpace B → MetacompactSpace (Rich B)) ∧
    (MetacompactSpace (Rich B) → MetacompactSpace B) ∧
    (CountablyMetacompactSpace B → CountablyMetacompactSpace (Rich B)) ∧
    (CountablyMetacompactSpace (Rich B) → CountablyMetacompactSpace B) ∧
    (CountablyParacompactSpace (Rich B) → CountablyParacompactSpace B) ∧
    (SequentiallyDiscreteSpace B → SequentiallyDiscreteSpace (Rich B)) ∧
    (SequentiallyDiscreteSpace (Rich B) → SequentiallyDiscreteSpace B) ∧
    ContainsBetaNat (Rich B) :=
  SharpBouquet.port_coverings B (port richFrame) (secondPort richFrame)
    richFrame.closed SeqUniformBridgeTree.Rich.containsBetaNat

/-- Chains and real-valued functions on
the bouquet of copies of the Baire uniform bridge tree. -/
theorem rich_chains :
    ¬PseudocompactSpace (Rich B) ∧ ¬StronglyConnectedSpace (Rich B) ∧
    (¬∀ S : Set (Set (Rich B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) ∧ ¬LindelofSpace (Rich B) := by
  obtain ⟨h₁, h₂, -, -⟩ := SharpBouquet.port_chains B (port richFrame) (secondPort richFrame)
    (richFrame.closed _ Subset.rfl) (outside_of_frame _) (notCompact_of_frame richFrame)
  refine ⟨h₁, h₂, SharpBouquet.not_countableChainCondition B _ _ false fun h ↦
    SeqUniformBridgeTree.Rich.not_lindelofSpace (lindelofSpace_of_paracompactSpace_of_ccc h),
    fun _ ↦ ?_⟩
  exact SeqUniformBridgeTree.Rich.not_lindelofSpace (.of_continuous_surjective
    (SharpBouquet.continuous_project B (port richFrame) (secondPort richFrame) false)
    (SharpBouquet.surjective_project B (port richFrame) (secondPort richFrame) false))

/-- Dispersion and category of
the bouquet of copies of the Baire uniform bridge tree. -/
theorem rich_dispersion :
    (TotallyDisconnectedSpace B → BiconnectedSpace (Rich B)) ∧
    ¬HasCountableDispersionSet (Rich B) ∧ ¬IsMeagre (univ : Set (Rich B)) :=
  ⟨fun _ ↦ frame_biconnected richFrame false B,
    SharpBouquet.noCountable B _ _ false SeqUniformBridgeTree.Rich.not_hasCountableDispersionSet,
    SharpBouquet.not_isMeagre B _ _ richFrame.closed (fun _ ↦ neBot_of_preconnected _)
      SeqUniformBridgeTree.Rich.secondCategory⟩

omit [TopologicalSpace B] in
/-- Cardinality of the bouquet of copies of the Baire uniform bridge tree. -/
theorem rich_size :
    (#B ≤ 2 ^ 𝔠 → #(Rich B) ≤ 2 ^ 𝔠) ∧ (#(Rich B) ≤ 2 ^ 𝔠 → #B ≤ 2 ^ 𝔠) :=
  have h := SharpBouquet.size_le_two_pow_c B (port richFrame) (secondPort richFrame) false
    SeqUniformBridgeTree.Rich.card_le
  ⟨h.2.1, h.2.2.1⟩

end SeqTreeBouquet

end TopologyByExample
