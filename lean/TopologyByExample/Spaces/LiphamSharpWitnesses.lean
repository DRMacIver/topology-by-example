/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.SharpBouquet
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.LiphamGeneral
public import TopologyByExample.Spaces.LiphamFibres
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.SorgenfreyLine

/-!
# First-countable Hausdorff Lipham spaces over the metric bridge trees

Over the countable and the uniform metric bridge trees, the first-countable product-collar
bouquet `MetricBridge.SharpCountablePlain B` (respectively `MetricBridge.SharpUniformPlain B`)
attaches a copy of the tree at every point of a totally disconnected fibre `B`. We record the
values of the study properties for the fibres `ArensSquare`, `OmegaOne`, `MichaelLine` and
`SorgenfreyLine`: each bouquet is a nondegenerate `T₁` biconnected space without a dispersion
point, Hausdorff and first countable, not separable, not Lindelöf, meagre, not locally
connected and countable dense homogeneous; the separation axioms and paracompactness follow
the fibre. Over the countable tree there is a countable dispersion set and over the uniform
tree there is none.

## Main declarations

* `TopologyByExample.LiphamSharp.not_separableSpace`: the bouquets are not separable, since
  they map continuously onto the metrizable non-Lindelöf model.
* The eight witnesses `CountableArens`, `CountableOmegaOne`, `CountableMichael`,
  `CountableSorgenfrey`, `UniformArens`, `UniformOmegaOne`, `UniformMichael` and
  `UniformSorgenfrey`, each with one declaration per property value.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.LiphamSharp

open MetricBridge SharpBouquet LiphamBouquet
open PrunedFan (Scale)

/-! ### General facts -/

attribute [local instance] ArensSquare.nonempty

/-- The countable ordinals are not paracompact: they are countably compact and not compact. -/
theorem omegaOne_not_paracompactSpace : ¬ParacompactSpace OmegaOne := fun _ ↦
  OmegaOne.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace

/-- The Sorgenfrey line is paracompact, being regular and Lindelöf. -/
theorem sorgenfreyLine_paracompactSpace : ParacompactSpace SorgenfreyLine :=
  paracompactSpace_of_regularSpace_of_lindelofSpace

/-! ### The bouquets over a metric bridge tree -/

section General

variable {A : Type} [FanTests.System A] [Infinite A]
variable (B : Type*) [TopologicalSpace B]

omit [TopologicalSpace B] in
theorem nontrivial [Nonempty B] : Nontrivial (PlainOver (A := A) false B) := by
  obtain ⟨i, j, hij⟩ := exists_pair_ne A
  let b := Classical.arbitrary B
  refine ⟨⟨SharpBouquet.copy B _ _ false b ((ports (A := A)).a i),
    SharpBouquet.copy B _ _ false b ((ports (A := A)).a j), fun h ↦ hij ?_⟩⟩
  exact (ports (A := A)).inj (injective_copy B _ _ false b h)

/-- The fibre is a closed subspace of the bouquet. -/
theorem isClosedEmbedding_base' :
    IsClosedEmbedding (SharpBouquet.base B (port (ports (A := A))) (secondPort (ports (A := A)))
      false) :=
  isClosedEmbedding_base B _ _ false (ports (A := A)).closed

