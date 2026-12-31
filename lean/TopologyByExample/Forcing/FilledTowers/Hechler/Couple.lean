/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Hechler.Recover
public import TopologyByExample.Forcing.HechlerSplitting.Coupling
import TopologyByExample.Forcing.HechlerSplitting.Joint
import TopologyByExample.Forcing.FilledTowers.Dense
import TopologyByExample.Forcing.TowerAutomorphisms.Chain

/-!
# Coupling the mixed tower iteration

An arbitrary set of the early bits outside the support of a fixed normal condition may
be exchanged while keeping that condition in both generic filters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.WithHechler

open TransitiveModel Hechler Book

variable {M : CTM.{u}} {B : Book M} {D : Code.{u}} {A J r : ZFSet.{u}}
  (h : WithHechler D B A) (hJ : J ∈ M.carrier) (hr : r ∈ fsDomain M.carrier (aleph2In M.carrier))
  (hn : Normal D r) (hj : ∀ β ∈ dom r, β ∉ J)

include h hJ hr hn hj

/-- Paired generics through any normal condition, changing bits only off its support. -/
theorem couple :
    ∃ G H, IsGeneric (B.poset B.index_top) G ∧ IsGeneric (B.poset B.index_top) H ∧
      r ∈ G ∧ r ∈ H ∧ Paired D B A J (aleph2In M.carrier) G H := by
  have hm : B.Transports (Pair D B A J) (aleph2In M.carrier) := by
    refine ⟨Pair.symm, fun β _ hβ G H hg hh hp ↦ ?_⟩
    obtain ⟨he, hr⟩ := h.recover hJ (B.index_lt hβ) hg hh hp
    exact h.transport hβ hg hh he hr J
  refine hm.both B.index_top (fun _ hβ ↦ h.good hβ) hr ?_
  intro β _ hβ G H hg hh hp p hmem he hd hpg hph
  obtain ⟨heq, hr'⟩ := h.recover hJ (B.index_lt hβ) hg hh hp
  have hnp : Normal D p := by
    obtain ⟨n, L, hn⟩ := hn
    exact he.symm ▸ ⟨n, _, normal_restrict B.index_top h.ok hn hr (B.index_succ hβ)⟩
  refine h.start hβ hg hh heq hr' hmem hnp hd (hj β ?_) hpg hph
  rw [he, dom_restrict] at hd
  exact (ZFSet.mem_inter.mp hd).1

end TopologyByExample.Forcing.MixedTower.WithHechler
