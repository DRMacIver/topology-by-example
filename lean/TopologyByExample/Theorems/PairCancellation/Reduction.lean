/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Transport
public import TopologyByExample.Theorems.PairCancellation.Induction
public import TopologyByExample.Theorems.PlaneContacts.Dimension
import TopologyByExample.Theorems.FixedPointCancellation.Three.Forward.Target
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Reducing pair cancellation to relative arc transport

Use a target movement supported in a thin neighbourhood of the
axis. Composing it with the inverse of the given isotopy supplies
the required ambient motion. Both motions fix the endpoints, and
the final maps agree on neighbourhoods there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

open Sweep

variable {X : Type} [MetricSpace X] [CompactSpace X]

/-- It suffices to cancel a pair in the presence of a motion stationary
near the ends carrying the image arc to the desired forward position. -/
theorem radial_of_motion
    (h : ∀ {e : Space → X} {O W : Set X} {J G : Isotopy X}, IsOpenEmbedding e →
      IsOpen W → e 0 ∈ W → e (1, 0) ∈ W → (∀ t x, x ∈ W → G.map t x = x) →
      IsOpen O → J ∈ Isotopy.supportedIn O → (∀ s ∈ Icc (0 : ℝ) 1, e (s, 0) ∈ O) →
      (∀ x ∈ O, J.map 1 x = x → x = e 0 ∨ x = e (1, 0)) →
      (∀ t s, s ∈ Ioo (0 : ℝ) 1 → G.map t (J.map 1 (e (s, 0))) ∈ O) →
      Radial (J.map 1) e → Advances (G.map 1 ∘ J.map 1) e →
      Removable (J.map 1) O (e 0) (e (1, 0))) : RadialRemoval X := by
  intro e O J he ho ha hs hx hy hf h₀ h₁
  obtain ⟨T, ht, ht₀, ht₁, ht₀', ht₁', hm⟩ := forward_target he ho ha
  let G := J.inverse.trans T
  have hg : G ∈ Isotopy.supportedIn O :=
    Isotopy.trans_mem_supportedIn (Isotopy.inverse_mem_supportedIn hs) ht
  have hl : G.map 1 =ᶠ[𝓝 (e (0, 0))] id := relative_last he (hx 1) (by
    filter_upwards [h₀, ht₀'] with z hz hz'
    exact hz'.trans hz.symm)
  have hl' : G.map 1 =ᶠ[𝓝 (e (1, 0))] id := relative_last he (hy 1) (by
    filter_upwards [h₁, ht₁'] with z hz hz'
    exact hz'.trans hz.symm)
  obtain ⟨D, K, W, hd, hk, hw, hw₀, hw₁, hs', heq⟩ := collars he ho
    (ha 0 ⟨le_rfl, zero_le_one⟩) (ha 1 ⟨zero_le_one, le_rfl⟩)
    hf h₀ h₁ hg (relative_at hx ht₀) (relative_at hy ht₁) hl hl'
  let f := (J.map 1).trans (D.map 1)
  have hf' (z) (hz : z ∈ O) (hfix : f z = z) : z = e 0 ∨ z = e (1, 0) :=
    hf z hz ((hd.fixed z).mp hfix)
  have ht' (t) (s) (hz : s ∈ Ioo (0 : ℝ) 1) : K.map t (f (e (s, 0))) ∈ O :=
    Isotopy.mapsTo_supportedIn hk _ (Isotopy.mapsTo_supportedIn hd.support _
      (Isotopy.mapsTo_supportedIn hs _ (ha s (Ioo_subset_Icc_self hz))))
  have hh (x) : K.map 1 (f x) = T.map 1 x :=
    (heq (J.map 1 x)).trans (congrArg (T.map 1) ((J.map 1).symm_apply_apply x))
  have hmv : Advances (K.map 1 ∘ f) e := by
    intro s hss
    rw [comp_apply, hh]
    exact hm s hss
  have hr : Radial (J.map 1) e := ⟨h₀, h₁⟩
  have hJ := Isotopy.trans_mem_supportedIn hs hd.support
  exact (h he hw hw₀ hw₁ hs' ho hJ ha hf' ht' (hr.post he hd) hmv).post
    hd.support hd.fixed hd.last

/-- A relative realization of the axis movement suffices for radial cancellation. -/
theorem Transport.radial (h : Transport X) : RadialRemoval X := by
  apply radial_of_motion
  intro e O W J G he hw hx hy hg ho hj ha hf ht hr hm
  exact h.remove he hw hx hy hg ho (Isotopy.mapsTo_supportedIn hj 1) ha hf ht hr hm

/-- Relative arc transport suffices for a fixed-point-free motion in dimension three. -/
theorem Transport.free [ConnectedSpace X] [CWComplexSpace X] (h : Transport X)
    (hc : ∀ x : X, ∃ e : V 3 → X, IsOpenEmbedding e ∧ e 0 = x)
    (hχ : EulerCharacteristicZeroSpace X) : ∃ F : Isotopy X, ∀ x, F.map 1 x ≠ x :=
  RadialRemoval.reduce h.radial (sweep_of_two le_rfl) hc hχ

assert_standard_axioms Transport.free

end TopologyByExample.FixedPointIndex.Cancellation.Three
