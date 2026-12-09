/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0635.SigmaCompact
public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# TBE-OP-0635: Lindelöf scattered subspaces of Eberlein compacta are σ-compact

Tkachuk asked (*Cp-theory in 2022*, Problem 100) whether every Lindelöf scattered subspace of an
Eberlein compact space is σ-compact; Avilés and Krupski quote the same question as Question 4.1
of his 2022 paper in the Houston Journal of Mathematics. They answered it affirmatively: every
Lindelöf scattered subspace of a Σ-product of first-countable spaces is σ-compact (their
Theorem 1.2). Since Eberlein compacta are Corson compact, that is, embed in a Σ-product of real
lines, this gives the answer (their Corollaries 1.3 and 1.4, stated there as answering Tkachuk's
question).

We formalise only the Eberlein case. If `e : X → ℝ^Γ` is an embedding of the compact space `X`
with `{γ | ε ≤ |e x γ|}` finite for every `x` and `ε > 0`, then for each point `p` the sets
`{z | 1/(n+1) < |e z ξ - e p ξ|}` (for `ξ ∈ Γ`, `n ∈ ℕ`) are open `F_σ` sets avoiding `p`, they
cover `X \ {p}`, and each point lies in only countably many of them, since points of `X` have
countable support. These are the sets `U_{ξ,n}` of the proof of Theorem 1.2 of Avilés and Krupski,
and the abstract theorem `isSigmaCompact_of_isLindelof_of_isScatteredSet` (their proof, with the
compact space `X` itself as ambient space) applies. The departures from their presentation (the
induction on Cantor–Bendixson rank organised as a minimal counterexample, Lemma 2.4 used in the
special case where the refinement is the family itself, and a reconstructed proof of Tkachuk's
Lemma 2.3) are described in the module docstrings of `TbeOp0635.SigmaCompact` and
`TbeOp0635.BlockPointFinite`.

The paper of Avilés and Krupski (arXiv version 3) and Tkachuk's survey were read directly;
Tkachuk's 2022 paper and Alster's paper were not.

## References

* V. V. Tkachuk, *Cp-theory in 2022*, Questions Answers Gen. Topology 41 (2023) 75–133,
  Problem 100 (p. 129).
* V. V. Tkachuk, *Lindelöf scattered subspaces of nice σ-products are σ-compact*, Houston J.
  Math. 48 (2022) 171–181, Question 4.1 (not read).
* A. Avilés and M. Krupski, *Every Lindelöf scattered subspace of a Σ-product of real lines is
  σ-compact*, Topology Appl. 363 (2025) 109234 (arXiv:2411.10035), Theorem 1.2 and
  Corollary 1.4.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0635

/-- The support of a point in an Eberlein embedding is countable. -/
theorem countable_ne_zero {Γ : Type} (f : Γ → ℝ)
    (hf : ∀ ε : ℝ, 0 < ε → {γ : Γ | ε ≤ |f γ|}.Finite) : {γ | f γ ≠ 0}.Countable := by
  refine (countable_iUnion fun n : ℕ ↦ (hf (1 / (n + 1)) Nat.one_div_pos_of_nat).countable).mono ?_
  intro γ hγ
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.2 hγ)
  exact mem_iUnion.2 ⟨n, hn.le⟩

