/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Capture.Iteration.Cuts.Values

/-!
# Projection and intersection in an increasing chain

We use regular open values in the current universe, even if an order
itself was constructed at a much earlier stage.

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

/-- A regular value below the hull of another meets it densely. -/
theorem Value.meet (ha : Value P A) (hp : p ∈ cover P P A) :
    ∃ q ∈ A, P.Le q p := ⟨_, ha.closed hp, .refl (ha.sub (ha.closed hp))⟩

/-- The regularization of any family is a Boolean value. -/
theorem hull (P : ForcingPoset V) (A : ZFSet.{u}) : Value P (cover P P A) :=
  (Cut.refl P).value _

/-- A condition may be strengthened into one of the generators of its value. -/
theorem refine_cover (hp : p ∈ cover P P A) :
    ∃ a ∈ A, ∃ r ∈ P.P, P.Le r p ∧ P.Le r a :=
  (mem_cover.mp hp).2 p (mem_cover.mp hp).1 (.refl (mem_cover.mp hp).1)

/-- Below the image of a single condition it is possible to refine under it. -/
theorem refine_shadow (hp : p ∈ shadow P P a) : P.Compat p a :=
  (mem_shadow.mp hp).2 p (mem_shadow.mp hp).1 (.refl (mem_shadow.mp hp).1)

namespace Cut

variable (h : Cut P Q)
include h

/-- Compatibility of an old condition with a family is exactly
compatibility with its projection. -/
theorem over (hp : p ∈ P.P) : Over P p (cover P Q A) ↔ Over Q p A := by
  constructor
  · rintro ⟨a, ha, r, hr, hrp, hra⟩
    exact ((mem_cover.mp ha).2 _ hr hra).weaken (h.mono hrp)
  rintro ⟨a, ha, hc⟩
  obtain ⟨r, hr, hrp, hv⟩ := h.below hp hc
  exact ⟨r, shadow_sub P Q ha (mem_shadow.mpr ⟨hr, hv⟩), r, hr, hrp, .refl hr⟩

/-- Projection along a composite is iterated projection. -/
theorem project (g : Cut Q R) (A : ZFSet.{u}) :
    cover P Q (cover Q R A) = cover P R A := by
  ext p
  rw [mem_cover, mem_cover]
  exact and_congr_right fun _ ↦ forall_congr' fun _ ↦ forall_congr' fun hq ↦
    forall_congr' fun _ ↦ g.over (h.sub hq)

/-- Projection of a principal value. -/
theorem project_shadow (g : Cut Q R) (a : ZFSet.{u}) :
    cover P Q (shadow Q R a) = shadow P R a := h.project g _

/-- Regularization and projection commute in the indicated order. -/
theorem project_hull (A : ZFSet.{u}) :
    cover P Q (cover Q Q A) = cover P Q A := h.project (.refl Q) _

/-- Regularization of an old family in the larger order projects to its old value. -/
theorem project_old (ha : A ⊆ P.P) : cover P Q A = cover P P A := by
  ext p
  rw [mem_cover, mem_cover]
  refine and_congr_right fun _ ↦ forall_congr' fun _ ↦ forall_congr' fun hq ↦
    forall_congr' fun _ ↦ exists_congr fun _ ↦ and_congr_right fun hx ↦ h.compat hq (ha hx)

/-- An actual condition in the smaller order is its own projection. -/
theorem old_shadow (ha : a ∈ P.P) : shadow P Q a = shadow P P a :=
  h.project_old fun _ hx ↦ (ZFSet.mem_singleton.mp hx).symm ▸ ha

/-- Projection retracts the image of a regular open value. -/
theorem retract (ha : Value P A) : cover P Q (cover Q Q A) = A :=
  (h.project_hull _).trans ((h.project_old ha.sub).trans ha.eq)

/-- The image of a projected family contains the original family. -/
theorem unit (ha : A ⊆ Q.P) : A ⊆ cover Q Q (cover P Q A) := by
  intro a hx
  refine mem_cover.mpr ⟨ha hx, fun q hq hl ↦ ?_⟩
  obtain ⟨p, hp, hv⟩ := h.reduce _ hq
  exact ⟨p, shadow_sub P Q hx (mem_shadow.mpr ⟨hp, hv.weaken hl⟩),
    (hv _ hp (.refl hp)).symm⟩

/-- The least-cover characterization. -/
theorem adjunction (ha : A ⊆ Q.P) (hb : Value P B) :
    cover P Q A ⊆ B ↔ A ⊆ cover Q Q B := by
  constructor
  · exact fun hs _ hx ↦ cover_mono Q Q hs (h.unit ha hx)
  · intro hs
    rw [← h.retract hb]
    exact cover_mono P Q hs

/-- The regular open image is coherent on passing to a third order. -/
theorem image_hull (ha : A ⊆ P.P) :
    cover Q Q (cover P P A) = cover Q Q A := by
  have he : cover P P A ⊆ cover Q Q A := by
    rw [← h.project_old ha]
    intro p hp
    obtain ⟨hp, hv⟩ := mem_cover.mp hp
    refine mem_cover.mpr ⟨h.sub hp, fun q hq hl ↦ ?_⟩
    obtain ⟨r, hr, hrp, hrq⟩ := h.below hp ⟨q, hq, hl, .refl hq⟩
    obtain ⟨x, hx, hc⟩ := hv _ hr hrp
    obtain ⟨s, hs, hsr, hsx⟩ := h.reflect hr (ha hx) hc
    obtain ⟨v, hv, hvs, hvq⟩ := hrq _ hs hsr
    exact ⟨_, hx, _, hv, hvq, hvs.trans (h.mono hsx)⟩
  ext p
  exact ⟨fun hx ↦ (hull Q A).closed (cover_mono Q Q he hx),
    fun hx ↦ cover_mono Q Q (into_cover ha) hx⟩

end Cut

end TopologyByExample.Forcing.CaptureCuts
