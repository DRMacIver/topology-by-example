/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Triangle.Model
public import TopologyByExample.OpenProblems.Resolved.CoverRows.Space

/-!
# Cardinalities of the rows and their labels

A family of ℵ₁ many finite subsets of ω₂ has a bounded union. We also record
how to express a subspace of the small type of rows as a set of labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Triangle

open ZFSet

open CoverRows (Points label label_mem label_surj label_inj line EqOn prm)

open scoped Cardinal

variable {A B X Y : ZFSet.{0}}

/-- The ambient universe. -/
abbrev V₀ : Set ZFSet.{0} := Set.univ

/-- The set of all finite row indices. -/
abbrev rows (X : ZFSet.{0}) := finSubsetsIn V₀ X

/-- Read the labels of points in a subspace. -/
def read (S : Set (Points A)) := ZFSet.sep (fun s ↦ ∃ x ∈ S, label x = s) A

theorem mem_read {S : Set (Points A)} {s : ZFSet.{0}} :
    s ∈ read S ↔ ∃ x ∈ S, label x = s := by
  refine ⟨fun h ↦ (mem_sep.mp h).2, ?_⟩
  rintro ⟨x, hx, rfl⟩
  exact mem_sep.mpr ⟨label_mem x, x, hx, rfl⟩

theorem card_read (S : Set (Points A)) : ZFSet.card (read S) = #S := by
  let f (x : S) : Points (read S) :=
    equivShrink (read S) ⟨label x.val, mem_read.mpr ⟨x.val, x.property, rfl⟩⟩
  have hf (x : S) : label (f x) = label x.val := by simp [label, f]
  have he : Function.Bijective f := by
    constructor
    · intro x y h
      exact Subtype.ext (label_inj ((hf x).symm.trans
        ((congrArg label h).trans (hf y))))
    intro y
    obtain ⟨x, hx, he⟩ := mem_read.mp (label_mem y)
    exact ⟨⟨x, hx⟩, label_inj ((hf _).trans he)⟩
  exact Cardinal.mk_congr (Equiv.ofBijective f he).symm

theorem countable_points (hc : IsCountableIn V₀ A) : Countable (Points A) :=
  Cardinal.mk_le_aleph0_iff.mp (isCountableIn_univ_iff.mp hc)

theorem countable_rows (hc : IsCountableIn V₀ A) : Countable (Points (rows A)) :=
  countable_points (isCountableIn_finSubsetsIn (Set.mem_univ _) hc)

theorem row_count : #(Points (rows (aleph2In V₀))) = Cardinal.aleph 2 := by
  let L := aleph2In V₀
  have hu : HasInjectionIn V₀ (rows L) L := hasInjectionIn_finSubsetsIn
    aleph2In_mem aleph2In_mem (prm V₀).kr.1 (prm V₀).kr.2.1 (hasInjectionIn_refl aleph2In_mem)
  have hl : #(Points L) ≤ #(Points (rows L)) := by
    have h (x : Points L) : ∃ y : Points (rows L), label y = {label x} :=
      label_surj (singleton_mem_finSubsetsIn (Set.mem_univ _) (label_mem x))
    choose f hf using h
    refine Cardinal.mk_le_of_injective (f := f) fun x y he ↦ label_inj ?_
    have h' := (hf x).symm.trans ((congrArg label he).trans (hf y))
    exact mem_singleton.mp (show label x ∈ ({label y} : ZFSet) from
      h' ▸ mem_singleton.mpr rfl)
  exact (le_antisymm (hasInjectionIn_univ_iff.mp hu) hl).trans card_aleph2In_univ

theorem bound_labels (hs : Y ⊆ rows (aleph2In V₀))
    (hc : ZFSet.card Y ≤ Cardinal.aleph 1) :
    ∃ a ∈ aleph2In V₀, ∀ s ∈ Y, s ⊆ a := by
  have hk : HasInjectionIn V₀ Y (aleph1In V₀) :=
    hasInjectionIn_univ_iff.mpr (hc.trans_eq card_aleph1In_univ.symm)
  have he : HasInjectionIn V₀ (sUnion Y) (aleph1In V₀) := by
    refine hasInjectionIn_sUnion_of_aleph1 (Set.mem_univ _) hk fun s h ↦ ?_
    have ht := isCountableIn_of_finite (M := V₀) (Set.mem_univ s)
      (finite_of_mem_finSubsetsIn (Set.mem_univ _) (hs h))
    exact hasInjectionIn_trans (Set.mem_univ _) TransitiveModel.omega_mem aleph1In_mem ht
      (hasInjectionIn_of_subset TransitiveModel.omega_mem omega_subset_aleph1In)
  have hu : sUnion Y ⊆ aleph2In V₀ := by
    intro a ha
    obtain ⟨s, h, he⟩ := mem_sUnion.mp ha
    exact subset_of_mem_finSubsetsIn (Set.mem_univ _) (hs h) he
  obtain ⟨a, ha, hv⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 (Set.mem_univ _) hu he
  exact ⟨a, ha, fun _ h _ ht ↦ hv (mem_sUnion.mpr ⟨_, h, ht⟩)⟩

theorem bound_indices (S : Set (Points (aleph1In V₀))) (hc : S.Countable) :
    ∃ i ∈ aleph1In V₀, ∀ j ∈ S, label j ∈ i := by
  have ht : IsCountableIn V₀ (read S) := isCountableIn_univ_iff.mpr
    ((card_read S).trans_le (Cardinal.mk_le_aleph0_iff.mpr hc.to_subtype))
  obtain ⟨i, hi, he⟩ := exists_bound_lt_of_regular aleph1In_mem (prm V₀).wr (prm V₀).ow
    (Set.mem_univ (read S)) ZFSet.sep_subset ⟨_, (prm V₀).ow, ht⟩
  exact ⟨_, hi, fun j hj ↦ he _ (mem_read.mpr ⟨j, hj, rfl⟩)⟩

end TopologyByExample.Forcing.Triangle
