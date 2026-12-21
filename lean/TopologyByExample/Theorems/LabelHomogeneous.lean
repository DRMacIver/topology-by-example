/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LabelCover
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Spaces.SparseTwin024
import Mathlib.Topology.Homeomorph.Quotient

/-!
# Homogeneity of the orbit space of labelled sequences

A permutation of the coordinates matches the blank positions of any two
sequences. Independent right translations match all remaining labels.
These homeomorphisms commute with simultaneous left multiplication and
therefore descend to the orbit space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.LabelCover

variable {G : Type*} [Group G]

private def relabel (π : ℕ ≃ ℕ) (u : ℕ → G) (x : Total G) : Total G where
  val n := (x.val (π n)).map (· * u n)
  blanks := by
    simp only [Option.map_eq_none_iff]
    exact (ConeSeq.infinite_preimage π _).mpr x.blanks
  labels := by
    simp only [ne_eq, Option.map_eq_none_iff]
    exact (ConeSeq.infinite_preimage π _).mpr x.labels

private theorem continuous_relabel (π : ℕ ≃ ℕ) (u : ℕ → G) : Continuous (relabel π u) := by
  apply continuous_of_slices
  intro n a
  convert open_slice (π n) (a * (u n)⁻¹) using 1
  ext x
  change (x.val (π n)).map (· * u n) = some a ↔ x.val (π n) = some (a * (u n)⁻¹)
  cases x.val (π n) <;> simp [eq_mul_inv_iff_mul_eq]

private def motion (π : ℕ ≃ ℕ) (u : ℕ → G) : Total G ≃ₜ Total G where
  toFun := relabel π u
  invFun := relabel π.symm fun n ↦ (u (π.symm n))⁻¹
  left_inv x := by
    apply Total.ext
    funext n
    simp only [relabel, Equiv.apply_symm_apply]
    cases x.val n <;> simp
  right_inv x := by
    apply Total.ext
    funext n
    simp only [relabel, Equiv.symm_apply_apply]
    cases x.val n <;> simp
  continuous_toFun := continuous_relabel _ _
  continuous_invFun := continuous_relabel _ _

private theorem motion_smul (π : ℕ ≃ ℕ) (u : ℕ → G) (g : G) (x : Total G) :
    motion π u (g • x) = g • motion π u x := by
  apply Total.ext
  funext n
  change (relabel π u (g • x)).val n = (g • relabel π u x).val n
  simp only [smul_val, relabel]
  cases x.val (π n) <;> simp [mul_assoc]

private def descend (π : ℕ ≃ ℕ) (u : ℕ → G) : Space G ≃ₜ Space G :=
  Homeomorph.Quotient.congr (motion π u) fun x y ↦ by
    simp only [MulAction.orbitRel_apply, MulAction.mem_orbit_iff]
    refine exists_congr fun g ↦ ?_
    rw [← motion_smul]
    exact (motion π u).injective.eq_iff.symm

private theorem match_entry (a b : Option G) (h : a = none ↔ b = none) :
    ∃ g : G, a.map (· * g) = b := by
  cases a with
  | none => exact ⟨1, (h.mp rfl).symm⟩
  | some a =>
    cases b with
    | none => cases h.mpr rfl
    | some b => exact ⟨a⁻¹ * b, by simp⟩

/-- Every pair of orbits is related by a homeomorphism induced by reindexing
and translating labels on the right. -/
theorem homogeneous : HomogeneousSpace (Space G) := by
  refine ⟨fun p q ↦ ?_⟩
  obtain ⟨x, rfl⟩ := quotient_covering.surjective p
  obtain ⟨y, rfl⟩ := quotient_covering.surjective q
  obtain ⟨π, hπ⟩ := ConeSeq.exists_perm x.blanks x.labels y.blanks y.labels
  choose u hu using fun n ↦ match_entry (x.val (π n)) (y.val n) (hπ n)
  have h : motion π u x = y := Total.ext (funext hu)
  exact ⟨descend π u, congrArg project h⟩

end TopologyByExample.LabelCover
