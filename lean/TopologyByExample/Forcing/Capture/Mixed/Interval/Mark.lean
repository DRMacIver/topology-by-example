/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Factorization.Reading
public import TopologyByExample.Forcing.Boolean.Factorization.Refinement
public import TopologyByExample.Forcing.Capture.Mixed.Interval.Basic
public import TopologyByExample.Forcing.Capture.Mixed.Interval.Family
public import TopologyByExample.Forcing.Capture.Mixed.Interval.Pair
public import TopologyByExample.Forcing.Capture.Mixed.Lift.Step
public import TopologyByExample.Forcing.Capture.Mixed.Masters.Tower
public import TopologyByExample.Forcing.Capture.Mixed.Transition.Quiet

/-!
# Lifting a tower through a simultaneous marking step

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages
open NoNewReals (IsChain)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V} {G J : Set ZFSet.{u}}
  {A C K N S T c d i p q r u v w x z θ σ τ : ZFSet.{u}}

open CaptureLift CaptureNoNew

variable {P : ForcingPoset M.carrier} {R : ForcedPosetData M P} {t₀ : Presented R i}

/-- Apply the tower lemma for the marking order inside the first
extension. The condition and the marking order both have names
visible in every member of the tower. -/
theorem mark_inside (ht : IsChain M.carrier θ T)
    (hk : ∀ K ∈ T, Knows P θ K ∧ Tagged t₀ θ K)
    (hf : CaptureMarks.Quiet P) (hr : Marking R)
    (hg : IsGeneric P G) (hpg : p ∈ G) (hm : p ∈ masters P T)
    (hd : d ∈ G) (ha : ZFSet.pair d σ ∈ twoStepP M P R) (hs : ∀ K ∈ T, σ ∈ K) :
    ∃ r ∈ masters (R.eval hg) (family P G T), (R.eval hg).Le r (val G σ) := by
  obtain ⟨S, ht', he⟩ := NoNewReals.exists_chain_extend hg (preserves_one hf G hg) ht
    (fun K hK ↦ (hk K hK).1.points) (fun K hK ↦ (hk K hK).1.order)
    (fun K hK ↦ (hk K hK).1.top) (fun K hK ↦ (hk K hK).1.pow)
    (fun K hK ↦ ⟨_, hpg, (mem_masters.mp hm).2 K hK⟩)
  rw [show family P G T = S from ZFSet.ext fun x ↦
    (lifts_family P G T x).trans (he x).symm]
  have hv : ∀ N ∈ S, (R.eval hg).P ∈ N := by
    intro N hn
    obtain ⟨K, hK, rfl⟩ := (he N).mp hn
    obtain ⟨C, hc, hn, hv⟩ := (hk K hK).2.name
    exact (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨_, hc, hn, hv G hg⟩
  have hw : ∀ N ∈ S, val G σ ∈ N := by
    intro N hn
    obtain ⟨K, hK, rfl⟩ := (he N).mp hn
    exact (mem_genericSubmodel_iff P hg.one_mem).mpr
      ⟨_, hs K hK, R.B_names _ (mem_twoStepP.mp ha).2.1, rfl⟩
  have hσ := eval_mem hg hd ha
  obtain ⟨Q, A, h, hq, hq'⟩ := hr G hg
  rw [hq'] at hv hσ ⊢
  obtain ⟨r, hl, hm⟩ := h.chain hq ht' hv hσ hw
  exact ⟨_, mem_masters.mpr ⟨hl.mem_left, fun N hn ↦ (hm N hn).basic⟩, hl⟩

/-- The interval assertion for the successor before changing
the horizontal universe. -/
theorem mark_interval (ht : IsChain M.carrier θ T)
    (hk : ∀ K ∈ T, Knows P θ K ∧ Tagged t₀ θ K)
    (hn : Normal P) (hf : CaptureMarks.Quiet P) (hr : Marking R) :
    Interval P t₀.poset T := by
  have c := CaptureLift.cut t₀ hn
  by_cases he : ∃ K, K ∈ T
  swap
  · exact interval_empty c he
  obtain ⟨K, hK, hmin⟩ := first_model ht he
  refine interval_of_strengthening c fun x hx hx' p hm hs ↦ ?_
  obtain ⟨d, -, σ, hσ, ha, hxd, hax⟩ := (hk K hK).2.anchor hx (hx' K hK)
  obtain ⟨G, hg, hpg⟩ := exists_generic M P (mem_masters.mp hm).1
  obtain ⟨J, hj, hxj, he⟩ := c.extend hg hx ⟨_, hpg, hs⟩
  have hd : d ∈ G := he ▸ mem_part.mpr
    ⟨(mem_twoStepP.mp ha).1, hj.upward hxj hxd.mem_right hxd⟩
  obtain ⟨r, hm', hl⟩ := mark_inside ht hk hf hr hg hpg hm hd ha fun N hN ↦ hmin N hN hσ
  obtain ⟨q, hq, τ, hb, hb'⟩ := TwoStep.exists_pair_of_eval_mem hg (mem_masters.mp hm').1
  rw [← hb'] at hm' hl
  obtain ⟨u, hu, -, hle⟩ := CaptureLift.compare hg hq hb hd ha hl
  obtain ⟨v, hv, hforce⟩ := secure ht hg (mem_twoStepP.mp hb).2.1 hm'
  obtain ⟨w, hw, hwp, hwv⟩ := hg.directed hpg hv
  obtain ⟨z, -, hzw, hzu⟩ := hg.directed hw hu
  have hza := (TwoStep.strengthen hle.mem_left hzu).trans hle
  have hzp := hzw.trans hwp
  refine ⟨_, mem_masters.mpr ⟨t₀.tag hza.mem_left, fun N hN ↦ ?_⟩,
    (tag_below t₀ hza.mem_left).trans (c.mono hzp), ?_⟩
  · exact tag_master (hk N hN).2 (hk N hN).1 hn hza.mem_left
      ((mem_masters.mp ((masters_value _ _).down hzp hm)).2 N hN)
      fun J hj hz ↦ hforce J hj (hj.upward hz hwv.mem_right (hzw.trans hwv)) N hN
  exact (t₀.tag_le (t₀.tag ha) (by rw [t₀.read_new ha]; exact sat_le.mpr (below hza))).trans hax

end TopologyByExample.Forcing.CaptureMixed
