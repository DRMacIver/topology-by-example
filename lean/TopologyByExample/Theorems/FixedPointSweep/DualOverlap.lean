/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.DualBounds
public import TopologyByExample.Theorems.FixedPointSweep.Rays

/-!
# The intersection of two dual blocks

Distinct faces of the same dimension can share dual points only
on the duals of larger faces. Strip off the common final segment
of two flags until their common endpoint is a centre.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Tiling

variable {m : ℕ} {P : Tiling m} {A B C : Panel m} {x : V m}

theorem flag_joint {C : Panel m} {z : V m}
    (ha : P.Flag A C z) (hb : P.Flag B C z) (hz : z ∈ C.core)
    (hd : A.dim = B.dim) (hn : A ≠ B) :
    ∃ D, A.dim < D.dim ∧ P.Flag D C z := by
  by_cases h : z = C.ctr
  · have hlt : A.dim < C.dim := by
      by_contra! hle
      have ea := eq_of_le ha.fst ha.last ha.sub hle
      have eb := eq_of_le hb.fst hb.last hb.sub (hle.trans_eq hd)
      exact hn (ea.trans eb.symm)
    exact ⟨_, hlt, h.symm ▸ Flag.point ha.last⟩
  obtain ⟨D, w, s, hD, hs, hne, h₁, ez⟩ := ha.split hz h
  obtain ⟨E, v, t, hE, ht, hne', h₂, ez'⟩ := hb.split hz h
  have bd := (proper hD.last ha.last hs hne).2 w hD.mem
  have be := (proper hE.last hb.last ht hne').2 v hE.mem
  obtain ⟨_, ew⟩ := Panel.radial_unique (hs hD.mem) (ht hE.mem) bd be h₁.1 h₂.1
    (ez.symm.trans ez')
  subst v
  obtain ⟨F, hf, sub, hw⟩ := hD.shorten
  obtain ⟨G, hg, _, hw'⟩ := hE.shorten
  have e := core_unique hf.last hg.last hw hw'
  subst G
  obtain ⟨M, hm, hy⟩ := flag_joint hf hg hw hd hn
  have hfc : F ≠ C := fun e ↦ bd (e ▸ hw)
  refine ⟨M, hm, ?_⟩
  rw [ez]
  exact hy.step ha.last (sub.trans hs) hfc ⟨h₁.1.le, h₁.2.le⟩
termination_by C.dim
decreasing_by exact (Panel.dim_mono sub).trans_lt (proper hD.last ha.last hs hne).1

theorem dual_overlap (ha : x ∈ P.dual A) (hb : x ∈ P.dual B)
    (hd : A.dim = B.dim) (hn : A ≠ B) :
    ∃ D ∈ P.faces, A.dim < D.dim ∧ x ∈ P.dual D := by
  obtain ⟨C, hc, hx⟩ := dual_core ha
  obtain ⟨E, he, hy⟩ := dual_core hb
  have e := core_unique hc.last he.last hx hy
  subst E
  obtain ⟨D, hd', h⟩ := flag_joint hc he hx hd hn
  exact ⟨D, h.fst, hd', C, h⟩

end Tiling

end TopologyByExample.FixedPointIndex.Sweep
