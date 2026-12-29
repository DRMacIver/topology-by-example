/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitGap.Jobs
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Choosing countably many tests in the extension

Take the two families of tests by choice in the final model. Each individual test
is supplied by a ground separation problem, but the property used for choice refers
only to the actual tower.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitGap

open TransitiveModel OrbitTree OrbitUT

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]
  {X B b c A x z D e : ZFSet.{u}}

local notation "W" => aleph1In V

private theorem collect {P : ZFSet.{u} → ZFSet.{u} → Prop} (hp : Definable2 N P)
    (h : ∀ n ∈ ZFSet.omega, ∃ s ∈ N, s ⊆ ZFSet.omega ∧ P n s) :
    ∃ F ∈ N, IsCountableIn N F ∧ (∀ s ∈ F, s ⊆ ZFSet.omega) ∧
      ∀ n ∈ ZFSet.omega, ∃ s ∈ F, P n s := by
  have hω := omega_mem (M := N)
  obtain ⟨f, hf, hff, hh⟩ := exists_selector_of_definable hω (powersetIn_mem hω) hp (by
    intro n hn
    obtain ⟨s, hs, ht, hq⟩ := h n hn
    exact ⟨s, (mem_powersetIn hω).mpr ⟨hs, ht⟩, hq⟩)
  refine ⟨ran f, ran_mem hf, isCountableIn_ran_of_isFunc_omega hf hff,
    fun _ hs ↦ ((mem_powersetIn hω).mp (ran_subset_of_isFunc hff hs)).2, fun n hn ↦ ?_⟩
  exact ⟨_, mem_ran.mpr ⟨n, pair_apply_mem (isFunction_of_isFunc hff)
    ((dom_eq_of_isFunc hff).symm ▸ hn)⟩, hh n hn⟩

/-- The tests required by the labelled tower criterion are available at each
ground club. -/
theorem Rows.tests (r : Rows V X B b c A) (hs : Separates V N c) (hsub : V ⊆ N)
    (ho : aleph1In N = W) (hz : z ∈ V) (hA : A ∈ N) (hx : x ∈ N)
    (he : ∀ ξ ∈ W, apply x ξ = apply z (node b ξ)) (hd : D ∈ V) (hD : D ⊆ W) :
    ∃ F ∈ N, IsCountableIn N F ∧ (∀ H ∈ F, H ⊆ ZFSet.omega) ∧
      ∃ L ∈ N, IsCountableIn N L ∧ (∀ s ∈ L, s ⊆ ZFSet.omega) ∧ Tests N A x D F L := by
  obtain ⟨e, hem, he'⟩ := exists_slots V
  have hem' := hsub hem
  have hd' := hsub hd
  have ho' := zfNat_mem (M := N) 1
  have hw := hsub (aleph1In_mem (M := V))
  obtain ⟨F, hf, hfc, hfs, hf'⟩ := collect (P := Bit D A x)
    (by unfold Bit Gap Reads; zfdef) fun _ hn ↦ r.bit hs hd hD hz he hn
  obtain ⟨L, hl, hlc, hls, hl'⟩ := collect (P := Interval W D A e)
    (by unfold Interval Uses Gap Selects Reads; zfdef)
    fun _ hn ↦ r.interval hs hd hD hem he' hn
  refine ⟨F, hf, hfc, hfs, L, hl, hlc, hls, fun n hn ↦ ?_, fun γ δ hg a ha d hd hs ht hu ↦ ?_⟩
  · obtain ⟨s, hsf, hbit⟩ := hf' _ hn
    exact ⟨s, hsf, fun γ δ hg ↦ hbit γ hg.1 δ hg.2.1 hg⟩
  rw [ho] at ha hd
  obtain ⟨s, hsl, hint⟩ := hl' _ (he'.value (hD hg.2.1) hd ht hu)
  exact ⟨s, hsl, hint γ hg.1 δ hg.2.1 a ha d hd ⟨hg, hs, ht, hu, rfl⟩⟩

end TopologyByExample.Forcing.OrbitGap
