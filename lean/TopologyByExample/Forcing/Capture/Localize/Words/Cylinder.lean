/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Borel.Segments
public import TopologyByExample.Forcing.Capture.Localize.Lists.Pure
public import TopologyByExample.Forcing.Capture.Iteration.Projection.Operator

/-!
# Events ignoring the pattern factor

An event on the prefix can be read on the product by ignoring
the remaining pattern. In this case support by an arbitrary pattern
is equivalent to ordinary forcing by the first component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureStart
open CaptureLists (Names)
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph countable_range)
open PartitionForcing

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L H z v x U S : ZFSet.{u}}
  {G K : Set ZFSet.{u}} {J : C.Iter f j} {I : C.Iter f i}
  {N : Set ZFSet.{u}} [TransitiveModel N] {c h : ℕ → ℕ}

/-- Read a prefix event on the product. -/
abbrev cylinder (J : C.Iter f j) (T E : ZFSet.{u}) :=
  CaptureLocate.plain J.poset (C.sys.tail J.mem) T E

/-- The second component has no effect. -/
theorem at_cylinder (he : Code J.poset T E) (hb : b ∈ (C.sys.tail J.mem).P) :
    At (cylinder J T E) (ZFSet.pair p b) t ↔ At E p t :=
  CaptureLocate.at_plain he hb

/-- The cylinder is a code. -/
theorem cylinder_code (ht : T ∈ M.carrier) (he : Code J.poset T E) :
    Code J.augmented T (cylinder J T E) :=
  CaptureLocate.plain_code _ ht he

/-- Support of a cylinder amounts to forcing in the prefix alone. -/
theorem supported_cylinder (he : Code J.poset T E) :
    J.Supported s (cylinder J T E) p t ↔ CaptureEvents.Forces J.poset E p t := by
  constructor
  · rintro ⟨b, hb, -, hf⟩ q hq hl
    have h := prodPoset_le_iff.mpr ⟨hl, (.refl hb : (C.sys.tail J.mem).Le b b)⟩
    obtain ⟨r, hr, hrl, ha⟩ := hf _ h.mem_left h
    obtain ⟨v, hv, w, hw, rfl⟩ := ZFSet.mem_prod.mp hr
    exact ⟨_, hv, (prodPoset_le_iff.mp hrl).1, (at_cylinder he hw).mp ha⟩
  intro hf
  refine ⟨∅, (C.sys.tail J.mem).one_mem_P, ZFSet.empty_subset _, ?_⟩
  intro z hz hl
  obtain ⟨q, hq, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨r, hr, hrq, ha⟩ := hf q hq (prodPoset_le_iff.mp hl).1
  exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hr, hw⟩, prodPoset_le_iff.mpr ⟨hrq, .refl hw⟩,
    (at_cylinder he hw).mpr ha⟩

end TopologyByExample.Forcing.CaptureWords
