/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TreeDeformation.Region
import Mathlib.Tactic.Linarith

/-!
# Short steps preserve the closed region

The two potentials, corrected by the common jump, give a constant integer
on each step. At level zero the image of the whole step is on the inner side.
If the step returns to the outer side the short-arc bound propagates from its
start or from a crossing point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.TreeDeformation

open scoped unitInterval

namespace Motion.Cut

variable {X : Type*} [MetricSpace X] {M : Motion X} {S : Set X}
    (C : M.Cut S) {x : X} {t : I}

/-- The jump on the boundary is constant throughout a step. -/
private lemma step_jump (ht : M.Short x t) {y : X} (hy : y ∈ M.before x t)
    (he : y ∈ C.Uᶜ ∩ closure C.U) [Decidable (M.f '' M.before x t ⊆ C.U)] :
    C.L.a y - C.L.b y = if M.f '' M.before x t ⊆ C.U then 1 else 0 := by
  split
  · rename_i h
    exact C.L.up y he (h (mem_image_of_mem _ hy))
  · rename_i h
    exact C.L.same y he fun hf => h (C.one_side ht hy (by linarith [C.near y he, M.pos]) hf)

/-- The endpoint of a step cannot leave the region. -/
lemma endpoint (h : Split X) (hx : x ∈ C.trap) (ht : M.Short x t)
    (hs : M.before x t ⊆ S) : M.γ x t ∈ C.trap := by
  classical
  let J := M.before x t
  let k : ℤ := if M.f '' J ⊆ C.U then 1 else 0
  have hk : 0 ≤ k ∧ k ≤ 1 := by unfold k; split <;> decide
  have hxj := M.start_before x t
  have hwj := M.mem_before x t
  obtain ⟨v, ha, hb⟩ := C.L.constant C.open_inner (M.before_compact x t).isClosed
    (M.before_preconnected x t) ⟨x, hxj⟩ k (fun _ hy he => C.step_jump ht hy he)
  have hv : v < 0 ∨
      (v = 0 ∧ k = 1 ∧ M.f '' J ⊆ C.U ∧ (C.special x ∨ x ∈ closure C.U)) := by
    rcases hx with ⟨hu, hneg⟩ | ⟨hu, hneg⟩ | hsp
    · exact Or.inl ((ha x hxj hu) ▸ hneg)
    · have hb' := hb x hxj hu
      by_cases he : M.f '' J ⊆ C.U
      · by_cases hv' : v < 0
        · exact Or.inl hv'
        exact Or.inr ⟨by omega, by omega, he, Or.inr hu⟩
      · have hk' : k = 0 := by simp [k, he]
        exact Or.inl (by omega)
    · have he : M.f '' J ⊆ C.U :=
        C.one_side ht hxj (C.special_near hsp) (C.image_inside hsp)
      exact Or.inr ⟨(ha x hxj hsp.1.1).symm.trans hsp.1.2,
        by simp [k, he], he, Or.inl hsp⟩
  let w := M.γ x t
  by_cases hwu : w ∈ closure C.U
  · right
    left
    have hb' := hb w hwj hwu
    refine ⟨hwu, ?_⟩
    change C.L.b w < 0
    rcases hv with hneg | ⟨h₁, h₂, -⟩ <;> omega
  have hw : w ∉ C.U := fun h => hwu (subset_closure h)
  have ha' := ha w hwj hw
  rcases hv with hneg | ⟨hzero, -, hfj, hx'⟩
  · exact Or.inl ⟨hw, ha'.trans_lt hneg⟩
  have hpoint : ∃ p ∈ M.before x t, M.arc p ⊆ M.region C.p C.U := by
    rcases hx' with hx' | hx'
    · exact ⟨x, hxj, hx'.2.1⟩
    have he : ∃ p ∈ J, p ∈ C.Uᶜ ∩ closure C.U := by
      by_cases hu : x ∈ C.U
      · exact cross (M.before_preconnected x t) C.open_inner hxj hwj hu hw
      exact ⟨x, hxj, hu, hx'⟩
    obtain ⟨p, hp, hp'⟩ := he
    exact ⟨p, hp, C.bound p (hs hp) hp' (hfj (mem_image_of_mem _ hp))⟩
  exact Or.inr (Or.inr ⟨⟨hw, ha'.trans hzero⟩,
    M.propagate h hpoint (fun _ hy => Or.inl (subset_closure (hfj hy))),
    subset_closure (hfj (mem_image_of_mem _ hwj))⟩)

/-- Intersecting a stable set with the trapping region preserves stability
provided the intersection is nonempty. -/
lemma stable [CompactSpace X] (h : Split X) (hs : M.Stable S)
    (hne : (S ∩ C.trap).Nonempty) : M.Stable (S ∩ C.trap) := by
  refine ⟨hs.1.inter (C.trap_closed h), hne, ?_⟩
  rintro y ⟨hy, hy'⟩ u hu _ ⟨v, hv, rfl⟩
  have ht := hu.mono hv
  have hj := hs.2.2 y hy v ht
  exact ⟨hj (M.mem_before _ _), C.endpoint h hy' ht hj⟩

end Motion.Cut

end TopologyByExample.TreeDeformation
