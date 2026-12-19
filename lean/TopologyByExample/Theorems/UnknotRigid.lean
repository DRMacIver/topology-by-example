/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnknotPartition
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.PuncturedPlane
import TopologyByExample.Theorems.TinyBundle017

/-!
# A countable dense homogeneous space with a dense rigid open subspace

The number of complementary pieces with closure containing the nth endpoint
is n+2. This determines each endpoint intrinsically, and the endpoints are
dense. The marking uses compact fans in place of spheres, so the closed graph
argument alone distinguishes the points.

## Reference

Jan van Mill, *A countable dense homogeneous space with a dense rigid open subspace*,
Fundamenta Mathematicae 201 (2008), 91–98, Theorem 4.1.
DOI 10.4064/fm201-1-3.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.VanMillCubes

open TopologyByExample.Unknot

namespace Marking

variable (M : Marking)

/-- A point with exactly `n+2` traces is the prescribed endpoint of that index. -/
theorem eq_endpoint {x : Cube} (hx : x ∈ M.remaining) {n : ℕ}
    (hc : Nat.card (M.Hits x) = n + 2) : x = endpoint n := by
  have h : Nontrivial (M.Hits x) := by
    by_contra! hs
    have hpos : 0 < Nat.card (M.Hits x) := by omega
    have : Nat.card (M.Hits x) = 1 :=
      Nat.card_eq_one_iff_unique.mpr ⟨hs, (Nat.card_pos_iff.mp hpos).1⟩
    omega
  obtain ⟨i, j, hij⟩ := exists_pair_ne (M.Hits x)
  obtain ⟨m, rfl⟩ := M.endpoint_of_two hx hij
  rw [M.endpoint_card] at hc
  rw [Nat.add_right_cancel hc]

/-- The remaining subspace is rigid. -/
theorem rigid_remaining : RigidSpace M.remaining := by
  let f := fun n ↦ (⟨endpoint n, M.positive_remaining (endpoint_positive n)⟩ : M.remaining)
  have hd : DenseRange f := by
    change Dense (range f)
    rw [IsInducing.subtypeVal.dense_iff, ← range_comp]
    exact fun x ↦ denseRange_endpoint x.val
  constructor
  intro h
  have he : (h : M.remaining → M.remaining) = id := by
    refine hd.equalizer h.continuous continuous_id (funext fun n ↦ ?_)
    have hc : Nat.card (M.Hits (h (f n)).val) = n + 2 :=
      (M.partition.card_traces h (f n)).symm.trans (M.endpoint_card n)
    exact Subtype.ext (M.eq_endpoint (h (f n)).property hc)
  exact Homeomorph.ext fun x ↦ congrFun he x

/-- The remaining subspace contains at least two distinct endpoints. -/
theorem nontrivial_remaining : Nontrivial M.remaining := by
  let f := fun n ↦ (⟨endpoint n, M.positive_remaining (endpoint_positive n)⟩ : M.remaining)
  refine ⟨f 0, f 1, fun he ↦ ?_⟩
  have he' : endpoint 0 = endpoint 1 := congrArg Subtype.val he
  have h := M.endpoint_card 0
  rw [he', M.endpoint_card] at h
  omega

end Marking

/-- Van Mill's rigid open subspace conclusion, with connectedness and
nontriviality explicit. -/
theorem exists_rigid_open :
    ∃ U : Set Space, IsOpen U ∧ Dense U ∧ IsConnected U ∧ Nontrivial U ∧ RigidSpace U := by
  obtain ⟨M⟩ := exists_marking
  let U := (Subtype.val : Space → Cube) ⁻¹' M.remaining
  have hs : M.remaining ⊆ range (Subtype.val : Space → Cube) := fun x hx ↦
    ⟨⟨x, hx.1⟩, rfl⟩
  have e : U ≃ₜ M.remaining := IsEmbedding.subtypeVal.homeomorphOfSubsetRange hs
  have hi : (Subtype.val : Space → Cube) '' U = M.remaining :=
    image_preimage_eq_of_subset hs
  have hd : Dense U := by
    rw [IsInducing.subtypeVal.dense_iff, hi]
    exact fun x ↦ (dense_positive.mono M.positive_remaining) x.val
  have hc : IsConnected U := by
    have : Nontrivial Space := nontrivial
    refine ⟨hd.nonempty, ?_⟩
    rw [← IsInducing.subtypeVal.isPreconnected_image, hi]
    exact (connected_of_positive M.positive_remaining).isPreconnected
  have : Nontrivial M.remaining := M.nontrivial_remaining
  exact ⟨U, M.isOpen_remaining, hd, hc, e.symm.injective.nontrivial,
    (Homeomorph.rigidSpace_iff e).mpr M.rigid_remaining⟩

/-- The dense open subspace need not be homogeneous even when it is connected. -/
theorem exists_nonhomogeneous_open :
    ∃ U : Set Space, IsOpen U ∧ IsConnected U ∧ ¬HomogeneousSpace U := by
  obtain ⟨U, ho, -, hc, hn, hr⟩ := exists_rigid_open
  refine ⟨U, ho, hc, fun hu ↦ ?_⟩
  obtain ⟨x, y, hxy⟩ := exists_pair_ne U
  obtain ⟨h, hh⟩ := hu.out x y
  rw [hr.out h] at hh
  exact hxy hh

/-- The dense connected open subspace fails countable dense homogeneity. -/
theorem exists_not_cdh_open :
    ∃ U : Set Space, IsOpen U ∧ Dense U ∧ IsConnected U ∧ ¬ CountableDenseHomogeneousSpace U := by
  obtain ⟨U, ho, hd, hc, hn, hr⟩ := exists_rigid_open
  refine ⟨U, ho, hd, hc, fun hu ↦ ?_⟩
  have h : Subsingleton U := cdh_rigid_separable_subsingleton
  obtain ⟨x, y, hxy⟩ := exists_pair_ne U
  exact hxy (h.elim x y)

/-- Van Mill's remainder fails strong local homogeneity. -/
theorem not_stronglyLocallyHomogeneous_remainder : ¬ StronglyLocallyHomogeneousSpace Space := by
  intro hs
  obtain ⟨U, ho, hc, hn⟩ := exists_nonhomogeneous_open
  have : StronglyLocallyHomogeneousSpace U := HomeoGroups.slh_open ho
  have : OpenOrbitsSpace U := HomeoGroups.slh_openOrbits
  have : ConnectedSpace U := isConnected_iff_connectedSpace.mp hc
  exact hn HomeoGroups.openOrbits_connected_homogeneous

/-- The whole remainder is connected. -/
theorem connectedSpace_remainder : ConnectedSpace Space :=
  isConnected_iff_connectedSpace.mp (connected_of_positive positive_subset)

end TopologyByExample.VanMillCubes