theorem not_regularSpace (h : ¬RegularSpace B) :
    ¬RegularSpace (PlainOver (A := A) false B) := fun _ ↦
  h (isClosedEmbedding_base' (A := A) B).isInducing.regularSpace

theorem not_paracompactSpace (h : ¬ParacompactSpace B) :
    ¬ParacompactSpace (PlainOver (A := A) false B) := fun _ ↦
  h (isClosedEmbedding_base' (A := A) B).paracompactSpace

/-- The bouquet maps continuously onto the metrizable non-Lindelöf model, so it is not
separable. -/
theorem not_separableSpace [Nonempty B] : ¬SeparableSpace (PlainOver (A := A) false B) := by
  intro _
  let F := ports (A := A)
  have hs : Function.Surjective (SharpBouquet.project B (port F) (secondPort F) false) :=
    fun y ↦ ⟨_, project_copy B (port F) (secondPort F) false (Classical.arbitrary B) y⟩
  have : SeparableSpace (MetricBridge.Space A) :=
    hs.denseRange.separableSpace (continuous_project B (port F) (secondPort F) false)
  let := metrizableSpaceMetric (MetricBridge.Space A)
  exact notLindelof (A := A) inferInstance

theorem not_baireSpace [Scale A] [Nonempty B] : ¬BaireSpace (PlainOver (A := A) false B) := by
  intro _
  exact not_isMeagre_of_isOpen isOpen_univ
    ⟨SharpBouquet.base B _ _ false (Classical.arbitrary B), trivial⟩
    (SharpBouquet.meagre B (port (ports (A := A))) (secondPort (ports (A := A))) false
      (MetricBridge.meagre (A := A)))

end General

/-! ### Homogeneity -/

/-- In the Sorgenfrey line no open neighbourhood of a point is metrizable: it contains a clopen
interval `[b, c)`, which is Lindelöf, and a metrizable Lindelöf space is second countable, while
basic sets inside `[x, c)` must have least element `x`. -/
theorem sorgenfreyLine_not_metrizableSpace_of_mem {b : SorgenfreyLine} {V : Set SorgenfreyLine}
    (hV : IsOpen V) (hb : b ∈ V) : ¬MetrizableSpace V := by
  intro _
  obtain ⟨c, hbc, hsub⟩ := (SorgenfreyLine.nhds_basis_Ico b).mem_iff.mp (hV.mem_nhds hb)
  let T := Ico b c
  have : MetrizableSpace T := (IsEmbedding.inclusion hsub).metrizableSpace
  have : LindelofSpace T := isLindelof_iff_lindelofSpace.mp
    (SorgenfreyLine.isClopen_Ico b c).isClosed.isLindelof
  let := metrizableSpaceMetric T
  have hx : ∀ x : T, ∃ s ∈ countableBasis T, x ∈ s ∧ s ⊆ {y | x.val ≤ y.val} := fun x ↦
    (isBasis_countableBasis T).exists_subset_of_mem_open (le_refl x.val)
      ((SorgenfreyLine.isOpen_Ici x.val).preimage continuous_subtypeVal)
  choose s hs hxs hsx using hx
  have : Countable (countableBasis T) := (countable_countableBasis T).to_subtype
  have hT : Countable T :=
    Function.Injective.countable (f := fun x ↦ (⟨s x, hs x⟩ : countableBasis T)) fun x y h ↦ by
      have h : s x = s y := congrArg Subtype.val h
      exact Subtype.ext (le_antisymm (hsx x (h ▸ hxs y)) (hsx y (h ▸ hxs x)))
  have hI : Icc (SorgenfreyLine.toReal b) ((SorgenfreyLine.toReal b + SorgenfreyLine.toReal c) / 2)
      ⊆ SorgenfreyLine.toReal '' T := by
    intro r hr
    have hlt : SorgenfreyLine.toReal b < SorgenfreyLine.toReal c :=
      SorgenfreyLine.toReal_lt_toReal.mpr hbc
    refine ⟨SorgenfreyLine.toReal.symm r, ⟨?_, ?_⟩, by simp⟩
    · rw [← SorgenfreyLine.toReal_le_toReal]
      simpa using hr.1
    · rw [← SorgenfreyLine.toReal_lt_toReal]
      simp only [RingEquiv.apply_symm_apply]
      linarith [hr.2]
  have hcount := ((countable_coe_iff.mp hT).image SorgenfreyLine.toReal).mono hI
  rw [Cardinal.Real.Icc_countable_iff] at hcount
  linarith [SorgenfreyLine.toReal_lt_toReal.mpr hbc]

/-- In the Michael line no open neighbourhood of a rational point is metrizable: the rational
points of the neighbourhood would form a `G_δ` subset, against the Baire category theorem on a
small interval of the real line. -/
theorem michaelLine_not_metrizableSpace_of_mem {b : MichaelLine}
    (hbq : ¬Irrational (MichaelLine.toReal b)) {V : Set MichaelLine} (hV : IsOpen V)
    (hb : b ∈ V) : ¬MetrizableSpace V := by
  intro _
  obtain ⟨u, hu, huV⟩ := (MichaelLine.mem_nhds_of_not_irrational hbq).1 (hV.mem_nhds hb)
  obtain ⟨δ, hδ, hδu⟩ := Metric.mem_nhds_iff.mp hu
  set b₀ := MichaelLine.toReal b
  let K := Icc (b₀ - δ / 2) (b₀ + δ / 2)
  have hKu : ∀ r ∈ K, r ∈ u := fun r hr ↦ hδu (by
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    constructor <;> linarith [hr.1, hr.2])
  have hQ : IsClosed
      ((Subtype.val : V → MichaelLine) ⁻¹' {x | ¬Irrational (MichaelLine.toReal x)}) :=
    MichaelLine.isClosed_rationals.preimage continuous_subtypeVal
  obtain ⟨T, hTo, hTc, hTeq⟩ := hQ.isGδ
  let G : Set ℝ := ⋂ t ∈ T, (interior (MichaelLine.toReal '' (Subtype.val '' t)) ∪ Kᶜ)
  have hG : IsGδ G :=
    IsGδ.biInter_of_isOpen hTc fun t _ ↦ isOpen_interior.union isClosed_Icc.isOpen_compl
  have hmemV : ∀ r ∈ K, MichaelLine.toReal.symm r ∈ V := fun r hr ↦
    huV (show MichaelLine.toReal (MichaelLine.toReal.symm r) ∈ u by
      rw [MichaelLine.toReal_symm_apply]; exact hKu r hr)
  have hQG : ∀ r : ℝ, ¬Irrational r → r ∈ G := by
    intro r hr
    simp only [G, mem_iInter]
    intro t ht
    by_cases hrK : r ∈ K
    · left
      have hx : (⟨MichaelLine.toReal.symm r, hmemV r hrK⟩ : V) ∈ t := by
        have : (⟨MichaelLine.toReal.symm r, hmemV r hrK⟩ : V) ∈ ⋂₀ T := by
          rw [← hTeq]
          simpa [MichaelLine.toReal_symm_apply] using hr
        exact mem_sInter.1 this t ht
      have hto : IsOpen (Subtype.val '' t) := hV.isOpenMap_subtypeVal t (hTo t ht)
      have hxt : Subtype.val '' t ∈ 𝓝 (MichaelLine.toReal.symm r) := hto.mem_nhds ⟨_, hx, rfl⟩
      obtain ⟨w, hw, hwt⟩ := (MichaelLine.mem_nhds_of_not_irrational
        (by simpa [MichaelLine.toReal_symm_apply] using hr)).1 hxt
      rw [MichaelLine.toReal_symm_apply] at hw
      refine mem_interior_iff_mem_nhds.2 (Filter.mem_of_superset hw fun y hy ↦ ?_)
      refine ⟨MichaelLine.toReal.symm y, hwt ?_, MichaelLine.toReal_symm_apply y⟩
      simpa [MichaelLine.toReal_symm_apply] using hy
    · exact Or.inr hrK
  have hGd : Dense G := (Rat.denseRange_cast (𝕜 := ℝ)).mono
    (by rintro _ ⟨q, rfl⟩; exact hQG _ q.not_irrational)
  obtain ⟨r, ⟨hrG, hrI⟩, hrK⟩ := (hGd.inter_of_Gδ hG IsGδ.setOfPred_irrational
    dense_irrational).exists_mem_open isOpen_Ioo
    (show (Ioo (b₀ - δ / 2) (b₀ + δ / 2)).Nonempty from ⟨b₀, by constructor <;> linarith⟩)
  have hrK' : r ∈ K := Ioo_subset_Icc_self hrK
  have hall : (⟨MichaelLine.toReal.symm r, hmemV r hrK'⟩ : V) ∈ ⋂₀ T := by
    refine mem_sInter.2 fun t ht ↦ ?_
    have := (mem_iInter₂.1 hrG t ht).resolve_right (not_not.2 hrK')
    obtain ⟨z, ⟨w, hw, rfl⟩, hz⟩ := interior_subset this
    have hwr : w.val = MichaelLine.toReal.symm r := by
      rw [← hz]; rfl
    have hw' : w = ⟨MichaelLine.toReal.symm r, hmemV r hrK'⟩ := Subtype.ext hwr
    exact hw' ▸ hw
  rw [← hTeq] at hall
  exact (show ¬Irrational r by simpa [MichaelLine.toReal_symm_apply] using hall) hrI

section Homogeneity

/-- If some point of the fibre has no metrizable open neighbourhood and the metrizable model has
a point off the ports, the bouquet is not homogeneous: a bulk point has a metrizable open
neighbourhood, an open copy of the complement of the ports, and a homeomorphism carrying it to
the base point would restrict to a metrizable open neighbourhood of that point in the closed
copy of the fibre. -/
theorem not_homogeneousSpace_of_notMem {Y : Type} [TopologicalSpace Y] [MetrizableSpace Y]
    {P : Set Y} {p₀ : P} {p₁ : PortBouquet.Other p₀} {loose : Bool} (B : Type*)
    [TopologicalSpace B] (hP : ∀ s ⊆ P, IsClosed s) {y : Y} (hy : y ∉ P) {b : B}
    (hb : ∀ V : Set B, IsOpen V → b ∈ V → ¬MetrizableSpace V) :
    ¬HomogeneousSpace (SharpBouquet.Space B p₀ p₁ loose) := by
  intro hh
  let c := SharpBouquet.copy B p₀ p₁ loose b
  let s : Set Y := Pᶜ
  have hs : IsOpen s := (hP P Subset.rfl).isOpen_compl
  let S := c '' s
  have hS : IsOpen S := open_copy B p₀ p₁ loose b hs fun _ h ↦ h
  -- `S` is metrizable: projecting back to `s` is an embedding
  have hmS : MetrizableSpace S := by
    let f : S → s := fun z ↦ ⟨SharpBouquet.project B p₀ p₁ loose z.val, by
      obtain ⟨w, hw, hwz⟩ := z.property
      rw [← hwz, project_copy]
      exact hw⟩
    let g : s → S := fun w ↦ ⟨c w.val, mem_image_of_mem c w.property⟩
    have hgf : Function.LeftInverse g f := by
      rintro ⟨z, w, hw, rfl⟩
      exact Subtype.ext (by simp [f, g, c, project_copy])
    have hf : Continuous f := ((continuous_project B _ _ loose).comp
      continuous_subtypeVal).subtype_mk _
    have hg : Continuous g := ((continuous_copy B _ _ loose b).comp
      continuous_subtypeVal).subtype_mk _
    exact (hgf.isEmbedding hg hf).metrizableSpace
  obtain ⟨h, hh'⟩ := hh.out (c y) (SharpBouquet.base B p₀ p₁ loose b)
  let N := h '' S
  have hN : IsOpen N := h.isOpenMap _ hS
  have hmN : MetrizableSpace N :=
    ((h.symm.isEmbedding.comp IsEmbedding.subtypeVal).codRestrict S fun n ↦ by
      obtain ⟨z, hz, hzn⟩ := n.property
      simp only [Function.comp_apply, ← hzn, Homeomorph.symm_apply_apply]
      exact hz).metrizableSpace
  let V := SharpBouquet.base B p₀ p₁ loose ⁻¹' N
  have hV : IsOpen V := hN.preimage (continuous_base B _ _ loose)
  have hbV : b ∈ V := ⟨c y, mem_image_of_mem c hy, hh'⟩
  apply hb V hV hbV
  exact (((isClosedEmbedding_base B p₀ p₁ loose hP).isEmbedding.comp
    IsEmbedding.subtypeVal).codRestrict N fun v ↦ v.property).metrizableSpace

variable {A : Type} [FanTests.System A] [Infinite A] [Scale A]
variable (B : Type*) [TopologicalSpace B]

/-- If some point of the fibre has no metrizable open neighbourhood, the bouquet over a metric
bridge tree is not homogeneous. -/
theorem not_homogeneousSpace {b : B}
    (hb : ∀ V : Set B, IsOpen V → b ∈ V → ¬MetrizableSpace V) :
    ¬HomogeneousSpace (PlainOver (A := A) false B) := by
  let F := ports (A := A)
  let := metrizableSpaceMetric (MetricBridge.Space A)
  have : Nontrivial (MetricBridge.Space A) := by
    obtain ⟨i, j, hij⟩ := exists_pair_ne A
    exact ⟨⟨_, _, fun h ↦ hij (F.inj h)⟩⟩
  obtain ⟨y, hy⟩ := exists_notMem_of_forall_isClosed F.closed
  exact not_homogeneousSpace_of_notMem B F.closed hy hb

end Homogeneity

/-! ### The eight witnesses -/

/-- The first-countable bouquet of Arens squares over the countable metric bridge tree. -/
abbrev CountableArens := SharpCountablePlain ArensSquare
/-- The first-countable bouquet of countable ordinals over the countable metric bridge tree. -/
abbrev CountableOmegaOne := SharpCountablePlain OmegaOne
/-- The first-countable bouquet of Michael lines over the countable metric bridge tree. -/
abbrev CountableMichael := SharpCountablePlain MichaelLine
/-- The first-countable bouquet of Sorgenfrey lines over the countable metric bridge tree. -/
abbrev CountableSorgenfrey := SharpCountablePlain SorgenfreyLine
/-- The first-countable bouquet of Arens squares over the uniform metric bridge tree. -/
abbrev UniformArens := SharpUniformPlain ArensSquare
/-- The first-countable bouquet of countable ordinals over the uniform metric bridge tree. -/
abbrev UniformOmegaOne := SharpUniformPlain OmegaOne
/-- The first-countable bouquet of Michael lines over the uniform metric bridge tree. -/
abbrev UniformMichael := SharpUniformPlain MichaelLine
/-- The first-countable bouquet of Sorgenfrey lines over the uniform metric bridge tree. -/
abbrev UniformSorgenfrey := SharpUniformPlain SorgenfreyLine

namespace CountableArens

theorem nontrivial : Nontrivial CountableArens := LiphamSharp.nontrivial _

theorem t1Space : T1Space CountableArens := sharpPlain_t1 false _

theorem biconnectedSpace : BiconnectedSpace CountableArens := frame_biconnected _ false _

theorem not_hasDispersionPoint : ¬HasDispersionPoint CountableArens :=
  sharpPlain_noPoint false _

theorem t2Space : T2Space CountableArens := sharpPlain_t2 false _

theorem firstCountableTopology : FirstCountableTopology CountableArens :=
  (sharpPlain_first _).mp inferInstance

theorem not_separableSpace : ¬SeparableSpace CountableArens := LiphamSharp.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology CountableArens := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace CountableArens := sharpPlain_notLindelof false _

theorem not_compactSpace : ¬CompactSpace CountableArens := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace CountableArens := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_baireSpace : ¬BaireSpace CountableArens := LiphamSharp.not_baireSpace _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace CountableArens :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace CountableArens :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem hasCountableDispersionSet : HasCountableDispersionSet CountableArens :=
  frame_countableDispersion _ false _

theorem not_regularSpace : ¬RegularSpace CountableArens :=
  LiphamSharp.not_regularSpace _ ArensSquare.not_regularSpace

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace CountableArens := fun _ ↦
  not_regularSpace inferInstance

theorem not_normalSpace : ¬NormalSpace CountableArens := fun _ ↦
  haveI := t1Space
  not_regularSpace inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace CountableArens := fun _ ↦
  not_normalSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace CountableArens := fun _ ↦
  haveI := t2Space
  not_normalSpace inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace CountableArens := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace CountableArens :=
  fun _ ↦ not_metrizableSpace inferInstance

/-- The sharp countable metric bridge bouquet over the Arens square is not homogeneous: a point of
the middle line of the Arens square has no metrizable open neighbourhood. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace CountableArens :=
  LiphamSharp.not_homogeneousSpace _ ArensSquare.exists_not_metrizableSpace.choose_spec

end CountableArens

namespace CountableOmegaOne

theorem nontrivial : Nontrivial CountableOmegaOne := LiphamSharp.nontrivial _

theorem t1Space : T1Space CountableOmegaOne := sharpPlain_t1 false _

theorem biconnectedSpace : BiconnectedSpace CountableOmegaOne := frame_biconnected _ false _

theorem not_hasDispersionPoint : ¬HasDispersionPoint CountableOmegaOne :=
  sharpPlain_noPoint false _

theorem t2Space : T2Space CountableOmegaOne := sharpPlain_t2 false _

theorem firstCountableTopology : FirstCountableTopology CountableOmegaOne :=
  (sharpPlain_first _).mp inferInstance

theorem not_separableSpace : ¬SeparableSpace CountableOmegaOne := LiphamSharp.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology CountableOmegaOne := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace CountableOmegaOne := sharpPlain_notLindelof false _

theorem not_compactSpace : ¬CompactSpace CountableOmegaOne := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace CountableOmegaOne := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_baireSpace : ¬BaireSpace CountableOmegaOne := LiphamSharp.not_baireSpace _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace CountableOmegaOne :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace CountableOmegaOne :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem hasCountableDispersionSet : HasCountableDispersionSet CountableOmegaOne :=
  frame_countableDispersion _ false _

theorem completelyNormalSpace : CompletelyNormalSpace CountableOmegaOne :=
  (sharpPlain_complete false _).mp inferInstance

theorem normalSpace : NormalSpace CountableOmegaOne :=
  haveI := completelyNormalSpace
  inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace CountableOmegaOne := fun h ↦
  OmegaOne.not_perfectlyNormalSpace ((sharpPlain_perfect false _).mpr h)

theorem not_paracompactSpace : ¬ParacompactSpace CountableOmegaOne :=
  LiphamSharp.not_paracompactSpace _ omegaOne_not_paracompactSpace

theorem regularSpace : RegularSpace CountableOmegaOne :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace CountableOmegaOne :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace CountableOmegaOne := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace CountableOmegaOne :=
  fun _ ↦ not_metrizableSpace inferInstance

end CountableOmegaOne

namespace CountableMichael

theorem nontrivial : Nontrivial CountableMichael := LiphamSharp.nontrivial _

theorem t1Space : T1Space CountableMichael := sharpPlain_t1 false _

theorem biconnectedSpace : BiconnectedSpace CountableMichael := frame_biconnected _ false _

theorem not_hasDispersionPoint : ¬HasDispersionPoint CountableMichael :=
  sharpPlain_noPoint false _

theorem t2Space : T2Space CountableMichael := sharpPlain_t2 false _

theorem firstCountableTopology : FirstCountableTopology CountableMichael :=
  (sharpPlain_first _).mp inferInstance

theorem not_separableSpace : ¬SeparableSpace CountableMichael := LiphamSharp.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology CountableMichael := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace CountableMichael := sharpPlain_notLindelof false _

theorem not_compactSpace : ¬CompactSpace CountableMichael := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace CountableMichael := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_baireSpace : ¬BaireSpace CountableMichael := LiphamSharp.not_baireSpace _

theorem not_homogeneousSpace : ¬HomogeneousSpace CountableMichael :=
  LiphamSharp.not_homogeneousSpace _ (b := MichaelLine.toReal.symm 0) fun _ hV hb ↦
    michaelLine_not_metrizableSpace_of_mem (by simp) hV hb

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace CountableMichael :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace CountableMichael :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem hasCountableDispersionSet : HasCountableDispersionSet CountableMichael :=
  frame_countableDispersion _ false _

theorem normalSpace : NormalSpace CountableMichael := sharpPlain_normal false _

theorem paracompactSpace : ParacompactSpace CountableMichael := sharpPlain_para false _

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace CountableMichael := fun h ↦
  MichaelLine.not_perfectlyNormalSpace ((sharpPlain_perfect false _).mpr h)

theorem regularSpace : RegularSpace CountableMichael :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace CountableMichael :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace CountableMichael := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace CountableMichael :=
  fun _ ↦ not_metrizableSpace inferInstance

end CountableMichael

namespace CountableSorgenfrey

theorem nontrivial : Nontrivial CountableSorgenfrey := LiphamSharp.nontrivial _

theorem t1Space : T1Space CountableSorgenfrey := sharpPlain_t1 false _

theorem biconnectedSpace : BiconnectedSpace CountableSorgenfrey := frame_biconnected _ false _

theorem not_hasDispersionPoint : ¬HasDispersionPoint CountableSorgenfrey :=
  sharpPlain_noPoint false _

theorem t2Space : T2Space CountableSorgenfrey := sharpPlain_t2 false _

theorem firstCountableTopology : FirstCountableTopology CountableSorgenfrey :=
  (sharpPlain_first _).mp inferInstance

theorem not_separableSpace : ¬SeparableSpace CountableSorgenfrey := LiphamSharp.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology CountableSorgenfrey := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace CountableSorgenfrey := sharpPlain_notLindelof false _

theorem not_compactSpace : ¬CompactSpace CountableSorgenfrey := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace CountableSorgenfrey := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_baireSpace : ¬BaireSpace CountableSorgenfrey := LiphamSharp.not_baireSpace _

theorem not_homogeneousSpace : ¬HomogeneousSpace CountableSorgenfrey :=
  LiphamSharp.not_homogeneousSpace _ (b := SorgenfreyLine.toReal.symm 0) fun _ hV hb ↦
    sorgenfreyLine_not_metrizableSpace_of_mem hV hb

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace CountableSorgenfrey :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace CountableSorgenfrey :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem hasCountableDispersionSet : HasCountableDispersionSet CountableSorgenfrey :=
  frame_countableDispersion _ false _

theorem normalSpace : NormalSpace CountableSorgenfrey :=
  haveI := sorgenfreyLine_paracompactSpace
  sharpPlain_normal false _

theorem paracompactSpace : ParacompactSpace CountableSorgenfrey :=
  haveI := sorgenfreyLine_paracompactSpace
  sharpPlain_para false _

theorem perfectlyNormalSpace : PerfectlyNormalSpace CountableSorgenfrey :=
  (sharpPlain_perfect false _).mp inferInstance

theorem regularSpace : RegularSpace CountableSorgenfrey :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace CountableSorgenfrey :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace CountableSorgenfrey :=
  sharpPlain_notMetrizable false _ SorgenfreyLine.not_metrizableSpace

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace CountableSorgenfrey :=
  fun _ ↦ not_metrizableSpace inferInstance

end CountableSorgenfrey

namespace UniformArens

theorem nontrivial : Nontrivial UniformArens := LiphamSharp.nontrivial _

theorem t1Space : T1Space UniformArens := sharpPlain_t1 false _

theorem biconnectedSpace : BiconnectedSpace UniformArens := frame_biconnected _ false _

theorem not_hasDispersionPoint : ¬HasDispersionPoint UniformArens :=
  sharpPlain_noPoint false _

theorem t2Space : T2Space UniformArens := sharpPlain_t2 false _

theorem firstCountableTopology : FirstCountableTopology UniformArens :=
  (sharpPlain_first _).mp inferInstance

theorem not_separableSpace : ¬SeparableSpace UniformArens := LiphamSharp.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology UniformArens := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace UniformArens := sharpPlain_notLindelof false _

theorem not_compactSpace : ¬CompactSpace UniformArens := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace UniformArens := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_baireSpace : ¬BaireSpace UniformArens := LiphamSharp.not_baireSpace _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace UniformArens :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace UniformArens :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet UniformArens :=
  sharpUniformPlain_noCountable false _

theorem not_regularSpace : ¬RegularSpace UniformArens :=
  LiphamSharp.not_regularSpace _ ArensSquare.not_regularSpace

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace UniformArens := fun _ ↦
  not_regularSpace inferInstance

theorem not_normalSpace : ¬NormalSpace UniformArens := fun _ ↦
  haveI := t1Space
  not_regularSpace inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace UniformArens := fun _ ↦
  not_normalSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace UniformArens := fun _ ↦
  haveI := t2Space
  not_normalSpace inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace UniformArens := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace UniformArens :=
  fun _ ↦ not_metrizableSpace inferInstance

/-- The sharp uniform metric bridge bouquet over the Arens square is not homogeneous: a point of
the middle line of the Arens square has no metrizable open neighbourhood. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace UniformArens :=
  LiphamSharp.not_homogeneousSpace _ ArensSquare.exists_not_metrizableSpace.choose_spec

end UniformArens

namespace UniformOmegaOne

theorem nontrivial : Nontrivial UniformOmegaOne := LiphamSharp.nontrivial _

theorem t1Space : T1Space UniformOmegaOne := sharpPlain_t1 false _

theorem biconnectedSpace : BiconnectedSpace UniformOmegaOne := frame_biconnected _ false _

theorem not_hasDispersionPoint : ¬HasDispersionPoint UniformOmegaOne :=
  sharpPlain_noPoint false _

theorem t2Space : T2Space UniformOmegaOne := sharpPlain_t2 false _

theorem firstCountableTopology : FirstCountableTopology UniformOmegaOne :=
  (sharpPlain_first _).mp inferInstance

theorem not_separableSpace : ¬SeparableSpace UniformOmegaOne := LiphamSharp.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology UniformOmegaOne := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace UniformOmegaOne := sharpPlain_notLindelof false _

theorem not_compactSpace : ¬CompactSpace UniformOmegaOne := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace UniformOmegaOne := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_baireSpace : ¬BaireSpace UniformOmegaOne := LiphamSharp.not_baireSpace _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace UniformOmegaOne :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace UniformOmegaOne :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet UniformOmegaOne :=
  sharpUniformPlain_noCountable false _

theorem completelyNormalSpace : CompletelyNormalSpace UniformOmegaOne :=
  (sharpPlain_complete false _).mp inferInstance

theorem normalSpace : NormalSpace UniformOmegaOne :=
  haveI := completelyNormalSpace
  inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace UniformOmegaOne := fun h ↦
  OmegaOne.not_perfectlyNormalSpace ((sharpPlain_perfect false _).mpr h)

theorem not_paracompactSpace : ¬ParacompactSpace UniformOmegaOne :=
  LiphamSharp.not_paracompactSpace _ omegaOne_not_paracompactSpace

theorem regularSpace : RegularSpace UniformOmegaOne :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace UniformOmegaOne :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace UniformOmegaOne := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace UniformOmegaOne :=
  fun _ ↦ not_metrizableSpace inferInstance

end UniformOmegaOne

namespace UniformMichael

theorem nontrivial : Nontrivial UniformMichael := LiphamSharp.nontrivial _

theorem t1Space : T1Space UniformMichael := sharpPlain_t1 false _

theorem biconnectedSpace : BiconnectedSpace UniformMichael := frame_biconnected _ false _

theorem not_hasDispersionPoint : ¬HasDispersionPoint UniformMichael :=
  sharpPlain_noPoint false _

theorem t2Space : T2Space UniformMichael := sharpPlain_t2 false _

theorem firstCountableTopology : FirstCountableTopology UniformMichael :=
  (sharpPlain_first _).mp inferInstance

theorem not_separableSpace : ¬SeparableSpace UniformMichael := LiphamSharp.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology UniformMichael := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace UniformMichael := sharpPlain_notLindelof false _

theorem not_compactSpace : ¬CompactSpace UniformMichael := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace UniformMichael := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_baireSpace : ¬BaireSpace UniformMichael := LiphamSharp.not_baireSpace _

theorem not_homogeneousSpace : ¬HomogeneousSpace UniformMichael :=
  LiphamSharp.not_homogeneousSpace _ (b := MichaelLine.toReal.symm 0) fun _ hV hb ↦
    michaelLine_not_metrizableSpace_of_mem (by simp) hV hb

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace UniformMichael :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace UniformMichael :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet UniformMichael :=
  sharpUniformPlain_noCountable false _

theorem normalSpace : NormalSpace UniformMichael := sharpPlain_normal false _

theorem paracompactSpace : ParacompactSpace UniformMichael := sharpPlain_para false _

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace UniformMichael := fun h ↦
  MichaelLine.not_perfectlyNormalSpace ((sharpPlain_perfect false _).mpr h)

theorem regularSpace : RegularSpace UniformMichael :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace UniformMichael :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace UniformMichael := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace UniformMichael :=
  fun _ ↦ not_metrizableSpace inferInstance

end UniformMichael

namespace UniformSorgenfrey

theorem nontrivial : Nontrivial UniformSorgenfrey := LiphamSharp.nontrivial _

theorem t1Space : T1Space UniformSorgenfrey := sharpPlain_t1 false _

theorem biconnectedSpace : BiconnectedSpace UniformSorgenfrey := frame_biconnected _ false _

theorem not_hasDispersionPoint : ¬HasDispersionPoint UniformSorgenfrey :=
  sharpPlain_noPoint false _

theorem t2Space : T2Space UniformSorgenfrey := sharpPlain_t2 false _

theorem firstCountableTopology : FirstCountableTopology UniformSorgenfrey :=
  (sharpPlain_first _).mp inferInstance

theorem not_separableSpace : ¬SeparableSpace UniformSorgenfrey := LiphamSharp.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology UniformSorgenfrey := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace UniformSorgenfrey := sharpPlain_notLindelof false _

theorem not_compactSpace : ¬CompactSpace UniformSorgenfrey := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace UniformSorgenfrey := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_baireSpace : ¬BaireSpace UniformSorgenfrey := LiphamSharp.not_baireSpace _

theorem not_homogeneousSpace : ¬HomogeneousSpace UniformSorgenfrey :=
  LiphamSharp.not_homogeneousSpace _ (b := SorgenfreyLine.toReal.symm 0) fun _ hV hb ↦
    sorgenfreyLine_not_metrizableSpace_of_mem hV hb

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace UniformSorgenfrey :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace UniformSorgenfrey :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet UniformSorgenfrey :=
  sharpUniformPlain_noCountable false _

theorem normalSpace : NormalSpace UniformSorgenfrey :=
  haveI := sorgenfreyLine_paracompactSpace
  sharpPlain_normal false _

theorem paracompactSpace : ParacompactSpace UniformSorgenfrey :=
  haveI := sorgenfreyLine_paracompactSpace
  sharpPlain_para false _

theorem perfectlyNormalSpace : PerfectlyNormalSpace UniformSorgenfrey :=
  (sharpPlain_perfect false _).mp inferInstance

theorem regularSpace : RegularSpace UniformSorgenfrey :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace UniformSorgenfrey :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace UniformSorgenfrey :=
  sharpPlain_notMetrizable false _ SorgenfreyLine.not_metrizableSpace

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace UniformSorgenfrey :=
  fun _ ↦ not_metrizableSpace inferInstance

end UniformSorgenfrey

end TopologyByExample.LiphamSharp
