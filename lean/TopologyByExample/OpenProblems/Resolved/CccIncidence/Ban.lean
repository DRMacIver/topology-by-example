/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Catch

/-!
# Banned tuples from failure of safety

When a finite family loses safety upon adding a label, its banned
partial tuples restrict to finite tuples on the original coordinates.
The added coordinate can be filled arbitrarily if it is missing.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
namespace SpaceData

variable (T : SpaceData V) {i j x y s t u v p q a b z r f g m n w α β γ δ ε : ZFSet.{u}}
  {Y : ZFSet.{u}}

/-- Fill the entry at a specified label, leaving the other entries unchanged. -/
theorem fill (hi : i ∈ u) (he : ∃ x ∈ aleph1In V, T.InCore i γ x)
    (h : T.Fits u γ Y) :
    ∃ x ∈ aleph1In V, T.InCore i γ x ∧ ∀ y ∈ aleph1In V, ZFSet.pair i y ∈ Y → x = y := by
  by_cases hm : ∃ x ∈ aleph1In V, ZFSet.pair i x ∈ Y
  · obtain ⟨x, hx, hx'⟩ := hm
    exact ⟨x, hx, h i hi _ hx hx'⟩
  obtain ⟨x, hx, hx'⟩ := he
  exact ⟨x, hx, hx', fun y hy hy' ↦ (hm ⟨y, hy, hy'⟩).elim⟩

variable (D : SpaceData V)

/-- Remove the added coordinate from the tuple. -/
theorem restrict_tuple (hd : T.Restricts D) (hu : u ∈ D.supports)
    (hy : Y ∈ T.scheme.sets) (hg : γ ∈ aleph1In V) (h : T.Fits (insert i u) γ Y) :
    ∃ X ∈ D.scheme.sets, Set.Finite {t | t ∈ X} ∧ D.Fits D.I γ X ∧
      ∀ j ∈ u, ∀ y ∈ aleph1In V, ZFSet.pair j y ∈ Y → ZFSet.pair j y ∈ X := by
  let X := Y ∩ ZFSet.prod u (aleph1In V)
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff D.labels).mp hu
  have H (j : ZFSet.{u}) : ∃ x, ∀ y ∈ aleph1In V, ZFSet.pair j y ∈ X → x = y := by
    by_cases he : ∃ y ∈ aleph1In V, ZFSet.pair j y ∈ X
    · obtain ⟨y, hy, hm⟩ := he
      obtain ⟨h₁, h₂⟩ := ZFSet.mem_inter.mp hm
      exact ⟨y, fun z hz hz' ↦ (h j (ZFSet.mem_insert_of_mem _ (ZFSet.pair_mem_prod.mp h₂).1)
        y hy h₁).2 z hz (ZFSet.mem_inter.mp hz').1⟩
    exact ⟨∅, fun y hy hm ↦ (he ⟨y, hy, hm⟩).elim⟩
  choose k hk using H
  refine ⟨X, D.scheme.mem_sets.mpr ⟨inter_mem (trans T.scheme.sets_mem hy)
    (prod_mem (trans D.supports_mem hu) aleph1In_mem), ?_⟩, ?_, ?_,
    fun _ hj _ hx hm ↦ ZFSet.mem_inter.mpr ⟨hm, ZFSet.pair_mem_prod.mpr ⟨hj, hx⟩⟩⟩
  · intro t ht
    obtain ⟨j, hj, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_inter.mp ht).2
    exact ZFSet.pair_mem_prod.mpr ⟨hs hj, hy⟩
  · apply (hf.image (fun j ↦ ZFSet.pair j (k j))).subset
    intro t ht
    obtain ⟨j, hj, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_inter.mp ht).2
    exact ⟨j, hj, congrArg (ZFSet.pair j) (hk _ _ hy ht)⟩
  intro j hj x hx hx'
  obtain ⟨h₁, h₂⟩ := ZFSet.mem_inter.mp hx'
  have h' := h j (ZFSet.mem_insert_of_mem _ (ZFSet.pair_mem_prod.mp h₂).1) x hx h₁
  exact ⟨(hd.core j hj γ hg x hx).mpr h'.1, fun _ hy hm ↦ h'.2 _ hy (ZFSet.mem_inter.mp hm).1⟩

/-- A promise admitting no safety bound obstructs the new label. -/
theorem obstructs (hr : T.Regular) (hd : T.Restricts D) (hi : i ∈ T.I)
    (hb : ∀ i ∈ T.I, ∃ B, T.NeighbourhoodBase i B) (hu : u ∈ D.supports)
    (hv : insert i u ∈ T.supports) (hl : T.scheme.Legal (insert i u) f)
    (hn : ¬ ∃ γ ∈ aleph1In V, T.SafeAt (insert i u) f γ) : T.Obstructs D i f := by
  intro γ hg
  have hns : ¬ T.SafeAt (insert i u) f γ := fun h ↦ hn ⟨γ, hg, h⟩
  unfold SafeAt Permits at hns
  push Not at hns
  obtain ⟨Y, hy, hfit, α, ha, h⟩ := hns
  obtain ⟨X, hx, hf, hf', hm⟩ := T.restrict_tuple D hd hu hy hg hfit
  obtain ⟨B, hB⟩ := hb i hi
  obtain ⟨x, hx', hxc, he⟩ := T.fill (ZFSet.mem_insert _ _)
    (by obtain ⟨x, h₁, h₂⟩ := hB.centres γ hg; exact ⟨x, h₁, h₂.1⟩) hfit
  refine ⟨X, hx, hf, hf', x, hx', hxc, α, ha, ?_⟩
  intro β hβ hαβ r hr' hrf hav
  obtain ⟨t, ht, htr⟩ := h β hβ hαβ r hr' hrf
  obtain ⟨j, hj, y, hy', rfl⟩ := ZFSet.mem_prod.mp ((T.scheme.mem_sets.mp hr').2 htr)
  rcases ZFSet.mem_insert_iff.mp (hr.on_support _ hv β hβ r hr' (hl _ hrf) j hj y hy' htr)
    with rfl | hj'
  · rwa [he y hy' ht]
  exact (hav _ (hm j hj' y hy' ht) htr).elim

end SpaceData

end TopologyByExample.Forcing.ENS
