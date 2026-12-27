/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Endpoints
public import Mathlib.Topology.DiscreteSubset

/-!
# Separating the endpoints in one row

In a fixed row, one coordinate distinguishes all old endpoints. The
young endpoints have disjoint clopen neighborhoods, determined by the
first nonzero coordinate. They converge to the new root.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts.Fan

theorem closed_embedding_of_tag {I Z : Type*} [TopologicalSpace I] [DiscreteTopology I]
    [Nonempty I] [TopologicalSpace Z] [T2Space Z] (f : I → Z) (g : Z → ℕ)
    (hc : Continuous g) (hi : Injective (g ∘ f)) : IsClosedEmbedding f := by
  have h : LeftInverse (invFun (g ∘ f) ∘ g) f := leftInverse_invFun hi
  exact h.isClosedEmbedding (continuous_of_discreteTopology.comp hc) continuous_of_discreteTopology

theorem old_embedding (n : ℕ) : IsClosedEmbedding (old n) := by
  refine closed_embedding_of_tag _ (fun x ↦ x.2 (length n))
    ((continuous_apply _).comp continuous_snd) ?_
  intro i j h
  dsimp only [comp_apply] at h
  rw [old_tail i le_rfl, old_tail j le_rfl] at h
  exact (tag_inj h).2

/-- A neighborhood of a young endpoint on which its label can be propagated. -/
def cap (n : ℕ) (i : Index) : Set Source := cylinder (young n i) (i.2 + 1)

theorem cap_open (n : ℕ) (i : Index) : IsOpen (cap n i) := (cylinder_clopen _ _).isOpen

theorem young_mem (n : ℕ) (i : Index) : young n i ∈ cap n i := cylinder_mem _ _

variable {n m : ℕ} {i j : Index} {x : Source}

theorem cap_first (hx : x ∈ cap n i) : x.1 = n + 1 := hx.1

theorem cap_coord (hx : x ∈ cap n i) (k : ℕ) (hk : k ≤ i.2) :
    x.2 k = if k = i.2 then i.1.toNat + 1 else 0 :=
  PiNat.mem_cylinder_iff.mp hx.2 k (Nat.lt_succ_of_le hk)

theorem root_notMem_cap (m n : ℕ) (i : Index) : root m ∉ cap n i := by
  intro h
  simpa [root] using cap_coord h i.2 le_rfl

private theorem cap_le (hi : x ∈ cap n i) (hj : x ∈ cap m j) : i.2 ≤ j.2 := by
  by_contra! h
  have he := (cap_coord hi j.2 h.le).symm.trans (cap_coord hj j.2 le_rfl)
  simp [h.ne] at he

theorem cap_unique (hi : x ∈ cap n i) (hj : x ∈ cap m j) : i = j := by
  have he := le_antisymm (cap_le hi hj) (cap_le hj hi)
  apply Prod.ext _ he
  have h := (cap_coord hi i.2 le_rfl).symm.trans (cap_coord hj i.2 he.le)
  have ht (a b : Bool) : a.toNat = b.toNat → a = b := by cases a <;> cases b <;> decide
  exact ht _ _ (by simpa [he] using h)

theorem young_inj (h : young n i = young m j) : n = m ∧ i = j :=
  ⟨Nat.succ.inj (congrArg Prod.fst h), cap_unique (young_mem n i) (h.symm ▸ young_mem m j)⟩

end TopologyByExample.ConnectedCuts.Fan
