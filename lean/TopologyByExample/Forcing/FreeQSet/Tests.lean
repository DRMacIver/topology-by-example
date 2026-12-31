/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Compare
public import TopologyByExample.Forcing.FreeQSet.ProjectsQ
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations

/-!
# Transferring conditions and tests

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {O R R' z z' δ p q t : ZFSet.{u}}

variable {d : Presentation V O R z} {d' : Presentation W O R' z'}

/-- A view realised on the first side can be realised on the second. -/
theorem Compares.lift (h : Compares d d' δ) (hp : p ∈ O) (ht : View V z δ p t) :
    ∃ q ∈ O, View W z' δ q t := by
  rcases d.cases with hh | hf | hq
  · have hh' := (h.hechler hh).1
    obtain ⟨-, -, hc⟩ := d'.hechler hh'
    obtain ⟨_, hs, -⟩ := (Presentation.view_hechler hh).mp ht
    obtain ⟨f, hf, -⟩ := hc.zero
    obtain ⟨q, hq, hv⟩ := hc.surj _ hs _ hf
    exact ⟨q, hq, (Presentation.view_hechler hh').mpr ⟨_, hs, hf, hv⟩⟩
  · obtain ⟨hf', ha, -⟩ := h.free hf
    obtain ⟨hs, -, -, hc⟩ := d'.free hf'
    obtain ⟨a, _, hv, rfl⟩ := (Presentation.view_free hf).mp ht
    have hst := ha.restrict hv.1
    have he := FreePoset.empty_mem_promises hs.mem
    obtain ⟨q, hq, hcq⟩ := hc.surj _ hst _ he
    refine ⟨_, hq, (Presentation.view_free hf').mpr ⟨_, _, ⟨hst, he, hcq⟩, ?_⟩⟩
    exact ZFSet.ext fun _ ↦ ⟨fun hx ↦ ZFSet.mem_inter.mpr ⟨hx, (ZFSet.mem_inter.mp hx).2⟩,
      fun hx ↦ (ZFSet.mem_inter.mp hx).1⟩
  · have hq' := (h.separate hq).1
    obtain ⟨-, -, -, hc⟩ := d.separate hq
    obtain ⟨-, -, -, hc'⟩ := d'.separate hq'
    obtain ⟨a, ha, E, -, he, -⟩ := exists_of_mem_sepP (hc.mem (by rwa [d.ordinal]))
    have ha' : a ∈ sepA W := (mem_finSubsetsIn_iff (prod_mem omega_mem rndBinSeqs_mem)).mpr
      ((mem_finSubsetsIn_iff (prod_mem omega_mem rndBinSeqs_mem)).mp ha)
    have hmp : ZFSet.pair a ∅ ∈ sepP W d'.S := mem_sepP.mpr
      ⟨ha', empty_mem_finSubsetsIn (prod_mem omega_mem d'.hs),
        fun _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
    obtain ⟨q, hq, hqv⟩ := hc'.onto _ hmp
    rw [d'.ordinal] at hq
    refine ⟨q, hq, (Presentation.view_sep hq' hq).mpr ?_⟩
    rw [(Presentation.view_sep ‹d.Q› hp).mp ht, he, hqv, FarRelationRows.fst_pair,
      FarRelationRows.fst_pair]

/-- A test below the cut made on one side is compatible with any matching condition. -/
theorem Compares.test (h : Compares d d' δ) (hp : p ∈ O) (hq : q ∈ O)
    (hm : Matches V W z z' δ p q) (ht : t ∈ δ) (hpt : ZFSet.pair p t ∈ R) :
    ∃ b, ZFSet.pair b q ∈ R' ∧ ZFSet.pair b t ∈ R' := by
  rcases d.cases with hh | hf | hs
  · obtain ⟨hh', hc⟩ := h.hechler hh
    exact (Hechler.projects (d.hechler hh).2.2 (d'.hechler hh').2.2
      d.he d.mem d.ordinal_mem d.pre h.sub hc).test _ hp _ hq
        ((match_hechler hh hh').mp hm) _ ht hpt
  · obtain ⟨hf', ha, hc⟩ := h.free hf
    obtain ⟨hs, -, -, hl⟩ := d.free hf
    obtain ⟨hs', -, -, hr⟩ := d'.free hf'
    exact (FreePoset.projects hl hr d.he d.mem d.ordinal_mem d.pre ha hs hs' h.sub hc).test
      _ hp _ hq ((match_free hf hf').mp hm) _ ht hpt
  · obtain ⟨hs', -, he⟩ := h.separate hs
    exact test_q (d.separate hs).2.2.2 (d'.separate hs').2.2.2 d'.hs
      (by rwa [d.ordinal]) (by rwa [d'.ordinal]) ((match_sep hs hs' hp hq).mp hm)
      (by rw [d.ordinal]; exact h.sub ht) (by rw [d'.ordinal]; exact h.sub ht) (he _ ht) hpt

end TopologyByExample.Forcing.FreeQSet
