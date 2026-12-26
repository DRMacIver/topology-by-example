/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LadderCones.Coded
public import TopologyByExample.OpenProblems.Resolved.LadderCones.Scattered
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.ParacompactScattered
import TopologyByExample.Theorems.PointFiniteClopens

/-!
# Three small completely normal Eberlein compacta

The one-point compactification of the ladder space, constructed by Deklan
Webster in `LadderCones.Compact`, has a point-finite separating family of clopen
sets indexed by tips and by finite words of tips on individual levels. Each point
is determined by the finite set of members containing it. Hence the
compactification has at most continuum many points when the ladder indices have
distinct codes by subsets of ω. It is scattered and answers TBE-OP-5877.

A first-countable scattered compactum is countable and hence hereditarily
paracompact, so this space is not first countable. Adding the Cantor space
answers TBE-OP-5876, and adding the unit interval answers TBE-OP-5873.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.LadderCones

open Cardinal TopologicalSpace CompactHausdorff OpenProblems.CompactProfiles

private theorem compactification_size {A B : Type} (G : LSys A (B × ℕ))
    (ha : #A ≤ 𝔠) (hb : #B ≤ 𝔠) (hl : G.Label = List A)
    (hg : ∀ i x, {w | x ∈ (G.L i).cone w}.Finite) :
    #(OnePoint (Sp G)) ≤ 𝔠 := by
  classical
  have hi : #(Sp.Index G) ≤ 𝔠 := by
    simp only [Sp.Index, mk_sum, mk_prod, lift_id, mk_nat, hl]
    exact add_le_of_le aleph0_le_continuum ha (mul_le_of_le aleph0_le_continuum
      (mul_le_of_le aleph0_le_continuum hb aleph0_le_continuum)
      ((mk_list_le_max A).trans (max_le aleph0_le_continuum ha)))
  let f : OnePoint (Sp G) → Finset (Sp.Index G) :=
    fun x ↦ (clopens_finite hg x).toFinset
  have hf : Function.Injective f := by
    intro x y h
    apply clopens_separate
    intro i
    have he : i ∈ f x ↔ i ∈ f y := by rw [h]
    simpa only [f, Set.Finite.mem_toFinset, Set.mem_ofPred_eq] using he
  have ht : Function.Injective (Finset.toList (α := Sp.Index G)) := by
    intro s t he
    simpa using congrArg List.toFinset he
  exact (mk_le_of_injective (ht.comp hf)).trans
    ((mk_list_le_max _).trans (max_le aleph0_le_continuum hi))

/-- TBE-OP-5877. The compactification of the coded ladder space. -/
public theorem op5877_of_codedLadder (h : CodedLadderPrinciple) :
    CompactProfile0011000011111100010110000110 := by
  obtain ⟨w, -, rfl, O, -, Q, -, hQ, J, -, hc⟩ := h
  obtain ⟨A, R, ⟨e⟩, hR⟩ := exists_ladders_at hQ
  obtain ⟨G, hl, hg⟩ := hR.exists_system_with_labels
  exact ⟨OnePoint (Sp G), inferInstance, inferInstance, inferInstance,
    compactification_size G ((mk_le_of_injective e.injective).trans hc.card_le)
      hc.card_le hl hg,
    not_hereditarilyParacompact G, completelyNormal G,
    scatteredSpace_of_pointFinite_clopens (clopens G) clopens_isClopen
      (clopens_finite hg) clopens_separate, eberlein G hg⟩

private theorem not_firstCountable {X : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [ScatteredSpace X] (hn : ¬ HereditarilyParacompactSpace X) :
    ¬ FirstCountableTopology X := by
  intro h
  have : Countable X := compact_t2_scattered_firstCountable_countable
  exact hn hereditarilyLindelof_regular_hereditarilyParacompact

/-- TBE-OP-5876. Adding Cantor space destroys scatteredness. -/
public theorem op5876_of_codedLadder (h : CodedLadderPrinciple) :
    CompactProfile0011000011111100010010000110 := by
  obtain ⟨X, _, _, _, hx, hn, hcn, hs, he⟩ := op5877_of_codedLadder h
  have hz : ZeroDimensionalSpace X :=
    zeroDimensionalSpace_of_paracompactSpace_of_t2Space_of_scatteredSpace
  have hc : #(ℕ → Bool) ≤ 𝔠 := by
    rw [mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0]
  exact ⟨X ⊕ (ℕ → Bool), inferInstance, inferInstance, inferInstance,
    cardinalityAtMostContinuum_sum_iff.mpr ⟨hx, hc⟩,
    fun hfc ↦ not_firstCountable hn (firstCountableTopology_sum_iff.mp hfc).1,
    fun hp ↦ hn (hereditarilyParacompactSpace_sum_iff.mp hp).1,
    completelyNormalSpace_sum_iff.mpr ⟨hcn, inferInstance⟩,
    fun hsc ↦ countablePower_not_scattered (scatteredSpace_sum_iff.mp hsc).2,
    zeroDimensionalSpace_sum_iff.mpr ⟨hz, inferInstance⟩,
    eberleinCompactSpace_sum_iff.mpr ⟨he, compact_metrizable_eberleinCompact⟩⟩

/-- TBE-OP-5873. An interval summand prevents zero-dimensionality. -/
public theorem op5873_of_codedLadder (h : CodedLadderPrinciple) :
    CompactProfile0011000011111100010000000110 := by
  obtain ⟨X, _, _, _, hx, hn, hcn, hs, he⟩ := op5877_of_codedLadder h
  have : Nonempty X := by
    by_contra! hempty
    exact not_firstCountable hn inferInstance
  have hi : ¬ ZeroDimensionalSpace unitInterval := by
    intro _
    exact not_subsingleton unitInterval subsingleton_of_preconnected_totallyDisconnected
  exact ⟨X ⊕ unitInterval, inferInstance, inferInstance, inferInstance,
    cardinalityAtMostContinuum_sum_iff.mpr ⟨hx, mk_unitInterval.le⟩,
    fun hfc ↦ not_firstCountable hn (firstCountableTopology_sum_iff.mp hfc).1,
    fun hp ↦ hn (hereditarilyParacompactSpace_sum_iff.mp hp).1,
    completelyNormalSpace_sum_iff.mpr ⟨hcn, inferInstance⟩,
    fun hz ↦ hi (zeroDimensionalSpace_sum_iff.mp hz).2,
    eberleinCompactSpace_sum_iff.mpr ⟨he, compact_metrizable_eberleinCompact⟩,
    not_preconnectedSpace_sum⟩

end TopologyByExample.LadderCones
