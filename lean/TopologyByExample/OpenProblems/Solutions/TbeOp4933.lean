/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.Theorems.CofiniteTopology

/-!
# A countable power of a coherent space need not be coherent

Problem TBE-OP-4933 asks whether `X^ℕ` is coherent whenever `X` is coherent, coherence meaning
that the intersection of two compact saturated sets is compact. The answer is no.

Let `X` be `ℕ` with the cofinite topology. Every subset of `X` is compact, so `X` is coherent.
In `X^ℕ`, which is `T₁`, every set is saturated. Let `sₙ` be the sequence with `sₙ 0 = n`,
`sₙ (n + 1) = 1` and all other coordinates `0`. It converges both to the constant sequence `p = 0`
and to the sequence `q` that is `1` at `0` and `0` elsewhere: the coordinate `0` tends to every
point of the cofinite topology, and every other coordinate is eventually `0`. Hence the sets
`insert p (range s)` and `insert q (range s)` are compact, while their intersection `range s` is
not: the open sets `{u | u (n + 1) ≠ 0}` cover it and each contains exactly one `sₘ`.

## References and sources

This question comes from the project's own search for operator transfers; no published source is
involved. The counterexample was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for
help on this problem, and checked by the agents and by Lean. Not claimed as new; not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4933

/-- The natural numbers with the cofinite topology. -/
abbrev X : Type := _root_.CofiniteTopology ℕ

/-- The sequence `sₙ`: `n` at coordinate `0`, `1` at coordinate `n + 1`, `0` elsewhere. -/
def s (n : ℕ) : ℕ → X := fun j =>
  _root_.CofiniteTopology.of (if j = 0 then n else if j = n + 1 then 1 else 0)

/-- The point `a` at coordinate `0` and `0` elsewhere. -/
def pt (a : ℕ) : ℕ → X := fun j => _root_.CofiniteTopology.of (if j = 0 then a else 0)

/-- In a `T₁` space every set is saturated. -/
theorem isSaturated_of_t1 {Y : Type} [TopologicalSpace Y] [T1Space Y] (S : Set Y) :
    TopologyByExample.IsSaturated S :=
  TopologyByExample.isSaturated_iff_forall_specLE.2 fun _ ha _ hab =>
    (specializes_iff_eq.1 (TopologyByExample.specLE_iff_specializes.1 hab)) ▸ ha

/-- The sequence `s` converges to `pt a` for every `a`. -/
theorem tendsto_s (a : ℕ) : Tendsto s atTop (𝓝 (pt a)) := by
  refine tendsto_pi_nhds.2 fun j => ?_
  rcases j with _ | k
  · simp only [s, pt, ite_true]
    rw [_root_.CofiniteTopology.nhds_eq]
    exact (_root_.CofiniteTopology.of.injective.tendsto_cofinite.mono_left
      atTop_le_cofinite).mono_right le_sup_right
  · refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop k] with n hn
    simp [s, pt, show k ≠ n by omega]

/-- The range of `s` is not compact. -/
theorem not_isCompact_range_s : ¬ IsCompact (range s) := by
  intro hK
  let U : ℕ → Set (ℕ → X) := fun n =>
    (fun u => u (n + 1)) ⁻¹' {_root_.CofiniteTopology.of 0}ᶜ
  have hU : ∀ n, IsOpen (U n) := fun n =>
    isOpen_compl_singleton.preimage (continuous_apply (n + 1))
  have hmem : ∀ m n, s m ∈ U n ↔ m = n := fun m n => by
    by_cases h : m = n
    · subst h; simp [U, s]
    · simp [U, s, h, Ne.symm h]
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hU (by
    rintro _ ⟨m, rfl⟩; exact mem_iUnion.2 ⟨m, (hmem m m).2 rfl⟩)
  obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset t
  obtain ⟨i, hi, hsi⟩ := mem_iUnion₂.1 (ht ⟨m, rfl⟩)
  exact hm ((hmem m i).1 hsi ▸ hi)

/-- The answer to the problem is negative. -/
theorem disproved : ¬ FrontierMined.TransferCountablePowerCoherent := by
  intro h
  have hX : TopologyByExample.CoherentSpace X :=
    ⟨fun K₁ K₂ _ _ _ _ => TopologyByExample.CofiniteTopology.isCompact _⟩
  have hnot : ∀ a, pt a ∉ range s := by
    rintro a ⟨n, hn⟩
    have := congrFun hn (n + 1)
    simp [s, pt] at this
  have hinter : insert (pt 0) (range s) ∩ insert (pt 1) (range s) = range s := by
    ext u
    constructor
    · rintro ⟨h0 | h0, h1 | h1⟩
      · subst h0
        have := congrFun h1 0
        simp [pt] at this
      all_goals assumption
    · exact fun hu => ⟨Or.inr hu, Or.inr hu⟩
  have := (h X hX).isCompact_inter _ _ (tendsto_s 0).isCompact_insert_range
    (isSaturated_of_t1 _) (tendsto_s 1).isCompact_insert_range (isSaturated_of_t1 _)
  rw [hinter] at this
  exact not_isCompact_range_s this

end TopologyByExample.OpenProblems.Solutions.TbeOp4933
