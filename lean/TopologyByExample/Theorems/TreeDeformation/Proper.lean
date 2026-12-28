/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TreeDeformation.Region
public import TopologyByExample.Theorems.TreeDeformation.Backward
import Mathlib.Tactic.Linarith

/-!
# Choosing a proper trapping region

Enter a controlled open patch from an outside point a full step from its
centre. Use the incoming continuum to choose the cut and to normalize the
potentials. The point of entry belongs to the trapping region while the
outside point cannot belong.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.TreeDeformation

namespace Motion

variable {X : Type*} [MetricSpace X] [CompactSpace X] {M : Motion X} {S : Set X}

/-- A minimal stable set would have a proper nonempty intersection with some
trapping region. -/
lemma proper_trap (h : Split X) (hs : Minimal M.Stable S) :
    ∃ C : M.Cut S, (S ∩ C.trap).Nonempty ∧ ¬S ⊆ C.trap := by
  obtain ⟨P⟩ := M.exists_patch hs.prop.1 hs.prop.2.1
  obtain ⟨u, hu, hu'⟩ := M.full_step P.p
  let y := M.γ P.p u
  have hy : y ∈ S := hs.prop.2.2 P.p P.mem u hu (M.mem_before _ _)
  have hyd : dist y P.p = 5 * M.δ := hu'
  have hyo : y ∉ P.O := by
    intro h
    linarith [P.near y h, M.pos]
  obtain ⟨z, ⟨hz, hzo⟩, Y, hc, hp, hyy, hzy, hi⟩ :=
    incoming h hs P.isOpen ⟨P.p, P.mem, P.centre⟩ hy hyo
  have hfz : M.f z ∉ P.O := by
    intro hf
    linarith [M.apart z, P.near z hzo, P.near _ hf, dist_triangle_right z (M.f z) P.p, M.pos]
  obtain ⟨U, ho, hfu, hd, he⟩ := cut_of_incoming h P.isOpen hzo hfz hc hp hzy hi
  have hsub : Y ⊆ Uᶜ := fun x hx hxu => Set.disjoint_left.mp hd (subset_closure hxu) hx
  have hnear : ∀ x ∈ Uᶜ ∩ closure U, dist x P.p < M.δ := fun x hx => P.near _ (he hx)
  obtain ⟨L, hL⟩ := exists_levels h ho M.cont z
    (fun x hx => image_off hnear (by linarith [hnear x hx, M.pos]))
  let C : M.Cut S := ⟨P.p, U, ho, L, hnear,
    fun _ hx hx' => P.confinement h ho he hx (he hx')⟩
  have hz' : C.special z :=
    ⟨⟨hsub hzy, hL⟩, P.confinement h ho he hz hzo hfu, subset_closure hfu⟩
  refine ⟨C, ⟨z, hz, Or.inr (Or.inr hz')⟩, fun hs' => ?_⟩
  have hy' : C.L.a y = 0 :=
    (integer_constant hp (L.out_cont.mono hsub) hyy hzy).trans hL
  rcases hs' hy with h₁ | h₂ | h₃
  · exact h₁.2.ne hy'
  · exact Set.disjoint_left.mp hd h₂.1 hyy
  · have hsmall : dist y P.p ≤ 2 * M.δ := C.special_near h₃
    linarith [M.pos]

end Motion

end TopologyByExample.TreeDeformation
