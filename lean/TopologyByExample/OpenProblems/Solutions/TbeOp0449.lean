/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Agreement
public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Matching
public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Operator
public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Shift

/-!
# Mutual linear embeddings need not imply linear equivalence

A counterexample to the general case of Tkachuk, volume 4, Problem 4.4.6.
The shift and the two asymptotically coupled families are inspired by
P. Koszmider, *A C(K) Banach space which does not have the Schroeder–Bernstein
property*, Studia Mathematica 212 (2012), arXiv:1106.2917. We use the finite
supports available for the pointwise topology, with two rigid graphs over an
interval. The argument makes no metrizability or compactness assertion.

Restricting the alleged isomorphism to each branch at a suitable label gives
two invertible matrices on bounded sequences. The first input branch has an
extra sheet. Padding by zero there leaves an injective operator missing one
dimension of its range. On the other hand the two resulting operators differ
by a compact operator, contrary to the Fredholm alternative.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449


open Sky TbeOp3216 TkachukCpVol4 TopologyByExample.CpLinear

private theorem obstruction {d : Bool → R → R} (T : Rep d offset flat) (S : Rep d flat offset)
    (ht : ∀ f, T.T (S.T f) = f) (hs : ∀ f, S.T (T.T f) = f) (r : R)
    (hsep : Separate T r) (h₁ : Feedback T S r) (h₂ : Feedback S T r) : False := by
  choose P hp using fun b => matrix T b r
  choose Q hq using fun b => matrix S b r
  have hbij (b) : Bijective (P b) :=
    ⟨(matrix_inverse S T hs b r h₂ _ _ (hq b) (hp b)).injective,
      (matrix_inverse T S ht b r h₁ _ _ (hp b) (hq b)).surjective⟩
  let A (b) := (P b).comp (pad b)
  have he (b v n) : A b v n = value T r b v n := hp b (pad b v) n
  apply operator_obstruction (A false) (A true)
  · exact (hbij false).1.comp (injective_pad false)
  · intro h
    refine missed fun v => ?_
    obtain ⟨w,hw⟩ := h (P false v)
    exact ⟨w, (hbij false).1 hw⟩
  · exact (hbij true).comp ⟨injective_pad true, onto⟩
  · intro ε hε
    simpa only [he] using agreement r T hsep ε hε

/-- The general Tychonoff case of the mutual linear embedding problem has a negative answer. -/
theorem not_mutualLEmbeddingImpliesLEquiv : ¬ MutualLEmbeddingImpliesLEquiv := by
  intro h
  obtain ⟨d, hd⟩ := matching
  have hx : HasLEmbedding (Sky d offset) (Sky d flat) :=
    embedding offset flat (fun b => if b then 1 else 0) 1 (by intro b; cases b <;> rfl)
  have hy : HasLEmbedding (Sky d flat) (Sky d offset) :=
    embedding flat offset offset 0 (by intro b; rfl)
  obtain ⟨e,hl⟩ := h _ _ inferInstance inferInstance hx hy
  have hl' : IsLinearCp e.symm := IsLinearCp.symm (e := e.toEquiv) hl
  obtain ⟨a,ha⟩ := has_rows e e.continuous hl
  obtain ⟨c,hc⟩ := has_rows e.symm e.symm.continuous hl'
  let T : Rep d offset flat := ⟨e,a,ha⟩
  let S : Rep d flat offset := ⟨e.symm,c,hc⟩
  obtain ⟨r,hsep,h₁,h₂⟩ := hd offset flat T S
  exact obstruction T S e.apply_symm_apply e.symm_apply_apply r hsep h₁ h₂

end TopologyByExample.OpenProblems.Solutions.TbeOp0449
