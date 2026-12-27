/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FundamentalSections
public import Mathlib.Algebra.Group.Finsupp
import Mathlib.Order.Filter.Cofinite

/-!
# Independent coordinates of fundamental groups

With a sequence of homotopy sections that are invisible to the earlier projections,
all finite tuples of loop classes can be prescribed. If a family of abelian coordinates
also detects at most finitely many entries on a compact set and has sections invisible
to every other coordinate, it gives a quotient onto a direct sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Filter

namespace TopologyByExample

namespace FundamentalSections

/-- A correction in the next coordinate does not disturb any of the earlier
coordinates. No commutativity is needed. -/
theorem surjective_finite_products {G H : Type*} [Group G] [Group H]
    (r : ℕ → G →* H) (s : ℕ → H →* G) (hd : ∀ i, LeftInverse (r i) (s i))
    (ho : ∀ i j, i < j → ∀ a, r i (s j a) = 1) (n : ℕ) :
    Surjective (MonoidHom.pi (fun i : Fin n ↦ r i.val)) := by
  have hall (k : ℕ) (a : ℕ → H) : ∃ g, ∀ i < k, r i g = a i := by
    induction k with
    | zero => exact ⟨1, fun i hi ↦ (Nat.not_lt_zero i hi).elim⟩
    | succ k ih =>
      obtain ⟨g, hg⟩ := ih
      refine ⟨g * s k ((r k g)⁻¹ * a k), fun i hi ↦ ?_⟩
      rw [map_mul]
      rcases (Nat.le_of_lt_succ hi).eq_or_lt with h | h
      · subst i
        rw [hd k _, mul_inv_cancel_left]
      rw [ho i k h, mul_one, hg i h]
  intro a
  obtain ⟨g, hg⟩ := hall n (fun i ↦ if hi : i < n then a ⟨i, hi⟩ else 1)
  exact ⟨g, funext fun i ↦ (hg i i.isLt).trans (dite_eq_left i.isLt)⟩

/-- Assemble a family of homomorphisms with finite support on each element
and with independent single-coordinate lifts. -/
theorem exists_surjective_finsupp {ι G A : Type*} [Group G] [AddCommGroup A]
    (r : ι → G →* Multiplicative A) (h : ∀ g, ∀ᶠ i in cofinite, r i g = 1)
    (hs : ∀ j a, ∃ g, r j g = a ∧ ∀ i, i ≠ j → r i g = 1) :
    ∃ q : G →* Multiplicative (ι →₀ A),
      Surjective q ∧ ∀ g i, (q g).toAdd i = (r i g).toAdd := by
  let v (g : G) : ι →₀ A := Finsupp.ofSupportFinite (fun i ↦ (r i g).toAdd) (h g)
  let q : G →* Multiplicative (ι →₀ A) := {
    toFun g := Multiplicative.ofAdd (v g)
    map_one' := by
      apply Multiplicative.toAdd.injective
      ext i
      change (r i 1).toAdd = 0
      rw [map_one]; rfl
    map_mul' := by
      intro g g'
      apply Multiplicative.toAdd.injective
      ext i
      change (r i (g * g')).toAdd = (r i g).toAdd + (r i g').toAdd
      rw [map_mul]; rfl }
  refine ⟨q, ?_, fun _ _ ↦ rfl⟩
  intro x
  change ∃ g, q g = Multiplicative.ofAdd x.toAdd
  generalize x.toAdd = a
  induction a using Finsupp.induction_linear with
  | zero => exact ⟨1, map_one q⟩
  | add a b ha hb =>
    obtain ⟨g, hg⟩ := ha
    obtain ⟨f, hf⟩ := hb
    exact ⟨g * f, by rw [map_mul, hg, hf]; rfl⟩
  | single j a =>
    obtain ⟨g, hg, hg'⟩ := hs j (Multiplicative.ofAdd a)
    refine ⟨g, Multiplicative.toAdd.injective ?_⟩
    ext i
    change (r i g).toAdd = Finsupp.single j a i
    by_cases h : i = j
    · subst i
      rw [hg, Finsupp.single_eq_same]; rfl
    rw [hg' i h, Finsupp.single_eq_of_ne h]; rfl

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [PathConnectedSpace X]

/-- A sequence of retracts, each killed by all earlier projections,
gives all finite powers of the smaller fundamental group as quotients. -/
theorem finite_quotients (r : ℕ → C(X, Y)) (s : ℕ → C(Y, X))
    (hd : ∀ i, ((r i).comp (s i)).Homotopic (ContinuousMap.id Y))
    (ho : ∀ i j, i < j → ((r i).comp (s j)).Nullhomotopic)
    (x : X) (y : Y) (n : ℕ) :
    ∃ q : FundamentalGroup X x →* (Fin n → FundamentalGroup Y y), Surjective q := by
  choose e he using fun i ↦ split (hd i) x y
  exact ⟨_, surjective_finite_products _ (fun i ↦ lift (s i) x y) he
    (fun i j hij a ↦ (congrArg (e i) (map_lift_one (ho i j hij) x y a)).trans
      (map_one (e i))) n⟩

/-- An independent family of retracts, eventually nullhomotopic on every
compact set, gives a quotient onto a direct sum of abelian groups. -/
theorem direct_sum_quotient {ι A : Type*} [AddCommGroup A]
    (r : ι → C(X, Y)) (s : ι → C(Y, X))
    (hd : ∀ i, ((r i).comp (s i)).Homotopic (ContinuousMap.id Y))
    (ho : ∀ i j, i ≠ j → ((r i).comp (s j)).Nullhomotopic)
    (hc : ∀ K : Set X, IsCompact K → ∀ᶠ i in cofinite, ((r i).restrict K).Nullhomotopic)
    (x : X) {y : Y} (d : FundamentalGroup Y y ≃* Multiplicative A) :
    ∃ q : FundamentalGroup X x →* Multiplicative (ι →₀ A), Surjective q := by
  choose e he using fun i ↦ split (hd i) x y
  let p i := (e i).toMonoidHom.comp (FundamentalGroup.map (r i) x)
  let u i := d.toMonoidHom.comp (p i)
  have hf (a : FundamentalGroup X x) : ∀ᶠ i in cofinite, u i a = 1 := by
    filter_upwards [eventually_map_one r hc x a] with i hi
    change d (e i (FundamentalGroup.map (r i) x a)) = 1
    rw [hi, map_one, map_one]
  have hs (j : ι) (a : Multiplicative A) :
      ∃ g, u j g = a ∧ ∀ i, i ≠ j → u i g = 1 := by
    refine ⟨lift (s j) x y (d.symm a), (congrArg d (he j _)).trans
      (d.apply_symm_apply a), fun i hij ↦ ?_⟩
    change d (e i (FundamentalGroup.map (r i) x _)) = 1
    rw [map_lift_one (ho i j hij), map_one, map_one]
  obtain ⟨q, hq, -⟩ := exists_surjective_finsupp u hf hs
  exact ⟨q, hq⟩

end FundamentalSections

end TopologyByExample
