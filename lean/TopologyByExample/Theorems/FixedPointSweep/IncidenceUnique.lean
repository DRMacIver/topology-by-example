/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.IncidenceCollar

/-!
# Uniqueness of the primal and dual coordinates

If the interpolated point lies outside the inner rectangle then its
radius determines the collar weight and its projection determines
a pair in a smaller face. This gives uniqueness by induction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Tiling

variable {m : ℕ} {P : Tiling m} {A B C : Panel m} {x : V m}

variable {t : ℝ} {u v w z : V m}

theorem inner (h : (x, z) ∈ P.incidence) (hb : B ∈ P.faces) (ht : t ∈ Ioo (0 : ℝ) 1)
    (hu : u ∈ B.region) (he : mix t x z = mix t u B.ctr) : z = B.ctr := by
  have hy : mix t x z ∈ B.region := he.symm ▸ Panel.mix_mem ⟨ht.1.le, ht.2.le⟩ hu B.ctr_mem
  by_contra hn
  obtain ⟨C, hc, w, _, r, hr, hw, hz⟩ := mix_split h hb ht hy hn
  rw [hz, mix_collar ht hr] at he
  have hb' := (proper hc.1 hb hc.2.1 hc.2.2).2 _ hw
  exact hr.1.not_ge (Panel.radial_lt hu hb' ht.1.le (ht.1.trans hr.1) he.symm)

theorem mix_unique {B : Panel m} {x z u v : V m} {t : ℝ}
    (hb : B ∈ P.faces) (ht : t ∈ Ioo (0 : ℝ) 1)
    (ha : (x, z) ∈ P.incidence) (hc : (u, v) ∈ P.incidence)
    (hy : mix t x z ∈ B.region) (he : mix t x z = mix t u v) : x = u ∧ z = v := by
  have hy' : mix t u v ∈ B.region := he ▸ hy
  suffices x = u from ⟨this, mix_right ht.2.ne (this ▸ he : mix t u z = mix t u v)⟩
  by_cases hz : z = B.ctr
  · rw [hz] at he
    rw [inner hc hb ht (pair_inside ha hb ht hy).1 he.symm] at he
    exact mix_left ht.1.ne' he
  by_cases hv : v = B.ctr
  · rw [hv] at he
    exact (hz (inner ha hb ht (pair_inside hc hb ht hy').1 he)).elim
  obtain ⟨C, hC, w, hw, r, hr, hwr, ez⟩ := mix_split ha hb ht hy hz
  obtain ⟨D, hD, a, hA, s, hs, has, ev⟩ := mix_split hc hb ht hy' hv
  rw [ez, ev, mix_collar ht hr, mix_collar ht hs] at he
  obtain ⟨rfl, he'⟩ := Panel.radial_unique (hC.2.1 hwr) (hD.2.1 has)
    ((proper hC.1 hb hC.2.1 hC.2.2).2 _ hwr) ((proper hD.1 hb hD.2.1 hD.2.2).2 _ has)
    (ht.1.trans hr.1) (ht.1.trans hs.1) he
  exact (mix_unique hC.1 (collar_ratio ht.1 hr) hw hA hwr he').1
termination_by B.dim
decreasing_by exact smaller_dim hb hC

end Tiling

end TopologyByExample.FixedPointIndex.Sweep
