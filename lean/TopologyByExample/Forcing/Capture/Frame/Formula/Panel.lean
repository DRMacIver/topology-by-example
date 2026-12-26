/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Formula.Node
public import TopologyByExample.Forcing.Internal.IndexedSelector
public import TopologyByExample.Forcing.Capture.Frame.Base.TestGuide
import TopologyByExample.Forcing.FormulaMeta.Parameters

/-!
# An indexed family of measurable guides

The requests are coded by tests. For every code whose requests can be
met, include a guide meeting them. It suffices to have an injection of
the tests into the index set. The specification uses just the ground
classes of widths and sizes and the current tests and positive sets,
so the same formula specifies the family in every extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFormula

open TransitiveModel TreePoset Capture.Trace FormulaMeta

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S B D I C K Ω U W g : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The filter axioms on the algebra restricted to the alphabet are uniform. -/
theorem testFilter : Uniform.{u} fun _ _ ρ ↦ TestFilter (ρ 0) (ρ 1) (ρ 2) := by
  have h : Uniform.{u} fun _ _ ρ ↦ ρ 2 ⊆ ρ 0 ∧ (∀ A ∈ ρ 2, A ⊆ ρ 1) ∧ ρ 1 ∈ ρ 2 ∧
      (∀ A ∈ ρ 2, ∀ D ∈ ρ 2, A ∩ D ∈ ρ 2) ∧
      (∀ A ∈ ρ 2, ∀ D ∈ ρ 0, D ⊆ ρ 1 → A ⊆ D → D ∈ ρ 2) ∧
      (∀ A ∈ ρ 0, A ⊆ ρ 1 → A ∈ ρ 2 ∨ ρ 1 \ A ∈ ρ 2) ∧
      ∀ A ∈ ρ 2, ∃ z ∈ A, z = z := by uform [term_inter, term_sdiff]
  refine h.of_iff fun _ _ _ _ ↦ ?_
  simp only [and_true]
  exact ⟨fun ⟨a, b, c, d, e, f, g⟩ ↦ ⟨a, b, c, d, e, f, g⟩,
    fun h ↦ ⟨h.test, h.sub, h.univ, h.inter, h.mono, h.decide, h.witness⟩⟩

/-- The list constraint is uniform with an arbitrary alphabet. -/
theorem listsFor : Uniform.{u} fun V _ ρ ↦ ListsFor V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  unfold ListsFor ArrayOn Listed Fits Large entry row
  uform [sized]

/-- A guide on the tests in `B` restricted to `D`, choosing only members of `I`. -/
def OnTests (V : Set ZFSet.{u}) [TransitiveModel V] (S B D I C K U : ZFSet.{u}) : Prop :=
  TestFilter B D U ∧ U ⊆ I ∧ Limits S B U ∧ ListsFor V U S B C K D

/-- A single guide is specified by a formula with the six indicated parameters. -/
theorem onTests : Uniform.{u} fun V _ ρ ↦
    OnTests V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) := by
  unfold OnTests
  uform_auto [testFilter, limits, listsFor]

/-- A family contains a witness for every realizable family of requests. -/
def Panel (V : Set ZFSet.{u}) [TransitiveModel V] (S B D I C K Ω W : ZFSet.{u}) : Prop :=
  (∀ η ∈ Ω, OnTests V S B D I C K (apply W η)) ∧
    ∀ g ∈ B, (∃ U ∈ V, OnTests V S B D I C K U ∧ ∀ x ∈ S, Large U (row g x)) →
      ∃ η ∈ Ω, ∀ x ∈ S, Large (apply W η) (row g x)

/-- An indexed family can itself be requested by a forcing formula. -/
theorem panel : Uniform.{u} fun V _ ρ ↦
    Panel V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) := by
  unfold Panel OnTests Large row
  uform_auto [testFilter, limits, listsFor]

