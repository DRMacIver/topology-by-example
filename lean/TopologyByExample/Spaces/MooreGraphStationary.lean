/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphSplit
public import TopologyByExample.Axioms.ClubGuessingStar

/-!
# Stationary separation in bipartite graph spaces

There are three colours of points. Those of any one colour admit
disjoint open neighbourhoods, so any stationary indexed family has a
stationary separated subfamily.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Data

open Set Order Space

variable {V : Type} (A : Data V)

/-- The endpoints of every edge have different colours. -/
def Bipartite : Prop := ∃ c : V → Bool, ∀ e : A.Edge, c e.left ≠ c e.right

theorem split_bipartite : A.split.Bipartite := by
  refine ⟨Sum.elim (fun _ ↦ false) (fun _ ↦ true), ?_⟩
  rintro ⟨x | x, y | y, i, j, h⟩
  · exact False.elim h
  · exact Bool.false_ne_true
  · exact False.elim h
  exact False.elim h

private def colour (c : V → Bool) : A.Space → Option Bool
  | vertex x => some (c x)
  | edge _ => none

variable {A}

private theorem disjoint_of_colour {c : V → Bool} (hc : ∀ e : A.Edge, c e.left ≠ c e.right)
    {p q : A.Space} (hp : p ≠ q) (he : A.colour c p = A.colour c q) :
    Disjoint (A.cell 0 p) (A.cell 0 q) := by
  cases p with
  | edge e =>
    cases q with
    | vertex y => cases he
    | edge d => exact disjoint_singleton.mpr hp
  | vertex x =>
    cases q with
    | edge d => cases he
    | vertex y =>
      have hn : x ≠ y := fun h ↦ hp (congrArg vertex h)
      have hh : c x = c y := Option.some.inj he
      apply disjoint_left.mpr
      change ∀ ⦃p⦄, p ∈ A.star x 0 → p ∈ A.star y 0 → False
      rintro (z | e) hx hy
      · exact hn ((vertex_mem_star.mp hx).symm.trans (vertex_mem_star.mp hy))
      rcases Edge.ends hn (edge_mem_star.mp hx) (edge_mem_star.mp hy) with
        ⟨rfl, rfl, _, _⟩ | ⟨rfl, rfl, _, _⟩
      · exact hc e hh
      exact hc e hh.symm

/-- Every injective list, without closedness or discreteness hypotheses. -/
theorem Bipartite.stationary (h : A.Bipartite)
    (x : OrdinalCombinatorics.OmegaOne → A.Space) (hx : Function.Injective x)
    (S : Set OrdinalCombinatorics.OmegaOne) (hs : IsStationary S) :
    ∃ T ⊆ S, IsStationary T ∧
      ∃ U : T → Set A.Space, (∀ i, IsOpen (U i) ∧ x i.val ∈ U i) ∧
        Pairwise (fun i j ↦ Disjoint (U i) (U j)) := by
  obtain ⟨c, hc⟩ := h
  let F (i : Option Bool) := {a ∈ S | A.colour c (x a) = i}
  have hu : IsStationary (⋃ i, F i) := hs.mono fun a ha ↦
    mem_iUnion.mpr ⟨_, ha, rfl⟩
  obtain ⟨i, hi⟩ :=
    (isStationary_iUnion_iff_of_countable OrdinalCombinatorics.omegaOne_cof_ne_aleph0).mp hu
  refine ⟨F i, fun _ h ↦ h.1, hi, fun a ↦ A.cell 0 (x a.val),
    fun a ↦ A.cell_open _ _, fun a b hne ↦ ?_⟩
  exact disjoint_of_colour hc (fun he ↦ hne (Subtype.ext (hx he)))
    (a.property.2.trans b.property.2.symm)

end TopologyByExample.MooreGraphs.Data
