/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.TraceStep.Law
public import TopologyByExample.Forcing.Capture.Mixed.Lift.Tables

/-!
# Extending to an intermediate cut

Use the induction hypothesis to select the next trace inside the
new auxiliary model. The interval assertion restores the remaining
master requirements. Only the starting and ending universes of this
shorter interval are needed.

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

namespace Bundle

variable (h : Bundle Λ X θ θ' K n) {hb : b ∈ Λ.δ} (hg : IsGeneric (Λ.hor hb) G)
  (ht : Λ.Transfer X hb) (hl : Law Λ X hb) (hT : Λ.TowerLaw X hb)

include h ht hl

/-- Choose a uniform extension inside the model at the next cut. -/
theorem select (hbk : b ∈ K) (ha : a ∈ Λ.δ) (hab : a ⊆ b) (hak : a ∈ K)
    (hs : Seed ((Λ.cut ha hb hab).generic hg) K n b g)
    (hp : p ∈ (Λ.order hg).P) (hk : p ∈ Λ.view hg K)
    (hr : Ready (Λ.old hg ha hab) (Λ.order hg) g p) :
    ∃ f ∈ Λ.view hg (apply n b), Extends (Λ.old hg ha hab) (Λ.order hg) (Λ.view hg K)
      (window (Λ.hor hb) G n a b) g p f := by
  have he := equipped h.base hg (h.aux hb hbk) (h.params hb hbk)
    (h.subset hb hbk hbk) ha (h.subset hb hbk hak) hab
  have hh := (h.base.pairs hg (h.aux hb hbk) (h.params hb hbk) (h.subset hb hbk hbk)).2
  have hw := CaptureLift.power_mem he.model (h.lift_mem hg hbk)
    (h.lift_model hg hbk).elem.2.1 hh
  refine he.reflect (h.lift_mem hg hbk) (h.lift_segment hg hbk hak)
    (hs.in_aux h hak hb hbk hab hg rfl) (h.lift_subset hg hbk hk) hw ?_
  obtain ⟨f, hf⟩ := hl _ hg _ _ _ _ h hbk _ ha hab hak _ hs _ hp hk hr
  refine ⟨_, hf.mem, hf.trace, hf.start, ?_⟩
  unfold Projects
  rw [← h.same_event hg ht ha hak hbk hab a b g]
  exact hf.projects

include hT

/-- Move from one prefix to another with all remaining master requirements. -/
theorem pass (hi : i ∈ Λ.δ) (hbi : b ∈ i) (hbk : b ∈ K)
    (ha : a ∈ Λ.δ) (hab : a ⊆ b) (hak : a ∈ K)
    (hs : Seed ((Λ.cut ha hb hab).generic hg) K n i g)
    (hp : p ∈ (Λ.order hg).P) (hk : p ∈ Λ.view hg K)
    (hr : Ready (Λ.old hg ha hab) (Λ.order hg) g p) :
    ∃ f, Seed hg K n i f ∧ p ∈ f ∧
      Advances (Λ.old hg ha hab) (Λ.order hg)
        (window (Λ.hor ha) (part (Λ.hor ha) G) n a i) (window (Λ.hor hb) G n b i) g f := by
  have hbi' := (Λ.ord.mem hi).subset_of_mem hbi
  obtain ⟨f, hf, hf'⟩ := h.select hg ht hl hbk ha hab hak (hs.shorten hbi') hp hk hr
  have he := equipped h.base hg (h.aux hb hbk) (h.params hb hbk)
    (h.subset hb hbk hbk) ha (h.subset hb hbk hak) hab
  have hc := between (Λ.old_live hg ha hab) (Λ.live hg) ha hb hab
  have hI := hT _ hg _ ha hab _ _ _ (h.chain hbk hi)
    (fun _ hn ↦ ⟨(h.member hn).1, (h.member hn).2 hbk, (h.member hn).2 hak⟩)
    (lifts_family _ _ _)
  have had : Advances (Λ.old hg ha hab) (Λ.order hg)
      (window (Λ.hor ha) (part (Λ.hor ha) G) n a i) (window (Λ.hor hb) G n b i) g f := by
    unfold Advances
    rw [h.same_event hg ht ha hak hbk hab a i g]
    exact hf'.advance hc (Λ.live hg).normal he hf hI (h.first hg hbk hbi)
      (fun _ hn ↦ h.least hg hbk hn) (window_mono _ _ _ (fun _ h ↦ h) hbi')
      (window_mono _ _ _ hab (fun _ h ↦ h))
  refine ⟨f, ⟨hf, hf'.trace, had.positive ?_⟩, hf'.start, had⟩
  rw [Λ.old_eq hg ha hab]
  exact hs.positive

end Bundle

end TopologyByExample.Forcing.CaptureNoNew
