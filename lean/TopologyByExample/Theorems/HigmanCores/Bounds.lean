/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Side
public import TopologyByExample.Theorems.HigmanCores.Dichotomy
public import TopologyByExample.Theorems.HigmanCores.Targets
public import TopologyByExample.Theorems.HigmanCores.Incomparable

/-!
# From domain masks to geometric bounds

In one of the two regions, the entire old wing is taken into
the region and its attaching loop into the inner region. The claim
holds for each map with only incomparable images, before choosing a
particular contraction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores

open MapSearch Arc

namespace Side

/-- A wing is sent into the retraction region, and its loop into the inner region. -/
def Bounded (s : Side) (g : base.Space → ambient.Space) : Prop :=
  (∀ x, old x ∈ carrier s.piece → g x ∈ carrier s.region) ∧
    ∀ x, old x ∈ carrier s.loop → g x ∈ carrier s.inner

private def bounds (k src dst tags : ℕ) : Bool :=
  natAll (fun x ↦ !MapSearch.bit src (x + 40) ||
      Nat.beq (Nat.lor (blk 125 (state k) x) tags) tags) base.n &&
  natAll (fun y ↦ !MapSearch.bit tags (blk 7 labels y) || MapSearch.bit dst y) ambient.n

private theorem bounds_sound {k src dst tags : ℕ} (h : bounds k src dst tags = true)
    {g : base.Space → ambient.Space}
    (ha : diagram.Allows (state k) (assign (tag ∘ g))) (x : base.Space)
    (hx : old x ∈ carrier src) : g x ∈ carrier dst := by
  rw [bounds, Bool.and_eq_true] at h
  have h₁ := natAll_sound h.1 x.val x.lt
  change src.testBit (x.val + 40) = true at hx
  rw [MapSearch.bit_eq, hx, Bool.not_true, Bool.false_or, Nat.beq_eq] at h₁
  have hg := ha x.val x.lt
  rw [assign, dite_eq_left x.lt] at hg
  have h₂ := natAll_sound h.2 (g x).val (g x).lt
  have he : tags.testBit (blk 7 labels (g x).val) = true :=
    lor_eq_right_iff.mp h₁ _ hg
  rw [MapSearch.bit_eq, he, Bool.not_true, Bool.false_or, MapSearch.bit_eq] at h₂
  exact h₂

set_option maxRecDepth 6000 in
-- Check both geometric bounds on the two terminal states.
theorem alternative {g : base.Space → ambient.Space} (hg : Monotone g)
    (hi : ∀ x, ¬old x ≤ g x ∧ ¬g x ≤ old x) : first.Bounded g ∨ second.Bounded g := by
  rcases dichotomy (project_valid hg) (project_allows hi) with h | h
  · exact Or.inl ⟨bounds_sound (tags := first.farTags) (by decide +kernel) h,
      bounds_sound (tags := first.nearTags) (by decide +kernel) h⟩
  exact Or.inr ⟨bounds_sound (tags := second.farTags) (by decide +kernel) h,
    bounds_sound (tags := second.nearTags) (by decide +kernel) h⟩

end Side

end TopologyByExample.FinitePoset.HigmanCores
