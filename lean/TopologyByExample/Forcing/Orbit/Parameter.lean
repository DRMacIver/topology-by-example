/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Translate
import TopologyByExample.Forcing.Boolean.Language
import TopologyByExample.Forcing.FormulaMeta.Forcing

/-!
# Finding the invariant parameter in the orbit extension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {α β g h ξ : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "Γ" => finSubsetsIn M.carrier W
local notation "κ" => aleph2In M.carrier

namespace Plan

open TreePoset CaptureFormula ForcingPoset

/-- A single name reads the given parameter from every generic filter. -/
private theorem parameter_name (p : Plan M) (hα : B.Index α) :
    ∃ τ : (B.poset hα).Name, ∀ G, ∀ hG : IsGeneric (B.poset hα) G,
      τ.eval hG = p.parameter (M.extend _ hG).carrier α (genericSet (B.poset hα) G) := by
  let P := B.poset hα
  have hm := B.index_mem hα
  have ht := p.layout.start
  have h : Uniform.{u} fun V _ ρ ↦
      ρ 0 = request V (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) := by
    uform_auto [term_request]
  let e := Name.env [P.checkName (fsDomain_mem hm), P.checkName p.table.mem,
    P.checkName (apply_mem p.layout.sets hm), P.checkName (apply_mem p.lists.mem hm),
    P.checkName ht.table, P.checkName ht.labels, P.checkName ht.numbers,
    P.checkName (apply_mem p.lists.tag_mem hm), P.genericName]
  have hw := P.witness e (fun V _ x ρ ↦
    x = request V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8)) h
  simp only [e, forcing_simps] at hw
  refine hw fun G hG ↦ ?_
  have hv : M.carrier ⊆ (M.extend _ hG).carrier := B.subset_ext _ hG
  refine ⟨_, ?_, rfl⟩
  exact request_mem (hv (fsDomain_mem hm)) (hv p.table.mem) (hv (apply_mem p.layout.sets hm))
    (hv (apply_mem p.lists.mem hm)) (hv ht.table) (hv ht.labels) (hv ht.numbers) _
    (genericSet_mem_genericExtension _ hG.toIsFilter)

/-- The orbit extension contains the request made in the original extension.
The ground bound is the union of the old labels and the square of the
first uncountable ordinal. -/
theorem parameter_mem {p : Plan M} {hα : B.Index α} (s : First B p.R)
    (a : Action (B.poset hα) W p.A) (hpos : ∅ ∈ α) (hc : apply p.C α ∈ M.carrier)
    (hG : IsGeneric (B.poset hα) G) :
    p.parameter (M.extend _ hG).carrier α (genericSet (B.poset hα) G) ∈
      (M.extend _ (a.sat_generic hc hG)).carrier := by
  obtain ⟨τ, ht⟩ := p.parameter_name hα
  have hv : M.carrier ⊆ (M.extend _ hG).carrier := B.subset_ext _ hG
  have hw := B.aleph1_stage _ hG
  rw [← ht G hG]
  refine a.invariant hc hG τ
    (union_mem (ran_mem p.layout.start.labels) (prod_mem aleph1In_mem aleph1In_mem)) ?_ ?_
  · rw [ht]
    unfold parameter request
    intro x hx
    split at hx
    · exact ZFSet.mem_union.mpr (.inl (OrbitTarget.target_subset hx))
    obtain ⟨i, hi, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
    exact ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr ⟨hw ▸ hi, hw ▸ hy⟩))
  intro g hg hg'
  rw [ht _ (a.generic hg hG), ht G hG]
  simp only [a.extension_eq hg hG]
  exact parameter_move s a hpos hv hw hg hg' hG
    (genericSet_mem_genericExtension _ hG.toIsFilter)

end Plan

end TopologyByExample.Forcing.Orbit
