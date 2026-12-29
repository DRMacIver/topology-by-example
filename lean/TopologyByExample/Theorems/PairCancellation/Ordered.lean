/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Prepared
public import TopologyByExample.Theorems.OrderedArc.Extend
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cancelling a pair by a motion of the image arc

Use a moving chart. It suffices to order the active traces,
which can have self-intersections. Neither the forward
invariance of the patch nor the sparsity of returns to a
spanning disk is needed in the cancellation criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

open scoped unitInterval
open TorusTrick OrderedArc Panel

variable {X : Type} [MetricSpace X] {e : Space → X} {f : X ≃ₜ X}
  {O : Set X} {F : I → E → X} {a b : ℝ} {l : ℝ → ℝ}

/-- A family of charts carrying the image arc to a forward
parametrisation of the axis, with all returns between active
points going strictly forward in time, suffices for cancellation. -/
theorem Radial.remove_of_ordered (h : Radial f e) (he : IsOpenEmbedding e)
    (ho : IsOpen O) (ha : ∀ s ∈ Icc (0 : ℝ) 1, e (s, 0) ∈ O)
    (hF : ∀ t, IsOpenEmbedding (F t)) (hc : Continuous fun p : I × E ↦ F p.1 p.2)
    (h₀ : ∀ t, (t, axis 0) ∈ rest F) (h₁ : ∀ t, (t, axis 1) ∈ rest F)
    (hs : ∀ p ∈ tracks F, p.2 ∈ O) (ht : OrderedBy f (tracks F))
    (hmove : ∀ s ∈ Icc (0 : ℝ) 1, ∃ r ∈ Icc (0 : ℝ) 1, ∃ u ∈ Icc (0 : ℝ) 1,
      f (e (s, 0)) = F 0 (axis r) ∧ F 1 (axis r) = e (u, 0) ∧
        (s ∈ Ioo (0 : ℝ) 1 → s < u)) :
    Removable f O (e 0) (e (1, 0)) := by
  obtain ⟨J, hj, heq, hf, hg⟩ := OrderedArc.extend hF hc h₀ h₁ ho hs f.continuous ht
  obtain ⟨K, _, hK, hJ⟩ := hj
  have hp : Preserves f J O :=
    ⟨fun v x hx ↦ hJ v x fun hh ↦ hx (hK hh), hf 1,
      fun x hx ↦ (hg x hx).mono fun _ hy ↦ hy 1⟩
  have hr := h.post he hp
  refine (remove_axis (f := f.trans (J.map 1)) he ho ha ?_ hr.left hr.right).post
    hp.support hp.fixed hp.last
  intro s hs'
  obtain ⟨r, hr, u, hu, hxr, hru, hh⟩ := hmove s hs'
  exact ⟨u, hu, (congrArg (J.map 1) hxr).trans ((heq r hr).trans hru), hh⟩

/-- It is enough to give a motion of the graph to the axis
with ordered returns, preserving the parametrisation. -/
theorem Tent.remove_of_ordered (h : Tent f e O a b l) (hp : Patch f e O)
    (hF : ∀ t, IsOpenEmbedding (F t)) (hc : Continuous fun p : I × E ↦ F p.1 p.2)
    (h₀ : ∀ t, (t, axis 0) ∈ rest F) (h₁ : ∀ t, (t, axis 1) ∈ rest F)
    (hs : ∀ p ∈ tracks F, p.2 ∈ O) (ht : OrderedBy f (tracks F))
    (hb : ∀ s ∈ Icc (0 : ℝ) 1, F 0 (axis s) = e (s, 0, l s))
    (ha : ∀ s ∈ Icc (0 : ℝ) 1, F 1 (axis s) = e (s, 0)) :
    Removable f O (e 0) (e (1, 0)) := by
  refine hp.radial.remove_of_ordered hp.chart hp.region hp.axis hF hc h₀ h₁ hs ht ?_
  intro s hs'
  obtain ⟨r, hr, heq, hh⟩ := h.image s hs'
  exact ⟨r, hr, r, hr, heq.trans (hb _ hr).symm, ha _ hr, hh⟩

assert_standard_axioms Radial.remove_of_ordered
assert_standard_axioms Tent.remove_of_ordered

end TopologyByExample.FixedPointIndex.Cancellation.Three
