/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Capture.Localize.Words.Along
public import TopologyByExample.Forcing.Capture.Localize.Words.Correct

/-!
# Joining exact bounds on two consecutive segments

Merge the two lists, correct the finitely many exceptions on each
side of the cut, and splice the witnesses together. The lower
answer for the intermediate word is the original lower answer.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureStart
open CaptureLists (Names)
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph countable_range)
open PartitionForcing

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L H z v x U S : ZFSet.{u}}
  {G K : Set ZFSet.{u}} {J : C.Iter f j} {I : C.Iter f i}
  {N : Set ZFSet.{u}} [TransitiveModel N] {c h : ℕ → ℕ}

/-- The empty discrepancy list fits every width. -/
theorem slim_empty : Slim N Y c ∅ := by
  refine ⟨empty_mem _, ZFSet.empty_subset _, fun n ↦ ?_⟩
  have hs : slice (∅ : ZFSet.{u}) n = ∅ :=
    Set.eq_empty_of_forall_notMem fun _ h ↦ ZFSet.notMem_empty _ h
  rw [hs, Set.encard_empty]
  exact zero_le

/-- There are no discrepancies on a segment of length zero. -/
theorem strong_self (I : C.Iter f i) (hx : X ∈ M.carrier) : Strong I I X := by
  intro N _ _ s _ _ m hm c _ Y H ha E he F hf
  refine ⟨_, slim_empty, fun t ht ↦ ⟨∅, I.poset.one_mem_P, (C.empty_valid i).cut_eq (fun _ h ↦ h),
    matches_refl, fun a ha' _ q hq _ hat ↦ ?_⟩⟩
  rw [(I.mem_iff.mp hq).cut_eq (fun _ h ↦ h)]
  refine (CaptureEvents.forces_iff (hf.names.borel _ ha').toCode
    (trans (tuples_mem _ hx _ (trans omega_mem hm)) ht)).mpr fun G hg hq' ↦ ?_
  exact (hf.iff _ hg _ ht _ ha').mpr
    (((projects_self I hx hm he).iff _ hg _ ht _ ha').mp ⟨_, hq', hat⟩)

/-- Splicing matching witnesses composes the two implications. -/
theorem join (I : C.Iter f i) (J : C.Iter f j) (K : C.Iter f k) (hi : i ⊆ j) (hj : j ⊆ k)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (he : Names K.poset X m H E) (hw : Names J.poset X m H W) (hf : Names I.poset X m H F)
    (h₁ : Exact I J s (tuples M.carrier X m) H W F L)
    (h₂ : Exact J K s (tuples M.carrier X m) H E W L) :
    Exact I K s (tuples M.carrier X m) H E F L := by
  intro t ht
  obtain ⟨p, hp, hpi, hpm, hps⟩ := h₁ _ ht
  obtain ⟨q, hq, hqj, hqm, hqs⟩ := h₂ _ ht
  have hl := K.splice_le J hj (K.mem_iff.mp hq) (show J.poset.Le p (restrict q j) by
    rw [hqj]
    exact J.poset.le_one _ hp)
  have hv := J.mem_iff.mp hp
  refine ⟨_, hl.mem_left, ?_, Matches.join (j := j) ?_ ?_,
    (safe_iff I K (fun _ h ↦ hj (hi h)) hx hm he hf ht).mpr ?_⟩
  · rw [← restrict_twice hi, splice_cut hv, hpi]
  · rw [splice_cut hv]
    exact hpm
  · rw [Matches, ← guide_restrict, splice_tail hv, guide_restrict]
    exact hqm
  intro G hg hr a ha hn hh
  have hp' := K.cut_mem_project J hj hg hr
  rw [splice_cut hv] at hp'
  have hv' := (safe_iff J K hj hx hm he hw ht).mp hqs _ hg (hg.upward hr hq hl) _ ha hn hh
  have h' := (safe_iff I J hi hx hm hw hf ht).mp hps _ (K.project_generic J hj hg)
    hp' _ ha hn hv'
  rw [C.project_project hi] at h'
  exact h'

/-- Exact localization composes along adjacent segments. -/
theorem compose {K₀ : C.Iter f k} (B : LocalizationHypotheses K₀ b X)
    (I : C.Iter f i) (J : C.Iter f j) (hb : b ⊆ i) (hi : i ⊆ j) (hj : j ⊆ k)
    (hx : X ∈ M.carrier)
    (h₁ : Strong I J X) (h₂ : Strong J K₀ X) :
    Strong I K₀ X := by
  intro N _ hn s hs hp m hm c hbudget Y H ha E he F hf
  have hpat := hp.tail I.mem J.mem hi
  have hbj : b ⊆ j := fun _ ha ↦ hi (hb ha)
  obtain ⟨W, hw⟩ := projection B J hbj hj hx N hn s hs hpat m hm Y H ha E he
  have hu := between B.mixing I J hi hj B.sound hp hx hm he hf hw
  obtain ⟨b, hbw, hbw'⟩ := hbudget.root
  obtain ⟨γ, hγ⟩ := hbw.code
  obtain ⟨D, hd, hd'⟩ := h₁ N hn s hs hp _ hm _ hbw _ _ ha _ hw.names _ hu
  obtain ⟨A, ha', ha''⟩ := h₂ N hn s hs hpat _ hm _ hbw _ _ ha _ he _ hw
  have hsub : ({D, A} : ZFSet.{u}) ⊆ slaloms M.carrier Y b := by
    intro z hz
    exact (mem_slaloms ha.values).mpr ((ZFSet.mem_pair.mp hz).elim
      (fun e ↦ e.symm ▸ hd) (fun e ↦ e.symm ▸ ha'))
  obtain ⟨L, hl, hl'⟩ := merge ha.values (upair_mem hd.mem ha'.mem)
    (isCountableIn_upair hd.mem ha'.mem) hsub hγ hbw.grows hbw.one hbw'
  have hfin : ∀ U ∈ ({D, A} : ZFSet.{u}), ((U ∩ H) \ L).toSet.Finite := fun _ h ↦
    missed_finite ha ((hl' _ h).mono fun _ h _ _ h' ↦ h h')
  exact ⟨_, hl, join I J K₀ hi hj hx hm he hw.names hf.names
    (hd'.correct (B.cut J hj) I hb hi hp hx hm ha.mem hw.names hu hl.mem
      (hfin _ (ZFSet.mem_pair.mpr (.inl rfl))))
    (ha''.correct B J hbj hj hpat hx hm ha.mem he hw hl.mem
      (hfin _ (ZFSet.mem_pair.mpr (.inr rfl))))⟩

end TopologyByExample.Forcing.CaptureWords
