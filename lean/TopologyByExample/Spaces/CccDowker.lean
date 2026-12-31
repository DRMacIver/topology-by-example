/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.EnvelopeSize
public import TopologyByExample.Spaces.CarvalhoRodriguesDowker
public import TopologyByExample.Theorems.Subspaces.Refinements
import TopologyByExample.Theorems.DiscreteKernels
import TopologyByExample.Theorems.HighLeverageImplications
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.LeafBundle026

/-!
# A meagre ccc ultranormal Dowker space of cardinality aleph two

Enlarge the Carvalho–Rodrigues Dowker P-space without increasing
its cardinality. Its closed copy obstructs countable metacompactness
and the meta-Lindelöf property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

namespace CccDowker

open Spaces.CarvalhoRodriguesDowker

abbrev Core := CarvalhoRodriguesDowkerPSpace

theorem large : ℵ₁ < #Core := by
  rw [card_eq_aleph_two]
  exact aleph_lt_aleph.mpr one_lt_two

local instance coreSize : Uncountable Core :=
  aleph0_lt_mk_iff.mp (aleph0_lt_aleph_one.trans large)

local instance coreUltra : UltranormalSpace Core := by
  have : NormalSpace Core := normalSpace
  have : PSpace Core := pSpace
  constructor
  intro A B ha hb hd
  obtain ⟨f, hf, hg, _⟩ := exists_continuous_zero_one_of_isClosed ha hb hd
  have hc : IsClosed (f ⁻¹' {0}) := isClosed_singleton.preimage f.continuous
  exact ⟨_, ⟨hc, PSpace.isOpen_of_isGδ _ (isClosed_singleton.isGδ.preimage f.continuous)⟩,
    fun _ h ↦ hf h, fun _ h he ↦ one_ne_zero ((hg h).symm.trans he)⟩

local instance coreCountable : CountableSetsClosed Core := by
  have : PSpace Core := pSpace
  exact countableSetsClosed_of_t1_pSpace

/-- The ccc enlargement of the Carvalho–Rodrigues space. -/
def Space := CccEnvelope.Space Core

instance : TopologicalSpace Space := inferInstanceAs (TopologicalSpace (CccEnvelope.Space Core))

instance : Nonempty Space := ⟨CccEnvelope.base (Classical.arbitrary Core)⟩

theorem ccc : ∀ S : Set (Set Space), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := CccEnvelope.ccc (Y := Core)

theorem ultranormal : UltranormalSpace Space := CccEnvelope.ultranormal (Y := Core)

theorem countable_closed : CountableSetsClosed Space := CccEnvelope.countable_closed (Y := Core)

theorem meagre : ¬ ¬ IsMeagre (univ : Set Space) :=
  not_not.mpr (CccEnvelope.meagre (Y := Core))

theorem closed_core : IsClosedEmbedding (CccEnvelope.base : Core → Space) :=
  CccEnvelope.closed_embedding

theorem not_countably_metacompact : ¬ CountablyMetacompactSpace Space := by
  intro h
  have : CountablyMetacompactSpace (CccEnvelope.Space Core) := h
  exact not_countablyMetacompactSpace closed_core.countablyMetacompactSpace

theorem not_subparacompact : ¬ SubparacompactSpace Space := by
  intro h
  have : SubmetacompactSpace Space := submeta_of_subpara
  exact not_countably_metacompact Refinements.countablyMetacompact_of_submeta

theorem not_meta_lindelof : ¬ MetaLindelofSpace Space := by
  intro h
  have := Subspaces.metaLindelof closed_core h
  have : LindelofSpace Core := HighLeverage.countableExtent_t1_metaLindelof_implies_lindelof
    DowkerAlephTwo.countableExtent_core
  have : NormalSpace Core := normalSpace
  have : ParacompactSpace Core := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact not_countablyMetacompactSpace inferInstance

theorem not_locally_lindelof : ¬ LocallyLindelofSpace Space :=
  CccEnvelope.not_locallyLindelof large

theorem cardinality : #Space = ℵ_ 2 :=
  (CccEnvelope.cardinality (Y := Core)).trans card_eq_aleph_two

theorem density : Cardinals.density Space = ℵ_ 2 :=
  (CccEnvelope.density (Y := Core)).trans card_eq_aleph_two

theorem at_most : #Space ≤ 2 ^ 𝔠 :=
  (CccEnvelope.cardinality (Y := Core)).le.trans card_le_two_pow_continuum

theorem discrete_set :
    ∃ D : Set Space, IsClosed D ∧ IsDiscrete D ∧ #D = ℵ₁ := by
  have : Nonempty (CccEnvelope.Space Core) := inferInstanceAs (Nonempty Space)
  obtain ⟨D, _, hd⟩ := CccEnvelope.local_extent isOpen_univ univ_nonempty large
  exact ⟨D, hd⟩

theorem not_countable_extent :
    ¬ ∀ s : Set Space, ¬s.Countable → ∃ x, AccPt x (𝓟 s) := by
  intro h
  obtain ⟨D, hc, hd, he⟩ := discrete_set
  exact aleph0_lt_aleph_one.not_ge
    (he.ge.trans (le_aleph0_iff_set_countable.mpr (countableExtent_iff.mp h D hc hd)))

end CccDowker

end TopologyByExample.Independence
