/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalQ.Shift
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The action on labels

Translate the row numbers in the two parts of a label by the same permutation.
The result is again a permutation action, with open stabilisers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiagonalQ

open TransitiveModel FSFrame

local notation "ω" => ZFSet.omega

/-- A permutation action on labels lifting one on rows. -/
structure Translation (W Γ X e π σ : ZFSet.{u}) : Prop where
  perm : Perm W Γ σ
  moves : ∀ g ∈ Γ, ∀ i ∈ W, Moves X e π g i (apply (apply σ g) i)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {π X e : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V ω

private theorem support (he : Labels V X e) (hp : Perm ω Γ π) {i : ZFSet.{u}}
    (hi : i ∈ W) : ∃ m ∈ ω, ∀ g ∈ Γ, g ∩ m = ∅ → Moves X e π g i i := by
  obtain ⟨has, haf⟩ := (mem_finSubsetsIn_iff (prod_mem omega_mem rndBinSeqs_mem)).mp
    (he.parts hi).1
  obtain ⟨hbs, hbf⟩ := (mem_finSubsetsIn_iff (prod_mem omega_mem he.points)).mp
    (he.parts hi).2.1
  obtain ⟨m, hm, hm'⟩ := finite_fixed (finite_union haf hbf) («Γ» := Γ)
    (P := fun g z ↦ apply (apply π g) (pairFst z) = pairFst z) fun z hz ↦ by
      apply hp.fixed
      rcases ZFSet.mem_union.mp hz with h | h
      · obtain ⟨k, hk, x, _, rfl⟩ := ZFSet.mem_prod.mp (has h)
        rwa [pairFst_pair]
      · obtain ⟨k, hk, x, _, rfl⟩ := ZFSet.mem_prod.mp (hbs h)
        rwa [pairFst_pair]
  exact ⟨m, hm, fun g hg hd ↦
    ⟨Shift.fixed hp hg fun z hz ↦ hm' _ hg hd z (ZFSet.mem_union.mpr (.inl hz)),
      Shift.fixed hp hg fun z hz ↦ hm' _ hg hd z (ZFSet.mem_union.mpr (.inr hz))⟩⟩

theorem exists_translation (he : Labels V X e) (hπ : π ∈ V) (hp : Perm ω Γ π) :
    ∃ σ ∈ V, Translation W Γ X e π σ := by
  have he' := he.mem
  have hx := he.points
  have ht := rndBinSeqs_mem (M := V)
  have ho : ZFSet.omega.{u} ∈ V := omega_mem
  have hdef : Definable3 V (Moves X e π) := by
    unfold Moves Shift pos neg pairFst pairSnd
    zfdef
  obtain ⟨σ, hσ, h⟩ := matrix (finSubsetsIn_mem ho) aleph1In_mem hdef
    fun _ hg _ hi ↦ exists_moves he hp hg hi
  refine ⟨σ, hσ, ⟨fun g hg ↦ (h g hg).1, ?_, ?_, ?_⟩, fun g hg ↦ (h g hg).2⟩
  · intro i hi
    have h0 := empty_mem_finSubsetsIn ho
    obtain ⟨m, _, hfix⟩ := support he hp hi
    exact Moves.unique he hp h0 (apply_mem_codomain (h _ h0).1 hi) hi
      ((h _ h0).2 _ hi) (hfix _ h0 (by ext; simp))
  · intro g hg k hk i hi
    have hj := apply_mem_codomain (h _ hk).1 hi
    have hf := Orbit.add_fin ho hg hk
    have hs := (h _ hk).2 _ hi
    have ht' := (h _ hg).2 _ hj
    exact Moves.unique he hp hf (apply_mem_codomain (h _ hg).1 hj)
      (apply_mem_codomain (h _ hf).1 hi)
      ⟨hs.1.mul hp hg hk ht'.1, hs.2.mul hp hg hk ht'.2⟩ ((h _ hf).2 _ hi)
  · intro i hi
    obtain ⟨m, hm, hfix⟩ := support he hp hi
    exact ⟨m, hm, fun g hg hd ↦ Moves.unique he hp hg (apply_mem_codomain (h _ hg).1 hi)
      hi ((h _ hg).2 _ hi) (hfix _ hg hd)⟩

end TopologyByExample.Forcing.DiagonalQ
