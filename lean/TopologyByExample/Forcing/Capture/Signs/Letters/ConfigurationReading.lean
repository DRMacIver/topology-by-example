/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.TruthFilter
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Extension
public import TopologyByExample.Forcing.Capture.Frame.Events.Boolean
public import TopologyByExample.Forcing.Capture.Frame.Events.Induction
public import TopologyByExample.Forcing.Capture.Steps.Cone.Value
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Reading configuration tests on a positive cone

Each event naming a configuration test has a reading that is a single
test of the parameter and the cone coordinate. The reading works in
every generic. This permits further substitutions into the parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureFrame CaptureEvents CaptureVertices Filter
open Capture.Trace (row code row_code Read Unary Binary binary_row)

variable {M : CTM.{u}} {X n S t E g I : ZFSet.{u}} {C : PositiveCone M.carrier X n}

/-- Restrict a row of a configuration test to the cone coordinates. -/
theorem row_test (C : PositiveCone M.carrier X n) (h : Base M.carrier X S)
    (hs : Sections M.carrier X) (hg : g ∈ tests M.carrier X S) (ht : t ∈ S) :
    Test M.carrier X n (row g t) := by
  have hp : Unary S (tests M.carrier X S) (row g t) :=
    Read.pred (h.algebra hs) hg (.pair (.const ht) (.var 0))
  exact (h.read_tuples C.arity hp.test).of_iff fun _ hz ↦
    ZFSet.mem_sep.trans (and_iff_right (h.tuples_sub C.arity hz))

/-- The event in each column is read from the corresponding section. -/
def ConfigReading (C : PositiveCone M.carrier X n) (S E g : ZFSet.{u}) :=
  ∀ t ∈ S, ∀ x : C.poset.Generics, Happens E x.val t ↔
    ∀ᶠ z in C.filter x.property, row g t z

private def Records (C : PositiveCone M.carrier X n) (S E g : ZFSet.{u}) :=
  ∀ t ∈ S, ∀ p ∈ C.poset.P, CaptureEvents.Forces C.poset E p t ↔
    ∀ q ∈ C.poset.P, C.poset.Le q p → ∃ r ∈ C.poset.P, C.poset.Le r q ∧ ∀ z ∈ r, row g t z

private theorem records_def (C : PositiveCone M.carrier X n) (hs : S ∈ M.carrier) :
    Definable2 M.carrier (C.Records S) := by
  have hp := C.poset.P_mem
  unfold Records row
  zfdef [def_forces C.poset, definable_le C.poset]

private theorem records_iff (h : Base M.carrier X S) (hs : Sections M.carrier X)
    (he : Code C.poset S E) (hg : g ∈ tests M.carrier X S) :
    C.Records S E g ↔ C.ConfigReading S E g := by
  have hv : C.Records S E g ↔ ∀ t, ∀ ht : t ∈ S,
      he.value (trans h.mem_S ht) = C.value (C.row_test h hs hg ht) := by
    simp only [Records, ForcingPoset.eq_iff_atCondition, Code.le_value_iff, le_value_iff]
  rw [hv]
  simp only [ForcingPoset.eq_iff_point, Code.point_value, point_value]
  exact ⟨fun h t ht x ↦ h _ ht x.val x.property, fun h t ht G hg ↦ h _ ht ⟨G, hg⟩⟩

/-- Simultaneous choice of readings is internal, even for large index sets. -/
theorem config_table (C : PositiveCone M.carrier X n) (h : Base M.carrier X S)
    (hs : Sections M.carrier X) (hi : I ∈ M.carrier)
    (he : ∀ E ∈ I, Code C.poset S E)
    (hr : ∀ E ∈ I, ∃ g ∈ tests M.carrier X S, C.ConfigReading S E g) :
    ∃ f ∈ M.carrier, ZFSet.IsFunc I (tests M.carrier X S) f ∧
      ∀ E ∈ I, C.ConfigReading S E (apply f E) := by
  obtain ⟨f, hf, hv, hw⟩ := exists_selector_of_definable hi (tests_mem h.mem_X h.mem_S)
    (C.records_def h.mem_S) fun E hE ↦ by
      obtain ⟨g, hg, hre⟩ := hr E hE
      exact ⟨_, hg, (records_iff h hs (he E hE) hg).mpr hre⟩
  exact ⟨f, hf, hv, fun E hE ↦ (records_iff h hs (he E hE)
    (apply_mem_codomain hv hE)).mp (hw _ hE)⟩

