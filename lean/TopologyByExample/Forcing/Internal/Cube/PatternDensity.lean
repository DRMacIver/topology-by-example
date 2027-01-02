/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.Dense
public import TopologyByExample.Forcing.Internal.Cube.PatternLift
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Definability.Choice

/-!
# Hereditary separability of the row closure

For an internal subset of the compactum, choose one member realizing each of
the countably many positive patterns at a correctly guessed stage. The chosen
points form a countable dense subset in the same model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube.Binary

open TransitiveModel
open Internal

variable {M : Set ZFSet.{u}} [TransitiveModel M] {Y δ Γ D r : ZFSet.{u}}

/-- A countable family realizes all patterns on a countable set of coordinates. -/
theorem exists_matches (hδ : δ ∈ aleph1In M) (hY : Y ∈ M) :
    ∃ A ∈ powersetIn M Y, IsCountableIn M A ∧ Matches M δ Y A := by
  have hδM := trans aleph1In_mem hδ
  let P (p y : ZFSet.{u}) := ∃ F ∈ finSubsetsIn M δ, ∃ G ∈ finSubsetsIn M δ,
    p = ZFSet.pair F G ∧ Agrees F y G
  let S := ZFSet.sep (fun p ↦ ∃ y ∈ Y, P p y) (patterns M δ)
  have hS : S ∈ M := by unfold S P; in_model
  have hc := isCountableIn_of_subset hS (patterns_mem hδM) ZFSet.sep_subset (patterns_countable hδ)
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable (P := P) hS hY
    (by unfold P; in_model) fun _ h ↦ (ZFSet.mem_sep.mp h).2
  refine ⟨ran f, (mem_powersetIn hY).mpr ⟨ran_mem hf, ran_subset_of_isFunc hff⟩,
    isCountableIn_ran hS hc hf hff, fun F hF G hG h ↦ ?_⟩
  obtain ⟨y, hy, ha⟩ := h
  have hp : ZFSet.pair F G ∈ S := ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hF, hG⟩, y, hy, F, hF, G, hG, rfl, ha⟩
  obtain ⟨F', -, G', -, he, ha⟩ := he _ hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨_, apply_mem_ran_of_isFunc hff hp, ha⟩

/-- Every subset in the model has a countable dense subset in the model. -/
theorem Run.hereditarilySeparable (h : Run M Γ D r) (hp : Predicts M Γ) (d : Rows M r) :
    HereditarilySeparable M d.compactum.val d.compactum.traces := by
  intro Y hY
  obtain ⟨hY, hs⟩ := (mem_powersetIn d.compactum.mem).mp hY
  obtain ⟨δ, hδ⟩ := hp.exists_projection hY (empty_mem M)
    (fun _ hy ↦ d.compactum.subset (hs hy)) fun y _ ↦
      ⟨_, empty_mem_finSubsetsIn aleph1In_mem, fun ⟨z, hz, _⟩ ↦ ZFSet.notMem_empty z hz⟩
  obtain ⟨A, ha, hc, hm⟩ := exists_matches hδ.countable hY
  have hs' := ((mem_powersetIn hY).mp ha).2
  refine ⟨A, ha, hc, fun x hx ↦ ?_⟩
  rcases hδ.dichotomy h d (hs hx) with ⟨F, hF, hu⟩ | hr
  · have he := Agrees.inter F x
    have hf := finite_restrict (trans aleph1In_mem hδ.countable) hF x
    obtain ⟨y, hy, hy'⟩ := hm F hF _ hf ⟨x, hx, he⟩
    have e := (hu x hx (fun _ _ ↦ Iff.rfl)).1 y (hs' hy) (hy'.trans he.symm)
    exact fun _ _ hu ↦ ⟨x, e ▸ hy, hu⟩
  · exact hδ.adherent d (hs hx) hr (fun _ hy ↦ hs (hs' hy)) hm

/-- In particular, the compactum is countably tight. -/
theorem Run.countablyTight (h : Run M Γ D r) (hp : Predicts M Γ) (d : Rows M r) :
    CountablyTight M d.compactum.val d.compactum.traces :=
  (h.hereditarilySeparable hp d).countablyTight

end TopologyByExample.Forcing.InternalCube.Binary
