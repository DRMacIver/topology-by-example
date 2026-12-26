/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelPowers.Ordinary
import TopologyByExample.OpenProblems.Resolved.BorelPowers.Tails

/-!
# Finite Borel ω-selections and single Borel γ-selections on powers

Lift countable Borel ω-covers to ordinary covers on larger powers.
Single choices among finite initial unions give a finite selection in
each original cover. Tail intersections give the converse.

The passage from powers to finite ω-selections is Theorem 20 of Scheepers and
Tsaban, *The combinatorics of Borel covers*.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set
open TopologyByExample.SelectionPrinciples

namespace TopologyByExample.OpenProblems.Resolved.BorelPowers

open SpmAndArxivSurveys SelectionAndReals

private theorem powers_finite_omega {X : Type} [TopologicalSpace X] {k : ℕ}
    (h : ∀ m : ℕ, SelectionS1 (borelGammaCovers (Fin m → X)) (borelCovers (Fin m → X))) :
    SelectionSfin (borelOmegaCovers (Fin k → X)) (borelOmegaCovers (Fin k → X)) := by
  intro A ha
  choose U hu using fun i ↦ (ha i).2.1.exists_eq_range (ha i).1.nonempty
  have hv (i j) : U i j ∈ A i := (hu i).symm ▸ mem_range_self _
  let G (n j m : ℕ) := liftSet n (U (Nat.pair n j) m)
  have hg (n j) : range (G n j) ∈ borelCovers (Fin ((n + 1) * k) → X) := by
    have hc := lift_cover n (ha (Nat.pair n j))
    rwa [hu, ← range_comp] at hc
  choose b hb using fun n ↦ choose_initial (h _) (G n) (hg n)
  let F (i : ℕ) := U i '' Iic (b (Nat.unpair i).1 (Nat.unpair i).2)
  have hf (i) : (F i).Finite ∧ F i ⊆ A i := by
    refine ⟨(finite_Iic _).image _, ?_⟩
    rintro _ ⟨j, -, rfl⟩
    exact hv i j
  have block (n : ℕ) (p : Fin (n + 1) → Fin k → X) :
      ∃ V ∈ ⋃ i, F i, ∀ t, p t ∈ V := by
    let x (a : Fin ((n + 1) * k)) :=
      p (finProdFinEquiv.symm a).1 (finProdFinEquiv.symm a).2
    obtain ⟨j, m, hm, hx⟩ := hb n x
    refine ⟨U (Nat.pair n j) m, mem_iUnion.mpr ⟨Nat.pair n j, ?_⟩,
      (mem_liftSet n _ p).mp hx⟩
    exact ⟨m, by simpa using hm, rfl⟩
  have hc : IsCover (⋃ i, F i) := by
    refine ⟨⟨_, mem_iUnion.mpr ⟨0, ⟨0, Nat.zero_le _, rfl⟩⟩⟩, fun x ↦ ?_, ?_⟩
    · obtain ⟨W, hw, hp⟩ := block 0 (fun _ ↦ x)
      exact ⟨W, hw, hp 0⟩
    intro hm
    obtain ⟨i, hi⟩ := mem_iUnion.mp hm
    exact (ha i).1.not_univ ((hf i).2 hi)
  refine ⟨F, hf, ⟨hc, fun D ↦ ?_⟩, countable_iUnion fun i ↦ (hf i).1.countable, ?_⟩
  · rcases D.eq_empty_or_nonempty with rfl | hd
    · obtain ⟨W, hw⟩ := hc.nonempty
      exact ⟨W, hw, by simp⟩
    obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero (Finset.card_ne_zero.mpr hd)
    let e : D ≃ Fin (n + 1) := Finset.equivFinOfCardEq hn
    obtain ⟨W, hw, hp⟩ := block n (fun t ↦ (e.symm t).val)
    exact ⟨W, hw, fun x hx ↦ by simpa using hp (e ⟨x, hx⟩)⟩
  intro W hw
  obtain ⟨i, hi⟩ := mem_iUnion.mp hw
  exact (ha i).2.2 _ ((hf i).2 hi)

/-- The finite-selection preservation problem is equivalent to asking for
single selections from γ-covers on all finite powers. -/
public theorem finite_omega_iff_gamma_powers :
    SfinBorelOmegaOmegaPreservedByFinitePowers ↔
      TsabanSfinBorelOmegaImpliesFinitePowersS1BorelGammaBorel := by
  constructor
  · intro h X hx k
    cases k with
    | zero =>
      intro A ha
      exact ((ha 0).1.infinite (Set.toFinite _)).elim
    | succ k => exact gamma_of_finite_omega (h X k hx)
  intro h X k hx
  exact powers_finite_omega (h X hx)

end TopologyByExample.OpenProblems.Resolved.BorelPowers
