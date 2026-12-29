/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointIsotopy
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Isotopies on compact Hausdorff spaces

Joint continuity of a family of bijections on a compact Hausdorff space
also gives joint continuity of the inverses. This lets us glue motions
defined on closed subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.FixedPointIndex.Isotopy

open scoped unitInterval

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- On a compact Hausdorff space it suffices to check the forward maps. -/
def ofCompact (f : I → X → X) (hc : Continuous fun p : I × X ↦ f p.1 p.2)
    (h₀ : ∀ x, f 0 x = x) (hb : ∀ t, Bijective (f t)) : Isotopy X := by
  let g : I × X → I × X := fun p ↦ (p.1, f p.1 p.2)
  have hg : Bijective g := by
    constructor
    · rintro ⟨t, x⟩ ⟨u, y⟩ h
      obtain rfl : t = u := congrArg Prod.fst h
      exact Prod.ext rfl ((hb t).injective (congrArg Prod.snd h))
    · rintro ⟨t, x⟩
      obtain ⟨y, hy⟩ := (hb t).surjective x
      exact ⟨(t, y), Prod.ext rfl hy⟩
  let e : I × X ≃ₜ I × X := Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective g hg) (continuous_fst.prodMk hc)
  let k : I → X ≃ₜ X := fun t ↦ Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective (f t) (hb t)) (hc.comp (continuous_const.prodMk continuous_id))
  refine ⟨k, h₀, hc, (continuous_snd.comp e.symm.continuous).congr fun p ↦ ?_⟩
  have h : e.symm p = (p.1, (k p.1).symm p.2) :=
    e.symm_apply_eq.mpr (Prod.ext rfl ((k p.1).apply_symm_apply p.2).symm)
  exact congrArg Prod.snd h

@[simp]
theorem ofCompact_apply (f : I → X → X) (hc : Continuous fun p : I × X ↦ f p.1 p.2)
    (h₀ : ∀ x, f 0 x = x) (hb : ∀ t, Bijective (f t)) (t : I) (x : X) :
    (ofCompact f hc h₀ hb).map t x = f t x := rfl

end TopologyByExample.FixedPointIndex.Isotopy
