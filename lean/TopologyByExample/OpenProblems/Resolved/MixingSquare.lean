/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ContinuaAndDimension
public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.MixingSuspension
import TopologyByExample.OpenProblems.Resolved.RankOneShift
import Mathlib.Tactic

/-!
# An indecomposable continuum and its square

The suspension `X` of a minimal subshift whose product with its inverse is transitive is an
indecomposable and hereditarily unicoherent metric continuum. The pairs of points of `X` whose
phases have a sum in a given arc of the circle form a continuum. Two disjoint arcs give two
disjoint subcontinua of `X × X` with nonempty interiors, and two complementary arcs show that the
second symmetric product of `X` is not unicoherent. This answers questions of F. B. Jones,
E. Castañeda and A. Illanes. For products of two different continua the answer to the question of
Jones is reported to follow from a theorem of Illanes on products of solenoids.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.MixingSquare

open MixingSuspension RankOneShift

/-- The continuum. -/
private abbrev X : Type := Susp system

/-- The pairs of points whose phases have a sum in an arc. -/
private def Z (c d : ℝ) : Set (X × X) :=
  {z | phase system z.1 + phase system z.2 ∈ ((↑) : ℝ → UnitAddCircle) '' Icc c d}

private theorem interior_Z {c d : ℝ} (hcd : c < d) : (interior (Z c d)).Nonempty := by
  obtain ⟨u, hu⟩ := exists_between hcd
  obtain ⟨ω⟩ : Nonempty Shift := inferInstance
  refine ⟨(pt system ω u, pt system ω 0), mem_interior.2
    ⟨{z | phase system z.1 + phase system z.2 ∈ ((↑) : ℝ → UnitAddCircle) '' Ioo c d},
      fun z hz ↦ image_mono Ioo_subset_Icc_self hz, ?_, u, hu, ?_⟩⟩
  · exact (QuotientAddGroup.isOpenMap_coe _ isOpen_Ioo).preimage
      ((continuous_phase.comp continuous_fst).add (continuous_phase.comp continuous_snd))
  · rw [phase_pt, phase_pt, ← AddCircle.coe_add, add_zero]

