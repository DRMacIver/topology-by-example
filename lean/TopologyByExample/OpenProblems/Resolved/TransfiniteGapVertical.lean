/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapTest
import Mathlib.Tactic

/-!
# Comparing primitives along one joining edge

The difference between a primitive on a cylinder and its restriction to
the bottom, extended constantly in time, is closed. The prism identity
gives the correction at the top.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Gap

namespace Lists
open Filter Topology Set
open scoped unitInterval

variable {X : Type} [TopologicalSpace X]

/-- Compare the horizontal values of a primitive on the two ends. -/
theorem vertical [CompactSpace X] (a : Two X) (b : X × I → X × I → Bit)
    (hb : ∀ p, ∀ᶠ U in (𝓝 p).smallSets, PrimitiveOn (pull Prod.fst a) b U) :
    ∃ D : X → Bit, ∀ p, ∀ᶠ U in (𝓝 p).smallSets,
      ∀ x ∈ U, ∀ y ∈ U, b (x, 0) (y, 0) + b (x, 1) (y, 1) = D x + D y := by
  let r : X × I → X × I := fun x ↦ (x.1, 0)
  let c := edgeCo b
  let z := c + pre r c
  have hc : Away (embed (pull Prod.fst a) + d c) univ :=
    fixed_embed (fun p _ ↦ hb p)
  have hd : Away (d z) univ := by
    have h := hc.add (hc.pre (f := r) (continuous_fst.prodMk continuous_const) (mapsTo_univ _ _))
    have e : pre r (embed (pull Prod.fst a)) = embed (pull Prod.fst a) := by
      funext w
      match w with
      | [] | [_] | [_, _] | [_, _, _] | _ :: _ :: _ :: _ :: _ => rfl
    convert h using 1
    unfold z
    rw [d_add, d_pre]
    change _ = _ + (pre r (embed (pull Prod.fst a)) + pre r (d c))
    rw [e]
    funext l
    simp only [Pi.add_apply]
    grind only
  have e : pre (atTime 0) z = 0 := by
    funext w
    simp only [pre, z, Pi.add_apply, List.map_map]
    have he : r ∘ atTime 0 = atTime (X := X) 0 := rfl
    rw [he, Pi.zero_apply]
    exact (show ∀ t : Bit, t + t = 0 by decide) _
  have he : Trivial (pre (atTime 0) z) ∅ := e.symm ▸ (away_zero univ).trivial ∅
  obtain ⟨t, _, ht⟩ := ends isCompact_empty (a := z) (by simp [Away]) hd he
  refine ⟨fun x ↦ t [x], fun p ↦ ?_⟩
  obtain ⟨U, hu, hU⟩ := ht p (mem_univ _)
  filter_upwards [eventually_smallSets_subset.mpr hu] with V hv x hx y hy
  have h := hU [x, y] (by simp [In, hv hx, hv hy])
  simp only [z, pre, r, c, atTime, Pi.add_apply, List.map_cons, List.map_nil, edgeCo, d] at h
  grind only

end Lists
end TopologyByExample.OpenProblems.Resolved.Gap
