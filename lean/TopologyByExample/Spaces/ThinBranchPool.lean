/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchCapture

/-!
# Finite sums of generators named over a small alphabet

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP
open scoped symmDiff

variable {I J : Type} [Nonempty I] {B : Set (ℕ → I)}
  {L : Node I → Set (ℕ → I)} {S T : Set I} {F H : Set (Set J)}

theorem span_mono (h : F ⊆ H) : span F ⊆ span H := by
  rintro _ ⟨xs, rfl⟩
  induction xs with
  | nil => exact span_zero
  | cons x xs ih => exact span_difference _ (span_contains (h x.mem)) _ ih

theorem span_small (h : F.Countable) : (span F).Countable := by
  have := h.to_subtype
  have : Countable (Row F) := Function.Injective.countable
    (f := fun x : Row F ↦ (⟨x.val, x.mem⟩ : F)) fun _ _ he ↦ Row.ext (congrArg Subtype.val he)
  exact countable_range _

/-- Finite chains on the recorded alphabet and branch paths named
at some node over it. -/
def named (L : Node I → Set (ℕ → I)) (S : Set I) :=
  initial '' over S ∪ path '' (⋃ t ∈ over S, L t)

/-- Eligible targets in the group. -/
def pool (B : Set (ℕ → I)) (L : Node I → Set (ℕ → I)) (S : Set I) :=
  {x : Space B | x.val ∈ span (named L S)}

theorem pool_small (h : ∀ t, (L t).Countable) (hs : S.Countable) :
    (pool B L S).Countable := by
  have ho := over_countable hs
  have ht : (named L S).Countable :=
    (ho.image _).union ((ho.biUnion fun t _ ↦ h t).image _)
  exact Set.MapsTo.countable_of_injOn (f := Row.val) (fun _ hx ↦ hx)
    (fun _ _ _ _ he ↦ Row.ext he) (span_small ht)

omit [Nonempty I] in
theorem over_mono (h : S ⊆ T) : over S ⊆ over T :=
  fun _ ht j ↦ h (ht j)

theorem named_mono (h : S ⊆ T) : named L S ⊆ named L T :=
  union_subset_union (image_mono (over_mono h))
    (image_mono (biUnion_subset_biUnion_left (over_mono h)))

theorem pool_mono (h : S ⊆ T) : pool B L S ⊆ pool B L T :=
  fun _ hx ↦ span_mono (named_mono h) hx

theorem pool_empty : (⟨∅, span_zero⟩ : Space B) ∈ pool B L S := span_zero

theorem pool_step {x : Row (chains B)} (hx : x.val ∈ named L S)
    {y : Space B} (hy : y ∈ pool B L S) : step (x, y) ∈ pool B L S :=
  span_difference _ (span_contains hx) _ hy

theorem agree_step {x x' : Row (chains B)} {y y' : Space B} {K : Set (Node I)}
    (hx : Agree x'.val x.val K) (hy : Agree y'.val y.val K) :
    Agree (step (x', y')).val (step (x, y)).val K := by
  change Agree (x'.val ∆ y'.val) (x.val ∆ y.val) K
  intro i hi
  rw [mem_symmDiff, mem_symmDiff, hx i hi, hy i hi]

end TopologyByExample.ThinBranch
