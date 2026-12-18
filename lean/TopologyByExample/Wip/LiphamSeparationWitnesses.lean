/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.LiphamSeparation
public import TopologyByExample.Wip.LiphamPortWitnesses
public import TopologyByExample.Spaces.TychonoffCorkscrew
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Theorems.Consolidated.Sweep29

/-!
# Lipham bouquets over fibres low on the separation ladder

The separation lemmas for port bouquets and product-collar bouquets show that these bouquets are
Hausdorff, regular or completely regular as soon as the fibre is; the fibre is a closed subspace,
so each failure of the fibre passes to the bouquet. We record the values of the study properties
for twelve bouquets whose fibres sit at the first three rungs of the ladder (Hausdorff and not
regular, regular and not completely regular, completely regular and not normal):

* port bouquets of the complete metric amalgam over the Arens square, the Tychonoff corkscrew and
  the deleted Tychonoff plank (Baire, with a countable dispersion set, not first countable);
* port bouquets of the uniform metric bridge tree over the same three fibres (meagre, without a
  countable dispersion set, not first countable);
* product-collar bouquets of the complete metric amalgam, the countable metric bridge tree and the
  uniform metric bridge tree over the deleted rational Bernstein–Niemytzki corkscrew and a Mrówka
  `Ψ`-space (first countable).

Each bouquet is a nondegenerate `T₁` biconnected space without a dispersion point, not separable,
not Lindelöf, not locally connected and countable dense homogeneous. The port bouquets are not
homogeneous; homogeneity of the product-collar bouquets is left open.

## Main declarations

* `TopologyByExample.LiphamUniformPort.not_firstCountableTopology`,
  `TopologyByExample.LiphamUniformPort.not_homogeneousSpace`: port bouquets of the uniform metric
  bridge tree over an infinite fibre.
* The witnesses `PortArens`, `PortCorkscrew`, `PortPlank`, `UniformPortArens`,
  `UniformPortCorkscrew`, `UniformPortPlank`, `AmalgamRatCorkscrew`, `AmalgamPsi`,
  `CountableRatCorkscrew`, `CountablePsi`, `UniformRatCorkscrew` and `UniformPsi`, each with one
  declaration per property value.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

/-- A finite `T₁` space is discrete, so a `T₁` space failing a property of discrete spaces is
infinite. -/
theorem infinite_of_not_of_discreteTopology {X : Type*} [TopologicalSpace X] [T1Space X]
    {C : Prop} (h : ¬C) (hC : DiscreteTopology X → C) : Infinite X := by
  by_contra hX
  rw [not_infinite_iff_finite] at hX
  exact h (hC inferInstance)

/-! ### The fibres -/

open OpenProblemFrontierSpaces in
/-- The deleted rational Bernstein–Niemytzki corkscrew is first countable. -/
instance deletedRatNiemytzkiCorkscrew_firstCountableTopology :
    FirstCountableTopology DeletedRatNiemytzkiCorkscrew :=
  deletedRatNiemytzkiCorkscrew_firstCountable

attribute [local instance] OpenProblems.Solutions.Sweep29E1.deletedRatNiemytzkiCorkscrew_nonempty

open OpenProblemFrontierSpaces in
/-- The deleted rational Bernstein–Niemytzki corkscrew is not completely regular. -/
theorem ratCorkscrew_not_completelyRegularSpace :
    ¬CompletelyRegularSpace DeletedRatNiemytzkiCorkscrew :=
  deletedRatNiemytzkiCorkscrew_not_completelyRegular

/-- The Arens square is infinite, not being regular. -/
instance arensSquare_infinite : Infinite ArensSquare :=
  infinite_of_not_of_discreteTopology LiphamSharp.arensSquare_not_regularSpace fun _ ↦ inferInstance

/-- The Tychonoff corkscrew is totally disconnected, being a scattered `T₁` space. -/
instance tychonoffCorkscrew_totallyDisconnectedSpace :
    TotallyDisconnectedSpace TychonoffCorkscrew.Space :=
  haveI := TychonoffCorkscrew.scatteredSpace
  inferInstance

/-- The Tychonoff corkscrew is not completely regular: it is not functionally Hausdorff. -/
theorem tychonoffCorkscrew_not_completelyRegularSpace :
    ¬CompletelyRegularSpace TychonoffCorkscrew.Space := fun _ ↦
  TychonoffCorkscrew.not_functionallyHausdorffSpace inferInstance

/-- The Tychonoff corkscrew is infinite, not being completely regular. -/
instance tychonoffCorkscrew_infinite : Infinite TychonoffCorkscrew.Space :=
  infinite_of_not_of_discreteTopology tychonoffCorkscrew_not_completelyRegularSpace
    fun _ ↦ inferInstance

/-- The deleted Tychonoff plank is infinite, not being normal. -/
instance deletedTychonoffPlank_infinite : Infinite DeletedTychonoffPlank :=
  infinite_of_not_of_discreteTopology DeletedTychonoffPlank.not_normalSpace fun _ ↦ inferInstance

/-! ### Port bouquets over the complete metric amalgam -/

namespace LiphamPort

open PortBouquet LiphamAmalgam

section General

variable (B : Type) [TopologicalSpace B]

theorem t2Space_of_t2Space [T2Space B] : T2Space (Over B) :=
  PortBouquet.t2Space B port ports_closed

