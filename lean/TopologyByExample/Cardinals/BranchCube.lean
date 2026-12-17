/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpacesGchCore

/-!
# A dense subspace built from initial segments of labelled branches

Use all pullbacks of finite-support functions on the levels of a binary tree.
The top level includes every finite-support function on complete branches.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals.BranchCube

/-- A labelled branch in the full binary tree. -/
abbrev Branch (K I : Type) := K × (I → Bool)

/-- Nodes of the tree at the given cut. -/
abbrev Node (K : Type) {I : Type} [LinearOrder I] (a : WithTop I) :=
  K × ({i : I // (i : WithTop I) < a} → Bool)

variable {K I : Type} [LinearOrder I]

/-- Restriction to a level of the tree. -/
def proj (a : WithTop I) (x : Branch K I) : Node K a :=
  (x.1, fun i ↦ x.2 i)

/-- Finite-support points of a binary cube. -/
def finSupp (J : Type) : Set (J → Bool) := {f | {i | f i = true}.Finite}

/-- The pullbacks from one level. -/
def level (K : Type) (a : WithTop I) : Set (Branch K I → Bool) :=
  (fun f ↦ f ∘ proj a) '' finSupp (Node K a)

/-- Include all levels, including the full branches. -/
def carrier (K I : Type) [LinearOrder I] : Set (Branch K I → Bool) :=
  ⋃ a : WithTop I, level K a

/-- A projection never identifies branches that were distinct at a lower level. -/
theorem proj_eq_of_le {a b : WithTop I} (hab : a ≤ b) {x y : Branch K I}
    (h : proj b x = proj b y) : proj a x = proj a y := by
  have hfst := congrArg Prod.fst h
  refine Prod.ext hfst ?_
  exact funext fun i ↦ congrFun (congrArg Prod.snd h) ⟨i.val, i.property.trans_le hab⟩

/-- At the top level all branches are separated. -/
theorem proj_top_injective : Function.Injective (proj (K := K) (⊤ : WithTop I)) := by
  intro x y h
  have hfst := congrArg Prod.fst h
  refine Prod.ext hfst ?_
  exact funext fun i ↦ congrFun (congrArg Prod.snd h) ⟨i, WithTop.coe_lt_top _⟩

/-- The top level contains the full finite-support subspace. -/
theorem finSupp_subset : finSupp (Branch K I) ⊆ carrier K I := by
  classical
  intro f hf
  let s := {x | f x = true}
  let p := proj (K := K) (⊤ : WithTop I)
  refine mem_iUnion.mpr ⟨⊤, (fun y ↦ decide (y ∈ p '' s)), ?_, ?_⟩
  · simpa only [finSupp, mem_ofPred_eq, decide_eq_true_eq, ofPred_mem_eq] using
      (show s.Finite from hf).image p
  · funext x
    simp [p, s, Function.comp, proj_top_injective.eq_iff]

end TopologyByExample.Cardinals.BranchCube
