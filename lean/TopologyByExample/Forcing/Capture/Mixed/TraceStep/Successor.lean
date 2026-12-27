/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Cuts.Restriction
public import TopologyByExample.Forcing.Capture.Mixed.TraceStep.Pass

/-!
# A final tagged step

First move the trace to the last prefix, including the first
coordinate of a tagged representative of the prescribed condition.
Then apply the uniform marking lemma. Projection of Boolean values
composes these two extensions.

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

open CaptureStages

/-- The successor data needed in the extension at a prefix cut. -/
def Marked (Λ : Layout M) {b} (hb : b ∈ Λ.δ) : Prop :=
  ∀ G, ∀ hg : IsGeneric (Λ.hor hb) G, ∃ R : ForcedPosetData (Λ.world hg) (Λ.order hg),
    Uses Λ.recipe (Λ.patternsAt hg) R ∧ CaptureLift.Marking R

/-- The predecessor of a successor in an elementary model is in the model. -/
theorem predecessor (hk : Model V θ K) (hb : b.IsOrdinal) (hi : insert b b ∈ K) :
    b ∈ K := by
  have h : ZFSet.sUnion (insert b b) = b := by
    ext x
    rw [ZFSet.mem_sUnion]
    refine ⟨?_, fun hx ↦ ⟨_, ZFSet.mem_insert _ _, hx⟩⟩
    rintro ⟨y, hy, hx⟩
    rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
    · exact hx
    exact hb.mem_trans hx hy
  exact h ▸ hk.sUnion_mem hi

/-- The prefix parameters required by the marking lemma. -/
theorem parameters (hx : Λ.Context X) {hb : b ∈ Λ.δ} (hg : IsGeneric (Λ.hor hb) G)
    (hm : Model M.carrier θ K) (hs : X ⊆ K) (hk : b ∈ K) :
    CaptureLift.Parameters (Λ.order hg) θ (Λ.view hg K) := by
  obtain ⟨hp, hl, ho, hh⟩ := hx.data hg hm hs hk hb hk
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) (Λ.live hg)
  exact ⟨hx.model hg hm hs hk, hp, hl, ho, hh, (hx.pairs hg hm hs hk).1⟩

namespace Bundle

