/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UpperLabels
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.LabelHomogeneous
import TopologyByExample.Spaces.SparseTwin024
import Mathlib.Topology.Homeomorph.Quotient

/-!
# Homogeneity for the upper topology on labellings

The coordinate permutations and right translations of labels preserve
extension in both directions, hence act by homeomorphisms also for the
topology of all upward closed sets. They commute with left translations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UpperLabels

variable {G : Type*}

private def asLabels : Total G ≃ LabelCover.Total G where
  toFun x := ⟨x.val, x.blanks, x.labels⟩
  invFun x := ⟨x.val, x.blanks, x.labels⟩
  left_inv _ := rfl
  right_inv _ := rfl

variable [Group G]

private def permute (π : ℕ ≃ ℕ) (u : ℕ → G) : Total G ≃ Total G :=
  (asLabels.trans (LabelCover.motion π u).toEquiv).trans asLabels.symm

private theorem continuous_permute (π : ℕ ≃ ℕ) (u : ℕ → G) :
    Continuous (permute π u) := by
  refine continuous_def.mpr fun U ho ↦ isOpen_iff.mpr ?_
  intro x hx y hy
  refine isOpen_iff.mp ho (permute π u x) hx (show permute π u y ∈ principal _ from ?_)
  change Restricts x y at hy
  intro n a ha
  change (x.val (π n)).map (· * u n) = some a at ha
  change (y.val (π n)).map (· * u n) = some a
  obtain ⟨b, hb, he⟩ := Option.map_eq_some_iff.mp ha
  exact Option.map_eq_some_iff.mpr ⟨b, hy _ _ hb, he⟩

private def motion (π : ℕ ≃ ℕ) (u : ℕ → G) : Total G ≃ₜ Total G where
  toEquiv := permute π u
  continuous_toFun := continuous_permute π u
  continuous_invFun := continuous_permute π.symm fun n ↦ (u (π.symm n))⁻¹

/-- Reindexing the positions and translating labels on the right takes
any orbit to any other orbit by a homeomorphism. -/
theorem homogeneous : HomogeneousSpace (Space G) := by
  refine ⟨fun p q ↦ ?_⟩
  obtain ⟨x, rfl⟩ := quotient_covering.surjective p
  obtain ⟨y, rfl⟩ := quotient_covering.surjective q
  obtain ⟨π, hπ⟩ := ConeSeq.exists_perm x.blanks x.labels y.blanks y.labels
  choose u hu using fun n ↦ LabelCover.match_entry (x.val (π n)) (y.val n) (hπ n)
  have h : motion π u x = y := Total.ext (funext hu)
  have he (g : G) (z : Total G) : motion π u (g • z) = g • motion π u z :=
    asLabels.injective (LabelCover.motion_smul π u g (asLabels z))
  refine ⟨Homeomorph.Quotient.congr (motion π u) ?_, congrArg project h⟩
  intro z w
  simp only [MulAction.orbitRel_apply, MulAction.mem_orbit_iff]
  refine exists_congr fun g ↦ ?_
  rw [← he]
  exact (motion π u).injective.eq_iff.symm

end TopologyByExample.UpperLabels
