/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Third.Supports
public import TopologyByExample.Theorems.AlphaTimingTests.Dual
public import TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Spaces.LeafBundle013

/-!
# The full dichotomy from a P-point on the column labels

When all three bounds use the same ideal, only the projection matters.
A convergent full transversal for every thinning forces a small set of
recurring columns. For the dual ideal of a P-point we can then bound
cofinite parts of infinitely many rows by a single small projection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Third

open TopologyByExample.Alpha.Matrix SetTheory Triple Timing Timing.Ultra PowerMatrices

variable {m : Data} {p q : Ultrafilter ℕ} {J : Set (Set ℕ)} {s : ℕ → Set D}

/-- Full transversals of all thinnings imply that the recurring
column labels lie in the hit ideal of the standard matrix. -/
theorem recurring_small {B H : Set (Set ℕ)} (h : Built m p B H J)
    (hs : Rows (corner m) s) (hd : Pairwise (Disjoint on s))
    (ht : HasFull (corner m) s) : recurring s ∈ J := by
  by_cases hf : (recurring s).Finite
  · exact h.nested.hit.finite hf
  have : Infinite (recurring s) := infinite_coe_iff.mpr hf
  obtain ⟨e⟩ : Nonempty (ℕ ≃ recurring s) := nonempty_equiv_of_countable
  have he (n) : Large s (row (e n).val) := by
    have hi : {k | (e n).val ∈ many (s k)}.Infinite := (e n).property
    refine hi.mono fun k hk ↦ ?_
    rw [mem_ofPred_eq, inter_comm]
    exact mem_many.mp hk
  obtain ⟨A, -, ha, hm⟩ := ht.simultaneous hs hd _ he
  refine h.nested.hit.lower ?_ (h.allowed ha).hit
  intro i hi
  obtain ⟨n, hn⟩ := e.surjective ⟨i, hi⟩
  obtain ⟨z, hz, he⟩ := (hm n).nonempty
  exact ⟨z, hz, (show z.1 = (e n).val from he).trans (congrArg Subtype.val hn)⟩

/-- In the matrix with three equal bounds dual to a P-point, robust
full transversals yield cofinite capture on infinitely many rows. -/
theorem fullAt (hq : IsPPointUltrafilter q) (h : Built m p (dual q) (dual q) (dual q)) :
    FullAt (corner m) := by
  intro s hs hd ht
  have hr := recurring_small h hs hd ht
  obtain ⟨K, hk, hi⟩ := subfamily hq (s := s) (fun n ↦ (h.allowed (hs n).2.2).hit) hr
  have he : {n | (s n \ Prod.fst ⁻¹' K).Finite} ∈ rowIdeal .cofinite (corner m) s :=
    (h.merge.row_iff hs (by simp)).mpr ⟨_, columns h hk, fun _ hn ↦ hn⟩
  obtain ⟨A, ha, hm⟩ := he
  exact ⟨A, ha, hi.mono fun n hn ↦ hm n hn⟩

end TopologyByExample.Alpha.Transversal.Third
