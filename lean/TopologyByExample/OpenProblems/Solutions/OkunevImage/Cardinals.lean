/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.Spaces.DoubleArrow
import Mathlib.Topology.Order.LeftRightNhds

/-!
# Comparing the cardinal invariants of the two spaces

Every subspace of the double arrow is separable. Project it onto the unit interval and
choose countable subsets approximating each projected point from the left and from the
right, respectively. Above these two countable sets take all points in the subspace.
The order neighborhoods of lower and upper arrow points show that this countable set
is dense. The double arrow is also hereditarily Lindelöf. Both properties pass to
countable topological sums. Consequently the sum has countable spread, hereditary
density, and hereditary Lindelöf degree.

In the one-point compactification of an uncountable discrete space, the original
discrete space is a subspace whose density, Lindelöf degree and cardinality coincide.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

noncomputable section
open Topology TopologicalSpace Set Cardinal Function
open scoped Cardinal
namespace TopologyByExample.OpenProblems.Solutions.OkunevInvariants
open DoubleArrow
/-- Countably many disjoint copies of the double arrow. -/
abbrev X := ℕ × DoubleArrow
/-- The cardinality of the unit interval, with discrete topology. -/
abbrev D := WithDiscreteTopology unitInterval
/-- The one-point compactification of the discrete space. -/
abbrev Y := _root_.OnePoint D

private theorem arrow_dense (S : Set DoubleArrow) :
    ∃ d ⊆ S, d.Countable ∧ S ⊆ closure d := by
  classical
  let E := proj '' S
  obtain ⟨l, hl, hcl, hLl⟩ := exists_countable_subset_mem_closure_inter_Iic E
  obtain ⟨r, hr, hcr, hLr⟩ := exists_countable_subset_mem_closure_inter_Ici E
  let d := S ∩ proj ⁻¹' (l ∪ r)
  refine ⟨d, inter_subset_left, (countable_proj_preimage (hcl.union hcr)).mono inter_subset_right,
    fun p hp => mem_closure_iff.mpr fun U hU hpU => ?_⟩
  induction p using DoubleArrow.induction with
  | lower x hx =>
    obtain ⟨a, ha, hsub⟩ := exists_Ioc_subset_of_mem_nhds (hU.mem_nhds hpU)
      ⟨upper 0 zero_lt_one, by simpa using hx⟩
    have hax : proj a < x := by induction a using DoubleArrow.induction <;> simpa using ha
    obtain ⟨z, hz, hzl, hzx⟩ := mem_closure_iff.mp (hLl x ⟨_, hp, rfl⟩) _
      isOpen_Ioi hax
    rcases (show z ≤ x from hzx).lt_or_eq with h | rfl
    · obtain ⟨b, hb, hzb⟩ := hl hzl
      have hab : a < b := lt_of_proj_lt (hzb ▸ hz)
      have hbu : b < lower x hx := lt_of_proj_lt (by simpa [hzb] using h)
      exact ⟨b, hsub ⟨hab, hbu.le⟩, hb, Or.inl (hzb.symm ▸ hzl)⟩
    · exact ⟨_, hpU, hp, Or.inl hzl⟩
  | upper x hx =>
    obtain ⟨a, ha, hsub⟩ := exists_Ico_subset_of_mem_nhds (hU.mem_nhds hpU)
      ⟨lower 1 zero_lt_one, by simpa using hx⟩
    have hax : x < proj a := by induction a using DoubleArrow.induction <;> simpa using ha
    obtain ⟨z, hz, hzr, hzx⟩ := mem_closure_iff.mp (hLr x ⟨_, hp, rfl⟩) _
      isOpen_Iio hax
    rcases (show x ≤ z from hzx).lt_or_eq with h | rfl
    · obtain ⟨b, hb, hzb⟩ := hr hzr
      have hba : b < a := lt_of_proj_lt (hzb ▸ hz)
      have hbu : upper x hx < b := lt_of_proj_lt (by simpa [hzb] using h)
      exact ⟨b, hsub ⟨hbu.le, hba⟩, hb, Or.inr (hzb.symm ▸ hzr)⟩
    · exact ⟨_, hpU, hp, Or.inr hzr⟩

