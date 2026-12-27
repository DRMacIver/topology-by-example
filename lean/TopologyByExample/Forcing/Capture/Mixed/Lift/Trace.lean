/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Lift.Dense
public import TopologyByExample.Forcing.Capture.Mixed.NoNew.Trace
public import TopologyByExample.Forcing.Capture.Mixed.Pictures.Common
public import TopologyByExample.Forcing.Capture.Mixed.Pictures.Reserve

/-!
# The lifted trace in the model

Take the upward closure of all valid tagged pairs from the prefix
trace and a set of second names. If these names come from a reference
fusion, then every model dense set is met.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLift

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureStages CaptureNoNew
open NoNewReals (Suits names mem_names)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P : ForcingPoset M.carrier} {R : ForcedPosetData M P}
  {A B C D E F H I K L N Q T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}
  {t₀ : Presented R i} {S : CaptureMarks.Scope P C θ θ' K N g}

/-- The model part of the upward closure of all indicated pairs. -/
def lifted (t : Presented R i) (K g X : ZFSet.{u}) :=
  ZFSet.sep (fun p ↦ ∃ a ∈ g, ∃ b ∈ X, t.poset.Le (ZFSet.pair i (ZFSet.pair a b)) p) K

/-- Membership in the lifted trace. -/
theorem mem_lifted : p ∈ lifted t₀ K g X ↔
    p ∈ K ∧ ∃ a ∈ g, ∃ b ∈ X, t₀.poset.Le (ZFSet.pair i (ZFSet.pair a b)) p :=
  ZFSet.mem_sep

/-- The lifted trace is in the ground model. -/
theorem lifted_mem (t : Presented R i) (hk : K ∈ M.carrier) (hg : g ∈ M.carrier)
    (hx : X ∈ M.carrier) : lifted t K g X ∈ M.carrier := by
  have hi := t.mem
  refine sep_mem_of_definable ?_ hk
  zfdef [definable_le t.poset]

/-- A reference series of conditions gives a full trace over the model. -/
theorem trace {hg : Suits P K N g G} (h : Tagged t₀ θ K) (ht : Trace P K g)
    (he : R.eval hg.generic = S.order hg) (hX : S.Reference hg X Q) :
    Trace t₀.poset K (lifted t₀ K g X) := by
  refine ⟨fun p hp ↦ ?_, fun p hp q hq hl ↦ ?_, fun D hd _ hD ↦ ?_⟩
  · obtain ⟨hk, _, _, _, _, hh⟩ := mem_lifted.mp hp
    exact ⟨hh.mem_right, hk⟩
  · obtain ⟨_, _, ha, _, hb, hh⟩ := mem_lifted.mp hp
    exact mem_lifted.mpr ⟨hq, _, ha, _, hb, hh.trans hl⟩
  have hh : ∀ E ∈ genericSubmodel P K G, E ⊆ (R.eval hg.generic).P →
      (R.eval hg.generic).IsDense E → ∃ σ ∈ X, val G σ ∈ E := by
    rw [he]
    exact fun _ hE ↦ hX.meets hg hE
  obtain ⟨d, hdk, hdD, a, ha, hak, b, hb, hbd, σ, hσ, hv⟩ :=
    h.lift S.inner.P_mem S.inner.le_mem S.inner.pow hg.generic hg.first hd hD hX.names_sub hh
  have hag := (ht.exact_mem h.model S.inner.P_mem S.inner.le_mem hg.generic.toIsFilter
    hg.sub hak).mp ha
  have hbx := (hX.spec _).mpr ⟨hb, hv.symm ▸ ((hX.spec _).mp hσ).2⟩
  exact ⟨_, hdD, mem_lifted.mpr ⟨hdk, _, hag, _, hbx, hbd⟩⟩

/-- Every suitable prefix generic lifts through the chosen trace. -/
theorem lift (t : Presented R i) (hn : Normal P) {hg : Suits P K N g G}
    {hg' : Suits P K N g G'} (he : R.eval hg.generic = S.order hg)
    (hX : S.Reference hg' X Q) :
    ∃ J, IsGeneric t.poset J ∧ part P J = G ∧ ∀ p ∈ lifted t K g X, p ∈ J := by
  have hh : ∃ r ∈ (R.eval hg.generic).P, ∀ x ∈ X, (R.eval hg.generic).Le r (val G x) :=
    by rw [he]; exact hX.lower hg
  obtain ⟨r, hr, hl⟩ := hh
  obtain ⟨J, hj, he, ht⟩ := through t hn hg.generic hr
  refine ⟨_, hj, he, fun p hp ↦ ?_⟩
  obtain ⟨-, a, ha, b, hb, h⟩ := mem_lifted.mp hp
  exact hj.upward (ht _ (hg.sub _ ha) _ ((tagged_iff t).mp h.mem_left) (hl _ hb)) h.mem_right h

end TopologyByExample.Forcing.CaptureLift
