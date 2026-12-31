/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointIsotopySpace
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Topology.UniformSpace.CompactConvergence

/-!
# Isotopies fixed off a prescribed set

The support condition defines a closed subspace of the complete
metric of isotopies. At each isotopy, postcomposing by a uniformly
small correction has a uniformly small effect in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Metric Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Isotopy

variable {X : Type} [MetricSpace X]

/-- Take the inverse at each time. -/
@[expose] def inverse (H : Isotopy X) : Isotopy X where
  map t := (H.map t).symm
  start x := (H.map 0).symm_apply_eq.mpr (H.start x).symm
  continuous := H.continuous_symm
  continuous_symm := H.continuous

/-- All isotopies fixing each point outside O at every time. -/
@[expose] def supportedIn (O : Set X) : Set (Isotopy X) :=
  {H | ∀ t y, y ∉ O → H.map t y = y}

variable {O : Set X} {H F : Isotopy X}

theorem refl_mem_supportedIn (O : Set X) : refl X ∈ supportedIn O :=
  fun _ _ _ ↦ rfl

theorem inverse_mem_supportedIn (h : H ∈ supportedIn O) : H.inverse ∈ supportedIn O :=
  fun t y hy ↦ (H.map t).symm_apply_eq.mpr (h t y hy).symm

theorem trans_mem_supportedIn (hf : F ∈ supportedIn O) (hh : H ∈ supportedIn O) :
    F.trans H ∈ supportedIn O := by
  intro t y hy
  exact (congrArg (H.map t) (hf t y hy)).trans (hh t y hy)

theorem mapsTo_supportedIn (h : H ∈ supportedIn O) (t) : MapsTo (H.map t) O O := by
  intro y hy
  by_contra he
  exact he (((H.map t).injective (h t _ he)).symm ▸ hy)

variable [CompactSpace X]

theorem isClosed_supportedIn (O : Set X) : IsClosed (supportedIn O) := by
  have he : supportedIn O = ⋂ t, ⋂ y ∈ Oᶜ, {H : Isotopy X | H.map t y = y} := by
    ext F
    simp only [supportedIn, mem_ofPred_eq, mem_iInter, mem_compl_iff]
  rw [he]
  exact isClosed_iInter fun t ↦ isClosed_iInter fun y ↦ isClosed_iInter fun _ ↦
    isClosed_eq (isometry_evaluations.continuous.fst.eval_const (t, y)) continuous_const

/-- Uniformly small corrections on the left give uniformly small
changes of the whole isotopy and its inverse. -/
theorem postcompose_small (F : Isotopy X) {r : ℝ} (hr : 0 < r) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ H : Isotopy X, (∀ t x, dist (H.map t x) x < δ) →
      dist (F.trans H) F < r := by
  obtain ⟨s, hs, hsmall⟩ := uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous F.continuous_symm) _ hr
  refine ⟨min r s, lt_min hr hs, fun H h ↦ (dist_lt_iff hr).mpr
    ⟨fun t x ↦ (lt_min_iff.mp (h t (F.map t x))).1, fun t x ↦ ?_⟩⟩
  apply hsmall (a := (t, (H.map t).symm x)) (b := (t, x))
  rw [Prod.dist_eq, dist_self, dist_comm]
  have h' := (lt_min_iff.mp (h t ((H.map t).symm x))).2
  rw [(H.map t).apply_symm_apply] at h'
  exact max_lt hs h'

end TopologyByExample.FixedPointIndex.Isotopy
