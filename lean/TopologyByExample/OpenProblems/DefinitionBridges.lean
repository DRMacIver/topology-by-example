/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.TinyBundle002

/-!
# Bridges from the catalogue definitions to the library

Several notions used to state open problems in `TopologyByExample.OpenProblems.Definitions`
duplicate notions of the main library up to an unfolding that is not definitional. This module
proves the equivalences, so that results proved in the library about the library notions apply to
the catalogue statements:

* `IsMonotonicallyNormal X ↔ MonotonicallyNormalSpace X`;
* `IsMengerSpace X ↔ SelectionPrinciples.Menger X`;
* `IsHurewiczSpace X ↔ SelectionPrinciples.Hurewicz X`;
* `CpSpace X ≃ₜ PointwiseFunctionSpace X ℝ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The catalogue's monotone normality is the library's `MonotonicallyNormalSpace`. -/
theorem isMonotonicallyNormal_iff_monotonicallyNormalSpace :
    IsMonotonicallyNormal X ↔ MonotonicallyNormalSpace X := by
  constructor
  · rintro ⟨hT1, H, hH, hsep⟩
    exact { toT1Space := hT1
            operator := ⟨H, hH, fun x U hU hx y V hV hy h ↦ hsep x y U V hU hx hV hy h⟩ }
  · intro h
    obtain ⟨m, hm, hsep⟩ := h.operator
    exact ⟨h.toT1Space, m, hm, fun x y U V hU hx hV hy h' ↦ hsep x U hU hx y V hV hy h'⟩

/-- The catalogue's Menger property is the library's `SelectionPrinciples.Menger`. -/
theorem isMengerSpace_iff_menger : IsMengerSpace X ↔ SelectionPrinciples.Menger X := by
  classical
  constructor
  · intro hh U hU
    obtain ⟨F, hF, hcover⟩ := hh U hU
    refine ⟨fun n ↦ (hF n).1.toFinset, ?_, ?_⟩
    · simpa only [Set.Finite.coe_toFinset] using fun n ↦ (hF n).2
    · simpa only [Set.Finite.coe_toFinset] using hcover
  · intro hh U hU
    obtain ⟨F, hF, hcover⟩ := hh U hU
    exact ⟨fun n ↦ ↑(F n), fun n ↦ ⟨(F n).finite_toSet, hF n⟩, hcover⟩

/-- The catalogue's Hurewicz property is the library's `SelectionPrinciples.Hurewicz`. -/
theorem isHurewiczSpace_iff_hurewicz :
    IsHurewiczSpace X ↔ SelectionPrinciples.Hurewicz X := by
  unfold IsHurewiczSpace SelectionUfin SelectionPrinciples.Hurewicz SelectionPrinciples.UFinite
  constructor
  · intro h 𝒰 hA hN
    obtain ⟨ℱ, hF, hr⟩ := h 𝒰 fun n ↦ ⟨hA n, hN n⟩
    refine ⟨fun n ↦ (hF n).1.toFinset, fun n ↦ by simpa using (hF n).2, ?_⟩
    simpa using hr
  · intro h 𝒰 h𝒰
    obtain ⟨F, hF, hr⟩ := h 𝒰 (fun n ↦ (h𝒰 n).1) fun n ↦ (h𝒰 n).2
    exact ⟨fun n ↦ ↑(F n), fun n ↦ ⟨(F n).finite_toSet, hF n⟩, hr⟩

/-- The catalogue's `C_p(X)` is homeomorphic to the library's `PointwiseFunctionSpace X ℝ`. -/
def cpSpaceHomeomorph : CpSpace X ≃ₜ PointwiseFunctionSpace X ℝ :=
  PointwiseFunctionSpace.homeomorphSubtype.symm

end TopologyByExample.OpenProblems
