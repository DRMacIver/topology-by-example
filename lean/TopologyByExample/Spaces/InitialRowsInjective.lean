/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialRowsEncoding
public import TopologyByExample.Theorems.InitialRowsEndpoints
public import TopologyByExample.Spaces.InitialRowsExtremes
import TopologyByExample.Theorems.ArcPathTools

/-!
# Injective paths for unrestricted prefixes

Code the two halves of a path above two prescribed endpoints,
assigning distinct bits at one new position to keep them apart.
They can then be joined at the empty prefix.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.InitialRows

variable {L : Type} [LinearOrder L] [NoMaxOrder L] [WellFoundedLT L]

private theorem leg (hl : Cardinal.aleph0 < Order.cof L)
    {x y z : Point (univ : Set (L → Bool))} (hne : x ≠ y) (hx : z ⤳ x) (hy : z ⤳ y)
    {a : L} (ha : z.ht < a) (b : Bool) :
    ∃ p : Path x y, Injective p ∧
      ∀ t, t ≠ 0 → t ≠ 1 → a < (p t).ht ∧ (p t).bit a = b := by
  obtain ⟨C, hC⟩ := Comparisons.start hl a
  let u := update z.bit a b
  have hh (t : unitInterval) : a < C.stop t := by
    rcases C.stops_here t with h | ⟨n, hn, _⟩
    · exact (hC 0).trans (h 0)
    exact (hC n).trans_eq hn
  have hu (t : unitInterval) (i : L) (hi : i ≤ a) : (C.code u t).bit i = u i := by
    rw [C.code_bit u (hi.trans_lt (hh t))]
    exact extend_apply' _ _ _ fun ⟨n, hn⟩ ↦ (hC n).not_ge (hn.trans_le hi)
  have hs (t) : C.code u t ⤳ z := by
    refine specializes_iff.mpr ⟨(ha.trans (hh t)).le, fun i hi ↦ ?_⟩
    exact (hu t i (hi.trans ha).le).trans (update_of_ne (hi.trans ha).ne _ _)
  have hn (t) : C.code u t ≠ x ∧ C.code u t ≠ y := by
    have h₁ := ((specializes_iff.mp hx).1.trans_lt ha).trans (hh t)
    have h₂ := ((specializes_iff.mp hy).1.trans_lt ha).trans (hh t)
    exact ⟨fun e ↦ h₁.ne' (congrArg Point.ht e), fun e ↦ h₂.ne' (congrArg Point.ht e)⟩
  obtain ⟨p, hi, hm⟩ := lower_endpoints hne (C.continuous u) (C.injective u)
    ((hs _).trans hx) ((hs _).trans hy) hn
  refine ⟨p, hi, fun t h k ↦ ?_⟩
  rw [hm t h k]
  exact ⟨hh t, (hu t a le_rfl).trans (update_self _ _ _)⟩

/-- Join any two distinct prefixes through the empty prefix. -/
theorem full_injective [Nonempty L] (hl : Cardinal.aleph0 < Order.cof L) :
    InjectivelyPathConnectedSpace (Point (univ : Set (L → Bool))) := by
  obtain ⟨r, hr⟩ := (focal (dense_univ : Dense (univ : Set (L → Bool)))).out
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨a, ha⟩ := exists_gt (max x.ht y.ht)
  obtain ⟨hx, hy⟩ := max_lt_iff.mp ha
  by_cases h : x = r
  · subst x
    obtain ⟨p, hp, _⟩ := leg hl hxy (hr y) (specializes_refl _) hy true
    exact ⟨p, hp⟩
  by_cases k : r = y
  · subst y
    obtain ⟨p, hp, _⟩ := leg hl hxy (specializes_refl _) (hr x) hx false
    exact ⟨p, hp⟩
  obtain ⟨p, hp, hm⟩ := leg hl h (specializes_refl _) (hr x) hx false
  obtain ⟨q, hq, hn⟩ := leg hl k (hr y) (specializes_refl _) hy true
  refine ⟨p.trans q, injective_path_trans p q hp hq fun s t he ↦ ?_⟩
  by_cases hs : s = 1
  · subst s
    exact ⟨rfl, hq (he.symm.trans (p.target.trans q.source.symm))⟩
  by_cases ht : t = 0
  · subst t
    exact ⟨hp (he.trans (q.source.trans p.target.symm)), rfl⟩
  exfalso
  by_cases hs' : s = 0
  · rw [hs', p.source] at he
    by_cases ht' : t = 1
    · exact hxy (he.trans ((congrArg q ht').trans q.target))
    exact hx.not_gt (he.symm ▸ (hn t ht ht').1)
  by_cases ht' : t = 1
  · rw [ht', q.target] at he
    exact hy.not_gt (he ▸ (hm s hs' hs).1)
  have hbit := (hm s hs' hs).2
  rw [he] at hbit
  exact Bool.false_ne_true (hbit.symm.trans (hn t ht ht').2)

end TopologyByExample.InitialRows
