/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers

/-!
# `TBE-OP-10764`: a Noetherian well-filtered space that is not radial

Let `Y` be `ω₁ + 1` with the Scott topology, whose nonempty proper open sets are the rays
`{x : b < x}` for `b < ω₁`. It is Noetherian and sober, hence so is `X = Y × Y`, and sober
spaces are well-filtered.

Let `w < ω₁` be the supremum of a strictly increasing sequence `eₙ`, and let `A` be the set of
pairs `(eₙ, c)` with `c < ω₁`. The point `p = (w, ω₁)` lies in the closure of `A`. But no
well-ordered (indeed no linearly ordered) subset `S ⊆ A` converges to `p`. Convergence forces,
for each `n`, a stage `sₙ` beyond which first coordinates exceed `eₙ`. If the `sₙ` are bounded
in `S`, a bound has a first coordinate `eₘ` exceeding every `eₙ`, which is absurd. Otherwise the
`sₙ` are cofinal, the countably many second coordinates of the `sₙ` are bounded by some
`c < ω₁`, and beyond the stage after which second coordinates exceed `c` lies some `sₙ`, which is
absurd again. So `X` is not radial.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10764

/-- The Scott space `ω₁ + 1`. -/
abbrev Y := OmegaOneSuccScottSpace

/-- A strictly increasing sequence in `ω₁`. -/
noncomputable def e (n : ℕ) : OmegaOne := Order.succ^[n] ⊥

