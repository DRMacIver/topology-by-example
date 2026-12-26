/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.ProjectedRows
public import TopologyByExample.Forcing.Capture.Steps.Wide.EarlierRows
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Row

/-!
# A ground table for the comparison book

The possible comparison triples fit into a single ground set, because
the preparation adds no countable graphs. Each row can therefore be
represented by a ground relation using the same bound at every cut.
An internal table of such relations gives earlier rows automatically.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns CaptureIteration CaptureIteration.Plan

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {G : Set ZFSet.{u}} {D T B j : ZFSet.{u}}
  {hd : D ∈ M.carrier} {wide : Bool}

/-- A common bound on comparison triples over all cuts of the preparation. -/
def comparisonSpace (V : Set ZFSet.{u}) [TransitiveModel V] (D : ZFSet.{u}) (wide : Bool) :=
  triples V (cntPartialFunsIn V D (entries V wide)) wide

theorem comparisonSpace_mem (hd : D ∈ V) (wide : Bool) : comparisonSpace V D wide ∈ V :=
  triples_mem (cntPartialFunsIn_mem hd (entries_mem wide)) wide

/-- Any smaller plan using old coordinates has only old comparison triples. -/
theorem triples_subset {C : Plan W wide} (h : CaptureStart.FixedCounts V W)
    (hd : D ∈ V) (hs : C.κ ⊆ D) :
    triples W (C.pool j) wide ⊆ comparisonSpace V D wide := by
  have ha : entries W wide = entries V wide :=
    congrArg₂ ZFSet.prod (by cases wide <;> first | rfl | exact h.aleph1) h.aleph1
  rw [triples, ha]
  intro z hz
  obtain ⟨p, hp, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
  have hv := mem_pool.mp hp
  have ht : p ⊆ ZFSet.prod D (entries V wide) := by
    rw [← ha]
    intro a h
    obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hv.sub h)
    exact ZFSet.pair_mem_prod.mpr ⟨hs hi, hb⟩
  have hp' := h.old_partial hd (entries_mem wide) hv.mem ht hv.fn hv.countable
  exact ZFSet.pair_mem_prod.mpr ⟨(mem_cntPartialFunsIn hd (entries_mem wide)).mpr
    ⟨hp', ht, hv.fn, h.down (dom_mem hp') hv.countable⟩, hy⟩

/-- Interpreting an internal relation table produces a book with earlier rows. -/
theorem exists_earlierRows (hg : IsGeneric (prep hd true) G) (ht : T ∈ M.carrier)
    (hb : B ∈ M.carrier) :
    ∃ f ∈ (M.extend _ hg).carrier, ZFSet.IsFunc D (powersetIn (M.extend _ hg).carrier T) f ∧
      EarlierRows hg f D ∧ ∀ i, ∀ hi : i ∈ D,
        apply f i = (prep (trans hd hi) true).readRelation
          (prep_project (trans hd hi) G true) T (apply B i) := by
  obtain ⟨f, hf, hff, hr⟩ := exists_readings hg ht hb
  exact ⟨_, hf, hff, fun _ hi hs ho _ ↦ readings_earlier hg ht hb hff hr hi ho hs, hr⟩

end TopologyByExample.Forcing.CaptureWide
