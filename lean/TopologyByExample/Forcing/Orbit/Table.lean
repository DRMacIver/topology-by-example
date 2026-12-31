/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Labels
public import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.FormulaMeta.Apply
import TopologyByExample.Forcing.Definability.Choice

/-!
# A single ground table for the action on every prefix

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {R D π N z j e C Y A p q i α β g h : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W
local notation "κ" => aleph2In V

open TreePoset CaptureFormula

private theorem labels_mem (hp : π ∈ V) (he : e ∈ V) (hc : C ∈ V) (hy : Y ∈ V)
    (hb : β ∈ V) (hg : g ∈ V) : labels V π e C Y β g ∈ V := by
  by_cases h : β = ∅
  · rw [h, labels_zero]
    exact apply_mem hp hg
  by_cases h' : β ∈ dom Y
  · rw [labels_local h h']
    exact apply_mem (apply_mem hy hb) hg
  rw [labels_later h h']
  exact OrbitProduct.shift_mem aleph1In_mem (finSubsetsIn_mem aleph1In_mem) he
    (sdiff_mem hg (apply_mem hc hb))

private theorem mem_labels {x : ZFSet.{u}} :
    x ∈ labels V π e C Y β g ↔
      (β = ∅ → x ∈ apply π g) ∧
        (β ≠ ∅ → β ∈ dom Y → x ∈ apply (apply Y β) g) ∧
        (β ≠ ∅ → β ∉ dom Y → x ∈ OrbitProduct.shift W Γ e (g \ apply C β)) := by
  by_cases h : β = ∅ <;> by_cases h' : β ∈ dom Y <;> simp [labels, h, h']

theorem term_labels : Term.{u} fun V _ ρ ↦
    labels V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  refine Term.of_mem (fun _ _ _ h ↦ labels_mem (h 0) (h 1) (h 2) (h 3) (h 4) (h 5)) ?_
  simp only [mem_labels]
  uform_auto [OrbitProduct.term_shift]

/-- The action preserves the support and acts on its values coordinatewise. -/
@[expose] def Maps (V : Set ZFSet.{u}) [TransitiveModel V] (π e C Y g p q : ZFSet.{u}) :
    Prop :=
  dom q = dom p ∧ ∀ β ∈ dom p, apply q β = apply (labels V π e C Y β g) (apply p β)

private def Value (V : Set ZFSet.{u}) [TransitiveModel V]
    (β i π e C Y g p : ZFSet.{u}) : Prop :=
  i = apply (labels V π e C Y β g) (apply p β)

private theorem uniform_maps : Uniform.{u} fun V _ ρ ↦
    Maps V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) := by
  unfold Maps
  uform_auto [term_labels]

/-- A ground table, before imposing any conditions on the order of the iteration. -/
structure Table (V : Set ZFSet.{u}) [TransitiveModel V] (π e C Y A : ZFSet.{u}) : Prop where
  mem : A ∈ V
  map : ∀ g ∈ finSubsetsIn V (aleph1In V), ∀ p ∈ fsDomain V (aleph2In V),
    apply (apply A g) p ∈ fsDomain V (aleph2In V) ∧ Maps V π e C Y g p (apply (apply A g) p)

namespace Layout

variable (l : Layout V R D π N z j e C Y)

include l in
private theorem exists_map (hg : g ∈ Γ) (hp : p ∈ fsDomain V κ) :
    ∃ q ∈ fsDomain V κ, Maps V π e C Y g p q := by
  obtain ⟨hm, hs, hf, hfin⟩ := (mem_fsDomain aleph2In_mem).mp hp
  have hdm := dom_mem hm
  have hval (β) (h : β ∈ dom p) := ZFSet.pair_mem_prod.mp (hs (pair_apply_mem hf h))
  have h : Uniform.{u} fun U _ ρ ↦
      Value U (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) := by
    unfold Value
    uform_auto [term_labels]
  have hd : Definable2 V (fun β i ↦ Value V β i π e C Y g p) := by
    zfapp h
    exacts [.var 0, .var 1, .const l.start.action, .const l.codes.mem, .const l.sets,
      .const l.actions.mem, .const (mem_of_mem_finSubsetsIn aleph1In_mem hg), .const hm]
  obtain ⟨q, hq, hqf, hq'⟩ := exists_selector_of_definable hdm aleph1In_mem hd fun β hβ ↦
    ⟨_, apply_mem_codomain (l.func hg β) (hval β hβ).2, rfl⟩
  have he := dom_eq_of_isFunc hqf
  refine ⟨q, (mem_fsDomain aleph2In_mem).mpr ⟨hq, ?_, isFunction_of_isFunc hqf,
    he.symm ▸ hfin⟩, he, hq'⟩
  intro x hx
  obtain ⟨β, hβ, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hqf.1 hx)
  exact ZFSet.pair_mem_prod.mpr ⟨(hval β hβ).1, hi⟩

private def Implements (V : Set ZFSet.{u}) [TransitiveModel V]
    (π e C Y X g f : ZFSet.{u}) : Prop :=
  ∀ p ∈ X, Maps V π e C Y g p (apply f p)

private theorem uniform_impl : Uniform.{u} fun V _ ρ ↦
    Implements V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) := by
  unfold Implements
  uform_auto [uniform_maps]

include l in
theorem table : ∃ A, Table V π e C Y A := by
  let X := fsDomain V κ
  have hx : X ∈ V := fsDomain_mem aleph2In_mem
  have hd : Definable2 V (Implements V π e C Y X) := by
    zfapp uniform_impl.{u}
    exacts [.const l.start.action, .const l.codes.mem, .const l.sets, .const l.actions.mem,
      .const hx, .var 0, .var 1]
  have choose (g) (hg : g ∈ Γ) : ∃ f ∈ funsIn V X X, Implements V π e C Y X g f := by
    have h : Definable2 V (Maps V π e C Y g) := by
      zfapp uniform_maps.{u}
      exacts [.const l.start.action, .const l.codes.mem, .const l.sets,
        .const l.actions.mem, .const (mem_of_mem_finSubsetsIn aleph1In_mem hg),
        .var 0, .var 1]
    obtain ⟨f, hf, hff, h⟩ := exists_selector_of_definable hx hx h fun _ ↦ l.exists_map hg
    exact ⟨f, (mem_funsIn hx hx).mpr ⟨hf, hff⟩, h⟩
  obtain ⟨A, ha, haf, h⟩ := exists_selector_of_definable (finSubsetsIn_mem aleph1In_mem)
    (funsIn_mem hx hx) hd choose
  exact ⟨A, ha, fun g hg p hp ↦ ⟨apply_mem_codomain
    ((mem_funsIn hx hx).mp (apply_mem_codomain haf hg)).2 hp, h g hg p hp⟩⟩

end Layout

end TopologyByExample.Forcing.Orbit
