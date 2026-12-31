/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartDiagonal.Projective
public import TopologyByExample.Theorems.ChartDimension.LocalPieces
public import TopologyByExample.Theorems.ChartDimension.Glue
public import TopologyByExample.Theorems.ChartDimension.Euclidean
import all TopologyByExample.Spaces.ChartDiagonal.Projective

/-!
# Four zero-dimensional pieces suffice for the twisted ray manifold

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

/-- The complement of the chart over stage k. -/
def rest (k : Stage) := {p : Space h | (observe h k p).1.2 = 1}

theorem rest_closed (k : Stage) : IsClosed (rest h k) :=
  isClosed_eq ((closure_test h).1 k).fst.snd continuous_const

theorem second : LocallySecondCountableSpace (Space h) := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨V, hV, hx, ⟨e⟩⟩ := chart h x
  exact ⟨V, hV.mem_nhds hx, e.isEmbedding.secondCountableTopology⟩

/-- Each point in the complement has a neighbourhood meeting only
countably many abscissae. -/
theorem locally (k : Stage) :
    LocallyCountable (fun p : rest h k ↦ (observe h k p.val).1.1.1) := by
  let _ := (seed h).space
  let A := family h
  let b := A.bundle rfl
  let _ := b.space
  intro x
  let q : Total Point := x.val
  obtain ⟨j, hj⟩ := b.cover q.base
  let V : Set (Space h) := b.over j
  have hv : IsOpen V := b.open_over rfl j
  refine ⟨Subtype.val ⁻¹' V, (hv.preimage continuous_subtypeVal).mem_nhds
    (show x.val ∈ V from hj), (early_countable h j).mono ?_⟩
  rintro _ ⟨p, hp, rfl⟩
  let z : Total Point := p.val
  have hm : z.base ∈ ((seed h).row j).domain := hp
  rw [((seed h).entry j).domain] at hm
  refine hm.resolve_left fun hy ↦ ?_
  have hx : z.base ∈ ((seed h).row k).domain := by
    rw [((seed h).entry k).domain]
    exact Or.inl hy
  exact (show (observe h k p.val).1.2 < 1 from hx).ne p.property

/-- Any subspace of a single chart admits a cover by four
zero-dimensional pieces. -/
theorem in_chart {T : Type} [TopologicalSpace T] {f : T → Space h}
    (hf : IsEmbedding f) (j : Stage)
    (hm : ∀ t, (show Total Point from f t).base ∈ ((seed h).row j).domain) :
    Pieces T 4 := by
  let _ := (seed h).space
  let A := family h
  let b := A.bundle rfl
  let _ := b.space
  let g (t : T) : b.over j := ⟨f t, hm t⟩
  have hg : IsEmbedding g := IsEmbedding.subtypeVal.of_comp_iff.mp hf
  exact euclidean_pieces ((A.euclidean rfl rfl j).isEmbedding.comp hg)

end Ray

/-- The chart complement and the chart can each be covered by
four zero-dimensional pieces. -/
theorem four_pieces : Pieces (Space h) 4 := by
  have := perfect h
  have := hausdorff h
  have := Ray.second h
  let k := (seed h).rank 0
  have hc := Ray.rest_closed h k
  apply Pieces.join hc hc.isGδ
  · have : LocallySecondCountableSpace (Ray.rest h k) :=
      LocallySecondCountableSpace.of_embedding IsEmbedding.subtypeVal
    apply (Ray.locally h k).of_fibres
      (((closure_test h).1 k).fst.fst.fst.comp continuous_subtypeVal)
    intro a
    apply Ray.in_chart h (IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal) ((seed h).rank a)
    intro t
    rw [((seed h).entry _).domain]
    exact Or.inr (le_of_eq (congrArg (seed h).rank t.property))
  · apply Ray.in_chart h IsEmbedding.subtypeVal k
    intro p
    by_contra hn
    apply p.property
    exact (((seed h).row k).bound _).antisymm (le_of_not_gt hn)

end

end TopologyByExample.ChartDiagonal