private theorem disjoint_Z : Disjoint (Z (1 / 2) (9 / 10)) (Z 0 (2 / 5)) := by
  refine disjoint_left.2 ?_
  rintro z ⟨u, hu, h⟩ ⟨v, hv, h'⟩
  obtain ⟨n, hn⟩ := coe_eq (h.trans h'.symm)
  have h1 : (0 : ℝ) < n := by linarith [hu.1, hv.2]
  have h2 : (n : ℝ) < 1 := by linarith [hu.2, hv.1]
  have h3 : 0 < n := by exact_mod_cast h1
  have h4 : n < 1 := by exact_mod_cast h2
  omega

/-- There is an indecomposable metric continuum `X` and a subcontinuum `W` of `X × X` with
nonempty interior such that `T(W) ≠ X × X`. -/
public theorem op4034 :
    ¬ PearlTopologyProceedings2.Lewis153JonesIndecomposableSquareSubcontinuumInteriorFullT := by
  intro H
  obtain ⟨z, hz⟩ := interior_Z (show (1 / 2 : ℝ) < 9 / 10 by norm_num)
  have hW := isContinuum_sum system (show (0 : ℝ) ≤ 2 / 5 by norm_num)
  have hK := isContinuum_sum system (show (1 / 2 : ℝ) ≤ 9 / 10 by norm_num)
  have h1 := H X (Z 0 (2 / 5)) (isMetricContinuum system) (isIndecomposableContinuum system)
    hW.1 hW.2 (interior_Z (by norm_num))
  have h2 : z ∈ PearlTopologyProceedings2.JonesT (Z 0 (2 / 5)) := h1 ▸ mem_univ z
  exact (h2 _ hK.1 hK.2 hz).ne_empty disjoint_Z.inter_eq

/-- There are indecomposable continua `X` and `Y` and a subcontinuum `W` of `X × Y` with nonempty
interior such that `T(W) ≠ X × Y`. -/
public theorem op2887 :
    ¬ HoustonAndNadlerContinua.JonesProductIndecomposableSubcontinuumNonemptyInteriorFullT :=
  fun H ↦ op4034 fun X _ W _ hX hW hWc hWi ↦ H X X hX hX W hW hWc hWi

/-- The unordered pair of two points. -/
private def pair (z : X × X) : SymmetricProductSpace X 2 :=
  ⟨⟨{z.1, z.2}, (toFinite _).isClosed, z.1, Or.inl rfl⟩, toFinite _,
    (ncard_insert_le _ _).trans (by rw [ncard_singleton])⟩

private theorem continuous_pair : Continuous pair := by
  refine continuous_induced_rng.2 (continuous_generateFrom_iff.2 ?_)
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · have h : {z : X × X | ({z.1, z.2} : Set X) ⊆ U} = U ×ˢ U := by
      ext z; simp [insert_subset_iff]
    change IsOpen {z : X × X | ({z.1, z.2} : Set X) ⊆ U}
    rw [h]
    exact hU.prod hU
  · have h : {z : X × X | (({z.1, z.2} : Set X) ∩ U).Nonempty} =
        Prod.fst ⁻¹' U ∪ Prod.snd ⁻¹' U := by
      ext z
      constructor
      · rintro ⟨x, rfl | rfl, hx⟩
        exacts [Or.inl hx, Or.inr hx]
      · rintro (hx | hx)
        exacts [⟨_, Or.inl rfl, hx⟩, ⟨_, Or.inr rfl, hx⟩]
    change IsOpen {z : X × X | (({z.1, z.2} : Set X) ∩ U).Nonempty}
    rw [h]
    exact (hU.preimage continuous_fst).union (hU.preimage continuous_snd)

private theorem pair_surjective (F : SymmetricProductSpace X 2) : ∃ z, pair z = F := by
  obtain ⟨⟨F, hF, x, hx⟩, hfin, hcard⟩ := F
  suffices h : ∃ y, F = {x, y} by
    obtain ⟨y, rfl⟩ := h
    exact ⟨(x, y), rfl⟩
  by_cases h : ∃ y ∈ F, y ≠ x
  · obtain ⟨y, hy, hyx⟩ := h
    refine ⟨y, (eq_of_subset_of_ncard_le (insert_subset hx (singleton_subset_iff.2 hy)) ?_
      hfin).symm⟩
    rw [ncard_pair hyx.symm]
    exact hcard
  · push Not at h
    refine ⟨x, ?_⟩
    rw [pair_eq_singleton]
    exact Subset.antisymm (fun y hy ↦ h y hy) (singleton_subset_iff.2 hx)

/-- The sum of the phases. -/
private noncomputable def total (z : X × X) : UnitAddCircle := phase system z.1 + phase system z.2

private theorem total_eq {z w : X × X} (h : pair z = pair w) : total z = total w := by
  have h1 : ({z.1, z.2} : Set X) = {w.1, w.2} := congrArg (fun F ↦ F.val.val) h
  rcases pair_eq_pair_iff.1 h1 with ⟨h2, h3⟩ | ⟨h2, h3⟩
  · unfold total; rw [h2, h3]
  · unfold total; rw [h2, h3, add_comm]

private theorem not_isUnicoherent : ¬ IsUnicoherent (SymmetricProductSpace X 2) := by
  rintro ⟨⟨-, -, -, _⟩, H⟩
  have hA := isContinuum_sum system (show (0 : ℝ) ≤ 1 / 2 by norm_num)
  have hB := isContinuum_sum system (show (1 / 2 : ℝ) ≤ 1 by norm_num)
  have hconn := H (pair '' Z 0 (1 / 2)) (pair '' Z (1 / 2) 1)
    ⟨hA.1.image continuous_pair, hA.2.image _ continuous_pair.continuousOn⟩
    ⟨hB.1.image continuous_pair, hB.2.image _ continuous_pair.continuousOn⟩ (by
      refine eq_univ_of_forall fun F ↦ ?_
      obtain ⟨z, rfl⟩ := pair_surjective F
      obtain ⟨t, ht⟩ := QuotientAddGroup.mk_surjective (total z)
      have h1 : ((Int.fract t : ℝ) : UnitAddCircle) = total z := by
        rw [← ht, ← sub_eq_zero]
        change ((Int.fract t : ℝ) : UnitAddCircle) - (t : UnitAddCircle) = 0
        rw [← AddCircle.coe_sub, AddCircle.coe_eq_zero_iff]
        exact ⟨-⌊t⌋, by
          rw [zsmul_eq_mul, mul_one, Int.cast_neg]; linarith [Int.self_sub_floor t]⟩
      rcases le_total (Int.fract t) (1 / 2) with h | h
      · exact Or.inl ⟨z, ⟨_, ⟨Int.fract_nonneg t, h⟩, h1⟩, rfl⟩
      · exact Or.inr ⟨z, ⟨_, ⟨h, (Int.fract_lt_one t).le⟩, h1⟩, rfl⟩)
  let P (u : UnitAddCircle) : Set (SymmetricProductSpace X 2) := pair '' {z | total z = u}
  have hcl (u) : IsClosed (P u) := by
    have h1 : IsClosed {z : X × X | total z = u} := isClosed_eq
      ((continuous_phase.comp continuous_fst).add (continuous_phase.comp continuous_snd))
      continuous_const
    exact (h1.isCompact.image continuous_pair).isClosed
  have hne01 : ((0 : ℝ) : UnitAddCircle) ≠ ((1 / 2 : ℝ) : UnitAddCircle) := by
    intro h
    obtain ⟨n, hn⟩ := coe_eq h
    have h2 : ((-(2 * n) : ℤ) : ℝ) = (1 : ℤ) := by push_cast; linarith
    have h3 : -(2 * n) = 1 := by exact_mod_cast h2
    omega
  have hone : ((1 : ℝ) : UnitAddCircle) = ((0 : ℝ) : UnitAddCircle) :=
    (AddCircle.coe_period 1).trans (AddCircle.coe_zero 1).symm
  have hsub : pair '' Z 0 (1 / 2) ∩ pair '' Z (1 / 2) 1 ⊆ P ((0 : ℝ)) ∪ P ((1 / 2 : ℝ)) := by
    rintro _ ⟨⟨z, ⟨u, hu, h⟩, rfl⟩, w, ⟨v, hv, h'⟩, hzw⟩
    have h1 : (u : UnitAddCircle) = v := h.trans ((total_eq hzw).symm.trans h'.symm)
    obtain ⟨n, hn⟩ := coe_eq h1
    have h2 : (n : ℝ) ≤ 0 := by linarith [hu.2, hv.1]
    have h3 : (-1 : ℝ) ≤ n := by linarith [hu.1, hv.2]
    have h4 : n ≤ 0 := by exact_mod_cast h2
    have h5 : -1 ≤ n := by exact_mod_cast h3
    obtain rfl | rfl : n = 0 ∨ n = -1 := by omega
    · have h6 : u = 1 / 2 := by rw [Int.cast_zero] at hn; linarith [hu.2, hv.1]
      exact Or.inr ⟨z, h.symm.trans (h6 ▸ rfl), rfl⟩
    · have h6 : u = 0 := by push_cast at hn; linarith [hu.1, hv.2]
      exact Or.inl ⟨z, h.symm.trans (h6 ▸ rfl), rfl⟩
  obtain ⟨ω⟩ : Nonempty Shift := inferInstance
  have htot (u : ℝ) : total (pt system ω u, pt system ω 0) = u := by
    unfold total; rw [phase_pt, phase_pt, ← AddCircle.coe_add, add_zero]
  have hmem {u : ℝ} (hu : u ∈ Icc (0 : ℝ) (1 / 2)) (hu' : (u : UnitAddCircle) ∈
      ((↑) : ℝ → UnitAddCircle) '' Icc (1 / 2) 1) : pair (pt system ω u, pt system ω 0) ∈
        pair '' Z 0 (1 / 2) ∩ pair '' Z (1 / 2) 1 :=
    ⟨⟨_, ⟨u, hu, (htot u).symm⟩, rfl⟩, _, (htot u ▸ hu' : total _ ∈ _), rfl⟩
  obtain ⟨F, -, ⟨z, hz, rfl⟩, w, hw, hzw⟩ := isPreconnected_closed_iff.1 hconn.isPreconnected
    _ _ (hcl _) (hcl _) hsub
    ⟨_, hmem ⟨le_rfl, by norm_num⟩ ⟨1, ⟨by norm_num, le_rfl⟩, hone⟩, _, htot 0, rfl⟩
    ⟨_, hmem ⟨by norm_num, le_rfl⟩ ⟨1 / 2, ⟨le_rfl, by norm_num⟩, rfl⟩, _, htot (1 / 2), rfl⟩
  exact hne01 (hz.symm.trans ((total_eq hzw).symm.trans hw))

/-- There is an indecomposable metric continuum whose second symmetric product is not
unicoherent. -/
public theorem op4197 : ContinuaAndDimension.IndecomposableSecondSymmetricProductUnicoherent :=
  ⟨X, _, isMetricContinuum system, isIndecomposableContinuum system, not_isUnicoherent⟩

/-- There is a hereditarily unicoherent metric continuum whose second symmetric product is not
unicoherent. -/
public theorem op3328 : Opit2Ch18To37.CastanedaHereditarilyUnicoherentNonUnicoherentF2 :=
  ⟨X, _, isMetricContinuum system, isHereditarilyUnicoherent system, not_isUnicoherent⟩

end TopologyByExample.OpenProblems.Resolved.MixingSquare