theorem regularSpace [Nonempty B] [RegularSpace B] : RegularSpace (Over B) :=
  PortBouquet.regularSpace B port ports_closed

theorem completelyRegularSpace [CompletelyRegularSpace B] : CompletelyRegularSpace (Over B) :=
  PortBouquet.completelyRegularSpace B port ports_closed

theorem not_regularSpace (h : ¬RegularSpace B) : ¬RegularSpace (Over B) := fun _ ↦
  h (isClosedEmbedding_base B port ports_closed).isInducing.regularSpace

theorem not_completelyRegularSpace (h : ¬CompletelyRegularSpace B) :
    ¬CompletelyRegularSpace (Over B) := fun _ ↦
  h (isClosedEmbedding_base B port ports_closed).isInducing.completelyRegularSpace

theorem not_normalSpace (h : ¬NormalSpace B) : ¬NormalSpace (Over B) := fun _ ↦
  h (isClosedEmbedding_base B port ports_closed).normalSpace

end General
/-! #### The witnesses -/

/-- The port bouquet of copies of the complete metric amalgam over the Arens square. -/
abbrev PortArens := Over ArensSquare

/-- The port bouquet of copies of the complete metric amalgam over the Tychonoff corkscrew. -/
abbrev PortCorkscrew := Over TychonoffCorkscrew.Space

/-- The port bouquet of copies of the complete metric amalgam over the deleted Tychonoff
plank. -/
abbrev PortPlank := Over DeletedTychonoffPlank

namespace PortArens

theorem nontrivial : Nontrivial PortArens := inferInstance

theorem t1Space : T1Space PortArens := LiphamPort.t1Space _

theorem biconnectedSpace : BiconnectedSpace PortArens := (biconnectedSpace_and _).1

theorem not_hasDispersionPoint : ¬HasDispersionPoint PortArens :=
  (biconnectedSpace_and _).2

theorem t2Space : T2Space PortArens := LiphamPort.t2Space_of_t2Space _

theorem not_firstCountableTopology : ¬FirstCountableTopology PortArens :=
  LiphamPort.not_firstCountableTopology _

theorem not_separableSpace : ¬SeparableSpace PortArens := LiphamPort.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology PortArens := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace PortArens := LiphamPort.not_lindelofSpace _

theorem not_compactSpace : ¬CompactSpace PortArens := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace PortArens := fun _ ↦
  not_lindelofSpace inferInstance

theorem baireSpace : BaireSpace PortArens := LiphamPort.baireSpace _

theorem hasCountableDispersionSet : HasCountableDispersionSet PortArens :=
  LiphamPort.hasCountableDispersionSet _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace PortArens :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace PortArens :=
  LiphamPort.not_homogeneousSpace _

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace PortArens :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_regularSpace : ¬RegularSpace PortArens :=
  LiphamPort.not_regularSpace _ LiphamSharp.arensSquare_not_regularSpace

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace PortArens := fun _ ↦
  not_regularSpace inferInstance

theorem not_normalSpace : ¬NormalSpace PortArens := fun _ ↦
  haveI := t1Space
  not_regularSpace inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace PortArens := fun _ ↦
  not_normalSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace PortArens := fun _ ↦
  haveI := t2Space
  not_normalSpace inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace PortArens := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace PortArens :=
  fun _ ↦ not_metrizableSpace inferInstance

end PortArens

namespace PortCorkscrew

theorem nontrivial : Nontrivial PortCorkscrew := inferInstance

theorem t1Space : T1Space PortCorkscrew := LiphamPort.t1Space _

theorem biconnectedSpace : BiconnectedSpace PortCorkscrew := (biconnectedSpace_and _).1

theorem not_hasDispersionPoint : ¬HasDispersionPoint PortCorkscrew :=
  (biconnectedSpace_and _).2

theorem t2Space : T2Space PortCorkscrew := LiphamPort.t2Space_of_t2Space _

theorem regularSpace : RegularSpace PortCorkscrew := LiphamPort.regularSpace _

theorem not_firstCountableTopology : ¬FirstCountableTopology PortCorkscrew :=
  LiphamPort.not_firstCountableTopology _

theorem not_separableSpace : ¬SeparableSpace PortCorkscrew := LiphamPort.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology PortCorkscrew := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace PortCorkscrew := LiphamPort.not_lindelofSpace _

theorem not_compactSpace : ¬CompactSpace PortCorkscrew := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace PortCorkscrew := fun _ ↦
  not_lindelofSpace inferInstance

theorem baireSpace : BaireSpace PortCorkscrew := LiphamPort.baireSpace _

theorem hasCountableDispersionSet : HasCountableDispersionSet PortCorkscrew :=
  LiphamPort.hasCountableDispersionSet _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace PortCorkscrew :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace PortCorkscrew :=
  LiphamPort.not_homogeneousSpace _

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace PortCorkscrew :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace PortCorkscrew :=
  LiphamPort.not_completelyRegularSpace _ tychonoffCorkscrew_not_completelyRegularSpace

