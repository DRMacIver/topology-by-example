/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.ConnectedLongPlankJones
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.TychonoffCorkscrew

/-!
# The connected long-plank corkscrew

The level space is the closed long ray times the real unit interval, with the
upper-right corner removed. Its two closed edges are used in the double Jones
construction. A continuous map from the ordinal-plank corkscrew preserves both
ideal ends, transferring their indistinguishability by continuous real maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.ConnectedLongPlank

/-- The closed long ray times the real unit interval, with its upper-right corner removed. -/
abbrev Plank := ↥({(∞, (1 : unitInterval))}ᶜ : Set (OnePoint LongRay × unitInterval))

/-- Points in the finite-longitude part of the deleted plank. -/
def finitePoint (p : LongRay × unitInterval) : Plank := ⟨(p.1, p.2), by simp⟩

/-- The finite-longitude cylinder is continuously included in the plank. -/
theorem continuous_finitePoint : Continuous finitePoint :=
  ((continuous_coe.comp continuous_fst).prodMk continuous_snd).subtype_mk _

/-- The finite-longitude cylinder is dense in the deleted plank. -/
theorem denseRange_finitePoint : DenseRange finitePoint := by
  rw [DenseRange, Subtype.dense_iff, ← range_comp]
  have hd := (OnePoint.denseRange_coe (X := LongRay)).prodMap
    (Function.surjective_id.denseRange (α := unitInterval))
  intro p _
  exact hd p

instance : Nonempty Plank := ⟨finitePoint (⊥, 0)⟩

/-- The deleted long plank is connected. -/
instance : ConnectedSpace Plank := by
  let : PreconnectedSpace Plank := denseRange_finitePoint.preconnectedSpace continuous_finitePoint
  exact { toNonempty := inferInstance }

/-- The closed long ray is locally connected in its one-point compactification topology. -/
theorem locallyConnectedSpace_closedLongRay : LocallyConnectedSpace (OnePoint LongRay) := by
  let : LocallyConnectedSpace (WithTop LongRay) := locallyConnectedSpace_of_orderTopology
  exact ClosedLongRay.homeomorphWithTop.isOpenEmbedding.locallyConnectedSpace

/-- Deleting the corner leaves a locally connected open subspace of the product. -/
instance : LocallyConnectedSpace Plank := by
  let := locallyConnectedSpace_closedLongRay
  let : LocallyConnectedSpace unitInterval := locallyConnectedSpace_of_orderTopology
  exact isClosed_singleton.isOpen_compl.locallyConnectedSpace

/-- The top and right edges of the deleted long plank. -/
def gluing : DoubleJones.Data Plank where
  H := {p | p.val.2 = 1}
  K := {p | p.val.1 = ∞}
  closedH := isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)
  closedK := isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)
  disjoint := disjoint_left.mpr fun p hH hK ↦ p.property (Prod.ext hK hH)

/-- The double-ended corkscrew built from the connected deleted long plank. -/
abbrev Space := DoubleJones.Space gluing

/-- The top gluing edge is nonempty. -/
theorem nonempty_top : gluing.H.Nonempty := ⟨finitePoint (⊥, 1), rfl⟩

/-- The right gluing edge is nonempty. -/
theorem nonempty_right : gluing.K.Nonempty := ⟨⟨(∞, 0), by simp⟩, rfl⟩

instance : Nontrivial Space := ⟨⟨.neg, .pos, by intro h; cases h⟩⟩

/-- The connected levels and their nonempty seams make the entire corkscrew connected. -/
instance : ConnectedSpace Space := gluing.connectedSpace nonempty_top nonempty_right

/-- Local connectedness holds both at seams and at the two ideal ends. -/
instance : LocallyConnectedSpace Space :=
  gluing.locallyConnectedSpace nonempty_top nonempty_right

/-- The corkscrew is regular. -/
theorem regularSpace : RegularSpace Space := inferInstance

/-- The corkscrew is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- The closed ordinal ray maps to the block minima of the closed long ray. -/
def ordinalLongitude : OnePoint OmegaOne → OnePoint LongRay := OnePoint.map LongRay.ofOmegaOne

/-- The block-minimum map is continuous also at the added endpoints. -/
theorem continuous_ordinalLongitude : Continuous ordinalLongitude := by
  apply OnePoint.continuous_map LongRay.continuous_ofOmegaOne
  rw [coclosedCompact_eq_cocompact, coclosedCompact_eq_cocompact,
    cocompact_eq_atTop, cocompact_eq_atTop]
  apply tendsto_atTop_atTop.mpr
  intro b
  refine ⟨Order.succ (ofLex b).1, fun a ha ↦ ?_⟩
  exact (LongRay.lt_toLex_succ b).le.trans (LongRay.strictMono_ofOmegaOne.monotone ha)

