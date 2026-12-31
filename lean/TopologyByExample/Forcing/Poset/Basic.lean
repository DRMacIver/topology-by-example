/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Formulas

/-!
# Forcing posets

Forcing posets with a weakest condition which are elements of a transitive model, compatible
conditions, dense sets and antichains.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- A forcing poset `(P, ≤, 1)` inside a transitive model `M` of ZFC.
We follow Kunen/Halbeisen: `pair p q ∈ le` (`p ≤ q`) means `p` extends / is stronger than `q`,
and `one` is the weakest (top) condition. -/
structure ForcingPoset (M : Set ZFSet.{u}) [TransitiveModel M] : Type (u + 1) where
  /-- The set of forcing conditions. -/
  P : ZFSet.{u}
  /-- The preorder relation `≤` as a subset of `P × P`. -/
  le : ZFSet.{u}
  /-- The weakest (top) condition `1 ∈ P`. -/
  one : ZFSet.{u}
  /-- `P` belongs to `M`. -/
  P_mem : P ∈ M
  /-- `le` belongs to `M`. -/
  le_mem : le ∈ M
  /-- `one` belongs to `M`. -/
  one_mem : one ∈ M
  /-- `one ∈ P`. -/
  one_mem_P : one ∈ P
  /-- `le ⊆ P × P`. -/
  le_subset : le ⊆ ZFSet.prod P P
  /-- Reflexivity on `P`. -/
  le_refl : ∀ p ∈ P, ZFSet.pair p p ∈ le
  /-- Transitivity. -/
  le_trans : ∀ ⦃p q r⦄, ZFSet.pair p q ∈ le → ZFSet.pair q r ∈ le → ZFSet.pair p r ∈ le
  /-- `one` is above every condition in `P`. -/
  le_one : ∀ p ∈ P, ZFSet.pair p one ∈ le

/-- Density on a specified set with a specified order relation. This form also
applies to the traces of a poset and a dense set in a smaller model. -/
def IsDenseRel (P le D : ZFSet.{u}) : Prop :=
  ∀ p ∈ P, ∃ q ∈ D, ZFSet.pair q p ∈ le

namespace ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)

/-- The data of a forcing order determine it. -/
@[ext]
theorem ext {R S : ForcingPoset M} (hP : R.P = S.P) (hl : R.le = S.le)
    (ho : R.one = S.one) : R = S := by
  cases R
  cases S
  cases hP
  cases hl
  cases ho
  rfl

/-- `poset.Le p q` means `p ≤ q` (`p` is stronger than `q`). -/
def Le (p q : ZFSet.{u}) : Prop := ZFSet.pair p q ∈ poset.le

theorem Le.mem_left {poset : ForcingPoset M} {p q : ZFSet.{u}} (h : poset.Le p q) : p ∈ poset.P :=
  (ZFSet.pair_mem_prod.mp (poset.le_subset h)).1

theorem Le.mem_right {poset : ForcingPoset M} {p q : ZFSet.{u}} (h : poset.Le p q) : q ∈ poset.P :=
  (ZFSet.pair_mem_prod.mp (poset.le_subset h)).2

theorem Le.refl {poset : ForcingPoset M} {p : ZFSet.{u}} (hp : p ∈ poset.P) : poset.Le p p :=
  poset.le_refl p hp

theorem Le.trans {poset : ForcingPoset M} {p q r : ZFSet.{u}}
    (h₁ : poset.Le p q) (h₂ : poset.Le q r) : poset.Le p r :=
  poset.le_trans h₁ h₂

theorem le_one' {poset : ForcingPoset M} {p : ZFSet.{u}} (hp : p ∈ poset.P) :
    poset.Le p poset.one :=
  poset.le_one p hp

/-- Two conditions are compatible if they have a common extension in `P`. -/
def Compat (p q : ZFSet.{u}) : Prop :=
  ∃ r ∈ poset.P, poset.Le r p ∧ poset.Le r q

/-- Two conditions are incompatible (`p ⊥ q`) if they have no common extension. -/
def Incompat (p q : ZFSet.{u}) : Prop :=
  ¬ poset.Compat p q

