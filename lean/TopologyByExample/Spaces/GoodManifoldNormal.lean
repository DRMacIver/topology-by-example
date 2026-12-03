/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldOrigins
public import TopologyByExample.Spaces.GoodManifoldFibreControl
public import TopologyByExample.Spaces.GoodManifoldStripTail
public import TopologyByExample.Spaces.GoodManifoldStripNormal
public import TopologyByExample.Spaces.GoodManifoldNormalSupport

/-!
# Normality from the controlled surface construction

The actual stage charts, closed origin copies, compact fibre tails, continuous
blowdown and central-vertical convergence imply normality. Every disjoint closed
pair has a member meeting only boundedly many fibres. The strip-tail theorem
places it in the interior of a closed normal neighbourhood, formed from a
bounded cut and a lower strip band. No manifold existence is asserted without
construction of all the supplied data.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

variable {G : ClubGuessingStarSequence} {S : StationaryLevels}

/-- The concrete topological controls retained by the completed stage construction. -/
structure SurfaceControl (D : StageData) (P : OriginProfile G S) : Prop
    extends OriginStageData D P where
  /-- The original strip remains open with its usual topology. -/
  stripEmbedding : @IsOpenEmbedding Strip D.Space inferInstance inferInstance stripPoint
  /-- Collapsing each inserted fibre to its top-edge point is continuous. -/
  blowdownContinuous : @Continuous D.Space (LongRay × Ioc (0 : ℝ) 1)
    inferInstance inferInstance blowdown
  /-- Approaching height one on the central vertical converges to the inserted origin. -/
  verticalLimit : ∀ a : PositiveIndex,
    Tendsto (fun r : Ioo (0 : ℝ) 1 ↦ (stripPoint (positiveCut a, r) : D.Space)) atTop
      (@nhds D.Space inferInstance (origin a))
  /-- Every fixed compact portion of the selected old fibres eventually lies near the new origin. -/
  compactTail : ∀ (a : LimitStage) (K : Set Fibre), IsCompact K →
    ∀ U ∈ @nhds D.Space inferInstance (origin (positiveLimit G a)), ∃ k : ℕ, ∀ j ≥ k,
      S.level ((G.ladder a).point (j + 1)) + 1 = S.level a →
        (fun t : Fibre ↦ (fibrePoint (positiveLadder G a j) t : D.Space)) '' K ⊆ U

namespace SurfaceControl

variable {D : StageData} {P : OriginProfile G S} (H : SurfaceControl D P)

include H

/-- The controlled fibres satisfy the abstract club-guessing interface. -/
def fibreControl : FibreControl P D.Space where
  point := fibrePoint
  continuousOrigin := H.toOriginStageData.continuous_originMap
  compactTail := H.compactTail

/-- The longitude is continuous in the constructed surface. -/
theorem continuous_longitude : @Continuous D.Space LongRay inferInstance inferInstance longitude :=
  H.blowdownContinuous.fst

/-- The height is continuous in the constructed surface. -/
theorem continuous_height : @Continuous D.Space ℝ inferInstance inferInstance height :=
  continuous_subtypeVal.comp H.blowdownContinuous.snd

