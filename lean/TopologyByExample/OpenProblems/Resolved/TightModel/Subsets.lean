/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Combinatorics.ClubRegular
public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.OpenProblems.Resolved.TightModel.OldStationary

/-!
# Diamond for subsets in a transitive model

Use the constant stationary system in Fleissner's principle and test it on
characteristic functions. The guessing sequence is coded by a single binary
relation so that no choice of representatives is needed after forcing.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.HighDiamond

open TransitiveModel MillerReflect

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ μ P : ZFSet.{u}}
open NoNewReals

/-- Diamond on a specified set, using the rows of a binary relation for guesses. -/
def Guesses (V : Set ZFSet.{u}) (κ S : ZFSet.{u}) : Prop :=
  ∃ D ∈ V, ∀ A ∈ V, A ⊆ κ → ∀ C ∈ V, IsClubInAt κ C →
    ∃ a ∈ S, a ∈ C ∧ ∀ x ∈ a, ZFSet.pair a x ∈ D ↔ x ∈ A

/-- The unrestricted stationary-subset version at a fixed cardinal. -/
def AllSets (V : Set ZFSet.{u}) (κ : ZFSet.{u}) : Prop :=
  ∀ S ∈ V, IsStationaryInAt V κ S → Guesses V κ S

private theorem indicator (hk : κ ∈ V) (hr : IsRegularUncountableIn V κ)
    {A : ZFSet.{u}} (ha : A ∈ V) :
    ∃ f ∈ funsIn V κ κ, ∀ x ∈ κ, ZFSet.pair x ∅ ∈ f ↔ x ∈ A := by
  let T (x y : ZFSet.{u}) := x ∈ A ↔ y = ∅
  have ht : Definable2 V T := by unfold T; zfdef
  have h0 : (∅ : ZFSet.{u}) ∈ ZFSet.omega := zfNat_mem_omega 0
  have h (x) (_ : x ∈ κ) : ∃ y ∈ κ, T x y := by
    by_cases hx : x ∈ A
    · exact ⟨_, hr.1.1.1.isTransitive _ hr.2 h0, iff_of_true hx rfl⟩
    exact ⟨_, hr.2, iff_of_false hx fun he ↦ ZFSet.notMem_empty _ (he ▸ h0)⟩
  obtain ⟨f, hf, hff, hsel⟩ := exists_selector_of_definable hk hk ht h
  refine ⟨f, (mem_funsIn hk hk).mpr ⟨hf, hff⟩, fun x hx ↦ ?_⟩
  have hfun := isFunction_of_isFunc hff
  exact ⟨fun hp ↦ (hsel x hx).mpr (apply_eq_of_mem hfun hp),
    fun hxA ↦ (hsel x hx).mp hxA ▸ pair_apply_mem hfun ((dom_eq_of_isFunc hff).symm ▸ hx)⟩

/-- Diamond for stationary systems gives diamond on every stationary set. -/
theorem of_systems (hk : κ ∈ V) (hr : IsRegularUncountableIn V κ)
    (hd : DiamondStatInAt V κ) : AllSets V κ := by
  intro S hs hS
  have hpow := (mem_powersetIn hk).mpr ⟨hs, hS.1⟩
  obtain ⟨W, hw, hwf, hw'⟩ := exists_selector_of_definable (funsIn_mem hk hk)
    (powersetIn_mem hk) (P := fun _ y ↦ y = S) (by zfdef) fun _ _ ↦ ⟨_, hpow, rfl⟩
  have hW : IsStationarySystemIn V κ W :=
    ⟨hwf, fun f hf ↦ by rw [hw' f hf]; exact hS,
      fun f hf g hg _ _ _ ↦ by rw [hw' f hf, hw' g hg]⟩
  obtain ⟨g, hg, hgf, -, hguess⟩ := hd W hw hW
  let B := powersetIn V (ZFSet.prod κ κ)
  have hb : B ∈ V := powersetIn_mem (prod_mem hk hk)
  let T a x := ∃ r ∈ B, ZFSet.pair a r ∈ g ∧ ZFSet.pair x ∅ ∈ r
  have ht : Definable2 V T := by unfold T; zfdef
  refine ⟨_, pairSep_mem ht hk hk, fun A ha _ C hc hC ↦ ?_⟩
  obtain ⟨f, hf, hf'⟩ := indicator hk hr ha
  obtain ⟨a, ha', hac⟩ := (hguess f hf).2 C hc hC
  obtain ⟨hak, haw, he⟩ := ZFSet.mem_sep.mp ha'
  rw [hw' f hf] at haw
  refine ⟨a, haw, hac, fun x hx ↦ ?_⟩
  have hxk := hr.1.1.1.isTransitive _ hak hx
  have hfun := isFunction_of_isFunc hgf
  rw [pair_mem_pairSep, ← hf' x hxk]
  constructor
  · rintro ⟨-, -, r, -, hr, hx⟩
    rw [← apply_eq_of_mem hfun hr, ← he] at hx
    exact (pair_mem_restrict.mp hx).1
  intro hp
  exact ⟨hak, hxk, _, apply_mem_codomain hgf hak,
    pair_apply_mem hfun ((dom_eq_of_isFunc hgf).symm ▸ hak),
    he ▸ pair_mem_restrict.mpr ⟨hp, hx⟩⟩

end TopologyByExample.Forcing.HighDiamond
