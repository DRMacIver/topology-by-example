/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Steps.Cone.Decisions
public import TopologyByExample.Forcing.Capture.Frame.Formula.Panel
public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.Device

/-!
# An internal predicate for cone guides

A guide on a positive cone is an ultrafilter on the restricted tests,
consisting of conditions, with limits on the whole configuration
space. This description can be used directly in internal choices and
reflection arguments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Capture.Trace CaptureTraces CaptureFrame

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X m S B D I A U : ZFSet.{u}}

namespace CaptureFormula

/-- The requirements on a single measurable filter of conditions. -/
def Guiding (S B D I U : ZFSet.{u}) :=
  TestFilter B D U ∧ U ⊆ I ∧ Limits S B U

theorem guiding_def (hs : S ∈ V) (hb : B ∈ V) (hd : D ∈ V) (hi : I ∈ V) :
    Definable1 V (Guiding S B D I) := by
  have ht : Definable3 V TestFilter := CaptureSmall.Program.internal testFilter
  have hl : Definable3 V Limits := CaptureSmall.Program.internal limits
  unfold Guiding
  zfdef [ht, hl]

end CaptureFormula

namespace PositiveCone

open CaptureFormula (Guiding limits_of_sub)

variable {C : PositiveCone V X m}

/-- A test supported on a cone is Borel on the tuple space. -/
theorem borel_of_test (h : Base V X S) (ha : A ∈ tests V X S) (hs : A ⊆ C.base) :
    A ∈ borel V X m := by
  have he : ZFSet.sep (fun t ↦ t ∈ A) (tuples V X m) = A := by
    ext z
    exact ZFSet.mem_sep.trans (and_iff_right_of_imp fun hz ↦ C.base_subset (hs hz))
  exact he ▸ h.read_tuples C.arity ha

/-- A guide is an ultrafilter on the tests restricted to the cone. -/
theorem Guide.testFilter (g : C.Guide U) (h : Base V X S) (hs : Sections V X) :
    TestFilter (tests V X S) C.base U := by
  have ht : U ⊆ tests V X S := fun _ ha ↦
    h.tuple_borel hs C.arity (C.borel_of_mem (g.filter.subset ha))
  have hm (A) (ha : A ∈ U) (D) (hd : D ∈ tests V X S) (hd' : D ⊆ C.base) (had : A ⊆ D) :
      D ∈ U := by
    have hp := g.filter.subset ha
    have hq := C.mem_iff.mpr ⟨borel_of_test h hd hd', CaptureStart.positive_mono (C.pos hp) had,
      hd'⟩
    exact g.filter.upward ha hq ((C.le_iff hp hq).mpr had)
  refine ⟨ht, fun _ ha ↦ C.sub (g.filter.subset ha), g.filter.one_mem, ?_, hm,
    fun _ ha hsub ↦ g.decide _ (borel_of_test h ha hsub) hsub,
    fun _ ha ↦ C.sets.nonempty (g.filter.subset ha)⟩
  intro A ha D hd
  obtain ⟨p, hp, hpA, hpD⟩ := g.filter.directed ha hd
  have a := h.algebra hs
  have hi : A ∩ D ∈ tests V X S := a.sep (ht ha) (Read.pred a (ht hd) (.var 0))
  exact hm _ hp _ hi (fun _ hz ↦ C.sub (g.filter.subset ha) (ZFSet.mem_inter.mp hz).1)
    fun _ hz ↦ ZFSet.mem_inter.mpr ⟨C.sets.subset hpA hz, C.sets.subset hpD hz⟩

/-- This internal formula detects precisely the guides on a cone. -/
theorem guiding_iff (h : Base V X S) (hs : Sections V X) (hu : U ∈ V) :
    Guiding S (tests V X S) C.base C.poset.P U ↔ C.Guide U := by
  have hh : U ⊆ C.poset.P → ∀ A ∈ U, A ⊆ S := fun hU _ ha _ hz ↦
    h.tuples_sub C.arity (C.tuple (hU ha) hz)
  constructor
  · rintro ⟨ht, hp, hl⟩
    refine C.guide_of_testGuide (Γ := fun _ _ ↦ True) h hs
      ⟨ht, hu, (limits_of_sub (h.algebra hs) (hh hp)).mp hl, ?_,
        fun _ _ ↦ ⟨_, ht.univ, fun _ _ ↦ trivial⟩⟩
    exact fun _ ha ↦ CaptureStart.positive_mono (C.pos (hp ha)) fun _ hz ↦
      ZFSet.mem_sep.mpr ⟨ht.sub _ ha hz, hz⟩
  intro g
  have hp : U ⊆ C.poset.P := fun _ ha ↦ g.filter.subset ha
  exact ⟨g.testFilter h hs, hp, (limits_of_sub (h.algebra hs) (hh hp)).mpr (g.measurable h hs)⟩

end PositiveCone

end TopologyByExample.Forcing
