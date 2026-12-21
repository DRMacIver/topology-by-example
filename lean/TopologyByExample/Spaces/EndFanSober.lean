/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EndFan
public import TopologyByExample.Theorems.PrivateLimits
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Spaces.ColumnLimitProfile

/-!
# Sobriety and coherence of the fan with one end

Each nonempty subspace has an isolated point. Distinct spine vertices have
least open neighbourhoods with finite intersection, and the end can also be
separated from every vertex by passing to a sufficiently high tail.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.EndFan

open Space

private theorem isolated_other {x y : Space} (hy : y ∈ near x) (hne : y ≠ x) :
    IsOpen {y} := by
  have h : near y = {y} ∧ y ≠ tip := by cases x <;> cases y <;> simp_all [near]
  rw [← h.1]
  exact near_open h.2

/-- In any subspace a point other than the end is relatively isolated
unless the subspace contains one of its isolated neighbours. -/
theorem scattered : ScatteredSpace Space := by
  refine scatteredSpace_iff_exists_isolated.mpr fun A ha ↦ ?_
  by_cases h : ∃ x ∈ A, x ≠ tip
  · obtain ⟨x, hx, hxt⟩ := h
    by_cases hsub : near x ∩ A ⊆ {x}
    · exact ⟨x, hx, _, (near_open hxt).mem_nhds (mem_near _), hsub⟩
    obtain ⟨y, ⟨hy, hya⟩, hne⟩ := not_subset.mp hsub
    exact ⟨y, hya, _, (isolated_other hy hne).mem_nhds rfl, inter_subset_left⟩
  have htip (x) (hx : x ∈ A) : x = tip := by_contra fun hn ↦ h ⟨x, hx, hn⟩
  obtain ⟨x, hx⟩ := ha
  exact ⟨tip, htip x hx ▸ hx, univ, univ_mem, fun y hy ↦ htip y hy.2⟩

/-- Scatteredness forces separation of each pair of distinct points. -/
theorem t0 : T0Space Space := by
  have := scattered
  infer_instance

/-- The relatively isolated point of an irreducible closed set is generic. -/
theorem quasiSober : QuasiSober Space := by
  have := scattered
  exact (soberSpace_of_scatteredSpace (X := Space)).toQuasiSober

private theorem finite_or_vertex (x : Space) : (near x).Finite ∨ ∃ n, x = v n := by
  cases x <;> simp [near]

private theorem finite_inter {n : ℤ} {x : Space} (hx : x ≠ v n) :
    ∃ U ∈ 𝓝 x, (near (v n) ∩ U).Finite := by
  by_cases ht : x = tip
  · subst x
    refine ⟨tail (n + 1), (tail_open _).mem_nhds (tip_tail _),
      (show ({v n, e (n - 1), e n} : Set Space).Finite by simp).subset ?_⟩
    rintro _ ⟨h | ⟨k, rfl⟩, hu⟩
    · exact h
    exact (not_lt_of_ge (show n + 1 ≤ n from hu) (lt_add_one n)).elim
  refine ⟨near x, (near_open ht).mem_nhds (mem_near _), ?_⟩
  rcases finite_or_vertex x with hf | ⟨m, rfl⟩
  · exact hf.subset inter_subset_right
  have hne : m ≠ n := fun h ↦ hx (congrArg v h)
  refine (show ({v n, e (n - 1), e n} : Set Space).Finite by simp).subset ?_
  rintro _ ⟨h | ⟨k, rfl⟩, hu⟩
  · exact h
  simp [near, hne] at hu

/-- A nonprincipal ultrafilter cannot converge to two distinct points.
A principal ultrafilter has its generating point as a greatest limit. -/
theorem directed_limits (f : Ultrafilter Space) (x y : Space)
    (hx : f.toFilter ≤ 𝓝 x) (hy : f.toFilter ≤ 𝓝 y) :
    ∃ z, f.toFilter ≤ 𝓝 z ∧ z ⤳ x ∧ z ⤳ y := by
  by_cases hp : ∃ z, f = pure z
  · obtain ⟨z, rfl⟩ := hp
    exact ⟨z, pure_le_nhds _, specializes_iff_pure.mpr hx, specializes_iff_pure.mpr hy⟩
  have unique {a b : Space} (ha : f.toFilter ≤ 𝓝 a) (hb : f.toFilter ≤ 𝓝 b)
      (ht : a ≠ tip) : a = b := by
    have hm := ha ((near_open ht).mem_nhds (mem_near _))
    rcases finite_or_vertex a with hf | ⟨n, rfl⟩
    · obtain ⟨z, _, hz⟩ := Ultrafilter.eq_pure_of_finite_mem hf hm
      exact (hp ⟨z, hz⟩).elim
    by_contra hne
    obtain ⟨U, hu, hf⟩ := finite_inter (Ne.symm hne)
    obtain ⟨z, _, hz⟩ := Ultrafilter.eq_pure_of_finite_mem hf (inter_mem hm (hb hu))
    exact hp ⟨z, hz⟩
  have he : x = y := by
    by_cases h : x = tip
    · by_cases g : y = tip
      · exact h.trans g.symm
      exact (unique hy hx g).symm
    exact unique hx hy h
  subst y
  exact ⟨x, hx, specializes_rfl, specializes_rfl⟩

/-- Directed ultrafilter limits give compact intersections of compact saturated sets. -/
theorem coherent : CoherentSpace Space := coherentSpace_of_directed_limits directed_limits

end TopologyByExample.EndFan
