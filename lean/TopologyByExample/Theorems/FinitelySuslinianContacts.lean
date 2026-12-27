/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FinitelySuslinianFamilies
import TopologyByExample.Theorems.ContinuumRadius
import TopologyByExample.Theorems.InfinitePairs
import Mathlib.Tactic.Linarith

/-!
# Subcontinua meeting in at most one point

In the finiteness test for a finitely Suslinian set one may allow
single-point contacts. Separate two large pieces inside each member
of the family. After thinning the indices by Ramsey's theorem,
one of the two families of pieces is pairwise disjoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric

namespace TopologyByExample

variable {X ι : Type*} [MetricSpace X] {S : Set X} {s : Set ι} {A : ι → Set X} {r : ℝ}

/-- A family of large subcontinua of a finitely Suslinian set is finite
if any two different members meet in at most one point. -/
theorem IsFinitelySuslinian.finite_of_pairwise_subsingleton_inter
    (h : IsFinitelySuslinian S) (hr : 0 < r)
    (hd : s.Pairwise fun i j ↦ (A i ∩ A j).Subsingleton)
    (ha : ∀ i ∈ s, A i ⊆ S ∧ IsCompact (A i) ∧ IsPreconnected (A i) ∧ r ≤ diam (A i)) :
    s.Finite := by
  classical
  have hp : 0 < r / 3 := by linarith
  choose! B hb C hc hh hb₁ hb₂ hb₃ hc₁ hc₂ hc₃ using fun i (hi : i ∈ s) ↦
    exists_disjoint_subcontinua_of_lt_diam (ha i hi).2.1 (ha i hi).2.2.1 hp
      (by linarith [(ha i hi).2.2.2])
  by_contra hinf
  obtain ⟨T, ht, hi, he | he⟩ :=
    infinite_pairwise_or_pairwise_not (R := fun i j ↦ Disjoint (B i) (B j)) hinf
      (fun _ _ h ↦ h.symm)
  · exact hi (h.finite_of_pairwiseDisjoint hp he fun i h' ↦
      ⟨(hb i (ht h')).trans (ha i (ht h')).1, hb₁ i (ht h'), hb₂ i (ht h'), hb₃ i (ht h')⟩)
  have hC : T.PairwiseDisjoint C := by
    intro i h₁ j h₂ hne
    obtain ⟨x, hx, hx'⟩ := not_disjoint_iff.mp (he h₁ h₂ hne)
    refine disjoint_left.mpr fun y hy hy' ↦ ?_
    have hxy : x = y := hd (ht h₁) (ht h₂) hne
      ⟨hb i (ht h₁) hx, hb j (ht h₂) hx'⟩ ⟨hc i (ht h₁) hy, hc j (ht h₂) hy'⟩
    exact disjoint_left.mp (hh i (ht h₁)) hx (hxy.symm ▸ hy)
  exact hi (h.finite_of_pairwiseDisjoint hp hC fun i h' ↦
    ⟨(hc i (ht h')).trans (ha i (ht h')).1, hc₁ i (ht h'), hc₂ i (ht h'), hc₃ i (ht h')⟩)

end TopologyByExample
