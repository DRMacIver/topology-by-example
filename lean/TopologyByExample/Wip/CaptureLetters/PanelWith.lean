/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFormula.Panel
public import TopologyByExample.Forcing.Internal.IndexedSelector
import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# Panels subject to a further requirement at each index

The ordinary panel formula is preserved if every realizable request
can also be met by a guide satisfying the further requirement at any
one index. The selector needs no bound on the sizes of witnesses to
the further requirement, since the guides are subsets of the test set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureFormula

open TransitiveModel TreePoset Capture.Trace FormulaMeta

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S B D I C K Ω U : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Select a panel with a prescribed requirement at each index. -/
theorem exists_panel_with (hs : S ∈ V) (hb : B ∈ V) (hd : D ∈ V) (hi : I ∈ V)
    (hc : C ∈ V) (hk : K ∈ V) (ho : Ω ∈ V) (he : HasInjectionIn V B Ω)
    (hp : Definable2 V P) (hne : ∀ η ∈ Ω, ∃ U ∈ V, OnTests V S B D I C K U ∧ P η U)
    (h : ∀ g ∈ B, (∃ U ∈ V, OnTests V S B D I C K U ∧ ∀ x ∈ S, Large U (row g x)) →
      ∀ η ∈ Ω, ∃ U ∈ V, OnTests V S B D I C K U ∧ P η U ∧ ∀ x ∈ S, Large U (row g x)) :
    ∃ W ∈ V, Panel V S B D I C K Ω W ∧ ∀ η ∈ Ω, P η (apply W η) := by
  have hon : Definable1 V (OnTests V S B D I C K) := by
    have hr := ((((((uniform_toDefinablePred onTests V).spec hs).spec hb).spec hd).spec hi).spec
      hc).spec hk
    exact hr.of_iff fun _ _ ↦ Iff.rfl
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
theorem exists_plain_panel (hs : S ∈ V) (hb : B ∈ V) (hd : D ∈ V) (hi : I ∈ V)
    (hc : C ∈ V) (hk : K ∈ V) (ho : Ω ∈ V) (he : HasInjectionIn V B Ω)
    (hu : U ∈ V) (h : OnTests V S B D I C K U) :
    ∃ W ∈ V, Panel V S B D I C K Ω W := by
  obtain ⟨W, hw, hp, _⟩ := exists_panel_with hs hb hd hi hc hk ho he (P := fun _ _ ↦ True)
    (by zfdef) (fun _ _ ↦ ⟨U, hu, h, trivial⟩)
    (fun _ _ ⟨_, hz, hv, hr⟩ _ _ ↦ ⟨_, hz, hv, trivial, hr⟩)
  exact ⟨W, hw, hp⟩

end TopologyByExample.Forcing.CaptureFormula
