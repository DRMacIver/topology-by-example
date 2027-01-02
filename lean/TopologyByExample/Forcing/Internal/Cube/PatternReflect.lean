/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.PatternGuess
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# Reflecting singleton traces and separation at a guessed stage

At an appropriate projection, every local pattern seeing two distinct points
sees two different projections. If a pattern sees just one point we also reflect
a finite neighborhood separating that point from an auxiliary family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube.Binary

open TransitiveModel
open Internal

variable {M : Set ZFSet.{u}} [TransitiveModel M]
    {Γ Y Z F G δ γ x : ZFSet.{u}}

/-- Any point of `Y` in the pattern is unique and has an early test avoiding `Z`. -/
def Alone (M : Set ZFSet.{u}) [TransitiveModel M] (δ Y Z F G : ZFSet.{u}) : Prop :=
  ∀ y ∈ Y, Agrees F y G → (∀ z ∈ Y, Agrees F z G → z = y) ∧
    ∃ E ∈ finSubsetsIn M δ, ¬ Hit Z E y

derive_zf Alone

/-- Either a difference is witnessed early or the pattern sees at most one point. -/
def Reflected (M : Set ZFSet.{u}) [TransitiveModel M] (δ Y Z F G : ZFSet.{u}) : Prop :=
  (∃ y ∈ Y, Agrees F y G ∧ ∃ z ∈ Y, Agrees F z G ∧ ¬ Agrees δ y z) ∨
    Alone M δ Y Z F G

derive_zf Reflected

theorem Reflected.mono (h : Reflected M γ Y Z F G) (hγ : γ ∈ M) (hδ : δ ∈ M) (hs : γ ⊆ δ) :
    Reflected M δ Y Z F G := by
  rcases h with ⟨y, hy, ha, z, hz, hb, hd⟩ | h
  · exact .inl ⟨y, hy, ha, z, hz, hb, fun he ↦ hd (he.mono hs)⟩
  · refine .inr fun y hy ha ↦ ?_
    obtain ⟨hu, E, he, hn⟩ := h y hy ha
    exact ⟨hu, E, finSubsets_mono hγ hδ hs he, hn⟩

private theorem exists_reflected (hs : Y ⊆ powersetIn M (aleph1In M))
    (hsep : ∀ y ∈ Y, ∃ E ∈ finSubsetsIn M (aleph1In M), ¬ Hit Z E y) (F G : ZFSet.{u}) :
    ∃ γ ∈ aleph1In M, Reflected M γ Y Z F G := by
  by_cases hh : Hit Y F G
  · obtain ⟨y, hy, ha⟩ := hh
    by_cases hn : ∀ z ∈ Y, Agrees F z G → z = y
    · obtain ⟨E, he, hno⟩ := hsep y hy
      obtain ⟨-, hs, hf⟩ := (mem_finSubsetsIn aleph1In_mem).mp he
      obtain ⟨γ, hγ, hs'⟩ := exists_bound_finite_subset_limit isOrdinal_aleph1In
        isLimitOrdinal_aleph1In.2.1 isLimitOrdinal_aleph1In.2.2 hs hf
      refine ⟨γ, hγ, .inr fun z hz h ↦ ?_⟩
      obtain rfl := hn z hz h
      exact ⟨hn, E, mem_finSubsetsIn_of_finite (trans aleph1In_mem hγ) hf.finite hs', hno⟩
    · push Not at hn
      obtain ⟨z, hz, hb, hne⟩ := hn
      have hd : ¬ Agrees (aleph1In M) y z := by
        intro h
        exact hne (ZFSet.ext fun i ↦
          ⟨fun hi ↦ (h i (((mem_powersetIn aleph1In_mem).mp (hs hz)).2 hi)).mpr hi,
           fun hi ↦ (h i (((mem_powersetIn aleph1In_mem).mp (hs hy)).2 hi)).mp hi⟩)
      obtain ⟨i, hi, hd⟩ := exists_difference hd
      exact ⟨_, succ_mem_aleph1 hi, .inl ⟨y, hy, ha, z, hz, hb,
        fun h ↦ hd (h i (ZFSet.mem_insert _ _))⟩⟩
  · exact ⟨_, omega_mem_aleph1In, .inr (fun y hy ha ↦ (hh ⟨y, hy, ha⟩).elim)⟩

/-- At a correct guess for `Y`, also reflect information about a separated set `Z`. -/
structure Projection (M : Set ZFSet.{u}) [TransitiveModel M] (Γ Y Z δ : ZFSet.{u}) : Prop where
  countable : δ ∈ aleph1In M
  large : ZFSet.omega ⊆ δ
  accurate : Accurate M Γ δ Y
  reflects : ∀ F ∈ finSubsetsIn M δ, ∀ G ∈ finSubsetsIn M δ, Reflected M δ Y Z F G

theorem Predicts.exists_projection (h : Predicts M Γ) (hY : Y ∈ M) (hZ : Z ∈ M)
    (hs : Y ⊆ powersetIn M (aleph1In M))
    (hsep : ∀ y ∈ Y, ∃ E ∈ finSubsetsIn M (aleph1In M), ¬ Hit Z E y) :
    ∃ δ, Projection M Γ Y Z δ := by
  obtain ⟨C, hC, hc, hcl⟩ := exists_pattern_club (R := fun F G γ ↦ Reflected M γ Y Z F G)
    (by in_model) fun F _ G _ ↦ exists_reflected hs hsep F G
  obtain ⟨δ, hδ, hw, ha⟩ := h Y hY C hC hc
  have hδ' := hc.1 hδ
  refine ⟨δ, hδ', hw, ha, fun F hF G hG ↦ ?_⟩
  obtain ⟨γ, hγ, h⟩ := hcl δ hδ F hF G hG
  have hδM := trans aleph1In_mem hδ'
  exact h.mono (trans hδM hγ) hδM ((isOrdinal_aleph1In.mem hδ').subset_of_mem hγ)

end TopologyByExample.Forcing.InternalCube.Binary
