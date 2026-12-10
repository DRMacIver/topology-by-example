/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered

/-!
# TBE-OP-4637: regular `LΣ(≤ n)`-spaces have countable tightness

Problem 11 of O. Okunev's chapter *`LΣ(κ)`-spaces* in *Open Problems in Topology II*
(E. Pearl, ed.), p. 49, asks whether an `LΣ(n)`-space, for some `n ∈ ω`, can have uncountable
tightness (all spaces there are Tychonoff). The answer is no: every regular `LΣ(≤ n)`-space has
countable tightness.

The proof is by induction on `n`. Let `Φ : M → Set X` be the upper semicontinuous map, `M` second
countable, and let `x ∈ closure A`. The indices `S` of the sets `Φ m` meeting `A` form a second
countable space; choosing a point of `A` in `Φ s` for one `s` in each basic open set of `S` gives
a countable `D₀ ⊆ A`, and upper semicontinuity shows that every `Φ s` with `s ∈ S` meets
`F = closure D₀`. If `x ∉ F`, regularity gives a closed neighbourhood `H` of `x` missing `F`, so
each `Φ s ∩ H` has fewer than `n + 1` points, and the sets `Φ s ∩ H`, together with `{x}`, make
the subspace they cover an `LΣ(≤ n)`-space containing `A ∩ interior H` with `x` in its closure.
The induction hypothesis then finishes the proof.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. O. Okunev and A. Hernández Rendón, *On
`LΣ(n)`-spaces: `G_δ`-points and tightness*, Topology Appl. 157 (2010) 1491–1494, read directly,
prove the answer as their Theorem 9 (p. 1493), stated there as the negative answer to this problem.
Their proof is also by induction on `n`, and its first case likewise restricts to a closed
neighbourhood on which the fibres have fewer points; in the remaining case it builds an uncountable
left-separated sequence in `M`, which the single countable choice of `D₀` above avoids. Not checked
by a human. Not claimed as new.

## Main results

* `countable_tightness`: in a regular `LΣ(≤ n)`-space, a point in the closure of a set is in
  the closure of a countable subset.
* `TbeOp4637.disproved`: the negation of the statement of the problem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4637

open TopologyByExample.OpenProblems GeneralAndOrdered

