/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExtremalExtent.Grid

/-!
# Closed discrete subsets of full cardinality

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ExtremalExtent

open Cardinal hiding univ

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Every partition of the family into two parts separates their
closures in the ambient space. -/
def Separates {D : Type*} (x : D → X) : Prop :=
  ∀ A : Set D, Disjoint (closure (x '' A)) (closure (x '' Aᶜ))

/-- The separation hypothesis forces distinct indices to name
distinct points. -/
theorem Separates.injective {D : Type*} {x : D → X} (h : Separates x) : Injective x := by
  intro i j he
  by_contra hn
  apply disjoint_left.mp (h {i}) (subset_closure (mem_image_of_mem _ (mem_singleton i)))
  exact subset_closure ⟨j, Ne.symm hn, he.symm⟩

/-- If each open subspace is meta-Lindelöf, an uncountable family
whose disjoint parts have disjoint closures contains a closed discrete
subset of the same cardinality. -/
theorem thin [T1Space X] (hml : ∀ O : Set X, IsOpen O → MetaLindelofSpace O)
    {D : Type u} {x : D → X} (hx : Separates x) (hd : ℵ₀ < #D) :
    ∃ E ⊆ range x, IsClosed E ∧ IsDiscrete E ∧ #E = #D := by
  let I := (#D).ord.ToType
  have hi : #I = #D := mk_ord_toType _
  have ho : (#I).ord = Ordinal.type ((· < ·) : I → I → Prop) := by
    rw [hi, Ordinal.type_toType]
  obtain ⟨e⟩ : Nonempty ((I × I) ≃ D) :=
    Cardinal.eq.mp (by rw [mk_prod, hi, lift_id, Cardinal.mul_eq_self hd.le])
  let t (i j : I) := x (e (i, j))
  let A (f : I → I) := range (fun i ↦ e (i, f i))
  let U (f : I → I) := (closure (x '' (A f)ᶜ))ᶜ
  have hop (f) : IsOpen (U f) := isClosed_closure.isOpen_compl
  have hcl (f) : closure (range fun i ↦ t i (f i)) ⊆ U f := by
    refine (closure_mono ?_).trans (disjoint_left.mp (hx (A f)))
    rintro _ ⟨i, rfl⟩
    exact mem_image_of_mem _ (mem_range_self i)
  have hrow (f i j) (h : t i j ∈ U f) : j = f i := by
    have ha : e (i, j) ∈ A f := by
      by_contra hh
      exact h (subset_closure (mem_image_of_mem x hh))
    obtain ⟨k, hk⟩ := ha
    obtain ⟨rfl, he⟩ := Prod.mk.inj (e.injective hk)
    exact he.symm
  obtain ⟨f, hc, hdisc⟩ := closed_discrete_graph (hd.trans_eq hi.symm) ho t U hop hcl hrow
    (hml _ (isOpen_iUnion hop))
  have hinj : Injective (fun i ↦ t i (f i)) :=
    fun _ _ he ↦ (Prod.mk.inj (e.injective (hx.injective he))).1
  exact ⟨_, range_subset_iff.mpr fun _ ↦ mem_range_self _, hc, hdisc,
    (mk_range_eq _ hinj).trans hi⟩

end TopologyByExample.ExtremalExtent
