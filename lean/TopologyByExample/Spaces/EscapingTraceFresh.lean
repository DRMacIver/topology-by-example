/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceSelect

/-!
# Reserving half a sequence of integers

When a new almost disjoint set needs a term used for a finite
pattern, the following term realizes the same pattern.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Filter MooreTraces

variable {X I : Type} {B : I → Set X} {A F : I → Set ℕ}
  {p : I → Ultrafilter X} {D J : Set I} {S : Set ℕ}

theorem eventually_avoids {T : Set ℕ} (h : (T ∩ S).Finite) :
    ∀ᶠ n in atTop, n ∈ S → n ∉ T := by
  rw [← Nat.cofinite_eq_atTop]
  exact h.eventually_cofinite_notMem.mono fun _ hn hs ht ↦ hn ⟨ht, hs⟩

theorem Aligned.fresh (h : Aligned B A F p D J) (hf : ∀ i ∈ J, (F i ∩ S).Finite)
    {r : ℕ → ℕ} (hr : StrictMono r) (hs : ∀ k, r k ∈ S) {q : Ultrafilter X}
    (hd : ∀ i ∈ D, ∀ᶠ k in atTop, r k ∈ A i ↔ B i ∈ q)
    (T : Set I) (ht : T ⊆ D) (ht' : T.Finite)
    (L : Set I) (hl : L ⊆ J) (hl' : L.Finite) (x : X) (m : ℕ) :
    ∃ n ≥ m, Match B A T n x ∧ n ∉ range (fun k ↦ r (2 * k)) ∧ ∀ i ∈ L, n ∉ F i := by
  have ha : ∀ᶠ k in atTop, ∀ i ∈ T, r k ∈ A i ↔ B i ∈ q :=
    ht'.eventually_all.mpr fun i hi ↦ hd _ (ht hi)
  have hb : ∀ᶠ k in atTop, ∀ i ∈ L, r k ∉ F i :=
    hl'.eventually_all.mpr fun i hi ↦
      ((hr.tendsto_atTop.eventually (eventually_avoids (hf i (hl hi))))).mono
        fun k hk ↦ hk (hs k)
  obtain ⟨K, hK⟩ := eventually_atTop.mp (ha.and hb)
  obtain ⟨n, hn, hx, hg⟩ := h.repeats T ht ht' L hl hl' x (max m (r K))
  have hnm := (le_max_left _ _).trans hn
  by_cases he : n ∈ range (fun k ↦ r (2 * k))
  · obtain ⟨k, rfl⟩ := he
    have hk : K ≤ 2 * k := hr.le_iff_le.mp ((le_max_right _ _).trans hn)
    have hk' := hk.trans (Nat.le_succ _)
    refine ⟨r (2 * k + 1), hnm.trans (hr.monotone (Nat.le_succ _)), fun i hi ↦ ?_,
      ?_, (hK _ hk').2⟩
    · exact ((hK _ hk').1 i hi).trans (((hK _ hk).1 i hi).symm.trans (hx i hi))
    rintro ⟨l, he⟩
    have he' : 2 * l = 2 * k + 1 := hr.injective he
    omega
  exact ⟨n, hnm, hx, he, hg⟩

end TopologyByExample.EscapingTraces
