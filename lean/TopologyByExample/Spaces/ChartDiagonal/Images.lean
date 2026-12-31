/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartDiagonal.Paths
public import TopologyByExample.Theorems.ChartDimension.Observations
public import TopologyByExample.Theorems.ChartDimension.Glue
public import TopologyByExample.Theorems.ChartDimension.Euclidean
import all TopologyByExample.Spaces.ChartDiagonal.Fibres

/-!
# The covering dimension of the twisted ray manifold is at most three

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ChartDiagonal

noncomputable section

open NormalSurface SpecialAronszajn ChartDimension
open scoped Cardinal

variable (h : (𝔠 : Cardinal.{0}) = ℵ₁)

namespace Ray

variable (k : Stage)

/-- The image of the observation off the chart is a subspace of a line. -/
def endLine : Set (range (observe h k)) := {z | z.val.1.2 = 1}

theorem endLine_one : CoveringDimLe (endLine h k) 1 := by
  let f (z : endLine h k) := z.val.val.1.1.1
  let g (x : ℝ) := (((x, (1 : ℝ)), (1 : ℝ)), (0 : ℝ))
  have hf : Continuous f := continuous_subtypeVal.subtypeVal.fst.fst.fst
  have hg : Continuous g :=
    ((continuous_id.prodMk continuous_const).prodMk continuous_const).prodMk continuous_const
  have he : g ∘ f = (fun z : endLine h k ↦ z.val.val) := by
    funext z
    obtain ⟨p, hp⟩ := z.val.property
    have h₀ : (observe h k p).1.2 = 1 := hp.symm ▸ (show z.val.val.1.2 = 1 from z.property)
    let q : Total Point := p
    have hn : q.base ∉ ((seed h).row k).domain :=
      fun hm ↦ (show (observe h k p).1.2 < 1 from hm).ne h₀
    rw [((seed h).entry k).domain] at hn
    have hl := late h k p (le_of_not_gt fun a ↦ hn (Or.inl a))
      (lt_of_not_ge fun a ↦ hn (Or.inr a))
    change g z.val.val.1.1.1 = z.val.val
    rw [← hp, hl]
    rfl
  have hem : IsEmbedding f :=
    IsEmbedding.of_comp hf hg (he.symm ▸ IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal)
  exact (euclidean ((Homeomorph.funUnique (Fin 1) ℝ).symm.isEmbedding.comp hem)).1

/-- Taking the original preimage point embeds the rest of the image
back into a single chart. -/
theorem interior_three : CoveringDimLe ↥(endLine h k)ᶜ 3 := by
  let _ := (seed h).space
  let A := family h
  let b := A.bundle rfl
  let _ := b.space
  let U : Set (Space h) := b.over k
  let T := (endLine h k)ᶜ
  choose g hg using fun z : T ↦ z.val.property
  have hu (y : T) : g y ∈ U := by
    by_contra hn
    apply y.property
    change y.val.val.1.2 = 1
    rw [← hg y]
    exact congrArg (fun z ↦ z.1.2) (projection_late (g := A.g k)
      (p := (show Total Point from g y)) (f := (seed h).row k) hn)
  have hd (x : Space h) (hx : x ∈ U) (B : Set (Space h))
      (hc : observe h k x ∈ closure (observe h k '' B)) : x ∈ closure B :=
    projection_early (A.embedding rfl rfl k) hx hc
  have he : IsEmbedding (observe h k ∘ g) := by
    rw [show observe h k ∘ g = (fun z : T ↦ z.val.val) from funext hg]
    exact IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  have hl := CoveringDimLe.lift ((closure_test h).1 k) hd hu he
  exact (euclidean ((A.euclidean rfl rfl k).isEmbedding.comp hl)).1

theorem image_three : CoveringDimLe (range (observe h k)) 3 := by
  have hc : IsClosed (endLine h k) := isClosed_eq continuous_subtypeVal.fst.snd continuous_const
  exact dimension_union hc hc.isGδ ((endLine_one h k).mono (by decide)) (interior_three h k)

end Ray

theorem dimension_three : CoveringDimLe (Space h) 3 := by
  have : Nonempty Stage := ⟨(seed h).rank 0⟩
  refine CoveringDimLe.of_observations (l := atTop) (closure_test h).1
    (fun B hb ↦ ?_) (Eventually.of_forall (Ray.image_three h))
  obtain ⟨i, hi⟩ := (closure_test h).2 B
  exact (eventually_ge_atTop i).mono fun j hj ↦ hb.closure_eq.symm.trans (hi j hj)

end

end TopologyByExample.ChartDiagonal
