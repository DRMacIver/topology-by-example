/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Theorems.SeparationMore

/-!
# Columns and graphs in βℕ

Write ℕ as a grid. Take its principal points, an ultrafilter limit of each column,
and the limits along the same ultrafilter of all graphs across the columns. The two
sets of limits are closed in the subspace but cannot be separated. A neighbourhood
of the column limits contains a graph of principal points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SubspaceExperiment.BetaGrid

open StoneCechRemainder

private def col (n : ℕ) := (columnPoint n).val

private def graph (f : ℕ → ℕ) := (hyperfilter ℕ).map (fun n ↦ Nat.pair n (f n))

/-- The principal points together with a limit of each column and of every graph. -/
def grid : Set (Ultrafilter ℕ) := range pure ∪ range col ∪ range graph

private def proj (u : Ultrafilter ℕ) := u.map fun k ↦ (Nat.unpair k).1

private theorem proj_graph (f : ℕ → ℕ) : proj (graph f) = hyperfilter ℕ := by
  simp only [proj, graph, Ultrafilter.map_map, Function.comp_def, Nat.unpair_pair,
    Ultrafilter.map_id']

private theorem ne_principal (n : ℕ) : (pure n : Ultrafilter ℕ) ≠ hyperfilter ℕ :=
  fun h ↦ (finite_singleton n).notMem_hyperfilter (h ▸ Ultrafilter.mem_pure.mpr rfl)

private theorem avoids_column (f : ℕ → ℕ) (m : ℕ) :
    range (fun n ↦ Nat.pair n (f n)) ∉ col m := by
  intro h
  have ht : (Nat.pair m) ⁻¹' range (fun n ↦ Nat.pair n (f n)) ∈ hyperfilter ℕ :=
    Ultrafilter.mem_map.mp h
  refine (finite_singleton (f m)).notMem_hyperfilter (mem_of_superset ht ?_)
  rintro k ⟨n, he⟩
  obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp he
  rfl

private def columns : Set grid := Subtype.val ⁻¹' range col
private def graphs : Set grid := (proj ∘ Subtype.val) ⁻¹' {hyperfilter ℕ}

private theorem closed_columns : IsClosed columns := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  rintro ⟨p, hp⟩ h
  rcases hp with (ht | ht) | ⟨f, rfl⟩
  · refine ⟨_, ?_, isOpen_range_pure.preimage continuous_subtypeVal, ht⟩
    rintro q hq ⟨n, hn⟩
    exact (columnPoint n).property (show col n ∈ range pure by rw [hn]; exact hq)
  · exact (h ht).elim
  · let S := range fun n ↦ Nat.pair n (f n)
    refine ⟨_, ?_, (ultrafilter_isOpen_basic S).preimage continuous_subtypeVal, ?_⟩
    · rintro q hq ⟨n, hn⟩
      exact avoids_column f n (hn.symm ▸ (show S ∈ q.val from hq))
    · exact Ultrafilter.mem_map.mpr (by rw [preimage_range]; exact univ_mem)

private theorem choose_grid_point {U : Set (Ultrafilter ℕ)} (hu : IsOpen U) {f : ℕ → ℕ}
    (h : (hyperfilter ℕ).map f ∈ U) : ∃ n, pure (f n) ∈ U :=
  Ultrafilter.nonempty_of_mem (Ultrafilter.mem_map.mp
    ((Ultrafilter.tendsto_pure_self _).eventually (hu.mem_nhds h)))

/-- A countable closed set and a disjoint closed set with no disjoint open neighbourhoods. -/
theorem obstruction :
    ∃ A B : Set grid, A.Countable ∧ IsClosed A ∧ IsClosed B ∧ Disjoint A B ∧
      ¬SeparatedNhds A B := by
  refine ⟨columns, graphs, (countable_range col).preimage Subtype.val_injective, closed_columns,
    isClosed_singleton.preimage (continuous_columnProjection.comp continuous_subtypeVal), ?_, ?_⟩
  · apply disjoint_left.mpr
    rintro x ⟨n, hn⟩ (hx : proj x.val = hyperfilter ℕ)
    exact ne_principal n ((columnProjection_columnPoint n).symm.trans
      ((congrArg proj hn).trans hx))
  rintro ⟨U, V, hu, hv, hU, hV, hd⟩
  obtain ⟨U', hu', rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨V', hv', rfl⟩ := isOpen_induced_iff.mp hv
  have hm (n : ℕ) : col n ∈ U' :=
    hU (show (⟨col n, .inl (.inr (mem_range_self n))⟩ : grid) ∈ columns from mem_range_self n)
  choose f hf using fun n ↦ choose_grid_point hu' (f := Nat.pair n) (hm n)
  have hg : graph f ∈ V' :=
    hV (show (⟨graph f, .inr (mem_range_self f)⟩ : grid) ∈ graphs from proj_graph f)
  obtain ⟨n, hn⟩ := choose_grid_point hv' (f := fun n ↦ Nat.pair n (f n)) hg
  let x : grid := ⟨pure (Nat.pair n (f n)), .inl (.inl (mem_range_self _))⟩
  exact disjoint_left.mp hd (show x.val ∈ U' from hf n) hn

/-- The grid with its two sets of limits is not pseudonormal. -/
theorem not_pseudonormal : ¬PseudonormalSpace grid := by
  obtain ⟨_, _, hc, ha, hb, hd, h⟩ := obstruction
  exact fun hX ↦ h (hX.out hc ha hb hd)

/-- This subspace contains all principal points. -/
theorem dense : Dense grid :=
  denseRange_pure.mono fun _ h ↦ .inl (.inl h)

/-- The subspace meets the remainder over the zeroth column in just one point. -/
theorem not_open : ¬IsOpen grid := by
  intro ho
  have hzero : IsOpen ({pure 0} : Set (Ultrafilter ℕ)) := by
    convert ultrafilter_isOpen_basic {0} using 1
    ext p
    exact ⟨by rintro rfl; exact Ultrafilter.mem_pure.mpr rfl,
      fun h ↦ Ultrafilter.eq_of_le (le_pure_iff.mpr h)⟩
  let U : Set StoneCechRemainder := Subtype.val ⁻¹' (grid ∩ proj ⁻¹' {pure 0})
  have hu : IsOpen U :=
    (ho.inter (hzero.preimage continuous_columnProjection)).preimage continuous_subtypeVal
  have hm : columnPoint 0 ∈ U := ⟨.inl (.inr (mem_range_self 0)), columnProjection_columnPoint 0⟩
  obtain ⟨_, ⟨A, rfl⟩, hA, hsub⟩ := isTopologicalBasis_basic.mem_nhds_iff.mp (hu.mem_nhds hm)
  obtain ⟨v, hv, hne⟩ := exists_ne_mem_basic _ hA
  obtain ⟨(hp | ⟨n, hn⟩) | ⟨f, hf⟩, hz : proj v.val = pure 0⟩ := hsub hv
  · exact v.property hp
  · have he : (pure n : Ultrafilter ℕ) = pure 0 :=
      (columnProjection_columnPoint n).symm.trans ((congrArg proj hn).trans hz)
    obtain rfl := Ultrafilter.pure_injective he
    exact hne (Subtype.ext hn.symm)
  · exact ne_principal 0 (hz.symm.trans ((congrArg proj hf.symm).trans (proj_graph f)))

end TopologyByExample.SubspaceExperiment.BetaGrid
