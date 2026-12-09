/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.Solutions.LocallyMinimal.Bounded

/-!
# Locally minimal topologies on `⨁_{n : ℕ} ℤ/pℤ`

`IsCountableCyclicDirectSum m G` (the catalogue's rendering of "`G` is isomorphic to
`⨁_{n : ℕ} ℤ/mℤ`") forces `G` to be countable with `g ^ m = 1` for all `g`
(`countable_of_isCountableCyclicDirectSum`, `pow_eq_one_of_isCountableCyclicDirectSum`).
Combined with `discreteTopology_of_isLocallyMinimalGroup`, this shows that for every prime `p`
the group `⨁_{n : ℕ} ℤ/pℤ` admits no non-discrete locally minimal group topology
(`not_exists_nondiscrete`, and `forall_prime_not_exists_nondiscrete` in the catalogue's divisor
formulation of primality). This is the prime-exponent case of Theorem 1 of D. Peng
(arXiv:1912.12764, preprint); the proof is the agents' own (see
`TopologyByExample.OpenProblems.Solutions.LocallyMinimal.Bounded`). Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.LocallyMinimal

open Set Function TopologyByExample.OpenProblems RecentProgress3Part1

/-- In `IsCountableCyclicDirectSum m G`, every element has `g ^ m = 1`. -/
theorem pow_eq_one_of_isCountableCyclicDirectSum {m : ℕ} {G : Type} [CommGroup G]
    (h : IsCountableCyclicDirectSum m G) (g : G) : g ^ m = 1 := by
  obtain ⟨φ, hφ, hrange⟩ := h
  have hg : φ g ∈ range φ := mem_range_self g
  rw [hrange] at hg
  apply hφ
  rw [map_pow, map_one]
  funext i
  exact hg.1 i

/-- The `m`-th roots of unity in the circle form a finite set (`0 < m`). -/
theorem finite_rootsOfUnity_circle {m : ℕ} (hm : 0 < m) :
    {z : Circle | z ^ m = 1}.Finite := by
  refine ((Polynomial.nthRootsFinset m (1 : ℂ)).finite_toSet.preimage
    Circle.coe_injective.injOn).subset ?_
  intro z hz
  simp only [mem_preimage, Finset.mem_coe, Polynomial.mem_nthRootsFinset hm]
  exact (congrArg ((↑) : Circle → ℂ) (show z ^ m = 1 from hz)).trans Circle.coe_one

/-- In `IsCountableCyclicDirectSum m G` with `0 < m`, the group `G` is countable. -/
theorem countable_of_isCountableCyclicDirectSum {m : ℕ} (hm : 0 < m) {G : Type} [CommGroup G]
    (h : IsCountableCyclicDirectSum m G) : Countable G := by
  obtain ⟨φ, hφ, hrange⟩ := h
  set R := {z : Circle | z ^ m = 1}
  have : Finite R := (finite_rootsOfUnity_circle hm).to_subtype
  let F : (Σ n : ℕ, Fin n → R) → (ℕ → Circle) :=
    fun x i => if h : i < x.1 then (x.2 ⟨i, h⟩ : Circle) else 1
  have hsub : range φ ⊆ range F := by
    rw [hrange]
    rintro f ⟨hpow, hfin⟩
    obtain ⟨N, hN⟩ := hfin.bddAbove
    refine ⟨⟨N + 1, fun i => ⟨f i, hpow i⟩⟩, ?_⟩
    funext i
    by_cases hi : i < N + 1
    · simp [F, hi]
    · simp only [F, hi, dite_false]
      by_contra hne
      exact hi (Nat.lt_succ_of_le (hN (Ne.symm hne)))
  have hc : (φ ⁻¹' range φ).Countable := ((countable_range F).mono hsub).preimage hφ
  rw [preimage_range] at hc
  exact countable_univ_iff.mp hc

/-- For every prime `p`, the group `⨁_{n : ℕ} ℤ/pℤ` admits no non-discrete locally minimal
group topology. -/
theorem not_exists_nondiscrete {p : ℕ} (hp : p.Prime) :
    ¬ ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
      IsCountableCyclicDirectSum p G ∧ IsLocallyMinimalGroup G ∧ ¬ DiscreteTopology G := by
  rintro ⟨G, _, _, hG, hlm, hnd⟩
  have := countable_of_isCountableCyclicDirectSum hp.pos hG
  exact hnd (discreteTopology_of_isLocallyMinimalGroup hp
    (pow_eq_one_of_isCountableCyclicDirectSum hG) hlm)

/-- No prime `p` (in the catalogue's divisor formulation) admits a non-discrete locally minimal
group topology on `⨁_{n : ℕ} ℤ/pℤ`. -/
theorem forall_prime_not_exists_nondiscrete (p : ℕ) (h2 : 2 ≤ p)
    (hd : ∀ d : ℕ, d ∣ p → d = 1 ∨ d = p) :
    ¬ ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
      IsCountableCyclicDirectSum p G ∧ IsLocallyMinimalGroup G ∧ ¬ DiscreteTopology G :=
  not_exists_nondiscrete (Nat.prime_def.2 ⟨h2, hd⟩)

end TopologyByExample.OpenProblems.Solutions.LocallyMinimal