theorem not_normalSpace : ¬NormalSpace PortCorkscrew := fun _ ↦
  haveI := t1Space
  not_completelyRegularSpace inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace PortCorkscrew := fun _ ↦
  not_normalSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace PortCorkscrew := fun _ ↦
  haveI := t2Space
  not_normalSpace inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace PortCorkscrew := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace PortCorkscrew :=
  fun _ ↦ not_metrizableSpace inferInstance

end PortCorkscrew

namespace PortPlank

theorem nontrivial : Nontrivial PortPlank := inferInstance

theorem t1Space : T1Space PortPlank := LiphamPort.t1Space _

theorem biconnectedSpace : BiconnectedSpace PortPlank := (biconnectedSpace_and _).1

theorem not_hasDispersionPoint : ¬HasDispersionPoint PortPlank :=
  (biconnectedSpace_and _).2

theorem t2Space : T2Space PortPlank := LiphamPort.t2Space_of_t2Space _

theorem regularSpace : RegularSpace PortPlank := LiphamPort.regularSpace _

theorem completelyRegularSpace : CompletelyRegularSpace PortPlank :=
  LiphamPort.completelyRegularSpace _

theorem not_firstCountableTopology : ¬FirstCountableTopology PortPlank :=
  LiphamPort.not_firstCountableTopology _

theorem not_separableSpace : ¬SeparableSpace PortPlank := LiphamPort.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology PortPlank := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace PortPlank := LiphamPort.not_lindelofSpace _

theorem not_compactSpace : ¬CompactSpace PortPlank := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace PortPlank := fun _ ↦
  not_lindelofSpace inferInstance

theorem baireSpace : BaireSpace PortPlank := LiphamPort.baireSpace _

theorem hasCountableDispersionSet : HasCountableDispersionSet PortPlank :=
  LiphamPort.hasCountableDispersionSet _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace PortPlank :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace PortPlank :=
  LiphamPort.not_homogeneousSpace _

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace PortPlank :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_normalSpace : ¬NormalSpace PortPlank :=
  LiphamPort.not_normalSpace _ DeletedTychonoffPlank.not_normalSpace

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace PortPlank := fun _ ↦
  not_normalSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace PortPlank := fun _ ↦
  haveI := t2Space
  not_normalSpace inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace PortPlank := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace PortPlank :=
  fun _ ↦ not_metrizableSpace inferInstance

end PortPlank

end LiphamPort

/-! ### Port bouquets over the uniform metric bridge tree -/

namespace LiphamUniformPort

open PortBouquet MetricBridge LiphamBouquet

/-- The port bouquet over `B` of copies of the uniform metric bridge tree. -/
abbrev Over (B : Type) := MetricBridge.UniformPlain B

/-- Every open set of the uniform metric bridge tree around a port leaves the ports. -/
theorem exists_notMem_ports {V : Set (MetricBridge.Space SequentialBridge.I)} (hV : IsOpen V)
    {w : MetricBridge.Space SequentialBridge.I} (hw : w ∈ V) : ∃ y ∈ V, y ∉ range uFrame.a := by
  obtain ⟨y, hyV, -, hna⟩ := higher hV hw
  refine ⟨y, hyV, ?_⟩
  rintro ⟨i, hi⟩
  exact hna ⟨i, congrArg Subtype.val hi⟩

/-- The uniform frame has a port other than the attaching one. -/
theorem nonempty_other : Nonempty (Other (port uFrame)) := by
  have hn : {i | i ≠ LiphamBouquet.index (FanTests.system SequentialBridge.I)} ∈
      FanTests.system SequentialBridge.I :=
    Ultrafilter.compl_mem_iff_notMem.mpr (uFrame.free _)
  obtain ⟨j, hj⟩ := (FanTests.system SequentialBridge.I).nonempty_of_mem hn
  exact ⟨⟨⟨uFrame.a j, mem_range_self j⟩, fun e ↦ hj (uFrame.inj (congrArg Subtype.val e))⟩⟩

section General

variable (B : Type) [TopologicalSpace B]

omit [TopologicalSpace B] in
theorem nontrivial [Nonempty B] : Nontrivial (Over B) := by
  obtain ⟨i, j, hij⟩ := exists_pair_ne SequentialBridge.I
  let b := Classical.arbitrary B
  exact ⟨⟨PortBouquet.copy B _ b (uFrame.a i), PortBouquet.copy B _ b (uFrame.a j),
    fun h ↦ hij (uFrame.inj (injective_copy B _ b h))⟩⟩

theorem t1Space [T1Space B] : T1Space (Over B) := LiphamBouquet.t1 uFrame B

theorem biconnectedSpace [Nonempty B] [TotallyDisconnectedSpace B] :
    BiconnectedSpace (Over B) :=
  LiphamBouquet.bic uFrame B

theorem not_hasDispersionPoint [Nonempty B] : ¬HasDispersionPoint (Over B) := plainNoPoint B

theorem t2Space [T2Space B] : T2Space (Over B) := PortBouquet.t2Space B _ uFrame.closed

theorem regularSpace [Nonempty B] [RegularSpace B] : RegularSpace (Over B) :=
  PortBouquet.regularSpace B _ uFrame.closed

theorem completelyRegularSpace [CompletelyRegularSpace B] : CompletelyRegularSpace (Over B) :=
  PortBouquet.completelyRegularSpace B _ uFrame.closed

