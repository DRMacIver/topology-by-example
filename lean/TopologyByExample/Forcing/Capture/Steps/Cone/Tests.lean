/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.JointTests
public import TopologyByExample.Forcing.Capture.Steps.Cone.Countable
public import TopologyByExample.Forcing.Capture.Frame.Fibres.Requests

/-!
# Requests on a positive cone

Treat tuples in the base of the cone as letters. The fibre theorem
tests positivity in every chart. The selected positive family of
initial requests then gives a measurable scheme on the whole
configuration space, by asking for the unit away from the active set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureFrame
open Capture.Trace (Binary Unary code row row_code Read Scheme binary_row)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X S m n : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}
variable (C : PositiveCone V X n)

/-- A predicate on letters holds on a positive part of the cone. -/
def accepts (P : ZFSet.{u} → Prop) : Prop := Positive V X n (ZFSet.sep P C.base)

/-- The base of a cone belongs to the model. -/
theorem base_mem : C.base ∈ V := trans (borel_mem _ C.ground _ C.arity_mem) C.base_borel

/-- Positivity of a family of configuration tests is a configuration test. -/
theorem accepts_test (h : Base V X S) (hs : Sections V X) (hf : FreshSections V X)
    (hr : Binary S (tests V X S) R) : Unary S (tests V X S) fun u ↦ C.accepts (R u) := by
  let Q (u : ZFSet.{u}) := ∀ D ∈ V, D ⊆ X → IsCountableIn V D →
    ∃ z ∈ C.base, Distinct n z ∧ CaptureVertices.Avoids n z D ∧ row (code S R) u z
  have hd : Definable1 V Q := by
    have hx := C.ground
    have hv := C.arity_mem
    have hb := C.base_mem
    have hc := h.test_mem (A := code S R) hr.test
    unfold Q row
    zfdef [definable1_isCountableIn, definable_distinct, definable_avoids]
  have he (u) (hu : u ∈ S) : Q u ↔ C.accepts (R u) := by
    constructor
    · intro hh D hd hs hc
      obtain ⟨z, hz, hd, ha, hr⟩ := hh _ hd hs hc
      have ht := C.base_subset hz
      exact ⟨_, ht, hd, ha, ZFSet.mem_sep.mpr ⟨hz,
        (row_code h.domain hu (h.tuples_sub C.arity ht)).mp hr⟩⟩
    · intro hh D hd hs hc
      obtain ⟨z, ht, hd, ha, hr⟩ := hh _ hd hs hc
      obtain ⟨hz, hr⟩ := ZFSet.mem_sep.mp hr
      exact ⟨_, hz, hd, ha, (row_code h.domain hu (h.tuples_sub C.arity ht)).mpr hr⟩
  have ht : Check V X S Q := by
    refine h.check hd fun a ha p hp ↦ ?_
    have hg := (BorelPair.right C.ground C.arity C.base_borel).and
      (h.binary_chart hr ha C.arity hp) C.ground
    refine (hg.sections C.ground h.reals hs hf ha C.arity).1.of_iff fun t ht ↦ ?_
    rw [he _ (h.value (trans omega_mem ha) hp ht), SectionPositive, accepts]
    refine iff_of_eq (congrArg (Positive V X n) (ZFSet.ext fun z ↦ ?_))
    rw [ZFSet.mem_sep, ZFSet.mem_sep]
    exact and_iff_right_of_imp fun h ↦ C.base_subset h.1
  exact (ht.of_iff he).unary (h.algebra hs)

/-- A jointly positive test admits a scheme requiring its sections at
a positive Borel set of parameters. -/
theorem request_scheme (h : Base V X S) (hs : Sections V X) (hf : FreshSections V X)
    (hm : m ∈ ZFSet.omega) (hr : BorelPair V X m n R)
    (hp : JointPositive V X m n fun x z ↦ z ∈ C.base ∧ R x z) :
    ∃ A ∈ borel V X m, Positive V X m A ∧ ∃ Γ, Scheme S (tests V X S) C.accepts Γ ∧
      ∀ x ∈ A, ∀ z ∈ C.base, Γ x z → R x z := by
  obtain ⟨A, ha, hpos, _, hall⟩ :=
    hr.positive_requests C.ground h.reals hs hf hm C.arity C.base_borel hp
  let e := ZFSet.pairSep R (tuples V X m) (tuples V X n)
  let Γ x z := x ∈ A → row e x z
  have ht : Binary S (tests V X S) Γ := Read.imp (h.algebra hs)
    (Read.pred (h.algebra hs) (h.tuple_borel hs hm ha) (.var 0))
    (binary_row (h.algebra hs) (h.joint_test hs hm C.arity hr))
  have he {x z} (hx : x ∈ A) (hz : z ∈ C.base) : row e x z ↔ R x z := by
    rw [row, Filling.pair_mem_pairSep,
      and_iff_right (borel_sub C.ground (trans omega_mem hm) ha hx),
      and_iff_right (C.base_subset hz)]
  refine ⟨_, ha, hpos, Γ, ⟨ht, ?_⟩, fun _ hx _ hz h ↦ (he hx hz).mp (h hx)⟩
  intro t ht
  obtain ⟨k, xs, -, -, hxs⟩ := enumerate_set ht.1
  refine positive_mono (hall k xs) fun z hz ↦ ?_
  obtain ⟨hz, hh⟩ := ZFSet.mem_sep.mp hz
  refine ZFSet.mem_sep.mpr ⟨hz, fun x hx hA ↦ (he hA hz).mpr ?_⟩
  rw [← hxs] at hx
  obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hx
  exact hh i hA

end TopologyByExample.Forcing.PositiveCone
