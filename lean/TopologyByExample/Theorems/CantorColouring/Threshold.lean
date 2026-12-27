/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorColouring.Closure
public import TopologyByExample.Theorems.CantorColouring.Powers

/-!
# A ZFC lower bound for both Cantor partition arrows

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CantorColouring

open Set Filter Topology TopologicalSpace Cardinal

open scoped Ordinal

/-- A minimal counterexample lies strictly above a singular cardinal of
countable cofinality, but below or at its countable power. -/
theorem obstacle {X : Type} [TopologicalSpace X] [T2Space X]
    (hn : ¬ Splittable (univ : Set X))
    (hs : ∀ A : Set X, #A < #X → Splittable A) :
    ∃ μ < #X, #X ≤ μ ^ ℵ₀ ∧ 𝔠 < μ ∧ μ.ord.cof = ℵ₀ ∧ μ.IsSingular := by
  have hc : 𝔠 < #X := lt_of_not_ge fun h ↦ hn (of_small (by simpa using h))
  apply jump hc
  by_contra! h
  refine hn (of_below (aleph0_le_continuum.trans hc.le) ?_ hs)
  intro κ hκ
  let ν := max 𝔠 κ
  have hν : 𝔠 ≤ ν := le_max_left _ _
  have hμ := self_le_power ν one_le_aleph0
  exact ⟨ν ^ ℵ₀, h ν (max_lt hc hκ), (aleph0_le_continuum.trans hν).trans hμ,
    by rw [← power_mul, mul_eq_self le_rfl], (le_max_right _ _).trans hμ⟩

/-- The exceptional cardinal step at a minimum failure of the two-colouring. -/
def CriticalStep (κ : Cardinal.{0}) : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [T2Space X], #X ≤ κ →
    (∀ A : Set X, #A < #X → Splittable A) →
    ∀ μ < #X, #X ≤ μ ^ ℵ₀ → 𝔠 < μ → μ.ord.cof = ℵ₀ → μ.IsSingular →
      Splittable (univ : Set X)

theorem of_critical {κ : Cardinal.{0}} (h : CriticalStep κ) :
    ∀ (X : Type) [TopologicalSpace X] [T2Space X], #X ≤ κ → Splittable (univ : Set X) := by
  let T := {ν : Cardinal.{0} | ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ #X = ν ∧ ¬ Splittable (univ : Set X)}
  intro Y _ _ hy
  by_contra hn
  have hY : #Y ∈ T := ⟨Y, inferInstance, inferInstance, rfl, hn⟩
  have ht : T.Nonempty := ⟨_, hY⟩
  let ν := wellFounded_lt.min T ht
  have hv : ν ≤ #Y := le_of_not_gt (wellFounded_lt.not_lt_min T hY)
  obtain ⟨X, _, _, he, hf⟩ := (wellFounded_lt.min_mem T ht : ν ∈ T)
  have hs (A : Set X) (ha : #A < #X) : Splittable A := by
    apply of_subtype
    by_contra hA
    exact wellFounded_lt.not_lt_min T
      (show #A ∈ T from ⟨A, inferInstance, inferInstance, rfl, hA⟩) (ha.trans_eq he)
  obtain ⟨μ, hμ, hp, hc, hω, hs'⟩ := obstacle hf hs
  exact hf (h X (he.le.trans (hv.trans hy)) hs μ hμ hp hc hω hs')

/-- Every Hausdorff space of size at most the first singular cardinal can be
split into two sets neither of which contains a Cantor copy. -/
theorem up_to_aleph_omega {X : Type} [TopologicalSpace X] [T2Space X]
    (hx : #X ≤ ℵ_ ω) : Splittable (univ : Set X) := by
  refine of_critical (κ := ℵ_ ω) ?_ X hx
  intro Y _ _ hy _ μ hm _ _ _ hs
  exact ((hm.trans_le hy).not_ge hs.aleph_omega0_le).elim

end TopologyByExample.CantorColouring
