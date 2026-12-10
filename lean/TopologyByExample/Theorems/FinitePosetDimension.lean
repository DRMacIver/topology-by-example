/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Theorems.FiniteT0
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Covering dimension in the upper set topology

The principal upper sets of the minimal elements form a canonical cover. For any open
cover, assigning each minimal element to one original member gives a shrinking with order
bounded by that of the canonical cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set Topology

variable {α : Type*} [PartialOrder α] [Finite α]

/-- The set of minimal elements below a given point. -/
def minimalBelow (x : α) : Set α := {a | IsMin a ∧ a ≤ x}

private theorem exists_minimalBelow (x : α) : (minimalBelow x).Nonempty := by
  obtain ⟨a, hax, ha⟩ := exists_minimal_le_of_wellFoundedLT (fun _ : α ↦ True) x trivial
  exact ⟨a, fun _ hb ↦ ha.2 trivial hb, hax⟩

variable [TopologicalSpace α] [Topology.IsUpperSet α]

omit [Finite α] in
private theorem open_Ici (a : α) : IsOpen (Ici a) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici a)

/-- The covering dimension bound is the pointwise multiplicity bound of the principal
open sets of the minimal elements. -/
theorem coveringDimLe_iff (n : ℕ) :
    CoveringDimLe α n ↔ ∀ x : α, (minimalBelow x).ncard ≤ n + 1 := by
  classical
  let M := {a : α // IsMin a}
  constructor
  · intro h x
    let : Fintype M := Fintype.ofFinite M
    let e : M ≃ Fin (Fintype.card M) := Fintype.equivFin M
    let U (i : Fin (Fintype.card M)) : Set α := Ici (e.symm i).val
    have hUc : (⋃ i, U i) = univ := by
      apply eq_univ_of_forall
      intro y
      obtain ⟨a, ha, hay⟩ := exists_minimalBelow y
      exact mem_iUnion.mpr ⟨e ⟨a, ha⟩, by simpa [U] using hay⟩
    obtain ⟨V, hVo, hVU, hVc, hVn⟩ := h _ U (fun i ↦ open_Ici (e.symm i).val) hUc
    have min_mem_V (a : M) : a.val ∈ V (e a) := by
      obtain ⟨i, hi⟩ : ∃ i, a.val ∈ V i := mem_iUnion.mp (by simp [hVc])
      have hle : (e.symm i).val ≤ a.val := hVU i hi
      have heq : e.symm i = a := Subtype.ext (hle.antisymm (a.property hle))
      have hei : i = e a := by rw [← heq, e.apply_symm_apply]
      rwa [← hei]
    let f (a : minimalBelow x) : {i | x ∈ V i} :=
      ⟨e ⟨a.val, a.property.1⟩,
        Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (hVo _) a.property.2 (min_mem_V _)⟩
    have hf : Function.Injective f := by
      intro a b hab
      have hab' : (⟨a.val, a.property.1⟩ : M) = ⟨b.val, b.property.1⟩ :=
        e.injective (congrArg Subtype.val hab)
      exact Subtype.ext (congrArg (fun c : M ↦ c.val) hab')
    exact (Nat.card_le_card_of_injective f hf).trans (hVn x)
  · intro h m U hUo hUc
    have hchoose (a : M) : ∃ i, a.val ∈ U i := mem_iUnion.mp (by simp [hUc])
    choose idx hidx using hchoose
    let V (i : Fin m) : Set α := {x | ∃ a : M, idx a = i ∧ a.val ≤ x}
    refine ⟨V, ?_, ?_, ?_, ?_⟩
    · intro i
      exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun _ _ hxy ⟨a, ha, hax⟩ ↦
        ⟨a, ha, hax.trans hxy⟩
    · rintro i x ⟨a, rfl, hax⟩
      exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (hUo _) hax (hidx a)
    · apply eq_univ_of_forall
      intro x
      obtain ⟨a, ha, hax⟩ := exists_minimalBelow x
      exact mem_iUnion.mpr ⟨idx ⟨a, ha⟩, ⟨⟨a, ha⟩, rfl, hax⟩⟩
    · intro x
      let f (a : minimalBelow x) := idx ⟨a.val, a.property.1⟩
      have hsub : {i | x ∈ V i} ⊆ Set.range f := by
        rintro i ⟨a, hai, hax⟩
        exact ⟨⟨a.val, a.property, hax⟩, hai⟩
      exact (ncard_le_ncard hsub).trans
        ((by simpa only [image_univ, ncard_univ, Nat.card_coe_set_eq] using
          ncard_image_le (f := f) (s := univ) : (Set.range f).ncard ≤ (minimalBelow x).ncard).trans
          (h x))

/-- Covering dimension at most one means that at most two minimal elements lie below
any point. -/
theorem dimAtMostOneSpace_iff :
    DimAtMostOneSpace α ↔ ∀ x : α, (minimalBelow x).ncard ≤ 2 :=
  ⟨fun h ↦ (coveringDimLe_iff 1).mp h.out, fun h ↦ ⟨(coveringDimLe_iff 1).mpr h⟩⟩

/-- Normality is precisely the dimension-zero covering condition in a finite upper set topology. -/
theorem normalSpace_iff_coveringDimLe_zero : NormalSpace α ↔ CoveringDimLe α 0 := by
  rw [FiniteT0.normalSpace_iff_unique_minimum_below, coveringDimLe_iff]
  simp only [zero_add, ncard_le_one_iff_subsingleton]
  constructor
  · exact fun h x a ha b hb ↦ h x a b ha.1 hb.1 ha.2 hb.2
  · exact fun h x a b ha hb hax hbx ↦ h x ⟨ha, hax⟩ ⟨hb, hbx⟩

end TopologyByExample.FinitePoset
