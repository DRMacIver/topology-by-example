/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PerfectSecondCountableProduct

/-!
# Perfectness of countable products from finite initial products

If every finite initial product has G-delta closed sets, then so does the whole
countable product. Each open set is a countable union of inverse images of open
sets in finite initial products. Taking complements reduces the conclusion to
countable intersections of G-delta sets. No normality or separation hypothesis
is used.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

/-- Heath–Michael's finite-initial-product criterion for closed G-delta sets. -/
theorem isGδ_closed_pi_of_finite_initial_products
    (X : ℕ → Type*) [∀ i, TopologicalSpace (X i)]
    (hfin : ∀ n (F : Set (∀ i : Fin n, X i)), IsClosed F → IsGδ F)
    {F : Set (∀ i, X i)} (hF : IsClosed F) : IsGδ F := by
  classical
  let r (n : ℕ) (x : ∀ i, X i) : ∀ i : Fin n, X i := fun i ↦ x i
  have hr (n : ℕ) : Continuous (r n) := continuous_pi fun i ↦ continuous_apply i.val
  let V (n : ℕ) : Set (∀ i : Fin n, X i) :=
    ⋃₀ {W | IsOpen W ∧ r n ⁻¹' W ⊆ Fᶜ}
  have hVo (n : ℕ) : IsOpen (V n) := isOpen_sUnion fun _ hW ↦ hW.1
  have hVU (n : ℕ) : r n ⁻¹' V n ⊆ Fᶜ := by
    intro x hx
    obtain ⟨W, hW, hxW⟩ := mem_sUnion.1 hx
    exact hW.2 hxW
  have hcover : Fᶜ = ⋃ n, r n ⁻¹' V n := by
    apply Subset.antisymm
    · intro x hx
      obtain ⟨J, A, hA, hsub⟩ := isOpen_pi_iff.1 hF.isOpen_compl x hx
      let n := J.sup id + 1
      have hJn (j : ℕ) (hj : j ∈ J) : j < n := by
        have h := Finset.le_sup (f := id) hj
        change j ≤ J.sup id at h
        dsimp [n]
        omega
      let W : Set (∀ i : Fin n, X i) := {y | ∀ i : Fin n, i.val ∈ J → y i ∈ A i.val}
      have hWo : IsOpen W := by
        have he : W = ⋂ i : Fin n, ⋂ (_ : i.val ∈ J),
            (fun y : ∀ i : Fin n, X i ↦ y i) ⁻¹' A i.val := by
          ext y
          simp [W]
        rw [he]
        exact isOpen_iInter_of_finite fun i ↦ isOpen_iInter_of_finite fun hi ↦
          ((hA i.val hi).1).preimage (continuous_apply i)
      have hWU : r n ⁻¹' W ⊆ Fᶜ := by
        intro y hy
        apply hsub
        intro j hj
        exact hy ⟨j, hJn j hj⟩ hj
      exact mem_iUnion.2 ⟨n, mem_sUnion.2 ⟨W, ⟨hWo, hWU⟩,
        fun i hi ↦ (hA i.val hi).2⟩⟩
    · exact iUnion_subset hVU
  have he : F = ⋂ n, r n ⁻¹' (V n)ᶜ := by
    simpa only [compl_compl, compl_iUnion, ← preimage_compl] using congrArg compl hcover
  rw [he]
  exact IsGδ.iInter fun n ↦ (hfin n (V n)ᶜ (hVo n).isClosed_compl).preimage (hr n)

end TopologyByExample
