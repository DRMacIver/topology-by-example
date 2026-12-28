/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerControl

/-!
# Limits of coordinatewise stable homeomorphisms

If every binary coordinate of a homeomorphism and its inverse is
eventually fixed as a function, the two pointwise limits are
continuous and inverse on the compact space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

namespace Tests

variable {X J : Type} [TopologicalSpace X] (T : Tests X J)

/-- Each binary coordinate eventually stabilises uniformly over the domain. -/
def Stable (e : ℕ → X → X) : Prop :=
  ∀ j, ∃ n, ∀ m ≥ n, ∀ x, T.read (e m x) j = T.read (e n x) j

variable [CompactSpace X]

theorem Stable.limit {T : Tests X J} {e : ℕ → X → X} (h : T.Stable e)
    (hc : ∀ n, Continuous (e n)) :
    ∃ f, Continuous f ∧ ∀ x, Tendsto (fun n ↦ e n x) atTop (𝓝 (f x)) := by
  choose n hn using h
  let r (x : X) (j : J) := T.read (e (n j) x) j
  have ht (x) : Tendsto (fun m ↦ T.read (e m x)) atTop (𝓝 (r x)) := by
    apply tendsto_pi_nhds.mpr
    intro j
    exact tendsto_const_nhds.congr' ((eventually_ge_atTop (n j)).mono
      fun m hm ↦ (hn j m hm x).symm)
  have hr : Continuous r := continuous_pi fun j ↦ (T.at_bit j).comp (hc _)
  have hx (x) : r x ∈ range T.read :=
    (isCompact_range T.continuous).isClosed.mem_of_tendsto (ht x)
      (Eventually.of_forall fun _ ↦ mem_range_self _)
  choose f hf using hx
  refine ⟨f, T.embedding.continuous_iff.mpr ?_, fun x ↦ T.embedding.tendsto_nhds_iff.mpr ?_⟩
  · rwa [show T.read ∘ f = r from funext hf]
  rw [hf]
  exact ht x

omit [CompactSpace X] in
private theorem compose {e : ℕ → X ≃ₜ X}
    (hs : T.Stable (fun n ↦ e n)) {f g : X → X}
    (hf : ∀ x, Tendsto (fun n ↦ e n x) atTop (𝓝 (f x)))
    (hg : ∀ x, Tendsto (fun n ↦ (e n).symm x) atTop (𝓝 (g x))) :
    LeftInverse f g := by
  intro y
  apply T.injective
  funext j
  obtain ⟨n, hn⟩ := hs j
  have he (x) : T.read (f x) j = T.read (e n x) j := by
    refine tendsto_nhds_unique (((T.at_bit j).tendsto _).comp (hf x)) ?_
    exact tendsto_const_nhds.congr' <| (eventually_ge_atTop n).mono fun m hm ↦ (hn m hm x).symm
  rw [he]
  have hc := (T.at_bit j).comp (e n).continuous
  refine tendsto_nhds_unique ((hc.tendsto _).comp (hg y)) ?_
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_ge_atTop n] with m hm
  change T.read y j = T.read (e n ((e m).symm y)) j
  rw [← hn m hm]
  exact congrArg (fun z ↦ T.read z j) ((e m).apply_symm_apply y).symm

theorem homeomorphism {e : ℕ → X ≃ₜ X}
    (hs : T.Stable fun n ↦ e n) (ht : T.Stable fun n ↦ (e n).symm) :
    ∃ a : X ≃ₜ X, ∀ x, Tendsto (fun n ↦ e n x) atTop (𝓝 (a x)) := by
  obtain ⟨f, hc, hf⟩ := hs.limit fun n ↦ (e n).continuous
  obtain ⟨g, hd, hg⟩ := ht.limit fun n ↦ (e n).symm.continuous
  exact ⟨⟨⟨f, g, T.compose (e := fun n ↦ (e n).symm) ht hg hf,
    T.compose (e := e) hs hf hg⟩, hc, hd⟩, hf⟩

end Tests

end TopologyByExample.SplitPower
