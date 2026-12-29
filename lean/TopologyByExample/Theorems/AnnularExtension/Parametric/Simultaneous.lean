/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnnularExtension.Parametric.Rescale
import TopologyByExample.Theorems.AnnularExtension.PatchImage
import Mathlib.Tactic.Linarith

/-!
# Simultaneous filling with a parameter

Each open ball uses a single formula varying continuously with the
parameter. Outside the union of these balls the uniform width of the
collars gives a neighbourhood on which the exterior formula suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.CollarFill

variable {T : Type*} [TopologicalSpace T] {V : Type*} [NormedAddCommGroup V]
    {h : T → OpenPartialHomeomorph V V} {C : Set V} {r : ℝ}

private theorem continuous_merge (p : ∀ t : T, Patches C r (h t))
    (hv : Varies h {x | ∀ c ∈ C, r < dist x c})
    (hc : ∀ c : C, Varies (fun t ↦ (p t).chart c) (ball c.val (10 * r))) :
    Continuous fun z : T × V ↦ (p z.1).merge z.2 := by
  apply continuous_iff_continuousAt.mpr
  rintro ⟨t, x⟩
  by_cases hn : ∃ c : C, dist x c < 10 * r
  · obtain ⟨c, hd⟩ := hn
    refine (hc c t x (mem_ball.mpr hd)).congr ?_
    filter_upwards [(continuousAt_snd (p := (t, x))).preimage_mem_nhds
      (isOpen_ball.mem_nhds (mem_ball.mpr hd))] with z hz
    exact ((p z.1).merge_near (mem_ball.mp hz)).symm
  · push Not at hn
    have hr := (p t).pos
    refine (hv t x (fun c hm ↦ by linarith [hn ⟨c, hm⟩])).congr ?_
    filter_upwards [(continuousAt_snd (p := (t, x))).preimage_mem_nhds
      (ball_mem_nhds x hr)] with z hz
    have hd : dist z.2 x < r := mem_ball.mp hz
    exact ((p z.1).merge_far fun c ↦ by linarith [hn c, dist_triangle_left x c.val z.2]).symm

variable [NormedSpace ℝ V] [ProperSpace V] [T2Space T] [CompactSpace T]

/-- Fill all separated holes with a uniform displacement bound. -/
theorem fill_many (hr : 0 < r) (hC : C.Pairwise fun c d ↦ 20 * r ≤ dist c d)
    (hh : ∀ t x, (∀ c ∈ C, r < dist x c) → x ∈ (h t).source ∧ dist (h t x) x < r / 40)
    (hv : Varies h {x | ∀ c ∈ C, r < dist x c}) :
    ∃ H : T → V ≃ₜ V, (Continuous fun z : T × V ↦ H z.1 z.2) ∧
      (∀ t c, c ∈ C → H t c = c) ∧
      (∀ t x, (∀ c ∈ C, 6 * r ≤ dist x c) → H t x = h t x) ∧
      ∀ t x, dist (H t x) x < 15 * r := by
  have far (c : C) (x : V) (hl : r < dist x c) (hu : dist x c < 10 * r) :
      ∀ d ∈ C, r < dist x d := by
    intro d hd
    by_cases he : c.val = d
    · exact he ▸ hl
    · linarith [hC c.property hd he, dist_triangle_left c.val d x]
  choose chart hc hs using fun c : C ↦ fill_one c.val hr
    (fun t x hl hu ↦ hh t x (far c x hl hu)) (fun t x hx ↦ hv t x (far c x hx.1 hx.2))
  let p (t : T) : Patches C r (h t) :=
    { pos := hr
      sep := fun c d hne ↦ hC c.property d.property (fun he ↦ hne (Subtype.ext he))
      small := fun x hx ↦ by
        obtain ⟨hm, hd⟩ := hh t x (fun c h ↦ hx ⟨c, h⟩)
        exact ⟨hm, by linarith⟩
      chart := fun c ↦ chart c t
      source := fun c ↦ (hs c t).1
      fixed := fun c ↦ (hs c t).2.1
      collar := fun c ↦ (hs c t).2.2.1
      into := fun c ↦ (hs c t).2.2.2 }
  choose H he using fun t ↦ homeomorph_of_bounded
    (p t).injective (p t).map_nhds (p t).bounded
  exact ⟨H, (continuous_merge p hv hc).congr (fun z ↦ (he _ _).symm),
    fun t c hc ↦ (he t c).trans ((p t).merge_center ⟨c, hc⟩),
    fun t x hx ↦ (he t x).trans ((p t).merge_far fun c ↦ hx c c.property),
    fun t x ↦ by rw [he]; exact (p t).bounded x⟩

end TopologyByExample.FixedPointIndex.CollarFill
