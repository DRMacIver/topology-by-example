/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Basic.Interval

/-!
# Prescribed traces over elementary submodels

An upward closed set meeting the dense sets of the model determines
the entire model part of any generic filter containing it. We work
with the Boolean value of the condition that the generic contains
every member of such a set.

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

/-- Model conditions, upward closed in the model and meeting every dense set. -/
structure Trace (P : ForcingPoset V) (K g : ZFSet.{u}) : Prop where
  sub : ∀ p ∈ g, p ∈ P.P ∧ p ∈ K
  up : ∀ p ∈ g, ∀ q ∈ K, P.Le p q → q ∈ g
  meets : ∀ D ∈ K, D ⊆ P.P → P.IsDense D → ∃ p ∈ D, p ∈ g

/-- The lower bounds of an indicated trace. -/
def bounds (P : ForcingPoset V) (g : ZFSet.{u}) :=
  ZFSet.sep (fun p ↦ ∀ q ∈ g, P.Le p q) P.P

/-- A condition in this value extends every member of the trace. -/
theorem mem_bounds : p ∈ bounds P g ↔ p ∈ P.P ∧ ∀ q ∈ g, P.Le p q := ZFSet.mem_sep

/-- Lower bounds form an internal set. -/
theorem bounds_mem (P : ForcingPoset V) (hg : g ∈ V) : bounds P g ∈ V :=
  sep_mem_of_definable (by zfdef [definable_le P]) P.P_mem

/-- The lower bounds form a regular open set for a separative order. -/
theorem bounds_value (hn : Normal P) (g : ZFSet.{u}) : Value P (bounds P g) := by
  refine ⟨ZFSet.sep_subset, fun _ _ hl h ↦ mem_bounds.mpr ⟨hl.mem_left, fun _ hq ↦
    hl.trans ((mem_bounds.mp h).2 _ hq)⟩, ?_⟩
  intro p hp
  obtain ⟨hp, hh⟩ := mem_cover.mp hp
  obtain ⟨a, ha, -⟩ := hh p hp (.refl hp)
  refine mem_bounds.mpr ⟨hp, fun q hq ↦ hn ⟨hp, ((mem_bounds.mp ha).2 _ hq).mem_right, ?_⟩⟩
  intro r hr hl
  obtain ⟨b, hb, s, hs, hsr, hsb⟩ := hh _ hr hl
  exact ⟨_, hs, hsr, hsb.trans ((mem_bounds.mp hb).2 _ hq)⟩

/-- The prescribed trace with additional master requirements. -/
def event (P : ForcingPoset V) (T g : ZFSet.{u}) := masters P T ∩ bounds P g

/-- The event belongs to the ambient universe. -/
theorem event_mem (P : ForcingPoset V) (ht : T ∈ V) (hg : g ∈ V) : event P T g ∈ V :=
  inter_mem (masters_mem P ht) (bounds_mem P hg)

/-- The event is a regular open set. -/
theorem event_value (hn : Normal P) (T g : ZFSet.{u}) : Value P (event P T g) :=
  (masters_value P T).inter (bounds_value hn g)

/-- A generic through a lower bound contains the whole trace. -/
theorem contains (hg : IsFilter P G) (hp : p ∈ G) (hb : p ∈ bounds P g) :
    ∀ q ∈ g, q ∈ G := fun q hq ↦
  have hl := (mem_bounds.mp hb).2 q hq
  hg.upward hp hl.mem_right hl

namespace Trace

variable (h : Trace P K g)
include h

/-- A lower bound is generic over the model. -/
theorem master (hp : p ∈ bounds P g) : IsNGenericIn V P K p := by
  obtain ⟨hp, hh⟩ := mem_bounds.mp hp
  refine ⟨hp, fun D hd hs hD q hq ↦ ?_⟩
  obtain ⟨a, ha, ha'⟩ := h.meets D hd hs hD
  exact ⟨_, ZFSet.mem_inter.mpr ⟨ha, (h.sub _ ha').2⟩, q, hq.mem_left, .refl hq.mem_left,
    hq.trans (hh _ ha')⟩

/-- A model condition compatible with the entire trace belongs to it. -/
theorem mem (hk : Model V θ K) (hp : P.P ∈ K) (hl : P.le ∈ K)
    (hs : s ∈ K) (hc : ∀ p ∈ g, P.Compat p s) : s ∈ g := by
  let D := ZFSet.sep (fun p ↦ P.Le p s ∨ ¬P.Compat p s) P.P
  have hd : D ∈ K := hk.sep hp
    ((PureDelta0.pair_mem 0 1 2).or (PureDelta0.bex 3
      ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 2 3))).not)
    [s, P.le, P.P] (by simp [hs, hl, hp]) (fun _ _ ↦ Iff.rfl)
  obtain ⟨p, hD, hg⟩ := h.meets D hd ZFSet.sep_subset fun q hq ↦ by
    by_cases h : P.Compat q s
    · obtain ⟨r, hr, hrq, hrs⟩ := h
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl hrs⟩, hrq⟩
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr h⟩, .refl hq⟩
  exact h.up _ hg _ hs ((ZFSet.mem_sep.mp hD).2.resolve_right (not_not.mpr (hc _ hg)))

/-- Any realization of the trace contains no additional model conditions. -/
theorem exact_mem (hk : Model V θ K) (hp : P.P ∈ K) (hl : P.le ∈ K)
    (hg : IsFilter P G) (hsub : ∀ p ∈ g, p ∈ G) (hs : s ∈ K) :
    s ∈ G ↔ s ∈ g :=
  ⟨fun h' ↦ h.mem hk hp hl hs (fun _ h ↦ hg.compat (hsub _ h) h'), hsub s⟩

end Trace

end TopologyByExample.Forcing.CaptureNoNew
