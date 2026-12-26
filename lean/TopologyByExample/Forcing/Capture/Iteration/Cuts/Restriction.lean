/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Capture.Iteration.Cuts.Projection

/-!
# Restricting a Boolean piece at an earlier cut

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureCuts

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H K L S T X Y Z a b c d e f i j k l m n p q r s t u v w x y z α β γ δ : ZFSet.{u}}
  {G J : Set ZFSet.{u}}

namespace Cut

variable (h : Cut P Q)
include h

/-- Restricting a value to a piece from the earlier order commutes with projection. -/
theorem restrict (ha : Value Q A) (hb : Value P B) :
    cover P Q (A ∩ cover Q Q B) = cover P Q A ∩ B := by
  ext p
  constructor
  · intro hp
    exact ZFSet.mem_inter.mpr ⟨cover_mono P Q (fun _ hx ↦ (ZFSet.mem_inter.mp hx).1) hp,
      ((h.adjunction (ha.inter (hull Q B)).sub hb).mpr
        fun _ hx ↦ (ZFSet.mem_inter.mp hx).2) hp⟩
  intro hp
  obtain ⟨hpa, hpb⟩ := ZFSet.mem_inter.mp hp
  refine mem_cover.mpr ⟨hb.sub hpb, fun q hq hl ↦ ?_⟩
  obtain ⟨a, ha', r, hr, hrq, hra⟩ := (mem_cover.mp hpa).2 _ hq hl
  have hrb : r ∈ cover Q Q B :=
    (hull Q B).down hrq (into_cover (fun _ hx ↦ h.sub (hb.sub hx)) (hb.down hl hpb))
  exact ⟨_, ZFSet.mem_inter.mpr ⟨ha.down hra ha', hrb⟩, _, hr, hrq, .refl hr⟩

/-- Cut a positive piece down to have an exact prescribed projection. -/
theorem trim (ha : Value Q A) (hb : Value P B) (hs : B ⊆ cover P Q A) :
    cover P Q (A ∩ cover Q Q B) = B := by
  rw [h.restrict ha hb]
  ext x
  exact ZFSet.mem_inter.trans (and_iff_right_of_imp fun hx ↦ hs hx)

/-- Positive values have positive projections. -/
theorem positive (ha : A ⊆ Q.P) (hx : x ∈ A) : ∃ p, p ∈ cover P Q A := by
  obtain ⟨p, hp, hr⟩ := h.reduce x (ha hx)
  exact ⟨_, shadow_sub P Q hx (mem_shadow.mpr ⟨hp, hr⟩)⟩

/-- Old values of a given condition project to precisely the same earlier values. -/
theorem shadow_later (g : Cut Q R) (ha : a ∈ Q.P) :
    shadow P R a = shadow P Q a := by
  rw [← h.project_shadow g, g.old_shadow ha, h.project_shadow (.refl Q)]

end Cut

end TopologyByExample.Forcing.CaptureCuts