/-- An infinite fibre makes the bouquet fail to be first countable at the shared ports. -/
theorem not_firstCountableTopology [Infinite B] : ¬FirstCountableTopology (Over B) := fun _ ↦
  PortBouquet.not_isCountablyGenerated_nhds_shared B _ nonempty_other.some
    (fun _ hV hq ↦ exists_notMem_ports hV hq) inferInstance

/-- Over an infinite fibre the points off the ports are first countable and the shared ports
are not, so the bouquet is not homogeneous. -/
theorem not_homogeneousSpace [Infinite B] : ¬HomogeneousSpace (Over B) := by
  obtain ⟨y₀, -, hy₀⟩ := exists_notMem_ports isOpen_univ
    (mem_univ (uFrame.a (LiphamBouquet.index (FanTests.system SequentialBridge.I))))
  exact PortBouquet.not_homogeneousSpace B _ (uFrame.closed _ Subset.rfl) nonempty_other.some
    (fun _ hV hq ↦ exists_notMem_ports hV hq) hy₀

/-- The bouquet maps continuously onto the metrizable non-Lindelöf model, so it is not
separable. -/
theorem not_separableSpace [Nonempty B] : ¬SeparableSpace (Over B) := by
  intro _
  have hs : Function.Surjective (PortBouquet.project B (port uFrame)) :=
    fun y ↦ ⟨_, project_copy B (port uFrame) (Classical.arbitrary B) y⟩
  have : SeparableSpace (MetricBridge.Space SequentialBridge.I) :=
    hs.denseRange.separableSpace (continuous_project B (port uFrame))
  let := metrizableSpaceMetric (MetricBridge.Space SequentialBridge.I)
  exact notLindelof (A := SequentialBridge.I) inferInstance

theorem not_lindelofSpace [Nonempty B] : ¬LindelofSpace (Over B) := plainNotLindelof B

/-- The bouquet over a meagre model is meagre in itself. -/
theorem not_baireSpace [Nonempty B] : ¬BaireSpace (Over B) := fun _ ↦
  not_isMeagre_of_isOpen isOpen_univ
    ⟨PortBouquet.base B (port uFrame) (Classical.arbitrary B), trivial⟩
    (PortBouquet.meagre B (port uFrame) (MetricBridge.meagre (A := SequentialBridge.I)))

theorem not_hasCountableDispersionSet [Nonempty B] : ¬HasCountableDispersionSet (Over B) :=
  uniformPlainNoCountable B

theorem not_regularSpace (h : ¬RegularSpace B) : ¬RegularSpace (Over B) := fun _ ↦
  h (isClosedEmbedding_base B (port uFrame) uFrame.closed).isInducing.regularSpace

theorem not_completelyRegularSpace (h : ¬CompletelyRegularSpace B) :
    ¬CompletelyRegularSpace (Over B) := fun _ ↦
  h (isClosedEmbedding_base B (port uFrame) uFrame.closed).isInducing.completelyRegularSpace

theorem not_normalSpace (h : ¬NormalSpace B) : ¬NormalSpace (Over B) := fun _ ↦
  h (isClosedEmbedding_base B (port uFrame) uFrame.closed).normalSpace

end General

/-! #### The witnesses -/

/-- The port bouquet of copies of the uniform metric bridge tree over the Arens square. -/
abbrev UniformPortArens := Over ArensSquare

/-- The port bouquet of copies of the uniform metric bridge tree over the Tychonoff
corkscrew. -/
abbrev UniformPortCorkscrew := Over TychonoffCorkscrew.Space

/-- The port bouquet of copies of the uniform metric bridge tree over the deleted Tychonoff
plank. -/
abbrev UniformPortPlank := Over DeletedTychonoffPlank

namespace UniformPortArens

theorem nontrivial : Nontrivial UniformPortArens := LiphamUniformPort.nontrivial _

theorem t1Space : T1Space UniformPortArens := LiphamUniformPort.t1Space _

theorem biconnectedSpace : BiconnectedSpace UniformPortArens := LiphamUniformPort.biconnectedSpace _

theorem not_hasDispersionPoint : ¬HasDispersionPoint UniformPortArens :=
  LiphamUniformPort.not_hasDispersionPoint _

theorem t2Space : T2Space UniformPortArens := LiphamUniformPort.t2Space _

theorem not_firstCountableTopology : ¬FirstCountableTopology UniformPortArens :=
  LiphamUniformPort.not_firstCountableTopology _

theorem not_separableSpace : ¬SeparableSpace UniformPortArens :=
  LiphamUniformPort.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology UniformPortArens := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace UniformPortArens := LiphamUniformPort.not_lindelofSpace _

theorem not_compactSpace : ¬CompactSpace UniformPortArens := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace UniformPortArens := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_baireSpace : ¬BaireSpace UniformPortArens := LiphamUniformPort.not_baireSpace _

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet UniformPortArens :=
  LiphamUniformPort.not_hasCountableDispersionSet _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace UniformPortArens :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace UniformPortArens :=
  LiphamUniformPort.not_homogeneousSpace _

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace UniformPortArens :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_regularSpace : ¬RegularSpace UniformPortArens :=
  LiphamUniformPort.not_regularSpace _ LiphamSharp.arensSquare_not_regularSpace

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace UniformPortArens := fun _ ↦
  not_regularSpace inferInstance

