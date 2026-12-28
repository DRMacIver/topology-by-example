/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Localization.Evaluation

/-!
# Countably specified operations on Boolean evaluations

A predicate is represented when evaluation of a Boolean value computes it
under countably many requirements on the point. The represented predicates
form a σ-algebra. We can therefore compute with countable-valued quantities
whose fibres are represented, including the results of recursive choices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u v w

open Filter hiding map_inf map_bot map_top map_sup

namespace TopologyByExample.Forcing.Point

variable {B : Type u} [CompleteBooleanAlgebra B] {ι : Type v} {α : Type v} {β : Type w}

/-- The predicate agrees with evaluation of a single Boolean value. -/
def Represented (p : Point B → Prop) : Prop :=
  ∃ b : B, ∀ᶠ w in evaluations B, w b ↔ p w

/-- Each value of the quantity has a represented fibre. -/
def Readable (f : Point B → α) : Prop := ∀ a, Represented fun w ↦ f w = a

namespace Represented

variable {p q : Point B → Prop}

theorem const (p : Prop) : Represented (B := B) fun _ ↦ p := by
  by_cases h : p
  · exact ⟨⊤, Eventually.of_forall fun w ↦ by rw [map_top]; exact iff_of_true trivial h⟩
  · exact ⟨⊥, Eventually.of_forall fun w ↦ by rw [map_bot]; exact iff_of_false id h⟩

theorem congr (hp : Represented p) (h : ∀ w, p w ↔ q w) : Represented q := by
  obtain ⟨b, hb⟩ := hp
  exact ⟨b, hb.mono fun w hw ↦ hw.trans (h w)⟩

theorem neg (hp : Represented p) : Represented fun w ↦ ¬ p w := by
  obtain ⟨b, hb⟩ := hp
  refine ⟨bᶜ, hb.mono fun w hw ↦ ?_⟩
  rw [map_compl']
  exact not_congr hw

theorem conj (hp : Represented p) (hq : Represented q) : Represented fun w ↦ p w ∧ q w := by
  obtain ⟨a, ha⟩ := hp
  obtain ⟨b, hb⟩ := hq
  refine ⟨a ⊓ b, (ha.and hb).mono fun w hw ↦ ?_⟩
  rw [map_inf]
  exact and_congr hw.1 hw.2

theorem disj (hp : Represented p) (hq : Represented q) : Represented fun w ↦ p w ∨ q w := by
  obtain ⟨a, ha⟩ := hp
  obtain ⟨b, hb⟩ := hq
  refine ⟨a ⊔ b, (ha.and hb).mono fun w hw ↦ ?_⟩
  rw [map_sup]
  exact or_congr hw.1 hw.2

theorem iff (hp : Represented p) (hq : Represented q) : Represented fun w ↦ p w ↔ q w :=
  ((hp.conj hq).disj (hp.neg.conj hq.neg)).congr fun _ ↦ by tauto

theorem all [Countable ι] {p : Point B → ι → Prop}
    (h : ∀ i, Represented (fun w ↦ p w i)) : Represented fun w ↦ ∀ i, p w i := by
  choose b hb using h
  refine ⟨⨅ i, b i, ?_⟩
  filter_upwards [eventually_iInf b, eventually_countable_forall.mpr hb] with w hw hw'
  exact hw.trans (forall_congr' hw')

theorem some [Countable ι] {p : Point B → ι → Prop}
    (h : ∀ i, Represented (fun w ↦ p w i)) : Represented fun w ↦ ∃ i, p w i := by
  choose b hb using h
  refine ⟨⨆ i, b i, ?_⟩
  filter_upwards [eventually_iSup b, eventually_countable_forall.mpr hb] with w hw hw'
  exact hw.trans (exists_congr hw')

theorem along [Countable α] {f : Point B → α} (hf : Readable f)
    (p : α → Point B → Prop) (hp : ∀ a, Represented (p a)) :
    Represented fun w ↦ p (f w) w := by
  have h := some (p := fun w a ↦ f w = a ∧ p a w) fun a ↦ (hf a).conj (hp a)
  exact h.congr fun w ↦ ⟨by rintro ⟨a, rfl, ha⟩; exact ha, fun hw ↦ ⟨_, rfl, hw⟩⟩

end Represented

namespace Readable

theorem const (a : α) : Readable (B := B) fun _ ↦ a := fun x ↦ Represented.const (a = x)

theorem bind [Countable α] {f : Point B → α} (hf : Readable f) (g : α → Point B → β)
    (hg : ∀ a, Readable (g a)) : Readable fun w ↦ g (f w) w :=
  fun b ↦ Represented.along hf (fun a w ↦ g a w = b) fun a ↦ hg a b

theorem map [Countable α] {f : Point B → α} (hf : Readable f) (g : α → β) :
    Readable fun w ↦ g (f w) :=
  hf.bind (fun a _ ↦ g a) fun a ↦ const (g a)

theorem test [Countable α] {f : Point B → α} (hf : Readable f) (p : α → Prop) :
    Represented fun w ↦ p (f w) :=
  Represented.along hf (fun a _ ↦ p a) fun a ↦ Represented.const (p a)

theorem function [Countable ι] {f : Point B → ι → β} (h : ∀ i, Readable (fun w ↦ f w i)) :
    Readable f :=
  fun b ↦ (Represented.all (p := fun w i ↦ f w i = b i) (fun i ↦ h i (b i))).congr
    fun _ ↦ funext_iff.symm

end Readable

end TopologyByExample.Forcing.Point
