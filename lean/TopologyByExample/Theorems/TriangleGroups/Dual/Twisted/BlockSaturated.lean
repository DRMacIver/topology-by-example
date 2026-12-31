/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Middle
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Outer
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cancellation in the total complex

Eliminate the components in increasing surface degree. Each
subtraction preserves the condition that a nonzero multiple of
the chain bounds. The only horizontal coefficients needed are
the integers and first homology of the surface.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open OrbitLefschetz Dual.Extension

variable {G : Type} [Group G] {t : Signature} (R : Resolution G) (r : G →* t.D)
  (L : Surface t) [∀ n, Finite (Orbits G (H R n))]

theorem border_saturated (h₀ : ∀ j, Saturated (differential R (1 : Rep G ℤ) j))
    (h₁ : ∀ j, Saturated (differential R (L.action.comp r) j)) (n) :
    Saturated (border R r L (n + 1)) := by
  have p := shift_saturated R r (1 : Rep t.D ℤ) h₀
  have q := shift_saturated R r L.action h₁
  intro m hm x y he
  let d := border R r L (n + 1)
  obtain ⟨u, hu⟩ := eliminate_vertices R r L _ (p _) hm he
  have he' : d (y - m • u) = m • (x - d u) := by rw [map_sub, map_smul, smul_sub, he]
  have hz : (x - d u).1 = 0 := sub_eq_zero.mpr hu.symm
  obtain ⟨v, hv, hw⟩ := eliminate_edges R r L n (q _) hm he' hz
  have he'' : d (y - m • u - m • v) = m • (x - d u - d v) := by
    rw [map_sub, map_smul, smul_sub, he']
  have h0 : (x - d u - d v).1 = 0 := sub_eq_zero.mpr (hz.trans hv.symm)
  have h1 : (x - d u - d v).2.1 = 0 := sub_eq_zero.mpr hw.symm
  obtain ⟨w, hw⟩ := eliminate_chambers R r L n (p _) hm he'' h0 h1
  refine ⟨w + v + u, ?_⟩
  change d _ = x
  rw [map_add, map_add, hw, sub_add_cancel, sub_add_cancel]

assert_standard_axioms border_saturated

end TopologyByExample.TriangleGroups.Dual.Twisted