variable (h : Bundle Λ X θ θ' K n) {hb : b ∈ Λ.δ} (hg : IsGeneric (Λ.hor hb) G)
  {R : ForcedPosetData (Λ.world hg) (Λ.order hg)}

include h

/-- The tagged presentation is available in the base model. -/
theorem tagged (hi : insert b b ∈ Λ.δ) (hik : insert b b ∈ K)
    (hr : Uses Λ.recipe (Λ.patternsAt hg) R) :
    CaptureLift.Tagged (Layout.presentAt (Λ.live hg) R) θ (Λ.view hg K) := by
  have hbk := predecessor h.model (Λ.ord.mem hb) hik
  have hs := (Λ.valid hb).successor (Λ.live hg) hr
  obtain ⟨hp, hl, -⟩ := h.base.data hg h.model h.sub hbk hi hik (fun _ h ↦ h) hs
  exact ⟨h.lift_model hg hbk, h.base.sub hg h.model h.sub hbk hik, hp, hl⟩

/-- Extension all the way to the successor order, in the construction universe. -/
theorem next (ht : Λ.Transfer X hb) (hl : Law Λ X hb) (hT : Λ.TowerLaw X hb)
    (hi : insert b b ∈ Λ.δ) (hik : insert b b ∈ K)
    (hu : Uses Λ.recipe (Λ.patternsAt hg) R)
    (hm : CaptureLift.Marking R) (hq : CaptureMarks.Quiet (Λ.order hg))
    (ha : a ∈ Λ.δ) (hab : a ⊆ b) (hak : a ∈ K)
    (hs : Seed ((Λ.cut ha hb hab).generic hg) K n (insert b b) g)
    (hp : p ∈ (Layout.presentAt (Λ.live hg) R).poset.P) (hk : p ∈ Λ.view hg K)
    (hr : Ready (Λ.old hg ha hab) (Layout.presentAt (Λ.live hg) R).poset g p) :
    ∃ f, Extends (Λ.old hg ha hab) (Layout.presentAt (Λ.live hg) R).poset (Λ.view hg K)
      (window (Λ.hor ha) (part (Λ.hor ha) G) n a (insert b b)) g p f := by
  let t := Layout.presentAt (Λ.live hg) R
  have hbk := predecessor h.model (Λ.ord.mem hb) hik
  have ht' := h.tagged hg hi hik hu
  obtain ⟨d, hd, σ, -, hdσ, hpd, hσp⟩ := ht'.anchor hp hk
  have hd' := (mem_twoStepP.mp hdσ).1
  have hc := between (Λ.old_live hg ha hab) (Λ.live hg) ha hb hab
  have hn := (Λ.live hg).normal
  have hc' := CaptureLift.cut t hn
  obtain ⟨u, hu', hr'⟩ := hr
  have hs' := shadow_mono (Λ.old hg ha hab) hpd hr'
  rw [hc.shadow_later hc' hd'] at hs'
  have he := ZFSet.mem_insert b b
  obtain ⟨e, hse, hde, had⟩ := h.pass hg ht hl hT hi he hbk ha hab hak hs hd' hd ⟨_, hu', hs'⟩
  have hr' : Ready (Λ.order hg) t.poset e p :=
    ⟨_, hde, shadow_mono _ hσp (CaptureLift.reduction t hdσ)⟩
  have hn' := parameters h.base hg (h.aux hb hbk) (h.params hb hbk) (h.subset hb hbk hbk)
  have hh := (h.base.pairs hg (h.aux hb hbk) (h.params hb hbk) (h.subset hb hbk hbk)).2
  obtain ⟨f, hf⟩ := CaptureLift.successor ht' (parameters h.base hg h.model h.sub hbk)
    hn' hh (h.lift_mem hg hbk) (h.first hg hbk he) hn hq hm hse.trace
    (hn'.model.trans hse.mem) hse.positive hp hk hr'
  exact ⟨_, hf.mem, hf.trace, hf.start, had.trans hf.projects hc hc'⟩

end Bundle


/-- Changing only the presentation of the same generic filter. -/
theorem Seed.change {ha : a ∈ Λ.δ} {hg : IsGeneric (Λ.hor ha) G}
    (hs : Seed hg K n i g) (hj : IsGeneric (Λ.hor ha) J) (he : J = G) :
    Seed hj K n i g := by
  subst J
  exact hs

/-- The successor order is unchanged at the next horizontal cut. -/
theorem next_eq {hi : insert b b ∈ Λ.δ} (hg : IsGeneric (Λ.hor hi) G)
    (hb : b ∈ Λ.δ) (hbi : b ⊆ insert b b)
    (hj : IsGeneric (Λ.hor hb) (part (Λ.hor hb) G))
    {R : ForcedPosetData (Λ.world hj) (Λ.order hj)}
    (hu : Uses Λ.recipe (Λ.patternsAt hj) R) :
    Λ.order hg = later (W := (Λ.world hg).carrier) (Layout.presentAt (Λ.live hj) R).poset
      ((Λ.cut hb hi hbi).extension G) := by
  have hc := Λ.cut hb hi hbi
  have he := (CaptureStages.lift (G := G) hc ((Λ.next_code hb).name (Λ.code_mem hi))).2
  exact record_inj ((Λ.live hg).code.symm.trans
    (he.symm.trans ((Λ.valid hb).successor (Λ.live hj) hu).code))

/-- Successor step of the uniform extension induction. -/
theorem law_succ {hb : b ∈ Λ.δ} (hi : insert b b ∈ Λ.δ)
    (ht : Λ.Transfer X hb) (hl : Law Λ X hb) (hT : Λ.TowerLaw X hb)
    (ht' : Λ.TransferNext X hb hi) (hm : Marked Λ hb)
    (hq : ∀ G, ∀ hg : IsGeneric (Λ.hor hb) G, CaptureMarks.Quiet (Λ.order hg)) :
    Law Λ X hi := by
  apply law_of_lt
  intro G hg θ θ' K n h hik a hai' ha hai hak g hs p hp hk hr
  have hbi : b ⊆ insert b b := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hab := ((Λ.ord.mem ha).subset_iff_eq_or_mem (Λ.ord.mem hb)).mpr
    (ZFSet.mem_insert_iff.mp hai')
  have hbk := predecessor h.model (Λ.ord.mem hb) hik
  have hj := (Λ.cut hb hi hbi).generic hg
  obtain ⟨R, hu, hm⟩ := hm _ hj
  have he := next_eq hg hb hbi hj hu
  have he' := old_before hg ha hb hab hbi hai
  obtain ⟨hd, hm'⟩ := ht' _ hg _ _ h.model h.sub hik hbk
  change ∀ p ∈ (Λ.order hg).P, p ∈ Λ.view hg K → p ∈ Λ.view hj K at hd
  change ∀ p, IsNGenericIn _ (Λ.order hg) (Λ.view hj K) p →
    IsNGenericIn _ (Λ.order hg) (Λ.view hg K) p at hm'
  rw [he] at hp hd hm'
  rw [he, he'] at hr ⊢
  have htj := h.tagged hj hi hik hu
  have hs' := hs.change ((Λ.cut ha hb hab).generic hj) ((Λ.cut ha hb hab).part_part G)
  obtain ⟨f, hf⟩ := h.next hj ht hl hT hi hik hu hm (hq _ hj) ha hab hak hs' hp (hd _ hp hk) hr
  have hpos : Positive (Λ.old hj ha hab)
      (window (Λ.hor ha) (part (Λ.hor ha) (part (Λ.hor hb) G)) n a (insert b b)) g := by
    rw [Λ.old_eq hj ha hab]
    exact hs'.positive
  rw [← (Λ.cut ha hb hab).part_part G]
  exact ⟨_, hf.transfer _ htj.model htj.points htj.relation
    (view_later (ha := hb) hg hbi (fun _ h ↦ h)) hd hm' hpos⟩


end TopologyByExample.Forcing.CaptureNoNew
