/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceComparison

/-!
# A common first discrepancy

Off the diagonal, sufficiently close pairs cannot split at
the same indicator. At a common centre both bits must flip alike.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {a b u v : Branch} {k n : ℕ}

private theorem bit_of_split (hu : First u a n)
    (he : u k = a k) : ∃ w, bits w n = true ∧ w k = a k := by
  rcases hit_bit hu.2 with h | h
  · exact ⟨u, h, he⟩
  exact ⟨a, h, rfl⟩

theorem coincide (a b : Branch) :
    ∀ᶠ p : Branch × Branch in 𝓝 (a, b), ∀ n, First p.1 a n → First p.2 b n → a = b := by
  by_cases h : a = b
  · exact Eventually.of_forall fun _ _ _ _ ↦ h
  obtain ⟨k, hk⟩ := not_forall.mp (fun he ↦ h (funext he))
  have h₁ : Tendsto (fun p : Branch × Branch ↦ p.1 k) (𝓝 (a, b)) (𝓝 (a k)) :=
    ((continuous_apply k).comp continuous_fst).continuousAt
  have h₂ : Tendsto (fun p : Branch × Branch ↦ p.2 k) (𝓝 (a, b)) (𝓝 (b k)) :=
    ((continuous_apply k).comp continuous_snd).continuousAt
  have h₃ : Tendsto Prod.fst (𝓝 (a, b)) (𝓝 a) := continuous_fst.continuousAt
  filter_upwards [h₁.eventually ((isOpen_discrete {a k}).mem_nhds rfl),
    h₂.eventually ((isOpen_discrete {b k}).mem_nhds rfl), h₃.eventually
      (late (long_words.eventually (eventually_gt_atTop k)) a)] with p ha hb hm
  intro i hi hj
  obtain ⟨s, hs, he⟩ := bit_of_split hi ha
  obtain ⟨t, ht, hf⟩ := bit_of_split hj hb
  exact (hk (he.symm.trans ((agree (hm i hi) hs ht).trans hf))).elim

theorem same_flip (hu : First u a n) (hv : First v a n) :
    |code u - code v| ≤ 2 * scale (n + 1) := by
  apply near
  intro i hi
  rcases lt_or_eq_of_le (Nat.lt_succ_iff.mp hi) with h | rfl
  · exact (hu.1 _ h).trans (hv.1 _ h).symm
  have h := hu.2
  have h' := hv.2
  cases hx : bits u i <;> cases hy : bits v i <;> cases hz : bits a i <;> simp_all

end TopologyByExample.RankedTrace
