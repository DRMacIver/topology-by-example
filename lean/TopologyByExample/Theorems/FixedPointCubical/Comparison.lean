/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Aligned

/-!
# Transport across one grid cell

Inside one open step, a local model is tested by the direction from
a grid vertex. For two consecutive vertices, the signs pointing
towards each other give identical tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {u v : Dir → Prop} {d e : Dir} {i j : Axis}

open Function

variable {h : ℝ} {U : Set X}

theorem Line.shift {r t : ℝ} (hr : Line h r) (ht : Line h t) (hp : 0 < h) :
    (side r t).or (some true) = (side r (t + h)).or (some false) := by
  rcases lt_trichotomy r t with hv | rfl | hv
  · rw [side_pos.mpr hv, side_pos.mpr (show r < t + h by linarith)]
    rfl
  · rw [side_zero.mpr rfl, side_pos.mpr (show r < r + h by linarith)]
    rfl
  rw [side_neg.mpr hv]
  rcases (ht.gap hr hp hv).eq_or_lt with he | he
  · rw [side_zero.mpr he.symm]
    rfl
  rw [side_neg.mpr he]
  rfl

theorem Aligned.eval (ha : Aligned h a u) (hb : Lattice h b) (hp : 0 < h)
    (hc : dist b c < h) : u (refineDir (dir a b) (dir b c)) ↔ u (dir a c) := by
  refine active_congr fun i hi ↦ ?_
  by_cases he : a i = b i
  · rw [refineDir, dir_eq.mpr he]
    change side (b i) (c i) = side (a i) (c i)
    rw [he]
  have hv := (ha i hi).sign (hb i) hp ((dist_pi_lt_iff hp).mp hc i) he
  change (side (a i) (b i)).or (side (b i) (c i)) = side (a i) (c i)
  rw [hv]
  cases hh : side (a i) (b i) with
  | none => exact (he (side_zero.mp hh)).elim
  | some t => rfl

theorem Describes.eval (hm : Describes π S U a u) (hp : Sheet π) (ha : Aligned h a u)
    (hy : y ∈ U) (hz : z ∈ U) (hl : Lattice h (π y)) (ht : 0 < h)
    (hc : dist (π y) (π z) < h) : figure π S y (dir (π y) (π z)) ↔ z ∈ S := by
  rw [(hm y hy).test hp, (hm z hz).here, refine_center]
  exact ha.eval hl ht hc

theorem Aligned.shift (ha : Aligned h a u) (hb : Lattice h b) (hp : 0 < h)
    (hc : c i = b i + h) (he : ∀ j, j ≠ i → b j = c j) (hd : d i = some true) :
    u (refineDir (dir a b) d) ↔ u (refineDir (dir a c) (update d i (some false))) := by
  refine active_congr fun j hj ↦ ?_
  by_cases hji : j = i
  · subst j
    simp only [refineDir, dir, hc, hd, update_self]
    exact (ha _ hj).shift (hb i) hp
  rw [refineDir, refineDir, dir, dir, he _ hji, update_of_ne hji]

theorem Describes.shift (hm : Describes π S U a u) (hp : Sheet π) (ha : Aligned h a u)
    (hy : y ∈ U) (hz : z ∈ U) (hl : Lattice h (π y)) (ht : 0 < h)
    (hc : π z i = π y i + h) (he : ∀ j, j ≠ i → π y j = π z j) (hd : d i = some true) :
    figure π S y d ↔ figure π S z (update d i (some false)) := by
  rw [(hm y hy).test hp, (hm z hz).test hp]
  exact ha.shift hl ht hc he hd

end TopologyByExample.FixedPointIndex.Cubical
