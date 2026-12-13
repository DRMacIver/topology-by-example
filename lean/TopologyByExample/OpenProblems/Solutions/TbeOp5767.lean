/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ

/-!
# TBE-OP-5767: the telophase space has the homeomorphism fixed-point property

We prove `FrontierMined.PartialMatchTelophaseHasHomeomorphismFixedPointProperty`: every
homeomorphism of the telophase space (the unit interval with its right endpoint doubled) has a
fixed point, namely the left endpoint `0`.

The two right endpoints are the only pair of distinct points that cannot be separated by disjoint
neighbourhoods (any other two points have distinct images under the continuous projection to the
unit interval), so a homeomorphism `h` permutes them. Say `h` sends the right endpoint of the
first copy of the interval to the right endpoint of copy `j`. Then `h` maps the first copy of the
interval onto copy `j`, and reading it in coordinates gives a homeomorphism of `[0, 1]` fixing `1`.
Such a homeomorphism is increasing, so it fixes `0`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5767

open TopologyByExample TopologyByExample.OpenProblems Topology Filter Set WithOrigins

/-- Two distinct points of the telophase space that cannot be separated by disjoint
neighbourhoods are right endpoints. -/
private theorem eq_origin_of_neBot {q r : Telophase} (hqr : q ≠ r) (h : (𝓝 q ⊓ 𝓝 r).NeBot) :
    ∃ i, q = origin i := by
  obtain ⟨x, i, rfl⟩ := exists_mk q
  obtain ⟨y, j, rfl⟩ := exists_mk r
  have hxy : x = y := by
    by_contra hne
    have hmap : (map proj (𝓝 (mk x i : Telophase) ⊓ 𝓝 (mk y j))).NeBot := h.map _
    have hle : map proj (𝓝 (mk x i : Telophase) ⊓ 𝓝 (mk y j)) ≤ 𝓝 x ⊓ 𝓝 y :=
      (((continuous_proj.tendsto (mk x i : Telophase)).mono_left
        (inf_le_left (b := 𝓝 (mk y j : Telophase)))).inf
        ((continuous_proj.tendsto (mk y j : Telophase)).mono_left
          (inf_le_right (a := 𝓝 (mk x i : Telophase))))).mono_left (by rw [inf_idem])
    exact hmap.ne (le_bot_iff.1 (hle.trans (disjoint_nhds_nhds.2 hne).le_bot))
  subst hxy
  by_cases hx : x = 1
  · exact ⟨i, by rw [hx]; rfl⟩
  · exact (hqr (mk_eq_mk_of_ne hx i j)).elim

/-- The two right endpoints cannot be separated by disjoint neighbourhoods. -/
private theorem neBot_origin (i j : Bool) :
    (𝓝 (origin i : Telophase) ⊓ 𝓝 (origin j)).NeBot :=
  inf_neBot_iff.2 fun _ hU _ hV ↦ (exists_mk_mem_inter hU hV).elim fun _ h ↦ ⟨_, h.2⟩

/-- A homeomorphism sends right endpoints to right endpoints. -/
private theorem homeomorph_origin (h : Telophase ≃ₜ Telophase) (i : Bool) :
    ∃ j, h (origin i) = origin j := by
  have hne : h (origin i) ≠ h (origin (!i)) :=
    h.injective.ne (origin_injective.ne (by cases i <;> decide))
  refine eq_origin_of_neBot hne ?_
  rw [← h.map_nhds_eq, ← h.map_nhds_eq, ← map_inf h.injective]
  exact (neBot_origin i (!i)).map _

/-- TBE-OP-5767 holds: every homeomorphism of the telophase space fixes the left endpoint. -/
theorem proved : FrontierMined.PartialMatchTelophaseHasHomeomorphismFixedPointProperty := by
  refine ⟨fun h ↦ ⟨mk 0 false, ?_⟩⟩
  obtain ⟨j, hj⟩ := homeomorph_origin h false
  obtain ⟨k, hk⟩ := homeomorph_origin h true
  have hkj : k = !j := by
    have : origin k ≠ (origin j : Telophase) := by
      rw [← hk, ← hj]
      exact h.injective.ne (origin_injective.ne (by decide))
    cases j <;> cases k <;> simp_all
  subst hkj
  -- points of the first copy go to copy `j`
  have hrange : ∀ x : unitInterval, h (mk x false) ∈ range (chart j) := by
    intro x
    rw [range_chart]
    intro l hl
    have hl' : h (mk x false) ≠ h (origin true) := h.injective.ne fun hx ↦ by
      have : (origin true : Telophase) ∈ range (chart false) := ⟨x, hx⟩
      exact absurd (origin_mem_range_chart_iff.1 this) (by decide)
    rw [hk, hl] at hl'
    cases j <;> cases l <;> simp_all
  have hproj : ∀ x, mk (proj (h (mk x false))) j = h (mk x false) := fun x ↦ by
    obtain ⟨y, hy⟩ := hrange x
    rw [← hy]
    rfl
  let g : unitInterval → unitInterval := fun x ↦ proj (h (mk x false))
  have hgc : Continuous g :=
    continuous_proj.comp (h.continuous.comp (continuous_chart false))
  have hgi : Function.Injective g := fun x y hxy ↦ by
    have := congrArg (fun z ↦ (mk z j : Telophase)) hxy
    simp only [g, hproj] at this
    exact chart_injective false (h.injective this)
  have hg1 : g ⊤ = ⊤ := by
    change proj (h (origin false)) = 1
    rw [hj]
    rfl
  have hmono : StrictMono g := hgc.strictMono_of_inj_boundedOrder (by rw [hg1]; exact le_top) hgi
  -- some point of the first copy goes to `mk 0 j`
  obtain ⟨y, hy⟩ : ∃ y, g y = 0 := by
    have hpre : h.symm (mk 0 j) ∈ range (chart false) := by
      rw [range_chart]
      intro l hl
      have : mk 0 j = h (origin l) := by rw [← hl]; simp
      cases l
      · rfl
      · rw [hk] at this
        exact absurd (mk_eq_mk_iff.1 this).1 (by simp)
    obtain ⟨y, hy⟩ := hpre
    refine ⟨y, ?_⟩
    change proj (h (mk y false)) = 0
    rw [show (mk y false : Telophase) = h.symm (mk 0 j) from hy]
    simp
  have hg0 : g 0 = 0 := le_antisymm ((hmono.monotone (bot_le (a := y))).trans_eq hy) bot_le
  rw [← hproj, show proj (h (mk 0 false)) = 0 from hg0]
  exact mk_eq_mk_of_ne (by simp) j false

end TopologyByExample.OpenProblems.Solutions.TbeOp5767
