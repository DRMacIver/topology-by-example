/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecObstruction.Boundary

/-!
# Uncountable nowhere dense subsets under the failure of Luzin's hypothesis

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecObstruction

open Cardinals SetTheory

variable {X : Type*} [TopologicalSpace X] [CountablePiWeight X] {A : Set X}

/-- An uncountable set of points with nowhere dense singletons in
a space of countable π-weight contains an uncountable nowhere dense
subset, unless a Luzin set exists in Baire space. -/
theorem sparse (h : ¬ ExistsLuzinSet)
    (hp : ∀ x ∈ A, IsNowhereDense ({x} : Set X)) (hu : ¬ A.Countable) :
    ∃ D : Set X, D ⊆ A ∧ IsNowhereDense D ∧ ¬ D.Countable := by
  by_contra! small
  obtain ⟨B, hb, hc⟩ := CountablePiWeight.out (X := X)
  have hs (b : Set X) (hm : b ∈ B) : (A ∩ frontier b).Countable := by
    refine small _ inter_subset_left (IsNowhereDense.mono inter_subset_right ?_)
    rw [← frontier_compl]
    exact isClosed_frontier.isNowhereDense_iff.mpr
      (interior_frontier (hb.1 _ hm).1.isClosed_compl)
  let Y := {x ∈ A | ∀ b ∈ B, x ∉ frontier b}
  have hY : Y ⊆ A := fun _ hx ↦ hx.1
  have hy : ¬ Y.Countable := by
    intro ht
    apply hu
    apply (ht.union (hc.biUnion hs)).mono
    intro x hx
    by_cases he : ∀ b ∈ B, x ∉ frontier b
    · exact .inl ⟨hx, he⟩
    push Not at he
    obtain ⟨b, hm, hn⟩ := he
    exact .inr (mem_iUnion₂.mpr ⟨b, hm, hx, hn⟩)
  have h' : ¬ (univ : Set (core Y)).Countable := by
    intro ht
    have hcc : (core Y).Countable := countable_coe_iff.mp (countable_univ_iff.mp ht)
    apply hy
    have hr := small _ (sdiff_subset.trans hY) (remainder Y)
    exact (hcc.union hr).mono fun y hy ↦
      (em (y ∈ core Y)).imp id fun hn ↦ ⟨hy, hn⟩
  let c := code hb hc (Y := Y) fun _ hx ↦ hx.2
  obtain ⟨D, -, hd, hn⟩ := c.thin h (no_singletons fun y h ↦ hp y (hY h)) h'
  apply hn
  refine countable_of_injective_of_countable_image Subtype.val_injective.injOn
    (small _ ?_ hd.image_val)
  rintro _ ⟨x, -, rfl⟩
  exact hY x.property.1

/-- A useful form for subsets meeting all nowhere dense sets countably. -/
theorem few_points (h : ¬ ExistsLuzinSet)
    (hs : ∀ D : Set X, D ⊆ A → IsNowhereDense D → D.Countable) :
    {x ∈ A | IsNowhereDense ({x} : Set X)}.Countable := by
  by_contra hu
  obtain ⟨D, hd, hn, he⟩ := sparse (A := {x ∈ A | IsNowhereDense ({x} : Set X)})
    h (fun _ hx ↦ hx.2) hu
  exact he (hs _ (fun _ hx ↦ (hd hx).1) hn)

end TopologyByExample.NodecObstruction
