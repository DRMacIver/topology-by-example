/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.Matrix

/-!
# Preserving earlier guesses through a binary split

A guess `Γ` records which patterns are positive at each countable ordinal. To
protect an accumulation point `x` of the positive patterns at stage `δ`, ask for
every finite set of prescribed bits of `x` to follow from some positive pattern
which differs from `x`. This condition concerns integer rows only.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube.Binary

open TransitiveModel
open Internal

variable {M : Set ZFSet.{u}} [TransitiveModel M] {Γ δ α r x y : ZFSet.{u}}

/-- A positive pattern on `δ` which differs from `x`. -/
def Marked (Γ δ x F G : ZFSet.{u}) : Prop :=
  ZFSet.pair δ (ZFSet.pair F G) ∈ Γ ∧ ¬ Agrees F G x

derive_zf Marked

/-- The positive patterns at `δ` suffice to reach `x` on all the first `α` coordinates. -/
def Reaches (M : Set ZFSet.{u}) [TransitiveModel M] (Γ δ α r x : ZFSet.{u}) : Prop :=
  ∀ E ∈ finSubsetsIn M α, ∃ F ∈ finSubsetsIn M δ, ∃ G ∈ finSubsetsIn M δ, Marked Γ δ x F G ∧
    ∀ n ∈ ZFSet.omega, Reads r n F G → Reads r n E x

derive_zf Reaches

/-- The new bit specified by `x` remains compatible with every finite set of old bits. -/
def Compatible (M : Set ZFSet.{u}) [TransitiveModel M] (α r x s : ZFSet.{u}) : Prop :=
  ∀ E ∈ finSubsetsIn M α, ∃ n ∈ ZFSet.omega, Reads r n E x ∧ (n ∈ s ↔ α ∈ x)

derive_zf Compatible

/-- Preserve every earlier guess at the new bit, whenever that bit is possible. -/
def Preserves (M : Set ZFSet.{u}) [TransitiveModel M] (Γ α r s : ZFSet.{u}) : Prop :=
  ∀ δ ∈ insert α α, ∀ x ∈ powersetIn M (aleph1In M), Reaches M Γ δ α r x →
    Compatible M α r x s → ∀ E ∈ finSubsetsIn M α,
      ∃ F ∈ finSubsetsIn M δ, ∃ G ∈ finSubsetsIn M δ, Marked Γ δ x F G ∧
        ∀ n ∈ ZFSet.omega, Reads r n F G → Reads r n E x ∧ (n ∈ s ↔ α ∈ x)

derive_zf Preserves

/-- A point with arbitrarily late, distinct approximations by the chosen integer rows. -/
def Accumulates (M : Set ZFSet.{u}) [TransitiveModel M] (α r B p : ZFSet.{u}) : Prop :=
  ∀ E ∈ finSubsetsIn M α, ∀ k ∈ ZFSet.omega, ∃ n ∈ B, k ∈ n ∧ Reads r n E p ∧ ¬ Reads r n α p

derive_zf Accumulates

/-- Both bits occur arbitrarily late in `B`. -/
def Splits (B s : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, (∃ n ∈ B, k ∈ n ∧ n ∈ s) ∧ ∃ n ∈ B, k ∈ n ∧ n ∉ s

derive_zf Splits

variable {F G s t β : ZFSet.{u}}

theorem Marked.of_agrees (h : Marked Γ δ x F G) (ha : Agrees F x y) :
    Marked Γ δ y F G := ⟨h.1, fun he ↦ h.2 (he.trans ha.symm)⟩

/-- The target matters only up to the current stage. -/
theorem Reaches.of_agrees (h : Reaches M Γ δ α r x) (hδ : δ ∈ M) (hα : α ∈ M)
    (hs : δ ⊆ α) (ha : Agrees α x y) : Reaches M Γ δ α r y := by
  intro E hE
  obtain ⟨F, hF, G, hG, hm, h⟩ := h E hE
  exact ⟨F, hF, G, hG,
    hm.of_agrees (ha.mono fun _ hi ↦ hs (subset_of_mem_finSubsetsIn hδ hF hi)),
    fun n hn hf ↦ (h n hn hf).trans (ha.mono (subset_of_mem_finSubsetsIn hα hE))⟩

/-- The columns matter only up to the current stage. -/
theorem Reaches.congr (h : Reaches M Γ δ α r x) (hδ : δ ∈ M) (hα : α ∈ M)
    (hs : δ ⊆ α) (he : ∀ i ∈ α, apply r i = apply t i) : Reaches M Γ δ α t x := by
  intro E hE
  obtain ⟨F, hF, G, hG, hm, h⟩ := h E hE
  refine ⟨F, hF, G, hG, hm, fun n hn hf ↦ ?_⟩
  have hf' := hf.congr (t := r) fun i hi ↦ (he i (hs (subset_of_mem_finSubsetsIn hδ hF hi))).symm
  exact (h n hn hf').congr fun i hi ↦ he i (subset_of_mem_finSubsetsIn hα hE hi)

/-- At limit stages only bounded finite supports need to be checked. -/
theorem Reaches.mono (h : Reaches M Γ δ α r x) (hβ : β ∈ M) (hα : α ∈ M)
    (hs : β ⊆ α) : Reaches M Γ δ β r x :=
  fun E he ↦ h E (finSubsets_mono hβ hα hs he)

end TopologyByExample.Forcing.InternalCube.Binary
