/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Preserve.Product
public import TopologyByExample.Forcing.Capture.Mixed.TraceStep.Successor

/-!
# Recovering both generic filters at a tagged successor

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages CaptureLift

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q : ForcingPoset M.carrier} {R : ForcedPosetData M P} {G J H : Set ZFSet.{u}}
  {A B C D E F I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}
  {t₀ : Presented R i}

/-- Recover the last coordinate of a tagged generic through the
associated filter of actual pairs. -/
def secondFilter (t : Presented R i) (J : Set ZFSet.{u}) :=
  {y | ∃ p ∈ part P J, ∃ σ, ZFSet.pair p σ ∈ t.dense.image J ∧ val (part P J) σ = y}

/-- The ordinary filter of pairs represents the same extension. -/
theorem pairs_generic (t : Presented R i) (hj : IsGeneric t.poset J) :
    IsGeneric (twoStepPoset M P R) (t.dense.image J) :=
  sat_generic.mp (t.dense.image_generic hj)

/-- The generic on the first factor is the intersection with the earlier order. -/
theorem first_filter (t : Presented R i) (hj : IsGeneric t.poset J) :
    (twoStepFstEmbedding M P R).preimage (t.dense.image J) = part P J := by
  ext p
  change p ∈ P.P ∧ apply _ p ∈ t.dense.image J ↔ p ∈ P.P ∧ p ∈ J
  refine and_congr_right fun hp ↦ ?_
  rw [← first_eq R hp, ← t.read_old hp]
  exact ⟨fun h ↦ by rw [← t.dense.inverse_image hj]; exact ⟨t.old hp, h⟩,
    t.dense.mem_image hj⟩

/-- The second filter is generic over the first extension. -/
theorem second_generic (t : Presented R i) (hj : IsGeneric t.poset J)
    (hg : IsGeneric P (part P J)) : IsGeneric (R.eval hg) (secondFilter t J) := by
  have h := twoStep_generic_split M P R (pairs_generic t hj)
  dsimp only at h
  rw [first_filter t hj] at h
  exact h.choose_spec

/-- Membership in the filter of pairs is a coordinatewise test. -/
theorem active (t : Presented R i) (hj : IsGeneric t.poset J)
    (hg : IsGeneric P (part P J)) (hp : ZFSet.pair p σ ∈ twoStepP M P R) :
    ZFSet.pair p σ ∈ t.dense.image J ↔ p ∈ part P J ∧ val (part P J) σ ∈ secondFilter t J := by
  have h := pairs_generic t hj
  constructor
  · intro hh
    have hpg : p ∈ part P J := by
      rw [← first_filter t hj]
      have ha := (mem_twoStepP.mp hp).1
      refine ⟨ha, ?_⟩
      rw [← first_eq R ha]
      exact h.upward hh (pair_one_mem_twoStepP ha) (below_first hp)
    exact ⟨hpg, _, hpg, _, hh, rfl⟩
  rintro ⟨hpg, a, ha, τ, hτ, he⟩
  have hv := eval_mem hg hpg hp
  obtain ⟨u, hu, hua, hl⟩ := CaptureLift.compare hg ha (h.subset hτ) hpg hp
    (by rw [he]; exact .refl hv)
  have htag : ZFSet.pair i (ZFSet.pair a τ) ∈ J := by
    rw [← t.dense.inverse_image hj]
    exact ⟨t.tag (h.subset hτ), by rw [t.read_new (h.subset hτ)]; exact hτ⟩
  have hu' := pair_in_image t hj htag (mem_part.mp hu).2 (h.subset hτ) hua
  exact h.upward hu' hp hl

/-- The same test for the tagged representative. -/
theorem active_tag (t : Presented R i) (hj : IsGeneric t.poset J)
    (hg : IsGeneric P (part P J)) (hp : ZFSet.pair p σ ∈ twoStepP M P R) :
    ZFSet.pair i (ZFSet.pair p σ) ∈ J ↔
      p ∈ part P J ∧ val (part P J) σ ∈ secondFilter t J := by
  rw [← active t hj hg hp]
  constructor
  · intro h
    have hu := t.dense.mem_image hj h
    rwa [t.read_new hp] at hu
  intro h
  rw [← t.dense.inverse_image hj]
  exact ⟨t.tag hp, by rw [t.read_new hp]; exact h⟩

end TopologyByExample.Forcing.CaptureMixed
