/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Domain
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Forms

/-!
# The support of a configuration

Stop descending through the members of a set when a vertex is reached.
For an expression evaluated at vertices the resulting support is precisely
the image of its labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

universe v

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X S x a b y : ZFSet.{u}}

/-- A configuration domain over an internal set of Baire space reals. -/
structure Base (V : Set ZFSet.{u}) [TransitiveModel V] (X S : ZFSet.{u}) : Prop
    extends HF X S where
  mem_X : X ∈ V
  reals : X ⊆ omegaFunsIn V

/-- Support relative to a set of atoms. -/
def supp (X : ZFSet.{u}) : ZFSet.{u} → Set ZFSet.{u} := by
  classical
  exact ZFSet.mem_wf.fix fun a recs ↦
    if a ∈ X then {a} else {x | ∃ b, ∃ h : b ∈ a, x ∈ recs b h}

/-- The support of an atom is a singleton. -/
theorem supp_atom (hx : x ∈ X) : supp X x = {x} := by
  classical
  rw [supp, WellFounded.fix_eq, ite_eq_left hx]

/-- Support is obtained by taking the union over the immediate members. -/
theorem supp_nonatom (ha : a ∉ X) : x ∈ supp X a ↔ ∃ b ∈ a, x ∈ supp X b := by
  classical
  unfold supp
  rw [WellFounded.fix_eq, ite_eq_right ha]
  exact ⟨fun ⟨b, hb, h⟩ ↦ ⟨b, hb, h⟩, fun ⟨b, hb, h⟩ ↦ ⟨b, hb, h⟩⟩

/-- A configuration is the value of an expression with vertex labels. -/
theorem HF.present {z : ZFSet.{u}} (h : HF X S) (hz : z ∈ S) :
    ∃ e : Form X, e.eval Subtype.val = z := by
  refine h.ind (fun z ↦ ∃ e : Form X, e.eval Subtype.val = z)
    (fun x hx ↦ ⟨.label ⟨x, hx⟩, rfl⟩) ?_ _ hz
  intro a ha ih
  obtain ⟨n, f, -, hf, he⟩ := enumerate_set ha.1
  choose g hg using fun i ↦ ih _ (hf i)
  exact ⟨.node n g, (congrArg ZFSet.range (funext hg)).trans he⟩

namespace Base

variable (h : Base V X S)

include h

/-- The domain is internal. -/
theorem mem_S : S ∈ V := h.toHF.mem h.mem_X h.reals

/-- The vertices are infinite. -/
theorem infinite (hx : x ∈ X) : ¬ {y | y ∈ x}.Finite :=
  infinite_real (mem_omegaFunsIn.mp (h.reals hx)).2

/-- On a finite configuration every supporting vertex occurs in a member. -/
theorem members (ha : Small S a) (x : ZFSet.{u}) :
    x ∈ supp X a ↔ ∃ b ∈ a, x ∈ supp X b :=
  supp_nonatom fun he ↦ h.infinite he ha.1

/-- Pairing configurations takes the union of their supports. -/
theorem pair (ha : a ∈ S) (hb : b ∈ S) :
    supp X (ZFSet.pair a b) = supp X a ∪ supp X b := by
  have ha' : Small S {a} := Small.empty.insert ha
  have hb' : Small S {a, b} := (Small.empty.insert hb).insert ha
  ext x
  rw [h.members (small_pair h.domain ha hb)]
  change (∃ z ∈ ({{a}, {a, b}} : ZFSet.{u}), x ∈ supp X z) ↔ _
  simp only [ZFSet.mem_pair, or_and_right, exists_or, exists_eq_left, h.members ha',
    h.members hb', ZFSet.mem_singleton, Set.mem_union]
  tauto

/-- Evaluating a form at vertices collects precisely the values of its labels. -/
theorem supp_eval {α : Type v} (e : Form α) {g : α → ZFSet.{u}} (hg : ∀ i, g i ∈ X) :
    supp X (e.eval g) = g '' e.labels := by
  induction e with
  | label i => simp only [Form.eval, Form.labels, supp_atom (hg i), Set.image_singleton]
  | node n f ih =>
    have hs := Form.small_eval (f := f) (g := g) fun i ↦
      (f i).mem h.domain fun _ _ ↦ h.vertex (hg _)
    ext x
    rw [h.members hs, Form.labels, Set.image_iUnion, Set.mem_iUnion]
    constructor
    · rintro ⟨z, hz, hx⟩
      obtain ⟨i, rfl⟩ := Form.mem_eval.mp hz
      exact ⟨i, ih i ▸ hx⟩
    rintro ⟨i, hi⟩
    exact ⟨_, Form.mem_eval.mpr ⟨i, rfl⟩, (ih i).symm ▸ hi⟩

/-- Every support is finite. -/
theorem finite (ha : a ∈ S) : (supp X a).Finite := by
  obtain ⟨e, rfl⟩ := h.present ha
  rw [h.supp_eval e (fun i ↦ i.property)]
  exact e.finite.image _

/-- Every support consists of vertices. -/
theorem atom (ha : a ∈ S) (hx : x ∈ supp X a) : x ∈ X := by
  obtain ⟨e, rfl⟩ := h.present ha
  rw [h.supp_eval e (fun i ↦ i.property)] at hx
  obtain ⟨i, -, rfl⟩ := hx
  exact i.property

end Base

end TopologyByExample.Forcing.CaptureFrame