/-- Only the ordinal endpoint maps to the long-ray endpoint. -/
theorem ordinalLongitude_eq_infty_iff (p : OnePoint OmegaOne) :
    ordinalLongitude p = ∞ ↔ p = ∞ := by
  cases p using OnePoint.rec <;> simp [ordinalLongitude]

/-- A convergent sequence of heights, with its limit at the top of the unit interval. -/
def ordinalHeight (p : OnePoint ℕ) : unitInterval :=
  ⟨1 - (FortSpaces.harmonicMap p).val, by
    cases p using OnePoint.rec with
    | infty => norm_num [FortSpaces.harmonicMap]
    | coe n =>
      change 0 ≤ 1 - 1 / ((n : ℝ) + 1) ∧ 1 - 1 / ((n : ℝ) + 1) ≤ 1
      have h : 1 / ((n : ℝ) + 1) ≤ 1 :=
        (div_le_one (by positivity)).mpr (le_add_of_nonneg_left (Nat.cast_nonneg n))
      exact ⟨sub_nonneg.mpr h, sub_le_self _ (by positivity)⟩⟩

/-- The height map is continuous on the one-point compactification of the naturals. -/
theorem continuous_ordinalHeight : Continuous ordinalHeight :=
  (continuous_const.sub (continuous_subtypeVal.comp FortSpaces.continuous_harmonicMap)).subtype_mk _

/-- Only the limit of the convergent height sequence is the top endpoint. -/
theorem ordinalHeight_eq_one_iff (p : OnePoint ℕ) : ordinalHeight p = 1 ↔ p = ∞ := by
  cases p using OnePoint.rec with
  | infty => simp [ordinalHeight, FortSpaces.harmonicMap]
  | coe n =>
    constructor
    · intro h
      have he := congrArg Subtype.val h
      change 1 - 1 / ((n : ℝ) + 1) = 1 at he
      have hp : 0 < 1 / ((n : ℝ) + 1) := by positivity
      linarith
    · intro h
      exact (coe_ne_infty n h).elim

/-- The classical deleted ordinal plank maps into the connected deleted long plank. -/
def ordinalPlankMap (p : DeletedTychonoffPlank) : Plank :=
  ⟨(ordinalLongitude p.val.1, ordinalHeight p.val.2), by
    intro h
    exact p.property (Prod.ext
      ((ordinalLongitude_eq_infty_iff _).mp (congrArg Prod.fst h))
      ((ordinalHeight_eq_one_iff _).mp (congrArg Prod.snd h)))⟩

/-- The level map from the classical deleted plank is continuous. -/
theorem continuous_ordinalPlankMap : Continuous ordinalPlankMap :=
  ((continuous_ordinalLongitude.comp (continuous_fst.comp continuous_subtypeVal)).prodMk
    (continuous_ordinalHeight.comp (continuous_snd.comp continuous_subtypeVal))).subtype_mk _

/-- The level map exactly preserves the top gluing locus. -/
theorem preimage_top : ordinalPlankMap ⁻¹' gluing.H = TychonoffCorkscrew.gluing.H := by
  ext p
  exact ordinalHeight_eq_one_iff p.val.2

/-- The level map exactly preserves the right gluing locus. -/
theorem preimage_right : ordinalPlankMap ⁻¹' gluing.K = TychonoffCorkscrew.gluing.K := by
  ext p
  exact ordinalLongitude_eq_infty_iff p.val.1

/-- The map of corkscrews induced by the concrete ordinal-plank map. -/
def fromOrdinal : TychonoffCorkscrew.Space → Space :=
  TychonoffCorkscrew.gluing.map gluing ordinalPlankMap

/-- The map of corkscrews is continuous and fixes the two ideal ends. -/
theorem continuous_fromOrdinal : Continuous fromOrdinal :=
  TychonoffCorkscrew.gluing.continuous_map gluing continuous_ordinalPlankMap
    preimage_top preimage_right

/-- Every continuous metric-valued map takes the same value at the two ideal ends. -/
theorem ideal_values_eq {M : Type*} [MetricSpace M] {f : Space → M} (hf : Continuous f) :
    f .neg = f .pos :=
  TychonoffCorkscrew.ideal_values_eq (hf.comp continuous_fromOrdinal)

/-- The two ideal ends cannot be separated by a continuous real-valued function. -/
theorem not_functionallyHausdorffSpace : ¬FunctionallyHausdorffSpace Space := by
  intro h
  obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp h .neg .pos (by intro h; cases h)
  exact hf (ideal_values_eq f.continuous)

/-- A Hausdorff completely regular space would separate the two ideal ends by a real map. -/
theorem not_completelyRegularSpace : ¬CompletelyRegularSpace Space := by
  intro h
  let := h
  exact not_functionallyHausdorffSpace inferInstance

end TopologyByExample.ConnectedLongPlank
