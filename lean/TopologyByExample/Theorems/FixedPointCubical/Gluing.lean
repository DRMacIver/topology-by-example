/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Cocycle
import Mathlib.Tactic.Choose

/-!
# Patching potentials

Choose potentials on the members of a cover. When their differences
are constant on pairwise overlaps, those constants give a cochain on
the overlap graph. If every triangle has a common point, that cochain
is a cocycle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Nerve

variable {ι : Type*} {A B C : Nerve ι}

variable {κ : Type*} {s : κ → Set ι} {D : Nerve κ}

/-- Cover by subsets with nerve D, covering the edges of A and
realising each triangle of D by a point common to its three sets. -/
structure Patches (A : Nerve ι) (D : Nerve κ) (s : κ → Set ι) : Prop where
  cover : ∀ ⦃x y⦄, A.edge x y → ∃ i, x ∈ s i ∧ y ∈ s i
  edge : ∀ ⦃i j x⦄, x ∈ s i → x ∈ s j → D.edge i j
  triangle : ∀ ⦃i j k⦄, D.edge i j → D.edge j k → D.edge i k →
    ∃ x, x ∈ s i ∧ x ∈ s j ∧ x ∈ s k

theorem Patches.joined (h : A.Patches D s) (hd : D.Joined)
    (hp : ∀ i, ∀ x ∈ s i, ∀ y ∈ s i, Relation.ReflTransGen A.edge x y) : A.Joined := by
  intro x y
  obtain ⟨i, hi, -⟩ := h.cover (A.refl x)
  obtain ⟨j, hj, -⟩ := h.cover (A.refl y)
  induction hd i j generalizing y with
  | refl => exact hp _ _ hi _ hj
  | tail _ he ih =>
    obtain ⟨z, hz, hz', -⟩ := h.triangle he (D.refl _) he
    exact (ih _ hz).trans (hp _ _ hz' _ hj)

private theorem bit_four (a b c d : Bit) (h : a + b = c + d) :
    a + c = b + d := by
  apply add_right_cancel (b := b + c)
  calc
    _ = (a + b) + (c + c) := by ac_rfl
    _ = c + d := by rw [bit_double, add_zero, h]
    _ = (b + b) + (c + d) := by rw [bit_double, zero_add]
    _ = _ := by ac_rfl

theorem Patches.glue (h : A.Patches D s) (hd : D.Splits)
    (p : κ → ι → Bit)
    (ho : ∀ ⦃i j x y⦄, x ∈ s i → x ∈ s j → y ∈ s i → y ∈ s j →
      p i x + p i y = p j x + p j y) :
    ∃ q : ι → Bit, ∀ ⦃i x y⦄, x ∈ s i → y ∈ s i →
      q x + q y = p i x + p i y := by
  choose f hf _ using fun x ↦ h.cover (A.refl x)
  have hcoef (i j : κ) :
      ∃ a : Bit, ∀ x ∈ s i, x ∈ s j → a = p i x + p j x := by
    by_cases e : D.edge i j
    · obtain ⟨w, hw, hw', -⟩ := h.triangle e (D.refl _) e
      exact ⟨_, fun _ hx hx' ↦ bit_four (p i w) (p i _) (p j w) (p j _) (ho hw hw' hx hx')⟩
    · exact ⟨0, fun _ hi hj ↦ (e (h.edge hi hj)).elim⟩
  choose c hc using hcoef
  have hcy : D.Cycle c := by
    intro i j k hij hjk hik
    obtain ⟨x, hi, hj, hk⟩ := h.triangle hij hjk hik
    rw [hc _ _ _ hi hj, hc _ _ _ hj hk, hc _ _ _ hi hk, add_assoc, ← add_assoc (p j x),
      bit_double, zero_add]
  obtain ⟨a, ha⟩ := hd c hcy
  let q (x : ι) := a (f x) + p (f x) x
  have hq (x : ι) (i : κ) (hi : x ∈ s i) : q x = a i + p i x :=
    bit_four _ _ _ _ ((ha (h.edge (hf x) hi)).symm.trans (hc _ _ _ (hf x) hi))
  refine ⟨q, fun i x y hx hy ↦ ?_⟩
  rw [hq _ _ hx, hq _ _ hy, add_add_add_comm, bit_double, zero_add]

theorem Patches.exact_of_paths (h : A.Patches D s) (hd : D.Splits) {c : ι → ι → Bit}
    (p : κ → ι → Bit)
    (hp : ∀ ⦃i x y⦄, x ∈ s i → y ∈ s i → A.edge x y → c x y = p i x + p i y)
    (ho : ∀ i j, ∀ x ∈ s i ∩ s j, ∀ y ∈ s i ∩ s j,
      Relation.ReflTransGen (fun u v ↦ u ∈ s i ∩ s j ∧ v ∈ s i ∩ s j ∧ A.edge u v) x y) :
    A.Exact c := by
  have ha (i j : κ) (x y : ι) (hi : x ∈ s i) (hj : x ∈ s j) (hi' : y ∈ s i)
      (hj' : y ∈ s j) : p i x + p i y = p j x + p j y := by
    induction ho i j x ⟨hi, hj⟩ y ⟨hi', hj'⟩ with
    | refl => rw [bit_double, bit_double]
    | @tail z w _ e ih =>
      obtain ⟨⟨hz, hz'⟩, ⟨hw, hw'⟩, he⟩ := e
      have heq := (hp hz hw he).symm.trans (hp hz' hw' he)
      calc
        _ = (p i x + p i z) + (p i z + p i w) := by
          rw [add_assoc, ← add_assoc (p i z), bit_double, zero_add]
        _ = _ := by rw [ih hz hz', heq, add_assoc, ← add_assoc (p j z), bit_double, zero_add]
  obtain ⟨q, hq⟩ := h.glue hd p ha
  refine ⟨q, fun x y e ↦ ?_⟩
  obtain ⟨i, hi, hi'⟩ := h.cover e
  exact (hp hi hi' e).trans (hq hi hi').symm

end TopologyByExample.FixedPointIndex.Cubical.Nerve
