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

Apply Hrušák and Shibakov, *Invariant Ideal Axiom*, Lemma 14,
to a right invariant class closed downwards and under closure.
For each relation, either one column of the selected tail is already
positive, or the union of the columns accumulates at every point
of a positive set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

open Set Filter Topology TopologicalSpace Function

namespace Nowhere

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- One may omit the exceptional row at the identity, since at a given
column `b` this only requires ignoring the term `b⁻¹` of a convergent set. -/
theorem cover_ideal {J : Set G → Prop} (h0 : J ∅)
    (lower : ∀ A, J A → ∀ B, B ⊆ A → J B)
    (closed : ∀ A, J A → J (closure A))
    (right : ∀ A, J A → ∀ b : G, J ((· * b) '' A))
    (ha : ∀ N : ℕ ⊕ (ℕ × G) → Set G, (∀ j, J (N j)) →
      ∃ E : Set G, E.Infinite ∧ Converges 1 E ∧ ∀ j, (E ∩ N j).Finite)
    (R : ℕ → G → G → Prop)
    (hr : ∀ i a b, a ≠ 1 → R i a b ∨ R i a (a * b⁻¹)) :
    ∃ c : Set G, Converges 1 c ∧ ∀ i (F : Set G), F.Finite →
      ¬ J {a | ∃ b ∈ c, b ∉ F ∧ R i a b} := by
  classical
  let A := fun i b ↦ {a | R i a b}
  let B := fun i ↦ {b | J (A i b)}
  let T : ℕ ⊕ (ℕ × G) → Set G :=
    Sum.elim (fun i ↦ B i) (fun p ↦ (· * p.2⁻¹) '' A p.1 p.2)
  let S := fun j ↦ if J (T j) then T j else ∅
  have ht (j) : J (S j) := by
    unfold S
    split
    · assumption
    · exact h0
  obtain ⟨c, hi, hc, hf⟩ := ha S ht
  have hfin (j) (h : J (T j)) : (c ∩ T j).Finite := by
    simpa only [S, ite_eq_left h] using hf j
  refine ⟨c, hc, fun i F hF hsmall ↦ ?_⟩
  by_cases hb : J (B i)
  · obtain ⟨b, hbc, hn⟩ := hi.exists_notMem_finite (hF.union (hfin (.inl i) hb))
    exact hn (.inr ⟨hbc, lower _ hsmall _
      (fun a ha ↦ ⟨b, hbc, fun h ↦ hn (.inl h), ha⟩)⟩)
  apply hb
  refine lower _ (closed _ hsmall) _ ?_
  intro b hbi
  have ht' : J (T (.inr (i, b))) :=
    right _ hbi _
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

/-- The covering property for the nowhere dense ideal. -/
theorem cover_of_avoid
    (ha : ∀ N : ℕ ⊕ (ℕ × G) → Set G, (∀ j, IsNowhereDense (N j)) →
      ∃ E : Set G, E.Infinite ∧ Converges 1 E ∧ ∀ j, (E ∩ N j).Finite)
    (R : ℕ → G → G → Prop)
    (hr : ∀ i a b, a ≠ 1 → R i a b ∨ R i a (a * b⁻¹)) :
    ∃ c : Set G, Converges 1 c ∧ ∀ i (F : Set G), F.Finite →
      ¬ IsNowhereDense {a | ∃ b ∈ c, b ∉ F ∧ R i a b} :=
  cover_ideal isNowhereDense_empty (fun _ h _ hs ↦ h.mono hs) (fun _ h ↦ h.closure)
    (fun _ h b ↦ (Homeomorph.mulRight b).isEmbedding.isInducing.isNowhereDense_image h)
    ha R hr

/-- In a countable Fréchet–Urysohn group the required avoidance holds. -/
theorem cover [T2Space G] [FrechetUrysohnSpace G] [Countable G]
    (hs : ∀ a : G, IsNowhereDense {a}) (R : ℕ → G → G → Prop)
    (hr : ∀ i a b, a ≠ 1 → R i a b ∨ R i a (a * b⁻¹)) :
    ∃ c : Set G, Converges 1 c ∧ ∀ i (F : Set G), F.Finite →
      ¬ IsNowhereDense {a | ∃ b ∈ c, b ∉ F ∧ R i a b} :=
  cover_of_avoid (avoid_family hs 1) R hr

end Nowhere

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
