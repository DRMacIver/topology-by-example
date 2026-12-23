/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParameterizedHL.PositiveLevels
public import TopologyByExample.Theorems.CompactTraceRamsey
public import TopologyByExample.Theorems.SparseTwin012

/-!
# Level selection for compact traces and selective ultrafilters

The sequence can continue to escape every compact set. For ultrafilters,
the possibility of choosing a large level set is equivalent to selectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.ParameterizedHL

open Set Filter

variable {d : ℕ} {D : Type}

open CoverGames UltrafilterProperties

/-- The compactly bounded traces form an ideal admitting positive diagonals. -/
theorem diagonal_of_compact_traces {X : Type*} [TopologicalSpace X] (f : ℕ → X)
    (h : Wins .compact .fin .sequence X) : DiagonalIdeal (compactTraces f) := by
  refine ⟨compactTraces.mono, compactTraces.union, compactTraces.finite, ?_⟩
  intro R hm hp
  obtain ⟨A, ha, hc, ht⟩ := compactTraces.diagonal h R hm hp
  exact ⟨A, hc, ha, ht⟩

/-- For a sequence in a k-Menger space we can retain absence of a compact bound. -/
theorem compact_trace_levels {X : Type*} [TopologicalSpace X] {f : ℕ → X}
    (h : Wins .compact .fin .sequence X) {S : Set ℕ} (hs : S ∉ compactTraces f)
    [Finite D] [Nonempty D] (g : Colouring d D) :
    ∃ A ⊆ S, A ∉ compactTraces f ∧ ∃ e, Homogeneous g A e :=
  (diagonal_of_compact_traces f h).positive_levels hs g

/-- Selectivity supplies a member of the ultrafilter as the level set. -/
theorem selective_levels {U : Ultrafilter ℕ} (hu : (U : Filter ℕ) ≤ cofinite)
    (hs : IsSelective U) [Finite D] [Nonempty D] (g : Colouring d D) :
    ∃ A ∈ U, ∃ e, Homogeneous g A e := by
  obtain ⟨R, e, _, hr, hh⟩ := diagonal_colour g hu
  obtain ⟨A, ha, h⟩ := hs.diagonalSelection (fun n ↦ R (n + 1)) fun _ ↦ hr _
  have hc : A ∩ R 0 ∈ U := inter_mem ha (hr 0)
  refine ⟨_, hc, e, hh _ ?_ ?_⟩
  · exact fun hf ↦ Ultrafilter.compl_notMem_iff.mpr hc (hu hf.compl_mem_cofinite)
  exact ⟨inter_subset_right, fun x hx y hy hxy ↦ h x hx.1 y hy.1 hxy⟩

private def firstPair (f : ℕ → ℕ) (s : Set ℕ) : Prop :=
  ∃ i ∈ s, ∃ j ∈ s, i < j ∧ (∀ m ∈ s, m < j → m = i) ∧ f i = f j

private theorem firstPair_iff {i j : ℕ} (f : ℕ → ℕ) {s : Set ℕ} (hi : i ∈ s) (hj : j ∈ s)
    (hij : i < j) (ht : ∀ m ∈ s, m < j → m = i) : firstPair f s ↔ f i = f j := by
  refine ⟨?_, fun h ↦ ⟨i, hi, j, hj, hij, ht, h⟩⟩
  rintro ⟨a, ha, b, hb, hab, h, he⟩
  have hjb : j ≤ b := by
    by_contra! hlt
    exact hab.ne ((ht _ ha (hab.trans hlt)).trans (ht _ hb hlt).symm)
  have hbj : b ≤ j := by
    by_contra! hlt
    exact hij.ne ((h _ hi (hij.trans hlt)).trans (h _ hj hlt).symm)
  obtain rfl := le_antisymm hjb hbj
  rwa [← ht _ ha hab]

/-- Even one tree and two colours characterize selectivity for a free ultrafilter.
The reverse implication only needs colourings that ignore the tree. -/
theorem selective_iff_levels {U : Ultrafilter ℕ} (hu : (U : Filter ℕ) ≤ cofinite) :
    IsSelective U ↔ ∀ g : Colouring 1 Bool, ∃ A ∈ U, ∃ e, Homogeneous g A e := by
  classical
  refine ⟨fun h g ↦ selective_levels hu h g, ?_⟩
  intro h f
  let g : Colouring 1 Bool := fun _ t _ ↦ decide (firstPair f (Fin.val '' t))
  obtain ⟨A, ha, e, P, hp, hh⟩ := h g
  have hinf : A.Infinite :=
    fun hf ↦ Ultrafilter.compl_notMem_iff.mpr ha (hu hf.compl_mem_cofinite)
  have pair (i : ℕ) (hi : i ∈ A) (j : ℕ) (hj : j ∈ A) (hij : i < j) :
      e = true ↔ f i = f j := by
    let B := insert i (A \ Iio j)
    have hb : B ⊆ A := insert_subset hi sdiff_subset
    have hbi : B.Infinite := (hinf.sdiff (finite_Iio j)).mono (subset_insert ..)
    obtain ⟨k, ⟨_, hk⟩, hjk⟩ := (hh B hb hbi).exists_gt j
    choose x hx using fun m ↦ (hp m).1
    let s : Set ℕ := Fin.val '' {r : Fin k | r.val ∈ B}
    have he : decide (firstPair f s) = e :=
      hk (fun m ↦ initial k (x m)) (fun m ↦ mem_image_of_mem _ (hx m))
    rw [← he, decide_eq_true_iff]
    refine firstPair_iff f ⟨⟨i, hij.trans hjk⟩, mem_insert _ _, rfl⟩
      ⟨⟨j, hjk⟩, mem_insert_of_mem _ ⟨hj, lt_irrefl j⟩, rfl⟩ hij ?_
    rintro _ ⟨m, hm, rfl⟩ hlt
    exact (show m.val ∈ B from hm).resolve_right fun h' ↦ h'.2 hlt
  have pair' (i : ℕ) (hi : i ∈ A) (j : ℕ) (hj : j ∈ A) (hne : i ≠ j) :
      e = true ↔ f i = f j := by
    rcases hne.lt_or_gt with hlt | hgt
    · exact pair i hi j hj hlt
    exact (pair j hj i hi hgt).trans eq_comm
  refine ⟨A, ha, ?_⟩
  by_cases he : e = true
  · obtain ⟨i, hi⟩ := hinf.nonempty
    refine .inl ⟨f i, fun j hj ↦ ?_⟩
    by_cases heq : j = i
    · exact congrArg f heq
    exact (pair' j hj i hi heq).mp he
  exact .inr fun i hi j hj heq ↦ by_contra fun hn ↦ he ((pair' i hi j hj hn).mpr heq)

end TopologyByExample.ParameterizedHL
