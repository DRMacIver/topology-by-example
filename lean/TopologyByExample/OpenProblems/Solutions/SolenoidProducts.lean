/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.PolishSpacesExclusionsV3
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.IndecomposableContinua
public import TopologyByExample.Theorems.Category

/-!
# Products of the dyadic solenoid with the real line and with a two-point space

The dyadic solenoid `S` is a compact metrizable connected topological group that is not locally
connected. By Ungar's theorem (a connected, locally compact, countable dense homogeneous Polish
space is locally connected) it is not countable dense homogeneous. We show:

* `S × ℝ` is a non-compact bihomogeneous Polish space that is not countable dense homogeneous:
  it is connected and locally compact, and it is not locally connected because local connectedness
  passes to the open continuous image `S`.
* `S × Bool` (two disjoint copies of `S`) is a disconnected bihomogeneous Polish space that is not
  countable dense homogeneous: for a connected space `Y`, countable dense homogeneity passes from
  `Y × Bool` to `Y`, since an autohomeomorphism of `Y × Bool` carries `Y × {true}` onto one of the
  two copies of `Y`, and taking countable dense sets of the form `D × Bool` lets its restriction
  carry `D₁` onto `D₂`.

Short arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SolenoidProducts

open TopologyByExample TopologyByExample.PolishSpaces

/-- The dyadic solenoid (a local abbreviation). -/
abbrev S : Type := DyadicSolenoid.Space


/-- The dyadic solenoid is completely metrizable (it is compact and metrizable). -/
instance : IsCompletelyMetrizableSpace S :=
  isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace

/-- The dyadic solenoid is not locally connected (it is an indecomposable continuum). -/
theorem solenoid_not_locallyConnected : ¬ LocallyConnectedSpace S :=
  DyadicSolenoid.indecomposable.not_locallyConnectedSpace

/-- The dyadic solenoid is bihomogeneous (it is a topological group). -/
theorem solenoid_bihomogeneous : BihomogeneousSpace S :=
  have := dyadicSolenoid_admitsTopologicalGroupStructure
  admitsTopologicalGroupStructure_bihomogeneous

/-- The real line is bihomogeneous: `t ↦ x + y - t` swaps `x` and `y`. -/
theorem real_bihomogeneous : BihomogeneousSpace ℝ :=
  ⟨fun x y => ⟨Homeomorph.subLeft (x + y), by simp, by simp⟩⟩

/-- The two-point discrete space is bihomogeneous. -/
theorem bool_bihomogeneous : BihomogeneousSpace Bool :=
  ⟨fun x y => ⟨(Equiv.swap x y).toHomeomorph (fun s => by simp only [isOpen_discrete]),
    by simp, by simp⟩⟩

