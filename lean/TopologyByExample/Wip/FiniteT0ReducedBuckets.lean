/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReducedFinitePi

/-!
# Checking distinctness of long lists of realised rows

Separate the words by bits of their residue modulo 251 before comparing
the words within each part. Equal words always follow the same branch.
The choice of modulus affects only the cost of the check. Taking a residue
modulo an odd number lets high bits distinguish words with identical low bits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.ReducedBuckets

theorem nodup_split {l : List ℕ} {p : ℕ → Bool}
    (ha : (l.filter p).Nodup) (hb : (l.filter (fun x ↦ !p x)).Nodup) :
    l.Nodup := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    cases hx : p x with
    | false =>
      simp only [List.filter_cons, hx, Bool.false_eq_true, Bool.not_false, ↓reduceIte,
        List.nodup_cons] at ha hb
      exact List.nodup_cons.mpr ⟨fun h ↦ hb.1 (List.mem_filter.mpr ⟨h, by simp [hx]⟩),
        ih ha hb.2⟩
    | true =>
      simp only [List.filter_cons, hx, Bool.false_eq_true, Bool.not_true, ↓reduceIte,
        List.nodup_cons] at ha hb
      exact List.nodup_cons.mpr ⟨fun h ↦ ha.1 (List.mem_filter.mpr ⟨h, hx⟩), ih ha.2 hb⟩

/-- Split on the low bits of each residue, then compare the actual words. -/
def bucketed : ℕ → List ℕ → Bool
  | 0, l => ReducedFinitePi.distinctWords l
  | k + 1, l =>
    let p := fun x : ℕ ↦ (x % 251).testBit k
    bucketed k (l.filter p) && bucketed k (l.filter (fun x ↦ !p x))

theorem bucketed_sound {k : ℕ} {l : List ℕ} (h : bucketed k l = true) : l.Nodup := by
  induction k generalizing l with
  | zero => exact ReducedFinitePi.nodup_of_distinctWords h
  | succ k ih =>
    rw [bucketed, Bool.and_eq_true] at h
    exact nodup_split (ih h.1) (ih h.2)

theorem lowerBound_of_checks {l : List ℕ} {n : ℕ} (hl : AllRealised32 l)
    (hd : bucketed 7 l = true) (hb : l.all (fun x ↦ Nat.blt x (2 ^ 32)) = true)
    (hn : Nat.beq l.length n = true) : n ≤ realisedRows.ncard := by
  rw [← Nat.eq_of_beq_eq_true hn]
  apply le_ncard_of_allRealised32 hl (bucketed_sound hd)
  intro w hw
  exact Nat.blt_eq.mp (List.all_eq_true.mp hb w hw)

end TopologyByExample.FinitePoset.ReducedBuckets
