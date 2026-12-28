/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Neighborhoods

/-!
# Propagating disjoint open labels

At each new component label the disjoint clopen cylinders of young
endpoints by the labels of their matched old endpoints. Leave the root
unlabelled. Every earlier membership decision is preserved.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Filter

namespace TopologyByExample.ConnectedCuts.Fan

/-- Restrict attention to the initial components. -/
def early (N : ℕ) : Set Source := {x | x.1 ≤ N}

theorem early_open (N : ℕ) : IsOpen (early N) :=
  (isOpen_discrete (Iic N)).preimage continuous_fst

/-- A set respects the matching through the first `N` rows. -/
def Agrees (N : ℕ) (U : Set Source) : Prop :=
  ∀ n < N, ∀ i, old n i ∈ U ↔ young n i ∈ U

/-- Extend a label to the next component. -/
def extend (n : ℕ) (U : Set Source) : Set Source :=
  U ∪ {x | ∃ i, old n i ∈ U ∧ x ∈ cap n i}

variable {U V : Set Source} {N n k : ℕ} {x : Source}

theorem extend_open (n : ℕ) (h : IsOpen U) : IsOpen (extend n U) := by
  apply h.union
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro x ⟨i, hi, hx⟩
  exact mem_of_superset ((cap_open n i).mem_nhds hx) (fun y hy ↦ ⟨i, hi, hy⟩)

theorem extend_subset (h : U ⊆ early n) : extend n U ⊆ early (n + 1) := by
  rintro x (hx | ⟨_, _, hx⟩)
  · exact Nat.le_succ_of_le (h hx)
  · exact (cap_first hx).le

theorem extend_early (h : x.1 ≤ n) : x ∈ extend n U ↔ x ∈ U := by
  refine ⟨?_, Or.inl⟩
  rintro (hx | ⟨_, _, hx⟩)
  · exact hx
  · exact (h.not_gt (by rw [cap_first hx]; exact Nat.lt_succ_self _)).elim

theorem extend_agrees (hu : U ⊆ early n) (h : Agrees n U) : Agrees (n + 1) (extend n U) := by
  intro m hm i
  rw [extend_early ((old_first m i).trans (Nat.le_of_lt_succ hm))]
  rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hm) with rfl | hlt
  · constructor
    · exact fun hx ↦ .inr ⟨i, hx, young_mem _ _⟩
    · rintro (hy | ⟨j, hj, hy⟩)
      · exact ((Nat.not_succ_le_self m) (hu hy)).elim
      rw [cap_unique (young_mem _ _) hy]
      exact hj
  · rw [extend_early (show (young m i).1 ≤ n from hlt)]
    exact h m hlt i

theorem extend_disjoint (hu : U ⊆ early n) (hv : V ⊆ early n) (hd : Disjoint U V) :
    Disjoint (extend n U) (extend n V) := by
  apply Set.disjoint_left.mpr
  rintro x (hx | ⟨i, hi, hx⟩) (hy | ⟨j, hj, hy⟩)
  · exact Set.disjoint_left.mp hd hx hy
  · have he : x.1 ≤ n := hu hx
    rw [cap_first hy] at he
    exact Nat.not_succ_le_self _ he
  · have he : x.1 ≤ n := hv hy
    rw [cap_first hx] at he
    exact Nat.not_succ_le_self _ he
  · exact Set.disjoint_left.mp hd hi ((cap_unique hy hx) ▸ hj)

end TopologyByExample.ConnectedCuts.Fan
