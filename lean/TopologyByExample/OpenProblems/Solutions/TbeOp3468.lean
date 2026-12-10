/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3468.Lower
import TopologyByExample.OpenProblems.Solutions.TbeOp4756.PsiPropertyA

/-!
# TBE-OP-3468: the square of a compactified `Ψ`-space of size `ℵ₁`

We prove `proved : OkunevOnePointCompactificationPsiSquareDegreeThree`, and the stronger
`psi_square_degree_three`: for every family `A ⊆ 𝒫(ℕ)` of size `ℵ₁`, the square of the
one-point compactification of `Ψ(A)` is `LΣ(≤ 3)` and not `LΣ(≤ 2)`.

The family points form a closed discrete subspace before compactification, so that
their cofinite filter tends to the new point. The remaining points are countable.
The graph cover and the two-point obstruction therefore both apply.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology TopologicalSpace Function Cardinal
open TopologyByExample.OpenProblems.Opit2Ch01To17

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3468

private def patch {A : Set (Set ℕ)} : (ℕ ⊕ A) → Set (ℕ ⊕ A)
  | .inl n => {Sum.inl n}
  | .inr a => {Sum.inr a} ∪ {p | ∃ n ∈ a.val, n ∉ (∅ : Finset ℕ) ∧ p = Sum.inl n}

private theorem patch_open {A : Set (Set ℕ)} (q : ℕ ⊕ A) :
    @IsOpen _ (psiTopology A) (patch q) := by
  apply isOpen_generateFrom_of_mem
  cases q with
  | inl n => exact Or.inl ⟨n, rfl⟩
  | inr a => exact Or.inr ⟨a, ∅, rfl⟩

private theorem mem_patch {A : Set (Set ℕ)} (q : ℕ ⊕ A) : q ∈ patch q := by
  cases q <;> simp [patch]

private theorem inr_patch {A : Set (Set ℕ)} {a : A} {q : ℕ ⊕ A} :
    Sum.inr a ∈ patch q ↔ q = Sum.inr a := by
  cases q <;> simp [patch, eq_comm]

private theorem compact_trace {A : Set (Set ℕ)} {C : Set (ℕ ⊕ A)}
    (hc : @IsCompact _ (psiTopology A) C) : (Sum.inr ⁻¹' C : Set A).Finite := by
  let _ := psiTopology A
  obtain ⟨F, hF⟩ := hc.elim_finite_subcover patch patch_open
    (fun x _ => mem_iUnion.2 ⟨x, mem_patch x⟩)
  apply (F.finite_toSet.preimage (f := Sum.inr) Sum.inr_injective.injOn).subset
  intro a ha
  obtain ⟨q, hq, he⟩ := mem_iUnion₂.1 (hF ha)
  change Sum.inr a ∈ F
  exact inr_patch.1 he ▸ hq

private theorem inr_closed {A : Set (Set ℕ)} (a : A) :
    @IsClosed _ (psiTopology A) ({Sum.inr a} : Set (ℕ ⊕ A)) := by
  let _ := psiTopology A
  apply isOpen_compl_iff.1
  apply isOpen_iff_forall_mem_open.2
  intro q hq
  refine ⟨patch q, ?_, patch_open q, mem_patch q⟩
  rintro p hp rfl
  exact hq (inr_patch.1 hp)

/-- For every family of size ℵ₁, the square of its compactified Psi topology has
Lindelöf Σ degree exactly three. In particular this holds for every almost disjoint family. -/
theorem psi_square_degree_three (A : Set (Set ℕ)) (hA : #A = ℵ₁) :
    let t := onePointCompactificationTopology (psiTopology A)
    @IsLSigmaLeFin (Option (ℕ ⊕ A) × Option (ℕ ⊕ A)) (@instTopologicalSpaceProd _ _ t t) 3 ∧
    ¬ @IsLSigmaLeFin (Option (ℕ ⊕ A) × Option (ℕ ⊕ A)) (@instTopologicalSpaceProd _ _ t t) 2 := by
  classical
  let _ := psiTopology A
  let _ := onePointCompactificationTopology (psiTopology A)
  let b (a : A) := some (Sum.inr a : ℕ ⊕ A)
  let d (n : ℕ) := some (Sum.inl n : ℕ ⊕ A)
  have ht : Tendsto b cofinite (𝓝 none) := by
    apply tendsto_nhds_generateFrom_iff.2
    rintro U (⟨V, _, rfl⟩ | ⟨K, hc, _, rfl⟩) hx
    · simp at hx
    · apply mem_cofinite.2
      apply (compact_trace hc).subset
      intro a ha
      by_contra hn
      exact ha (Or.inr ⟨_, hn, rfl⟩)
  have : Uncountable A := aleph0_lt_mk_iff.1 (hA ▸ aleph0_lt_aleph_one)
  refine ⟨square_cover_of_cofinite hA b none ht d ?_, not_square_degree_two b none (by simp [b])
    ?_ ?_⟩
  · rintro (_ | (n | a))
    · exact Or.inl rfl
    · exact Or.inr (Or.inr ⟨n, rfl⟩)
    · exact Or.inr (Or.inl ⟨a, rfl⟩)
  · rintro (_ | q) hq
    · exact (hq rfl).elim
    refine ⟨some '' patch q, isOpen_generateFrom_of_mem (Or.inl ⟨_, patch_open q, rfl⟩),
      ⟨q, mem_patch q, rfl⟩, ?_⟩
    have htq : b ⁻¹' (some '' patch q) ⊆ Sum.inr ⁻¹' ({q} : Set (ℕ ⊕ A)) := by
      rintro a ⟨v, hv, he⟩
      have : v = Sum.inr a := Option.some.inj he
      exact (inr_patch.1 (this ▸ hv)).symm
    exact ((finite_singleton q).preimage Sum.inr_injective.injOn).subset htq
  · intro a
    let U : Set (Option (ℕ ⊕ A)) := {none} ∪ some '' ({Sum.inr a} : Set (ℕ ⊕ A))ᶜ
    exact ⟨U, isOpen_generateFrom_of_mem (Or.inr ⟨_, isCompact_singleton, inr_closed a, rfl⟩),
      Or.inl rfl, by simp [U, b]⟩

/-- An almost disjoint family of size ℵ₁ witnesses the degree-three assertion. -/
theorem proved : OkunevOnePointCompactificationPsiSquareDegreeThree := by
  obtain ⟨A, hA, hc⟩ := TbeOp4756.exists_almostDisjointFamily_mk_eq_aleph_one
  exact ⟨A, ⟨hA.infinite_members, fun _ hx _ hy h => hA.finite_inter hx hy h⟩, hc,
    (psi_square_degree_three A hc).1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3468
