/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Single.Tasks
public import TopologyByExample.Forcing.Capture.Mixed.Tails.Last

/-!
# Joint master conditions at a limit

* `Walk.result`: if the solutions of each task are predense below a vertical condition at the
  limit, then this is a master condition for the product with the pattern order.
* `Walk.single`, `History.single`: if a condition `p` at an earlier cut is generic over one model
  `K` and a reduction of a condition `y ∈ K` at the limit, then such a master condition over `K`
  exists below both `p` and `y`.
* `History.tower_limit`: hence the interval law for towers of models holds at limit cuts.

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

/-- Meeting all the product tasks makes the final condition a
master for product with every pattern. -/
theorem result (hk : K ∈ w.T) (h : w.Duties K η) (hd : d ∈ w.Q.P)
    (hm : ∀ n u, w.Q.Le u d → ∃ y, w.request η n y ∧ w.Q.Compat u y) :
    Master w.Q (Λ.patternsAt w.hg) (Λ.view w.hg K) d := by
  let U := Λ.patternsAt w.hg
  suffices hh : ∀ b ∈ U.P, IsNGenericIn w.full.carrier w.joint (Λ.view w.hg K) (ZFSet.pair d b)
    from ⟨product_basic (w.knows hk).toModel (w.pattern_view hk).1 hd (hh _ U.one_mem_P), hh⟩
  intro b hb
  refine ⟨ZFSet.pair_mem_prod.mpr ⟨hd, hb⟩, fun D hD hs hv z hz ↦ ?_⟩
  obtain ⟨u, _, v, hv', rfl⟩ := ZFSet.mem_prod.mp hz.mem_left
  obtain ⟨n, t, ht, ht', he⟩ := h.covers D hD hs hv v hv'
  obtain ⟨y, ⟨Z, -, t', _, he', r, hr, hy, htr⟩, huy⟩ :=
    hm n u (prodPoset_le_iff.mp hz).1
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he'.symm.trans he)
  obtain ⟨s, hS, hsv, hst⟩ := ht
  have hrk := ((w.knows hk).toModel.unpair (ZFSet.mem_inter.mp hy).2).2
  obtain ⟨w', hw', hw's, hw'r⟩ := ht' r hrk hr htr s hS hst
  exact ⟨_, hy, prod_compat huy ⟨_, hw', hw's.trans hsv, hw'r⟩⟩

/-- The single model extension, including preservation of the
chain condition in the pattern order. -/
theorem single (hk : K ∈ w.T) (hs : ∀ N ∈ w.T, N = K)
    (ha : w.a ∈ Λ.δ) (hu : w.a ⊆ w.i)
    (hx : x ∈ w.Q.P) (hxk : x ∈ Λ.view w.hg K)
    (hm : IsNGenericIn w.full.carrier (Λ.old w.hg ha hu) (Λ.view w.hg K) p)
    (hr : p ∈ shadow (Λ.old w.hg ha hu) w.Q x) :
    ∃ d, w.Q.Le d p ∧ w.Q.Le d x ∧ Master w.Q (Λ.patternsAt w.hg) (Λ.view w.hg K) d := by
  obtain ⟨η, h⟩ := w.duties hk
  have he (N) (hn : N ∈ w.lifted w.T) : N = Λ.view w.hg K := by
    obtain ⟨L, hl, rfl⟩ := (lifts_family _ _ _ _).mp hn
    rw [hs _ hl]
  obtain ⟨d, hd, hdx, hh⟩ := w.solve (w.request_internal h) (w.progress_requests h hs)
    ha hu hx (fun N hn ↦ by rwa [he N hn]) (mem_masters.mpr
      ⟨hm.1, fun N hn ↦ by rwa [he N hn]⟩) hr
  exact ⟨_, hd, hdx, w.result hk h hd.mem_left hh⟩

end Walk

namespace History

variable {hi : i ∈ Λ.δ} (h : History Λ X hi)
include h

/-- The single model extension lemma from any proper cut. -/
theorem single (hg : IsGeneric (Λ.hor hi) G) (hl : Limit i)
    (hk : Model M.carrier θ K) (hx : X ⊆ K) (hik : i ∈ K)
    (ha : a ∈ Λ.δ) (hai : a ∈ i) (hs : a ⊆ i) (hak : a ∈ K)
    (hy : y ∈ (Λ.order hg).P) (hyk : y ∈ Λ.view hg K)
    (hm : IsNGenericIn (Λ.world hg).carrier (Λ.old hg ha hs) (Λ.view hg K) p)
    (hr : p ∈ shadow (Λ.old hg ha hs) (Λ.order hg) y) :
    ∃ d, (Λ.order hg).Le d p ∧ (Λ.order hg).Le d y ∧
      Master (Λ.order hg) (Λ.patternsAt hg) (Λ.view hg K) d := by
  obtain ⟨s⟩ := single_climb hk hik (Λ.ord.mem hi) hl hak hai
  let w : Walk Λ X := ⟨i, hi, h, G, hg, θ, {K}, a, s, by simp [hx, hik]⟩
  exact w.single (ZFSet.mem_singleton.mpr rfl) (fun _ hn ↦ ZFSet.mem_singleton.mp hn)
    ha hs hy hyk hm hr

/-- The full interval law for chains at a limit stage. -/
theorem tower_limit (hl : Limit i) : Λ.TowerLaw X hi := by
  refine h.towers hl fun G hg θ K hk hx hik a hai ha hs hc ↦ ?_
  have c := between (Λ.old_live hg ha hs) (Λ.live hg) ha hi hs
  have hv : Λ.view hg K ∈ family (Λ.hor hi) G {K} :=
    (lifts_family _ _ _ _).mpr ⟨_, ZFSet.mem_singleton.mpr rfl, rfl⟩
  refine interval_of_strengthening c fun y hy hy' p hm hr ↦ ?_
  obtain ⟨d, hd, hdy, hh⟩ := h.single hg hl hk hx hik ha hai hs
    (hc K (ZFSet.mem_singleton.mpr rfl)) hy (hy' _ hv) ((mem_masters.mp hm).2 _ hv) hr
  refine ⟨_, mem_masters.mpr ⟨hd.mem_left, fun N hn ↦ ?_⟩, hd, hdy⟩
  obtain ⟨L, hL, rfl⟩ := (lifts_family _ _ _ _).mp hn
  rw [ZFSet.mem_singleton.mp hL]
  exact hh.basic

end History

end TopologyByExample.Forcing.CaptureMixed
