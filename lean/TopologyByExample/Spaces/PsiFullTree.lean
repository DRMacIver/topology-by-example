/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PsiBranches
import TopologyByExample.Spaces.CantorSetPerfect
import TopologyByExample.Theorems.MillerStageCurves

/-!
# The full binary tree

The countable dense subsets of the Cantor space rule out pseudonormality.
The antichain of strings consisting of zeros and a final one rules out
pseudocompactness for every branch subfamily.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PsiPartitions

open Cardinal Set Function TopologicalSpace Ellentuck

/-- The full set of branches has size continuum. -/
theorem cardinality_fullTree : #(univ : Set Bits) = 𝔠 := by
  rw [mk_univ, Bits, mk_arrow, mk_bool, mk_nat, lift_id, lift_id, two_power_aleph0]

/-- The Cantor space is not a λ-set. -/
theorem not_lambdaSet_univ : ¬ LambdaSet (univ : Set Bits) := by
  intro h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense Bits
  let f : Bits → (univ : Set Bits) := fun x ↦ ⟨x, mem_univ _⟩
  have hi : Injective f := fun _ _ he ↦ congrArg Subtype.val he
  have hf : Continuous f := continuous_id.subtype_mk _
  have hg := (h _ (hc.image f)).preimage hf
  rw [preimage_image_eq _ hi] at hg
  exact BaireSections.not_countable_of_dense_isGδ hg hd hc

/-- The Ψ-space of all branches is not pseudonormal. -/
theorem not_pseudonormalSpace_fullTree :
    ¬ PseudonormalSpace (branches univ).Space :=
  fun h ↦ not_lambdaSet_univ ((branches.pseudonormalSpace_iff _).mp h)

namespace branches

private def spike (n : ℕ) : Bits := fun k ↦ decide (k = n)

private def node (n : ℕ) := prefixCode (spike n) (n + 1)

private theorem node_injective : Injective node :=
  fun _ _ h ↦ Nat.succ.inj (prefixCode_length h)

private theorem nodes_in_branch {x : Bits} {n m : ℕ} (hn : node n ∈ range (prefixCode x))
    (hm : node m ∈ range (prefixCode x)) : n ≤ m := by
  by_contra! h
  obtain ⟨_, he⟩ := hn
  obtain ⟨_, he'⟩ := hm
  have eq := (prefixCode_agree he.symm (Nat.lt_succ_of_le h.le)).trans
    (prefixCode_agree he'.symm (Nat.lt_succ_self m)).symm
  simp [spike, h.ne] at eq

/-- No branch family is maximal. -/
theorem not_maximal (X : Set Bits) :
    ¬ IsMaximalAlmostDisjointFamily (range (branches X).trace) := by
  intro h
  obtain ⟨_, ⟨x, rfl⟩, hi⟩ := h.meets_infinite _ (infinite_range_of_injective node_injective)
  apply hi
  apply Set.Subsingleton.finite
  rintro _ ⟨hn, n, rfl⟩ _ ⟨hm, m, rfl⟩
  exact congrArg node (le_antisymm (nodes_in_branch hn hm) (nodes_in_branch hm hn))

/-- Every branch space fails pseudocompactness. -/
theorem not_pseudocompactSpace (X : Set Bits) : ¬ PseudocompactSpace (branches X).Space :=
  fun h ↦ not_maximal X ((branches X).pseudocompactSpace_iff.mp h)

end branches

end TopologyByExample.PsiPartitions
