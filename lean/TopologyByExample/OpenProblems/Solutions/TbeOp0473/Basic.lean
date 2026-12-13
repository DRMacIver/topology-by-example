/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0326.Group.Petals

/-!
# Independent linear tests on rows of a Boolean group

We use the finite-support group of TbeOp0326. A column imposes a separate linear constraint
at each earlier row. The neighborhood basis and separation proof adapt the corresponding
constructions of TbeOp0326.Group.Basic by Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0473

open Set Topology MooreLSpace TbeOp0326

/-- One prescribed color per row on arbitrarily high blocks of distinct ordinals. -/
def RowConstant {D : Type} (d : Ω → ℕ) (c : Ω → Ω → D) : Prop :=
  (∀ n : ℕ, ∀ γ : Ω, ∃ α, γ < α ∧ n ≤ d α) ∧
    ∀ (k l : ℕ), 0 < k → 0 < l →
      ∀ (A : Set (Fin k → Ω)) (B : Set (Fin l → Ω)),
      (∀ γ, ∃ a ∈ A, ∀ i, γ < a i) → (∀ γ, ∃ b ∈ B, ∀ j, γ < b j) →
      (∀ a ∈ A, Function.Injective a) → (∀ b ∈ B, Function.Injective b) →
      (∀ a ∈ A, ∀ i, l ≤ d (a i)) →
      ∀ M : Fin k → D, ∃ a ∈ A, ∃ b ∈ B, (∀ i j, a i < b j) ∧
        ∀ i j, c (a i) (b j) = M i

/-- There are countably many different columns below each fixed countable ordinal. -/
def CountableColumns {D : Type} (c : Ω → Ω → D) : Prop :=
  ∀ δ : Ω, (range (fun β ↦ fun α : Iio δ ↦ c α β)).Countable

variable (d : Ω → ℕ) (c : Ω → Ω → Color)

/-- Basic subgroups of the degree and test topology. -/
def rowKernel (n : ℕ) (F : Finset Ω) : AddSubgroup Rows where
  carrier := {x | (∀ α ∈ x.support, n ≤ d α) ∧ ∀ β ∈ F, ∀ α, dot (weight c α β) (x α) = 0}
  zero_mem' := by simp
  add_mem' := by
    intro x y hx hy
    constructor
    · intro α hα
      rcases Finset.mem_union.mp (Finsupp.support_add hα) with h | h
      · exact hx.1 α h
      · exact hy.1 α h
    · intro β hβ α
      rw [Finsupp.add_apply, map_add, hx.2 β hβ α, hy.2 β hβ α, zero_add]
  neg_mem' := by
    intro x hx
    constructor
    · simpa only [Finsupp.support_neg] using hx.1
    · intro β hβ α
      rw [Finsupp.neg_apply, map_neg, hx.2 β hβ α, neg_zero]

theorem rowKernel_le {n m : ℕ} {E F : Finset Ω} (hm : n ≤ m) (hF : E ⊆ F) :
    rowKernel d c m F ≤ rowKernel d c n E :=
  fun _ hx ↦ ⟨fun α hα ↦ hm.trans (hx.1 α hα), fun β hβ ↦ hx.2 β (hF hβ)⟩

/-- The filter basis consisting of all the basic subgroups. -/
@[instance_reducible] def kernelBasis : AddGroupFilterBasis Rows := by
  refine addGroupFilterBasisOfComm
    {U | ∃ n F, U = (rowKernel d c n F : Set Rows)}
    ⟨_, 0, ∅, rfl⟩ ?_ ?_ ?_ ?_
  · rintro _ _ ⟨n, E, rfl⟩ ⟨m, F, rfl⟩
    refine ⟨_, ⟨max n m, E ∪ F, rfl⟩, fun x hx ↦ ⟨?_, ?_⟩⟩
    · exact rowKernel_le d c (le_max_left _ _) Finset.subset_union_left hx
    · exact rowKernel_le d c (le_max_right _ _) Finset.subset_union_right hx
  · rintro _ ⟨n, F, rfl⟩
    exact (rowKernel d c n F).zero_mem
  · rintro _ ⟨n, F, rfl⟩
    refine ⟨_, ⟨n, F, rfl⟩, ?_⟩
    rintro _ ⟨x, hx, y, hy, rfl⟩
    exact (rowKernel d c n F).add_mem hx hy
  · rintro _ ⟨n, F, rfl⟩
    exact ⟨_, ⟨n, F, rfl⟩, fun _ hx ↦ (rowKernel d c n F).neg_mem hx⟩

theorem kernelBasis_t2 : @T2Space Rows (kernelBasis d c).topology := by
  let := (kernelBasis d c).topology
  refine ((kernelBasis d c).t2Space_iff_sInter_subset rfl).mpr ?_
  intro x hx
  change x = 0
  apply Finsupp.ext
  intro α
  have h : x ∈ rowKernel d c (d α + 1) ∅ :=
    mem_sInter.mp hx _ ⟨d α + 1, ∅, rfl⟩
  exact Finsupp.notMem_support_iff.mp (fun hα ↦ Nat.not_succ_le_self _ (h.1 α hα))

theorem zero_mem_closure_kernel (A : Set Rows) :
    letI := (kernelBasis d c).topology
    (0 : Rows) ∈ closure A ↔ ∀ n F, ∃ x ∈ A, x ∈ rowKernel d c n F := by
  let := (kernelBasis d c).topology
  rw [mem_closure_iff_frequently, (kernelBasis d c).nhds_zero_hasBasis.frequently_iff]
  constructor
  · intro h n F
    obtain ⟨x, hx, hA⟩ := h _ ⟨n, F, rfl⟩
    exact ⟨x, hA, hx⟩
  · rintro h _ ⟨n, F, rfl⟩
    obtain ⟨x, hA, hx⟩ := h n F
    exact ⟨x, hx, hA⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0473
