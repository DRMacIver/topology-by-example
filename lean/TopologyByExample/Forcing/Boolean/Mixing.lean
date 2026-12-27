/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Order
public import TopologyByExample.Forcing.Boolean.Tukey




/-!
# Disjoint refinements and mixing

A name for a witness may depend on which element of an antichain the
generic meets. The following formulation separates the Boolean algebra
argument from the construction of mixed names in different sorts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u v

namespace BooleanRelation

variable {B : Type u} [CompleteBooleanAlgebra B] {ι : Type v}

/-- Refine a family to disjoint pieces, without changing the union. -/
theorem disjoint_refinement (a : ι → B) :
    ∃ b : ι → B, b ≤ a ∧ Pairwise (fun i j => Disjoint (b i) (b j)) ∧
      (⨆ i, b i) = ⨆ i, a i := by
  obtain ⟨_, _⟩ := exists_wellFoundedLT ι
  let q (i : ι) := ⨆ j, ⨆ _ : j < i, a j
  let b (i : ι) := a i ⊓ (q i)ᶜ
  have hle : b ≤ a := fun _ => inf_le_left
  have hd (i j : ι) (h : i < j) : Disjoint (b i) (b j) := by
    have h' : b i ≤ q j := le_iSup₂_of_le i h (hle i)
    exact h'.disjoint_compl_right.mono_right inf_le_right
  refine ⟨b, hle, fun i j hij => ?_, le_antisymm (iSup_mono hle) (iSup_le fun i => ?_)⟩
  · exact (lt_or_gt_of_ne hij).elim (hd _ _) fun h => (hd _ _ h).symm
  · induction i using WellFoundedLT.induction with
    | ind i ih =>
      have hq : q i ≤ ⨆ j, b j := iSup₂_le fun j hj => ih j hj
      rw [← inf_top_eq (a i), ← sup_compl_eq_top (x := q i), inf_sup_left]
      exact sup_le (inf_le_of_right_le hq) (le_iSup b i)

/-- Different answers on disjoint Boolean regions can be combined into
one answer valid on the respective regions. -/
def Mixes {X Y : Type v} (R : X → Y → B) : Prop :=
  ∀ b : Y → B, Pairwise (fun i j => Disjoint (b i) (b j)) →
    ∃ z, ∀ y x, b y ⊓ R x y ≤ R x z

variable {X Y : Type v} {R : X → Y → B}

/-- Boolean value of the assertion that one answer works on the whole
specified domain. The domain may itself vary with the generic. -/
def bounded (R : X → Y → B) (M : X → B) : B := ⨆ y, ⨅ x, M x ⇨ R x y

/-- A single answer witnesses boundedness throughout the region on which
it holds. -/
theorem Mixes.witness (h : Mixes R) (M : X → B) :
    ∃ y, ∀ x, bounded R M ⊓ M x ≤ R x y := by
  obtain ⟨b, hle, hd, he⟩ := disjoint_refinement (fun c => ⨅ x, M x ⇨ R x c)
  obtain ⟨z, hz⟩ := h b hd
  refine ⟨z, fun x => ?_⟩
  rw [bounded, ← he, iSup_inf_eq]
  refine iSup_le fun c => le_trans ?_ (hz c x)
  exact le_inf inf_le_left (le_himp_iff.mp ((hle c).trans (iInf_le _ x)))

theorem Mixes.bounded_eq_top_iff (h : Mixes R) {M : X → B} :
    bounded R M = ⊤ ↔ ∃ y, ∀ x, M x ≤ R x y := by
  constructor
  · intro ht
    obtain ⟨y, hy⟩ := h.witness M
    exact ⟨y, fun x => by simpa only [ht, top_inf_eq] using hy x⟩
  · rintro ⟨y, hy⟩
    exact top_unique (le_iSup_of_le y (le_iInf fun x => (himp_eq_top_iff.mpr (hy x)).ge))

end BooleanRelation

end TopologyByExample.Forcing
