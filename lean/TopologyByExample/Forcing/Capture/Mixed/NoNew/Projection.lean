/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.NoNew.Trace
import TopologyByExample.Forcing.Capture.Frame.Patterns.Antichains

/-!
# Extending prescribed traces

To extend a trace uniformly, every suitably generic filter realizing
the earlier trace must be extendible to a realization of one common
later trace. This is expressed by projection of regular open sets.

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

/-- A generic realizing a trace meets its lower bounds. -/
theorem hits_bounds (hn : Normal P) (hg : IsGeneric P G) (hv : g ∈ V)
    (h : ∀ q ∈ g, q ∈ G) : Hit G (bounds P g) := by
  have hd : Definable1 V fun p ↦ ∀ q ∈ g, P.Compat p q := by zfdef [def_compat P]
  obtain ⟨p, hp, hh⟩ := CapturePatterns.eventually_below hg hd
    fun _ hp _ hq ↦ hg.compat hp (h _ hq)
  exact ⟨_, hp, mem_bounds.mpr ⟨hg.subset hp, fun _ hq ↦
    hn ⟨hg.subset hp, hg.subset (h _ hq), fun _ hr hl ↦ hh _ hr hl _ hq⟩⟩⟩

/-- The Boolean projection required for a uniform extension. -/
def Projects (P Q : ForcingPoset V) (T g f : ZFSet.{u}) :=
  event P T g ⊆ cover P Q (bounds Q f)

/-- A uniform extension of the given trace containing a prescribed condition. -/
structure Extends (P Q : ForcingPoset V) (K T g p f : ZFSet.{u}) : Prop where
  mem : f ∈ V
  trace : Trace Q K f
  start : p ∈ f
  projects : Projects P Q T g f

/-- The condition in the larger order can be used with the earlier trace. -/
def Ready (P Q : ForcingPoset V) (g p : ZFSet.{u}) := ∃ d ∈ g, d ∈ shadow P Q p

/-- A trace with lower bounds meeting the indicated master requirements. -/
def Positive (P : ForcingPoset V) (T g : ZFSet.{u}) := ∃ p, p ∈ event P T g

variable {P Q : ForcingPoset M.carrier}

/-- It suffices to lift generics, without having to choose a name
for a condition in an auxiliary quotient order. -/
theorem projects_of_lift (h : Cut P Q) (hn : Normal P) (hn' : Normal Q) (hf : f ∈ M.carrier)
    (hh : ∀ G, IsGeneric P G → Hit G (event P T g) →
      ∃ J, IsGeneric Q J ∧ part P J = G ∧ ∀ q ∈ f, q ∈ J) : Projects P Q T g f := by
  refine (event_value hn T g).subset (h.value _) fun G hg hG ↦ ?_
  obtain ⟨J, hj, rfl, hh⟩ := hh _ hg hG
  exact h.projects hj (bounds_mem _ hf) ZFSet.sep_subset (hits_bounds hn' hj hf hh)

/-- Conversely, a projected extension allows a lift of each suitable generic. -/
theorem Projects.lift (h : Projects P Q T g f) (hc : Cut P Q) (hf : f ∈ M.carrier)
    (hg : IsGeneric P G) (he : Hit G (event P T g)) :
    ∃ J, IsGeneric Q J ∧ part P J = G ∧ Hit J (bounds Q f) := by
  obtain ⟨p, hp, hh⟩ := hc.choose hg (bounds_mem _ hf) (he.mono h)
  obtain ⟨J, hj, hjp, he⟩ := hc.extend hg (mem_bounds.mp hp).1 hh
  exact ⟨_, hj, he, _, hjp, hp⟩

end TopologyByExample.Forcing.CaptureNoNew
