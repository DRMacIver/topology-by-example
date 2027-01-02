/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.SmallStages

/-!
# Small sequentially closed hulls in Hausdorff spaces

Starting with a set of size at most the continuum, repeatedly add the limits of
all sequences of points already present. The construction stays inside any given
sequentially closed superset. The union after ω₁ steps is still small and is
sequentially closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X τ D A : ZFSet.{u}}

/-- Enlarge a small subset inside a sequentially closed set to a small,
sequentially closed subset. -/
theorem SeqClosed.exists_small_hull (hc : SeqClosed M X τ D)
    (hx : X ∈ M) (ht : τ ∈ M) (hd : D ∈ M) (hh : Hausdorff X τ)
    (ha : A ∈ powersetIn M D) (hs : Small M A) :
    ∃ H ∈ powersetIn M D, A ⊆ H ∧ Small M H ∧ SeqClosed M X τ H := by
  obtain ⟨hm, had⟩ := (mem_powersetIn hd).mp ha
  have step : ∀ C ∈ powersetIn M D, Small M C → ∃ Y ∈ powersetIn M D, Small M Y ∧
      (A ⊆ Y ∧ limits M X τ C ⊆ Y) := by
    intro C hC hsC
    obtain ⟨hcm, hcd⟩ := (mem_powersetIn hd).mp hC
    have hl : limits M X τ C ∈ M := by in_model
    refine ⟨_, (mem_powersetIn hd).mpr ⟨union_mem hm hl, ?_⟩,
      hs.union (hsC.seqLimits hx ht hcm hh) hm hl, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
      fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩
    intro x h
    exact (ZFSet.mem_union.mp h).elim (fun h ↦ had h) (fun h ↦ hc.limits_subset hd hcm hcd h)
  obtain ⟨s, h⟩ := Stages.run hd step
  exact ⟨s.total, s.part, fun _ h' ↦ s.mem_total.mpr
    ⟨_, omega_mem_aleph1In, (h _ omega_mem_aleph1In).1 h'⟩, s.small_total,
    s.seqClosed fun i hi ↦ (h i hi).2⟩

end TopologyByExample.Forcing.Internal
