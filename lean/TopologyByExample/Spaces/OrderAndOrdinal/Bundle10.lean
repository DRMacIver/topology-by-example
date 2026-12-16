/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.Order.OrderClosed
public import TopologyByExample.Spaces.General.Bundle23
public import TopologyByExample.Spaces.GroupsAndActions.Bundle06
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle01
public import TopologyByExample.Spaces.Polish.Bundle02
public import TopologyByExample.Spaces.SetTheoretic.Bundle02
public import TopologyByExample.Spaces.SetTheoretic.Bundle05
public import TopologyByExample.Spaces.SetTheoretic.Bundle07
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Compactness.Bundle05
public import TopologyByExample.Theorems.Connectedness.Bundle05
public import TopologyByExample.Theorems.Connectedness.Bundle07
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle01
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle05
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle02
public import TopologyByExample.Theorems.SetTheoretic.Bundle04

/-!
# `TopologyByExample.Spaces.OrderAndOrdinal.Bundle10`

Consolidated from 8 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CombCylinderFixedPoint
section _Consolidated_001

/-!
# Fixed points on the comb cylinder and the rigid compact comb attachment

We approximate the identity on the comb by maps from the entire square into the comb.
Collapse the tail of the teeth onto the limit tooth. Around each remaining tooth, first
lower the image to the base, then move it along the base and finally raise it on the
new tooth. Taking the product with the identity on the interval gives approximate
retractions from the cube. Brouwer's theorem and compactness give a fixed point on the
comb cylinder, the product of the comb and the unit interval, and the rigid attachment
theorem carries this to the rigid compact comb attachment.

## Main results

* `TopologyByExample.CombSpace.combCylinder_fixedPointProperty`: every continuous self-map of
  the comb times the unit interval has a fixed point.
* `TopologyByExample.Spaces.RigidCompactCombAttachment.fixedPointProperty`: the rigid compact
  comb attachment has the fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.CombSpace

/-- The square map will be `(x, y) ↦ (u x, v x * y)`. Its horizontal error is small, and
it preserves heights on the tail and on a specified finite set of other teeth. -/
private theorem flatten {ε : ℝ} (hε : 0 < ε) {s : Set ℝ} (hs : s.Finite)
    (ht : s ⊆ teeth ∩ Ioi (ε / 4)) :
    ∃ u v : ℝ → ℝ, Continuous u ∧ Continuous v ∧
      ∀ x ∈ Icc (0 : ℝ) 1, u x ∈ Icc (0 : ℝ) 1 ∧ v x ∈ Icc (0 : ℝ) 1 ∧
        |u x - x| < ε ∧ (v x = 0 ∨ u x ∈ teeth) ∧ (x ≤ ε / 4 ∨ x ∈ s → v x = 1) := by
  induction s, hs using Set.Finite.induction_on with
  | empty =>
    -- All teeth up to ε / 4 slide to the limit tooth without losing height.
    -- The next two strips lower the height to zero and restore the horizontal coordinate.
    let D (x : ℝ) := 4 * x / ε
    refine ⟨fun x ↦ min x (max 0 (D x - 2)), fun x ↦ max 0 (min 1 (2 - D x)),
      by unfold D; fun_prop, by unfold D; fun_prop, ?_⟩
    intro x hx
    have hsmall : x ≤ ε / 4 → D x ≤ 1 := fun h ↦ (div_le_iff₀ hε).2 (by linarith)
    have hlarge : ε ≤ x → 4 ≤ D x := fun h ↦ (le_div_iff₀ hε).2 (by linarith)
    simp only [mem_Icc, abs_lt, notMem_empty, or_false] at hx ⊢
    have := zero_mem_teeth
    grind
  | @insert t s hts hs ih =>
    obtain ⟨u, v, hu, hv, h⟩ := ih ((subset_insert t s).trans ht)
    obtain ⟨htm, hta⟩ := ht (mem_insert t s)
    obtain ⟨ht0, ht1⟩ := teeth_subset_Icc htm
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp
      (hs.isClosed.isOpen_compl.inter isOpen_Ioi) t ⟨hts, hta⟩
    let δ := min r ε
    have hd : 0 < δ := lt_min hr hε
    -- Work in a small interval about t that misses the teeth already treated.
    -- In normalized distance D ≥ 3 the old map is unchanged. Moving inwards,
    -- D = 3 to 2 lowers the height to zero, D = 2 to 1 clamps the abscissa to t,
    -- and D = 1 to 0 raises the height on the new tooth.
    let D (x : ℝ) := 3 * |x - t| / δ
    let w (x : ℝ) := max 0 (D x - 1)
    refine ⟨fun x ↦ max (t - w x) (min (t + w x) (u x)),
      fun x ↦ max (1 - D x) (min (v x) (max 0 (D x - 2))),
      by unfold w D; fun_prop, by unfold D; fun_prop, ?_⟩
    intro x hx
    obtain ⟨hu', hv', he, htooth, hfix⟩ := h x hx
    have hD : 0 ≤ D x := by unfold D; positivity
    have hcenter : x = t → D x = 0 := by rintro rfl; simp [D]
    have hnear : D x < 3 → |x - t| < ε ∧ ¬ (x ≤ ε / 4 ∨ x ∈ s) := by
      intro hlt
      have hdist : |x - t| < δ := by linarith [(div_lt_iff₀ hd).1 hlt]
      obtain ⟨hxs, hx'⟩ := hball (show x ∈ Metric.ball t r by
        rw [Metric.mem_ball, Real.dist_eq]
        exact hdist.trans_le (min_le_left _ _))
      exact ⟨hdist.trans_le (min_le_right _ _), not_or.mpr ⟨not_le.mpr hx', hxs⟩⟩
    simp only [mem_Icc, abs_lt, mem_insert_iff, w] at hx hu' hv' he hnear ⊢
    by_cases hfar : 3 ≤ D x
    · grind
    · specialize hnear (not_le.mp hfar)
      grind

private theorem finite_large_teeth {ε : ℝ} (hε : 0 < ε) :
    (teeth ∩ Ioi (ε / 4)).Finite := by
  obtain ⟨N, hN⟩ := eventually_atTop.1
    (tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds
      (show (0 : ℝ) < ε / 4 by positivity)))
  apply ((finite_Iio N).image (fun n : ℕ ↦ 1 / ((n : ℝ) + 1))).subset
  rintro x ⟨hx, hlarge⟩
  rcases hx with rfl | ⟨n, rfl⟩
  · exact absurd (show ε / 4 < 0 from hlarge) (by linarith)
  · exact ⟨n, lt_of_not_ge (fun hn ↦ (not_lt_of_ge (hN n hn).le) hlarge), rfl⟩

private abbrev Cylinder := CombSpace × unitInterval
private abbrev Cube := Fin 3 → unitInterval

private theorem bounds (p : CombSpace) :
    p.val.1 ∈ Icc (0 : ℝ) 1 ∧ p.val.2 ∈ Icc (0 : ℝ) 1 := by
  rcases p.property with ⟨hx, hy⟩ | ⟨hx, hy⟩
  · exact ⟨hx, (mem_singleton_iff.mp hy).symm ▸ left_mem_Icc.mpr zero_le_one⟩
  · exact ⟨teeth_subset_Icc hx, hy⟩

private def embed (p : Cylinder) : Cube :=
  ![⟨p.1.val.1, (bounds p.1).1⟩, ⟨p.1.val.2, (bounds p.1).2⟩, p.2]

private theorem continuous_embed : Continuous embed := by
  apply continuous_pi
  intro i
  fin_cases i
  · exact ((continuous_fst.comp continuous_subtypeVal).comp continuous_fst).subtype_mk _
  · exact ((continuous_snd.comp continuous_subtypeVal).comp continuous_fst).subtype_mk _
  · exact continuous_snd

private theorem approximate {ε : ℝ} (hε : 0 < ε) :
    ∃ r : Cube → Cylinder, Continuous r ∧ ∀ p, dist (r (embed p)) p < ε := by
  obtain ⟨u, v, hu, hv, h⟩ := flatten hε (finite_large_teeth hε) Subset.rfl
  have hmem (x y : unitInterval) : (u x, v x * y.val) ∈ comb := by
    obtain ⟨hx, hvx, _, ht, _⟩ := h x x.property
    rcases ht with h0 | ht
    · exact Or.inl ⟨hx, mem_singleton_iff.mpr (by simp [h0])⟩
    · exact Or.inr ⟨ht, mul_nonneg hvx.1 y.property.1,
        (mul_le_of_le_one_left y.property.1 hvx.2).trans y.property.2⟩
  let r : Cube → Cylinder := fun z ↦
    (⟨(u (z 0), v (z 0) * (z 1).val), hmem (z 0) (z 1)⟩, z 2)
  refine ⟨r, by unfold r; fun_prop, ?_⟩
  intro p
  obtain ⟨_, _, he, _, hfix⟩ := h _ (bounds p.1).1
  have hy : v p.1.val.1 * p.1.val.2 = p.1.val.2 := by
    rcases p.1.property with ⟨_, hy⟩ | ⟨hx, _⟩
    · rw [mem_singleton_iff.mp hy, mul_zero]
    · rcases le_or_gt p.1.val.1 (ε / 4) with hl | hl
      · rw [hfix (Or.inl hl), one_mul]
      · rw [hfix (Or.inr ⟨hx, hl⟩), one_mul]
  rw [Prod.dist_eq, Subtype.dist_eq, Prod.dist_eq]
  change max (max (dist (u p.1.val.1) p.1.val.1)
    (dist (v p.1.val.1 * p.1.val.2) p.1.val.2)) (dist p.2 p.2) < ε
  rw [hy, dist_self, dist_self, Real.dist_eq]
  exact max_lt (max_lt he hε) hε

/-- Every continuous self-map of the comb times the unit interval has a fixed point. -/
theorem combCylinder_fixedPointProperty : FixedPointProperty (CombSpace × unitInterval) := by
  refine ⟨fun f hf ↦ ?_⟩
  -- A positive minimum displacement would be contradicted by a cube fixed point
  -- for an approximation finer than that minimum.
  obtain ⟨p, _, hp⟩ := isCompact_univ.exists_isMinOn
    (show (univ : Set Cylinder).Nonempty from ⟨(origin, 0), mem_univ _⟩)
    (continuous_id.dist hf).continuousOn
  refine ⟨p, ?_⟩
  by_contra hne
  obtain ⟨r, hr, he⟩ := approximate (dist_pos.mpr (Ne.symm hne))
  obtain ⟨z, hz⟩ := (PolishSpaces.fixedPointProperty_fin_unitInterval 3).out
    (embed ∘ f ∘ r) (continuous_embed.comp (hf.comp hr))
  change embed (f (r z)) = z at hz
  have hlt := he (f (r z))
  rw [hz] at hlt
  exact hlt.not_ge (hp (mem_univ (r z)))

end TopologyByExample.CombSpace

namespace TopologyByExample.Spaces.RigidCompactCombAttachment

/-- The rigid compact comb attachment has the fixed-point property. -/
theorem fixedPointProperty : FixedPointProperty Space := by
  let : FixedPointProperty (CombSpace × unitInterval) := CombSpace.combCylinder_fixedPointProperty
  exact RigidAttachment.fixedPointProperty (d := combProdDenseSeq)

end TopologyByExample.Spaces.RigidCompactCombAttachment

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.ConnectedLongPlankCorkscrew
section _Consolidated_002

/-!
# The connected long-plank corkscrew

The level space is the closed long ray times the real unit interval, with the
upper-right corner removed. Its two closed edges are used in the double Jones
construction. A continuous map from the ordinal-plank corkscrew preserves both
ideal ends, transferring their indistinguishability by continuous real maps.

The deleted long plank is covered by countably many closed countably compact
subsets, so both the plank and the corkscrew are countably metacompact. Moreover,
no continuous path in the ordinary part of the corkscrew can cross between finite
and infinite longitude, forcing every path-connected ordinary subset to lie within
a bounded pair of adjacent levels.

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible
for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace OnePoint
open scoped unitInterval Cardinal

namespace TopologyByExample.ConnectedLongPlankCorkscrew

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

/-- The deleted long plank is countably metacompact: it is covered by its closed top edge (a copy
of the sequentially compact long ray) together with the compact closed horizontal strips
`t ≤ 1 - 1 / (n + 2)`. -/
theorem countablyMetacompactSpace_plank : CountablyMetacompactSpace Plank := by
  let F : ℕ → Set Plank
    | 0 => {p | p.val.2 = 1}
    | n + 1 => {p | (p.val.2 : ℝ) ≤ 1 - 1 / ((n : ℝ) + 2)}
  refine countablyMetacompactSpace_of_closed_countablyCompact_cover F ?_ ?_ ?_
  · rintro (_ | n)
    · exact isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)
    · exact isClosed_le (continuous_subtypeVal.comp (continuous_snd.comp continuous_subtypeVal))
        continuous_const
  · rintro (_ | n)
    · have hrange : F 0 = range (fun x : LongRay ↦ finitePoint (x, 1)) := by
        ext ⟨⟨x, t⟩, hxt⟩
        constructor
        · intro ht
          change t = 1 at ht
          subst ht
          cases x using OnePoint.rec with
          | infty => exact (hxt rfl).elim
          | coe y => exact ⟨y, rfl⟩
        · rintro ⟨y, hy⟩
          exact congrArg (fun p : Plank ↦ p.val.2) hy.symm
      rw [hrange]
      have hcc : IsCountablyCompact (univ : Set LongRay) :=
        CountablyCompactSpace.isCountablyCompact_univ
      have hcont : Continuous (fun x : LongRay ↦ finitePoint (x, 1)) :=
        continuous_finitePoint.comp (continuous_id.prodMk continuous_const)
      simpa only [image_univ] using hcc.image hcont
    · let K : Set (OnePoint LongRay × unitInterval) :=
        {q | (q.2 : ℝ) ≤ 1 - 1 / ((n : ℝ) + 2)}
      have hK_closed : IsClosed K :=
        isClosed_le (continuous_subtypeVal.comp continuous_snd) continuous_const
      have hK_compact : IsCompact K := hK_closed.isCompact
      have himg : Subtype.val '' F (n + 1) = K := by
        ext ⟨x, t⟩
        constructor
        · rintro ⟨p, hp, hpe⟩
          exact hpe ▸ hp
        · intro ht
          have hne : (x, t) ≠ (∞, (1 : unitInterval)) := by
            intro heq
            have ht1 : (t : ℝ) = 1 := congrArg (fun q : OnePoint LongRay × unitInterval ↦
              (q.2 : ℝ)) heq
            have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
            change (t : ℝ) ≤ 1 - 1 / ((n : ℝ) + 2) at ht
            linarith
          exact ⟨⟨(x, t), hne⟩, ht, rfl⟩
      have hcomp : IsCompact (F (n + 1)) := by
        rw [IsInducing.subtypeVal.isCompact_iff, himg]
        exact hK_compact
      exact hcomp.isCountablyCompact
  · apply eq_univ_of_forall
    intro p
    rcases (unitInterval.le_one p.val.2).eq_or_lt with h1 | hlt
    · exact mem_iUnion.mpr ⟨0, Subtype.ext h1⟩
    · have hpos : 0 < 1 - (p.val.2 : ℝ) := sub_pos.mpr hlt
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
      refine mem_iUnion.mpr ⟨n + 1, ?_⟩
      change (p.val.2 : ℝ) ≤ 1 - 1 / ((n : ℝ) + 2)
      have hle : 1 / ((n : ℝ) + 2) ≤ 1 / ((n : ℝ) + 1) := by
        gcongr
        linarith
      linarith

/-- The long ray has the cardinality of the continuum. -/
theorem cardinal_longRay : #LongRay = 𝔠 := by
  apply le_antisymm
  · let e : LongRay ≃ OmegaOne × Ico (0 : ℝ) 1 := ofLex
    rw [Cardinal.mk_congr e, Cardinal.mk_prod, Cardinal.lift_uzero, Cardinal.lift_uzero,
      OrdinalCardinalities.omegaOne]
    have hIco : #(Ico (0 : ℝ) 1) ≤ 𝔠 := (Cardinal.mk_set_le _).trans_eq Cardinal.mk_real
    calc Cardinal.aleph 1 * #(Ico (0 : ℝ) 1)
        ≤ 𝔠 * 𝔠 := mul_le_mul' Cardinal.aleph_one_le_continuum hIco
      _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
  · calc 𝔠 = #(Ico (0 : ℝ) 1) := (Cardinal.mk_Ico_real zero_lt_one).symm
      _ ≤ #LongRay := Cardinal.mk_le_of_injective
          (f := fun t : Ico (0 : ℝ) 1 ↦ toLex ((⊥ : OmegaOne), t))
          fun _ _ h ↦ (Prod.mk.inj (toLex.injective h)).2

/-- The deleted long plank has the cardinality of the continuum. -/
theorem cardinal_plank : #Plank = 𝔠 := by
  apply le_antisymm
  · calc #Plank ≤ #(OnePoint LongRay × unitInterval) := Cardinal.mk_set_le _
      _ = #(Option LongRay) * #unitInterval := by
          rw [Cardinal.mk_prod, Cardinal.lift_uzero, Cardinal.lift_uzero]; rfl
      _ ≤ 𝔠 * 𝔠 := by
          refine mul_le_mul' ?_ ((Cardinal.mk_set_le _).trans_eq Cardinal.mk_real)
          rw [Cardinal.mk_option, cardinal_longRay,
            Cardinal.add_eq_left Cardinal.aleph0_le_continuum
              (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)]
      _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
  · calc 𝔠 = #LongRay := cardinal_longRay.symm
      _ ≤ #Plank := Cardinal.mk_le_of_injective (f := fun x : LongRay ↦ finitePoint (x, 0))
          fun _ _ h ↦ OnePoint.coe_injective (congrArg (fun p : Plank ↦ p.val.1) h)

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

/-- The corkscrew is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Space := by
  let _ := countablyMetacompactSpace_plank
  exact gluing.countablyMetacompactSpace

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

/-! ### Path obstruction and bounded levels -/

