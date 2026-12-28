/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SpikedHurewiczSet
public import TopologyByExample.Theorems.CantorCopies
public import TopologyByExample.Theorems.FilterSubspaces
public import TopologyByExample.Theorems.HurewiczSelection
public import TopologyByExample.Theorems.OmegaSelectionPowers

/-!
# A Menger filter in Cantor space

Take the characteristic functions of members of a free filter with finite
selections and prescribed gaps. All finite powers of this subspace are Menger,
but the tails of the coordinate cover obstruct Hurewicz selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function

namespace TopologyByExample.GapFilter

open SelectionPrinciples CoverGames SpikedSet

/-- Prescribed gaps prevent eventual coverage by the tails of coordinate covers. -/
theorem points_not_hurewicz {F : Filter ℕ} (hf : CofiniteBasis F) (hg : Gaps F) :
    ¬Hurewicz (points F) := by
  intro h
  have := hf.1
  let U (n : ℕ) (i : Ici n) := {x : points F | x.val i.val = true}
  have ho (n : ℕ) (i : Ici n) : IsOpen (U n i) := by
    have hc : Continuous fun x : points F ↦ x.val i.val :=
      (continuous_apply i.val).comp continuous_subtypeVal
    exact (isOpen_discrete ({true} : Set Bool)).preimage hc
  have hc (n : ℕ) (x : points F) : ∃ i, x ∈ U n i := by
    have hn : Ici n ∈ F := hf.2 (by rw [Nat.cofinite_eq_atTop]; exact Ici_mem_atTop n)
    obtain ⟨i, hi, hx⟩ := Filter.nonempty_of_mem (inter_mem hn (mem_of_point x))
    exact ⟨⟨i, hi⟩, hx⟩
  obtain ⟨S, hs⟩ := h.select U ho hc
  obtain ⟨A, ha, hgap⟩ := hg (fun n ↦ (S n).sup Subtype.val)
  obtain ⟨k, hk⟩ := eventually_atTop.mp (hs (point A ha))
  obtain ⟨n, hn, hd⟩ := hgap k
  obtain ⟨i, hi, hA⟩ := hk n hn
  exact disjoint_left.mp hd ((point_apply A ha i.val).mp hA)
    ⟨i.property, Finset.le_sup (f := Subtype.val) hi⟩

namespace CantorExample

/-- The subspace of characteristic functions of members of the chosen filter. -/
abbrev Space := ↥SpikedFilter.filterSet

/-- The constant true function belongs to the filter. -/
theorem nonempty : Nonempty Space := ⟨point univ univ_mem⟩

/-- The common compact upper cones give Menger selection in all finite powers. -/
theorem omega_menger : Wins .omega .fin .sequence Space :=
  SpikedFilter.omegaMenger_set

/-- This subspace of Cantor space fails Hurewicz selection. -/
theorem not_hurewicz : ¬Hurewicz Space :=
  points_not_hurewicz exists_menger_filter_zfc.choose_spec.1
    exists_menger_filter_zfc.choose_spec.2.1

/-- The version with isolated points contains the same closed base. -/
theorem isolated_not_hurewicz : ¬Hurewicz SpikedFilter.Isolated :=
  fun h ↦ not_hurewicz (h.of_closedEmbedding (isClosedEmbedding_base spikes_pos))

/-- The version with a dense countable set also contains the same closed base. -/
theorem dense_not_hurewicz : ¬Hurewicz SpikedFilter.Dense :=
  fun h ↦ not_hurewicz (h.of_closedEmbedding (isClosedEmbedding_base grid_pos))

/-- Vary the bits off a member with infinite complement to obtain a Cantor copy. -/
theorem contains_cantor : ContainsCantorSet Space := by
  classical
  obtain ⟨A, ha, hg⟩ := exists_menger_filter_zfc.choose_spec.2.1 id
  have hinf : (Aᶜ : Set ℕ).Infinite := by
    intro hf
    obtain ⟨k, hk⟩ := hf.bddAbove
    obtain ⟨n, hn, hd⟩ := hg (k + 1)
    exact (Nat.not_succ_le_self k) (hn.trans (hk (show n ∈ Aᶜ from fun h ↦
      disjoint_left.mp hd h ⟨le_rfl, le_rfl⟩)))
  let e : ℕ → ℕ := fun n ↦ (hinf.natEmbedding _ n).val
  have he : Injective e := Subtype.val_injective.comp (hinf.natEmbedding _).injective
  let f (x : ℕ → Bool) (n : ℕ) := if n ∈ range e then x (invFun e n) else true
  have hm (x : ℕ → Bool) : f x ∈ SpikedFilter.filterSet := by
    refine mem_of_superset ha fun n hn ↦ ?_
    have hr : n ∉ range e := by
      rintro ⟨i, rfl⟩
      exact (hinf.natEmbedding _ i).property hn
    exact ite_eq_right hr
  have hc : Continuous f := by
    refine continuous_pi fun n ↦ ?_
    by_cases hn : n ∈ range e
    · simp only [f, ite_eq_left hn]
      exact continuous_apply _
    simp only [f, ite_eq_right hn]
    exact continuous_const
  refine ⟨_, ((hc.subtype_mk hm).isClosedEmbedding ?_).isEmbedding⟩
  intro x y h
  funext i
  have heq := congrFun (congrArg Subtype.val h) (e i)
  simpa only [f, ite_eq_left (mem_range_self i), leftInverse_invFun he i] using heq

/-- The filter has distinct members. -/
theorem nontrivial : Nontrivial Space := by
  obtain ⟨f, hf⟩ := contains_cantor
  exact hf.injective.nontrivial

/-- The isolated additions preserve the copy of the Cantor set in the base. -/
theorem isolated_cantor : ContainsCantorSet SpikedFilter.Isolated :=
  contains_cantor.embedding (isClosedEmbedding_base spikes_pos).isEmbedding

/-- The dense additions preserve the copy of the Cantor set in the base. -/
theorem dense_cantor : ContainsCantorSet SpikedFilter.Dense :=
  contains_cantor.embedding (isClosedEmbedding_base grid_pos).isEmbedding

end CantorExample

end TopologyByExample.GapFilter