theorem not_normalSpace : ¬NormalSpace UniformPortArens := fun _ ↦
  haveI := t1Space
  not_regularSpace inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace UniformPortArens := fun _ ↦
  not_normalSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace UniformPortArens := fun _ ↦
  haveI := t2Space
  not_normalSpace inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace UniformPortArens := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace UniformPortArens :=
  fun _ ↦ not_metrizableSpace inferInstance

end UniformPortArens

namespace UniformPortCorkscrew

theorem nontrivial : Nontrivial UniformPortCorkscrew := LiphamUniformPort.nontrivial _

theorem t1Space : T1Space UniformPortCorkscrew := LiphamUniformPort.t1Space _

theorem biconnectedSpace : BiconnectedSpace UniformPortCorkscrew :=
  LiphamUniformPort.biconnectedSpace _

theorem not_hasDispersionPoint : ¬HasDispersionPoint UniformPortCorkscrew :=
  LiphamUniformPort.not_hasDispersionPoint _

theorem t2Space : T2Space UniformPortCorkscrew := LiphamUniformPort.t2Space _

theorem regularSpace : RegularSpace UniformPortCorkscrew := LiphamUniformPort.regularSpace _

theorem not_firstCountableTopology : ¬FirstCountableTopology UniformPortCorkscrew :=
  LiphamUniformPort.not_firstCountableTopology _

theorem not_separableSpace : ¬SeparableSpace UniformPortCorkscrew :=
  LiphamUniformPort.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology UniformPortCorkscrew := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace UniformPortCorkscrew :=
  LiphamUniformPort.not_lindelofSpace _

theorem not_compactSpace : ¬CompactSpace UniformPortCorkscrew := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace UniformPortCorkscrew := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_baireSpace : ¬BaireSpace UniformPortCorkscrew := LiphamUniformPort.not_baireSpace _

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet UniformPortCorkscrew :=
  LiphamUniformPort.not_hasCountableDispersionSet _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace UniformPortCorkscrew :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace UniformPortCorkscrew :=
  LiphamUniformPort.not_homogeneousSpace _

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace UniformPortCorkscrew :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace UniformPortCorkscrew :=
  LiphamUniformPort.not_completelyRegularSpace _ tychonoffCorkscrew_not_completelyRegularSpace

theorem not_normalSpace : ¬NormalSpace UniformPortCorkscrew := fun _ ↦
  haveI := t1Space
  not_completelyRegularSpace inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace UniformPortCorkscrew := fun _ ↦
  not_normalSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace UniformPortCorkscrew := fun _ ↦
  haveI := t2Space
  not_normalSpace inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace UniformPortCorkscrew := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace UniformPortCorkscrew :=
  fun _ ↦ not_metrizableSpace inferInstance

end UniformPortCorkscrew

namespace UniformPortPlank

theorem nontrivial : Nontrivial UniformPortPlank := LiphamUniformPort.nontrivial _

theorem t1Space : T1Space UniformPortPlank := LiphamUniformPort.t1Space _

theorem biconnectedSpace : BiconnectedSpace UniformPortPlank := LiphamUniformPort.biconnectedSpace _

theorem not_hasDispersionPoint : ¬HasDispersionPoint UniformPortPlank :=
  LiphamUniformPort.not_hasDispersionPoint _

theorem t2Space : T2Space UniformPortPlank := LiphamUniformPort.t2Space _

theorem regularSpace : RegularSpace UniformPortPlank := LiphamUniformPort.regularSpace _

theorem completelyRegularSpace : CompletelyRegularSpace UniformPortPlank :=
  LiphamUniformPort.completelyRegularSpace _

theorem not_firstCountableTopology : ¬FirstCountableTopology UniformPortPlank :=
  LiphamUniformPort.not_firstCountableTopology _

theorem not_separableSpace : ¬SeparableSpace UniformPortPlank :=
  LiphamUniformPort.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology UniformPortPlank := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace UniformPortPlank := LiphamUniformPort.not_lindelofSpace _

theorem not_compactSpace : ¬CompactSpace UniformPortPlank := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace UniformPortPlank := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_baireSpace : ¬BaireSpace UniformPortPlank := LiphamUniformPort.not_baireSpace _

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet UniformPortPlank :=
  LiphamUniformPort.not_hasCountableDispersionSet _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace UniformPortPlank :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace UniformPortPlank :=
  LiphamUniformPort.not_homogeneousSpace _

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace UniformPortPlank :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_normalSpace : ¬NormalSpace UniformPortPlank :=
  LiphamUniformPort.not_normalSpace _ DeletedTychonoffPlank.not_normalSpace

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace UniformPortPlank := fun _ ↦
  not_normalSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace UniformPortPlank := fun _ ↦
  haveI := t2Space
  not_normalSpace inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace UniformPortPlank := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace UniformPortPlank :=
  fun _ ↦ not_metrizableSpace inferInstance

end UniformPortPlank

end LiphamUniformPort

/-! ### Product-collar bouquets over the complete metric amalgam -/

namespace LiphamAmalgam

open SharpBouquet

section Separation

variable (B : Type) [TopologicalSpace B]

theorem regularSpace [RegularSpace B] : RegularSpace (Over B) :=
  SharpBouquet.regularSpace B port secondPort ports_closed

