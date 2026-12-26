/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Codec
public import TopologyByExample.Forcing.Capture.Signs.Small.Selection

/-!
# Arithmetic in the coded types

Predicates with a typed finite argument are formulas on the codes of
their inputs. Quantification relativizes to the set of well-formed codes.
Initial tests need only be correct on such inputs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Language

variable {m : Language.{u}} {α β γ δ : Type*} [Codec m α] [Codec m β] [Codec m γ] [Codec m δ]

/-- A predicate depending on one external parameter, one function and
one value of a countable type. -/
def Arith (m : Language.{u}) {α : Type*} [Codec m α]
    (P : ZFSet.{u} → Oracle.{u} → α → Prop) : Prop :=
  ∃ R, m.Formula R ∧ ∀ t ∈ m.space, ∀ f, m.Total f → ∀ a, R t f (m.write a) ↔ P t f a

/-- A function on codes built from pairing, projections and constants. -/
def Simple (m : Language.{u}) {α β : Type*} [Codec m α] [Codec m β] (g : α → β) : Prop :=
  ∃ e, Expr m.objects e ∧ ∀ a, e (m.write a) = m.write (g a)

namespace Simple

variable {g : α → β} {h : α → γ}

theorem id : m.Simple fun a : α ↦ a := ⟨_, .var, fun _ ↦ rfl⟩

theorem const (b : β) : m.Simple fun _ : α ↦ b :=
  ⟨_, .const (m.written b), fun _ ↦ rfl⟩

