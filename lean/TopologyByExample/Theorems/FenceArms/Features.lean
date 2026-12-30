/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FenceArms.Fixed
public import TopologyByExample.Theorems.FenceArms.Covers
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Separation, cardinality and the common tip

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting Lean arguments supplied to the project.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FenceArms

noncomputable section

variable {I : Type*} {𝒰 : Ultrafilter ℕ}

local notation "A" => (I × ℕ)

local notation "X" => Space I 𝒰
local notation "pt" => @node I 𝒰
local notation "p" => @tip I 𝒰

open Cardinal

instance : Inhabited X := ⟨p⟩

theorem no_tip (a : A) : p ∉ star a := by
  rintro ⟨b, -, hb⟩
  exact Option.some_ne_none b hb

theorem in_star {a b : A} : pt b ∈ star a ↔ R a b :=
  ⟨by
    rintro ⟨c, hc, he⟩
    exact (Option.some.inj he : c = b) ▸ hc, fun h ↦ ⟨b, h, rfl⟩⟩

instance : T0Space X := by
  refine (t0Space_iff_exists_isOpen_xor_mem _).mpr fun x y h ↦ ?_
  cases x with
  | none =>
    cases y with
    | none => exact (h rfl).elim
    | some b => exact ⟨_, starOpen b, .inr ⟨own b, no_tip b⟩⟩
  | some a =>
    cases y with
    | none => exact ⟨_, starOpen a, .inl ⟨own a, no_tip a⟩⟩
    | some b =>
      by_cases hab : R a b
      · refine ⟨_, starOpen b, .inr ⟨own b, fun he ↦ ?_⟩⟩
        have hba := in_star.mp (show pt a ∈ star b from he)
        apply h
        apply congrArg pt
        rcases hab with he | ⟨he, h₁, h₂, h₃⟩
        · exact he
        rcases hba with he' | ⟨he', -⟩
        · exact he'.symm
        exact Prod.ext h₁ (by omega)
      exact ⟨_, starOpen a, .inl ⟨own a, fun he ↦ hab (in_star.mp (show pt b ∈ star a from he))⟩⟩

theorem not_t1 [Nonempty I] : ¬T1Space X := by
  intro h
  obtain ⟨i⟩ := ‹Nonempty I›
  have ho := isClosed_singleton (x := pt (i, 1)) |>.isOpen_compl
  have hn : pt (i, 0) ≠ pt (i, 1) := fun he ↦
    Nat.zero_ne_one (congrArg Prod.snd (Option.some.inj he))
  exact ((op _).mp ho).1 (i, 0) (i, 1) hn (.inr ⟨rfl, rfl, by simp, by simp⟩) rfl

/-- Every element of a small set is at finite distance from the witness. -/
theorem small_countable {B : Set A} (hb : Small 𝒰 B) : B.Countable := by
  obtain ⟨C, hc, hf⟩ := hb
  refine (countable_iUnion fun r ↦ (hf r).countable).mono ?_
  rintro ⟨i, n⟩ h
  obtain ⟨m, hm⟩ := Ultrafilter.nonempty_of_mem (hc i)
  exact mem_iUnion.mpr ⟨n + m, h, (i, m), hm, rfl, by dsimp; omega, by dsimp; omega⟩

/-- Every neighbourhood of the tip has countable complement. -/
theorem cocountable {W : Set X} (hw : IsOpen W) (hp : p ∈ W) : Wᶜ.Countable := by
  refine ((small_countable (((op W).mp hw).2 hp)).image pt).mono ?_
  intro x hx
  cases x with
  | none => exact (hx hp).elim
  | some a => exact ⟨a, hx, rfl⟩

/-- The number of points is the number of arms when that number is infinite. -/
theorem cardinality {J : Type} [Infinite J] : #(Space J 𝒰) = #J := by
  change #(Option (J × ℕ)) = #J
  rw [mk_option, mk_prod, lift_uzero, lift_uzero, mk_nat,
    mul_aleph0_eq (aleph0_le_mk J), add_one_eq (aleph0_le_mk J)]

theorem continuum : #(Space ℝ 𝒰) = 𝔠 := cardinality.trans mk_real

theorem power_continuum : #(Space (Set ℝ) 𝒰) = 2 ^ 𝔠 := by
  rw [cardinality, mk_set, mk_real]

end

end TopologyByExample.FenceArms
