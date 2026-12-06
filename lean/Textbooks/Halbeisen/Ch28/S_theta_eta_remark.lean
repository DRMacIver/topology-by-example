/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch28

/-!
# Halbeisen 28.S.theta_eta_remark: the sets Θ_η and their one-step extensions

This remark records two facts about the sets `Θ_η` attached to a node `η` of level `n` in a perfect
product tree: `Θ_η` consists of binary sequences of length `n`, and every member `t` of `Θ_η` makes
`η⌢t` a node of `T|_{n+1}`. The glossary's `thetaSet` and `treeAtLevel` take an arbitrary set of
nodes, so the book's standing hypotheses are restored explicitly: `T` is a perfect product tree
(`IsPerfectProductTree T`) and `η` is a node of `T|_n` (`η ∈ treeAtLevel T n`). The first fact is
stated as an inclusion in the ambient type of binary sequences of length `η.1 + 1 = n`, which is the
type `Θ_η` lives in. Nothing in the item is deferred.

The statements are the book's: no hypothesis is added beyond the restored standing ones. The proofs
are given in full below.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 28.S.theta_eta_remark. For a perfect product tree `T` and a node `η` of `T|_n`, the set
`Θ_η` is a set of binary sequences of length `n`. -/
theorem thetaSet_subset_univ {T : Set ProductTreeNode} (hT : IsPerfectProductTree T) {n : ℕ}
    {η : ProductTreeNode} (hη : η ∈ treeAtLevel T n) :
    thetaSet T η ⊆ (Set.univ : Set (Fin (η.1 + 1) → Fin 2)) := by
  have _ := hT
  have _ := hη
  exact Set.subset_univ _

/-- Halbeisen 28.S.theta_eta_remark. For a perfect product tree `T` and a node `η` of `T|_n`, each
member `t` of `Θ_η` gives the one-step extension `η⌢t` in `T|_{n+1}`. -/
theorem extendNode_mem_treeAtLevel_succ {T : Set ProductTreeNode} (hT : IsPerfectProductTree T)
    {n : ℕ} {η : ProductTreeNode} (hη : η ∈ treeAtLevel T n) :
    ∀ t ∈ thetaSet T η, extendNode η t ∈ treeAtLevel T (n + 1) := by
  have _ := hT
  intro t ht
  obtain ⟨_, hlev⟩ := hη
  exact ⟨ht, by simp [extendNode, hlev]⟩

end Halbeisen
