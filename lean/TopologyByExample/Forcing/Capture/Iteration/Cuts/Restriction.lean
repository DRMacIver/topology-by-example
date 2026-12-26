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

/-- Passing to a larger order preserves the inclusion of any old value
in the hull of an old family. -/
theorem lift (ha : A ⊆ P.P) : cover P P A ⊆ cover Q Q A := by
  rw [← h.image_hull ha]
  exact into_cover fun _ hx ↦ h.sub ((hull P A).sub hx)

/-- Restricting and then embedding is independent of any superfluous regularization. -/
theorem lift_old (hp : p ∈ P.P) (ha : A ⊆ P.P) :
    p ∈ cover Q Q A ↔ p ∈ cover P P A := by
  refine ⟨fun hv ↦ ?_, fun hv ↦ h.lift ha hv⟩
  refine mem_cover.mpr ⟨hp, fun q hq hl ↦ ?_⟩
  obtain ⟨a, hx, hc⟩ := (mem_cover.mp hv).2 _ (h.sub hq) (h.mono hl)
  exact ⟨_, hx, h.reflect hq (ha hx) hc⟩

/-- Images of meets are intersections. -/
theorem image_inter (ha : Value P A) (hb : Value P B) :
    cover Q Q (A ∩ B) = cover Q Q A ∩ cover Q Q B := by
  have hw := (hull Q A).inter (hull Q B)
  have hs : cover P Q (cover Q Q A ∩ cover Q Q B) ⊆ A ∩ B := by
    rw [h.restrict (hull Q A) hb, h.retract ha]
  ext p
  exact ⟨fun hp ↦ ZFSet.mem_inter.mpr
    ⟨cover_mono Q Q (fun _ hx ↦ (ZFSet.mem_inter.mp hx).1) hp,
      cover_mono Q Q (fun _ hx ↦ (ZFSet.mem_inter.mp hx).2) hp⟩,
    fun hp ↦ ((h.adjunction hw.sub (ha.inter hb)).mp hs) hp⟩

/-- Projection of a principal value originating before this cut. -/
theorem shadow_between (g : Cut Q R) (ha : a ∈ P.P) :
    shadow Q R a = cover Q Q (shadow P P a) :=
  (g.old_shadow (h.sub ha)).trans (h.image_hull
    (show ({a} : ZFSet.{u}) ⊆ P.P from fun _ hx ↦ (ZFSet.mem_singleton.mp hx).symm ▸ ha)).symm

/-- Old values of a given condition project to precisely the same earlier values. -/
theorem shadow_later (g : Cut Q R) (ha : a ∈ Q.P) :
    shadow P R a = shadow P Q a := by
  rw [← h.project_shadow g, g.old_shadow ha, h.project_shadow (.refl Q)]

/-- Positive intersection is detected at the earlier cut. -/
theorem compatible (hp : p ∈ P.P) :
    Over Q p A ↔ ∃ q ∈ cover P Q A, P.Le q p := by
  rw [← h.over hp]
  constructor
  · rintro ⟨a, hx, r, -, hrp, hra⟩
    exact ⟨_, (h.value A).down hra hx, hrp⟩
  rintro ⟨q, hq, hl⟩
  exact ⟨_, hq, _, hl.mem_left, hl, .refl hl.mem_left⟩

end Cut

end TopologyByExample.Forcing.CaptureCuts
