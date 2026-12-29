/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Instructions
public import TopologyByExample.Forcing.DowCompacta.Schedule

/-!
# Interleaving the neighbourhood stages with other iterands

At each reserved stage follow a second rule. The construction works
for any rule for which a name always exists. In particular the second
rule can simply leave the listed name unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

variable {M : CTM.{u}}

/-- The instructions at a single stage, on the given list of names. -/
def Follows (p : Layout M.carrier) (b : Book M) (d : ZFSet.{u}) (hd : d ∈ aleph2In M.carrier) :
    Prop :=
  d ∉ p.free → Instructions p.v p.block p.m b (apply p.raw d) (apply b.f d) d hd

/-- The iteration satisfies the plan at all neighbourhood stages. -/
def Runs (p : Plan M.carrier) (b : Book M) : Prop :=
  ∀ d, ∀ hd : d ∈ aleph2In M.carrier, Follows p.toLayout b d hd

theorem Plan.exists_run (p : Plan M.carrier) {L : Book.Rule M} (h : L.Followable) :
    ∃ b : Book M, Runs p b ∧ ∀ d, ∀ hd : d ∈ aleph2In M.carrier, d ∈ p.free →
      L b (apply p.raw d) (apply b.f d) d hd := by
  have hi := followable (M := M) p.v_mem p.block_mem p.m_mem
  have hf := p.free_mem
  have hs := Book.isRule_stage (M := M) (D := fun d ↦ d ∈ p.free) (by zfdef)
  obtain ⟨b, hb⟩ := Book.exists_ruled_book
    ((hs.not.imp hi.isRule).and (hs.imp h.isRule)) p.raw_mem p.func
  have hall (d) (hd : d ∈ aleph2In M.carrier) := hb d hd (by
    have hr := apply_mem_codomain p.func hd
    by_cases ha : d ∈ p.free
    · obtain ⟨F, hF, hL⟩ := h.exists_name b _ hr d hd
      exact ⟨_, hF, fun hn ↦ (hn ha).elim, fun _ ↦ hL⟩
    obtain ⟨F, hF, hL⟩ := hi.exists_name b _ hr d hd
    exact ⟨_, hF, fun _ ↦ hL, fun h' ↦ (ha h').elim⟩)
  exact ⟨b, fun d hd ↦ (hall d hd).1, fun d hd ↦ (hall d hd).2⟩

theorem Plan.exists_unrestricted (p : Plan M.carrier) :
    ∃ b : Book M, Runs p b ∧ ∀ F ∈ fsNicePreorders M.carrier, ∀ a ∈ aleph2In M.carrier,
      ∃ d ∈ aleph2In M.carrier, a ∈ d ∧ apply b.f d = F := by
  have h : Book.Rule.Followable (fun (_ : Book M) Z F _ _ ↦ F = Z) :=
    ⟨Book.isRule_eq, fun _ _ hZ _ _ ↦ ⟨_, hZ, rfl⟩⟩
  obtain ⟨b, hb, ha⟩ := p.exists_run h
  refine ⟨b, hb, fun F hF a ha' ↦ ?_⟩
  obtain ⟨d, hd, had, hA, he⟩ := p.reserve F hF a ha'
  exact ⟨_, hd, had, (ha d hd hA).trans he⟩

end TopologyByExample.Forcing.DowCompacta
