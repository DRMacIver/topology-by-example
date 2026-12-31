/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfilePlankHeight
public import TopologyByExample.OpenProblems.Resolved.ProfilePlankBound
public import TopologyByExample.OpenProblems.Resolved.ProfilePlankApprox
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Extension from bounded sets and continuity

Take a function whose restriction to every bounded set extends
continuously. The top together with any one vertical line is bounded.
The corresponding extensions have the same stable values on the
lower part. This forces continuity at every point of the top.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BoundedPlank


open QagtPartQ1

private theorem together (s : S) : IsBoundedSubset (range high ∪ vertical s) := by
  intro f
  obtain ⟨M,hM⟩ := highBounded f
  obtain ⟨N,hN⟩ := verticalBounded s f
  refine ⟨max M N,fun x hx => ?_⟩
  rcases hx with hx | hx
  · exact (hM x hx).trans (le_max_left _ _)
  exact (hN x hx).trans (le_max_right _ _)

/-- On this plank, extending every bounded restriction suffices for continuity. -/
public theorem bf : IsBfSpace X := by
  refine ⟨inferInstance,fun f hf => ?_⟩
  have hl := lowContinuous hf
  obtain ⟨a,ha⟩ := stable hl
  obtain ⟨g,hg⟩ := hf _ highBounded
  obtain ⟨b,hb⟩ := stable (g.continuous.comp lowEmb.continuous)
  have ht (s : S) (c : OmegaOne) (hc : max a b ≤ c) : f (low (s,c)) = g (low (s,c)) := by
    obtain ⟨h,hh⟩ := hf _ (together s)
    obtain ⟨d,hd⟩ := same h.continuous g.continuous fun y =>
      (hh _ (.inl (mem_range_self y))).trans (hg _ (mem_range_self y)).symm
    have he : low (s,max c d) ∈ vertical s := ⟨_,rfl⟩
    have h₁ := (le_max_left _ _).trans hc
    have h₂ := (le_max_right _ _).trans hc
    rw [ha c h₁ (max c d) (h₁.trans (le_max_left _ _)), ← hh _ (.inr he),
      hd _ (le_max_right c d) s,hb _ (h₂.trans (le_max_left c d)) c h₂]
  apply continuous_iff_continuousAt.mpr
  intro x
  rcases points x with ⟨u,rfl⟩ | ⟨y,rfl⟩
  · exact lowEmb.continuousAt_iff.mp (hl.continuousAt (x := u))
  apply (g.continuous.continuousAt (x := high y)).congr_of_eventuallyEq
  have hw : ∀ᶠ x in 𝓝 (high y), (↑(max a b) : WithTop OmegaOne) < height x :=
    (heightCont.tendsto _).eventually_const_lt (WithTop.coe_lt_top _)
  filter_upwards [hw] with x hx
  rcases points x with ⟨u,rfl⟩ | hy
  · exact ht u.1 u.2 (WithTop.coe_lt_coe.mp hx).le
  exact (hg _ hy).symm

/-- TBE-OP-2245. A Tychonoff b_f space need not be a b_r space. -/
public theorem op2245 : SanchisBfSpaceNotBrSpace := ⟨X,inferInstance,bf,notBr⟩

assert_standard_axioms op2245

end TopologyByExample.OpenProblems.Resolved.BoundedPlank
