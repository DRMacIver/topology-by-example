/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Lift.Trace
public import TopologyByExample.Forcing.Capture.Mixed.NoNew.Projection

/-!
# Uniform trace extension at a successor

Given one outer model in the tower, uniform marking fusion extends
the inner trace to the tagged two-step order. The resulting trace
works simultaneously above every earlier generic realizing the
prefix trace and the tower requirements.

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

/-- A countable elementary submodel with the parameters of the prefix. -/
structure Parameters (P : ForcingPoset V) (θ K : ZFSet.{u}) : Prop where
  model : Model V θ K
  points : P.P ∈ K
  order : P.le ∈ K
  top : P.one ∈ K
  pow : powersetIn V P.P ∈ heredCardLtIn V θ
  pairs : binPairs V ∈ K

/-- The interpreted second forcing is a sound marking order. -/
def Marking (R : ForcedPosetData M P) :=
  ∀ G, ∀ hg : IsGeneric P G, ∃ Q : ForcingPoset (M.extend _ hg).carrier, ∃ A,
    ∃ h : CaptureMarks.Sound Q A, CaptureMarks.Quiet Q ∧ R.eval hg = CaptureMarks.poset Q h.mem

/-- Recover the data of the uniform marking lemma. -/
theorem scope (h : Tagged t₀ θ K) (hk : Parameters P θ K) (hn : Parameters P θ' N)
    (hf : CaptureMarks.Quiet P) (hr : Marking R)
    (hkn : K ∈ N) (hu : CaptureMarks.tablesIn M.carrier K ∈ N) (ht : Trace P K g) :
    ∃ C, ∃ S : CaptureMarks.Scope P C θ θ' K N g,
      ∀ G (hg : Suits P K N g G), R.eval hg.generic = S.order hg := by
  obtain ⟨C, hc, hc', hv⟩ := h.name
  choose Q A hs he hq using hr
  have hK : NoNewReals.Base P C θ K :=
    ⟨hk.model, hk.points, hk.order, hk.top, hk.pow, hc, hk.pairs⟩
  have hN : NoNewReals.Base P C θ' N := ⟨hn.model, hn.points, hn.order, hn.top, hn.pow,
    hn.model.countable_subset hkn hk.model.elem.2.1 hc, hn.pairs⟩
  have hval (G) (hg : IsGeneric P G) : val G C = CaptureMarks.conditions (Q G hg) (A G hg) := by
    rw [hv G hg, hq G hg]
    rfl
  exact ⟨_, ⟨⟨hf, hc', Q, A, hs, he, hval⟩, hK, hN, hkn, hu, ht.meets⟩,
    fun _ hg ↦ hq _ hg.generic⟩

/-- A prefix generic through the event is a suitable realization for the marking stage. -/
theorem suits (ht : Trace P K g) (hN : N ∈ T) (hg : IsGeneric P G)
    (he : Hit G (event P T g)) : Suits P K N g G := by
  obtain ⟨p, hp, hh⟩ := he
  obtain ⟨hm, hb⟩ := ZFSet.mem_inter.mp hh
  exact ⟨hg, contains hg.toIsFilter hp hb, ⟨_, hp, ht.master hb⟩,
    ⟨_, hp, (CaptureMixed.mem_masters.mp hm).2 _ hN⟩⟩

/-- Uniform extension of a prescribed trace through the tagged presentation. -/
theorem extend (h : Tagged t₀ θ K) (hn : Normal P)
    (he : ∀ G (hg : Suits P K N g G), R.eval hg.generic = S.order hg)
    (ht : Trace P K g) (hm : g ∈ M.carrier) (hN : N ∈ T) (hpos : Positive P T g)
    (hp : p ∈ t₀.poset.P) (hpk : p ∈ K) (hw : Ready P t₀.poset g p) :
    ∃ f, Extends P t₀.poset K T g p f := by
  obtain ⟨a, ha, σ, hσ, hpair, hl, htag⟩ := h.anchor hp hpk
  obtain ⟨d, hd, hdp⟩ := hw
  have hda := shadow_mono P hl hdp
  rw [(cut t₀ hn).old_shadow (mem_twoStepP.mp hpair).1] at hda
  have hag := ht.up _ hd _ ha (hn ((below_iff (mem_twoStepP.mp hpair).1).mpr hda))
  have hσ' := mem_names.mpr ⟨hσ, R.B_names _ (mem_twoStepP.mp hpair).2.1⟩
  obtain ⟨b, hb⟩ := hpos
  obtain ⟨G, hg, hgb⟩ := exists_generic M P (event_value hn T g |>.sub hb)
  have hg' := suits ht hN hg ⟨_, hgb, hb⟩
  have hv := eval_mem hg (hg'.sub _ hag) hpair
  rw [he _ hg'] at hv
  obtain ⟨X, Q, hX, hσX⟩ := S.reference hg' hσ' hv
  have hf := lifted_mem t₀ h.model.elem.1 hm hX.names_mem
  refine ⟨_, hf, trace h ht (he _ hg') hX, mem_lifted.mpr ⟨hpk, _, hag, _, hσX, htag⟩,
    projects_of_lift (cut t₀ hn) hn (CaptureStages.normal R t₀.mem t₀.fresh) hf ?_⟩
  exact fun _ hg hh ↦ lift t₀ hn (he _ (suits ht hN hg hh)) hX

end TopologyByExample.Forcing.CaptureLift
