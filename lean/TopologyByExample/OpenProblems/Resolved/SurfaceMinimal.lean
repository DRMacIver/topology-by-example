/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.Theorems.SurfaceMinimal.Minimal
import TopologyByExample.Theorems.SurfaceMinimal.Sphere
import TopologyByExample.Theorems.SurfaceMinimal.Klein

/-!
# The two-sphere and Klein bottle are M-compact

These are the closed surface cases of Question 4.28 in Dikranjan and
Megrelishvili's survey. The surface theorem of de la Nuez González
(arXiv:2210.17280v3, Theorem 0.3) answers both questions affirmatively.
The proof here uses an elementary planar crossing argument to obtain
the needed compression of neighbourhoods of arcs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.SurfaceGroups

open TopologyByExample.SurfaceMinimal RecentProgress3Part1

/-- A compact Hausdorff surface without boundary is M-compact. -/
theorem of_surface {X : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X]
    (h : Surface X) : IsMCompact X := by
  intro G _ _ e hG _ hm
  exact ⟨hG, h.minimal_model e hm⟩

/-- TBE-OP-2006. -/
theorem sphere_proved : TwoSphereIsMCompact :=
  of_surface onePoint_plane

/-- TBE-OP-4429. -/
theorem klein_proved : KleinBottleIsMCompact := by
  intro X _ f hf hg
  obtain ⟨e⟩ := klein_model f hf hg
  have : T2Space X := e.symm.isEmbedding.t2Space
  have : CompactSpace X := e.compactSpace
  exact of_surface (klein_surface.homeomorphic e)

end TopologyByExample.OpenProblems.Solutions.SurfaceGroups
