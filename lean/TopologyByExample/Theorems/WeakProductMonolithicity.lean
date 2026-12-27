/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductSelectors
public import Mathlib.SetTheory.Cardinal.Basic

/-!
# Monotone monolithicity of weak products

Coordinatewise finite witnesses combine by taking their union and
including one point which uses every non-base coordinate of the limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}
variable [∀ i, T1Space (X i)]

theorem combine {Small : Set (Space b) → Prop} {Tested : ∀ i, Set (X i) → Prop}
    (h : ∀ i, Selectors (Tested i))
    (hp : ∀ A, Small A → ∀ i, Tested i ((fun z : Space b ↦ z.val i) '' A)) :
    Selectors Small := by
  choose N hc hn using h
  refine ⟨fun F ↦ pieces b (used F) (available N F), fun F hf ↦
    pieces_countable _ _ _ (used_finite hf) (available_countable hc hf), ?_⟩
  intro A ha x hx U ho hu
  obtain ⟨z, hz, hsz⟩ := seen_support hx
  obtain ⟨S, hs, V, hv, hm, he⟩ := cylinder (ho.mem_nhds hu)
  choose F hf hh ht using fun i ↦ seen_choice hx hn i (hp A ha i) (hv i) (hm i)
  let H := insert z (⋃ i ∈ S, F i)
  have hH : H ⊆ A := insert_subset hz (iUnion₂_subset fun i _ ↦ hf i)
  have hxH : supp x ⊆ used H :=
    fun i hi ↦ mem_iUnion₂.mpr ⟨z, mem_insert _ _, hsz hi⟩
  obtain ⟨P, hp', hx', hb⟩ := pieces_refine hxH hm (F := S)
    (N := available N H) fun i _ hi ↦
      ht i H fun _ h ↦ Or.inr (mem_iUnion₂.mpr ⟨i, hi, h⟩)
  exact ⟨H, hH, (hs.biUnion fun i _ ↦ hh i).insert _, P, hp', hx', fun y hy ↦ he y (hb y hy)⟩

/-- The finite-set form of monotone monolithicity. -/
def MonotonicallyMonolithic (Y : Type) [TopologicalSpace Y] : Prop :=
  Selectors (fun _ : Set Y ↦ True)

theorem monolithic (h : ∀ i, MonotonicallyMonolithic (X i)) :
    MonotonicallyMonolithic (Space b) :=
  combine (Tested := fun _ _ ↦ True) h fun _ _ _ ↦ trivial

open Cardinal in
theorem restricted {κ : Cardinal} (h : ∀ i, Selectors (fun A : Set (X i) ↦ #A ≤ κ)) :
    Selectors (fun A : Set (Space b) ↦ #A ≤ κ) :=
  combine (Tested := fun _ A ↦ #A ≤ κ) h fun _ ha _ ↦ mk_image_le.trans ha

end TopologyByExample.WeakProduct