private def slice (s : Set X) (n : ℕ) : Set DoubleArrow := {x | (n, x) ∈ s}
private theorem slices (s : Set X) : (⋃ n, Prod.mk n '' slice s n) = s := by
  ext p
  constructor
  · rintro h
    obtain ⟨_, _, hi, rfl⟩ := mem_iUnion.mp h
    exact hi
  · intro h
    exact mem_iUnion.mpr ⟨_, _, h, rfl⟩

private theorem row_cont (n : ℕ) : Continuous (Prod.mk n : DoubleArrow → X) :=
  continuous_const.prodMk continuous_id

private theorem sub_sep (s : Set X) : SeparableSpace s := by
  classical
  choose d hds hc hd using fun n => arrow_dense (slice s n)
  let a := ⋃ n, Prod.mk n '' d n
  have has : a ⊆ s := by
    intro x hx
    obtain ⟨n, y, hy, rfl⟩ := mem_iUnion.mp hx
    exact hds n hy
  have hac : a.Countable := countable_iUnion fun n => (hc n).image _
  have hcl : s ⊆ closure a := by
    rintro ⟨n, x⟩ hx
    have h := image_closure_subset_closure_image (row_cont n) (s := d n)
    exact closure_mono (subset_iUnion (fun n => Prod.mk n '' d n) n)
      (h ⟨x, hd n hx, rfl⟩)
  refine ⟨(Subtype.val ⁻¹' a), hac.preimage Subtype.val_injective, ?_⟩
  rw [Subtype.dense_iff, image_preimage_eq_of_subset]
  · exact hcl
  · simpa using has

private theorem sub_lind (s : Set X) : LindelofSpace s := by
  apply isLindelof_iff_lindelofSpace.mp
  rw [← slices s]
  exact isLindelof_iUnion fun n => (IsLindelof.of_coe (s := slice s n)).image (row_cont n)

private theorem spread_small : topSpread X ≤ ℵ₀ := by
  apply csSup_le'
  rintro _ ⟨s, hsd, rfl⟩
  exact mk_le_aleph0_iff.mpr ((isLindelof_iff_lindelofSpace.mpr (sub_lind s)).countable
    (isDiscrete_iff_discreteTopology.mp hsd)).to_subtype

private theorem hd_small : topHereditaryDensity X ≤ ℵ₀ := by
  apply ciSup_le
  intro s
  let := sub_sep s
  obtain ⟨d, hc, hd⟩ := exists_countable_dense s
  exact (csInf_le' (s := {κ | ∃ d : Set s, Dense d ∧ #d = κ}) ⟨d, hd, rfl⟩).trans
    (mk_le_aleph0_iff.mpr hc.to_subtype)

private theorem hl_small : topHereditaryLindelof X ≤ ℵ₀ := by
  apply ciSup_le
  intro s
  apply csInf_le'
  intro U ho hcov
  have hcover : (univ : Set s) ⊆ ⋃ u : U, (u : Set s) := by
    rw [iUnion_subtype, sUnion_eq_biUnion] at *
    exact le_of_eq hcov.symm
  obtain ⟨e, hc, he⟩ := (isLindelof_univ_iff.mpr (sub_lind s)).elim_countable_subcover
    (fun u : U => (u : Set s)) (fun u => ho _ u.property) hcover
  refine ⟨Subtype.val '' e, fun _ ⟨u, _, h⟩ => h ▸ u.property,
    mk_le_aleph0_iff.mpr (hc.image _).to_subtype, eq_univ_of_forall fun x => ?_⟩
  obtain ⟨u, hue, hxu⟩ := mem_iUnion₂.mp (he (mem_univ x))
  exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hue, hxu⟩

private abbrev points : Set Y := range (_root_.OnePoint.some : D → Y)
private def pointEquiv : D ≃ₜ points :=
  _root_.OnePoint.isOpenEmbedding_coe.isEmbedding.toHomeomorph
private instance : DiscreteTopology points := pointEquiv.discreteTopology
private theorem big_points : ¬ #points ≤ ℵ₀ := by
  rw [← mk_congr pointEquiv.toEquiv]
  rw [mk_congr (WithTopology.equiv unitInterval ⊥)]
  rw [mk_Icc_real zero_lt_one]
  exact aleph0_lt_continuum.not_ge

private theorem spread_big : #points ≤ topSpread Y := by
  unfold topSpread
  apply le_csSup
  · exact ⟨#Y, fun _ ⟨s, _, he⟩ => he ▸ mk_set_le s⟩
  · exact ⟨points, isDiscrete_iff_discreteTopology.mpr inferInstance, rfl⟩

private theorem hd_big : #points ≤ topHereditaryDensity Y := by
  refine le_trans ?_ (le_ciSup (f := fun s : Set Y => topDensity s) bddAbove_of_small points)
  apply le_csInf
  · exact ⟨_, univ, dense_univ, rfl⟩
  rintro κ ⟨s, hd, rfl⟩
  have he : s = Set.univ := (isClosed_discrete s).closure_eq.symm.trans hd.closure_eq
  simp [he]

private theorem hl_big : #points ≤ topHereditaryLindelof Y := by
  refine le_trans ?_ (le_ciSup (f := fun s : Set Y => topLindelofDegree s) bddAbove_of_small points)
  apply le_csInf
  · exact ⟨#(Set points), fun u _ hu => ⟨u, subset_rfl, mk_set_le u, hu⟩⟩
  intro κ hk
  let u : Set (Set points) := range fun x : points => {x}
  have hu : ⋃₀ u = Set.univ := eq_univ_of_forall fun x =>
    mem_sUnion.mpr ⟨{x}, ⟨x, rfl⟩, rfl⟩
  obtain ⟨v, hv, hvκ, he⟩ := hk u (fun _ _ => isOpen_discrete _) hu
  have hmem (x : points) : {x} ∈ v := by
    obtain ⟨w, hw, hx⟩ := mem_sUnion.mp (he ▸ mem_univ x)
    obtain ⟨y, rfl⟩ := hv hw
    exact mem_singleton_iff.mp hx ▸ hw
  let f (x : points) : v := ⟨{x}, hmem x⟩
  exact (mk_le_of_injective (f := f) fun x y h =>
    singleton_injective (Subtype.ext_iff.mp h)).trans hvκ

/-- The compactification has strictly larger spread than the sum. -/
theorem not_mono_spread : ¬ max ℵ₀ (topSpread Y) ≤ max ℵ₀ (topSpread X) :=
  fun h => big_points (spread_big.trans
    ((le_max_right ..).trans (h.trans (max_le le_rfl spread_small))))

/-- The compactification has strictly larger hereditary density than the sum. -/
theorem not_mono_hd : ¬ max ℵ₀ (topHereditaryDensity Y) ≤ max ℵ₀ (topHereditaryDensity X) :=
  fun h => big_points (hd_big.trans ((le_max_right ..).trans (h.trans (max_le le_rfl hd_small))))

/-- The compactification has strictly larger hereditary Lindelöf degree than the sum. -/
theorem not_mono_hl : ¬ max ℵ₀ (topHereditaryLindelof Y) ≤ max ℵ₀ (topHereditaryLindelof X) :=
  fun h => big_points (hl_big.trans ((le_max_right ..).trans (h.trans (max_le le_rfl hl_small))))

end TopologyByExample.OpenProblems.Solutions.OkunevInvariants