private theorem config_union (C : PositiveCone M.carrier X n) (h : Base M.carrier X S)
    (hs : Sections M.carrier X) (hi : I ∈ M.carrier) (hc : IsCountableIn M.carrier I)
    (he : ∀ E ∈ I, Code C.poset S E)
    (hr : ∀ E ∈ I, ∃ g ∈ tests M.carrier X S, C.ConfigReading S E g) :
    ∃ g ∈ tests M.carrier X S, C.ConfigReading S (ZFSet.sUnion I) g := by
  obtain ⟨f, hf, hv, hw⟩ := C.config_table h hs hi he hr
  have hsub : ran f ⊆ tests M.carrier X S := fun _ hg ↦
    (ZFSet.pair_mem_prod.mp (hv.1 (mem_ran.mp hg).choose_spec)).2
  refine ⟨_, h.closed.join _ (ran_mem hf) hsub (isCountableIn_ran hi hc hf hv), fun t ht x ↦ ?_⟩
  have ht' := trans h.mem_S ht
  have hd : Definable2 M.carrier fun E z ↦ row (apply f E) t z := by
    unfold row
    zfdef
  have eq z : row (ZFSet.sUnion (ran f)) t z ↔ ∃ E ∈ I, row (apply f E) t z := by
    unfold row
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨g, hg, he⟩
      obtain ⟨E, hE, rfl⟩ := (CohenSymmetry.range_iff hv).mp hg
      exact ⟨E, hE, he⟩
    exact fun ⟨E, hE, hh⟩ ↦ ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hv hE⟩, hh⟩
  rw [happens_union, Filter.eventually_congr (Eventually.of_forall eq),
    C.eventually_ex x.property hi hc hd (fun _ hE ↦ C.row_test h hs (apply_mem_codomain hv hE) ht)]
  exact exists_congr fun E ↦ and_congr_right fun hE ↦ hw _ hE t ht x

/-- One test reads the entire configuration event on the positive cone. -/
theorem read_config (C : PositiveCone M.carrier X n) (h : Base M.carrier X S)
    (hs : Sections M.carrier X) (hc : TraceCCC M.carrier X)
    (he : Named C.poset S (tests M.carrier X S) E) :
    ∃ g ∈ tests M.carrier X S, C.ConfigReading S E g := by
  let a := h.algebra hs
  refine he.induction (Q := fun E ↦ ∃ g ∈ tests M.carrier X S, C.ConfigReading S E g)
    (C.ccc hc) h.basis ?_ ?_ ?_ ?_ ?_
  · intro A ha
    have hp : Binary S (tests M.carrier X S) fun t _ ↦ t ∈ A := Read.pred a ha (.var 0)
    refine ⟨code S (fun t _ ↦ t ∈ A), hp.test, fun _ ht x ↦ ?_⟩
    exact (happens_const x.property.toIsFilter).trans (eventually_const.symm.trans
      (C.eventually_congr x.property fun _ hz ↦
        (row_code (Γ := fun t _ ↦ t ∈ A) h.domain ht (h.tuples_sub C.arity hz)).symm))
  · rintro D hd F hf ⟨g, hg, hr⟩
    obtain ⟨A, ha, heq⟩ := C.represent hc (C.poset.event hd.mem)
    have hp : Binary S (tests M.carrier X S) fun t z ↦ z ∈ A ∧ row g t z :=
      Read.and a (Read.pred a (h.tuple_borel hs C.arity ha) (.var 1)) (binary_row a hg)
    refine ⟨code S (fun t z ↦ z ∈ A ∧ row g t z), hp.test, fun t ht x ↦ ?_⟩
    refine Iff.trans ?_ (C.eventually_congr x.property fun _ hz ↦
      (row_code h.domain ht (h.tuples_sub C.arity hz)).symm)
    rw [happens_mask x.property.toIsFilter hd hf.toCode, eventually_and,
      ← heq _ x.property, IsGeneric.point_event, hr t ht x]
  · rintro F hf ⟨g, hg, hr⟩
    have hp : Binary S (tests M.carrier X S) fun t z ↦ ¬ row g t z :=
      Read.not a (binary_row a hg)
    refine ⟨code S (fun t z ↦ ¬ row g t z), hp.test, fun t ht x ↦ ?_⟩
    refine Iff.trans ?_ (C.eventually_congr x.property fun _ hz ↦
      (row_code h.domain ht (h.tuples_sub C.arity hz)).symm)
    rw [happens_opposite h.mem_S hf.toCode x.property ht, hr _ ht x,
      C.eventually_not x.property (C.row_test h hs hg ht)]
  · exact fun _ hi hcnt ha ↦ C.config_union h hs hi hcnt fun _ hE ↦ (ha _ hE).toCode
  rintro F hf hh ⟨g, hg, hr⟩
  refine ⟨g, hg, fun t ht x ↦ ?_⟩
  rw [← he.toCode.eval_iff, hh.eq h.mem_S he.toCode hf.toCode x.property x.property.one_mem,
    hf.toCode.eval_iff, hr t ht x]

end TopologyByExample.Forcing.PositiveCone
