/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Groupwise.Joint
public import TopologyByExample.Theorems.Transversal.Groupwise.Point
public import TopologyByExample.Theorems.Transversal.Product.Threshold
import TopologyByExample.Theorems.AlphaProductsCountable
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaJoins.Refinements

/-!
# The unrestricted dichotomy at a point of a product

At a fixed point only coordinates with a proper neighbourhood count
towards 𝔟. Among these one needs the bound 𝔤 only for those failing
cofinite capture on every row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal

variable {I : Type} {Y : I → Type*} [t : ∀ i, TopologicalSpace (Y i)]

/-- Only the projections with a proper neighbourhood at their
coordinate of the point need to be tested for convergence there. -/
theorem jointConvergence_pi_at (x : ∀ i, Y i) :
    JointConvergence x (fun i : {i | 𝓝 (x i) ≠ ⊤} ↦
      induced (eval i.val : (∀ j, Y j) → Y i.val) (t i.val)) := by
  intro A
  refine ⟨fun h i ↦ h.induced_of_continuous (continuous_apply i.val), fun h ↦ ?_⟩
  refine converges_pi fun i U hu ↦ ?_
  by_cases hi : 𝓝 (x i) = ⊤
  · rw [hi, mem_top] at hu
    simp only [hu, preimage_univ, sdiff_univ, finite_empty]
  apply h ⟨i, hi⟩
  rw [nhds_induced]
  exact preimage_mem_comap hu

private theorem coordinate_section (x : ∀ i, Y i) (i : I) :
    ∃ f : Y i → ∀ j, Y j, IsEmbedding f ∧ f (x i) = x := by
  classical
  let e := Homeomorph.piSplitAt i Y
  exact ⟨_, e.symm.isEmbedding.comp (isEmbedding_prodMkLeft (e x).2), e.symm_apply_apply x⟩

/-- At a point with only the whole space as a neighbourhood, cofinite
capture on every row is automatic. -/
theorem Transversal.allRowsAt_of_nhds_top {Z : Type*} [TopologicalSpace Z] {z : Z}
    (h : 𝓝 z = ⊤) : AllRowsAt z := by
  intro s _ _
  refine ⟨univ, fun U hu ↦ ?_, fun i ↦ ?_⟩
  · rw [h, mem_top] at hu
    simp only [hu, sdiff_univ, finite_empty]
  rw [sdiff_univ]
  exact finite_empty

/-- The exact local product test for cofinite capture on every row. -/
theorem Transversal.allRowsAt_pi_iff (x : ∀ i, Y i) :
    AllRowsAt x ↔ (∀ i, AllRowsAt (x i)) ∧ #{i | 𝓝 (x i) ≠ ⊤} < boundingNumber := by
  constructor
  · intro h
    refine ⟨fun i ↦ ?_, lt_of_not_ge fun hn ↦ (Grid.failure_pi_at x hn).1 h.unrestricted.fullAt⟩
    obtain ⟨f, hf, he⟩ := coordinate_section x i
    exact (show AllRowsAt (f (x i)) by rwa [he]).of_inducing hf.isInducing
  rintro ⟨h, hb⟩
  refine allRowsAt_joint (jointConvergence_pi_at x) hb fun i ↦ ?_
  let := induced (eval i.val : (∀ j, Y j) → Y i.val) (t i.val)
  exact (h i).of_inducing (IsInducing.induced _)

/-- Only coordinates failing cofinite capture on every row contribute
to the groupwise density bound. -/
theorem unrestrictedFullAt_pi_of_groupwise (x : ∀ i, Y i)
    (hb : #{i | 𝓝 (x i) ≠ ⊤} < boundingNumber)
    (hg : #{i | ¬AllRowsAt (x i)} < groupwiseDensityNumber)
    (h : ∀ i, UnrestrictedFullAt (x i)) : UnrestrictedFullAt x := by
  let R := {i | 𝓝 (x i) ≠ ⊤}
  let T (i : R) := induced (eval i.val : (∀ j, Y j) → Y i.val) (t i.val)
  have he (i : R) : @IsInducing (∀ j, Y j) (Y i) (T i) (t i) (eval i.val) := .induced _
  refine (jointConvergence_pi_at x).unrestrictedFullAt_of_groupwise hb ?_ fun i ↦ ?_
  · let e (i : {i : R | ¬@AllRowsAt (∀ j, Y j) (T i) x}) :
        {i | ¬AllRowsAt (x i)} :=
      ⟨i.val.val, fun hi ↦ i.property (by
        let := T i.val
        exact hi.of_inducing (he i.val))⟩
    refine (mk_le_of_injective (f := e) ?_).trans_lt hg
    exact fun _ _ h ↦ Subtype.ext (Subtype.ext
      (congrArg (Subtype.val : {i | ¬AllRowsAt (x i)} → I) h))
  let := T i
  exact (h i).of_inducing (he i)

/-- The 𝔟 bound and factor conditions are exact if meeting this
bound entails fewer than 𝔤 failures of cofinite capture on every row. -/
theorem unrestrictedFullAt_pi_iff_of_groupwise (x : ∀ i, Y i)
    (hg : #{i | 𝓝 (x i) ≠ ⊤} < boundingNumber →
      #{i | ¬AllRowsAt (x i)} < groupwiseDensityNumber) :
    UnrestrictedFullAt x ↔ (∀ i, UnrestrictedFullAt (x i)) ∧
      #{i | 𝓝 (x i) ≠ ⊤} < boundingNumber := by
  refine ⟨fun h ↦ ⟨fun i ↦ ?_, lt_of_not_ge fun hn ↦ (Grid.failure_pi_at x hn).1 h.fullAt⟩,
    fun h ↦ unrestrictedFullAt_pi_of_groupwise x h.2 (hg h.2) h.1⟩
  obtain ⟨f, hf, he⟩ := coordinate_section x i
  exact (show UnrestrictedFullAt (f (x i)) by rwa [he]).of_inducing hf.isInducing

end TopologyByExample.Alpha
