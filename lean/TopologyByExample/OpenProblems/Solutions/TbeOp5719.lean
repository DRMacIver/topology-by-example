/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS

/-!
# TBE-OP-5719: the real line with a cocountable point is not core-compact

We prove `¬ FrontierMined.PartialMatchRealsCocountablePointHasCoreCompact`. An open set `V`
containing the extra point `∞` contains cocountably many reals, so it contains reals `f k ≥ k` for
every `k`. The sets `W n`, the complements of `{f k | k ≥ n}`, are open (that set is countable and
closed in the real line, since only finitely many of its points lie below any bound) and cover the
space; a finite subfamily lies in one `W N`, which misses `f N ∈ V`. So no open set containing `∞`
is way below the whole space. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5719

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems RealsCocountablePoint

/-- TBE-OP-5719: the real line with a cocountable point is not core-compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchRealsCocountablePointHasCoreCompact := by
  classical
  intro h
  obtain ⟨V, hV, hxV, -, hway⟩ := h.exists_wayBelowOpen univ isOpen_univ infty (mem_univ _)
  have hTc : (ofReal ⁻¹' V)ᶜ.Countable := (isOpen_iff.1 hV).2 hxV
  have hex : ∀ k : ℕ, ∃ r : ℝ, ofReal r ∈ V ∧ (k : ℝ) ≤ r := by
    intro k
    by_contra hk
    push Not at hk
    have hsub : univ ⊆ (fun x : ℝ ↦ (k : ℝ) + Real.exp x) ⁻¹' (ofReal ⁻¹' V)ᶜ := by
      intro x _ hx
      exact (hk _ hx).not_ge (le_add_of_nonneg_right (Real.exp_pos x).le)
    exact not_countable_univ ((hTc.preimage
      ((add_right_injective (k : ℝ)).comp Real.exp_injective)).mono hsub)
  choose f hfV hkf using hex
  let W : ℕ → Set RealsCocountablePoint := fun n ↦ (ofReal '' range fun k ↦ f (k + n))ᶜ
  have hclosed : ∀ n, IsClosed (range fun k ↦ f (k + n)) := by
    intro n
    rw [← iUnion_singleton_eq_range]
    refine LocallyFinite.isClosed_iUnion (fun y ↦ ?_) fun _ ↦ isClosed_singleton
    refine ⟨Iio (y + 1), Iio_mem_nhds (lt_add_one y), ?_⟩
    refine (finite_lt_nat (⌈y + 1⌉₊)).subset fun k hk ↦ ?_
    obtain ⟨z, rfl, hz⟩ := hk
    have h1 : ((k + n : ℕ) : ℝ) ≤ f (k + n) := hkf _
    have hz' : f (k + n) < y + 1 := hz
    have hn0 : (0 : ℝ) ≤ n := n.cast_nonneg
    have h2 : (k : ℝ) < y + 1 := by
      push_cast at h1
      linarith
    exact Nat.lt_ceil.2 h2
  have hWo : ∀ n, IsOpen (W n) := fun n ↦ by
    refine isOpen_iff.2 ⟨?_, fun _ ↦ ?_⟩
    · simpa [W, preimage_compl, preimage_image_ofReal] using (hclosed n).isOpen_compl
    · simpa [W, preimage_compl, preimage_image_ofReal] using countable_range _
  have hcov : univ ⊆ ⋃₀ range W := by
    intro p _
    rcases eq_infty_or_exists p with rfl | ⟨r, rfl⟩
    · exact ⟨W 0, mem_range_self _, infty_notMem_image _⟩
    · obtain ⟨n, hn⟩ := exists_nat_gt r
      refine ⟨W n, mem_range_self _, ?_⟩
      rintro ⟨_, ⟨k, rfl⟩, he⟩
      have h1 := hkf (k + n)
      have := ofReal_injective he
      push_cast at h1
      linarith [(k.cast_nonneg : (0 : ℝ) ≤ k)]
  obtain ⟨ℱ, hℱW, hℱ, hVℱ⟩ := hway (range W) (by rintro _ ⟨n, rfl⟩; exact hWo n) hcov
  let g : Set RealsCocountablePoint → ℕ := fun A ↦ if hA : A ∈ range W then hA.choose else 0
  have hg : ∀ A ∈ ℱ, W (g A) = A := fun A hA ↦ by
    simp only [g, dite_eq_left (hℱW hA)]
    exact (hℱW hA).choose_spec
  obtain ⟨N, hN⟩ := (hℱ.image g).bddAbove
  obtain ⟨A, hAℱ, hA⟩ := hVℱ (hfV N)
  have hn : g A ≤ N := hN ⟨A, hAℱ, rfl⟩
  rw [← hg A hAℱ] at hA
  exact hA ⟨f N, ⟨N - g A, by simp only [Nat.sub_add_cancel hn]⟩, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5719
