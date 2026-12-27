/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfSolenoid.Quotient

/-!
# The projection to the solenoid is monotone

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.HalfSolenoid

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open Function

variable {s : S} {t : I}

/-- Insert the whole interval level at a specified base point. -/
def insertLevel (h : charAt 0 s = angle t) (x : ArcFibres.level t) : Pair :=
  ⟨(s, x.val), h.trans (congrArg (fun a : I ↦ angle a)
    (show ArcFibres.height x.val = t from x.property)).symm⟩

theorem insert_continuous (h : charAt 0 s = angle t) : Continuous (insertLevel h) :=
  (continuous_const.prodMk continuous_subtypeVal).subtype_mk _

theorem fibre_inj (h : charAt 0 s = angle t) (hne : charAt 0 s ≠ 1) :
    Injective (collapse ∘ insertLevel h) :=
  fun _ _ he ↦ Subtype.ext (congrArg point (unique_pair he hne))

theorem fibre_single (hs : charAt 0 s = 1) : (proj ⁻¹' {s}).Subsingleton := by
  intro x hx y hy
  obtain ⟨p, rfl⟩ := collapse_onto x
  obtain ⟨q, rfl⟩ := collapse_onto y
  change base p = s at hx
  change base q = s at hy
  exact identify (hx.trans hy.symm) (hx.symm ▸ hs)

theorem fibre_range (h : charAt 0 s = angle t) :
    range (collapse ∘ insertLevel h) = proj ⁻¹' {s} := by
  ext x
  constructor
  · rintro ⟨a, rfl⟩
    exact rfl
  · obtain ⟨p, rfl⟩ := collapse_onto x
    change base p = s → _
    rintro rfl
    by_cases hs : charAt 0 (base p) = 1
    · obtain ⟨y, hy⟩ := (ArcFibres.level_connected t).nonempty
      exact ⟨⟨y, hy⟩, identify rfl hs⟩
    · have e : ht p = t :=
        angle_unique (by rwa [← compatible]) ((compatible p).symm.trans h)
      exact ⟨⟨point p, e⟩, rfl⟩

theorem connected_fibre (s) : IsConnected (proj ⁻¹' {s}) := by
  obtain ⟨t, ht⟩ := angle_surj (charAt 0 s)
  let := isConnected_iff_connectedSpace.mp (ArcFibres.level_connected t)
  rw [← fibre_range ht.symm]
  exact isConnected_range (continuous_collapse.comp (insert_continuous _))

theorem proj_onto : Surjective proj := fun s ↦ (connected_fibre s).nonempty

instance : Nontrivial Space := proj_onto.nontrivial

theorem preimage_connected {A : Set S} (ha : IsCompact A) (hp : IsConnected A) :
    IsConnected (proj ⁻¹' A) :=
  (continuous_proj.isClosedMap.isQuotientMap continuous_proj proj_onto).isCoinducing
    |>.isConnected_preimage_of_isClosed connected_fibre ha.isClosed hp

instance : ConnectedSpace Space := connectedSpace_iff_univ.mpr
  (preimage_connected isCompact_univ isConnected_univ)

end TopologyByExample.HalfSolenoid