theorem Compat.symm {poset : ForcingPoset M} {p q : ZFSet.{u}} (h : poset.Compat p q) :
    poset.Compat q p :=
  let ⟨r, hr, h₁, h₂⟩ := h; ⟨r, hr, h₂, h₁⟩

theorem Compat.refl {poset : ForcingPoset M} {p : ZFSet.{u}} (hp : p ∈ poset.P) :
    poset.Compat p p :=
  ⟨p, hp, poset.le_refl p hp, poset.le_refl p hp⟩

theorem Compat.of_le {poset : ForcingPoset M} {p q : ZFSet.{u}} (h : poset.Le p q) :
    poset.Compat p q :=
  ⟨p, h.mem_left, poset.le_refl p h.mem_left, h⟩

/-- A set `D` is dense in `poset` if every condition has an extension in `D`. -/
def IsDense (D : ZFSet.{u}) : Prop :=
  ∀ p ∈ poset.P, ∃ q ∈ D, poset.Le q p

/-- A set `D` is dense below `p` if every extension of `p` has a further extension in `D`. -/
def IsDenseBelow (p D : ZFSet.{u}) : Prop :=
  ∀ q ∈ poset.P, poset.Le q p → ∃ r ∈ D, poset.Le r q

theorem IsDense.denseBelow {poset : ForcingPoset M} {D : ZFSet.{u}} (hD : poset.IsDense D)
    (p : ZFSet.{u}) : poset.IsDenseBelow p D :=
  fun q hq _ => hD q hq

theorem IsDenseBelow.mono {poset : ForcingPoset M} {p q D : ZFSet.{u}}
    (hD : poset.IsDenseBelow p D) (hqp : poset.Le q p) : poset.IsDenseBelow q D :=
  fun r hr hrq => hD r hr (hrq.trans hqp)

/-- An antichain is a subset of `P` whose distinct elements are pairwise incompatible. -/
def IsAntichain (A : ZFSet.{u}) : Prop :=
  A ⊆ poset.P ∧ ∀ p ∈ A, ∀ q ∈ A, p ≠ q → poset.Incompat p q

/-- A maximal antichain is an antichain compatible with every condition in `P`. -/
def IsMaxAntichain (A : ZFSet.{u}) : Prop :=
  poset.IsAntichain A ∧ ∀ p ∈ poset.P, ∃ q ∈ A, poset.Compat p q

/-! ### `Δ₀` Definability of Poset Relations -/

theorem delta0_le (i j : ℕ) : Delta0Pred M (fun ρ => poset.Le (ρ i) (ρ j)) :=
  Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty poset.le_mem i j

theorem delta0_compat (i j : ℕ) : Delta0Pred M (fun ρ => poset.Compat (ρ i) (ρ j)) :=
  Delta0Pred.bex_const TransitiveModel.trans poset.P_mem
    ((poset.delta0_le 0 (i + 1)).and (poset.delta0_le 0 (j + 1)))

theorem delta0_incompat (i j : ℕ) : Delta0Pred M (fun ρ => poset.Incompat (ρ i) (ρ j)) :=
  (poset.delta0_compat i j).not

theorem delta0_isAntichain (i : ℕ) : Delta0Pred M (fun ρ => poset.IsAntichain (ρ i)) := by
  have h1 : Delta0Pred M (fun ρ => ∀ p ∈ ρ i, p ∈ poset.P) :=
    Delta0Pred.ball TransitiveModel.trans i (Delta0Pred.mem_const poset.P_mem 0)
  have h2 : Delta0Pred M (fun ρ =>
      ∀ p ∈ ρ i, ∀ q ∈ ρ i, p ≠ q → poset.Incompat p q) :=
    Delta0Pred.ball TransitiveModel.trans i
      (Delta0Pred.ball TransitiveModel.trans (i + 1)
        ((Delta0Pred.eq TransitiveModel.nonempty 1 0).not.imp (poset.delta0_incompat 1 0)))
  exact (h1.and h2).of_iff fun _ _ => Iff.rfl

end ForcingPoset

end TopologyByExample.Forcing
