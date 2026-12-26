/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Honour
public import TopologyByExample.Forcing.Capture.Signs.Small.VariableList

/-!
# The data of one level

Restrict the common labelling tables to a single level. The
ultrafilter at the level recovers both equality and the test for a
constant germ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Germ Program CaptureGuides Levels Filter Walsh


/-- A level together with its ultrafilter and labelling data. -/
structure Station (V : Set ZFSet.{u}) [TransitiveModel V] (S X B : ZFSet.{u}) where
  /-- The domain of parameters. -/
  frame : Frame V S X B
  /-- Availability of all codes. -/
  stored : Stored V S B
  /-- The set of level-indexed arrays. -/
  A : ZFSet.{u}
  /-- Numbering of tests. -/
  r : ZFSet.{u}
  /-- Numbering of arrays. -/
  s : ZFSet.{u}
  /-- Vertices attached to arrays. -/
  w : ZFSet.{u}
  /-- Tag of the current guide. -/
  k : ZFSet.{u}
  /-- Current level. -/
  level : ZFSet.{u}
  /-- The family of ultrafilters. -/
  D : ZFSet.{u}
  /-- The equality table. -/
  E : ZFSet.{u}
  /-- The table of constant germs. -/
  Q : ZFSet.{u}
  /-- The choice of representatives. -/
  c : ZFSet.{u}
  /-- The tag belongs to the space. -/
  tag : k ∈ S
  /-- Each array is available at this level. -/
  avail : ∀ ⦃f⦄, Array S B f → ZFSet.pair level f ∈ A
  /-- The filter at this level is an ultrafilter. -/
  ultra : Ultra V (apply D level)
  /-- Measurability of the ultrafilter. -/
  measurable : Measurable S B (apply D level)
  /-- All labels are well-defined and measurable. -/
  book : Catalogue V S X B A E Q s w c
  /-- The equality table agrees with the filter at this level. -/
  same_iff : ∀ ⦃f g x y⦄, Array S B f → Array S B g → x ∈ S → y ∈ S →
    (same E (ZFSet.pair level f) (ZFSet.pair level g) x y ↔
      Equal (apply D level) f g x y)
  /-- The fixed-value table agrees with the filter at this level. -/
  fixed_iff : ∀ ⦃f x y⦄, Array S B f → x ∈ S → y ∈ S →
    (fixed Q (ZFSet.pair level f) x y ↔ Principal (apply D level) f x y)

open Germ Program CaptureGuides Levels Filter Walsh

namespace Station

variable {α β U W f g x y z t a b u v j i l δ Z Y e : ZFSet.{u}}
  {F : ZFSet.{u} → ℕ → ℕ → Series ℕ} {d : ℕ} {C : ℝ}
  (p : Station V S X B)


/-- The index of a particular array. -/
def key (f : ZFSet.{u}) := ZFSet.pair p.level f

/-- The filter on the usual naturals. -/
abbrev filter := roll p.ultra

/-- The variable assigned to the given germ. -/
def Label (f x z : ZFSet.{u}) :=
  Tagged S p.A p.E p.Q p.s p.w p.c p.k (p.key f) x z

/-- The index of an array lies below this row. -/
def Available (δ f : ZFSet.{u}) := apply p.s (p.key f) ∈ δ

/-- The index of a test lies below this row. -/
def Known (δ e : ZFSet.{u}) := e ∈ early B p.r δ

/-- The row's commitments apply on this pool. -/
def Good (δ W Z : ZFSet.{u}) :=
  W ∈ B ∧ Z ∈ B ∧ ∃ N : Device.{u}, ∃ q Y, N.Correct q ∧ Permitted p.r δ Y W ∧
    Honours N S B p.A p.r p.s p.w q δ p.k Y Z p.D p.E p.Q p.c

theorem unique (hf : Array S B f) (hx : x ∈ S) :
    ∃! z, z ∈ S ∧ p.Label f x z :=
  p.book.tagged p.frame p.tag (p.avail hf) hx

theorem constant (hf : Array S B f) (hx : x ∈ S) (hz : z ∈ S)
    (h : ∀ᶠ i in p.filter, seq f x i = z) : p.Label f x z :=
  .inl ((p.fixed_iff hf hx hz).mpr ((roll_iff p.ultra (fun _ ↦ Iff.rfl)).mp h))

theorem same_label (hf : Array S B f) (hg : Array S B g) (hx : x ∈ S)
    (hy : y ∈ S) (hz : z ∈ S) (ha : a ∈ S) (hf' : p.Label f x z) (hg' : p.Label g y a)
    (h : ∀ᶠ i in p.filter, seq f x i = seq g y i) : z = a := by
  have he : Equal (apply p.D p.level) f g x y :=
    (roll_iff p.ultra (fun _ ↦ Iff.rfl)).mp h
  exact (p.unique hg hy).unique ⟨hz, p.book.same_tagged p.frame.alg (p.avail hf)
    (p.avail hg) hx hy hz ((p.same_iff hf hg hx hy).mpr he) hf'⟩ ⟨ha, hg'⟩

theorem fixed_spec (hf : Array S B f) (hx : x ∈ S) (hz : z ∈ S)
    (h : fixed p.Q (p.key f) x z) : ∀ᶠ i in p.filter, seq f x i = z :=
  (roll_iff p.ultra (fun _ ↦ Iff.rfl)).mpr ((p.fixed_iff hf hx hz).mp h)

theorem distinct (hf : Array S B f) (hg : Array S B g) (hx : x ∈ S)
    (hy : y ∈ S) (hz : z ∈ S) (ha : a ∈ S) (hf' : p.Label f x z) (hg' : p.Label g y a)
    (hne : z ≠ a) : ∀ᶠ i in p.filter, seq f x i ≠ seq g y i := by
  have hf'' := trans p.stored.tests hf.mem
  have hg'' := trans p.stored.tests hg.mem
  have hx' := trans p.stored.domain hx
  have hy' := trans p.stored.domain hy
  have hd : Definable1 V fun l ↦ atLetter f x l = atLetter g y l := by
    unfold atLetter
    zfdef [CaptureVertices.def_app, CaptureVertices.app_mem]
  rcases Levels.decide p.ultra hd with he | he
  · exact (hne (p.same_label hf hg hx hy hz ha hf' hg'
      ((roll_iff p.ultra (fun _ ↦ Iff.rfl)).mpr he))).elim
  exact (roll_iff p.ultra (fun _ ↦ Iff.rfl)).mpr he

end Station

end TopologyByExample.Forcing.CaptureSmall
