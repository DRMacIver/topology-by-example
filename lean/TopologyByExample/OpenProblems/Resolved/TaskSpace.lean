/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Separation.Regular
import TopologyByExample.OpenProblems.Resolved.TaskFamily

/-!
# A compactification of the natural numbers which spoils the partial shifts

The family of sets of `TaskFamily` defines a zero-dimensional compactification `X` of the
natural numbers. Let `n i` be a sequence of natural numbers and let `W i` be a sequence of disjoint
clopen sets in `X` which miss all `n i`. Then there are a set `B` of indices and a clopen set `E`
which has the same natural numbers as the union of the sets `W i`, `i ∈ B`, such that every clopen
set which contains all `n i` with `i ∈ B` contains another point `n j`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Function

namespace TopologyByExample.OpenProblems.Resolved.FewOperators

section Trace

variable {J : Type} {K : Set (J → Bool)}

/-- Clopen sets in a compact subspace of a Cantor cube depend on finitely many coordinates. -/
private theorem exists_coords (hK : IsCompact K) {W : Set K} (hW : IsClopen W) :
    ∃ S : Finset J, ∀ x y : K, (∀ s ∈ S, x.val s = y.val s) → x ∈ W → y ∈ W := by
  classical
  have : CompactSpace K := isCompact_iff_compactSpace.1 hK
  have h1 (x : W) : ∃ S : Finset J, ∀ y : K, (∀ s ∈ S, x.val.val s = y.val s) → y ∈ W := by
    obtain ⟨U, hU, hUW⟩ := isOpen_induced_iff.1 hW.isOpen
    have hx : x.val ∈ Subtype.val ⁻¹' U := hUW.symm ▸ x.property
    obtain ⟨S, u, hu, hS⟩ := isOpen_pi_iff.1 hU x.val.val hx
    refine ⟨S, fun y hy ↦ ?_⟩
    rw [← hUW]
    exact hS fun s hs ↦ hy s hs ▸ (hu s hs).2
  choose S hS using h1
  obtain ⟨t, ht⟩ := hW.isClosed.isCompact.elim_finite_subcover
    (fun x : W ↦ {y : K | ∀ s ∈ S x, x.val.val s = y.val s}) (fun x ↦ by
      simp only [ofPred_forall]
      refine isOpen_biInter_finset fun s _ ↦ ?_
      have hs : Continuous fun y : K ↦ y.val s :=
        (continuous_apply s).comp continuous_subtypeVal
      exact (isOpen_discrete {b | x.val.val s = b}).preimage hs) fun x hx ↦
        mem_iUnion.2 ⟨⟨x, hx⟩, fun _ _ ↦ rfl⟩
  refine ⟨t.biUnion S, fun x y hxy hx ↦ ?_⟩
  obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.1 (ht hx)
  exact hS z y fun s hs ↦ (hxz s hs).trans (hxy s (Finset.mem_biUnion.2 ⟨z, hz, hs⟩))

end Trace

/-- The compactification. -/
theorem exists_space : ∃ (X : Type) (_ : TopologicalSpace X) (_ : CompactSpace X) (_ : T2Space X)
    (_ : TotallyDisconnectedSpace X) (ι : ℕ → X), Injective ι ∧ DenseRange ι ∧
      ∀ (n : ℕ → ℕ) (W : ℕ → Set X), (∀ i j, ι (n i) ∉ W j) → Pairwise (Disjoint on W) →
        (∀ i, IsClopen (W i)) → ∃ (B : Set ℕ) (E : Set X), IsClopen E ∧
          (∀ k, ι k ∈ E ↔ ∃ i ∈ B, ι k ∈ W i) ∧
          ∀ V, IsClopen V → (∀ i ∈ B, ι (n i) ∈ V) → ∃ j ∉ B, ι (n j) ∈ V := by
  classical
  obtain ⟨E, hE⟩ := exists_family
  let e (n : ℕ) (s : ℕ ⊕ Step) : Bool := decide (n ∈ col E s)
  let K : Set (ℕ ⊕ Step → Bool) := closure (range e)
  have hK : IsCompact K := isClosed_closure.isCompact
  let ι (n : ℕ) : K := ⟨e n, subset_closure ⟨n, rfl⟩⟩
  have hι : DenseRange ι := by
    intro x
    rw [closure_subtype, ← range_comp]
    exact x.property
  refine ⟨K, inferInstance, isCompact_iff_compactSpace.1 hK, inferInstance, inferInstance, ι,
    fun p q hpq ↦ ?_, hι, fun n W h1 h2 h3 ↦ ?_⟩
  · have h1 := congrFun (congrArg Subtype.val hpq) (.inl q)
    have h2 : q ∈ col E (.inl q) := rfl
    have h3 : decide (p ∈ col E (.inl q)) = decide (q ∈ col E (.inl q)) := h1
    rw [decide_eq_decide] at h3
    exact h3.2 h2
  · have hdet {V : Set K} (hV : IsClopen V) : ∃ S, ∀ p q, Agree E S p q → ι p ∈ V → ι q ∈ V := by
      obtain ⟨S, hS⟩ := exists_coords hK hV
      exact ⟨S, fun p q hpq ↦ hS _ _ fun s hs ↦ decide_eq_decide.2 (hpq s hs)⟩
    obtain ⟨B, a, hB, hsep⟩ := hE n (fun i ↦ ι ⁻¹' W i) h1
      (fun i j hij ↦ (h2 hij).preimage ι) fun i ↦ hdet (h3 i)
    refine ⟨B, {x | x.val (.inr a) = true}, ?_, fun k ↦ ?_, fun V hV hVB ↦ ?_⟩
    · exact (isClopen_discrete {true}).preimage
        ((continuous_apply (Sum.inr a)).comp continuous_subtypeVal)
    · change decide (k ∈ E a) = true ↔ _
      rw [decide_eq_true_iff, hB]
      simp
    · obtain ⟨S, hS⟩ := hdet hV
      obtain ⟨i, hi, j, hj, hij⟩ := hsep S
      exact ⟨j, hj, hS _ _ hij (hVB i hi)⟩

end TopologyByExample.OpenProblems.Resolved.FewOperators

end
