/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.DimTools.Basic

/-!
# Separating closed sets by open sets whose frontiers avoid a zero-dimensional set

In a completely normal space `X`, let `Z ⊆ X` be a Lindelöf zero-dimensional subspace. Any two
disjoint closed sets `A`, `B` can be separated by an open set `V ⊇ A` whose closure misses `B` and
whose frontier misses `Z` (`exists_open_frontier_disjoint`). In the formalization of
M. G. Charalambous, *Resolving a question of Arkhangel'skiĭ's*, Fund. Math. 192 (2006) 67–76,
this lemma and its consequences below stand in for the Urysohn inequality and the countable sum
theorem, which the paper quotes from Engelking without proof. The argument is a standard one of
dimension theory, reconstructed here in our own words.

Consequences:

* `largeInductiveDimLe_succ_of_closed_disjoint`: if every closed set missing `Z` has `Ind ≤ n`,
  then `Ind X ≤ n + 1`;
* `smallInductiveDimLe_of_largeInductiveDimLe`: in a `T₁` space `ind ≤ Ind` (for the bounds
  as defined here only `T₁` is needed).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

universe u w

variable {X : Type u} [TopologicalSpace X]

/-- In a completely normal space, two separated sets have disjoint open neighbourhoods. -/
theorem exists_disjoint_open_of_separated [CompletelyNormalSpace X] {S T : Set X}
    (h₁ : Disjoint (closure S) T) (h₂ : Disjoint S (closure T)) :
    ∃ G H : Set X, IsOpen G ∧ IsOpen H ∧ S ⊆ G ∧ T ⊆ H ∧ Disjoint G H :=
  separatedNhds_iff_disjoint.2 (completely_normal h₁ h₂) |> fun ⟨G, H, hG, hH, hSG, hTH, hGH⟩ ↦
    ⟨G, H, hG, hH, hSG, hTH, hGH⟩

