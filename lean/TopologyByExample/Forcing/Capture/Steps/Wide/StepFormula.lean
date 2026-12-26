/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reading.RelationFormula
public import TopologyByExample.Forcing.Boolean.Reading.Uniform
public import TopologyByExample.Forcing.Capture.Iteration.Basic.RowFormula
public import TopologyByExample.Forcing.Capture.Steps.Wide.OrderFormula
public import TopologyByExample.Forcing.Capture.Steps.Wide.TaskReading

/-!
# A single local test for guided iterations

A requirement on the guide family in the extension gives a test on rows
in the model before forcing. The test recovers the current poset, reads
the scheduled request and asks for a name for the family together with
a table of names for its members. Only comparisons from the table enter
the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns


open CaptureIteration

open TreePoset ForcingPoset CaptureFormula

/-- The domain for requests, the calendar and the parameter for the requirement. -/
def parameters (T d Z : ZFSet.{u}) := ZFSet.pair T (ZFSet.pair d Z)

theorem parameters_mem {V : Set ZFSet.{u}} [TransitiveModel V] {T d Z : ZFSet.{u}}
    (ht : T ∈ V) (hd : d ∈ V) (hz : Z ∈ V) : parameters T d Z ∈ V :=
  pair_mem ht (pair_mem hd hz)

/-- An accepted row, given the order and the name of the request. -/
def Accepted (R : Requirement.{u}) (V : Set ZFSet.{u}) [TransitiveModel V]
    (A L Z i r y : ZFSet.{u}) : Prop :=
  ∃ W ∈ V, IsName A W ∧ R.Forced V A L ∅ W (check ∅ Z) (check ∅ i) r ∧
    ∃ X ∈ V, TableCode V ∅ A L W (aleph1In V) (aleph1In V) X ∧ y = row V A L X true

theorem uniform_accepted (R : Requirement.{u}) : Uniform.{u} fun V _ ρ ↦
    Accepted R V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  unfold Accepted
  uform_auto [Uniform.isName, R.uniform_forced, Term.checkName, uniform_tableCode,
    row_term true]

/-- The rule for choosing the next comparison row over a preparation generic. -/
def step (R : Requirement.{u}) : Requirement.{u} where
  test V _ y z f G := ∃ T ∈ V, ∃ d ∈ V, ∃ Z ∈ V, z = parameters T d Z ∧
    ∃ A ∈ V, ∃ L ∈ V, Current V f G A L ∧ ∃ r ∈ V,
      RelationCode V ∅ A T (requested d (dom f) G) r ∧ Accepted R V A L Z (dom f) r y
  uniform := by
    unfold parameters requested
    uform_auto [uniform_current, uniform_relationCode, uniform_accepted R]

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {Z i f d T G r y : ZFSet.{u}} (R : Requirement.{u})

/-- What the family must do in the intermediate models. -/
def Serves (W : P.Name) (Z i r : ZFSet.{u}) : Prop :=
  ∀ H (hh : IsGeneric P H), R.test (M.extend _ hh).carrier (W.eval hh) Z i (val H r)

/-- The semantic content of a comparison row over the current order. -/
def PresentsRow (P : ForcingPoset M.carrier) (Z i r y : ZFSet.{u}) : Prop :=
  ∃ W : P.Name, ∃ X, Serves R W Z i r ∧
    P.NameTable (aleph1In M.carrier) (aleph1In M.carrier) X W.row ∧
    y = row M.carrier P.P P.le X true

theorem accepted_iff (ho : P.one = ∅) (hz : Z ∈ M.carrier) (hi : i ∈ M.carrier)
    (hr : CaptureIteration.Name P r) :
    Accepted R M.carrier P.P P.le Z i r y ↔ PresentsRow R P Z i r y := by
  have hf (W : P.Name) :
      R.Forced M.carrier P.P P.le ∅ W.code (check ∅ Z) (check ∅ i) r ↔
        Serves R W Z i r := by
    rw [R.forced_iff ⟨W.mem, W.isName⟩ (check_name ho hz) (check_name ho hi) hr
      (ho ▸ P.one_mem_P)]
    have h (H) (hh : IsGeneric P H) : (∅ : ZFSet.{u}) ∈ H := ho ▸ hh.one_mem
    constructor
    · intro he H hh
      have h' := he H hh (h H hh)
      rwa [val_check (h H hh), val_check (h H hh)] at h'
    intro he H hh h0
    rw [val_check h0, val_check h0]
    exact he H hh
  have ht (W : P.Name) (X) (hx : X ∈ M.carrier) :=
    tableCode_iff W aleph1In_mem aleph1In_mem hx
  simp only [ho] at ht
  constructor
  · rintro ⟨w, hw, hn, hs, X, hx, ht', he⟩
    let W : P.Name := ⟨w, hw, hn⟩
    exact ⟨W, X, (hf W).mp hs, (ht W X hx).mp ht', he⟩
  rintro ⟨W, X, hs, ht', he⟩
  exact ⟨W.code, W.mem, W.isName, (hf W).mpr hs, X, ht'.mem, (ht W X ht'.mem).mpr ht', he⟩

/-- A row passes the test exactly when some family and table present it. -/
theorem step_iff {C : Plan M.carrier true} (I : C.Iter f i) (hf : dom f = i)
    (hi : C.κ = i) (hb : C.B = ZFSet.sUnion G)
    (ht : T ∈ M.carrier) (hd : d ∈ M.carrier) (hz : Z ∈ M.carrier) (hg : G ∈ M.carrier) :
    (step R).test M.carrier y (parameters T d Z) f G ↔
      PresentsRow R I.poset Z i (slot I.poset T d i G) y := by
  have hc := accepted_iff R (P := I.poset) (y := y) rfl hz I.mem
    ⟨slot_mem I.poset ht hd I.mem hg, slot_isName I.poset T d i G⟩
  have hr (r) (h : r ∈ M.carrier) :=
    I.poset.relationCode_iff h ht (requested_mem hd I.mem hg)
  constructor
  · rintro ⟨T', -, d', -, Z', -, h, A, ha, L, hl, hp, r, h', he, hs⟩
    obtain ⟨rfl, hdz⟩ := ZFSet.pair_inj.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hdz
    obtain ⟨rfl, rfl⟩ := (current_iff I hf hi hb ha hl).mp hp
    rw [hf] at he hs
    rw [(hr r h').mp he] at hs
    exact hc.mp hs
  intro h
  have hr' := slot_mem I.poset ht hd I.mem hg
  exact ⟨T, ht, d, hd, Z, hz, rfl, _, I.poset.P_mem, _, I.poset.le_mem,
    (current_iff I hf hi hb I.poset.P_mem I.poset.le_mem).mpr ⟨rfl, rfl⟩,
    _, hr', by rw [hf]; exact (hr _ hr').mpr rfl, by
      rw [hf]
      exact hc.mpr h⟩

end TopologyByExample.Forcing.CaptureWide
