/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer036
public import TopologyByExample.Theorems.FirstCountableNormalCwhSingular
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer037
import all TopologyByExample.OpenProblems.Resolved.MoorePlaneAtAlephTwo

/-!
# Small normal Moore spaces and separation of discrete families

In Model 7a the Niemytzki plane over a Q-set has size at most the continuum.
Its boundary gives a discrete family of metrizable closed sets that cannot be
separated by disjoint open sets. Under diamond for stationary systems and GCH,
the first-countable collectionwise Hausdorff theorem applies to normal manifolds.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.NormalMooreConsequences

open SuslinLine SetTheory Solutions.NiemytzkiQSet

/-- The joint hypotheses of Model 7a. -/
public abbrev Hypothesis :=
  ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (continuum.{0} = ℵ₁) ∧ continuum.{0} = aleph 2

/-- A normal Moore counterexample of size at most the continuum for TBE-OP-0953. -/
public theorem not_op0953 (h : Hypothesis) :
    ¬ EncyclopediaAndHandbook.NormalMooreSizeCMetrizable := by
  obtain ⟨A, hQ, ha⟩ := exists_qSet h
  intro hp
  apply MoorePlaneAtAlephTwo.nonmetrizable ha
  apply hp _ (NiemytzkiOver.normalSpace hQ) (MoorePlaneAtAlephTwo.moore A)
  have hn : #Niemytzki ≤ #(ℝ × ℝ) := mk_set_le {p : ℝ × ℝ | 0 ≤ p.2}
  refine (mk_set_le (Niemytzki.overSet A)).trans (hn.trans ?_)
  simp [mk_prod, mk_real, continuum_mul_self]

/-- Model 7a refutes the antecedent of TBE-OP-0952. -/
public theorem op0952 (h : Hypothesis) :
    EncyclopediaAndHandbook.NmscImpliesNormalFirstCountableCwn :=
  fun hp ↦ (not_op0953 h fun X _ hn hm _ ↦ hp X hn hm).elim

/-- A witness for the conclusion of TBE-OP-2123 independent of its premise. -/
public theorem op2123 (h : Hypothesis) :
    Opit1SetTheoretic.WatsonCountablyParacompactNonNormalMooreImpliesNormalNonMetrizable := by
  obtain ⟨-, X, t, -, hm, hn, he⟩ := MoorePlaneAtAlephTwo.counterexample h
  exact fun _ ↦ ⟨X, t, hm, hn, he⟩

/-- The boundary of the restricted plane gives the family in TBE-OP-3409. -/
public theorem op3409 (h : Hypothesis) :
    Opit1SetTheoretic.WatsonNormalMooreImpliesNotCwnMetrizable := by
  obtain ⟨A, hQ, ha⟩ := exists_qSet h
  intro _
  refine ⟨NiemytzkiOver A, inferInstance, MoorePlaneAtAlephTwo.moore A,
    NiemytzkiOver.normalSpace hQ, NiemytzkiOver.axisOver A, fun d ↦ {d.val},
    fun _ ↦ ⟨isClosed_singleton, inferInstance⟩,
    Solutions.TypeBEasyHalves.isDiscreteFamily_singleton NiemytzkiOver.isClosed_axisOver
      NiemytzkiOver.isDiscrete_axisOver, ?_⟩
  rintro ⟨U, hu, hd⟩
  exact not_separated_axisOver ha ⟨U, fun d ↦ ⟨(hu d).1, (hu d).2 (mem_singleton _)⟩, hd⟩

/-- A first-countable normal space failing collectionwise Hausdorffness for TBE-OP-3690. -/
public theorem op3690 (h : Hypothesis) :
    Opit1SetTheoretic.WatsonLcNormalNonCwhImpliesFcNormalNonCwh := by
  obtain ⟨A, hQ, ha⟩ := exists_qSet h
  refine fun _ ↦ ⟨NiemytzkiOver A, inferInstance, NiemytzkiOver.normalSpace hQ,
    inferInstance, inferInstance, fun hc ↦ ?_⟩
  exact not_separated_axisOver ha (hc _ NiemytzkiOver.isClosed_axisOver
    NiemytzkiOver.isDiscrete_axisOver)

/-- Tall's first-countable theorem gives the manifold conclusion in TBE-OP-0127. -/
public theorem op0127 (h : OrdinalCombinatorics.DiamondForStationarySystems ∧ Cardinals.GCH.{0}) :
    Opit1SetTheoretic.WatsonRudinNormalManifoldCwh := by
  intro n X t ht _ hn hloc D hc hd
  have : FirstCountableTopology X := by
    constructor
    intro x
    obtain ⟨U, ho, hx, ⟨e⟩⟩ := hloc x
    have : FirstCountableTopology U := e.isEmbedding.firstCountableTopology
    rw [← map_nhds_subtypeVal_eq_nhds hx (ho.mem_nhds hx)]
    infer_instance
  obtain ⟨U, hu, hsep⟩ :=
    FirstCountableCwh.isPointSeparated_of_diamondStat_of_gch h.1 h.2 hc hd
  exact ⟨fun d ↦ U d, fun d ↦ hu d d.property,
    fun d e hne ↦ hsep d.property e.property (Subtype.val_injective.ne hne)⟩

end TopologyByExample.OpenProblems.Resolved.NormalMooreConsequences
