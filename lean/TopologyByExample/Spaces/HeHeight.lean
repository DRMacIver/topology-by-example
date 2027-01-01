/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HeDcpo
public import TopologyByExample.Theorems.PiBases

/-!
# Sequences converging to every point in He's locally compact dcpo

Every nonempty Scott open set contains all points above some height.
Thus this space has a countable π-base. Even a sequence of pairwise
incomparable maximal points can converge to every point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.HeDcpo

open He

/-- Above a sufficiently large height, none of the finitely many
exclusions defining the basic neighbourhood can apply. -/
theorem height_refines {V : Set HeDcpo} (hv : IsOpen V) (hne : V.Nonempty) :
    ∃ n : ℕ, {x : HeDcpo | (n : ℚ) < x.ht} ⊆ V := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨s, F, -, hF⟩ := refine_nhds (hv.mem_nhds hx)
  obtain ⟨m, hm⟩ := (F.finite_toSet.image ht).bddAbove
  obtain ⟨n, hn⟩ := exists_nat_gt (max s m)
  refine ⟨n, fun y hy ↦ hF ⟨((le_max_left _ _).trans_lt hn).trans hy, ?_⟩⟩
  intro z hz hyz
  exact (((le_max_right _ _).trans_lt hn).trans hy).not_ge
    ((ht_mono hyz).trans (hm (mem_image_of_mem ht hz)))

private theorem nonempty_ray (t : ℚ) : {x : HeDcpo | t < x.ht}.Nonempty := by
  obtain ⟨s, hs⟩ := exists_gt t
  obtain ⟨x, hx⟩ := maximal_point s (Classical.arbitrary Rank)
  exact ⟨x, hs.trans_eq hx.height.symm⟩

/-- The upper rays of natural height form a countable π-base. -/
theorem countablePiWeight : CountablePiWeight HeDcpo := by
  let U (n : ℕ) := {x : HeDcpo | (n : ℚ) < x.ht}
  refine ⟨range U, ⟨?_, ?_⟩, countable_range U⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨open_height n, nonempty_ray n⟩
  · intro V hv hne
    obtain ⟨n, hn⟩ := height_refines hv hne
    exact ⟨U n, mem_range_self _, hn⟩

/-- Convergence to every point is exactly escape to infinity in height. -/
theorem universal_iff_height (p : ℕ → HeDcpo) :
    (∀ x, Tendsto p atTop (𝓝 x)) ↔ Tendsto (fun n ↦ (p n).ht) atTop atTop := by
  constructor
  · intro hp
    refine tendsto_atTop.2 fun t ↦ ?_
    obtain ⟨x, hx⟩ := nonempty_ray t
    exact ((hp x).eventually ((open_height t).mem_nhds hx)).mono
      fun _ h ↦ (show t < _ from h).le
  · intro hp x
    refine tendsto_nhds.mpr fun V hv hx ↦ ?_
    obtain ⟨n, hn⟩ := height_refines hv ⟨x, hx⟩
    exact (hp.eventually (eventually_gt_atTop (n : ℚ))).mono fun _ h ↦ hn h

/-- Maximal points of increasing natural height give an unbounded
antichain converging to every point. -/
theorem universal_maximal :
    ∃ p : ℕ → HeDcpo, (∀ n, (p n).ht = n) ∧
      (∀ n y, SpecLE (p n) y → p n = y) ∧
      (∀ i j, SpecLE (p i) (p j) → i = j) ∧
      (∀ x, Tendsto p atTop (𝓝 x)) ∧ ¬ ∃ z, ∀ n, SpecLE (p n) z := by
  choose p hp using fun n : ℕ ↦ maximal_point n (Classical.arbitrary Rank)
  have hmax (n : ℕ) (y : HeDcpo) (h : SpecLE (p n) y) : p n = y :=
    (((hp n).cone y).mp (spec_iff.mp h)).resolve_right (by simp)
  refine ⟨p, fun n ↦ (hp n).height, hmax, ?_, (universal_iff_height p).mpr ?_, ?_⟩
  · intro i j h
    exact Nat.cast_injective (R := ℚ) ((hp i).height.symm.trans
      ((congrArg ht (hmax _ _ h)).trans (hp j).height))
  · exact tendsto_atTop_mono (fun n ↦ (hp n).height.symm.le) tendsto_natCast_atTop_atTop
  · rintro ⟨z, hz⟩
    obtain ⟨n, hn⟩ := exists_nat_gt z.ht
    exact hn.not_ge ((hp n).height.symm.le.trans (ht_mono (spec_iff.mp (hz n))))

end TopologyByExample.HeDcpo
