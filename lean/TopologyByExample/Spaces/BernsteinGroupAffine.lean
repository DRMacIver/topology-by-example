/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupCollisions
public import TopologyByExample.Spaces.BernsteinGroupCover

/-!
# All homeomorphisms are affine in higher dimension

Discard the countably many exceptional points and coincidences to
obtain a disjoint closed cover of the remainder by the matching
sets of the affine functions. Sigma connectedness forces a single
function on the dense remainder.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

open Cardinal CDHBernstein

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]
  [CompleteSpace V] [Nontrivial V] [SeparableSpace V] {X : Set V}

/-- On a Bernstein set splitting all eligible relations in dimension
greater than one, each self-homeomorphism has rational slope and is
affine on the entire set. -/
theorem affine (hx : Bernstein X) (ho : Splits X) (hr : 1 < Module.rank ℝ V)
    (h : X ≃ₜ X) :
    ∃ q : ℚ, q ≠ 0 ∧ ∃ b : V, ∀ x : X, (h x).val = (q : ℝ) • x.val + b := by
  have : PerfectSpace V := perfectSpace_of_module ℝ V
  obtain ⟨B, hb, he⟩ := affine_cover ho h
  obtain ⟨C, hc, hi⟩ := collisions hb
  let Y := X \ (B ∪ C)
  have hy : Bernstein Y :=
    hx.delete ((le_aleph0_iff_set_countable.mpr (hb.union hc)).trans_lt aleph0_lt_continuum)
  have : Nonempty Y := hy.dense.nonempty.to_subtype
  have : Countable B := hb.to_subtype
  let m := inclusion (show Y ⊆ X from sdiff_subset)
  let g (i : ℚ × B) (x : X) := (i.1 : ℝ) • x.val + i.2.val
  have hg (i) : Continuous (g i) :=
    (continuous_subtypeVal.const_smul _).add continuous_const
  have hh : Continuous (fun x : X ↦ (h x).val) :=
    continuous_subtypeVal.comp h.continuous
  let F (i) := {y : Y | (h (m y)).val = g i (m y)}
  have hF (i) : IsClosed (F i) :=
    (isClosed_eq hh (hg i)).preimage (continuous_inclusion sdiff_subset)
  have hu (y : Y) : ∃! i, y ∈ F i := by
    obtain ⟨q, b, hB, heq⟩ := he (m y) (fun h' ↦ y.property.2 (Or.inl h'))
    refine ⟨(q, ⟨b, hB⟩), heq, fun i hi' ↦ ?_⟩
    exact hi y.val (fun h' ↦ y.property.2 (Or.inr h'))
      ((show (h (m y)).val = g i (m y) from hi').symm.trans heq)
  obtain ⟨i, hf⟩ := unique_label (sigma hy hr) F hF hu
  have hd : DenseRange m :=
    (denseRange_inclusion_iff _).mpr fun x _ ↦ hy.dense x
  have ha (x : X) : (h x).val = g i x := hd.induction_on x (isClosed_eq hh (hg i)) hf
  refine ⟨i.1, ?_, i.2.val, ha⟩
  intro hz
  have : Uncountable X := hx.uncountable
  obtain ⟨x, y, hn⟩ := exists_pair_ne X
  apply hn
  apply h.injective
  apply Subtype.ext
  rw [ha, ha]
  simp [g, hz]

/-- Two distinct fixed points force the identity. -/
theorem fixed_pair (hx : Bernstein X) (ho : Splits X) (hr : 1 < Module.rank ℝ V)
    (h : X ≃ₜ X) {x y : X} (hne : x ≠ y) (h₁ : h x = x) (h₂ : h y = y) (z : X) :
    h z = z := by
  obtain ⟨q, -, b, he⟩ := affine hx ho hr h
  have h₁' : (q : ℝ) • x.val + b = (1 : ℝ) • x.val + 0 := by
    rw [← he, h₁, one_smul, add_zero]
  have h₂' : (q : ℝ) • y.val + b = (1 : ℝ) • y.val + 0 := by
    rw [← he, h₂, one_smul, add_zero]
  obtain ⟨hq, hb⟩ := two_point (fun h' ↦ hne (Subtype.ext h')) h₁' h₂'
  exact Subtype.ext (by rw [he, hq, hb, one_smul, add_zero])

end TopologyByExample.BernsteinGroup
