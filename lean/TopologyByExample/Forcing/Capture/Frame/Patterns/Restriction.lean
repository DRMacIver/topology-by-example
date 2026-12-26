/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Factor

/-!
# Restricting the generic pattern to a subset of the coordinates

The identity map from the smaller order is a complete embedding.
Restricting filters agrees with restricting their total assignments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {D E F B X s t p q r u v i j k : ZFSet.{u}} {G : Set ZFSet.{u}}

namespace System

variable {wide : Bool}

variable {H : System V D B wide} {hE : E ∈ V} {hF : F ∈ V} {hX : X ∈ V}

/-- A pattern on a smaller set of coordinates is a pattern on the larger one. -/
theorem mono (hX : X ∈ V) (h : E ⊆ X) (hp : p ∈ (H.poset hE).P) : p ∈ (H.poset hX).P :=
  mem_poset.mpr ⟨(mem_poset.mp hp).1, fun _ hi ↦ h ((mem_poset.mp hp).2 hi)⟩

/-- A condition extending a restriction is compatible with the original pattern. -/
theorem restriction_compat (h : E ⊆ X) (hp : p ∈ (H.poset hX).P) (hq : q ∈ (H.poset hE).P)
    (hl : (H.poset hE).Le q (restrict p E)) : (H.poset hX).Compat q p := by
  refine (compat_iff (mono hX h hq) hp).mpr fun i j k hj hk ↦ ?_
  have hi := (mem_poset.mp hq).2 (mem_dom.mpr ⟨j, hj⟩)
  exact (H.function (mem_poset.mp hq).1).2 i j k hj
    ((le_iff.mp hl).2.2 (pair_mem_restrict.mpr ⟨hk, hi⟩))

/-- The identity graph fixes elements of its domain. -/
theorem eval_id {A : ZFSet.{u}} (hp : p ∈ A) : apply (idFunc A) p = p :=
  apply_eq_of_mem (isFunction_of_isFunc (isBijection_idFunc A).1.1) (pair_mem_idFunc.mpr ⟨hp, rfl⟩)

/-- The identity inclusion of the smaller order is a complete embedding. -/
def inclusion (H : System V D B wide) (hE : E ∈ V) (hX : X ∈ V) (h : E ⊆ X) :
    CompleteEmbedding (H.poset hE) (H.poset hX) where
  fn := idFunc (H.poset hE).P
  fn_mem := idFunc_mem (H.poset hE).P_mem
  isFunc := by
    have hf := (isBijection_idFunc (H.poset hE).P).1.1
    refine ⟨fun x hx ↦ ?_, hf.2⟩
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hx)
    exact ZFSet.pair_mem_prod.mpr ⟨hp, mono hX h hq⟩
  map_one := eval_id (H.poset hE).one_mem_P
  mono := by
    intro p hp q hq hl
    rw [eval_id hp, eval_id hq]
    exact le_iff.mpr ⟨mono hX h hp, mono hX h hq, (le_iff.mp hl).2.2⟩
  incompat := by
    intro p hp q hq hn
    rw [eval_id hp, eval_id hq]
    exact fun hc ↦ hn ((compat_iff hp hq).mpr
      ((compat_iff (mono hX h hp) (mono hX h hq)).mp hc))
  reduction := by
    intro p hp
    refine ⟨_, restriction hE hp, fun q hq hl ↦ ?_⟩
    rw [eval_id hq]
    exact restriction_compat h hp hq hl

/-- The part of a filter on the indicated coordinates. -/
def project (H : System V D B wide) (hE : E ∈ V) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  {p | p ∈ (H.poset hE).P ∧ p ∈ G}

/-- Projection is the pullback along the identity inclusion. -/
theorem project_eq (H : System V D B wide) (hE : E ∈ V) (hX : X ∈ V) (h : E ⊆ X) :
    H.project hE G = (H.inclusion hE hX h).preimage G := by
  ext p
  change p ∈ (H.poset hE).P ∧ p ∈ G ↔ p ∈ (H.poset hE).P ∧ apply (idFunc (H.poset hE).P) p ∈ G
  exact and_congr_right fun hp ↦ by rw [eval_id hp]

/-- The projected filter is generic over the same ground model. -/
theorem project_generic (hG : IsGeneric (H.poset hX) G) (hE : E ∈ V) (h : E ⊆ X) :
    IsGeneric (H.poset hE) (H.project hE G) := by
  rw [H.project_eq hE hX h]
  exact (H.inclusion hE hX h).preimage_isGeneric hG

/-- The projected filter gives an intermediate extension. -/
theorem project_subset (_hG : IsGeneric (H.poset hX) G) (hE : E ∈ V) (h : E ⊆ X) :
    genericExtension V (H.poset hE).P (H.project hE G) ⊆ genericExtension V (H.poset hX).P G := by
  rw [H.project_eq hE hX h]
  exact (H.inclusion hE hX h).genericExtension_subset G

/-- Nested projections compose by taking the smaller projection. -/
theorem project_project (H : System V D B wide) (hE : E ∈ V) (hF : F ∈ V) (h : E ⊆ F) :
    H.project hE (H.project hF G) = H.project hE G :=
  Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun hp ↦ ⟨hp.1, mono hF h hp.1, hp.2⟩⟩

/-- A condition in the filter restricts to a member of the projected filter. -/
theorem restrict_mem_project (hG : IsGeneric (H.poset hX) G) (hE : E ∈ V) (h : E ⊆ X)
    (hp : p ∈ G) : restrict p E ∈ H.project hE G := by
  have hr := restriction hE (hG.subset hp)
  have hr' := mono hX h hr
  exact ⟨hr, hG.upward hp hr' (le_iff.mpr
    ⟨hG.subset hp, hr', fun _ h ↦ (mem_restrict.mp h).1⟩)⟩

/-- The total assignment of a projection is the restriction of the total assignment. -/
theorem total_project (hG : IsGeneric (H.poset hX) G) (hE : E ∈ V) (h : E ⊆ X) :
    total (project_generic hG hE h) = restrict (total hG) E := by
  ext z
  rw [mem_total, mem_restrict]
  constructor
  · rintro ⟨p, ⟨hp, hp'⟩, hz⟩
    obtain ⟨hs, hd⟩ := mem_poset.mp hp
    obtain ⟨i, j, rfl⟩ := (H.function hs).1 _ hz
    exact ⟨sub_total hG hp' hz, i, hd (mem_dom.mpr ⟨j, hz⟩), j, rfl⟩
  · rintro ⟨hz, i, hi, j, rfl⟩
    obtain ⟨p, hp, hz⟩ := mem_total.mp hz
    exact ⟨_, restrict_mem_project hG hE h hp, pair_mem_restrict.mpr ⟨hz, hi⟩⟩

end System

end TopologyByExample.Forcing.CapturePatterns