/-- Local connectedness passes from `X × Y` to `X` when `Y` is nonempty. -/
theorem locallyConnected_of_prod_left {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [Nonempty Y] [LocallyConnectedSpace (X × Y)] : LocallyConnectedSpace X :=
  (isOpenMap_fst.isQuotientMap continuous_fst (Prod.fst_surjective (α := X) (β := Y))).isCoinducing
    |>.locallyConnectedSpace

/-- The dyadic solenoid is not countable dense homogeneous. -/
theorem solenoid_not_cdh : ¬ CountableDenseHomogeneousSpace S := fun _ =>
  solenoid_not_locallyConnected connected_locallyCompact_polish_cdh_locallyConnected

/-- The product of the dyadic solenoid and the real line is not countable dense homogeneous. -/
theorem solenoidReal_not_cdh : ¬ CountableDenseHomogeneousSpace (S × ℝ) := fun _ =>
  have : LocallyConnectedSpace (S × ℝ) := connected_locallyCompact_polish_cdh_locallyConnected
  solenoid_not_locallyConnected (locallyConnected_of_prod_left (Y := ℝ))

/-- The product of the dyadic solenoid and the real line is not compact. -/
theorem solenoidReal_not_compact : ¬ CompactSpace (S × ℝ) := fun h =>
  noncompact_univ ℝ (by
    simpa [Set.image_univ, Prod.snd_surjective.range_eq] using
      (isCompact_univ (X := S × ℝ)).image continuous_snd)

/-- CDH passes from `Y × Bool` to a preconnected `Y`. -/
theorem cdh_of_prod_bool {Y : Type*} [TopologicalSpace Y] [PreconnectedSpace Y]
    [CountableDenseHomogeneousSpace (Y × Bool)] : CountableDenseHomogeneousSpace Y := by
  refine ⟨fun D₁ D₂ h1c h1d h2c h2d => ?_⟩
  rcases isEmpty_or_nonempty Y with hY | ⟨⟨y₀⟩⟩
  · exact ⟨Homeomorph.refl Y, by simp [Set.eq_empty_of_isEmpty]⟩
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out (D₁ ×ˢ (Set.univ : Set Bool))
    (D₂ ×ˢ (Set.univ : Set Bool))
    (h1c.prod Set.countable_univ) (h1d.prod dense_univ)
    (h2c.prod Set.countable_univ) (h2d.prod dense_univ)
  set c := (h (y₀, true)).2 with hc_def
  have hc : ∀ y, (h (y, true)).2 = c := fun y =>
    (continuous_snd.comp (h.continuous.comp (continuous_id.prodMk continuous_const))
      ).isConst_of_preconnectedSpace y y₀
  have hd : ∀ y, (h.symm (y, c)).2 = true := by
    intro y
    have h0 : (h.symm ((h (y₀, true)).1, c)).2 = true := by
      have : ((h (y₀, true)).1, c) = h (y₀, true) := Prod.ext rfl rfl
      rw [this, h.symm_apply_apply]
    rw [← h0]
    exact (continuous_snd.comp (h.symm.continuous.comp (continuous_id.prodMk continuous_const))
      ).isConst_of_preconnectedSpace _ _
  have hfwd : ∀ y, h (y, true) = ((h (y, true)).1, c) := fun y => Prod.ext rfl (hc y)
  have hbwd : ∀ y, h.symm (y, c) = ((h.symm (y, c)).1, true) := fun y => Prod.ext rfl (hd y)
  let G : Y ≃ₜ Y :=
    { toFun := fun y => (h (y, true)).1
      invFun := fun y => (h.symm (y, c)).1
      left_inv := fun y => by
        simp only
        rw [← hfwd, h.symm_apply_apply]
      right_inv := fun y => by
        simp only
        rw [← hbwd, h.apply_symm_apply]
      continuous_toFun :=
        continuous_fst.comp (h.continuous.comp (continuous_id.prodMk continuous_const))
      continuous_invFun :=
        continuous_fst.comp (h.symm.continuous.comp (continuous_id.prodMk continuous_const)) }
  refine ⟨G, Set.ext fun y => ⟨?_, fun hy => ?_⟩⟩
  · rintro ⟨z, hz, rfl⟩
    have : h (z, true) ∈ D₂ ×ˢ (Set.univ : Set Bool) :=
      hh ▸ Set.mem_image_of_mem h ⟨hz, Set.mem_univ _⟩
    exact this.1
  · have hmem : (y, c) ∈ h '' (D₁ ×ˢ (Set.univ : Set Bool)) := hh ▸ ⟨hy, Set.mem_univ _⟩
    obtain ⟨p, hp, hpy⟩ := hmem
    have hp' : p = ((h.symm (y, c)).1, true) := by rw [← hbwd, ← hpy, h.symm_apply_apply]
    refine ⟨(h.symm (y, c)).1, ?_, ?_⟩
    · rw [hp'] at hp
      exact hp.1
    · change (h ((h.symm (y, c)).1, true)).1 = y
      rw [← hbwd, h.apply_symm_apply]


/-- Two disjoint copies of the dyadic solenoid do not form a countable dense homogeneous space. -/
theorem solenoidBool_not_cdh : ¬ CountableDenseHomogeneousSpace (S × Bool) := fun _ =>
  solenoid_not_cdh cdh_of_prod_bool

/-- Two disjoint copies of the dyadic solenoid do not form a connected space. -/
theorem solenoidBool_not_preconnected : ¬ PreconnectedSpace (S × Bool) := fun _ => by
  obtain ⟨s⟩ := (inferInstance : Nonempty S)
  have := (continuous_snd (X := S) (Y := Bool)).isConst_of_preconnectedSpace (s, true) (s, false)
  simp at this

/-- The product of the dyadic solenoid and the real line is bihomogeneous. -/
theorem solenoidReal_bihomogeneous : BihomogeneousSpace (S × ℝ) :=
  have := solenoid_bihomogeneous
  have := real_bihomogeneous
  prod_bihomogeneous

/-- Two disjoint copies of the dyadic solenoid form a bihomogeneous space. -/
theorem solenoidBool_bihomogeneous : BihomogeneousSpace (S × Bool) :=
  have := solenoid_bihomogeneous
  have := bool_bihomogeneous
  prod_bihomogeneous


end TopologyByExample.OpenProblems.Solutions.SolenoidProducts
