/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.FiniteSums
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Selecting a pointwise limit with exactly the original fixed points

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.PlanarLipschitz

attribute [local instance] Ultrafilter.add

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- The pointwise limit of the iterates of f along U. -/
def powerLimit (U : Ultrafilter ℕ) (f : X → X) (x : X) :=
  (U.map (fun n ↦ f^[n] x)).lim

omit [T2Space X] in
theorem tendsto_powerLimit (U : Ultrafilter ℕ) (f : X → X) (x : X) :
    Tendsto (fun n ↦ f^[n] x) (U : Filter ℕ) (𝓝 (powerLimit U f x)) :=
  (U.map (fun n ↦ f^[n] x)).le_nhds_lim

/-- Continuous maps commuting with f commute with every such limit. -/
theorem commute_powerLimit (U : Ultrafilter ℕ) {f g : X → X} (hg : Continuous g)
    (hc : Function.Commute g f) : Function.Commute g (powerLimit U f) := by
  intro x
  have h := ((hg.tendsto _).comp (tendsto_powerLimit U f x)).congr'
    (Eventually.of_forall fun n ↦ hc.iterate_right n x)
  exact tendsto_nhds_unique h (tendsto_powerLimit U f (g x))

/-- Addition of ultrafilters produces composition of power limits. -/
theorem powerLimit_add (U V : Ultrafilter ℕ) {f : X → X} (hf : Continuous f) (x : X) :
    powerLimit (U + V) f x = powerLimit U f (powerLimit V f x) := by
  refine tendsto_nhds_unique (tendsto_powerLimit (U + V) f x) ?_
  intro S hs
  obtain ⟨T, ht, hto, hm⟩ := mem_nhds_iff.mp hs
  change ∀ᶠ n in ((U + V : Ultrafilter ℕ) : Filter ℕ), f^[n] x ∈ S
  rw [Ultrafilter.eventually_add]
  have he : ∀ᶠ n in (U : Filter ℕ), f^[n] (powerLimit V f x) ∈ T :=
    (tendsto_powerLimit U f _).eventually (hto.mem_nhds hm)
  filter_upwards [he] with n hn
  have he' := (((hf.iterate n).tendsto _).comp (tendsto_powerLimit V f x)).eventually
    (hto.mem_nhds hn)
  filter_upwards [he'] with m h
  rw [iterate_add_apply]
  exact ht h

/-- A limit of the powers taken one step after an idempotent limit
has precisely the same fixed points as the original map. -/
theorem next_fixed_iff {U : Ultrafilter ℕ} (hu : U + U = U) {f : X → X}
    (hf : Continuous f) (x : X) : f (powerLimit U f x) = x ↔ f x = x := by
  have hp := powerLimit_add U U hf x
  rw [hu] at hp
  have hc := commute_powerLimit U hf (Function.Commute.refl f)
  constructor
  · intro h
    have he : powerLimit U f x = x := by
      calc
        powerLimit U f x = powerLimit U f (f (powerLimit U f x)) :=
          congrArg (powerLimit U f) h.symm
        _ = f (powerLimit U f (powerLimit U f x)) := (hc _).symm
        _ = x := by rw [← hp, h]
    rwa [he] at h
  intro h
  have he : powerLimit U f x = x := tendsto_nhds_unique (tendsto_powerLimit U f x)
    (tendsto_const_nhds.congr' (Eventually.of_forall fun n ↦
      (iterate_fixed h n).symm))
  rwa [he]

/-- The selected map is approached pointwise by arbitrarily late
successors of finite sums of prescribed positive integers. It has
the same fixed points and preserves the continuous centralizer. -/
theorem select_limit {a : Stream' ℕ} (ha : ∀ i, 0 < a i)
    {f : X → X} (hf : Continuous f) :
    ∃ g : X → X, (∀ x, g x = x ↔ f x = x) ∧
      (∀ h : X → X, Continuous h → Function.Commute h f → Function.Commute h g) ∧
      ∀ S : Set (X → X), IsClosed S →
        (∀ᶠ n : ℕ in atTop, Hindman.FS a n → f^[n + 1] ∈ S) → g ∈ S := by
  obtain ⟨U, hu, ht, hs⟩ := idempotent_finite_sums ha
  refine ⟨f ∘ powerLimit U f, next_fixed_iff hu hf, ?_, ?_⟩
  · intro h hh hc x
    exact (hc _).trans (congrArg f (commute_powerLimit U hh hc x))
  intro S hS he
  have hl : Tendsto (fun n ↦ f^[n + 1]) (U : Filter ℕ) (𝓝 (f ∘ powerLimit U f)) := by
    apply tendsto_pi_nhds.mpr
    intro x
    simpa only [iterate_succ_apply', Function.comp_def] using
      (hf.tendsto _).comp (tendsto_powerLimit U f x)
  exact hS.mem_of_tendsto hl (hs.mp (he.filter_mono ht))

end TopologyByExample.PlanarLipschitz
