/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupFibres
public import TopologyByExample.Spaces.BernsteinGroupStudy
public import Mathlib.Algebra.Module.Rat

/-!
# Countable affine covers of homeomorphisms

For a set splitting all eligible closed relations, simultaneous
variation of the countable family of projections on any closed
portion of the graph closure would contradict the singleton fibre
condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

open CDHBernstein

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [CompleteSpace V]
  [SeparableSpace V] {X : Set V}

/-- Except for at most countably many inputs, the graph of any
self-homeomorphism of a splitting set is covered by countably many
affine graphs of rational slope. -/
theorem affine_cover (ho : Splits X) (h : X ≃ₜ X) :
    ∃ B : Set V, B.Countable ∧ ∀ x : X, x.val ∉ B →
      ∃ q : ℚ, ∃ b ∈ B, (h x).val = (q : ℝ) • x.val + b := by
  let _ : NormedSpace ℚ V := NormedSpace.restrictScalars ℚ ℝ V
  let f : Option ℚ → V × V → V
    | none => Prod.fst
    | some q => fun p ↦ p.2 - q • p.1
  have hf (i : Option ℚ) : Continuous (f i) := by
    cases i with
    | none => exact continuous_fst
    | some q => exact continuous_snd.sub (continuous_fst.const_smul q)
  have hc : Covered f (relation h) := by
    by_contra hn
    obtain ⟨K, hk, hd, hu, hv⟩ := varying_core f isClosed_closure hn
    have : Nonempty K := hu.to_subtype
    have : IsCompletelyMetrizableSpace K := hd.isCompletelyMetrizableSpace
    have hs : Splittable K := by
      intro A ha
      obtain ⟨p, hp⟩ := avoid_tests (fun i ↦ f i ∘ Subtype.val)
        (fun i ↦ (hf i).comp continuous_subtypeVal) hv ha
      exact ⟨p.val, p.property, hp none, fun q ↦ hp (some q)⟩
    obtain ⟨⟨x, y⟩, hp, hx, hy⟩ := ho K hd hs
    have he : y = (h ⟨x, hx⟩).val := vertical h ⟨x, hx⟩ y (hk hp)
    exact hy (show y ∈ X from he.symm ▸ (h ⟨x, hx⟩).property)
  obtain ⟨B, hb, he⟩ := hc
  refine ⟨B, hb, fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := he (x.val, (h x).val) (subset_closure (mem_range_self x))
  cases i with
  | none => exact (hx hi).elim
  | some q =>
    refine ⟨q, (h x).val - q • x.val, hi, ?_⟩
    rw [Rat.cast_smul_eq_qsmul ℝ, add_sub_cancel]

end TopologyByExample.BernsteinGroup
