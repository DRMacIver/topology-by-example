/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.BinarySplit
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# An internal matrix with a binary split at every infinite stage

Use the first countably many columns to isolate individual integer rows. Later
columns defeat attempted convergences while keeping all earlier pattern promises.
The graph of the entire construction is an element of the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube.Binary

open TransitiveModel
open Internal

variable {M : Set ZFSet.{u}} [TransitiveModel M] {Γ D α r : ZFSet.{u}}

/-- The requirements on the next column of the matrix. -/
def Step (M : Set ZFSet.{u}) [TransitiveModel M] (Γ D α r s : ZFSet.{u}) : Prop :=
  (α ∈ ZFSet.omega ∧ s = {α}) ∨
  (α ∉ ZFSet.omega ∧ Preserves M Γ α r s ∧
    ((∃ p ∈ powersetIn M (aleph1In M), Accumulates M α r (apply D α ∩ ZFSet.omega) p) →
      Splits (apply D α ∩ ZFSet.omega) s))

derive_zf Step

/-- When no split is needed, a column of zeros does no harm. -/
theorem preserves_empty (M : Set ZFSet.{u}) [TransitiveModel M] (Γ α r : ZFSet.{u}) :
    Preserves M Γ α r ∅ := by
  intro δ _ x _ hx hc E hE
  obtain ⟨F, hF, G, hG, hm, h⟩ := hx E hE
  obtain ⟨n, -, -, hn⟩ := hc E hE
  exact ⟨F, hF, G, hG, hm, fun k hk h' ↦ ⟨h k hk h',
    iff_of_false (ZFSet.notMem_empty k) (fun h ↦ ZFSet.notMem_empty n (hn.mpr h))⟩⟩

/-- Each stage can be completed using only internal sets. -/
theorem exists_step (hΓ : Γ ∈ M) (hD : D ∈ M) (hα : α ∈ aleph1In M) (hr : r ∈ M) :
    ∃ s ∈ powersetIn M ZFSet.omega, Step M Γ D α r s := by
  have hαM := trans aleph1In_mem hα
  by_cases h : α ∈ ZFSet.omega
  · exact ⟨{α}, (mem_powersetIn omega_mem).mpr ⟨singleton_mem hαM,
      fun _ h' ↦ ZFSet.mem_singleton.mp h' ▸ h⟩, .inl ⟨h, rfl⟩⟩
  let B := apply D α ∩ ZFSet.omega
  by_cases hp : ∃ p ∈ powersetIn M (aleph1In M), Accumulates M α r B p
  · obtain ⟨p, hp, ha⟩ := hp
    obtain ⟨e, he, hi⟩ := isCountableIn_of_mem_aleph1In hα
    have hB : B ∈ M := by in_model
    have ho := isOrdinal_aleph1In.mem hα
    have hpM := trans (powersetIn_mem aleph1In_mem) hp
    obtain ⟨c, hc, hcuts, hs⟩ := exists_schedule hΓ hαM ho hr hB hpM he hi ha
    have hsc : Schedule M Γ α r B p e c := ⟨hi, hcuts, hs⟩
    obtain ⟨L, hL, hl⟩ := exists_twoColors M
    exact ⟨_, colored_mem hαM hr he hpM hc hL, .inr ⟨h, hsc.preserves hαM ho hl,
      fun _ ↦ hsc.splits (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hl⟩⟩
  · exact ⟨∅, (mem_powersetIn omega_mem).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩,
      .inr ⟨h, preserves_empty M Γ α r, fun h ↦ (hp h).elim⟩⟩

/-- One complete splitting matrix. -/
structure Run (M : Set ZFSet.{u}) [TransitiveModel M] (Γ D r : ZFSet.{u}) : Prop where
  mem : r ∈ M
  func : ZFSet.IsFunc (aleph1In M) (powersetIn M ZFSet.omega) r
  step : ∀ α ∈ aleph1In M, Step M Γ D α (restrict r α) (apply r α)

/-- Perform the entire construction by internal recursion. -/
theorem exists_run (hΓ : Γ ∈ M) (hD : D ∈ M) : ∃ r, Run M Γ D r := by
  have hP := powersetIn_mem (M := M) omega_mem
  have hz : ∅ ∈ powersetIn M ZFSet.omega :=
    (mem_powersetIn omega_mem).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩
  obtain ⟨r, hr, hs⟩ := exists_ord_seq_of_step aleph1In_mem isOrdinal_aleph1In hP hz
    (Step := Step M Γ D) (by in_model) fun _ hα _ hr _ _ ↦ exists_step hΓ hD hα hr
  obtain ⟨hr, hf⟩ := (mem_funsIn aleph1In_mem hP).mp hr
  exact ⟨r, hr, hf, hs⟩

end TopologyByExample.Forcing.InternalCube.Binary
