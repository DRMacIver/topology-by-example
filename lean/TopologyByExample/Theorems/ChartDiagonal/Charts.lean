/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.Atlas
public import TopologyByExample.Theorems.ChartDiagonal.Diagonal
public import TopologyByExample.Theorems.ChartDiagonal.Projection

/-!
# The charts and finite projections of the total space

The translated coordinates are genuine product coordinates on each
lifted strip. Hence the marked points used when choosing the
translations now give actual closure statements in the total space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open NormalSurface SpecialAronszajn

namespace Atlas

-- The topology on the labels comes from the chosen plan.
set_option linter.concreteInstances false
variable [t : TopologicalSpace Point] {e : Plan} (ht : t = e.space)
variable (A : Atlas e) [u : TopologicalSpace (Total Point)]
  (hu : u = (A.bundle ht).space)

include hu

/-- The three ordinary coordinates embed the lifted strip. -/
theorem embedding (i : Stage) :
    IsEmbedding (coords (e.row i) (A.g i) ∘
      (Subtype.val : (Total.base ⁻¹' (e.row i).domain) → Total Point)) :=
  ((e.coord_embedding ht i).prodMap IsEmbedding.id).comp
    ((A.bundle ht).trivialize hu i).isEmbedding

/-- The last translated coordinate is continuous on the strip. -/
theorem line (i : Stage) :
    ContinuousOn (fun p : Total Point ↦ p.label + A.g i p.base)
      (Total.base ⁻¹' (e.row i).domain) :=
  (A.bundle ht).continuous_coord hu i

theorem continuous_projection (i : Stage) :
    Continuous (projection (e.row i) (A.g i)) := by
  have hb := (A.bundle ht).continuous_base hu
  have hz := (e.continuous_height ht i).comp hb
  refine (((e.continuous_collapse ht).comp hb).prodMk hz).prodMk ?_
  apply weighted (continuous_const.sub hz)
    (fun p ↦ sub_nonneg.mpr ((e.row i).bound p.base))
  exact (A.line ht hu i).mono (fun _ hp ↦ sub_pos.mp hp)

/-- The diagonal is a countable intersection of open sets. -/
theorem gdelta : IsGδ (Set.diagonal (Total Point)) :=
  diagonal (A.bundle ht) hu (fun i ↦ (A.ready i).steep) (e.continuous_collapse ht)

/-- Meet a closure request in the actual topology of the bundle. -/
theorem enter {i : Stage} {D : Set (Total Point)}
    (hd : D ∈ requests e i) (hr : Reaches (origin e i) D)
    (hm : ∀ p ∈ D, p.base ∈ (e.row i).domain) {p : Total Point}
    (hx : p.base.x = origin e i) (hy : 0 ≤ p.base.y) : p ∈ closure D := by
  obtain ⟨⟨x, y⟩, t⟩ := p
  change x = _ at hx
  subst x
  apply transfer (A.embedding ht hu i) (origin_domain e i y) hm
  exact (A.ready i).captured D hd hr y hy _

end Atlas

end TopologyByExample.ChartDiagonal
