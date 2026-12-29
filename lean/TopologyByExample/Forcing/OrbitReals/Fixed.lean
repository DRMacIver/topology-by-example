/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reading.NiceName
public import TopologyByExample.Forcing.Orbit.Action
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Cardinals.Unions

/-!
# Moving a filter without changing a countable code

A nice name for a subset of a countable set uses countably many conditions.
Apply the fixed point hypothesis to these conditions and one specified member
of the filter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitReals

open TransitiveModel Orbit

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {A I X p : ZFSet.{u}}

/-- Some singleton flip preserves the specified condition and the value of the name. -/
theorem exists_fixed_flip (hG : IsGeneric P G) (hc : HasCCC M.carrier P)
    (a : Action P I A) (hfix : ∀ E ∈ M.carrier, E ⊆ P.P → IsCountableIn M.carrier E →
      ∃ δ ∈ I, ∀ q ∈ E, apply (apply A {δ}) q = q)
    (hp : p ∈ G) (hx : IsCountableIn M.carrier X) (b : P.NiceName X) :
    ∃ δ ∈ I, ∃ hH : IsGeneric P (move P A {δ} G),
      p ∈ move P A {δ} G ∧ b.asName.eval hH = b.asName.eval hG := by
  have hs : dom b.relation ⊆ P.P := by
    intro q hq
    obtain ⟨x, h⟩ := mem_dom.mp hq
    exact (ZFSet.pair_mem_prod.mp (b.relation_subset h)).1
  have hd := dom_mem b.relation_mem
  have hpc := hG.subset hp
  have hpm := trans P.P_mem hpc
  have he : insert p (dom b.relation) ⊆ P.P := by
    intro q hq
    exact (ZFSet.mem_insert_iff.mp hq).elim (fun h ↦ h.symm ▸ hpc) (fun h ↦ hs h)
  obtain ⟨δ, hδ, hf⟩ := hfix _ (insert_mem hpm hd) he (isCountableIn_insert hpm hd
    (hasInjectionIn_trans hd b.relation_mem omega_mem (hasInjectionIn_domain b.relation_mem)
      (b.countable_relation hc hx)))
  have hH := a.generic (singleton_mem_finSubsetsIn a.indices hδ) hG
  refine ⟨δ, hδ, hH, ⟨hpc, by rwa [hf p (ZFSet.mem_insert _ _)]⟩, ZFSet.ext fun x ↦ ?_⟩
  rw [b.mem_eval hH, b.mem_eval hG]
  refine and_congr_right fun hX ↦ exists_congr fun q ↦ and_congr_left fun hq ↦ ?_
  have hdq := mem_dom.mpr ⟨x, b.mem_relation.mpr ⟨hX, hq⟩⟩
  change (q ∈ P.P ∧ apply (apply A {δ}) q ∈ G) ↔ _
  rw [hf q (ZFSet.mem_insert_of_mem _ hdq), and_iff_right (hs hdq)]

end TopologyByExample.Forcing.OrbitReals
