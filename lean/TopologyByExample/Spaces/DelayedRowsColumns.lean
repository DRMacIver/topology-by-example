/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DelayedRowsPowers

/-!
# Countable joint supports and missing bits

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.DelayedRows

open Tsaban DiamondRows

namespace Construction

variable {C : Construction} {X : Type}

/-- Columns used on a given part of the domain. -/
def columns (f : X → C.Space) (U : Set X) : Set Ω := ⋃ x ∈ U, support (f x).val

theorem columns_countable (f : X → C.Space) {U : Set X} (h : U.Countable) :
    (columns f U).Countable := by
  apply h.biUnion
  intro x _
  obtain ⟨i, hi⟩ := (f x).property
  rw [← hi]
  exact C.toRun.small i

/-- All but countably many columns take both values on any image that
uses uncountably many columns. -/
theorem missing {f : X → C.Space} {U : Set X} (hu : ¬ (columns f U).Countable)
    (b : Bool) : {i : Ω | ∀ x ∈ U, (f x).val i ≠ b}.Countable := by
  let B : Set Ω := {i : Ω | ∀ x ∈ U, (f x).val i ≠ b}
  let v : Ω → Fin 1 → Ω := fun i _ ↦ i
  have hi : Function.Injective v := fun _ _ e ↦ congrFun e 0
  have hd : PairwiseDisjointTuples (v '' B) := by
    rintro _ ⟨i, -, rfl⟩ _ ⟨j, -, rfl⟩ hn
    apply disjoint_left.mpr
    rintro _ ⟨_, rfl⟩ ⟨_, he⟩
    exact hn (congrArg v (show j = i from he).symm)
  by_contra hn
  have hc : ¬ (v '' B).Countable := fun h ↦ hn ((h.preimage hi).mono (subset_preimage_image v B))
  obtain ⟨a, G, hg, -, he⟩ :=
    C.eventual (by decide : 0 < 1) (v '' B) hc (fun _ _ ↦ Function.injective_of_subsingleton _) hd
  obtain ⟨i, hm, hi⟩ := not_subset.mp (fun h ↦ hu ((OmegaOne.countable_Iic a).mono h))
  obtain ⟨x, hx, heq⟩ := mem_iUnion₂.mp hm
  have hlarge : (f x).val ∉ PowBelow a := fun h ↦
    Bool.false_ne_true ((h i (le_of_not_ge hi)).symm.trans heq)
  obtain ⟨s, hsg, hs⟩ := he {(f x).val}
    (singleton_subset_iff.mpr ⟨(f x).property, hlarge⟩) (finite_singleton _) (fun _ _ ↦ b)
  obtain ⟨j, hj, rfl⟩ := hg hsg
  exact hj x hx (hs _ (mem_singleton _) 0)

/-- A continuous map acquires no further columns on passage to a closure. -/
theorem columns_closure [TopologicalSpace X] {f : X → C.Space} (hf : Continuous f)
    (U : Set X) : columns f (closure U) ⊆ columns f U := by
  intro i hi
  obtain ⟨x, hx, he⟩ := mem_iUnion₂.mp hi
  have hc : Continuous (fun y ↦ (f y).val i) :=
    (continuous_apply i).comp (continuous_subtypeVal.comp hf)
  have ho : IsOpen {y | (f y).val i = true} :=
    (isOpen_discrete ({true} : Set Bool)).preimage hc
  obtain ⟨y, hy, hu⟩ := mem_closure_iff.mp hx _ ho he
  exact mem_biUnion hu hy

end Construction

end TopologyByExample.DelayedRows
