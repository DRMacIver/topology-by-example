/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Double

/-!
# The second property after collapsing a sequence

Every row in the image has a subsequence lifting to some point of
the fibre. Assign the lifted row to the corresponding place in the
list of limits. A double diagonal then yields a single choice from
each original row, converging in the image.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

/-- List the limit itself first, allowing it to occur again. -/
@[expose] def withLimit {X : Type*} (x : X) (z : ℕ → X) : ℕ → X
  | 0 => x
  | n + 1 => z n

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {x : X} {y : Y} {f : X → Y} {z : ℕ → X}

theorem withLimit_tendsto (hz : Tendsto z atTop (𝓝 x)) :
    Tendsto (withLimit x z) atTop (𝓝 x) := (tendsto_add_atTop_iff_nat 1).mp hz

omit [TopologicalSpace X] in
theorem range_withLimit (x : X) (z : ℕ → X) :
    range (withLimit x z) = insert x (range z) := by
  ext p
  constructor
  · rintro ⟨_ | n, rfl⟩
    · exact .inl rfl
    exact .inr ⟨n, rfl⟩
  rintro (rfl | ⟨n, rfl⟩)
  · exact ⟨0, rfl⟩
  exact ⟨n + 1, rfl⟩

/-- A list of limits covering the fibre is sufficient. -/
theorem DoubleDiagonal.selects [T2Space X] (hd : DoubleDiagonal x z)
    (h : FirstFibres f) (hx : f x = y) (he : range z = f ⁻¹' {y}) : Selects .two y := by
  classical
  refine two_iff_diagonal.mpr fun t ht ↦ ?_
  choose w hw a c _ ha hf using fun n ↦ h.lift_row (ht n)
  choose r hr using fun n ↦ show w n ∈ range z from he.symm.subset (hw n)
  let s (i n k : ℕ) := if r n = i then a n k else z i
  have hs (i n) : Tendsto (s i n) atTop (𝓝 (z i)) := by
    by_cases hi : r n = i
    · subst i
      simpa only [s, ite_true, hr] using ha n
    simp only [s, ite_eq_right hi]
    exact tendsto_const_nhds
  obtain ⟨g, hg, hu⟩ := hd s hs
  refine ⟨fun n ↦ c n (g (r n) n), tendsto_def.mpr fun W hW ↦ ?_⟩
  have hm (i) : f ⁻¹' W ∈ 𝓝 (z i) := by
    have hi : f (z i) = y := he.subset (mem_range_self i)
    exact h.proper.continuous.continuousAt.preimage_mem_nhds (hi ▸ hW)
  obtain ⟨N, hn⟩ := eventually_atTop.mp (hu (f ⁻¹' W)
    (h.proper.continuous.continuousAt.preimage_mem_nhds (hx ▸ hW)))
  have hl : ∀ᶠ n in atTop, ∀ i ∈ Iio N, s i n (g i n) ∈ f ⁻¹' W :=
    (eventually_all_finite (finite_Iio N)).mpr fun i _ ↦ (hg i).eventually (hm i)
  filter_upwards [hl] with n hh
  have hp : s (r n) n (g (r n) n) ∈ f ⁻¹' W := (lt_or_ge (r n) N).elim
    (fun h' ↦ hh _ h') fun h' ↦ hn _ h' n
  simp only [s, ite_true, mem_preimage, hf] at hp
  exact hp

variable [T2Space X]

/-- This single list suffices, and so does any other convergent
enumeration of the same fibre. -/
theorem FirstFibres.two_sequence (h : FirstFibres f) (hz : Tendsto z atTop (𝓝 x))
    (he : f ⁻¹' {y} = insert x (range z)) :
    Selects .two y ↔ DoubleDiagonal x (withLimit x z) := by
  have hx : f x = y := he.symm.subset (mem_insert _ _)
  have hm := (range_withLimit x z).trans he.symm
  exact ⟨fun ho ↦ h.double ho hx (fun i ↦ hm.subset (mem_range_self i))
    (withLimit_tendsto hz), fun hd ↦ hd.selects h hx hm⟩

theorem two_sequence_quotient (hz : Tendsto z atTop (𝓝 x)) :
    Selects .two (Collapse.mk (insert x (range z)) x) ↔ DoubleDiagonal x (withLimit x z) := by
  exact (FirstFibres.collapse hz).two_sequence hz (collapse_fibre (mem_insert _ _))

/-- The double diagonal is exactly the second property on sequence
quotients. Constant limits are included. -/
theorem two_motion : SequenceQuotients .two X ↔
    ∀ (x : X) (z : ℕ → X), Tendsto z atTop (𝓝 x) → DoubleDiagonal x z :=
  ⟨fun h x z hz ↦ (FirstFibres.collapse hz).double (h x z hz) rfl
    (fun i ↦ Collapse.mk_eq_mk_of_mem (.inr (mem_range_self i)) (mem_insert _ _)) hz,
    fun h _ _ hz ↦ (two_sequence_quotient hz).mpr (h _ _ (withLimit_tendsto hz))⟩

end TopologyByExample.Alpha
