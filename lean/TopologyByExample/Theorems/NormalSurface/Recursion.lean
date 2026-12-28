/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSurface.Earlier

/-!
# An increasing sequence of charts covering the surface

At stage i all requests listed before i that concern old points and
approach the collapsed endpoint can be met simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NormalSurface

open Set
open SpecialAronszajn Cardinal Filter Topology

namespace Plan

variable {e : Plan} {i : Stage} {H : Iio i → Chart}

theorem step (h : e.History i H) :
    ∃ g : Chart, e.Entry i g ∧ ∀ j, g.Extends (H j) := by
  obtain ⟨f, hd, hb, hr⟩ := earlier h
  have hf : Fresh f (e.rank.symm i) := by
    intro y hy
    rw [hd]
    simp [prior, hy.not_gt]
  obtain ⟨w, hw⟩ := capture hb hf (e.countable i)
  have he := w.extension hb.sub hf
  refine ⟨w.extend hb.sub hf, ⟨?_, he.trans hb, ?_⟩, fun j ↦ he.trans (hr j)⟩
  · ext p
    rw [w.domain hb.sub hf, hd, ← Equiv.apply_eq_iff_eq e.rank, e.rank.apply_symm_apply]
    simp only [prior, seen, mem_ofPred_eq, or_assoc, le_iff_lt_or_eq]
  intro D hD ho ha hl
  exact hw D hD ⟨ho.trans hd.ge, ha, hl⟩

variable (e)

/-- Use the next chart when the earlier choices are compatible. -/
def advance (i : Stage) (d : ∀ j : Stage, j < i → Chart) : Chart := by
  classical
  exact if h : e.History i (fun j ↦ d j j.property) then (step h).choose else base

/-- The chart at a countable ordinal. -/
def row : Stage → Chart := wellFounded_lt.fix e.advance

theorem specification (i : Stage) :
    e.Entry i (e.row i) ∧ ∀ j < i, (e.row i).Extends (e.row j) := by
  induction i using (show WellFounded ((· < ·) : Stage → Stage → Prop) from
      wellFounded_lt).induction with
  | h i ih =>
    have h : e.History i (fun j ↦ e.row j) :=
      ⟨fun j ↦ (ih j j.property).1, fun j k hj ↦ (ih k k.property).2 j hj⟩
    have he : e.row i = (step h).choose := by
      change wellFounded_lt.fix e.advance i = _
      rw [WellFounded.fix_eq, advance]
      exact dite_eq_left h
    rw [he]
    exact ⟨(step h).choose_spec.1, fun j hj ↦ (step h).choose_spec.2 ⟨j, hj⟩⟩

theorem entry (i : Stage) : e.Entry i (e.row i) := (e.specification i).1

theorem extendsOfLE {j i : Stage} (h : j ≤ i) : (e.row i).Extends (e.row j) := by
  rcases h.eq_or_lt with rfl | hl
  · exact (e.row _).extends_self
  exact (e.specification i).2 j hl

theorem covers (p : Point) : p ∈ (e.row (e.rank p.x)).domain := by
  rw [(e.entry _).domain]
  exact Or.inr le_rfl

end Plan

end TopologyByExample.NormalSurface
