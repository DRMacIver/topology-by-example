/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestBasis

/-!
# The finite test threshold for local compactness

With finitely many tests one can ask for every answer. At each
height there is only one row with that full prescription.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Topology TopologicalSpace

variable (D : Data)

open Space

theorem row_unique [Fintype D.I] {y : D.Y} {k : ℕ} {r s : D.Row}
    (hr : row r ∈ D.patch y Finset.univ k) (hs : row s ∈ D.patch y Finset.univ k)
    (he : r.height = s.height) : r = s := by
  have hg : r.graph = s.graph := by
    ext ⟨i, a⟩
    have ha := hr.2 i (Finset.mem_univ _)
    have hb := hs.2 i (Finset.mem_univ _)
    constructor
    · intro h
      exact (r.functional i _ _ ha h) ▸ hb
    intro h
    exact (s.functional i _ _ hb h) ▸ ha
  cases r
  cases s
  cases hg
  cases he
  rfl

theorem compact_patch [Fintype D.I] (y : D.Y) :
    IsCompact (D.patch y Finset.univ 0) := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U hu hc
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (D.mem_patch y _ _))
  obtain ⟨J, k, h⟩ := D.open_iff.mp (hu i) y hi
  let A := {r : D.Row | row r ∈ D.patch y Finset.univ 0 ∧ r.height < k}
  have hf : A.Finite :=
    Finite.of_injOn (f := Row.height) (fun _ hr ↦ hr.2)
      (fun _ hr _ hs ↦ D.row_unique hr.1 hs.1) (finite_Iio k)
  have hs : D.patch y Finset.univ 0 \ U i ⊆ row '' A := by
    rintro (z | r) ⟨hx, hn⟩
    · exact (hn ((show z = y from hx).symm ▸ hi)).elim
    exact ⟨r, ⟨hx, lt_of_not_ge fun hm ↦ hn (h ⟨hm, fun j _ ↦
      hx.2 _ (Finset.mem_univ j)⟩)⟩, rfl⟩
  obtain ⟨F, hF⟩ := ((hf.image _).subset hs).isCompact.elim_finite_subcover U hu
    (sdiff_subset.trans hc)
  refine ⟨insert i F, fun x hx ↦ ?_⟩
  by_cases hm : x ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hm⟩
  obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp (hF ⟨hx, hm⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hy⟩

theorem locallyCompact (h : Finite D.I) : LocallyCompactSpace D.Space := by
  have := D.t2
  have := Fintype.ofFinite D.I
  have hweak : WeaklyLocallyCompactSpace D.Space := by
    constructor
    rintro (y | r)
    · exact ⟨_, D.compact_patch y, (D.patch_open _ _ _).mem_nhds (D.mem_patch _ _ _)⟩
    exact ⟨_, isCompact_singleton, (D.row_open r).mem_nhds rfl⟩
  infer_instance

end TopologyByExample.FiniteTests.Data
