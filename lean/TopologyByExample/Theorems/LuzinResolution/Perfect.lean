/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Density
public import TopologyByExample.Theorems.CountableSpread
import Mathlib.Topology.Separation.GDelta
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Perfect normality and failure of countable spread in the square

Every closed set is determined by the projected point and a countable
set of exceptional coordinates. In the square, by contrast, one can
isolate a pair of points at every site.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

variable {E : Set ℝ}

/-- Choose the exceptional coordinates on which a closed set can
contain just part of a fibre. -/
theorem Thin.perfect (h : Thin E) : PerfectlyNormalSpace (Space E) := by
  refine { toNormalSpace := inferInstance, closed_gdelta := ?_ }
  intro K hk
  let D := sites K \ interiorSites (sites K)
  have : Countable D := (h (sites K)).to_subtype
  let g (p : Space E) : Box × (D → ℝ) := (base p, fun x ↦ z x.val p)
  have hg : Continuous g := continuous_base.prodMk (continuous_pi fun _ ↦ continuous_z _)
  have he : g ⁻¹' (g '' K) = K := by
    refine Subset.antisymm ?_ (subset_preimage_image _ _)
    rintro p ⟨q, hq, he⟩
    have hb : base q = base p := congrArg (fun a : Box × (D → ℝ) ↦ a.1) he
    by_cases hin : ∃ x, Over q x ∧ x ∈ interiorSites (sites K)
    · obtain ⟨x, hx, hi⟩ := hin
      have hp : Over p x :=
        ⟨(congrArg Prod.fst hb).symm.trans hx.1,
          (congrArg (fun b ↦ b.2.2) hb).symm.trans hx.2⟩
      exact hp.mem_of_closed hk hi
    suffices q = p from this ▸ hq
    refine point_eq hb fun x ↦ ?_
    by_cases hx : Over q x
    · let a : D := ⟨x, ⟨q, hq, hx⟩, fun hi ↦ hin ⟨x, hx, hi⟩⟩
      exact congrFun (congrArg Prod.snd he) a
    exact determined hb hx
  exact he ▸ (hk.isCompact.image hg).isClosed.isGδ.preimage hg

/-- In the square a pair from one fibre is isolated among the
chosen pairs just by asking its coordinate to differ. -/
theorem not_spread_square (hb : ∀ x ∈ E, |x| ≤ 1) (he : ¬E.Countable) :
    ¬CountableSpread (Space E × Space E) := by
  intro h
  choose p hp using fun x : E ↦ exists_over x (hb _ x.property)
  choose a ha ha' using fun x ↦ (hp x).exists_value 0 (by simp)
  choose b hb hb' using fun x ↦ (hp x).exists_value 1 (by simp)
  let U (x : E) := {q : Space E × Space E | z x q.1 ≠ z x q.2}
  have ho (x) : IsOpen (U x) :=
    isOpen_ne_fun ((continuous_z x).comp continuous_fst)
      ((continuous_z x).comp continuous_snd)
  apply he
  refine countable_coe_iff.mp (CountableSpread.countable_index
    (fun x ↦ (a x, b x)) U ho ?_)
  intro x y
  constructor
  · intro hxy
    by_contra hn
    exact hxy (determined ((ha y).base_eq (hb y)) fun h ↦ hn ((ha y).unique h).symm)
  rintro rfl
  exact fun h ↦ zero_ne_one ((ha' x).symm.trans (h.trans (hb' x)))

end TopologyByExample.LuzinResolution
