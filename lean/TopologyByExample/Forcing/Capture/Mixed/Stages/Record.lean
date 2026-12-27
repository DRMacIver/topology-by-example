/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.CheckTerm
public import TopologyByExample.Forcing.Capture.Mixed.Canonical.Recipe
import TopologyByExample.Forcing.Boolean.Equality

/-!
# Coding an order and the canonical second-stage names

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStages

open TransitiveModel TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}

/-- Three components of an order, or names for those components. -/
def triple (a b c : ZFSet.{u}) := ZFSet.pair a (ZFSet.pair b c)

/-- The triple is formed within the model. -/
theorem triple_mem (ha : a ∈ V) (hb : b ∈ V) (hc : c ∈ V) : triple a b c ∈ V :=
  pair_mem ha (pair_mem hb hc)

/-- Data recovered from an ordered triple. -/
def Read (V : Set ZFSet.{u}) (Z : ZFSet.{u}) (S : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) :
    Prop := ∃ a ∈ V, ∃ b ∈ V, ∃ c ∈ V, Z = triple a b c ∧ S a b c

omit [TransitiveModel V] in
/-- Unpack a triple of parameters. -/
theorem read_iff {S : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (ha : a ∈ V) (hb : b ∈ V) (hc : c ∈ V) : Read V (triple a b c) S ↔ S a b c := by
  refine ⟨?_, fun h ↦ ⟨_, ha, _, hb, _, hc, rfl, h⟩⟩
  rintro ⟨_, -, _, -, _, -, he, h⟩
  simp only [triple, ZFSet.pair_inj] at he
  obtain ⟨rfl, rfl, rfl⟩ := he
  exact h

/-- The code of the forcing order. -/
def record (P : ForcingPoset V) := triple P.P P.le P.one

/-- The code belongs to the same universe as its order. -/
theorem record_mem (P : ForcingPoset V) : record P ∈ V :=
  triple_mem P.P_mem P.le_mem P.one_mem

/-- The code does not depend on the model in which the order is regarded. -/
theorem record_lift_congr {W U : Set ZFSet.{u}} [TransitiveModel W] [TransitiveModel U]
    (e : P = Q) (h : V ⊆ W) (h' : V ⊆ U) : record (P.lift h) = record (Q.lift h') := by
  subst e
  rfl

/-- Equality of codes entails equality of the forcing orders. -/
theorem record_inj (he : record P = record Q) : P = Q := by
  simp only [record, triple, ZFSet.pair_inj] at he
  exact ForcingPoset.ext_fields he.1 he.2.1 he.2.2

/-- A poset is determined by its order and its largest element. -/
theorem record_ext {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {P : ForcingPoset V} {Q : ForcingPoset W} (hl : P.le = Q.le) (h : P.one = Q.one) :
    record P = record Q := by
  have h' {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V) (x) :
      x ∈ P.P ↔ ZFSet.pair x x ∈ P.le := ⟨P.le_refl x, fun h ↦ ForcingPoset.Le.mem_left h⟩
  have he : P.P = Q.P := ZFSet.ext fun x ↦ by rw [h' P, h' Q, hl]
  rw [record, record, he, hl, h]

/-- Unpack the parameters of a forcing. -/
theorem read_record (P : ForcingPoset V) {S : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} :
    Read V (record P) S ↔ S P.P P.le P.one := read_iff P.P_mem P.le_mem P.one_mem

/-- A check name can be used as a term in a uniform formula. -/
theorem checkTerm {f : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hf : Term f) : Term fun V _ ρ ↦ check ∅ (f V ρ) :=
  Term.checkName .empty hf

/-- Codes of the three names chosen from the recipe, applied to the check
names of the three components of a ground-model order. -/
def Names (Φ : Recipe.{u}) (V : Set ZFSet.{u}) (U T Y : ZFSet.{u}) : Prop :=
  Read V U fun A L o ↦ Read V T fun B K t ↦
    ∃ b ∈ V, ∃ c ∈ V, ∃ d ∈ V,
    b = check ∅ B ∧ c = check ∅ K ∧ d = check ∅ t ∧
    Read V Y fun x y z ↦
      Canonical Φ.points V A L o b c d x ∧
      Canonical Φ.order V A L o b c d y ∧
      Canonical Φ.top V A L o b c d z

/-- The formula for the chosen names works throughout the iteration. -/
theorem names (Φ : Recipe.{u}) : Uniform.{u} fun V _ ρ ↦ Names Φ V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Names Read triple
  uform [checkTerm, canonical Φ.points, canonical Φ.order, canonical Φ.top]

variable {P Q : ForcingPoset M.carrier} {R : ForcedPosetData M P}

/-- Apply the recipe to the check names of the indicated order. -/
abbrev Uses (Φ : Recipe.{u}) (Q : ForcingPoset M.carrier) (R : ForcedPosetData M P) :=
  CaptureCanonical.Data Φ P (check ∅ Q.P) (check ∅ Q.le) (check ∅ Q.one) R

/-- The code of a triple of names. -/
def named (R : ForcedPosetData M P) := triple R.qP R.qLe R.qOne

/-- A triple of names belongs to the ground model. -/
theorem named_mem (R : ForcedPosetData M P) : named R ∈ M.carrier :=
  triple_mem R.Q_P_mem R.Q_le_mem R.Q_one_mem

/-- Exactness of the name predicate. -/
theorem names_iff (h : Uses Φ Q R) :
    Names Φ M.carrier (record P) (record Q) Y ↔ Y = named R := by
  rw [Names, read_record, read_record]
  constructor
  · rintro ⟨_, -, _, -, _, -, rfl, rfl, rfl, x, hx, y, hy, z, hz, rfl, hv, hw, hu⟩
    rw [CaptureCanonical.unique hx R.Q_P_mem hv h.points,
      CaptureCanonical.unique hy R.Q_le_mem hw h.order,
      CaptureCanonical.unique hz R.Q_one_mem hu h.top]
    rfl
  rintro rfl
  exact ⟨_, check_mem (empty_mem _) Q.P_mem, _, check_mem (empty_mem _) Q.le_mem,
    _, check_mem (empty_mem _) Q.one_mem, rfl, rfl, rfl, _, R.Q_P_mem, _, R.Q_le_mem,
    _, R.Q_one_mem, rfl, h.points, h.order, h.top⟩

end TopologyByExample.Forcing.CaptureStages
