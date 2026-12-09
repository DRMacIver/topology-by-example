/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua

/-!
# A disk retraction with at most one exceptional value

Fix the boundary point `(1, 0)`. The retraction fixes the circle and sends the open disk
to that point. Each fiber is a singleton or the open disk together with one boundary
point. The latter is path connected by radial segments through the origin. Above every
other boundary point, a convergent sequence eventually has its unique lifts on the boundary.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3999

open HoustonAndNadlerContinua Set Filter Topology

private abbrev Disk := ↥closedTwoDiskSet
private abbrev Boundary := ↥unitCirclePlaneSet

private def tip : Boundary := ⟨(1, 0), by norm_num [unitCirclePlaneSet]⟩
private def origin : Disk := ⟨(0, 0), by norm_num [closedTwoDiskSet]⟩
private def incl (y : Boundary) : Disk := ⟨y.val, y.property.le⟩

private noncomputable def retract (x : Disk) : Boundary := by
  classical
  exact if h : x.val ∈ unitCirclePlaneSet then ⟨x.val, h⟩ else tip

private theorem retract_incl (y : Boundary) : retract (incl y) = y := by
  simp [retract, incl, y.property]

private theorem eq_incl_of_retract {x : Disk} {y : Boundary}
    (hy : y ≠ tip) (hxy : retract x = y) : x = incl y := by
  classical
  unfold retract at hxy
  split at hxy
  · exact Subtype.ext (congrArg (fun z : Boundary => z.val) hxy)
  · exact (hy hxy.symm).elim

private def radial (x : Disk) (s : unitInterval) : Disk :=
  ⟨(s.val * x.val.1, s.val * x.val.2), by
    change (s.val * x.val.1) ^ 2 + (s.val * x.val.2) ^ 2 ≤ 1
    have hx : x.val.1 ^ 2 + x.val.2 ^ 2 ≤ 1 := x.property
    calc
      _ = s.val ^ 2 * (x.val.1 ^ 2 + x.val.2 ^ 2) := by ring
      _ ≤ s.val ^ 2 * 1 := mul_le_mul_of_nonneg_left hx (sq_nonneg _)
      _ ≤ 1 := by nlinarith [s.property.1, s.property.2, mul_nonneg s.property.1
                                  (sub_nonneg.mpr s.property.2)]⟩

private theorem radial_one (x : Disk) : radial x 1 = x := by
  apply Subtype.ext
  simp [radial]

private theorem radial_strict (x : Disk) (s : unitInterval) (hs : s ≠ 1) :
    (radial x s).val ∉ unitCirclePlaneSet := by
  have hlt : s.val < 1 := lt_of_le_of_ne s.property.2 (fun h => hs (Subtype.ext h))
  have hpos : 0 < 1 + s.val := by linarith [s.property.1]
  have hh : s.val ^ 2 < 1 := by nlinarith [mul_pos (sub_pos.mpr hlt) hpos]
  have hx : x.val.1 ^ 2 + x.val.2 ^ 2 ≤ 1 := x.property
  have hm := mul_le_mul_of_nonneg_left hx (sq_nonneg s.val)
  change ¬ (s.val * x.val.1) ^ 2 + (s.val * x.val.2) ^ 2 = 1
  intro he
  nlinarith

private theorem tipFiber : IsConnected (retract ⁻¹' {tip}) := by
  classical
  apply IsPathConnected.isConnected
  refine ⟨origin, ?_, ?_⟩
  · change retract origin = tip
    norm_num [retract, origin, unitCirclePlaneSet]
  · intro x hx
    let p : Path origin x :=
      ⟨⟨radial x, by unfold radial; fun_prop⟩, by apply Subtype.ext; simp [radial, origin],
        radial_one x⟩
    refine ⟨p, fun s => ?_⟩
    change retract (radial x s) = tip
    by_cases hs : s = 1
    · simpa [hs, radial_one] using hx
    · simp [retract, radial_strict x s hs]

/-- A retraction with connected fibers has at most one exceptional value in the stated sense. -/
theorem proved : LelekMonotoneRetractionDiskToCircleAlmostEverywhereValueContinuous := by
  classical
  refine ⟨retract, retract_incl, ?_, (Set.finite_singleton tip).subset ?_⟩
  · intro y
    by_cases hy : y = tip
    · simpa [hy] using tipFiber
    · have hf : retract ⁻¹' {y} = {incl y} := by
        ext x
        change (retract x = y) ↔ x = incl y
        exact ⟨eq_incl_of_retract hy, fun h => h ▸ retract_incl y⟩
      rw [hf]
      exact isConnected_singleton
  · intro y hbad
    by_contra hy
    apply hbad
    intro ys xs x hys hlift hcluster
    have he : xs =ᶠ[atTop] fun n => incl (ys n) := by
      filter_upwards [hys.eventually_ne hy] with n hn
      exact eq_incl_of_retract hn (hlift n)
    have hi : Continuous incl := by unfold incl; fun_prop
    have ht : Tendsto xs atTop (𝓝 (incl y)) := (hi.continuousAt.tendsto.comp hys).congr' he.symm
    obtain ⟨φ, hφ, hlim⟩ := hcluster.tendsto_subseq
    have heq := tendsto_nhds_unique hlim (ht.comp hφ.tendsto_atTop)
    exact heq ▸ retract_incl y

end TopologyByExample.OpenProblems.Solutions.TbeOp3999
