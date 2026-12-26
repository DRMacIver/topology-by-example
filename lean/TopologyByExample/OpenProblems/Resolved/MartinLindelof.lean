/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
import TopologyByExample.Theorems.SzentmiklossyFirstCountableLSpace

/-!
# First countable perfectly normal Lindelöf spaces under Martin's axiom

A perfectly normal Lindelöf space is regular and hereditarily Lindelöf. By a theorem of
Szentmiklóssy, which is in the library, a regular first countable hereditarily Lindelöf space is
separable under Martin's axiom for `ℵ₁`. So in a model of this axiom every first countable
perfectly normal Lindelöf space is separable. No separation axiom for points is assumed.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.MartinLindelof

variable {X : Type} [TopologicalSpace X]

private theorem regularSpace [PerfectlyNormalSpace X] : RegularSpace X := by
  refine ⟨fun {s a} hs ha ↦ ?_⟩
  have hd : Disjoint s (closure {a}) := by
    rw [disjoint_left]
    intro y hy hya
    obtain ⟨T, hTo, -, rfl⟩ := PerfectlyNormalSpace.closed_gdelta hs
    refine ha fun t ht ↦ ?_
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.1 hya t (hTo t ht) (hy t ht)
    exact hz' ▸ hz
  refine (separatedNhds_iff_disjoint.1
    (NormalSpace.normal s (closure {a}) hs isClosed_closure hd)).mono_right ?_
  rw [← nhdsSet_singleton]
  exact nhdsSet_mono subset_closure

private theorem hereditarilyLindelof [PerfectlyNormalSpace X] [LindelofSpace X] :
    HereditarilyLindelofSpace X := by
  have hopen (U : Set X) (hU : IsOpen U) : IsLindelof U := by
    obtain ⟨T, hTo, hTc, hT⟩ := PerfectlyNormalSpace.closed_gdelta hU.isClosed_compl
    have : U = ⋃ t ∈ T, tᶜ := by
      rw [← compl_compl U, hT, sInter_eq_biInter, compl_iInter₂]
    rw [this]
    exact hTc.isLindelof_biUnion fun t ht ↦ (hTo t ht).isClosed_compl.isLindelof
  refine ⟨fun s _ ↦ isLindelof_of_countable_subcover fun U hUo hsU ↦ ?_⟩
  obtain ⟨t, ht, hcov⟩ := (hopen _ (isOpen_iUnion hUo)).elim_countable_subcover U hUo Subset.rfl
  exact ⟨t, ht, hsU.trans hcov⟩

/-- **TBE-OP-11672**: under Martin's axiom for `ℵ₁` every first countable perfectly normal
Lindelöf space is separable. -/
theorem not_op11672 (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬FrontierMined.GeneralObstructionRowMUA11672 := by
  rintro ⟨X, _, _, _, hs, _⟩
  have := regularSpace (X := X)
  have := hereditarilyLindelof (X := X)
  exact hs (Szentmiklossy.separableSpace_of_martinsAxiom h)

/-- Martin's axiom for `ℵ₁` holds in a countable transitive model of ZFC. -/
@[expose] noncomputable def hypothesisConsistent :
    Forcing.ConsistentWithZFC (SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :=
  Forcing.martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC

end TopologyByExample.OpenProblems.Resolved.MartinLindelof
