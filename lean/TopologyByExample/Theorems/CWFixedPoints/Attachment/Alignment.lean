/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Attachment.Directions
public import TopologyByExample.Theorems.CWFixedPoints.Attachment.Paths

/-!
# Aligning the boundary paths with the lifts

A deformation stationary at its fixed points restricts to constant paths
on the possible coincidence directions. Replace the paths near these
directions by the short lifted paths in the sphere, using the contraction
on the old space to keep both endpoints unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.DiskAttachment.Lifts

variable {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z] {m : ℕ} [NeZero m]
  {D : DiskAttachment m Y Z} {f : C(Y, Y)} {R : Set Y} (L : D.Lifts f R)
  (H : (ContinuousMap.id Y).HomotopyRel f {y | f y = y})

local notation "V" => Fin m → ℝ
local notation "S" => sphere (0 : V) 1

/-- A deformation of boundary trajectories to ones that lift to the
attaching sphere in a neighbourhood of the possible coincidences. -/
structure Alignment where
  /-- Depth for a subsequent inward movement along lifted paths. -/
  amount : C(S, I)
  /-- The deformation of trajectories in the old space. -/
  paths : C(I × I × S, Y)
  /-- The initial trajectories are those of the given homotopy, with pauses. -/
  initial : ∀ t s, paths (0, t, s) = H (delay t, D.wall s)
  /-- Initial values are kept fixed. -/
  left : ∀ u s, paths (u, 0, s) = D.wall s
  /-- Terminal values are kept fixed. -/
  right : ∀ u s, paths (u, 1, s) = f (D.wall s)
  /-- The possible coincidences occur in the region where the paths lift. -/
  full : ∀ s ∈ L.rays, amount s = 1
  /-- A closed set of directions on which the lift is valid. -/
  zone : Set S
  /-- The lift remains valid on the frontier. -/
  closed_zone : IsClosed zone
  /-- All inward motion takes place in this set. -/
  support : ∀ s, amount s ≠ 0 → s ∈ zone
  /-- This movement occurs only in the region of maximal inward motion. -/
  deep : ∀ s ∈ zone, L.depth (D.wall s) = 1
  /-- The normalized interpolation is defined throughout this region. -/
  chord_ne : ∀ s ∈ zone, ∀ t, L.chord (t, s) ≠ 0
  /-- The new trajectories there are the projections of the lifted paths. -/
  aligned : ∀ s ∈ zone, ∀ t, paths (1, t, s) = D.wall (L.arc (delay t, s))

/-- Align boundary paths near all possible coincidences. -/
theorem alignment : Nonempty (L.Alignment H) := by
  let A : C(I × S, Y) := ⟨fun p ↦ H (p.1, D.wall p.2),
    H.continuous.comp (continuous_fst.prodMk (D.wall.continuous.comp continuous_snd))⟩
  have ha (t : I) (s : S) (hs : s ∈ L.rays) : A (t, s) = D.wall s :=
    H.eq_fst t (L.fixed_ray hs)
  have hs : L.rays ⊆ interior {s | L.suitable A s} :=
    fun _ h ↦ mem_interior_iff_mem_nhds.mpr (L.suitable_near A ha h)
  obtain ⟨v, hv, hv'⟩ := plateau L.closed_rays isOpen_interior hs
  have hvn (s : S) (h : v s ≠ 0) : L.suitable A s := by
    apply interior_subset (s := {s | L.suitable A s})
    by_contra hn
    exact h (hv' s hn).self_of_nhds
  have hs' : L.rays ⊆ interior {s | v s = 1} :=
    fun s h ↦ mem_interior_iff_mem_nhds.mpr (hv s h)
  obtain ⟨a, h₁, h₀⟩ := plateau L.closed_rays isOpen_interior hs'
  have han (s : S) (h : a s ≠ 0) : v s = 1 := by
    apply interior_subset (s := {s | v s = 1})
    by_contra hn
    exact h (h₀ s hn).self_of_nhds
  let B : I × S → Y := D.wall ∘ L.arc
  have hb : ContinuousOn B {p | v p.2 ≠ 0} := by
    intro p hp
    exact (D.wall.continuous.continuousAt.comp
      (L.arc_continuousAt (p := p) ((hvn _ hp).2 p.1).1)).continuousWithinAt
  have he (s : S) (h : v s ≠ 0) : B (0, s) = A (0, s) ∧ B (1, s) = A (1, s) := by
    change D.wall (L.arc (0, s)) = H (0, D.wall s) ∧
      D.wall (L.arc (1, s)) = H (1, D.wall s)
    rw [L.arc_zero, L.arc_one, H.apply_zero, H.apply_one]
    exact ⟨rfl, (L.supported _ ((hvn _ h).1.trans_ne one_ne_zero)).1⟩
  have hc (s : S) (h : v s ≠ 0) (t : I) :
      L.contraction (1, A (t, s)) = L.contraction (1, B (t, s)) := by
    obtain ⟨-, hA, hB⟩ := (hvn s h).2 t
    exact (L.supported _ hA).2.trans (L.supported _ hB).2.symm
  obtain ⟨P, hP, hp₀, hp₁, hP'⟩ := match_paths A B v hb he L.contraction L.start hc
  refine ⟨⟨a, P, hP, ?_, ?_, fun s h ↦ (h₁ s h).self_of_nhds,
    {s | v s = 1}, isClosed_eq v.continuous continuous_const, han, ?_, ?_, hP'⟩⟩
  · exact fun u s ↦ (hp₀ u s).trans (H.apply_zero _)
  · exact fun u s ↦ (hp₁ u s).trans (H.apply_one _)
  · exact fun s h ↦ (hvn _ ((show v s = 1 from h).trans_ne one_ne_zero)).1
  · exact fun s h t ↦ ((hvn _ ((show v s = 1 from h).trans_ne one_ne_zero)).2 t).1

end TopologyByExample.FixedPointIndex.DiskAttachment.Lifts
