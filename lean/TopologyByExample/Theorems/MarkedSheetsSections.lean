/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedSheetsTransfer
public import TopologyByExample.Spaces.FiniteRSWSum
import all TopologyByExample.Spaces.RSWPol
import all TopologyByExample.Theorems.PolishSpacesCore
import all TopologyByExample.Theorems.PolishSpacesAtlasBase

/-!
# Marked examples of each positive covering dimension

A finite tuple of d real numbers misses some member of a fixed family of d+1
disjoint dense translates of the rationals. This improves the finite cover
argument for the finite-coordinate Rubin–Schori–Walsh sections to the sharp
dimension bound. Finite marked sheets preserve the dimension in every degree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace Function

namespace TopologyByExample.MarkedSheets

open PolishSpaces

/-- A cover by d+1 zero-dimensional subspaces gives a bound of d. -/
public theorem coveringDimLe_of_zero_cover {X : Type*} [MetricSpace X]
    [SecondCountableTopology X] {d : ℕ} (A : Fin (d + 1) → Set X)
    (hA : (⋃ k, A k) = univ) (hz : ∀ k, ZeroDimensionalSpace (A k)) : CoveringDimLe X d := by
  classical
  intro m U ho hu
  choose V hv hd hs hc using fun k ↦
    @metric_open_disjoint_cover_of_zd_subset X _ _ m (A k) (hz k) U ho
      (hu.symm ▸ subset_univ (A k))
  refine ⟨fun i ↦ ⋃ k, V k i, fun i ↦ isOpen_iUnion fun k ↦ hv k i,
    fun i ↦ iUnion_subset fun k ↦ hs k i, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · obtain ⟨k, hk⟩ := mem_iUnion.mp (hA.symm ▸ mem_univ x : x ∈ ⋃ k, A k)
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc k hk)
    exact mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨k, hi⟩⟩
  · let J := {i | x ∈ ⋃ k, V k i}
    choose f hf using fun i : J ↦ mem_iUnion.mp i.property
    have h : Injective f := by
      intro i j he
      apply Subtype.ext
      by_contra hn
      exact disjoint_left.mp (hd (f i) hn) (hf i) (he.symm ▸ hf j)
    change Nat.card J ≤ d + 1
    simpa only [Nat.card_fin] using Nat.card_le_card_of_injective f h

private def avoid (i : ℕ) := {x : unitInterval | Irrational ((x : ℝ) - i * √2)}

private theorem zero_avoid (i : ℕ) : ZeroDimensionalSpace (avoid i) := by
  apply zeroDimensional_of_embedding_real_dense_compl
    ((Homeomorph.subRight ((i : ℝ) * √2)).isEmbedding.comp
      (IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal))
  apply (Rat.denseRange_cast (𝕜 := ℝ)).mono
  rintro _ hx ⟨x, rfl⟩
  exact x.property hx

private theorem unique_miss {x : unitInterval} {i j : ℕ} (hi : x ∉ avoid i) (hj : x ∉ avoid j) :
    i = j := by
  obtain ⟨p, hp⟩ := not_not.mp hi
  obtain ⟨q, hq⟩ := not_not.mp hj
  by_contra hn
  have he : (i : ℤ) - j ≠ 0 := sub_ne_zero.mpr (by exact_mod_cast hn)
  apply irrational_sqrt_two.intCast_mul he
  refine ⟨q - p, ?_⟩
  rw [Rat.cast_sub, Int.cast_sub, Int.cast_natCast, Int.cast_natCast, hp, hq]
  ring

private theorem exists_avoid {d : ℕ} (x : Fin d → unitInterval) :
    ∃ k : Fin (d + 1), ∀ i, x i ∈ avoid k := by
  by_contra! h
  choose f hf using h
  have hi : Injective f := by
    intro i j he
    exact Fin.ext (unique_miss (he ▸ hf i) (hf j))
  have hc := Fintype.card_le_of_injective f hi
  rw [Fintype.card_fin, Fintype.card_fin] at hc
  omega

