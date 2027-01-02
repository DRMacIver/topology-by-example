/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.Countable
public import TopologyByExample.Forcing.Internal.FiniteClosure
public import TopologyByExample.Forcing.Symmetric.Cohen.Model
import TopologyByExample.Forcing.Symmetric.Cohen.Patterns

/-!
# Cantor space in the basic Cohen model

The symmetric model has all the finite patterns and sees a dense proper subset
of Cantor space consisting of the added rows. Every subset of this family which
the model can count is finite. Hence countable tightness and sequentiality both
fail, although first countability and sequential compactness hold.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Symmetric.Cohen

open TransitiveModel InternalCube

variable {Δ : Set ZFSet.{u} → Prop} (M : CTMOf Δ) {G : Set ZFSet.{u}}
  (hG : IsGeneric (forcing M.carrier) G)

local notation "N" => CTMOf.carrier (model M hG)
local notation "C" => powersetIn N ZFSet.omega
local notation "τ" => opens N ZFSet.omega

theorem reals_subset : reals G ⊆ C := by
  intro x hx
  obtain ⟨i, _, rfl⟩ := mem_reals.mp hx
  exact (mem_powersetIn omega_mem).mpr ⟨trans (show reals G ∈ N from reals_mem hG) hx,
    row_subset hG _⟩

theorem reals_part : reals G ∈ powersetIn N C :=
  (mem_powersetIn (powersetIn_mem omega_mem)).mpr ⟨reals_mem hG, reals_subset M hG⟩

theorem reals_dense : ∀ x ∈ C, Internal.Adherent τ (reals G) x := by
  intro x _ U hu h
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨F, hf, hF⟩ := ((mem_opens hw).mp hu).2 x h
  obtain ⟨i, hi, -, ha⟩ := pattern hG x (finite_of_mem_finSubsetsIn hw hf)
    (subset_of_mem_finSubsetsIn hw hf) Set.finite_empty
  have hy : val G (row i) ∈ reals G := mem_reals.mpr ⟨i, hi, rfl⟩
  exact ⟨_, hy, hF _ (reals_subset M hG hy) ha⟩

theorem reals_not_closed : C \ reals G ∉ τ := by
  have hx : (∅ : ZFSet.{u}) ∈ C :=
    (mem_powersetIn omega_mem).mpr ⟨empty_mem N, ZFSet.empty_subset _⟩
  have hn : (∅ : ZFSet.{u}) ∉ reals G := by
    intro h
    obtain ⟨i, hi, he⟩ := mem_reals.mp h
    obtain ⟨n, _, h⟩ := row_nonempty hG hi
    exact ZFSet.notMem_empty n (he.symm ▸ h)
  intro hu
  obtain ⟨y, hy, h⟩ := reals_dense M hG _ hx _ hu (ZFSet.mem_sdiff.mpr ⟨hx, hn⟩)
  exact (ZFSet.mem_sdiff.mp h).2 hy

theorem only_finite : Internal.OnlyFiniteCountable N (reals G) := by
  intro B hb hc
  obtain ⟨hm, hs⟩ := (mem_powersetIn (show reals G ∈ N from reals_mem hG)).mp hb
  exact countable_finite M.countable hG hm hs hc

/-- Cantor space fails countable tightness in the symmetric model. -/
theorem not_tight : ¬ Internal.CountablyTight N C τ := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  exact fun hc ↦ reals_not_closed M hG ((only_finite M hG).closed_of_tight (S := cube hw)
    (reals_part M hG) (hausdorff hw).t1 hc)

/-- Cantor space is sequentially compact but is not sequential in this model. -/
theorem seqCompact_not_sequential : Internal.SeqCompact N C τ ∧ ¬ Internal.Sequential N C τ := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  refine ⟨seqCompact_of_countable hw isCountableIn_omega, fun hs ↦ reals_not_closed M hG ?_⟩
  exact (only_finite M hG).closed_of_sequential (S := cube hw) (reals_part M hG)
    (hausdorff hw).t1 hs

/-- The same explicit space refutes the assertion J. -/
theorem not_J : ¬ Internal.J N := fun h ↦ not_tight M hG (J_cantor h)

end TopologyByExample.Forcing.Symmetric.Cohen
