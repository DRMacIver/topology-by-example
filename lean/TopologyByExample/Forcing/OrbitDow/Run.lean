/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Regular
public import TopologyByExample.Forcing.OrbitDow.Equivariance
import TopologyByExample.Forcing.DowCompacta.Acceptance

/-!
# Interleaving product and neighbourhood orders

Apply the two rules on their respective stages. The induction for
the finite-change action verifies the chain condition of each
neighbourhood stage from the earlier accepted stages.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitDow

open TransitiveModel

variable {M : CTM.{u}} {p : Orbit.Plan M} {q : DowCompacta.Layout M.carrier}

theorem Prepared.exists_run (s : Prepared p q) :
    ∃ B : Book M, p.Regular B ∧
      ∀ α, ∀ hα : α ∈ aleph2In M.carrier, DowCompacta.Follows q B α hα := by
  obtain ⟨L, hL, h⟩ := p.followable_rule
  have hq := DowCompacta.followable (M := M) q.v_mem q.block_mem q.m_mem
  have hl := hL.on_stages hq q.free_mem
  obtain ⟨B, hb⟩ := Book.exists_ruled_book hl.isRule q.raw_mem q.func
  have both (α) (hα : α ∈ aleph2In M.carrier) :=
    hb α hα (hl.exists_name B _ (apply_mem_codomain q.func hα) α hα)
  have runs (α) (hα : α ∈ aleph2In M.carrier) : DowCompacta.Follows q B α hα :=
    (both α hα).2
  refine ⟨B, p.regular_of_earlier B (fun α _ _ ↦ Orbit.Plan.plain s.plain α) ?_ ?_, runs⟩
  · intro α hα ha
    exact h B _ _ hα ((both α hα).1 (ha.elim (fun he ↦ he.symm ▸ s.zero) (s.active _ hα).mpr))
  intro α hα hn hk ih
  have hd : α ∉ q.free := fun hf ↦ hk ((s.active _ hα).mp hf)
  exact ⟨DowCompacta.good_at hα hd (fun β _ ↦ runs β) (fun β hβ _ ↦ ih β hβ),
    fun a ↦ s.equivariant (hα := hα) a hn hd (runs α hα)⟩

end TopologyByExample.Forcing.OrbitDow
