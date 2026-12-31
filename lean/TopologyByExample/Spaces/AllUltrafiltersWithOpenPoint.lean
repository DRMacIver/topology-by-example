/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenAlgebras
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CozeroComplements
import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# All free ultrafilters with a shared open point

An extra isolated point belongs to every neighbourhood of every free
ultrafilter. Continuous real functions take the same value at all of
these points. The common point forces clopen sets missing it to be
finite while individual ultrafilters separate disjoint cozero sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.AllUltrafiltersWithOpenPoint

open ZeroSets

/-- A free ultrafilter on the isolated sequence. -/
abbrev Free := {U : Ultrafilter ℕ // U.toFilter ≤ cofinite}

/-- Add the isolated point `r` and all free ultrafilters to the naturals. -/
inductive Space
  | pt (n : ℕ)
  | r
  | limit (U : Free)

open Space

/-- The two kinds of isolated point are distinct. -/
theorem nontrivial : Nontrivial Space := ⟨pt 0, r, by simp⟩

instance : TopologicalSpace Space where
  IsOpen V := ∀ U : Free, limit U ∈ V → r ∈ V ∧ pt ⁻¹' V ∈ U.val
  isOpen_univ := fun _ _ ↦ ⟨trivial, univ_mem⟩
  isOpen_inter _ _ h k U hu :=
    ⟨⟨(h U hu.1).1, (k U hu.2).1⟩, inter_mem (h U hu.1).2 (k U hu.2).2⟩
  isOpen_sUnion V h U hu := by
    obtain ⟨W, hw, hx⟩ := hu
    obtain ⟨hr, ht⟩ := h W hw U hx
    exact ⟨mem_sUnion_of_mem hr hw, mem_of_superset ht
      (preimage_mono (subset_sUnion_of_mem hw))⟩

private theorem clopen_point (n : ℕ) : IsClopen ({pt n} : Set Space) := by
  refine ⟨isOpen_compl_iff.mp ?_, fun U h ↦ by cases h⟩
  intro U _
  refine ⟨by simp, U.property ?_⟩
  simp [preimage]

private theorem finite_part {V : Set Space} (hv : IsClopen V) (hr : r ∉ V) :
    ∃ F : Finset ℕ, pt '' (F : Set ℕ) = V := by
  have hl (U : Free) : limit U ∉ V := fun h ↦ hr (hv.isOpen U h).1
  have hf : (pt ⁻¹' V)ᶜ ∈ cofinite := mem_iff_ultrafilter.mpr fun U hu ↦
    (hv.compl.isOpen ⟨U, hu⟩ (hl _)).2
  have hfin : (pt ⁻¹' V).Finite := by simpa using mem_cofinite.mp hf
  refine ⟨hfin.toFinset, ?_⟩
  rw [hfin.coe_toFinset]
  refine Subset.antisymm (image_preimage_subset _ _) ?_
  rintro (n | _ | U) h
  · exact ⟨n, h, rfl⟩
  · exact (hr h).elim
  · exact (hl U h).elim

/-- Clopen sets are finite sets of naturals and their complements. -/
theorem countablyManyClopenSets : CountablyManyClopenSets Space := by
  let s (F : Finset ℕ) : Set Space := pt '' (F : Set ℕ)
  apply Set.countable_coe_iff.mpr
  refine ((countable_range s).union (countable_range fun F ↦ (s F)ᶜ)).mono fun V hv ↦ ?_
  change IsClopen V at hv
  by_cases hr : r ∈ V
  · obtain ⟨F, hf⟩ := finite_part hv.compl (not_not.mpr hr)
    exact Or.inr ⟨F, (congrArg compl hf).trans (compl_compl _)⟩
  exact Or.inl (finite_part hv hr)

private theorem value_at_limit {f : Space → ℝ} (hf : Continuous f) (U : Free) :
    f (limit U) = f r := by
  by_contra h
  have ho : IsOpen (f ⁻¹' {f r}ᶜ) := isClosed_singleton.isOpen_compl.preimage hf
  exact (ho U h).1 rfl

private theorem clopen_zero {A : Set Space} (ha : IsZeroSet A) (hr : r ∉ A) : IsClopen A := by
  refine ⟨ha.isClosed, ?_⟩
  obtain ⟨f, hf, rfl⟩ := ha
  intro U h
  exact (hr (show f r = 0 from (value_at_limit hf U).symm.trans h)).elim

/-- A zero set missing the shared point is already clopen. -/
theorem stronglyZeroDimensional : StronglyZeroDimensionalSpace Space := by
  constructor
  intro A B ha hb hab
  by_cases hr : r ∈ A
  · have hc := clopen_zero hb (disjoint_left.mp hab hr)
    exact ⟨Bᶜ, hc.compl, fun _ h ↦ disjoint_left.mp hab h, by simp⟩
  exact ⟨A, clopen_zero ha hr, Subset.rfl, fun _ h ↦ disjoint_left.mp hab.symm h⟩

private theorem trace_mem (f : C(Space, ℝ)) (U : Free)
    (h : limit U ∈ closure {x | f x ≠ 0}) : {n | f (pt n) ≠ 0} ∈ U.val := by
  by_contra ht
  have hz : f (limit U) = 0 := by
    by_contra hn
    have ho : IsOpen (f ⁻¹' {0}ᶜ) := isClosed_singleton.isOpen_compl.preimage f.continuous
    exact ht (ho U hn).2
  let V := insert (limit U) (insert r (pt '' {n | f (pt n) = 0}))
  have ho : IsOpen V := by
    intro W hw
    have he : W = U := by simpa [V] using hw
    subst W
    refine ⟨Or.inr (Or.inl rfl), mem_of_superset (Ultrafilter.compl_mem_iff_notMem.mpr ht) ?_⟩
    exact fun n hn ↦ Or.inr (Or.inr ⟨n, not_not.mp hn, rfl⟩)
  obtain ⟨x, hx, hne⟩ := mem_closure_iff.mp h V ho (Or.inl rfl)
  apply hne
  rcases hx with rfl | rfl | ⟨n, hn, rfl⟩
  · exact hz
  · exact (value_at_limit f.continuous U).symm.trans hz
  · exact hn

/-- A common point of two cozero closures would force overlapping traces. -/
theorem fSpace : FSpace Space := by
  constructor
  intro f g h
  apply disjoint_left.mpr
  intro x hx hy
  by_cases ho : IsOpen ({x} : Set Space)
  · obtain ⟨_, rfl, hf⟩ := mem_closure_iff.mp hx _ ho rfl
    obtain ⟨_, rfl, hg⟩ := mem_closure_iff.mp hy _ ho rfl
    exact disjoint_left.mp h hf hg
  cases x with
  | pt n => exact ho (clopen_point n).isOpen
  | r => exact ho (fun _ h ↦ by cases h)
  | limit U =>
    obtain ⟨n, hf, hg⟩ := Filter.nonempty_of_mem (inter_mem (trace_mem f U hx) (trace_mem g U hy))
    exact disjoint_left.mp h hf hg

private theorem cozero_points : IsCozero (range pt) := by
  classical
  have he : range pt = ⋃₀ range (fun n ↦ ({pt n} : Set Space)) := by
    ext x
    simp [eq_comm]
  rw [he]
  refine isCozero_sUnion (countable_range _) ?_
  rintro _ ⟨n, rfl⟩
  refine ⟨({pt n} : Set Space).indicator (fun _ ↦ 1),
    (clopen_point n).continuous_indicator continuous_const, ?_⟩
  ext x
  by_cases h : x = pt n <;> simp [h]

/-- The closure of the cozero set of naturals omits the shared point. -/
theorem not_basicallyDisconnected : ¬ BasicallyDisconnectedSpace Space := by
  intro h
  let U : Free := ⟨hyperfilter ℕ, hyperfilter_le_cofinite⟩
  have hl : limit U ∈ closure (range pt) := by
    refine mem_closure_iff.mpr fun V hv hx ↦ ?_
    obtain ⟨n, hn⟩ := Filter.nonempty_of_mem (hv U hx).2
    exact ⟨pt n, hn, mem_range_self n⟩
  have hr := (h.out _ cozero_points U hl).1
  have ho : IsOpen ({r} : Set Space) := fun _ h ↦ by cases h
  obtain ⟨_, rfl, n, hn⟩ := mem_closure_iff.mp hr _ ho rfl
  cases hn

end TopologyByExample.AllUltrafiltersWithOpenPoint

end
