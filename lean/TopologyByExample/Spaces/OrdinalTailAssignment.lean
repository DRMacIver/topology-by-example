/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailSmall
public import TopologyByExample.Theorems.SparseTwin062

/-!
# Select neighbourhood centres in a transfinite Lindelöf cover

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {X : Type} [TopologicalSpace X]

theorem select_layers (L : OmegaOne → Set X) (hl : ∀ a, IsLindelof (L a))
    (hc : ∀ x, ∃ a, x ∈ L a) (U : X → Set X) (hu : ∀ x, x ∈ U x ∧ IsOpen (U x)) :
    ∃ D : Set X, (∀ x, ∃ V ∈ 𝓝 x, (D ∩ V).Countable) ∧ ⋃ d ∈ D, U d = Set.univ := by
  classical
  have step (a : OmegaOne) (A : Iio a → Set X) :
      ∃ S : Set X, S.Countable ∧
        S ⊆ L a \ (⋃ y ∈ ⋃ i, A i, U y) ∧
        L a \ (⋃ y ∈ ⋃ i, A i, U y) ⊆ ⋃ y ∈ S, U y :=
    ((hl a).diff (isOpen_biUnion (fun y _ ↦ (hu y).2))).elim_nhds_subcover U
      (fun x _ ↦ (hu x).2.mem_nhds (hu x).1)
  choose f hf ha ht using step
  let A : OmegaOne → Set X := WellFoundedLT.fix fun a u ↦ f a (fun i ↦ u i.val i.property)
  have he (a : OmegaOne) : A a = f a (fun i ↦ A i.val) := by
    unfold A
    rw [WellFoundedLT.fix_eq]
  have hk (a : OmegaOne) : (A a).Countable := by rw [he]; exact hf _ _
  have hw (x : X) : ∃ y ∈ ⋃ i, A i, x ∈ U y := by
    obtain ⟨a, hx⟩ := hc x
    by_cases hh : x ∈ ⋃ y ∈ ⋃ i : Iio a, A i.val, U y
    · obtain ⟨y, hy, hyx⟩ := mem_iUnion₂.mp hh
      obtain ⟨i, hi⟩ := mem_iUnion.mp hy
      exact ⟨y, mem_iUnion.mpr ⟨_, hi⟩, hyx⟩
    obtain ⟨y, hy, hyx⟩ := mem_iUnion₂.mp (ht a (fun i ↦ A i.val) ⟨hx, hh⟩)
    exact ⟨y, mem_iUnion.mpr ⟨a, (he a).symm ▸ hy⟩, hyx⟩
  refine ⟨⋃ i, A i, fun x ↦ ?_, eq_univ_of_forall fun x ↦ by
    obtain ⟨y, hy, hyx⟩ := hw x
    exact mem_biUnion hy hyx⟩
  obtain ⟨y, hy, hx⟩ := hw x
  obtain ⟨a, ha'⟩ := mem_iUnion.mp hy
  refine ⟨_, (hu y).2.mem_nhds hx,
    ((OmegaOne.countable_Iic a).biUnion fun i _ ↦ hk i).mono ?_⟩
  rintro z ⟨hz, hzy⟩
  obtain ⟨b, hb⟩ := mem_iUnion.mp hz
  refine mem_biUnion (show b ∈ Iic a from mem_Iic.mpr (le_of_not_gt ?_)) hb
  intro hab
  rw [he b] at hb
  exact (ha _ _ hb).2 (mem_biUnion (mem_iUnion.mpr ⟨⟨a, hab⟩, ha'⟩) hzy)

theorem layers_d [PSpace X] [T1Space X] (L : OmegaOne → Set X)
    (hl : ∀ a, IsLindelof (L a)) (hc : ∀ x, ∃ a, x ∈ L a) :
    VanDouwenDSpace X := by
  intro U hu
  obtain ⟨D, hd, he⟩ := select_layers L hl hc U hu
  have hh : IsClosed D ∧ IsDiscrete D := by
    rw [isClosed_and_discrete_iff]
    intro x
    rw [disjoint_principal_right]
    obtain ⟨V, hv, hc⟩ := hd x
    have ht := PSpace.isClosed_of_countable (hc.mono (sdiff_subset (t := {x})))
    have hx : x ∈ ((D ∩ V) \ {x})ᶜ := fun h ↦ h.2 rfl
    filter_upwards [mem_nhdsWithin_of_mem_nhds hv,
      mem_nhdsWithin_of_mem_nhds (ht.isOpen_compl.mem_nhds hx), self_mem_nhdsWithin]
      with y hy hh hyx
    exact fun h ↦ hh ⟨⟨h, hy⟩, hyx⟩
  exact ⟨D, hh.1, hh.2, he⟩

end TopologyByExample.OrdinalTail