/-- The longitude coordinate of an ordinary point in the connected long-plank corkscrew. -/
def projLong : {z : Space // z ≠ .neg ∧ z ≠ .pos} → OnePoint LongRay
  | ⟨.neg, h⟩ => (h.1 rfl).elim
  | ⟨.pos, h⟩ => (h.2 rfl).elim
  | ⟨.point _ p, _⟩ => p.val.1

/-- Projecting the ordinary part of the corkscrew to the closed long ray is continuous. -/
theorem continuous_projLong : Continuous projLong := by
  have hopen_ord : IsOpen {z : Space | z ≠ .neg ∧ z ≠ .pos} := by
    have hfin : ({DoubleJones.Space.neg, .pos} : Set Space).Finite := by simp
    have heq : {z : Space | z ≠ .neg ∧ z ≠ .pos} =
        ({DoubleJones.Space.neg, .pos} : Set Space)ᶜ := by
      ext z; simp [not_or]
    rw [heq]
    exact hfin.isClosed.isOpen_compl
  refine continuous_def.mpr fun U hU ↦ ?_
  rw [hopen_ord.isOpenEmbedding_subtypeVal.isOpen_iff_image_isOpen, gluing.isOpen_iff]
  refine ⟨fun n ↦ ?_, ?_, ?_⟩
  · convert hU.preimage (continuous_fst.comp continuous_subtypeVal) using 1
    ext p
    constructor
    · rintro ⟨⟨x, hx⟩, hxu, hxe⟩
      cases x with
      | neg => exact (hx.1 rfl).elim
      | pos => exact (hx.2 rfl).elim
      | point k q =>
        have hq : q = p := (DoubleJones.Space.point.inj hxe).2
        subst hq
        exact hxu
    · intro hp
      have hne : gluing.chart n p ≠ .neg ∧ gluing.chart n p ≠ .pos := by
        simp [DoubleJones.Data.chart]
      exact ⟨⟨gluing.chart n p, hne⟩, hp, rfl⟩
  · rintro ⟨x, -, hx⟩
    exact (x.property.1 hx).elim
  · rintro ⟨x, -, hx⟩
    exact (x.property.2 hx).elim

private def pairH (m : ℤ) : Set Space :=
  gluing.chart (2 * m) '' gluing.Kᶜ ∪ gluing.chart (2 * m + 1) '' gluing.Kᶜ

private def pairK (m : ℤ) : Set Space :=
  gluing.chart (2 * m - 1) '' gluing.Hᶜ ∪ gluing.chart (2 * m) '' gluing.Hᶜ

private theorem preimage_pairH (m k : ℤ) :
    gluing.chart k ⁻¹' pairH m = if k = 2 * m ∨ k = 2 * m + 1 then gluing.Kᶜ else ∅ := by
  ext p
  constructor
  · rintro (⟨q, hq, heq⟩ | ⟨q, hq, heq⟩)
    · obtain ⟨hs, rfl⟩ := DoubleJones.Space.point.inj heq
      have hq' : q ∉ gluing.K := hq
      have hkm : k = 2 * m ∨ k = 2 * m + 1 := by
        by_cases hH : q ∈ gluing.H
        · simp [DoubleJones.Data.slot, hH] at hs; omega
        · simp [DoubleJones.Data.slot, hH, hq'] at hs; omega
      simpa [hkm] using hq
    · obtain ⟨hs, rfl⟩ := DoubleJones.Space.point.inj heq
      have hq' : q ∉ gluing.K := hq
      have hkm : k = 2 * m ∨ k = 2 * m + 1 := by
        by_cases hH : q ∈ gluing.H
        · simp [DoubleJones.Data.slot, hH] at hs; omega
        · simp [DoubleJones.Data.slot, hH, hq'] at hs; omega
      simpa [hkm] using hq
  · split_ifs with hk
    · intro hp
      rcases hk with rfl | rfl
      · exact Or.inl ⟨p, hp, rfl⟩
      · exact Or.inr ⟨p, hp, rfl⟩
    · simp

private theorem isOpen_pairH (m : ℤ) : IsOpen (pairH m) := by
  apply gluing.isOpen_iff.mpr
  refine ⟨fun k ↦ ?_, by simp [pairH, DoubleJones.Data.chart],
    by simp [pairH, DoubleJones.Data.chart]⟩
  rw [preimage_pairH]
  split_ifs
  · exact gluing.closedK.isOpen_compl
  · exact isOpen_empty

private theorem preimage_pairK (m k : ℤ) :
    gluing.chart k ⁻¹' pairK m = if k = 2 * m - 1 ∨ k = 2 * m then gluing.Hᶜ else ∅ := by
  ext p
  constructor
  · rintro (⟨q, hq, heq⟩ | ⟨q, hq, heq⟩)
    · obtain ⟨hs, rfl⟩ := DoubleJones.Space.point.inj heq
      have hq' : q ∉ gluing.H := hq
      have hkm : k = 2 * m - 1 ∨ k = 2 * m := by
        by_cases hK : q ∈ gluing.K
        · simp [DoubleJones.Data.slot, hq', hK] at hs; omega
        · simp [DoubleJones.Data.slot, hq', hK] at hs; omega
      simpa [hkm] using hq
    · obtain ⟨hs, rfl⟩ := DoubleJones.Space.point.inj heq
      have hq' : q ∉ gluing.H := hq
      have hkm : k = 2 * m - 1 ∨ k = 2 * m := by
        by_cases hK : q ∈ gluing.K
        · simp [DoubleJones.Data.slot, hq', hK] at hs; omega
        · simp [DoubleJones.Data.slot, hq', hK] at hs; omega
      simpa [hkm] using hq
  · split_ifs with hk
    · intro hp
      rcases hk with rfl | rfl
      · exact Or.inl ⟨p, hp, rfl⟩
      · exact Or.inr ⟨p, hp, rfl⟩
    · simp

private theorem isOpen_pairK (m : ℤ) : IsOpen (pairK m) := by
  apply gluing.isOpen_iff.mpr
  refine ⟨fun k ↦ ?_, by simp [pairK, DoubleJones.Data.chart],
    by simp [pairK, DoubleJones.Data.chart]⟩
  rw [preimage_pairK]
  split_ifs
  · exact gluing.closedH.isOpen_compl
  · exact isOpen_empty

private theorem disjoint_pairH {m₁ m₂ : ℤ} (hne : m₁ ≠ m₂) : Disjoint (pairH m₁) (pairH m₂) := by
  refine disjoint_left.mpr fun x hx₁ hx₂ ↦ ?_
  rcases hx₁ with ⟨p, _, rfl⟩ | ⟨p, _, rfl⟩
  · have hp : p ∈ gluing.chart (2 * m₁) ⁻¹' pairH m₂ := hx₂
    rw [preimage_pairH] at hp
    split_ifs at hp with h
    · omega
    · exact hp
  · have hp : p ∈ gluing.chart (2 * m₁ + 1) ⁻¹' pairH m₂ := hx₂
    rw [preimage_pairH] at hp
    split_ifs at hp with h
    · omega
    · exact hp

private theorem disjoint_pairK {m₁ m₂ : ℤ} (hne : m₁ ≠ m₂) : Disjoint (pairK m₁) (pairK m₂) := by
  refine disjoint_left.mpr fun x hx₁ hx₂ ↦ ?_
  rcases hx₁ with ⟨p, _, rfl⟩ | ⟨p, _, rfl⟩
  · have hp : p ∈ gluing.chart (2 * m₁ - 1) ⁻¹' pairK m₂ := hx₂
    rw [preimage_pairK] at hp
    split_ifs at hp with h
    · omega
    · exact hp
  · have hp : p ∈ gluing.chart (2 * m₁) ⁻¹' pairK m₂ := hx₂
    rw [preimage_pairK] at hp
    split_ifs at hp with h
    · omega
    · exact hp

private theorem notMem_tails_of_chart_bound {j N : ℤ} {p : Plank}
    (hhi : j + 2 ≤ N) (hlo : -N ≤ j - 2) :
    gluing.chart j p ∉ gluing.upperTail N ∧ gluing.chart j p ∉ gluing.lowerTail (-N) := by
  constructor
  · rintro (h | h)
    · cases h
    · obtain ⟨k, hk, q, hq⟩ := mem_iUnion₂.mp h
      obtain ⟨hs, rfl⟩ := DoubleJones.Space.point.inj hq
      have hnb := gluing.nearby hs
      have hkN : N ≤ k := mem_Ici.mp hk
      omega
  · rintro (h | h)
    · cases h
    · obtain ⟨k, hk, q, hq⟩ := mem_iUnion₂.mp h
      obtain ⟨hs, rfl⟩ := DoubleJones.Space.point.inj hq
      have hnb := gluing.nearby hs
      have hkN : k ≤ -N := mem_Iic.mp hk
      omega

/-- Every continuous map from a path-connected space into the ordinary part of the connected
long-plank corkscrew avoids both a sufficiently high upper tail and a sufficiently low lower
tail. -/
theorem exists_tail_disjoint_of_pathConnected {α : Type*} [TopologicalSpace α]
    [PathConnectedSpace α] {δ : α → Space} (hδ : Continuous δ)
    (hord : ∀ a, δ a ≠ .neg ∧ δ a ≠ .pos) :
    ∃ N : ℤ, ∀ a, δ a ∉ gluing.upperTail N ∧ δ a ∉ gluing.lowerTail (-N) := by
  classical
  let a₀ : α := Classical.arbitrary α
  let δ' : α → {z : Space // z ≠ .neg ∧ z ≠ .pos} := fun a ↦ ⟨δ a, hord a⟩
  have hδ' : Continuous δ' := hδ.subtype_mk hord
  let f : α → OnePoint LongRay := projLong ∘ δ'
  have hf : Continuous f := continuous_projLong.comp hδ'
  have hsame (a : α) : f a = ∞ ↔ f a₀ = ∞ := by
    have hjoin : Joined (f a₀) (f a) := (PathConnectedSpace.joined a₀ a).map hf
    have hiff : f a₀ ∈ range ((↑) : LongRay → OnePoint LongRay) ↔
        f a ∈ range ((↑) : LongRay → OnePoint LongRay) :=
      ⟨Joined.mem_of_isOpen_of_isSeqClosed OnePoint.isOpen_range_coe
          ClosedLongRay.isSeqClosed_range_coe hjoin,
       Joined.mem_of_isOpen_of_isSeqClosed OnePoint.isOpen_range_coe
          ClosedLongRay.isSeqClosed_range_coe hjoin.symm⟩
    have hne_iff (w : OnePoint LongRay) :
        w ∈ range ((↑) : LongRay → OnePoint LongRay) ↔ w ≠ ∞ := by
      cases w using OnePoint.rec with
      | infty => simp
      | coe y => simp
    rw [hne_iff, hne_iff] at hiff
    exact not_iff_not.mp hiff.symm
  have hchart_of_ord (a : α) : ∃ n : ℤ, ∃ p : Plank, δ a = gluing.chart n p ∧ f a = p.val.1 := by
    obtain ⟨z, hz⟩ := gluing.surjective_quotient (δ a)
    cases z with
    | neg => exact ((hord a).1 hz.symm).elim
    | pos => exact ((hord a).2 hz.symm).elim
    | layer n p =>
      refine ⟨n, p, hz.symm, ?_⟩
      have hsub : (⟨δ a, hord a⟩ : {z : Space // z ≠ .neg ∧ z ≠ .pos}) =
          ⟨.point (gluing.slot n p) p, by simp⟩ := Subtype.ext hz.symm
      change projLong ⟨δ a, hord a⟩ = p.val.1
      rw [hsub]
      rfl
  by_cases hinf : f a₀ = ∞
  · have hcov (a : α) : ∃ m : ℤ, δ a ∈ pairK m := by
      obtain ⟨n, p, heq, hfp⟩ := hchart_of_ord a
      have hpK : p ∈ gluing.K := hfp.symm.trans ((hsame a).mpr hinf)
      have hpH : p ∉ gluing.H := disjoint_right.mp gluing.disjoint hpK
      refine ⟨(n + 1) / 2, ?_⟩
      rw [heq]
      rcases (show n = 2 * ((n + 1) / 2) - 1 ∨ n = 2 * ((n + 1) / 2) by omega) with hn | hn
      · exact Or.inl ⟨p, hpH, by rw [← hn]⟩
      · exact Or.inr ⟨p, hpH, by rw [← hn]⟩
    obtain ⟨m₀, hm₀⟩ := hcov a₀
    have hclopen : IsClopen (δ ⁻¹' pairK m₀) := by
      refine ⟨?_, (isOpen_pairK m₀).preimage hδ⟩
      rw [← isOpen_compl_iff]
      have hcompl : (δ ⁻¹' pairK m₀)ᶜ = ⋃ (m : ℤ) (_ : m ≠ m₀), δ ⁻¹' pairK m := by
        ext a
        constructor
        · intro ha
          obtain ⟨m, hm⟩ := hcov a
          have hne : m ≠ m₀ := fun h ↦ ha (h ▸ hm)
          exact mem_iUnion₂.mpr ⟨m, hne, hm⟩
        · intro ha hmem
          obtain ⟨m, hne, hm⟩ := mem_iUnion₂.mp ha
          exact disjoint_left.mp (disjoint_pairK hne) hm hmem
      rw [hcompl]
      exact isOpen_iUnion fun m ↦ isOpen_iUnion fun _ ↦ (isOpen_pairK m).preimage hδ
    have hall : δ ⁻¹' pairK m₀ = univ :=
      hclopen.eq_univ ⟨a₀, hm₀⟩
    have hle : 2 * m₀ ≤ |2 * m₀| := le_abs_self _
    have hge : -|2 * m₀| ≤ 2 * m₀ := neg_abs_le _
    refine ⟨|2 * m₀| + 4, fun a ↦ ?_⟩
    have ha : δ a ∈ pairK m₀ := by
      change a ∈ δ ⁻¹' pairK m₀
      rw [hall]
      trivial
    rcases ha with ⟨p, -, heq⟩ | ⟨p, -, heq⟩
    · rw [← heq]
      exact notMem_tails_of_chart_bound (by omega) (by omega)
    · rw [← heq]
      exact notMem_tails_of_chart_bound (by omega) (by omega)
  · have hcov (a : α) : ∃ m : ℤ, δ a ∈ pairH m := by
      obtain ⟨n, p, heq, hfp⟩ := hchart_of_ord a
      have hpK : p ∉ gluing.K := fun h ↦ hinf ((hsame a).mp (hfp.trans h))
      refine ⟨n / 2, ?_⟩
      rw [heq]
      rcases (show n = 2 * (n / 2) ∨ n = 2 * (n / 2) + 1 by omega) with hn | hn
      · exact Or.inl ⟨p, hpK, by rw [← hn]⟩
      · exact Or.inr ⟨p, hpK, by rw [← hn]⟩
    obtain ⟨m₀, hm₀⟩ := hcov a₀
    have hclopen : IsClopen (δ ⁻¹' pairH m₀) := by
      refine ⟨?_, (isOpen_pairH m₀).preimage hδ⟩
      rw [← isOpen_compl_iff]
      have hcompl : (δ ⁻¹' pairH m₀)ᶜ = ⋃ (m : ℤ) (_ : m ≠ m₀), δ ⁻¹' pairH m := by
        ext a
        constructor
        · intro ha
          obtain ⟨m, hm⟩ := hcov a
          have hne : m ≠ m₀ := fun h ↦ ha (h ▸ hm)
          exact mem_iUnion₂.mpr ⟨m, hne, hm⟩
        · intro ha hmem
          obtain ⟨m, hne, hm⟩ := mem_iUnion₂.mp ha
          exact disjoint_left.mp (disjoint_pairH hne) hm hmem
      rw [hcompl]
      exact isOpen_iUnion fun m ↦ isOpen_iUnion fun _ ↦ (isOpen_pairH m).preimage hδ
    have hall : δ ⁻¹' pairH m₀ = univ :=
      hclopen.eq_univ ⟨a₀, hm₀⟩
    have hle : 2 * m₀ ≤ |2 * m₀| := le_abs_self _
    have hge : -|2 * m₀| ≤ 2 * m₀ := neg_abs_le _
    refine ⟨|2 * m₀| + 4, fun a ↦ ?_⟩
    have ha : δ a ∈ pairH m₀ := by
      change a ∈ δ ⁻¹' pairH m₀
      rw [hall]
      trivial
    rcases ha with ⟨p, -, heq⟩ | ⟨p, -, heq⟩
    · rw [← heq]
      exact notMem_tails_of_chart_bound (by omega) (by omega)
    · rw [← heq]
      exact notMem_tails_of_chart_bound (by omega) (by omega)

end TopologyByExample.ConnectedLongPlankCorkscrew

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.HewittCondensedLongPlank
section _Consolidated_003

/-!
# Hewitt's condensed connected long-plank corkscrew

We apply Hewitt's condensation construction to the connected long-plank corkscrew
`TopologyByExample.ConnectedLongPlankCorkscrew.Space`. Each copy in a continuum-indexed family of
corkscrews has its two ideal ends attached to an ordered pair of ordinary points via an attachment
map `attach : ℝ → Point × Point`, and the space of ordinary points carries the final topology for
the resulting corkscrew maps.

When `attach` is a bijection `pairs : ℝ ≃ Point × Point`, the resulting space
`TopologyByExample.HewittCondensedLongPlank.Space` is regular, Hausdorff, strongly connected,
locally connected, and countably metacompact, while containing non-constant paths (hence not totally
path disconnected) yet failing to be path connected (every continuous path stays inside a single
corkscrew index).

This file was written by Gemini (Google's AI model), adapting the condensation framework of
`HewittCondensedCorkscrew`, `HewittNeighbourhoods`, `HewittBands`, and `HewittCompactSets` by
Codex (OpenAI's AI model), working under the direction of David R. MacIver, who reviews it and is
responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal unitInterval

namespace TopologyByExample.HewittCondensedLongPlank

open DoubleJones
open ConnectedLongPlankCorkscrew (Plank gluing finitePoint)

/-- Ordinary points in the continuum-indexed family of connected long-plank corkscrews. -/
@[ext]
structure Point where
  /-- Index of the corkscrew containing the point before attachment. -/
  index : ℝ
  /-- Normalized level in the corkscrew. -/
  level : ℤ
  /-- Deleted long-plank coordinate at this level. -/
  coord : Plank

/-- The underlying set of ordinary points has the cardinality of the continuum. -/
theorem cardinal_point : #Point = 𝔠 := by
  let e : Point ≃ ℝ × ℤ × Plank :=
    ⟨fun x ↦ (x.index, x.level, x.coord), fun x ↦ ⟨x.1, x.2.1, x.2.2⟩,
      fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_prod, Cardinal.mk_prod, Cardinal.mk_real, Cardinal.mk_int,
    ConnectedLongPlankCorkscrew.cardinal_plank]
  simp only [Cardinal.lift_uzero]
  rw [Cardinal.mul_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
      Cardinal.aleph0_ne_zero,
    Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]

/-- The ordinary representative of a point in its own connected long-plank corkscrew. -/
def ordinary (x : Point) : ConnectedLongPlankCorkscrew.Space :=
  .point x.level x.coord

/-- Ordinary points equipped with the Hewitt condensation topology for an attachment map. -/
@[ext]
structure Condensed (attach : ℝ → Point × Point) where
  /-- The underlying ordinary point. -/
  toPoint : Point

section Generic

variable {attach : ℝ → Point × Point}

/-- The map from the `i`-th connected long-plank corkscrew into `Condensed attach`, attaching its
two ends to `attach i`. -/
def copy (attach : ℝ → Point × Point) (i : ℝ) :
    ConnectedLongPlankCorkscrew.Space → Condensed attach
  | .neg => ⟨(attach i).2⟩
  | .pos => ⟨(attach i).1⟩
  | .point k y => ⟨⟨i, k, y⟩⟩

@[simp]
theorem copy_ordinary (x : Condensed attach) :
    copy attach x.toPoint.index (ordinary x.toPoint) = x := rfl

noncomputable instance : TopologicalSpace (Condensed attach) where
  IsOpen s := ∀ i, IsOpen (copy attach i ⁻¹' s)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ h k i := (h i).inter (k i)
  isOpen_sUnion S h i := by rw [preimage_sUnion]; exact isOpen_biUnion fun s hs ↦ h s hs i

noncomputable instance : Nonempty (Condensed attach) := ⟨⟨⟨0, 0, finitePoint (⊥, 0)⟩⟩⟩

instance : Nontrivial (Condensed attach) :=
  ⟨⟨⟨⟨0, 0, finitePoint (⊥, 0)⟩⟩, ⟨⟨0, 1, finitePoint (⊥, 0)⟩⟩,
    fun h ↦ (by norm_num : (0 : ℤ) ≠ 1) (congrArg (fun x ↦ x.toPoint.level) h)⟩⟩

/-- Open sets are determined by their preimages on the individual corkscrews. -/
theorem isOpen_iff {s : Set (Condensed attach)} :
    IsOpen s ↔ ∀ i, IsOpen (copy attach i ⁻¹' s) := Iff.rfl

/-- Closed sets are determined by their preimages on the individual corkscrews. -/
theorem isClosed_iff {s : Set (Condensed attach)} :
    IsClosed s ↔ ∀ i, IsClosed (copy attach i ⁻¹' s) := by
  simp only [← isOpen_compl_iff, isOpen_iff, preimage_compl]

/-- Each corkscrew maps continuously into the condensed space. -/
theorem continuous_copy (i : ℝ) : Continuous (copy attach i) :=
  continuous_def.mpr fun _ hs ↦ isOpen_iff.mp hs i

/-- Every singleton has finite preimage in each corkscrew, so the condensed space is T₁. -/
instance : T1Space (Condensed attach) := by
  constructor
  intro x
  apply isClosed_iff.mpr
  intro i
  apply Set.Finite.isClosed
  apply (show ({ordinary x.toPoint, DoubleJones.Space.neg, .pos} :
      Set ConnectedLongPlankCorkscrew.Space).Finite by simp).subset
  rintro (_ | _ | ⟨k, y⟩) h
  · simp
  · simp
  · change Condensed.mk ⟨i, k, y⟩ = x at h
    exact Or.inl (congrArg (fun z : Condensed attach ↦ ordinary z.toPoint) h)

/-! ### Neighbourhood growth and regularity -/

/-- One of the two ideal ends of the connected long-plank corkscrew before attachment. -/
def tip : Bool → ConnectedLongPlankCorkscrew.Space
  | false => .neg
  | true => .pos

private theorem tip_injective : Function.Injective tip := by
  rintro (_ | _) (_ | _) h <;> first | rfl | cases h

/-- The ordinary point to which the indicated end of the `i`-th corkscrew is attached. -/
def anchor (attach : ℝ → Point × Point) (i : ℝ) (b : Bool) : Condensed attach :=
  copy attach i (tip b)

/-- Ordinary points reached by starting with a seed in each corkscrew and successively adding
specified end neighbourhoods of every attached corkscrew. -/
inductive Reached (attach : ℝ → Point × Point)
    (S : ℝ → Set ConnectedLongPlankCorkscrew.Space)
    (T : ℝ → Bool → Set ConnectedLongPlankCorkscrew.Space) : Condensed attach → Prop
  | seed (x : Condensed attach) (hx : ordinary x.toPoint ∈ S x.toPoint.index) :
      Reached attach S T x
  | child (x : Condensed attach) (b : Bool)
      (hp : Reached attach S T (anchor attach x.toPoint.index b))
      (ht : ordinary x.toPoint ∈ T x.toPoint.index b) :
      Reached attach S T x

/-- The set of points reached after finitely many attachment steps. -/
def grow (attach : ℝ → Point × Point)
    (S : ℝ → Set ConnectedLongPlankCorkscrew.Space)
    (T : ℝ → Bool → Set ConnectedLongPlankCorkscrew.Space) : Set (Condensed attach) :=
  {x | Reached attach S T x}

variable {S S' : ℝ → Set ConnectedLongPlankCorkscrew.Space}
variable {T T' : ℝ → Bool → Set ConnectedLongPlankCorkscrew.Space}

/-- A set containing the seeds and closed under the attachment steps contains all reached
points. -/
theorem grow_subset {U : Set (Condensed attach)}
    (hs : ∀ x : Condensed attach, ordinary x.toPoint ∈ S x.toPoint.index → x ∈ U)
    (ht : ∀ (x : Condensed attach) (b : Bool), anchor attach x.toPoint.index b ∈ U →
      ordinary x.toPoint ∈ T x.toPoint.index b → x ∈ U) :
    grow attach S T ⊆ U := by
  intro x hx
  change Reached attach S T x at hx
  induction hx with
  | seed x h => exact hs x h
  | child x b _ h ih => exact ht x b ih h

/-- Increasing the seeds or attachment neighbourhoods enlarges `grow`. -/
theorem grow_mono (hs : ∀ i, S i ⊆ S' i) (ht : ∀ i b, T i b ⊆ T' i b) :
    grow attach S T ⊆ grow attach S' T' :=
  grow_subset (fun x h ↦ .seed x (hs _ h)) (fun x b h h' ↦ .child x b h (ht _ _ h'))

/-- On a single corkscrew, the preimage of `grow` consists of its seed and the neighbourhoods
of those ends whose attached points are reached. -/
theorem preimage_grow (hs : ∀ i b, tip b ∉ S i)
    (ht : ∀ i b c, tip c ∈ T i b ↔ c = b) (i : ℝ) :
    copy attach i ⁻¹' grow attach S T =
      S i ∪ ⋃ b, ⋃ (_ : anchor attach i b ∈ grow attach S T), T i b := by
  have htip (b : Bool) : tip b ∈ copy attach i ⁻¹' grow attach S T ↔
      tip b ∈ S i ∪ ⋃ c, ⋃ (_ : anchor attach i c ∈ grow attach S T), T i c := by
    constructor
    · intro h
      exact Or.inr (mem_iUnion₂.mpr ⟨b, h, (ht i b b).mpr rfl⟩)
    · rintro (h | h)
      · exact (hs i b h).elim
      · obtain ⟨c, hc, hbc⟩ := mem_iUnion₂.mp h
        exact (ht i c b).mp hbc ▸ hc
  ext t
  cases t with
  | neg => exact htip false
  | pos => exact htip true
  | point k y =>
    constructor
    · intro hx
      cases (show Reached attach S T ⟨⟨i, k, y⟩⟩ from hx) with
      | seed _ h => exact Or.inl h
      | child _ b h ht => exact Or.inr (mem_iUnion₂.mpr ⟨b, h, ht⟩)
    · rintro (h | h)
      · exact Reached.seed _ h
      · obtain ⟨b, hb, ht⟩ := mem_iUnion₂.mp h
        exact Reached.child _ b hb ht

/-- Open seeds and open end neighbourhoods produce an open set in `Condensed attach`. -/
theorem isOpen_grow (hs : ∀ i b, tip b ∉ S i) (ht : ∀ i b c, tip c ∈ T i b ↔ c = b)
    (ho : ∀ i, IsOpen (S i)) (hTo : ∀ i b, IsOpen (T i b)) : IsOpen (grow attach S T) := by
  apply isOpen_iff.mpr
  intro i
  rw [preimage_grow hs ht]
  exact (ho i).union (isOpen_iUnion fun b ↦ isOpen_iUnion fun _ ↦ hTo i b)

/-- Closed seeds and closed end neighbourhoods produce a closed set in `Condensed attach`. -/
theorem isClosed_grow (hs : ∀ i b, tip b ∉ S i) (ht : ∀ i b c, tip c ∈ T i b ↔ c = b)
    (hc : ∀ i, IsClosed (S i)) (hTc : ∀ i b, IsClosed (T i b)) : IsClosed (grow attach S T) := by
  apply isClosed_iff.mpr
  intro i
  rw [preimage_grow hs ht]
  exact (hc i).union (isClosed_iUnion_of_finite fun b ↦
    isClosed_iUnion_of_finite fun _ ↦ hTc i b)

/-- Every condensed connected long-plank corkscrew is regular. -/
instance : RegularSpace (Condensed attach) := by
  classical
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x W hW
  obtain ⟨U, hUW, hu, hx⟩ := mem_nhds_iff.mp hW
  let P := copy attach x.toPoint.index ⁻¹' U \ {tip false, tip true}
  have hP : IsOpen P := ((isOpen_iff.mp hu) _).sdiff
    (show ({tip false, tip true} : Set _).Finite by simp).isClosed
  have hxP : ordinary x.toPoint ∈ P := ⟨hx, by simp [ordinary, tip]⟩
  obtain ⟨V, ⟨hxV, hv⟩, hVP⟩ := (hasBasis_opens_closure _).mem_iff.mp (hP.mem_nhds hxP)
  let S (i : ℝ) := if i = x.toPoint.index then V else ∅
  let C (i : ℝ) := closure (S i)
  have hs i : IsOpen (S i) := by dsimp [S]; split <;> simp [hv]
  have hC i : C i ⊆ copy attach i ⁻¹' U \ {tip false, tip true} := by
    by_cases hi : i = x.toPoint.index
    · subst i; simpa [C, S] using hVP
    · simp [C, S, hi]
  let bound (i : ℝ) (b : Bool) := {tip (!b)}ᶜ ∩
    (if anchor attach i b ∈ U then copy attach i ⁻¹' U else univ)
  have hbound i b : bound i b ∈ 𝓝 (tip b) := by
    have hd : tip b ≠ tip (!b) := fun h ↦ by cases b <;> cases tip_injective h
    refine inter_mem (isOpen_compl_singleton.mem_nhds hd) ?_
    by_cases hb : anchor attach i b ∈ U
    · simpa [hb] using ((isOpen_iff.mp hu) i).mem_nhds hb
    · simp [hb]
  choose T hT hTb using fun i b ↦ (hasBasis_opens_closure _).mem_iff.mp (hbound i b)
  have htc (i : ℝ) (b c : Bool) : tip c ∈ closure (T i b) ↔ c = b := by
    constructor
    · intro h
      have hne := (hTb i b h).1
      cases b <;> cases c <;> first | rfl | exact (hne rfl).elim
    · rintro rfl
      exact subset_closure (hT i c).1
  have hto i b c : tip c ∈ T i b ↔ c = b :=
    ⟨fun h ↦ (htc i b c).mp (subset_closure h), fun h ↦ h ▸ (hT i b).1⟩
  have htip i b : tip b ∉ C i := fun h ↦ (hC i h).2 (by cases b <;> simp)
  have hcl : IsClosed (grow attach C (fun i b ↦ closure (T i b))) :=
    isClosed_grow htip htc (fun _ ↦ isClosed_closure) (fun _ _ ↦ isClosed_closure)
  have hop : IsOpen (grow attach S T) :=
    isOpen_grow (fun i b h ↦ htip i b (subset_closure h)) hto hs (fun i b ↦ (hT i b).2)
  have hxin : x ∈ grow attach S T := Reached.seed _ (by simpa [S] using hxV)
  refine ⟨_, mem_of_superset (hop.mem_nhds hxin)
    (grow_mono (fun _ ↦ subset_closure) (fun _ _ ↦ subset_closure)), hcl, ?_⟩
  apply Subset.trans _ hUW
  apply grow_subset (fun y h ↦ (hC y.toPoint.index h).1)
  intro y b hb hy
  simpa only [hb, ↓reduceIte, mem_preimage, copy_ordinary] using (hTb y.toPoint.index b hy).2

/-! ### Local connectedness -/

/-- Every condensed connected long-plank corkscrew is locally connected, since each corkscrew copy
is locally connected and the topology is final for the copy maps. -/
instance : LocallyConnectedSpace (Condensed attach) := by
  apply locallyConnectedSpace_iff_connectedComponentIn_open.mpr
  intro U hU x _
  apply isOpen_iff.mpr
  intro i
  rw [(continuous_copy i).continuousOn.preimage_connectedComponentIn x]
  exact isOpen_biUnion fun _ _ ↦ (hU.preimage (continuous_copy i)).connectedComponentIn

/-! ### Closed embeddings, bands, and countable metacompactness -/

/-- Each corkscrew map is closed. -/
theorem isClosedMap_copy (i : ℝ) : IsClosedMap (copy attach i) := by
  classical
  intro C hC
  apply isClosed_iff.mpr
  intro j
  let E := copy attach j ⁻¹' (copy attach i '' C)
  let B := if j = i then C else ∅
  have hBE : B ⊆ E := by
    by_cases h : j = i
    · subst j
      change (if i = i then C else ∅) ⊆ copy attach i ⁻¹' (copy attach i '' C)
      simp only [↓reduceIte]
      exact fun _ hx ↦ mem_image_of_mem (copy attach i) hx
    · simp [B, h]
  have hb : IsClosed B := by dsimp [B]; split <;> simp [hC]
  have hf : (E \ B).Finite := by
    apply (show ({DoubleJones.Space.neg, .pos,
        ordinary (copy attach i .neg).toPoint,
        ordinary (copy attach i .pos).toPoint} :
        Set ConnectedLongPlankCorkscrew.Space).Finite by simp).subset
    rintro (_ | _ | ⟨k, y⟩) hx
    · simp
    · simp
    · obtain ⟨u, hu, he⟩ := hx.1
      cases u with
      | neg =>
        exact Or.inr (Or.inr (Or.inl
          (congrArg (fun z : Condensed attach ↦ ordinary z.toPoint) he).symm))
      | pos =>
        exact Or.inr (Or.inr (Or.inr
          (congrArg (fun z : Condensed attach ↦ ordinary z.toPoint) he).symm))
      | point l z =>
        change Condensed.mk ⟨i, l, z⟩ = Condensed.mk ⟨j, k, y⟩ at he
        cases he
        exact (hx.2 (by simpa [B] using hu)).elim
  change IsClosed E
  simpa only [union_sdiff_cancel hBE] using hb.union hf.isClosed

/-- Each level of a corkscrew embeds as a closed copy of the deleted long plank. -/
theorem closedEmbedding_chart (i : ℝ) (n : ℤ) :
    IsClosedEmbedding (copy attach i ∘ gluing.chart n) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
    ((continuous_copy i).comp (gluing.continuous_chart n)) _
    ((isClosedMap_copy i).comp (gluing.closedEmbedding_chart n).isClosedMap)
  exact fun _ _ h ↦ congrArg (fun x : Condensed attach ↦ x.toPoint.coord) h

/-- The disjoint union of level `n` across all corkscrews. -/
noncomputable def bandMap (attach : ℝ → Point × Point) (n : ℤ)
    (x : Σ _ : ℝ, Plank) : Condensed attach :=
  copy attach x.1 (gluing.chart n x.2)

/-- Each band is a closed embedded copy of the topological disjoint sum `Σ _ : ℝ, Plank`. -/
theorem closedEmbedding_bandMap (n : ℤ) : IsClosedEmbedding (bandMap attach n) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
    (continuous_sigma fun i ↦ (closedEmbedding_chart i n).continuous)
  · rintro ⟨i, y⟩ ⟨j, z⟩ h
    exact Sigma.ext (congrArg (fun x : Condensed attach ↦ x.toPoint.index) h)
      (heq_of_eq (congrArg (fun x : Condensed attach ↦ x.toPoint.coord) h))
  · intro C hC
    apply isClosed_iff.mpr
    intro i
    let B := gluing.chart n '' ((@Sigma.mk ℝ (fun _ ↦ Plank) i) ⁻¹' C)
    let F := copy attach i ⁻¹' (bandMap attach n '' C)
    have hb : IsClosed B := (gluing.closedEmbedding_chart n).isClosedMap _
      (hC.preimage continuous_sigmaMk)
    have hbf : B ⊆ F := by
      rintro _ ⟨y, hy, rfl⟩
      exact ⟨⟨i, y⟩, hy, rfl⟩
    have hf : (F \ B).Finite := by
      apply (show ({DoubleJones.Space.neg, .pos} :
          Set ConnectedLongPlankCorkscrew.Space).Finite by simp).subset
      rintro (_ | _ | ⟨k, y⟩) hx
      · simp
      · simp
      · obtain ⟨⟨j, z⟩, hz, he⟩ := hx.1
        change Condensed.mk ⟨j, gluing.slot n z, z⟩ = Condensed.mk ⟨i, k, y⟩ at he
        cases he
        exact (hx.2 ⟨_, hz, rfl⟩).elim
    change IsClosed F
    simpa only [union_sdiff_cancel hbf] using hb.union hf.isClosed

/-- The integer bands cover the condensed space. -/
theorem iUnion_band : ⋃ n, range (bandMap attach n) = univ := by
  apply eq_univ_of_forall
  intro x
  obtain ⟨t, ht⟩ := gluing.surjective_quotient (ordinary x.toPoint)
  cases t with
  | neg => contradiction
  | pos => contradiction
  | layer n y =>
    exact mem_iUnion.mpr ⟨n, ⟨x.toPoint.index, y⟩, congrArg (copy attach x.toPoint.index) ht⟩

/-- Every condensed connected long-plank corkscrew is countably metacompact. -/
theorem countablyMetacompactSpace_condensed : CountablyMetacompactSpace (Condensed attach) := by
  let e := Equiv.intEquivNat.symm
  refine countablyMetacompactSpace_of_countable_closed_cover
    (fun k ↦ range (bandMap attach (e k)))
    (fun k ↦ (closedEmbedding_bandMap _).isClosed_range) ?_ (fun k ↦ ?_)
  · exact (e.surjective.iUnion_comp (g := fun n ↦ range (bandMap attach n))).trans iUnion_band
  · exact (Homeomorph.countablyMetacompactSpace_iff
      (closedEmbedding_bandMap _).isEmbedding.toHomeomorph).mp
        (countablyMetacompactSpace_sigma fun _ ↦
          ConnectedLongPlankCorkscrew.countablyMetacompactSpace_plank)

/-! ### Compact sets and path obstruction -/

/-- A set meeting each original corkscrew in at most one ordinary point is closed. -/
theorem isClosed_of_injOn_index {s : Set (Condensed attach)}
    (h : s.InjOn (fun x ↦ x.toPoint.index)) : IsClosed s := by
  apply isClosed_iff.mpr
  intro i
  let A := s ∩ (fun x : Condensed attach ↦ x.toPoint.index) ⁻¹' {i}
  have hA : A.Subsingleton := fun _ hx _ hy ↦ h hx.1 hy.1 (hx.2.trans hy.2.symm)
  apply Set.Finite.isClosed
  apply (((hA.finite.image (fun x : Condensed attach ↦ ordinary x.toPoint)).insert
    DoubleJones.Space.neg).insert .pos).subset
  rintro (_ | _ | ⟨k, y⟩) ht
  · simp
  · simp
  · exact Or.inr (Or.inr ⟨⟨⟨i, k, y⟩⟩, ⟨ht, rfl⟩, rfl⟩)

/-- A compact subset meets only finitely many corkscrew indices. -/
theorem finite_indices_of_isCompact {K : Set (Condensed attach)} (hK : IsCompact K) :
    ((fun x : Condensed attach ↦ x.toPoint.index) '' K).Finite := by
  classical
  let idx := (fun x : Condensed attach ↦ x.toPoint.index) '' K
  choose f hKf hf using fun i : idx ↦ i.property
  have hi : (range f).InjOn (fun x ↦ x.toPoint.index) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ he
    exact congrArg f (Subtype.ext ((hf i).symm.trans (he.trans (hf j))))
  have hc := isClosed_of_injOn_index hi
  have hd : IsDiscrete (range f) := isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun s hs ↦ ⟨s, isClosed_of_injOn_index (hi.mono hs), inter_eq_left.mpr hs⟩
  have hfin := (hK.of_isClosed_subset hc (range_subset_iff.mpr hKf)).finite hd
  apply (hfin.image (fun x ↦ x.toPoint.index)).subset
  intro i hi
  exact ⟨f ⟨i, hi⟩, mem_range_self _, hf _⟩

private theorem pathConnectedSpace_Ico {u₁ : unitInterval} (hu₁ : (0 : unitInterval) < u₁) :
    PathConnectedSpace (Ico (0 : unitInterval) u₁) := by
  refine ⟨⟨⟨0, le_rfl, hu₁⟩⟩, fun a b ↦ ?_⟩
  have hlt (t : unitInterval) :
      (1 - (t : ℝ)) * (a.val : ℝ) + (t : ℝ) * (b.val : ℝ) < (u₁ : ℝ) := by
    have ha : (a.val : ℝ) < (u₁ : ℝ) := a.property.2
    have hb : (b.val : ℝ) < (u₁ : ℝ) := b.property.2
    have hm : max (a.val : ℝ) (b.val : ℝ) < (u₁ : ℝ) := max_lt ha hb
    have h1 : (1 - (t : ℝ)) * (a.val : ℝ) ≤ (1 - (t : ℝ)) * max (a.val : ℝ) (b.val : ℝ) :=
      mul_le_mul_of_nonneg_left (le_max_left _ _) (sub_nonneg.mpr (unitInterval.le_one t))
    have h2 : (t : ℝ) * (b.val : ℝ) ≤ (t : ℝ) * max (a.val : ℝ) (b.val : ℝ) :=
      mul_le_mul_of_nonneg_left (le_max_right _ _) (unitInterval.nonneg t)
    linarith
  have hnn (t : unitInterval) :
      0 ≤ (1 - (t : ℝ)) * (a.val : ℝ) + (t : ℝ) * (b.val : ℝ) :=
    add_nonneg (mul_nonneg (sub_nonneg.mpr (unitInterval.le_one t)) (unitInterval.nonneg a.val))
      (mul_nonneg (unitInterval.nonneg t) (unitInterval.nonneg b.val))
  let toI (t : unitInterval) : unitInterval :=
    ⟨(1 - (t : ℝ)) * (a.val : ℝ) + (t : ℝ) * (b.val : ℝ),
      hnn t, (hlt t).le.trans (unitInterval.le_one u₁)⟩
  have htoI : Continuous toI :=
    (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
      (continuous_subtypeVal.mul continuous_const)).subtype_mk _
  refine ⟨{
    toFun := fun t ↦ ⟨toI t, unitInterval.nonneg (toI t), hlt t⟩
    continuous_toFun := htoI.subtype_mk _
    source' := Subtype.ext (Subtype.ext (by simp [toI]))
    target' := Subtype.ext (Subtype.ext (by simp [toI])) }⟩

private theorem index_eq_of_endpoint_avoiding_ends {g : unitInterval → Condensed attach}
    (hg : Continuous g) {F : Set ℝ} (hF : F.Finite)
    (hF_cov : ∀ u : unitInterval, (g u).toPoint.index ∈ F)
    {i : ℝ} (hiF : i ∈ F) (h0 : (g 0).toPoint.index = i) {u₁ : unitInterval}
    (hu₁_pos : (0 : unitInterval) < u₁)
    (havoid : ∀ u : Ico (0 : unitInterval) u₁,
      g u.val ∉ ⋃ j ∈ F, ({copy attach j .neg, copy attach j .pos} : Set (Condensed attach))) :
    (g u₁).toPoint.index = i := by
  classical
  by_contra hidx
  let E : Set (Condensed attach) :=
    ⋃ j ∈ F, ({copy attach j .neg, copy attach j .pos} : Set (Condensed attach))
  let _ : PathConnectedSpace (Ico (0 : unitInterval) u₁) := pathConnectedSpace_Ico hu₁_pos
  let V : Set (Ico (0 : unitInterval) u₁) := {u | (g u.val).toPoint.index = i}
  have hV_eq : V = (g ∘ Subtype.val) ⁻¹' range (copy attach i) := by
    ext u
    constructor
    · intro hu
      exact ⟨ordinary (g u.val).toPoint, by
        change copy attach i (ordinary (g u.val).toPoint) = g u.val
        rw [← hu]; exact copy_ordinary (g u.val)⟩
    · rintro ⟨z, hz⟩
      cases z with
      | neg =>
        exact (havoid u (by
          change copy attach i .neg = g u.val at hz
          rw [← hz]; exact mem_iUnion₂.mpr ⟨i, hiF, Or.inl rfl⟩)).elim
      | pos =>
        exact (havoid u (by
          change copy attach i .pos = g u.val at hz
          rw [← hz]; exact mem_iUnion₂.mpr ⟨i, hiF, Or.inr rfl⟩)).elim
      | point k p => exact congrArg (fun w : Condensed attach ↦ w.toPoint.index) hz.symm
  have hVc_eq : Vᶜ = (g ∘ Subtype.val) ⁻¹' (⋃ j ∈ F \ {i}, range (copy attach j)) := by
    ext u
    constructor
    · intro hu
      exact mem_iUnion₂.mpr ⟨(g u.val).toPoint.index, ⟨hF_cov u.val, hu⟩,
        ordinary (g u.val).toPoint, copy_ordinary (g u.val)⟩
    · intro hu hmem
      obtain ⟨j, ⟨hjF, hji⟩, z, hz⟩ := mem_iUnion₂.mp hu
      cases z with
      | neg =>
        exact havoid u (by
          change copy attach j .neg = g u.val at hz
          rw [← hz]; exact mem_iUnion₂.mpr ⟨j, hjF, Or.inl rfl⟩)
      | pos =>
        exact havoid u (by
          change copy attach j .pos = g u.val at hz
          rw [← hz]; exact mem_iUnion₂.mpr ⟨j, hjF, Or.inr rfl⟩)
      | point k p =>
        have hj : (g u.val).toPoint.index = j :=
          congrArg (fun w : Condensed attach ↦ w.toPoint.index) hz.symm
        exact hji (hj.symm.trans hmem)
  have hV_clopen : IsClopen V := by
    refine ⟨?_, ?_⟩
    · rw [hV_eq]
      exact (isClosedMap_copy i).isClosed_range.preimage (hg.comp continuous_subtypeVal)
    · rw [← isClosed_compl_iff, hVc_eq]
      exact (hF.sdiff.isClosed_biUnion fun j _ ↦
        (isClosedMap_copy j).isClosed_range).preimage (hg.comp continuous_subtypeVal)
  have hV_univ : V = univ := hV_clopen.eq_univ ⟨⟨0, le_rfl, hu₁_pos⟩, h0⟩
  have hall_i (u : Ico (0 : unitInterval) u₁) : (g u.val).toPoint.index = i := by
    change u ∈ V; rw [hV_univ]; trivial
  let δ : Ico (0 : unitInterval) u₁ → ConnectedLongPlankCorkscrew.Space :=
    fun u ↦ ordinary (g u.val).toPoint
  have hcopy_δ (u : Ico (0 : unitInterval) u₁) : copy attach i (δ u) = g u.val := by
    dsimp [δ]; rw [← hall_i u]; exact copy_ordinary (g u.val)
  have hδ_cont : Continuous δ := by
    refine continuous_iff_isClosed.mpr fun Z hZ ↦ ?_
    have hpre : δ ⁻¹' Z = (g ∘ Subtype.val) ⁻¹' (copy attach i '' Z) := by
      ext u
      constructor
      · intro hu
        exact ⟨δ u, hu, hcopy_δ u⟩
      · rintro ⟨z, hz, hze⟩
        cases z with
        | neg =>
          exact (havoid u (by
            change copy attach i .neg = g u.val at hze
            rw [← hze]; exact mem_iUnion₂.mpr ⟨i, hiF, Or.inl rfl⟩)).elim
        | pos =>
          exact (havoid u (by
            change copy attach i .pos = g u.val at hze
            rw [← hze]; exact mem_iUnion₂.mpr ⟨i, hiF, Or.inr rfl⟩)).elim
        | point k p =>
          have hord : δ u = .point k p :=
            congrArg (fun w : Condensed attach ↦ ordinary w.toPoint) hze.symm
          change δ u ∈ Z; rw [hord]; exact hz
    rw [hpre]
    exact (isClosedMap_copy i Z hZ).preimage (hg.comp continuous_subtypeVal)
  have hδ_ord (u : Ico (0 : unitInterval) u₁) : δ u ≠ .neg ∧ δ u ≠ .pos := by
    simp [δ, ordinary]
  obtain ⟨N, hN⟩ :=
    ConnectedLongPlankCorkscrew.exists_tail_disjoint_of_pathConnected hδ_cont hδ_ord
  let W : Set ConnectedLongPlankCorkscrew.Space :=
    interior (gluing.upperTail N) ∪ interior (gluing.lowerTail (-N))
  have hW_open : IsOpen W := isOpen_interior.union isOpen_interior
  have hposW : DoubleJones.Space.pos ∈ W :=
    Or.inl (mem_interior_iff_mem_nhds.mpr (gluing.upperTail_mem_nhds N))
  have hnegW : DoubleJones.Space.neg ∈ W :=
    Or.inr (mem_interior_iff_mem_nhds.mpr (gluing.lowerTail_mem_nhds (-N)))
  let O : Set (Condensed attach) := (copy attach i '' Wᶜ)ᶜ
  have hO_open : IsOpen O := (isClosedMap_copy i Wᶜ hW_open.isClosed_compl).isOpen_compl
  have hu₁O : u₁ ∈ g ⁻¹' O := by
    rintro ⟨z, hzW, hzx⟩
    cases z with
    | neg => exact hzW hnegW
    | pos => exact hzW hposW
    | point k p =>
      exact hidx (congrArg (fun w : Condensed attach ↦ w.toPoint.index) hzx.symm)
  obtain ⟨r, hr, hballO⟩ := Metric.isOpen_iff.mp (hO_open.preimage hg) u₁ hu₁O
  have hu₁_pos' : (0 : ℝ) < (u₁ : ℝ) := hu₁_pos
  let d : ℝ := min ((u₁ : ℝ) / 2) (r / 2)
  have hd_pos : 0 < d := lt_min (half_pos hu₁_pos') (half_pos hr)
  have hd_lt_u₁ : d < (u₁ : ℝ) := (min_le_left _ _).trans_lt (half_lt_self hu₁_pos')
  have hd_lt_r : d < r := (min_le_right _ _).trans_lt (half_lt_self hr)
  let u₀ : unitInterval := ⟨(u₁ : ℝ) - d, by linarith, by linarith [unitInterval.le_one u₁]⟩
  have hu₀_mem : u₀ ∈ Ico (0 : unitInterval) u₁ := ⟨unitInterval.nonneg u₀, by
    change (u₁ : ℝ) - d < (u₁ : ℝ); linarith⟩
  have hu₀_dist : dist u₀ u₁ < r := by
    rw [Subtype.dist_eq, Real.dist_eq]
    have hsub : (u₀ : ℝ) - (u₁ : ℝ) = -d := by simp [u₀]
    rw [hsub, abs_neg, abs_of_pos hd_pos]
    exact hd_lt_r
  have hgu₀O : g u₀ ∈ O := hballO hu₀_dist
  have hδW : δ ⟨u₀, hu₀_mem⟩ ∈ W := by
    by_contra hnot
    exact hgu₀O ⟨δ ⟨u₀, hu₀_mem⟩, hnot, hcopy_δ ⟨u₀, hu₀_mem⟩⟩
  rcases hδW with hup | hlo
  · exact (hN ⟨u₀, hu₀_mem⟩).1 (interior_subset hup)
  · exact (hN ⟨u₀, hu₀_mem⟩).2 (interior_subset hlo)

/-- Every continuous path in a condensed connected long-plank corkscrew remains inside a single
corkscrew index. -/
theorem index_eq_of_joined {x y : Condensed attach} (h : Joined x y) :
    x.toPoint.index = y.toPoint.index := by
  classical
  obtain ⟨γ⟩ := h
  let K : Set (Condensed attach) := range γ
  have hK : IsCompact K := isCompact_range γ.continuous
  let F : Set ℝ := (fun z : Condensed attach ↦ z.toPoint.index) '' K
  have hF : F.Finite := finite_indices_of_isCompact hK
  let A (i : ℝ) : Set unitInterval := {t | (γ t).toPoint.index = i}
  have hA_closed (i : ℝ) : IsClosed (A i) := by
    rw [← closure_subset_iff_isClosed]
    intro t ht
    by_contra hidx
    change (γ t).toPoint.index ≠ i at hidx
    let x₀ : Condensed attach := γ t
    let E : Set (Condensed attach) :=
      ⋃ j ∈ F, ({copy attach j .neg, copy attach j .pos} : Set (Condensed attach))
    have hE_fin : E.Finite := hF.biUnion fun _ _ ↦ by simp
    have hEx_closed : IsClosed (E \ {x₀}) := (hE_fin.sdiff).isClosed
    have hU_open : IsOpen (γ ⁻¹' (E \ {x₀})ᶜ) := hEx_closed.isOpen_compl.preimage γ.continuous
    have htU : t ∈ γ ⁻¹' (E \ {x₀})ᶜ := fun hmem ↦ hmem.2 rfl
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU_open t htU
    obtain ⟨s₀, hs₀_ball, hs₀_A⟩ :=
      mem_closure_iff_nhds.mp ht (Metric.ball t ε) (Metric.ball_mem_nhds t hε)
    have hiF : i ∈ F := ⟨γ s₀, mem_range_self s₀, hs₀_A⟩
    let affine (u : unitInterval) : unitInterval :=
      ⟨(1 - (u : ℝ)) * (s₀ : ℝ) + (u : ℝ) * (t : ℝ),
        add_nonneg
          (mul_nonneg (sub_nonneg.mpr (unitInterval.le_one u)) (unitInterval.nonneg s₀))
          (mul_nonneg (unitInterval.nonneg u) (unitInterval.nonneg t)),
        by nlinarith [unitInterval.nonneg u, unitInterval.le_one u,
          unitInterval.le_one s₀, unitInterval.le_one t]⟩
    have haffine_cont : Continuous affine :=
      (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
        (continuous_subtypeVal.mul continuous_const)).subtype_mk _
    let g : unitInterval → Condensed attach := γ ∘ affine
    have hg : Continuous g := γ.continuous.comp haffine_cont
    have hg_E (u : unitInterval) (hgu : g u ∈ E) : g u = x₀ := by
      have hdist : dist (affine u) t < ε := by
        rw [Metric.mem_ball] at hs₀_ball
        rw [Subtype.dist_eq, Real.dist_eq] at hs₀_ball ⊢
        have hdiff : (affine u : ℝ) - (t : ℝ) = (1 - (u : ℝ)) * ((s₀ : ℝ) - (t : ℝ)) := by
          dsimp [affine]; ring
        rw [hdiff, abs_mul, abs_of_nonneg (sub_nonneg.mpr (unitInterval.le_one u))]
        have hle1 : 1 - (u : ℝ) ≤ 1 := by linarith [unitInterval.nonneg u]
        have hnn : 0 ≤ |(s₀ : ℝ) - (t : ℝ)| := abs_nonneg _
        nlinarith
      by_contra hne
      exact hball hdist ⟨hgu, hne⟩
    let S : Set unitInterval := {u | g u = x₀}
    have hS_closed : IsClosed S := isClosed_singleton.preimage hg
    have hS_ne : S.Nonempty := ⟨1, by
      change γ (affine 1) = γ t
      congr 1; apply Subtype.ext; simp [affine]⟩
    let u₁ : unitInterval := sInf S
    have hu₁_mem : u₁ ∈ S := hS_closed.csInf_mem hS_ne (OrderBot.bddBelow S)
    have haff0 : affine 0 = s₀ := Subtype.ext (by simp [affine])
    have hg0_idx : (g 0).toPoint.index = i := by
      change (γ (affine 0)).toPoint.index = i; rw [haff0]; exact hs₀_A
    have hu₁_pos : (0 : unitInterval) < u₁ := by
      rcases (unitInterval.nonneg u₁).eq_or_lt with h0 | hpos
      · have hg0 : g 0 = x₀ := (Subtype.ext h0 : (0 : unitInterval) = u₁) ▸ hu₁_mem
        exact (hidx (congrArg (fun z : Condensed attach ↦ z.toPoint.index) hg0.symm
          |>.trans hg0_idx)).elim
      · exact hpos
    have hg_not_E (u : Ico (0 : unitInterval) u₁) : g u.val ∉ E := fun hmem ↦
      u.property.2.not_ge (csInf_le (OrderBot.bddBelow S) (hg_E u.val hmem))
    have hu₁_idx := index_eq_of_endpoint_avoiding_ends hg hF
      (fun u ↦ ⟨g u, ⟨affine u, rfl⟩, rfl⟩) hiF hg0_idx hu₁_pos hg_not_E
    exact hidx (congrArg (fun z : Condensed attach ↦ z.toPoint.index) hu₁_mem.symm
      |>.trans hu₁_idx)
  have hclopen : IsClopen (A x.toPoint.index) := by
    refine ⟨hA_closed _, ?_⟩
    rw [← isClosed_compl_iff]
    have hcompl : (A x.toPoint.index)ᶜ = ⋃ j ∈ F \ {x.toPoint.index}, A j := by
      ext t
      constructor
      · intro ht
        exact mem_iUnion₂.mpr ⟨(γ t).toPoint.index, ⟨⟨γ t, mem_range_self t, rfl⟩, ht⟩, rfl⟩
      · intro ht hmem
        obtain ⟨j, ⟨-, hne⟩, hj⟩ := mem_iUnion₂.mp ht
        exact hne (hj.symm.trans hmem)
    rw [hcompl]
    exact hF.sdiff.isClosed_biUnion fun j _ ↦ hA_closed j
  have h0A : (0 : unitInterval) ∈ A x.toPoint.index := by
    change (γ 0).toPoint.index = x.toPoint.index
    rw [γ.source]
  have huniv : A x.toPoint.index = univ := hclopen.eq_univ ⟨0, h0A⟩
  have h1A : (1 : unitInterval) ∈ A x.toPoint.index := huniv ▸ mem_univ 1
  change (γ 1).toPoint.index = x.toPoint.index at h1A
  rw [γ.target] at h1A
  exact h1A.symm

end Generic

/-! ### Hewitt's condensed connected long-plank corkscrew -/

/-- A fixed bijection enumerating all ordered pairs of ordinary points by `ℝ`. -/
noncomputable def pairs : ℝ ≃ Point × Point :=
  Classical.choice (Cardinal.eq.mp (by
    rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_uzero, cardinal_point,
      Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]))

/-- Hewitt's condensed connected long-plank corkscrew. -/
abbrev Space := Condensed pairs

/-- Hewitt's condensed connected long-plank corkscrew is not a subsingleton. -/
theorem not_subsingleton : ¬Subsingleton Space :=
  not_subsingleton_iff_nontrivial.mpr inferInstance

/-- Hewitt's condensed connected long-plank corkscrew is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- Hewitt's condensed connected long-plank corkscrew is regular. -/
theorem regularSpace : RegularSpace Space := inferInstance

/-- Hewitt's condensed connected long-plank corkscrew is strongly connected: every ordered pair is
the image of the two ideal ends of some corkscrew copy. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace Space := by
  refine ⟨fun f x y ↦ ?_⟩
  let i := pairs.symm (x.toPoint, y.toPoint)
  have h := ConnectedLongPlankCorkscrew.ideal_values_eq (f.continuous.comp (continuous_copy i))
  change f (copy pairs i .neg) = f (copy pairs i .pos) at h
  simpa [i, copy] using h.symm

/-- Hewitt's condensed connected long-plank corkscrew is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace Space := inferInstance

/-- Hewitt's condensed connected long-plank corkscrew is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Space :=
  countablyMetacompactSpace_condensed

/-- Hewitt's condensed connected long-plank corkscrew is not path connected: points in distinct
corkscrew copies cannot be joined by a continuous path. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace Space := by
  intro h
  have heq := index_eq_of_joined (h.joined ⟨⟨0, 0, finitePoint (⊥, 0)⟩⟩
    ⟨⟨1, 0, finitePoint (⊥, 0)⟩⟩)
  exact zero_ne_one heq

/-- Hewitt's condensed connected long-plank corkscrew is not totally path disconnected: each level
contains a vertical unit interval. -/
theorem not_totallyPathDisconnectedSpace : ¬TotallyPathDisconnectedSpace Space := by
  intro h
  let γ : Path (⟨⟨0, 0, finitePoint (⊥, 0)⟩⟩ : Space) ⟨⟨0, 0, finitePoint (⊥, 1)⟩⟩ :=
    { toFun := fun t ↦ copy pairs 0 (gluing.chart 0 (finitePoint (⊥, t)))
      continuous_toFun := ((continuous_copy 0).comp (gluing.continuous_chart 0)).comp
        (ConnectedLongPlankCorkscrew.continuous_finitePoint.comp
          (continuous_const.prodMk continuous_id))
      source' := by
        apply Condensed.ext
        apply Point.ext <;> simp [copy, DoubleJones.Data.chart, DoubleJones.Data.slot,
          ConnectedLongPlankCorkscrew.gluing, finitePoint]
      target' := by
        apply Condensed.ext
        apply Point.ext <;> simp [copy, DoubleJones.Data.chart, DoubleJones.Data.slot,
          ConnectedLongPlankCorkscrew.gluing, finitePoint] }
  have heq := h.eq_of_joined _ _ ⟨γ⟩
  have h2 := congrArg (fun z : Space ↦ z.toPoint.coord.val.2) heq
  exact zero_ne_one h2

end TopologyByExample.HewittCondensedLongPlank

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.LexicographicDowkerCone
section _Consolidated_004

/-!
# The lexicographic cone over Rudin's Dowker space

This completely regular Hausdorff connected space has only constant paths.
It is neither normal nor locally connected nor countably metacompact.
It has the cardinality of Rudin's space, so its cardinal comparisons with `𝔠`
and `2 ^ 𝔠` reduce to those of `ℵ_ω`.

This file was written by Codex (OpenAI's AI model) and extended by Claude
(Anthropic's AI model), working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
open scoped Cardinal Ordinal
namespace TopologyByExample

/-- The uniform pathless-height cone over Rudin's original Dowker space. -/
def LexicographicDowkerCone := PathlessCone RudinDowker.Space

namespace LexicographicDowkerCone

instance : TopologicalSpace LexicographicDowkerCone :=
  inferInstanceAs (TopologicalSpace (PathlessCone RudinDowker.Space))

instance : T2Space LexicographicDowkerCone :=
  inferInstanceAs (T2Space (PathlessCone RudinDowker.Space))

instance : CompletelyRegularSpace LexicographicDowkerCone :=
  inferInstanceAs (CompletelyRegularSpace (PathlessCone RudinDowker.Space))

instance : ConnectedSpace LexicographicDowkerCone :=
  inferInstanceAs (ConnectedSpace (PathlessCone RudinDowker.Space))

instance : TotallyPathDisconnectedSpace LexicographicDowkerCone :=
  inferInstanceAs (TotallyPathDisconnectedSpace (PathlessCone RudinDowker.Space))

instance : Nontrivial LexicographicDowkerCone :=
  inferInstanceAs (Nontrivial (PathlessCone RudinDowker.Space))

/-- A closed positive slab and the Dowker obstruction prevent normality. -/
theorem not_normalSpace : ¬NormalSpace LexicographicDowkerCone :=
  PathlessCone.not_normalSpace RudinDowker.not_countablyParacompactSpace

/-- The closed copy of Rudin's space prevents countable metacompactness. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace LexicographicDowkerCone := by
  apply PathlessCone.not_countablyMetacompactSpace
  intro h
  let := h
  exact RudinDowker.not_countablyParacompactSpace
    countablyParacompactSpace_of_normal_countablyMetacompact

/-- The open cylinder reflects local connectedness to the nondiscrete Rudin space. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace LexicographicDowkerCone := by
  intro h
  let : LocallyConnectedSpace (PathlessCone RudinDowker.Space) := h
  let : LocallyConnectedSpace RudinDowker.Space := PathlessCone.locallyConnectedSpace_of
  let : DiscreteTopology RudinDowker.Space := discreteTopology_of_locallyConnectedSpace
  exact RudinDowker.not_scatteredSpace inferInstance

/-- A nondegenerate height fibre prevents biconnectedness. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace LexicographicDowkerCone :=
  PathlessCone.not_biconnectedSpace

/-- The cone has the cardinality of Rudin's space, which is at least the continuum. -/
theorem cardinality_eq : Cardinal.mk LexicographicDowkerCone = Cardinal.mk RudinDowker.Space :=
  PathlessCone.cardinal_eq_of_continuum_le RudinDowker.continuum_le_cardinal

/-- The cone has cardinality `ℵ_ω ^ ℵ₀`, like Rudin's space. -/
theorem cardinality : Cardinal.mk LexicographicDowkerCone = Cardinal.aleph.{0} ω ^ ℵ₀ :=
  cardinality_eq.trans RudinDowker.cardinality

/-- If `ℵ_ω ≤ 𝔠`, the cone has cardinality continuum. -/
theorem cardinalityContinuum_of_alephOmega_le
    (h : Cardinal.aleph.{0} ω ≤ Cardinal.continuum) :
    Cardinal.mk LexicographicDowkerCone = Cardinal.continuum :=
  cardinality_eq.trans (RudinDowker.cardinalityContinuum_of_alephOmega_le h)

/-- If `𝔠 < ℵ_ω`, the cone does not have cardinality continuum. -/
theorem not_cardinalityContinuum_of_not_alephOmega_le
    (h : ¬Cardinal.aleph.{0} ω ≤ Cardinal.continuum) :
    ¬Cardinal.mk LexicographicDowkerCone = Cardinal.continuum := fun he ↦
  RudinDowker.not_cardinalityContinuum_of_not_alephOmega_le h (cardinality_eq.symm.trans he)

/-- If `ℵ_ω ≤ 2 ^ 𝔠`, the cone has cardinality at most `2 ^ 𝔠`. -/
theorem cardinalityAtMostPowerContinuum_of_alephOmega_le
    (h : Cardinal.aleph.{0} ω ≤ 2 ^ Cardinal.continuum) :
    Cardinal.mk LexicographicDowkerCone ≤ 2 ^ Cardinal.continuum :=
  cardinality_eq.trans_le (RudinDowker.cardinalityAtMostPowerContinuum_of_alephOmega_le h)

/-- If `2 ^ 𝔠 < ℵ_ω`, the cone has more than `2 ^ 𝔠` points. -/
theorem not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le
    (h : ¬Cardinal.aleph.{0} ω ≤ 2 ^ Cardinal.continuum) :
    ¬Cardinal.mk LexicographicDowkerCone ≤ 2 ^ Cardinal.continuum := fun he ↦
  RudinDowker.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le h
    (cardinality_eq.symm.trans_le he)

end LexicographicDowkerCone
end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.LongRationalRay
section _Consolidated_005

/-!
# The long rational ray

The *long rational ray* is `ω₁ × ([0, 1) ∩ ℚ)` in the lexicographic order, with the order topology.

## Main results

* `LongRationalRay.exists_linearOrder_orderTopology`: linearly orderable.
* `LongRationalRay.instFirstCountableTopology`: first countable.
* `LongRationalRay.instLocallyCountableSpace`: locally countable.
* `LongRationalRay.not_sigmaLocallyFiniteNetwork`: has no σ-locally finite network (since `ω₁`
  embeds in it via `α ↦ (α, 0)`).
* `LongRationalRay.instHomogeneousSpace`: homogeneous (every pair of points lies in a clopen
  initial segment bounded by an irrational cut, which is order-isomorphic to `[0, 1) ∩ ℚ`, and
  `[0, 1) ∩ ℚ` is homeomorphic to `ℚ`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Prod.Lex

namespace TopologyByExample

/-- The point `0` of `[0, 1) ∩ ℚ`. -/
def qIcoZero : Ico (0 : ℚ) 1 := ⟨0, le_rfl, zero_lt_one⟩

/-- The point `1 / 2` of `[0, 1) ∩ ℚ`. -/
def qIcoHalf : Ico (0 : ℚ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩

/-- `0` is the least element of `[0, 1) ∩ ℚ`. -/
theorem qIcoZero_le (q : Ico (0 : ℚ) 1) : qIcoZero ≤ q := q.property.1

/-- The long rational ray: `ω₁ × ([0, 1) ∩ ℚ)` with the lexicographic order and its order
topology. -/
abbrev LongRationalRay : Type := OmegaOne ×ₗ Ico (0 : ℚ) 1

namespace LongRationalRay

/-- The long rational ray carries the order topology. -/
instance instTopologicalSpace : TopologicalSpace LongRationalRay := Preorder.topology _

/-- The topology of the long rational ray is its order topology. -/
instance instOrderTopology : OrderTopology LongRationalRay := ⟨rfl⟩

/-- The least point `(0, 0)` of the long rational ray. -/
instance instOrderBot : OrderBot LongRationalRay where
  bot := toLex (⊥, qIcoZero)
  bot_le p := by
    obtain ⟨⟨α, q⟩, rfl⟩ := toLex.surjective p
    exact toLex_le_toLex'.2 ⟨bot_le, fun _ ↦ qIcoZero_le q⟩

/-- The long rational ray is nonempty. -/
instance instNonempty : Nonempty LongRationalRay := ⟨⊥⟩

/-- The long rational ray has at least two points. -/
instance instNontrivial : Nontrivial LongRationalRay :=
  ⟨⟨⊥, toLex (⊥, qIcoHalf), ne_of_lt (toLex_lt_toLex.2 (Or.inr ⟨rfl, by
    change (0 : ℚ) < 1 / 2; norm_num⟩))⟩⟩

/-- The long rational ray is linearly orderable. -/
theorem exists_linearOrder_orderTopology :
    ∃ o : LinearOrder LongRationalRay, @OrderTopology LongRationalRay _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

/-! ### Local countability and first countability -/

/-- Every initial segment `Iio p` of the long rational ray is countable. -/
theorem countable_Iio (p : LongRationalRay) : (Iio p).Countable := by
  obtain ⟨⟨α, q⟩, rfl⟩ := toLex.surjective p
  have hsub : Iio (toLex (α, q)) ⊆
      (fun x : Iic α × Ico (0 : ℚ) 1 ↦ toLex (x.1.val, x.2)) '' univ := by
    intro z hz
    obtain ⟨⟨β, r⟩, rfl⟩ := toLex.surjective z
    have hle : toLex (β, r) ≤ toLex (α, q) := hz.le
    have hβα : β ≤ α := (toLex_le_toLex'.1 hle).1
    exact ⟨(⟨β, hβα⟩, r), mem_univ _, rfl⟩
  have : Countable (Iic α) := (OmegaOne.countable_Iic α).to_subtype
  exact (countable_univ.image _).mono hsub

/-- Every point of the long rational ray has a countable open neighbourhood. -/
instance instLocallyCountableSpace : LocallyCountableSpace LongRationalRay := by
  refine ⟨fun p ↦ ?_⟩
  obtain ⟨⟨α, q⟩, rfl⟩ := toLex.surjective p
  refine ⟨Iio (toLex (Order.succ α, qIcoZero)), Iio_mem_nhds ?_, countable_Iio _⟩
  exact toLex_lt_toLex.2 (Or.inl (Order.lt_succ α))

/-- The long rational ray is first countable. -/
instance instFirstCountableTopology : FirstCountableTopology LongRationalRay := by
  refine firstCountableTopology_of_countable_cofinal (fun p ↦ ?_) (fun p ↦ ?_)
  · exact ⟨Iio p, subset_rfl, countable_Iio p, fun y hy ↦ ⟨y, hy, le_rfl⟩⟩
  · obtain ⟨⟨α, q⟩, rfl⟩ := toLex.surjective p
    let f : ℕ → LongRationalRay := fun n ↦
      toLex (α, ⟨q.val + (1 - q.val) / (n + 2 : ℚ), by
        have h0 := q.property.1
        have h1 := q.property.2
        have hpos : (0 : ℚ) < (n + 2 : ℚ) := by positivity
        constructor
        · have : 0 < (1 - q.val) / (n + 2 : ℚ) := div_pos (sub_pos.2 h1) hpos
          linarith
        · have hge : (2 : ℚ) ≤ (n + 2 : ℚ) := by
            have : (0 : ℚ) ≤ n := Nat.cast_nonneg n
            linarith
          have : (1 - q.val) / (n + 2 : ℚ) ≤ (1 - q.val) / 2 :=
            div_le_div_of_nonneg_left (by linarith) (by norm_num) hge
          linarith⟩)
    refine ⟨range f, ?_, countable_range f, fun y hy ↦ ?_⟩
    · rintro _ ⟨n, rfl⟩
      refine toLex_lt_toLex.2 (Or.inr ⟨rfl, ?_⟩)
      change q.val < q.val + (1 - q.val) / (n + 2 : ℚ)
      have : 0 < (1 - q.val) / (n + 2 : ℚ) := div_pos (sub_pos.2 q.property.2) (by positivity)
      linarith
    · obtain ⟨⟨β, r⟩, rfl⟩ := toLex.surjective y
      rcases toLex_lt_toLex.1 hy with hαβ | ⟨rfl, hqr⟩
      · exact ⟨f 0, mem_range_self 0, toLex_le_toLex.2 (Or.inl hαβ)⟩
      · have hpos : (0 : ℚ) < r.val - q.val := sub_pos.2 hqr
        obtain ⟨n, hn⟩ := exists_nat_gt ((1 - q.val) / (r.val - q.val))
        refine ⟨f n, mem_range_self n, toLex_le_toLex.2 (Or.inr ⟨rfl, ?_⟩)⟩
        change q.val + (1 - q.val) / (n + 2 : ℚ) ≤ r.val
        have hn' : (1 - q.val) / (r.val - q.val) < (n + 2 : ℚ) := by linarith
        have hdiv : (1 - q.val) / (n + 2 : ℚ) < r.val - q.val := by
          rw [div_lt_iff₀ (by positivity : (0 : ℚ) < (n + 2 : ℚ))]
          have := (div_lt_iff₀ hpos).1 hn'
          linarith
        linarith

/-! ### No σ-locally finite network -/

/-- The canonical embedding of `ω₁` into the long rational ray via `α ↦ (α, 0)`. -/
def embOmegaOne (α : OmegaOne) : LongRationalRay := toLex (α, qIcoZero)

lemma embOmegaOne_strictMono : StrictMono embOmegaOne :=
  fun _ _ h ↦ toLex_lt_toLex.2 (Or.inl h)

/-- `α ↦ (α, 0)` is a topological embedding of `ω₁` into the long rational ray. -/
theorem isEmbedding_embOmegaOne : IsEmbedding embOmegaOne := by
  have hcont : Continuous embOmegaOne := by
    rw [OrderTopology.topology_eq_generate_intervals (α := LongRationalRay),
      continuous_generateFrom_iff]
    rintro s ⟨p, rfl | rfl⟩
    · obtain ⟨⟨α, q⟩, rfl⟩ := toLex.surjective p
      have heq : embOmegaOne ⁻¹' Ioi (toLex (α, q)) = Ioi α := by
        ext β
        simp only [mem_preimage, mem_Ioi, embOmegaOne, toLex_lt_toLex]
        constructor
        · rintro (h | ⟨rfl, hq⟩)
          · exact h
          · exact absurd hq (not_lt.2 (qIcoZero_le q))
        · exact fun h ↦ Or.inl h
      rw [heq]
      exact isOpen_Ioi
    · obtain ⟨⟨α, q⟩, rfl⟩ := toLex.surjective p
      by_cases hq : q = qIcoZero
      · subst hq
        have heq : embOmegaOne ⁻¹' Iio (toLex (α, qIcoZero)) = Iio α := by
          ext β
          simp only [mem_preimage, mem_Iio, embOmegaOne, toLex_lt_toLex, lt_self_iff_false,
            and_false, or_false]
        rw [heq]
        exact isOpen_Iio
      · have hqpos : qIcoZero < q := lt_of_le_of_ne (qIcoZero_le q) (Ne.symm hq)
        have heq : embOmegaOne ⁻¹' Iio (toLex (α, q)) = Iic α := by
          ext β
          simp only [mem_preimage, mem_Iio, mem_Iic, embOmegaOne, toLex_lt_toLex]
          constructor
          · rintro (h | ⟨rfl, _⟩)
            · exact h.le
            · exact le_rfl
          · intro h
            rcases h.lt_or_eq with h | rfl
            · exact Or.inl h
            · exact Or.inr ⟨rfl, hqpos⟩
        rw [heq]
        exact OmegaOne.isOpen_Iic α
  refine ⟨⟨le_antisymm hcont.le_induced ?_⟩, embOmegaOne_strictMono.injective⟩
  rw [OrderTopology.topology_eq_generate_intervals (α := OmegaOne)]
  refine le_generateFrom fun s hs ↦ ?_
  rcases hs with ⟨α, rfl | rfl⟩
  · refine isOpen_induced_iff.2 ⟨Ioi (embOmegaOne α), isOpen_Ioi, ?_⟩
    ext β
    simp [embOmegaOne_strictMono.lt_iff_lt]
  · refine isOpen_induced_iff.2 ⟨Iio (embOmegaOne α), isOpen_Iio, ?_⟩
    ext β
    simp [embOmegaOne_strictMono.lt_iff_lt]

/-- A σ-locally finite network pulls back along a topological embedding. -/
private theorem sigmaLocallyFiniteNetwork_of_isEmbedding {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsEmbedding f)
    [SigmaLocallyFiniteNetwork Y] : SigmaLocallyFiniteNetwork X := by
  obtain ⟨B, hnet, hlf⟩ := SigmaLocallyFiniteNetwork.out (X := Y)
  refine ⟨fun n ↦ (fun s ↦ f ⁻¹' s) '' B n, ?_, fun n ↦ ?_⟩
  · intro x U hU hx
    obtain ⟨V, hV, rfl⟩ := hf.isOpen_iff.1 hU
    obtain ⟨s, hs, hfx, hsV⟩ := hnet (f x) V hV hx
    obtain ⟨n, hsn⟩ := mem_iUnion.1 hs
    exact ⟨f ⁻¹' s, mem_iUnion.2 ⟨n, s, hsn, rfl⟩, hfx, preimage_mono hsV⟩
  · intro x
    obtain ⟨V, hV, hfin⟩ := hlf n (f x)
    refine ⟨f ⁻¹' V, hf.continuous.continuousAt.preimage_mem_nhds hV, ?_⟩
    have hmap : ∀ b : (fun s ↦ f ⁻¹' s) '' B n, ∃ s : B n, f ⁻¹' s.val = b.val :=
      fun b ↦ ⟨⟨b.property.choose, b.property.choose_spec.1⟩, b.property.choose_spec.2⟩
    choose g hg using hmap
    have hginj : Function.Injective g := fun b₁ b₂ h ↦
      Subtype.ext (by rw [← hg b₁, ← hg b₂, h])
    refine (hfin.preimage hginj.injOn).subset fun b hb ↦ ?_
    obtain ⟨z, hz1, hz2⟩ := hb
    have hz1' : f z ∈ (g b).val := by simpa [← hg b] using hz1
    exact ⟨f z, hz1', hz2⟩

/-- A space with a countable network is separable. -/
private theorem separableSpace_of_countableNetwork {X : Type*} [TopologicalSpace X]
    [CountableNetwork X] : SeparableSpace X := by
  obtain ⟨N, hNc, hnet⟩ := CountableNetwork.out (X := X)
  let Nne : Set (Set X) := {s ∈ N | s.Nonempty}
  choose pt hpt using fun s : Nne ↦ s.property.2
  have hcount : Countable Nne := (hNc.mono (fun _ h ↦ h.1 : Nne ⊆ N)).to_subtype
  refine ⟨⟨range pt, countable_range pt, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hU ⟨x, hx⟩
  obtain ⟨s, hsN, hxs, hsU⟩ := hnet x U hU hx
  have hsne : s ∈ Nne := ⟨hsN, x, hxs⟩
  exact ⟨pt ⟨s, hsne⟩, hsU (hpt ⟨s, hsne⟩), mem_range_self _⟩

/-- The long rational ray has no σ-locally finite network, since `ω₁` embeds into it. -/
theorem not_sigmaLocallyFiniteNetwork : ¬ SigmaLocallyFiniteNetwork LongRationalRay := by
  intro h
  have : SigmaLocallyFiniteNetwork OmegaOne :=
    sigmaLocallyFiniteNetwork_of_isEmbedding isEmbedding_embOmegaOne
  have : CountableNetwork OmegaOne := SigmaLocallyFiniteNetwork.countable_of_countablyCompact
  exact OmegaOne.not_separableSpace separableSpace_of_countableNetwork

/-! ### Homogeneity -/

section Homogeneity

/-- Strictly decreasing sequence of irrationals in `(0, 1)` tending to `0`. -/
private def u (n : ℕ) : ℝ := Real.sqrt 2 / ((n + 2 : ℕ) : ℝ)

private lemma u_pos (n : ℕ) : 0 < u n :=
  div_pos (Real.sqrt_pos.2 two_pos) (by positivity)

private lemma u_lt_one (n : ℕ) : u n < 1 := by
  rw [u, div_lt_one (by positivity : (0 : ℝ) < ((n + 2 : ℕ) : ℝ))]
  have hsq : Real.sqrt 2 < 2 := by
    rw [Real.sqrt_lt' two_pos]
    norm_num
  have : (2 : ℝ) ≤ ((n + 2 : ℕ) : ℝ) := by exact_mod_cast Nat.le_add_left 2 n
  linarith

private lemma u_zero_lt_three_quarters : u 0 < (3 / 4 : ℝ) := by
  rw [u]
  norm_num
  rw [div_lt_iff₀ (by norm_num : (0 : ℝ) < 2)]
  have hsq : Real.sqrt 2 < 3 / 2 := by
    rw [Real.sqrt_lt' (by norm_num)]
    norm_num
  linarith

private lemma u_strictAnti : StrictAnti u := by
  intro m n hmn
  unfold u
  exact div_lt_div_of_pos_left (Real.sqrt_pos.2 two_pos) (by positivity)
    (by exact_mod_cast Nat.add_lt_add_right hmn 2)

private lemma irrational_u (n : ℕ) : Irrational (u n) :=
  irrational_sqrt_two.div_natCast (by omega)

private lemma irrational_neg_u (n : ℕ) : Irrational (-u n) :=
  (irrational_u n).neg

private lemma rat_ne_u (q : ℚ) (n : ℕ) : (q : ℝ) ≠ u n :=
  ((irrational_u n).ne_rat q).symm

private lemma rat_ne_neg_u (q : ℚ) (n : ℕ) : (q : ℝ) ≠ -u n :=
  ((irrational_neg_u n).ne_rat q).symm

private lemma exists_u_lt {ε : ℝ} (hε : 0 < ε) : ∃ n : ℕ, u n < ε := by
  obtain ⟨n, hn⟩ := exists_nat_gt (Real.sqrt 2 / ε)
  refine ⟨n, ?_⟩
  rw [u, div_lt_iff₀ (by positivity : (0 : ℝ) < ((n + 2 : ℕ) : ℝ))]
  have := (div_lt_iff₀ hε).1 hn
  push_cast
  nlinarith

private lemma continuous_ratCast_real : Continuous (fun q : ℚ ↦ (q : ℝ)) := by
  rw [OrderTopology.topology_eq_generate_intervals (α := ℝ), continuous_generateFrom_iff]
  rintro s ⟨a, rfl | rfl⟩
  · rw [isOpen_iff_mem_nhds]
    intro q hq
    have hq' : a < (q : ℝ) := hq
    obtain ⟨r, h1, h2⟩ := exists_rat_btwn hq'
    have hrq : r < q := by exact_mod_cast h2
    exact mem_of_superset (Ioi_mem_nhds hrq) fun x hx ↦
      h1.trans (by exact_mod_cast hx : (r : ℝ) < (x : ℝ))
  · rw [isOpen_iff_mem_nhds]
    intro q hq
    have hq' : (q : ℝ) < a := hq
    obtain ⟨r, h1, h2⟩ := exists_rat_btwn hq'
    have hqr : q < r := by exact_mod_cast h1
    exact mem_of_superset (Iio_mem_nhds hqr) fun x hx ↦
      (by exact_mod_cast hx : (x : ℝ) < (r : ℝ)).trans h2

/-- The `n`-th clopen piece of `[0, 1) ∩ ℚ \ {0}`. -/
private def qPiece : ℕ → Set (Ico (0 : ℚ) 1)
  | 0 => {q | u 0 < (q.val : ℝ)}
  | n + 1 => {q | u (n + 1) < (q.val : ℝ) ∧ (q.val : ℝ) < u n}

/-- The `k`-th positive clopen piece of `ℚ \ {0}`. -/
private def rPiecePos : ℕ → Set ℚ
  | 0 => {q | u 0 < (q : ℝ)}
  | k + 1 => {q | u (k + 1) < (q : ℝ) ∧ (q : ℝ) < u k}

/-- The `k`-th negative clopen piece of `ℚ \ {0}`. -/
private def rPieceNeg : ℕ → Set ℚ
  | 0 => {q | (q : ℝ) < -u 0}
  | k + 1 => {q | -u k < (q : ℝ) ∧ (q : ℝ) < -u (k + 1)}

/-- The `n`-th clopen piece of `ℚ \ {0}`: even indices cover `(0, ∞)` and odd indices cover
`(-∞, 0)`. -/
private def rPiece (n : ℕ) : Set ℚ :=
  if n % 2 = 0 then rPiecePos (n / 2) else rPieceNeg (n / 2)

private lemma isOpen_qPiece (n : ℕ) : IsOpen (qPiece n) := by
  have hcont : Continuous (fun q : Ico (0 : ℚ) 1 ↦ (q.val : ℝ)) :=
    continuous_ratCast_real.comp continuous_subtypeVal
  cases n with
  | zero => exact isOpen_Ioi.preimage hcont
  | succ n => exact (isOpen_Ioi.preimage hcont).inter (isOpen_Iio.preimage hcont)

private lemma isOpen_rPiecePos (k : ℕ) : IsOpen (rPiecePos k) := by
  cases k with
  | zero => exact isOpen_Ioi.preimage continuous_ratCast_real
  | succ k =>
    exact (isOpen_Ioi.preimage continuous_ratCast_real).inter
      (isOpen_Iio.preimage continuous_ratCast_real)

private lemma isOpen_rPieceNeg (k : ℕ) : IsOpen (rPieceNeg k) := by
  cases k with
  | zero => exact isOpen_Iio.preimage continuous_ratCast_real
  | succ k =>
    exact (isOpen_Ioi.preimage continuous_ratCast_real).inter
      (isOpen_Iio.preimage continuous_ratCast_real)

private lemma isOpen_rPiece (n : ℕ) : IsOpen (rPiece n) := by
  unfold rPiece
  split_ifs
  · exact isOpen_rPiecePos _
  · exact isOpen_rPieceNeg _

private lemma ordConnected_qPiece (n : ℕ) : (qPiece n).OrdConnected := by
  constructor
  intro a ha b hb c hc
  have hca : (a.val : ℝ) ≤ (c.val : ℝ) := by exact_mod_cast hc.1
  have hcb : (c.val : ℝ) ≤ (b.val : ℝ) := by exact_mod_cast hc.2
  cases n with
  | zero => exact lt_of_lt_of_le ha hca
  | succ n => exact ⟨lt_of_lt_of_le ha.1 hca, lt_of_le_of_lt hcb hb.2⟩

private lemma ordConnected_rPiecePos (k : ℕ) : (rPiecePos k).OrdConnected := by
  constructor
  intro a ha b hb c hc
  have hca : (a : ℝ) ≤ (c : ℝ) := by exact_mod_cast hc.1
  have hcb : (c : ℝ) ≤ (b : ℝ) := by exact_mod_cast hc.2
  cases k with
  | zero => exact lt_of_lt_of_le ha hca
  | succ k => exact ⟨lt_of_lt_of_le ha.1 hca, lt_of_le_of_lt hcb hb.2⟩

private lemma ordConnected_rPieceNeg (k : ℕ) : (rPieceNeg k).OrdConnected := by
  constructor
  intro a ha b hb c hc
  have hca : (a : ℝ) ≤ (c : ℝ) := by exact_mod_cast hc.1
  have hcb : (c : ℝ) ≤ (b : ℝ) := by exact_mod_cast hc.2
  cases k with
  | zero => exact lt_of_le_of_lt hcb hb
  | succ k => exact ⟨lt_of_lt_of_le ha.1 hca, lt_of_le_of_lt hcb hb.2⟩

private lemma ordConnected_rPiece (n : ℕ) : (rPiece n).OrdConnected := by
  unfold rPiece
  split_ifs
  · exact ordConnected_rPiecePos _
  · exact ordConnected_rPieceNeg _

private lemma qPiece_nonempty (n : ℕ) : (qPiece n).Nonempty := by
  cases n with
  | zero =>
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn (u_lt_one 0)
    exact ⟨⟨q, by exact_mod_cast (u_pos 0).le.trans h1.le, by exact_mod_cast h2⟩, h1⟩
  | succ n =>
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn (u_strictAnti (Nat.lt_succ_self n))
    exact ⟨⟨q, by exact_mod_cast (u_pos (n + 1)).le.trans h1.le,
      by exact_mod_cast h2.trans (u_lt_one n)⟩, h1, h2⟩

private lemma rPiecePos_nonempty (k : ℕ) : (rPiecePos k).Nonempty := by
  cases k with
  | zero =>
    obtain ⟨q, h1, _⟩ := exists_rat_btwn (lt_add_one (u 0))
    exact ⟨q, h1⟩
  | succ k =>
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn (u_strictAnti (Nat.lt_succ_self k))
    exact ⟨q, h1, h2⟩

private lemma rPieceNeg_nonempty (k : ℕ) : (rPieceNeg k).Nonempty := by
  cases k with
  | zero =>
    obtain ⟨q, _, h2⟩ := exists_rat_btwn (sub_one_lt (-u 0))
    exact ⟨q, h2⟩
  | succ k =>
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn (neg_lt_neg (u_strictAnti (Nat.lt_succ_self k)))
    exact ⟨q, h1, h2⟩

private lemma rPiece_nonempty (n : ℕ) : (rPiece n).Nonempty := by
  unfold rPiece
  split_ifs
  · exact rPiecePos_nonempty _
  · exact rPieceNeg_nonempty _

private lemma qPiece_denselyOrdered (n : ℕ) : DenselyOrdered (qPiece n) := by
  refine ⟨fun a b hab ↦ ?_⟩
  have hlt : (a.val.val : ℝ) < (b.val.val : ℝ) := by exact_mod_cast hab
  obtain ⟨q, h1, h2⟩ := exists_rat_btwn hlt
  have hq0 : (0 : ℚ) ≤ q := a.val.property.1.trans (by exact_mod_cast h1.le)
  have hq1 : q < 1 := (by exact_mod_cast h2 : q < b.val.val).trans b.val.property.2
  let c : Ico (0 : ℚ) 1 := ⟨q, hq0, hq1⟩
  have hc : c ∈ qPiece n := (ordConnected_qPiece n).out a.property b.property
    ⟨by exact_mod_cast h1.le, by exact_mod_cast h2.le⟩
  exact ⟨⟨c, hc⟩, by exact_mod_cast h1, by exact_mod_cast h2⟩

private lemma rPiece_denselyOrdered (n : ℕ) : DenselyOrdered (rPiece n) := by
  refine ⟨fun a b hab ↦ ?_⟩
  have hlt : (a.val : ℝ) < (b.val : ℝ) := by exact_mod_cast hab
  obtain ⟨q, h1, h2⟩ := exists_rat_btwn hlt
  have hq : q ∈ rPiece n := (ordConnected_rPiece n).out a.property b.property
    ⟨by exact_mod_cast h1.le, by exact_mod_cast h2.le⟩
  exact ⟨⟨q, hq⟩, by exact_mod_cast h1, by exact_mod_cast h2⟩

private lemma qPiece_noMinOrder (n : ℕ) : NoMinOrder (qPiece n) := by
  refine ⟨fun a ↦ ?_⟩
  cases n with
  | zero =>
    have ha : u 0 < (a.val.val : ℝ) := a.property
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn ha
    have hq0 : (0 : ℚ) ≤ q := by exact_mod_cast (u_pos 0).le.trans h1.le
    have hq1 : q < 1 := (by exact_mod_cast h2 : q < a.val.val).trans a.val.property.2
    exact ⟨⟨⟨q, hq0, hq1⟩, h1⟩, by exact_mod_cast h2⟩
  | succ n =>
    have ha : u (n + 1) < (a.val.val : ℝ) ∧ (a.val.val : ℝ) < u n := a.property
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn ha.1
    have hq0 : (0 : ℚ) ≤ q := by exact_mod_cast (u_pos (n + 1)).le.trans h1.le
    have hq1 : q < 1 := (by exact_mod_cast h2 : q < a.val.val).trans a.val.property.2
    exact ⟨⟨⟨q, hq0, hq1⟩, h1, h2.trans ha.2⟩, by exact_mod_cast h2⟩

private lemma qPiece_noMaxOrder (n : ℕ) : NoMaxOrder (qPiece n) := by
  refine ⟨fun a ↦ ?_⟩
  cases n with
  | zero =>
    have ha : u 0 < (a.val.val : ℝ) := a.property
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn
      (show (a.val.val : ℝ) < 1 by exact_mod_cast a.val.property.2)
    have hq0 : (0 : ℚ) ≤ q := a.val.property.1.trans (by exact_mod_cast h1.le)
    have hq1 : q < 1 := by exact_mod_cast h2
    exact ⟨⟨⟨q, hq0, hq1⟩, ha.trans h1⟩, by exact_mod_cast h1⟩
  | succ n =>
    have ha : u (n + 1) < (a.val.val : ℝ) ∧ (a.val.val : ℝ) < u n := a.property
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn ha.2
    have hq0 : (0 : ℚ) ≤ q := a.val.property.1.trans (by exact_mod_cast h1.le)
    have hq1 : q < 1 := by exact_mod_cast h2.trans (u_lt_one n)
    exact ⟨⟨⟨q, hq0, hq1⟩, ha.1.trans h1, h2⟩, by exact_mod_cast h1⟩

private lemma rPiecePos_noMinOrder (k : ℕ) : NoMinOrder (rPiecePos k) := by
  refine ⟨fun a ↦ ?_⟩
  cases k with
  | zero =>
    have ha : u 0 < (a.val : ℝ) := a.property
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn ha
    exact ⟨⟨q, h1⟩, by exact_mod_cast h2⟩
  | succ k =>
    have ha : u (k + 1) < (a.val : ℝ) ∧ (a.val : ℝ) < u k := a.property
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn ha.1
    exact ⟨⟨q, h1, h2.trans ha.2⟩, by exact_mod_cast h2⟩

private lemma rPieceNeg_noMinOrder (k : ℕ) : NoMinOrder (rPieceNeg k) := by
  refine ⟨fun a ↦ ?_⟩
  cases k with
  | zero =>
    have ha : (a.val : ℝ) < -u 0 := a.property
    obtain ⟨q, _, h2⟩ := exists_rat_btwn (sub_one_lt (a.val : ℝ))
    exact ⟨⟨q, h2.trans ha⟩, by exact_mod_cast h2⟩
  | succ k =>
    have ha : -u k < (a.val : ℝ) ∧ (a.val : ℝ) < -u (k + 1) := a.property
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn ha.1
    exact ⟨⟨q, h1, h2.trans ha.2⟩, by exact_mod_cast h2⟩

private lemma rPiece_noMinOrder (n : ℕ) : NoMinOrder (rPiece n) := by
  by_cases h : n % 2 = 0
  · rw [rPiece, ite_eq_left h]; exact rPiecePos_noMinOrder _
  · rw [rPiece, ite_eq_right h]; exact rPieceNeg_noMinOrder _

private lemma rPiecePos_noMaxOrder (k : ℕ) : NoMaxOrder (rPiecePos k) := by
  refine ⟨fun a ↦ ?_⟩
  cases k with
  | zero =>
    have ha : u 0 < (a.val : ℝ) := a.property
    obtain ⟨q, h1, _⟩ := exists_rat_btwn (lt_add_one (a.val : ℝ))
    exact ⟨⟨q, ha.trans h1⟩, by exact_mod_cast h1⟩
  | succ k =>
    have ha : u (k + 1) < (a.val : ℝ) ∧ (a.val : ℝ) < u k := a.property
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn ha.2
    exact ⟨⟨q, ha.1.trans h1, h2⟩, by exact_mod_cast h1⟩

private lemma rPieceNeg_noMaxOrder (k : ℕ) : NoMaxOrder (rPieceNeg k) := by
  refine ⟨fun a ↦ ?_⟩
  cases k with
  | zero =>
    have ha : (a.val : ℝ) < -u 0 := a.property
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn ha
    exact ⟨⟨q, h2⟩, by exact_mod_cast h1⟩
  | succ k =>
    have ha : -u k < (a.val : ℝ) ∧ (a.val : ℝ) < -u (k + 1) := a.property
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn ha.2
    exact ⟨⟨q, ha.1.trans h1, h2⟩, by exact_mod_cast h1⟩

private lemma rPiece_noMaxOrder (n : ℕ) : NoMaxOrder (rPiece n) := by
  by_cases h : n % 2 = 0
  · rw [rPiece, ite_eq_left h]; exact rPiecePos_noMaxOrder _
  · rw [rPiece, ite_eq_right h]; exact rPieceNeg_noMaxOrder _

/-- Each nonzero point of `[0, 1) ∩ ℚ` belongs to a unique piece `qPiece n`. -/
private lemma existsUnique_qPiece {q : Ico (0 : ℚ) 1} (hq : q ≠ qIcoZero) :
    ∃! n : ℕ, q ∈ qPiece n := by
  have hqpos : (0 : ℝ) < (q.val : ℝ) := by
    have : (0 : ℚ) < q.val := lt_of_le_of_ne q.property.1 (fun h ↦ hq (Subtype.ext h.symm))
    exact_mod_cast this
  obtain ⟨m, hm⟩ := exists_u_lt hqpos
  let n := Nat.find (⟨m, hm⟩ : ∃ k, u k < (q.val : ℝ))
  have hn : u n < (q.val : ℝ) := Nat.find_spec (⟨m, hm⟩ : ∃ k, u k < (q.val : ℝ))
  refine ⟨n, ?_, fun k hk ↦ ?_⟩
  · dsimp only
    cases h : n with
    | zero => rw [h] at hn; exact hn
    | succ j =>
      rw [h] at hn
      refine ⟨hn, lt_of_le_of_ne ?_ (rat_ne_u q.val j)⟩
      have hmin : ¬ u j < (q.val : ℝ) :=
        Nat.find_min (⟨m, hm⟩ : ∃ k, u k < (q.val : ℝ)) (by omega)
      exact not_lt.1 hmin
  · dsimp only at hk
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have h1 : u k < (q.val : ℝ) := by
        cases k with
        | zero => exact hk
        | succ j => exact hk.1
      exact Nat.find_min (⟨m, hm⟩ : ∃ k, u k < (q.val : ℝ)) hlt h1
    · cases k with
      | zero => omega
      | succ j =>
        have hle : n ≤ j := Nat.lt_succ_iff.1 hgt
        have h1 : u j ≤ u n := u_strictAnti.antitone hle
        exact not_lt.2 h1 (hn.trans hk.2)

private lemma rPiecePos_gt_zero {k : ℕ} {q : ℚ} (hq : q ∈ rPiecePos k) : (0 : ℝ) < (q : ℝ) := by
  cases k with
  | zero => exact (u_pos 0).trans hq
  | succ j => exact (u_pos (j + 1)).trans hq.1

private lemma rPieceNeg_lt_zero {k : ℕ} {q : ℚ} (hq : q ∈ rPieceNeg k) : (q : ℝ) < 0 := by
  cases k with
  | zero => exact hq.trans (neg_lt_zero.2 (u_pos 0))
  | succ j => exact hq.2.trans (neg_lt_zero.2 (u_pos (j + 1)))

private lemma rPiecePos_u_lt {k : ℕ} {q : ℚ} (hq : q ∈ rPiecePos k) : u k < (q : ℝ) := by
  cases k with
  | zero => exact hq
  | succ j => exact hq.1

private lemma rPieceNeg_lt_neg_u {k : ℕ} {q : ℚ} (hq : q ∈ rPieceNeg k) : (q : ℝ) < -u k := by
  cases k with
  | zero => exact hq
  | succ j => exact hq.2

/-- Each nonzero rational belongs to a unique piece `rPiece n`. -/
private lemma existsUnique_rPiece {q : ℚ} (hq : q ≠ 0) : ∃! n : ℕ, q ∈ rPiece n := by
  have habs : (0 : ℝ) < |(q : ℝ)| := abs_pos.2 (by exact_mod_cast hq)
  obtain ⟨m, hm⟩ := exists_u_lt habs
  let k := Nat.find (⟨m, hm⟩ : ∃ j, u j < |(q : ℝ)|)
  have hk : u k < |(q : ℝ)| := Nat.find_spec (⟨m, hm⟩ : ∃ j, u j < |(q : ℝ)|)
  have hk_prev : ∀ j < k, |(q : ℝ)| < u j := fun j hj ↦ by
    have hnot : ¬ u j < |(q : ℝ)| := Nat.find_min (⟨m, hm⟩ : ∃ j, u j < |(q : ℝ)|) hj
    have hne : |(q : ℝ)| ≠ u j := by
      rcases lt_or_gt_of_ne (by exact_mod_cast hq : (q : ℝ) ≠ 0) with hneg | hpos
      · rw [abs_of_neg hneg]; intro h; exact rat_ne_neg_u q j (by linarith)
      · rw [abs_of_pos hpos]; exact rat_ne_u q j
    exact lt_of_le_of_ne (not_lt.1 hnot) hne
  rcases lt_or_gt_of_ne (by exact_mod_cast hq : (q : ℝ) ≠ 0) with hneg | hpos
  · refine ⟨2 * k + 1, ?_, fun n hn ↦ ?_⟩
    · dsimp only
      unfold rPiece
      rw [ite_eq_right (by omega), show (2 * k + 1) / 2 = k by omega]
      rw [abs_of_neg hneg] at hk
      cases h : k with
      | zero => rw [h] at hk; exact by change (q : ℝ) < -u 0; linarith
      | succ j =>
        have hp := hk_prev j (by omega)
        rw [abs_of_neg hneg] at hp
        rw [h] at hk
        exact ⟨by linarith, by linarith⟩
    · dsimp only at hn
      unfold rPiece at hn
      split_ifs at hn with hpar
      · linarith [rPiecePos_gt_zero hn]
      · have hdiv : n / 2 = k := by
          by_contra hne
          rcases lt_or_gt_of_ne hne with hlt | hgt
          · have h1 := rPieceNeg_lt_neg_u hn
            have hp := hk_prev (n / 2) hlt
            rw [abs_of_neg hneg] at hp
            linarith
          · have hsucc : ∃ j, n / 2 = j + 1 := ⟨n / 2 - 1, by omega⟩
            obtain ⟨j, hj⟩ := hsucc
            rw [hj] at hn
            have hle : u j ≤ u k := u_strictAnti.antitone (by omega)
            rw [abs_of_neg hneg] at hk
            linarith [hn.1]
        omega
  · refine ⟨2 * k, ?_, fun n hn ↦ ?_⟩
    · dsimp only
      unfold rPiece
      rw [ite_eq_left (by omega), show (2 * k) / 2 = k by omega]
      rw [abs_of_pos hpos] at hk
      cases h : k with
      | zero => rw [h] at hk; exact hk
      | succ j =>
        have hp := hk_prev j (by omega)
        rw [abs_of_pos hpos] at hp
        rw [h] at hk
        exact ⟨hk, hp⟩
    · dsimp only at hn
      unfold rPiece at hn
      split_ifs at hn with hpar
      · have hdiv : n / 2 = k := by
          by_contra hne
          rcases lt_or_gt_of_ne hne with hlt | hgt
          · have h1 := rPiecePos_u_lt hn
            have hp := hk_prev (n / 2) hlt
            rw [abs_of_pos hpos] at hp
            linarith
          · have hsucc : ∃ j, n / 2 = j + 1 := ⟨n / 2 - 1, by omega⟩
            obtain ⟨j, hj⟩ := hsucc
            rw [hj] at hn
            have hle : u j ≤ u k := u_strictAnti.antitone (by omega)
            rw [abs_of_pos hpos] at hk
            linarith [hn.2]
        omega
      · linarith [rPieceNeg_lt_zero hn]

/-- Order-isomorphism (hence homeomorphism) between the `n`-th pieces of `[0, 1) ∩ ℚ` and `ℚ`. -/
private def pieceHomeo (n : ℕ) : qPiece n ≃ₜ rPiece n :=
  haveI : Nonempty (qPiece n) := (qPiece_nonempty n).to_subtype
  haveI : Nonempty (rPiece n) := (rPiece_nonempty n).to_subtype
  haveI : DenselyOrdered (qPiece n) := qPiece_denselyOrdered n
  haveI : DenselyOrdered (rPiece n) := rPiece_denselyOrdered n
  haveI : NoMinOrder (qPiece n) := qPiece_noMinOrder n
  haveI : NoMaxOrder (qPiece n) := qPiece_noMaxOrder n
  haveI : NoMinOrder (rPiece n) := rPiece_noMinOrder n
  haveI : NoMaxOrder (rPiece n) := rPiece_noMaxOrder n
  haveI : (qPiece n).OrdConnected := ordConnected_qPiece n
  haveI : (rPiece n).OrdConnected := ordConnected_rPiece n
  (Order.iso_of_countable_dense (qPiece n) (rPiece n)).some.toHomeomorph

/-- `[0, 1) ∩ ℚ` is homeomorphic to `ℚ`. -/
private def qIcoHomeoRat : Ico (0 : ℚ) 1 ≃ₜ ℚ := by
  let fwd : Ico (0 : ℚ) 1 → ℚ := fun q ↦
    if h : q = qIcoZero then 0
    else
      let n := (existsUnique_qPiece h).choose
      let hn : q ∈ qPiece n := (existsUnique_qPiece h).choose_spec.1
      (pieceHomeo n ⟨q, hn⟩).val
  let bwd : ℚ → Ico (0 : ℚ) 1 := fun r ↦
    if h : r = 0 then qIcoZero
    else
      let n := (existsUnique_rPiece h).choose
      let hn : r ∈ rPiece n := (existsUnique_rPiece h).choose_spec.1
      ((pieceHomeo n).symm ⟨r, hn⟩).val
  have hfwd_piece : ∀ (n : ℕ) (q : Ico (0 : ℚ) 1) (hq : q ∈ qPiece n),
      fwd q = (pieceHomeo n ⟨q, hq⟩).val := by
    intro n q hq
    have hne : q ≠ qIcoZero := by
      rintro rfl
      cases n with
      | zero => exact not_lt.2 (u_pos 0).le (by simpa [qPiece, qIcoZero] using hq)
      | succ n => exact not_lt.2 (u_pos (n + 1)).le (by simpa [qPiece, qIcoZero] using hq.1)
    simp only [fwd, dite_eq_right hne]
    have heq : (existsUnique_qPiece hne).choose = n :=
      ((existsUnique_qPiece hne).choose_spec.2 n hq).symm
    cases heq
    rfl
  have hbwd_piece : ∀ (n : ℕ) (r : ℚ) (hr : r ∈ rPiece n),
      bwd r = ((pieceHomeo n).symm ⟨r, hr⟩).val := by
    intro n r hr
    have hne : r ≠ 0 := by
      rintro rfl
      unfold rPiece at hr
      split_ifs at hr
      · exact lt_irrefl (0 : ℝ) (by simpa using rPiecePos_gt_zero hr)
      · exact lt_irrefl (0 : ℝ) (by simpa using rPieceNeg_lt_zero hr)
    simp only [bwd, dite_eq_right hne]
    have heq : (existsUnique_rPiece hne).choose = n :=
      ((existsUnique_rPiece hne).choose_spec.2 n hr).symm
    cases heq
    rfl
  have hleft : LeftInverse bwd fwd := by
    intro q
    by_cases hq : q = qIcoZero
    · subst hq; simp [fwd, bwd]
    · obtain ⟨n, hn, _⟩ := existsUnique_qPiece hq
      rw [hfwd_piece n q hn, hbwd_piece n _ (pieceHomeo n ⟨q, hn⟩).property]
      simp
  have hright : RightInverse bwd fwd := by
    intro r
    by_cases hr : r = 0
    · subst hr; simp [fwd, bwd]
    · obtain ⟨n, hn, _⟩ := existsUnique_rPiece hr
      rw [hbwd_piece n r hn, hfwd_piece n _ ((pieceHomeo n).symm ⟨r, hn⟩).property]
      simp
  have hcont_fwd : Continuous fwd := by
    rw [continuous_iff_continuousAt]
    intro q
    by_cases hq : q = qIcoZero
    · subst hq
      have hfwd0 : fwd qIcoZero = 0 := by simp [fwd]
      rw [ContinuousAt, hfwd0]
      intro U hU
      rw [Filter.mem_map]
      obtain ⟨⟨a, b⟩, ⟨ha, hb⟩, hsub⟩ := (nhds_basis_Ioo (0 : ℚ)).mem_iff.1 hU
      have hε : (0 : ℝ) < min (-(a : ℝ)) (b : ℝ) :=
        lt_min (neg_pos.2 (by exact_mod_cast ha)) (by exact_mod_cast hb)
      obtain ⟨k, hk⟩ := exists_u_lt hε
      obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (u_pos (2 * k + 2))
      have hr0 : (0 : ℚ) ≤ r := by exact_mod_cast hr1.le
      have hr_lt1 : r < 1 := by exact_mod_cast hr2.trans (u_lt_one (2 * k + 2))
      refine mem_of_superset (Iio_mem_nhds (show qIcoZero < ⟨r, hr0, hr_lt1⟩ from by
        exact_mod_cast hr1)) fun x hx ↦ hsub ?_
      by_cases hx0 : x = qIcoZero
      · subst hx0; rw [hfwd0]; exact ⟨ha, hb⟩
      · obtain ⟨n, hn, _⟩ := existsUnique_qPiece hx0
        have hxlt : (x.val : ℝ) < u (2 * k + 2) :=
          (by exact_mod_cast hx : (x.val : ℝ) < r).trans hr2
        have hn_ge : 2 * k + 2 < n := by
          by_contra hle
          push Not at hle
          have hxu : u n < (x.val : ℝ) := by
            cases n with
            | zero => exact hn
            | succ j => exact hn.1
          linarith [u_strictAnti.antitone hle]
        have hmem : fwd x ∈ rPiece n := by
          rw [hfwd_piece n x hn]; exact (pieceHomeo n ⟨x, hn⟩).property
        have hsucc : ∃ j, n / 2 = j + 1 ∧ k ≤ j := ⟨n / 2 - 1, by omega, by omega⟩
        obtain ⟨j, hj, hkj⟩ := hsucc
        have habs : |(fwd x : ℝ)| < u k := by
          unfold rPiece at hmem
          split_ifs at hmem
          · rw [hj] at hmem
            rw [abs_of_pos ((u_pos (j + 1)).trans hmem.1)]
            exact hmem.2.trans_le (u_strictAnti.antitone hkj)
          · rw [hj] at hmem
            rw [abs_of_neg (hmem.2.trans (neg_lt_zero.2 (u_pos (j + 1))))]
            linarith [u_strictAnti.antitone hkj, hmem.1]
        have hbound : |(fwd x : ℝ)| < min (-(a : ℝ)) (b : ℝ) := habs.trans hk
        have hlt1 : (a : ℝ) < (fwd x : ℝ) := by
          have h1 := (abs_lt.1 hbound).1
          have h2 := min_le_left (-(a : ℝ)) (b : ℝ)
          linarith
        have hlt2 : (fwd x : ℝ) < (b : ℝ) :=
          lt_of_lt_of_le (abs_lt.1 hbound).2 (min_le_right _ _)
        exact ⟨by exact_mod_cast hlt1, by exact_mod_cast hlt2⟩
    · obtain ⟨n, hn, _⟩ := existsUnique_qPiece hq
      have hcomp : ContinuousAt (fun x : qPiece n ↦ (pieceHomeo n x).val) ⟨q, hn⟩ :=
        (continuous_subtypeVal.comp (pieceHomeo n).continuous).continuousAt
      have hopen : IsOpenEmbedding (Subtype.val : qPiece n → Ico (0 : ℚ) 1) :=
        (isOpen_qPiece n).isOpenEmbedding_subtypeVal
      have hcont_at : ContinuousAt (fwd ∘ (Subtype.val : qPiece n → Ico (0 : ℚ) 1)) ⟨q, hn⟩ := by
        refine hcomp.congr ?_
        filter_upwards with x
        exact (hfwd_piece n x.val x.property).symm
      exact hopen.continuousAt_iff.1 hcont_at
  have hcont_bwd : Continuous bwd := by
    rw [continuous_iff_continuousAt]
    intro r
    by_cases hr : r = 0
    · subst hr
      have hbwd0 : bwd 0 = qIcoZero := by simp [bwd]
      rw [ContinuousAt, hbwd0]
      intro U hU
      rw [Filter.mem_map]
      rw [nhds_subtype_eq_comap] at hU
      obtain ⟨V, hV, hVU⟩ := Filter.mem_comap.1 hU
      obtain ⟨⟨a, b⟩, ⟨ha, hb⟩, hsub⟩ := (nhds_basis_Ioo (0 : ℚ)).mem_iff.1 hV
      have hε : (0 : ℝ) < (b : ℝ) := by exact_mod_cast hb
      obtain ⟨m, hm⟩ := exists_u_lt hε
      obtain ⟨δ, hδ1, hδ2⟩ := exists_rat_btwn (u_pos (m + 1))
      refine mem_of_superset (Ioo_mem_nhds (by exact_mod_cast neg_lt_zero.2 hδ1 : -δ < 0)
        (by exact_mod_cast hδ1 : (0 : ℚ) < δ)) fun y hy ↦ hVU (hsub ?_)
      by_cases hy0 : y = 0
      · subst hy0; rw [hbwd0]; exact ⟨ha, hb⟩
      · obtain ⟨n, hn, _⟩ := existsUnique_rPiece hy0
        have hylt : |(y : ℝ)| < u (m + 1) := by
          have h1 : -(δ : ℝ) < (y : ℝ) := by exact_mod_cast hy.1
          have h2 : (y : ℝ) < (δ : ℝ) := by exact_mod_cast hy.2
          exact (abs_lt.2 ⟨h1, h2⟩).trans hδ2
        have hn_ge : m + 1 < n / 2 := by
          by_contra hle
          push Not at hle
          have hyu : u (n / 2) < |(y : ℝ)| := by
            unfold rPiece at hn
            split_ifs at hn
            · rw [abs_of_pos (rPiecePos_gt_zero hn)]; exact rPiecePos_u_lt hn
            · rw [abs_of_neg (rPieceNeg_lt_zero hn)]; linarith [rPieceNeg_lt_neg_u hn]
          linarith [u_strictAnti.antitone hle]
        have hmem : bwd y ∈ qPiece n := by
          rw [hbwd_piece n y hn]; exact ((pieceHomeo n).symm ⟨y, hn⟩).property
        have hlt : ((bwd y).val : ℝ) < u m := by
          cases n with
          | zero => omega
          | succ j =>
            have hmj : m ≤ j := by omega
            exact hmem.2.trans_le (u_strictAnti.antitone hmj)
        exact ⟨lt_of_lt_of_le ha (bwd y).property.1, by exact_mod_cast hlt.trans hm⟩
    · obtain ⟨n, hn, _⟩ := existsUnique_rPiece hr
      have hcomp : ContinuousAt (fun y : rPiece n ↦ ((pieceHomeo n).symm y).val) ⟨r, hn⟩ :=
        (continuous_subtypeVal.comp (pieceHomeo n).symm.continuous).continuousAt
      have hopen : IsOpenEmbedding (Subtype.val : rPiece n → ℚ) :=
        (isOpen_rPiece n).isOpenEmbedding_subtypeVal
      have hcont_at : ContinuousAt (bwd ∘ (Subtype.val : rPiece n → ℚ)) ⟨r, hn⟩ := by
        refine hcomp.congr ?_
        filter_upwards with y
        exact (hbwd_piece n y.val y.property).symm
      exact hopen.continuousAt_iff.1 hcont_at
  exact ⟨⟨fwd, bwd, hleft, hright⟩, hcont_fwd, hcont_bwd⟩

/-- Clopen initial segment of `LongRationalRay` bounded by the irrational cut `(α, u 0)`. -/
private def cut (α : OmegaOne) : Set LongRationalRay :=
  {p | (ofLex p).1 < α ∨ ((ofLex p).1 = α ∧ ((ofLex p).2.val : ℝ) < u 0)}

private lemma cut_isLowerSet (α : OmegaOne) : IsLowerSet (cut α) := by
  intro p q hqp hp
  obtain ⟨⟨β, r⟩, rfl⟩ := toLex.surjective p
  obtain ⟨⟨γ, s⟩, rfl⟩ := toLex.surjective q
  rcases toLex_le_toLex.1 hqp with hγβ | ⟨rfl, hsr⟩
  · rcases hp with hβα | ⟨rfl, _⟩
    · exact Or.inl (hγβ.trans hβα)
    · exact Or.inl hγβ
  · rcases hp with hβα | ⟨rfl, hr⟩
    · exact Or.inl hβα
    · exact Or.inr ⟨rfl, lt_of_le_of_lt (by exact_mod_cast hsr) hr⟩

private lemma cut_ordConnected (α : OmegaOne) : (cut α).OrdConnected :=
  ⟨fun _ _ _ hb _ hc ↦ cut_isLowerSet α hc.2 hb⟩

private lemma isOpen_cut (α : OmegaOne) : IsOpen (cut α) := by
  rw [isOpen_iff_mem_nhds]
  intro p hp
  obtain ⟨⟨β, r⟩, rfl⟩ := toLex.surjective p
  rcases hp with hβα | ⟨rfl, hr⟩
  · refine mem_of_superset (Iio_mem_nhds (toLex_lt_toLex.2 (Or.inl hβα) :
      toLex (β, r) < toLex (α, qIcoZero))) fun z hz ↦ ?_
    obtain ⟨⟨γ, s⟩, rfl⟩ := toLex.surjective z
    rcases toLex_lt_toLex.1 hz with hγα | ⟨rfl, hs⟩
    · exact Or.inl hγα
    · exact absurd hs (not_lt.2 (qIcoZero_le s))
  · obtain ⟨q, h1, h2⟩ := exists_rat_btwn hr
    have hq0 : (0 : ℚ) ≤ q := r.property.1.trans (by exact_mod_cast h1.le)
    have hq1 : q < 1 := by exact_mod_cast h2.trans (u_lt_one 0)
    let p' : LongRationalRay := toLex (β, ⟨q, hq0, hq1⟩)
    have hp' : p' ∈ cut β := Or.inr ⟨rfl, h2⟩
    refine mem_of_superset (Iio_mem_nhds (toLex_lt_toLex.2 (Or.inr ⟨rfl, by exact_mod_cast h1⟩) :
      toLex (β, r) < p')) fun z hz ↦ cut_isLowerSet β hz.le hp'

private lemma isClosed_cut (α : OmegaOne) : IsClosed (cut α) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro p hp
  obtain ⟨⟨β, r⟩, rfl⟩ := toLex.surjective p
  have hnot : ¬ (β < α) ∧ (β = α → ¬ ((r.val : ℝ) < u 0)) := by
    simpa [cut] using hp
  rcases lt_or_eq_of_le (not_lt.1 hnot.1) with hαβ | rfl
  · let q34 : Ico (0 : ℚ) 1 := ⟨3 / 4, by norm_num, by norm_num⟩
    refine mem_of_superset (Ioi_mem_nhds (toLex_lt_toLex.2 (Or.inl hαβ) :
      toLex (α, q34) < toLex (β, r))) fun z hz hzc ↦ ?_
    obtain ⟨⟨γ, s⟩, rfl⟩ := toLex.surjective z
    rcases toLex_lt_toLex.1 hz with hαγ | ⟨rfl, h34s⟩
    · rcases hzc with hγα | ⟨rfl, _⟩
      · exact lt_asymm hαγ hγα
      · exact lt_irrefl _ hαγ
    · rcases hzc with hlt | ⟨_, hsu⟩
      · exact lt_irrefl _ hlt
      · have h34s' : (3 / 4 : ℝ) < (s.val : ℝ) := by
          have hq : ((3 / 4 : ℚ) : ℝ) < (s.val : ℝ) := by
            exact_mod_cast (show (3 / 4 : ℚ) < s.val from h34s)
          norm_num at hq
          exact hq
        have hsu' : (s.val : ℝ) < u 0 := hsu
        linarith [u_zero_lt_three_quarters]
  · have hru : u 0 < (r.val : ℝ) :=
      lt_of_le_of_ne (not_lt.1 (hnot.2 rfl)) (rat_ne_u r.val 0).symm
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn hru
    have hq0 : (0 : ℚ) ≤ q := by exact_mod_cast (u_pos 0).le.trans h1.le
    have hq1 : q < 1 := (by exact_mod_cast h2 : q < r.val).trans r.property.2
    let p' : LongRationalRay := toLex (α, ⟨q, hq0, hq1⟩)
    refine mem_of_superset (Ioi_mem_nhds (toLex_lt_toLex.2 (Or.inr ⟨rfl, by exact_mod_cast h2⟩) :
      p' < toLex (α, r))) fun z hz hzc ↦ ?_
    have hp'c : p' ∈ cut α := cut_isLowerSet α hz.le hzc
    rcases hp'c with hlt | ⟨_, hqlt⟩
    · exact lt_irrefl _ hlt
    · exact lt_asymm h1 hqlt

private lemma isClopen_cut (α : OmegaOne) : IsClopen (cut α) :=
  ⟨isClosed_cut α, isOpen_cut α⟩

private lemma bot_mem_cut (α : OmegaOne) : (⊥ : LongRationalRay) ∈ cut α := by
  by_cases h : (⊥ : OmegaOne) < α
  · exact Or.inl h
  · have hα : α = ⊥ := le_antisymm (not_lt.1 h) bot_le
    subst hα
    refine Or.inr ⟨rfl, ?_⟩
    have h0 : ((ofLex (⊥ : LongRationalRay)).2.val : ℝ) = 0 := by
      change ((0 : ℚ) : ℝ) = 0
      norm_num
    rw [h0]
    exact u_pos 0

private def cutPos (α : OmegaOne) : Set (cut α) := {p | p.val ≠ ⊥}
private def qIcoPos : Set (Ico (0 : ℚ) 1) := {q | q ≠ qIcoZero}

private lemma countable_cutPos (α : OmegaOne) : Countable (cutPos α) := by
  have hsub : cut α ⊆ Iio (toLex (Order.succ α, qIcoZero)) := by
    intro p hp
    obtain ⟨⟨β, r⟩, rfl⟩ := toLex.surjective p
    rcases hp with hβα | ⟨rfl, _⟩
    · exact toLex_lt_toLex.2 (Or.inl (hβα.trans (Order.lt_succ α)))
    · exact toLex_lt_toLex.2 (Or.inl (Order.lt_succ β))
  have : Countable (cut α) := ((countable_Iio _).mono hsub).to_subtype
  infer_instance

private lemma nonempty_cutPos (α : OmegaOne) : Nonempty (cutPos α) := by
  obtain ⟨q, h1, h2⟩ := exists_rat_btwn (u_pos 0)
  have hq0 : (0 : ℚ) ≤ q := by exact_mod_cast h1.le
  have hq1 : q < 1 := by exact_mod_cast h2.trans (u_lt_one 0)
  let p : LongRationalRay := toLex (⊥, ⟨q, hq0, hq1⟩)
  have hp : p ∈ cut α := by
    by_cases h : (⊥ : OmegaOne) < α
    · exact Or.inl h
    · have hα : α = ⊥ := le_antisymm (not_lt.1 h) bot_le
      subst hα; exact Or.inr ⟨rfl, h2⟩
  have hne : p ≠ ⊥ := ne_of_gt (toLex_lt_toLex.2 (Or.inr ⟨rfl, by exact_mod_cast h1⟩))
  exact ⟨⟨⟨p, hp⟩, hne⟩⟩

private lemma nonempty_qIcoPos : Nonempty qIcoPos :=
  ⟨⟨qIcoHalf, ne_of_gt (show (0 : ℚ) < 1 / 2 by norm_num)⟩⟩

private lemma denselyOrdered_cutPos (α : OmegaOne) : DenselyOrdered (cutPos α) := by
  refine ⟨fun a b hab ↦ ?_⟩
  obtain ⟨⟨β, r⟩, ha⟩ := toLex.surjective a.val.val
  obtain ⟨⟨γ, s⟩, hb⟩ := toLex.surjective b.val.val
  have hlt : toLex (β, r) < toLex (γ, s) := by simpa [ha, hb] using hab
  rcases toLex_lt_toLex.1 hlt with hβγ | ⟨rfl, hrs⟩
  · obtain ⟨q, h1, h2⟩ := exists_rat_btwn (show (r.val : ℝ) < 1 by exact_mod_cast r.property.2)
    let c : LongRationalRay := toLex (β, ⟨q, r.property.1.trans (by exact_mod_cast h1.le),
      by exact_mod_cast h2⟩)
    have hlt1 : a.val.val < c := by
      rw [← ha]; exact toLex_lt_toLex.2 (Or.inr ⟨rfl, by exact_mod_cast h1⟩)
    have hlt2 : c < b.val.val := by
      rw [← hb]; exact toLex_lt_toLex.2 (Or.inl hβγ)
    have hc : c ∈ cut α := cut_isLowerSet α hlt2.le b.val.property
    exact ⟨⟨⟨c, hc⟩, ne_of_gt (lt_of_le_of_lt bot_le hlt1)⟩, hlt1, hlt2⟩
  · obtain ⟨q, h1, h2⟩ := exists_rat_btwn
      (show (r.val : ℝ) < (s.val : ℝ) by exact_mod_cast hrs)
    let c : LongRationalRay := toLex (β, ⟨q, r.property.1.trans (by exact_mod_cast h1.le),
      (by exact_mod_cast h2 : q < s.val).trans s.property.2⟩)
    have hlt1 : a.val.val < c := by
      rw [← ha]; exact toLex_lt_toLex.2 (Or.inr ⟨rfl, by exact_mod_cast h1⟩)
    have hlt2 : c < b.val.val := by
      rw [← hb]; exact toLex_lt_toLex.2 (Or.inr ⟨rfl, by exact_mod_cast h2⟩)
    have hc : c ∈ cut α := cut_isLowerSet α hlt2.le b.val.property
    exact ⟨⟨⟨c, hc⟩, ne_of_gt (lt_of_le_of_lt bot_le hlt1)⟩, hlt1, hlt2⟩

private lemma denselyOrdered_qIcoPos : DenselyOrdered qIcoPos := by
  refine ⟨fun a b hab ↦ ?_⟩
  obtain ⟨q, h1, h2⟩ := exists_rat_btwn
    (show (a.val.val : ℝ) < (b.val.val : ℝ) by exact_mod_cast hab)
  let c : Ico (0 : ℚ) 1 := ⟨q, a.val.property.1.trans (by exact_mod_cast h1.le),
    (by exact_mod_cast h2 : q < b.val.val).trans b.val.property.2⟩
  have hc : c ≠ qIcoZero := ne_of_gt (lt_of_le_of_lt a.val.property.1 (by exact_mod_cast h1))
  exact ⟨⟨c, hc⟩, by exact_mod_cast h1, by exact_mod_cast h2⟩

private lemma noMinOrder_cutPos (α : OmegaOne) : NoMinOrder (cutPos α) := by
  refine ⟨fun a ↦ ?_⟩
  have hgt : (⊥ : LongRationalRay) < a.val.val := lt_of_le_of_ne bot_le a.property.symm
  obtain ⟨⟨β, r⟩, ha⟩ := toLex.surjective a.val.val
  rw [← ha] at hgt
  rcases toLex_lt_toLex.1 hgt with hβ | ⟨hβ, hr⟩
  · obtain ⟨q, h1, h2⟩ := exists_rat_btwn (u_pos 0)
    let c : LongRationalRay := toLex (⊥, ⟨q, by exact_mod_cast h1.le,
      by exact_mod_cast h2.trans (u_lt_one 0)⟩)
    have hlt : c < a.val.val := by rw [← ha]; exact toLex_lt_toLex.2 (Or.inl hβ)
    have hc : c ∈ cut α := cut_isLowerSet α hlt.le a.val.property
    exact ⟨⟨⟨c, hc⟩, ne_of_gt (toLex_lt_toLex.2 (Or.inr ⟨rfl, by exact_mod_cast h1⟩))⟩, hlt⟩
  · obtain ⟨q, h1, h2⟩ := exists_rat_btwn (show (0 : ℝ) < (r.val : ℝ) by exact_mod_cast hr)
    let c : LongRationalRay := toLex (⊥, ⟨q, by exact_mod_cast h1.le,
      (by exact_mod_cast h2 : q < r.val).trans r.property.2⟩)
    have hlt : c < a.val.val := by
      rw [← ha]
      have hβ' : (⊥ : OmegaOne) = β := hβ
      rw [← hβ']
      exact toLex_lt_toLex.2 (Or.inr ⟨rfl, by exact_mod_cast h2⟩)
    have hc : c ∈ cut α := cut_isLowerSet α hlt.le a.val.property
    exact ⟨⟨⟨c, hc⟩, ne_of_gt (toLex_lt_toLex.2 (Or.inr ⟨rfl, by exact_mod_cast h1⟩))⟩, hlt⟩

private lemma noMaxOrder_cutPos (α : OmegaOne) : NoMaxOrder (cutPos α) := by
  refine ⟨fun a ↦ ?_⟩
  obtain ⟨⟨β, r⟩, ha⟩ := toLex.surjective a.val.val
  have hmem : toLex (β, r) ∈ cut α := ha ▸ a.val.property
  rcases hmem with hβα | ⟨rfl, hr⟩
  · obtain ⟨q, h1, h2⟩ := exists_rat_btwn (show (r.val : ℝ) < 1 by exact_mod_cast r.property.2)
    let c : LongRationalRay := toLex (β, ⟨q, r.property.1.trans (by exact_mod_cast h1.le),
      by exact_mod_cast h2⟩)
    have hlt : a.val.val < c := by
      rw [← ha]; exact toLex_lt_toLex.2 (Or.inr ⟨rfl, by exact_mod_cast h1⟩)
    exact ⟨⟨⟨c, Or.inl hβα⟩, ne_of_gt (lt_of_le_of_lt bot_le hlt)⟩, hlt⟩
  · obtain ⟨q, h1, h2⟩ := exists_rat_btwn hr
    let c : LongRationalRay := toLex (β, ⟨q, r.property.1.trans (by exact_mod_cast h1.le),
      by exact_mod_cast h2.trans (u_lt_one 0)⟩)
    have hlt : a.val.val < c := by
      rw [← ha]; exact toLex_lt_toLex.2 (Or.inr ⟨rfl, by exact_mod_cast h1⟩)
    exact ⟨⟨⟨c, Or.inr ⟨rfl, h2⟩⟩, ne_of_gt (lt_of_le_of_lt bot_le hlt)⟩, hlt⟩

private lemma noMinOrder_qIcoPos : NoMinOrder qIcoPos := by
  refine ⟨fun a ↦ ?_⟩
  have hpos : (0 : ℝ) < (a.val.val : ℝ) := by
    have : (0 : ℚ) < a.val.val :=
      lt_of_le_of_ne a.val.property.1 (fun h ↦ a.property (Subtype.ext h.symm))
    exact_mod_cast this
  obtain ⟨q, h1, h2⟩ := exists_rat_btwn hpos
  exact ⟨⟨⟨q, by exact_mod_cast h1.le,
    (by exact_mod_cast h2 : q < a.val.val).trans a.val.property.2⟩,
    ne_of_gt (by exact_mod_cast h1)⟩, by exact_mod_cast h2⟩

private lemma noMaxOrder_qIcoPos : NoMaxOrder qIcoPos := by
  refine ⟨fun a ↦ ?_⟩
  obtain ⟨q, h1, h2⟩ := exists_rat_btwn
    (show (a.val.val : ℝ) < 1 by exact_mod_cast a.val.property.2)
  exact ⟨⟨⟨q, a.val.property.1.trans (by exact_mod_cast h1.le), by exact_mod_cast h2⟩,
    ne_of_gt (lt_of_le_of_lt a.val.property.1 (by exact_mod_cast h1))⟩, by exact_mod_cast h1⟩

/-- `cut α` is order-isomorphic to `[0, 1) ∩ ℚ`. -/
private def cutOrderIso (α : OmegaOne) : cut α ≃o Ico (0 : ℚ) 1 := by
  haveI : Countable (cutPos α) := countable_cutPos α
  haveI : Nonempty (cutPos α) := nonempty_cutPos α
  haveI : Nonempty qIcoPos := nonempty_qIcoPos
  haveI : DenselyOrdered (cutPos α) := denselyOrdered_cutPos α
  haveI : DenselyOrdered qIcoPos := denselyOrdered_qIcoPos
  haveI : NoMinOrder (cutPos α) := noMinOrder_cutPos α
  haveI : NoMaxOrder (cutPos α) := noMaxOrder_cutPos α
  haveI : NoMinOrder qIcoPos := noMinOrder_qIcoPos
  haveI : NoMaxOrder qIcoPos := noMaxOrder_qIcoPos
  let e : cutPos α ≃o qIcoPos := (Order.iso_of_countable_dense (cutPos α) qIcoPos).some
  let toFun : cut α → Ico (0 : ℚ) 1 := fun p ↦
    if h : p.val = ⊥ then qIcoZero else (e ⟨p, h⟩).val
  let invFun : Ico (0 : ℚ) 1 → cut α := fun q ↦
    if h : q = qIcoZero then ⟨⊥, bot_mem_cut α⟩ else (e.symm ⟨q, h⟩).val
  have hleft : LeftInverse invFun toFun := fun p ↦ by
    by_cases hp : p.val = ⊥
    · simp only [toFun, invFun, dite_eq_left hp, dite_eq_left rfl]; exact Subtype.ext hp.symm
    · simp only [toFun, dite_eq_right hp]
      have hne : (e ⟨p, hp⟩).val ≠ qIcoZero := (e ⟨p, hp⟩).property
      simp only [invFun, dite_eq_right hne]
      exact congrArg Subtype.val (e.symm_apply_apply ⟨p, hp⟩)
  have hright : RightInverse invFun toFun := fun q ↦ by
    by_cases hq : q = qIcoZero
    · simp [toFun, invFun, hq]
    · simp only [invFun, dite_eq_right hq]
      have hne : (e.symm ⟨q, hq⟩).val.val ≠ ⊥ := (e.symm ⟨q, hq⟩).property
      simp only [toFun, dite_eq_right hne]
      exact congrArg Subtype.val (e.apply_symm_apply ⟨q, hq⟩)
  refine ⟨⟨toFun, invFun, hleft, hright⟩, fun {p₁ p₂} ↦ ?_⟩
  by_cases h1 : p₁.val = ⊥ <;> by_cases h2 : p₂.val = ⊥
  · have h12 : p₁ = p₂ := Subtype.ext (h1.trans h2.symm)
    subst h12
    simp
  · have hle1 : toFun p₁ ≤ toFun p₂ := by
      simp only [toFun, dite_eq_left h1]
      exact qIcoZero_le _
    have hle2 : p₁ ≤ p₂ := by
      change p₁.val ≤ p₂.val
      rw [h1]; exact bot_le
    exact iff_of_true hle1 hle2
  · have hnot1 : ¬ toFun p₁ ≤ toFun p₂ := by
      simp only [toFun, dite_eq_right h1, dite_eq_left h2]
      exact not_le.2 (lt_of_le_of_ne (qIcoZero_le _) (Ne.symm (e ⟨p₁, h1⟩).property))
    have hnot2 : ¬ p₁ ≤ p₂ := by
      intro hle
      exact h1 (le_antisymm (by simpa [h2] using (show p₁.val ≤ p₂.val from hle)) bot_le)
    exact iff_of_false hnot1 hnot2
  · change toFun p₁ ≤ toFun p₂ ↔ p₁ ≤ p₂
    have hf1 : toFun p₁ = (e ⟨p₁, h1⟩).val := dite_eq_right h1
    have hf2 : toFun p₂ = (e ⟨p₂, h2⟩).val := dite_eq_right h2
    rw [hf1, hf2]
    exact e.le_iff_le

/-- `cut α` is homeomorphic to `ℚ`. -/
private def cutHomeoRat (α : OmegaOne) : cut α ≃ₜ ℚ :=
  haveI : (cut α).OrdConnected := cut_ordConnected α
  (cutOrderIso α).toHomeomorph.trans qIcoHomeoRat

/-- Extend a homeomorphism of a clopen set by the identity outside. -/
private def extendClopenHomeo {X : Type*} [TopologicalSpace X] {U : Set X} (hU : IsClopen U)
    (e : U ≃ₜ U) : X ≃ₜ X := by
  classical
  let f : X → X := fun x ↦ if h : x ∈ U then (e ⟨x, h⟩).val else x
  let g : X → X := fun x ↦ if h : x ∈ U then (e.symm ⟨x, h⟩).val else x
  have hleft : LeftInverse g f := fun x ↦ by
    by_cases hx : x ∈ U
    · simp [f, g, hx, (e ⟨x, hx⟩).property]
    · simp [f, g, hx]
  have hright : RightInverse g f := fun x ↦ by
    by_cases hx : x ∈ U
    · simp [f, g, hx, (e.symm ⟨x, hx⟩).property]
    · simp [f, g, hx]
  have hcont : ∀ (h : U ≃ₜ U),
      Continuous (fun x ↦ if hx : x ∈ U then (h ⟨x, hx⟩).val else x) := by
    intro h
    rw [continuous_iff_continuousAt]
    intro x
    by_cases hx : x ∈ U
    · have hopen : IsOpenEmbedding (Subtype.val : U → X) := hU.2.isOpenEmbedding_subtypeVal
      have hc : ContinuousAt ((fun z ↦ if hz : z ∈ U then (h ⟨z, hz⟩).val else z) ∘
          (Subtype.val : U → X)) ⟨x, hx⟩ := by
        refine (continuous_subtypeVal.comp h.continuous).continuousAt.congr ?_
        filter_upwards with z
        simp [z.property]
      exact hopen.continuousAt_iff.1 hc
    · refine continuousAt_id.congr ?_
      filter_upwards [hU.1.isOpen_compl.mem_nhds hx] with z hz
      simp only [id_eq, dite_eq_right (show z ∉ U from hz)]
  exact ⟨⟨f, g, hleft, hright⟩, hcont e, hcont e.symm⟩

private lemma extendClopenHomeo_apply_of_mem {X : Type*} [TopologicalSpace X] {U : Set X}
    (hU : IsClopen U) (e : U ≃ₜ U) {x : X} (hx : x ∈ U) :
    extendClopenHomeo hU e x = (e ⟨x, hx⟩).val :=
  dite_eq_left hx

/-- The long rational ray is homogeneous. -/
instance instHomogeneousSpace : HomogeneousSpace LongRationalRay := by
  refine ⟨fun x y ↦ ?_⟩
  let α : OmegaOne := Order.succ (max (ofLex x).1 (ofLex y).1)
  have hx : x ∈ cut α := Or.inl (lt_of_le_of_lt (le_max_left _ _) (Order.lt_succ _))
  have hy : y ∈ cut α := Or.inl (lt_of_le_of_lt (le_max_right _ _) (Order.lt_succ _))
  let φ := cutHomeoRat α
  let trans : ℚ ≃ₜ ℚ := Homeomorph.addRight (φ ⟨y, hy⟩ - φ ⟨x, hx⟩)
  let e : cut α ≃ₜ cut α := (φ.trans trans).trans φ.symm
  refine ⟨extendClopenHomeo (isClopen_cut α) e, ?_⟩
  rw [extendClopenHomeo_apply_of_mem (isClopen_cut α) e hx]
  have h1 : φ ⟨x, hx⟩ + (φ ⟨y, hy⟩ - φ ⟨x, hx⟩) = φ ⟨y, hy⟩ := by ring
  change (φ.symm (φ ⟨x, hx⟩ + (φ ⟨y, hy⟩ - φ ⟨x, hx⟩))).val = y
  rw [h1, φ.symm_apply_apply]

end Homogeneity

end LongRationalRay

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
section _Consolidated_006

/-!
# Attaching the legs of the punctured Knaster–Kuratowski fan

Every clopen subset of the parameter space contains entire legs. Attaching the
upper portion of each leg connects the cap, while a truncated height function
still varies on its lower portion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology

namespace TopologyByExample.UltrafilterCap

variable {Y R : Type*} [TopologicalSpace Y] [TopologicalSpace R]

/-- Attach along the marked subset of the first summand and the entire second summand. -/
def marks (H : Set Y) (R : Type*) : Set (Y ⊕ R) := {x | Sum.elim (· ∈ H) (fun _ ↦ True) x}

/-- Each nonempty clopen subset meets the extended attachment set. -/
theorem sumHits {H : Set Y} (hits : ∀ s : Set Y, IsClopen s → s.Nonempty → (s ∩ H).Nonempty)
    (s : Set (Y ⊕ R)) (hs : IsClopen s) (hne : s.Nonempty) : (s ∩ marks H R).Nonempty := by
  obtain ⟨x|x,hx⟩ := hne
  · obtain ⟨a,ha,ha'⟩ := hits _ (hs.preimage continuous_inl) ⟨x,hx⟩
    exact ⟨Sum.inl a,ha,ha'⟩
  · exact ⟨Sum.inr x,hx,trivial⟩

/-- An attached closed summand transfers failure of countable metacompactness. -/
theorem not_countablyMetacompact_sum (H : Set Y) (hR : ¬ CountablyMetacompactSpace R) :
    ¬ CountablyMetacompactSpace (UltrafilterCap (marks H R)) := by
  intro h
  exact hR (((isClosedEmbedding_basePt (K := marks H R)).comp
    (IsClosedEmbedding.inr (X := Y) (Y := R))).countablyMetacompactSpace)

/-- Upper portion of the punctured fan in leg coordinates. -/
def fanMarks : Set KnasterKuratowski.params := {q | (1:ℝ)/4 ≤ q.val.2}

private theorem fanHits (s : Set KnasterKuratowski.params) (hs : IsClopen s)
    (hne : s.Nonempty) : (s ∩ fanMarks).Nonempty := by
  obtain ⟨q,hq⟩ := hne
  obtain ⟨y,hy,hy₁,hy₂,_⟩ := KnasterKuratowski.exists_height_gt
    (q.val.1 ∈ KnasterKuratowski.endpoints) (y := (1:ℝ)/4) (by norm_num) one_pos
  let r : KnasterKuratowski.params := ⟨(q.val.1,y),q.property.1,⟨by linarith,hy₂⟩,hy.symm⟩
  exact ⟨r,KnasterKuratowski.mem_of_isClopen hs (a := q) rfl hq,hy₁.le⟩

/-- The fan attachment optionally contains another entire closed summand. -/
abbrev FanCap (R : Type*) := UltrafilterCap (marks fanMarks R)

instance : PreconnectedSpace (FanCap R) := preconnected_of_hits (sumHits fanHits)

instance [TotallyDisconnectedSpace R] : BiconnectedSpace (FanCap R) :=
  biconnectedSpace inferInstance

/-- Truncated height separates the natural-number trace from a foot of the fan. -/
theorem not_stronglyConnected_fan : ¬ StronglyConnectedSpace (FanCap R) := by
  let h : KnasterKuratowski.params → ℝ := fun q ↦ max 0 (1/4 - q.val.2)
  have hh : Continuous h := continuous_const.max (continuous_const.sub
    (continuous_snd.comp continuous_subtypeVal))
  let g : KnasterKuratowski.params ⊕ R → ℝ := Sum.elim h (fun _ ↦ 0)
  have hg : Continuous g := continuous_sum_dom.mpr ⟨hh,continuous_const⟩
  let f : C(FanCap R, ℝ) := ⟨extendZero g, continuous_zeroExtension hg (by
    rintro (q|r) hq
    · exact max_eq_left (sub_nonpos.mpr hq)
    · rfl)⟩
  intro hs
  have he := hs.apply_eq_apply f (natPt 0) (basePt (Sum.inl KnasterKuratowski.baseParam))
  change (0 : ℝ) = max 0 (1/4 - 0) at he
  norm_num at he

/-- The small fan cap is countably metacompact. -/
theorem countablyMetacompact_fan : CountablyMetacompactSpace (FanCap PUnit) := by
  let : CountablyMetacompactSpace (KnasterKuratowski.params ⊕ PUnit) :=
    countablyMetacompactSpace_sum_iff.mpr ⟨inferInstance,inferInstance⟩
  exact countablyMetacompact

/-- The fan attachment with an extra marked point. -/
abbrev fanPoint := FanCap PUnit.{1}

/-- The fan attachment with the continuum power of the naturals attached. -/
abbrev fanPower := FanCap NaturalsContinuumPower

/-- A closed continuum power of the naturals precludes countable metacompactness. -/
theorem not_countablyMetacompact_power_summand {Y : Type*} [TopologicalSpace Y] {H : Set Y} :
    ¬ CountablyMetacompactSpace (UltrafilterCap (marks H NaturalsContinuumPower)) :=
  not_countablyMetacompact_sum _ NaturalsPowerMetacompact.not_countablyMetacompactContinuum

end TopologyByExample.UltrafilterCap

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.RayExtensionComb
section _Consolidated_007

/-!
# The right-order real extension of the comb space

Applying `RayExtension` to `CombSpace` yields a ZFC example of a T₀, non-T₁, completely normal,
ultraconnected (hence strongly connected), arc-connected space that is not locally connected, not
biconnected, not scattered, and not countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The right-order real extension of the comb space. -/
abbrev RayExtensionComb : Type := RayExtension CombSpace

namespace RayExtensionComb

/-- `RayExtensionComb` is nonempty. -/
theorem nonempty : Nonempty RayExtensionComb := inferInstance

/-- `RayExtensionComb` is nontrivial. -/
theorem nontrivial : Nontrivial RayExtensionComb := inferInstance

/-- `RayExtensionComb` is T₀. -/
theorem t0Space : T0Space RayExtensionComb := inferInstance

/-- `RayExtensionComb` is ultraconnected. -/
theorem ultraconnectedSpace : UltraconnectedSpace RayExtensionComb := inferInstance

/-- `RayExtensionComb` is completely normal. -/
theorem completelyNormalSpace : CompletelyNormalSpace RayExtensionComb := inferInstance

/-- `RayExtensionComb` is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace RayExtensionComb := by
  let _ : InjectivelyPathConnectedSpace CombSpace
      := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  exact inferInstance

/-- `RayExtensionComb` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace RayExtensionComb := fun h ↦
  CombSpace.not_locallyConnectedSpace (RayExtension.locallyConnectedSpace_iff.1 h)

/-- `RayExtensionComb` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace RayExtensionComb :=
  RayExtension.not_biconnectedSpace

/-- `RayExtensionComb` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace RayExtensionComb :=
  RayExtension.not_scatteredSpace

/-- `RayExtensionComb` is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace RayExtensionComb :=
  RayExtension.not_countablyMetacompactSpace

end RayExtensionComb

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.RayExtensionRudinArc
section _Consolidated_008

/-!
# The right-order real extension of Rudin's arc space

Applying `RayExtension` to `RudinArcSpace` yields a ZFC example of a T₀, non-T₁, normal,
non-completely-normal, ultraconnected (hence strongly connected), arc-connected, locally
arc-connected space that is not biconnected, not scattered, and not countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The right-order real extension of the complete arc space over Rudin's Dowker space. -/
abbrev RayExtensionRudinArc : Type := RayExtension RudinArcSpace

namespace RayExtensionRudinArc

/-- `RayExtensionRudinArc` is nonempty. -/
theorem nonempty : Nonempty RayExtensionRudinArc := inferInstance

/-- `RayExtensionRudinArc` is nontrivial. -/
theorem nontrivial : Nontrivial RayExtensionRudinArc := inferInstance

/-- `RayExtensionRudinArc` is T₀. -/
theorem t0Space : T0Space RayExtensionRudinArc := inferInstance

/-- `RayExtensionRudinArc` is ultraconnected. -/
theorem ultraconnectedSpace : UltraconnectedSpace RayExtensionRudinArc := inferInstance

/-- `RayExtensionRudinArc` is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace RayExtensionRudinArc := fun h ↦
  RudinArcSpace.not_completelyNormalSpace (RayExtension.completelyNormalSpace_iff.1 h)

/-- `RayExtensionRudinArc` is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace RayExtensionRudinArc
    := inferInstance

/-- `RayExtensionRudinArc` is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    RayExtensionRudinArc := inferInstance

/-- `RayExtensionRudinArc` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace RayExtensionRudinArc :=
  RayExtension.not_biconnectedSpace

/-- `RayExtensionRudinArc` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace RayExtensionRudinArc :=
  RayExtension.not_scatteredSpace

/-- `RayExtensionRudinArc` is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace RayExtensionRudinArc :=
  RayExtension.not_countablyMetacompactSpace

end RayExtensionRudinArc

end TopologyByExample

end

end _Consolidated_008