/-- **Separation lemma.** In a completely normal space, let `Z` be a Lindelöf zero-dimensional
subspace and `A`, `B` disjoint closed sets. There is an open `V ⊇ A` whose closure misses `B`
and whose frontier misses `Z`. -/
theorem exists_open_frontier_disjoint [CompletelyNormalSpace X] {Z A B : Set X}
    [ZeroDimensionalSpace Z] [LindelofSpace Z] (hA : IsClosed A) (hB : IsClosed B)
    (hAB : Disjoint A B) :
    ∃ V : Set X, IsOpen V ∧ A ⊆ V ∧ Disjoint (closure V) B ∧ Disjoint (frontier V) Z := by
  obtain ⟨U₀, W₀, hU₀, hW₀, hAU₀, hBW₀, hUW₀⟩ := normal_separation hA hB hAB
  obtain ⟨U₁, hU₁, hAU₁, hU₁c⟩ := normal_exists_closure_subset hA hU₀ hAU₀
  obtain ⟨W₁, hW₁, hBW₁, hW₁c⟩ := normal_exists_closure_subset hB hW₀ hBW₀
  have hcl : Disjoint (closure U₁) (closure W₁) := hUW₀.mono hU₁c hW₁c
  -- a clopen partition of `Z` separating its traces on the two closures
  obtain ⟨C, hC, hUC, hCW⟩ := (largeInductiveDimLe_zero_iff.1
    (largeInductiveDimLe_zero_of_lindelof (X := Z)))
    (Subtype.val ⁻¹' closure U₁) (Subtype.val ⁻¹' closure W₁)
    (isClosed_closure.preimage continuous_subtypeVal)
    (isClosed_closure.preimage continuous_subtypeVal) (hcl.preimage _)
  set C' : Set X := Subtype.val '' C with hC'
  set D' : Set X := Subtype.val '' Cᶜ with hD'
  have hC'Z : C' ⊆ Z := by rintro _ ⟨z, _, rfl⟩; exact z.property
  have hD'Z : D' ⊆ Z := by rintro _ ⟨z, _, rfl⟩; exact z.property
  have hZCD : Z ⊆ C' ∪ D' := by
    intro x hx
    by_cases hxC : (⟨x, hx⟩ : Z) ∈ C
    · exact Or.inl ⟨_, hxC, rfl⟩
    · exact Or.inr ⟨_, hxC, rfl⟩
  have hCD : Disjoint C' D' := disjoint_image_of_injective Subtype.val_injective
    disjoint_compl_right
  -- the closure of `C'` meets `Z` only in `C'`, and likewise for `D'`
  have hclC : closure C' ∩ Z ⊆ C' := by
    rintro x ⟨hx, hxZ⟩
    have : (⟨x, hxZ⟩ : Z) ∈ closure C := by
      rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
      exact hx
    rw [hC.1.closure_eq] at this
    exact ⟨_, this, rfl⟩
  have hclD : closure D' ∩ Z ⊆ D' := by
    rintro x ⟨hx, hxZ⟩
    have : (⟨x, hxZ⟩ : Z) ∈ closure Cᶜ := by
      rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
      exact hx
    rw [hC.compl.1.closure_eq] at this
    exact ⟨_, this, rfl⟩
  -- `closure U₁` misses `D'`, `closure W₁` misses `C'`
  have hUD : Disjoint (closure U₁) D' := by
    refine disjoint_left.2 fun x hx ⟨z, hz, hzx⟩ ↦ hz (hUC ?_)
    change z.val ∈ closure U₁
    rw [hzx]; exact hx
  have hWC : Disjoint (closure W₁) C' := by
    refine disjoint_left.2 fun x hx ⟨z, hz, hzx⟩ ↦ disjoint_left.1 hCW hz ?_
    change z.val ∈ closure W₁
    rw [hzx]; exact hx
  -- `closure C'` misses `W₁` and `closure D'` misses `U₁` (these are open)
  have hCW₁ : Disjoint (closure C') W₁ :=
    (hWC.symm.mono_right subset_closure).closure_left hW₁
  have hDU₁ : Disjoint (closure D') U₁ :=
    (hUD.symm.mono_right subset_closure).closure_left hU₁
  have hsep₁ : Disjoint (closure (U₁ ∪ C')) (W₁ ∪ D') := by
    rw [closure_union, disjoint_union_left, disjoint_union_right, disjoint_union_right]
    refine ⟨⟨hcl.mono_right subset_closure, hUD⟩, hCW₁, ?_⟩
    refine disjoint_left.2 fun x hx hxD ↦ disjoint_left.1 hCD (hclC ⟨hx, hD'Z hxD⟩) hxD
  have hsep₂ : Disjoint (U₁ ∪ C') (closure (W₁ ∪ D')) := by
    rw [closure_union, disjoint_union_left, disjoint_union_right, disjoint_union_right]
    refine ⟨⟨hcl.mono_left subset_closure, hDU₁.symm⟩, hWC.symm, ?_⟩
    refine disjoint_left.2 fun x hxC hx ↦ disjoint_left.1 hCD hxC (hclD ⟨hx, hC'Z hxC⟩)
  obtain ⟨G, H, hG, hH, hSG, hTH, hGH⟩ := exists_disjoint_open_of_separated hsep₁ hsep₂
  have hclGH : Disjoint (closure G) H := hGH.closure_left hH
  refine ⟨G, hG, fun x hx ↦ hSG (Or.inl (hAU₁ hx)), ?_, ?_⟩
  · exact hclGH.mono_right fun x hx ↦ hTH (Or.inl (hBW₁ hx))
  · refine disjoint_left.2 fun x hfr hxZ ↦ ?_
    rw [hG.frontier_eq] at hfr
    rcases hZCD hxZ with hxC | hxD
    · exact hfr.2 (hSG (Or.inr hxC))
    · exact disjoint_left.1 hclGH hfr.1 (hTH (Or.inr hxD))

/-- **Inductive step.** In a completely normal space, if `Z` is a Lindelöf zero-dimensional
subspace and every closed set disjoint from `Z` has `Ind ≤ n`, then `Ind X ≤ n + 1`. -/
theorem largeInductiveDimLe_succ_of_closed_disjoint [CompletelyNormalSpace X] {n : ℕ}
    (Z : Set X) [ZeroDimensionalSpace Z] [LindelofSpace Z]
    (h : ∀ F : Set X, IsClosed F → Disjoint F Z → LargeInductiveDimLe n F) :
    LargeInductiveDimLe (n + 1) X := by
  intro F U hF hU hFU
  obtain ⟨V, hV, hFV, hVB, hVZ⟩ := exists_open_frontier_disjoint (Z := Z) hF hU.isClosed_compl
    (subset_compl_iff_disjoint_right.1 (by rwa [compl_compl]))
  refine ⟨V, hV, hFV, fun x hx ↦ ?_, h _ isClosed_frontier hVZ⟩
  by_contra hxU
  exact disjoint_left.1 hVB (subset_closure hx) hxU

/-- In a `T₁` space, `Ind ≤ n` implies `ind ≤ n`. -/
theorem smallInductiveDimLe_of_largeInductiveDimLe {n : ℕ} {Y : Type w} [TopologicalSpace Y]
    [T1Space Y] (h : LargeInductiveDimLe n Y) : SmallInductiveDimLe n Y := by
  induction n generalizing Y with
  | zero =>
    intro x U hU hx
    obtain ⟨V, hV, hxV, hVU, hfr⟩ := h {x} U isClosed_singleton hU (singleton_subset_iff.2 hx)
    exact ⟨V, hV, hxV rfl, hVU, hfr⟩
  | succ n ih =>
    intro x U hU hx
    obtain ⟨V, hV, hxV, hVU, hfr⟩ := h {x} U isClosed_singleton hU (singleton_subset_iff.2 hx)
    exact ⟨V, hV, hxV rfl, hVU, ih hfr⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1242
