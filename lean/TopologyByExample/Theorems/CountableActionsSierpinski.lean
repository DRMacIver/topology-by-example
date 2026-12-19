/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableActionsNoetherian
import all TopologyByExample.Theorems.CountableActionsNoetherian
import all TopologyByExample.Theorems.CountableActionsSplit
import TopologyByExample.Theorems.ForcingBaseTwin092
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Products of countable connected T₁ spaces and continua

A continuous map into the countable factor is constant on each
continuum by Sierpiński's theorem. Conversely each continuous map
into the continuum is constant on each countable connected subspace.
Consequently all homeomorphisms of this product split.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups.SplitProduct

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y]

private theorem sierpinski_splits [PreconnectedSpace X] [T1Space X] [Countable X]
    [T2Space Y] [PreconnectedSpace Y] [CompactSpace Y] : Splits X Y := by
  have h₁ (e : X × Y ≃ₜ X × Y) (x : X) (y z : Y) : (e (x, y)).1 = (e (x, z)).1 := by
    let u (v : Y) := (e (x, v)).1
    have hu : Continuous u :=
      continuous_fst.comp (e.continuous.comp (continuous_const.prodMk continuous_id))
    let F (a : X) := u ⁻¹' {a}
    have hc (i) : IsClosed (F i) := isClosed_singleton.preimage hu
    have hd : Pairwise (Disjoint on F) := fun _ _ hn ↦
      disjoint_left.mpr fun _ hi hj ↦ hn (hi.symm.trans hj)
    have hcov : univ ⊆ ⋃ i, F i := fun w _ ↦ mem_iUnion.mpr ⟨u w, rfl⟩
    exact isPreconnected_univ.subsingleton_setOf_inter_nonempty hc hd isCompact_univ hcov
      ⟨y, mem_univ _, rfl⟩ ⟨z, mem_univ _, rfl⟩
  have h₂ (e : X × Y ≃ₜ X × Y) (x z : X) (y : Y) : (e (x, y)).2 = (e (z, y)).2 := by
    let u (t : X) := (e (t, y)).2
    have hu : Continuous u :=
      continuous_snd.comp (e.continuous.comp (continuous_id.prodMk continuous_const))
    exact (countable_range u).isTotallyDisconnected _ subset_rfl
      (isPreconnected_range hu) (mem_range_self x) (mem_range_self z)
  obtain ⟨a⟩ := ‹Nonempty X›
  obtain ⟨b⟩ := ‹Nonempty Y›
  intro e
  let f : X ≃ₜ X :=
    { toFun x := (e (x, b)).1
      invFun x := (e.symm (x, b)).1
      left_inv x := by
        dsimp only
        rw [h₁ e.symm _ b (e (x, b)).2, Prod.mk.eta, e.symm_apply_apply]
      right_inv x := by
        dsimp only
        rw [h₁ e _ b (e.symm (x, b)).2, Prod.mk.eta, e.apply_symm_apply]
      continuous_toFun :=
        continuous_fst.comp (e.continuous.comp (continuous_id.prodMk continuous_const))
      continuous_invFun :=
        continuous_fst.comp (e.symm.continuous.comp (continuous_id.prodMk continuous_const)) }
  let g : Y ≃ₜ Y :=
    { toFun y := (e (a, y)).2
      invFun y := (e.symm (a, y)).2
      left_inv y := by
        dsimp only
        rw [h₂ e.symm a (e (a, y)).1, Prod.mk.eta, e.symm_apply_apply]
      right_inv y := by
        dsimp only
        rw [h₂ e a (e.symm (a, y)).1, Prod.mk.eta, e.apply_symm_apply]
      continuous_toFun :=
        continuous_snd.comp (e.continuous.comp (continuous_const.prodMk continuous_id))
      continuous_invFun :=
        continuous_snd.comp (e.symm.continuous.comp (continuous_const.prodMk continuous_id)) }
  exact ⟨f, g, Homeomorph.ext fun ⟨x, y⟩ ↦ Prod.ext (h₁ e x y b) (h₂ e x a y)⟩

/-- A countable connected T₁ factor and a compact connected Hausdorff factor. -/
abbrev SierpinskiCase (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] (P : Prop) : Prop :=
  PreconnectedSpace X → T1Space X → Countable X → T2Space Y → PreconnectedSpace Y →
  CompactSpace Y → P

/-- Autohomeomorphism groups and orbits of products with a countable
connected T₁ factor and a continuum. -/
theorem sierpinski :
    SierpinskiCase X Y (UniquelyHomogeneousSpace X → UniquelyHomogeneousSpace Y →
      UniquelyHomogeneousSpace (X × Y)) ∧
    SierpinskiCase X Y (CompactOpenHomeoGroup X → CompactOpenHomeoGroup (X × Y)) ∧
    SierpinskiCase X Y (SeparableSpace Y → CountableDenseHomogeneousSpace (X × Y) →
      CountableDenseHomogeneousSpace X) ∧
    Laws X Y (SierpinskiCase X Y) := by
  refine ⟨fun _ _ _ _ _ _ ↦ unique sierpinski_splits, ?_,
    fun _ _ _ _ _ _ ↦ cdh_first sierpinski_splits,
    laws _ fun _ h _ _ _ _ _ _ ↦ h inferInstance inferInstance sierpinski_splits⟩
  intro _ _ _ _ _ _ hx
  exact (Homeomorph.compactOpenHomeoGroup_iff (Homeomorph.prodComm X Y)).mpr
    (compactOpen_of_splits (swap sierpinski_splits) compact_t2_compactOpenHomeoGroup hx)

end TopologyByExample.HomeoGroups.SplitProduct
