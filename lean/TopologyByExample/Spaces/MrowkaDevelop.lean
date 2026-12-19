/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch8QSetCompacta
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.LeafBundle013
import TopologyByExample.Theorems.LeafBundle026

/-!
# The Cantor-tree Mrówka space on a Q-set

The branch tails give a development, and the second Cantor–Bendixson
derivative is empty. Under Martin's axiom for σ-centred partial orders
and the failure of CH the normality of this space then gives countable
paracompactness, although it fails paracompactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MrowkaDevelop

open MrowkaQSetConstruction MrowkaQSet

variable {Q : Set (ℕ → Bool)}

instance : Nontrivial (MrowkaQSet Q) := ⟨node [], node [true], by simp⟩

private def cell (n : ℕ) : MrowkaQSet Q → Set (MrowkaQSet Q)
  | node s => {node s}
  | tip q => basicNbhd q n

/-- All the tails starting at a common height, together with the isolated nodes,
give a development. -/
theorem developable : Develop.Developable (MrowkaQSet Q) := by
  refine ⟨cell, ?_, ?_⟩
  · rintro n (s | q)
    · exact ⟨isOpen_singleton_node s, rfl⟩
    · exact ⟨isOpen_basicNbhd q n, self_mem_basicNbhd q n⟩
  rintro (s | q) U hu
  · refine ⟨s.length + 1, ?_⟩
    rintro (t | r) ht
    · exact singleton_subset_iff.mpr ((show node s = node t from ht) ▸ mem_of_mem_nhds hu)
    obtain ⟨n, hn, he⟩ := (mem_basicNbhd_node_iff _ _ _).mp ht
    have hl : s.length = n := (congrArg List.length he).trans (branchPrefix_length _ _)
    exact ((Nat.lt_irrefl n) (hl ▸ hn : n < n)).elim
  obtain ⟨W, hWU, hw, hq⟩ := mem_nhds_iff.mp hu
  obtain ⟨n, hn⟩ := isOpen_iff_forall_tip.mp hw q hq
  refine ⟨n, ?_⟩
  rintro (t | r) h
  · cases h
  obtain rfl := (mem_basicNbhd_tip_iff _ _ _).mp h
  exact hn.trans hWU

/-- The first derivative is contained in the discrete subspace of tips. -/
theorem finite_rank : FiniteCantorBendixsonRankSpace (MrowkaQSet Q) := by
  have hnode (s) : (node s : MrowkaQSet Q) ∉ cbDerivedSet univ := by
    intro h
    obtain ⟨x, hx, he⟩ := mem_closure_iff.mp h.2 {node s} (isOpen_singleton_node _) rfl
    exact he.2 hx
  refine ⟨2, eq_empty_iff_forall_notMem.mpr ?_⟩
  rintro (s | q) h
  · exact hnode _ h.1
  obtain ⟨x, hx, h'⟩ := mem_closure_iff.mp h.2 _ (isOpen_basicNbhd q 0) (self_mem_basicNbhd q 0)
  cases x with
  | node s => exact hnode s h'.1
  | tip r => exact h'.2 (congrArg tip ((mem_basicNbhd_tip_iff _ _ _).mp hx))

/-- The fixed family of ℵ₁ branches, a Q-set under the indicated assumptions. -/
abbrev Space (_ma : SetTheory.MartinsAxiomSigmaCentredFull)
    (_nch : Cardinal.continuum.{0} ≠ Cardinal.aleph 1) := MrowkaQSet cantorQ

variable (ma : SetTheory.MartinsAxiomSigmaCentredFull)
    (nch : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)

/-- The Q-set separation argument gives complete normality. -/
theorem completely_normal : CompletelyNormalSpace (Space ma nch) :=
  MrowkaQSet.completelyNormalSpace ma nch cantorQ_card.le

/-- Countable paracompactness follows from normality and finite rank. -/
theorem countably_paracompact : CountablyParacompactSpace (Space ma nch) := by
  have := completely_normal ma nch
  have : FiniteCantorBendixsonRankSpace (Space ma nch) := finite_rank
  exact countablyParacompact_of_normal_finiteRank

/-- The development gives a sequence of refinements of finite order at each point. -/
theorem submetacompact : SubmetacompactSpace (Space ma nch) := by
  have : Develop.Developable (Space ma nch) := developable
  have : SubparacompactSpace (Space ma nch) := Develop.subparacompact
  exact submeta_of_subpara

/-- The uncountable closed discrete set of tips precludes paracompactness. -/
theorem not_paracompact : ¬ParacompactSpace (Space ma nch) :=
  MrowkaQSet.not_paracompactSpace cantorQ_uncountable

end TopologyByExample.MrowkaDevelop
