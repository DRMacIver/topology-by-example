/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.Spaces.ColumnSequenceNormalMoore
public import TopologyByExample.Spaces.ColumnSequenceDominating
public import TopologyByExample.Spaces.ColumnSequencePropertyD
public import TopologyByExample.Spaces.ColumnSequenceCompactFamily
public import TopologyByExample.Spaces.ColumnSequenceObstructions
public import TopologyByExample.Spaces.ColumnSequenceSigma
public import TopologyByExample.Spaces.ColumnSequenceDevelopment

/-!
# A column sequence example for four separation questions

When 𝔡 is ℵ₁, recording the heights of earlier sequences gives finite
separation tests without a common bound on the heights. The same space
therefore gives all four witnesses.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.ColumnSequenceSolution

open Set Topology TopologicalSpace Cardinal
open Opit1SetTheoretic EncyclopediaAndHandbook PearlTopologyProceedings2 ColumnSequences

variable {I : Type} (A : Data I)

private theorem moore : IsMooreSpace A.Space := by
  obtain ⟨V, hv, hs⟩ := A.developable.out
  refine ⟨inferInstance, inferInstance, fun n ↦ range (V n), fun n ↦ ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact (hv n p).1
  · exact eq_univ_of_forall fun p ↦ mem_sUnion.mpr ⟨_, mem_range_self p, (hv n p).2⟩
  intro p U hu hp
  obtain ⟨n, hn⟩ := hs p U (hu.mem_nhds hp)
  refine ⟨n, ?_⟩
  rintro q ⟨W, ⟨⟨x, rfl⟩, hx⟩, hq⟩
  exact hn x hx hq

private theorem cwh (h : A.FiniteTest) : IsCollectionwiseHausdorff A.Space := by
  intro D hc hd
  obtain ⟨U, hu, hp, hU⟩ := h.collectionwiseHausdorff.expand D hc hd
  exact ⟨U, fun p ↦ ⟨hu p, hp p⟩, hU⟩

/-- A consistent positive answer to TBE-OP-3672 at the first uncountable
dominating number. -/
theorem op3672 (h : CardinalCharacteristics.dominatingNumber = ℵ₁) :
    ZfcFirstCountablePropertyDNonPseudonormal := by
  obtain ⟨A, hf, hu⟩ := exists_matrix h
  refine ⟨A.Space, inferInstance, inferInstance, inferInstance, A.firstCountable, ?_, ?_⟩
  · intro E hc hd he F hF hs
    obtain ⟨U, V, ho, hv, hp, ht, hU⟩ := A.propertyD_iff.mpr hf E hc hd he F hF hs
    exact ⟨U, V, ho, hv, hp, ht, hU⟩
  intro hp
  apply Data.not_pseudonormal hu
  refine ⟨?_⟩
  intro E F he hc hF hd
  obtain ⟨U, V, ho, hv, hp, ht, hU⟩ := hp E F hc hF hd he
  exact ⟨U, V, ho, hv, hp, ht, hU⟩

/-- A σ-discrete collectionwise Hausdorff Moore space need not be normal
when the dominating number is ℵ₁, giving one side of TBE-OP-2563. -/
theorem op2563 (h : CardinalCharacteristics.dominatingNumber = ℵ₁) :
    ReedZfcSigmaDiscreteCwhNonNormalMoore := by
  obtain ⟨A, hf, hu⟩ := exists_matrix h
  exact ⟨A.Space, inferInstance, moore A, cwh A hf, Data.not_normal hu, A.sigma_discrete⟩

/-- The compact columns and singletons of tips cannot be separated.
This gives one side of TBE-OP-2575. -/
theorem op2575 (h : CardinalCharacteristics.dominatingNumber = ℵ₁) :
    WatsonReedCwhMooreNotCwnCompact := by
  obtain ⟨A, hf, hu⟩ := exists_matrix h
  exact ⟨A.Space, inferInstance, moore A, cwh A hf, _, A.family, A.compact_family,
    A.discrete_family, mt A.expandsFamily_iff.mp hu⟩

/-- With the same hypothesis the metrizability statement in TBE-OP-3413
fails. This leaves consistency of the positive side open. -/
theorem op3413 (h : CardinalCharacteristics.dominatingNumber = ℵ₁) :
    ¬RudinE1SigmaDiscreteCwhMooreMetrizable := by
  obtain ⟨A, hf, hu⟩ := exists_matrix h
  exact fun he ↦ Data.not_metrizable hu (he _ (moore A) A.sigma_discrete (cwh A hf))

private theorem toMoore {X : Type} [TopologicalSpace X] (h : IsMooreSpace X) :
    Develop.Moore X := by
  obtain ⟨hr, ht, G, hg, hb⟩ := h
  have hc (n : ℕ) (x : X) : ∃ U ∈ G n, x ∈ U :=
    mem_sUnion.mp ((hg n).2.symm ▸ mem_univ x)
  choose U hu hx using hc
  refine ⟨⟨hr, inferInstance⟩, ⟨U, fun n x ↦ ⟨(hg n).1 _ (hu n x), hx n x⟩, ?_⟩⟩
  intro x V hv
  obtain ⟨W, hW, ho, hw⟩ := mem_nhds_iff.mp hv
  obtain ⟨n, hn⟩ := hb x W ho hw
  exact ⟨n, fun y hy _ h ↦ hW (hn (mem_sUnion.mpr ⟨_, ⟨hu n y, hy⟩, h⟩))⟩

/-- The two formulations are complementary. Normality implies metrizability
for this class of Moore spaces, without any cardinal hypothesis. -/
theorem op3413_iff_not_op2563 :
    RudinE1SigmaDiscreteCwhMooreMetrizable ↔ ¬ReedZfcSigmaDiscreteCwhNonNormalMoore := by
  constructor
  · rintro h ⟨X, t, hm, hc, hn, hs⟩
    have := h X hm hs hc
    exact hn inferInstance
  intro h X t hm hs hc
  have : NormalSpace X := by
    by_contra hn
    exact h ⟨X, t, hm, hc, hn, hs⟩
  have := toMoore hm
  have : CollectionwiseHausdorffSpace X := by
    refine ⟨fun D hD hd ↦ ?_⟩
    obtain ⟨U, ho, hp⟩ := hc D hD hd
    exact ⟨U, fun p ↦ (ho p).1, fun p ↦ (ho p).2, hp⟩
  exact metrizable_of_normal_sigma_discrete hs

end TopologyByExample.OpenProblems.Resolved.ColumnSequenceSolution
