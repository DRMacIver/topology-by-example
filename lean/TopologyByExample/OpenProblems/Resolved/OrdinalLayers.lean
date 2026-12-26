/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.OrdinalLevels
public import TopologyByExample.OpenProblems.QagtPartQ3
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# A refinement of an ordinal topology by coloured intervals

At an active point d the neighbourhoods contain a tail below d with
the low colours omitted. All other points are isolated. Each neighbourhood
in this description is clopen. This uses the uncountable cofinality of
every active point, so that a ladder for a higher point does not keep
changing its interval index as it approaches the lower point.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.OrdinalTests.System

variable {K : Type} [LinearOrder K] (L : System K OmegaOne) (c : OmegaOne → ℕ)

@[expose] public section

/-- The topology retaining only sufficiently high colours on tails at active points. -/
@[instance_reducible] noncomputable def layers : TopologicalSpace K where
  IsOpen U := ∀ d ∈ L.active, d ∈ U →
    ∃ a < d, ∃ n : ℕ, ∀ x ∈ Ioo a d, n ≤ c (L.index d x) → x ∈ U
  isOpen_univ d hd _ := ⟨_, L.below d hd ⊥, 0, fun _ _ _ ↦ trivial⟩
  isOpen_inter U V hu hv d hd h := by
    obtain ⟨a, ha, n, hn⟩ := hu d hd h.1
    obtain ⟨b, hb, m, hm⟩ := hv d hd h.2
    refine ⟨max a b, max_lt ha hb, max n m, fun x hx hnm ↦ ?_⟩
    exact ⟨hn x ⟨(max_lt_iff.mp hx.1).1, hx.2⟩ (max_le_iff.mp hnm).1,
      hm x ⟨(max_lt_iff.mp hx.1).2, hx.2⟩ (max_le_iff.mp hnm).2⟩
  isOpen_sUnion S hS d hd h := by
    obtain ⟨U, hu, hx⟩ := h
    obtain ⟨a, ha, n, hn⟩ := hS U hu d hd hx
    exact ⟨a, ha, n, fun x hx hm ↦ mem_sUnion_of_mem (hn x hx hm) hu⟩

theorem right (x : K) : @IsOpen K (L.layers c) (Ioi x) :=
  fun _ _ hx ↦ ⟨x, hx, 0, fun _ h _ ↦ h.1⟩

theorem left (x : K) : @IsOpen K (L.layers c) (Iio x) :=
  fun d hd hx ↦ ⟨_, L.below d hd ⊥, 0, fun _ h _ ↦ h.2.trans hx⟩

/-- A basic neighbourhood, also defined at isolated points. -/
noncomputable def patch (d a : K) (n : ℕ) : Set K :=
  {x | x = d ∨ (d ∈ L.active ∧ x ∈ Ioo a d ∧ n ≤ c (L.index d x))}

theorem clean (d a : K) (n : ℕ) (ha : d ∈ L.active → a < d) :
    @IsClopen K (L.layers c) (L.patch c d a n) := by
  let _ := L.layers c
  constructor
  · apply isOpen_compl_iff.mp
    intro y hy h
    rcases lt_trichotomy d y with hdy | rfl | hydr
    · refine ⟨d, hdy, 0, fun x hx _ hx' ↦ ?_⟩
      exact hx.1.not_ge (hx'.elim Eq.le fun e ↦ e.2.1.2.le)
    · exact (h (Or.inl rfl)).elim
    by_cases hd : d ∈ L.active
    · obtain ⟨b, hb, hc⟩ := L.constant hd hy hydr
      refine ⟨b, hb, 0, fun x hx _ hx' ↦ ?_⟩
      rcases hx' with rfl | ⟨-, ht, he⟩
      · exact (hx.2.not_ge hydr.le).elim
      rw [hc x ⟨hx.1, hx.2.le⟩] at he
      exact h (Or.inr ⟨hd, ⟨ht.1.trans hx.2, hydr⟩, he⟩)
    · refine ⟨_, L.below y hy ⊥, 0, fun x hx _ hx' ↦ ?_⟩
      exact hx'.elim (hx.2.trans hydr).ne (fun e ↦ hd e.1)
  · intro y hy h
    rcases h with rfl | ⟨hd, ht, he⟩
    · exact ⟨a, ha hy, n, fun _ hx hn ↦ Or.inr ⟨hy, hx, hn⟩⟩
    obtain ⟨b, hb, hc⟩ := L.constant hd hy ht.2
    refine ⟨max a b, max_lt ht.1 hb, 0, fun x hx _ ↦ Or.inr ⟨hd, ?_, ?_⟩⟩
    · exact ⟨(max_lt_iff.mp hx.1).1, hx.2.trans ht.2⟩
    · rw [hc x ⟨(max_lt_iff.mp hx.1).2, hx.2.le⟩]
      exact he

end

end TopologyByExample.OpenProblems.Resolved.OrdinalTests.System
