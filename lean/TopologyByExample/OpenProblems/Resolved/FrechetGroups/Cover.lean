/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Tests
public import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Algebra.Group.Neighborhood

/-!
# Large relations and convergent sets

Specialize Hrušák and Shibakov, *Invariant Ideal Axiom*, Lemma 14,
to the ideal of nowhere dense sets. For each relation, either one
column of the selected tail is already somewhere dense, or the union
of the columns accumulates at every point of a somewhere dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

open Set Filter Topology TopologicalSpace Function

namespace Nowhere

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- One may omit the exceptional row at the identity, since at a given
column `b` this only requires ignoring the term `b⁻¹` of a convergent set. -/
theorem cover_of_avoid
    (ha : ∀ N : ℕ ⊕ (ℕ × G) → Set G, (∀ j, IsNowhereDense (N j)) →
      ∃ E : Set G, E.Infinite ∧ Converges 1 E ∧ ∀ j, (E ∩ N j).Finite)
    (R : ℕ → G → G → Prop)
    (hr : ∀ i a b, a ≠ 1 → R i a b ∨ R i a (a * b⁻¹)) :
    ∃ c : Set G, Converges 1 c ∧ ∀ i (F : Set G), F.Finite →
      ¬ IsNowhereDense {a | ∃ b ∈ c, b ∉ F ∧ R i a b} := by
  classical
  let A := fun i b ↦ {a | R i a b}
  let B := fun i ↦ {b | IsNowhereDense (A i b)}
  let T : ℕ ⊕ (ℕ × G) → Set G :=
    Sum.elim (fun i ↦ B i) (fun p ↦ (· * p.2⁻¹) '' A p.1 p.2)
  let S := fun j ↦ if IsNowhereDense (T j) then T j else ∅
  have ht (j) : IsNowhereDense (S j) := by
    unfold S
    split
    · assumption
    · exact isNowhereDense_empty
  obtain ⟨c, hi, hc, hf⟩ := ha S ht
  have hfin (j) (h : IsNowhereDense (T j)) : (c ∩ T j).Finite := by
    simpa only [S, ite_eq_left h] using hf j
  refine ⟨c, hc, fun i F hF hsmall ↦ ?_⟩
  by_cases hb : IsNowhereDense (B i)
  · obtain ⟨b, hbc, hn⟩ := hi.exists_notMem_finite (hF.union (hfin (.inl i) hb))
    exact hn (.inr ⟨hbc, IsNowhereDense.mono (s := {a | ∃ b ∈ c, b ∉ F ∧ R i a b})
      (fun a ha ↦ ⟨b, hbc, fun h ↦ hn (.inl h), ha⟩) hsmall⟩)
  apply hb
  refine IsNowhereDense.mono ?_ hsmall.closure
  intro b hbi
  have ht' : IsNowhereDense (T (.inr (i, b))) :=
    (Homeomorph.mulRight b⁻¹).isEmbedding.isInducing.isNowhereDense_image hbi
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  have hu' : (· * b) ⁻¹' U ∈ 𝓝 (1 : G) := by
    rwa [← mem_map, map_mul_right_nhds_one]
  obtain ⟨t, htc, hn⟩ := hi.exists_notMem_finite
    ((hF.union (finite_singleton b⁻¹)).union
      ((hc _ hu').union (hfin (.inr (i, b)) ht')))
  have htU : t * b ∈ U := by
    by_contra h
    exact hn (.inr (.inl ⟨htc, h⟩))
  have ht1 : t * b ≠ 1 := fun h ↦ hn (.inl (.inr (eq_inv_of_mul_eq_one_left h)))
  refine ⟨t * b, htU, t, htc, fun h ↦ hn (.inl (.inl h)), ?_⟩
  have hnR : ¬ R i (t * b) b := fun h ↦
    hn (.inr (.inr ⟨htc, t * b, h, mul_inv_cancel_right t b⟩))
  simpa only [mul_inv_cancel_right] using (hr i _ b ht1).resolve_left hnR

/-- In a countable Fréchet–Urysohn group the required avoidance holds. -/
theorem cover [T2Space G] [FrechetUrysohnSpace G] [Countable G]
    (hs : ∀ a : G, IsNowhereDense {a}) (R : ℕ → G → G → Prop)
    (hr : ∀ i a b, a ≠ 1 → R i a b ∨ R i a (a * b⁻¹)) :
    ∃ c : Set G, Converges 1 c ∧ ∀ i (F : Set G), F.Finite →
      ¬ IsNowhereDense {a | ∃ b ∈ c, b ∉ F ∧ R i a b} :=
  cover_of_avoid (avoid_family hs 1) R hr

end Nowhere

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
