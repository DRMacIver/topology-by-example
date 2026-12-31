/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Needed
public import TopologyByExample.Forcing.SplittingLimit.Build.Splitting
public import TopologyByExample.Forcing.SplittingLimit.Build.Advance

/-!
# Successor stages with an accumulating list of requests

First activate every outstanding record needed at the next level, then split
the specified point. No discarded information is required to process later requests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

/-- The part of a stage independent of the registry of perfect sets. -/
structure Working (V : Set ZFSet.{u}) [TransitiveModel V] (a H Q R : ZFSet.{u}) : Prop where
  frame : Frame V a H
  qm : Q ∈ V
  qc : IsCountableIn V Q
  valid : ∀ q ∈ Q, Valid V a H q
  act : Active V a (apply H a) R
  encoded : ∀ r ∈ R, Encoded r
  engaged : Engaged (apply H a) R
  served : Served (apply H a) R Q

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a H R Q N P s q S : ZFSet.{u}}

private theorem next_engaged (h : Frame V a H) (he : Engaged (apply H a) R)
    (hs : s ∈ apply H a) (hr : Active V a (apply H a) S)
    (ha : Adds R (needed V (apply H a) R Q s) S) :
    Engaged (forkAt V a (apply H a) s P) S := by
  intro r hmem
  have hv := hr.sound r hmem
  have hl := mem_up_to h.ord hv.ord hv.sub
  apply (h.next_fork hs hl).mpr
  rcases ha.source r hmem with hold | ⟨t, ht, hw⟩
  · exact .inl (he r hold)
  rw [hw.1, hw.centre_eq]
  exact (ZFSet.mem_sep.mp ht).2.choose_spec.2.2.1

private theorem next_served (h : Frame V a H) (hs : s ∈ apply H a)
    (hm : Q ∈ V) (hv : ∀ q ∈ Q, Form V a H q)
    (ha : Adds R (needed V (apply H a) R Q s) S) :
    Served (forkAt V a (apply H a) s P) S Q := by
  intro q hq z hz hf
  by_cases hh : ∃ r ∈ R, Supplies r (focus q z)
  · obtain ⟨r, hr, he⟩ := hh
    exact ⟨r, ha.old hr, he⟩
  have hp := hv _ hq
  refine ha.serves _ (ZFSet.mem_sep.mpr
    ⟨hp.bounded_focus h (trans hm hq) hz, q, hq, ⟨z, hz, rfl⟩, ?_, hh⟩)
  rw [low_focus, centre_focus]
  exact (h.next_fork hs hp.lo).mp hf

/-- Add a batch of requests and split s. -/
theorem Working.next (h : Working V a H Q R) (hs : s ∈ apply H a)
    (hN : N ∈ V) (hn : IsCountableIn V N) (hf : ∀ q ∈ N, Fresh V a H R q) :
    ∃ H' S, Working V (insert a a) H' (Q ∪ N) S ∧
      (∀ b ∈ insert a a, apply H' b = apply H b) ∧ R ⊆ S ∧
      Fork (apply H' (insert a a)) a s := by
  have hg := h.frame
  obtain ⟨S, hr, ha⟩ := activate_at hg hs h.act h.engaged h.qm h.qc h.valid h.served hN hn hf
  obtain ⟨P, hp, hl, hk⟩ := hr.split hg.am hg.ac hg.km hg.top hs
  obtain ⟨H', ht, he, he'⟩ := hg.extend hs hp hl
  have hv : ∀ q ∈ Q ∪ N, Valid V a H q := fun q hq ↦
    (ZFSet.mem_union.mp hq).elim (h.valid _) (fun hn ↦ (hf q hn).valid hg h.act.mem)
  refine ⟨H', S, ⟨ht, union_mem h.qm hN, isCountableIn_union h.qm hN h.qc hn,
    fun q hq ↦ (hv _ hq).mono (subset_insert_self _) (fun _ hb ↦ (he _ hb).symm),
    ?_, fun r hmem ↦ ?_, ?_, ?_⟩, he, ha.old, ?_⟩
  · rwa [he']
  · exact (ha.encoded r hmem).elim (h.encoded r) id
  · rw [he']
    exact next_engaged hg h.engaged hs hr ha
  · rw [he']
    exact next_served hg hs (union_mem h.qm hN) (fun q hq ↦ (hv q hq).1) ha
  rw [he']
  exact forkAt_splits hg.am hg.top hs P

end TopologyByExample.Forcing.SplittingLimit.Build
