/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.FreeLift

/-!
# Descent of linear maps on free chains

Invariant linear maps depend only on the sums of coefficients in
each orbit. A twisted equivariant map followed by projection to
orbit chains is such a map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

variable {G S T : Type} [Group G] [MulAction G S] [MulAction G T]

theorem descend_shift (g : G) (z : Ch S) : descend G (shift g z) = descend G z := by
  have e : (descend G).comp (shift g) = descend G (S := S) := by
    apply on_atoms
    intro x
    rw [LinearMap.comp_apply, shift_atom, descend, push_atom, push_atom,
      (orbitOf_eq G _ x).mpr ⟨g, rfl⟩]
  exact DFunLike.congr_fun e z

theorem invariant_zero {M : Type} [AddCommGroup M] (l : Ch S →ₗ[ℤ] M)
    (h : ∀ (g : G) z, l (shift g z) = l z) {z : Ch S} (hz : descend G z = 0) :
    l z = 0 := by
  let L := lin fun q : Orbits G S ↦ l (atom q.out)
  have he : L.comp (descend G) = l := by
    apply on_atoms
    intro s
    obtain ⟨g, hg⟩ := (orbitOf_eq G (orbitOf G s).out s).mp (Quotient.out_eq _)
    unfold L
    rw [LinearMap.comp_apply, descend, push_atom, lin_atom, ← hg, ← shift_atom, h]
  rw [← he, LinearMap.comp_apply, hz, map_zero]

theorem Twists.zero {a : G ≃* G} {F : Ch S →ₗ[ℤ] Ch T} (h : Twists a F)
    {z : Ch S} (hz : descend G z = 0) : descend G (F z) = 0 :=
  invariant_zero ((descend G).comp F) (fun g w ↦ by
    rw [LinearMap.comp_apply, h, descend_shift, LinearMap.comp_apply]) hz

theorem Twists.eq {a : G ≃* G} {F : Ch S →ₗ[ℤ] Ch T} (h : Twists a F)
    {z w : Ch S} (hz : descend G z = descend G w) : descend G (F z) = descend G (F w) := by
  rw [← sub_eq_zero, ← map_sub] at hz
  simpa only [map_sub, sub_eq_zero] using h.zero hz

end TopologyByExample.TriangleGroups.Dual
