/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.CloseTemplates
public import TopologyByExample.Forcing.Capture.Signs.Small.EarlyRecord
public import TopologyByExample.Forcing.Capture.Signs.Small.Honour
public import TopologyByExample.Forcing.Capture.Signs.Small.ReplyAgreement
public import TopologyByExample.Forcing.Capture.Signs.Small.ReplyConsistency
public import TopologyByExample.Forcing.Capture.Signs.Small.RuleReplies

/-!
# A guide respecting prescribed signs on a club

Run the decision schedule with the auxiliary requests. At every
closed stage the actual family witnesses consistency of the requests
when the prescribed signs pass the earlier tests. Agreement with
the reply chosen by the schedule gives the sign laws.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Levels

open Germ Program CaptureGuides CaptureVertices CaptureFrame Filter

variable {Ω π D I α β γ δ ε i j k f g h x y z E Q r w c s t a L : ZFSet.{u}} {P : Size.{u}}
  {R : ZFSet.{u} → Prop}

open Diagram

variable {C D' E' Q' c' q e d n m : ZFSet.{u}} {N : Device.{u}}

variable {W Y Z U A v l : ZFSet.{u}}

variable {M : Set ZFSet.{u}} [TransitiveModel M]
  {b J T R : ZFSet.{u}} {J₀ : Size.{u}} {Mask : Columns.{u}}

/-- At a single stage, if the prescribed row passes all earlier
tests on the permitted pool then the two sign laws hold. -/
def AtRow (N : Device.{u}) (S B A r s w q J D E Q c δ : ZFSet.{u}) :=
  ∀ k ∈ S, ∀ Z ∈ B, ∀ Y, apply J δ = mark k Y Z → ZFSet.omega ⊆ Y →
    Approved S B (early B r δ) Y Z → Honours N S B A r s w q δ k Y Z D E Q c

theorem row_pool (h : J ∈ V) (hδ : δ ∈ aleph1In V) (he : apply J δ = mark k Y Z) :
    Y ∈ V := by
  have hm := apply_mem h (trans aleph1In_mem hδ)
  rw [he] at hm
  simpa only [mark, unpack_pair] using (unpack_mem (unpack_mem hm).2).1

theorem at_rows (K : Context V S X B Ω π P I) (hr : Ranked V B r)
    (hs : Ranked V (indices S B Ω) s) (hq : q ∈ V) (hn : N.Correct q)
    (hJ : J ∈ V) (h₀ : Reserve V P J₀ Mask) (h₁ : Selects V (language K.frame) J₀ Mask)
    (H : Family V S B Ω π P D) (hc : Codes V S B Ω π D E Q)
    (L : Catalogue V S X B (indices S B Ω) E Q s w c)
    (hst : Standard S B r (indices S B Ω) E c)
    (hR : Record V S B Ω π P C
      (Supplement V N S B Ω π (indices S B Ω) r s w q J) D R) :
    ∀ᶠ δ in clubs V, AtRow N S B (indices S B Ω) r s w q J D E Q c δ := by
  filter_upwards [club_limit V, club_above (omega_subset_aleph1In (M := V) ZFSet.omega_zero),
    monitor K hr hs hq hn, locked K hr hR, confined K hr hR,
    Check.closure K.frame K.stored hr h₀ h₁ hq hn] with
    δ hδ hz hm hl hconf hcl k hk Z hZ Y he hy hg
  have hY := row_pool hJ hδ.1 he
  have hk' := trans K.stored.domain hk
  have hZ' := trans hr.mem hZ
  have hD := hR.contains _ hδ.1
  have ha : Witness S B Ω π r (indices S B Ω) (apply R δ) D E Q c :=
    ⟨pledge K H hD, hc.coherent K H, hst⟩
  obtain ⟨b, hb, ht, hh, hu⟩ := replies K hr hs N L.vertices hq hδ.1 hk' hY hZ'
    H.mem hc.eq_mem hc.fix_mem L.choices
  have hcons := consistent_replies K H hc L hm hn hz hδ.1 h₀ hcl hZ hy hg
    (K.state_iff.mp (hR.state hδ.1)).2.2 hconf hD hu
  obtain ⟨a, -, ⟨k', -, Y', -, Z', -, he', D', -, E', -, Q', -, c', -, ha', h'⟩, hsub⟩ :=
    hR.accept K hδ.1 hb ht ⟨_, hk', _, hY, _, hZ', he, _, H.mem, _, hc.eq_mem,
      _, hc.fix_mem, _, L.choices, ha, hh⟩ hcons
  have eq := he.symm.trans he'
  simp only [mark, ZFSet.pair_inj] at eq
  obtain ⟨rfl, rfl, rfl⟩ := eq
  have hsuc := (isLimitOrdinal_aleph1In (M := V)).2.2 _ hδ.1
  have hc' : Contains S D a :=
    fun _ _ hp ↦ hR.contains _ hsuc _ _ (hsub hp)
  exact honour K H hn L hk hZ (replies_agree K hr hs hδ.1 hZ hm hl H ha ha' h') hc'

