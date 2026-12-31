/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Visitors.Sequences
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Approximations of missing points

A tag encodes a sequence in a finite stage converging to a missing point,
as well as an arbitrary sequence of heights. We add the missing point and
the sequence at those heights, all marked with this fresh tag. A different
choice of the spare parameter creates a disjoint copy.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Visitors


@[expose] public noncomputable section

open scoped _root_.OnePoint


/-- The first discrete level. -/
def letter (d : D) : W := update (fun _ ↦ ∞) 0 (↑d : A)

/-- The missing point of the first level. -/
def origin : W := fun _ ↦ ∞

/-- The condition on a sequence eligible for a new tag. -/
def Good (S : Set W) (z : Data) : Prop :=
  z.1 ∉ S ∧ (∀ j, z.2.1 j ∈ S) ∧ Tendsto z.2.1 atTop (𝓝 z.1)

/-- The new representative of the missing point. -/
def visitor (n : ℕ) (z : Data) : W := node n z.1 ↑(code z) ∞

/-- A tagged approximation. -/
def step (n : ℕ) (z : Data) (j : ℕ) : W :=
  node n (z.2.1 j) ↑(code z) ↑(height (j, z.2.2.1 j))

/-- One tagged convergent sequence together with its limit. -/
def block (n : ℕ) (z : Data) : Set W := insert (visitor n z) (range (step n z))

/-- The successive finite stages. -/
def level : ℕ → Set W
  | 0 => range letter
  | n+1 => level n ∪ ⋃ z ∈ {z | Good (level n) z}, block n z

/-- All points reached at finite stages. -/
def points : Set W := ⋃ n, level n

theorem level_mono : Monotone level := monotone_nat_of_le_succ fun n ↦ by
  rw [level]; exact subset_union_left

theorem level_le (n : ℕ) : level n ⊆ points := subset_iUnion _ n

theorem level_succ {x : W} {n : ℕ} :
    x ∈ level (n+1) ↔ x ∈ level n ∨ ∃ z, Good (level n) z ∧ x ∈ block n z := by
  simp [level]

theorem tag_block {n : ℕ} {z : Data} {x : W} (hx : x ∈ block n z) :
    x (2*n+1) = (code z : A) := by
  rcases hx with rfl | ⟨j, rfl⟩ <;> simp [step, visitor]

theorem tends_step (n : ℕ) {S : Set W} {z : Data} (hz : Good S z) :
    Tendsto (step n z) atTop (𝓝 (visitor n z)) := by
  have ht := tends_injective (s := fun j ↦ height (j, z.2.2.1 j))
    (fun _ _ h ↦ congrArg Prod.fst (height.injective h))
  exact ((continuous_node n).tendsto (z.1, ↑(code z), ∞)).comp
    (hz.2.2.prodMk_nhds (tendsto_const_nhds.prodMk_nhds ht))

theorem closed_block (n : ℕ) {S : Set W} {z : Data} (hz : Good S z) : IsClosed (block n z) :=
  (tends_step n hz).isCompact_insert_range.isClosed

theorem level_support (n : ℕ) : level n ⊆ support n := by
  induction n with
  | zero =>
    rintro _ ⟨d, rfl⟩ j hj
    simp only [letter, update_of_ne (by omega : j ≠ 0)]
  | succ n ih =>
    intro x hx
    rcases level_succ.mp hx with h | ⟨z, hz, h⟩
    · exact fun j hj ↦ ih h j (by omega)
    rcases h with rfl | ⟨j, rfl⟩
    · exact node_support ((closed_support n).mem_of_tendsto hz.2.2
        (.of_forall (fun i ↦ ih (hz.2.1 i)))) _ _
    · exact node_support (ih (hz.2.1 j)) _ _

theorem level_tag {n : ℕ} {x : W} (hx : x ∈ level n) : x (2*n+1) = ∞ :=
  level_support n hx _ (by omega)

theorem cut {n : ℕ} : points ∩ support n = level n := by
  refine Subset.antisymm ?_ (subset_inter (level_le _) (level_support _))
  rintro x ⟨h, hs⟩
  obtain ⟨m, hm⟩ := mem_iUnion.mp h
  induction m with
  | zero => exact level_mono (Nat.zero_le _) hm
  | succ m ih =>
    by_cases h : m < n
    · exact level_mono h hm
    rcases level_succ.mp hm with h' | ⟨z, -, hz⟩
    · exact ih h'
    exact (OnePoint.infty_ne_coe (code z) ((hs (2*m+1) (by omega)).symm.trans
      (tag_block hz))).elim

theorem level_closure (n : ℕ) : closure (level n) ∩ points = level n := by
  refine Subset.antisymm ?_ (subset_inter subset_closure (level_le _))
  exact fun _ hx ↦ cut (n := n) ▸ (show _ ∈ points ∩ support n from
    ⟨hx.2, closure_minimal (level_support _) (closed_support _) hx.1⟩)

theorem missing_origin : origin ∉ points := by
  intro h
  obtain ⟨d, hd⟩ := cut (n := 0) ▸ (show origin ∈ points ∩ support 0 from
    ⟨h, fun _ _ ↦ rfl⟩)
  have hh := congrFun hd 0
  simp [origin, letter] at hh

theorem tends_origin : ∃ u : ℕ → W, (∀ j, u j ∈ level 0) ∧ Tendsto u atTop (𝓝 origin) := by
  let t := Infinite.natEmbedding D
  refine ⟨fun j ↦ letter (t j), fun j ↦ mem_range_self _, tendsto_pi_nhds.mpr ?_⟩
  intro i
  by_cases hi : i = 0
  · simpa [origin, letter, hi] using tends_injective t.injective
  simp only [origin, letter, update_of_ne hi]
  exact tendsto_const_nhds

end

end TopologyByExample.OpenProblems.Resolved.Visitors