/-- A closed longitude cut is a closed normal subspace of a plane stage. -/
theorem normalSpace_longitude_cut (b : Index) :
    NormalSpace {p : D.Space // longitude p ≤ cut b} := by
  let A : Set D.Space := {p | longitude p ≤ cut b}
  have hA : IsClosed A := isClosed_le H.continuous_longitude continuous_const
  have hAr : A ⊆ range (D.unionData.inclusion b) := by
    intro p hp
    exact ⟨⟨p, longitude_le_subset_stage b hp⟩, rfl⟩
  let : NormalSpace (D.Stage b) := (D.planeChart b).isClosedEmbedding.normalSpace
  let : NormalSpace (D.unionData.inclusion b ⁻¹' A) :=
    (hA.preimage (D.unionData.continuous_inclusion b)).isClosedEmbedding_subtypeVal.normalSpace
  let e := (D.unionData.isOpenEmbedding_inclusion b).isEmbedding.homeomorphOfSubsetRange hAr
  exact e.symm.isClosedEmbedding.normalSpace

/-- A closed band below height one is a closed normal part of the original strip. -/
theorem normalSpace_lower_band (c : ℝ) (hc : c < 1) :
    NormalSpace {p : D.Space // height p ≤ c} := by
  let A : Set D.Space := {p | height p ≤ c}
  have hAr : A ⊆ range (stripPoint : Strip → D.Space) := fun p hp ↦
    (height_lt_one_iff p).1 (hp.trans_lt hc)
  exact (Homeomorph.normalSpace_iff
    (H.stripEmbedding.isEmbedding.homeomorphOfSubsetRange hAr)).1 (normalSpace_strip_lower_band c)

/-- A closed set meeting only boundedly many fibres has a uniform height bound outside
another bounded longitude cut. -/
theorem closed_subset_cut_union_band {C : Set D.Space} (hC : IsClosed C)
    {b : Index} (hb : H.fibreControl.fibreIndices C ⊆ Iio b) :
    ∃ d : Index, ∃ c : ℝ, 0 < c ∧ c < 1 ∧
      C ⊆ {p | longitude p ≤ cut d} ∪ {p | height p ≤ c} := by
  have hCs : IsClosed ((stripPoint : Strip → D.Space) ⁻¹' C) :=
    hC.preimage H.stripEmbedding.continuous
  let : Nonempty (Ioo (0 : ℝ) 1) := ⟨⟨1 / 2, by constructor <;> norm_num⟩⟩
  have havoid : ∃ b : Index, ∀ a : PositiveIndex, b < a.val →
      ∃ c : ℝ, c < 1 ∧ ∀ r : Ioo (0 : ℝ) 1, c < (r : ℝ) →
        (positiveCut a, r) ∉ (stripPoint : Strip → D.Space) ⁻¹' C := by
    refine ⟨b, ?_⟩
    intro a hba
    have haC : (origin a : D.Space) ∉ C := by
      intro ha
      exact (not_lt_of_ge hba.le) (hb ⟨a.property, icoZero, ha⟩)
    obtain ⟨r, hr⟩ := eventually_atTop.1
      ((H.verticalLimit a) (hC.isOpen_compl.mem_nhds haC))
    exact ⟨r.val, r.property.2, fun t ht ↦ hr t (show r ≤ t from ht.le)⟩
  obtain ⟨d, c, hc0, hc1, htail⟩ := strip_tail_bound hCs havoid
  refine ⟨max d b, c, hc0, hc1, ?_⟩
  intro p hp
  cases p with
  | inl p =>
    rcases htail p hp with h | h
    · exact Or.inl (h.trans (strictMono_cut.monotone (le_max_left d b)))
    · exact Or.inr h
  | inr p =>
    have hpI : p.1.val ∈ H.fibreControl.fibreIndices C := ⟨p.1.property, p.2, hp⟩
    exact Or.inl (strictMono_cut.monotone ((hb hpI).le.trans (le_max_right d b)))

/-- Such a closed set has a closed normal neighbourhood. -/
theorem exists_closed_normal_neighbourhood {C : Set D.Space} (hC : IsClosed C)
    (hb : ∃ b : Index, H.fibreControl.fibreIndices C ⊆ Iio b) :
    ∃ A : Set D.Space, IsClosed A ∧ NormalSpace A ∧ C ⊆ interior A := by
  obtain ⟨b, hb⟩ := hb
  obtain ⟨d, c, _, hc1, hCD⟩ := H.closed_subset_cut_union_band hC hb
  let e : ℝ := (c + 1) / 2
  have hce : c < e := by dsimp [e]; linarith
  have he1 : e < 1 := by dsimp [e]; linarith
  let A : Set D.Space := {p | longitude p ≤ cut (next d)}
  let B : Set D.Space := {p | height p ≤ e}
  have hA : IsClosed A := isClosed_le H.continuous_longitude continuous_const
  have hB : IsClosed B := isClosed_le H.continuous_height continuous_const
  let : NormalSpace A := H.normalSpace_longitude_cut (next d)
  let : NormalSpace B := H.normalSpace_lower_band e he1
  refine ⟨A ∪ B, hA.union hB, normalSpace_closed_union hA hB, ?_⟩
  intro p hp
  apply subset_interior_union
  rcases hCD hp with hpA | hpB
  · apply Or.inl
    have hopen : IsOpen {q : D.Space | longitude q < cut (next d)} :=
      isOpen_lt H.continuous_longitude continuous_const
    have hsub : {q : D.Space | longitude q < cut (next d)} ⊆ A := by
      intro q hq
      exact (show longitude q < cut (next d) from hq).le
    exact interior_maximal hsub hopen
      (hpA.trans_lt (strictMono_cut (lt_next d)))
  · apply Or.inr
    have hopen : IsOpen {q : D.Space | height q < e} :=
      isOpen_lt H.continuous_height continuous_const
    have hsub : {q : D.Space | height q < e} ⊆ B := by
      intro q hq
      exact (show height q < e from hq).le
    exact interior_maximal hsub hopen (hpB.trans_lt hce)

/-- All the constructed controls together imply normality of the coherent surface. -/
theorem normalSpace : NormalSpace D.Space := by
  apply normalSpace_of_closed_normal_neighbourhoods
  intro C E hC hE hCE
  rcases H.fibreControl.bounded_fibres_of_disjoint_closed hC hE hCE with h | h
  · exact Or.inl (H.exists_closed_normal_neighbourhood hC h)
  · exact Or.inr (H.exists_closed_normal_neighbourhood hE h)

end SurfaceControl

end TopologyByExample.GoodManifold
