/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SignedRanks
public import TopologyByExample.Theorems.CpDevelopable

/-!
# Strict Fréchet selection for finite signed labels

Use increasing rank bounds and forbid every previously used positive
label that is absent from the prescribed limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SignedRanks

/-- Every positive label outside the desired limit can be used at
most once, while new entries escape each fixed rank bound. -/
theorem strict : StrictlyFrechetUrysohn Space := by
  intro A x h
  let D := {E : Set ℝ // E.Finite ∧ Disjoint E x.labels}
  choose y hy ha using fun n (E : D) ↦ mem_closure_iff.mp (h n) _
    (open_basic x n E.property.1) ⟨mem_cone _ _, E.property.2⟩
  let next (n : ℕ) (E : D) : D :=
    ⟨E.val ∪ ((y n E).labels \ x.labels),
      E.property.1.union ((y n E).fp.image Prod.snd).sdiff,
      disjoint_union_left.mpr ⟨E.property.2, disjoint_sdiff_left⟩⟩
  let avoid : ℕ → D := Nat.rec ⟨∅, finite_empty, by simp⟩ next
  have hm : Monotone (fun n ↦ (avoid n).val) :=
    monotone_nat_of_le_succ fun _ ↦ subset_union_left
  let a (n : ℕ) := y n (avoid n)
  refine ⟨a, fun n ↦ ha _ _, tendsto_nhds.mpr ?_⟩
  intro U hu hx
  obtain ⟨m, E, hE, hd, hs⟩ := hu x hx
  have omit_label (r : ℝ) (hr : r ∈ E) : ∀ᶠ n in atTop, r ∉ (a n).labels := by
    by_cases hb : ∃ i, r ∈ (a i).labels
    · obtain ⟨i, hi⟩ := hb
      have hr' : r ∈ (avoid (i+1)).val :=
        Or.inr ⟨hi, disjoint_left.mp hd hr⟩
      exact (eventually_ge_atTop (i+1)).mono fun n hn ↦
        disjoint_left.mp (hy n (avoid n)).2 (hm hn hr')
    exact Eventually.of_forall (not_exists.mp hb)
  filter_upwards [eventually_ge_atTop m, (eventually_all_finite hE).mpr omit_label] with n hn he
  exact hs ⟨cone_mono hn (hy n (avoid n)).1, disjoint_left.mpr fun _ h ↦ he _ h⟩

end TopologyByExample.SignedRanks