/-- The sequence `e` is strictly increasing. -/
theorem e_strictMono : StrictMono e :=
  strictMono_nat_of_lt_succ fun n => by
    simp only [e, Function.iterate_succ_apply']
    exact Order.lt_succ _

/-- The supremum of the sequence `e`. -/
noncomputable def w : OmegaOne := sSup (range e)

/-- The sequence `e` is bounded in `ω₁`. -/
theorem bddAbove_range_e : BddAbove (range e) := OmegaOne.bddAbove_of_countable (countable_range e)

/-- Each `eₙ` lies below `w`. -/
theorem e_lt_w (n : ℕ) : e n < w :=
  (e_strictMono (Nat.lt_succ_self n)).trans_le (le_csSup bddAbove_range_e ⟨n + 1, rfl⟩)

/-- Everything below `w` lies below some `eₙ`. -/
theorem exists_lt_e {b : OmegaOne} (hb : b < w) : ∃ n, b < e n := by
  obtain ⟨_, ⟨n, rfl⟩, h⟩ := exists_lt_of_lt_csSup (range_nonempty e) hb
  exact ⟨n, h⟩

/-- The rays are open. -/
theorem isOpen_ray (b : OmegaOne) : IsOpen {x : Y | (b : WithTop OmegaOne) < x.val} :=
  OmegaOneSuccScottSpace.isOpen_iff.2 (Or.inr (Or.inr ⟨b, rfl⟩))

/-- The set `A`. -/
def A : Set (Y × Y) := {x | (∃ n, x.1.val = e n) ∧ x.2.val ≠ ⊤}

/-- The point `p`. -/
noncomputable def p : Y × Y := (⟨w⟩, ⟨⊤⟩)

/-- The point `p` lies in the closure of `A`. -/
theorem mem_closure_A : p ∈ closure A := by
  rw [mem_closure_iff_nhds]
  intro U hU
  rw [p, nhds_prod_eq] at hU
  obtain ⟨t₁, ht₁, t₂, ht₂, hsub⟩ := mem_prod_iff.1 hU
  obtain ⟨V₁, hV₁t, hV₁o, hwV₁⟩ := mem_nhds_iff.1 ht₁
  obtain ⟨V₂, hV₂t, hV₂o, htV₂⟩ := mem_nhds_iff.1 ht₂
  have h₁ : ∃ n, (⟨(e n : WithTop OmegaOne)⟩ : Y) ∈ V₁ := by
    rcases OmegaOneSuccScottSpace.isOpen_iff.1 hV₁o with rfl | rfl | ⟨b, rfl⟩
    · exact hwV₁.elim
    · exact ⟨0, mem_univ _⟩
    · obtain ⟨n, hn⟩ := exists_lt_e (WithTop.coe_lt_coe.1 hwV₁)
      exact ⟨n, WithTop.coe_lt_coe.2 hn⟩
  have h₂ : ∃ c : OmegaOne, (⟨(c : WithTop OmegaOne)⟩ : Y) ∈ V₂ := by
    rcases OmegaOneSuccScottSpace.isOpen_iff.1 hV₂o with rfl | rfl | ⟨b, rfl⟩
    · exact htV₂.elim
    · exact ⟨⊥, mem_univ _⟩
    · exact ⟨Order.succ b, WithTop.coe_lt_coe.2 (Order.lt_succ b)⟩
  obtain ⟨n, hn⟩ := h₁
  obtain ⟨c, hc⟩ := h₂
  exact ⟨(⟨e n⟩, ⟨c⟩), hsub ⟨hV₁t hn, hV₂t hc⟩, ⟨n, rfl⟩, WithTop.coe_ne_top⟩

/-- No linearly ordered subset of `A` converges to `p`. -/
theorem not_tendsto (S : Set (Y × Y)) [Nonempty S] [LinearOrder S] (hSA : S ⊆ A)
    (hS : Tendsto (Subtype.val : S → Y × Y) atTop (𝓝 p)) : False := by
  have h₁ : ∀ n, ∃ s₀ : S, ∀ s ≥ s₀, ((e n : OmegaOne) : WithTop OmegaOne) < s.val.1.val := by
    intro n
    have hU : {x : Y × Y | ((e n : OmegaOne) : WithTop OmegaOne) < x.1.val} ∈ 𝓝 p :=
      ((isOpen_ray (e n)).preimage continuous_fst).mem_nhds (WithTop.coe_lt_coe.2 (e_lt_w n))
    exact eventually_atTop.1 (hS.eventually hU)
  have h₂ : ∀ c : OmegaOne, ∃ s₀ : S, ∀ s ≥ s₀, (c : WithTop OmegaOne) < s.val.2.val := by
    intro c
    have hU : {x : Y × Y | (c : WithTop OmegaOne) < x.2.val} ∈ 𝓝 p :=
      ((isOpen_ray c).preimage continuous_snd).mem_nhds (WithTop.coe_lt_top c)
    exact eventually_atTop.1 (hS.eventually hU)
  choose s hs using h₁
  by_cases hbdd : ∃ t : S, ∀ n, s n ≤ t
  · obtain ⟨t, ht⟩ := hbdd
    obtain ⟨m, hm⟩ := (hSA t.property).1
    have := hs (m + 1) t (ht (m + 1))
    rw [hm, WithTop.coe_lt_coe] at this
    exact (e_strictMono (Nat.lt_succ_self m)).not_gt this
  · push Not at hbdd
    -- The second coordinates of the `s n` are bounded below `ω₁`.
    have hval : ∀ n, ∃ c : OmegaOne, (s n).val.2.val = c := fun n =>
      WithTop.ne_top_iff_exists.1 (hSA (s n).property).2 |>.imp fun _ h => h.symm
    choose c hc using hval
    obtain ⟨d, hd⟩ := OmegaOne.bddAbove_of_countable (countable_range c)
    obtain ⟨t, ht⟩ := h₂ d
    obtain ⟨n, hn⟩ := hbdd t
    have := ht (s n) hn.le
    rw [hc n, WithTop.coe_lt_coe] at this
    exact (hd ⟨n, rfl⟩).not_gt this

/-- `Y × Y` is not radial. -/
theorem not_radialSpace : ¬ RadialSpace (Y × Y) := by
  intro h
  obtain ⟨S, hne, hlo, -, hSA, hS⟩ := h.out A p mem_closure_A
  exact not_tendsto S hSA hS

/-- `TBE-OP-10764` has a positive answer. -/
theorem curated100Frontier10764 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10764 :=
  ⟨Y × Y, inferInstance, inferInstance, wellFilteredSpace_of_soberSpace, not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10764
