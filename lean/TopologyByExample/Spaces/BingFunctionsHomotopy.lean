/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingFunctions
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Tactic.TypeStar

/-!
# Linear homotopies on the finite-range function space

A straight homotopy to a family continuous in the uniform topology is
continuous for the mixed topology as long as it fixes the principal
inputs. This gives contractible open neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.BingFunctions

variable {A : Type*}

open scoped BoundedContinuousFunction unitInterval

/-- Straight-line interpolation. -/
def segment (t : I) (x y : Space A) : Space A :=
  ⟨(1 - (t : ℝ)) • x.val + (t : ℝ) • y.val, by
    let g (p : ℝ × ℝ) := (1 - (t : ℝ)) * p.1 + (t : ℝ) * p.2
    apply ((x.fin.prod y.fin).image g).subset
    rintro _ ⟨i, rfl⟩
    exact ⟨(x.val i, y.val i), ⟨mem_range_self _, mem_range_self _⟩, rfl⟩⟩

theorem coord_segment (t : I) (x y : Space A) (s : Set A) :
    coord (segment t x y) s = (1 - (t : ℝ)) * coord x s + (t : ℝ) * coord y s := rfl

@[simp] theorem segment_zero (x y : Space A) : segment 0 x y = x := by
  apply Space.ext
  simp [segment]

@[simp] theorem segment_one (x y : Space A) : segment 1 x y = y := by
  apply Space.ext
  simp [segment]

@[simp] theorem segment_same (t : I) (x : Space A) : segment t x x = x := by
  apply Space.ext
  simp [segment, ← add_smul]

private theorem sub_center (t : I) (x y : Space A) :
    (segment t x y).val - y.val = (1 - (t : ℝ)) • (x.val - y.val) := by
  simp only [segment, smul_sub, sub_smul, one_smul]
  abel

private theorem coeff (t : I) : ‖1 - (t : ℝ)‖ ≤ 1 := by
  rw [Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr t.property.2)]
  exact sub_le_self _ t.property.1

/-- Straight deformation to a family continuous in the uniform topology.
Only principal inputs need to be kept stationary. -/
theorem continuous_segment {Y : Type*} [TopologicalSpace Y] {f g : Y → Space A}
    {t : Y → I} (ht : Continuous t) (hf : Continuous f)
    (hg : Continuous fun y ↦ (g y).val)
    (he : ∀ y, f y ∈ range point → g y = f y) :
    Continuous fun y ↦ segment (t y) (f y) (g y) := by
  have hgc : Continuous g := continuous_iff_continuousAt.mpr fun y ↦
    continuousAt_of_val hg.continuousAt
  have htc : Continuous fun y ↦ (t y : ℝ) := continuous_subtypeVal.comp ht
  apply continuous_iff_continuousAt.mpr
  intro y
  by_cases hy : f y ∈ range point
  · apply continuousAt_of_coord
    · simpa [he y hy] using hy
    intro s
    simp only [coord_segment]
    exact (((continuous_const.sub htc).mul ((continuous_coord s).comp hf)).add
      (htc.mul ((continuous_coord s).comp hgc))).continuousAt
  apply continuousAt_of_val
  exact ((continuous_const.sub htc).continuousAt.smul
    ((continuousAt_val hy).comp hf.continuousAt)).add (htc.continuousAt.smul hg.continuousAt)

private theorem dist_segment (t : I) (x y : Space A) :
    dist (segment t x y).val y.val ≤ dist x.val y.val := by
  rw [dist_eq_norm, dist_eq_norm, sub_center, norm_smul]
  exact mul_le_of_le_one_left (norm_nonneg _) (coeff t)

private theorem coord_segment_le (t : I) (x y : Space A) (s : Set A) :
    dist (coord (segment t x y) s) (coord y s) ≤ dist (coord x s) (coord y s) := by
  have h : coord (segment t x y) s - coord y s = (1 - (t : ℝ)) • (coord x s - coord y s) :=
    congrArg (fun p : Index A →ᵇ ℝ ↦ p ⟨s⟩) (sub_center t x y)
  rw [dist_eq_norm, dist_eq_norm, h, norm_smul]
  exact mul_le_of_le_one_left (norm_nonneg _) (coeff t)


private theorem contractible_basic {x : Space A} {U : Set (Space A)} (hx : x ∈ U)
    (he : ∀ y ∈ U, y ∈ range point → x = y)
    (hs : ∀ t y, y ∈ U → segment t y x ∈ U) : ContractibleSpace U := by
  refine (contractible_iff_id_nullhomotopic U).mpr ⟨⟨x, hx⟩, ⟨{
    toFun := fun z ↦ ⟨segment z.1 z.2.val x, hs z.1 z.2.val z.2.property⟩
    continuous_toFun := ?_
    map_zero_left := fun y ↦ Subtype.ext (segment_zero _ _)
    map_one_left := fun y ↦ Subtype.ext (segment_one _ _) }⟩⟩
  exact (continuous_segment (g := fun _ ↦ x) continuous_fst
    (continuous_subtypeVal.comp continuous_snd) continuous_const
    fun z ↦ he _ z.2.property).subtype_mk _

/-- The finite-range function space has a basis of open contractible sets. -/
theorem localContractible : LocalHomotopy.LocalContractible (Space A) := by
  classical
  intro x U hu
  by_cases h : x ∈ range point
  · obtain ⟨a, rfl⟩ := h
    obtain ⟨F, e, he, hU⟩ := exists_tube hu
    let G := insert ({a} : Set A) F
    let d := min 1 e
    have hd : 0 < d := lt_min one_pos he
    have hd' : point a ∈ tube (point a) G d := mem_tube _ _ hd
    refine ⟨tube (point a) G d, (isOpen_tube ..).mem_nhds hd', isOpen_tube .., ?_,
      contractible_basic hd' ?_ ?_⟩
    · exact fun _ hy ↦ hU fun s hs ↦
        (hy s (Finset.mem_insert_of_mem hs)).trans_le (min_le_right ..)
    · rintro _ hy ⟨b, rfl⟩
      exact congrArg point (unique_point (min_le_left ..) (hy _ (Finset.mem_insert_self ..))).symm
    · exact fun t y hy s hs ↦ (coord_segment_le t y _ s).trans_lt (hy s hs)
  obtain ⟨e, he, hU⟩ := uniform_ball hu
  have hv : (range (fun a : A ↦ (point a).val))ᶜ ∈ 𝓝 x.val :=
    isClosed_range_val.isOpen_compl.mem_nhds fun ⟨a, ha⟩ ↦ h ⟨a, Space.ext ha⟩
  obtain ⟨d, hd, hd'⟩ := Metric.mem_nhds_iff.mp (inter_mem hv (Metric.ball_mem_nhds _ he))
  have hn (a : A) : (point a).val ∉ Metric.ball x.val d :=
    fun ha ↦ (hd' ha).1 (mem_range_self _)
  have ho := isOpen_preimage Metric.isOpen_ball hn
  have hx : x ∈ Space.val ⁻¹' Metric.ball x.val d := Metric.mem_ball_self hd
  refine ⟨_, ho.mem_nhds hx, ho, fun y hy ↦ hU y (hd' hy).2, contractible_basic hx ?_ ?_⟩
  · rintro _ hy ⟨a, rfl⟩
    exact (hn a hy).elim
  · exact fun t y hy ↦ (dist_segment t y x).trans_lt hy

end TopologyByExample.BingFunctions