theorem ranks (K : Context V S X B Ω π P I) :
    ∃ r s, Ranked V B r ∧ Ranked V (indices S B Ω) s := by
  have hm := arrays_mem K.stored
  have hB := K.stored.tests
  have hu := K.levels.indices
  have hi := hasInjectionIn_trans hm hB aleph1In_mem
    (hasInjectionIn_of_subset hm (show arrays S B ⊆ B from ZFSet.sep_subset)) K.stored.size
  obtain ⟨r, hr, hr'⟩ := K.stored.size
  obtain ⟨s, hs, hs'⟩ := hasInjectionIn_prod_of_bounds aleph1In_mem isCardinalIn_aleph1In
    omega_subset_aleph1In hu hm (hasInjectionIn_of_subset hu K.levels.small) hi
  exact ⟨r, s, ⟨hB, hr, hr'⟩, prod_mem hu hm, hs, hs'⟩

/-- A family with lists, the initial requests and both sign laws on a club. -/
theorem guide (K : Context V S X B Ω π P I) (hmv : M ⊆ V)
    (hL : AddsLists M V S B P) (hC : C ∈ states V S B Ω π P)
    (hq : q ∈ V) (hn : N.Correct q) (hJ : J ∈ V) (hw : w ∈ V)
    (hw' : IsInjection (aleph1In V) X w)
    (h₀ : Reserve V P J₀ Mask) (h₁ : Selects V (language K.frame) J₀ Mask) :
    ∃ D r s E Q c b, Family V S B Ω π P D ∧ HasLists M V S B Ω D ∧ Contains S D C ∧
      Ranked V B r ∧ Ranked V (indices S B Ω) s ∧ Codes V S B Ω π D E Q ∧
      c ∈ V ∧ ZFSet.IsFunc (indices S B Ω) B c ∧ Standard S B r (indices S B Ω) E c ∧
      b ∈ V ∧ IsClubIn V b ∧ ∀ δ ∈ b, AtRow N S B (indices S B Ω) r s w q J D E Q c δ := by
  obtain ⟨r, s, hr, hs⟩ := ranks K
  have hd := Rule.supplement_def N K.stored.domain hr.mem K.levels.indices K.levels.mem
    hs.mem hr.graph hs.graph hw hq hJ
  obtain ⟨D, H, hl, hD, R, hR⟩ := K.run hmv hL hC hd
  obtain ⟨E, Q, hc⟩ := codes K H
  obtain ⟨c, hm, hf, hg⟩ := standard K.frame K.stored (hc.classes K H) hr
  have L := Standard.catalogue (hc.classes K H) hs hw hw' hm hg
  obtain ⟨b, hb, hb', he⟩ := at_rows K hr hs hq hn hJ h₀ h₁ H hc L hg hR
  exact ⟨D, r, s, E, Q, c, b, H, hl, hD, hr, hs, hc, hm, hf, hg, hb, hb', he⟩

end Levels

end TopologyByExample.Forcing.CaptureSmall
