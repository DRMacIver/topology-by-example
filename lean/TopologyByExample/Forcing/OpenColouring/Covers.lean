/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.OpenColouring.Statement
import TopologyByExample.Forcing.Cardinals.DefinableInjection
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countable covers by homogeneous sets

Let `B` be a basis of an open symmetric colouring of `ω^ω`. A set `X` of reals is `σ`-homogeneous
for `B` in a model `M` if `M` has a function on `ω` whose values are sets without coloured pairs and
cover `X`. It suffices that `X` is covered by the members of some countable set of such sets
(`oca_sigmaK1HomIn_of_countable_cover`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A set covered by countably many sets without coloured pairs is `σ`-homogeneous. -/
theorem oca_sigmaK1HomIn_of_countable_cover {X B D : ZFSet.{u}} (hX : X ∈ M) (hD : D ∈ M)
    (hDc : IsCountableIn M D) (hcov : ∀ x ∈ X, ∃ F ∈ D, x ∈ F)
    (hhom : ∀ F ∈ D, ∀ x ∈ F, ∀ y ∈ F, x ≠ y → ¬ OCAOpenPair B x y) :
    OCASigmaK1HomIn M X B := by
  have hω := omega_mem (M := M)
  have h0 := empty_mem M
  obtain ⟨s, hs, hsf, hss⟩ := hasSurjectionIn_of_hasInjectionIn (insert_mem h0 hD) hω
    (ZFSet.mem_insert ∅ D) (isCountableIn_insert h0 hD hDc)
  have hsi := isFunction_of_isFunc hsf
  obtain ⟨C, hC, hCf, hCs⟩ := exists_selector_of_definable (M := M) (I := ZFSet.omega)
    (B := powersetIn M X) (P := fun n F ↦ ∀ x ∈ X, x ∈ F ↔ x ∈ apply s n) hω
    (powersetIn_mem hX) (by zfdef) fun n hn ↦ by
      have hn := apply_mem hs (trans hω hn)
      exact ⟨_, (mem_powersetIn hX).mpr ⟨inter_mem hX hn, fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩,
        fun x hx ↦ ZFSet.mem_inter.trans (and_iff_right hx)⟩
  refine ⟨C, hC, hCf, fun x hx ↦ ?_, fun n hn x hx y hy ↦ ?_⟩
  · obtain ⟨F, hF, hxF⟩ := hcov x hx
    obtain ⟨n, hn, hnF⟩ := hss F (ZFSet.mem_insert_of_mem _ hF)
    exact ⟨n, hn, (hCs n hn x hx).mpr (apply_eq_of_mem hsi hnF ▸ hxF)⟩
  · have hsub := ((mem_powersetIn hX).mp (apply_mem_codomain hCf hn)).2
    have hx' := (hCs n hn x (hsub hx)).mp hx
    have hy' := (hCs n hn y (hsub hy)).mp hy
    rcases ZFSet.mem_insert_iff.mp (apply_mem_codomain hsf hn) with h | h
    · exact (ZFSet.notMem_empty x (h ▸ hx')).elim
    · exact hhom _ h x hx' y hy'

/-- The set of all singletons of members of a countable set is countable. -/
theorem isCountableIn_singletons {Y X : ZFSet.{u}} (hY : Y ∈ M) (hX : X ∈ M)
    (hYc : IsCountableIn M Y) :
    let D := ZFSet.sep (fun F ↦ ∃ x ∈ Y, F = {x}) (powersetIn M X)
    D ∈ M ∧ IsCountableIn M D := by
  have hP := powersetIn_mem hX
  have hD : ZFSet.sep (fun F ↦ ∃ x ∈ Y, F = {x}) (powersetIn M X) ∈ M :=
    sep_mem_of_definable (by zfdef) hP
  exact ⟨hD, SouslinPair.countable_of_relation hD hY hYc (R := fun F x ↦ F = {x}) (by zfdef)
    (fun F hF ↦ (ZFSet.mem_sep.mp hF).2) fun _ _ _ _ _ _ h h' ↦ h.trans h'.symm⟩

/-- A countable set of reals is `σ`-homogeneous. -/
theorem oca_sigmaK1HomIn_of_isCountableIn {X B : ZFSet.{u}} (hX : X ∈ M)
    (hXc : IsCountableIn M X) : OCASigmaK1HomIn M X B := by
  obtain ⟨hD, hDc⟩ := isCountableIn_singletons hX hX hXc
  refine oca_sigmaK1HomIn_of_countable_cover hX hD hDc (fun x hx ↦ ⟨{x}, ZFSet.mem_sep.mpr
    ⟨(mem_powersetIn hX).mpr ⟨singleton_mem (trans hX hx), fun _ h ↦
      ZFSet.mem_singleton.mp h ▸ hx⟩, x, hx, rfl⟩, ZFSet.mem_singleton.mpr rfl⟩) ?_
  intro F hF x hx y hy hne
  obtain ⟨-, z, -, rfl⟩ := ZFSet.mem_sep.mp hF
  exact (hne ((ZFSet.mem_singleton.mp hx).trans (ZFSet.mem_singleton.mp hy).symm)).elim

end TopologyByExample.Forcing
