/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsAxesPower
public import TopologyByExample.Theorems.AlphaGroupSelection
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.WeakBaseLimits

/-!
# No diagonal through the countably many axes

In coordinate b use the same cell on axis b. Convergence to the
all-zero point would force the range of the cells to be admissible
on every side. The simultaneous selection nevertheless gives a
row-finite set accumulating at the all-zero point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Axes

open TopologyByExample.Alpha.Matrix Crossed

variable {I : Type} (P : Supports I)

private def diagonal (z : D) (b : ℕ) : Point P := axis P b z

private theorem tendsto_row (n : ℕ) :
    Tendsto (fun k ↦ diagonal P (n, k)) atTop (𝓝 (diagonal P origin)) := by
  refine tendsto_pi_nhds.mpr fun b ↦ ?_
  have ht : Converges (X := Side P b) origin (row n) :=
    (converges_iff _ _).mpr (rows_pass P b n)
  have hrow : Tendsto (fun k : ℕ ↦ ((n, k) : Side P b)) atTop
      (@nhds (Side P b) _ origin) := by
    refine tendsto_def.mpr fun U hu ↦ ?_
    rw [← Nat.cofinite_eq_atTop, mem_cofinite]
    exact ((ht U hu).preimage (Prod.mk_right_injective n).injOn).subset fun _ h ↦ ⟨rfl, h⟩
  exact (continuous_axis P b).continuousAt.tendsto.comp hrow

variable {P}

private theorem coordinate_limit {x : ℕ → Point P} {f : ℕ → D}
    (ht : Tendsto (diagonal P ∘ f) atTop (𝓝 x)) (b : ℕ) :
    Tendsto f atTop (@nhds (Side P b) _ ((x b).val b)) := by
  have h := (continuous_cell P b).continuousAt.tendsto.comp ((tendsto_pi_nhds.mp ht) b)
  exact h.congr' (Eventually.of_forall fun n ↦ axis_self P b (f n))

private theorem finite_labels (H : Complete P) {x : ℕ → Point P} {f : ℕ → D}
    (hr : RowFinite (range f)) (ht : Tendsto (diagonal P ∘ f) atTop (𝓝 x)) :
    (range f).Finite := by
  by_cases h : ∀ b, (x b).val b = origin
  · refine H.separate hr fun b ↦ (converges_iff _ _).mp
      (WeakLimits.range_converges (X := Side P b) ?_)
    have h' := coordinate_limit ht b
    rw [h b] at h'
    exact h'
  obtain ⟨b, hb⟩ := not_forall.mp h
  have hv : ∀ᶠ n in atTop, f n = (x b).val b :=
    (coordinate_limit ht b).eventually ((isolated P hb).eventually_mem (mem_singleton _))
  obtain ⟨N, hn⟩ := eventually_atTop.mp hv
  apply (((finite_Iio N).image f).insert ((x b).val b)).subset
  rintro _ ⟨n, rfl⟩
  exact (lt_or_ge n N).elim (fun h ↦ .inr ⟨n, h, rfl⟩) (fun h ↦ .inl (hn n h))

private theorem row_finite {f : ℕ → D} (h : ∀ n, n ≤ (f n).1) :
    RowFinite (range f) := by
  intro m
  apply ((finite_Iic m).image f).subset
  rintro _ ⟨hm, n, rfl⟩
  exact ⟨n, (h n).trans_eq hm, rfl⟩

/-- The countable power fails α₄ even though every finite power has it. -/
theorem not_four_power (H : Complete P) : ¬Space .four (ℕ → Point P) := by
  intro h
  obtain ⟨r, c, hr, ht⟩ := sequence_diagonal (tendsto_row P)
  let f (n : ℕ) : D := (r n, c n)
  have hi : Injective f := fun _ _ h ↦ hr.injective (Prod.mk.inj h).1
  exact infinite_range_of_injective hi (finite_labels H (row_finite (f := f) hr.id_le) ht)

/-- Failure of α₃ is forced already on the union of the axes. -/
theorem not_three (H : Complete P) : ¬Space .three (Point P) :=
  fun h ↦ not_four_power H (three_four (three_pi fun _ ↦ h))

private theorem closed_diagonal (H : Complete P) {A : Set D} (ha : RowFinite A) :
    IsSeqClosed (diagonal P '' A) := by
  intro u x hu hx
  choose f hf he using hu
  have ht : Tendsto (diagonal P ∘ f) atTop (𝓝 x) :=
    (show diagonal P ∘ f = u from funext he).symm ▸ hx
  have hsub := range_subset_iff.mpr hf
  have hfin := finite_labels H
    (fun i ↦ (ha i).subset (inter_subset_inter Subset.rfl hsub)) ht
  exact image_mono hsub ((hfin.image (diagonal P)).isClosed.mem_of_tendsto ht
    (Eventually.of_forall fun n ↦ mem_image_of_mem _ (mem_range_self n)))

/-- A single selected range witnesses failure of sequentiality. -/
theorem not_sequential_power (H : Complete P) : ¬SequentialSpace (ℕ → Point P) := by
  intro h
  let s (a : ℕ × ℕ) := diagonal P (a.1 + 1, a.2)
  have hc (n) : diagonal P origin ∈ closure (range fun m ↦ s (n, m)) :=
    mem_closure_of_tendsto (tendsto_row P (n + 1))
      (Eventually.of_forall fun m ↦ mem_range_self m)
  obtain ⟨v, hv, ht⟩ := select H (s := s) hc
  let f (n) : D := ((v n).1 + 1, (v n).2)
  have hr : RowFinite (range f) :=
    row_finite fun n ↦ (hv.id_le n).trans (Nat.le_succ _)
  have hx : diagonal P origin ∈ closure (diagonal P '' range f) := by
    refine mem_closure_iff_nhds.mpr fun W hW ↦ ?_
    obtain ⟨n, hn⟩ := Strong.blocks_exists (ht.limit.eventually (eventually_mem_set.mpr hW))
    exact ⟨_, hn, mem_image_of_mem _ (mem_range_self n)⟩
  obtain ⟨_, ⟨n, rfl⟩, he⟩ := (closed_diagonal H hr).isClosed.closure_subset hx
  have he' : f n = origin := (axis_self P 0 (f n)).symm.trans
    ((congrArg (fun y : ℕ → Point P ↦ (y 0).val 0) he).trans (axis_self P 0 origin))
  exact Nat.succ_ne_zero _ (congrArg Prod.fst he')

end TopologyByExample.Alpha.Axes
