/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Model.FixedPoint
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Multiple choice inside a model

A multiple choice function assigns each member of a family a nonempty
finite subset. The induction that reduces multiple choice to ordinary
choice uses Foundation. We separate the construction of the relation
from the proof that it selects a unique point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- Multiple choice for one family of nonempty sets. -/
def MultipleChoiceOn (M : Set ZFSet.{u}) [TransitiveZF M] (A : ZFSet.{u}) : Prop :=
  ∃ f ∈ funsIn M A (finSubsetsIn M (ZFSet.sUnion A)),
    ∀ E ∈ A, apply f E ⊆ E ∧ apply f E ≠ ∅

/-- The axiom of multiple choice. -/
def MultipleChoiceIn (M : Set ZFSet.{u}) [TransitiveZF M] : Prop :=
  ∀ A ∈ M, (∀ E ∈ A, E ≠ ∅) → MultipleChoiceOn M A

namespace MultipleChoice

variable {T f R E x z : ZFSet.{u}}

/-- Elements distinguishing two members of the family. -/
def cuts (E : ZFSet.{u}) := ZFSet.sep (fun z ↦ ∃ y ∈ E, z ∉ y) (ZFSet.sUnion E)

/-- The side of a cut consisting of sets which contain the distinguishing element. -/
def side (E z : ZFSet.{u}) := ZFSet.sep (fun x ↦ z ∈ x) E

theorem cuts_mem (he : E ∈ M) : cuts E ∈ M :=
  sep_mem_of_definable (by zfdef) (sUnion_mem he)

theorem mem_cuts : z ∈ cuts E ↔ (∃ x ∈ E, z ∈ x) ∧ ∃ y ∈ E, z ∉ y :=
  ZFSet.mem_sep.trans (and_congr_left' ZFSet.mem_sUnion)

theorem mem_side : x ∈ side E z ↔ x ∈ E ∧ z ∈ x := ZFSet.mem_sep

theorem eq_of_no_cuts {y : ZFSet.{u}} (h : cuts E = ∅) (hx : x ∈ E) (hy : y ∈ E) : x = y := by
  have hn : ∀ z, z ∉ cuts E := h ▸ ZFSet.notMem_empty
  ext z
  exact ⟨fun hz ↦ Classical.byContradiction fun hh ↦ hn z (mem_cuts.mpr ⟨⟨x, hx, hz⟩, y, hy, hh⟩),
    fun hz ↦ Classical.byContradiction fun hh ↦ hn z (mem_cuts.mpr ⟨⟨y, hy, hz⟩, x, hx, hh⟩)⟩

/-- On a singleton return its member. Otherwise choose a distinguishing
element recursively from the finite candidates, then recurse on one side. -/
def rule (f E x R : ZFSet.{u}) : Prop :=
  (∀ y ∈ E, y = x) ∨ ∃ z ∈ apply f (cuts E), ZFSet.pair (apply f (cuts E)) z ∈ R ∧
    z ∈ x ∧ ZFSet.pair (side E z) x ∈ R

theorem exists_relation (ht : T ∈ M) (hf : f ∈ M) :
    ∃ R ∈ M, ∀ E ∈ powersetIn M T, ∀ x ∈ E, ZFSet.pair E x ∈ R ↔ rule f E x R := by
  obtain ⟨R, hr, he⟩ := fixed_relation (powersetIn_mem ht) ht
    (P := rule f) (by unfold rule cuts side; zfdef) (by
      rintro _ _ _ _ (h | ⟨z, hz, hp, hzx, hr⟩) hs
      · exact .inl h
      · exact .inr ⟨z, hz, hs hp, hzx, hs hr⟩)
  exact ⟨R, hr, fun E h x hx ↦ he E h x (((mem_powersetIn ht).mp h).2 hx)⟩

end MultipleChoice

end TopologyByExample.Forcing