/-- Select a panel with a prescribed requirement at each index. -/
theorem exists_panel_with (hs : S ∈ V) (hb : B ∈ V) (hd : D ∈ V) (hi : I ∈ V)
    (hc : C ∈ V) (hk : K ∈ V) (ho : Ω ∈ V) (he : HasInjectionIn V B Ω)
    (hp : Definable2 V P) (hne : ∀ η ∈ Ω, ∃ U ∈ V, OnTests V S B D I C K U ∧ P η U)
    (h : ∀ g ∈ B, (∃ U ∈ V, OnTests V S B D I C K U ∧ ∀ x ∈ S, Large U (row g x)) →
      ∀ η ∈ Ω, ∃ U ∈ V, OnTests V S B D I C K U ∧ P η U ∧ ∀ x ∈ S, Large U (row g x)) :
    ∃ W ∈ V, Panel V S B D I C K Ω W ∧ ∀ η ∈ Ω, P η (apply W η) := by
  have hon : Definable1 V (OnTests V S B D I C K) := by
    zfparams [hs, hb, hd, hi, hc, hk] using [onTests]
  have hq : Definable2 V fun η U ↦ OnTests V S B D I C K U ∧ P η U := by zfdef [hon, hp]
  have hr : Definable2 V fun g U ↦ ∀ x ∈ S, Large U (row g x) := by unfold Large row; zfdef
  have hm {Z} (hz : Z ∈ V) (hv : OnTests V S B D I C K Z) : Z ∈ powersetIn V B :=
    (mem_powersetIn hb).mpr ⟨hz, hv.1.test⟩
  obtain ⟨W, hw, _, hv, hh⟩ := he.selectFor hb ho (powersetIn_mem hb) hq hr
    (fun η hη ↦ let ⟨_, hz, hv, hp⟩ := hne η hη
      ⟨_, hm hz hv, hv, hp⟩)
  refine ⟨_, hw, ⟨fun _ h ↦ (hv _ h).1, ?_⟩, fun _ h ↦ (hv _ h).2⟩
  intro g hg h'
  refine hh _ hg fun η hη ↦ ?_
  obtain ⟨_, hz, hv, hp, hr⟩ := h _ hg h' η hη
  exact ⟨_, hm hz hv, ⟨hv, hp⟩, hr⟩

/-- Select the family using only an injection on the set of requests and a default guide. -/
theorem exists_panel (hs : S ∈ V) (hb : B ∈ V) (hd : D ∈ V) (hi : I ∈ V)
    (hc : C ∈ V) (hk : K ∈ V) (ho : Ω ∈ V) (he : HasInjectionIn V B Ω)
    (hu : U ∈ V) (h : OnTests V S B D I C K U) :
    ∃ W ∈ V, Panel V S B D I C K Ω W := by
  obtain ⟨W, hw, hp, _⟩ := exists_panel_with hs hb hd hi hc hk ho he (P := fun _ _ ↦ True)
    (by zfdef) (fun _ _ ↦ ⟨U, hu, h, trivial⟩)
    (fun _ _ ⟨_, hz, hv, hr⟩ _ _ ↦ ⟨_, hz, hv, trivial, hr⟩)
  exact ⟨W, hw, hp⟩

/-- Coding a family of requests preserves its answers on an arbitrary test alphabet. -/
theorem answers_code (ha : Algebra S B) (hd : D ∈ B) (hu : TestFilter B D U)
    {Γ : ZFSet.{u} → ZFSet.{u} → Prop} :
    (∀ x ∈ S, Large U (row (code S Γ) x)) ↔ ∀ x ∈ S, Large U (Γ x) := by
  refine forall_congr' fun x ↦ forall_congr' fun hx ↦ ?_
  have he {A z} (hA : A ∈ U) (hz : z ∈ A) :
      row (code S Γ) x z ↔ Γ x z := row_code ha.toDomain hx (ha.sub hd (hu.sub _ hA hz))
  exact ⟨fun ⟨_, hA, h⟩ ↦ ⟨_, hA, fun _ hz ↦ (he hA hz).mp (h _ hz)⟩,
    fun ⟨_, hA, h⟩ ↦ ⟨_, hA, fun _ hz ↦ (he hA hz).mpr (h _ hz)⟩⟩

/-- Any family of requests met by some suitable guide is met by an indexed guide. -/
theorem Panel.realizes (h : Panel V S B D I C K Ω W) (ha : Algebra S B) (hd : D ∈ B)
    {Γ : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Binary S B Γ)
    (hu : U ∈ V) (hv : OnTests V S B D I C K U) (he : ∀ x ∈ S, Large U (Γ x)) :
    ∃ η ∈ Ω, ∀ x ∈ S, Large (apply W η) (Γ x) := by
  obtain ⟨η, hη, hh⟩ := h.2 (code S Γ) hr.test
    ⟨_, hu, hv, (answers_code ha hd hv.1).mpr he⟩
  exact ⟨_, hη, (answers_code ha hd (h.1 _ hη).1).mp hh⟩

end TopologyByExample.Forcing.CaptureFormula