/-- A separable metrizable subspace of a d-cube times a zero-dimensional space has
covering dimension at most d. The argument only needs an inducing map. -/
public theorem coveringDimLe_cube {X Y : Type*} [MetricSpace X] [SecondCountableTopology X]
    [TopologicalSpace Y] [ZeroDimensionalSpace Y] {d : ℕ} {e : X → (Fin d → unitInterval) × Y}
    (he : IsInducing e) : CoveringDimLe X d := by
  let A (k : Fin (d + 1)) := {x : X | ∀ i, (e x).1 i ∈ avoid k}
  apply coveringDimLe_of_zero_cover A
  · exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr (exists_avoid (e x).1)
  intro k
  have := zero_avoid k.val
  let B := (Fin d → avoid k) × Y
  let f (x : A k) : B := (fun i ↦ ⟨(e x.val).1 i, x.property i⟩, (e x.val).2)
  let g (b : B) := (fun i ↦ (b.1 i).val, b.2)
  have hc : Continuous (fun x : A k ↦ e x.val) := he.continuous.comp continuous_subtypeVal
  have hf : Continuous f :=
    (continuous_pi fun i ↦ ((continuous_apply i).comp hc.fst).subtype_mk _).prodMk hc.snd
  have hg : Continuous g :=
    (continuous_pi fun i ↦ continuous_subtypeVal.comp
      ((continuous_apply i).comp continuous_fst)).prodMk continuous_snd
  have hi : IsInducing (g ∘ f) := he.comp IsInducing.subtypeVal
  exact (IsInducing.of_comp hf hg hi).hasSmallInductiveDimensionLT inferInstance

open FiniteRSW RSWPol

/-- In the d-coordinate section, forgetting the forced coordinates and the seed level
gives an inducing map into the product of the d-cube and a Cantor space. -/
public theorem cut_coordinate_map (d : ℕ) :
    IsInducing (fun x : Cut d ↦ ((fun i : Fin d ↦ x.val.1 i), x.val.2.1)) := by
  let f (x : Cut d) := ((fun i : Fin d ↦ x.val.1 i), x.val.2.1)
  let g (q : (Fin d → unitInterval) × CantorCode) : AmbY := (padCube d q.1, q.2, s₀)
  have hf : Continuous f :=
    (continuous_pi fun i ↦ (continuous_apply i.val).comp continuous_subtypeVal.fst).prodMk
      continuous_subtypeVal.snd.fst
  have hg : Continuous g :=
    ((continuous_padCube d).comp continuous_fst).prodMk (continuous_snd.prodMk continuous_const)
  have h : g ∘ f = Subtype.val := by
    funext x
    apply Prod.ext
    · funext i
      by_cases hi : i < d
      · simp [f, g, padCube, hi]
      simpa [f, g, padCube, hi] using (x.property.2.2 i (le_of_not_gt hi)).symm
    · exact Prod.ext rfl (Subtype.ext x.property.2.1.symm)
  exact IsInducing.of_comp hf hg (h.symm ▸ IsInducing.subtypeVal)

/-- Each d-coordinate section has dimension at most d. -/
public theorem coveringDimLe_cut (d : ℕ) : CoveringDimLe (Cut d) d :=
  let _ : MetricSpace (Cut d) := metrizableSpaceMetric _
  coveringDimLe_cube (X := Cut d) (Y := CantorCode) (d := d) (cut_coordinate_map d)

/-- The positive-dimensional sections are infinite, hence admissible roots. -/
public theorem infinite_cut (d : ℕ) : Infinite (Cut (d + 1)) := by
  by_contra h
  rw [not_infinite_iff_finite] at h
  exact not_coveringDimLe d
    (zeroDimensional_lindelof_coveringDimLe_zero.mono (Nat.zero_le d))

attribute [local instance] infinite_cut cut_totallySeparated

/-- For every positive dimension and positive number of sheets there is an extension of
exactly that dimension. -/
public theorem dimension_of_cut (d n : ℕ) [NeZero n] :
    CoveringDimLe (Space (Cut (d + 1)) n) (d + 1) ∧ ¬CoveringDimLe (Space (Cut (d + 1)) n) d :=
  ⟨coveringDimLe_of_base _ n (Nat.succ_pos d) (coveringDimLe_cut _),
    fun h ↦ not_coveringDimLe d ((coveringDimLe_iff _ n d).mp h).2⟩

end TopologyByExample.MarkedSheets
