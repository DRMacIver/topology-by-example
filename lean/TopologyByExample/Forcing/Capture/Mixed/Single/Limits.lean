/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Single.Joint
public import TopologyByExample.Forcing.Capture.Mixed.TraceQuiet.Start

/-!
# The chain condition of the patterns at the first stage and at limits

* `start_ccc`, `start_product`, `start_keeps`: the order at the first cut is trivial, and it
  preserves the chain condition of the patterns.
* `History.joint_limit`: at a limit cut every parameter has a model with joint master conditions for
  the vertical order and the pattern order. So the vertical order preserves the chain condition
  of the pattern order there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages
open NoNewReals (IsChain)

open CaptureNoNew

open CaptureFlow

open CaptureMarks (Quiet Master product_relation_mem)
open CapturePatterns (prod_compat)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q R : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {η ν ξ : ℕ → ZFSet.{u}} {m n : ℕ}
  {Λ : Layout M}
  {U : ForcingPoset V}

/-- The initial order is ccc. -/
theorem start_ccc (V : Set ZFSet.{u}) [TransitiveModel V] : HasCCC V (start V) :=
  fun _ ha h ↦ isCountableIn_of_subset ha (start V).P_mem h.1
    (isCountableIn_singleton (empty_mem V))

/-- Product with the initial order preserves ccc. -/
theorem start_product (hc : HasCCC V P) : HasCCC V (prodPoset (start V) P) := by
  have h : ReflectsCompat (prodPoset (start V) P) P (fun z x ↦ z = ZFSet.pair ∅ x) := by
    refine ⟨?_, ?_, ?_⟩
    · have := empty_mem V
      zfdef
    · intro z hz
      obtain ⟨p, hp, x, hx, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ⟨_, hx, by rw [ZFSet.mem_singleton.mp hp]⟩
    rintro _ _ _ _ _ _ rfl rfl hh
    have hp := (start V).one_mem_P
    exact prod_compat ⟨_, hp, .refl hp, .refl hp⟩ hh
  exact h.ccc hc

/-- The trivial extension preserves the pattern chain condition. -/
theorem start_keeps {P : ForcingPoset M.carrier} (hc : HasCCC M.carrier P) :
    Keeps (start M.carrier) P := by
  apply JointMasters.keeps
  intro A ha p hp
  let Q := start M.carrier
  obtain ⟨θ, K, hk, hh⟩ := exists_model_list (V := M.carrier) [Q.P, Q.le, P.P, P.le, A] (by
    simp [Q.P_mem, Q.le_mem, P.P_mem, P.le_mem, ha])
  have hq := hh Q.P (by simp)
  have hl := hh Q.le (by simp)
  have hu := hh P.P (by simp)
  have hv := hh P.le (by simp)
  refine ⟨_, _, hk, hq, hl, hu, hv, hh A (by simp), _, .refl hp,
    ccc_master (start_ccc _) hk hq hl hp, fun w hw ↦ ?_⟩
  exact ccc_master (start_product hc) hk (model_prod_mem hk hq hu)
    (product_relation_mem hk hq hl hu hv) (ZFSet.pair_mem_prod.mpr ⟨hp, hw⟩)

namespace History

variable {hi : i ∈ Λ.δ} (h : History Λ X hi)
include h

/-- At a limit, produce joint master conditions for every parameter
in the final universe by starting the fusion at the empty cut. -/
theorem joint_limit (hl : Limit i) (hg : IsGeneric (Λ.hor hi) G) :
    JointMasters (Λ.order hg) (Λ.patternsAt hg) := by
  intro A ha y hy
  have hc := h.guide.toAccess.toContext
  have hm := trans (Λ.order hg).P_mem hy
  obtain ⟨θ, θ', K, n, hb, h0, hik, he⟩ := choose_bundle hc hg [A, y] (by simp [ha, hm])
  have hk := hb.model
  have hx := hb.sub
  have hq := hc.knows_here hg hk hx hik
  obtain ⟨hu, hv, -⟩ := hc.pattern hk hx hi hik
  have hs := hc.sub hg hk hx hik
  have ho := Λ.ord.mem_trans hl.1 hi
  have hsi := ZFSet.empty_subset i
  have hc' := between (Λ.old_live hg ho hsi) (Λ.live hg) ho hi hsi
  have hp := hc.knows_old hg hk hx hik ho h0 hsi
  have hstart : Λ.old hg ho hsi = start (Λ.world hg).carrier :=
    record_inj ((Λ.old_live hg ho hsi).code.symm.trans (Λ.at_zero (Λ.empty hg)).code)
  have hccc : HasCCC (Λ.world hg).carrier (Λ.old hg ho hsi) := by
    rw [hstart]; exact start_ccc _
  obtain ⟨p, hpp, hpr⟩ := hc'.reduce _ hy
  have hh := ccc_master hccc hp.toModel hp.points hp.order hpp
  obtain ⟨d, -, hd, hj⟩ := h.single hg hl hk hx hik ho hl.1 hsi h0 hy (he y (by simp))
    hh (mem_shadow.mpr ⟨hpp, hpr⟩)
  exact ⟨_, _, hq.toModel, hq.points, hq.order, hs hu, hs hv, he A (by simp), _, hd, hj⟩

end History

end TopologyByExample.Forcing.CaptureMixed