theorem completelyRegularSpace [Nonempty B] [CompletelyRegularSpace B] :
    CompletelyRegularSpace (Over B) :=
  SharpBouquet.completelyRegularSpace B port secondPort ports_closed

theorem not_completelyRegularSpace (h : ¬CompletelyRegularSpace B) :
    ¬CompletelyRegularSpace (Over B) := fun _ ↦
  h (isClosedEmbedding_base B port secondPort false ports_closed).isInducing.completelyRegularSpace

theorem not_normalSpace (h : ¬NormalSpace B) : ¬NormalSpace (Over B) := fun _ ↦
  h (isClosedEmbedding_base B port secondPort false ports_closed).normalSpace

end Separation

/-! #### The witnesses -/

/-- The product-collar bouquet of copies of the complete metric amalgam over the deleted rational
Bernstein–Niemytzki corkscrew. -/
abbrev AmalgamRatCorkscrew := Over OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew

/-- The product-collar bouquet of copies of the complete metric amalgam over a Mrówka
`Ψ`-space. -/
abbrev AmalgamPsi := Over MADPsiSpace

namespace AmalgamRatCorkscrew

theorem nontrivial : Nontrivial AmalgamRatCorkscrew := LiphamAmalgam.nontrivial _

theorem t1Space : T1Space AmalgamRatCorkscrew := LiphamAmalgam.t1Space _

theorem biconnectedSpace : BiconnectedSpace AmalgamRatCorkscrew := LiphamAmalgam.biconnectedSpace _

theorem not_hasDispersionPoint : ¬HasDispersionPoint AmalgamRatCorkscrew :=
  LiphamAmalgam.not_hasDispersionPoint _

theorem t2Space : T2Space AmalgamRatCorkscrew := LiphamAmalgam.t2Space _

theorem regularSpace : RegularSpace AmalgamRatCorkscrew := LiphamAmalgam.regularSpace _

theorem firstCountableTopology : FirstCountableTopology AmalgamRatCorkscrew :=
  (LiphamAmalgam.firstCountable_iff _).mp inferInstance

theorem not_separableSpace : ¬SeparableSpace AmalgamRatCorkscrew :=
  LiphamAmalgam.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology AmalgamRatCorkscrew := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace AmalgamRatCorkscrew := LiphamAmalgam.not_lindelofSpace _

theorem not_compactSpace : ¬CompactSpace AmalgamRatCorkscrew := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace AmalgamRatCorkscrew := fun _ ↦
  not_lindelofSpace inferInstance

theorem baireSpace : BaireSpace AmalgamRatCorkscrew := LiphamAmalgam.baireSpace _

theorem hasCountableDispersionSet : HasCountableDispersionSet AmalgamRatCorkscrew :=
  LiphamAmalgam.hasCountableDispersionSet _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace AmalgamRatCorkscrew :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace AmalgamRatCorkscrew :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace AmalgamRatCorkscrew :=
  LiphamAmalgam.not_completelyRegularSpace _ ratCorkscrew_not_completelyRegularSpace

theorem not_normalSpace : ¬NormalSpace AmalgamRatCorkscrew := fun _ ↦
  haveI := t1Space
  not_completelyRegularSpace inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace AmalgamRatCorkscrew := fun _ ↦
  not_normalSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace AmalgamRatCorkscrew := fun _ ↦
  haveI := t2Space
  not_normalSpace inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace AmalgamRatCorkscrew := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace AmalgamRatCorkscrew :=
  fun _ ↦ not_metrizableSpace inferInstance

end AmalgamRatCorkscrew

namespace AmalgamPsi

theorem nontrivial : Nontrivial AmalgamPsi := LiphamAmalgam.nontrivial _

theorem t1Space : T1Space AmalgamPsi := LiphamAmalgam.t1Space _

theorem biconnectedSpace : BiconnectedSpace AmalgamPsi := LiphamAmalgam.biconnectedSpace _

theorem not_hasDispersionPoint : ¬HasDispersionPoint AmalgamPsi :=
  LiphamAmalgam.not_hasDispersionPoint _

theorem t2Space : T2Space AmalgamPsi := LiphamAmalgam.t2Space _

theorem regularSpace : RegularSpace AmalgamPsi := LiphamAmalgam.regularSpace _

theorem completelyRegularSpace : CompletelyRegularSpace AmalgamPsi :=
  LiphamAmalgam.completelyRegularSpace _

theorem firstCountableTopology : FirstCountableTopology AmalgamPsi :=
  (LiphamAmalgam.firstCountable_iff _).mp inferInstance

theorem not_separableSpace : ¬SeparableSpace AmalgamPsi := LiphamAmalgam.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology AmalgamPsi := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace AmalgamPsi := LiphamAmalgam.not_lindelofSpace _

theorem not_compactSpace : ¬CompactSpace AmalgamPsi := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace AmalgamPsi := fun _ ↦
  not_lindelofSpace inferInstance

theorem baireSpace : BaireSpace AmalgamPsi := LiphamAmalgam.baireSpace _

