/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Alignment.Event
public import TopologyByExample.Forcing.Capture.Mixed.Uniform.Masters

/-!
# Extending alignment through an interval

A pending requirement is a single condition of the final order.
At an earlier cut we ask only for its projection. The projection
belongs to the model, so an aligned master allows us to choose
an actual model condition in it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureAlignment

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration CapturePairing

variable {Λ : Layout M} {κ : ZFSet.{u}}

/-- An interval admits extension of every aligned prefix master
which belongs to the projection of a model condition. -/
def Align (P Q : ForcingPoset V) (K h : ZFSet.{u}) :=
  ∀ x ∈ Q.P, x ∈ K → ∀ p ∈ aligned P K h, p ∈ shadow P Q x →
    ∃ q ∈ aligned Q K h, Q.Le q p ∧ Q.Le q x

/-- The interval consisting of a single cut. -/
theorem self (P : ForcingPoset V) (K h : ZFSet.{u}) : Align P P K h := by
  intro x _ _ p hp hs
  obtain ⟨q, -, hl, hl'⟩ := refine_shadow hs
  exact ⟨_, down hl hp, hl, hl'⟩

/-- At a cut the two projections together with alignment. -/
def piece (P Q : ForcingPoset V) (K h x : ZFSet.{u}) :=
  aligned P K h ∩ shadow P Q x ∩ shadow P Q (apply h x)

/-- The three requirements for membership. -/
theorem mem_piece : p ∈ piece P Q K h x ↔
    p ∈ aligned P K h ∧ p ∈ shadow P Q x ∧ p ∈ shadow P Q (apply h x) := by
  rw [piece, ZFSet.mem_inter, ZFSet.mem_inter, and_assoc]

/-- The requirements give a regular open set. -/
theorem piece_value (c : Cut P Q) (hn : Normal P) (K h x : ZFSet.{u}) :
    Value P (piece P Q K h x) :=
  ((value hn K h).inter (c.principal _)).inter (c.principal _)

/-- Choose a member of a projected family in the model. -/
theorem choose (H₁ : Action P θ K N h) (H₂ : Action Q θ K N h)
    (c : Cut P Q) (hp : p ∈ aligned P K h) (ha : A ∈ K) (hs : p ∈ cover P Q A) :
    ∃ a ∈ A, a ∈ K ∧ ∃ q ∈ aligned P K h, P.Le q p ∧ q ∈ shadow P Q a := by
  obtain ⟨q, hl, u, -, hu, a, hh, hk, hv⟩ :=
    (H₁.equipped H₂).choose c ha (mem_aligned.mp hp).1 hs
  exact ⟨_, hh, hk, _, down hl hp, hl, (c.principal _).down hu hv⟩

/-- Extending an interval to an earlier projection of a condition
also imposes the projection of the image on the second side. -/
theorem extend (H₁ : Action P θ K N h) (H₂ : Action Q θ K N h) (H₃ : Action R θ K N h)
    (c : Cut P Q) (d : Cut Q R) (hI : Align P Q K h)
    (hp : p ∈ aligned P K h) (hx : x ∈ K) (hs : p ∈ shadow P R x) :
    ∃ q ∈ piece Q R K h x, Q.Le q p := by
  rw [← c.project_shadow d] at hs
  obtain ⟨a, ha, hk, r, hr, hrp, h'⟩ :=
    choose H₁ H₂ c hp ((H₂.equipped H₃).shadow_mem hx) hs
  obtain ⟨q, hq, hqr, hqa⟩ := hI _ (mem_shadow.mp ha).1 hk _ hr h'
  have hv := (mem_aligned.mp hq).2 a hk hqa.mem_right q (.refl hqa.mem_left) hqa
  have hm := H₂.reduction H₃ hk hx (mem_shadow.mp ha).2
  exact ⟨_, mem_piece.mpr ⟨hq, (d.principal _).down hqa ha,
    mem_shadow.mpr ⟨hv.mem_left, hm.mono hv⟩⟩, hqr.trans (c.mono hrp)⟩

/-- A permitted change of pending condition, imposing the next dense requirement. -/
def Move (Q : ForcingPoset V) (D x y : ZFSet.{u}) :=
  Q.Le y x ∧ ∃ d ∈ D, Q.Le y d

/-- There are enough refinements of a model condition to meet the given dense set. -/
theorem select (H₁ : Action P θ K N h) (H₂ : Action Q θ K N h)
    (c : Cut P Q) (hp : p ∈ aligned P K h) (hx : x ∈ K) (hs : p ∈ shadow P Q x)
    (hd : D ∈ K) (he : Q.IsDense D) :
    ∃ y ∈ Q.P, y ∈ K ∧ Move Q (D ∩ K) x y ∧
      ∃ q ∈ aligned P K h, P.Le q p ∧ q ∈ shadow P Q y := by
  let A := ZFSet.sep (Move Q D x) Q.P
  have ha : A ∈ K := H₂.iso.model₁.sep H₂.points
    ((PureDelta0.pair_mem 0 1 2).and (PureDelta0.bex 3 (PureDelta0.pair_mem 1 0 3)))
    [x, Q.le, D] (by simp [hx, H₂.order, hd]) (fun _ _ ↦ Iff.rfl)
  have hc : p ∈ cover P Q A := by
    obtain ⟨hp', hh⟩ := mem_shadow.mp hs
    refine mem_cover.mpr ⟨hp', fun q hq hl ↦ ?_⟩
    obtain ⟨r, hr, hrq, hrx⟩ := hh _ hq hl
    obtain ⟨d, hd', hdr⟩ := he _ hr
    have hv := hdr.mem_left
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hv, hdr.trans hrx, _, hd', .refl hv⟩, _, hv,
      hdr.trans hrq, .refl hv⟩
  obtain ⟨y, hy, hk, hh⟩ := choose H₁ H₂ c hp ha hc
  obtain ⟨hy', hl, hd'⟩ := ZFSet.mem_sep.mp hy
  obtain ⟨d, hdk, hdD, hld⟩ := H₂.iso.model₁.witness hd (P := Q.Le y)
    (PureDelta0.pair_mem 1 0 2) [y, Q.le] (by simp [hk, H₂.order]) (fun _ _ ↦ Iff.rfl) hd'
  exact ⟨_, hy', hk, ⟨hl, _, ZFSet.mem_inter.mpr ⟨hdD, hdk⟩, hld⟩, hh⟩

/-- Advance by one dense requirement and one scheduled cut. -/
theorem advance (H₁ : Action P θ K N h) (H₂ : Action Q θ K N h) (H₃ : Action R θ K N h)
    (c : Cut P Q) (d : Cut Q R) (hI : Align P Q K h) (hp : p ∈ piece P R K h x)
    (hx : x ∈ K) (hd : D ∈ K) (he : R.IsDense D) :
    ∃ y ∈ R.P, y ∈ K ∧ Move R (D ∩ K) x y ∧ ∃ q ∈ piece Q R K h y, Q.Le q p := by
  obtain ⟨hp', hs, -⟩ := mem_piece.mp hp
  obtain ⟨y, hy, hk, hm, r, hr, hrp, hv⟩ := select H₁ H₃ (c.trans d) hp' hx hs hd he
  obtain ⟨q, hq, hl⟩ := extend H₁ H₂ H₃ c d hI hr hk hv
  exact ⟨_, hy, hk, hm, _, hq, hl.trans (c.mono hrp)⟩

end TopologyByExample.Forcing.CaptureAlignment
