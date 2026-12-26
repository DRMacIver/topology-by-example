/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.CaptureWords.Consecutive

/-!
# Exact localization at limit cuts

Outside the merged list, any letter in a later reading propagates
to every earlier reading. Use the witness property of the sequence
to propagate each actual letter all the way to the initial cut.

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

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L H z v x U S : ZFSet.{u}}
  {G K : Set ZFSet.{u}} {J : C.Iter f j} {I : C.Iter f i}
  {N : Set ZFSet.{u}} [TransitiveModel N] {c h : ℕ → ℕ}

/-- Transfer a letter through finitely many successive projections
and hence from the limit to the initial cut. -/
theorem Scan.transfer (I : C.Iter f i) (J : C.Iter f j) (hi : i ⊆ j)
    (h : Cuts M.carrier i j x) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hw : Scan J h s X m H E W) (hf : Projects I J s X m H E F)
    (ht : t ∈ tuples M.carrier X m) (hg : IsGeneric J.poset G) (hp : p ∈ G)
    (hs : ∀ n, ∀ hₙ : n ∈ ZFSet.omega, ∃ q ∈ C.pool (apply x (insert n n)), J.poset.Le p q ∧
      Safe (J.stage _ (h.inside _ hₙ)) (J.stage _ (h.inside _ (next_nat hₙ))) H
        (apply W (insert n n)) (apply W n) L t q)
    (ha : a ∈ H) (hn : a ∉ L) (he : Happens (apply E a) G t) :
    Happens (apply F a) (C.project i G) t := by
  let P (n : ZFSet.{u}) := Happens (apply (apply W n) a) (C.project (apply x n) G) t
  have step : ∀ n ∈ ZFSet.omega, P (insert n n) → P n := by
    intro n hₙ hh
    obtain ⟨q, hq, hl, hsafe⟩ := hs _ hₙ
    have I₁ := J.stage _ (h.inside _ hₙ)
    have I₂ := J.stage _ (h.inside _ (next_nat hₙ))
    have hg' := J.project_generic I₂ (J.ord.isTransitive _ (h.inside _ (next_nat hₙ))) hg
    have h' := (safe_iff I₁ I₂ (h.step _ hₙ) hx hm (hw.reads _ (next_nat hₙ)).names
      (hw.reads _ hₙ).names ht).mp hsafe _ hg' ⟨hq, hg.upward hp hl.mem_right hl⟩ a ha hn hh
    rw [C.project_project (h.step _ hₙ)] at h'
    exact h'
  have down (n : ℕ) : P (zfNat n) → P ∅ := by
    induction n with
    | zero => exact id
    | succ n ih => exact fun hh ↦ ih (step _ (zfNat_mem_omega n) hh)
  obtain ⟨n, hn', hh⟩ := hw.seen _ hg _ ht _ ha he
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'
  have h₀ := zfNat_mem_omega.{u} 0
  have hg' := J.project_generic (J.stage _ (h.inside _ h₀))
    (J.ord.isTransitive _ (h.inside _ h₀)) hg
  have hv : Answer J (apply x ∅) s (apply E a) (C.project (apply x ∅) G) t :=
    ((hw.reads _ h₀).iff _ hg' _ ht _ ha).mp (down k hh)
  rw [h.first] at hv
  exact (hf.iff _ (J.project_generic I hi hg) _ ht _ ha).mpr hv

/-- The limit step of the simultaneous localization induction. -/
theorem strong_limit (B : C.Built R Z d f j) (I : C.Iter f i) (hi : i ∈ j)
    (hj : ∀ k ∈ j, insert k k ∈ j)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hx : X ∈ M.carrier) (hb : CaptureBorel.Below B.iter X)
    (ih : ∀ k, ∀ hk : k ∈ j, Segments (B.iter.stage _ hk) X) :
    Strong I B.iter X := by
  intro N _ hn s hs hp m hm c hbudget Y H ha E he F hf
  obtain ⟨x, h, W, hw⟩ := scan B I hi hj hc hn hs hp hx hm hb ha he
  obtain ⟨L, hl, h'⟩ := hw.bound B I hc h hn hs hp hx hm ha he ih hbudget
  refine ⟨_, hl, fun t ht ↦ ?_⟩
  obtain ⟨p, hp', he', hm', hs'⟩ := combine B.iter h hn hs hp
    (tuples_mem _ hx _ (trans omega_mem hm)) hw.mem ha.mem hl.mem ht h'
  have hsub := B.iter.ord.isTransitive _ hi
  exact ⟨p, hp', he', hm', (safe_iff I B.iter hsub hx hm he hf.names ht).mpr
    fun _ hg hp ↦ fun _ ha hn he ↦ hw.transfer I B.iter hsub h hx hm hf ht hg hp hs' ha hn he⟩

end TopologyByExample.Forcing.CaptureWords
