/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.CountableSamples
public import TopologyByExample.Forcing.Capture.Frame.Base.SelectLists

/-!
# List guides for countably complete ideals

Localize the original array on pairs and the remaining finite profiles
on parameters. The two lists together catch all discrepancies on a
positive piece of every finite pattern. Installing the resulting dense
tasks gives the required guide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture.Trace

open TransitiveModel PartitionForcing

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {S B X D I : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop} {Γ : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Extend a measurable scheme by the exact discrepancy requests for a matrix. -/
theorem CountableCover.addsLists (hcov : CountableCover S B D P) (hmv : M ⊆ V)
    (F : Frame V S X B) (hs : Stored V S B) (hP : Positive S B P D)
    (hl : Localizes M V S B) : AddsLists M V S B P D := by
  intro c hc b hb e he Γ hΓ v hv hr
  obtain ⟨r, hbudget, hw⟩ := hc.root
  obtain ⟨L, hL, hloc⟩ := he.localize hmv F hl hP.letters hb hbudget
  obtain ⟨T, hT, htail, hroom⟩ := hbudget.reserve hw hL
  obtain ⟨d, hd, hiff⟩ := he.outside F hP.letters (hs.pairs F.alg hT.mem hT.sub)
  have hsp : Sparse S D d := by
    intro u hu l hl
    filter_upwards [htail, hloc u hu l hl] with n hsub hn
    intro x hx he
    obtain ⟨he, hnot⟩ := (hiff u hu l hl _ (zfNat_mem_omega _) x hx).mp he
    exact hnot (hsub (hn x hx he))
  obtain ⟨G, hg⟩ := hsp.samples M F hs hP hcov he hd
    (fun u hu l hl j hj x hx h ↦ ((hiff u hu l hl j hj x hx).mp h).1) hΓ hv hr
  obtain ⟨W, hW, hmeet⟩ := hg.listsOn hmv F hl hP.letters hbudget hb hd
  refine ⟨_, hroom W hW, fun t s ht hs ↦ hP.mono (hmeet t s ht hs) ?_⟩
  intro l hl hh
  refine ⟨hh.1, fun u hu j hj x hx he ↦ ?_⟩
  by_cases h : row T j x
  · exact .inl (ZFSet.mem_union.mpr (.inl h))
  have hd := (hiff u (hs.2 hu) l hl j hj x hx).mpr ⟨he, h⟩
  exact (hh.2 u hu j hj x hx hd).imp (fun h ↦ ZFSet.mem_union.mpr (.inr h)) id

/-- A guide with measurable limits and uniform discrepancy lists, extending
the given family of initial requests. -/
theorem CountableCover.guide (hcov : CountableCover S B D P) (hmv : M ⊆ V)
    (F : Frame V S X B) (hs : Stored V S B) (hP : Positive S B P D) (hi : Presents V P I D)
    (hl : Localizes M V S B) (hΓ : Scheme S B P Γ) :
    ∃ U, TestGuide V S B D P Γ U ∧ Lists M V S B U D :=
  testGuide_lists hmv F hs hP hi (hcov.addsLists hmv F hs hP hl) hΓ

end TopologyByExample.Forcing.Capture.Trace
