/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Selection games at a cofinite point

Against ω-covers, ask for the new point and all the points missed in
earlier innings. Each point is missed at most once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace CoverGames

/-- A finite set with cofinite open neighbourhoods suffices to win the ω-Rothberger game. -/
theorem strategicOmega_of_cofinite {C : Set X} (hc : C.Finite)
    (h : ∀ U : Set X, IsOpen U → C ⊆ U → Uᶜ.Finite) : Wins .omega .one .history X := by
  classical
  have pick (U : Set (Set X)) (S : Set X) (hU : Legal .omega U) (hs : S.Finite) :
      ∃ u ∈ U, S ⊆ u := hU.2.2.2 S hs
  choose! f hf hs using pick
  let seen (U : ℕ → Set (Set X)) (n : ℕ) : Set X :=
    Nat.rec C (fun k F ↦ F ∪ (f (U k) F)ᶜ) n
  let play (U : ℕ → Set (Set X)) (n : ℕ) := f (U n) (seen U n)
  refine ⟨fun U n ↦ {play U n}, ?_, fun U hu ↦ ?_⟩
  · intro U V n he
    have hv (k : ℕ) (hk : k ≤ n) : seen U k = seen V k := by
      induction k with
      | zero => rfl
      | succ k ih =>
        change seen U k ∪ (f (U k) (seen U k))ᶜ = seen V k ∪ (f (V k) (seen V k))ᶜ
        have hkn := Nat.le_of_succ_le hk
        rw [ih hkn, he k hkn]
    change ({f (U n) (seen U n)} : Set (Set X)) = {f (V n) (seen V n)}
    rw [hv n le_rfl, he n le_rfl]
  have hm : Monotone (seen U) :=
    monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have fin (n : ℕ) : (seen U n).Finite := by
    induction n with
    | zero => exact hc
    | succ n ih =>
      exact ih.union (h _ ((hu n).2.1 _ (hf _ _ (hu n) ih))
        ((show C ⊆ seen U n from hm (Nat.zero_le n)).trans (hs _ _ (hu n) ih)))
  refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf _ _ (hu n) (fin n)), _, rfl⟩, ?_⟩
  intro S hS
  have ev (x : X) : ∀ᶠ n in atTop, x ∈ play U n := by
    by_cases hx : ∀ n, x ∈ play U n
    · exact Eventually.of_forall hx
    obtain ⟨k, hk⟩ := not_forall.mp hx
    have hxk : x ∈ seen U (k + 1) := Or.inr hk
    filter_upwards [eventually_ge_atTop (k + 1)] with n hn
    exact hs _ _ (hu n) (fin n) (hm hn hxk)
  obtain ⟨n, hn⟩ := ((eventually_all_finite (show S.Finite from hS)).mpr fun x _ ↦ ev x).exists
  exact ⟨play U n, mem_iUnion.mpr ⟨n, rfl⟩, fun x hx ↦ hn x hx⟩

end CoverGames

namespace CofinitePoint

/-- Cover the new point first and then the finitely many remaining points. -/
theorem strategicRothberger : CoverGames.Wins .point .one .history (CofinitePoint X) :=
  CoverGames.strategic_of_cocountable point fun _ hu hp ↦ (hu.2 hp).countable

/-- In the ω-cover game the second player can ensure each point is missed at most once. -/
theorem strategicOmegaRothberger : CoverGames.Wins .omega .one .history (CofinitePoint X) :=
  CoverGames.strategicOmega_of_cofinite (finite_singleton point) fun _ hu hs ↦ hu.2 (hs rfl)

/-- In particular each sequence of ω-covers admits a selection forming an ω-cover. -/
theorem omegaRothberger : CoverGames.Wins .omega .one .sequence (CofinitePoint X) :=
  strategicOmegaRothberger.selection

end TopologyByExample.CofinitePoint
