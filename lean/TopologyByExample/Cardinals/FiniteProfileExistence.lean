/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.FiniteProfileBounds
import Mathlib.Topology.Order.UpperLowerSetTopology
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Finite T₀ spaces of prescribed width and extremal counts

Start with a chain and isolated incomparable points. Comparisons with
the top and bottom of the chain reduce the two extremal counts. The size
condition leaves a point on the chain incomparable with all outside
points, giving the required width.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

open Cardinal

namespace ChainWitness

/-- The topology of upper sets realizes a finite partial order. A cofinal antichain
counts the maximal points, a coinitial antichain counts the minimal points, and
matching antichain and chain cover give the width. -/
theorem topology_of_order {X : Type} [Finite X] {n w a b : ℕ} (hs : #X = n)
    (r : X → X → Prop) (hr : ∀ x, r x x)
    (ht : ∀ x y z, r x y → r y z → r x z)
    (ha : ∀ x y, r x y → r y x → x = y)
    (u : Fin a → X) (hu : ∀ i j, r (u i) (u j) → i = j) (hcu : ∀ x, ∃ i, r x (u i))
    (v : Fin b → X) (hv : ∀ i j, r (v i) (v j) → i = j) (hcv : ∀ x, ∃ j, r (v j) x)
    (p : Fin w → X) (hp : ∀ i j, r (p i) (p j) → i = j)
    (c : X → Fin w) (hc : ∀ x y, c x = c y → r x y ∨ r y x) :
    ∃ _ : TopologicalSpace X, T0Space X ∧ Profile X n n a b w b := by
  let : PartialOrder X := { le := r, le_refl := hr, le_trans := ht, le_antisymm := ha }
  let : TopologicalSpace X := Topology.upperSet X
  have spec (x y : X) : x ⤳ y ↔ r y x := Topology.IsUpperSet.specializes_iff_le
  have h0 : T0Space X := (t0Space_iff_inseparable X).mpr fun x y h ↦
    ha x y ((spec _ _).mp h.specializes') ((spec _ _).mp h.specializes)
  have hl := lindelofDegree_of_generators v
    (fun i j h ↦ (hv j i ((spec _ _).mp h)).symm)
    (fun x ↦ (hcv x).imp fun _ h ↦ (spec _ _).mpr h)
  refine ⟨_, h0, profile hs ((weight_eq_mk X).trans hs) ?_ hl ?_
    ((extent_eq_lindelofDegree X).trans hl)⟩
  · exact density_of_generators u (fun i j h ↦ (hu j i ((spec _ _).mp h)).symm)
      (fun x ↦ (hcu x).imp fun _ h ↦ (spec _ _).mpr h)
  · exact spread_of_chains p c (fun i j h ↦ (hp j i ((spec _ _).mp h)).symm)
      (fun x y h ↦ (hc y x h.symm).imp (spec _ _).mpr (spec _ _).mpr)

variable {n w a b : ℕ}

/-- The last n − w + 1 labels form a chain. Its endpoints also compare to
the outside points above the respective cutoffs. -/
def rel (w a b : ℕ) (x y : Fin n) : Prop :=
  x.val = y.val ∨
  w ≤ x.val + 1 ∧ x.val ≤ y.val ∨
  a ≤ x.val + 1 ∧ y.val + 1 = n ∨
  x.val + 1 = w ∧ b ≤ y.val + 1

theorem trans (ha : a ≤ w) (hb : b ≤ w) (hn : w ≤ n)
    (he : w = n → a = w ∧ b = w) :
    ∀ x y z : Fin n, rel w a b x y → rel w a b y z → rel w a b x z := by
  intro x y z
  unfold rel
  omega

theorem antisymm (he : w = n → a = w ∧ b = w) :
    ∀ x y : Fin n, rel w a b x y → rel w a b y x → x = y := by
  intro x y
  unfold rel
  omega

/-- Take the first k − 1 outside points together with a chosen chain point. -/
def family {k : ℕ} (h : k ≤ n) (z : Fin n) (i : Fin k) : Fin n :=
  if i.val + 1 = k then z else ⟨i.val, i.isLt.trans_le h⟩

theorem antichain {k : ℕ} (h : k ≤ n) (hk : k ≤ w) (z : Fin n)
    (hz : w ≤ z.val + 1) (hu : z.val + 1 = n → k ≤ a) (hl : z.val + 1 = w → k ≤ b) :
    ∀ i j, rel w a b (family h z i) (family h z j) → i = j := by
  intro i j
  unfold rel family
  split_ifs <;> simp only <;> omega

theorem cofinal (ha : 0 < a) (h : a ≤ n) (z : Fin n) (hz : z.val + 1 = n) :
    ∀ x, ∃ i, rel w a b x (family h z i) := by
  intro x
  by_cases hx : a ≤ x.val + 1
  · refine ⟨⟨a - 1, by omega⟩, ?_⟩
    simp only [family, ite_eq_left (show a - 1 + 1 = a by omega)]
    exact Or.inr (Or.inr (Or.inl ⟨hx, hz⟩))
  · refine ⟨⟨x.val, by omega⟩, ?_⟩
    simp only [family, ite_eq_right (show x.val + 1 ≠ a by omega)]
    exact Or.inl rfl

theorem coinitial (hb : 0 < b) (h : b ≤ n) (z : Fin n) (hz : z.val + 1 = w) :
    ∀ x, ∃ j, rel w a b (family h z j) x := by
  intro x
  by_cases hx : b ≤ x.val + 1
  · refine ⟨⟨b - 1, by omega⟩, ?_⟩
    simp only [family, ite_eq_left (show b - 1 + 1 = b by omega)]
    exact Or.inr (Or.inr (Or.inr ⟨hz, hx⟩))
  · refine ⟨⟨x.val, by omega⟩, ?_⟩
    simp only [family, ite_eq_right (show x.val + 1 ≠ b by omega)]
    exact Or.inl rfl

/-- A labelled partial order with certificates of width and both extremal counts. -/
structure Presentation (n w a b : ℕ) where
  /-- The order relation on the labels. -/
  r : Fin n → Fin n → Prop
  refl : ∀ x, r x x
  trans : ∀ x y z, r x y → r y z → r x z
  antisymm : ∀ x y, r x y → r y x → x = y
  /-- Maximal labels. -/
  upper : Fin a → Fin n
  upper_anti : ∀ i j, r (upper i) (upper j) → i = j
  cofinal : ∀ x, ∃ i, r x (upper i)
  /-- Minimal labels. -/
  lower : Fin b → Fin n
  lower_anti : ∀ i j, r (lower i) (lower j) → i = j
  coinitial : ∀ x, ∃ i, r (lower i) x
  /-- A largest antichain. -/
  middle : Fin w → Fin n
  middle_anti : ∀ i j, r (middle i) (middle j) → i = j
  /-- A chain cover of the same size. -/
  chain : Fin n → Fin w
  comparable : ∀ x y, chain x = chain y → r x y ∨ r y x

/-- The first w − 1 labels are incomparable. The remaining labels form
a chain whose endpoints control both extremal counts. -/
theorem exists_presentation (n w a b : ℕ) (ha : 0 < a) (hb : 0 < b) (haw : a ≤ w)
    (hbw : b ≤ w) (hn : w + (if a < w then 1 else 0) + (if b < w then 1 else 0) ≤ n) :
    Nonempty (Presentation n w a b) := by
  have hw : w ≤ n := by omega
  have he : w = n → a = w ∧ b = w := by split_ifs at hn <;> omega
  let u : Fin n := ⟨n - 1, by omega⟩
  let v : Fin n := ⟨w - 1, by omega⟩
  let z : Fin n := ⟨w - 1 + (if b < w then 1 else 0), by omega⟩
  let c (x : Fin n) : Fin w := ⟨min x.val (w - 1), by omega⟩
  have hu : u.val + 1 = n := by dsimp [u]; omega
  have hv : v.val + 1 = w := by dsimp [v]; omega
  have hz : z.val + 1 = w + (if b < w then 1 else 0) := by dsimp [z]; omega
  refine ⟨Presentation.mk (rel w a b) (fun _ ↦ Or.inl rfl)
    (ChainWitness.trans haw hbw hw he) (ChainWitness.antisymm he)
    (family (haw.trans hw) u) (antichain _ haw u (by omega) (fun _ ↦ le_rfl) (by omega))
    (cofinal ha _ u hu)
    (family (hbw.trans hw) v) (antichain _ hbw v hv.ge (by omega) (fun _ ↦ le_rfl))
    (coinitial hb _ v hv)
    (family hw z) (antichain _ le_rfl z (by omega) ?_ ?_) c ?_⟩
  · intro he
    by_contra! h
    rw [ite_eq_left h] at hn
    omega
  · intro he
    by_contra! h
    rw [ite_eq_left h] at hz
    omega
  · intro x y h
    have h' : min x.val (w - 1) = min y.val (w - 1) := congrArg Fin.val h
    unfold rel
    omega

end ChainWitness

open ChainWitness

/-- All feasible positive widths and counts of maximal and minimal points occur
in the topology of upper sets of a finite partial order. -/
theorem exists_t0_profile (n w a b : ℕ) (ha : 0 < a) (hb : 0 < b) (haw : a ≤ w)
    (hbw : b ≤ w) (hn : w + (if a < w then 1 else 0) + (if b < w then 1 else 0) ≤ n) :
    ∃ (X : Type) (_ : TopologicalSpace X), T0Space X ∧ Profile X n n a b w b := by
  obtain ⟨P⟩ := exists_presentation n w a b ha hb haw hbw hn
  exact ⟨Fin n, topology_of_order (mk_fin n) P.r P.refl P.trans P.antisymm P.upper
    P.upper_anti P.cofinal P.lower P.lower_anti P.coinitial P.middle P.middle_anti
    P.chain P.comparable⟩

assert_standard_axioms exists_t0_profile

end TopologyByExample.Cardinals.Unfloored
