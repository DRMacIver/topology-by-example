/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Comparison
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Listing
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Replace
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Swap
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# The configuration frame

The section property of the Borel powers gives all the operations needed
for the frame, including the uniform listing and the two forms of replacement
by fresh constants.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X S : ZFSet.{u}}

/-- The frame supplied by the section property. Its action and support are
independent of the model. -/
def Base.frame (h : Base V X S) (hsec : Sections V X) :
    Capture.Trace.Frame V S X (tests V X S) where
  alg := h.algebra hsec
  naturals := h.naturals
  vertices := h.vertices
  small := fun _ ↦ h.small h.reals
  supp := supp X
  finite := fun _ ↦ h.finite
  atom := fun _ ha _ ↦ h.atom ha
  singleton := fun _ ↦ supp_atom
  members := fun _ ↦ h.members
  pair := fun _ _ ↦ h.pair
  occurs := h.occurs
  swap := swap X
  moved := fun _ _ _ ↦ h.swap_mem
  image := fun y d _ hy hd hz ↦ by
    rw [show swap X y d = move X y d from funext fun _ ↦ swap_eq hy hd]
    exact h.image y d hz
  fixed := fun _ _ _ hy hd hz h₁ h₂ ↦ by rw [swap_eq hy hd, h.fixed hz h₁ h₂]
  replace := fun _ _ _ hy hd hz hf ↦ by rw [swap_eq hy hd]; exact h.replace hy hd hz hf
  graph := h.graph_test
  le := Le X
  comp := h.comp
  antisymm := fun _ _ _ _ h₁ h₂ ↦ h₁.2.2.antisymm h₂.2.2
  greatest := greatest h.reals
  list := h.list hsec
  sections := h.sections hsec
  swap_pair := fun y d _ _ hy hd ha hb ↦ by
    rw [swap_eq hy hd, swap_eq hy hd, swap_eq hy hd, h.move_pair y d ha hb]
  substitute := h.substitute hsec

/-- The configuration domain over the same set of vertices can be used
after enlarging the model. -/
theorem Base.lift {W : Set ZFSet.{u}} [TransitiveModel W] (h : Base V X S) (hs : V ⊆ W) :
    Base W X S := by
  refine ⟨h.toHF, hs h.mem_X, fun x hx ↦ ?_⟩
  obtain ⟨hx, hf⟩ := mem_omegaFunsIn.mp (h.reals hx)
  exact mem_omegaFunsIn.mpr ⟨hs hx, hf⟩

/-- A base for any internal set of reals. -/
theorem exists_base (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V) :
    ∃ S, Base V X S := by
  obtain ⟨S, -, h⟩ := exists_hf hx hr
  exact ⟨S, h, hx, hr⟩

end TopologyByExample.Forcing.CaptureFrame
