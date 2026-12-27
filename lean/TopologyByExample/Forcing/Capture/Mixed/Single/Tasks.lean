/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Single.Duties
public import TopologyByExample.Forcing.Capture.Mixed.Single.Selection
public import TopologyByExample.Forcing.Capture.Mixed.Walk.Move

/-!
# Solving the tasks at successive cuts

* `Walk.request`: a condition solves a task `(Z, t)` if it forms a pair in `Z` with a pattern
  compatible with `t`.
* `Walk.request_internal`: the sequence of these requirements belongs to the universe at the
  supremum of the cuts.
* `Walk.earlier_joint`: a master condition at an earlier cut is also one for the product with the
  pattern order, by the induction hypothesis.
* `Walk.progress_requests`: hence the tasks can be solved one after the other along the cuts.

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

namespace Walk

variable (w : Walk Λ X)

/-- The condition at the endpoint must meet the specified trace
with a pattern compatible with its deciding condition. -/
def request (η : ℕ → ZFSet.{u}) (n : ℕ) (y : ZFSet.{u}) :=
  ∃ Z ∈ w.world.carrier, ∃ t ∈ (Λ.pat w.hi).P, η n = ZFSet.pair Z t ∧
    ∃ v ∈ (Λ.pat w.hi).P, ZFSet.pair y v ∈ Z ∧ (Λ.pat w.hi).Compat t v

/-- The requests only use parameters in the smaller universe. -/
theorem request_internal (h : w.Duties K η) : w.InternalTask (w.request η) := by
  obtain ⟨F, hf, -, -, he⟩ := h.list.graph
  let U := later (Λ.pat w.hi) w.ground
  let R (k y : ZFSet.{u}) := ∃ Z ∈ w.world.carrier, ∃ t ∈ U.P, apply F k = ZFSet.pair Z t ∧
    ∃ v ∈ U.P, ZFSet.pair y v ∈ Z ∧ U.Compat t v
  refine ⟨R, ?_, fun n y _ ↦ ?_⟩
  · have := U.P_mem
    unfold R
    zfdef [def_compat U, apply_def (V := w.world.carrier), apply_internal]
  unfold R
  rw [he]
  rfl

/-- Every earlier master condition is also a master in product
with an arbitrary pattern. -/
theorem earlier_joint (hk : K ∈ w.s.tail n)
    (hp : p ∈ masters (w.far n) (w.lifted (w.s.tail n))) :
    Master (w.far n) (Λ.patternsAt w.hg) (Λ.view w.hg K) p := by
  have h := w.history.guide
  have hf := (w.history.prior _ (w.earlier n) (w.rung n)).2.2
  have hv := (ZFSet.mem_sep.mp hk).1
  obtain ⟨hu, hl⟩ := w.pattern_view hv
  exact (w.knows_old hv (w.s.inside hk)).joint (preserves_one (h.old_quiet w.hg (w.large n) hf))
    (h.old_keeps w.hg (w.large n) hf) hu hl
    ((mem_masters.mp hp).2 _ ((lifts_family _ _ _ _).mpr ⟨_, hk, rfl⟩))

/-- Meet the next product request and continue. -/
theorem progress_requests (h : w.Duties K η) (hs : ∀ N ∈ w.T, N = K) :
    w.Progress (w.request η) := by
  refine w.progress fun n x hx p hp ↦ ?_
  obtain ⟨D, hd, -, hd', t, ht, -, he⟩ := h.each n
  have hk : K ∈ w.s.tail n := hs _ (w.s.member n) ▸ w.s.head n
  have hkt := (ZFSet.mem_sep.mp hk).1
  obtain ⟨hu, hl⟩ := w.pattern_view hkt
  have hxk : x ∈ Λ.view w.hg K :=
    w.common hp.1 _ ((lifts_family _ _ _ _).mpr ⟨_, hk, rfl⟩)
  obtain ⟨y, hy, hyx, ⟨v, -, hv, hz, hv'⟩, hr⟩ := product_pick (w.far_cut n)
    (w.knows_old hkt (w.s.inside hk)) (w.knows hkt) hu hl hd hd' hxk
    (w.earlier_joint hk hp.2.1) ht hp.2.2
  have hm := h.list.entry n
  rw [he] at hm
  have hm' : ({D ∩ Λ.view w.hg K, t} : ZFSet) ∈ w.world.carrier :=
    trans hm (ZFSet.mem_pair.mpr (.inr rfl))
  refine ⟨_, ?_, hyx, ⟨_, trans hm' (ZFSet.mem_pair.mpr (.inl rfl)), _, ht, he, _, hv, hz,
    hv'⟩, hr⟩
  unfold front
  rwa [hs _ (w.s.member _)]

end Walk

end TopologyByExample.Forcing.CaptureMixed
