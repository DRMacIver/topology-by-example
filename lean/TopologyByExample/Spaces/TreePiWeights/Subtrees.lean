/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TreePiWeights.Tree
public import TopologyByExample.Spaces.TreePiWeights.Simultaneous

/-!
# Small bases of rooted subtrees

Take simultaneous refinements of all sets of allowed children, then pass from each such
assignment to a rooted subtree for each possible root.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.TreePiWeights

open Cardinal Kannan Cardinals Cardinals.Standard CardinalCharacteristics

open TopologicalSpace

/-- The least subtree containing a specified node and closed under all the prescribed edges. -/
def subtree (A : Node → Set D) (x : Node) : Set Node :=
  {y | ∀ U : Set Node, x ∈ U → (∀ z ∈ U, ∀ d ∈ A z, d :: z ∈ U) → y ∈ U}

theorem root_mem (A : Node → Set D) (x : Node) : x ∈ subtree A x :=
  fun _ hx _ ↦ hx

theorem subtree_open {v : ℕ → Ultrafilter D} {A : Node → Set D}
    (h : ∀ x, A x ∈ children v x) (x : Node) :
    @IsOpen Node (treeTopology v) (subtree A x) := by
  intro y hy
  refine mem_of_superset (h y) ?_
  intro d hd U hx hc
  exact hc y (hy U hx hc) d hd

/-- A small base at every ultrafilter yields a small topological basis. -/
theorem weight_le_aleph_one {v : ℕ → Ultrafilter D}
    (hd : dominatingNumber ≤ ℵ₁) (hb : ∀ x, SmallBase (children v x) ℵ₁) :
    @weight Node (treeTopology v) ≤ ℵ₁ := by
  classical
  let : TopologicalSpace Node := treeTopology v
  obtain ⟨B, hm, hl, hr⟩ := simultaneous hd (children v) hb
  let s (p : Node × B) := subtree p.2.val p.1
  apply (weight_le_iff aleph0_lt_aleph_one.le).mpr
  refine ⟨range s, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact subtree_open (hl _ p.2.property) _
  · intro x U hx ho
    let A (y : Node) := if y ∈ U then {d : D | d :: y ∈ U} else univ
    have hA : ∀ y, A y ∈ children v y := by
      intro y
      dsimp only [A]
      split
      · exact ho y ‹_›
      exact univ_mem
    obtain ⟨b, hb, hs⟩ := hr A hA
    refine ⟨_, mem_range_self (x, ⟨b, hb⟩), root_mem b x, fun _ hy ↦ hy U hx ?_⟩
    intro y hy d hd
    simpa only [A, hy, ↓reduceIte, mem_ofPred_eq] using hs y hd
  rw [mk_prod, lift_id, lift_id, mk_eq_aleph0 Node]
  exact (mul_le_mul' le_rfl hm).trans (aleph0_mul_eq aleph0_lt_aleph_one.le).le

end TopologyByExample.TreePiWeights
