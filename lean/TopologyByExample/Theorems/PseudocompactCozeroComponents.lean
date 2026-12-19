/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroLimits
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.GridProperties
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.CozeroComplements
import Mathlib.Tactic.TypeStar

/-!
# Clopen neighbourhoods and pseudocompactness

If cozero sets are closed, then so are countable unions of clopens.
This makes a strictly decreasing sequence of clopen sets incompatible
with pseudocompactness. Minimal clopen neighbourhoods are connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.PseudocompactSpace

variable {X : Type*} [TopologicalSpace X] [PseudocompactSpace X]

private theorem no_decreasing (h : ∀ U : Set X, IsCozero U → IsClosed U)
    (U : ℕ → Set X) (hu : ∀ n, IsClopen (U n)) (hs : StrictAnti U) : False := by
  classical
  let V (n : ℕ) := U n \ U (n + 1)
  have hv (n : ℕ) : IsClopen (V n) := (hu n).inter (hu (n + 1)).compl
  have hn (n : ℕ) : (V n).Nonempty := by
    obtain ⟨y, hy, hy'⟩ := not_subset.mp (hs (Nat.lt_succ_self n)).not_ge
    exact ⟨y, hy, hy'⟩
  have hd {x : X} {n m : ℕ} (hx : x ∈ V n) (hx' : x ∈ V m) : n = m := by
    rcases lt_trichotomy n m with lt | eq | gt
    · exact (hx.2 (hs.antitone lt hx'.1)).elim
    · exact eq
    exact (hx'.2 (hs.antitone gt hx.1)).elim
  have hc : IsClosed (⋃ n, V n) := by
    rw [← sUnion_range]
    exact h _ (isCozero_sUnion (countable_range _) (forall_mem_range.mpr
      fun n ↦ clopen_zero (hv n).compl))
  let f (x : X) : ℝ := if hx : x ∈ ⋃ n, V n then ↑(mem_iUnion.mp hx).choose else 0
  have he {x : X} {n : ℕ} (hx : x ∈ V n) : f x = n := by
    have hx' : x ∈ ⋃ n, V n := mem_iUnion.mpr ⟨n, hx⟩
    simp only [f, dite_eq_left hx', hd (mem_iUnion.mp hx').choose_spec hx]
  have hf : IsLocallyConstant f := by
    rw [IsLocallyConstant.iff_eventually_eq]
    intro x
    by_cases hx : x ∈ ⋃ n, V n
    · obtain ⟨n, hx⟩ := mem_iUnion.mp hx
      filter_upwards [(hv n).isOpen.mem_nhds hx] with y hy
      exact (he hy).trans (he hx).symm
    filter_upwards [hc.isOpen_compl.mem_nhds hx] with y hy
    simp only [f, dite_eq_right hx, dite_eq_right (show y ∉ ⋃ n, V n from hy)]
  obtain ⟨b, hb⟩ := (bddAbove_and_bddBelow_range ⟨f, hf.continuous⟩).1
  obtain ⟨n, hn'⟩ := exists_nat_gt b
  obtain ⟨x, hx⟩ := hn n
  exact hn'.not_ge (hb ⟨x, he hx⟩)

/-- Pseudocompact spaces with closed cozero sets have open components. -/
theorem openComponents_of_closedCozero (h : ∀ U : Set X, IsCozero U → IsClosed U) :
    LocalHomotopy.OpenComponents X := by
  intro x
  by_contra hn
  let C := {U : Set X // IsClopen U ∧ x ∈ U}
  have step (U : C) : ∃ V : C, V.val ⊂ U.val := by
    have hp : ¬ IsPreconnected U.val := fun hp ↦ hn
      ⟨U.val, U.property.1.isOpen.mem_nhds U.property.2, ⟨⟨x, U.property.2⟩, hp⟩⟩
    obtain ⟨A, B, ha, hb, ⟨a, ha'⟩, ⟨b, hb'⟩, hd, he⟩ :=
      U.property.1.not_isPreconnected_iff.mp hp
    have hx := U.property.2
    rw [he] at hx
    rcases hx with hx | hx
    · refine ⟨⟨A, ha, hx⟩, ?_⟩
      rw [he]
      exact ⟨subset_union_left, fun he ↦ disjoint_left.mp hd (he (Or.inr hb')) hb'⟩
    refine ⟨⟨B, hb, hx⟩, ?_⟩
    rw [he]
    exact ⟨subset_union_right, fun he ↦ disjoint_left.mp hd ha' (he (Or.inl ha'))⟩
  choose nextU hnxt using step
  let U : ℕ → C := Nat.rec ⟨univ, isClopen_univ, trivial⟩ (fun _ V ↦ nextU V)
  exact no_decreasing h (fun n ↦ (U n).val) (fun n ↦ (U n).property.1)
    (strictAnti_nat_of_succ_lt fun n ↦ hnxt (U n))

/-- Pseudocompact pseudoradial F-spaces have open components. -/
theorem openComponents_of_pseudoradial [FSpace X] [RadialMore.Pseudo X] :
    LocalHomotopy.OpenComponents X :=
  openComponents_of_closedCozero fun _ hu ↦ FSpace.closed_of_pseudoradial hu

/-- Pseudocompact P-spaces have open components. -/
theorem openComponents_of_pSpace [PSpace X] : LocalHomotopy.OpenComponents X := by
  apply openComponents_of_closedCozero
  rintro U ⟨f, hf, he⟩
  rw [← isOpen_compl_iff, ← he]
  exact isOpen_of_isGδ (isClosed_singleton.isGδ.preimage hf)

end TopologyByExample.PseudocompactSpace
