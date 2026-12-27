/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TraceSeqDistances

/-!
# Recovering a centre from a common first disagreement

The word at a late common disagreement determines earlier indicators of both centres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

theorem prefix_index (i : ℕ) :
    ∀ᶠ j in atTop, ∀ u a v b, First u a j → First v b j → bits a i = bits b i := by
  filter_upwards [eventually_gt_atTop i, long_words.eventually (eventually_ge_atTop (word i).1)]
    with j hi hj
  have hit {u a} (h : First u a j) : ∃ w, bits w j = true ∧ bits w i = bits a i := by
    rcases hit_bit h.2 with h' | h'
    · exact ⟨u, h', h.1 _ hi⟩
    exact ⟨a, h', rfl⟩
  intro u a v b hu hv
  obtain ⟨w, hw, he⟩ := hit hu
  obtain ⟨s, hs, hf⟩ := hit hv
  have heq : initial w (word i).1 = initial s (word i).1 := by
    funext k
    exact agree (k.isLt.trans_le hj) hw hs
  rw [← he, ← hf, bits, bits, heq]

/-- Exclude the limiting centre if a moving centre differs from it. -/
def Checks (t a u : Branch) : Prop :=
  ∀ j, First u a j → ∀ v, First v t j → a = t

theorem checks_near (t a : Branch) : ∀ᶠ u in 𝓝 a, Checks t a u := by
  by_cases h : a = t
  · exact Eventually.of_forall fun _ _ _ _ _ ↦ h
  obtain ⟨i, hi⟩ := not_forall.mp fun he ↦ h (bits_injective (funext he))
  filter_upwards [late (prefix_index i) a] with u hu
  intro j hj v hv
  exact (hi (hu _ hj _ _ _ _ hj hv)).elim

variable {a u v : ℕ → Branch} {t b : Branch} {j : ℕ → ℕ}
  {l : Filter ℕ} [l.NeBot]

theorem equal_centre (ha : Tendsto a l (𝓝 t)) (hj : Tendsto j l atTop)
    (he : ∀ᶠ n in l, First (u n) (a n) (j n) ∧ First (v n) b (j n)) :
    t = b := by
  apply bits_injective
  funext i
  have hi := ((continuous_apply i).comp continuous_bits).continuousAt.tendsto.comp ha
  have hh : ∀ᶠ n in l, bits (a n) i = bits t i :=
    hi.eventually ((isOpen_discrete {bits t i}).mem_nhds rfl)
  obtain ⟨n, ⟨h, h'⟩, ht, hm⟩ := (he.and (hh.and (hj.eventually (prefix_index i)))).exists
  exact ht.symm.trans (hm _ _ _ _ h h')

end TopologyByExample.RankedTrace
