/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinCrossGroups
public import TopologyByExample.Spaces.BernsteinGroupCover

/-!
# Countable affine covers for maps between splitting sets

Vertical uniqueness on the closure of a graph only uses continuity
at points of the domain. This lets the rational-slope argument work
between different sets and for maps with no inverse.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace

namespace TopologyByExample.BernsteinCross

open CDHBernstein BernsteinGroup

theorem vertical {V : Type} [TopologicalSpace V] [T2Space V] {X Y : Set V}
    {h : X → Y} (hh : Continuous h) (x : X) (y : V)
    (hy : (x.val, y) ∈ closure (range fun t : X ↦ (t.val, (h t).val))) :
    y = (h x).val := by
  by_contra hn
  obtain ⟨U, W, ho, hw, hu, hx, hd⟩ := t2_separation hn
  obtain ⟨O, he, hO⟩ := isOpen_induced_iff.mp (hw.preimage (continuous_subtypeVal.comp hh))
  have hm : x ∈ (Subtype.val ⁻¹' O : Set X) := hO ▸ hx
  obtain ⟨_, ⟨hz, hv⟩, z, rfl⟩ := mem_closure_iff.mp hy (O ×ˢ U) (he.prod ho) ⟨hm, hu⟩
  exact disjoint_left.mp hd hv (show z ∈ (Subtype.val ∘ h) ⁻¹' W from hO.symm ▸ hz)

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]
  [CompleteSpace V] [SeparableSpace V] {X Y : Set V}

/-- Except on countably many inputs a continuous map between sets
splitting in the indicated direction agrees pointwise with members
of one countable family of rational-affine maps. -/
theorem cover (ho : SplitsAcross X Y) {h : X → Y} (hh : Continuous h) :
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
  have hc : Covered f (closure (range fun t : X ↦ (t.val, (h t).val))) := by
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
    have he : y = (h ⟨x, hx⟩).val := vertical hh ⟨x, hx⟩ y (hk hp)
    exact hy (show y ∈ Y from he.symm ▸ (h ⟨x, hx⟩).property)
  obtain ⟨B, hb, he⟩ := hc
  refine ⟨B, hb, fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := he (x.val, (h x).val) (subset_closure (mem_range_self x))
  cases i with
  | none => exact (hx hi).elim
  | some q =>
    refine ⟨q, (h x).val - q • x.val, hi, ?_⟩
    rw [Rat.cast_smul_eq_qsmul ℝ, add_sub_cancel]

end TopologyByExample.BernsteinCross
