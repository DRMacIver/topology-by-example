/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PoolOracle
public import TopologyByExample.Theorems.SparseTwin009

/-!
# Sampling at observation times

Monotonicity converts a bound along the observation times into an eventual
bound on the whole sequence. Even for a fixed observation rule, successful
prediction requires an unbounded family of size at most aleph one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.LabelledLadders

/-- If each next observation time is bounded by a monotone function of the
current observation, escaping a larger bound on all indices suffices to
escape the original bound along the observation times. -/
theorem escapes_on_subsequence {g w H e : ℕ → ℕ} (hg : Monotone g) (hw : Monotone w)
    (hH : Monotone H) (he : StrictMono e) (hs : ∀ n, e (n + 1) ≤ H (g (e n)))
    (h : ¬ (g ≤ᶠ[atTop] fun m ↦ w (H (w m)))) :
    ∀ k, ∃ n ≥ k, w (e n) < g (e n) := by
  intro k
  by_contra! hb
  refine h (eventually_atTop.mpr ⟨e k, fun m hm ↦ ?_⟩)
  obtain ⟨n, hn, hnm, hmn⟩ := he.tendsto_atTop.exists_le_lt_succ hm
  calc
    g m ≤ g (e (n + 1)) := hg hmn.le
    _ ≤ w (e (n + 1)) := hb _ (hn.trans (Nat.le_succ n))
    _ ≤ w (H (g (e n))) := hw (hs n)
    _ ≤ w (H (w m)) := hw (hH ((hb n hn).trans (hw hnm)))

open CardinalCharacteristics

/-- Prediction supplies an unbounded family of functions indexed by the
countable ordinals. -/
theorem Pools.Predicts.bounding {o : Pools} (hp : o.Predicts) :
    boundingNumber = Cardinal.aleph 1 := by
  have hu : ¬ (univ : Set I).Countable := by
    intro hc
    obtain ⟨a, ha⟩ := OrdinalCombinatorics.exists_bound_of_countable hc
    exact lt_irrefl a (ha (mem_univ a))
  have h : IsUnbounded (range o.v) := by
    rintro ⟨g, hg⟩
    let F (_ : Finset I) (m : ℕ) := m + 1
    have hf : ∀ s m, m < F s m := fun _ _ ↦ Nat.lt_succ_self _
    obtain ⟨a, -, ha⟩ := hp F hf ⊥ (fun _ ↦ univ) g (fun _ ↦ hu)
    obtain ⟨k, hk⟩ := eventually_atTop.mp (hg _ (mem_range_self a))
    obtain ⟨n, hn, hlt, -⟩ := ha k
    exact hlt.not_ge (hk _ (hn.trans ((o.strictMono_times hf a).id_le n)))
  refine le_antisymm (h.boundingNumber_le.trans (Cardinal.mk_range_le.trans ?_))
    aleph_one_le_boundingNumber
  simpa only [Nat.cast_zero, zero_add] using (RudinDowker.cardinal_index 0).le

end TopologyByExample.LabelledLadders
