/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Twins.Moves
public import TopologyByExample.Forcing.Capture.Mixed.Twins.Runs
public import TopologyByExample.Forcing.Capture.Mixed.Twins.Union

/-!
# Simultaneous product masters on isomorphic models

The aligned lower bound is generic on both sides, also in the
product with every pattern. It forces the two traces to correspond
by the given isomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open ProperIteration

variable {K₁ K₂ N N' Q Q₁ Q₂ : ZFSet.{u}}

variable {R₀ : ForcingPoset V}

/-- The full alignment conclusion at a single forcing. -/
structure Aligned (R P : ForcingPoset V) (K₁ K₂ h p q : ZFSet.{u}) : Prop where
  left : R.Le q p
  right : R.Le q (apply h p)
  first : Master R P K₁ q
  second : Master R P K₂ q
  trace : ∀ a ∈ K₁, a ∈ R.P → ∀ r, R.Le r q → (R.Le r a ↔ R.Le r (apply h a))

/-- Any filter through the common master has corresponding traces. -/
theorem Aligned.matches (H : IsoPair V θ K₁ K₂ h) (hc : R₀.P ∈ K₁)
    (hh : apply h R₀.P = R₀.P) (ha : Aligned R₀ P K₁ K₂ h p q)
    (hg : IsFilter R₀ G) (hq : q ∈ G) (hak : a ∈ K₁) : a ∈ G ↔ apply h a ∈ G := by
  have he := H.mem_iff hak hc
  rw [hh] at he
  constructor
  · intro ha'
    obtain ⟨r, hr, hrq, hra⟩ := hg.directed hq ha'
    have hh' := (ha.trace _ hak (hg.subset ha') _ hrq).mp hra
    exact hg.upward hr hh'.mem_right hh'
  intro ha'
  obtain ⟨r, hr, hrq, hra⟩ := hg.directed hq ha'
  have hh' := (ha.trace _ hak (he.mpr (hg.subset ha')) _ hrq).mpr hra
  exact hg.upward hr hh'.mem_right hh'

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- A common master below the given condition and its isomorphic image. -/
theorem Sound.align (hs : Sound P A) (hf : Quiet P) (H : IsoPair M.carrier θ K₁ K₂ h)
    (hc : conditions P A ∈ K₁) (hh : apply h (conditions P A) = conditions P A)
    (hp : p ∈ conditions P A) (hk : p ∈ K₁) :
    ∃ q, Aligned (poset P hs.mem) P K₁ K₂ h p q := by
  have J₀ := twin hs.mem hs.trees H hc hh hp hk
  obtain ⟨Q₁, Q₂, hm, h₁, h₂⟩ := J₀.runs hs hf hp hk
  obtain ⟨q, hq, hq'⟩ := J₀.both hm h₁ h₂
  exact ⟨_, hq.trans (h₁.below h₁.start), hq'.trans (h₂.below h₂.start),
    (h₁.master H.model₁).mono hq, (h₂.master H.model₂).mono hq',
    fun _ hak ha _ hr ↦ J₀.align hm h₁ h₂ hq hq' hak ha hr⟩

/-- The simultaneous marking order satisfies the proper isomorphism condition. -/
theorem Sound.pic (hs : Sound P A) (hf : Quiet P) :
    IsPicIn M.carrier (poset P hs.mem) := by
  intro θ K₁ K₂ h H _ hc _ hh _ p hp hk
  obtain ⟨q, hq⟩ := hs.align hf H hc hh hp hk
  exact ⟨q, hq.left, hq.first.basic, fun a ha hca r hr ↦ (hq.trace a ha hca r hr).mp⟩

end TopologyByExample.Forcing.CaptureMarks