theorem hasCountableDispersionSet : HasCountableDispersionSet AmalgamPsi :=
  LiphamAmalgam.hasCountableDispersionSet _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace AmalgamPsi :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace AmalgamPsi :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_normalSpace : ¬NormalSpace AmalgamPsi :=
  LiphamAmalgam.not_normalSpace _ MADPsiSpace.not_normalSpace

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace AmalgamPsi := fun _ ↦
  not_normalSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace AmalgamPsi := fun _ ↦
  haveI := t2Space
  not_normalSpace inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace AmalgamPsi := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace AmalgamPsi :=
  fun _ ↦ not_metrizableSpace inferInstance

end AmalgamPsi

end LiphamAmalgam

/-! ### Product-collar bouquets over the metric bridge trees -/

namespace LiphamSharp

open MetricBridge SharpBouquet LiphamBouquet

section Separation

variable {A : Type} [FanTests.System A] [Infinite A]
variable (B : Type) [TopologicalSpace B]

theorem regularSpace [RegularSpace B] : RegularSpace (PlainOver (A := A) false B) :=
  SharpBouquet.regularSpace B _ _ (ports (A := A)).closed

theorem completelyRegularSpace [Nonempty B] [CompletelyRegularSpace B] :
    CompletelyRegularSpace (PlainOver (A := A) false B) :=
  SharpBouquet.completelyRegularSpace B _ _ (ports (A := A)).closed

