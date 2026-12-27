/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemSubspace
public import TopologyByExample.Theorems.SeparationMore

/-!
# Screening a partition of the tips

A disjoint choice across a partition is enough to separate closed
sets lying on the designated sides. The isolated nodes require only
individual adjustments to the two open sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems.Data

open Set Space

variable {I N : Type} (A : Data I N) {B : Set I}

/-- Cut off enough of each ladder to separate the two sides of a partition. -/
def Screens (B : Set I) : Prop :=
  ∃ f : I → ℕ, ∀ i ∈ B, ∀ j ∉ B, Disjoint (A.basic i (f i)) (A.basic j (f j))

theorem isClosed_family (B : Set I) : IsClosed ((tip : I → A.Space) '' B) :=
  isClosed_of_subset_discrete_closed (image_subset_range _ _) A.isDiscrete_tips A.isClosed_tips

variable {A}

theorem Screens.separate {F H : Set A.Space} (h : A.Screens (labels F)) (hf : IsClosed F)
    (hh : IsClosed H) (hd : Disjoint F H) : SeparatedNhds F H := by
  obtain ⟨f, hc⟩ := h
  let U := ⋃ i ∈ labels F, A.basic i (f i)
  let V := ⋃ i ∉ labels F, A.basic i (f i)
  have ho (P : Set A.Space) (W : Set A.Space) (hw : IsOpen W)
      (hp : ∀ i ∈ labels P, tip i ∈ W) : IsOpen (P ∪ W) := by
    rw [isOpen_iff]
    intro i hi
    obtain ⟨k, hk⟩ := basic_of_open hw (hi.elim (hp i) id)
    exact ⟨k, hk.trans subset_union_right⟩
  have hu : IsOpen (F ∪ U) :=
    ho F U (isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ A.isOpen_basic _ _)
      fun i hi ↦ mem_iUnion₂.mpr ⟨i, hi, rfl⟩
  have hv : IsOpen (H ∪ V) :=
    ho H V (isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ A.isOpen_basic _ _)
      fun i hi ↦ mem_iUnion₂.mpr ⟨i, fun he ↦ disjoint_left.mp hd he hi, rfl⟩
  refine ⟨_, _, hu.sdiff hh, hv.sdiff hf, fun _ hx ↦ ⟨Or.inl hx, disjoint_left.mp hd hx⟩,
    fun _ hx ↦ ⟨Or.inl hx, disjoint_left.mp hd.symm hx⟩, disjoint_left.mpr ?_⟩
  intro x hx hy
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp (hx.1.resolve_left hy.2)
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (hy.1.resolve_left hx.2)
  exact disjoint_left.mp (hc i hi j hj) hi' hj'

variable (A)

theorem disjoint_family (B : Set I) :
    Disjoint ((tip : I → A.Space) '' B) (tip '' Bᶜ) := by
  refine disjoint_left.mpr ?_
  rintro _ ⟨i, hi, rfl⟩ ⟨j, hj, he⟩
  exact hj (tip.inj he ▸ hi)

theorem screens_of_separated
    (h : SeparatedNhds ((tip : I → A.Space) '' B) (tip '' Bᶜ)) : A.Screens B := by
  obtain ⟨U, V, hu, hv, hf, hh, hd⟩ := h
  have aux (i : I) : ∃ k, (i ∈ B → A.basic i k ⊆ U) ∧ (i ∉ B → A.basic i k ⊆ V) := by
    by_cases hi : i ∈ B
    · obtain ⟨k, hk⟩ := basic_of_open hu (hf (mem_image_of_mem _ hi))
      exact ⟨k, fun _ ↦ hk, fun h ↦ (h hi).elim⟩
    obtain ⟨k, hk⟩ := basic_of_open hv (hh (mem_image_of_mem _ hi))
    exact ⟨k, fun h ↦ (hi h).elim, fun _ ↦ hk⟩
  choose f h using aux
  exact ⟨f, fun i hi j hj ↦ hd.mono ((h i).1 hi) ((h j).2 hj)⟩

theorem normal_iff : NormalSpace A.Space ↔ ∀ B, A.Screens B := by
  refine ⟨fun _ B ↦ ?_, fun h ↦ ⟨fun _ _ hf hh hd ↦ (h _).separate hf hh hd⟩⟩
  exact A.screens_of_separated (normal_separation (A.isClosed_family B)
    (A.isClosed_family Bᶜ) (A.disjoint_family B))

theorem pseudonormal_iff :
    PseudonormalSpace A.Space ↔ ∀ B : Set I, B.Countable → A.Screens B := by
  refine ⟨fun _ B hb ↦ ?_, fun h ↦ ⟨fun _ _ hc hf hh hd ↦
    (h _ (hc.preimage (fun _ _ h ↦ tip.inj h))).separate hf hh hd⟩⟩
  exact A.screens_of_separated (PseudonormalSpace.out (hb.image tip) (A.isClosed_family B)
    (A.isClosed_family Bᶜ) (A.disjoint_family B))

end TopologyByExample.LadderSystems.Data
