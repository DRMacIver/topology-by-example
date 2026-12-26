/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Capture.Mixed.Threads.Order

/-!
# Directed systems of complete suborders

The system is recorded by the set of underlying sets of the earlier
cuts. Their orders are literal restrictions of the union order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureThreads

open TransitiveModel CaptureCuts

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}
  {G J : Set ZFSet.{u}}

/-- Two complete suborders are themselves related by a complete
inclusion if their underlying sets are nested. -/
theorem nested (h : Cut P R) (g : Cut Q R) (hs : P.P ⊆ Q.P) : Cut P Q := by
  refine ⟨hs, h.top.trans g.top.symm, fun _ _ hp hq ↦
    (g.le (hs hp) (hs hq)).symm.trans (h.le hp hq), fun _ _ hp hq hv ↦
      h.reflect hp hq ((g.compat (hs hp) (hs hq)).mpr hv), fun q hq ↦ ?_⟩
  obtain ⟨p, hp, hv⟩ := h.reduce _ (g.sub hq)
  exact ⟨p, hp, fun _ ha hl ↦ g.reflect (hs ha) hq (hv _ ha hl)⟩

/-- An earlier cut, as recorded in a family. -/
structure Earlier (Q P : ForcingPoset V) (D : ZFSet.{u}) : Prop extends Cut Q P where
  /-- The smaller order is on one of the recorded sets. -/
  index : Q.P ∈ D

/-- A directed union of complete suborders. -/
structure System (P : ForcingPoset V) (D : ZFSet.{u}) : Prop where
  /-- The set of cuts belongs to the model. -/
  mem : D ∈ V
  /-- Each earlier set carries its induced order as a complete suborder. -/
  atCut : ∀ A ∈ D, ∃ Q, Earlier Q P D ∧ Q.P = A
  /-- Each condition is present earlier. -/
  bounded : ∀ p ∈ P.P, ∃ Q, Earlier Q P D ∧ p ∈ Q.P
  /-- Earlier sets form a chain. -/
  chain : ∀ A ∈ D, ∀ B ∈ D, A ⊆ B ∨ B ⊆ A
  /-- Separativity at the direct limit. -/
  normal : Normal P

namespace System

variable (s : System P D)
include s

/-- Go far enough to include both a cut and a point. -/
theorem above (h : Earlier Q P D) (hp : p ∈ P.P) :
    ∃ R, Earlier R P D ∧ Cut Q R ∧ p ∈ R.P := by
  obtain ⟨R, g, hx⟩ := s.bounded _ hp
  rcases s.chain _ h.index _ g.index with hs | hs
  exacts [⟨R, g, nested h.toCut g.toCut hs, hx⟩, ⟨Q, h, .refl _, hs hx⟩]

/-- Every cut is separative. -/
theorem earlier_normal (h : Earlier Q P D) : Normal Q := by
  intro p q hv
  refine (h.le hv.1 hv.2.1).mp (s.normal ⟨h.sub hv.1, h.sub hv.2.1, ?_⟩)
  intro r hr hrp
  obtain ⟨x, hx, hxp, hxr⟩ := h.below hv.1 ⟨r, hr, hrp, .refl hr⟩
  obtain ⟨y, hy, hyx, hyq⟩ := hv.2.2 _ hx hxp
  obtain ⟨z, hz, hzy, hzr⟩ := hxr _ hy hyx
  exact ⟨_, hz, hzr, hzy.trans (h.mono hyq)⟩

end System

end TopologyByExample.Forcing.CaptureThreads
