/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideRows
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Table
public import TopologyByExample.Forcing.Capture.Iteration.Pure.GuideDecisions
public import TopologyByExample.Forcing.Capture.Frame.Rank.Boolean

/-!
# The fan order as a family of guides

Use all trees with a given stem as a guide. Every tree has a stem
and every stem is realized. Numbering by the natural numbers already
suffices for an alphabet of any of the supported sizes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan.System

open TransitiveModel CapturePatterns


open CaptureIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {m d S D : ZFSet.{u}}
  {F : System V}

/-- The ultrafilter trees are ordered by inclusion. -/
theorem sets (F : System V) : F.poset.SetOrder where
  nonempty := by
    intro p hp
    obtain ⟨s, hs⟩ := (F.mem_poset.mp hp).2
    exact ⟨s, hs.1⟩
  le_iff := fun _ _ hp hq ↦ F.le_iff.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hp, hq, h⟩⟩

/-- Code the set of nodes of a tree by a real. -/
theorem size_reals (F : System V) :
    HasInjectionIn V F.poset.P (powersetIn V ZFSet.omega) := by
  have ht := finSeqs_mem_of_mem (omega_mem (M := V))
  refine hasInjectionIn_trans F.poset.P_mem (powersetIn_mem ht) (powersetIn_mem omega_mem)
    (hasInjectionIn_of_subset F.poset.P_mem ?_)
    (hasInjectionIn_powersetIn_of_hasInjectionIn ht omega_mem isCountableIn_finSeqs_omega)
  exact fun _ hp ↦ (mem_powersetIn ht).mpr
    ⟨trans F.poset.P_mem hp, (F.mem_poset.mp hp).1.2.1⟩

/-- Choose all families of trees at numbered stems. -/
theorem rows (F : System V) (hm : m ∈ V) (hd : D ∈ V) :
    ∃ S ∈ V, GuideRows D S fun d p ↦ p ∈ F.poset.P ∧ F.Stem p (apply m d) := by
  have hp := F.poset.P_mem
  refine GuideRows.exists (Q := F.poset) hd ?_ fun _ _ _ h ↦ h.1
  zfdef [F.definable_stem]
  exact FormulaMeta.defTerm_apply (.const hm) (.var 0)

theorem cover (hm : Numbering V m) (hd : ZFSet.omega ⊆ D)
    (h : GuideRows D S fun d p ↦ p ∈ F.poset.P ∧ F.Stem p (apply m d)) :
    GuideCover F.poset D S := by
  refine h.cover F.sets (fun _ _ _ h ↦ h.1)
    (fun _ _ _ _ hp hq ↦ hp.2.inter hp.1 hq.2 hq.1) ?_
  intro p hp
  obtain ⟨ht, s, hs⟩ := F.mem_poset.mp hp
  obtain ⟨d, hd', he⟩ := hm.onto _ (ht.2.1 hs.1)
  exact ⟨d, hd hd', hp, he.symm ▸ hs⟩

theorem nonempty (hm : Numbering V m)
    (h : GuideRows D S fun d p ↦ p ∈ F.poset.P ∧ F.Stem p (apply m d)) (hd : d ∈ D) :
    ∃ p, p ∈ apply S d := by
  obtain ⟨p, hp, hs⟩ := CaptureRank.stem F (hm.stem_at d)
  exact ⟨p, (h hd).mpr ⟨hp, hs⟩⟩

variable {M : CTM.{u}} {s : ZFSet.{u}}

/-- Pure decision at a stem. -/
theorem decisions (F : System M.carrier) (hs : s ∈ finSeqs ZFSet.omega) :
    GuideDecisions F.poset fun p ↦ F.Stem p s :=
  fun _ _ _ hT he ht ↦ CaptureRank.value_decide he (trans hT ht) hs

end TopologyByExample.Forcing.CaptureFan.System
