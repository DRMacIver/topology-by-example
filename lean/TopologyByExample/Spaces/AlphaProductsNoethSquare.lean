/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaProductsNoethLabels
public import TopologyByExample.Theorems.AlphaCrossedRows
public import TopologyByExample.Theorems.AlphaProductsPowers
import all TopologyByExample.Theorems.WeakBaseLimits
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Failure of α₄ in the square of the labelled Noetherian space

The same integer matrix has convergent rows on both sides. Since no
infinite row-finite subset passes both tests, the square cannot have α₄.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.NoethLabels

open Crossed Crossed.Labels TopologyByExample.Alpha.Matrix

private theorem row_limit (i : Bool) (n : ℕ) :
    Tendsto (fun k ↦ cell i (code (n, k))) atTop (𝓝 apex) := by
  have hc := (converges_iff i _).mpr (avoids_iff.mp (rows i n))
  have hi : Injective (fun k ↦ cell i (code (n, k))) :=
    (cell_inj i).comp (code_inj.comp (Prod.mk_right_injective n))
  refine tendsto_def.mpr fun U hu ↦ ?_
  rw [← Nat.cofinite_eq_atTop, mem_cofinite]
  exact ((hc U hu).preimage hi.injOn).subset fun k hk ↦
    ⟨⟨_, ⟨(n, k), rfl, rfl⟩, rfl⟩, hk⟩

private theorem passes (i : Bool) {d : ℕ → D}
    (h : Tendsto (fun n ↦ cell i (code (d n))) atTop (𝓝 apex)) :
    Avoids (tests i) (range d) := by
  apply avoids_iff.mpr
  apply (converges_iff i _).mp
  rw [← range_comp, ← range_comp]
  exact WeakLimits.range_converges h

/-- Even the square of this countable hyperconnected Noetherian
Fréchet space fails the fourth property. -/
theorem not_four_square : ¬Space .four (Point × Point) := by
  intro h
  let f (n k : ℕ) := (cell false (code (n, k)), cell true (code (n, k)))
  have ht (n : ℕ) : Tendsto (f n) atTop (𝓝 (apex, apex)) :=
    (row_limit false n).prodMk_nhds (row_limit true n)
  obtain ⟨r, c, hr, hd⟩ := sequence_diagonal ht
  let d (n : ℕ) : D := (r n, c n)
  have hi : Injective d := fun _ _ e ↦ hr.injective (Prod.mk.inj e).1
  have hf : RowFinite (range d) := by
    intro i
    apply ((finite_Iic i).image d).subset
    rintro _ ⟨hk, n, rfl⟩
    exact ⟨n, (hr.id_le n).trans_eq (show r n = i from hk), rfl⟩
  exact infinite_range_of_injective hi (separate _ hf
    (passes false (d := d) hd.fst_nhds) (passes true (d := d) hd.snd_nhds))

/-- The countable power contains the square. -/
theorem not_four_power : ¬Space .four (ℕ → Point) := not_four_power_of_square not_four_square

end TopologyByExample.Alpha.NoethLabels
