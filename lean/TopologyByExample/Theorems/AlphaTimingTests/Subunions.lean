/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTimingTests.Dual
import all TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Disjoint subunions in a maximal ideal

The only ideal timing rules which can fail the subunion test in
the dual of q are themselves duals of Rudin–Keisler images of q.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter TallIdeal

namespace TopologyByExample.Alpha.Timing.Ultra

open SetTheory Triple

variable {p q : Ultrafilter ℕ} {J : Set (Set ℕ)}

/-- A proper timing ideal which is a dual ideal comes from a free ultrafilter. -/
theorem free_of_law (hp : Law (dual p)) : IsFreeUltrafilter p := by
  intro S hs
  exact Ultrafilter.compl_notMem_iff.mp (hp.finite (mem_cofinite.mp hs))

/-- The dual ideal determines the ultrafilter uniquely. -/
theorem dual_injective : Injective dual := by
  intro p q he
  apply Ultrafilter.ext
  intro A
  apply not_iff_not.mp
  exact show A ∈ dual p ↔ A ∈ dual q from he ▸ Iff.rfl

/-- Only maximal timing ideals coming from an image can obstruct
disjoint subunions in a maximal ideal. -/
theorem subunions_iff (hj : Law J) :
    Subunions (dual q) (· ∉ J) ↔ ¬ ∃ p, J = dual p ∧ RK p q := by
  constructor
  · rintro h ⟨p, rfl, f, rfl⟩
    let a (i : ℕ) := f ⁻¹' {i}
    have ha (i : ℕ) : a i ∈ dual q := hj.finite (finite_singleton i)
    have hd : Pairwise (Disjoint on a) := by
      intro i j h
      exact disjoint_left.mpr fun k hi hj ↦ h ((show f k = i from hi).symm.trans hj)
    obtain ⟨E, he, hu⟩ := h a ha hd
    apply he
    intro hm
    exact hu (mem_of_superset (Ultrafilter.mem_map.mp hm) fun k hk ↦
      mem_iUnion₂.mpr ⟨f k, hk, rfl⟩)
  intro hn a _ hd
  by_contra h
  choose! f hf using fun k (hk : ∃ i, k ∈ a i) ↦ hk
  have he (i k : ℕ) (hk : k ∈ a i) : f k = i :=
    by_contra fun h ↦ disjoint_left.mp (hd h) (hf k ⟨i, hk⟩) hk
  refine hn ⟨q.map f, maximal hj ?_, f, rfl⟩
  intro E hm
  by_contra hE
  refine h ⟨E, hE, fun hu ↦ hm (Ultrafilter.mem_map.mpr (mem_of_superset hu ?_))⟩
  intro k hk
  obtain ⟨i, hi, ha⟩ := mem_iUnion₂.mp hk
  exact show f k ∈ E from (he i k ha).symm ▸ hi

/-- For a free ultrafilter as the rule, failure of the subunion test
is precisely Rudin–Keisler reducibility in this direction. -/
theorem subunions_mem (hp : IsFreeUltrafilter p) :
    Subunions (dual q) (· ∈ p) ↔ ¬ RK p q := by
  rw [← positive p, subunions_iff (law hp)]
  exact not_congr ⟨fun ⟨_, he, h⟩ ↦ (dual_injective he).symm ▸ h, fun h ↦ ⟨p, rfl, h⟩⟩

/-- The finite-set ideal is not maximal. -/
theorem fin_ne_dual (p : Ultrafilter ℕ) : fin ≠ dual p := by
  intro he
  have ht : Tall fin := he.symm ▸ tall p
  exact (tall_iff law_fin).mp ht (Below.refl _)

/-- Disjoint subunions indexed by an infinite set are always possible
in the dual of an ultrafilter. -/
theorem subunions_infinite (q : Ultrafilter ℕ) : Subunions (dual q) Set.Infinite :=
  (subunions_iff law_fin).mpr fun ⟨p, he, _⟩ ↦ fin_ne_dual p he

end TopologyByExample.Alpha.Timing.Ultra
