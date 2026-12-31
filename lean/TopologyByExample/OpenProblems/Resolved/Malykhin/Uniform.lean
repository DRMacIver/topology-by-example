/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Gaps

/-!
# Bounding the exceptional rows

Every relevant stem belongs to a single countable set in the ground
model. The bound for the rows used to split a diagonal or to cover
a relation may therefore be taken independent of the stem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Avoid

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I O R e H D C f X Y Z s t p q r a b z u v k i j m φ ψ : ZFSet.{u}}

variable {L W : ZFSet.{u}}

theorem Splitting.diagonals (h : Splitting V I (aleph1In V) L)
    (hi : I ∈ V) (hl : L ∈ V) (hw : W ∈ V) :
    ∃ ξ ∈ aleph1In V, ∀ η ∈ aleph1In V, ξ ∈ η → ∀ s ∈ natSeqs, Positive I (Diag W s) →
      Positive I fun k ↦ Diag W s k ∧ ZFSet.pair η k ∈ L := by
  refine uniform_stems (by unfold Positive Diag snoc; zfdef) fun s hs ↦ ?_
  by_cases hp : Positive I (Diag W s)
  · have hsV := trans (natSeqs_mem (V := V)) hs
    have hm : ZFSet.sep (Diag W s) ZFSet.omega ∈ V :=
      sep_mem_of_definable (by unfold Diag snoc; zfdef) omega_mem
    obtain ⟨ξ, hξ, hh⟩ := h _ hm
      (positive_mono hp fun _ hk hd ↦ ZFSet.mem_sep.mpr ⟨hk, hd⟩)
    exact ⟨ξ, hξ, fun η hη hlt _ ↦ positive_mono (hh η hη hlt)
      fun _ _ he ↦ ⟨(ZFSet.mem_sep.mp he.1).2, he.2⟩⟩
  exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun _ _ _ hh ↦ (hp hh).elim⟩

/-- The relation read at the immediate successors of a stem. -/
def Sprout (W s a b : ZFSet.{u}) : Prop := ZFSet.pair (snoc s a) b ∈ W

theorem Covering.sprouts (h : Covering V I (aleph1In V) L f)
    (hi : I ∈ V) (hl : L ∈ V) (hw : W ∈ V) (hW : ∀ s ∈ natSeqs, Large f (Sprout W s)) :
    ∃ ξ ∈ aleph1In V, ∀ η ∈ aleph1In V, ξ ∈ η → ∀ s ∈ natSeqs, ∀ m ∈ ZFSet.omega,
      Positive I fun a ↦ ∃ b ∈ ZFSet.omega, m ∈ b ∧ ZFSet.pair η b ∈ L ∧
        Sprout W s a b := by
  refine uniform_stems (by unfold Positive Sprout snoc; zfdef) fun s hs ↦ ?_
  have hsV := trans (natSeqs_mem (V := V)) hs
  have hm : ZFSet.pairSep (Sprout W s) ZFSet.omega ZFSet.omega ∈ V :=
    pairSep_mem (by unfold Sprout snoc; zfdef) omega_mem omega_mem
  obtain ⟨ξ, hξ, hh⟩ := h _ hm fun a ha b hb z hz he ↦ (hW s hs a ha b hb z hz he).imp
    (fun h ↦ pair_mem_pairSep.mpr ⟨ha, hb, h⟩) (fun h ↦ pair_mem_pairSep.mpr ⟨ha, hz, h⟩)
  refine ⟨ξ, hξ, fun η hη hlt m hmw ↦ positive_mono (hh η hη hlt m hmw) ?_⟩
  rintro a _ ⟨b, hb, hmb, hηb, hp⟩
  exact ⟨b, hb, hmb, hηb, (pair_mem_pairSep.mp hp).2.2⟩

end TopologyByExample.Forcing.Malykhin
