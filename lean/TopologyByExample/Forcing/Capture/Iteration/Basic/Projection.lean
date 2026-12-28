/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Restriction
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Splice

/-!
# Projection to a shorter iteration

The identity map on conditions gives a complete embedding. We use
unmodified conditions in all projected filters, so projections to
nested cuts compose exactly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i j f p q r : ZFSet.{u}}

open CapturePatterns.System

variable {G : Set ZFSet.{u}}

/-- The filter on the smaller iteration. -/
def project (C : Plan V wide) (j : ZFSet.{u}) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  {p | p ∈ C.pool j ∧ p ∈ G}

/-- Projections compose along nested cuts. -/
theorem project_project (C : Plan V wide) (h : j ⊆ i) :
    C.project j (C.project i G) = C.project j G :=
  Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun hp ↦
    ⟨hp.1, mem_pool.mpr ((mem_pool.mp hp.1).mono h), hp.2⟩⟩

namespace Iter

variable (I : C.Iter f i) (J : C.Iter f j)
include I J

/-- Reflect compatibility to the shorter iteration by restriction of the common extension. -/
theorem compat_of_lift (hp : C.Valid j p) (hq : C.Valid j q)
    (h : I.poset.Compat p q) : J.poset.Compat p q := by
  obtain ⟨r, hr, hrp, hrq⟩ := h
  have h₁ := I.cut_le J hrp
  have h₂ := I.cut_le J hrq
  rw [hp.cut_eq fun _ h ↦ h] at h₁
  rw [hq.cut_eq fun _ h ↦ h] at h₂
  exact ⟨_, h₁.mem_left, h₁, h₂⟩

/-- The shorter iteration is a complete suborder of the longer one. -/
def inclusion (h : j ⊆ i) : CompleteEmbedding J.poset I.poset where
  fn := idFunc J.poset.P
  fn_mem := idFunc_mem J.poset.P_mem
  isFunc := by
    have hf := (isBijection_idFunc J.poset.P).1.1
    refine ⟨fun x hx ↦ ?_, hf.2⟩
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hx)
    exact ZFSet.pair_mem_prod.mpr ⟨hp, I.mem_iff.mpr ((J.mem_iff.mp hq).mono h)⟩
  map_one := apply_idFunc J.poset.one_mem_P
  mono := by
    intro p hp q hq hl
    rw [apply_idFunc hp, apply_idFunc hq]
    exact I.lift_le J h hl
  incompat := by
    intro p hp q hq hn
    rw [apply_idFunc hp, apply_idFunc hq]
    exact fun hc ↦ hn (I.compat_of_lift J (J.mem_iff.mp hp) (J.mem_iff.mp hq) hc)
  reduction := by
    intro p hp
    have hp' := I.mem_iff.mp hp
    refine ⟨_, J.mem_iff.mpr (hp'.cut J.mem), fun q hq hl ↦ ?_⟩
    rw [apply_idFunc hq]
    exact I.restriction_compat J h hp' hl

/-- Projection is the preimage along the complete embedding. -/
theorem project_eq (h : j ⊆ i) : C.project j G = (I.inclusion J h).preimage G := by
  ext p
  change p ∈ J.poset.P ∧ p ∈ G ↔ p ∈ J.poset.P ∧ apply (idFunc J.poset.P) p ∈ G
  exact and_congr_right fun hp ↦ by rw [apply_idFunc hp]

/-- The projected filter is generic for the prefix. -/
theorem project_generic (h : j ⊆ i) (hG : IsGeneric I.poset G) :
    IsGeneric J.poset (C.project j G) := by
  rw [I.project_eq J h]
  exact (I.inclusion J h).preimage_isGeneric hG

/-- The generic extension by a projection is intermediate. -/
theorem project_subset (h : j ⊆ i) :
    genericExtension V J.poset.P (C.project j G) ⊆ genericExtension V I.poset.P G := by
  rw [I.project_eq J h]
  exact (I.inclusion J h).genericExtension_subset G

/-- The restriction of each condition in the filter belongs to the projection. -/
theorem cut_mem_project (h : j ⊆ i) (hG : IsGeneric I.poset G) (hp : p ∈ G) :
    restrict p j ∈ C.project j G := by
  have h' := I.mem_iff.mp (hG.subset hp)
  have hl := I.le_cut J h h'
  exact ⟨mem_pool.mpr (h'.cut J.mem), hG.upward hp hl.mem_right hl⟩

end Iter

end Plan

end TopologyByExample.Forcing.CaptureIteration
