/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitCompactum.Base
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.PiBases
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Failure of pseudoradiality in the splitting compactum

The natural points are dense, but no infinite subset of them converges.
This also forces every converging set to have only finitely many natural points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SplitCompactum

/-- A single Boolean coordinate. -/
def test (i : Set ℕ) (x : Point) : Bool := x.val i

/-- Coordinate tests are continuous. -/
theorem continuous_test (i : Set ℕ) : Continuous (test i) :=
  (continuous_apply i).comp (continuous_subtypeVal (p := (· ∈ range record)))

/-- The value on a principal ultrafilter tests membership of its point. -/
theorem test_principal (i : Set ℕ) (n : ℕ) :
    test i (principal n) = true ↔ n ∈ coord i := by
  rw [show test i (principal n) = record (pure n) i from rfl, record_true]
  simp

/-- Singleton coordinates distinguish the natural points. -/
theorem principal_injective : Function.Injective principal := by
  intro m n h
  have hm : test {n} (principal m) = true := by
    rw [h, test_principal, coord_finite (finite_singleton _)]
    exact mem_singleton _
  rwa [test_principal, coord_finite (finite_singleton _), mem_singleton_iff] at hm

/-- The natural points are isolated. -/
theorem open_principal (n : ℕ) : IsOpen {principal n} := by
  have he : {principal n} = test {n} ⁻¹' {true} := by
    ext x
    constructor
    · rintro rfl
      change test {n} (principal n) = true
      rw [test_principal, coord_finite (finite_singleton _)]
      exact mem_singleton _
    · obtain ⟨x, u, rfl⟩ := x
      intro hu
      change record u {n} = true at hu
      rw [record_true, coord_finite (finite_singleton _)] at hu
      obtain ⟨m, rfl, rfl⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton n) hu
      rfl
  rw [he]
  exact (isOpen_discrete _).preimage (continuous_test _)

/-- Principal ultrafilters give a dense subset of the compact image. -/
theorem dense_principal : DenseRange principal := by
  let f : Ultrafilter ℕ → Point := fun u ↦ ⟨record u, mem_range_self u⟩
  have h : Function.Surjective f := by
    rintro ⟨_, u, rfl⟩
    exact ⟨u, rfl⟩
  exact h.denseRange.comp denseRange_pure (continuous_record.subtype_mk _)

/-- In particular, there is an isolated point. -/
theorem hasIsolated : HasIsolatedPoint Point := ⟨principal 0, open_principal 0⟩

/-- The isolated natural points supply a countable π-base. -/
theorem countablePi : CountablePiWeight Point := by
  let B (n : ℕ) := ({principal n} : Set Point)
  refine ⟨range B, ⟨?_, fun U hu hn ↦ ?_⟩, countable_range _⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨open_principal n, singleton_nonempty _⟩
  · obtain ⟨n, hn⟩ := dense_principal.exists_mem_open hu hn
    exact ⟨_, mem_range_self n, singleton_subset_iff.mpr hn⟩

/-- A converging set contains only finitely many natural points. -/
theorem finite_principal {x : Point} {s : Set Point} (h : Alpha.Converges x s) :
    (s ∩ range principal).Finite := by
  rw [← image_preimage_eq_inter_range]
  apply Set.Finite.image
  by_contra hi
  obtain ⟨i, hm, hnm⟩ := splits hi
  let U := test i ⁻¹' {test i x}
  have hf := (h U (((isOpen_discrete _).preimage (continuous_test i)).mem_nhds
    (mem_singleton (test i x)))).preimage principal_injective.injOn
  by_cases he : test i x = true
  · apply hnm
    apply hf.subset
    rintro n ⟨hn, hni⟩
    exact ⟨hn, fun hu ↦ hni ((test_principal i n).mp (Eq.trans hu he))⟩
  · apply hm
    apply hf.subset
    rintro n ⟨hn, hni⟩
    exact ⟨hn, fun hu ↦ he (Eq.trans (Eq.symm hu) ((test_principal i n).mpr hni))⟩

private theorem seqClosed : IsSeqClosed (range principal) := by
  intro u x hu ht
  have hs : Alpha.Converges x (range u) := by
    intro U hU
    have hf : (u ⁻¹' U)ᶜ.Finite := mem_cofinite.mp (by
      rw [Nat.cofinite_eq_atTop]
      exact ht hU)
    exact (hf.image u).subset (by rintro _ ⟨⟨k, rfl⟩, hk⟩; exact ⟨k, hk, rfl⟩)
  have sub : range u ⊆ range principal := by rintro _ ⟨n, rfl⟩; exact hu n
  have hf := finite_principal hs
  rw [inter_eq_self_of_subset_left sub] at hf
  exact sub (hf.isClosed.mem_of_tendsto ht (Eventually.of_forall mem_range_self))

/-- The natural points are radially closed by countability, but not closed. -/
theorem not_pseudo : ¬RadialMore.Pseudo Point := by
  intro h
  have hc : IsClosed (range principal) := by
    apply h.out
    intro S hne ord hw hs y ht
    have := ((countable_range principal).mono hs).to_subtype
    obtain ⟨s, hs'⟩ := exists_seq_tendsto (atTop : Filter S)
    exact seqClosed (fun n ↦ hs (s n).property) (ht.comp hs')
  obtain ⟨n, hn⟩ := dense_principal (⟨record (hyperfilter ℕ), mem_range_self _⟩ : Point)
    |> hc.closure_subset
  have he := congrArg (test {n}) hn
  have hh : record (hyperfilter ℕ) {n} = true :=
    he.symm.trans ((test_principal _ n).mpr (by rw [coord_finite (finite_singleton _)]; simp))
  rw [record_true, coord_finite (finite_singleton _)] at hh
  exact (finite_singleton n).notMem_hyperfilter hh

end TopologyByExample.SplitCompactum
