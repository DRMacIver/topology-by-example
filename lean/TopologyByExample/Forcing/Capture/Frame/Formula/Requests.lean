/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Formula.Node
public import TopologyByExample.Forcing.Capture.Frame.Base.QFilter

/-!
# Uniform requests for a prediction or a coding step

The only arithmetic operation in the requests is the pairing of natural
numbers. Supply its graph as a ground parameter. For prediction we use
the same numbering of finite sequences throughout the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFormula

open TransitiveModel TreePoset



open PartitionForcing CreatureQSet Capture.Trace
open Filter (atTop)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {S B U A C K H E Y e f α β γ X : ZFSet.{u}} {b c : ℕ → ℕ}
open Capture

variable {J s x i j l k : ZFSet.{u}}

/-- The graph of natural number pairing on natural inputs. -/
def Pairing (J : ZFSet.{u}) : Prop :=
  ∀ j ∈ ZFSet.omega, ∀ d ∈ ZFSet.omega, ∀ l,
    ZFSet.pair (ZFSet.pair j d) l ∈ J ↔ l = pairNat j d

/-- A suitable parameter exists in the ground model. -/
theorem pairing (M : Set ZFSet.{u}) [TransitiveModel M] : ∃ J ∈ M, Pairing J := by
  have hω := omega_mem (M := M)
  let P (x l : ZFSet.{u}) := ∃ j ∈ ZFSet.omega, ∃ d ∈ ZFSet.omega,
    x = ZFSet.pair j d ∧ l = pairNat j d
  have hd : Definable2 M P := by unfold P; zfdef [definable3_pairNat]
  refine ⟨_, pairSep_mem hd (prod_mem hω hω) hω, fun j hj d hd l ↦ ?_⟩
  rw [Filling.pair_mem_pairSep, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hj, hd⟩)]
  constructor
  · rintro ⟨-, j', -, d', -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · rintro rfl
    exact ⟨pairNat_mem_omega hj hd, _, hj, _, hd, rfl, rfl⟩

/-- Hitting one letter in a finite block, using the supplied pairing graph. -/
def Hit (J f x s : ZFSet.{u}) : Prop :=
  ∃ j ∈ dom s, ∃ i ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair (dom s) j) i ∈ J ∧
    ∃ t ∈ ZFSet.omega, ZFSet.pair i t ∈ f ∧
      ∃ y ∈ ZFSet.omega, ZFSet.pair t y ∈ x ∧ ZFSet.pair j y ∈ s

/-- This is the same hit as in the prediction argument. -/
theorem hit_iff (hp : Pairing J) (hs : s ∈ finSeqs ZFSet.omega) :
    Hit J f x s ↔ Hits f x s := by
  have hd := finSeqs_dom_mem_omega hs
  refine exists_congr fun j ↦ and_congr_right fun hj ↦
    exists_congr fun i ↦ and_congr_right fun _ ↦ ?_
  rw [hp _ hd _ (isOrdinal_omega.isTransitive _ hd hj)]

/-- All requests for prediction at a given speed. -/
def Prediction (J F e X U f : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ∀ k ∈ ZFSet.omega, ∃ A ∈ U, A ⊆ ZFSet.omega ∧
    ∀ l ∈ ZFSet.omega, l ∈ A ↔ ∃ s ∈ F, ZFSet.pair s l ∈ e ∧ k ⊆ dom s ∧ Hit J f x s

/-- Decode prediction requests. -/
theorem prediction_iff (hp : Pairing J) :
    Prediction J (finSeqs ZFSet.omega) e X U f ↔ Predicting U e f X := by
  have he (x k l : ZFSet.{u}) (hl : l ∈ ZFSet.omega) :
      l ∈ request e f x k ↔
        ∃ s ∈ finSeqs ZFSet.omega, ZFSet.pair s l ∈ e ∧ k ⊆ dom s ∧ Hit J f x s := by
    rw [mem_request, and_iff_right hl]
    exact exists_congr fun s ↦ and_congr_right fun hs ↦
      and_congr Iff.rfl (and_congr Iff.rfl (hit_iff hp hs).symm)
  constructor
  · intro h x hx k hk
    obtain ⟨A, ha, hs, hh⟩ := h x hx k hk
    have heq : A = request e f x k := by
      ext l
      exact ⟨fun hl ↦ (he x k l (hs hl)).mpr ((hh l (hs hl)).mp hl), fun hl ↦
        (hh l (mem_request.mp hl).1).mpr ((he x k l (mem_request.mp hl).1).mp hl)⟩
    exact heq ▸ ha
  · exact fun h x hx k hk ↦ ⟨_, h x hx k hk, ZFSet.sep_subset, he x k⟩

/-- Require increasing levels and the label prescription for each index. -/
def CodingRequest (J w E U Y : ZFSet.{u}) : Prop :=
  (∀ n ∈ ZFSet.omega, Large U fun l ↦ ∃ j ∈ ZFSet.omega, ∃ d ∈ ZFSet.omega,
    ZFSet.pair (ZFSet.pair j d) l ∈ J ∧ n ∈ j) ∧
  ∀ α ∈ w, Large U fun l ↦ ∀ j ∈ ZFSet.omega, ∀ d ∈ ZFSet.omega,
    ZFSet.pair (ZFSet.pair j d) l ∈ J → (ZFSet.pair (ZFSet.pair α j) d ∈ E ↔ α ∈ Y)

/-- Decode the requests for the subset of the graph family. -/
theorem coding_iff (hp : Pairing J) (D : Params M) :
    CodingRequest J (aleph1In M) D.E U Y ↔ Coding.Codes D Y U := by
  constructor
  · rintro ⟨hh, hg⟩
    constructor
    · intro n hn
      obtain ⟨A, ha, h⟩ := hh n hn
      refine ⟨A, ha, fun l hl ↦ ?_⟩
      obtain ⟨j, hj, d, hd, he, hr⟩ := h l hl
      obtain rfl := (hp j hj d hd l).mp he
      exact ⟨j, hj, d, hd, ⟨hj, hd, pairNat_mem_omega hj hd, rfl⟩, fun _ ↦ hr⟩
    · intro α hα
      obtain ⟨A, ha, h⟩ := hg α hα
      exact ⟨A, ha, fun l hl j hj d hd he ↦ h l hl j hj d hd ((hp _ hj _ hd _).mpr he)⟩
  · intro h
    constructor
    · intro n hn
      obtain ⟨A, ha, hh⟩ := h.later n hn
      refine ⟨A, ha, fun l hl ↦ ?_⟩
      obtain ⟨j, hj, d, hd, he, hr⟩ := hh l hl
      exact ⟨j, hj, d, hd, (hp j hj d hd l).mpr he.2.2.2, hr hn⟩
    · intro α hα
      obtain ⟨A, ha, hh⟩ := h.good α hα
      exact ⟨A, ha, fun l hl j hj d hd he ↦ hh l hl j hj d hd ((hp _ hj _ hd _).mp he)⟩

end TopologyByExample.Forcing.CaptureFormula
