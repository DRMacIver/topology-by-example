/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointFreedom
public import TopologyByExample.Spaces.IdealPointGroup

/-!
# Homeomorphisms of the pointwise space induced by permutations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.IdealPoint

namespace System

variable {D Y : Type} [TopologicalSpace Y] (I : System D)

/-- A point mass with two values is continuous. -/
def peak (a b : Y) (d : D) : I.Functions Y := by
  classical
  let f (t : I.Domain) := if t = I.point d then a else b
  refine ⟨f, I.continuous_iff.mpr fun V _ hv ↦ I.mono ?_ (I.single d)⟩
  intro i hi
  by_contra hn
  have h : I.point i ≠ I.point d := I.injective.ne hn
  have hg : I.star ≠ I.point d := by intro h; cases h
  simp only [f, ite_eq_right hg] at hv
  exact hi (by simpa only [f, ite_eq_right h] using hv)

variable (Y : Type) [TopologicalSpace Y] [Nontrivial Y] [Infinite D]

open FullPermutationActions

/-- All permutations of some infinite set of point masses can be
realised while fixing every constant function. -/
theorem actions :
    ∃ B : Set D, B.Infinite ∧ ∃ j : B ↪ I.Functions Y,
      ∀ σ : Equiv.Perm B, ∃ e : I.Domain ≃ₜ I.Domain, ∀ i, I.reindex e (j i) = j (σ i) := by
  classical
  obtain ⟨a, b, hn⟩ := exists_pair_ne Y
  obtain ⟨B, hb, h⟩ := I.movable
  have hi : Injective fun i : B ↦ I.peak a b i.val := by
    intro i j he
    by_contra hij
    have hat := congrArg (fun f : I.Functions Y ↦ f.val (I.point i)) he
    have ht := I.injective.ne (show i.val ≠ j.val from fun hh ↦ hij (Subtype.ext hh))
    exact hn (by simpa [peak, ht] using hat)
  refine ⟨B, hb, ⟨_, hi⟩, fun σ ↦ ?_⟩
  obtain ⟨e, he⟩ := h σ
  refine ⟨e, fun i ↦ Subtype.ext (funext fun t ↦ ?_)⟩
  change (I.peak a b i.val).val (e.symm t) = (I.peak a b (σ i).val).val t
  simp [peak, e.symm_apply_eq, he i]

theorem function_motions :
    ¬CountableHomeomorphismGroup (I.Functions Y) ∧ ¬AbelianHomeomorphismGroup (I.Functions Y) ∧
      ¬TorsionHomeomorphismGroup (I.Functions Y) := by
  obtain ⟨B, hb, j, h⟩ := I.actions Y
  have := hb.to_subtype
  have hp : Realises B (I.Functions Y) := ⟨j, fun σ ↦ by
    obtain ⟨e, he⟩ := h σ
    exact ⟨I.reindex e, he⟩⟩
  exact ⟨not_countable hp, not_abelian hp, not_torsion hp⟩

end System

end TopologyByExample.IdealPoint
