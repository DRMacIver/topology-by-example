/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.OpenProblems.Resolved.BorelPowers.Blocks

/-!
# Ordinary and ω-cover Borel selections in finite powers

To obtain a Borel ω-cover of a finite power, partition the covers into
blocks indexed by positive integers. In the block for m, lift each member
to its mth power. This is an ordinary cover of a larger finite power,
and an ordinary selection covers every list of m points after projecting
the choices back down.

The passage from powers to ω-covers is Theorem 18 of Scheepers and Tsaban,
*The combinatorics of Borel covers*.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology
open TopologyByExample.SelectionPrinciples

namespace TopologyByExample.OpenProblems.Resolved.BorelPowers

open SpmAndArxivSurveys SelectionAndReals

variable {X : Type} [TopologicalSpace X] {k : ℕ}

private def row (n : ℕ) (j : Fin (n + 1)) (x : Fin ((n + 1) * k) → X) (i : Fin k) :=
  x (finProdFinEquiv (j, i))

/-- The product of a set with itself, flattened into one finite power of X. -/
public def liftSet (n : ℕ) (U : Set (Fin k → X)) : Set (Fin ((n + 1) * k) → X) :=
  ⋂ j, row n j ⁻¹' U

omit [TopologicalSpace X] in
/-- A list of points belongs to the lifted set precisely when each point belongs. -/
public theorem mem_liftSet (n : ℕ) (U : Set (Fin k → X))
    (x : Fin (n + 1) → Fin k → X) :
    (fun t ↦ x (finProdFinEquiv.symm t).1 (finProdFinEquiv.symm t).2) ∈ liftSet n U ↔
      ∀ j, x j ∈ U := by
  simp only [liftSet, mem_iInter, mem_preimage]
  apply forall_congr'
  intro j
  have he : row (k := k) n j (fun t ↦ x (finProdFinEquiv.symm t).1 (finProdFinEquiv.symm t).2) =
      x j := by
    funext i
    simp only [row, Equiv.symm_apply_apply]
  rw [he]

private theorem borel_liftSet (n : ℕ) {U : Set (Fin k → X)} (hu : IsBorelSet U) :
    IsBorelSet (liftSet n U) := by
  let m := borel (Fin k → X)
  let := borel (Fin ((n + 1) * k) → X)
  have hb : BorelSpace (Fin k → X) := ⟨rfl⟩
  have : BorelSpace (Fin ((n + 1) * k) → X) := ⟨rfl⟩
  have hc (j : Fin (n + 1)) : Continuous (row (k := k) (X := X) n j) :=
    continuous_pi fun i ↦ continuous_apply _
  exact borel_iff.mpr (MeasurableSet.iInter fun j ↦
    (borel_iff.mp hu).preimage (hc j).measurable)

/-- An ω-cover lifts to an ordinary cover of any positive power. -/
public theorem lift_cover (n : ℕ) {A : Set (Set (Fin k → X))}
    (ha : A ∈ borelOmegaCovers (Fin k → X)) :
    liftSet n '' A ∈ borelCovers (Fin ((n + 1) * k) → X) := by
  classical
  refine ⟨⟨ha.1.nonempty.image _, fun x ↦ ?_, ?_⟩, ha.2.1.image _, ?_⟩
  · let p (j : Fin (n + 1)) := row n j x
    obtain ⟨U, hu, h⟩ := ha.1.finite_subset (Finset.univ.image p)
    refine ⟨liftSet n U, mem_image_of_mem _ hu, mem_iInter.mpr fun j ↦ ?_⟩
    exact h (Finset.mem_image_of_mem p (Finset.mem_univ j))
  · rintro ⟨U, hu, he⟩
    have hf (y : Fin k → X) : y ∈ U :=
      (mem_liftSet n U (fun _ ↦ y)).mp (he.symm ▸ mem_univ _) 0
    exact ha.1.not_univ ((eq_univ_of_forall hf) ▸ hu)
  rintro _ ⟨U, hu, rfl⟩
  exact borel_liftSet n (ha.2.2 _ hu)

private theorem powers_omega
    (h : ∀ m : ℕ, SelectionS1 (borelCovers (Fin m → X)) (borelCovers (Fin m → X))) :
    SelectionS1 (borelOmegaCovers (Fin k → X)) (borelOmegaCovers (Fin k → X)) := by
  classical
  intro A ha
  have block (n) : ∃ V : ℕ → Set (Fin k → X), (∀ j, V j ∈ A (Nat.pair n j)) ∧
      ∀ p : Fin (n + 1) → Fin k → X, ∃ j, ∀ t, p t ∈ V j := by
    obtain ⟨W, hw, hc⟩ := h ((n + 1) * k) (fun j ↦ liftSet n '' A (Nat.pair n j))
      (fun j ↦ lift_cover n (ha _))
    choose V hv he using hw
    refine ⟨V, hv, fun p ↦ ?_⟩
    let x (i : Fin ((n + 1) * k)) :=
      p (finProdFinEquiv.symm i).1 (finProdFinEquiv.symm i).2
    obtain ⟨_, ⟨j, rfl⟩, hx⟩ := hc.1.covers x
    exact ⟨j, (mem_liftSet n (V j) p).mp ((he j).symm ▸ hx)⟩
  choose V hv hp using block
  let W (i : ℕ) := V (Nat.unpair i).1 (Nat.unpair i).2
  have hw (i) : W i ∈ A i := by
    simpa only [Nat.pair_unpair] using hv (Nat.unpair i).1 (Nat.unpair i).2
  have hc : IsCover (range W) := by
    refine ⟨range_nonempty _, fun x ↦ ?_, ?_⟩
    · obtain ⟨j, hj⟩ := hp 0 (fun _ ↦ x)
      exact ⟨W (Nat.pair 0 j), mem_range_self _, by simpa [W] using hj 0⟩
    · rintro ⟨i, hi⟩
      exact (ha i).1.not_univ (hi ▸ hw i)
  refine ⟨W, hw, ⟨hc, fun F ↦ ?_⟩, countable_range _, ?_⟩
  · rcases F.eq_empty_or_nonempty with rfl | hf
    · exact ⟨W 0, mem_range_self _, by simp⟩
    obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero (Finset.card_ne_zero.mpr hf)
    let e : F ≃ Fin (n + 1) := Finset.equivFinOfCardEq hn
    obtain ⟨j, hj⟩ := hp n (fun t ↦ (e.symm t).val)
    refine ⟨W (Nat.pair n j), mem_range_self _, fun x hx ↦ ?_⟩
    simpa [W] using hj (e ⟨x, hx⟩)
  rintro _ ⟨i, rfl⟩
  exact (ha i).2.2 _ (hw i)

/-- Preservation of Borel ω-selection by finite powers is equivalent to
obtaining ordinary Borel selection in each such power. -/
public theorem ordinary_iff_omega_powers :
    TsabanS1BorelOmegaImpliesFinitePowersS1Borel ↔
      S1BorelOmegaOmegaPreservedByFinitePowers := by
  constructor
  · intro h X k hx
    exact powers_omega (h X hx)
  intro h X hx k
  cases k with
  | zero =>
    intro A ha
    let x : Fin 0 → X := Fin.elim0
    obtain ⟨U, hu, hux⟩ := (ha 0).1.covers x
    have he : U = univ := eq_univ_of_forall fun y ↦ Subsingleton.elim x y ▸ hux
    exact ((ha 0).1.not_univ (he ▸ hu)).elim
  | succ k => exact ordinary_of_omega (h X k hx)

end TopologyByExample.OpenProblems.Resolved.BorelPowers
