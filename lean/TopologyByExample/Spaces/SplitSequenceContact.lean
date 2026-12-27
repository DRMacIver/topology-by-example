/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceTest
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.Collectionwise

/-!
# Rows and rays cannot be separated

Choose countably many tips. Every open neighbourhood of these tips
has a direction whose limit is in its closure.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Space

variable {X F : Type} [TopologicalSpace F] (M : Data X F)

theorem contact (x : ℕ ↪ X) (f : ℕ → ℕ) (g : Direction X → ℕ) :
    ∃ (i : ℕ) (d : Direction X), (M.row (x i) (f i) ∩ M.ray d (g d)).Nonempty := by
  let n (i : ℕ) := f i + i
  let d := Direction.graph x n id Function.injective_id fun _ ↦ Nat.le_add_left _ _
  let i := g d
  exact ⟨i, d, M.mark d (x i, n i), site_row.mpr ⟨rfl, Nat.le_add_right _ _⟩,
    M.mark_ray (d := d) (u := (x i, n i)) ⟨i, rfl⟩ (Nat.le_add_left _ _)⟩

variable [Infinite X]

theorem not_pseudonormal : ¬ PseudonormalSpace M.Space := by
  intro hp
  let x := Infinite.natEmbedding X
  let p : ℕ → M.Space := fun i ↦ tip (x i)
  have h₁ : range p ⊆ M.special := range_subset_iff.mpr fun i ↦ M.tip_special _
  have h₂ : range limit ⊆ M.special := subset_union_right
  have h : Disjoint (range p) (range limit) := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨i, rfl⟩ ⟨d, hd⟩
    cases hd
  obtain ⟨U, V, hu, hv, hf, hg, hsep⟩ := hp.out (countable_range p)
    (closed_special h₁) (closed_special h₂) h
  choose f hf' using fun i ↦ row_of_open hu (hf (mem_range_self i))
  choose g hg' using fun d ↦ ray_of_open hv (hg (mem_range_self d))
  obtain ⟨i, d, _, hr, hs⟩ := M.contact x f g
  exact disjoint_left.mp hsep (hf' i hr) (hg' d hs)

theorem not_cwh : ¬ CollectionwiseHausdorffSpace M.Space := by
  intro hc
  obtain ⟨V, ho, hp, hd⟩ := hc.expand _ M.special_closed M.special_discrete
  let x := Infinite.natEmbedding X
  let p : ℕ → M.special := fun i ↦ ⟨tip (x i), M.tip_special _⟩
  let q : Direction X → M.special := fun d ↦ ⟨limit d, M.limit_special _⟩
  choose f hf using fun i ↦ row_of_open (ho (p i)) (hp (p i))
  choose g hg using fun d ↦ ray_of_open (ho (q d)) (hp (q d))
  obtain ⟨i, d, _, hr, hs⟩ := M.contact x f g
  have hne : p i ≠ q d := by
    intro h
    cases congrArg Subtype.val h
  exact disjoint_left.mp (hd hne) (hf i hr) (hg d hs)

end TopologyByExample.SplitSequences.Data
