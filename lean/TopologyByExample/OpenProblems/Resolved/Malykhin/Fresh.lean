/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.GapRows
import TopologyByExample.Forcing.HechlerIteration.Reals

/-!
# A small assignment for changes of availability

A stem with few successors making new numbers available can rule out
all those successors. If some number becomes newly available along a
path avoiding this assignment, the path must include a stem with a
positive set of such successors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Avoid

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I O R e H D C f X Y Z s t p q r a b z u v k i j m φ ψ : ZFSet.{u}}

/-- Block the fresh successors at every stem where their set is small. -/
def hold (I Y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun t k ↦ ¬ Positive I (Fresh Y t) ∧ Fresh Y t k) natSeqs ZFSet.omega

theorem hold_mem (hid : IdealIn V I) (hi : I ∈ V) (hy : Y ∈ V) : hold I Y ∈ assignments V I := by
  refine mem_assignments.mpr ⟨?_, Filling.pairSep_subset, fun t ht hp ↦ ?_⟩
  · refine pairSep_mem ?_ natSeqs_mem omega_mem
    unfold Positive Fresh Avoid.Gap snoc
    zfdef
  · by_cases h : Positive I (Fresh Y t)
    · exact hp ⟨∅, hid.2.2.1 _ ZFSet.omega_zero, fun _ _ hk ↦
        ((pair_mem_pairSep.mp hk).2.2.1 h).elim⟩
    exact h (positive_mono hp fun _ _ hk ↦ (pair_mem_pairSep.mp hk).2.2.2)

theorem first_change {χ : ZFSet.{u}} (hs : s ∈ natSeqs) (ht : t ∈ natSeqs)
    (hl : ALe t χ s (φ ∪ hold I Y))
    (hj : j ∈ ZFSet.omega) (hn : ZFSet.pair s j ∉ Y) (h : ZFSet.pair t j ∈ Y) :
    ∃ u ∈ natSeqs, ALe u φ s φ ∧ Positive I (Fresh Y u) := by
  induction ht using finSeqs_induction with
  | h0 =>
    have e : s = ∅ := ZFSet.ext fun _ ↦ ⟨fun h ↦ hl.1 h, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
    exact (hn (e.symm ▸ h)).elim
  | hs t ht k hk ih =>
    rcases (subset_snoc_iff hs ht hk).mp hl.1 with rfl | hst
    · exact (hn h).elim
    have hl' : ALe t χ s (φ ∪ hold I Y) :=
      ⟨hst, hl.2.1, fun u hu l hlw hs hsub ↦ hl.2.2 _ hu _ hlw hs
        (hsub.trans (subset_snoc _ _))⟩
    by_cases he : ZFSet.pair t j ∈ Y
    · exact ih hl' he
    refine ⟨t, ht, ⟨hst, subset_rfl, fun u hu l hlw hs hsub hv ↦
      hl'.2.2 _ hu _ hlw hs hsub (ZFSet.mem_union.mpr (.inl hv))⟩, ?_⟩
    by_contra hp
    exact hl.2.2 t ht k hk hst subset_rfl (ZFSet.mem_union.mpr
      (.inr (pair_mem_pairSep.mpr ⟨ht, hk, hp, j, hj, h, he⟩)))

end TopologyByExample.Forcing.Malykhin
