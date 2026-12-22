/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFreePoleArms
public import TopologyByExample.Theorems.ArtinianMinSuppression
public import TopologyByExample.Theorems.ArtinianMarkedMotionExtension

/-!
# Control of isolated points in the paired model

One predecessor at each isolated point removes every cut because there
are no closed points. The exchange still moves all marked points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.ArtinianEnds.End.FreePoles

universe u

open MarkedFibres.Moving ChainAttachment

variable {X T : Type u} [TopologicalSpace X] [TopologicalSpace T]

/-- In a model with marked isolated points we can keep these but
remove all cuts, by pulling back the marks along the new chains. -/
theorem Model.remove [Infinite T] {C : Prop} (h : Model X T True C) : Model X T True False := by
  obtain ⟨E, t, g, P, hm, hctrl, hf⟩ := h
  have := g.artinian
  have := g.t0
  have := g.infinite
  have := g.connected
  have : Finite (MinChains.Marks E) := MinChains.finite_marks
  let Y := MinChains.Extension E 0
  obtain ⟨d, -, -, -, -, -, -, -, -, he, -, hd, hl, -⟩ := MinChains.suppression (X := E) 0
  have k : Body X T Y := g.transport d (hd.mpr g.dimension) (hl.mpr g.large)
    (mt he.mp g.separation)
  have : PreconnectedSpace Y := k.connected
  have hc : ¬HasCutPoint Y := fun h ↦ (MinChains.cut_iff.mp h).elim
    (fun z hz ↦ g.noClosed ⟨z, hz.1⟩)
  let Q := P ∘ (project : Y → E)
  obtain ⟨ext, hh⟩ := attached (MinChains.preserves (k := 0)) MinChains.incomparable
    MinChains.permuted hm
  obtain ⟨x, hx⟩ := hm.omitted
  obtain ⟨y, hy, -, hpy⟩ := hm.high
  let i : MinChains.Marks E := ⟨y, hy⟩
  have hi : IsOpen ({arm i 0} : Set Y) := by
    rw [show ({arm i 0} : Set Y) = range (arm i) by
      ext z
      exact ⟨fun h ↦ ⟨0, Eq.symm h⟩, fun ⟨j, hj⟩ ↦ hj.symm.trans
        (congrArg (arm i) (show j = 0 by omega))⟩]
    exact open_arm _
  refine ⟨Y, inferInstance, k, Q, ?_, ext.controlled hctrl, ext.finite hf⟩
  refine ⟨⟨old x, hx⟩, hh, ⟨arm i 0, hi, fun h ↦ k.noClosed ⟨_, h⟩, hpy⟩,
    fun _ _ _ ↦ trivial, iff_false_intro ?_, iff_true_intro ?_,
    iff_true_intro ?_, iff_false_intro ?_⟩
  · rintro ⟨z, hz, -⟩
    exact k.noClosed ⟨z, hz⟩
  · exact fun _ _ _ _ _ h _ _ _ ↦ (k.noClosed ⟨_, h⟩).elim
  · exact fun _ h ↦ (k.noClosed ⟨_, h⟩).elim
  rintro ⟨_, z, hz, -⟩
  exact hc ⟨z, hz⟩

/-- The moving set can have no isolated points, isolated cuts, or isolated
points but no cuts. -/
theorem models [Finite X] [T0Space X] [RigidSpace X] [ArtinianSpace T] [Infinite T]
    [T0Space T] [PreconnectedSpace T] [RigidSpace T] [UltraconnectedSpace T]
    {b : T} (hb : ∀ t, b ⤳ t) (ht : ∀ S : Set T, IsClosed S → S.Nonempty → ¬S.Countable)
    {x y : X} (hx : IsOpen ({x} : Set X)) (hy : IsOpen ({y} : Set X)) (hne : x ≠ y) :
    Model X T False False ∧ Model X T True True ∧ Model X T True False := by
  obtain ⟨h, hm⟩ := body hb ht hx hy hne
  have hp := paired hb ht hx hy hne
  exact ⟨⟨_, _, h, marks, hm⟩, hp, hp.remove⟩

end TopologyByExample.ArtinianEnds.End.FreePoles
