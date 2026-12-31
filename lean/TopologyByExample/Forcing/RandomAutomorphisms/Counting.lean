/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.BitMaps
public import TopologyByExample.Forcing.RandomAutomorphisms.Transfer

/-!
# Counting the differences of two readings

Suppose that for each translation the change in the readings is given, for all late digits,
by the corresponding digit of an automorphism, except for a small set of tosses. Counting
on a finite block gives the hypothesis of the character argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FilterMiller Forcing.RandomColumns MeasureTheory Set Filter
open scoped Finset

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] {κ F c : ZFSet.{u}}
  {a e : ℕ → ZFSet.{u}} {y : ZFSet.{u} → Bool}

private def wordOf {d : ℕ} (r : Fin d → ZMod 2) (i : Fin d) : Bool := decide (r i = 1)

private theorem wordOf_injective {d : ℕ} : Function.Injective (wordOf (d := d)) := by
  intro r s h
  have he : ∀ u v : ZMod 2, decide (u = 1) = decide (v = 1) → u = v := by decide
  exact funext fun i ↦ he _ _ (congrFun h i)

/-- The values on an initial part of the block have the uniform distribution. -/
private theorem card_le_of_measure (ha : Function.Injective a) {d : ℕ}
    (B : Finset (Fin d → ZMod 2)) {E : Set (ZFSet.{u} → Bool)}
    (h : ∀ r ∈ B, ∀ w, (∀ i : Fin d, w (a i) = wordOf r i) → w ∈ E)
    (hm : coinMeasure.real E ≤ 1 / 20) : 10 * #B ≤ Fintype.card (Fin d → ZMod 2) := by
  have hme : coinMeasure.real {w | (fun i : Fin d ↦ w (a i)) ∈ B.image wordOf} ≤
      coinMeasure.real E := by
    refine measureReal_mono fun w hw ↦ ?_
    obtain ⟨r, hr, h'⟩ := Finset.mem_image.mp hw
    exact h r hr w fun i ↦ congrFun h'.symm i
  rw [coinMeasure_level (a := fun i : Fin d ↦ a i) (fun _ _ h ↦ Fin.ext (ha h)),
    Finset.card_image_of_injective _ wordOf_injective] at hme
  have hb := (div_le_iff₀ (by positivity : (0 : ℝ) < 2 ^ d)).mp (hme.trans hm)
  rw [Fintype.card_fun, Fintype.card_fin, ZMod.card]
  have h10 : 10 * (#B : ℝ) ≤ (2 : ℝ) ^ d := by linarith [Nat.cast_nonneg (α := ℝ) #B]
  exact_mod_cast h10

private def outside (e a : ℕ → ZFSet.{u}) (y : ZFSet.{u} → Bool) : Set ℕ :=
  {i | e i ∉ range a ∧ y (e i) = true}

private theorem outside_merge (e a : ℕ → ZFSet.{u}) (y w : ZFSet.{u} → Bool) :
    outside e a (merge (range a) (y, w)) = outside e a y := by
  ext i
  simp only [outside, mem_ofPred_eq]
  exact and_congr_right fun h ↦ by rw [merge_of_notMem h]

private theorem outside_addAt (e a : ℕ → ZFSet.{u}) (D : Set ℕ) (y : ZFSet.{u} → Bool) :
    outside e a (addAt a D y) = outside e a y := by
  ext i
  simp only [outside, mem_ofPred_eq]
  exact and_congr_right fun h ↦ by rw [addAt_of_notMem h]

private theorem real_outside (hs : M ⊆ N) (hκ : κ ∈ M) (ha : Coord M κ a)
    (he : Coord M κ e) (hy : Real N {i | y (e i) = true}) : Real N (outside e a y) := by
  have h : Real N {p : ℕ × ℕ | e p.1 = a p.2} := hs (he.real_eq hκ ha)
  let T := {p : ℕ × ℕ | e p.1 = a p.2}
  have h1 : Real N {i | (¬ ∃ m, (i, m) ∈ T) ∧ i ∈ {i | y (e i) = true}} :=
    STerm.real (.setOf (by rdef))
  simpa only [T, Set.mem_ofPred_eq, outside, Set.mem_range, eq_comm] using h1

section Digits

variable {d : ℕ → ℕ} {f : Set ℕ → ℕ → Set (Finset ℕ)}
  (hread : ∀ (z : ZFSet.{u} → Bool) (n : ℕ) (t : Finset ℕ),
    (∀ m < d n, m ∈ t ↔ z (a m) = true) →
      (n ∈ valueAt c e z ↔ t ∈ f {i | e i ∉ range a ∧ z (e i) = true} n))
include hread

private theorem read_indicator (z : ZFSet.{u} → Bool) (n : ℕ) (r : Fin (d n) → ZMod 2)
    (hr : ∀ i : Fin (d n), z (a i) = wordOf r i) :
    n ∈ valueAt c e z ↔ indicator (d n) (f (outside e a z) n) r = 1 := by
  classical
  rw [hread z n (ones r) ?_]
  · simp [indicator, outside]
  intro m hm
  simpa [mem_ones, hm, wordOf] using (congrArg (· = true) (hr ⟨m, hm⟩)).symm

private theorem counting (ha : Function.Injective a) (k : ℕ) (C : ℕ → ZMod 2) (n : ℕ)
    (r : Fin (d n) → ZMod 2) (w : ZFSet.{u} → Bool) (hw : ∀ i : Fin (d n), w (a i) = wordOf r i)
    (hh : change c e a {i | C i = 1} n (merge (range a) (y, w)) = true ↔
      n ∈ mapOf F (pad k {i | C i = 1})) :
    indicator (d n) (f (outside e a y) n) (r + digits (d n) C) =
      output (mapOf F) k C n + indicator (d n) (f (outside e a y) n) r := by
  classical
  have hbit : ∀ x z : ZMod 2, (decide (x = 1) ^^ decide (z = 1)) =
      decide (x + z = 1) := by decide
  have hr := read_indicator hread (merge (range a) (y, w)) n r
    (fun i ↦ (merge_of_mem (mem_range_self _)).trans (hw i))
  have hs := read_indicator hread (addAt a {i | C i = 1} (merge (range a) (y, w))) n
    (r + digits (d n) C) (fun i ↦ by
      rw [addAt_apply ha, merge_of_mem (mem_range_self _)]
      dsimp only
      rw [hw]
      refine Eq.trans ?_ (hbit (r i) (C i))
      exact congrArg (wordOf r i ^^ ·) (Bool.eq_iff_iff.mpr (by simp)))
  rw [outside_merge] at hr
  rw [outside_addAt, outside_merge] at hs
  have he : ∀ x z b : ZMod 2, (¬ (x = 1 ↔ z = 1) ↔ b = 1) → z = b + x := by decide
  apply he
  rwa [← hr, ← hs, output_one, ← change_eq_true]

end Digits

/-- A typical estimate for every real in the model gives an inducing relation. -/
theorem exists_inducesMap_of_change (hs : M ⊆ N) (hκ : κ ∈ M) (ha : Coord M κ a)
    (he : Coord M κ e) (hy : Real N {i | y (e i) = true}) (hcM : c ∈ M)
    (hc : IsLevelCode c) (k : ℕ)
    (hF : ZFSet.IsFunc (powersetIn N ZFSet.omega) (powersetIn N ZFSet.omega) F)
    (hl : ModLift (realsIn N) (mapOf F))
    (h : ∀ C, Real N C → ∀ᶠ n in atTop, coinMeasure.real
      {w | ¬ (change c e a C n (merge (range a) (y, w)) = true ↔ n ∈ mapOf F (pad k C))} ≤
        1 / 20) :
    ∃ G ∈ N, G ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧
      InducesMap (powersetIn N ZFSet.omega) ZFSet.omega F G := by
  obtain ⟨d, f, hd, hf, hread⟩ := exists_reader hκ ha he hcM hc
  refine exists_inducesMap_of_counting (k := k) hF hl (d := d) (hs hd)
    (hf N hs _ (real_outside hs hκ ha he hy)) fun C hC ↦ ?_
  filter_upwards [h {i | C i = 1} hC] with n hn
  refine card_le_of_measure ha.injective _ (fun r hr w hw hh ↦ ?_) hn
  exact (Finset.mem_filter.mp hr).2 (counting (d := d) (f := f) hread ha.injective k C n r w hw hh)

end TopologyByExample.RandomAutomorphisms
