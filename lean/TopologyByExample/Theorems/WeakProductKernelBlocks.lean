/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductKernelRequests

/-!
# Choosing small blocks by well-founded recursion

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Kernel

open Patrakeev
open Cardinal hiding univ

variable {X J : Type} {U : X → Set X} {Y : Set X}

/-- The union of the indicated blocks. -/
def segment (D : J → Set X) (S : Set J) : Set X := ⋃ i : S, D i

theorem mem_segment {D : J → Set X} {S : Set J} {x : X} :
    x ∈ segment D S ↔ ∃ i ∈ S, x ∈ D i := by
  simp only [segment, mem_iUnion, Subtype.exists, exists_prop]

theorem segment_mono (D : J → Set X) : Monotone (segment D) := by
  intro S T h x hx
  obtain ⟨i, hi, hx⟩ := mem_segment.mp hx
  exact mem_segment.mpr ⟨i, h hi, hx⟩

theorem segment_univ (D : J → Set X) : segment D univ = ⋃ i, D i := by
  ext x
  simp [mem_segment]

variable [LinearOrder J] [TopologicalSpace X] {K : J → Cardinal.{0}}

/-- Each new block is closed discrete and avoids all points already covered. -/
structure Blocks (U : X → Set X) (Y : Set X) (K : J → Cardinal.{0}) (D : J → Set X) : Prop where
  /-- Avoid earlier assigned neighbourhoods. -/
  fresh : ∀ i, D i ⊆ Y \ covered U (segment D (Iio i))
  /-- The prescribed bound at each stage. -/
  small : ∀ i, #(D i) ≤ K i
  /-- No accumulation within a block. -/
  closed : ∀ i, IsClosedDiscrete (D i)

/-- The requests assigned at a stage as a function of all earlier choices. -/
abbrev Tasks (J X : Type) [LinearOrder J] := (i : J) → (↥(Iio i) → Set X) → Set (Set X)

theorem build [WellFoundedLT J] (R : Tasks J X)
    (h : ∀ i (d : ↥(Iio i) → Set X), (∀ j, #(d j) ≤ K j) →
      ∃ E ⊆ Y \ covered U (⋃ j, d j), #E ≤ K i ∧ IsClosedDiscrete E ∧
        solves U (Y \ covered U (⋃ j, d j)) (R i d) E) :
    ∃ D : J → Set X, Blocks U Y K D ∧ ∀ i,
      solves U (Y \ covered U (segment D (Iio i))) (R i fun j ↦ D j) (D i) := by
  let T (j : J) := {E : Set X // #E ≤ K j}
  let old (i : J) (d : ∀ j, j < i → T j) (j : ↥(Iio i)) : Set X := (d j j.property).val
  have choose_block (i : J) (d : ∀ j, j < i → T j) :=
    h i (old i d) (fun j ↦ (d j j.property).property)
  let f (i : J) (d : ∀ j, j < i → T j) : T i :=
    ⟨(choose_block i d).choose, (choose_block i d).choose_spec.2.1⟩
  let B : ∀ i, T i := wellFounded_lt.fix f
  let D (i : J) := (B i).val
  have spec (i : J) : D i ⊆ Y \ covered U (segment D (Iio i)) ∧
      IsClosedDiscrete (D i) ∧
      solves U (Y \ covered U (segment D (Iio i))) (R i fun j ↦ D j) (D i) := by
    have hb : B i = f i (fun j _ ↦ B j) := WellFounded.fix_eq _ _ _
    have he : D i = (choose_block i fun j _ ↦ B j).choose := congrArg Subtype.val hb
    rw [he]
    have hc := (choose_block i fun j _ ↦ B j).choose_spec
    exact ⟨hc.1, hc.2.2⟩
  exact ⟨D, ⟨fun i ↦ (spec i).1, fun i ↦ (B i).property,
    fun i ↦ (spec i).2.1⟩, fun i ↦ (spec i).2.2⟩

end Kernel

end TopologyByExample.WeakProduct
