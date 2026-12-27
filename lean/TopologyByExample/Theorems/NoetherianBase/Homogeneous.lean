/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.LocalAntichain

/-!
# Regions homogeneous for π-weight and saturation

Minimising two monotone cardinal invariants yields regions where all smaller
regions have the same invariants. A finite open region in a T₁ space contains
an open singleton, which we treat separately.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase

variable {X : Type} [TopologicalSpace X] {U V W : Set X}

/-- Constancy of a cardinal invariant on all nonempty regular open subsets. -/
def ConstantBelow (m : Set X → Cardinal.{0}) (U : Set X) : Prop :=
  ∀ V, Region V → V ⊆ U → m V = m U

theorem constant_region {m : Set X → Cardinal.{0}} (hm : Monotone m) (hu : Region U) :
    ∃ V, Region V ∧ V ⊆ U ∧ ConstantBelow m V := by
  let S := {V | Region V ∧ V ⊆ U}
  have hn : S.Nonempty := ⟨U, hu, subset_rfl⟩
  obtain ⟨_, ⟨V, hv, rfl⟩, ht⟩ := wellFounded_lt.has_min _ (hn.image m)
  refine ⟨V, hv.1, hv.2, fun W hw h ↦ (hm h).antisymm (le_of_not_gt ?_)⟩
  exact ht _ ⟨W, ⟨hw, h.trans hv.2⟩, rfl⟩

/-- A region with constant π-weight and saturation and no finite subregions. -/
structure Homogeneous (U : Set X) : Prop where
  /-- The region itself is nonempty and regular open. -/
  region : Region U
  /-- All subregions are infinite. -/
  infinite : ∀ V, Region V → V ⊆ U → V.Infinite
  /-- All subregions have the same π-weight. -/
  pi_eq : ConstantBelow piSize U
  /-- All subregions have the same saturation. -/
  sat_eq : ConstantBelow saturation U

/-- A piece of the maximal disjoint family used to define traces. -/
def Cell (U : Set X) := Region U ∧ (U.Subsingleton ∨ Homogeneous U)

theorem exists_cell [T1Space X] (hu : Region U) : ∃ W, Cell W ∧ W ⊆ U := by
  obtain ⟨V, hv, hs, hp⟩ := constant_region (m := piSize) (fun _ _ ↦ piSize_mono) hu
  obtain ⟨W, hw, ht, hm⟩ :=
    constant_region (m := saturation) (fun _ _ ↦ saturation_mono) hv
  by_cases h : ∀ B, Region B → B ⊆ W → B.Infinite
  · have hc : ConstantBelow piSize W :=
      fun B hb hl ↦ (hp _ hb (hl.trans ht)).trans (hp W hw ht).symm
    exact ⟨W, ⟨hw, Or.inr ⟨hw, h, hc, hm⟩⟩, ht.trans hs⟩
  · push Not at h
    obtain ⟨B, hb, hl, hf⟩ := h
    obtain ⟨x, hx⟩ := hb.2
    have he : B \ (B \ {x}) = {x} := by ext y; simp; grind
    have ho := hb.1.isOpen.sdiff ((hf.subset sdiff_subset).isClosed (s := B \ {x}))
    rw [he] at ho
    have hc : IsClopen ({x} : Set X) := ⟨isClosed_singleton, ho⟩
    exact ⟨{x}, ⟨⟨IsClopen.isRegularOpen hc, singleton_nonempty x⟩,
      Or.inl subsingleton_singleton⟩,
      singleton_subset_iff.mpr (hs (ht (hl hx)))⟩

variable [RegularSpace X] [T1Space X]

theorem Homogeneous.small_antichain (h : Homogeneous U) (hv : Region V) (hs : V ⊆ U)
    (Y : Type) (hy : #Y ≤ piSize U) : HasAntichain V Y := by
  obtain ⟨A, B, ha, hb, has, hbs, hd⟩ :=
    split_regions hv.1.isOpen (h.infinite V hv hs).nontrivial
  exact antichain_of_split hv.1 ha.1 hb.1 has hbs hd Y
    (hy.trans_eq (h.pi_eq _ ha (has.trans hs)).symm)
    (hy.trans_eq (h.pi_eq _ hb (hbs.trans hs)).symm)

theorem Homogeneous.power_antichain (h : Homogeneous U) (hv : Region V) (hs : V ⊆ U)
    (I Y : Type) (hi : Packs U I) (hy : #Y ≤ piSize U) : HasAntichain V (I → Y) := by
  have hvp : Packs V I := packs_iff.mpr ((packs_iff.mp hi).trans_eq (h.sat_eq _ hv hs).symm)
  obtain ⟨P, hp, hd⟩ := hvp
  exact HasAntichain.product (Y := fun _ ↦ Y) hv.1
    (fun i ↦ (hp i).1.1.isOpen) (fun i ↦ (hp i).2) hd
    fun i ↦ h.small_antichain (hp i).1 ((hp i).2.trans hs) _ hy

end TopologyByExample.NoetherianBase