theorem not_completelyRegularSpace (h : ¬CompletelyRegularSpace B) :
    ¬CompletelyRegularSpace (PlainOver (A := A) false B) := fun _ ↦
  h (isClosedEmbedding_base' (A := A) B).isInducing.completelyRegularSpace

theorem not_normalSpace (h : ¬NormalSpace B) : ¬NormalSpace (PlainOver (A := A) false B) :=
  fun _ ↦ h (isClosedEmbedding_base' (A := A) B).normalSpace

end Separation

/-! #### The witnesses -/

/-- The product-collar bouquet of copies of the countable metric bridge tree over the deleted
rational Bernstein–Niemytzki corkscrew. -/
abbrev CountableRatCorkscrew :=
  SharpCountablePlain OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew

/-- The product-collar bouquet of copies of the countable metric bridge tree over a Mrówka
`Ψ`-space. -/
abbrev CountablePsi := SharpCountablePlain MADPsiSpace

/-- The product-collar bouquet of copies of the uniform metric bridge tree over the deleted
rational Bernstein–Niemytzki corkscrew. -/
abbrev UniformRatCorkscrew :=
  SharpUniformPlain OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew

/-- The product-collar bouquet of copies of the uniform metric bridge tree over a Mrówka
`Ψ`-space. -/
abbrev UniformPsi := SharpUniformPlain MADPsiSpace

namespace CountableRatCorkscrew

theorem nontrivial : Nontrivial CountableRatCorkscrew := LiphamSharp.nontrivial _

theorem t1Space : T1Space CountableRatCorkscrew := sharpPlain_t1 false _

theorem biconnectedSpace : BiconnectedSpace CountableRatCorkscrew := frame_biconnected _ false _

theorem not_hasDispersionPoint : ¬HasDispersionPoint CountableRatCorkscrew :=
  sharpPlain_noPoint false _

theorem t2Space : T2Space CountableRatCorkscrew := sharpPlain_t2 false _

theorem regularSpace : RegularSpace CountableRatCorkscrew := LiphamSharp.regularSpace _

theorem firstCountableTopology : FirstCountableTopology CountableRatCorkscrew :=
  (sharpPlain_first _).mp inferInstance

theorem not_separableSpace : ¬SeparableSpace CountableRatCorkscrew :=
  LiphamSharp.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology CountableRatCorkscrew := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace CountableRatCorkscrew := sharpPlain_notLindelof false _

theorem not_compactSpace : ¬CompactSpace CountableRatCorkscrew := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace CountableRatCorkscrew := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_baireSpace : ¬BaireSpace CountableRatCorkscrew := LiphamSharp.not_baireSpace _

theorem hasCountableDispersionSet : HasCountableDispersionSet CountableRatCorkscrew :=
  frame_countableDispersion _ false _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace CountableRatCorkscrew :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace CountableRatCorkscrew :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace CountableRatCorkscrew :=
  LiphamSharp.not_completelyRegularSpace _ ratCorkscrew_not_completelyRegularSpace

theorem not_normalSpace : ¬NormalSpace CountableRatCorkscrew := fun _ ↦
  haveI := t1Space
  not_completelyRegularSpace inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace CountableRatCorkscrew := fun _ ↦
  not_normalSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace CountableRatCorkscrew := fun _ ↦
  haveI := t2Space
  not_normalSpace inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace CountableRatCorkscrew := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace CountableRatCorkscrew :=
  fun _ ↦ not_metrizableSpace inferInstance

end CountableRatCorkscrew

namespace CountablePsi

theorem nontrivial : Nontrivial CountablePsi := LiphamSharp.nontrivial _

theorem t1Space : T1Space CountablePsi := sharpPlain_t1 false _

theorem biconnectedSpace : BiconnectedSpace CountablePsi := frame_biconnected _ false _

theorem not_hasDispersionPoint : ¬HasDispersionPoint CountablePsi :=
  sharpPlain_noPoint false _

theorem t2Space : T2Space CountablePsi := sharpPlain_t2 false _

theorem regularSpace : RegularSpace CountablePsi := LiphamSharp.regularSpace _

theorem completelyRegularSpace : CompletelyRegularSpace CountablePsi :=
  LiphamSharp.completelyRegularSpace _

theorem firstCountableTopology : FirstCountableTopology CountablePsi :=
  (sharpPlain_first _).mp inferInstance

theorem not_separableSpace : ¬SeparableSpace CountablePsi := LiphamSharp.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology CountablePsi := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace CountablePsi := sharpPlain_notLindelof false _

theorem not_compactSpace : ¬CompactSpace CountablePsi := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace CountablePsi := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_baireSpace : ¬BaireSpace CountablePsi := LiphamSharp.not_baireSpace _

theorem hasCountableDispersionSet : HasCountableDispersionSet CountablePsi :=
  frame_countableDispersion _ false _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace CountablePsi :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace CountablePsi :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_normalSpace : ¬NormalSpace CountablePsi :=
  LiphamSharp.not_normalSpace _ MADPsiSpace.not_normalSpace

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace CountablePsi := fun _ ↦
  not_normalSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace CountablePsi := fun _ ↦
  haveI := t2Space
  not_normalSpace inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace CountablePsi := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace CountablePsi :=
  fun _ ↦ not_metrizableSpace inferInstance

end CountablePsi

namespace UniformRatCorkscrew

theorem nontrivial : Nontrivial UniformRatCorkscrew := LiphamSharp.nontrivial _

theorem t1Space : T1Space UniformRatCorkscrew := sharpPlain_t1 false _

theorem biconnectedSpace : BiconnectedSpace UniformRatCorkscrew := frame_biconnected _ false _

theorem not_hasDispersionPoint : ¬HasDispersionPoint UniformRatCorkscrew :=
  sharpPlain_noPoint false _

theorem t2Space : T2Space UniformRatCorkscrew := sharpPlain_t2 false _

theorem regularSpace : RegularSpace UniformRatCorkscrew := LiphamSharp.regularSpace _

theorem firstCountableTopology : FirstCountableTopology UniformRatCorkscrew :=
  (sharpPlain_first _).mp inferInstance

theorem not_separableSpace : ¬SeparableSpace UniformRatCorkscrew := LiphamSharp.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology UniformRatCorkscrew := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace UniformRatCorkscrew := sharpPlain_notLindelof false _

theorem not_compactSpace : ¬CompactSpace UniformRatCorkscrew := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace UniformRatCorkscrew := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_baireSpace : ¬BaireSpace UniformRatCorkscrew := LiphamSharp.not_baireSpace _

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet UniformRatCorkscrew :=
  sharpUniformPlain_noCountable false _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace UniformRatCorkscrew :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace UniformRatCorkscrew :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace UniformRatCorkscrew :=
  LiphamSharp.not_completelyRegularSpace _ ratCorkscrew_not_completelyRegularSpace

theorem not_normalSpace : ¬NormalSpace UniformRatCorkscrew := fun _ ↦
  haveI := t1Space
  not_completelyRegularSpace inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace UniformRatCorkscrew := fun _ ↦
  not_normalSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace UniformRatCorkscrew := fun _ ↦
  haveI := t2Space
  not_normalSpace inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace UniformRatCorkscrew := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace UniformRatCorkscrew :=
  fun _ ↦ not_metrizableSpace inferInstance

end UniformRatCorkscrew

namespace UniformPsi

theorem nontrivial : Nontrivial UniformPsi := LiphamSharp.nontrivial _

theorem t1Space : T1Space UniformPsi := sharpPlain_t1 false _

theorem biconnectedSpace : BiconnectedSpace UniformPsi := frame_biconnected _ false _

theorem not_hasDispersionPoint : ¬HasDispersionPoint UniformPsi :=
  sharpPlain_noPoint false _

theorem t2Space : T2Space UniformPsi := sharpPlain_t2 false _

theorem regularSpace : RegularSpace UniformPsi := LiphamSharp.regularSpace _

theorem completelyRegularSpace : CompletelyRegularSpace UniformPsi :=
  LiphamSharp.completelyRegularSpace _

theorem firstCountableTopology : FirstCountableTopology UniformPsi :=
  (sharpPlain_first _).mp inferInstance

theorem not_separableSpace : ¬SeparableSpace UniformPsi := LiphamSharp.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology UniformPsi := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace UniformPsi := sharpPlain_notLindelof false _

theorem not_compactSpace : ¬CompactSpace UniformPsi := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace UniformPsi := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_baireSpace : ¬BaireSpace UniformPsi := LiphamSharp.not_baireSpace _

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet UniformPsi :=
  sharpUniformPlain_noCountable false _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace UniformPsi :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace UniformPsi :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_normalSpace : ¬NormalSpace UniformPsi :=
  LiphamSharp.not_normalSpace _ MADPsiSpace.not_normalSpace

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace UniformPsi := fun _ ↦
  not_normalSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace UniformPsi := fun _ ↦
  haveI := t2Space
  not_normalSpace inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace UniformPsi := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace UniformPsi :=
  fun _ ↦ not_metrizableSpace inferInstance

end UniformPsi

end LiphamSharp

end TopologyByExample
