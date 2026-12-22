/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties

/-!
# Two open sheets attached along a map

At a base point include its image in each sheet. Sheet neighbourhoods can
omit the whole base and the other sheet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Two sheets over a common base, attached along a map. -/
inductive DoubleLayer {X Y : Type*} (f : X → Y)
  /-- Point in the base. -/
  | base (x : X)
  /-- Point in one of the open sheets. -/
  | sheet (i : Bool) (y : Y)

namespace DoubleLayer

variable {X Y : Type*} {f : X → Y}

instance [Countable X] [Countable Y] : Countable (DoubleLayer f) := by
  let g : DoubleLayer f → X ⊕ Bool × Y
    | base x => .inl x
    | sheet i y => .inr (i, y)
  exact Function.Injective.countable (f := g) (by intro x y; cases x <;> cases y <;> simp [g])

instance [Nonempty X] : Nontrivial (DoubleLayer f) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨base x, sheet true (f x), by simp⟩

variable [TopologicalSpace X] [TopologicalSpace Y]

instance : TopologicalSpace (DoubleLayer f) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ (∀ i, IsOpen (sheet i ⁻¹' U)) ∧
    ∀ x, base x ∈ U → ∀ i, sheet i (f x) ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ h k := ⟨h.1.inter k.1, fun i ↦ (h.2.1 i).inter (k.2.1 i),
    fun x hx i ↦ ⟨h.2.2 x hx.1 i, k.2.2 x hx.2 i⟩⟩
  isOpen_sUnion F h := by
    refine ⟨?_, fun i ↦ ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).2.1 i
    rintro x ⟨U, hu, hx⟩ i
    exact ⟨U, hu, (h U hu).2.2 x hx i⟩

theorem embedding (f : X → Y) : IsClosedEmbedding (base (f := f)) := by
  refine .of_continuous_injective_isClosedMap (continuous_def.mpr fun _ ho ↦ ho.1)
    (fun _ _ h ↦ base.inj h) fun A ha ↦ isOpen_compl_iff.mp ?_
  refine ⟨?_, fun i ↦ ?_, fun x _ i ↦ ?_⟩
  · rwa [preimage_compl, preimage_image_eq _ (fun _ _ h ↦ base.inj h), isOpen_compl_iff]
  · convert isOpen_univ (X := Y) using 1
    ext
    simp
  simp

theorem sheetEmbedding (f : X → Y) (i : Bool) : IsOpenEmbedding (sheet (f := f) i) := by
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ ho ↦ ho.2.1 i)
    (fun _ _ h ↦ (sheet.inj h).2) fun A ha ↦ ?_
  refine ⟨?_, fun j ↦ ?_, fun x hx ↦ ?_⟩
  · convert isOpen_empty (X := X) using 1
    ext
    simp
  · by_cases h : i = j
    · subst j
      rwa [preimage_image_eq _ (fun _ _ h ↦ (sheet.inj h).2)]
    convert isOpen_empty (X := Y) using 1
    ext
    simp [h]
  simp at hx

end DoubleLayer

end TopologyByExample
