/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FenceArms.Ideal
public import Mathlib.Topology.Basic

/-!
# Fences with a common ultrafilter end

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting Lean arguments supplied to the project.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FenceArms

noncomputable section

variable {I : Type*} {𝒰 : Ultrafilter ℕ}

local notation "A" => (I × ℕ)

/-- One alternating fence per arm, with an extra point approached on all arms. -/
@[nolint unusedArguments]
def Space (I : Type*) (_𝒰 : Ultrafilter ℕ) := Option (I × ℕ)

/-- A point of a fence. -/
def node (a : I × ℕ) : Space I 𝒰 := some a

/-- The common point. -/
def tip : Space I 𝒰 := none

local notation "X" => Space I 𝒰
local notation "pt" => @node I 𝒰
local notation "p" => @tip I 𝒰

/-- The fence order, with even points below their neighbours. -/
def R (a b : A) := a = b ∨ a.2 % 2 = 0 ∧ near 1 a b

theorem nearR {a b : A} (h : R a b) : near 1 a b := by
  rcases h with rfl | h
  exacts [nearSelf _ _, h.2]

theorem transR {a b c : A} (h : R a b) (h' : R b c) : R a c := by
  rcases h with rfl | ⟨he, ha, hb, hc⟩
  · exact h'
  rcases h' with rfl | h'
  · exact Or.inr ⟨he, ha, hb, hc⟩
  have he' := h'.1
  exact (show a = b from Prod.ext ha (by omega)).symm ▸ Or.inr h'

/-- Arm points omitted by a set. -/
def M (U : Set X) := {a : A | pt a ∉ U}

/-- Upward closure within the arms. -/
def Upper (U : Set X) := ∀ a b, pt a ∈ U → R a b → pt b ∈ U

instance : TopologicalSpace X := {
  IsOpen := fun U ↦ Upper U ∧ (p ∈ U → Small 𝒰 (M U))
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, fun _ ↦ finiteSmall (by simp [M])⟩
  isOpen_inter := by
    rintro U V ⟨hu, hu'⟩ ⟨hv, hv'⟩
    refine ⟨fun a b h he ↦ ⟨hu a b h.1 he, hv a b h.2 he⟩, fun h ↦ ?_⟩
    refine subSmall ?_ (addSmall (hu' h.1) (hv' h.2))
    intro a ha
    by_cases hm : pt a ∈ U
    · exact Or.inr (fun hn ↦ ha ⟨hm, hn⟩)
    exact Or.inl hm
  isOpen_sUnion := by
    intro S hs
    refine ⟨fun a b h he ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨U, hu, ha⟩ := mem_sUnion.mp h
      exact mem_sUnion.mpr ⟨U, hu, (hs U hu).1 a b ha he⟩
    · obtain ⟨U, hu, ha⟩ := mem_sUnion.mp h
      exact subSmall (D := M U) (fun _ hn hm ↦ hn (mem_sUnion.mpr ⟨U, hu, hm⟩))
        ((hs U hu).2 ha) }

theorem op (U : Set X) : IsOpen U ↔ Upper U ∧ (p ∈ U → Small 𝒰 (M U)) := Iff.rfl

/-- The least open neighbourhood of a point on a fence. -/
def star (a : A) : Set X := pt '' {b | R a b}

theorem own (a : A) : pt a ∈ star a := ⟨a, Or.inl rfl, rfl⟩

theorem starSub {a : A} {U : Set X} (hU : IsOpen U) (ha : pt a ∈ U) : star a ⊆ U := by
  rintro _ ⟨b, hb, rfl⟩
  exact ((op _).mp hU).1 a b ha hb

theorem starOpen (a : A) : IsOpen (star (𝒰 := 𝒰) a) := by
  refine (op _).mpr ⟨fun b c h he ↦ ?_, ?_⟩
  · obtain ⟨b', hb, hb'⟩ := h
    have eq : b' = b := Option.some.inj hb'
    subst b'
    exact ⟨c, transR hb he, rfl⟩
  · rintro ⟨b, _, h⟩
    change some b = none at h
    cases h

theorem starFin (a : A) : (star (𝒰 := 𝒰) a).Finite :=
  ((ball 1 a).subset (fun b h ↦ rev (nearR (show R a b from h)))).image pt

theorem avoid {B : Set A} (hb : Small 𝒰 B) :
    ∃ U : Set X, IsOpen U ∧ p ∈ U ∧ B ⊆ M U := by
  let U := {x : X | ∀ a, x = pt a → ∀ b, R a b → b ∉ B}
  refine ⟨U, (op _).mpr ⟨?_, fun _ ↦ subSmall ?_ (thick hb 1)⟩, ?_, ?_⟩
  · intro a b ha hab c h d hd
    have eq : b = c := Option.some.inj h
    subst c
    exact ha a rfl d (transR hab hd)
  · intro a h
    by_contra hn
    apply h
    intro b eq c hc hcb
    have he : a = b := Option.some.inj eq
    subst b
    exact hn ⟨c, hcb, nearR hc⟩
  · intro a h
    change none = some a at h
    cases h
  · exact fun b h hb ↦ hb b rfl b (Or.inl rfl) h

end

end TopologyByExample.FenceArms
