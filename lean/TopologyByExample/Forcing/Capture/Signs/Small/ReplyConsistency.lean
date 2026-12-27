/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Joint
public import TopologyByExample.Forcing.Capture.Signs.Small.ReplyCount
public import TopologyByExample.Forcing.Capture.Signs.Small.Wishes

/-!
# Consistency of the simultaneous replies

A finite set of earlier and newly supplied requests is feasible
at a common earlier level. Positivity follows there by the sign
test and passes to every higher level by stability.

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

variable (K : Context V S X B Ω π P I) (H : Family V S B Ω π P D)
  (hc : Codes V S B Ω π D E Q)
  (J : Catalogue V S X B (indices S B Ω) E Q s w c)

variable {p b M : ZFSet.{u}} {J₀ : Size.{u}} {Mask : Columns.{u}}

/-- A demand at a level earlier than the current stage is feasible
at every earlier upper level. -/
def Possible (S B Ω π D E Q s w c k r δ Y Z z : ZFSet.{u}) :=
  level z ∈ Ω ∧ level z ∈ δ ∧ ∀ γ ∈ Ω, γ ∈ δ → level z ⊆ γ →
    Feasible S B (early B r δ) Y (apply D γ) Z (Wish S B Ω π D E Q s w c k Z γ)
      (holds π γ z)

