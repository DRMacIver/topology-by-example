/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Neighborhoods
public import Mathlib.Order.CompleteBooleanAlgebra

/-!
# The complete Boolean algebra of regular open sets

For a topological space `X`, `RegOpen X` is the type of regular open subsets of `X`, the sets `U`
with `interior (closure U) = U`, ordered by inclusion. This file makes it a complete Boolean
algebra. Joins are regularized unions, `⨆ S = int (cl (⋃ S))`; meets are interiors of
intersections (binary meets are intersections); the complement of `U` is the interior of its
set-theoretic complement.

The order of `RegOpen X` is the order of the subtype `{U : Set X // interior (closure U) = U}`
(`RegOpen.subtypeOrderIso` is the identity), which is how the regular open algebra is presented
in the catalogue of open problems.

This is a standard fact, recalled in Xi–Shen–Zhao (arXiv:2608.00408, preprint, §2.3). Mathlib
provides a `BooleanAlgebra` instance on Heyting-regular elements of a Heyting
algebra, but not this complete Boolean algebra on the subtype of sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set

namespace TopologyByExample.OpenProblems.Solutions.ScottBool

variable (X : Type*) [TopologicalSpace X]

/-- The regular open subsets of `X`: the sets equal to the interior of their closure. -/
def RegOpen : Type _ := {U : Set X // interior (closure U) = U}

variable {X}

namespace RegOpen

instance : PartialOrder (RegOpen X) := Subtype.partialOrder _

@[ext]
theorem ext {U V : RegOpen X} (h : U.val = V.val) : U = V := Subtype.ext h

theorem le_def {U V : RegOpen X} : U ≤ V ↔ U.val ⊆ V.val := Iff.rfl

theorem isOpen (U : RegOpen X) : IsOpen U.val := by
  rw [← U.property]; exact isOpen_interior

/-- The interior of the closure of a set is regular open. -/
theorem interior_closure_interior_closure (A : Set X) :
    interior (closure (interior (closure A))) = interior (closure A) := by
  refine subset_antisymm (interior_mono ?_) ?_
  · exact closure_minimal interior_subset isClosed_closure
  · exact isOpen_interior.subset_interior_iff.2 (subset_closure)

/-- The interior of a closed set is regular open. -/
theorem interior_closure_interior_of_isClosed {F : Set X} (hF : IsClosed F) :
    interior (closure (interior F)) = interior F := by
  refine subset_antisymm (interior_mono ?_) ?_
  · exact closure_minimal interior_subset hF
  · exact isOpen_interior.subset_interior_iff.2 subset_closure

/-- The regularization `int (cl A)` of a set `A`. -/
def reg (A : Set X) : RegOpen X := ⟨interior (closure A), interior_closure_interior_closure A⟩

@[simp] theorem reg_val (A : Set X) : (reg A).val = interior (closure A) := rfl

theorem subset_reg {A : Set X} (hA : IsOpen A) : A ⊆ (reg A).val :=
  hA.subset_interior_iff.2 subset_closure

theorem reg_le {A : Set X} {V : RegOpen X} (h : A ⊆ V.val) : reg A ≤ V := by
  change interior (closure A) ⊆ V.val
  rw [← V.property]; exact interior_mono (closure_mono h)

/-- For open `U`, `U ∩ int (cl A) ⊆ int (cl (U ∩ A))`. -/
theorem inter_interior_closure_subset {U : Set X} (hU : IsOpen U) (A : Set X) :
    U ∩ interior (closure A) ⊆ interior (closure (U ∩ A)) := by
  have h : U ∩ interior (closure A) ⊆ closure (U ∩ A) := fun x hx ↦
    IsOpen.inter_closure hU ⟨hx.1, interior_subset hx.2⟩
  exact (hU.inter isOpen_interior).subset_interior_iff.2 h

/-- The intersection of two regular open sets is regular open. -/
theorem inter_regular (U V : RegOpen X) :
    interior (closure (U.val ∩ V.val)) = U.val ∩ V.val := by
  refine subset_antisymm (subset_inter ?_ ?_) ((U.isOpen.inter V.isOpen).subset_interior_iff.2
    subset_closure)
  · conv_rhs => rw [← U.property]
    exact interior_mono (closure_mono inter_subset_left)
  · conv_rhs => rw [← V.property]
    exact interior_mono (closure_mono inter_subset_right)

/-- The interior of an intersection of regular open sets is regular open. -/
theorem interior_sInter_regular (S : Set (RegOpen X)) :
    interior (closure (interior (⋂ U ∈ S, U.val))) = interior (⋂ U ∈ S, U.val) := by
  refine subset_antisymm ?_ (isOpen_interior.subset_interior_iff.2 subset_closure)
  refine isOpen_interior.subset_interior_iff.2 (subset_iInter₂ fun U hU ↦ ?_)
  rw [← U.property]
  exact interior_mono (closure_mono (interior_subset.trans (biInter_subset_of_mem hU)))

/-- The complement of a regular open set `U`: the interior of `Uᶜ`. -/
def compl' (U : RegOpen X) : RegOpen X :=
  ⟨interior U.valᶜ, interior_closure_interior_of_isClosed U.isOpen.isClosed_compl⟩

instance : CompleteBooleanAlgebra (RegOpen X) where
  sup U V := reg (U.val ∪ V.val)
  le_sup_left U V := subset_union_left.trans (subset_reg (U.isOpen.union V.isOpen))
  le_sup_right U V := subset_union_right.trans (subset_reg (U.isOpen.union V.isOpen))
  sup_le U V W hU hV := reg_le (union_subset hU hV)
  inf U V := ⟨U.val ∩ V.val, inter_regular U V⟩
  inf_le_left U V := inter_subset_left
  inf_le_right U V := inter_subset_right
  le_inf U V W hV hW := subset_inter hV hW
  le_sup_inf U V W := by
    -- distributivity: `(U ⊔ V) ⊓ (U ⊔ W) ≤ U ⊔ (V ⊓ W)`
    change interior (closure (U.val ∪ V.val)) ∩ interior (closure (U.val ∪ W.val)) ⊆
      interior (closure (U.val ∪ V.val ∩ W.val))
    have h1 := inter_interior_closure_subset (isOpen_interior (s := closure (U.val ∪ V.val)))
      (U.val ∪ W.val)
    refine h1.trans (interior_mono ?_)
    refine closure_minimal ?_ isClosed_closure
    rintro x ⟨hx1, hx2 | hx2⟩
    · exact subset_closure (Or.inl hx2)
    · -- `x ∈ int (cl (U ∪ V)) ∩ W`
      have hW : IsOpen W.val := W.isOpen
      have h2 : W.val ∩ closure (U.val ∪ V.val) ⊆ closure (W.val ∩ (U.val ∪ V.val)) :=
        IsOpen.inter_closure hW
      have h3 : closure (W.val ∩ (U.val ∪ V.val)) ⊆ closure (U.val ∪ V.val ∩ W.val) :=
        closure_mono (by
          rintro y ⟨hyW, hyU | hyV⟩
          · exact Or.inl hyU
          · exact Or.inr ⟨hyV, hyW⟩)
      exact h3 (h2 ⟨hx2, interior_subset hx1⟩)
  sSup S := reg (⋃ U ∈ S, U.val)
  isLUB_sSup S := ⟨fun U hU ↦ (subset_biUnion_of_mem (u := fun V : RegOpen X ↦ V.val) hU).trans
      (subset_reg (isOpen_biUnion fun V _ ↦ V.isOpen)),
    fun W h ↦ reg_le (iUnion₂_subset h)⟩
  sInf S := ⟨interior (⋂ U ∈ S, U.val), interior_sInter_regular S⟩
  isGLB_sInf S := ⟨fun U hU ↦ interior_subset.trans (biInter_subset_of_mem hU),
    fun W h ↦ W.isOpen.subset_interior_iff.2 (subset_iInter₂ h)⟩
  top := ⟨univ, by simp⟩
  bot := ⟨∅, by simp⟩
  le_top U := subset_univ _
  bot_le U := empty_subset _
  compl := compl'
  inf_compl_le_bot U := by
    change U.val ∩ interior U.valᶜ ⊆ ∅
    rintro x ⟨hx, hx'⟩
    exact interior_subset hx' hx
  top_le_sup_compl U := by
    change univ ⊆ interior (closure (U.val ∪ interior U.valᶜ))
    have : closure (U.val ∪ interior U.valᶜ) = univ := by
      refine eq_univ_of_forall fun x ↦ ?_
      rw [closure_union]
      by_cases hx : x ∈ closure U.val
      · exact Or.inl hx
      · refine Or.inr (subset_closure ?_)
        rw [← compl_compl (interior U.valᶜ), ← closure_compl, compl_compl]
        exact hx
    rw [this, interior_univ]

@[simp] theorem val_inf (U V : RegOpen X) : (U ⊓ V).val = U.val ∩ V.val := rfl

@[simp] theorem val_sup (U V : RegOpen X) :
    (U ⊔ V).val = interior (closure (U.val ∪ V.val)) := rfl

@[simp] theorem val_compl (U : RegOpen X) : Uᶜ.val = interior U.valᶜ := rfl

@[simp] theorem val_bot : (⊥ : RegOpen X).val = ∅ := rfl

@[simp] theorem val_top : (⊤ : RegOpen X).val = univ := rfl

theorem val_sSup (S : Set (RegOpen X)) :
    (sSup S).val = interior (closure (⋃ U ∈ S, U.val)) := rfl

theorem val_sInf (S : Set (RegOpen X)) : (sInf S).val = interior (⋂ U ∈ S, U.val) := rfl

theorem eq_bot_iff' {U : RegOpen X} : U = ⊥ ↔ U.val = ∅ :=
  ⟨fun h ↦ h ▸ rfl, fun h ↦ ext h⟩

/-- The identity order isomorphism between the subtype of regular open sets (with its subtype
order) and `RegOpen X`. -/
def subtypeOrderIso : {U : Set X // interior (closure U) = U} ≃o RegOpen X where
  toEquiv := Equiv.refl _
  map_rel_iff' := Iff.rfl

end RegOpen

end TopologyByExample.OpenProblems.Solutions.ScottBool
