/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Homotopy.Contractible
public import TopologyByExample.Theorems.Compactness

/-!
# A compact fan as a quotient

Take the one-point compactification of a half-open cylinder. It is also
the quotient of the product of the compactified base with the unit
interval, collapsing the infinity fibre and the zero section.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OstaszewskiFan

open OnePoint
open scoped unitInterval

/-- Positive heights along a ray. -/
abbrev Height := Set.Ioc (0 : ℝ) 1

/-- Add one point to the half-open cylinder. -/
abbrev Fan (X : Type*) := OnePoint (X × Height)

variable {X : Type*}

/-- Include the positive heights in the full unit interval. -/
def full (t : Height) : I := ⟨t, t.property.1.le, t.property.2⟩

theorem full_open : IsOpenEmbedding full := by
  refine ⟨IsEmbedding.subtypeVal.of_comp_iff.mp IsEmbedding.subtypeVal, ?_⟩
  have h : range full = {s : I | 0 < (s : ℝ)} := by
    ext s
    constructor
    · rintro ⟨t, rfl⟩
      exact t.property.1
    · intro hs
      exact ⟨⟨s, hs, s.property.2⟩, rfl⟩
  rw [h]
  exact isOpen_lt continuous_const continuous_subtypeVal

scoped instance : WeaklyLocallyCompactSpace Height := by
  have : LocallyCompactSpace Height := full_open.locallyCompactSpace
  infer_instance

/-- The quotient of the full product. The infinity fibre and all points
at height zero become the apex. -/
noncomputable def fold (p : OnePoint X × I) : Fan X :=
  if h : 0 < (p.2 : ℝ) then OnePoint.map
    (fun x ↦ (x, (⟨p.2, h, p.2.property.2⟩ : Height))) p.1 else ∞

@[simp] theorem fold_apex (t : I) : fold (∞, t) = (∞ : Fan X) := by
  unfold fold
  split <;> rfl

@[simp] theorem fold_zero (x : OnePoint X) : fold (x, 0) = ∞ := by
  simp [fold]

@[simp] theorem fold_full (x : X) (t : Height) :
    fold (↑x, full t) = (↑(x, t) : Fan X) := by
  unfold fold
  split
  · rfl
  · exact (‹¬ _› t.property.1).elim

theorem fold_surjective : Surjective (fold (X := X)) := by
  intro z
  change OnePoint (X × Height) at z
  cases z with
  | infty => exact ⟨(∞, 0), fold_zero _⟩
  | coe p => exact ⟨(↑p.1, full p.2), fold_full _ _⟩

theorem cases_time (t : I) : t = 0 ∨ ∃ s, full s = t := by
  rcases (unitInterval.nonneg' (t := t)).eq_or_lt with h | h
  · exact Or.inl h.symm
  · exact Or.inr ⟨⟨t, h, t.property.2⟩, rfl⟩

private def includePoint (p : X × Height) : OnePoint X × I := (↑p.1, full p.2)

private theorem preimage_fold {U : Set (Fan X)} (h : ∞ ∉ U) :
    fold ⁻¹' U = includePoint '' (((↑) : X × Height → Fan X) ⁻¹' U) := by
  ext ⟨x, t⟩
  constructor
  · change fold (x, t) ∈ U → _
    intro hx
    cases x with
    | infty => exact (h (fold_apex t ▸ hx)).elim
    | coe x =>
      rcases cases_time t with rfl | ⟨s, rfl⟩
      · exact (h (fold_zero _ ▸ hx)).elim
      · rw [fold_full] at hx
        exact ⟨(x, s), hx, rfl⟩
  · rintro ⟨⟨a, u⟩, hm, e⟩
    rw [← e]
    exact show fold (↑a, full u) ∈ U by rwa [fold_full]

variable [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X]

theorem fan_t2 : T2Space (Fan X) := inferInstance

/-- Open sets off the apex lift to open subsets of the cylinder.
For neighbourhoods of the apex, lift the compact complement. -/
theorem continuous_fold : Continuous (fold (X := X)) := by
  have he : IsOpenEmbedding (includePoint (X := X)) :=
    OnePoint.isOpenEmbedding_coe.prodMap full_open
  rw [continuous_def]
  intro U hu
  by_cases h : ∞ ∈ U
  · have hc := ((OnePoint.isOpen_iff_of_mem h).mp hu).2
    have hk := (hc.image he.continuous).isClosed
    rw [← isClosed_compl_iff, ← preimage_compl, preimage_fold (notMem_compl_iff.mpr h),
      preimage_compl]
    exact hk
  · rw [preimage_fold h]
    exact he.isOpenMap _ ((OnePoint.isOpen_iff_of_notMem h).mp hu)

theorem quotient_fold : IsQuotientMap (fold (X := X)) :=
  continuous_fold.isClosedMap.isQuotientMap continuous_fold fold_surjective

/-- The outer endpoints together with the apex recover the one-point
compactification of the base. -/
theorem endpoints : IsClosedEmbedding (fun x : OnePoint X ↦ fold (x, 1)) := by
  refine (continuous_fold.comp (continuous_id.prodMk continuous_const)).isClosedEmbedding ?_
  let t : Height := ⟨1, zero_lt_one, le_rfl⟩
  intro x y h
  change fold (x, full t) = fold (y, full t) at h
  cases x <;> cases y <;> simp_all

end TopologyByExample.OstaszewskiFan
