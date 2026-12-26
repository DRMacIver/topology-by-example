/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.RuleReplies

/-!
# Agreement on the replies at closed stages

At a closed stage the formulas defining both types of requests
have the same truth values for every provisional witness. Hence
any accepted collection gives replies to the actual requests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Levels

open Germ Program CaptureGuides CaptureVertices CaptureFrame Filter

variable {Ω π D I α β γ δ ε i j k f g h x y z E Q r w c s t a L : ZFSet.{u}} {P : Size.{u}}
  {R : ZFSet.{u} → Prop}

open Diagram

variable {C D' E' Q' c' q e d n m : ZFSet.{u}} {N : Device.{u}}

variable {W Y Z U A v l : ZFSet.{u}}

variable {p b M : ZFSet.{u}}

theorem Agreement.literal (h : Agreement S A s δ E Q c E' Q' c')
    (hs : Ranked V A s) (hδ : δ ∈ aleph1In V) (hi : i ∈ early A s δ)
    (hz : Z ⊆ S) (ht : t ∈ S) (hr : same E i i t t) :
    Literal S A E Q s w c k Z W i t l ↔ Literal S A E' Q' s w c' k Z W i t l := by
  have hm : Moving S Q i t ↔ Moving S Q' i t := by
    unfold Moving
    exact not_congr (exists_congr fun _ ↦ and_congr_right fun hy ↦ h.fix _ hi _ ht _ hy)
  have hw : Wanted S A E Q s w c k Z i t ↔ Wanted S A E' Q' s w c' k Z i t := by
    refine exists_congr fun _ ↦ and_congr_right fun hy ↦ ?_
    exact ⟨h.transfer hs hδ hi ht (hz hy) hr,
      h.symm.transfer hs hδ hi ht (hz hy) ((h.eq _ hi _ hi _ ht _ ht).mp hr)⟩
  rw [Literal, Literal, hm, hw]

theorem Agreement.name (h : Agreement S A s δ E Q c E' Q' c')
    (hs : Ranked V A s) (hδ : δ ∈ aleph1In V) (hz : Z ⊆ S)
    (hr : ∀ i ∈ A, ∀ t ∈ S, same E i i t t) :
    NameTask S B A r s w δ k Y Z E Q c z p ↔ NameTask S B A r s w δ k Y Z E' Q' c' z p := by
  unfold NameTask
  refine exists_congr fun i ↦ and_congr_right fun hi ↦ and_congr_right fun hi' ↦
    exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ ?_
  exact forall_congr' fun t ↦ forall_congr' fun ht ↦ forall_congr' fun _ ↦
    forall_congr' fun _ ↦ iff_congr Iff.rfl
      (h.literal hs hδ (mem_early.mpr ⟨hi, hi'⟩) hz ht (hr _ hi t ht))

theorem Settled.field (h : Settled S Ω (early B r δ) δ D D')
    (hm : Monitor S B Ω π r s δ N q) :
    FieldTask N S B (indices S B Ω) r s q δ Y Z D z p ↔
      FieldTask N S B (indices S B Ω) r s q δ Y Z D' z p := by
  unfold FieldTask
  refine exists_congr fun i ↦ and_congr_right fun hi ↦ and_congr_right fun hi' ↦
    exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ exists_congr fun e ↦ and_congr_right fun he ↦
        and_congr_right fun he' ↦ exists_congr fun d ↦ and_congr_right fun hd ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  have ha := ((hm.align _ hi).mp (mem_early.mpr ⟨hi, hi'⟩)).1
  exact forall_congr' fun _ ↦ forall_congr' fun ht ↦ forall_congr' fun _ ↦
    forall_congr' fun _ ↦ iff_congr Iff.rfl
      (imp_congr_left (h.valid hm (components hi).1 ha (mem_early.mpr ⟨he, he'⟩) ht hd))

theorem replies_agree (K : Context V S X B Ω π P I) (hr : Ranked V B r)
    (hs : Ranked V (indices S B Ω) s) (hδ : δ ∈ aleph1In V) (hz : Z ∈ B)
    (hm : Monitor S B Ω π r s δ N q) (hl : Locked S B Ω π C (early B r δ) δ)
    (H : Family V S B Ω π P D)
    (h : Witness S B Ω π r (indices S B Ω) C D E Q c)
    (h' : Witness S B Ω π r (indices S B Ω) C D' E' Q' c')
    (he : Responses V N S B (indices S B Ω) r s w q δ k Y Z D' E' Q' c' M) :
    Responses V N S B (indices S B Ω) r s w q δ k Y Z D E Q c M := by
  have ha := Witness.agreement K hr hm hl h h'
  have hf (i) (hi : i ∈ indices S B Ω) (t) (ht : t ∈ S) : same E i i t t := by
    have hα := (components hi).1
    have hh : height i ⊆ height i := fun _ h ↦ h
    exact (h.2.1.1 _ hi _ hi _ ht _ ht _ hα hh hh).mpr
      ⟨_, (H.ultra _ hα).top, fun _ _ ↦ rfl⟩
  exact ⟨he.1.congr fun _ _ ↦ (ha.name hs hδ (K.frame.alg.sub hz) hf).symm,
    he.2.congr fun _ _ ↦ (settled hl h'.1 h.1).field hm⟩

end Levels

end TopologyByExample.Forcing.CaptureSmall
