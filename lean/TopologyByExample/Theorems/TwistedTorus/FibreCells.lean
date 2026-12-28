/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedTorus.Faces
public import TopologyByExample.Theorems.TwistedTorus.Rescale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Abel

/-!
# Characteristic maps for the fibre cells

Pick one point of each occurring label as the centre of a slice. The
resulting open disks meet each lattice orbit exactly once between them.
A point of a closed disk has strictly smaller height on the boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

open Set Metric

variable {ι : Type*} [Fintype ι]

private theorem translates {v y : Plane ι} (he : label y = label v) :
    ∃ (w : tangent v) (n : Lattice ι), w ∈ window v ∧ embed n + y = v + w.val := by
  have hm : ∑ i, ⌊y.val i⌋ = ∑ i, ⌊v.val i⌋ := congrArg Prod.snd he
  let n : Lattice ι := ⟨fun i ↦ ⌊v.val i⌋ - ⌊y.val i⌋, by
    change ∑ i, (⌊v.val i⌋ - ⌊y.val i⌋) = 0
    rw [Finset.sum_sub_distrib, hm, sub_self]⟩
  let z := embed n + y - v
  have hz (i) : z.val i = Int.fract (y.val i) - Int.fract (v.val i) := by
    change ((⌊v.val i⌋ - ⌊y.val i⌋ : ℤ) : ℝ) + y.val i - v.val i = _
    rw [Int.cast_sub, Int.fract, Int.fract]
    abel
  have h (i) : Int.fract (y.val i) = 0 ↔ Int.fract (v.val i) = 0 :=
    Set.ext_iff.mp (congrArg Prod.fst he) i
  have ht : z ∈ tangent v := by
    intro i hi
    rw [hz, (h i).mpr hi, hi, sub_zero]
  refine ⟨⟨z, ht⟩, n, ?_, by change _ = v + (embed n + y - v); abel⟩
  intro i hi
  have hp := (Int.fract_nonneg (y.val i)).lt_of_ne' (mt (h i).mp hi)
  have hu := Int.fract_lt_one (y.val i)
  change z.val i ∈ Ioo _ _
  rw [hz]
  constructor <;> linarith

/-- Fibre-cell dimension. -/
def fibreDim (c : Label ι) : ℕ := height (center c)

/-- A lift of the characteristic map of the fibre cell. -/
def fibreMap (c : Label ι) (z : Fin (fibreDim c) → ℝ) : Plane ι :=
  center c + (rescale (center c) z).val

theorem fibre_cont (c : Label ι) : Continuous (fibreMap c) :=
  continuous_const.add (continuous_subtypeVal.comp (rescale (center c)).continuous)

theorem fibre_onto (v : Plane ι) :
    ∃ c z, z ∈ ball 0 1 ∧ ∃ n : Lattice ι, embed n + v = fibreMap c z := by
  let c : Label ι := ⟨label v, v, rfl⟩
  obtain ⟨w, n, hw, hn⟩ := translates (show label v = label (center c) from (label_center c).symm)
  rw [← rescale_image] at hw
  obtain ⟨z, hz, rfl⟩ := hw
  exact ⟨c, z, hz, n, hn⟩

variable {c d : Label ι} {x : Fin (fibreDim c) → ℝ} {y : Fin (fibreDim d) → ℝ}

theorem fibre_label (hx : x ∈ ball 0 1) : label (fibreMap c x) = c.val :=
  (label_window ((rescale_mem_iff _).mpr hx)).trans (label_center c)

theorem fibre_same (hx : x ∈ ball 0 1) (hy : y ∈ ball 0 1) {n : Lattice ι}
    (he : embed n + fibreMap c x = fibreMap d y) : c = d := by
  apply Subtype.ext
  rw [← fibre_label hx, ← fibre_label hy, ← he, label_embed_add]

theorem fibre_inj {z : Fin (fibreDim c) → ℝ} (hx : x ∈ ball 0 1) (hz : z ∈ ball 0 1)
    {n : Lattice ι} (he : embed n + fibreMap c x = fibreMap c z) : x = z :=
  (rescale (center c)).injective (window_unique ((rescale_mem_iff _).mpr hx)
    ((rescale_mem_iff _).mpr hz) he)

theorem fibre_height (hx : x ∈ ball 0 1) : height (fibreMap c x) = fibreDim c :=
  height_eq_of_label ((fibre_label hx).trans (label_center c).symm)

theorem fibre_bound (hx : x ∈ closedBall 0 1) :
    height (fibreMap c x) ≤ fibreDim c ∧
      (fibreDim c ≤ height (fibreMap c x) → x ∈ ball 0 1) :=
  ⟨height_bound _, fun h ↦ (rescale_mem_iff _).mp (window_of_height (rescale_closed _ hx) h)⟩

end TopologyByExample.TwistedTorus
