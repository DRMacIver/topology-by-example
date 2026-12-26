/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.PsiAtoms
public import TopologyByExample.Theorems.BanachCK.BranchSums

/-!
# Operators on Ψ-spaces indexed by a Luzin set on pairs

Let `A` consist of the branches through a Luzin set on pairs of binary
sequences. For every bounded operator on `C₀(PsiSpace A, ℝ)`, all but
countably many branch evaluations are eigenvectors of its adjoint.

Read the weights of the isolated coordinate rows from the atomic dual.
Except on countably many branches, their basic indicators are evaluated
just by the matrix of isolated weights. The Luzin property on pairs then
bounds the number of branch rows with off-diagonal entries.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology
open scoped ZeroAtInfty

namespace TopologyByExample.PsiSpace

open BanachCK BaireBranches

variable {A : Set (Set ℕ)} [T2Space (PsiSpace A)] {j : A → ℕ → Bool}
  (hs : IsLuzinOnPairs (range j)) (hj : Function.Injective j)
  (he : ∀ a : A, branch (binary (j a)) = a.val)
  (T : C₀(PsiSpace A, ℝ) →L[ℝ] C₀(PsiSpace A, ℝ))

include hs hj he in
/-- Only countably many rows have a nonzero off-diagonal branch test. -/
theorem countable_offDiag_branchIndicator :
    {a : A | ∃ b : A, a ≠ b ∧ T (branchIndicator b) (point a) ≠ 0}.Countable := by
  let L (k : ℕ) := (C0.eval (nat k)).comp T
  let w (k : ℕ) := C0.dualEquivL1 _ (L k)
  let M (k n : ℕ) := w k (nat n)
  have hm (k : ℕ) : Summable fun n ↦ |M k n| :=
    (summable_abs_l1 (w k)).comp_injective
      (show Function.Injective (nat : ℕ → PsiSpace A) from fun _ _ h ↦ nat.inj h)
  let bad := ⋃ k, {b : A | w k (point b) ≠ 0}
  have hb : bad.Countable := countable_iUnion fun k ↦
    (C0.countable_support_dual (L k)).preimage
      (show Function.Injective (point : A → PsiSpace A) from fun _ _ h ↦ point.inj h)
  refine hs.countable_offDiag_of_tendsto hj (continuous_binary_matrix hm) hb ?_
    (fun b ↦ countable_branch_support (T (branchIndicator b)))
  intro b hbad a
  have hp : Tendsto (prefixCode (binary (j a))) atTop (atTop ⊓ 𝓟 a.val) :=
    he a ▸ tendsto_prefixCode _
  have ht := (map_continuous (T (branchIndicator b))).continuousAt.tendsto.comp
    ((tendsto_nat_branch a).comp hp)
  refine ht.congr' (Eventually.of_forall fun n ↦ ?_)
  rw [he b]
  exact apply_branchIndicator_of_weight_zero (L (prefixCode (binary (j a)) n)) b
    (by_contra fun h ↦ hbad (mem_iUnion.mpr ⟨_, h⟩))

include hs hj he in
/-- Every operator acts diagonally on the branch values outside a countable set. -/
theorem diagonal_of_luzinOnPairs :
    ∃ C : Set A, C.Countable ∧ ∀ a ∉ C, ∃ c : ℝ,
      ∀ f : C₀(PsiSpace A, ℝ), T f (point a) = c * f (point a) := by
  have ho := countable_offDiag_branchIndicator hs hj he T
  have hn := countable_iUnion fun n ↦ countable_branch_support (T (natSpike n))
  refine ⟨_, ho.union hn, fun a ha ↦ ?_⟩
  let L := (C0.eval (point a)).comp T
  exact ⟨L (branchIndicator a), eq_mul_apply_of_vanishes L a
    (fun n ↦ by_contra fun h ↦ ha (Or.inr (mem_iUnion.mpr ⟨n, h⟩)))
    (fun b h ↦ by_contra fun hz ↦ ha (Or.inl ⟨b, h, hz⟩))⟩

end TopologyByExample.PsiSpace
