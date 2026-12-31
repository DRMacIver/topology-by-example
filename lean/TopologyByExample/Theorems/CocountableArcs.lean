/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CantorCopies
public import TopologyByExample.Theorems.CoarseningGlobal
import Mathlib.Analysis.Real.Cardinality

/-!
# Injective paths without Cantor subspaces

An embedded arc contains a Cantor set. In contrast, the global cocountable
coarsening preserves injective paths but admits no uncountable Hausdorff
subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The existence of an arc suffices to embed the Cantor set. -/
theorem ContainsCantorSet.of_arc {x y : X} {p : Path x y} (hp : IsEmbedding p) :
    ContainsCantorSet X := by
  have hu : ¬Countable I := by
    intro hc
    have h : (Icc (0 : ℝ) 1).Countable := hc
    exact not_le_of_gt zero_lt_one (Cardinal.Real.Icc_countable_iff.mp h)
  exact (ContainsCantorSet.of_polish hu).embedding hp

/-- A nontrivial arc-connected space contains a copy of the Cantor set. -/
theorem ArcConnectedSpace.containsCantorSet [ArcConnectedSpace X] (hn : ¬Subsingleton X) :
    ContainsCantorSet X := by
  have := (subsingleton_or_nontrivial X).resolve_left hn
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨p, hp⟩ := exists_arc x y hxy
  exact ContainsCantorSet.of_arc hp

namespace CocountableOpens

/-- The underlying bijection to the coarsening preserves injective paths. -/
theorem injectivelyPathConnected [InjectivelyPathConnectedSpace X] :
    InjectivelyPathConnectedSpace (CocountableOpens X) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x.val y.val
    (fun e ↦ hxy (congrArg mk e))
  exact ⟨p.map continuous_of, of.injective.comp hp⟩

/-- Every Hausdorff subspace is countable, ruling out a Cantor set. -/
theorem not_containsCantorSet : ¬ContainsCantorSet (CocountableOpens X) := by
  rintro ⟨f, hf⟩
  have := countable_of_embedding hf
  obtain ⟨g, hg⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨b, hb⟩ := Function.exists_fixed_point_of_surjective g hg Bool.not
  cases b <;> contradiction

end CocountableOpens

end TopologyByExample