/-- In a regular `LΣ(≤ n)`-space, every point in the closure of a set `A` is in the closure of a
countable subset of `A`. -/
theorem countable_tightness (n : ℕ) :
    ∀ (X : Type) [TopologicalSpace X] [RegularSpace X], IsLSigmaLeFin X n →
      ∀ (A : Set X) (x : X), x ∈ closure A → ∃ D ⊆ A, D.Countable ∧ x ∈ closure D := by
  induction n with
  | zero =>
    intro X _ _ ⟨M, _, _, Φ, hcov, hfin, _⟩ A x _
    obtain ⟨m, hm⟩ := mem_iUnion.1 (hcov ▸ mem_univ x)
    have h0 : Φ m = ∅ := (ncard_eq_zero (hfin m).2.1).1 (Nat.le_zero.1 (hfin m).2.2)
    simp [h0] at hm
  | succ n ih =>
    intro X _ _ ⟨M, _, _, Φ, hcov, hfin, husc⟩ A x hx
    let S : Set M := {m | (Φ m ∩ A).Nonempty}
    let f : S → X := fun s => s.property.some
    have hfA : ∀ s : S, f s ∈ Φ s ∩ A := fun s => s.property.some_mem
    have hne : ∀ B ∈ countableBasis S, B.Nonempty := fun B hB =>
      ne_empty_iff_nonempty.1 fun h => empty_notMem_countableBasis S (h ▸ hB)
    choose g hg using hne
    have : Countable (countableBasis S) := (countable_countableBasis S).to_subtype
    let D₀ : Set X := range fun B : countableBasis S => f (g B B.property)
    have hD₀A : D₀ ⊆ A := by rintro _ ⟨B, rfl⟩; exact (hfA _).2
    have hD₀ : D₀.Countable := countable_range _
    by_cases hxF : x ∈ closure D₀
    · exact ⟨D₀, hD₀A, hD₀, hxF⟩
    -- every `Φ s` with `s ∈ S` meets `closure D₀`
    have hmeet : ∀ s : S, (Φ s ∩ closure D₀).Nonempty := by
      intro s
      by_contra h'
      have h : Φ s ⊆ (closure D₀)ᶜ := fun y hy hyF => h' ⟨y, hy, hyF⟩
      have hO : IsOpen ((↑) ⁻¹' {m | Φ m ⊆ (closure D₀)ᶜ} : Set S) :=
        (husc _ isClosed_closure.isOpen_compl).preimage continuous_subtypeVal
      obtain ⟨B, hB, hsB, hBO⟩ := (isBasis_countableBasis S).exists_subset_of_mem_open h hO
      exact hBO (hg B hB) (hfA _).1 (subset_closure ⟨⟨B, hB⟩, rfl⟩)
    obtain ⟨H, hHx, hH, hHF⟩ :=
      exists_mem_nhds_isClosed_subset (isClosed_closure.compl_mem_nhds hxF)
    set W := interior H
    have hWH : W ⊆ H := interior_subset
    have hxW : x ∈ closure (W ∩ A) :=
      isOpen_interior.inter_closure ⟨mem_interior_iff_mem_nhds.2 hHx, hx⟩
    have hcard : ∀ s : S, (Φ s ∩ H).ncard ≤ n := fun s => by
      obtain ⟨y, hy, hyF⟩ := hmeet s
      have := ncard_lt_ncard (inter_subset_left.ssubset_of_not_subset fun h => hHF (h hy).2 hyF)
        (hfin s).2.1
      have := (hfin s).2.2
      omega
    have hcov' : W ∩ A ⊆ ⋃ s : S, Φ s ∩ H := fun a ha => by
      obtain ⟨m, hm⟩ := mem_iUnion.1 (hcov ▸ mem_univ a)
      exact mem_iUnion.2 ⟨⟨m, a, hm, ha.2⟩, hm, hWH ha.1⟩
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · have : W ∩ A = ∅ := eq_empty_of_subset_empty fun a ha => by
        obtain ⟨s, hs⟩ := mem_iUnion.1 (hcov' ha)
        rwa [(ncard_eq_zero ((hfin s).2.1.subset inter_subset_left)).1 (Nat.le_zero.1 (hcard s))]
          at hs
      simp [this] at hxW
    -- the subspace covered by `{x}` and the sets `Φ s ∩ H`
    let Y : Set X := {y | y = x ∨ ∃ s : S, y ∈ Φ s ∩ H}
    have hΦY : ∀ s : S, Φ s ∩ H ⊆ Y := fun s y hy => Or.inr ⟨s, hy⟩
    let x' : Y := ⟨x, Or.inl rfl⟩
    let Φ' : S ⊕ Unit → Set Y
      | .inl s => (↑) ⁻¹' (Φ s ∩ H)
      | .inr _ => {x'}
    have hY : IsLSigmaLeFin Y n := by
      refine ⟨S ⊕ Unit, inferInstance, inferInstance, Φ', ?_, ?_, ?_⟩
      · refine eq_univ_of_forall fun ⟨y, hy⟩ => ?_
        rcases hy with rfl | ⟨s, hs⟩
        · exact mem_iUnion.2 ⟨.inr (), rfl⟩
        · exact mem_iUnion.2 ⟨.inl s, hs⟩
      · rintro (s | _)
        · have hf : (Φ s ∩ H).Finite := (hfin s).2.1.subset inter_subset_left
          have hpf : (((↑) : Y → X) ⁻¹' (Φ s ∩ H)).Finite :=
            hf.preimage Subtype.val_injective.injOn
          refine ⟨hpf.isCompact, hpf, le_trans ?_ (hcard s)⟩
          rw [← ncard_image_of_injective _ Subtype.val_injective]
          exact ncard_le_ncard (image_preimage_subset _ _) hf
        · refine ⟨(finite_singleton x').isCompact, finite_singleton x', ?_⟩
          rw [ncard_singleton]
          exact hn
      · intro U hU
        obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hU
        refine isOpen_sum_iff.2 ⟨?_, isOpen_discrete _⟩
        convert (husc _ (hO.union hH.isOpen_compl)).preimage continuous_subtypeVal using 1
        ext s
        simp only [mem_preimage, mem_ofPred_eq, Φ']
        constructor
        · intro h y hy
          by_cases hyH : y ∈ H
          · exact Or.inl (h (show (⟨y, hΦY s ⟨hy, hyH⟩⟩ : Y).val ∈ Φ s ∩ H from ⟨hy, hyH⟩))
          · exact Or.inr hyH
        · intro h y hy
          exact (h hy.1).resolve_right (not_not.2 hy.2)
    have hWAY : W ∩ A ⊆ Y := fun a ha => by
      obtain ⟨s, hs⟩ := mem_iUnion.1 (hcov' ha)
      exact hΦY s hs
    have hx' : x' ∈ closure (((↑) : Y → X) ⁻¹' (W ∩ A)) := by
      rw [closure_subtype, Subtype.image_preimage_coe, inter_eq_right.2 hWAY]
      exact hxW
    obtain ⟨D', hD'A, hD', hxD'⟩ := ih Y hY _ x' hx'
    refine ⟨(↑) '' D', ?_, hD'.image _, closure_subtype.1 hxD'⟩
    rintro _ ⟨y, hy, rfl⟩
    exact (hD'A hy).2

/-- The answer to Problem 11: no Tychonoff `LΣ(≤ n)`-space has uncountable tightness. -/
theorem disproved : ¬ LSigmaCountableTightness := by
  rintro ⟨X, _, n, _, hL, hlt⟩
  refine hlt.not_ge (csInf_le' fun A x hx => ?_)
  obtain ⟨D, hDA, hD, hxD⟩ := countable_tightness n X hL A x hx
  exact ⟨D, hDA, le_aleph0_iff_set_countable.2 hD, hxD⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4637
