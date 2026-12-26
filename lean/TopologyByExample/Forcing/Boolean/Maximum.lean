/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Language

/-!
# The maximum principle on a Boolean region

For a predicate in named parameters choose one name witnessing it wherever
any witness exists. This avoids choosing a condition in advance, or supplying
a default witness on the complement. The truth lemma for a given generic
is the converse local operation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TransitiveModel

open TreePoset

variable {M : CTM.{u}} (P : ForcingPoset M.carrier) (ρ : ℕ → P.Name)

section Maximum

variable (R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop)
  (hR : Uniform fun V _ e ↦ R V (e 0) (fun i ↦ e (i + 1)))

include hR

/-- A single name realizes the full Boolean value of the existential assertion. -/
theorem maximum :
    ∃ τ : P.Name, ∀ G (hg : IsGeneric P G),
      R (M.extend P hg).carrier (τ.eval hg) (fun i ↦ (ρ i).eval hg) ↔
        ∃ x ∈ (M.extend P hg).carrier, R (M.extend P hg).carrier x (fun i ↦ (ρ i).eval hg) := by
  let S (V : Set ZFSet.{u}) [TransitiveModel V] x e := (∃ y ∈ V, R V y e) → R V x e
  have hs : Uniform fun V _ e ↦ S V (e 0) (fun i ↦ e (i + 1)) := by
    exact ((hR.ex.reindex Nat.succ).and hR.not).not.of_iff fun _ _ _ _ ↦ not_and_not_right
  obtain ⟨τ, hτ⟩ := P.witness ρ S hs fun G hg ↦ by
    by_cases h : ∃ y ∈ (M.extend P hg).carrier,
        R (M.extend P hg).carrier y (fun i ↦ (ρ i).eval hg)
    · obtain ⟨y, hy, he⟩ := h
      exact ⟨y, hy, fun _ ↦ he⟩
    exact ⟨_, empty_mem _, fun he ↦ (h he).elim⟩
  exact ⟨τ, fun G hg ↦ ⟨fun h ↦ ⟨_, τ.mem_extend hg, h⟩, hτ G hg⟩⟩

/-- The witness can be used on any Boolean value implying existence. -/
theorem witnessOn (a : P.completion)
    (h : ∀ G (hg : IsGeneric P G), hg.point a →
      ∃ x ∈ (M.extend P hg).carrier, R (M.extend P hg).carrier x (fun i ↦ (ρ i).eval hg)) :
    ∃ τ : P.Name, ∀ G (hg : IsGeneric P G), hg.point a →
      R (M.extend P hg).carrier (τ.eval hg) (fun i ↦ (ρ i).eval hg) := by
  obtain ⟨τ, hτ⟩ := P.maximum ρ R hR
  exact ⟨_, fun G hg ha ↦ (hτ G hg).mpr (h G hg ha)⟩

end Maximum

/-- An assertion true of the given names holds throughout a cone. -/
theorem on_cone (R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop)
    (hR : Uniform R) {G} (hg : IsGeneric P G)
    (h : R (M.extend P hg).carrier (fun i ↦ (ρ i).eval hg)) :
    ∃ p ∈ G, ∀ H (hh : IsGeneric P H), p ∈ H →
      R (M.extend P hh).carrier (fun i ↦ (ρ i).eval hh) := by
  obtain ⟨p, hp, hpg, ha⟩ := (hg.point_iff _).mp ((P.point_boolean ρ R hR hg).mpr h)
  exact ⟨p, hpg, (P.atCondition_le_boolean ρ hp R hR).mp ha⟩

end TopologyByExample.Forcing.ForcingPoset
