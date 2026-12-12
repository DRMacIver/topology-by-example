/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Sequential separation properties of disjoint sums

A sequence tending to a point in either summand is eventually in that summand.
This suffices to test sequential discreteness and uniqueness of limits separately
in the two summands.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem lift_sequence {f : X → Y} (hf : IsOpenEmbedding f)
    {u : ℕ → Y} {x : X} (h : Tendsto u atTop (𝓝 (f x))) :
    ∃ v : ℕ → X, Tendsto v atTop (𝓝 x) ∧ (f ∘ v) =ᶠ[atTop] u := by
  have : Nonempty X := ⟨x⟩
  have heq : (f ∘ (invFun f ∘ u)) =ᶠ[atTop] u :=
    (h.eventually (hf.isOpen_range.eventually_mem (mem_range_self x))).mono
      fun _ hn ↦ invFun_eq hn
  exact ⟨_, hf.toIsEmbedding.tendsto_nhds_iff.2 (h.congr' heq.symm), heq⟩

private theorem eq_of_clopen_limit [UniqueSequentialLimitsSpace X]
    {f : X → Y} (hf : IsOpenEmbedding f) (hc : IsClosed (range f))
    {u : ℕ → Y} {x : X} {y : Y} (hx : Tendsto u atTop (𝓝 (f x)))
    (hy : Tendsto u atTop (𝓝 y)) : f x = y := by
  obtain ⟨v, hv, heq⟩ := lift_sequence hf hx
  have ht := hy.congr' heq.symm
  obtain ⟨z, rfl⟩ := hc.mem_of_tendsto ht (.of_forall fun n ↦ mem_range_self (v n))
  exact congrArg f (UniqueSequentialLimitsSpace.eq_of_tendsto hv
    (hf.toIsEmbedding.tendsto_nhds_iff.2 ht))

private theorem unique_of_injection [UniqueSequentialLimitsSpace Y]
    {f : X → Y} (hf : Continuous f) (hi : Injective f) : UniqueSequentialLimitsSpace X where
  eq_of_tendsto {_ x y} hx hy := hi (UniqueSequentialLimitsSpace.eq_of_tendsto
    ((hf.tendsto x).comp hx) ((hf.tendsto y).comp hy))

/-- A disjoint sum has unique sequential limits exactly when both summands do. -/
theorem uniqueSequentialLimitsSpace_sum_iff :
    UniqueSequentialLimitsSpace (X ⊕ Y) ↔
      UniqueSequentialLimitsSpace X ∧ UniqueSequentialLimitsSpace Y := by
  constructor
  · intro h
    exact ⟨unique_of_injection (continuous_inl (Y := Y)) Sum.inl_injective,
      unique_of_injection (continuous_inr (X := X)) Sum.inr_injective⟩
  · rintro ⟨_, _⟩
    refine ⟨fun {u x y} hx hy ↦ ?_⟩
    cases x with
    | inl x => exact eq_of_clopen_limit .inl isClosed_range_inl hx hy
    | inr x => exact eq_of_clopen_limit .inr isClosed_range_inr hx hy

private theorem eventually_eq_of_open_limit [SequentiallyDiscreteSpace X]
    {f : X → Y} (hf : IsOpenEmbedding f) {u : ℕ → Y} {x : X}
    (hx : Tendsto u atTop (𝓝 (f x))) : ∀ᶠ n in atTop, u n = f x := by
  obtain ⟨v, hv, heq⟩ := lift_sequence hf hx
  filter_upwards [heq, SequentiallyDiscreteSpace.eventually_eq_of_tendsto v x hv] with n hn hx
  exact hn.symm.trans (congrArg f hx)

private theorem sequentiallyDiscrete_of_injection [SequentiallyDiscreteSpace Y]
    {f : X → Y} (hf : Continuous f) (hi : Injective f) : SequentiallyDiscreteSpace X where
  eventually_eq_of_tendsto u x hx :=
    (SequentiallyDiscreteSpace.eventually_eq_of_tendsto (f ∘ u) (f x)
      ((hf.tendsto x).comp hx)).mono fun _ hn ↦ hi hn

/-- A disjoint sum is sequentially discrete exactly when both summands are. -/
theorem sequentiallyDiscreteSpace_sum_iff :
    SequentiallyDiscreteSpace (X ⊕ Y) ↔
      SequentiallyDiscreteSpace X ∧ SequentiallyDiscreteSpace Y := by
  constructor
  · intro h
    exact ⟨sequentiallyDiscrete_of_injection (continuous_inl (Y := Y)) Sum.inl_injective,
      sequentiallyDiscrete_of_injection (continuous_inr (X := X)) Sum.inr_injective⟩
  · rintro ⟨_, _⟩
    refine ⟨fun u x hx ↦ ?_⟩
    cases x with
    | inl x => exact eventually_eq_of_open_limit .inl hx
    | inr x => exact eventually_eq_of_open_limit .inr hx

end TopologyByExample
