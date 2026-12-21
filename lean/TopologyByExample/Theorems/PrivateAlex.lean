/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateExtension
public import Mathlib.Topology.AlexandrovDiscrete

/-!
# The Alexandrov property in private extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PrivateExtension

/-- Arbitrary intersections preserve both conditions for openness in a private extension. -/
theorem alexandrov {X : Type*} [TopologicalSpace X] [AlexandrovDiscrete X] :
    AlexandrovDiscrete (PrivateExtension X) where
  isOpen_sInter S h := by
    constructor
    · rw [preimage_sInter]
      exact isOpen_iInter₂ fun s hs ↦ (h s hs).1
    intro x hx i
    exact mem_sInter.mpr fun s hs ↦ (h s hs).2 x (mem_sInter.mp hx s hs) i

/-- The converse follows by restricting to the original points. -/
theorem alexandrovDiscrete_iff {X : Type*} [TopologicalSpace X] :
    AlexandrovDiscrete (PrivateExtension X) ↔ AlexandrovDiscrete X :=
  ⟨fun _ ↦ embedding.isInducing.alexandrovDiscrete, fun _ ↦ alexandrov⟩

end TopologyByExample.PrivateExtension
