/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70

public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Order

/-!
# Spaces whose points are isolated or limits of isolated points

A filter `F x` is given at every point `x` of a set, and almost every point `y` with respect to
`F x` has trivial `F y`. Then the sets `insert x V` with `V ∈ F x` are the neighbourhoods of `x` in
a topology. The space is a Tychonoff space if the filters `F x` can be separated simultaneously.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.TwoLevel

/-- The topology in which a set is open if it belongs to `F x` for each of its points `x`. -/
@[instance_reducible, expose]
public def topology {X : Type} (F : X → Filter X) : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, U ∈ F x
  isOpen_univ _ _ := univ_mem
  isOpen_inter _ _ hU hV x hx := inter_mem (hU x hx.1) (hV x hx.2)
  isOpen_sUnion _ h x := fun ⟨U, hU, hx⟩ ↦
    mem_of_superset (h U hU x hx) (subset_sUnion_of_mem hU)

variable {X : Type} {F : X → Filter X}

/-- The open sets of the topology. -/
public theorem isOpen_iff {U : Set X} : IsOpen[topology F] U ↔ ∀ x ∈ U, U ∈ F x := Iff.rfl

/-- The neighbourhoods of a point. -/
public theorem nhds_eq (hF : ∀ x, ∀ᶠ y in F x, F y = ⊥) (x : X) :
    @nhds X (topology F) x = pure x ⊔ F x := by
  let _ := topology F
  refine le_antisymm ?_ (sup_le (pure_le_nhds x) fun U hU ↦ ?_)
  · rintro U ⟨hx, hU⟩
    have hx : x ∈ U := hx
    refine mem_nhds_iff.mpr ⟨insert x (U ∩ {y | F y = ⊥}), ?_, ?_, mem_insert _ _⟩
    · exact insert_subset hx inter_subset_left
    · rintro y (rfl | ⟨hy, hy'⟩)
      · exact mem_of_superset (inter_mem hU (hF y)) (subset_insert _ _)
      · rw [show F y = ⊥ from hy']
        trivial
  · obtain ⟨V, hVU, hV, hx⟩ := mem_nhds_iff.mp hU
    exact mem_of_superset (hV x hx) hVU

/-- The basic neighbourhoods of a point are open and closed. -/
public theorem isClopen_insert (h1 : ∀ x y, {x}ᶜ ∈ F y) (x : X) {D V : Set X}
    (hD : ∀ y, x ≠ y → Dᶜ ∈ F y) (hV : V ∈ F x) (hVD : V ⊆ D) (hVF : ∀ y ∈ V, F y = ⊥) :
    @IsClopen X (topology F) (insert x V) := by
  let _ := topology F
  refine ⟨⟨fun y hy ↦ ?_⟩, ?_⟩
  · have hyx : x ≠ y := fun h ↦ hy (h ▸ mem_insert _ _)
    refine mem_of_superset (inter_mem (hD y hyx) (h1 x y)) ?_
    rintro z ⟨hz, hzx⟩ (rfl | hzV)
    · exact hzx rfl
    · exact hz (hVD hzV)
  · rintro y (rfl | hy)
    · exact mem_of_superset hV (subset_insert _ _)
    · rw [hVF y hy]
      trivial

/-- The space is a Tychonoff space if the filters have simultaneously separated members. -/
public theorem t35Space (hF : ∀ x, ∀ᶠ y in F x, F y = ⊥) (h1 : ∀ x y, {x}ᶜ ∈ F y) (D : X → Set X)
    (hD : ∀ x, D x ∈ F x) (hD' : ∀ x y, x ≠ y → (D x)ᶜ ∈ F y) :
    @T35Space X (topology F) := by
  let _ := topology F
  have hT1 : T1Space X := ⟨fun x ↦ ⟨fun y _ ↦ h1 x y⟩⟩
  have hR : CompletelyRegularSpace X := by
    refine ⟨fun x K hK hxK ↦ ?_⟩
    have hV : D x ∩ Kᶜ ∩ {y | F y = ⊥} ∈ F x :=
      inter_mem (inter_mem (hD x) (hK.isOpen_compl x hxK)) (hF x)
    have hc := isClopen_insert h1 x (hD' x) hV (fun y hy ↦ hy.1.1) (fun y hy ↦ hy.2)
    classical
    refine ⟨fun y ↦ if y ∈ insert x (D x ∩ Kᶜ ∩ {y | F y = ⊥}) then 0 else 1, ?_, ?_, ?_⟩
    · refine continuous_const.if (fun a ha ↦ False.elim ?_) continuous_const
      have h : a ∈ frontier (insert x (D x ∩ Kᶜ ∩ {y | F y = ⊥})) := ha
      rw [hc.frontier_eq] at h
      exact h
    · simp
    · intro y hy
      have : y ∉ insert x (D x ∩ Kᶜ ∩ {y | F y = ⊥}) := by
        rintro (rfl | h)
        · exact hxK hy
        · exact h.1.2 hy
      simp only [this, ite_false]
      rfl
  exact {}

end TopologyByExample.OpenProblems.Resolved.TwoLevel
