/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Vertical
public import TopologyByExample.Theorems.FixedPointCubical.Shell

/-!
# Vertical crossings of an entire cubical boundary

On the ray every crossing is with a face interior. Since all
horizontal face levels came from separate labelled blocks, the
height determines the boundary point even on different sheets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {ι κ : Type*} {U : ι → Set Pt} {A : Nerve ι} {V : ι → Set X} {i j k : ι}

variable {l m n : Axis} {p q : Bits} {σ : Signs}

variable {P : ι → Block} {R : Block}

/-- Heights of the selected hits. -/
def heights (π : X → Pt) (a : Pt) (S : Set X) : Set ℝ :=
  (fun x ↦ π x 2) '' hits π a S

omit [MetricSpace X] in
theorem mem_heights (ht : a 2 ≤ t) :
    t ∈ heights π a S ↔ ∃ x ∈ S, π x = vertical a t := by
  constructor
  · rintro ⟨x, hx, rfl⟩
    exact ⟨x, hx.1, (vertical_eq hx.2).symm⟩
  rintro ⟨x, hx, he⟩
  exact ⟨x, ⟨hx, show π x ∈ column a by rw [he]; exact vertical_mem ht⟩,
    by dsimp; rw [he, vertical_height]⟩

namespace Packed

variable [Finite ι] (h : Packed π U A V P)

include h

theorem vertical_only (ha : Fresh a)
    (hx : x ∈ hits π a (frontier (solid π V P))) (l : Axis)
    (hl : (occupy π V P x).uses l) : l = 2 :=
  ha.vertical h.orthogonal hx.2 ((h.boundary x).locus h.sheet hl)

theorem over (ha : Fresh a)
    (hx : x ∈ hits π a (frontier (solid π V P))) :
    x ∈ locus π (frontier (solid π V P)) 2 := by
  obtain ⟨l, hl, -⟩ := ((h.boundary x).here.mp hx.1).free
  exact h.vertical_only ha hx l hl ▸ (h.boundary x).locus h.sheet hl

theorem above (ha : Fresh a)
    (hx : x ∈ hits π a (frontier (solid π V P))) : a 2 < π x 2 :=
  lt_of_le_of_ne (show π x ∈ column a from hx.2).2 fun he ↦
    ha 2 (he.symm ▸ h.orthogonal.level (h.over ha hx))

theorem unique (ha : Fresh a)
    (hx : x ∈ hits π a (frontier (solid π V P)))
    (hy : y ∈ hits π a (frontier (solid π V P))) (he : π x 2 = π y 2) : x = y := by
  apply h.injective 2 (h.over ha hx) (h.over ha hy)
  exact (vertical_eq hx.2).symm.trans ((congrArg (vertical a) he).trans (vertical_eq hy.2))

theorem finite_hits (ha : Fresh a) :
    (hits π a (frontier (solid π V P))).Finite :=
  Finite.of_injOn (f := fun x ↦ π x 2)
    (t := levels π (frontier (solid π V P)) 2) (fun _ hx ↦ ⟨_, h.over ha hx, rfl⟩)
    (fun _ hx _ hy ↦ h.unique ha hx hy) (h.orthogonal.finite_levels h.sheet 2)

theorem load_jump (ha : Fresh a) (ht : a 2 ≤ t) :
    Jump (fun v ↦ loadAt π (solid π V P) (vertical a v)) t
      (t ∈ heights π a (frontier (solid π V P))) := by
  rw [mem_heights ht]
  have hv := (continuous_vertical a).continuousAt (x := t)
  by_cases he : ∃ x ∈ frontier (solid π V P), π x = vertical a t
  · obtain ⟨x, hx, hx'⟩ := he
    have hh : x ∈ hits π a (frontier (solid π V P)) :=
      ⟨hx, show π x ∈ column a by rw [hx']; exact vertical_mem ht⟩
    have hu (y) (hy : y ∈ frontier (solid π V P)) (he : π y = π x) : y = x :=
      h.unique ha ⟨hy, show π y ∈ column a by rw [he]; exact hh.2⟩ hh (congrFun he 2)
    obtain ⟨b, hb⟩ := h.sheet.load_model h.compact (h.model x) hu
    rw [hx'] at hb
    exact (((h.inc x).jump ((h.boundary x).here.mp hx) (h.vertical_only ha hh) a t
      ⟨x, hx, hx'⟩).add b).congr (hv.eventually hb)
  refine Jump.flat (hv.eventually (h.sheet.constant_load h.compact ?_)) he
  exact fun x hx ↦ by_contra fun hn ↦ he ⟨x, ⟨subset_closure hx.1, hn⟩, hx.2⟩

end Packed

end TopologyByExample.FixedPointIndex.Cubical