theorem pair (hg : m.Simple g) (hh : m.Simple h) :
    m.Simple fun a ↦ (g a, h a) := by
  obtain ⟨u, hu, he⟩ := hg
  obtain ⟨v, hv, he'⟩ := hh
  exact ⟨_, .pair hu hv, fun a ↦ congrArg₂ ZFSet.pair (he a) (he' a)⟩

theorem fst {p : α → β × γ} (hp : m.Simple p) :
    m.Simple fun a ↦ (p a).1 := by
  obtain ⟨u, hu, he⟩ := hp
  exact ⟨_, .left hu, fun a ↦ by
    rw [he, show m.write (p a) = ZFSet.pair (m.write (p a).1) (m.write (p a).2) from rfl,
      unpack_pair]⟩

theorem snd {p : α → β × γ} (hp : m.Simple p) :
    m.Simple fun a ↦ (p a).2 := by
  obtain ⟨u, hu, he⟩ := hp
  exact ⟨_, .right hu, fun a ↦ by
    rw [he, show m.write (p a) = ZFSet.pair (m.write (p a).1) (m.write (p a).2) from rfl,
      unpack_pair]⟩

end Simple

namespace Arith

variable {P Q : ZFSet.{u} → Oracle.{u} → α → Prop}

theorem of_iff (h : m.Arith P) (he : ∀ t ∈ m.space, ∀ f, m.Total f → ∀ a,
    P t f a ↔ Q t f a) : m.Arith Q := by
  obtain ⟨R, hr, hh⟩ := h
  exact ⟨R, hr, fun t ht f hf a ↦ (hh t ht f hf a).trans (he t ht f hf a)⟩

theorem seed {R : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Binary m.space m.tests R)
    (he : ∀ t ∈ m.space, ∀ a, R t (m.write a) ↔ P t (fun _ ↦ ∅) a)
    (hc : ∀ t f a, P t f a ↔ P t (fun _ ↦ ∅) a) : m.Arith P :=
  ⟨_, .seed hr, fun t ht f _ a ↦ (he t ht a).trans (hc t f a).symm⟩

theorem start {T : ZFSet.{u} → α → Prop} {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : Binary m.space m.tests R) (he : ∀ t ∈ m.space, ∀ a, R t (m.write a) ↔ T t a) :
    m.Arith (fun t _ ↦ T t) :=
  ⟨_, .seed hr, fun t ht _ _ a ↦ he t ht a⟩

theorem not (h : m.Arith P) : m.Arith (fun t f a ↦ ¬ P t f a) := by
  obtain ⟨R, hr, hh⟩ := h
  exact ⟨_, .neg hr, fun t ht f hf a ↦ not_congr (hh t ht f hf a)⟩

theorem and (h : m.Arith P) (h' : m.Arith Q) :
    m.Arith (fun t f a ↦ P t f a ∧ Q t f a) := by
  obtain ⟨R, hr, hh⟩ := h
  obtain ⟨S, hs, hh'⟩ := h'
  exact ⟨_, .conj hr hs, fun t ht f hf a ↦ and_congr (hh t ht f hf a) (hh' t ht f hf a)⟩

theorem or (h : m.Arith P) (h' : m.Arith Q) :
    m.Arith (fun t f a ↦ P t f a ∨ Q t f a) :=
  (h.not.and h'.not).not.of_iff fun _ _ _ _ _ ↦ by tauto

theorem imp (h : m.Arith P) (h' : m.Arith Q) :
    m.Arith (fun t f a ↦ P t f a → Q t f a) :=
  (h.not.or h').of_iff fun _ _ _ _ _ ↦ by tauto

theorem iff (h : m.Arith P) (h' : m.Arith Q) :
    m.Arith (fun t f a ↦ P t f a ↔ Q t f a) :=
  ((h.imp h').and (h'.imp h)).of_iff fun _ _ _ _ _ ↦ iff_iff_implies_and_implies.symm

theorem pull (h : m.Arith P) {g : β → α} (hg : m.Simple g) :
    m.Arith (fun t f a ↦ P t f (g a)) := by
  obtain ⟨R, hr, hh⟩ := h
  obtain ⟨e, he, he'⟩ := hg
  exact ⟨_, hr.pull he, fun t ht f hf b ↦ by rw [he', hh t ht f hf]⟩

theorem ex {T : ZFSet.{u} → Oracle.{u} → α → β → Prop}
    (h : m.Arith (fun t f (p : α × β) ↦ T t f p.1 p.2)) :
    m.Arith (fun t f a ↦ ∃ b, T t f a b) := by
  obtain ⟨R, hr, hh⟩ := h
  have hv : Binary m.space m.tests (fun _ p ↦ ∃ b : β, m.write b = (unpack p).2) :=
    Unary.app (m.encoded β) (.right (.var 1))
  refine ⟨_, Formula.ex ((Formula.seed hv).conj hr), fun t ht f hf a ↦ ?_⟩
  simp only [unpack_pair]
  constructor
  · rintro ⟨_, _, ⟨b, rfl⟩, h⟩
    exact ⟨_, (hh t ht f hf (a,b)).mp h⟩
  rintro ⟨b, hb⟩
  exact ⟨_, m.written b, ⟨b, rfl⟩, (hh t ht f hf (a,b)).mpr hb⟩

theorem all {T : ZFSet.{u} → Oracle.{u} → α → β → Prop}
    (h : m.Arith (fun t f (p : α × β) ↦ T t f p.1 p.2)) :
    m.Arith (fun t f a ↦ ∀ b, T t f a b) :=
  (ex (T := fun t f a b ↦ ¬ T t f a b) h.not).not.of_iff fun _ _ _ _ _ ↦ by simp

theorem eval (h : m.Arith P) {f : ZFSet.{u} → Oracle.{u}} (hf : m.Visible f) :
    ∃ R, Binary m.space m.tests R ∧
      ∀ t ∈ m.space, ∀ a, R t (m.write a) ↔ P t (f t) a := by
  obtain ⟨R, hr, he⟩ := h
  exact ⟨_, hr.eval hf, fun t ht a ↦
    (and_iff_right (m.written a)).trans (he t ht _ (hf.total t ht) a)⟩

theorem select (h : m.Arith P) (hm : m.Complete) (a : α) :
    ∃ f, m.Visible f ∧ ∀ t ∈ m.space, (∃ g, m.Total g ∧ P t g a) → P t (f t) a := by
  obtain ⟨R, hr, he⟩ := h
  obtain ⟨f, hf, hp⟩ := hm.select hr (m.written a)
  refine ⟨_, hf, ?_⟩
  rintro t ht ⟨g, hg, h⟩
  exact (he t ht _ (hf.total t ht) a).mp
    (hp t ht ⟨_, hg, (he t ht g hg a).mpr h⟩)

end Arith

end Language

end TopologyByExample.Forcing.CaptureSmall
