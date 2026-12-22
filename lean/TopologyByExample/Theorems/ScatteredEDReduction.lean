/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Disconnectedness
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Separation.GDelta

/-!
# Localising failure of perfect normality

In a countably tight scattered extremally disconnected space, each point
lies in a clopen separable subspace. For a normal paracompact space it
suffices to check perfect normality on an open cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A normal paracompact space covered by perfectly normal clopen sets
is perfectly normal. -/
theorem perfectlyNormal_of_clopen_cover [NormalSpace X] [ParacompactSpace X]
    (U : X → Set X) (ho : ∀ x, IsOpen (U x)) (hc : ∀ x, IsClosed (U x))
    (hm : ∀ x, x ∈ U x) (hn : ∀ x, PerfectlyNormalSpace (U x)) :
    PerfectlyNormalSpace X := by
  obtain ⟨V, _, hv, hfin, hsub⟩ := precise_refinement U ho
    (iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, hm x⟩)
  refine { closed_gdelta := fun C hC ↦ ?_ }
  have local_g (x : X) : ∃ W : ℕ → Set X, (∀ n, IsOpen (W n)) ∧
      ∀ y ∈ U x, y ∈ C ↔ ∀ n, y ∈ W n := by
    have := hn x
    have hg : IsGδ (Subtype.val ⁻¹' C : Set (U x)) :=
      (hC.preimage continuous_subtypeVal).isGδ
    obtain ⟨w, hw, he⟩ := hg.eq_iInter_nat
    choose W hW hWe using fun n ↦ isOpen_induced_iff.mp (hw n)
    refine ⟨W, hW, fun y hy ↦ ?_⟩
    change (⟨y, hy⟩ : U x) ∈ Subtype.val ⁻¹' C ↔ _
    rw [he, mem_iInter]
    exact forall_congr' fun n ↦ by rw [← hWe n]; rfl
  choose W hw he using local_g
  let B (n : ℕ) (x : X) := closure (V x) \ W x n
  have hb (n : ℕ) : IsClosed (⋃ x, B n x) :=
    (hfin.closure.subset
      (show ∀ x, B n x ⊆ closure (V x) from fun _ ↦ sdiff_subset)).isClosed_iUnion
      fun x ↦ isClosed_closure.sdiff (hw x n)
  refine isGδ_iff_eq_iInter_nat.mpr ⟨fun n ↦ (⋃ x, B n x)ᶜ,
    fun n ↦ (hb n).isOpen_compl, Set.ext fun y ↦ ?_⟩
  refine ⟨fun hy ↦ mem_iInter.mpr fun n h ↦ ?_, fun hy ↦ ?_⟩
  · obtain ⟨x, hmem, hnot⟩ := mem_iUnion.mp h
    exact hnot ((he x y (closure_minimal (hsub x) (hc x) hmem)).mp hy n)
  obtain ⟨x, hx⟩ := iUnion_eq_univ_iff.mp hv y
  refine (he x y (hsub x hx)).mpr fun n ↦ ?_
  by_contra h
  exact mem_iInter.mp hy n (mem_iUnion.mpr ⟨x, subset_closure hx, h⟩)

/-- Countably many isolated points suffice to accumulate at each point.
Their closure is a separable clopen neighbourhood. -/
theorem exists_separable_clopen_of_scattered_ed [ScatteredSpace X]
    [ExtremallyDisconnected X] [CountablyTightSpace X] (x : X) :
    ∃ U : Set X, IsOpen U ∧ IsClosed U ∧ x ∈ U ∧ SeparableSpace U := by
  let I := {y : X | IsOpen ({y} : Set X)}
  have hd : Dense I := by
    rw [dense_iff_inter_open]
    intro U hu hne
    obtain ⟨y, hy, V, hv, he⟩ := ScatteredSpace.exists_isolated hne
    have hm : {y} ∈ 𝓝 y := mem_of_superset (inter_mem hv (hu.mem_nhds hy)) he
    exact ⟨y, hy, isOpen_iff_mem_nhds.mpr (by rintro _ rfl; exact hm)⟩
  obtain ⟨C, hc, hcount, hx⟩ := CountablyTightSpace.out I x (hd x)
  have ho : IsOpen C := isOpen_iff_mem_nhds.mpr fun y hy ↦
    mem_of_superset ((show IsOpen ({y} : Set X) from hc hy).mem_nhds rfl)
      (singleton_subset_iff.mpr hy)
  refine ⟨_, ExtremallyDisconnected.open_closure C ho, isClosed_closure, hx, ?_⟩
  refine ⟨⟨Subtype.val ⁻¹' C, hcount.preimage Subtype.val_injective, Subtype.dense_iff.mpr ?_⟩⟩
  rw [image_preimage_eq_of_subset (show C ⊆ range (Subtype.val : closure C → X) by
    rw [Subtype.range_coe]; exact subset_closure)]

/-- In the paracompact scattered case the countably tight extremally disconnected
example would already give a separable completely normal, non-perfectly normal space. -/
theorem separable_counterexample_of_scattered_ed {Y : Type} [TopologicalSpace Y]
    [RegularSpace Y] [CompletelyNormalSpace Y] [ParacompactSpace Y]
    [ExtremallyDisconnected Y] [CountablyTightSpace Y] [ScatteredSpace Y]
    (h : ¬PerfectlyNormalSpace Y) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), CompletelyNormalSpace Z ∧
      ¬PerfectlyNormalSpace Z ∧ RegularSpace Z ∧ SeparableSpace Z := by
  choose U ho hc hm hs using fun y : Y ↦ exists_separable_clopen_of_scattered_ed y
  by_contra hn
  apply h
  refine perfectlyNormal_of_clopen_cover U ho hc hm fun y ↦ ?_
  by_contra hy
  exact hn ⟨U y, inferInstance, inferInstance, hy, inferInstance, hs y⟩

end TopologyByExample
