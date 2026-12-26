/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Flow.Thread

/-!
# Forcing all choices along a branch of the mixture

The fused condition forces every pending requirement on the piece
where it is chosen, provided later moves continue to impose all its
projections. No lower bound for an arbitrary descending sequence is
needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFlow

open TransitiveModel CaptureMixed

open CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {G J : Set ZFSet.{u}}
  {A C D F H I K L S T X Y Z a b c d e f i j k l p q r s t u v w x y z α β γ δ κ : ZFSet.{u}}
  {U : ℕ → ForcingPoset V} {B : ℕ → ZFSet.{u} → ZFSet.{u}}
  {E : ℕ → ZFSet.{u} → ZFSet.{u} → Prop} {m n : ℕ}


namespace Path

variable (h : Path P D X U B E a b f S)
include h

/-- Every extension on one of the chosen pieces lies below any target
whose projections have been imposed from then on. -/
theorem force (g : Inverse P Q D) (hd : ∀ n, shadow (U n) Q d = level P X S U n)
    (hp : At S m x p) (hy : y ∈ Q.P) (hr : Q.Le r d) (hrp : Q.Le r p)
    {R : ZFSet.{u} → Prop} (hx : R x)
    (hs : ∀ n, m ≤ n → ∀ x ∈ X, ∀ z ∈ X, E n x z → R x → R z)
    (hv : ∀ n, m ≤ n → ∀ z ∈ X, R z → B n z ⊆ shadow (U n) Q y) :
    Q.Le r y := by
  refine g.toDetected.compare hr.mem_left hy fun w hw ↦ ?_
  obtain ⟨n, hn, hw'⟩ := h.schedule.eventually g.sys hw m
  have c := g.cut (h.early n)
  have hp' := (h.schedule.mono hn).sub (h.at_cut hp)
  refine ⟨_, c, hw', fun s hs' ↦ ?_⟩
  have hl : s ∈ level P X S U n := (hd n) ▸ shadow_mono _ hr hs'
  rw [h.level_eq] at hl
  refine (c.principal y).dense (mem_shadow.mp hs').1 fun q hq hqs ↦ ?_
  obtain ⟨u, hu, t, ht, htq, htu⟩ := (mem_cover.mp hl).2 q hq hqs
  obtain ⟨-, z, hz, he⟩ := mem_row.mp hu
  have htp := (mem_shadow.mp (shadow_mono _ hrp hs')).2 t ht (htq.trans hqs)
  obtain ⟨v, hwv, hvt, hvp⟩ := c.reflect ht hp' htp
  have hc : P.Compat p u := ⟨_, (h.early n).sub hwv, (h.early n).mono hvp,
    (h.early n).mono (hvt.trans htu)⟩
  have hu' := hv n hn z hz (h.persists hp hx hs hn he hc) (h.valid he).2
  exact ⟨_, (c.principal y).down htu hu', htq⟩

end Path

/-- A condition and the labels it supports at each level. The label
predicate can include only part of the available conditions. -/
structure Fusion (Q : ForcingPoset V) (X : ZFSet.{u}) (U : ℕ → ForcingPoset V)
    (B : ℕ → ZFSet.{u} → ZFSet.{u}) (E : ℕ → ZFSet.{u} → ZFSet.{u} → Prop)
    (a b d S : ZFSet.{u}) : Prop where
  /-- The initial condition is strengthened. -/
  below : Q.Le d b
  /-- The root occurs. -/
  root : At S 0 a b
  /-- Labels belong to the domain. -/
  valid : ∀ {n x p}, At S n x p → x ∈ X ∧ p ∈ B n x
  /-- The possible choices are predense at each cut. -/
  meets : ∀ {r}, Q.Le r d → ∀ n, ∃ x p, At S n x p ∧ Q.Compat r p
  /-- Every choice at a successor arises from an allowed move. -/
  move : ∀ {n y q}, At S (n + 1) y q → ∃ x ∈ X, ∃ p, At S n x p ∧ E n x y
  /-- A choice imposes each target whose projections continue to hold. -/
  force : ∀ {m x p y r}, At S m x p → y ∈ Q.P → Q.Le r d → Q.Le r p →
    ∀ {R : ZFSet.{u} → Prop}, R x →
    (∀ n, m ≤ n → ∀ x ∈ X, ∀ z ∈ X, E n x z → R x → R z) →
    (∀ n, m ≤ n → ∀ z ∈ X, R z → B n z ⊆ shadow (U n) Q y) → Q.Le r y

/-- The mixing rule for a sequence of choices. -/
theorem Scheme.fuse (h : Scheme P D X U B E) (g : Inverse P Q D)
    (ha : a ∈ X) (hb : b ∈ B 0 a) : ∃ d S, Fusion Q X U B E a b d S := by
  obtain ⟨f, S, s⟩ := h.path ha hb
  obtain ⟨d, hv, hd⟩ := s.schedule.fuse g
  refine ⟨d, S, s.below g hd hv, s.initial, fun {_ _ _} ↦ s.valid,
    fun {_} ↦ s.meets g hd, ?_, fun {_ _ _ _ _} ↦ s.force g hd⟩
  intro n y q hq
  obtain ⟨x, p, hp, hx, _, he, -⟩ := (s.next _ _ _).mp hq
  exact ⟨x, hx, p, hp, he⟩

/-- The root condition already forces each persistent target. -/
theorem Fusion.initial (h : Fusion Q X U B E a b d S) (hy : y ∈ Q.P)
    {R : ZFSet.{u} → Prop} (ha : R a)
    (hs : ∀ n, ∀ x ∈ X, ∀ z ∈ X, E n x z → R x → R z)
    (hv : ∀ n, ∀ z ∈ X, R z → B n z ⊆ shadow (U n) Q y) :
    Q.Le d y :=
  h.force h.root hy (.refl h.below.mem_left) h.below ha (fun n _ ↦ hs n) (fun n _ ↦ hv n)

end TopologyByExample.Forcing.CaptureFlow
