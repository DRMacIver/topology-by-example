/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Alignment.Law
public import TopologyByExample.Forcing.Capture.Mixed.Alignment.TwoStep
public import TopologyByExample.Forcing.Capture.Mixed.TraceStep.Successor

/-!
# The successor case of alignment

Compose the interval assertions in the construction universe of
the marking order. Transfer to the successor horizontal extension
uses only persistence of masterhood in one direction.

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

/-- Composition of the assertions on consecutive intervals. -/
theorem Align.trans (hI : Align P Q K h) (hJ : Align Q R K h)
    (H₁ : Action P θ K N h) (H₂ : Action Q θ K N h) (H₃ : Action R θ K N h)
    (c : Cut P Q) (d : Cut Q R) : Align P R K h := by
  intro x hx hk p hp hs
  obtain ⟨q, hq, hl⟩ := extend H₁ H₂ H₃ c d hI hp hk hs
  obtain ⟨hm, hv, -⟩ := mem_piece.mp hq
  obtain ⟨r, hr, hrq, hrx⟩ := hJ _ hx hk _ hm hv
  exact ⟨_, hr, hrq.trans (d.mono hl), hrx⟩

variable {s₀ : Setup Λ X}

/-- The predecessor of a common successor is itself common. -/
theorem prev (hu : s₀.Common (insert b b)) : s₀.Common b :=
  hu.before (ZFSet.mem_insert _ _) (CaptureNoNew.predecessor s₀.pair.iso.model₁
    (Λ.ord.mem (Λ.ord.mem_trans (ZFSet.mem_insert b b) hu.mem)) hu.left)

/-- The presentation and both its actions are available before the
last horizontal step. -/
theorem presentation (hb : s₀.Common b) (hu : s₀.Common (insert b b))
    (hg : IsGeneric (Λ.hor hb.mem) G)
    {R : ForcedPosetData (Λ.world hg) (Λ.order hg)}
    (hr : Uses Λ.recipe (Λ.patternsAt hg) R)
    (hm : CaptureLift.Marking R) (hq : CaptureMarks.Quiet (Λ.order hg)) :
    Step (Layout.presentAt (Λ.live hg) R) s₀.θ (Λ.view hg s₀.K)
      (Λ.view hg s₀.N) (s₀.image hg) := by
  have hh := (Λ.valid hb.mem).successor (Λ.live hg) hr
  exact ⟨s₀.current hg hb, s₀.at_stage hg hb hu (fun _ h ↦ h) hh,
    s₀.base.sub hg s₀.pair.iso.model₁ s₀.sub hb.left hu.left,
    s₀.fixed hg hb hu.left hu.right, (Λ.live hg).normal, hq, hm⟩

/-- The successor step of the alignment induction. -/
theorem law_succ (hu : s₀.Common (insert b b)) (hb : s₀.Common b)
    (ht : Λ.TransferNext X hb.mem hu.mem) (hm : CaptureNoNew.Marked Λ hb.mem)
    (hq : ∀ G, ∀ hg : IsGeneric (Λ.hor hb.mem) G, CaptureMarks.Quiet (Λ.order hg))
    (hl : Law s₀ hb.mem) : Law s₀ hu.mem := by
  apply law_of_lt
  intro G hg a ha hai
  have hbi : b ⊆ insert b b := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hab := ((Λ.ord.mem ha.mem).subset_iff_eq_or_mem (Λ.ord.mem hb.mem)).mpr
    (ZFSet.mem_insert_iff.mp hai)
  have c := Λ.cut hb.mem hu.mem hbi
  have hj := c.generic hg
  obtain ⟨R, hr, hm'⟩ := hm _ hj
  have h := presentation hb hu hj hr hm' (hq _ hj)
  have d := CaptureNoNew.between (Λ.old_live hj ha.mem hab) (Λ.live hj) ha.mem hb.mem hab
  have e := CaptureLift.cut (Layout.presentAt (Λ.live hj) R) h.normal
  have hI := (hl _ hj _ ha hab).trans h.interval (s₀.old hj hb ha hab) h.base h.full d e
  have hs := view_sub (K := s₀.K) c hg
  obtain ⟨hd, hv⟩ := ht _ hg _ _ s₀.pair.iso.model₁ s₀.sub hu.left hb.left
  rw [CaptureNoNew.next_eq hg hb.mem hbi hj hr] at hd hv ⊢
  rw [CaptureNoNew.old_before hg ha.mem hb.mem hab hbi]
  exact hI.transfer (W := (Λ.world hg).carrier) (d.trans e) (c.extension G) hs
    (fun _ hx ↦ s₀.earlier hg hu hb hbi hx) hd hv

end TopologyByExample.Forcing.CaptureAlignment
