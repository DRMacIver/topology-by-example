/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitLargeMask
import TopologyByExample.Theorems.ArtinianInflationSeparation
import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitFrameSites

/-!
# Countable and small fibres over a marked finite order

The two size thresholds governing pseudonormality and local injective
paths are countability and strict inequality with the continuum.
Testing both sides of each threshold gives one certificate for every
infinite cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Masks.Large

open Set SmallModels FrameOrder FiniteT0
open Cardinal hiding univ

variable {c : Code} {p q : ℕ} {κ : Cardinal.{0}} {b : Bool}

/-- Compare the countable principal ideals with those with a common upper bound. -/
def pseudo (c : Code) (q : ℕ) (b : Bool) : Bool :=
  decide (∀ x y z : c.Space, y ≤ x → z ≤ x → (∀ a, a ≤ y → b ∨ ¬marked q a) →
    ∃ w, w ≤ y ∧ w ≤ z)

/-- Maxima with small fibres have to be marked minima. -/
def localPaths (c : Code) (p q : ℕ) (b : Bool) : Bool :=
  decide (∀ x : c.Space, (∀ y, x ≤ y → y ≤ x) → b ∨ ¬marked q x →
    (∀ y, y ≤ x → x ≤ y) ∧ marked p x)

variable {Y : Type} [TopologicalSpace Y] {π : Y → c.Space}
  (h : IndiscreteFibres (weight p q κ) π) (hv : valid c p q = true)

include h hv

theorem pseudo_iff (hb : b = true ↔ κ ≤ ℵ₀) :
    PseudonormalSpace Y ↔ pseudo c q b = true := by
  have : ArtinianSpace c.Space := FiniteOpens.artinian FiniteOpens.of_finite
  have small (x : c.Space) : weight p q κ x ≤ ℵ₀ ↔ b ∨ ¬marked q x := by
    by_cases hx : marked q x
    · simp [weight, (of_decide_eq_true hv).1 x hx, hx, hb]
    rw [weight, ite_eq_right hx, iff_true_intro (Or.inr hx : b = true ∨ ¬marked q x), iff_true]
    split
    · exact one_le_aleph0
    simp
  have hc (x : c.Space) : (closure {x}).Countable := (Set.toFinite _).countable
  simp only [h.pseudonormal_iff, Topology.IsUpperSet.specializes_iff_le, small,
    pseudo, decide_eq_true_eq, hc, true_implies]

theorem paths_iff (hk : ℵ₀ ≤ κ) (hb : b = true ↔ κ < 𝔠) :
    LocallyInjectivelyPathConnectedSpace Y ↔ localPaths c p q b = true := by
  have : ArtinianSpace c.Space := FiniteOpens.artinian FiniteOpens.of_finite
  have small (x : c.Space) : weight p q κ x < 𝔠 ↔ b ∨ ¬marked q x := by
    by_cases hx : marked q x
    · simp [weight, (of_decide_eq_true hv).1 x hx, hx, hb]
    rw [weight, ite_eq_right hx, iff_true_intro (Or.inr hx : b = true ∨ ¬marked q x), iff_true]
    apply lt_of_le_of_lt _ aleph0_lt_continuum
    split
    · exact one_le_aleph0
    simp
  simp only [h.local_paths_iff, isOpen_singleton_iff_isMax, isClosed_singleton_iff_isMin,
    small, singleton_iff hk, localPaths, decide_eq_true_eq, IsMax, IsMin]

omit h hv

