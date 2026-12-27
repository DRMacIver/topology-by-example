/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteArms.Subtree

/-!
# Pruning directions at a branch point

Retain every branching direction but one, together with an initial
arc to a chosen point. The result is a subdendrite. With infinitely many
branching directions initially, the point of pruning is still a branch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites TopologyByExample.DendriteIsolation

namespace TopologyByExample.DendriteArms

variable {X : Type} [TopologicalSpace X] {p x y : X} {D₀ D : Direction p} {t : X}

/-- The branching directions to keep in their entirety. -/
def Keep (D₀ D : Direction p) : Prop := Branching D ∧ D ≠ D₀

/-- Remove all simple directions and D₀, then restore the arc to t. -/
def prune (D₀ : Direction p) (t : X) : Set X :=
  (⋃ D : Direction p, ⋃ (_ : ¬ Keep D₀ D), D.val)ᶜ ∪ arcHull p t

/-- Points in kept directions belong to the pruning. -/
theorem Keep.subset (h : Keep D₀ D) (t : X) : D.val ⊆ prune D₀ t := by
  intro x hx
  apply Or.inl
  intro he
  obtain ⟨E, hk, hy⟩ := mem_iUnion₂.mp he
  exact hk (Direction.eq hx hy ▸ h)

/-- Points outside the kept directions are on the restored arc. -/
theorem on_tip (h : ¬ Keep D₀ D) (hx : x ∈ D.val) (he : x ∈ prune D₀ t) :
    x ∈ arcHull p t :=
  he.resolve_left fun hn ↦ hn (mem_iUnion₂.mpr ⟨D, h, hx⟩)

/-- The base of the pruning. -/
def base (D₀ : Direction p) (t : X) : prune D₀ t := ⟨p, .inr (left_mem_arcHull _ _)⟩

variable [DendriteC2.Tree X]

/-- Pruning leaves a closed set. -/
theorem closed_prune (D₀ : Direction p) (t : X) : IsClosed (prune D₀ t) :=
  (isOpen_iUnion fun D ↦ isOpen_iUnion fun _ ↦ Direction.isOpen D).isClosed_compl.union
    (arc_compact p t).isClosed

/-- The pruning contains the arc from its base to each of its points. -/
theorem under_prune (hx : x ∈ prune D₀ t) (hy : Under p y x) : y ∈ prune D₀ t := by
  rcases hx with hx | hx
  · apply Or.inl
    intro he
    obtain ⟨D, hk, hd⟩ := mem_iUnion₂.mp he
    exact hx (mem_iUnion₂.mpr ⟨D, hk, Direction.descendant hd hy⟩)
  exact .inr (hy.trans hx)

/-- A pruning is a subdendrite. -/
theorem dendrite_prune (hX : DendriteSpace X) (D₀ : Direction p) (t : X) :
    DendriteSpace (prune D₀ t) := by
  apply hX.subcontinuum (closed_prune D₀ t).isCompact
  refine ⟨⟨p, (base D₀ t).property⟩, preconnected_of_convex ?_⟩
  intro x hx y hy z hz
  exact (arc_under p hz).elim (under_prune hx) (under_prune hy)

/-- Infinitely many branching directions leave the base a branch, even
after pruning. -/
theorem branch_base {d : ℕ → Direction p} (hi : Injective d) (hb : ∀ n, Branching (d n))
    (t : X) [DendriteC2.Tree (prune (d 0) t)] : base (d 0) t ∈ branches (prune (d 0) t) := by
  choose x hx using fun n ↦ (d (n + 1)).nonempty
  have hk (n) : Keep (d 0) (d (n + 1)) := ⟨hb _, hi.ne (Nat.succ_ne_zero _)⟩
  let a (i : Fin 3) : prune (d 0) t := ⟨x i, (hk i).subset t (hx _)⟩
  exact ⟨a, fun i h ↦ Direction.ne (hx i) (congrArg Subtype.val h),
    fun i j hij ↦ (arc_subtype _ _ _).mp (Direction.separates
      (hi.ne fun he ↦ hij (Fin.ext (Nat.succ.inj he))) (hx i) (hx j))⟩

end TopologyByExample.DendriteArms
