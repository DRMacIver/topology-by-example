/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.ConeMap

/-!
# A cone on a product with the Hilbert cube

If the base of a variable cube bundle is a cone with precisely its
apex at height zero, the total space is itself a cone. Its directions
are pairs of a direction in the original cone and a point in the
Hilbert cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

namespace ConeMap

variable {K X : Type*} [TopologicalSpace K] [TopologicalSpace X] {v : X}
    {h : X → I}

/-- The apex of the total cone lies over the original apex. -/
def tip (h : X → I) (v : X) : Taper h := Taper.project h (v, 0)

/-- A presentation of the variable cube bundle as a topological cone. -/
def taper (c : ConeMap K v) (hh : Continuous h) (hz : ∀ x, h x = 0 ↔ x = v) :
    ConeMap (K × Q) (tip h v) where
  point z := Taper.project h (c.point (z.1, z.2.1), z.2.2)
  continuous := (Taper.continuous_project hh).comp
    ((c.continuous.comp (continuous_fst.prodMk continuous_snd.fst)).prodMk continuous_snd.snd)
  onto := by
    intro x
    obtain ⟨⟨y, q⟩, rfl⟩ := Taper.project_surjective h x
    obtain ⟨⟨t, k⟩, rfl⟩ := c.onto y
    exact ⟨(t, k, q), rfl⟩
  apex := by
    intro z
    simp only [tip, Taper.project_eq, hz, c.apex, and_iff_left_iff_imp, or_iff_not_imp_left]
    exact fun hz' hn ↦ (hn hz').elim
  unique := by
    rintro ⟨s, k, q⟩ ⟨t, l, r⟩ he hs
    rw [Taper.project_eq] at he
    obtain ⟨hkl, hqr⟩ := he
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (c.unique _ _ hkl hs)
    exact Prod.ext rfl (Prod.ext rfl
      (hqr.resolve_left fun e ↦ hs ((c.apex _).mp ((hz _).mp e))))

end ConeMap

end TopologyByExample.ConeSquare
