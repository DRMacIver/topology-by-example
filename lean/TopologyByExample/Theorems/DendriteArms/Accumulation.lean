/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteArms.Directions
public import Mathlib.Topology.DerivedSet

/-!
# Accumulating branches when each arc has finite branching

Fix a direction containing a branch q. Every branch in that direction
lies above one of the finitely many branches on the arc to q, with the root
omitted. Therefore the branches in any one direction stay away from the
root. Accumulation at a point needs infinitely many branching directions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites TopologyByExample.DendriteIsolation

namespace TopologyByExample.DendriteArms

variable {X : Type} [TopologicalSpace X] [DendriteC2.Tree X] {p : X}

/-- Every individual arc contains only finitely many branch points. -/
def FiniteOnArcs (X : Type) [TopologicalSpace X] : Prop :=
  ∀ x y : X, (branches X ∩ arcHull x y).Finite

/-- A fixed direction containing a branch does not account for accumulation
of branches at its puncture. -/
theorem FiniteOnArcs.away (h : FiniteOnArcs X) {D : Direction p} (hd : Branching D) :
    p ∉ closure (D.val ∩ branches X) := by
  obtain ⟨x, hx, hb⟩ := hd
  let S := (branches X ∩ arcHull p x) \ {p}
  have hs : S.Finite := (h p x).sdiff
  have hsub : D.val ∩ branches X ⊆ ⋃ u ∈ S, above p u := by
    rintro y ⟨hy, hb'⟩
    obtain ⟨hu, hv, hw⟩ := median_mem p x y
    have hm := Direction.meet hx hy
    have hn := Direction.ne hm
    have he : median p x y ∈ branches X := by
      by_cases ha : x = median p x y
      · exact ha ▸ hb
      by_cases hc : y = median p x y
      · exact hc ▸ hb'
      exact branch_of_three hn.symm ha hc hu hv hw
    exact mem_iUnion₂.mpr ⟨_, ⟨⟨he, hu⟩, hn⟩, hv⟩
  intro hp
  obtain ⟨u, hu, ha⟩ := mem_iUnion₂.mp
    (closure_minimal hsub (hs.isClosed_biUnion fun _ _ ↦ closed_above _ _) hp)
  exact hu.2 ((show Under p u p from ha).antisymm (.root _ _))

/-- At any accumulation point, infinitely many directions contain branches. -/
theorem FiniteOnArcs.infinite (h : FiniteOnArcs X) (hp : p ∈ derivedSet (branches X)) :
    {D : Direction p | Branching D}.Infinite := by
  intro hf
  let A := ⋃ D : Direction p, ⋃ (_ : Branching D), closure (D.val ∩ branches X)
  have hc : IsClosed A := hf.isClosed_biUnion fun _ _ ↦ isClosed_closure
  have hm : p ∈ Aᶜ := by
    intro hm
    obtain ⟨D, hd, he⟩ := mem_iUnion₂.mp hm
    exact h.away hd he
  obtain ⟨x, ⟨hx, hb⟩, hn⟩ := accPt_iff_nhds.mp hp _ (hc.isOpen_compl.mem_nhds hm)
  have hd : x ∈ (dir hn).val := side_self hn
  exact hx (mem_iUnion₂.mpr ⟨dir hn, ⟨x, hd, hb⟩, subset_closure ⟨hd, hb⟩⟩)

/-- Select a sequence of distinct branching directions at a limit of branches. -/
theorem FiniteOnArcs.directions (h : FiniteOnArcs X) (hp : p ∈ derivedSet (branches X)) :
    ∃ d : ℕ → Direction p, Injective d ∧ ∀ n, Branching (d n) := by
  have := (h.infinite hp).to_subtype
  let d := Infinite.natEmbedding {D : Direction p | Branching D}
  exact ⟨fun i ↦ (d i).val, fun _ _ he ↦ d.injective (Subtype.ext he), fun i ↦ (d i).property⟩

/-- Infinitely many distinct retained directions suffice for branching. -/
theorem branch_of_directions {d : ℕ → Direction p} (hd : Injective d) :
    p ∈ branches X := by
  choose x hx using fun i ↦ (d i).nonempty
  exact ⟨fun i ↦ x i.val, fun _ ↦ Direction.ne (hx _), fun i j hij ↦
    Direction.separates (hd.ne fun he ↦ hij (Fin.ext he)) (hx _) (hx _)⟩

/-- With finite branching on each arc, the branch set is closed. -/
theorem FiniteOnArcs.closed (h : FiniteOnArcs X) : IsClosed (branches X) := by
  apply isClosed_iff_accPt.mpr
  intro p hp
  obtain ⟨_, hd, -⟩ := h.directions hp
  exact branch_of_directions hd

end TopologyByExample.DendriteArms
