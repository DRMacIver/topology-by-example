/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.Correspondence
public import TopologyByExample.Forcing.Internal.Reals.PreserveSubsets
import TopologyByExample.Forcing.Cardinals.RealPairs

/-!
# Keeping automorphisms in extensions

In a model extension with no new reals the same relation still represents a
nontrivial automorphism. If an automorphism appears in such an extension of a
model of triviality, its graph on representatives must therefore be new. If there are no new sets of
reals either, the full statement is absolute.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Tr

open TransitiveModel

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N] {F : ZFSet.{u}}

/-- A particular graph witnessing nontriviality inside the model. -/
structure Counterexample (M : Set ZFSet.{u}) [TransitiveZF M] (F : ZFSet.{u}) : Prop where
  /-- The graph belongs to the model. -/
  mem : F ∈ M
  /-- Each input has some representative of its output class. -/
  total : ModFinite.Total (powersetIn M ZFSet.omega) F
  /-- The relation induces an order automorphism modulo finite sets. -/
  lifts : LiftsOrderAut ZFSet.omega (powersetIn M ZFSet.omega) F
  /-- No real of the model induces the automorphism by taking preimages. -/
  nontrivial : ∀ g ∈ omegaFunsIn M, ¬ GivenByMap ZFSet.omega (powersetIn M ZFSet.omega) F g

/-- Failure of triviality is witnessed by a graph on sets of integers. -/
theorem not_iff_exists : ¬ Tr M ↔ ∃ F, Counterexample M F := by
  unfold Tr
  push Not
  constructor
  · rintro ⟨F, hF, hf, hl, hn⟩
    exact ⟨F, hF, hf, hl, fun g hg ↦ hn g (mem_omegaFunsIn.mp hg).1 (mem_omegaFunsIn.mp hg).2⟩
  · rintro ⟨F, h⟩
    exact ⟨F, h.mem, h.total, h.lifts, fun g hg hf ↦ h.nontrivial g (mem_omegaFunsIn.mpr ⟨hg, hf⟩)⟩

/-- The very same relation remains a counterexample. -/
theorem Counterexample.sameReals (c : Counterexample M F) (h : SameReals M N) :
    Counterexample N F := by
  refine ⟨h.subset c.mem, ?_, ?_, ?_⟩
  · rw [subsets_omega_eq h]
    exact c.total
  · rw [subsets_omega_eq h]
    exact c.lifts
  · rw [subsets_omega_eq h, h.funs]
    exact c.nontrivial

/-- An old relation witnessing nontriviality in the extension already did so
in the ground. -/
theorem Counterexample.of_sameReals (c : Counterexample N F) (h : SameReals M N) (hF : F ∈ M) :
    Counterexample M F := by
  refine ⟨hF, ?_, ?_, ?_⟩
  · rw [← subsets_omega_eq h]
    exact c.total
  · rw [← subsets_omega_eq h]
    exact c.lifts
  · rw [← subsets_omega_eq h, ← h.funs]
    exact c.nontrivial

/-- A relation refuting a previously true instance of triviality must be new. -/
theorem Counterexample.new_graph (c : Counterexample N F) (h : SameReals M N) (ht : Tr M) :
    F ∉ M :=
  fun hF ↦ not_iff_exists.mpr ⟨F, c.of_sameReals h hF⟩ ht

/-- A nontrivial automorphism remains nontrivial when there are no new reals. -/
theorem not_of_sameReals (h : SameReals M N) (hn : ¬ Tr M) : ¬ Tr N :=
  let ⟨F, c⟩ := not_iff_exists.mp hn
  not_iff_exists.mpr ⟨F, c.sameReals h⟩

/-- Triviality descends to any ground with the same reals. -/
theorem of_sameReals (h : SameReals M N) (ht : Tr N) : Tr M :=
  by_contra fun hn ↦ not_of_sameReals h hn ht

/-- If the models agree on all sets of reals, they also agree on triviality. -/
theorem sameRealSets_iff (h : SameRealSets M N) : Tr N ↔ Tr M := by
  refine ⟨of_sameReals h.toSameReals, fun ht ↦ ?_⟩
  by_contra hn
  obtain ⟨F, c⟩ := not_iff_exists.mp hn
  apply c.new_graph h.toSameReals ht
  have hp := powersetIn_mem (omega_mem (M := M))
  have hprod := prod_mem hp hp
  have he := h.powerset_eq hprod hasInjectionIn_real_square
  have hs := c.total.1
  rw [subsets_omega_eq h.toSameReals] at hs
  exact ((mem_powersetIn hprod).mp (he ▸ (mem_powersetIn (h.subset hprod)).mpr ⟨c.mem, hs⟩)).1

end TopologyByExample.Forcing.Internal.Tr
