/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Fibres.Split
public import TopologyByExample.Forcing.Capture.Frame.Rank.Thin

/-!
# Positive joint tests overlap

The chain condition applies to any internal sequence of joint tests. After
concatenation a family of positive tests cannot have all its pairwise
intersections thin.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureVertices

open CaptureFrame CaptureRank

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X m n : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Some two distinct rows of a positive joint sequence overlap positively. -/
theorem TraceCCC.overlap (hc : TraceCCC V X) (hx : X ∈ V) (hm : m ∈ ZFSet.omega)
    (hn : n ∈ ZFSet.omega) (hd : Definable3 V R)
    (hb : ∀ α ∈ aleph1In V, BorelPair V X m n (R α))
    (hp : ∀ α ∈ aleph1In V, JointPositive V X m n (R α)) :
    ∃ α ∈ aleph1In V, ∃ β ∈ aleph1In V, α ≠ β ∧
      JointPositive V X m n (fun x z ↦ R α x z ∧ R β x z) := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨s⟩ := exists_tupleSplit hx k l
  let S α t := R α (apply s.fst t) (apply s.snd t)
  have hS : Definable2 V S := by
    have hf := s.left.mem
    have hg := s.right.mem
    unfold S
    zfdef [hd, def_app, app_mem]
  by_contra h
  have hi : EventuallyThin V X (zfNat (k + l)) S := by
    refine of_pairwise_thin hx (zfNat_mem_omega _) hc hS (fun _ ha ↦ s.borel (hb _ ha)) ?_
    intro α ha β hb hpos
    by_contra hn
    apply h
    refine ⟨_, ha, _, hb, hn, (s.jointPositive_iff hx).mpr ?_⟩
    intro D hd hs hc
    obtain ⟨t, ht, dt, at', hu⟩ := hpos D hd hs hc
    obtain ⟨h₁, h₂⟩ := ZFSet.mem_inter.mp hu
    exact ⟨_, ht, dt, at', ZFSet.mem_sep.mpr ⟨ht, (ZFSet.mem_sep.mp h₁).2,
      (ZFSet.mem_sep.mp h₂).2⟩⟩
  obtain ⟨α, ha, hα⟩ := hi
  exact thin_iff.mp (hα _ ha fun _ h ↦ h) ((s.jointPositive_iff hx).mp (hp _ ha))

end TopologyByExample.Forcing.CaptureTraces
