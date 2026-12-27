/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.StageSystem

/-!
# Coded surjections from the ordinal keys

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Record Expr CantorColouring

variable {L : Type} [LinearOrder L] [WellFoundedLT L] {f : Table L} {m a g d : L}

/-- One record describes the graph of a surjection onto the ordinals
below d, and its own level lies strictly above d. -/
structure Numbering (f : Table L) (m d : L) (t : Record L) (u : Record L → L) : Prop where
  level : (d : WithBot L) < t.level
  maps : MapsTo u (keys m) (Iio d)
  onto : SurjOn u (keys m) (Iio d)
  answers : ∀ x ∈ keys m, ∀ y, (f t).answer [x, y] ↔ y = mark (u x)

/-- Numberings for every cut above the base. -/
structure Index (f : Table L) (m : L) where
  /-- The record assigned to each cut. -/
  code : L → Record L
  /-- Its interpretation on ordinal markers. -/
  decode : L → Record L → L
  spec : ∀ d, m < d → Numbering f m d (code d) (decode d)

namespace Index

variable (I : Index f m)

/-- Use the numberings to read bounded portions of the target ordinal. -/
def scale (a : L) : Scale (Record L) L := ⟨a, m, keys m, I.decode⟩

/-- A cut high enough to contain every earlier numbering. -/
def ClosedAt (a : L) : Prop := ∀ d < a, I.code d < mark a

/-- Read an ordinal below the target on input of its marker. -/
def ordinal (a : L) : Reading (Record L) L :=
  ⟨1, fun v y ↦ y < a ∧ v = [mark y]⟩

omit [WellFoundedLT L] in
theorem recorded (ha : a ≤ g) (hc : I.ClosedAt a) :
    Recorded (prior f g) (I.scale a) (ordinal a) := by
  refine ⟨?_, fun _ _ _ h ↦ h.1, fun d hd ht ↦ ?_⟩
  · rintro _ _ x y ⟨_, rfl⟩ ⟨_, he⟩
    exact mark_strict.injective (List.cons.inj he).1
  have hh : I.code d < mark g := (hc d ht).trans_le (mark_strict.monotone ha)
  refine ⟨1, [I.code d], [], inside_cons.mpr ⟨hh, inside_nil _⟩, inside_nil _, ?_⟩
  intro x hx v hv _
  obtain ⟨y, rfl⟩ := List.length_eq_one_iff.mp hv
  have hp : I.decode d x < d := (I.spec d hd).maps hx
  change (f (I.code d)).answer [x, y] ↔ I.decode d x < a ∧ [y] = [mark (I.decode d x)]
  rw [(I.spec d hd).answers x hx, and_iff_right (hp.trans (show d < a from ht))]
  simp

end Index

end TopologyByExample.Approachability