/-- In an Eberlein compact space every point has a family as in `IsPointFamily`. -/
theorem exists_isPointFamily_of_eberlein {X Γ : Type} [TopologicalSpace X] (e : X → (Γ → ℝ))
    (he : Topology.IsEmbedding e) (hfin : ∀ (x : X) (ε : ℝ), 0 < ε → {γ : Γ | ε ≤ |e x γ|}.Finite)
    (p : X) : ∃ 𝒰, IsPointFamily p 𝒰 := by
  let d : Γ → X → ℝ := fun ξ z ↦ |e z ξ - e p ξ|
  have hd : ∀ ξ, Continuous (d ξ) := fun ξ ↦
    (((continuous_apply ξ).comp he.continuous).sub continuous_const).abs
  have hdp : ∀ ξ, d ξ p = 0 := fun ξ ↦ by simp [d]
  let f : Γ × ℕ → Set X := fun q ↦ {z | 1 / ((q.2 : ℝ) + 1) < d q.1 z}
  refine ⟨range f, ?_, ?_, ?_⟩
  · rintro _ ⟨⟨ξ, n⟩, rfl⟩
    refine ⟨isOpen_lt continuous_const (hd ξ), fun m ↦ {z | 1 / ((n : ℝ) + 1) +
      1 / ((m : ℝ) + 1) ≤ d ξ z}, fun m ↦ ⟨isClosed_le continuous_const (hd ξ), ?_⟩, ?_⟩
    · simp only [mem_ofPred_eq, hdp, not_le]
      positivity
    · ext z
      simp only [f, mem_ofPred_eq, mem_iUnion]
      constructor
      · intro hz
        obtain ⟨m, hm⟩ := exists_nat_one_div_lt (sub_pos.2 hz)
        exact ⟨m, by linarith⟩
      · rintro ⟨m, hm⟩
        have : (0 : ℝ) < 1 / ((m : ℝ) + 1) := Nat.one_div_pos_of_nat
        linarith
  · ext z
    simp only [mem_sUnion, mem_range, exists_exists_eq_and, mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro ⟨⟨ξ, n⟩, hz⟩ rfl
      have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := Nat.one_div_pos_of_nat
      simp only [f, mem_ofPred_eq, hdp] at hz
      linarith
    · intro hzp
      obtain ⟨ξ, hξ⟩ := Function.ne_iff.1 (he.injective.ne hzp)
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.2 (sub_ne_zero.2 hξ))
      exact ⟨(ξ, n), hn⟩
  · intro x
    have hS : {ξ | e x ξ ≠ e p ξ}.Countable :=
      ((countable_ne_zero _ (hfin x)).union (countable_ne_zero _ (hfin p))).mono fun ξ hξ ↦ by
        by_contra hcon
        simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hcon
        exact hξ (hcon.1.trans hcon.2.symm)
    refine ((hS.prod (countable_univ (α := ℕ))).image f).mono ?_
    rintro _ ⟨⟨⟨ξ, n⟩, rfl⟩, hx⟩
    refine ⟨(ξ, n), ⟨fun h ↦ ?_, mem_univ _⟩, rfl⟩
    have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := Nat.one_div_pos_of_nat
    simp only [f, mem_ofPred_eq, d, h, sub_self, abs_zero] at hx
    linarith

/-- A scattered subspace is a scattered set. -/
theorem isScatteredSet_of_scatteredSpace {X : Type} [TopologicalSpace X] {Y : Set X}
    (hY : ScatteredSpace Y) : IsScatteredSet Y := by
  intro s hsY hne
  by_contra hcon
  push Not at hcon
  obtain ⟨x, hx⟩ := hne
  have hpre : Preperfect (Subtype.val ⁻¹' s : Set Y) := by
    rintro ⟨y, hyY⟩ hys
    rw [accPt_iff_nhds]
    intro U hU
    obtain ⟨u, hu, huU⟩ := mem_nhds_subtype Y ⟨y, hyY⟩ U |>.1 hU
    by_contra hno
    push Not at hno
    refine hcon y hys (interior u) isOpen_interior ?_
    ext z
    simp only [mem_inter_iff, mem_singleton_iff]
    constructor
    · rintro ⟨hzu, hzs⟩
      have := hno ⟨z, hsY hzs⟩ ⟨huU (show z ∈ u from interior_subset hzu), hzs⟩
      exact congrArg Subtype.val this
    · rintro rfl
      exact ⟨mem_interior_iff_mem_nhds.2 hu, hys⟩
  have := hY.eq_empty_of_preperfect _ hpre
  exact (this ▸ (show (⟨x, hsY hx⟩ : Y) ∈ (Subtype.val ⁻¹' s : Set Y) from hx) :
    (⟨x, hsY hx⟩ : Y) ∈ (∅ : Set Y))

/-- **TBE-OP-0635** (Tkachuk, *Cp-theory in 2022*, Problem 100), answered by Avilés and Krupski:
every Lindelöf scattered subspace of an Eberlein compact space is σ-compact. -/
theorem proved : QagtPartQ3.TkachukEberleinCompactLindelofScatteredSubspaceSigmaCompact := by
  intro X _ Y hE hL hS
  obtain ⟨hc, ht2, Γ, e, he, hfin⟩ := hE.out
  rw [← isSigmaCompact_iff_sigmaCompactSpace]
  exact isSigmaCompact_of_isLindelof_of_isScatteredSet
    (exists_isPointFamily_of_eberlein e he hfin) (isLindelof_iff_lindelofSpace.2 hL)
    (isScatteredSet_of_scatteredSpace hS)

end TopologyByExample.OpenProblems.Solutions.TbeOp0635
