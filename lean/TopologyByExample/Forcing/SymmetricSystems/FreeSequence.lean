/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SymmetricSystems.Levels
public import TopologyByExample.Forcing.SymmetricSystems.FarData
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# The forcing with symmetric systems adds a free sequence

* `Points.exists_pair`: finitely many neighbourhoods and members of the generic filter give one
  pair of far sets.
* `Points.hasFreeSequenceOver`: if the data are the ones of `Points.exists_data`, then the forcing
  with symmetric systems adds a free sequence.
* `hasFreeSequenceOver_infPoset`: free sequences over the extension by the poset of infinite sets
  modulo finite sets are free sequences over the model.
* `exists_sys_of_far`: for a splitting relation of being far, which has no free sequence in the
  extensions by the branches of a Souslin tree, there is a forcing with symmetric systems in the
  extension by the poset of infinite sets modulo finite sets, which has the properness isomorphism
  condition, keeps the Souslin tree and adds a free sequence.

We choose levels `d ξ`, for `ξ < ω₁`, in increasing order. The point of the level `d (η + 1)` is in
the neighbourhoods which belong to `d ξ` for `ξ > η`, and it contains the members of the generic
filter which belong to `d ξ` for `ξ ≤ η`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.SymmetricSystems

open Forcing TransitiveModel ProperIteration

variable {M : CTM.{u}}

/-- **The forcing with symmetric systems adds a free sequence.** -/
theorem Points.hasFreeSequenceOver (Q : Points M.carrier) {N : CTM.{u}}
    (hMN : M.carrier ⊆ N.carrier) (h1 : aleph1In N.carrier = aleph1In M.carrier)
    {E : Sys N.carrier} {X B : ZFSet.{u}}
    (hX : ZFSet.IsFunc (aleph1In M.carrier) (powersetIn M.carrier ZFSet.omega) X)
    (hB : ZFSet.IsFunc (aleph1In M.carrier) (infs M.carrier) B)
    (hR : ∀ j ∈ aleph1In M.carrier, ZFSet.pair (ZFSet.omega \ apply X j) (apply B j) ∈ Q.R)
    (hinn : ∀ i j, ZFSet.pair i j ∈ E.inn → Q.family.Off (apply X j) i)
    (hok : ∀ α i, ZFSet.pair α i ∈ E.ok → ∀ j ∈ α, apply B j ∈ apply Q.k i)
    {G : Set ZFSet.{u}} (hG : IsGeneric (symPoset E) G) :
    HasFreeSequenceOver M.carrier (N.extend _ hG).carrier Q.R := by
  have hG1 := symPoset_aleph1In_eq hG
  obtain ⟨L, hL, hLi⟩ := exists_levels hG
  refine Q.family.hasFreeSequenceOver (hMN.trans (subset_genericExtension _ hG.one_mem))
    (hG1.trans h1) hL hX hB hR (fun α i h ↦ ?_) (fun β hβ ↦ ?_) fun δ j h ↦ ?_
  · have h := (hLi _ _).mp h
    exact ⟨hG1 ▸ h.level_mem, (h1 ▸ h.point_mem : i ∈ aleph1In M.carrier)⟩
  · obtain ⟨α, i, h, hβα⟩ := exists_level hG (hG1 ▸ hβ)
    exact ⟨α, i, (hLi _ _).mpr h, hβα⟩
  · obtain ⟨s, hs, hne, hs1, h⟩ := ((hLi _ _).mp h).exists_finite hG
    refine ⟨s, hs, hne, (h1 ▸ hs1 : ∀ x ∈ s, x ∈ aleph1In M.carrier), fun α i hl ↦ ?_⟩
    have hl := (hLi _ _).mp hl
    exact ⟨fun hα ↦ let ⟨x, hx, hix⟩ := (h α i hl).1 hα; ⟨x, hx, hinn _ _ hix⟩,
      fun hα x hx ↦ hok _ _ hl.ok x ((h α i hl).2 hα x hx)⟩

/-- The poset of infinite sets modulo finite sets adds no sets of natural numbers and keeps `ℵ₁`.
Hence free sequences over the extension are free sequences over the model. -/
theorem hasFreeSequenceOver_infPoset {U : Set ZFSet.{u}} (hU : IsGeneric (infPoset M.carrier) U)
    {L : Set ZFSet.{u}} {R : ZFSet.{u}} : HasFreeSequenceOver (M.extend _ hU).carrier L R ↔
      HasFreeSequenceOver M.carrier L R := by
  unfold HasFreeSequenceOver
  rw [countablyClosed_aleph1In_eq M _ infPoset_isCountablyClosed hU,
    countablyClosed_powersetIn_omega_eq M _ infPoset_isCountablyClosed hU]

/-- **The forcing for a relation of being far.** Let `R` be a splitting relation of being far in a
model of the continuum hypothesis, and let `T` be a Souslin tree none of whose branches adds a free
sequence for `R`. In the extension by the poset of infinite sets modulo finite sets there is a
forcing with symmetric systems which has the properness isomorphism condition, keeps the Souslin
tree and adds a free sequence for `R`. -/
theorem exists_sys_of_far (hCH : CHIn M.carrier) {R T : ZFSet.{u}} (hRM : R ∈ M.carrier)
    (hf : IsFarOn ZFSet.omega (powersetIn M.carrier ZFSet.omega) R)
    (hs : IsSplittingFarOn ZFSet.omega (powersetIn M.carrier ZFSet.omega) R)
    (hTM : T ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier T)
    (hno : ∀ b (hb : IsGeneric (b3SouslinTreePoset T hTM hT) b),
      ¬ HasFreeSequenceOver M.carrier (M.extend _ hb).carrier R)
    {U : Set ZFSet.{u}} (hU : IsGeneric (infPoset M.carrier) U) :
    ∃ E : Sys (M.extend _ hU).carrier, IsPicIn (M.extend _ hU).carrier (symPoset E) ∧
      ∀ G (hG : IsGeneric (symPoset E) G),
        IsBinarySouslinTreeIn ((M.extend _ hU).extend _ hG).carrier T ∧
          HasFreeSequenceOver M.carrier ((M.extend _ hU).extend _ hG).carrier R := by
  obtain ⟨Q, rfl⟩ := exists_points hCH hRM hf hs
  have hsub : M.carrier ⊆ (M.extend _ hU).carrier := subset_genericExtension _ hU.one_mem
  have hT' := countablyClosed_preserves_souslin_tree M _ infPoset_isCountablyClosed hU hTM hT
  obtain ⟨D, hS, X, -, B, -, hX, hB, hR, hinn, hok⟩ :=
    Q.exists_data hTM hT hU hno (hsub hTM) hT'
  obtain ⟨E, rfl⟩ := D.exists_sys
  exact ⟨E, isPicIn_symPoset E, fun G hG ↦ ⟨symPoset_keeps_souslin (hsub hTM) hT' hS hG,
    Q.hasFreeSequenceOver hsub (countablyClosed_aleph1In_eq M _ infPoset_isCountablyClosed hU)
      hX hB hR hinn hok hG⟩⟩

end TopologyByExample.SymmetricSystems
