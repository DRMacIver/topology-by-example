/-
Copyright (c) 2026 Evgenii Pavlov and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Algebra.Group.TypeTags.Basic
public import Mathlib.Data.Finsupp.Basic
import Mathlib.Data.Finsupp.Indicator
import Mathlib.Data.Set.Finite.Basic
public import TopologyByExample.OpenProblems.Resolved.Helpers.Cayley.Data

/-!
# Cayley graphs of direct sums

If every nonzero singleton is a generator, then the Cayley graph is connected. A uniform
bound on the supports of the generators lets us separate finite sets by translation.

The two lemmas on vectors supported at one index are taken from Evgenii Pavlov's
`HomeomorphismProfilesPart03` and `HomeomorphismProfilesPart04`, written by
Antigravity (Google's Gemini 4 Neon) working under their direction. The connectedness
argument and the separation by fresh coordinates generalise the proofs for the binary and
ternary groups in those files.

This file was factored out and revised by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions.Cayley

open Multiplicative

/-- A vector with a single specified coordinate has at most one support point. -/
public theorem card_support_single_le {α M : Type*} [Zero M] (a : α) (b : M) :
    (Finsupp.single a b).support.card ≤ 1 :=
  (Finset.card_le_card Finsupp.support_single_subset).trans (by simp)

/-- A vector supported at one index vanishes elsewhere. -/
public theorem single_ne {α M : Type*} [Zero M] {a a' : α} {b : M} (h : a ≠ a') :
    Finsupp.single a b a' = 0 :=
  Finsupp.single_eq_of_ne h.symm

variable {ι R : Type} [AddCommGroup R] {S : Multiplicative (ι →₀ R) → Prop}

/-- If every nonzero singleton is a generator, an edge-invariant predicate
is constant on the direct sum. -/
public theorem connected_of_single
    (hS : ∀ i c, c ≠ 0 → S (ofAdd (Finsupp.single i c)))
    (P : Multiplicative (ι →₀ R) → Prop) (hP : ∀ x y, S (x⁻¹ * y) → (P x ↔ P y))
    (x y : Multiplicative (ι →₀ R)) : P x ↔ P y := by
  have h0 (v : ι →₀ R) : P (ofAdd v) ↔ P 1 := by
    induction v using Finsupp.induction with
    | zero => rfl
    | single_add i c u _ hc ih =>
      refine (hP (ofAdd u) _ ?_).symm.trans ih
      simpa only [ofAdd_add, inv_mul_cancel_comm_assoc] using hS i c hc
  exact (h0 x.toAdd).trans (h0 y.toAdd).symm

/-- A finite set of vectors misses infinitely many coordinates. Translating by a
vector nonzero on more of these coordinates than any generator separates the
set from its translate and precludes edges between the two. -/
public theorem of_bounded_support [Infinite ι] [Nontrivial R] (n : ℕ)
    (hS : ∀ g, S g → g.toAdd.support.card ≤ n) : HasCentralTranslates S ∅ := by
  classical
  intro D
  obtain ⟨c, hc⟩ := exists_ne (0 : R)
  let E := D.biUnion fun d ↦ d.toAdd.support
  obtain ⟨F, hF, hcard⟩ := E.finite_toSet.infinite_compl.exists_subset_card_eq (n + 1)
  let w : ι →₀ R := Finsupp.indicator F fun _ _ ↦ c
  have vanishes (d) (hd : d ∈ D) {i} (hi : i ∈ F) : d.toAdd i = 0 := by
    by_contra h
    exact hF hi (Finset.mem_biUnion.mpr ⟨d, hd, Finsupp.mem_support_iff.mpr h⟩)
  refine ⟨ofAdd w, fun _ ↦ mul_comm _ _, fun t ht ↦ ?_⟩
  have far (d) (hd : d ∈ D) : n < (d⁻¹ * (t * ofAdd w)).toAdd.support.card := by
    refine hcard.ge.trans (Finset.card_le_card ?_)
    intro i hi
    rw [Finsupp.mem_support_iff, toAdd_mul, toAdd_inv, toAdd_mul, toAdd_ofAdd,
      Finsupp.add_apply, Finsupp.neg_apply, Finsupp.add_apply, vanishes d hd hi,
      vanishes t ht hi, neg_zero, zero_add, zero_add]
    exact (Finsupp.indicator_of_mem hi (fun _ _ ↦ c)).trans_ne hc
  refine ⟨fun ht' ↦ ?_, Set.notMem_empty _, fun d hd hg ↦ (far d hd).not_ge (hS _ hg)⟩
  simpa only [inv_mul_cancel, toAdd_one, Finsupp.support_zero, Finset.card_empty,
    Nat.not_lt_zero] using far _ ht'

end TopologyByExample.OpenProblems.Solutions.Cayley
