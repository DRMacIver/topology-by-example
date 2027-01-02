/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Fourth.Matching
public import TopologyByExample.Theorems.Transversal.Submatrix
public import TopologyByExample.Theorems.AlphaTiming.Transfer
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Full selection forces cofinite capture on every row

In a matrix realizing the finite-union plan, compute the cofinite and
infinite row ideals from the finite sets of generators with infinite
trace. The escape property implies that full transversals on every
thinning force cofinite capture on all rows, even for overlapping arrays.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Sparse.Fourth

open TopologyByExample.Alpha.Matrix Timing PowerMatrices

variable {F : Set (Set D)} {m : Data} {s : ℕ → Set (PowerMatrices.Point m)}

/-- Every converging set at the corner is covered by finitely many generators. -/
theorem covered_of_converges (h : ThinFamily F) (hp : m.plan = plan h)
    {A : Set (PowerMatrices.Point m)} (ha : Converges (corner m) A) : Covered F A := by
  have hh := m.bound _ ((converges_iff _ _).mp ha)
  rw [hp] at hh
  exact hh

/-- Cofinite capture on H amounts to finitely many generators accounting
for every infinite trace on any of those rows. -/
theorem cofinite_iff (h : ThinFamily F) (hp : m.plan = plan h) (hm : Amalgamates m)
    (hs : Rows (corner m) s) (H : Set ℕ) :
    H ∈ rowIdeal .cofinite (corner m) s ↔ (⋃ i ∈ H, traces F (s i)).Finite := by
  rw [hm.row_iff hs (by nofun), hp]
  constructor
  · rintro ⟨A, ha, ht⟩
    have hc : Covered F A := ha
    exact (hc.finite_traces h).subset (iUnion₂_subset fun i hi ↦ traces_mono (ht i hi))
  intro hf
  let C := ⋃ i ∈ H, traces F (s i)
  have hC : C ⊆ F := iUnion₂_subset fun _ _ _ hh ↦ hh.1
  refine ⟨⋃₀ C, ⟨C, hf, hC, Subset.rfl⟩, fun i hi ↦ ?_⟩
  have hc := covered_of_converges h hp (hs i).2.2
  exact hc.sdiff_traces.subset (sdiff_subset_sdiff Subset.rfl
    (sUnion_subset_sUnion fun _ he ↦ mem_iUnion₂.mpr ⟨i, hi, he⟩))

/-- Infinite capture on H requires only a finite list containing at
least one generator with infinite trace on each of those rows. -/
theorem infinite_iff (h : ThinFamily F) (hp : m.plan = plan h) (hm : Amalgamates m)
    (hs : Rows (corner m) s) (H : Set ℕ) :
    H ∈ rowIdeal .infinite (corner m) s ↔
      ∃ C : Set (Set D), C.Finite ∧ C ⊆ F ∧ ∀ i ∈ H, (traces F (s i) ∩ C).Nonempty := by
  rw [hm.row_iff hs (by nofun), hp]
  constructor
  · rintro ⟨A, ⟨C, hc, hf, ha⟩, ht⟩
    refine ⟨C, hc, hf, fun i hi ↦ ?_⟩
    by_contra hn
    have fin (B) (hb : B ∈ C) : (s i ∩ B).Finite :=
      not_infinite.mp fun he ↦ hn ⟨B, ⟨hf hb, he⟩, hb⟩
    have hin : (s i ∩ A).Infinite := ht i hi
    apply hin
    refine (hc.biUnion fin).subset ?_
    rintro z ⟨hz, hz'⟩
    obtain ⟨B, hb, he⟩ := mem_sUnion.mp (ha hz')
    exact mem_iUnion₂.mpr ⟨B, hb, hz, he⟩
  rintro ⟨C, hc, hf, ht⟩
  refine ⟨⋃₀ C, ⟨C, hc, hf, Subset.rfl⟩, fun i hi ↦ ?_⟩
  obtain ⟨B, ⟨-, hb⟩, hm⟩ := ht i hi
  exact hb.mono (inter_subset_inter Subset.rfl (subset_sUnion_of_mem hm))

/-- On the standard array, both stronger row ideals are exactly Fin. -/
theorem standard_ideals (h : ThinFamily F) (hp : m.plan = plan h) :
    rowIdeal .cofinite (corner m) row = {I | I.Finite} ∧
      rowIdeal .infinite (corner m) row = {I | I.Finite} := by
  have he : rowIdeal .infinite (corner m) row = {I | I.Finite} :=
    (rowIdeal.fin_iff (rows m)).mpr fun _ ha ↦
      (covered_of_converges h hp ha).finite_rows h
  exact ⟨Subset.antisymm ((rowIdeal.cofinite_subset (rows m)).trans he.subset)
    (fun _ hi ↦ rowIdeal.finite (rows m) hi), he⟩

/-- Full transversals on arbitrary thinnings exist precisely when a
single converging set almost contains every row. -/
theorem hasFull_iff (h : ThinFamily F) (hp : m.plan = plan h) (hm : Amalgamates m)
    (hs : Rows (corner m) s) :
    HasFull (corner m) s ↔ univ ∈ rowIdeal .cofinite (corner m) s := by
  constructor
  · intro ht
    apply (cofinite_iff h hp hm hs univ).mpr
    refine Set.Finite.subset (s := ⋃ i, traces F (s i)) ?_
      (iUnion₂_subset fun i _ _ he ↦ mem_iUnion.mpr ⟨i, he⟩)
    refine finite_traces_of_hits h (fun i ↦ covered_of_converges h hp (hs i).2.2) ?_
    intro j hj t hsub
    have hsel := ht.reindex hs hj (r := t) (fun n ↦ (hsub n).1)
    obtain ⟨A, ha, hh⟩ := hsel t (fun _ ↦ Subset.rfl) (fun n ↦ (hsub n).2)
    exact ⟨A, covered_of_converges h hp ha, fun n ↦ hh n (mem_univ _)⟩
  rintro ⟨A, ha, ht⟩ t hsub hi
  refine ⟨A, ha, fun n _ ↦ ?_⟩
  have hf : (s n \ A).Finite := ht n (mem_univ _)
  obtain ⟨a, hm, hn⟩ := (hi n).exists_notMem_finite hf
  exact ⟨a, hm, by_contra fun h ↦ hn ⟨hsub n hm, h⟩⟩

/-- Every amalgamating realization of the finite-union plan has the full
transversal dichotomy at its distinguished point. -/
theorem fullAt (h : ThinFamily F) (hp : m.plan = plan h) (hm : Amalgamates m) :
    FullAt (corner m) := by
  intro s hs _ ht
  obtain ⟨A, ha, hA⟩ := (hasFull_iff h hp hm hs).mp ht
  exact ⟨A, ha, infinite_univ.mono fun i hi ↦ hA i hi⟩

end TopologyByExample.Alpha.Transversal.Sparse.Fourth
