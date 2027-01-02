/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSums.Analytic
public import TopologyByExample.Theorems.AlphaTiming.Powers
public import TopologyByExample.Theorems.AlphaTiming.Static

/-!
# Arbitrary substitution and finite Fubini powers

Every leaf in an iteration can be replaced by a further iteration. In
particular one may append a last factor of Fin to any iterated ideal.
All finite powers therefore give the lower tier under analytic tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function MeasureTheory TallIdeal

namespace TopologyByExample.Alpha.Timing

open Choice

variable {J : Set (Set ℕ)} {K : ℕ → Set (Set ℕ)}

/-- Substitute an iterated condition at each leaf, according to its label. -/
theorem Iterated.substitute (h : Iterated J) (hk : ∀ i, Iterated (K i)) :
    Iterated (sumAlong J K) := by
  induction h with
  | leaf i =>
    have he : sumAlong (omitAt i) K = K i := by
      ext s
      simp only [sumAlong, omitAt, mem_ofPred_eq, not_not]
    exact he.symm ▸ hk i
  | @node I L hj hp _ ih =>
    exact Iterated.node (J := I) (K := fun i ↦ sumAlong (L i) K) hj hp ih

/-- The iteration class is closed under arbitrary Fubini sums. -/
theorem Iterated.product (h : Iterated J) (hk : ∀ i, Iterated (K i)) :
    Iterated {S | {i | {j | Nat.pair i j ∈ S} ∉ K i} ∈ J} :=
  h.substitute (K := fun i ↦ {S | (Nat.pair i) ⁻¹' S ∈ K i}) fun i ↦
    (hk i).map (Nat.pair i)

/-- Appending Fin on the right. -/
theorem Iterated.fubini_fin (h : Iterated J) : Iterated (fubini J) := by
  have he : fubini J = {S | {i | {j | Nat.pair i j ∈ S} ∉ fin} ∈ J} :=
    Set.ext fun _ ↦ mem_fubini
  exact he.symm ▸ h.product (K := fun _ ↦ fin) (fun _ ↦ iterated_finite)

/-- All finite powers are iterated ideals. -/
theorem iterated_stage (n : ℕ) : Iterated (stage n) := by
  induction n with
  | zero => exact iterated_finite
  | succ n ih => exact ih.fubini_fin

variable {X : Type*} [TopologicalSpace X] {f : ℕ → X} {x : X}

/-- Every finite power of Fin gives exactly α₄ for an analytic topology. -/
theorem static_stage_iff_four (hf : Surjective f) (ha : AnalyticSet (openCodes f)) (n : ℕ) :
    Static x (· ∉ stage n) ↔ Selects .four x := by
  obtain ⟨e⟩ : Nonempty (ℕ ≃ List ℕ) := nonempty_equiv_of_countable
  exact (openCodes_timing hf ha x e).2 _ (law_stage n) (iterated_stage n)

end TopologyByExample.Alpha.Timing