/-- The parameter `u` describes the total space at and above the continuum.
Below that threshold the local path test fails, and in the countable
case pseudonormality reduces to normality of the quotient. -/
def Total (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (κ : Cardinal.{0})
    (w u : ℕ) : Prop :=
  Nonempty (SeparationQuotient Y ≃ₜ X) ∧ #Y = κ ∧ ¬T0Space Y ∧
  (HasIsolatedPoint Y ↔ u.testBit 0 = true) ∧
  (HasClosedPoint Y ↔ u.testBit 1 = true) ∧
  (CollectionwiseHausdorffSpace Y ↔ u.testBit 2 = true) ∧
  (VanDouwenDSpace Y ↔ u.testBit 3 = true) ∧
  (HomeomorphismFixedPointProperty Y ↔ u.testBit 4 = true) ∧
  (PseudonormalSpace Y ↔ if κ ≤ ℵ₀ then w.testBit 0 = true else u.testBit 5 = true) ∧
  (LocallyInjectivelyPathConnectedSpace Y ↔ 𝔠 ≤ κ ∧ u.testBit 6 = true) ∧
  (HasCutPoint Y ↔ u.testBit 7 = true)

/-- Order, singleton marks, large sites, separation and a possible motion. -/
def totalCheck (c : Code) (p q s : ℕ) (g : List ℕ) (w u : ℕ) : Bool :=
  valid c p q &&
  (endpoints c p (u.testBit 0) (u.testBit 1) && separation c p == u.testBit 2 &&
    kernel c p == u.testBit 3) &&
  (action c p q g (u.testBit 4) && cut c p s (u.testBit 7)) &&
  (pseudo c q true == w.testBit 0 && pseudo c q false == u.testBit 5) &&
  (!localPaths c p q true && localPaths c p q false == u.testBit 6)

variable {w u s : ℕ} {g : List ℕ}

theorem total (ht : totalCheck c p q s g w u = true) (hk : ℵ₀ ≤ κ) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Total c.Space Y κ w u := by
  simp only [totalCheck, Bool.and_eq_true, Bool.not_eq_true', beq_iff_eq] at ht
  obtain ⟨⟨⟨⟨hv, ⟨⟨he, h₂⟩, h₃⟩⟩, ⟨hf, hc⟩⟩, ⟨hi, hj⟩⟩, ⟨hl, hm⟩⟩ := ht
  obtain ⟨Y, t, π, h, hy, hn⟩ := inflate hk hv
  obtain ⟨h₀, h₁⟩ := endpoints_iff h hk he
  refine ⟨Y, t, ⟨h.quotientHomeomorph⟩, hy, hn, h₀, h₁,
    (separation_iff h hk).trans (by rw [h₂]), (kernel_iff h hk).trans (by rw [h₃]),
    fixed_iff h hk hf, ?_, ?_, cut_iff h hk hc⟩
  · split_ifs with hκ
    · rw [pseudo_iff h hv (b := true) (iff_of_true rfl hκ), hi]
    rw [pseudo_iff h hv (b := false) (iff_of_false Bool.false_ne_true hκ), hj]
  by_cases hκ : κ < 𝔠
  · rw [paths_iff h hv hk (b := true) (iff_of_true rfl hκ), hl]
    simp only [hκ.not_ge, Bool.false_eq_true, false_and]
  rw [paths_iff h hv hk (b := false) (iff_of_false Bool.false_ne_true hκ), hm,
    and_iff_right (le_of_not_gt hκ)]

/-- A model of every infinite cardinality, with both threshold rules. -/
def Realizes (w u : ℕ) : Prop :=
  ∀ κ : Cardinal.{0}, ℵ₀ ≤ κ →
    ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      Finite X ∧ T0Space X ∧ Base X w ∧ Total X Y κ w u

/-- Decode the packed principal ideals and permutation. -/
def check (n d p q s m w u : ℕ) : Bool :=
  if h : rowsWF (SmallModels.rows n d) = true then
    let c : Code := ⟨SmallModels.rows n d, h⟩
    baseCheck c w && totalCheck c p q s (SmallModels.rows n m) w u
  else false

/-- Each successful test gives infinite spaces with the requested signs. -/
theorem from_bits (n d p q s m : ℕ) {w u : ℕ} (h : check n d p q s m w u = true) :
    Realizes w u := by
  unfold check at h
  split_ifs at h with k
  let c : Code := ⟨SmallModels.rows n d, k⟩
  change (baseCheck c w && totalCheck c p q s (SmallModels.rows n m) w u) = true at h
  rw [Bool.and_eq_true] at h
  intro κ hk
  obtain ⟨Y, t, ht⟩ := total h.2 hk
  exact ⟨c.Space, Y, inferInstance, t, inferInstance, inferInstance, base h.1, ht⟩

end TopologyByExample.FinitePoset.Extended.Masks.Large