include K H hc J in
theorem replies_possible (hm : Monitor S B Ω π r s δ N q) (hn : N.Correct q)
    (hz : Z ∈ B) (hY : ZFSet.omega ⊆ Y) (hC : Consistent S B Ω π P C)
    (hC' : C ⊆ ZFSet.prod δ (early B r δ)) (hD : Contains S D C)
    (hr : Replies N S B (indices S B Ω) r s w q δ k Y Z D E Q c M)
    (h : z ∈ ZFSet.prod (C ∪ M) S) :
    Possible S B Ω π D E Q s w c k r δ Y Z z := by
  obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp h
  rcases ZFSet.mem_union.mp hp with he | he
  · obtain ⟨α, hα, g, -, rfl⟩ := ZFSet.mem_prod.mp (hC.sub he)
    obtain ⟨ha, hg⟩ := ZFSet.pair_mem_prod.mp (hC' he)
    change Possible S B Ω π D E Q s w c k r δ Y Z (inst α g t)
    rw [Possible, level_inst]
    refine ⟨hα, ha, fun γ hγ hδ hle ↦ ?_⟩
    exact (earlier_feasible K H hm hα ha ht hγ hδ hle hY hg (hD _ _ he t ht) _).mono
      fun _ _ ↦ holds_inst.mpr
  rcases hr p he with ⟨_, i, hi, hi', W, hw, hper, -, g, _, rfl, hg⟩ |
    ⟨_, i, hi, hi', W, hw, hper, hv, e, hmem, he', d, hd, n, hn', _, g, _, rfl, hg⟩
  · have hi'' := mem_early.mpr ⟨hi, hi'⟩
    have hα := (components hi).1
    have ha := ((hm.align _ hi).mp hi'').1
    change Possible S B Ω π D E Q s w c k r δ Y Z (inst (height i) g t)
    rw [Possible, level_inst]
    refine ⟨hα, ha, fun γ hγ hδ hle ↦ ?_⟩
    exact (literal_feasible K H hc J hm hi'' ht hγ hδ hle hz
      (mem_early.mpr ⟨hw, hper.1⟩) hper.2.1 hper.2.2).mono fun _ hl hh ↦
        holds_inst.mpr ((hg t ht _ (K.levels.letter hγ hα hle hl)).mpr hh)
  have hα := (components hi).1
  obtain ⟨ha, hi''⟩ := (hm.align _ hi).mp (mem_early.mpr ⟨hi, hi'⟩)
  change Possible S B Ω π D E Q s w c k r δ Y Z (inst (height i) g t)
  rw [Possible, level_inst]
  refine ⟨hα, ha, fun γ hγ hδ hle ↦ ?_⟩
  exact (numeric_feasible K H hm hn hα ha ht hγ hδ hle (mem_early.mpr ⟨hw, hper.1⟩)
    hper.2.1 hper.2.2 hi'' ((spread_iff (components hi).2).mp hv) (mem_early.mpr ⟨hmem, he'⟩)
    hd hn' _).mono fun _ hl hh ↦
      holds_inst.mpr ((hg t ht _ (K.levels.letter hγ hα hle hl)).mpr hh)

theorem common_lower (T : CaptureGuides.Levels V Ω π) (h₀ : ∅ ∈ δ) (_hβ : β ∈ Ω)
    {a : Set ZFSet.{u}} (ha : a.Finite)
    (h : ∀ z ∈ a, level z ∈ Ω ∧ level z ∈ δ ∧ level z ⊆ β) :
    ∃ γ ∈ Ω, γ ∈ δ ∧ γ ⊆ β ∧ ∀ z ∈ a, level z ⊆ γ := by
  induction a, ha using Set.Finite.induction_on with
  | empty => exact ⟨_, T.zero, h₀, ZFSet.empty_subset _, by simp⟩
  | @insert z a _ _ ih =>
    rw [Set.forall_mem_insert] at h
    obtain ⟨γ, hγ, hi, he, hh⟩ := ih h.2
    rcases T.total hγ h.1.1 with hs | hs
    · exact ⟨_, h.1.1, h.1.2.1, h.1.2.2, Set.forall_mem_insert.mpr
        ⟨fun _ hx ↦ hx, fun _ hz _ hx ↦ hs (hh _ hz hx)⟩⟩
    exact ⟨_, hγ, hi, he, Set.forall_mem_insert.mpr ⟨hs, hh⟩⟩

theorem holds_down (T : CaptureGuides.Levels V Ω π)
    (hβ : β ∈ Ω) (hγ : γ ∈ Ω) (hz : level z ∈ Ω) (ha : level z ⊆ γ)
    (hb : γ ⊆ β) (hl : l ∈ ZFSet.omega) :
    holds π γ z (down π β γ l) ↔ holds π β z l := by
  rw [holds, holds, T.comp _ hβ _ hγ _ hz ha hb _ hl]

include K H hc J in
theorem consistent_replies (hm : Monitor S B Ω π r s δ N q) (hn : N.Correct q)
    (h₀ : ∅ ∈ δ) (hδ : δ ∈ aleph1In V)
    (hJ : Reserve V P J₀ Mask) (hcl : Diagram.Closed V S B r δ N q J₀ Mask)
    (hz : Z ∈ B) (hY : ZFSet.omega ⊆ Y) (hg : Approved S B (early B r δ) Y Z)
    (hC : Consistent S B Ω π P C) (hC' : C ⊆ ZFSet.prod δ (early B r δ))
    (hD : Contains S D C)
    (hr : Replies N S B (indices S B Ω) r s w q δ k Y Z D E Q c M) :
    Consistent S B Ω π P (C ∪ M) := by
  have hp {z} (h : z ∈ ZFSet.prod (C ∪ M) S) :=
    replies_possible K H hc J hm hn hz hY hC hC' hD hr h
  constructor
  · intro p hh
    rcases ZFSet.mem_union.mp hh with hh | hh
    · exact hC.sub hh
    rcases hr p hh with ⟨_, hn⟩ | ⟨_, hf⟩
    · exact (name_range hn).2
    exact (field_range hf).2
  intro a ha ht β hβ hb
  obtain ⟨γ, hγ, hi, he, hh⟩ := common_lower K.levels h₀ hβ ha fun _ h ↦
    ⟨(hp (ht _ h)).1, (hp (ht _ h)).2.1, hb _ h⟩
  have hf := Feasible.all K.frame hm.ops (H.ultra _ hγ) hY ha
    (p := holds π γ) (fun _ h ↦ (hp (ht _ h)).2.2 _ hγ hi (hh _ h))
  have hj := hf.positive K.frame.alg.toDomain K.stored hm.ops hδ hcl hn (H.ultra _ hγ)
    K.positive (H.positive _ hγ) hJ hz hg (compatible H hγ)
  exact K.positive.mono ((K.stable _ hβ _ hγ he _).mpr hj) fun _ hl h z hz ↦
    (holds_down K.levels hβ hγ (hp (ht z hz)).1 (hh _ hz) he hl).mp (h _ hz)

end Levels

end TopologyByExample.Forcing.CaptureSmall
