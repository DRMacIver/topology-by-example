/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Halve

/-!
# Local form of a cut piece

Away from the seam the old wall model persists. At seam points
the wall is restricted by an independent mask. No new coordinate
levels occur, and a boundary ray belongs to just one quadrant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Cut

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {S T C A B D E V : Set X} {i j k : Axis} {d e : Dir}

theorem form (h : Cut π S T C A B) (hp : Sheet π) (hx : x ∈ A) :
    ∃ (f g : Mask) (p : Bits), f.Inc p ∧ g.Inc p ∧ f.apart g ∧
      Model π A x (f.piece g) ∧ ∀ i, Active (f.piece g) i →
        Active (figure π S x) i ∨ Active (figure π T x) i := by
  obtain ⟨_, hs⟩ := h.crossing.left.oriented
  obtain ⟨f, hf, hu⟩ := hs x (h.split.subset hx)
  by_cases he : x ∈ C
  · obtain ⟨_, _, ht, hb⟩ := h.positive
    obtain ⟨g, hg, hv, hw⟩ := ht x (h.crossing.swap.subset he)
    have ha := h.crossing.trans.apart hp hu hv
    obtain ⟨p, h₁, h₂⟩ := ha.align hf hg
    refine ⟨f, g, p, h₁, h₂, ha, hb.model he hu hw, fun i hi ↦ ?_⟩
    rw [hu.test hp, hv.test hp, Mask.active_wall, Mask.active_wall]
    exact Mask.active_piece hi
  refine ⟨f, Mask.all, _, hf, Mask.inc_all _, Mask.apart_all _, ?_, fun i hi ↦ ?_⟩
  · rw [show f.piece Mask.all = f.wall from funext fun _ ↦ propext Mask.piece_all]
    exact hu.congr (h.split.away hx he)
  left
  rw [hu.test hp]
  rwa [show f.piece Mask.all = f.wall from funext fun _ ↦ propext Mask.piece_all] at hi

theorem orthogonal (h : Cut π S T C A B) (hp : Sheet π) : Orthogonal π A := by
  refine Orthogonal.mk_of_mem hp h.split.left fun x hx ↦ ?_
  obtain ⟨f, g, _, -, -, -, hm, ha⟩ := h.form hp hx
  refine ⟨_, hm, fun i hi ↦ ?_⟩
  exact (ha i hi).elim (fun h' ↦ h.crossing.left.orthogonal.level h')
    (fun h' ↦ h.crossing.right.orthogonal.level h')

theorem regular (h : Cut π S T C A B) (hp : Sheet π) : Regular π A := by
  refine Regular.mk_of_mem (h.orthogonal hp) hp fun x hx ↦ ?_
  obtain ⟨f, g, p, hf, hg, ha, hm, -⟩ := h.form hp hx
  exact ⟨f, g, p, hf, hg, ha, hm.test hp⟩

theorem lone (h : Cut π S T C A B) (hp : Sheet π) (hx : x ∈ C) :
    ∃ i t, ∃! d, IsQuad d ∧ Part (ray i t) d ∧ figure π A x d := by
  obtain ⟨_, hs⟩ := h.crossing.left.oriented
  obtain ⟨f, hf, hu⟩ := hs x (h.crossing.subset hx)
  obtain ⟨_, _, ht, hb⟩ := h.positive
  obtain ⟨g, hg, hv, hw⟩ := ht x (h.crossing.swap.subset hx)
  have ha := h.crossing.trans.apart hp hu hv
  obtain ⟨p, h₁, h₂⟩ := ha.align hf hg
  obtain ⟨d, _, hd, -, -, he⟩ := ha.two_rays hf hg (hu.here.mp (h.crossing.subset hx))
    (hv.here.mp (h.crossing.swap.subset hx))
  obtain ⟨h₃, h₄⟩ := (he d hd).mpr (.inl rfl)
  have hr := h₁.one h₂ ha hd h₃ h₄
  obtain ⟨i, t, rfl⟩ := hd
  rw [(hb.model hx hu hw).test hp]
  exact ⟨i, t, hr⟩

end TopologyByExample.FixedPointIndex.Cubical.Cut
