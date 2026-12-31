/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Bisequential.Records
import Mathlib.Data.Finset.Prod

/-!
# Ordering requests by support

We request one hit for each colour in the complement of every relevant
cover member. Sorting by height ensures that earlier points are known to
the support where the next point is chosen.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Bisequential

universe u

open Set Filter Order
open SetTheory

namespace Setup.Chain

variable {X : Type u} [TopologicalSpace X] {D : Setup X}

/-- Request a point of colour c missing the nth open set of a support. -/
def ask (M : D.Support) (c n : ℕ) : Request X :=
  ⟨c, (M.U n)ᶜ, M.pts⟩

theorem order_requests (p : D.Chain) (e d : ℕ) :
    ∃ L : List (Request X), (L.Pairwise fun a b ↦ a.scope ⊆ b.scope) ∧
      ∀ a, a ∈ L ↔ ∃ M ∈ p.val, ∃ c < e, ∃ n < d, ask M c n = a := by
  classical
  let f : D.Support × ℕ × ℕ → Request X := fun t ↦ ask t.1 t.2.1 t.2.2
  let r : D.Support × ℕ × ℕ → D.Support × ℕ × ℕ → Bool :=
    fun a b ↦ decide (a.1.ht ≤ b.1.ht)
  let J := (p.finite.toFinset ×ˢ Finset.range e ×ˢ Finset.range d).toList
  let L := J.mergeSort r
  have hm (a : D.Support × ℕ × ℕ) : a ∈ L ↔ a.1 ∈ p.val ∧ a.2.1 < e ∧ a.2.2 < d := by
    simp [L, J]
  have hs : L.Pairwise fun a b ↦ a.1.ht ≤ b.1.ht := by
    have ht (a b c : D.Support × ℕ × ℕ) (h : r a b) (g : r b c) : r a c := by
      exact decide_eq_true ((of_decide_eq_true h).trans (of_decide_eq_true g))
    have hh (a b : D.Support × ℕ × ℕ) : (r a b || r b a) := by
      simpa [r] using le_total a.1.ht b.1.ht
    simpa only [r, decide_eq_true_eq] using List.pairwise_mergeSort ht hh J
  refine ⟨L.map f, ?_, ?_⟩
  · rw [List.pairwise_map]
    apply hs.imp_of_mem
    intro a b ha hb h
    exact preimage_mono (p.nested_le ((hm a).mp ha).1 ((hm b).mp hb).1 h)
  · intro a
    rw [List.mem_map]
    constructor
    · rintro ⟨t, ht, h⟩
      obtain ⟨hM, hc, hn⟩ := (hm t).mp ht
      exact ⟨t.1, hM, t.2.1, hc, t.2.2, hn, h⟩
    · rintro ⟨M, hM, c, hc, n, hn, h⟩
      exact ⟨(M, c, n), (hm _).mpr ⟨hM, hc, hn⟩, h⟩

/-- A finite sequence of compact sets listing all the supports in a final
segment. After its end we use the compact set assigned to M. -/
theorem list_compacts (p : D.Chain) (M : D.Support) (hm : M ∈ p.val) :
    ∃ (e : ℕ) (B : ℕ → Set X), (∀ N ∈ (p.high M).val, ∃ c < e, B c = N.K) ∧
      ∀ c, ∃ N ∈ (p.high M).val, B c = N.K := by
  classical
  let L := (p.high M).finite.toFinset.toList
  have he (N) : N ∈ L ↔ N ∈ (p.high M).val := by simp [L]
  let f (c : ℕ) := L[c]?.getD M
  refine ⟨L.length, fun c ↦ (f c).K, ?_, ?_⟩
  · intro N hN
    obtain ⟨c, hc, rfl⟩ := List.mem_iff_getElem.mp ((he N).mpr hN)
    exact ⟨c, hc, by simp [f, hc]⟩
  · intro c
    refine ⟨f c, ?_, rfl⟩
    by_cases hc : c < L.length
    · rw [← he]
      simp [f, hc]
    · simpa [f, List.getElem?_eq_none (not_lt.mp hc)] using
        (show M ∈ (p.high M).val from ⟨hm, le_rfl⟩)

end Setup.Chain

end TopologyByExample.Bisequential
