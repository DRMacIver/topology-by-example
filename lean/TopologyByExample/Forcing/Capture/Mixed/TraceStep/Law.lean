/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.TraceStep.Earlier

/-!
# The assertion of uniform extension

The input trace at a cut belongs to the auxiliary model at that
cut. Its lower bounds must contain a common master for the remaining
auxiliary models. The output trace is shared by all such masters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureNoNew

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open NoNewReals (Tower)
open NoNewReals.Tower (seg mem_seg)

variable {Λ : Layout M}

/-- Data at a starting cut, with master requirements up to the endpoint. -/
structure Seed {ha : a ∈ Λ.δ} (hg : IsGeneric (Λ.hor ha) G)
    (K n i g : ZFSet.{u}) : Prop where
  mem : g ∈ Λ.view hg (apply n a)
  trace : Trace (Λ.order hg) (Λ.view hg K) g
  positive : Positive (Λ.order hg) (window (Λ.hor ha) G n a i) g

/-- Uniform extension for all intervals ending at the indicated cut. -/
def Law (Λ : Layout M) (X : ZFSet.{u}) {i} (hi : i ∈ Λ.δ) : Prop :=
  ∀ G, ∀ hg : IsGeneric (Λ.hor hi) G, ∀ θ θ' K n, Bundle Λ X θ θ' K n → i ∈ K →
    ∀ a, ∀ ha : a ∈ Λ.δ, ∀ hai : a ⊆ i, a ∈ K →
      ∀ g, Seed ((Λ.cut ha hi hai).generic hg) K n i g →
      ∀ p ∈ (Λ.order hg).P, p ∈ Λ.view hg K → Ready (Λ.old hg ha hai) (Λ.order hg) g p →
        ∃ f, Extends (Λ.old hg ha hai) (Λ.order hg) (Λ.view hg K)
          (window (Λ.hor ha) (part (Λ.hor ha) G) n a i) g p f

/-- Inclusions of horizontal forcings preserve the interpreted members
of a model. -/
theorem view_later {ha : a ∈ Λ.δ} {hi : i ∈ Λ.δ} (hg : IsGeneric (Λ.hor hi) G)
    (hai : a ⊆ i) (hs : K ⊆ N) :
    Λ.view ((Λ.cut ha hi hai).generic hg) K ⊆ Λ.view hg N := by
  intro x hx
  obtain ⟨τ, ht, hn, rfl⟩ :=
    (mem_genericSubmodel_iff _ ((Λ.cut ha hi hai).generic hg).one_mem).mp hx
  have hv := CaptureStages.lift (G := G) (Λ.cut ha hi hai) hn
  exact (mem_genericSubmodel_iff _ hg.one_mem).mpr ⟨_, hs ht, hv.1, hv.2.symm⟩

namespace Seed

variable {ha : a ∈ Λ.δ} {hg : IsGeneric (Λ.hor ha) G} (hs : Seed hg K n i g)

include hs

/-- Fewer master requirements still leave a positive event. -/
theorem shorten (hb : b ⊆ i) : Seed hg K n b g := by
  obtain ⟨p, hp⟩ := hs.positive
  exact ⟨hs.mem, hs.trace, _, event_mono _ _ (window_mono _ _ _ (fun _ h ↦ h) hb) hp⟩

/-- There is a lower bound. -/
theorem bound : ∃ p, p ∈ bounds (Λ.order hg) g := by
  obtain ⟨p, hp⟩ := hs.positive
  exact ⟨_, event_sub _ _ _ hp⟩

/-- The starting trace is available in the auxiliary model at a later cut. -/
theorem in_aux (h : Bundle Λ X θ θ' K n) (hak : a ∈ K) (hb : b ∈ Λ.δ) (hbk : b ∈ K)
    (hab : a ⊆ b) (hj : IsGeneric (Λ.hor hb) J) (he : G = part (Λ.hor ha) J) :
    g ∈ Λ.view hj (apply n b) := by
  subst G
  exact view_later (ha := ha) hj hab
    (h.tower.mono Λ.ord (h.entry ha hak) (h.entry hb hbk) hab) hs.mem

end Seed

/-- The identity interval requires no change of trace. -/
theorem at_endpoint {hi : i ∈ Λ.δ} (hg : IsGeneric (Λ.hor hi) G)
    (h : Bundle Λ X θ θ' K n) (hik : i ∈ K) (hii : i ⊆ i)
    (hs : Seed ((Λ.cut hi hi hii).generic hg) K n i g)
    (hp : p ∈ (Λ.order hg).P) (hk : p ∈ Λ.view hg K)
    (hr : Ready (Λ.old hg hi hii) (Λ.order hg) g p) :
    ∃ f, Extends (Λ.old hg hi hii) (Λ.order hg) (Λ.view hg K) T g p f := by
  rw [old_here hg hii] at hr ⊢
  have hs' : Seed hg K n i g := by
    have hh : ∀ (J) (hj : IsGeneric (Λ.hor hi) J), J = G → Seed hj K n i g →
        Seed hg K n i g := by
      rintro _ _ rfl h
      exact h
    exact hh _ _ (part_self hg.toIsFilter) hs
  exact ⟨_, hs'.trace.extends_self (Λ.live hg).normal ((h.lift_aux hg hik).trans hs'.mem)
    hp hk hr⟩

/-- It suffices to construct extensions for nonempty intervals. -/
theorem law_of_lt {hi : i ∈ Λ.δ} (hl : ∀ G, ∀ hg : IsGeneric (Λ.hor hi) G,
    ∀ θ θ' K n, Bundle Λ X θ θ' K n → i ∈ K →
    ∀ a, a ∈ i → ∀ ha : a ∈ Λ.δ, ∀ hai : a ⊆ i, a ∈ K →
    ∀ g, Seed ((Λ.cut ha hi hai).generic hg) K n i g →
    ∀ p ∈ (Λ.order hg).P, p ∈ Λ.view hg K → Ready (Λ.old hg ha hai) (Λ.order hg) g p →
      ∃ f, Extends (Λ.old hg ha hai) (Λ.order hg) (Λ.view hg K)
        (window (Λ.hor ha) (part (Λ.hor ha) G) n a i) g p f) :
    Law Λ X hi := by
  intro G hg θ θ' K n h hik a ha hai hak g hs p hp hk hr
  rcases ((Λ.ord.mem ha).subset_iff_eq_or_mem (Λ.ord.mem hi)).mp hai with rfl | he
  · exact at_endpoint hg h hik hai hs hp hk hr
  exact hl _ hg _ _ _ _ h hik _ he ha hai hak g hs p hp hk hr

/-- The first stage has the uniform extension property. -/
theorem law_zero (Λ : Layout M) (X : ZFSet.{u}) (hi : ∅ ∈ Λ.δ) :
    Law Λ X hi := by
  apply law_of_lt
  intro G hg θ θ' K n h hik a ha
  exact (ZFSet.notMem_empty _ ha).elim

end TopologyByExample.Forcing.CaptureNoNew
