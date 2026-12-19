/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionBounds
import TopologyByExample.ForbiddenTriples.Games
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.ContinuumExtent
import TopologyByExample.Theorems.HighLeverageImplications
import all TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Theorems.Refinements

/-!
# Further restrictions under CH

Under CH the absence of a closed discrete subset of cardinality continuum
implies countable extent. This gives six further implications for the projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.IndependentProjection

open Topology TopologicalSpace

/-- The unconditional restrictions together with six consequences of countable
extent when the continuum-sized closed discrete subset is absent. -/
@[expose] def CHRestrictions (p : Fin 32 → Prop) : Prop :=
  Restrictions p ∧ (¬ p 15 →
    (p 6 → p 5 ∧ p 25) ∧
    (p 4 → p 26 → p 0) ∧
    (p 4 → p 9 → p 0) ∧
    (p 6 → p 9 → p 0) ∧
    (p 4 → p 5 → p 25))

variable {X : Type} [TopologicalSpace X]

-- In the D-space case we cannot assume closed points. Use Lindelöfness to
-- count the members of the discrete family directly.
open Set in
private theorem collectionwise_of_lindelof [NormalSpace X] [LindelofSpace X] :
    CollectionwiseNormalSpace X where
  expand S hc hd := by
    have h := hd
    choose U ho hu hd' using h
    obtain ⟨t, ht, hcov⟩ := LindelofSpace.elim_nhds_subcover U fun x ↦ (ho x).mem_nhds (hu x)
    let meets (x : X) := {s : S | (U x ∩ s.val).Nonempty}
    have hm (x : X) : (meets x).Countable :=
      (show (meets x).Subsingleton from fun i hi j hj ↦ hd' x i j hi hj).countable
    have hs : S.Countable := by
      apply (((ht.biUnion fun x _ ↦ hm x).image Subtype.val).insert ∅).mono
      intro s h
      rcases s.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
      · exact Or.inl rfl
      obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ x : x ∈ ⋃ y ∈ t, U y)
      exact Or.inr ⟨⟨s, h⟩, mem_iUnion₂.mpr ⟨y, hy, x, hxy, hx⟩, rfl⟩
    have := hs.to_subtype
    exact expand_countable (fun s : S ↦ s.val) (fun s ↦ hc _ s.property) hd

private theorem collectionwise_of_extent
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (Filter.principal s))
    (_ : ClosedRetracts X) (_ : NormalSpace X) : CollectionwiseNormalSpace X := by
  have := t1_of_closedRetracts (X := X)
  exact collectionwiseNormal_of_countableExtent he ⟨inferInstance, inferInstance⟩

/-- Under the continuum hypothesis, every space satisfies the extra implications. -/
theorem chRestrictions (hc : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (X : Type) [TopologicalSpace X] : CHRestrictions (property X) := by
  refine ⟨restrictions X, fun h ↦ ?_⟩
  have he := Classical.byContradiction
    (mt (closedDiscreteContinuum_of_not_countableExtent_of_ch (X := X) hc) h)
  have lindelof (hd : VanDouwenDSpace X) : LindelofSpace X :=
    Classical.byContradiction (ForbiddenTriples.k5_1 X he hd)
  refine ⟨fun d ↦ ?_, fun r cn ↦ ?_, fun r sh ↦ ?_, fun d sh ↦ ?_, fun r m ↦ ?_⟩
  · have := lindelof d
    have := para_of_lindelof (X := X)
    exact ⟨meta_of_para, WeaklyLindelofSpace.of_lindelof⟩
  · exact collectionwise_of_extent he r (@CompletelyNormalSpace.toNormalSpace X _ cn)
  · exact collectionwise_of_extent he r (@normal_of_shrinking X _ sh)
  · exact @collectionwise_of_lindelof X _ (@normal_of_shrinking X _ sh) (lindelof d)
  · have := @HighLeverage.countableExtent_t1_metaLindelof_implies_lindelof X _
      (@t1_of_closedRetracts X _ r) m he
    exact WeaklyLindelofSpace.of_lindelof

end TopologyByExample.IndependentProjection
