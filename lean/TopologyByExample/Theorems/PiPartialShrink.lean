/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiMonotone

/-!
# Combining partial closed shrinkings

Expand each closed piece within its cover member, and discard from every
later layer the open sets already used. Near each point only finitely many
layers can contribute to the closed shrinking.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.MonotoneCover

variable {X ι : Type*} [TopologicalSpace X]

/-- Countably many partial closed shrinkings covering a normal space
give one open shrinking of the original indexed cover. -/
theorem shrink_countable [NormalSpace X] (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (F : ℕ → ι → Set X) (hf : ∀ n i, IsClosed (F n i)) (hs : ∀ n i, F n i ⊆ U i)
    (hc : ∀ x, ∃ n i, x ∈ F n i) :
    ∃ W : ι → Set X, (∀ i, IsOpen (W i) ∧ closure (W i) ⊆ U i) ∧
      ∀ x, ∃ i, x ∈ W i := by
  classical
  choose V hv hvf hvu using fun n i ↦ normal_exists_closure_subset (hf n i) (ho i) (hs n i)
  let O (n : ℕ) := ⋃ i, V n i
  have ho' (n) : IsOpen (O n) := isOpen_iUnion (hv n)
  have hc' (x : X) : ∃ n, x ∈ O n := by
    obtain ⟨n, i, hx⟩ := hc x
    exact ⟨n, mem_iUnion.mpr ⟨i, hvf n i hx⟩⟩
  let G (i : ι) (n : ℕ) := closure (V n i) \ ⋃ k < n, O k
  have hg (i : ι) : IsClosed (⋃ n, G i n) := by
    have hlf : LocallyFinite (G i) := by
      intro x
      obtain ⟨n, hx⟩ := hc' x
      refine ⟨O n, (ho' n).mem_nhds hx, (finite_Iic n).subset ?_⟩
      rintro k ⟨y, hy, hy'⟩
      exact le_of_not_gt fun h ↦ hy.2 (mem_iUnion₂.mpr ⟨n, h, hy'⟩)
    exact hlf.isClosed_iUnion fun n ↦ isClosed_closure.sdiff
      (isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ ho' k)
  choose W hw hgw hwu using fun i ↦ normal_exists_closure_subset (hg i) (ho i)
    (iUnion_subset fun n ↦ sdiff_subset.trans (hvu n i))
  refine ⟨W, fun i ↦ ⟨hw i, hwu i⟩, fun x ↦ ?_⟩
  let n := Nat.find (hc' x)
  obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ O n from Nat.find_spec (hc' x))
  refine ⟨i, hgw i (mem_iUnion.mpr ⟨n, subset_closure hi, ?_⟩)⟩
  intro he
  obtain ⟨k, hk, hx⟩ := mem_iUnion₂.mp he
  exact Nat.find_min (hc' x) hk hx

end TopologyByExample.MonotoneCover
