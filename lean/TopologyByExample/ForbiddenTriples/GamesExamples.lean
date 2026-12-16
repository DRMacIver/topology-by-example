/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.ForbiddenTriples.GamesCompact
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.Rationals
import Mathlib.Data.Set.FiniteExhaustion

/-!
# Examples for k-covers and neighbourhood assignments

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ForbiddenTriples

open CoverGames

universe u

variable (X : Type u) [TopologicalSpace X]

/-- A space whose compacta are finite and whose distinguished point has only
cocountable neighbourhoods admits a strategy in the k-Rothberger game. -/
theorem strategic_k_of_cocountable (ha : AnticompactSpace X) (p : X)
    (hp : ∀ v : Set X, IsOpen v → p ∈ v → vᶜ.Countable) : Wins .compact .one .history X := by
  classical
  have aux (v : Set X) : ∃ E : ℕ → Set X, (∀ n, (E n).Finite) ∧
      (vᶜ.Countable → ∀ x ∉ v, ∀ᶠ n in atTop, x ∈ E n) := by
    by_cases hv : vᶜ.Countable
    · let E := hv.finiteExhaustion
      refine ⟨E, E.finite, fun _ x hx ↦ ?_⟩
      obtain ⟨n, hn⟩ := mem_iUnion.mp (E.iUnion_eq.ge hx)
      exact (eventually_ge_atTop n).mono fun _ hi ↦ E.mono hi hn
    · exact ⟨fun _ ↦ ∅, fun _ ↦ finite_empty, fun h ↦ (hv h).elim⟩
  choose E hf he using aux
  let B (n : ℕ) (t : ℕ → Set X) := insert p (⋃ i ∈ Iio n, E (t i) n)
  have hb (n : ℕ) (t : ℕ → Set X) : IsCompact (B n t) :=
    (((finite_Iio n).biUnion fun i _ ↦ hf (t i) n).insert p).isCompact
  choose! f hu hm using fun n t U (h : Legal .compact U) ↦ h.2.2.2 _ (hb n t)
  let H (U : ℕ → Set (Set X)) : ℕ → ℕ → Set X :=
    Nat.rec (motive := fun _ ↦ ℕ → Set X) (fun _ ↦ ∅)
      (fun n t ↦ Function.update t n (f n t (U n)))
  let C (U : ℕ → Set (Set X)) (n : ℕ) := f n (H U n) (U n)
  have hH (U : ℕ → Set (Set X)) (n : ℕ) :
      H U (n + 1) = Function.update (H U n) n (C U n) := rfl
  have hist (U : ℕ → Set (Set X)) (n i : ℕ) (hi : i < n) : H U n i = C U i := by
    induction n with
    | zero => omega
    | succ n ih =>
      rw [hH]
      rcases eq_or_lt_of_le (Nat.le_of_lt_succ hi) with rfl | hlt
      · exact Function.update_self _ _ _
      rw [Function.update_of_ne hlt.ne, ih hlt]
  refine ⟨fun U n ↦ {C U n}, ?_, fun U hU ↦ ⟨?_, ?_⟩⟩
  · intro U V n hv
    have heq (k : ℕ) (hk : k ≤ n) : H U k = H V k := by
      induction k with
      | zero => rfl
      | succ k ih =>
        rw [hH, hH]
        dsimp only [C]
        rw [ih (by omega), hv k (show k ≤ n by omega)]
    simp only [C, heq n le_rfl, hv n le_rfl]
  · exact fun n ↦ ⟨singleton_subset_iff.mpr (hu _ _ _ (hU n)), _, rfl⟩
  · have cover (x : X) : ∀ᶠ n in atTop, x ∈ C U n := by
      by_cases h : ∀ i, x ∈ C U i
      · exact Eventually.of_forall h
      obtain ⟨i, hi⟩ := not_forall.mp h
      have hc : (C U i)ᶜ.Countable :=
        hp _ ((hU i).2.1 _ (hu _ _ _ (hU i))) (hm _ _ _ (hU i) (mem_insert _ _))
      filter_upwards [eventually_gt_atTop i, he _ hc x hi] with n hin hxn
      apply hm _ _ _ (hU n)
      exact Or.inr (mem_iUnion₂.mpr ⟨i, hin, by rwa [hist U n i hin]⟩)
    intro s hs
    have hall : ∀ᶠ n in atTop, ∀ x ∈ s, x ∈ C U n :=
      (ha.finite_of_isCompact s hs).eventually_all.mpr fun x _ ↦ cover x
    obtain ⟨n, hn⟩ := hall.exists
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, fun _ hx ↦ hn _ hx⟩

/-- The Fortissimo example of size ℵ₁ is strategically k-Rothberger. -/
theorem fortissimo_strategic_k :
    Wins .compact .one .history (Fortissimo FortissimoCardinalities.AlephOne) := by
  apply strategic_k_of_cocountable _ inferInstance Fortissimo.point
  intro u hu hx
  have h := (Fortissimo.isOpen_iff.mp hu hx).image Fortissimo.some
  rw [← preimage_compl, Fortissimo.image_some_preimage_some (not_not.mpr hx)] at h
  exact h

/-- The rationals fail the k-Menger selection property. -/
theorem rationals_not_k_menger : ¬ Wins .compact .fin .sequence ℚ :=
  fun h ↦ Rationals.not_weaklyLocallyCompactSpace (weaklyLocallyCompact_of_kMenger _ h)

/-- The real numbers with the discrete topology form a D-space. -/
theorem discrete_reals_d : VanDouwenDSpace (WithDiscreteTopology ℝ) := by
  by_contra h
  exact k12_4 _ inferInstance h

/-- No nonempty closed discrete kernel exists on the indiscrete pair. -/
theorem indiscrete_pair_not_d : ¬ VanDouwenDSpace (WithTopology Bool ⊤) := by
  intro h
  exact k12_1 _ inferInstance h (fun _ ↦ IndiscretePair.not_t0Space inferInstance)

/-- The closed point alone is a kernel for every assignment on Sierpiński space. -/
theorem sierpinski_d : VanDouwenDSpace Prop := by
  intro N hN
  have hc : IsClosed ({False} : Set Prop) := by
    rw [← isOpen_compl_iff, show ({False} : Set Prop)ᶜ = {True} by ext p; simp]
    exact isOpen_singleton_true
  have hu := (hN False).2.mem_nhds (hN False).1
  rw [nhds_false, mem_top] at hu
  refine ⟨{False}, hc, subsingleton_singleton.isDiscrete, eq_univ_of_forall fun x ↦ ?_⟩
  exact mem_iUnion₂.mpr ⟨False, rfl, hu.symm ▸ mem_univ x⟩

end TopologyByExample.ForbiddenTriples
