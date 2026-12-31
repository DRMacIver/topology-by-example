/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.ContinuousSeed
import Mathlib.Tactic

/-!
# Exact upper bounds along the scale

Take coordinatewise suprema on the cofinal set with uniform control.
There a single index bounds all countably many choices of indices,
one per coordinate. This gives both the cofinality of the suprema and
the exact upper bound property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.NormalRanks

open Set Filter
open Cardinal hiding univ

namespace ScaleConstruction

variable {G : Guide} (s : Seed G)

/-- The preliminary sequence at a limit of uncountable cofinality admits
a pointwise high exact upper bound, up to finitely many coordinates. -/
theorem Seed.upper {δ : Ordinal.{0}} (hd : δ < lam.ord) (hh : High δ) :
    ∃ u : ℕ → Ordinal.{0}, (∀ n, u n < (κ n).ord) ∧
      (∀ α < δ, ∀ᶠ n in atTop, s.f α n < u n) ∧
      (∀ᶠ n in atTop, High (u n)) ∧
      ∀ g : ℕ → Ordinal.{0}, ∃ α < δ, ∀ᶠ n in atTop, g n < u n → g n < s.f α n := by
  obtain ⟨m, B, hs, hc, hsize, hF⟩ := G.thin hd hh
  obtain ⟨b, hb, _⟩ := hc _ hh.1
  have card (n) (hn : m ≤ n) : lift.{1} (κ m) ≤ lift.{1} (κ n) :=
    Cardinal.lift_le.mpr (mono.monotone hn)
  have rises (n) (hn : m ≤ n) (α) (hα : α ∈ B) (β) (hβ : β ∈ B) (ht : α < β) :
      s.f α n < s.f β n :=
    s.rises α β ht (lt_trans (hs hβ) hd) ((hF β hβ).2 α hα ht) n
      ((hF β hβ).1.trans_le (card n hn))
  have coord (n) : ∃ u < (κ n).ord, m ≤ n →
      ∀ t, t < u ↔ ∃ α ∈ B, t < s.f α n := by
    by_cases hn : m ≤ n
    case neg => exact ⟨_, (high_ord (reg n) (uncountable n)).1, fun h ↦ (hn h).elim⟩
    let A := (fun α ↦ s.f α n) '' B
    obtain ⟨c, hc, hbound⟩ := Solutions.TbeOp0261.exists_ge_of_mk_lt (reg n) (s := A)
      (by rintro _ ⟨α, hα, rfl⟩; exact s.below _ (lt_trans (hs hα) hd) n)
      (mk_image_le.trans_lt (hsize.trans_le (card n hn)))
    have hne : A.Nonempty := ⟨_, mem_image_of_mem _ hb⟩
    have hu : c ∈ upperBounds A := fun t ht ↦ hbound t ht
    refine ⟨sSup A, (csSup_le hne hu).trans_lt hc, fun _ t ↦ ?_⟩
    rw [lt_csSup_iff ⟨c, hu⟩ hne]
    exact ⟨fun ⟨_, ⟨α, hα, he⟩, ht⟩ ↦ ⟨α, hα, ht.trans_eq he.symm⟩,
      fun ⟨α, hα, ht⟩ ↦ ⟨_, mem_image_of_mem _ hα, ht⟩⟩
  choose u hu htest using coord
  have lim (α) (hα : α ∈ B) (n) (hn : m ≤ n) : s.f α n < u n := by
    obtain ⟨β, hβ, h⟩ := hc α (hs hα)
    exact (htest n hn _).mpr ⟨β, hβ, rises n hn α hα β hβ h⟩
  have major (a : ℕ → Ordinal.{0}) (ha : ∀ i, a i ∈ B) : ∃ β ∈ B, ∀ i, a i < β := by
    obtain ⟨c, hc', h⟩ := hh.2 a (fun i ↦ hs (ha i))
    obtain ⟨β, hβ, h'⟩ := hc _ hc'
    exact ⟨β, hβ, fun i ↦ (h i).trans h'⟩
  refine ⟨u, hu, fun α hα ↦ ?_, eventually_atTop.mpr ⟨m, fun n hn ↦ ?_⟩, fun g ↦ ?_⟩
  · obtain ⟨β, hβ, h⟩ := hc α hα
    filter_upwards [s.strict α β h (lt_trans (hs hβ) hd), eventually_ge_atTop m] with n ht hn
    exact ht.trans (lim β hβ n hn)
  · refine ⟨bot_le.trans_lt (lim b hb n hn), fun g hg ↦ ?_⟩
    choose a ha hg' using fun i ↦ (htest n hn _).mp (hg i)
    obtain ⟨β, hβ, h⟩ := major a ha
    exact ⟨_, lim β hβ n hn, fun i ↦ (hg' i).trans
      (rises n hn (a i) (ha i) β hβ (h i))⟩
  have pick (n) : ∃ α ∈ B, m ≤ n → g n < u n → g n < s.f α n := by
    by_cases h : m ≤ n ∧ g n < u n
    · obtain ⟨α, hα, hh'⟩ := (htest n h.1 _).mp h.2
      exact ⟨α, hα, fun _ _ ↦ hh'⟩
    exact ⟨b, hb, fun hn ht ↦ (h ⟨hn, ht⟩).elim⟩
  choose a ha hg using pick
  obtain ⟨β, hβ, h⟩ := major a ha
  exact ⟨β, hs hβ, eventually_atTop.mpr ⟨m, fun n hn ht ↦ (hg n hn ht).trans
    (rises n hn (a n) (ha n) β hβ (h n))⟩⟩

end ScaleConstruction

end TopologyByExample.OpenProblems.Resolved.NormalRanks
