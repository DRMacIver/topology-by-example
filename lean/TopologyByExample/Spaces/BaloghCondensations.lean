/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BaloghValues
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Theorems.BaloghCantorBouquetMainClosures
public import TopologyByExample.Theorems.CondensationLaws
public import TopologyByExample.Theorems.MediumCluster10MainClosures

/-!
# Strongly connected regular spaces over Balogh's Dowker space

The totally path disconnected Hewitt condensation of the complete Bernstein space over Balogh's
Dowker space, the Hewitt condensation of the complete arc space over it, and the corkscrew
dispersion tree over it. These spaces are regular, strongly connected and not countably
metacompact, and they have the cardinality of the continuum.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Balogh

/-- The totally path disconnected Hewitt condensation of the complete Bernstein space over Balogh's
Dowker space. -/
abbrev HewittBernstein : Type := HewittTPDCondensation Bernstein

/-- The Hewitt condensation of the complete arc space over Balogh's Dowker space. -/
abbrev HewittArcs : Type := HewittBaseCondensation Arcs

/-- The corkscrew dispersion tree over Balogh's Dowker space. -/
abbrev CorkscrewTree : Type := CorkscrewDispersionTree Space

private theorem not_countablyTightSpace_of_isEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsEmbedding f) (hX : ¬CountablyTightSpace X) :
    ¬CountablyTightSpace Y :=
  fun _ ↦ hX (CompactHausdorff.countablyTight_of_isEmbedding hf)

private theorem not_sequentiallyDiscreteSpace_of_isEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsEmbedding f) (hX : ¬SequentiallyDiscreteSpace X) :
    ¬SequentiallyDiscreteSpace Y :=
  fun hY ↦ hX ⟨fun u a hu ↦ by
    filter_upwards [hY.eventually_eq_of_tendsto (f ∘ u) (f a)
      ((hf.continuous.tendsto a).comp hu)] with n hn
    exact hf.injective hn⟩

/-! ### The condensation of the Bernstein space -/

namespace HewittBernstein

theorem mk_eq : #HewittBernstein = 𝔠 :=
  CondensationLaws.mk_tpd _ MainClosures.baloghBernstein_cardinal_eq.le

theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace HewittBernstein :=
  HewittTPDCondensation.not_countablyMetacompactSpace_of_not not_countablyMetacompactBernstein

theorem not_countablyTightSpace : ¬CountablyTightSpace HewittBernstein :=
  not_countablyTightSpace_of_isEmbedding
    (HewittTPDCondensation.isClosedEmbedding_base
      (attach := HewittTPDCondensation.pairs Bernstein)).isEmbedding not_countablyTightBernstein

theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace HewittBernstein :=
  not_sequentiallyDiscreteSpace_of_isEmbedding
    (HewittTPDCondensation.isClosedEmbedding_base
      (attach := HewittTPDCondensation.pairs Bernstein)).isEmbedding
    MainClosures.baloghBernstein_not_sequentiallyDiscreteSpace

theorem not_ccc : ¬∀ S : Set (Set HewittBernstein), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  obtain ⟨W, hW, hpre, π, hπ, hπb⟩ := HewittTPDCondensation.exists_open_retraction_of_isOpen
    (attach := HewittTPDCondensation.pairs Bernstein) isOpen_univ
  exact CondensationLaws.not_ccc_of_retraction hW (continuous_subtypeVal.comp hπ)
    (fun b ↦ ⟨_, congrArg Subtype.val (hπb ⟨b, trivial⟩)⟩) MainClosures.baloghBernstein_not_ccc

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet HewittBernstein :=
  have : LocallyConnectedSpace HewittBernstein := HewittTPDCondensation.locallyConnectedSpace
  MediumCluster10.not_hasCountableDispersionSet_of_not_ccc not_ccc

theorem isMeagre : IsMeagre (univ : Set HewittBernstein) := CondensationLaws.isMeagre_tpd _

end HewittBernstein

/-! ### The condensation of the arc space -/

namespace HewittArcs

theorem mk_eq : #HewittArcs = 𝔠 :=
  CondensationLaws.mk_base _ MainClosures.baloghArcs_cardinal_eq.le

theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace HewittArcs :=
  HewittBaseCondensation.not_countablyMetacompactSpace_of_not not_countablyMetacompactArcs

theorem not_countablyTightSpace : ¬CountablyTightSpace HewittArcs :=
  not_countablyTightSpace_of_isEmbedding
    (HewittBaseCondensation.isClosedEmbedding_base
      (attach := HewittBaseCondensation.pairs Arcs)).isEmbedding not_countablyTightArcs

theorem not_ccc : ¬∀ S : Set (Set HewittArcs), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  obtain ⟨W, hW, hpre, π, hπ, hπb⟩ := HewittBaseCondensation.exists_open_retraction_of_isOpen
    (attach := HewittBaseCondensation.pairs Arcs) isOpen_univ
  exact CondensationLaws.not_ccc_of_retraction hW (continuous_subtypeVal.comp hπ)
    (fun b ↦ ⟨_, congrArg Subtype.val (hπb ⟨b, trivial⟩)⟩) MainClosures.baloghArcs_not_ccc

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet HewittArcs :=
  MediumCluster10.not_hasCountableDispersionSet_of_not_ccc not_ccc

theorem isMeagre : IsMeagre (univ : Set HewittArcs) := CondensationLaws.isMeagre_base _

end HewittArcs

/-! ### The corkscrew dispersion tree -/

instance : TotallySeparatedSpace Space := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  obtain ⟨U, hU, hx, hUy⟩ := (isTopologicalBasis_isClopen (X := Space)).exists_subset_of_mem_open
    (show x ∈ ({y}ᶜ : Set Space) from hxy) isOpen_compl_singleton
  exact ⟨U, hU, hx, fun hy ↦ hUy hy rfl⟩

namespace CorkscrewTree

theorem mk_eq : #CorkscrewTree = 𝔠 :=
  (CondensationLaws.mk_tree_le _ MainClosures.baloghDowker_cardinal_eq.le).antisymm
    (MainClosures.baloghDowker_cardinal_eq.ge.trans
      (Cardinal.mk_le_of_injective CorkscrewDispersionTree.base_injective))

theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace CorkscrewTree :=
  CorkscrewDispersionTree.not_countablyMetacompactSpace_of_not
    Balogh.not_countablyMetacompactSpace

theorem not_countablyTightSpace : ¬CountablyTightSpace CorkscrewTree :=
  not_countablyTightSpace_of_isEmbedding
    CorkscrewDispersionTree.isClosedEmbedding_base.isEmbedding Balogh.not_countablyTightSpace

theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace CorkscrewTree :=
  not_sequentiallyDiscreteSpace_of_isEmbedding
    ((CorkscrewDispersionTree.closedEmbedding_bandMap 0).isEmbedding.comp
      (.sigmaMk (σ := fun _ : CorkscrewDispersionTree.Node Space ↦ DeletedTychonoffPlank)
        (i := .base ⟨∅, 0⟩)))
    DeletedTychonoffPlank.not_sequentiallyDiscreteSpace

theorem not_ccc : ¬∀ S : Set (Set CorkscrewTree), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable :=
  CondensationLaws.not_ccc_tree MainClosures.baloghDowker_not_ccc

theorem isMeagre : IsMeagre (univ : Set CorkscrewTree) := CondensationLaws.isMeagre_tree _

end CorkscrewTree

end TopologyByExample.Balogh
