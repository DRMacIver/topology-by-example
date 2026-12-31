/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.RegularPowers

/-!
# Weak compactness in a transitive model

Use the partition characterization with triples. We require a regular uncountable
strong limit cardinal admitting a cofinal homogeneous set for every colouring
of its increasing triples into fewer colours than the cardinal.
The cardinal arithmetic below only uses regularity and the strong limit property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFSet TransitiveModel

/-- A subset cofinal in the strict sense. -/
def StrictlyCofinalIn (κ S : ZFSet.{u}) : Prop :=
  S ⊆ κ ∧ ∀ i ∈ κ, ∃ j ∈ S, i ∈ j

/-- The weak compactness partition property in a transitive model.
Only values at increasing triples are inspected. -/
structure IsWeaklyCompactIn (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) : Prop where
  mem : κ ∈ M
  regular : IsRegularCardinalIn M κ
  uncountable : omega ∈ κ
  strongLimit : ∀ α ∈ κ, ∃ β ∈ κ, HasInjectionIn M (powersetIn M α) β
  homogeneous : ∀ C ∈ M, (∃ μ ∈ κ, HasInjectionIn M C μ) → ∀ f ∈ M,
    IsFunc (prod κ (prod κ κ)) C f → ∃ U ∈ M, StrictlyCofinalIn κ U ∧
      ∃ c ∈ C, ∀ i ∈ U, ∀ j ∈ U, ∀ k ∈ U, i ∈ j → j ∈ k →
        apply f (pair i (pair j k)) = c

namespace IsWeaklyCompactIn

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ A B : ZFSet.{u}}

theorem ord (w : IsWeaklyCompactIn M κ) : IsOrdinal κ := w.regular.1.1

theorem bound (w : IsWeaklyCompactIn M κ) (ha : A ∈ M) (hs : A ⊆ κ)
    (hc : IsCountableIn M A) : ∃ β ∈ κ, ∀ x ∈ A, x ∈ β :=
  exists_bound_lt_of_regular w.mem w.regular w.uncountable ha hs ⟨omega, w.uncountable, hc⟩

theorem next (w : IsWeaklyCompactIn M κ) (ha : A ∈ κ) : ∃ β ∈ κ, A ∈ β := by
  have hm := trans w.mem ha
  obtain ⟨β, hβ, h⟩ := w.bound (singleton_mem hm)
    (fun _ hx ↦ (mem_singleton.mp hx).symm ▸ ha)
    (hasInjectionIn_singleton hm omega_mem omega_zero)
  exact ⟨β, hβ, h A (mem_singleton.mpr rfl)⟩

theorem small_powerset (w : IsWeaklyCompactIn M κ) (ha : A ∈ M)
    (h : ∃ α ∈ κ, HasInjectionIn M A α) :
    ∃ β ∈ κ, HasInjectionIn M (powersetIn M A) β := by
  obtain ⟨α, hα, hi⟩ := h
  obtain ⟨β, hβ, hj⟩ := w.strongLimit α hα
  have hm := trans w.mem hα
  exact ⟨β, hβ, hasInjectionIn_trans (powersetIn_mem ha) (powersetIn_mem hm)
    (trans w.mem hβ) (hasInjectionIn_powersetIn_of_hasInjectionIn ha hm hi) hj⟩

theorem small_prod (w : IsWeaklyCompactIn M κ) (ha : A ∈ κ) (hb : B ∈ κ) :
    ∃ β ∈ κ, HasInjectionIn M (prod A B) β := by
  obtain ⟨γ, hγ, hA, hB⟩ : ∃ γ ∈ κ, A ⊆ γ ∧ B ⊆ γ := by
    rcases IsOrdinal.mem_trichotomous (w.ord.mem ha) (w.ord.mem hb) with h | rfl | h
    · exact ⟨B, hb, (w.ord.mem hb).isTransitive _ h, subset_rfl⟩
    · exact ⟨A, ha, subset_rfl, subset_rfl⟩
    exact ⟨A, ha, subset_rfl, (w.ord.mem ha).isTransitive _ h⟩
  have hm := trans w.mem hγ
  have hP := powersetIn_mem hm
  obtain ⟨β, hβ, hi⟩ := w.small_powerset hP (w.strongLimit γ hγ)
  have hab := prod_mem (trans w.mem ha) (trans w.mem hb)
  refine ⟨β, hβ, hasInjectionIn_trans hab (powersetIn_mem hP) (trans w.mem hβ)
    (hasInjectionIn_of_subset hab fun z hz ↦ ?_) hi⟩
  refine (mem_powersetIn hP).mpr ⟨trans hab hz, fun t ht ↦ ?_⟩
  obtain ⟨a, ha, b, hb, rfl⟩ := mem_prod.mp hz
  refine (mem_powersetIn hm).mpr ⟨trans (trans hab hz) ht, fun x hx ↦ ?_⟩
  rcases mem_pair.mp ht with rfl | rfl
  · exact (mem_singleton.mp hx).symm ▸ hA ha
  rcases mem_pair.mp hx with rfl | rfl
  · exact hA ha
  exact hB hb

/-- Regularity bounds the range of each function and the strong limit property
bounds the number of functions into each initial segment. -/
theorem functions (w : IsWeaklyCompactIn M κ) (ha : A ∈ κ) :
    HasInjectionIn M (funsIn M A κ) κ := by
  refine hasInjectionIn_funsIn_of_regular w.mem w.regular ha fun B hb ↦ ?_
  have hA := trans w.mem ha
  have hB := trans w.mem hb
  have hP := prod_mem hA hB
  obtain ⟨β, hβ, hi⟩ := w.small_powerset hP (w.small_prod ha hb)
  exact hasInjectionIn_trans (funsIn_mem hA hB) (powersetIn_mem hP) w.mem
    (hasInjectionIn_funsIn_powersetIn_prod hA hB)
    (hasInjectionIn_trans (powersetIn_mem hP) (trans w.mem hβ) w.mem hi
      (hasInjectionIn_of_subset (trans w.mem hβ) (w.ord.isTransitive _ hβ)))

end IsWeaklyCompactIn

end TopologyByExample.Forcing
