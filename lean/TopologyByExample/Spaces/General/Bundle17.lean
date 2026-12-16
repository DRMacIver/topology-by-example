/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
public import Mathlib.Data.Nat.Pairing
import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.WithTopology
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Spaces.CompactHausdorff.Bundle03
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle06
public import TopologyByExample.Spaces.Polish.Bundle08
public import TopologyByExample.Theorems.CompactHausdorff.Bundle01
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle03
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.DomainTheory.Bundle01
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.General.Bundle10
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle01
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle02
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle04
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Spaces.General.Bundle17`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.ArclessDecomposableContinuum
section _Consolidated_001

/-!
# An actual arcless hereditarily decomposable continuum

Start with a unit interval and its countable continuumwise-dense rational
coordinate set. At every stage resolve all selected points simultaneously,
then select rational heights on the new intervals. The actual inverse limit
is a nondegenerate compact connected metrizable space. Every path has
constant coordinate projections, while hereditary decomposability is
preserved by the hereditary monotone bonding maps.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SineInsertionConstruction

open SineInsertion SequentialInverseLimit

/-- One complete stage of the recursive sine-insertion construction. -/
structure Stage where
  /-- The stage's carrier. -/
  carrier : Type
  /-- Its compatible metric. -/
  [metric : MetricSpace carrier]
  /-- Compactness of the stage. -/
  [compact : CompactSpace carrier]
  /-- Nonempty connectedness of the stage. -/
  [connected : ConnectedSpace carrier]
  /-- Every stage has at least two points. -/
  [nontrivial : Nontrivial carrier]
  /-- The selected points to resolve at the next step. -/
  selected : Set carrier
  /-- The selected set is countable. -/
  countable : selected.Countable
  /-- The selected set meets every nondegenerate subcontinuum. -/
  dense : IsContinuumwiseDense selected
  /-- Every nondegenerate subcontinuum is decomposable. -/
  decomposable : HereditarilyDecomposableSpace carrier

attribute [instance] Stage.metric Stage.compact Stage.connected Stage.nontrivial

/-- The initial interval and its explicit rational-coordinate selected set. -/
def initialStage : Stage := by
  let D := CountableLinearCover.ofRealInjection
    (⟨Subtype.val, continuous_subtypeVal⟩ : C(unitInterval, ℝ)) Subtype.val_injective
  exact {
    carrier := unitInterval
    selected := D.rationalSet
    countable := D.countable_rationalSet
    dense := fun S hSc hS hSn ↦ D.rationalSet_meets_subcontinuum hSc hS hSn
    decomposable := hereditarilyDecomposableSpace_of_injective_real
      continuous_subtypeVal Subtype.val_injective }

/-- Actual simultaneous resolution and the next countable selected set. -/
def nextStage (A : Stage) : Stage := by
  let : Countable A.selected := A.countable.to_subtype
  let : MetricSpace (Simultaneous A.selected) := metrizableSpaceMetric (Simultaneous A.selected)
  let : Nontrivial (Simultaneous A.selected) :=
    (surjective_simultaneousProjection A.selected).nontrivial
  exact {
    carrier := Simultaneous A.selected
    selected := nextSelected A.selected
    countable := countable_nextSelected A.selected
    dense := isContinuumwiseDense_nextSelected A.selected A.dense
    decomposable := hereditarilyDecomposableSpace_simultaneous A.selected A.decomposable }

/-- The chosen sequence of actual compact metric stages. -/
def stage : ℕ → Stage
  | 0 => initialStage
  | n + 1 => nextStage (stage n)

/-- Forget the heights inserted at one step. -/
def bonding (n : ℕ) : C((stage (n + 1)).carrier, (stage n).carrier) :=
  simultaneousProjection (stage n).selected

/-- All actual bonding maps are onto. -/
theorem surjective_bonding (n : ℕ) : Function.Surjective (bonding n) :=
  surjective_simultaneousProjection (stage n).selected

/-- Each bonding map remains monotone on every subcontinuum. -/
theorem hereditary_monotone_bonding (n : ℕ) : HasHereditarilyConnectedFibers (bonding n) :=
  hasHereditarilyConnectedFibers_simultaneousProjection (stage n).selected

/-- The arcless hereditarily decomposable continuum defined by the chosen sequence. -/
abbrev Space := Limit (X := fun n ↦ (stage n).carrier) bonding

instance : CompactSpace Space := inferInstanceAs
  (CompactSpace (Limit (X := fun n ↦ (stage n).carrier) bonding))

instance : ConnectedSpace Space := inferInstanceAs
  (ConnectedSpace (Limit (X := fun n ↦ (stage n).carrier) bonding))

instance : MetrizableSpace Space := inferInstanceAs
  (MetrizableSpace (Limit (X := fun n ↦ (stage n).carrier) bonding))

instance : Nontrivial Space :=
  (surjective_projection (X := fun n ↦ (stage n).carrier) bonding surjective_bonding 0).nontrivial

/-- Every subcontinuum of the chosen inverse limit is decomposable unless it is a singleton. -/
theorem hereditarilyDecomposableSpace : HereditarilyDecomposableSpace Space :=
  SequentialInverseLimit.hereditarilyDecomposableSpace bonding
    (fun n ↦ (stage n).decomposable) hereditary_monotone_bonding

/-- Every path in the inverse limit has equal endpoints. -/
theorem eq_of_joined {x y : Space} (h : Joined x y) : x = y := by
  apply Subtype.ext
  funext n
  have hn := simultaneousProjection_eq_of_joined (stage n).selected (stage n).dense
    (h.map (projection (X := fun n ↦ (stage n).carrier) bonding (n + 1)).continuous)
  have hn' : bonding n (projection (X := fun n ↦ (stage n).carrier) bonding (n + 1) x) =
      bonding n (projection (X := fun n ↦ (stage n).carrier) bonding (n + 1) y) := hn
  rw [bonding_projection (X := fun n ↦ (stage n).carrier) bonding n x,
    bonding_projection (X := fun n ↦ (stage n).carrier) bonding n y] at hn'
  exact hn'

/-- The constructed continuum has singleton path components. -/
instance : TotallyPathDisconnectedSpace Space := ⟨fun _ _ h ↦ eq_of_joined h⟩

end TopologyByExample.SineInsertionConstruction

end
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CompactUncountableStar
section _Consolidated_002

/-!
# The compact uncountable star (one-point compactification of uncountably many half-open intervals)

`TopologyByExample.CompactUncountableStar` is the Alexandroff one-point compactification of
`WithTopology ℝ ⊥ × Set.Ico (0 : ℝ) 1`, the disjoint union of continuum-many copies of `[0, 1)`.

It is a compact Hausdorff, completely normal, arc-connected, locally arc-connected space that is
not perfectly normal (the point at infinity is closed but not a $G_\delta$ set).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

/-- The locally compact metrizable base: continuum-many disjoint copies of `[0, 1)`. -/
abbrev UncountableHalfOpenIntervals : Type := WithTopology ℝ ⊥ × Set.Ico (0 : ℝ) 1

/-- The compact uncountable star: one-point compactification of continuum-many copies of
`[0, 1)`. -/
abbrev CompactUncountableStar : Type := OnePoint UncountableHalfOpenIntervals

namespace CompactUncountableStar

private instance discreteLeft : DiscreteTopology (WithTopology ℝ ⊥) :=
  ⟨rfl⟩

private theorem convex_lt_one {t u v : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ 1) (hu : u < 1) (hv : v < 1) :
    (1 - t) * u + t * v < 1 := by
  by_cases h0 : t = 0
  · subst h0; linarith
  · have htpos : 0 < t := lt_of_le_of_ne ht0 (Ne.symm h0)
    have h1 : (1 - t) * u ≤ 1 - t := by nlinarith
    have h2 : t * v < t := by nlinarith
    linarith

private instance weaklyLocallyCompactIco : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) where
  exists_compact_mem_nhds x := by
    have hxb : x.val < (x.val + 1) / 2 := by linarith [x.property.2]
    have hb1 : (x.val + 1) / 2 < 1 := by linarith [x.property.2]
    let K : Set (Set.Ico (0 : ℝ) 1) := { y | y.val ≤ (x.val + 1) / 2 }
    have hKcomp : IsCompact K := by
      have himg : Subtype.val '' K = Icc (0 : ℝ) ((x.val + 1) / 2) := by
        ext r
        constructor
        · rintro ⟨y, hy, rfl⟩
          exact ⟨y.property.1, hy⟩
        · rintro ⟨h0, hrb⟩
          exact ⟨⟨r, h0, hrb.trans_lt hb1⟩, hrb, rfl⟩
      rw [IsInducing.subtypeVal.isCompact_iff, himg]
      exact isCompact_Icc
    have hKnhds : K ∈ 𝓝 x := by
      have hopen : IsOpen { y : Set.Ico (0 : ℝ) 1 | y.val < (x.val + 1) / 2 } :=
        isOpen_lt continuous_subtypeVal continuous_const
      exact Filter.mem_of_superset (hopen.mem_nhds hxb) fun y (hy : y.val < _) ↦ le_of_lt hy
    exact ⟨K, hKcomp, hKnhds⟩

private instance locallyCompactBase : WeaklyLocallyCompactSpace UncountableHalfOpenIntervals :=
  inferInstance

/-- `CompactUncountableStar` is nonempty. -/
theorem nonempty : Nonempty CompactUncountableStar := ⟨∞⟩

/-- `CompactUncountableStar` is nontrivial. -/
theorem nontrivial : Nontrivial CompactUncountableStar :=
  ⟨⟨∞, OnePoint.some ((WithTopology.equiv ℝ ⊥).symm 0, ⟨0, le_rfl, zero_lt_one⟩),
    (OnePoint.coe_ne_infty _).symm⟩⟩

/-- `CompactUncountableStar` is compact. -/
theorem compactSpace : CompactSpace CompactUncountableStar := inferInstance

/-- `CompactUncountableStar` is Hausdorff. -/
theorem t2Space : T2Space CompactUncountableStar := inferInstance

/-- `CompactUncountableStar` is completely normal. -/
theorem completelyNormalSpace : CompletelyNormalSpace CompactUncountableStar := by
  have : CompletelyNormalSpace UncountableHalfOpenIntervals :=
    completelyNormalSpace_prod_iff_of_discreteTopology_left.2 inferInstance
  exact completelyNormalSpace_onePoint

/-- `CompactUncountableStar` is not perfectly normal: `{∞}` is closed but not $G_\delta$. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace CompactUncountableStar := by
  intro hPN
  have hgdelta : IsGδ ({∞} : Set CompactUncountableStar) := isClosed_singleton.isGδ
  obtain ⟨U, hUo, hUeq⟩ := hgdelta.eq_iInter_nat
  have hfin : ∀ n : ℕ, (Prod.fst '' ((↑) ⁻¹' (U n)ᶜ : Set UncountableHalfOpenIntervals)).Finite :=
    fun n ↦ by
      have hKcomp : IsCompact (((↑) : UncountableHalfOpenIntervals → CompactUncountableStar) ⁻¹'
          (U n)ᶜ) := by
        have hinf : (∞ : CompactUncountableStar) ∈ U n := by
          have : (∞ : CompactUncountableStar) ∈ ⋂ m, U m := hUeq ▸ mem_singleton ∞
          exact mem_iInter.1 this n
        exact ((OnePoint.isOpen_iff_of_mem hinf).1 (hUo n)).2
      exact (hKcomp.image continuous_fst).finite_of_discrete
  let bad : Set (WithTopology ℝ ⊥) :=
    ⋃ n : ℕ, Prod.fst '' ((↑) ⁻¹' (U n)ᶜ : Set UncountableHalfOpenIntervals)
  have hbad_ct : bad.Countable := countable_iUnion fun n ↦ (hfin n).countable
  have hunc : ¬(univ : Set (WithTopology ℝ ⊥)).Countable := by
    intro hct
    have hctR : (univ : Set ℝ).Countable := by
      have heq : (univ : Set ℝ) = (WithTopology.equiv ℝ ⊥) '' (univ : Set (WithTopology ℝ ⊥)) := by
        rw [image_univ, Equiv.range_eq_univ]
      rw [heq]
      exact hct.image _
    have : Countable ℝ := countable_univ_iff.1 hctR
    exact Cardinal.aleph0_lt_continuum.not_ge (Cardinal.mk_real ▸ Cardinal.mk_le_aleph0)
  obtain ⟨r, hr⟩ : ∃ r : WithTopology ℝ ⊥, r ∉ bad := by
    by_contra hall
    push Not at hall
    exact hunc (hbad_ct.mono fun x _ ↦ hall x)
  let p : CompactUncountableStar := ↑(r, (⟨0, le_rfl, zero_lt_one⟩ : Set.Ico (0 : ℝ) 1))
  have hpU : p ∈ ⋂ n, U n := by
    refine mem_iInter.2 fun n ↦ ?_
    by_contra hpUn
    exact hr (mem_iUnion.2 ⟨n, (r, ⟨0, le_rfl, zero_lt_one⟩), hpUn, rfl⟩)
  rw [← hUeq] at hpU
  exact OnePoint.coe_ne_infty _ hpU

/-- For any compact `K ⊆ UncountableHalfOpenIntervals` and spike `r`, there is `c ∈ (0, 1)` above
every height of `K` on spike `r`. -/
private theorem exists_upper_bound_on_spike {K : Set UncountableHalfOpenIntervals}
    (hK : IsCompact K) (r : WithTopology ℝ ⊥) :
    ∃ c : ℝ, 0 < c ∧ c < 1 ∧ ∀ u : Set.Ico (0 : ℝ) 1, (r, u) ∈ K → u.val < c := by
  let S : Set ℝ := (fun p : UncountableHalfOpenIntervals ↦ p.2.val) ''
    (K ∩ ({r} ×ˢ (univ : Set (Set.Ico (0 : ℝ) 1))))
  have hScomp : IsCompact S := by
    have hcl : IsClosed (({r} : Set (WithTopology ℝ ⊥)) ×ˢ (univ : Set (Set.Ico (0 : ℝ) 1))) :=
      (isClosed_discrete {r}).prod isClosed_univ
    exact (hK.inter_right hcl).image (continuous_subtypeVal.comp continuous_snd)
  rcases S.eq_empty_or_nonempty with hSemp | hSne
  · refine ⟨1 / 2, by norm_num, by norm_num, fun u hu ↦ ?_⟩
    have hmem : u.val ∈ S := ⟨(r, u), ⟨hu, rfl, trivial⟩, rfl⟩
    rw [hSemp] at hmem
    exact hmem.elim
  · obtain ⟨m, hmS, hmmax⟩ := hScomp.exists_isMaxOn hSne continuousOn_id
    obtain ⟨⟨r', u'⟩, ⟨-, -, -⟩, rfl⟩ := hmS
    refine ⟨(u'.val + 1) / 2, by linarith [u'.property.1], by linarith [u'.property.2],
      fun u hu ↦ ?_⟩
    have hmem : u.val ∈ S := ⟨(r, u), ⟨hu, rfl, trivial⟩, rfl⟩
    have hle : u.val ≤ u'.val := hmmax hmem
    linarith [u'.property.2]

/-- The radial injective path from `↑(r, u)` to `∞` along spike `r`. -/
private def radialPath (r : WithTopology ℝ ⊥) (u : Set.Ico (0 : ℝ) 1) :
    Path (↑(r, u) : CompactUncountableStar) ∞ where
  toFun := fun t ↦
    if h : t.val < 1 then
      ↑(r, (⟨(1 - t.val) * u.val + t.val,
        by nlinarith [t.property.1, t.property.2, u.property.1],
        by nlinarith [t.property.1, u.property.2]⟩ : Set.Ico (0 : ℝ) 1))
    else ∞
  continuous_toFun := by
    rw [continuous_iff_continuousAt]
    intro t₀
    by_cases ht₀ : t₀.val < 1
    · let f : unitInterval → UncountableHalfOpenIntervals := fun t ↦
        (r, ⟨min ((1 - t.val) * u.val + t.val) ((1 + ((1 - t₀.val) * u.val + t₀.val)) / 2),
          le_min (by nlinarith [t.property.1, t.property.2, u.property.1])
            (by nlinarith [t₀.property.1, t₀.property.2, u.property.1]),
          (min_le_right _ _).trans_lt (by nlinarith [t₀.property.1, u.property.2])⟩)
      have hf_cont : Continuous (fun t ↦ (↑(f t) : CompactUncountableStar)) := by
        refine OnePoint.continuous_coe.comp (continuous_const.prodMk (Continuous.subtype_mk ?_ _))
        exact (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
          continuous_subtypeVal).min continuous_const
      have hlt_mid : (1 - t₀.val) * u.val + t₀.val <
          (1 + ((1 - t₀.val) * u.val + t₀.val)) / 2 := by
        nlinarith [t₀.property.1, u.property.2]
      have hopen : IsOpen { t : unitInterval | t.val < 1 ∧
          (1 - t.val) * u.val + t.val < (1 + ((1 - t₀.val) * u.val + t₀.val)) / 2 } :=
        (isOpen_lt continuous_subtypeVal continuous_const).inter
          (isOpen_lt (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
            continuous_subtypeVal) continuous_const)
      refine (hf_cont.continuousAt (x := t₀)).congr ?_
      refine Filter.mem_of_superset (hopen.mem_nhds ⟨ht₀, hlt_mid⟩) fun t ⟨ht1, htmid⟩ ↦ ?_
      change (↑(f t) : CompactUncountableStar) = (if h : t.val < 1 then _ else ∞)
      rw [dite_eq_left ht1]
      exact congrArg OnePoint.some (Prod.ext rfl (Subtype.ext (min_eq_left htmid.le)))
    · have ht₀1 : t₀.val = 1 := le_antisymm t₀.property.2 (not_lt.1 ht₀)
      have hval : (if h : t₀.val < 1 then
          (↑(r, (⟨(1 - t₀.val) * u.val + t₀.val,
            by nlinarith [t₀.property.1, t₀.property.2, u.property.1],
            by nlinarith [t₀.property.1, u.property.2]⟩ : Set.Ico (0 : ℝ) 1)) :
              CompactUncountableStar)
          else ∞) = ∞ := dite_eq_right ht₀
      rw [ContinuousAt, hval, Filter.tendsto_def]
      intro W hW
      obtain ⟨W₀, hW₀W, hW₀o, hinfW₀⟩ := mem_nhds_iff.1 hW
      let K : Set UncountableHalfOpenIntervals :=
        (((↑) : UncountableHalfOpenIntervals → CompactUncountableStar) ⁻¹' W₀)ᶜ
      have hKc : IsCompact K := ((OnePoint.isOpen_iff_of_mem hinfW₀).1 hW₀o).2
      obtain ⟨c, -, hc1, hcK⟩ := exists_upper_bound_on_spike hKc r
      have hopen : IsOpen { t : unitInterval | c < (1 - t.val) * u.val + t.val } :=
        isOpen_lt continuous_const
          (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
            continuous_subtypeVal)
      have ht₀mem : t₀ ∈ { t : unitInterval | c < (1 - t.val) * u.val + t.val } := by
        change c < (1 - t₀.val) * u.val + t₀.val
        rw [ht₀1]; linarith
      refine Filter.mem_of_superset (hopen.mem_nhds ht₀mem) fun t ht ↦ hW₀W ?_
      change (if h : t.val < 1 then _ else ∞) ∈ W₀
      split_ifs with hlt
      · by_contra hnotW₀
        have hltc := hcK _ hnotW₀
        change (1 - t.val) * u.val + t.val < c at hltc
        exact lt_asymm ht hltc
      · exact hinfW₀
  source' := by
    have h0 : (0 : unitInterval).val < 1 := by norm_num
    rw [dite_eq_left h0]
    exact congrArg OnePoint.some (Prod.ext rfl (Subtype.ext (by simp)))
  target' := by
    have h1 : ¬((1 : unitInterval).val < 1) := by norm_num
    rw [dite_eq_right h1]

private theorem radialPath_injective (r : WithTopology ℝ ⊥) (u : Set.Ico (0 : ℝ) 1) :
    Function.Injective (radialPath r u) := by
  intro t₁ t₂ heq
  change (if h : t₁.val < 1 then _ else ∞) = (if h : t₂.val < 1 then _ else ∞) at heq
  split_ifs at heq with h1 h2 h2
  · have hpair := OnePoint.coe_injective heq
    have hval := congrArg (fun p : UncountableHalfOpenIntervals ↦ p.2.val) hpair
    dsimp only at hval
    have hdiff : (t₁.val - t₂.val) * (1 - u.val) = 0 := by linarith
    rcases mul_eq_zero.1 hdiff with ht | hu
    · exact Subtype.ext (by linarith)
    · linarith [u.property.2]
  · exact (OnePoint.coe_ne_infty _ heq).elim
  · exact (OnePoint.coe_ne_infty _ heq.symm).elim
  · exact Subtype.ext ((le_antisymm t₁.property.2 (not_lt.1 h1)).trans
      (le_antisymm t₂.property.2 (not_lt.1 h2)).symm)

private theorem radialPath_mem_spike {r : WithTopology ℝ ⊥} {u : Set.Ico (0 : ℝ) 1}
    (t : unitInterval) :
    radialPath r u t = ∞ ∨ ∃ v : Set.Ico (0 : ℝ) 1,
      u.val ≤ v.val ∧ radialPath r u t = ↑(r, v) := by
  by_cases hlt : t.val < 1
  · refine Or.inr ⟨⟨(1 - t.val) * u.val + t.val,
      by nlinarith [t.property.1, t.property.2, u.property.1],
      by nlinarith [t.property.1, u.property.2]⟩,
      by nlinarith [t.property.1, u.property.2], ?_⟩
    change (if h : t.val < 1 then _ else ∞) = _
    rw [dite_eq_left hlt]
  · refine Or.inl ?_
    change (if h : t.val < 1 then _ else ∞) = ∞
    rw [dite_eq_right hlt]

/-- `CompactUncountableStar` is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace CompactUncountableStar := by
  refine ⟨fun x y hxy ↦ ?_⟩
  induction x using OnePoint.rec with
  | infty =>
    induction y using OnePoint.rec with
    | infty => exact (hxy rfl).elim
    | coe q =>
      exact ⟨(radialPath q.1 q.2).symm,
        (radialPath_injective q.1 q.2).comp unitInterval.symm_bijective.injective⟩
  | coe p =>
    induction y using OnePoint.rec with
    | infty =>
      exact ⟨radialPath p.1 p.2, radialPath_injective p.1 p.2⟩
    | coe q =>
      by_cases hr : p.1 = q.1
      · rcases p with ⟨r, u⟩
        rcases q with ⟨r', v⟩
        dsimp only at hr
        subst hr
        have huv : u.val ≠ v.val := fun h ↦ hxy (by congr 1; exact Prod.ext rfl (Subtype.ext h))
        let seg : Path (↑(r, u) : CompactUncountableStar) ↑(r, v) :=
          { toFun := fun t ↦ ↑(r, (⟨(1 - t.val) * u.val + t.val * v.val,
              by nlinarith [t.property.1, t.property.2, u.property.1, v.property.1],
              convex_lt_one t.property.1 t.property.2 u.property.2 v.property.2⟩ :
                Set.Ico (0 : ℝ) 1))
            continuous_toFun := OnePoint.continuous_coe.comp
              (continuous_const.prodMk (Continuous.subtype_mk
                (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
                  (continuous_subtypeVal.mul continuous_const)) _))
            source' := congrArg OnePoint.some (Prod.ext rfl (Subtype.ext (by simp)))
            target' := congrArg OnePoint.some (Prod.ext rfl (Subtype.ext (by simp))) }
        refine ⟨seg, fun t₁ t₂ heq ↦ ?_⟩
        have hval := congrArg (fun p : UncountableHalfOpenIntervals ↦ p.2.val)
          (OnePoint.coe_injective heq)
        dsimp only at hval
        have hdiff : (t₁.val - t₂.val) * (v.val - u.val) = 0 := by linarith
        rcases mul_eq_zero.1 hdiff with ht | hvu
        · exact Subtype.ext (by linarith)
        · exact (huv (by linarith)).elim
      · let a := radialPath p.1 p.2
        let b := (radialPath q.1 q.2).symm
        have ha : Function.Injective a := radialPath_injective p.1 p.2
        have hb : Function.Injective b :=
          (radialPath_injective q.1 q.2).comp unitInterval.symm_bijective.injective
        refine ⟨a.trans b, injective_path_trans a b ha hb fun s t hst ↦ ?_⟩
        rcases radialPath_mem_spike (r := p.1) (u := p.2) s with hs | ⟨u', -, hs⟩
        · have hs1 : s = 1 := ha (hs.trans a.target.symm)
          have ht0 : t = 0 := hb ((hst.symm.trans hs).trans b.source.symm)
          exact ⟨hs1, ht0⟩
        · rcases radialPath_mem_spike (r := q.1) (u := q.2) (unitInterval.symm t) with
              ht | ⟨v', -, ht⟩
          · exfalso
            change a s = b t at hst
            have h1 : (↑(p.1, u') : CompactUncountableStar) = ∞ := hs.symm.trans (hst.trans ht)
            exact OnePoint.coe_ne_infty _ h1
          · exfalso
            change a s = b t at hst
            have h1 : (↑(p.1, u') : CompactUncountableStar) = ↑(q.1, v') :=
              hs.symm.trans (hst.trans ht)
            have hpair : (p.1, u') = (q.1, v') :=
              OnePoint.coe_injective (a₁ := (p.1, u')) (a₂ := (q.1, v')) h1
            exact hr (by simpa using congrArg Prod.fst hpair)

/-- Every open neighbourhood of `∞` contains an open arc-connected neighbourhood of `∞`. -/
private theorem exists_injectivelyPathConnected_nbhd_infty {U : Set CompactUncountableStar}
    (hUo : IsOpen U) (hzU : ∞ ∈ U) :
    ∃ V, IsOpen V ∧ ∞ ∈ V ∧ V ⊆ U ∧ InjectivelyPathConnectedSpace V := by
  classical
  let K : Set UncountableHalfOpenIntervals :=
    (((↑) : UncountableHalfOpenIntervals → CompactUncountableStar) ⁻¹' U)ᶜ
  have hKc : IsCompact K := ((OnePoint.isOpen_iff_of_mem hzU).1 hUo).2
  have hKU : Kᶜ ⊆ ((↑) : UncountableHalfOpenIntervals → CompactUncountableStar) ⁻¹' U :=
    fun _ h ↦ not_not.1 h
  let F : Set (WithTopology ℝ ⊥) := Prod.fst '' K
  have hFfin : F.Finite := (hKc.image continuous_fst).finite_of_discrete
  have hbound : ∀ r : WithTopology ℝ ⊥, ∃ c : ℝ, 0 < c ∧ c < 1 ∧
      ∀ u : Set.Ico (0 : ℝ) 1, (r, u) ∈ K → u.val < c :=
    fun r ↦ exists_upper_bound_on_spike hKc r
  choose c hc0 hc1 hcK using hbound
  let L : Set UncountableHalfOpenIntervals :=
    ⋃ r ∈ F, ({r} : Set (WithTopology ℝ ⊥)) ×ˢ { u : Set.Ico (0 : ℝ) 1 | u.val ≤ c r }
  have hLcomp : IsCompact L := by
    refine hFfin.isCompact_biUnion fun r _ ↦ isCompact_singleton.prod ?_
    have himg : Subtype.val '' { u : Set.Ico (0 : ℝ) 1 | u.val ≤ c r } = Icc (0 : ℝ) (c r) := by
      ext x
      constructor
      · rintro ⟨u, hu, rfl⟩
        exact ⟨u.property.1, hu⟩
      · rintro ⟨h0, hxc⟩
        exact ⟨⟨x, h0, hxc.trans_lt (hc1 r)⟩, hxc, rfl⟩
    rw [IsInducing.subtypeVal.isCompact_iff, himg]
    exact isCompact_Icc
  let V : Set CompactUncountableStar := ((↑) '' L)ᶜ
  have hVo : IsOpen V := (OnePoint.isClosed_image_coe.2 ⟨hLcomp.isClosed, hLcomp⟩).isOpen_compl
  have hinfV : ∞ ∈ V := OnePoint.infty_notMem_image_coe
  have hVU : V ⊆ U := by
    intro w hw
    induction w using OnePoint.rec with
    | infty => exact hzU
    | coe p =>
      refine hKU fun hpK ↦ hw ⟨p, ?_, rfl⟩
      exact mem_biUnion (mem_image_of_mem Prod.fst hpK) ⟨rfl, (hcK p.1 p.2 hpK).le⟩
  have hmemV : ∀ (r : WithTopology ℝ ⊥) (u : Set.Ico (0 : ℝ) 1),
      (↑(r, u) : CompactUncountableStar) ∈ V ↔ r ∈ F → c r < u.val := by
    intro r u
    constructor
    · intro hV hrF
      by_contra hle
      exact hV ⟨(r, u), mem_biUnion hrF ⟨rfl, not_lt.1 hle⟩, rfl⟩
    · rintro h ⟨p, hpL, hpeq⟩
      have heq : p = (r, u) := OnePoint.coe_injective hpeq
      subst heq
      obtain ⟨r', hr'F, hr'eq, hle⟩ := mem_iUnion₂.1 hpL
      have hr' : r = r' := hr'eq
      subst hr'
      exact (h hr'F).not_ge hle
  refine ⟨V, hVo, hinfV, hVU, ⟨fun a b hab ↦ ?_⟩⟩
  have lift : ∀ {x y : V} (p : Path x.val y.val), Function.Injective p →
      (∀ t, p t ∈ V) → ∃ q : Path x y, Function.Injective q := fun p hp hmem ↦
    ⟨{ toFun := fun t ↦ ⟨p t, hmem t⟩
       continuous_toFun := p.continuous.subtype_mk _
       source' := Subtype.ext p.source
       target' := Subtype.ext p.target },
     fun _ _ h ↦ hp (congrArg Subtype.val h)⟩
  have hrad_mem : ∀ (r : WithTopology ℝ ⊥) (u : Set.Ico (0 : ℝ) 1),
      (↑(r, u) : CompactUncountableStar) ∈ V → ∀ t : unitInterval, radialPath r u t ∈ V := by
    intro r u huV t
    rcases radialPath_mem_spike (r := r) (u := u) t with hinf | ⟨v, huv, hv⟩
    · rw [hinf]; exact hinfV
    · rw [hv, hmemV]
      intro hrF
      exact ((hmemV r u).1 huV hrF).trans_le huv
  rcases a with ⟨xa, hxaV⟩
  rcases b with ⟨xb, hxbV⟩
  induction xa using OnePoint.rec with
  | infty =>
    induction xb using OnePoint.rec with
    | infty => exact (hab rfl).elim
    | coe q =>
      exact lift (radialPath q.1 q.2).symm
        ((radialPath_injective q.1 q.2).comp unitInterval.symm_bijective.injective)
        (fun t ↦ hrad_mem q.1 q.2 hxbV (unitInterval.symm t))
  | coe p =>
    induction xb using OnePoint.rec with
    | infty =>
      exact lift (radialPath p.1 p.2) (radialPath_injective p.1 p.2)
        (hrad_mem p.1 p.2 hxaV)
    | coe q =>
      by_cases hr : p.1 = q.1
      · rcases p with ⟨r, u⟩
        rcases q with ⟨r', v⟩
        dsimp only at hr
        subst hr
        have huv : u.val ≠ v.val := fun h ↦ hab (Subtype.ext
          (congrArg OnePoint.some (Prod.ext rfl (Subtype.ext h))))
        let seg : Path (↑(r, u) : CompactUncountableStar) ↑(r, v) :=
          { toFun := fun t ↦ ↑(r, (⟨(1 - t.val) * u.val + t.val * v.val,
              by nlinarith [t.property.1, t.property.2, u.property.1, v.property.1],
              convex_lt_one t.property.1 t.property.2 u.property.2 v.property.2⟩ :
                Set.Ico (0 : ℝ) 1))
            continuous_toFun := OnePoint.continuous_coe.comp
              (continuous_const.prodMk (Continuous.subtype_mk
                (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
                  (continuous_subtypeVal.mul continuous_const)) _))
            source' := congrArg OnePoint.some (Prod.ext rfl (Subtype.ext (by simp)))
            target' := congrArg OnePoint.some (Prod.ext rfl (Subtype.ext (by simp))) }
        refine lift seg (fun t₁ t₂ heq ↦ ?_) (fun t ↦ ?_)
        · have hval := congrArg (fun p : UncountableHalfOpenIntervals ↦ p.2.val)
            (OnePoint.coe_injective heq)
          dsimp only at hval
          have hdiff : (t₁.val - t₂.val) * (v.val - u.val) = 0 := by linarith
          rcases mul_eq_zero.1 hdiff with ht | hvu
          · exact Subtype.ext (by linarith)
          · exact (huv (by linarith)).elim
        · refine (hmemV r _).2 fun hrF ↦ ?_
          have hu' : c r < u.val := (hmemV r u).1 hxaV hrF
          have hv' : c r < v.val := (hmemV r v).1 hxbV hrF
          change c r < (1 - t.val) * u.val + t.val * v.val
          by_cases ht0 : t.val = 0
          · rw [ht0]; linarith
          · have htpos : 0 < t.val := lt_of_le_of_ne t.property.1 (Ne.symm ht0)
            have h1 : (1 - t.val) * c r ≤ (1 - t.val) * u.val := by nlinarith [t.property.2]
            have h2 : t.val * c r < t.val * v.val := by nlinarith
            linarith
      · let pa := radialPath p.1 p.2
        let pb := (radialPath q.1 q.2).symm
        have hpa : Function.Injective pa := radialPath_injective p.1 p.2
        have hpb : Function.Injective pb :=
          (radialPath_injective q.1 q.2).comp unitInterval.symm_bijective.injective
        refine lift (pa.trans pb) (injective_path_trans pa pb hpa hpb fun s t hst ↦ ?_)
          (fun t ↦ ?_)
        · rcases radialPath_mem_spike (r := p.1) (u := p.2) s with hs | ⟨u', -, hs⟩
          · exact ⟨hpa (hs.trans pa.target.symm), hpb ((hst.symm.trans hs).trans pb.source.symm)⟩
          · rcases radialPath_mem_spike (r := q.1) (u := q.2) (unitInterval.symm t) with
                ht | ⟨v', -, ht⟩
            · exact (OnePoint.coe_ne_infty _ (hs.symm.trans (hst.trans ht))).elim
            · have hpair : (p.1, u') = (q.1, v') :=
                OnePoint.coe_injective (a₁ := (p.1, u')) (a₂ := (q.1, v'))
                  (hs.symm.trans (hst.trans ht))
              exact (hr (by simpa using congrArg Prod.fst hpair)).elim
        · by_cases ht : (t : ℝ) ≤ 1 / 2
          · rw [Path.trans_apply, dite_eq_left ht]
            exact hrad_mem p.1 p.2 hxaV _
          · rw [Path.trans_apply, dite_eq_right ht]
            exact hrad_mem q.1 q.2 hxbV _

/-- Every open neighbourhood of a finite point contains an open arc-connected neighbourhood. -/
private theorem exists_injectivelyPathConnected_nbhd_coe {p : UncountableHalfOpenIntervals}
    {U : Set CompactUncountableStar} (hUo : IsOpen U) (hzU : (↑p : CompactUncountableStar) ∈ U) :
    ∃ V, IsOpen V ∧ (↑p : CompactUncountableStar) ∈ V ∧ V ⊆ U ∧ InjectivelyPathConnectedSpace V
        := by
  rcases p with ⟨r, u⟩
  have hpre : IsOpen (((↑) : UncountableHalfOpenIntervals → CompactUncountableStar) ⁻¹' U) :=
    hUo.preimage OnePoint.continuous_coe
  have hspike_open : IsOpen { v : Set.Ico (0 : ℝ) 1 | (↑(r, v) : CompactUncountableStar) ∈ U } :=
    hpre.preimage (continuous_const.prodMk continuous_id)
  obtain ⟨δ, hδpos, hδsub⟩ := Metric.isOpen_iff.1 hspike_open u hzU
  let W : Set (Set.Ico (0 : ℝ) 1) := { v | |v.val - u.val| < δ }
  have hWo : IsOpen W := isOpen_lt
    (continuous_abs.comp (continuous_subtypeVal.sub continuous_const)) continuous_const
  let V : Set CompactUncountableStar := (↑) '' (({r} : Set (WithTopology ℝ ⊥)) ×ˢ W)
  have hVo : IsOpen V :=
    OnePoint.isOpenEmbedding_coe.isOpenMap _ ((isOpen_discrete {r}).prod hWo)
  have hpV : (↑(r, u) : CompactUncountableStar) ∈ V := ⟨(r, u), ⟨rfl, by simp [W, hδpos]⟩, rfl⟩
  have hVU : V ⊆ U := by
    rintro _ ⟨⟨r', v⟩, ⟨hr', hvW⟩, rfl⟩
    have heq : r' = r := hr'
    subst heq
    exact hδsub hvW
  refine ⟨V, hVo, hpV, hVU, ⟨fun a b hab ↦ ?_⟩⟩
  obtain ⟨⟨ra, va⟩, ⟨hra, hvaW⟩, hqa⟩ := a.property
  obtain ⟨⟨rb, vb⟩, ⟨hrb, hvbW⟩, hqb⟩ := b.property
  have hra' : ra = r := hra
  have hrb' : rb = r := hrb
  have hqa' : (↑(r, va) : CompactUncountableStar) = a.val := hra' ▸ hqa
  have hqb' : (↑(r, vb) : CompactUncountableStar) = b.val := hrb' ▸ hqb
  have hvne : va.val ≠ vb.val := fun h ↦ hab (Subtype.ext (hqa'.symm.trans (by
    rw [← hqb']; exact congrArg OnePoint.some (Prod.ext rfl (Subtype.ext h)))))
  have hseg_mem : ∀ t : unitInterval,
      ((↑(r, (⟨(1 - t.val) * va.val + t.val * vb.val,
        by nlinarith [t.property.1, t.property.2, va.property.1, vb.property.1],
        convex_lt_one t.property.1 t.property.2 va.property.2 vb.property.2⟩ :
          Set.Ico (0 : ℝ) 1)) : CompactUncountableStar)) ∈ V := fun t ↦ by
    refine ⟨(r, _), ⟨rfl, ?_⟩, rfl⟩
    change |(1 - t.val) * va.val + t.val * vb.val - u.val| < δ
    have ha' := abs_lt.1 (show |va.val - u.val| < δ from hvaW)
    have hb' := abs_lt.1 (show |vb.val - u.val| < δ from hvbW)
    rw [abs_lt]
    constructor
    · by_cases ht0 : t.val = 0
      · rw [ht0]; linarith
      · have htpos : 0 < t.val := lt_of_le_of_ne t.property.1 (Ne.symm ht0)
        have h1 : (1 - t.val) * (-δ) ≤ (1 - t.val) * (va.val - u.val) := by
          nlinarith [t.property.2]
        have h2 : t.val * (-δ) < t.val * (vb.val - u.val) := by nlinarith
        linarith
    · by_cases ht0 : t.val = 0
      · rw [ht0]; linarith
      · have htpos : 0 < t.val := lt_of_le_of_ne t.property.1 (Ne.symm ht0)
        have h1 : (1 - t.val) * (va.val - u.val) ≤ (1 - t.val) * δ := by
          nlinarith [t.property.2]
        have h2 : t.val * (vb.val - u.val) < t.val * δ := by nlinarith
        linarith
  let q : Path a b :=
    { toFun := fun t ↦ ⟨↑(r, (⟨(1 - t.val) * va.val + t.val * vb.val,
        by nlinarith [t.property.1, t.property.2, va.property.1, vb.property.1],
        convex_lt_one t.property.1 t.property.2 va.property.2 vb.property.2⟩ :
          Set.Ico (0 : ℝ) 1)), hseg_mem t⟩
      continuous_toFun := (OnePoint.continuous_coe.comp (continuous_const.prodMk
        (Continuous.subtype_mk (((continuous_const.sub continuous_subtypeVal).mul
          continuous_const).add (continuous_subtypeVal.mul continuous_const)) _))).subtype_mk _
      source' := Subtype.ext (by
        rw [← hqa']; exact congrArg OnePoint.some (Prod.ext rfl (Subtype.ext (by simp))))
      target' := Subtype.ext (by
        rw [← hqb']; exact congrArg OnePoint.some (Prod.ext rfl (Subtype.ext (by simp)))) }
  refine ⟨q, fun t₁ t₂ heq ↦ ?_⟩
  have hval := congrArg (fun p : UncountableHalfOpenIntervals ↦ p.2.val)
    (OnePoint.coe_injective (congrArg Subtype.val heq))
  dsimp only at hval
  have hdiff : (t₁.val - t₂.val) * (vb.val - va.val) = 0 := by linarith
  rcases mul_eq_zero.1 hdiff with ht | hvu
  · exact Subtype.ext (by linarith)
  · exact (hvne (by linarith)).elim

/-- `CompactUncountableStar` is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    CompactUncountableStar := by
  refine ⟨fun z U hUo hzU ↦ ?_⟩
  induction z using OnePoint.rec with
  | infty => exact exists_injectivelyPathConnected_nbhd_infty hUo hzU
  | coe p => exact exists_injectivelyPathConnected_nbhd_coe hUo hzU

/-- `CompactUncountableStar` has a closed point (every point is closed since it is T₂). -/
theorem hasClosedPoint : HasClosedPoint CompactUncountableStar :=
  ⟨∞, isClosed_singleton⟩

end CompactUncountableStar

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.DoubleEndpointUS
section _Consolidated_003

/-!
# Sequential limits at a doubled endpoint

Splitting a point of a Hausdorff space preserves uniqueness of sequential limits if the
complement of the point is sequentially closed. For a non-isolated point of a compact space
the sheets are compact open sets with noncompact intersection. Both phenomena occur at the
first uncountable ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology OnePoint

namespace TopologyByExample

namespace WithOrigins

variable {X I : Type*} [TopologicalSpace X] {p : X}

/-- Splitting a point which is inaccessible by sequences preserves uniqueness of limits. -/
theorem uniqueSequentialLimitsSpace [T2Space X] (hp : IsSeqClosed ({p}ᶜ : Set X)) :
    UniqueSequentialLimitsSpace (WithOrigins X p I) where
  eq_of_tendsto {u a b} ha hb := by
    obtain ⟨x, i, rfl⟩ := exists_mk a
    obtain ⟨y, j, rfl⟩ := exists_mk b
    have hx : Tendsto (proj ∘ u) atTop (𝓝 x) := (continuous_proj.tendsto _).comp ha
    have hy : Tendsto (proj ∘ u) atTop (𝓝 y) := (continuous_proj.tendsto _).comp hb
    refine mk_eq_mk_iff.mpr ⟨tendsto_nhds_unique hx hy, fun h ↦ ?_⟩
    subst x
    by_contra hij
    have he : ∀ᶠ n in atTop, proj (u n) ≠ p := by
      filter_upwards [ha.eventually ((isOpen_range_chart i).mem_nhds ⟨p, rfl⟩),
        hb.eventually ((isOpen_range_chart j).mem_nhds ⟨y, rfl⟩)] with n hi hj
      obtain ⟨z, hz⟩ := hi
      rw [← hz] at hj ⊢
      intro hz'
      change z = p at hz'
      subst z
      exact hij (origin_mem_range_chart_iff.mp hj)
    obtain ⟨N, hN⟩ := eventually_atTop.mp he
    exact hp (fun n ↦ hN (n + N) (Nat.le_add_left _ _)) (hx.comp (tendsto_add_atTop_nat N)) rfl

/-- Splitting a non-isolated point in a compact Hausdorff space destroys coherence. -/
theorem not_coherentSpace [T2Space X] [CompactSpace X] [(𝓝[≠] p).NeBot] [Nontrivial I] :
    ¬CoherentSpace (WithOrigins X p I) := by
  intro h
  obtain ⟨i, j, hij⟩ := exists_pair_ne I
  have hk := h.isCompact_inter _ _ (isCompact_range (continuous_chart i))
    (IsOpen.isSaturated (isOpen_range_chart i)) (isCompact_range (continuous_chart j))
    (IsOpen.isSaturated (isOpen_range_chart j))
  have hc := ((isOpenEmbedding_chart i).isInducing.isCompact_preimage' hk inter_subset_left)
  have he : chart i ⁻¹' (range (chart i) ∩ range (chart j) : Set (WithOrigins X p I)) =
      {p}ᶜ := by
    ext x
    simp only [mem_preimage, mem_inter_iff, mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro ⟨_, h'⟩ rfl
      exact hij (origin_mem_range_chart_iff.mp h')
    · exact fun hx ↦ ⟨mem_range_self _, x, mk_eq_mk_of_ne hx j i⟩
  rw [he] at hc
  exact not_isOpen_singleton p (by simpa using hc.isClosed.isOpen_compl)

end WithOrigins

namespace OmegaOnePlusOneDoubledEndpoint

open WithOrigins

/-- No sequence of countable ordinals converges to an endpoint. -/
theorem uniqueSequentialLimitsSpace : UniqueSequentialLimitsSpace OmegaOnePlusOneDoubledEndpoint :=
  WithOrigins.uniqueSequentialLimitsSpace (by
    rw [OnePoint.compl_infty]
    exact OmegaOnePlusOne.isSeqClosed_range_coe)

/-- The two compact sheets intersect in the noncompact space of countable ordinals. -/
theorem not_coherentSpace : ¬CoherentSpace OmegaOnePlusOneDoubledEndpoint :=
  WithOrigins.not_coherentSpace

/-- The sheets form an open cover by compact Hausdorff spaces. -/
theorem locallyCompactSpace : LocallyCompactSpace OmegaOnePlusOneDoubledEndpoint :=
  inferInstance

/-- The countable ordinals accumulate at the endpoints but every countable subset is bounded. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace OmegaOnePlusOneDoubledEndpoint := by
  intro h
  have hm : origin false ∈ closure (range embed) := by
    have hd : (∞ : OnePoint OmegaOne) ∈ closure (range ((↑) : OmegaOne → OnePoint OmegaOne)) := by
      rw [OnePoint.denseRange_coe.closure_range]
      trivial
    have ht := image_closure_subset_closure_image (continuous_chart (p := ∞) false)
      (s := range ((↑) : OmegaOne → OnePoint OmegaOne)) (mem_image_of_mem _ hd)
    rwa [← range_comp] at ht
  obtain ⟨C, hC, hcnt, hcl⟩ := h.out _ _ hm
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hcnt.preimage isOpenEmbedding_embed.injective)
  have hK : IsClosed (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic b) :=
    ((OmegaOne.isCompact_Iic b).image continuous_coe).isClosed
  have hs : C ⊆ proj ⁻¹' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic b) := by
    intro x hx
    obtain ⟨a, rfl⟩ := hC hx
    exact ⟨a, hb hx, rfl⟩
  exact OnePoint.infty_notMem_range_coe (image_subset_range _ _
    (closure_minimal hs (hK.preimage continuous_proj) hcl))

end OmegaOnePlusOneDoubledEndpoint

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.IndecomposableExamples
section _Consolidated_004

/-!
# Arcs and connectedness obstructions in the two inverse-limit examples

Explicit compatible coordinate maps embed an interval into each continuum.
The generic composant theory supplies the failures of local and path
connectedness, without mistaking either example for an arcless continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set
open TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.BucketHandle

/-- Coordinates of a visible arc in the tent-map inverse limit. -/
def arcCoordinate (n : ℕ) : C(unitInterval, unitInterval) where
  toFun x := ⟨(x : ℝ) / (2 : ℝ) ^ n, by
    constructor
    · exact div_nonneg x.property.1 (by positivity)
    · apply (div_le_iff₀ (by positivity : (0 : ℝ) < 2 ^ n)).mpr
      simpa only [one_mul] using x.property.2.trans (one_le_pow₀ (by norm_num : (1 : ℝ) ≤ 2))⟩
  continuous_toFun := by fun_prop

/-- The halving coordinates obey the tent-map equations. -/
theorem bonding_arcCoordinate (n : ℕ) (x : unitInterval) :
    tent (arcCoordinate (n + 1) x) = arcCoordinate n x := by
  have hhalf : (arcCoordinate (n + 1) x : ℝ) ≤ 1 / 2 := by
    change (x : ℝ) / (2 : ℝ) ^ (n + 1) ≤ 1 / 2
    apply (div_le_iff₀ (by positivity)).mpr
    rw [pow_succ]
    have hpow := one_le_pow₀ (by norm_num : (1 : ℝ) ≤ 2) (n := n)
    have hx := x.property.2
    nlinarith
  apply Subtype.ext
  rw [tent_of_le_half _ hhalf]
  change 2 * ((x : ℝ) / (2 : ℝ) ^ (n + 1)) = (x : ℝ) / (2 : ℝ) ^ n
  rw [pow_succ]
  ring

/-- The compatible coordinates define an interval map into the bucket-handle. -/
def arcMap : C(unitInterval, Space) :=
  lift (X := fun _ ↦ unitInterval) (fun _ ↦ tent) arcCoordinate bonding_arcCoordinate

/-- The zeroth coordinate makes this interval map injective. -/
theorem injective_arcMap : Function.Injective arcMap := by
  intro x y he
  apply Subtype.ext
  have h := congrArg (fun z : Space ↦ (z.val 0 : ℝ)) he
  simpa [arcMap, lift, arcCoordinate] using h

/-- The bucket-handle contains a nonconstant path. -/
theorem not_totallyPathDisconnectedSpace : ¬TotallyPathDisconnectedSpace Space := by
  intro h
  let p : Path (arcMap 0) (arcMap 1) :=
    { toFun := arcMap, continuous_toFun := arcMap.continuous, source' := rfl, target' := rfl }
  exact zero_ne_one (injective_arcMap (h.eq_of_joined _ _ ⟨p⟩))

/-- The bucket-handle is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace Space :=
  indecomposable.not_locallyConnectedSpace

/-- The bucket-handle is not path connected. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace Space :=
  indecomposable.not_pathPreconnectedSpace

/-- The bucket-handle is not biconnected. -/
theorem not_biconnected : ¬BiconnectedSpace Space := by
  let := TopologicalSpace.metrizableSpaceMetric Space
  exact not_biconnected_of_compact_metric

end TopologyByExample.BucketHandle

namespace TopologyByExample.DyadicSolenoid

/-- Coordinates of a one-parameter arc in the solenoid. -/
def arcCoordinate (n : ℕ) : C(unitInterval, Circle) where
  toFun x := Circle.exp ((x : ℝ) / (2 : ℝ) ^ n)
  continuous_toFun := by fun_prop

/-- The exponential coordinates obey the squaring equations. -/
theorem bonding_arcCoordinate (n : ℕ) (x : unitInterval) :
    square (arcCoordinate (n + 1) x) = arcCoordinate n x := by
  change Circle.exp ((x : ℝ) / (2 : ℝ) ^ (n + 1)) ^ 2 =
    Circle.exp ((x : ℝ) / (2 : ℝ) ^ n)
  rw [← Circle.exp_natCast_mul]
  congr 1
  rw [pow_succ]
  ring

/-- The compatible exponential coordinates give an interval map into the solenoid. -/
def arcMap : C(unitInterval, Space) :=
  lift (X := fun _ ↦ Circle) (fun _ ↦ square) arcCoordinate bonding_arcCoordinate

/-- The zeroth coordinate is injective on this short interval of angles. -/
theorem injective_arcMap : Function.Injective arcMap := by
  intro x y he
  apply Subtype.ext
  apply Circle.exp_injOn_Icc (a := 0) (b := 1)
    (by have := Real.two_le_pi; linarith) x.property y.property
  have h := congrArg (fun z : Space ↦ z.val 0) he
  change Circle.exp ((x : ℝ) / 2 ^ 0) = Circle.exp ((y : ℝ) / 2 ^ 0) at h
  simpa using h

/-- The solenoid contains a nonconstant path. -/
theorem not_totallyPathDisconnectedSpace : ¬TotallyPathDisconnectedSpace Space := by
  intro h
  let p : Path (arcMap 0) (arcMap 1) :=
    { toFun := arcMap, continuous_toFun := arcMap.continuous, source' := rfl, target' := rfl }
  exact zero_ne_one (injective_arcMap (h.eq_of_joined _ _ ⟨p⟩))

/-- The solenoid is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace Space :=
  indecomposable.not_locallyConnectedSpace

/-- The solenoid is not path connected. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace Space :=
  indecomposable.not_pathPreconnectedSpace

/-- The solenoid is not biconnected. -/
theorem not_biconnected : ¬BiconnectedSpace Space := by
  let := TopologicalSpace.metrizableSpaceMetric Space
  exact not_biconnected_of_compact_metric

end TopologyByExample.DyadicSolenoid

end
end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.NyikosPart01
section _Consolidated_005

/-!
# Nyikos's spaces and related constructions (part 1)

Consolidated module combining the following components:
- `NyikosPieces`: Compact pieces for a Nyikos successor block
- `NyikosSeparationData`: Simultaneous preservation of the Nyikos separation sets
- `NyikosBlockCarriers`: Exact carriers for the block recursion
- `NyikosBlockHistory`: Coherent topology before the next ordinal block
- `NyikosNewSeparators`: New separation records at a Nyikos stage
- `NyikosSuccessor`: The Nyikos topology through a new ordinal block
- `NyikosRecords`: Fixed separation records through the ordinal history
- `NyikosStageData`: Data and invariants for the Nyikos ordinal recursion
- `NyikosScheduled`: Scheduled countable sets and ladder centres
- `NyikosEarlier`: The earlier physical strip in the recursive construction

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Compact pieces for a Nyikos successor block -/

noncomputable section
open Set Filter Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

/-- Positions of the new points inside a countable block. -/
abbrev NewIndex := ℕ × ℕ

/-- A new point and a position in its convergent sequence of old pieces. -/
abbrev SequenceIndex := NewIndex × ℕ

/-- A piece centre, including its vertical coordinate bounded by the new point's height. -/
abbrev PointIndex := Σ t : SequenceIndex, Fin (t.1.2 + 1)

/-- A fixed partition of a ladder into countably many infinite sequences. -/
def tripleEquiv : SequenceIndex ≃ ℕ :=
  (Nat.pairEquiv.prodCongr (Equiv.refl ℕ)).trans Nat.pairEquiv

/-- The old ladder point at a prescribed sequence position and height. -/
def centre {a : OmegaOne} (L : Ladder a) (s : PointIndex) : InitialStrip a :=
  L.ladderPoint (tripleEquiv s.1, s.2.val)

/-- Different sequence positions and vertical coordinates specify different centres. -/
theorem injective_centreIndex :
    Function.Injective (fun s : PointIndex ↦ (tripleEquiv s.1, s.2.val)) := by
  rintro ⟨s, i⟩ ⟨t, j⟩ h
  have hst : s = t := tripleEquiv.injective (congrArg Prod.fst h)
  subst t
  have hij : i = j := Fin.ext (congrArg Prod.snd h)
  subst j
  rfl

/-- The centres form a discrete family in the earlier strip. -/
theorem discrete_centres {a : OmegaOne} (L : Ladder a)
    [TopologicalSpace (InitialStrip a)] [T1Space (InitialStrip a)]
    (hrect : ∀ b k, IsOpen {x : InitialStrip a | x.val.1 < b ∧ x.val.2 < k}) :
    IsDiscreteFamily (fun s ↦ ({centre L s} : Set (InitialStrip a))) :=
  (L.discrete_ladderPoints hrect).comp_injective injective_centreIndex

/-- Along every one of the partition sequences, the ladder eventually exceeds any earlier bound. -/
theorem partition_eventually_above {a : OmegaOne} (L : Ladder a)
    (j : NewIndex) {b : OmegaOne} (hb : b < a) :
    ∃ m, ∀ n, m ≤ n → b < L.point (tripleEquiv (j, n)) := by
  obtain ⟨N, hN⟩ := L.cofinal b hb
  have hi : Function.Injective (fun n ↦ tripleEquiv (j, n)) :=
    tripleEquiv.injective.comp (fun _ _ h ↦ (Prod.mk.inj h).2)
  have hf : {n | L.point (tripleEquiv (j, n)) ≤ b}.Finite := by
    apply ((finite_Iio N).preimage hi.injOn).subset
    intro n hn
    change tripleEquiv (j, n) < N
    by_contra h
    exact (not_lt_of_ge hn) (hN.trans_le (L.strictMono.monotone (Nat.le_of_not_gt h)))
  obtain ⟨m, hm⟩ := hf.bddAbove
  refine ⟨m + 1, fun n hn ↦ ?_⟩
  by_contra h
  exact (not_lt_of_ge (hm (le_of_not_gt h))) (lt_of_lt_of_le (Nat.lt_succ_self m) hn)

/-- The finite-avoidance depth at a sequence position. -/
def avoidanceDepth (t : SequenceIndex) : ℕ := t.1.1 + t.1.2 + t.2

/-- The compact-open successor pieces exist with all prescribed local and avoidance conditions. -/
theorem exists_successor_pieces {a : OmegaOne} (L : Ladder a)
    [TopologicalSpace (InitialStrip a)] [T1Space (InitialStrip a)]
    [CollectionwiseNormalSpace (InitialStrip a)] [ZeroDimensionalSpace (InitialStrip a)]
    [WeaklyLocallyCompactSpace (InitialStrip a)]
    (hrect : ∀ b k, IsOpen {x : InitialStrip a | x.val.1 < b ∧ x.val.2 < k})
    (O : PointIndex → Set (InitialStrip a)) (hOo : ∀ s, IsOpen (O s))
    (hcO : ∀ s, centre L s ∈ O s) (F : ℕ → Set (InitialStrip a))
    (hFc : ∀ m, IsClosed (F m)) :
    ∃ D : DiscreteCompactExtension.Data (X := InitialStrip a) (ι := NewIndex),
      (∀ t i, centre L ⟨t, i⟩ ∈ D.piece t) ∧
      (∀ t, D.piece t ⊆ ⋃ i, O ⟨t, i⟩) ∧
      ∀ t m, m ≤ avoidanceDepth t → (∀ i, centre L ⟨t, i⟩ ∉ F m) →
        Disjoint (D.piece t) (F m) := by
  obtain ⟨K, hKc, hKo, hcK, hKO, hKd, hKa⟩ :=
    discrete_compact_isClopen_expansion_avoiding (centre L) (discrete_centres L hrect)
      O hOo hcO F hFc (fun s ↦ avoidanceDepth s.1)
  let D : DiscreteCompactExtension.Data (X := InitialStrip a) (ι := NewIndex) :=
    { piece := fun t ↦ ⋃ i, K ⟨t, i⟩
      discrete := hKd.sigma_iUnion
      clopen := isClopen_finite_group hKo
      compact := isCompact_finite_group hKc }
  refine ⟨D, (fun t i ↦ mem_iUnion.2 ⟨i, hcK ⟨t, i⟩⟩), ?_, ?_⟩
  · intro t
    exact iUnion_mono (fun i ↦ hKO ⟨t, i⟩)
  · intro t m hm hcF
    exact disjoint_iUnion_left.2 (fun i ↦ hKa ⟨t, i⟩ m hm (hcF i))

end TopologyByExample.NyikosDowker
end

/-! ## Simultaneous preservation of the Nyikos separation sets -/

noncomputable section
open Set Filter Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

/-- An earlier separation set and the exact part of the space where it is closed. -/
structure SeparationSet (a : OmegaOne) [TopologicalSpace (InitialStrip a)] where
  /-- The actual earlier set, retained unchanged at subsequent stages. -/
  carrier : Set (InitialStrip a)
  /-- A strict bound for its first-coordinate support. -/
  bound : OmegaOne
  below : bound < a
  support : ∀ x ∈ carrier, x.val.1 < bound
  /-- `none` means global closedness; `some k` means closedness below height `k`. -/
  cut : Option ℕ
  isOpen : IsOpen carrier
  closed : match cut with
    | none => IsClosed carrier
    | some k => IsOpen {x | x.val.2 < k ∧ x ∉ carrier}

namespace SeparationSet

variable {a : OmegaOne} [TopologicalSpace (InitialStrip a)] (R : SeparationSet a)

/-- A height is relevant to the closedness condition exactly below the specified cut. -/
def relevant (q : ℕ) : Prop := ∀ k, R.cut = some k → q < k

/-- Beyond the bounded support, a point of relevant height is outside the closure. -/
theorem notMem_closure_of_bound {x : InitialStrip a}
    (hx : R.bound ≤ x.val.1) (hq : R.relevant x.val.2) : x ∉ closure R.carrier := by
  have hxR : x ∉ R.carrier := fun h ↦ (not_lt_of_ge hx) (R.support x h)
  cases hc : R.cut with
  | none =>
    have hclosed : IsClosed R.carrier := by simpa only [hc] using R.closed
    simpa only [hclosed.closure_eq] using hxR
  | some k =>
    have hopen : IsOpen {y : InitialStrip a | y.val.2 < k ∧ y ∉ R.carrier} := by
      simpa only [hc] using R.closed
    have hsub : R.carrier ⊆ {y : InitialStrip a | y.val.2 < k ∧ y ∉ R.carrier}ᶜ := by
      intro y hy h
      exact h.2 hy
    exact fun h ↦ (closure_minimal hsub hopen.isClosed_compl h) ⟨hq k hc, hxR⟩

/-- Relevance passes to every lower height. -/
theorem relevant_mono {p q : ℕ} (hpq : p ≤ q) (hq : R.relevant q) : R.relevant p :=
  fun k hk ↦ hpq.trans_lt (hq k hk)

end SeparationSet

/-- A successor extension satisfying the common height and separation invariants. -/
structure SuccessorPieces {a : OmegaOne} [TopologicalSpace (InitialStrip a)]
    (L : Ladder a) (R : ℕ → SeparationSet a) where
  /-- The compact clopen pieces used in the new sequence neighbourhoods. -/
  data : DiscreteCompactExtension.Data (X := InitialStrip a) (ι := NewIndex)
  centres : ∀ t i, centre L ⟨t, i⟩ ∈ data.piece t
  height : ∀ j n x, x ∈ data.piece (j, n) → x.val.2 ≤ j.2
  avoids : ∀ m j, (R m).relevant j.2 →
    ∃ N, ∀ n, N ≤ n → Disjoint (R m).carrier (data.piece (j, n))

/-- All earlier separation sets can be preserved by one actual family of successor pieces. -/
theorem exists_preserving_successor_pieces {a : OmegaOne} (L : Ladder a)
    [TopologicalSpace (InitialStrip a)] [T1Space (InitialStrip a)]
    [CollectionwiseNormalSpace (InitialStrip a)] [ZeroDimensionalSpace (InitialStrip a)]
    [WeaklyLocallyCompactSpace (InitialStrip a)]
    (hrect : ∀ b k, IsOpen {x : InitialStrip a | x.val.1 < b ∧ x.val.2 < k})
    (R : ℕ → SeparationSet a) : Nonempty (SuccessorPieces L R) := by
  let O (s : PointIndex) : Set (InitialStrip a) := {x | x.val.2 < s.2.val + 1}
  have hOo : ∀ s, IsOpen (O s) := by
    intro s
    convert hrect a (s.2.val + 1) using 1
    ext x
    exact (and_iff_right x.property).symm
  have hcO : ∀ s, centre L s ∈ O s := fun s ↦ Nat.lt_succ_self s.2.val
  obtain ⟨D, hcD, hDO, hDa⟩ := exists_successor_pieces L hrect O hOo hcO
    (fun m ↦ closure (R m).carrier) (fun _ ↦ isClosed_closure)
  refine ⟨⟨D, hcD, ?_, ?_⟩⟩
  · intro j n x hx
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hDO (j, n) hx)
    exact (Nat.le_of_lt_succ hi).trans (Nat.le_of_lt_succ i.isLt)
  · intro m j hj
    obtain ⟨N, hN⟩ := partition_eventually_above L j (R m).below
    refine ⟨max m N, fun n hn ↦ ?_⟩
    have havoid : Disjoint (D.piece (j, n)) (closure (R m).carrier) := by
      apply hDa (j, n) m
      · exact (le_max_left m N).trans hn |>.trans (Nat.le_add_left n _)
      · intro i
        apply (R m).notMem_closure_of_bound
        · exact (hN n ((le_max_right m N).trans hn)).le
        · exact (R m).relevant_mono (Nat.le_of_lt_succ i.isLt) hj
    exact havoid.symm.mono_left subset_closure

namespace SuccessorPieces

variable {a : OmegaOne} [TopologicalSpace (InitialStrip a)]
variable {L : Ladder a} {R : ℕ → SeparationSet a} (P : SuccessorPieces L R)

/-- A globally closed bookkeeping set stays clopen after adjoining the next block. -/
theorem isClopen_old_image {m : ℕ} (hm : (R m).cut = none) :
    IsClopen (P.data.old '' (R m).carrier) := by
  apply P.data.isClopen_image_old_of_eventually_disjoint
  · exact ⟨by simpa only [hm] using (R m).closed, (R m).isOpen⟩
  · intro j
    exact P.avoids m j (by simp [SeparationSet.relevant, hm])

/-- A relatively closed bookkeeping set stays clopen below its specified height. -/
theorem isClopen_old_trace {m k : ℕ} (hm : (R m).cut = some k) :
    IsClopen {z : {z | P.data.height (fun x ↦ x.val.2) Prod.snd z < k} |
      z.val ∈ P.data.old '' (R m).carrier} := by
  apply P.data.isClopen_old_trace_of_eventually_disjoint
    (fun x ↦ x.val.2) Prod.snd (R m).isOpen
  · simpa only [hm] using (R m).closed
  · exact P.height
  · intro j hj
    exact P.avoids m j (by simpa [SeparationSet.relevant, hm] using hj)

end SuccessorPieces

end TopologyByExample.NyikosDowker
end

/-! ## Exact carriers for the block recursion -/

noncomputable section
open Set

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

/-- Block index, finite ordinal position, and vertical height. -/
abbrev Point := OmegaOne × NewIndex

/-- The original ordinal-strip point represented by block coordinates. -/
def physicalEquiv : Point ≃ OrdinalStrip :=
  (Equiv.prodAssoc OmegaOne ℕ ℕ).symm.trans blockStripEquiv

/-- The original first coordinate of a block point is `ω * a + p`. -/
@[simp]
theorem physicalEquiv_apply (a : OmegaOne) (p q : ℕ) :
    physicalEquiv (a, (p, q)) = (blockCoordinate a p, q) := rfl

/-- The points present before the block at `a` is added. -/
abbrev Before (a : OmegaOne) := {x : Point // x.1 < a}

/-- The points present through the whole block at `a`. -/
abbrev Through (a : OmegaOne) := {x : Point // x.1 ≤ a}

/-- Earlier blocks identify with precisely the corresponding physical initial strip. -/
def beforeEquiv (a : OmegaOne) : Before a ≃ InitialStrip (blockCoordinate a 0) where
  toFun x := ⟨physicalEquiv x.val, (blockCoordinate_lt_start_iff _ _ _).2 x.property⟩
  invFun x := ⟨physicalEquiv.symm x.val, by
    have h : blockCoordinate (physicalEquiv.symm x.val).1 (physicalEquiv.symm x.val).2.1 =
        x.val.1 := congrArg Prod.fst (physicalEquiv.apply_symm_apply x.val)
    exact (blockCoordinate_lt_start_iff _ _ _).1 (h ▸ x.property)⟩
  left_inv x := Subtype.ext (physicalEquiv.symm_apply_apply x.val)
  right_inv x := Subtype.ext (physicalEquiv.apply_symm_apply x.val)

/-- The initial-strip identification preserves the vertical coordinate. -/
@[simp]
theorem beforeEquiv_height (a : OmegaOne) (x : Before a) :
    (beforeEquiv a x).val.2 = x.val.2.2 := rfl

/-- Every proper block initial segment is countable. -/
instance (a : OmegaOne) : Countable (Before a) :=
  (beforeEquiv a).injective.countable

/-- The natural inclusion of all earlier blocks. -/
def oldPoint (a : OmegaOne) (x : Before a) : Through a := ⟨x.val, x.property.le⟩

/-- The point in the newly added block. -/
def newPoint (a : OmegaOne) (j : NewIndex) : Through a := ⟨(a, j), le_rfl⟩

/-- Adjoining a block gives exactly the required ordinal initial carrier. -/
def successorEquiv (a : OmegaOne) : Before a ⊕ NewIndex ≃ Through a :=
  Equiv.ofBijective (Sum.elim (oldPoint a) (newPoint a)) (by
    constructor
    · intro x y h
      cases x with
      | inl x =>
        cases y with
        | inl y => exact congrArg Sum.inl (Subtype.ext (congrArg (fun z : Through a ↦ z.val) h))
        | inr j =>
          have ha := congrArg (fun z : Through a ↦ z.val.1) h
          exact False.elim ((ne_of_lt x.property) ha)
      | inr i =>
        cases y with
        | inl y =>
          have ha := congrArg (fun z : Through a ↦ z.val.1) h
          exact False.elim ((ne_of_lt y.property) ha.symm)
        | inr j => exact congrArg Sum.inr (congrArg (fun z : Through a ↦ z.val.2) h)
    · intro x
      rcases lt_or_eq_of_le x.property with h | h
      · exact ⟨Sum.inl ⟨x.val, h⟩, rfl⟩
      · exact ⟨Sum.inr x.val.2, Subtype.ext (Prod.ext h.symm rfl)⟩)

/-- The successor identification agrees with the earlier inclusion. -/
@[simp]
theorem successorEquiv_inl (a : OmegaOne) (x : Before a) :
    successorEquiv a (.inl x) = oldPoint a x := rfl

/-- The successor identification agrees with the newly adjoined point. -/
@[simp]
theorem successorEquiv_inr (a : OmegaOne) (j : NewIndex) :
    successorEquiv a (.inr j) = newPoint a j := rfl

/-- Every stage through a block is still countable. -/
instance (a : OmegaOne) : Countable (Through a) :=
  (successorEquiv a).symm.injective.countable

/-- A completed earlier block includes into a later completed stage. -/
def throughInclusion {a b : OmegaOne} (h : a ≤ b) : Through a → Through b :=
  fun x ↦ ⟨x.val, x.property.trans h⟩

/-- A completed earlier block includes into the carrier before a later block. -/
def beforeInclusion {a b : OmegaOne} (h : a < b) : Through a → Before b :=
  fun x ↦ ⟨x.val, x.property.trans_lt h⟩

end TopologyByExample.NyikosDowker
end

/-! ## Coherent topology before the next ordinal block -/

noncomputable section
open Set Filter Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

/-- The coherent completed stages strictly before a specified block. -/
structure History (a : OmegaOne) where
  /-- The topology already chosen through each earlier block. -/
  topology : ∀ b : Iio a, TopologicalSpace (Through b.val)
  coherent : ∀ (b c : Iio a) (h : b ≤ c),
    @IsOpenEmbedding (Through b.val) (Through c.val) (topology b) (topology c)
      (throughInclusion h)

namespace History

variable {a : OmegaOne} (H : History a)

/-- A completed earlier stage with its specified topology. -/
def Stage (_H : History a) (b : Iio a) := Through b.val

instance (b : Iio a) : TopologicalSpace (H.Stage b) := H.topology b

/-- The earlier completed stage as a subset of the carrier before the next block. -/
def stageSet (_H : History a) (b : Iio a) : Set (Before a) := {x | x.val.1 ≤ b.val}

/-- The nested-subtype description has exactly the earlier stage's carrier. -/
def stageEquiv (b : Iio a) : H.stageSet b ≃ H.Stage b where
  toFun x := ⟨x.val.val, x.property⟩
  invFun x := ⟨⟨x.val, x.property.trans_lt b.property⟩, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl

/-- The coherent open-union data associated to the previous blocks. -/
def unionData : CoherentOpenUnion.Data (Before a) (Iio a) where
  stage := H.stageSet
  monotone := by
    intro b c h x hx
    change x.val.1 ≤ b.val at hx
    change x.val.1 ≤ c.val
    exact hx.trans h
  cover := by
    ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    refine ⟨⟨x.val.1, x.property⟩, ?_⟩
    change x.val.1 ≤ x.val.1
    exact le_rfl
  topology b := TopologicalSpace.induced (H.stageEquiv b) inferInstance
  openEmbedding b c h := by
    let Tb : TopologicalSpace (H.stageSet b) :=
      TopologicalSpace.induced (H.stageEquiv b) inferInstance
    let Tc : TopologicalSpace (H.stageSet c) :=
      TopologicalSpace.induced (H.stageEquiv c) inferInstance
    let eb : H.stageSet b ≃ₜ H.Stage b :=
      (H.stageEquiv b).toHomeomorphOfIsInducing ⟨rfl⟩
    let ec : H.stageSet c ≃ₜ H.Stage c :=
      (H.stageEquiv c).toHomeomorphOfIsInducing ⟨rfl⟩
    have hbc : IsOpenEmbedding (show H.Stage b → H.Stage c from throughInclusion h) :=
      H.coherent b c h
    exact ec.isOpenEmbedding.of_comp _ (hbc.comp eb.isOpenEmbedding)

/-- The topology on the carrier before the next block. -/
def Space (_H : History a) := Before a

instance : TopologicalSpace H.Space := inferInstanceAs (TopologicalSpace H.unionData.Space)

/-- Every earlier completed stage is homeomorphic to its stage in the union data. -/
def stageHomeomorph (b : Iio a) : H.unionData.Stage b ≃ₜ H.Stage b :=
  (show H.unionData.Stage b ≃ H.Stage b from H.stageEquiv b).toHomeomorphOfIsInducing ⟨rfl⟩

/-- The actual earlier-stage inclusion into the topology before the next block. -/
def inclusion (b : Iio a) : H.Stage b → H.Space := beforeInclusion b.property

/-- Every earlier topology is retained as an open subspace. -/
theorem isOpenEmbedding_inclusion (b : Iio a) : IsOpenEmbedding (H.inclusion b) := by
  change IsOpenEmbedding (H.unionData.inclusion b ∘ (H.stageHomeomorph b).symm)
  exact (H.unionData.isOpenEmbedding_inclusion b).comp (H.stageHomeomorph b).symm.isOpenEmbedding

/-- A set before the next block is open precisely when all its earlier traces are open. -/
theorem isOpen_iff (U : Set H.Space) : IsOpen U ↔ ∀ b, IsOpen (H.inclusion b ⁻¹' U) := by
  refine (H.unionData.isOpen_iff (U : Set H.unionData.Space)).trans ?_
  apply forall_congr'
  intro b
  exact ((H.stageHomeomorph b).symm.isOpen_preimage).symm

/-- To check openness it suffices to check all completed stages after any fixed earlier one. -/
theorem isOpen_of_eventually_isOpen (b : Iio a) {U : Set H.Space}
    (hU : ∀ c : Iio a, b ≤ c → IsOpen (H.inclusion c ⁻¹' U)) : IsOpen U := by
  apply (H.isOpen_iff U).2
  intro c
  rcases le_total b c with h | h
  · exact hU c h
  · have hcb : IsOpenEmbedding (show H.Stage c → H.Stage b from throughInclusion h) :=
      H.coherent c b h
    exact (hU b le_rfl).preimage hcb.continuous

/-- Closedness is likewise preserved when every sufficiently late stage has closed trace. -/
theorem isClosed_of_eventually_isClosed (b : Iio a) {F : Set H.Space}
    (hF : ∀ c : Iio a, b ≤ c → IsClosed (H.inclusion c ⁻¹' F)) : IsClosed F := by
  rw [← isOpen_compl_iff]
  exact H.isOpen_of_eventually_isOpen b (fun c hc ↦ (hF c hc).isOpen_compl)

/-- First countability of all earlier completed stages passes to the current carrier. -/
instance [∀ b, FirstCountableTopology (H.Stage b)] : FirstCountableTopology H.Space := by
  let (b : Iio a) : FirstCountableTopology (H.unionData.Stage b) :=
    (H.stageHomeomorph b).isEmbedding.firstCountableTopology
  exact inferInstanceAs (FirstCountableTopology H.unionData.Space)

/-- Hausdorffness of all earlier completed stages passes to the current carrier. -/
instance [∀ b, T2Space (H.Stage b)] : T2Space H.Space := by
  let (b : Iio a) : T2Space (H.unionData.Stage b) :=
    (H.stageHomeomorph b).isEmbedding.t2Space
  exact inferInstanceAs (T2Space H.unionData.Space)

/-- Compact neighbourhoods from earlier stages remain compact neighbourhoods. -/
instance [∀ b, T2Space (H.Stage b)] [∀ b, WeaklyLocallyCompactSpace (H.Stage b)] :
    LocallyCompactSpace H.Space := by
  let (b : Iio a) : T2Space (H.unionData.Stage b) :=
    (H.stageHomeomorph b).isEmbedding.t2Space
  let (b : Iio a) : LocallyCompactSpace (H.unionData.Stage b) :=
    (H.stageHomeomorph b).isOpenEmbedding.locallyCompactSpace
  exact inferInstanceAs (LocallyCompactSpace H.unionData.Space)

/-- Zero-dimensionality passes through the exact earlier-stage identifications. -/
instance [∀ b, T2Space (H.Stage b)] [∀ b, WeaklyLocallyCompactSpace (H.Stage b)]
    [∀ b, ZeroDimensionalSpace (H.Stage b)] : ZeroDimensionalSpace H.Space := by
  let (b : Iio a) : T2Space (H.unionData.Stage b) :=
    (H.stageHomeomorph b).isEmbedding.t2Space
  let (b : Iio a) : LocallyCompactSpace (H.unionData.Stage b) :=
    (H.stageHomeomorph b).isOpenEmbedding.locallyCompactSpace
  let (b : Iio a) : ZeroDimensionalSpace (H.unionData.Stage b) :=
    zeroDimensionalSpace_of_isInducing (H.stageHomeomorph b).isInducing
  exact inferInstanceAs (ZeroDimensionalSpace H.unionData.Space)

end History

end TopologyByExample.NyikosDowker
end

/-! ## New separation records at a Nyikos stage -/

noncomputable section
open Set Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

/-- Open initial rectangles give open initial first-coordinate strips. -/
theorem isOpen_first_lt {a : OmegaOne} [TopologicalSpace (InitialStrip a)]
    (hrect : ∀ b k, IsOpen {x : InitialStrip a | x.val.1 < b ∧ x.val.2 < k})
    (b : OmegaOne) : IsOpen {x : InitialStrip a | x.val.1 < b} := by
  have he : {x : InitialStrip a | x.val.1 < b} =
      ⋃ k : ℕ, {x | x.val.1 < b ∧ x.val.2 < k} := by
    ext x
    constructor
    · intro hx
      exact mem_iUnion.2 ⟨x.val.2 + 1, hx, Nat.lt_succ_self _⟩
    · intro hx
      obtain ⟨k, hk⟩ := mem_iUnion.1 hx
      exact hk.1
  rw [he]
  exact isOpen_iUnion (hrect b)

/-- Open initial rectangles give open finite-height strips. -/
theorem isOpen_height_lt {a : OmegaOne} [TopologicalSpace (InitialStrip a)]
    (hrect : ∀ b k, IsOpen {x : InitialStrip a | x.val.1 < b ∧ x.val.2 < k})
    (k : ℕ) : IsOpen {x : InitialStrip a | x.val.2 < k} := by
  convert hrect a k using 1
  ext x
  exact (and_iff_right x.property).symm

/-- The exact `Z` and `W` records introduced for the current listed set. -/
structure NewSeparators {a : OmegaOne} [TopologicalSpace (InitialStrip a)]
    (A : Set (InitialStrip a)) where
  /-- The globally clopen separation record. -/
  z : SeparationSet a
  /-- The separation record for each finite-height strip. -/
  w : ℕ → SeparationSet a
  z_cut : z.cut = none
  w_cut : ∀ k, (w k).cut = some k
  z_contains : IsClosed A → A ⊆ z.carrier
  z_empty : ¬ IsClosed A → z.carrier = ∅
  w_height : ∀ k, (w k).carrier ⊆ {x | x.val.2 < k}
  w_contains : ∀ k, ¬ IsClosed A → A ⊆ {x | x.val.2 < k} →
    IsClosed ((Subtype.val : {x : InitialStrip a | x.val.2 < k} → InitialStrip a) ⁻¹' A) →
      A ⊆ (w k).carrier
  w_empty : ∀ k, IsClosed A → (w k).carrier = ∅

/-- The new bounded separation records exist at every countable well-behaved stage. -/
theorem exists_newSeparators {a : OmegaOne} [TopologicalSpace (InitialStrip a)]
    [T2Space (InitialStrip a)] [WeaklyLocallyCompactSpace (InitialStrip a)]
    [ZeroDimensionalSpace (InitialStrip a)]
    (hrect : ∀ b k, IsOpen {x : InitialStrip a | x.val.1 < b ∧ x.val.2 < k})
    (A : Set (InitialStrip a)) (b : OmegaOne) (hb : b < a)
    (hAb : A ⊆ {x | x.val.1 < b}) : Nonempty (NewSeparators A) := by
  classical
  have hz : ∃ Z : Set (InitialStrip a), IsClopen Z ∧ Z ⊆ {x | x.val.1 < b} ∧
      (IsClosed A → A ⊆ Z) ∧ (¬ IsClosed A → Z = ∅) := by
    by_cases hA : IsClosed A
    · obtain ⟨Z, hZ, hAZ, hZb⟩ := exists_clopen_separator_of_countable_locallyCompact
        hA (isOpen_first_lt hrect b) hAb
      exact ⟨Z, hZ, hZb, fun _ ↦ hAZ, fun hn ↦ (hn hA).elim⟩
    · exact ⟨∅, isClopen_empty, empty_subset _, fun h ↦ (hA h).elim, fun _ ↦ rfl⟩
  obtain ⟨Z, hZ, hZb, hAZ, hZempty⟩ := hz
  have hw (k : ℕ) : ∃ W : Set (InitialStrip a), IsOpen W ∧
      W ⊆ {x | x.val.2 < k} ∩ {x | x.val.1 < b} ∧
      IsOpen {x | x.val.2 < k ∧ x ∉ W} ∧
      (¬ IsClosed A → A ⊆ {x | x.val.2 < k} →
        IsClosed ((Subtype.val : {x : InitialStrip a | x.val.2 < k} → InitialStrip a) ⁻¹' A) →
          A ⊆ W) ∧ (IsClosed A → W = ∅) := by
    by_cases hA : ¬ IsClosed A ∧ A ⊆ {x | x.val.2 < k} ∧
        IsClosed ((Subtype.val : {x : InitialStrip a | x.val.2 < k} → InitialStrip a) ⁻¹' A)
    · obtain ⟨W, hW, hAW, hWH, hWc⟩ :=
        exists_relatively_clopen_separator_of_countable_locallyCompact
          (isOpen_height_lt hrect k) (isOpen_first_lt hrect b) hA.2.2 hA.2.1 hAb
      exact ⟨W, hW, hWH, hWc, fun _ _ _ ↦ hAW, fun h ↦ (hA.1 h).elim⟩
    · refine ⟨∅, isOpen_empty, empty_subset _, ?_, ?_, fun _ ↦ rfl⟩
      · simpa only [mem_empty_iff_false, not_false_eq_true, and_true] using isOpen_height_lt hrect k
      · intro h₁ h₂ h₃
        exact (hA ⟨h₁, h₂, h₃⟩).elim
  choose W hWo hWb hWc hAW hWempty using hw
  refine ⟨{
    z := {
      carrier := Z
      bound := b
      below := hb
      support := fun _ hx ↦ hZb hx
      cut := none
      isOpen := hZ.isOpen
      closed := hZ.isClosed }
    w := fun k ↦ {
      carrier := W k
      bound := b
      below := hb
      support := fun _ hx ↦ (hWb k hx).2
      cut := some k
      isOpen := hWo k
      closed := hWc k }
    z_cut := rfl
    w_cut := fun _ ↦ rfl
    z_contains := hAZ
    z_empty := hZempty
    w_height := fun k _ hx ↦ (hWb k hx).1
    w_contains := hAW
    w_empty := hWempty }⟩

end TopologyByExample.NyikosDowker
end

/-! ## The Nyikos topology through a new ordinal block -/

noncomputable section
open Set Filter Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

namespace SuccessorPieces

variable {a : OmegaOne} [TopologicalSpace (InitialStrip (blockCoordinate a 0))]
variable {L : Ladder (blockCoordinate a 0)} {R : ℕ → SeparationSet (blockCoordinate a 0)}
variable (P : SuccessorPieces L R)

/-- The physical coordinates of an old point or a point in the newly added block. -/
def coordinates (z : P.data.Model) : OrdinalStrip :=
  Sum.elim Subtype.val (fun j ↦ (blockCoordinate a j.1, j.2)) (P.data.pointEquiv.symm z)

/-- Old points retain their original physical coordinates. -/
@[simp]
theorem coordinates_old (x : InitialStrip (blockCoordinate a 0)) :
    P.coordinates (P.data.old x) = x.val := by
  change Sum.elim _ _ (P.data.pointEquiv.symm (P.data.pointEquiv (.inl x))) = _
  rw [P.data.pointEquiv.symm_apply_apply]
  rfl

/-- New points have the designated ordinal and height coordinates. -/
@[simp]
theorem coordinates_added (j : NewIndex) :
    P.coordinates (P.data.added j) = (blockCoordinate a j.1, j.2) := by
  change Sum.elim _ _ (P.data.pointEquiv.symm (P.data.pointEquiv (.inr j))) = _
  rw [P.data.pointEquiv.symm_apply_apply]
  rfl

/-- A new point's tail has only that new point and earlier points of no greater height. -/
theorem tail_support {j : NewIndex} {m : ℕ} {z : P.data.Model}
    (hz : z ∈ P.data.tail j m) : z = P.data.added j ∨
      ((P.coordinates z).1 < blockCoordinate a 0 ∧ (P.coordinates z).2 ≤ j.2) := by
  rcases (P.data.mem_tail_iff j m z).1 hz with h | ⟨n, _, x, rfl⟩
  · exact Or.inl h
  · exact Or.inr ⟨by simpa only [P.coordinates_old] using x.val.property,
      by simpa only [P.coordinates_old] using P.height j n x.val x.property⟩

/-- Every initial physical rectangle is open after the new block is attached. -/
theorem isOpen_rectangle
    (hrect : ∀ b k, IsOpen {x : InitialStrip (blockCoordinate a 0) |
      x.val.1 < b ∧ x.val.2 < k}) (b : OmegaOne) (k : ℕ) :
    IsOpen {z | (P.coordinates z).1 < b ∧ (P.coordinates z).2 < k} := by
  rw [isOpen_iff_mem_nhds]
  intro z hz
  obtain ⟨w, rfl⟩ := P.data.bijective_pointMap.surjective z
  rcases w with x | j
  · have hx : x.val.1 < b ∧ x.val.2 < k := by
      simpa only [Sum.elim_inl, mem_ofPred_eq, P.coordinates_old] using hz
    have hU := P.data.isOpenEmbedding_old.isOpenMap _ (hrect b k)
    refine mem_of_superset (hU.mem_nhds (mem_image_of_mem _ hx)) ?_
    rintro _ ⟨y, hy, rfl⟩
    simpa only [mem_ofPred_eq, P.coordinates_old] using hy
  · have hj : blockCoordinate a j.1 < b ∧ j.2 < k := by
      simpa only [Sum.elim_inr, mem_ofPred_eq, P.coordinates_added, Prod.fst, Prod.snd] using hz
    refine mem_of_superset
      ((P.data.isOpen_tail j 0).mem_nhds (P.data.added_mem_tail j 0)) ?_
    intro z hz
    rcases P.tail_support hz with rfl | h
    · simpa only [mem_ofPred_eq, P.coordinates_added, Prod.fst, Prod.snd] using hj
    · exact ⟨h.1.trans ((start_le_blockCoordinate a j.1).trans_lt hj.1), h.2.trans_lt hj.2⟩

/-- Every prescribed ladder centre belongs to all applicable tail neighbourhoods. -/
theorem centre_mem_tail (j : NewIndex) {m n : ℕ} (hmn : m ≤ n) (i : Fin (j.2 + 1)) :
    P.data.old (centre L ⟨(j, n), i⟩) ∈ P.data.tail j m :=
  (P.data.old_mem_tail_iff j m _).2 ⟨n, hmn, P.centres (j, n) i⟩

/-- The exact carrier identification from the completed block to the extension model. -/
def blockModelEquiv : Through a ≃ P.data.Model :=
  ((successorEquiv a).symm.trans
    ((beforeEquiv a).sumCongr (Equiv.refl NewIndex))).trans P.data.pointEquiv

/-- The topology through the new block, on its actual ordinal carrier. -/
def Space (_P : SuccessorPieces L R) := Through a

instance : TopologicalSpace P.Space :=
  TopologicalSpace.induced P.blockModelEquiv inferInstance

/-- The completed carrier is homeomorphic to the compactified-sum construction. -/
def modelHomeomorph : P.Space ≃ₜ P.data.Model :=
  (show P.Space ≃ P.data.Model from P.blockModelEquiv).toHomeomorphOfIsInducing ⟨rfl⟩

/-- Model coordinates agree exactly with the original ordinal-strip identification. -/
theorem coordinates_blockModelEquiv (x : Through a) :
    P.coordinates (P.blockModelEquiv x) = physicalEquiv x.val := by
  obtain ⟨w, rfl⟩ := (successorEquiv a).surjective x
  dsimp only [blockModelEquiv, Equiv.trans_apply]
  rw [(successorEquiv a).symm_apply_apply]
  cases w with
  | inl x =>
    change P.coordinates (P.data.old (beforeEquiv a x)) = _
    rw [P.coordinates_old]
    rfl
  | inr j =>
    change P.coordinates (P.data.added j) = _
    rw [P.coordinates_added]
    rfl

/-- The earlier physical strip includes as an open subspace with its original topology. -/
def oldInclusion (x : InitialStrip (blockCoordinate a 0)) : P.Space :=
  oldPoint a ((beforeEquiv a).symm x)

/-- The new-block model sends the old strip inclusion to the original embedding. -/
@[simp]
theorem modelHomeomorph_old (x : InitialStrip (blockCoordinate a 0)) :
    P.modelHomeomorph (P.oldInclusion x) = P.data.old x := by
  change P.data.pointEquiv
    (((beforeEquiv a).sumCongr (Equiv.refl NewIndex))
      ((successorEquiv a).symm (successorEquiv a (.inl ((beforeEquiv a).symm x))))) = _
  rw [(successorEquiv a).symm_apply_apply]
  simp only [Equiv.sumCongr_apply, Sum.map_inl, (beforeEquiv a).apply_symm_apply]
  rfl

/-- The earlier stage remains exactly the same open subspace. -/
theorem isOpenEmbedding_oldInclusion : IsOpenEmbedding P.oldInclusion := by
  apply P.modelHomeomorph.isOpenEmbedding.of_comp
  simpa only [Function.comp_def, P.modelHomeomorph_old] using P.data.isOpenEmbedding_old

/-- The completed block is Hausdorff when the earlier stage is Hausdorff. -/
instance [T2Space (InitialStrip (blockCoordinate a 0))] : T2Space P.Space := by
  let := P.data.t2Space_model
  exact P.modelHomeomorph.isEmbedding.t2Space

/-- The completed block is first countable when the earlier stage is first countable. -/
instance [FirstCountableTopology (InitialStrip (blockCoordinate a 0))] :
    FirstCountableTopology P.Space := by
  let := P.data.firstCountable_model
  exact P.modelHomeomorph.isEmbedding.firstCountableTopology

/-- Local compactness is retained by the exact carrier transport. -/
instance [T2Space (InitialStrip (blockCoordinate a 0))]
    [WeaklyLocallyCompactSpace (InitialStrip (blockCoordinate a 0))] :
    LocallyCompactSpace P.Space := by
  let := P.data.locallyCompact_model
  exact P.modelHomeomorph.isOpenEmbedding.locallyCompactSpace

/-- The new topology retains a clopen basis. -/
instance [T2Space (InitialStrip (blockCoordinate a 0))]
    [WeaklyLocallyCompactSpace (InitialStrip (blockCoordinate a 0))]
    [ZeroDimensionalSpace (InitialStrip (blockCoordinate a 0))] : ZeroDimensionalSpace P.Space := by
  let := P.data.zeroDimensional_model
  exact zeroDimensionalSpace_of_isInducing P.modelHomeomorph.isInducing

end SuccessorPieces

end TopologyByExample.NyikosDowker
end

/-! ## Fixed separation records through the ordinal history -/

noncomputable section
open Set Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

/-- A fixed bounded subset of the original carrier, with its closedness height. -/
structure Record where
  /-- The same point set is used at every subsequent stage. -/
  carrier : Set Point
  /-- A strict bound for its physical first coordinates. -/
  bound : OmegaOne
  support : ∀ x ∈ carrier, (physicalEquiv x).1 < bound
  /-- `none` requires global closedness, while `some k` requires a closed trace below `k`. -/
  cut : Option ℕ

namespace Record

/-- The topological invariant of a record in a space mapped into the original carrier. -/
structure Valid (r : Record) {X : Type*} [TopologicalSpace X] (f : X → Point) : Prop where
  isOpen : IsOpen (f ⁻¹' r.carrier)
  closed : match r.cut with
    | none => IsClosed (f ⁻¹' r.carrier)
    | some k => IsOpen {x | (f x).2.2 < k ∧ f x ∉ r.carrier}

/-- Restricting a valid record along a continuous map preserves validity. -/
theorem Valid.preimage {r : Record} {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : Y → Point} (h : r.Valid f) {g : X → Y} (hg : Continuous g) : r.Valid (f ∘ g) := by
  constructor
  · exact h.isOpen.preimage hg
  · cases hc : r.cut with
    | none =>
      have hF : IsClosed (f ⁻¹' r.carrier) := by simpa only [hc] using h.closed
      exact hF.preimage hg
    | some k =>
      have hF : IsOpen {x | (f x).2.2 < k ∧ f x ∉ r.carrier} := by
        simpa only [hc] using h.closed
      exact hF.preimage hg

/-- Validity at all sufficiently late completed stages gives validity before the next block. -/
theorem valid_history {a : OmegaOne} (H : History a) (r : Record) (b : Iio a)
    (h : ∀ c : Iio a, b ≤ c → r.Valid (fun x : H.Stage c ↦ x.val)) :
    r.Valid (fun x : H.Space ↦ x.val) := by
  constructor
  · exact H.isOpen_of_eventually_isOpen b (fun c hc ↦ (h c hc).isOpen)
  · cases hc : r.cut with
    | none =>
      apply H.isClosed_of_eventually_isClosed b
      intro c hbc
      change IsClosed ((fun x : H.Stage c ↦ x.val) ⁻¹' r.carrier)
      simpa only [hc] using (h c hbc).closed
    | some k =>
      apply H.isOpen_of_eventually_isOpen b
      intro c hbc
      change IsOpen {x : H.Stage c | x.val.2.2 < k ∧ x.val ∉ r.carrier}
      simpa only [hc] using (h c hbc).closed

/-- The actual original-carrier point corresponding to an initial-strip point. -/
def physicalPoint {a : OmegaOne} (x : InitialStrip a) : Point := physicalEquiv.symm x.val

/-- Converting a bounded valid original record to the successor selection interface. -/
def toSeparationSet {a : OmegaOne} [TopologicalSpace (InitialStrip a)]
    (r : Record) (hr : r.bound < a) (hvalid : r.Valid (physicalPoint (a := a))) :
    SeparationSet a where
  carrier := physicalPoint ⁻¹' r.carrier
  bound := r.bound
  below := hr
  support x hx := by
    have h := r.support (physicalPoint x) hx
    simpa only [physicalPoint, physicalEquiv.apply_symm_apply] using h
  cut := r.cut
  isOpen := hvalid.isOpen
  closed := by
    cases hc : r.cut with
    | none => simpa only [hc] using hvalid.closed
    | some k =>
      have hheight (x : InitialStrip a) : (physicalPoint x).2.2 = x.val.2 :=
        congrArg Prod.snd (physicalEquiv.apply_symm_apply x.val)
      simpa only [hc, hheight, mem_preimage] using hvalid.closed

/-- A newly selected separation set becomes a fixed subset of the original carrier. -/
def ofSeparationSet {a : OmegaOne} [TopologicalSpace (InitialStrip a)]
    (r : SeparationSet a) : Record where
  carrier := physicalEquiv ⁻¹' (Subtype.val '' r.carrier)
  bound := r.bound
  support := by
    rintro x ⟨y, hy, he⟩
    rw [← he]
    exact r.support y hy
  cut := r.cut

/-- The fixed record restricts back to the exact newly selected separation set. -/
theorem ofSeparationSet_preimage {a : OmegaOne} [TopologicalSpace (InitialStrip a)]
    (r : SeparationSet a) : physicalPoint ⁻¹' (ofSeparationSet r).carrier = r.carrier := by
  ext x
  change physicalEquiv (physicalEquiv.symm x.val) ∈ Subtype.val '' r.carrier ↔ _
  rw [physicalEquiv.apply_symm_apply]
  exact Subtype.val_injective.mem_set_image

/-- A newly selected separation set has the required original-carrier validity. -/
theorem valid_ofSeparationSet {a : OmegaOne} [TopologicalSpace (InitialStrip a)]
    (r : SeparationSet a) : (ofSeparationSet r).Valid (physicalPoint (a := a)) := by
  constructor
  · rw [ofSeparationSet_preimage]
    exact r.isOpen
  · have hheight (x : InitialStrip a) : (physicalPoint x).2.2 = x.val.2 :=
      congrArg Prod.snd (physicalEquiv.apply_symm_apply x.val)
    have hcar (x : InitialStrip a) :
        physicalPoint x ∈ (ofSeparationSet r).carrier ↔ x ∈ r.carrier := by
      change x ∈ physicalPoint ⁻¹' (ofSeparationSet r).carrier ↔ _
      rw [ofSeparationSet_preimage]
    change match r.cut with
      | none => IsClosed ((physicalPoint (a := a)) ⁻¹' (ofSeparationSet r).carrier)
      | some k => IsOpen {x : InitialStrip a | (physicalPoint x).2.2 < k ∧
          physicalPoint x ∉ (ofSeparationSet r).carrier}
    cases hc : r.cut with
    | none =>
      rw [ofSeparationSet_preimage]
      simpa only [hc] using r.closed
    | some k =>
      simp_rw [hheight, hcar]
      simpa only [hc] using r.closed

end Record

end TopologyByExample.NyikosDowker
end

/-! ## Data and invariants for the Nyikos ordinal recursion -/

noncomputable section
open Set Filter Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

/-- Indices for the one `Z` record and the two sequences `W` and `G`. -/
abbrev BookIndex := Unit ⊕ (ℕ ⊕ ℕ)

/-- The globally clopen record index. -/
def zIndex : BookIndex := .inl ()

/-- The finite-height containment record index. -/
def wIndex (k : ℕ) : BookIndex := .inr (.inl k)

/-- The deleted-rectangle separation record index. -/
def gIndex (k : ℕ) : BookIndex := .inr (.inr k)

/-- An empty fixed record, used when no separation requirement is scheduled. -/
def emptyRecord (b : OmegaOne) (cut : Option ℕ) : Record where
  carrier := ∅
  bound := b
  support := by simp
  cut := cut

/-- All choices made when the block at `a` is attached. -/
structure StageDatum (a : OmegaOne) where
  /-- The actual topology through the completed block. -/
  topology : TopologicalSpace (Through a)
  /-- The new records, kept as fixed subsets of the final carrier. -/
  record : BookIndex → Record
  /-- The new points' compact clopen tail neighbourhoods. -/
  neighbourhood : NewIndex → ℕ → Set Point

instance (a : OmegaOne) : Nonempty (StageDatum a) :=
  ⟨⟨⊥, fun _ ↦ emptyRecord (blockCoordinate a 0) none, fun _ _ ↦ ∅⟩⟩

namespace StageDatum

variable {a : OmegaOne} (d : StageDatum a)

/-- A completed stage with its chosen topology. -/
def Space (_d : StageDatum a) := Through a

instance : TopologicalSpace d.Space := d.topology

/-- The original-carrier trace map on a completed stage. -/
def point (x : d.Space) : Point := x.val

/-- The stage-local invariants, including the exact new neighbourhoods and separation records. -/
structure LocalGood : Prop where
  firstCountable : FirstCountableTopology d.Space
  hausdorff : T2Space d.Space
  locallyCompact : LocallyCompactSpace d.Space
  zeroDimensional : ZeroDimensionalSpace d.Space
  rectangles : ∀ b k, IsOpen {x : d.Space |
    (physicalEquiv x.val).1 < b ∧ x.val.2.2 < k}
  record_valid : ∀ i, (d.record i).Valid d.point
  record_bound : ∀ i, (d.record i).bound ≤ blockCoordinate a 0
  z_cut : (d.record zIndex).cut = none
  w_cut : ∀ k, (d.record (wIndex k)).cut = some k
  g_cut : ∀ k, (d.record (gIndex k)).cut = some k
  w_height : ∀ k, (d.record (wIndex k)).carrier ⊆ {x | x.2.2 < k}
  g_contains : ∀ k (x : Before a), k ≤ x.val.2.2 → x.val ∈ (d.record (gIndex k)).carrier
  basis : ∀ j, (𝓝 (show d.Space from newPoint a j)).HasBasis (fun _ : ℕ ↦ True)
    (fun n ↦ d.point ⁻¹' d.neighbourhood j n)
  compact : ∀ j n, IsCompact (d.point ⁻¹' d.neighbourhood j n)
  clopen : ∀ j n, IsClopen (d.point ⁻¹' d.neighbourhood j n)
  support : ∀ j n x, x ∈ d.neighbourhood j n →
    x = (a, j) ∨ (x.1 < a ∧ x.2.2 ≤ j.2)

/-- Compatibility with all previously chosen stages and their actual separation sets. -/
structure Good (h : ∀ b, b < a → StageDatum b) : Prop extends LocalGood d where
  coherent : ∀ b (hb : b < a),
    @IsOpenEmbedding (Through b) (Through a) (h b hb).topology d.topology
      (throughInclusion hb.le)
  records_preserved : ∀ b (hb : b < a) i, ((h b hb).record i).Valid d.point

/-- A valid earlier family determines the coherent history used for the next step. -/
def history (h : ∀ b, b < a → StageDatum b)
    (hg : ∀ b (hb : b < a), (h b hb).Good (fun c hc ↦ h c (hc.trans hb))) : History a where
  topology b := (h b.val b.property).topology
  coherent b c hbc := by
    rcases lt_or_eq_of_le hbc with hlt | heq
    · exact (hg c.val c.property).coherent b.val hlt
    · subst c
      let : TopologicalSpace (Through b.val) := (h b.val b.property).topology
      exact IsOpenEmbedding.id

/-- The history retains the earlier first-countable topologies. -/
theorem history_firstCountable (h : ∀ b, b < a → StageDatum b)
    (hg : ∀ b (hb : b < a), (h b hb).Good (fun c hc ↦ h c (hc.trans hb)))
    (b : Iio a) : FirstCountableTopology ((history h hg).Stage b) :=
  (hg b.val b.property).firstCountable

/-- The history retains the earlier Hausdorff topologies. -/
theorem history_t2Space (h : ∀ b, b < a → StageDatum b)
    (hg : ∀ b (hb : b < a), (h b hb).Good (fun c hc ↦ h c (hc.trans hb)))
    (b : Iio a) : T2Space ((history h hg).Stage b) :=
  (hg b.val b.property).hausdorff

/-- The history retains the earlier locally compact topologies. -/
theorem history_locallyCompact (h : ∀ b, b < a → StageDatum b)
    (hg : ∀ b (hb : b < a), (h b hb).Good (fun c hc ↦ h c (hc.trans hb)))
    (b : Iio a) : LocallyCompactSpace ((history h hg).Stage b) :=
  (hg b.val b.property).locallyCompact

/-- The history retains the earlier clopen bases. -/
theorem history_zeroDimensional (h : ∀ b, b < a → StageDatum b)
    (hg : ∀ b (hb : b < a), (h b hb).Good (fun c hc ↦ h c (hc.trans hb)))
    (b : Iio a) : ZeroDimensionalSpace ((history h hg).Stage b) :=
  (hg b.val b.property).zeroDimensional

/-- Every earlier separation record remains valid in the topology before the next block. -/
theorem history_record_valid (h : ∀ b, b < a → StageDatum b)
    (hg : ∀ b (hb : b < a), (h b hb).Good (fun c hc ↦ h c (hc.trans hb)))
    (b : Iio a) (i : BookIndex) :
    ((h b.val b.property).record i).Valid
      (fun x : (history h hg).Space ↦ x.val) := by
  apply Record.valid_history (history h hg) _ b
  intro c hbc
  rcases lt_or_eq_of_le hbc with hlt | heq
  · exact (hg c.val c.property).records_preserved b.val hlt i
  · subst c
    exact (hg b.val b.property).record_valid i

end StageDatum

end TopologyByExample.NyikosDowker
end

/-! ## Scheduled countable sets and ladder centres -/

noncomputable section
open Set Filter Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

/-- The actual countable set scheduled at a nonzero block boundary. -/
def scheduled (E : StripEnumeration) (a : OmegaOne) (ha : 0 < a.toOrd.val) : Set Point :=
  physicalEquiv ⁻¹' E.listed ⟨blockCoordinate a 0, isSuccLimit_blockStart a ha⟩

/-- The scheduled set has a strict physical bound before the new block. -/
theorem scheduled_bounded (E : StripEnumeration) (a : OmegaOne) (ha : 0 < a.toOrd.val) :
    ∃ b < blockCoordinate a 0, ∀ x ∈ scheduled E a ha, (physicalEquiv x).1 < b := by
  obtain ⟨b, hb, hE⟩ := E.bounded ⟨blockCoordinate a 0, isSuccLimit_blockStart a ha⟩
  exact ⟨b, hb, fun x hx ↦ hE hx⟩

/-- Every point scheduled at a block already belongs to its earlier carrier. -/
theorem scheduled_before (E : StripEnumeration) (a : OmegaOne) (ha : 0 < a.toOrd.val) :
    scheduled E a ha ⊆ {x | x.1 < a} := by
  obtain ⟨b, hb, h⟩ := scheduled_bounded E a ha
  intro x hx
  exact (blockCoordinate_lt_start_iff x.1 a x.2.1).1 ((h x hx).trans hb)

/-- No countable subset is lost by passing from limit ordinals to block indices. -/
theorem exists_scheduled (E : StripEnumeration) (A : Set Point) (hA : A.Countable) :
    ∃ a : OmegaOne, ∃ ha : 0 < a.toOrd.val, scheduled E a ha = A := by
  obtain ⟨b, hb⟩ := E.enumerates (physicalEquiv '' A) (hA.image physicalEquiv)
  obtain ⟨a, ha, hab⟩ := exists_blockStart b
  refine ⟨a, ha, ?_⟩
  dsimp only [scheduled]
  rw [hab, hb]
  exact preimage_image_eq A physicalEquiv.injective

namespace StageDatum

variable {a : OmegaOne} (d : StageDatum a)

/-- The current stage fulfils its scheduled separation and specified ladder requirements. -/
structure Selected (E : StripEnumeration) (G : GuessingLadderSystem) : Prop where
  closed_cover : ∀ ha : 0 < a.toOrd.val, IsClosed (d.point ⁻¹' scheduled E a ha) →
    scheduled E a ha ⊆ (d.record zIndex).carrier
  relative_cover : ∀ (ha : 0 < a.toOrd.val) k,
    scheduled E a ha ⊆ {x | x.2.2 < k} →
    IsClosed ((fun x : {x : d.Space | x.val.2.2 < k} ↦ x.val.val) ⁻¹' scheduled E a ha) →
      scheduled E a ha ⊆ (d.record zIndex).carrier ∨
        scheduled E a ha ⊆ (d.record (wIndex k)).carrier
  centres : ∀ (ha : 0 < a.toOrd.val) (j : NewIndex) (m n : ℕ), m ≤ n →
    ∀ i : Fin (j.2 + 1),
      physicalEquiv.symm
        ((G.ladder ⟨blockCoordinate a 0, isSuccLimit_blockStart a ha⟩).point
          (tripleEquiv (j, n)), i.val) ∈ d.neighbourhood j m

end StageDatum

end TopologyByExample.NyikosDowker
end

/-! ## The earlier physical strip in the recursive construction -/

noncomputable section
open Set Filter Topology

namespace TopologyByExample.NyikosDowker.StageDatum

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

variable {a : OmegaOne} (h : ∀ b, b < a → StageDatum b)
variable (hg : ∀ b (hb : b < a), (h b hb).Good (fun c hc ↦ h c (hc.trans hb)))

/-- The earlier stage on its original physical ordinal-strip carrier. -/
def Earlier (_h : ∀ b, b < a → StageDatum b)
    (_hg : ∀ b (hb : b < a), (_h b hb).Good (fun c hc ↦ _h c (hc.trans hb))) :=
  InitialStrip (blockCoordinate a 0)

instance : TopologicalSpace (Earlier h hg) :=
  TopologicalSpace.induced (show Earlier h hg → (history h hg).Space from (beforeEquiv a).symm)
    inferInstance

/-- Exact identification with the coherent open union of the previous stages. -/
def earlierHomeomorph : Earlier h hg ≃ₜ (history h hg).Space :=
  Equiv.toHomeomorphOfIsInducing
    (show Earlier h hg ≃ (history h hg).Space from (beforeEquiv a).symm) ⟨rfl⟩

/-- The history identification preserves the actual point of the final carrier. -/
@[simp]
theorem earlierHomeomorph_point (x : Earlier h hg) :
    (earlierHomeomorph h hg x).val = physicalEquiv.symm x.val := rfl

/-- The earlier physical strip is countable. -/
instance : Countable (Earlier h hg) := inferInstanceAs
  (Countable (InitialStrip (blockCoordinate a 0)))

/-- First countability holds before the next block is attached. -/
instance : FirstCountableTopology (Earlier h hg) := by
  let (b : Iio a) : FirstCountableTopology ((history h hg).Stage b) :=
    history_firstCountable h hg b
  exact (earlierHomeomorph h hg).isEmbedding.firstCountableTopology

/-- Hausdorffness holds before the next block is attached. -/
instance : T2Space (Earlier h hg) := by
  let (b : Iio a) : T2Space ((history h hg).Stage b) := history_t2Space h hg b
  exact (earlierHomeomorph h hg).isEmbedding.t2Space

/-- Local compactness holds before the next block is attached. -/
instance : LocallyCompactSpace (Earlier h hg) := by
  let (b : Iio a) : T2Space ((history h hg).Stage b) := history_t2Space h hg b
  let (b : Iio a) : LocallyCompactSpace ((history h hg).Stage b) :=
    history_locallyCompact h hg b
  exact (earlierHomeomorph h hg).isOpenEmbedding.locallyCompactSpace

/-- The earlier topology has a clopen basis. -/
instance : ZeroDimensionalSpace (Earlier h hg) := by
  let (b : Iio a) : T2Space ((history h hg).Stage b) := history_t2Space h hg b
  let (b : Iio a) : LocallyCompactSpace ((history h hg).Stage b) :=
    history_locallyCompact h hg b
  let (b : Iio a) : ZeroDimensionalSpace ((history h hg).Stage b) :=
    history_zeroDimensional h hg b
  exact zeroDimensionalSpace_of_isInducing (earlierHomeomorph h hg).isInducing

/-- The discrete expansion hypothesis follows from countability and local compactness. -/
instance : CollectionwiseNormalSpace (Earlier h hg) :=
  collectionwiseNormalSpace_of_countable_locallyCompact

/-- All physical initial rectangles are open before the new block. -/
theorem earlier_rectangles (b : OmegaOne) (k : ℕ) :
    IsOpen {x : Earlier h hg | x.val.1 < b ∧ x.val.2 < k} := by
  have hU : IsOpen {x : (history h hg).Space |
      (physicalEquiv x.val).1 < b ∧ x.val.2.2 < k} := by
    apply ((history h hg).isOpen_iff _).2
    intro c
    exact (hg c.val c.property).rectangles b k
  have hheight (x : Earlier h hg) : (physicalEquiv.symm x.val).2.2 = x.val.2 :=
    congrArg Prod.snd (physicalEquiv.apply_symm_apply x.val)
  convert hU.preimage (earlierHomeomorph h hg).continuous using 1
  ext x
  simp only [mem_preimage, mem_ofPred_eq, earlierHomeomorph_point,
    physicalEquiv.apply_symm_apply, hheight]

include hg in
/-- An earlier record's bound is strictly below the current physical boundary. -/
theorem earlier_record_bound (b : Iio a) (i : BookIndex) :
    ((h b.val b.property).record i).bound < blockCoordinate a 0 :=
  ((hg b.val b.property).record_bound i).trans_lt
    ((blockCoordinate_lt_start_iff b.val a 0).2 b.property)

/-- Earlier fixed records satisfy precisely the successor selection invariant. -/
theorem earlier_record_valid (b : Iio a) (i : BookIndex) :
    ((h b.val b.property).record i).Valid
      (fun x : Earlier h hg ↦ physicalEquiv.symm x.val) := by
  exact (history_record_valid h hg b i).preimage (earlierHomeomorph h hg).continuous

end TopologyByExample.NyikosDowker.StageDatum
end

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.NyikosPart02
section _Consolidated_006

/-!
# Nyikos's spaces and related constructions (part 2)

Consolidated module combining the following components:
- `NyikosAttachment`: One simultaneous successor attachment
- `NyikosChoice`: Choosing the next Nyikos attachment from a valid history
- `NyikosRecordExtension`: Fixed records in a successor topology
- `NyikosStageExtension`: The completed successor stage and its local invariants
- `NyikosInitialBlock`: The initial discrete block
- `NyikosStep`: Extending a valid Nyikos history by its next block
- `NyikosSelectedStep`: The successor fulfils the scheduled requirements
- `NyikosRecursion`: The complete ordinal recursion for the Nyikos space
- `NyikosConstruction`: The recursively constructed Nyikos topology
- `NyikosGlobalBases`: Global neighbourhoods and separation records
- `NyikosClosure`: Propagation of a ladder row through later blocks

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## One simultaneous successor attachment -/

noncomputable section
open Set Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

/-- The earlier records together with the current `Z` and `W` records. -/
def attachmentRecord {a : OmegaOne} [TopologicalSpace (InitialStrip a)] {ι : Type*}
    (old : ι → SeparationSet a) {A : Set (InitialStrip a)} (s : NewSeparators A) :
    ι ⊕ Option ℕ → SeparationSet a :=
  Sum.elim old (Option.elim · s.z s.w)

/-- The simultaneous choices for adjoining a complete new block. -/
structure Attachment {a : OmegaOne} [TopologicalSpace (InitialStrip a)] {ι : Type*}
    (L : Ladder a) (A : Set (InitialStrip a)) (old : ι → SeparationSet a) where
  /-- Actual bounded separation sets chosen for the current scheduled set. -/
  separators : NewSeparators A
  /-- One list containing all earlier and newly chosen separation records. -/
  enumerate : ℕ → (ι ⊕ Option ℕ)
  surjective : Function.Surjective enumerate
  /-- The actual compact clopen pieces preserving every listed record. -/
  pieces : SuccessorPieces L (attachmentRecord old separators ∘ enumerate)

/-- A single concrete attachment preserves all countably many earlier and current records. -/
theorem exists_attachment {a : OmegaOne} [TopologicalSpace (InitialStrip a)]
    [T2Space (InitialStrip a)] [WeaklyLocallyCompactSpace (InitialStrip a)]
    [ZeroDimensionalSpace (InitialStrip a)]
    (hrect : ∀ b k, IsOpen {x : InitialStrip a | x.val.1 < b ∧ x.val.2 < k})
    {ι : Type*} [Countable ι] (L : Ladder a) (A : Set (InitialStrip a))
    (old : ι → SeparationSet a) (b : OmegaOne) (hb : b < a)
    (hAb : A ⊆ {x | x.val.1 < b}) : Nonempty (Attachment L A old) := by
  let := collectionwiseNormalSpace_of_countable_locallyCompact (X := InitialStrip a)
  obtain ⟨s⟩ := exists_newSeparators hrect A b hb hAb
  obtain ⟨e, he⟩ := exists_surjective_nat (ι ⊕ Option ℕ)
  obtain ⟨P⟩ := exists_preserving_successor_pieces L hrect (attachmentRecord old s ∘ e)
  exact ⟨⟨s, e, he, P⟩⟩

namespace Attachment

variable {a : OmegaOne} [TopologicalSpace (InitialStrip a)] {ι : Type*}
variable {L : Ladder a} {A : Set (InitialStrip a)} {old : ι → SeparationSet a}
variable (T : Attachment L A old)

/-- Every earlier record occurs in the actual finite-avoidance list. -/
theorem old_occurs (i : ι) :
    ∃ n, (attachmentRecord old T.separators ∘ T.enumerate) n = old i := by
  obtain ⟨n, hn⟩ := T.surjective (.inl i)
  exact ⟨n, by simp only [Function.comp_apply, hn, attachmentRecord, Sum.elim_inl]⟩

/-- The new globally clopen record occurs in the actual finite-avoidance list. -/
theorem z_occurs :
    ∃ n, (attachmentRecord old T.separators ∘ T.enumerate) n = T.separators.z := by
  obtain ⟨n, hn⟩ := T.surjective (.inr none)
  exact ⟨n, by
    simp only [Function.comp_apply, hn, attachmentRecord, Sum.elim_inr, Option.elim_none]⟩

/-- Every new finite-height record occurs in the actual finite-avoidance list. -/
theorem w_occurs (k : ℕ) :
    ∃ n, (attachmentRecord old T.separators ∘ T.enumerate) n = T.separators.w k := by
  obtain ⟨n, hn⟩ := T.surjective (.inr (some k))
  exact ⟨n, by
    simp only [Function.comp_apply, hn, attachmentRecord, Sum.elim_inr, Option.elim_some]⟩

end Attachment

end TopologyByExample.NyikosDowker
end

/-! ## Choosing the next Nyikos attachment from a valid history -/

noncomputable section
open Set Topology

namespace TopologyByExample.NyikosDowker.StageDatum

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

variable {a : OmegaOne} (h : ∀ b, b < a → StageDatum b)
variable (hg : ∀ b (hb : b < a), (h b hb).Good (fun c hc ↦ h c (hc.trans hb)))

/-- The earlier topology written explicitly on the physical initial-strip type. -/
@[instance_reducible]
def earlierTopology : TopologicalSpace (InitialStrip (blockCoordinate a 0)) :=
  inferInstanceAs (TopologicalSpace (Earlier h hg))

/-- The earlier fixed records in the exact interface required by the compact-piece selector. -/
def earlierSeparations :
    letI := earlierTopology h hg
    Iio a × BookIndex → SeparationSet (blockCoordinate a 0) := by
  letI := earlierTopology h hg
  intro i
  exact ((h i.1.val i.1.property).record i.2).toSeparationSet
    (earlier_record_bound h hg i.1 i.2) (earlier_record_valid h hg i.1 i.2)

/-- The scheduled countable set as a subset of the actual earlier physical strip. -/
def earlierScheduled (E : StripEnumeration) (ha : 0 < a.toOrd.val) :
    Set (InitialStrip (blockCoordinate a 0)) :=
  Record.physicalPoint ⁻¹' scheduled E a ha

/-- The actual attachment chosen from the previous stages at a nonzero block. -/
def chooseAttachment (E : StripEnumeration) (G : GuessingLadderSystem)
    (ha : 0 < a.toOrd.val) :
    letI := earlierTopology h hg
    Attachment (G.ladder ⟨blockCoordinate a 0, isSuccLimit_blockStart a ha⟩)
      (earlierScheduled E ha) (earlierSeparations h hg) := by
  letI := earlierTopology h hg
  let : T2Space (InitialStrip (blockCoordinate a 0)) := inferInstanceAs (T2Space (Earlier h hg))
  let : LocallyCompactSpace (InitialStrip (blockCoordinate a 0)) :=
    inferInstanceAs (LocallyCompactSpace (Earlier h hg))
  let : ZeroDimensionalSpace (InitialStrip (blockCoordinate a 0)) :=
    inferInstanceAs (ZeroDimensionalSpace (Earlier h hg))
  apply Classical.choice
  obtain ⟨b, hb, hE⟩ := E.bounded ⟨blockCoordinate a 0, isSuccLimit_blockStart a ha⟩
  have hrect : ∀ b k, IsOpen {x : InitialStrip (blockCoordinate a 0) |
      x.val.1 < b ∧ x.val.2 < k} := earlier_rectangles h hg
  apply exists_attachment hrect
    (G.ladder ⟨blockCoordinate a 0, isSuccLimit_blockStart a ha⟩)
    (earlierScheduled E ha) (earlierSeparations h hg) b hb
  intro x hx
  apply hE
  simpa only [earlierScheduled, scheduled, mem_preimage, Record.physicalPoint,
    physicalEquiv.apply_symm_apply] using hx

end TopologyByExample.NyikosDowker.StageDatum
end

/-! ## Fixed records in a successor topology -/

noncomputable section
open Set Topology

namespace TopologyByExample.NyikosDowker.SuccessorPieces

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

variable {a : OmegaOne} [TopologicalSpace (InitialStrip (blockCoordinate a 0))]
variable {L : Ladder (blockCoordinate a 0)} {R : ℕ → SeparationSet (blockCoordinate a 0)}
variable (P : SuccessorPieces L R)

/-- The point of the original carrier represented by a point in the extension model. -/
def modelPoint (z : P.data.Model) : Point := physicalEquiv.symm (P.coordinates z)

/-- The model point agrees with the exact completed-block carrier identification. -/
theorem modelPoint_eq (z : P.data.Model) :
    P.modelPoint z = (P.blockModelEquiv.symm z).val := by
  have he := P.coordinates_blockModelEquiv (P.blockModelEquiv.symm z)
  rw [P.blockModelEquiv.apply_symm_apply] at he
  simpa only [modelPoint, physicalEquiv.symm_apply_apply] using congrArg physicalEquiv.symm he

/-- Distinct model points represent distinct points of the original carrier. -/
theorem injective_modelPoint : Function.Injective P.modelPoint := by
  intro x y hxy
  apply P.blockModelEquiv.symm.injective
  apply Subtype.ext
  simpa only [P.modelPoint_eq] using hxy

/-- The original point of a point in the transported completed stage is unchanged. -/
@[simp]
theorem modelPoint_modelHomeomorph (x : P.Space) :
    P.modelPoint (P.modelHomeomorph x) = x.val := by
  rw [P.modelPoint_eq]
  exact congrArg Subtype.val (P.blockModelEquiv.symm_apply_apply x)

/-- An old model point is the original earlier physical-strip point. -/
@[simp]
theorem modelPoint_old (x : InitialStrip (blockCoordinate a 0)) :
    P.modelPoint (P.data.old x) = Record.physicalPoint x := by
  simp only [modelPoint, P.coordinates_old, Record.physicalPoint]

/-- A newly added model point is the designated point of the new block. -/
@[simp]
theorem modelPoint_added (j : NewIndex) : P.modelPoint (P.data.added j) = (a, j) := by
  apply physicalEquiv.injective
  simp only [modelPoint, physicalEquiv.apply_symm_apply, P.coordinates_added]
  rfl

/-- Model heights are the actual vertical coordinates of the original points. -/
theorem modelPoint_height (z : P.data.Model) :
    (P.modelPoint z).2.2 = P.data.height (fun x ↦ x.val.2) Prod.snd z := by
  obtain ⟨w, rfl⟩ := P.data.bijective_pointMap.surjective z
  cases w with
  | inl x =>
    simp only [Sum.elim_inl, P.modelPoint_old, P.data.height_old]
    exact congrArg Prod.snd (physicalEquiv.apply_symm_apply x.val)
  | inr j => simp only [Sum.elim_inr, P.modelPoint_added, P.data.height_added]

/-- An earlier bounded fixed record contains exactly its old points in the extension model. -/
theorem record_preimage (r : Record) (hr : r.bound < blockCoordinate a 0) :
    P.modelPoint ⁻¹' r.carrier = P.data.old '' (Record.physicalPoint ⁻¹' r.carrier) := by
  ext z
  obtain ⟨w, rfl⟩ := P.data.bijective_pointMap.surjective z
  cases w with
  | inl x =>
    simp only [Sum.elim_inl, mem_preimage, P.modelPoint_old, P.data.old_mem_image]
  | inr j =>
    change P.modelPoint (P.data.added j) ∈ r.carrier ↔ _
    rw [P.modelPoint_added]
    have hj : (a, j) ∉ r.carrier := by
      intro h
      have hb := (r.support (a, j) h).trans hr
      exact (not_lt_of_ge (start_le_blockCoordinate a j.1)) hb
    exact iff_of_false hj (P.data.added_notMem_image _ j)

/-- Any earlier record represented in the finite-avoidance list remains valid in the model. -/
theorem valid_model_record (r : Record) (hr : r.bound < blockCoordinate a 0)
    (m : ℕ) (hcarrier : Record.physicalPoint ⁻¹' r.carrier = (R m).carrier)
    (hcut : r.cut = (R m).cut) : r.Valid P.modelPoint := by
  have he : P.modelPoint ⁻¹' r.carrier = P.data.old '' (R m).carrier := by
    rw [P.record_preimage r hr, hcarrier]
  constructor
  · rw [he]
    exact P.data.isOpenEmbedding_old.isOpenMap _ (R m).isOpen
  · cases hc : r.cut with
    | none =>
      rw [he]
      exact (P.isClopen_old_image (hcut.symm.trans hc)).isClosed
    | some k =>
      have hmc : (R m).cut = some k := hcut.symm.trans hc
      have hcompl : IsOpen {x | x.val.2 < k ∧ x ∉ (R m).carrier} := by
        simpa only [hmc] using (R m).closed
      have hO := P.data.isOpen_height_sdiff_old_image (fun x ↦ x.val.2) Prod.snd
        hcompl P.height (fun j hj ↦ P.avoids m j (by
          simpa [SeparationSet.relevant, hmc] using hj))
      have hmem (z : P.data.Model) : P.modelPoint z ∈ r.carrier ↔
          z ∈ P.data.old '' (R m).carrier := by
        change z ∈ P.modelPoint ⁻¹' r.carrier ↔ _
        rw [he]
      simpa only [P.modelPoint_height, hmem] using hO

/-- The same fixed record is valid in the actual completed ordinal carrier. -/
theorem valid_stage_record (r : Record) (hr : r.bound < blockCoordinate a 0)
    (m : ℕ) (hcarrier : Record.physicalPoint ⁻¹' r.carrier = (R m).carrier)
    (hcut : r.cut = (R m).cut) : r.Valid (fun x : P.Space ↦ x.val) := by
  simpa only [Function.comp_def, P.modelPoint_modelHomeomorph] using
    (P.valid_model_record r hr m hcarrier hcut).preimage P.modelHomeomorph.continuous

/-- The new `G` separator is a fixed record with bound at the beginning of the new block. -/
def gRecord (k : ℕ) : Record where
  carrier := P.modelPoint '' P.data.separator Prod.snd k
  bound := blockCoordinate a 0
  support := by
    rintro _ ⟨z, hz, rfl⟩
    obtain ⟨x, rfl⟩ := P.data.separator_subset_old Prod.snd k hz
    simpa only [P.modelPoint_old, Record.physicalPoint, physicalEquiv.apply_symm_apply]
      using x.property
  cut := some k

/-- The new `G` record has open complement below its designated height. -/
theorem valid_gRecord_model
    (hopen : ∀ n, IsOpen {x : InitialStrip (blockCoordinate a 0) | x.val.2 < n})
    (k : ℕ) : (P.gRecord k).Valid P.modelPoint := by
  have he : P.modelPoint ⁻¹' (P.gRecord k).carrier = P.data.separator Prod.snd k :=
    preimage_image_eq _ P.injective_modelPoint
  constructor
  · rw [he]
    exact P.data.isOpen_separator Prod.snd k
  · change IsOpen {z | (P.modelPoint z).2.2 < k ∧ P.modelPoint z ∉ (P.gRecord k).carrier}
    have hmem (z : P.data.Model) :
        P.modelPoint z ∈ (P.gRecord k).carrier ↔ z ∈ P.data.separator Prod.snd k := by
      change z ∈ P.modelPoint ⁻¹' (P.gRecord k).carrier ↔ _
      rw [he]
    simp_rw [P.modelPoint_height, hmem]
    have hcl := (P.data.isClopen_separator_trace (fun x ↦ x.val.2) Prod.snd k).isClosed
    have hU := P.data.isOpen_height_lt (fun x ↦ x.val.2) Prod.snd hopen P.height k
    have himage : {z | P.data.height (fun x ↦ x.val.2) Prod.snd z < k ∧
        z ∉ P.data.separator Prod.snd k} =
        Subtype.val '' ({z : {z | P.data.height (fun x ↦ x.val.2) Prod.snd z < k} |
          z.val ∈ P.data.separator Prod.snd k}ᶜ) := by
      ext z
      constructor
      · intro hz
        exact ⟨⟨z, hz.1⟩, hz.2, rfl⟩
      · rintro ⟨z, hz, rfl⟩
        exact ⟨z.property, hz⟩
    rw [himage]
    exact hU.isOpenEmbedding_subtypeVal.isOpenMap _ hcl.isOpen_compl

end TopologyByExample.NyikosDowker.SuccessorPieces
end

/-! ## The completed successor stage and its local invariants -/

noncomputable section
open Set Filter Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

namespace SuccessorPieces

variable {a : OmegaOne} [TopologicalSpace (InitialStrip (blockCoordinate a 0))]
variable {L : Ladder (blockCoordinate a 0)} {R : ℕ → SeparationSet (blockCoordinate a 0)}
variable (P : SuccessorPieces L R)

/-- A new point is sent to its designated sequence limit by the exact model identification. -/
@[simp]
theorem modelHomeomorph_new (j : NewIndex) :
    P.modelHomeomorph (show P.Space from newPoint a j) = P.data.added j := by
  apply P.injective_modelPoint
  rw [P.modelPoint_modelHomeomorph, P.modelPoint_added]
  rfl

/-- The new-point neighbourhood as a fixed subset of the final carrier. -/
def neighbourhood (j : NewIndex) (n : ℕ) : Set Point := P.modelPoint '' P.data.tail j n

/-- Restriction of a fixed neighbourhood agrees exactly with the model tail. -/
theorem neighbourhood_trace (j : NewIndex) (n : ℕ) :
    (fun x : P.Space ↦ x.val) ⁻¹' P.neighbourhood j n =
      P.modelHomeomorph ⁻¹' P.data.tail j n := by
  ext x
  change x.val ∈ P.modelPoint '' P.data.tail j n ↔ _
  rw [← P.modelPoint_modelHomeomorph x, P.injective_modelPoint.mem_set_image]
  rfl

/-- The fixed tail sets give the required countable neighbourhood basis at a new point. -/
theorem hasBasis_neighbourhood (j : NewIndex) :
    (𝓝 (show P.Space from newPoint a j)).HasBasis (fun _ : ℕ ↦ True)
      (fun n ↦ (fun x : P.Space ↦ x.val) ⁻¹' P.neighbourhood j n) := by
  simp_rw [P.neighbourhood_trace]
  have hb := (P.data.hasBasis_nhds_added j).comap P.modelHomeomorph
  have he := P.modelHomeomorph.nhds_eq_comap (show P.Space from newPoint a j)
  rw [P.modelHomeomorph_new] at he
  exact he.symm ▸ hb

/-- The fixed neighbourhoods have exactly the original first-coordinate and height support. -/
theorem neighbourhood_support (j : NewIndex) (n : ℕ) {x : Point}
    (hx : x ∈ P.neighbourhood j n) : x = (a, j) ∨ (x.1 < a ∧ x.2.2 ≤ j.2) := by
  obtain ⟨z, hz, rfl⟩ := hx
  rcases P.tail_support hz with rfl | hz
  · exact Or.inl (P.modelPoint_added j)
  · have he : physicalEquiv (P.modelPoint z) = P.coordinates z :=
      physicalEquiv.apply_symm_apply _
    have hfirst : blockCoordinate (P.modelPoint z).1 (P.modelPoint z).2.1 <
        blockCoordinate a 0 := by
      change (physicalEquiv (P.modelPoint z)).1 < _
      rw [he]
      exact hz.1
    refine Or.inr ⟨(blockCoordinate_lt_start_iff _ _ _).1 hfirst, ?_⟩
    change (physicalEquiv (P.modelPoint z)).2 ≤ j.2
    rw [he]
    exact hz.2

/-- The new deleted-rectangle record is valid on the actual completed carrier. -/
theorem valid_gRecord_stage
    (hopen : ∀ n, IsOpen {x : InitialStrip (blockCoordinate a 0) | x.val.2 < n}) (k : ℕ) :
    (P.gRecord k).Valid (fun x : P.Space ↦ x.val) := by
  simpa only [Function.comp_def, P.modelPoint_modelHomeomorph] using
    (P.valid_gRecord_model hopen k).preimage P.modelHomeomorph.continuous

end SuccessorPieces

namespace Attachment

variable {a : OmegaOne} [TopologicalSpace (InitialStrip (blockCoordinate a 0))]
variable {ι : Type*} {L : Ladder (blockCoordinate a 0)}
variable {A : Set (InitialStrip (blockCoordinate a 0))}
variable {old : ι → SeparationSet (blockCoordinate a 0)} (T : Attachment L A old)

/-- The complete new block, its actual neighbourhoods and its newly chosen fixed records. -/
def stageDatum : StageDatum a where
  topology := inferInstanceAs (TopologicalSpace T.pieces.Space)
  record := Sum.elim (fun _ ↦ Record.ofSeparationSet T.separators.z)
    (Sum.elim (fun k ↦ Record.ofSeparationSet (T.separators.w k)) T.pieces.gRecord)
  neighbourhood := T.pieces.neighbourhood

/-- All new separation records are valid in the completed topology. -/
theorem stage_record_valid
    (hrect : ∀ b k, IsOpen {x : InitialStrip (blockCoordinate a 0) |
      x.val.1 < b ∧ x.val.2 < k}) (i : BookIndex) :
    (T.stageDatum.record i).Valid T.stageDatum.point := by
  rcases i with ⟨⟩ | (k | k)
  · change (Record.ofSeparationSet T.separators.z).Valid (fun x : T.pieces.Space ↦ x.val)
    obtain ⟨m, hm⟩ := T.z_occurs
    apply T.pieces.valid_stage_record _ T.separators.z.below m
    · rw [Record.ofSeparationSet_preimage, hm]
    · change T.separators.z.cut = _
      rw [hm]
  · change (Record.ofSeparationSet (T.separators.w k)).Valid
      (fun x : T.pieces.Space ↦ x.val)
    obtain ⟨m, hm⟩ := T.w_occurs k
    apply T.pieces.valid_stage_record _ (T.separators.w k).below m
    · rw [Record.ofSeparationSet_preimage, hm]
    · change (T.separators.w k).cut = _
      rw [hm]
  · exact T.pieces.valid_gRecord_stage (isOpen_height_lt hrect) k

/-- The actual successor stage satisfies all local topological and bookkeeping invariants. -/
theorem stageDatum_localGood [T2Space (InitialStrip (blockCoordinate a 0))]
    [FirstCountableTopology (InitialStrip (blockCoordinate a 0))]
    [WeaklyLocallyCompactSpace (InitialStrip (blockCoordinate a 0))]
    [ZeroDimensionalSpace (InitialStrip (blockCoordinate a 0))]
    (hrect : ∀ b k, IsOpen {x : InitialStrip (blockCoordinate a 0) |
      x.val.1 < b ∧ x.val.2 < k}) : T.stageDatum.LocalGood := by
  refine {
    firstCountable := inferInstanceAs (FirstCountableTopology T.pieces.Space)
    hausdorff := inferInstanceAs (T2Space T.pieces.Space)
    locallyCompact := inferInstanceAs (LocallyCompactSpace T.pieces.Space)
    zeroDimensional := inferInstanceAs (ZeroDimensionalSpace T.pieces.Space)
    rectangles := ?_
    record_valid := T.stage_record_valid hrect
    record_bound := ?_
    z_cut := T.separators.z_cut
    w_cut := T.separators.w_cut
    g_cut := fun _ ↦ rfl
    w_height := ?_
    g_contains := ?_
    basis := T.pieces.hasBasis_neighbourhood
    compact := ?_
    clopen := ?_
    support := fun j n _ hx ↦ T.pieces.neighbourhood_support j n hx }
  · intro b k
    have hO := (T.pieces.isOpen_rectangle hrect b k).preimage T.pieces.modelHomeomorph.continuous
    change IsOpen {x : T.pieces.Space | (physicalEquiv x.val).1 < b ∧ x.val.2.2 < k}
    have he : {x : T.pieces.Space | (physicalEquiv x.val).1 < b ∧ x.val.2.2 < k} =
        T.pieces.modelHomeomorph ⁻¹'
          {z | (T.pieces.coordinates z).1 < b ∧ (T.pieces.coordinates z).2 < k} := by
      ext x
      change _ ↔ (T.pieces.coordinates (T.pieces.blockModelEquiv x)).1 < b ∧
        (T.pieces.coordinates (T.pieces.blockModelEquiv x)).2 < k
      exact Iff.of_eq (congrArg (fun q : OrdinalStrip ↦ q.1 < b ∧ q.2 < k)
        (T.pieces.coordinates_blockModelEquiv (show Through a from x)).symm)
    rw [he]
    exact hO
  · rintro (⟨⟩ | (k | k))
    · exact T.separators.z.below.le
    · exact (T.separators.w k).below.le
    · exact le_rfl
  · intro k x hx
    obtain ⟨y, hy, he⟩ := hx
    have hh := T.separators.w_height k hy
    have heq : y.val.2 = x.2.2 := congrArg Prod.snd he
    change x.2.2 < k
    exact heq ▸ hh
  · intro k x hx
    refine ⟨T.pieces.data.old (beforeEquiv a x), ?_, ?_⟩
    · exact T.pieces.data.old_mem_separator_of_le (fun y ↦ y.val.2) Prod.snd
        T.pieces.height k hx
    · rw [T.pieces.modelPoint_old]
      exact physicalEquiv.symm_apply_apply x.val
  · intro j n
    change IsCompact ((fun x : T.pieces.Space ↦ x.val) ⁻¹' T.pieces.neighbourhood j n)
    rw [T.pieces.neighbourhood_trace]
    exact T.pieces.modelHomeomorph.isCompact_preimage.2 (T.pieces.data.isCompact_tail j n)
  · intro j n
    change IsClopen ((fun x : T.pieces.Space ↦ x.val) ⁻¹' T.pieces.neighbourhood j n)
    rw [T.pieces.neighbourhood_trace]
    exact (T.pieces.data.isClopen_tail j n).preimage T.pieces.modelHomeomorph.continuous

end Attachment

end TopologyByExample.NyikosDowker
end

/-! ## The initial discrete block -/

noncomputable section
open Set Filter Topology

namespace TopologyByExample.NyikosDowker.StageDatum

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

/-- No block precedes the index representing ordinal zero. -/
theorem not_lt_of_toOrd_zero {a : OmegaOne} (ha : a.toOrd.val = 0) (b : OmegaOne) : ¬ b < a := by
  intro hb
  have ho := (toOrd_lt_iff b a).2 hb
  rw [ha] at ho
  exact not_lt_of_ge (show (0 : Ordinal) ≤ b.toOrd.val from zero_le) ho

/-- The initial countable block has the discrete topology and empty separation records. -/
def initialDatum (a : OmegaOne) : StageDatum a where
  topology := ⊥
  record := Sum.elim (fun _ ↦ emptyRecord (blockCoordinate a 0) none)
    (Sum.elim (fun k ↦ emptyRecord (blockCoordinate a 0) (some k))
      (fun k ↦ emptyRecord (blockCoordinate a 0) (some k)))
  neighbourhood := fun j _ ↦ {(a, j)}

instance (a : OmegaOne) : DiscreteTopology (initialDatum a).Space := ⟨rfl⟩

/-- A fixed singleton neighbourhood restricts to the corresponding singleton stage point. -/
theorem initial_neighbourhood_trace (a : OmegaOne) (j : NewIndex) (n : ℕ) :
    (initialDatum a).point ⁻¹' (initialDatum a).neighbourhood j n =
      {(show (initialDatum a).Space from newPoint a j)} := by
  ext x
  change x.val = (a, j) ↔ x = (show (initialDatum a).Space from newPoint a j)
  constructor
  · intro hx
    exact @Subtype.ext Point (fun p ↦ p.1 ≤ a) x (newPoint a j) hx
  · exact congrArg (fun y : (initialDatum a).Space ↦ y.val)

/-- The actual initial discrete stage satisfies every local invariant. -/
theorem initialDatum_localGood (a : OmegaOne) (ha : a.toOrd.val = 0) :
    (initialDatum a).LocalGood := by
  refine {
    firstCountable := inferInstance
    hausdorff := inferInstance
    locallyCompact := inferInstance
    zeroDimensional := inferInstance
    rectangles := fun _ _ ↦ isOpen_discrete _
    record_valid := ?_
    record_bound := ?_
    z_cut := rfl
    w_cut := fun _ ↦ rfl
    g_cut := fun _ ↦ rfl
    w_height := fun _ ↦ empty_subset _
    g_contains := ?_
    basis := ?_
    compact := ?_
    clopen := fun _ _ ↦ ⟨isClosed_discrete _, isOpen_discrete _⟩
    support := ?_ }
  · rintro (⟨⟩ | (k | k))
    · exact ⟨isOpen_discrete _, isClosed_discrete _⟩
    · exact ⟨isOpen_discrete _, isOpen_discrete _⟩
    · exact ⟨isOpen_discrete _, isOpen_discrete _⟩
  · rintro (⟨⟩ | (k | k)) <;> exact le_rfl
  · intro _ x _
    exact (not_lt_of_toOrd_zero ha x.val.1 x.property).elim
  · intro j
    simp_rw [initial_neighbourhood_trace]
    rw [hasBasis_iff]
    intro U
    simp only [nhds_discrete, true_and, exists_const]
    change (show (initialDatum a).Space from newPoint a j) ∈ U ↔ _
    exact singleton_subset_iff.symm
  · intro j n
    rw [initial_neighbourhood_trace]
    exact isCompact_singleton
  · intro j _ x hx
    exact Or.inl hx

/-- There are no earlier compatibility or preservation requirements at the first block. -/
theorem initialDatum_good (a : OmegaOne) (ha : a.toOrd.val = 0)
    (h : ∀ b, b < a → StageDatum b) : (initialDatum a).Good h where
  toLocalGood := initialDatum_localGood a ha
  coherent b hb := (not_lt_of_toOrd_zero ha b hb).elim
  records_preserved b hb := (not_lt_of_toOrd_zero ha b hb).elim

/-- The first block has no scheduled nonzero-limit requirement. -/
theorem initialDatum_selected (a : OmegaOne) (ha : a.toOrd.val = 0)
    (E : StripEnumeration) (G : GuessingLadderSystem) : (initialDatum a).Selected E G where
  closed_cover hp := (not_lt_of_ge (ha ▸ le_rfl) hp).elim
  relative_cover hp := (not_lt_of_ge (ha ▸ le_rfl) hp).elim
  centres hp := (not_lt_of_ge (ha ▸ le_rfl) hp).elim

end TopologyByExample.NyikosDowker.StageDatum
end

/-! ## Extending a valid Nyikos history by its next block -/

noncomputable section
open Set Topology

namespace TopologyByExample.NyikosDowker.StageDatum

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

variable {a : OmegaOne} (h : ∀ b, b < a → StageDatum b)
variable (hg : ∀ b (hb : b < a), (h b hb).Good (fun c hc ↦ h c (hc.trans hb)))

/-- An earlier completed stage included in the current physical initial strip. -/
def inclusionEarlier (b : Iio a) : (h b.val b.property).Space → Earlier h hg :=
  (earlierHomeomorph h hg).symm ∘ (history h hg).inclusion b

/-- The inclusion of an earlier completed stage is open with exactly its chosen topology. -/
theorem isOpenEmbedding_inclusionEarlier (b : Iio a) :
    IsOpenEmbedding (inclusionEarlier h hg b) :=
  (earlierHomeomorph h hg).symm.isOpenEmbedding.comp
    ((history h hg).isOpenEmbedding_inclusion b)

/-- The physical inclusion preserves the original point coordinates. -/
@[simp]
theorem inclusionEarlier_val (b : Iio a) (x : (h b.val b.property).Space) :
    (inclusionEarlier h hg b x).val = physicalEquiv x.val := rfl

/-- The actual next block datum chosen from the previous valid stages. -/
def nextDatum (E : StripEnumeration) (G : GuessingLadderSystem) (ha : 0 < a.toOrd.val) :
    StageDatum a :=
  letI := earlierTopology h hg
  (chooseAttachment h hg E G ha).stageDatum

/-- The next block has all required local properties. -/
theorem nextDatum_localGood (E : StripEnumeration) (G : GuessingLadderSystem)
    (ha : 0 < a.toOrd.val) : (nextDatum h hg E G ha).LocalGood := by
  let := earlierTopology h hg
  let : T2Space (InitialStrip (blockCoordinate a 0)) := inferInstanceAs (T2Space (Earlier h hg))
  let : LocallyCompactSpace (InitialStrip (blockCoordinate a 0)) :=
    inferInstanceAs (LocallyCompactSpace (Earlier h hg))
  let : FirstCountableTopology (InitialStrip (blockCoordinate a 0)) :=
    inferInstanceAs (FirstCountableTopology (Earlier h hg))
  let : ZeroDimensionalSpace (InitialStrip (blockCoordinate a 0)) :=
    inferInstanceAs (ZeroDimensionalSpace (Earlier h hg))
  have hrect : ∀ b k, IsOpen {x : InitialStrip (blockCoordinate a 0) |
      x.val.1 < b ∧ x.val.2 < k} := earlier_rectangles h hg
  exact (chooseAttachment h hg E G ha).stageDatum_localGood hrect

/-- The next block keeps all earlier topologies and all earlier actual separation sets. -/
theorem nextDatum_good (E : StripEnumeration) (G : GuessingLadderSystem)
    (ha : 0 < a.toOrd.val) : (nextDatum h hg E G ha).Good h := by
  let := earlierTopology h hg
  let T := chooseAttachment h hg E G ha
  refine {
    toLocalGood := nextDatum_localGood h hg E G ha
    coherent := ?_
    records_preserved := ?_ }
  · intro b hb
    have hcomp := T.pieces.isOpenEmbedding_oldInclusion.comp
      (isOpenEmbedding_inclusionEarlier h hg ⟨b, hb⟩)
    have he : T.pieces.oldInclusion ∘ inclusionEarlier h hg ⟨b, hb⟩ =
        (show (h b hb).Space → T.pieces.Space from throughInclusion hb.le) := by
      funext x
      apply Subtype.ext
      change ((beforeEquiv a).symm
        ((beforeEquiv a) ((history h hg).inclusion ⟨b, hb⟩ x))).val = x.val
      exact congrArg (fun y : Before a ↦ y.val) ((beforeEquiv a).symm_apply_apply
        (show Before a from (history h hg).inclusion ⟨b, hb⟩
          (show (history h hg).Stage ⟨b, hb⟩ from x)))
    rw [he] at hcomp
    exact hcomp
  · intro b hb i
    obtain ⟨m, hm⟩ := T.old_occurs (⟨b, hb⟩, i)
    apply T.pieces.valid_stage_record ((h b hb).record i)
      (earlier_record_bound h hg ⟨b, hb⟩ i) m
    · rw [hm]
      rfl
    · rw [hm]
      rfl

end TopologyByExample.NyikosDowker.StageDatum
end

/-! ## The successor fulfils the scheduled requirements -/

noncomputable section
open Set Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

namespace SuccessorPieces

variable {a : OmegaOne} [TopologicalSpace (InitialStrip (blockCoordinate a 0))]
variable {L : Ladder (blockCoordinate a 0)} {R : ℕ → SeparationSet (blockCoordinate a 0)}
variable (P : SuccessorPieces L R)

/-- The old physical inclusion has the same final-carrier point. -/
@[simp]
theorem oldInclusion_val (x : InitialStrip (blockCoordinate a 0)) :
    (P.oldInclusion x).val = Record.physicalPoint x := rfl

/-- The old physical inclusion preserves vertical heights. -/
theorem oldInclusion_height (x : InitialStrip (blockCoordinate a 0)) :
    (P.oldInclusion x).val.2.2 = x.val.2 :=
  congrArg Prod.snd (physicalEquiv.apply_symm_apply x.val)

/-- A closed set in the completed carrier has closed earlier trace. -/
theorem isClosed_old_trace {S : Set Point}
    (hS : IsClosed ((fun x : P.Space ↦ x.val) ⁻¹' S)) :
    IsClosed ((Record.physicalPoint (a := blockCoordinate a 0)) ⁻¹' S) :=
  hS.preimage P.isOpenEmbedding_oldInclusion.continuous

/-- Relative closedness below a height cut also restricts to the earlier strip. -/
theorem isClosed_old_height_trace {S : Set Point} (k : ℕ)
    (hS : IsClosed ((fun x : {x : P.Space | x.val.2.2 < k} ↦ x.val.val) ⁻¹' S)) :
    IsClosed ((fun x : {x : InitialStrip (blockCoordinate a 0) | x.val.2 < k} ↦
      Record.physicalPoint x.val) ⁻¹' S) := by
  let f : {x : InitialStrip (blockCoordinate a 0) | x.val.2 < k} →
      {x : P.Space | x.val.2.2 < k} :=
    fun x ↦ ⟨P.oldInclusion x.val, by
      simpa only [mem_ofPred_eq, P.oldInclusion_height] using x.property⟩
  have hf : Continuous f :=
    (P.isOpenEmbedding_oldInclusion.continuous.comp continuous_subtypeVal).subtype_mk _
  exact hS.preimage hf

end SuccessorPieces

namespace Record

/-- Containment of the earlier trace gives containment of the same bounded original set. -/
theorem subset_ofSeparationSet {a : OmegaOne} [TopologicalSpace (InitialStrip a)]
    (r : SeparationSet a) {S : Set Point} (hS : ∀ x ∈ S, (physicalEquiv x).1 < a)
    (hr : physicalPoint ⁻¹' S ⊆ r.carrier) : S ⊆ (ofSeparationSet r).carrier := by
  intro x hx
  let y : InitialStrip a := ⟨physicalEquiv x, hS x hx⟩
  refine ⟨y, hr ?_, rfl⟩
  change physicalEquiv.symm (physicalEquiv x) ∈ S
  rw [physicalEquiv.symm_apply_apply]
  exact hx

end Record

namespace StageDatum

variable {a : OmegaOne} (h : ∀ b, b < a → StageDatum b)
variable (hg : ∀ b (hb : b < a), (h b hb).Good (fun c hc ↦ h c (hc.trans hb)))

/-- The chosen successor handles its scheduled countable set and its prescribed ladder centres. -/
theorem nextDatum_selected (E : StripEnumeration) (G : GuessingLadderSystem)
    (ha : 0 < a.toOrd.val) : (nextDatum h hg E G ha).Selected E G := by
  let := earlierTopology h hg
  let T := chooseAttachment h hg E G ha
  have hbound : ∀ x ∈ scheduled E a ha, (physicalEquiv x).1 < blockCoordinate a 0 := by
    obtain ⟨b, hb, hE⟩ := scheduled_bounded E a ha
    exact fun x hx ↦ (hE x hx).trans hb
  refine { closed_cover := ?_, relative_cover := ?_, centres := ?_ }
  · intro _ hclosed
    apply Record.subset_ofSeparationSet T.separators.z hbound
    apply T.separators.z_contains
    exact T.pieces.isClosed_old_trace hclosed
  · intro _ k hheight hclosed
    by_cases hA : IsClosed (earlierScheduled E ha)
    · exact Or.inl (Record.subset_ofSeparationSet T.separators.z hbound
        (T.separators.z_contains hA))
    · apply Or.inr
      apply Record.subset_ofSeparationSet (T.separators.w k) hbound
      apply T.separators.w_contains k hA
      · intro x hx
        have hh := hheight hx
        have he : (Record.physicalPoint x).2.2 = x.val.2 :=
          congrArg Prod.snd (physicalEquiv.apply_symm_apply x.val)
        change x.val.2 < k
        exact he ▸ hh
      · exact T.pieces.isClosed_old_height_trace k hclosed
  · intro _ j m n hmn i
    refine ⟨T.pieces.data.old (centre _ ⟨(j, n), i⟩),
      T.pieces.centre_mem_tail j hmn i, ?_⟩
    rw [T.pieces.modelPoint_old]
    rfl

end StageDatum

end TopologyByExample.NyikosDowker
end

/-! ## The complete ordinal recursion for the Nyikos space -/

noncomputable section
namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

/-- The concrete recursive step, using the valid earlier topology whenever it is available. -/
def stageStep (E : StripEnumeration) (G : GuessingLadderSystem) (a : OmegaOne)
    (h : ∀ b, b < a → StageDatum b) : StageDatum a := by
  classical
  exact if hg : ∀ b (hb : b < a), (h b hb).Good (fun c hc ↦ h c (hc.trans hb)) then
    if ha : 0 < a.toOrd.val then StageDatum.nextDatum h hg E G ha else StageDatum.initialDatum a
    else StageDatum.initialDatum a

/-- The actual recursively constructed family of topologies and fixed separation records. -/
def stageFamily (E : StripEnumeration) (G : GuessingLadderSystem) : ∀ a, StageDatum a :=
  WellFounded.fix wellFounded_lt (stageStep E G)

/-- The final family is tied to the concrete recursive attachment step. -/
theorem stageFamily_eq (E : StripEnumeration) (G : GuessingLadderSystem) (a : OmegaOne) :
    stageFamily E G a = stageStep E G a (fun b _ ↦ stageFamily E G b) :=
  WellFounded.fix_eq _ _ _

/-- All stages of the actual recursive family satisfy the topology and source obligations. -/
theorem stageFamily_valid (E : StripEnumeration) (G : GuessingLadderSystem) (a : OmegaOne) :
    (stageFamily E G a).Good (fun b _ ↦ stageFamily E G b) ∧
      (stageFamily E G a).Selected E G := by
  classical
  induction a using
      (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).induction with
  | h a ih =>
    have hg := fun b hb ↦ (ih b hb).1
    rw [stageFamily_eq E G a]
    dsimp only [stageStep]
    rw [dite_eq_left hg]
    by_cases ha : 0 < a.toOrd.val
    · rw [dite_eq_left ha]
      exact ⟨StageDatum.nextDatum_good _ hg E G ha, StageDatum.nextDatum_selected _ hg E G ha⟩
    · rw [dite_eq_right ha]
      have hzero : a.toOrd.val = 0 := le_antisymm (le_of_not_gt ha) zero_le
      exact ⟨StageDatum.initialDatum_good a hzero _, StageDatum.initialDatum_selected a hzero E G⟩

/-- Every stage retains all earlier topologies and fixed separation records. -/
theorem stageFamily_good (E : StripEnumeration) (G : GuessingLadderSystem) (a : OmegaOne) :
    (stageFamily E G a).Good (fun b _ ↦ stageFamily E G b) :=
  (stageFamily_valid E G a).1

/-- Every stage fulfils its actual enumeration and ladder obligations. -/
theorem stageFamily_selected (E : StripEnumeration) (G : GuessingLadderSystem) (a : OmegaOne) :
    (stageFamily E G a).Selected E G :=
  (stageFamily_valid E G a).2

/-- A complete family exists for the fixed delayed enumeration and guessing ladders. -/
theorem exists_stageFamily (E : StripEnumeration) (G : GuessingLadderSystem) :
    ∃ f : ∀ a, StageDatum a, ∀ a,
      (f a).Good (fun b _ ↦ f b) ∧ (f a).Selected E G :=
  ⟨stageFamily E G, stageFamily_valid E G⟩

end TopologyByExample.NyikosDowker
end

/-! ## The recursively constructed Nyikos topology -/

noncomputable section
open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

/-- The coherent open family of all actual completed stages. -/
def globalData (E : StripEnumeration) (G : GuessingLadderSystem) :
    CoherentOpenUnion.Data Point OmegaOne where
  stage a := {x | x.1 ≤ a}
  monotone := fun _ _ h _ hx ↦ hx.trans h
  cover := by
    ext x
    simp only [mem_iUnion, mem_univ, iff_true, mem_ofPred_eq]
    exact ⟨x.1, le_rfl⟩
  topology a := (stageFamily E G a).topology
  openEmbedding a b h := by
    rcases lt_or_eq_of_le h with hab | rfl
    · exact (stageFamily_good E G b).coherent a hab
    · let : TopologicalSpace (Through a) := (stageFamily E G a).topology
      exact IsOpenEmbedding.id

/-- The final space in the exact block coordinates of the original ordinal strip. -/
def BlockSpace (E : StripEnumeration) (G : GuessingLadderSystem) := (globalData E G).Space

instance (E : StripEnumeration) (G : GuessingLadderSystem) : TopologicalSpace (BlockSpace E G) :=
  inferInstanceAs (TopologicalSpace (globalData E G).Space)

variable (E : StripEnumeration) (G : GuessingLadderSystem)

/-- The original inclusion of a completed stage into the final space. -/
def stageInclusion (a : OmegaOne) : (stageFamily E G a).Space → BlockSpace E G := Subtype.val

/-- Every completed stage remains an open subspace with its exact chosen topology. -/
theorem isOpenEmbedding_stageInclusion (a : OmegaOne) : IsOpenEmbedding (stageInclusion E G a) :=
  (globalData E G).isOpenEmbedding_inclusion a

/-- First countability holds at every point of the recursively constructed space. -/
instance : FirstCountableTopology (BlockSpace E G) := by
  let (a : OmegaOne) : FirstCountableTopology ((globalData E G).Stage a) :=
    (stageFamily_good E G a).firstCountable
  exact inferInstanceAs (FirstCountableTopology (globalData E G).Space)

/-- The recursively constructed space is Hausdorff. -/
instance : T2Space (BlockSpace E G) := by
  let (a : OmegaOne) : T2Space ((globalData E G).Stage a) :=
    (stageFamily_good E G a).hausdorff
  exact inferInstanceAs (T2Space (globalData E G).Space)

/-- The recursively constructed space is locally compact. -/
instance : LocallyCompactSpace (BlockSpace E G) := by
  let (a : OmegaOne) : T2Space ((globalData E G).Stage a) :=
    (stageFamily_good E G a).hausdorff
  let (a : OmegaOne) : LocallyCompactSpace ((globalData E G).Stage a) :=
    (stageFamily_good E G a).locallyCompact
  exact inferInstanceAs (LocallyCompactSpace (globalData E G).Space)

/-- The recursively constructed space has a clopen basis. -/
instance : ZeroDimensionalSpace (BlockSpace E G) := by
  let (a : OmegaOne) : T2Space ((globalData E G).Stage a) :=
    (stageFamily_good E G a).hausdorff
  let (a : OmegaOne) : LocallyCompactSpace ((globalData E G).Stage a) :=
    (stageFamily_good E G a).locallyCompact
  let (a : OmegaOne) : ZeroDimensionalSpace ((globalData E G).Stage a) :=
    (stageFamily_good E G a).zeroDimensional
  exact inferInstanceAs (ZeroDimensionalSpace (globalData E G).Space)

/-- Every point has a countable open neighbourhood. -/
theorem exists_countable_open_nhds (x : BlockSpace E G) :
    ∃ U : Set (BlockSpace E G), U.Countable ∧ IsOpen U ∧ x ∈ U := by
  let a : OmegaOne := x.1
  let y : (stageFamily E G a).Space := ⟨x, le_rfl⟩
  have : Countable (stageFamily E G a).Space := inferInstanceAs (Countable (Through a))
  exact ⟨range (stageInclusion E G a), countable_range _,
    (isOpenEmbedding_stageInclusion E G a).isOpen_range, ⟨y, rfl⟩⟩

/-- The original ordinal strip has the topology transported from its exact block coordinates. -/
def PhysicalSpace (_E : StripEnumeration) (_G : GuessingLadderSystem) := OrdinalStrip

instance : TopologicalSpace (PhysicalSpace E G) :=
  TopologicalSpace.induced (show PhysicalSpace E G → BlockSpace E G from physicalEquiv.symm)
    inferInstance

/-- Exact identification of the final topology with the original `ω₁ × ℕ` carrier. -/
def physicalHomeomorph : PhysicalSpace E G ≃ₜ BlockSpace E G :=
  Equiv.toHomeomorphOfIsInducing
    (show PhysicalSpace E G ≃ BlockSpace E G from physicalEquiv.symm) ⟨rfl⟩

/-- The original carrier has cardinality exactly `ℵ₁`. -/
theorem cardinal_physicalSpace : Cardinal.mk (PhysicalSpace E G) = ℵ₁ := cardinal_ordinalStrip

/-- The original-carrier construction is first countable. -/
instance : FirstCountableTopology (PhysicalSpace E G) :=
  (physicalHomeomorph E G).isEmbedding.firstCountableTopology

/-- The original-carrier construction is Hausdorff. -/
instance : T2Space (PhysicalSpace E G) := (physicalHomeomorph E G).isEmbedding.t2Space

/-- The original-carrier construction is locally compact. -/
instance : LocallyCompactSpace (PhysicalSpace E G) :=
  (physicalHomeomorph E G).isOpenEmbedding.locallyCompactSpace

/-- The original-carrier construction has a clopen basis. -/
instance : ZeroDimensionalSpace (PhysicalSpace E G) :=
  zeroDimensionalSpace_of_isInducing (physicalHomeomorph E G).isInducing

end TopologyByExample.NyikosDowker
end

/-! ## Global neighbourhoods and separation records -/

noncomputable section
open Set Filter Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

variable (E : StripEnumeration) (G : GuessingLadderSystem)

/-- A chosen new-point neighbourhood, as the same subset of the final space. -/
def basic (a : OmegaOne) (j : NewIndex) (n : ℕ) : Set (BlockSpace E G) :=
  (stageFamily E G a).neighbourhood j n

/-- Passing to the final space does not add points to a chosen neighbourhood. -/
theorem image_stage_basic (a : OmegaOne) (j : NewIndex) (n : ℕ) :
    stageInclusion E G a ''
      ((stageFamily E G a).point ⁻¹' (stageFamily E G a).neighbourhood j n) =
      basic E G a j n := by
  ext x
  constructor
  · rintro ⟨y, hy, rfl⟩
    exact hy
  · intro hx
    have hxle : x.1 ≤ a := by
      rcases (stageFamily_good E G a).support j n x hx with rfl | h
      · exact le_rfl
      · exact h.1.le
    exact ⟨⟨x, hxle⟩, hx, rfl⟩

/-- The original chosen tails form a neighbourhood basis in the final space. -/
theorem hasBasis_basic (a : OmegaOne) (j : NewIndex) :
    (𝓝 (show BlockSpace E G from (a, j))).HasBasis (fun _ : ℕ ↦ True)
      (basic E G a j) := by
  have hb := ((stageFamily_good E G a).basis j).map (stageInclusion E G a)
  have he : Filter.map (stageInclusion E G a)
      (𝓝 (show (stageFamily E G a).Space from newPoint a j)) =
      𝓝 (show BlockSpace E G from (a, j)) :=
    (isOpenEmbedding_stageInclusion E G a).map_nhds_eq _
  have hb' := he ▸ hb
  simpa only [image_stage_basic] using hb'

/-- Every chosen global tail remains compact. -/
theorem isCompact_basic (a : OmegaOne) (j : NewIndex) (n : ℕ) :
    IsCompact (basic E G a j n) :=
  image_stage_basic E G a j n ▸ ((stageFamily_good E G a).compact j n).image
    (isOpenEmbedding_stageInclusion E G a).continuous

/-- Every chosen global tail remains clopen. -/
theorem isClopen_basic (a : OmegaOne) (j : NewIndex) (n : ℕ) :
    IsClopen (basic E G a j n) := by
  refine ⟨(isCompact_basic E G a j n).isClosed, ?_⟩
  exact image_stage_basic E G a j n ▸
    (isOpenEmbedding_stageInclusion E G a).isOpenMap _
      ((stageFamily_good E G a).clopen j n).isOpen

/-- The exact first-coordinate and height support is retained globally. -/
theorem basic_support (a : OmegaOne) (j : NewIndex) (n : ℕ) {x : BlockSpace E G}
    (hx : x ∈ basic E G a j n) : x = (a, j) ∨ (x.1 < a ∧ x.2.2 ≤ j.2) :=
  (stageFamily_good E G a).support j n x hx

/-- Every physical initial rectangle is open in the final space. -/
theorem isOpen_rectangle (b : OmegaOne) (k : ℕ) :
    IsOpen {x : BlockSpace E G | (physicalEquiv x).1 < b ∧ x.2.2 < k} := by
  apply ((globalData E G).isOpen_iff _).2
  intro a
  exact (stageFamily_good E G a).rectangles b k

/-- Every finite-height strip is open in the final space. -/
theorem isOpen_global_height_lt (k : ℕ) : IsOpen {x : BlockSpace E G | x.2.2 < k} := by
  rw [isOpen_iff_mem_nhds]
  intro x hx
  have hbase := (hasBasis_basic E G x.1 x.2).mem_of_mem (i := 0) trivial
  apply mem_of_superset hbase
  intro y hy
  rcases basic_support E G x.1 x.2 0 hy with rfl | hy
  · exact hx
  · exact hy.2.trans_lt hx

namespace Record

/-- A fixed bookkeeping record is countable because its physical first coordinates are bounded. -/
theorem countable (r : Record) : r.carrier.Countable := by
  let f : r.carrier → InitialStrip r.bound :=
    fun x ↦ ⟨physicalEquiv x.val, r.support x.val x.property⟩
  have hf : Function.Injective f := by
    intro x y h
    apply Subtype.ext
    exact physicalEquiv.injective (congrArg (fun z : InitialStrip r.bound ↦ z.val) h)
  let : Countable r.carrier := hf.countable
  exact to_countable _

end Record

/-- Every original separation record remains valid throughout the final union. -/
theorem global_record_valid (a : OmegaOne) (i : BookIndex) :
    ((stageFamily E G a).record i).Valid (show BlockSpace E G → Point from id) := by
  let r := (stageFamily E G a).record i
  have hv (b : OmegaOne) : r.Valid (fun x : (stageFamily E G b).Space ↦ x.val) := by
    rcases lt_trichotomy a b with hab | rfl | hba
    · exact (stageFamily_good E G b).records_preserved a hab i
    · exact (stageFamily_good E G a).record_valid i
    · have he : IsOpenEmbedding
          (show (stageFamily E G b).Space → (stageFamily E G a).Space from
            throughInclusion hba.le) := (stageFamily_good E G a).coherent b hba
      exact ((stageFamily_good E G a).record_valid i).preimage he.continuous
  constructor
  · apply ((globalData E G).isOpen_iff _).2
    exact fun b ↦ (hv b).isOpen
  · change match r.cut with
      | none => IsClosed ((show BlockSpace E G → Point from id) ⁻¹' r.carrier)
      | some k => IsOpen {x : BlockSpace E G | x.2.2 < k ∧ x ∉ r.carrier}
    cases hc : r.cut with
    | none =>
      rw [← isOpen_compl_iff]
      apply ((globalData E G).isOpen_iff _).2
      intro b
      have hclosed : IsClosed ((fun x : (stageFamily E G b).Space ↦ x.val) ⁻¹' r.carrier) := by
        simpa only [hc] using (hv b).closed
      exact hclosed.isOpen_compl
    | some k =>
      apply ((globalData E G).isOpen_iff _).2
      intro b
      change IsOpen {x : (stageFamily E G b).Space | x.val.2.2 < k ∧ x.val ∉ r.carrier}
      simpa only [hc] using (hv b).closed

end TopologyByExample.NyikosDowker
end

/-! ## Propagation of a ladder row through later blocks -/

noncomputable section
open Set Filter Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

variable (E : StripEnumeration) (G : GuessingLadderSystem)

/-- The chosen ladder at a nonzero block boundary, placed in one horizontal row. -/
def ladderRow (a : OmegaOne) (ha : 0 < a.toOrd.val) (k : ℕ) : Set (BlockSpace E G) :=
  range (fun n ↦ physicalEquiv.symm
    ((G.ladder ⟨blockCoordinate a 0, isSuccLimit_blockStart a ha⟩).point n, k))

/-- The prescribed centres lie in the corresponding global tail neighbourhoods. -/
theorem centre_mem_basic (a : OmegaOne) (ha : 0 < a.toOrd.val)
    (j : NewIndex) (m n : ℕ) (hmn : m ≤ n) (i : Fin (j.2 + 1)) :
    physicalEquiv.symm
      ((G.ladder ⟨blockCoordinate a 0, isSuccLimit_blockStart a ha⟩).point
        (tripleEquiv (j, n)), i.val) ∈ basic E G a j m :=
  (stageFamily_selected E G a).centres ha j m n hmn i

/-- A ladder row accumulates at every point of the immediately attached block above its height. -/
theorem mem_closure_ladderRow_same (a : OmegaOne) (ha : 0 < a.toOrd.val)
    (k : ℕ) (j : NewIndex) (hkj : k ≤ j.2) :
    (show BlockSpace E G from (a, j)) ∈ closure (ladderRow E G a ha k) := by
  apply (mem_closure_iff_nhds_basis (hasBasis_basic E G a j)).2
  intro m _
  exact ⟨_, ⟨tripleEquiv (j, m), rfl⟩,
    centre_mem_basic E G a ha j m m le_rfl ⟨k, Nat.lt_succ_of_le hkj⟩⟩

/-- The closure of a chosen ladder row contains every later block at the same or greater height. -/
theorem mem_closure_ladderRow_later (a : OmegaOne) (ha : 0 < a.toOrd.val) (k : ℕ)
    (b : OmegaOne) (hab : a ≤ b) (j : NewIndex) (hkj : k ≤ j.2) :
    (show BlockSpace E G from (b, j)) ∈ closure (ladderRow E G a ha k) := by
  induction b using
      (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).induction
      generalizing j with
  | h b ih =>
    rcases eq_or_lt_of_le hab with rfl | hab
    · exact mem_closure_ladderRow_same E G a ha k j hkj
    · have hb : 0 < b.toOrd.val := ha.trans ((toOrd_lt_iff a b).2 hab)
      let L := G.ladder ⟨blockCoordinate b 0, isSuccLimit_blockStart b hb⟩
      have hbound : blockCoordinate a 0 < blockCoordinate b 0 :=
        (blockCoordinate_lt_start_iff a b 0).2 hab
      obtain ⟨N, hN⟩ := partition_eventually_above L j hbound
      have hclose : (show BlockSpace E G from (b, j)) ∈
          closure (closure (ladderRow E G a ha k)) := by
        apply (mem_closure_iff_nhds_basis (hasBasis_basic E G b j)).2
        intro m _
        let n := max m N
        let y : BlockSpace E G := physicalEquiv.symm (L.point (tripleEquiv (j, n)), k)
        have hy : physicalEquiv y = (L.point (tripleEquiv (j, n)), k) :=
          physicalEquiv.apply_symm_apply _
        have hyb : y.1 < b := by
          apply (blockCoordinate_lt_start_iff y.1 b y.2.1).1
          change (physicalEquiv y).1 < blockCoordinate b 0
          rw [hy]
          exact L.below _
        have hay : a ≤ y.1 := by
          by_contra hn
          have hlt := (blockCoordinate_lt_start_iff y.1 a y.2.1).2 (lt_of_not_ge hn)
          have hlt' : (physicalEquiv y).1 < blockCoordinate a 0 := hlt
          rw [hy] at hlt'
          exact (not_lt_of_ge (hN n (le_max_right m N)).le) hlt'
        have hyheight : y.2.2 = k := congrArg Prod.snd hy
        refine ⟨y, ?_, ?_⟩
        · exact ih y.1 hyb hay y.2 (by rw [hyheight])
        · exact centre_mem_basic E G b hb j m n (le_max_left m N)
            ⟨k, Nat.lt_succ_of_le hkj⟩
      simpa only [closure_closure] using hclose

/-- In original ordinal coordinates, the ladder row closes over the whole upper-right rectangle. -/
theorem upper_rectangle_subset_closure_ladderRow
    (a : OmegaOne) (ha : 0 < a.toOrd.val) (k : ℕ) :
    {x : BlockSpace E G | blockCoordinate a 0 ≤ (physicalEquiv x).1 ∧ k ≤ x.2.2} ⊆
      closure (ladderRow E G a ha k) := by
  intro x hx
  have hax : a ≤ x.1 := by
    by_contra h
    have hlt := (blockCoordinate_lt_start_iff x.1 a x.2.1).2 (lt_of_not_ge h)
    exact (not_lt_of_ge hx.1) hlt
  exact mem_closure_ladderRow_later E G a ha k x.1 hax x.2 hx.2

end TopologyByExample.NyikosDowker
end

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.Pseudocircle
section _Consolidated_007

/-!
# The pseudocircle

The *pseudocircle* is the four-point space `{a₀, a₁, b₀, b₁}` whose open sets are the upper sets
of the partial order in which `a₀` and `a₁` each lie below both `b₀` and `b₁`, with no other
relations (the complete bipartite poset `K₂,₂`): the open sets are `∅`, `{b₀}`, `{b₁}`,
`{b₀, b₁}`, `{a₀, b₀, b₁}`, `{a₁, b₀, b₁}` and the whole space.

## The values

* `instFinite`, `instAlexandrovDiscrete`, `instT0Space` (by instance);
* `preconnectedSpace`: a clopen set is an upper and a lower set, and the order is connected;
* `not_preirreducibleSpace`: `{b₀}` and `{b₁}` are disjoint open sets;
* `not_normalSpace`: the closed points `a₀` and `a₁` have no disjoint neighbourhoods;
* `not_semiregularSpace`: every neighbourhood of `a₀` is dense, and `{a₀, b₀, b₁}` is not the
  whole space.

## Results

* `TopologyByExample.Pseudocircle.isQuotientMap_ofCircle`: the pseudocircle is the quotient of the
  circle collapsing the open upper half circle to `b₀` and the open lower half circle to `b₁`,
  with `1 ↦ a₀` and `-1 ↦ a₁`.

## References

The space is π-Base's S000213 (CC BY 4.0).

## Tags

pseudocircle, finite space, Alexandrov topology, upper set topology

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The pseudocircle: four points `a₀, a₁, b₀, b₁` with the upper set topology of the order in
which each `aᵢ` lies below each `bⱼ`. -/
inductive Pseudocircle : Type
  /-- The first closed point. -/
  | a₀
  /-- The second closed point. -/
  | a₁
  /-- The first open point. -/
  | b₀
  /-- The second open point. -/
  | b₁
  deriving DecidableEq, Fintype

namespace Pseudocircle

/-- The lower points `a₀` and `a₁`. -/
def IsLow : Pseudocircle → Prop
  | a₀ | a₁ => True
  | b₀ | b₁ => False

/-- Being a lower point is decidable. -/
instance : DecidablePred IsLow := fun x ↦ by cases x <;> unfold IsLow <;> infer_instance

/-- Each `aᵢ` lies below each `bⱼ`, and there are no other relations. -/
instance : PartialOrder Pseudocircle where
  le x y := x = y ∨ (IsLow x ∧ ¬IsLow y)
  le_refl _ := Or.inl rfl
  le_trans x y z := by cases x <;> cases y <;> cases z <;> simp [IsLow]
  le_antisymm x y := by cases x <;> cases y <;> simp [IsLow]

/-- The order, unfolded. -/
theorem le_def {x y : Pseudocircle} : x ≤ y ↔ x = y ∨ (IsLow x ∧ ¬IsLow y) := Iff.rfl

/-- The order is decidable. -/
instance : DecidableLE Pseudocircle := fun _ _ ↦ decidable_of_iff' _ le_def

/-- The topology whose open sets are the upper sets. -/
instance : TopologicalSpace Pseudocircle := Topology.upperSet Pseudocircle

/-- The topology is the upper set topology. -/
instance : Topology.IsUpperSet Pseudocircle := ⟨rfl⟩

/-- The pseudocircle is nonempty. -/
instance : Nonempty Pseudocircle := ⟨a₀⟩

/-- The pseudocircle is finite. -/
instance instFinite : Finite Pseudocircle := inferInstance

/-- The pseudocircle is Alexandrov. -/
instance instAlexandrovDiscrete : AlexandrovDiscrete Pseudocircle := inferInstance

/-- The pseudocircle is T₀: the open set `Ici x` contains `x` and not the points below it. -/
instance instT0Space : T0Space Pseudocircle := inferInstance

/-- The open sets are the upper sets. -/
theorem isOpen_iff {s : Set Pseudocircle} : IsOpen s ↔ IsUpperSet s :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet

/-- The pseudocircle is connected: a clopen set containing a point contains every point
comparable with it, and any two points are joined by a chain of comparable points. -/
theorem preconnectedSpace : PreconnectedSpace Pseudocircle := by
  refine preconnectedSpace_iff_clopen.2 fun s hs ↦ ?_
  have hu := isOpen_iff.1 hs.isOpen
  have hl := Topology.IsUpperSet.isClosed_iff_isLower.1 hs.isClosed
  have up : ∀ x y : Pseudocircle, x ≤ y → (x ∈ s ↔ y ∈ s) := fun x y h ↦
    ⟨fun hx ↦ hu h hx, fun hy ↦ hl h hy⟩
  rcases s.eq_empty_or_nonempty with h | ⟨x, hx⟩
  · exact Or.inl h
  refine Or.inr (eq_univ_of_forall fun y ↦ ?_)
  have h₀ : a₀ ∈ s := by
    cases x
    · exact hx
    · exact (up a₀ b₀ (by decide)).2 ((up a₁ b₀ (by decide)).1 hx)
    · exact (up a₀ b₀ (by decide)).2 hx
    · exact (up a₀ b₁ (by decide)).2 hx
  cases y
  · exact h₀
  · exact (up a₁ b₀ (by decide)).2 ((up a₀ b₀ (by decide)).1 h₀)
  · exact (up a₀ b₀ (by decide)).1 h₀
  · exact (up a₀ b₁ (by decide)).1 h₀

/-- The pseudocircle is not hyperconnected: `{b₀}` and `{b₁}` are disjoint nonempty open
sets. -/
theorem not_preirreducibleSpace : ¬PreirreducibleSpace Pseudocircle := fun h ↦ by
  obtain ⟨z, -, hz₀, hz₁⟩ := h.isPreirreducible_univ {b₀} {b₁}
    (isOpen_iff.2 fun x y hxy hx ↦ by revert x y; decide)
    (isOpen_iff.2 fun x y hxy hx ↦ by revert x y; decide)
    ⟨b₀, trivial, rfl⟩ ⟨b₁, trivial, rfl⟩
  rw [mem_singleton_iff] at hz₀ hz₁
  exact absurd (hz₀.symm.trans hz₁) (by decide)

/-- The pseudocircle is not normal: `{a₀}` and `{a₁}` are disjoint closed sets, but every open set
containing either contains `b₀`. -/
theorem not_normalSpace : ¬NormalSpace Pseudocircle := fun h ↦ by
  have hc : ∀ x : Pseudocircle, IsLow x → IsClosed ({x} : Set Pseudocircle) := fun x hx ↦
    Topology.IsUpperSet.isClosed_iff_isLower.2 fun y z hzy hy ↦ by
      rw [mem_singleton_iff] at hy ⊢
      cases x <;> cases y <;> cases z <;> simp_all [le_def, IsLow]
  have := h.normal _ _ (hc a₀ trivial) (hc a₁ trivial) (by simp)
  rw [separatedNhds_iff_disjoint, nhdsSet_singleton, nhdsSet_singleton,
    Topology.IsUpperSet.nhds_eq_principal_Ici, Topology.IsUpperSet.nhds_eq_principal_Ici,
    disjoint_principal_principal] at this
  exact this.ne_of_mem (show a₀ ≤ b₀ by decide) (show a₁ ≤ b₀ by decide) rfl

/-- The pseudocircle is not semiregular: every neighbourhood of `a₀` contains `{a₀, b₀, b₁}`,
which is dense, and that set is not the whole space. -/
theorem not_semiregularSpace : ¬SemiregularSpace Pseudocircle := by
  refine not_semiregularSpace_of_forall_mem_nhds_dense (x := a₀) (fun s hs ↦ ?_)
    (s := Ici a₀) ((isOpen_iff.2 (IsUpperSet.Ici a₀)).mem_nhds self_mem_Ici) fun h ↦ ?_
  · rw [Topology.IsUpperSet.nhds_eq_principal_Ici, mem_principal] at hs
    refine dense_iff_closure_eq.2 (eq_univ_of_forall fun y ↦ ?_)
    rw [Topology.IsUpperSet.closure_eq_lowerClosure]
    cases y
    · exact mem_lowerClosure.2 ⟨b₀, hs (show a₀ ≤ b₀ by decide), by decide⟩
    · exact mem_lowerClosure.2 ⟨b₀, hs (show a₀ ≤ b₀ by decide), by decide⟩
    · exact mem_lowerClosure.2 ⟨b₀, hs (show a₀ ≤ b₀ by decide), le_rfl⟩
    · exact mem_lowerClosure.2 ⟨b₁, hs (show a₀ ≤ b₁ by decide), le_rfl⟩
  · have : a₁ ∈ Ici a₀ := h ▸ mem_univ a₁
    exact absurd this (by decide)

/-! ### A quotient of the circle -/

/-- The map from the circle onto the pseudocircle that sends the open upper half circle to `b₀`,
the open lower half circle to `b₁`, the point `1` to `a₀` and the point `-1` to `a₁`. -/
noncomputable def ofCircle (z : Circle) : Pseudocircle :=
  if 0 < (z : ℂ).im then b₀ else if (z : ℂ).im < 0 then b₁ else if 0 < (z : ℂ).re then a₀ else a₁

/-- The imaginary part is continuous on the circle. -/
theorem continuous_im_circle : Continuous fun z : Circle ↦ (z : ℂ).im :=
  Complex.continuous_im.comp continuous_subtypeVal

/-- The real part is continuous on the circle. -/
theorem continuous_re_circle : Continuous fun z : Circle ↦ (z : ℂ).re :=
  Complex.continuous_re.comp continuous_subtypeVal

/-- A point of the circle with imaginary part `0` has real part `1` or `-1`. -/
theorem re_sq_of_im_eq_zero {z : Circle} (h : (z : ℂ).im = 0) : (z : ℂ).re ^ 2 = 1 := by
  have := Circle.normSq_coe z
  rw [Complex.normSq_apply, h] at this
  nlinarith

/-- The imaginary part of `exp (t i)` is `sin t`. -/
theorem im_exp (t : ℝ) : ((Circle.exp t : Circle) : ℂ).im = Real.sin t := by
  rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_im]

/-- The real part of `exp (t i)` is `cos t`. -/
theorem re_exp (t : ℝ) : ((Circle.exp t : Circle) : ℂ).re = Real.cos t := by
  rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_re]

/-- The map from the circle onto the pseudocircle is continuous. -/
theorem continuous_ofCircle : Continuous ofCircle := by
  refine continuous_iff_continuousAt.2 fun z ↦ ?_
  rw [ContinuousAt, Topology.IsUpperSet.nhds_eq_principal_Ici (ofCircle z), tendsto_principal]
  by_cases h₁ : 0 < (z : ℂ).im
  · filter_upwards [continuousAt_const.eventually_lt continuous_im_circle.continuousAt h₁]
      with w hw
    simp [ofCircle, h₁, hw]
  by_cases h₂ : (z : ℂ).im < 0
  · filter_upwards [continuous_im_circle.continuousAt.eventually_lt continuousAt_const h₂]
      with w hw
    simp [ofCircle, h₁, h₂, hw, hw.not_gt]
  have h₀ : (z : ℂ).im = 0 := by linarith [not_lt.1 h₁, not_lt.1 h₂]
  by_cases h₃ : 0 < (z : ℂ).re
  · filter_upwards [continuousAt_const.eventually_lt continuous_re_circle.continuousAt h₃]
      with w hw
    simp only [ofCircle, h₁, h₂, h₃, ↓reduceIte, mem_Ici]
    split_ifs <;> decide
  · have h₄ : (z : ℂ).re < 0 := by
      have := re_sq_of_im_eq_zero h₀
      rcases lt_or_eq_of_le (not_lt.1 h₃) with h | h
      · exact h
      · rw [h] at this; norm_num at this
    filter_upwards [continuous_re_circle.continuousAt.eventually_lt continuousAt_const h₄]
      with w hw
    simp only [ofCircle, h₁, h₂, h₃, ↓reduceIte, mem_Ici]
    split_ifs with h₅ h₆ h₇ <;> first | decide | exact absurd hw (not_lt.2 h₇.le)

/-- The map from the circle onto the pseudocircle is surjective. -/
theorem surjective_ofCircle : Function.Surjective ofCircle := by
  intro x
  cases x
  · exact ⟨Circle.exp 0, by
      simp only [ofCircle, im_exp, re_exp, Real.sin_zero, Real.cos_zero]; norm_num⟩
  · exact ⟨Circle.exp Real.pi, by
      simp only [ofCircle, im_exp, re_exp, Real.sin_pi, Real.cos_pi]; norm_num⟩
  · exact ⟨Circle.exp (Real.pi / 2), by
      simp only [ofCircle, im_exp, Real.sin_pi_div_two]; norm_num⟩
  · exact ⟨Circle.exp (-(Real.pi / 2)), by
      simp only [ofCircle, im_exp, Real.sin_neg, Real.sin_pi_div_two]; norm_num⟩

/-- If an open set of the circle contains `exp (c i)`, it contains `exp (t i)` for some `t` in
`(c, c + π)`, and for some `t` in `(c - π, c)`. -/
theorem exists_exp_mem {U : Set Circle} (hU : IsOpen U) {c : ℝ} (hc : Circle.exp c ∈ U) :
    (∃ t ∈ Ioo c (c + Real.pi), Circle.exp t ∈ U) ∧
      (∃ t ∈ Ioo (c - Real.pi) c, Circle.exp t ∈ U) := by
  have h : ∀ᶠ t in 𝓝 c, Circle.exp t ∈ U :=
    Circle.exp.continuous.continuousAt.preimage_mem_nhds (hU.mem_nhds hc)
  refine ⟨((h.filter_mono nhdsWithin_le_nhds).and
    (Ioo_mem_nhdsGT (by linarith [Real.pi_pos] : c < c + Real.pi))).exists.imp
      fun t ht ↦ ⟨ht.2, ht.1⟩,
    ((h.filter_mono nhdsWithin_le_nhds).and
    (Ioo_mem_nhdsLT (by linarith [Real.pi_pos] : c - Real.pi < c))).exists.imp
      fun t ht ↦ ⟨ht.2, ht.1⟩⟩

/-- A point `exp (t i)` of the open upper half circle is sent to `b₀`. -/
theorem ofCircle_exp_of_sin_pos {t : ℝ} (h : 0 < Real.sin t) :
    ofCircle (Circle.exp t) = b₀ := by
  simp [ofCircle, h]

/-- A point `exp (t i)` of the open lower half circle is sent to `b₁`. -/
theorem ofCircle_exp_of_sin_neg {t : ℝ} (h : Real.sin t < 0) :
    ofCircle (Circle.exp t) = b₁ := by
  simp [ofCircle, h, h.not_gt]

/-- The pseudocircle is the quotient of the circle in which the open upper half circle and the
open lower half circle are each collapsed to a point. -/
theorem isQuotientMap_ofCircle : IsQuotientMap ofCircle := by
  refine ⟨isCoinducing_iff.2 fun s ↦ ⟨fun hs ↦ ?_, fun hs ↦ hs.preimage continuous_ofCircle⟩,
    surjective_ofCircle⟩
  have hb : a₀ ∈ s ∨ a₁ ∈ s → b₀ ∈ s ∧ b₁ ∈ s := by
    rintro (h | h)
    · obtain ⟨⟨t, ht, hts⟩, ⟨u, hu, hus⟩⟩ := exists_exp_mem hs (c := 0)
        (show ofCircle (Circle.exp 0) ∈ s by simpa [ofCircle, im_exp, re_exp] using h)
      rw [zero_add] at ht
      rw [zero_sub] at hu
      refine ⟨?_, ?_⟩
      · have := ofCircle_exp_of_sin_pos (Real.sin_pos_of_pos_of_lt_pi ht.1 ht.2)
        rw [mem_preimage, this] at hts
        exact hts
      · have := ofCircle_exp_of_sin_neg (Real.sin_neg_of_neg_of_neg_pi_lt hu.2 hu.1)
        rw [mem_preimage, this] at hus
        exact hus
    · obtain ⟨⟨t, ht, hts⟩, ⟨u, hu, hus⟩⟩ := exists_exp_mem hs (c := Real.pi)
        (show ofCircle (Circle.exp Real.pi) ∈ s by
          have : ofCircle (Circle.exp Real.pi) = a₁ := by
            simp only [ofCircle, im_exp, re_exp, Real.sin_pi, Real.cos_pi]
            norm_num
          rw [this]
          exact h)
      refine ⟨?_, ?_⟩
      · have := ofCircle_exp_of_sin_pos
          (Real.sin_pos_of_pos_of_lt_pi (by linarith [hu.1]) hu.2)
        rw [mem_preimage, this] at hus
        exact hus
      · have hneg : Real.sin t < 0 := by
          rw [← Real.sin_sub_two_pi]
          exact Real.sin_neg_of_neg_of_neg_pi_lt (by linarith [ht.2]) (by linarith [ht.1])
        have := ofCircle_exp_of_sin_neg hneg
        rw [mem_preimage, this] at hts
        exact hts
  rw [isOpen_iff]
  intro x y hxy hx
  rcases le_def.1 hxy with rfl | ⟨hlx, hly⟩
  · exact hx
  · cases x <;> cases y <;> simp only [IsLow, not_true, not_false_eq_true] at hlx hly
    · exact (hb (Or.inl hx)).1
    · exact (hb (Or.inl hx)).2
    · exact (hb (Or.inr hx)).1
    · exact (hb (Or.inr hx)).2

end Pseudocircle

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.SeqCompactNonUrysohn
section _Consolidated_008

/-!
# A sequentially compact Hausdorff space that is not Urysohn

Let `B = ω₁ × (ℕ ∪ {∞})`, the product of the first uncountable ordinal with the one-point
compactification of `ℕ`. Adjoin two poles `pole false` and `pole true` to `B`. A set `U` is open
when its trace on `B` is open and, whenever it contains `pole i`, it contains the tail
`(β, ω₁) × {n | n ≡ i mod 2}` for some `β < ω₁` (even columns for `pole false`, odd columns for
`pole true`).

* The space is Hausdorff: `B` is an open Hausdorff subspace, a point `(α, q)` of `B` is separated
  from a pole by `[0, α] × (ℕ ∪ {∞})`, and the two poles use tails of opposite parity.
* It is not Urysohn: for any neighbourhoods of the two poles, a point `(α, ∞)` with `α` beyond
  both tails is a limit of even columns and of odd columns, so it lies in both closures.
* It is sequentially compact, being the union of the continuous image of the sequentially compact
  space `B` with two points.

This is a variant of the classical constructions of Hausdorff non-Urysohn spaces (two points
attached to two families of points accumulating at common limits), built over a sequentially
compact base so that the result is sequentially compact, hence countably compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Solutions.T2NotUrysohnSeqCompact

/-- The base space `ω₁ × (ℕ ∪ {∞})`. -/
abbrev Base : Type := OmegaOne × OnePoint ℕ

/-- The points of the space: the points of `Base` and two poles. -/
inductive Pt : Type
  /-- A point of the base space. -/
  | old : Base → Pt
  /-- One of the two poles. -/
  | pole : Bool → Pt

/-- The basic tail at the pole `i`: columns of parity `i` beyond `β`. -/
def tail (i : Bool) (β : OmegaOne) : Set Base :=
  Ioi β ×ˢ (((↑) : ℕ → OnePoint ℕ) '' {n | n % 2 = i.toNat})

/-- Tails shrink as `β` grows. -/
theorem tail_anti {i : Bool} {β γ : OmegaOne} (h : β ≤ γ) : tail i γ ⊆ tail i β :=
  prod_mono (Ioi_subset_Ioi h) Subset.rfl

/-- Tails are open in the base space. -/
theorem isOpen_tail (i : Bool) (β : OmegaOne) : IsOpen (tail i β) :=
  isOpen_Ioi.prod (OnePoint.isOpen_image_coe.2 (isOpen_discrete _))

/-- The topology: open trace on `Base`, and a tail of the right parity at each pole. -/
instance : TopologicalSpace Pt where
  IsOpen U := IsOpen (Pt.old ⁻¹' U) ∧ ∀ i, Pt.pole i ∈ U → ∃ β, tail i β ⊆ Pt.old ⁻¹' U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨⊥, subset_univ _⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨hs.1.inter ht.1, fun i hi ↦ ?_⟩
    obtain ⟨β, hβ⟩ := hs.2 i hi.1
    obtain ⟨γ, hγ⟩ := ht.2 i hi.2
    exact ⟨max β γ, subset_inter ((tail_anti (le_max_left β γ)).trans hβ)
      ((tail_anti (le_max_right β γ)).trans hγ)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun i hi ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun t ht ↦ (hS t ht).1
    · obtain ⟨t, htS, hit⟩ := mem_sUnion.1 hi
      obtain ⟨β, hβ⟩ := (hS t htS).2 i hit
      exact ⟨β, hβ.trans (preimage_mono (subset_sUnion_of_mem htS))⟩

/-- The definition of the open sets. -/
theorem isOpen_iff {U : Set Pt} :
    IsOpen U ↔ IsOpen (Pt.old ⁻¹' U) ∧ ∀ i, Pt.pole i ∈ U → ∃ β, tail i β ⊆ Pt.old ⁻¹' U :=
  Iff.rfl

/-- The inclusion of the base space is continuous. -/
theorem continuous_old : Continuous Pt.old :=
  continuous_def.2 fun _ hU ↦ hU.1

/-- The inclusion of the base space is injective. -/
theorem old_injective : Function.Injective Pt.old := fun _ _ h ↦ by cases h; rfl

/-- Open subsets of the base space are open in the whole space. -/
theorem isOpen_image_old {V : Set Base} (hV : IsOpen V) : IsOpen (Pt.old '' V) := by
  refine ⟨by rwa [old_injective.preimage_image], fun i hi ↦ ?_⟩
  obtain ⟨_, _, h⟩ := hi
  cases h

/-- The basic open neighbourhood of a pole. -/
def poleNhd (i : Bool) (β : OmegaOne) : Set Pt :=
  insert (Pt.pole i) (Pt.old '' tail i β)

/-- The basic neighbourhoods of the poles are open. -/
theorem isOpen_poleNhd (i : Bool) (β : OmegaOne) : IsOpen (poleNhd i β) := by
  have hpre : Pt.old ⁻¹' poleNhd i β = tail i β := by
    ext y
    simp [poleNhd, old_injective.eq_iff]
  refine ⟨hpre ▸ isOpen_tail i β, fun j hj ↦ ?_⟩
  rcases hj with h | ⟨_, _, h⟩
  · cases h
    exact ⟨β, hpre.symm ▸ Subset.rfl⟩
  · cases h

/-- A natural number has only one parity. -/
theorem mod_two_toNat_injective {i j : Bool} {n : ℕ} (hi : n % 2 = i.toNat)
    (hj : n % 2 = j.toNat) : i = j := by
  cases i <;> cases j <;> simp_all

/-- The space is Hausdorff. -/
instance : T2Space Pt := by
  refine ⟨fun x y hxy ↦ ?_⟩
  rcases x with y₁ | i <;> rcases y with y₂ | j
  · have hne : y₁ ≠ y₂ := fun h ↦ hxy (h ▸ rfl)
    obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := t2_separation hne
    refine ⟨_, _, isOpen_image_old hu, isOpen_image_old hv, mem_image_of_mem _ hxu,
      mem_image_of_mem _ hyv, ?_⟩
    exact (disjoint_image_iff old_injective).2 huv
  · refine ⟨Pt.old '' (Iic y₁.1 ×ˢ univ), poleNhd j y₁.1,
      isOpen_image_old ((OmegaOne.isOpen_Iic _).prod isOpen_univ), isOpen_poleNhd j y₁.1,
      mem_image_of_mem _ ⟨mem_Iic.2 le_rfl, mem_univ _⟩, mem_insert _ _, ?_⟩
    rw [disjoint_left]
    rintro _ ⟨z, hz, rfl⟩ hz'
    rcases hz' with h | ⟨w, hw, hwz⟩
    · cases h
    · cases old_injective hwz
      exact (not_lt.2 (mem_Iic.1 hz.1)) (mem_Ioi.1 hw.1)
  · refine ⟨poleNhd i y₂.1, Pt.old '' (Iic y₂.1 ×ˢ univ), isOpen_poleNhd i y₂.1,
      isOpen_image_old ((OmegaOne.isOpen_Iic _).prod isOpen_univ), mem_insert _ _,
      mem_image_of_mem _ ⟨mem_Iic.2 le_rfl, mem_univ _⟩, ?_⟩
    rw [disjoint_right]
    rintro _ ⟨z, hz, rfl⟩ hz'
    rcases hz' with h | ⟨w, hw, hwz⟩
    · cases h
    · cases old_injective hwz
      exact (not_lt.2 (mem_Iic.1 hz.1)) (mem_Ioi.1 hw.1)
  · have hij : i ≠ j := fun h ↦ hxy (h ▸ rfl)
    refine ⟨poleNhd i ⊥, poleNhd j ⊥, isOpen_poleNhd i ⊥, isOpen_poleNhd j ⊥, mem_insert _ _,
      mem_insert _ _, ?_⟩
    rw [disjoint_left]
    rintro z hz hz'
    rcases hz with h | ⟨w, hw, rfl⟩ <;> rcases hz' with h' | ⟨w', hw', hww'⟩
    · exact hij (by rw [h] at h'; cases h'; rfl)
    · rw [h] at hww'
      cases hww'
    · cases h'
    · cases old_injective hww'
      obtain ⟨-, n, hn, hnw⟩ := hw
      obtain ⟨-, n', hn', hnw'⟩ := hw'
      rw [← hnw'] at hnw
      cases OnePoint.coe_injective hnw
      exact hij (mod_two_toNat_injective hn hn')

/-- Every point `(α, ∞)` with `α > β` lies in the closure of the tail of the pole `i`. -/
theorem old_mem_closure_tail (i : Bool) {β α : OmegaOne} (hβα : β < α) :
    Pt.old (α, ∞) ∈ closure (Pt.old '' tail i β) := by
  rw [mem_closure_iff_nhds]
  intro W hW
  have hW' : Pt.old ⁻¹' W ∈ 𝓝 ((α, ∞) : Base) := continuous_old.continuousAt.preimage_mem_nhds hW
  have hcoe : Tendsto ((↑) : ℕ → OnePoint ℕ) atTop (𝓝 ∞) := by
    have h := OnePoint.tendsto_coe_infty (X := ℕ)
    rwa [coclosedCompact_eq_cocompact, cocompact_eq_cofinite, Nat.cofinite_eq_atTop] at h
  have hlin : Tendsto (fun n : ℕ ↦ 2 * n + i.toNat) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ show id n ≤ _ by simp only [id]; omega) tendsto_id
  have hseq : Tendsto (fun n : ℕ ↦ ((α, ((2 * n + i.toNat : ℕ) : OnePoint ℕ)) : Base)) atTop
      (𝓝 (α, ∞)) :=
    tendsto_const_nhds.prodMk_nhds (hcoe.comp hlin)
  obtain ⟨n, hn⟩ := (hseq.eventually hW').exists
  refine ⟨_, hn, mem_image_of_mem _ ⟨hβα, 2 * n + i.toNat, ?_, rfl⟩⟩
  change (2 * n + i.toNat) % 2 = i.toNat
  cases i <;> simp [Nat.add_mod]

/-- The space is not Urysohn: neighbourhoods of the two poles always have meeting closures. -/
theorem not_t25Space : ¬T25Space Pt := fun _ ↦ by
  obtain ⟨s, hs, t, ht, hst⟩ :=
    exists_nhds_disjoint_closure (x := Pt.pole false) (y := Pt.pole true) (by simp)
  obtain ⟨U, hUs, hUo, hU⟩ := mem_nhds_iff.1 hs
  obtain ⟨V, hVt, hVo, hV⟩ := mem_nhds_iff.1 ht
  obtain ⟨β, hβ⟩ := hUo.2 false hU
  obtain ⟨γ, hγ⟩ := hVo.2 true hV
  obtain ⟨α, hα⟩ := exists_gt (max β γ)
  have h1 : Pt.old (α, ∞) ∈ closure s := closure_mono
    ((image_subset_iff.2 hβ).trans hUs) (old_mem_closure_tail false ((le_max_left _ _).trans_lt hα))
  have h2 : Pt.old (α, ∞) ∈ closure t := closure_mono
    ((image_subset_iff.2 hγ).trans hVt) (old_mem_closure_tail true ((le_max_right _ _).trans_lt hα))
  exact hst.le_bot ⟨h1, h2⟩

/-- The space is sequentially compact. -/
instance : SeqCompactSpace Pt := by
  have : SeqCompactSpace (OnePoint ℕ) := seqCompactSpace_onePoint_of_firstCountableTopology
  have huniv : (univ : Set Pt) = range Pt.old ∪ {Pt.pole false} ∪ {Pt.pole true} := by
    ext x
    rcases x with y | i
    · simp
    · cases i <;> simp
  rw [← isSeqCompact_univ_iff, huniv, ← image_univ]
  exact ((isSeqCompact_univ.image continuous_old.seqContinuous).union isSeqCompact_singleton).union
    isSeqCompact_singleton

/-- The space is a Baire space, because `Base = ω₁ × (ℕ ∪ {∞})` is a dense open locally compact
Hausdorff (hence Baire) subspace. -/
theorem baireSpace : BaireSpace Pt := by
  have hBase_lc : LocallyCompactSpace Base := inferInstance
  have hBase_baire : BaireSpace Base := BaireSpace.of_t2Space_locallyCompactSpace
  have hdense : Dense (range Pt.old) := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    cases x with
    | old y => exact ⟨Pt.old y, hxU, mem_range_self y⟩
    | pole i =>
      obtain ⟨β, hβ⟩ := (isOpen_iff.mp hUo).2 i hxU
      refine ⟨Pt.old (Order.succ β, (i.toNat : OnePoint ℕ)), hβ ?_, mem_range_self _⟩
      exact ⟨Order.lt_succ β, i.toNat, by cases i <;> decide, rfl⟩
  refine ⟨fun f hfo hfd ↦ ?_⟩
  have hbase_dense : Dense (⋂ n, Pt.old ⁻¹' f n) :=
    dense_iInter_of_isOpen (fun n ↦ (hfo n).preimage continuous_old) fun n ↦ by
      rw [dense_iff_inter_open]
      intro V hVo ⟨y, hyV⟩
      obtain ⟨z, hzV, hzf⟩ := (hfd n).inter_open_nonempty (Pt.old '' V)
        (isOpen_image_old hVo) ⟨Pt.old y, y, hyV, rfl⟩
      obtain ⟨w, hwV, rfl⟩ := hzV
      exact ⟨w, hwV, hzf⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨z, hzU, ⟨y, rfl⟩⟩ := hdense.inter_open_nonempty U hUo hUne
  obtain ⟨w, hwU, hwI⟩ := hbase_dense.inter_open_nonempty (Pt.old ⁻¹' U)
    (hUo.preimage continuous_old) ⟨y, hzU⟩
  exact ⟨Pt.old w, hwU, mem_iInter.mpr fun n ↦ mem_iInter.mp hwI n⟩

end TopologyByExample.OpenProblems.Solutions.T2NotUrysohnSeqCompact

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.StationaryStaircase
section _Consolidated_009

/-!
# The stationary staircase

Partition the countable ordinals into stationary sets `S₀, S₁, …` (the *levels*). The *stationary
staircase* is the set of countable ordinals with the topology in which a set `U` is open when
every `a ∈ U` of level `k + 1`, other than the least ordinal, has some `c < a` such that every
point of level `k` in the interval `(c, a)` lies in `U`. Points of level `0` are isolated, and so
is the least ordinal, whatever its level.

Initial segments are clopen, so the space is totally separated; in particular it is Hausdorff,
Urysohn and functionally Hausdorff. It is not countably metacompact. The sets
`Fₙ = ⋃ k ≥ n, Sₖ` are closed and decrease to the empty set. If `G` is open and contains the
points of level `k + 1` above some ordinal, the pressing-down lemma gives a single `c` that works
for stationarily many of them, and then `G` contains every point of level `k` above `c`.
Repeating this `n` times, every open set containing `Fₙ` contains every point of level `0` above
some ordinal, so countably many such open sets have a common point.

The space has `ℵ₁` points, so fewer than continuum many when the continuum hypothesis fails.

This is a standard use of the pressing-down lemma; nothing here is claimed as new.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Cardinal

namespace TopologyByExample

/-- The stationary staircase: the countable ordinals, where the neighbourhoods of a point of
level `k + 1` are generated by its final segments of points of level `k`. The least ordinal is
isolated, whatever its level. -/
def StationaryStaircase : Type := OrdinalCombinatorics.OmegaOne

namespace StationaryStaircase

local notation "Ω" => OrdinalCombinatorics.OmegaOne

open OrdinalCombinatorics (stationaryLevels isStationary_inter_club exists_bound_of_countable)

/-- The level of a countable ordinal in a fixed partition into stationary sets. -/
def level (a : Ω) : ℕ := stationaryLevels.level a

theorem isStationary_level (n : ℕ) : IsStationary {a : Ω | level a = n} :=
  stationaryLevels.stationary n

instance : TopologicalSpace StationaryStaircase where
  IsOpen := fun U : Set Ω ↦ ∀ a ∈ U,
    IsMin a ∨ ∃ c < a, ∀ b, c < b → b < a → level b + 1 = level a → b ∈ U
  isOpen_univ := fun a _ ↦ (em (IsMin a)).imp_right fun h ↦
    let ⟨c, hc⟩ := not_isMin_iff.1 h
    ⟨c, hc, fun _ _ _ _ ↦ mem_univ _⟩
  isOpen_inter := fun U V hU hV a ha ↦ by
    rcases hU a ha.1 with h | ⟨c, hc, hcU⟩
    · exact Or.inl h
    rcases hV a ha.2 with h | ⟨d, hd, hdV⟩
    · exact Or.inl h
    exact Or.inr ⟨max c d, max_lt hc hd, fun b hb hba hl ↦
      ⟨hcU b ((le_max_left _ _).trans_lt hb) hba hl,
        hdV b ((le_max_right _ _).trans_lt hb) hba hl⟩⟩
  isOpen_sUnion := fun S hS a ⟨U, hU, haU⟩ ↦ (hS U hU a haU).imp_right fun ⟨c, hc, h⟩ ↦
    ⟨c, hc, fun b hb hba hl ↦ ⟨U, hU, h b hb hba hl⟩⟩

theorem isOpen_iff {U : Set Ω} :
    IsOpen (X := StationaryStaircase) U ↔ ∀ a ∈ U,
      IsMin a ∨ ∃ c < a, ∀ b, c < b → b < a → level b + 1 = level a → b ∈ U :=
  Iff.rfl

/-- A set is open as soon as each of its points other than the least ordinal has an open interval
below it inside the set. -/
theorem isOpen_of_forall_exists_lt {U : Set Ω}
    (h : ∀ a ∈ U, ∀ c < a, ∃ d < a, ∀ b, d < b → b < a → level b + 1 = level a → b ∈ U) :
    IsOpen (X := StationaryStaircase) U :=
  isOpen_iff.2 fun a ha ↦ (em (IsMin a)).imp_right fun hmin ↦
    let ⟨c, hc⟩ := not_isMin_iff.1 hmin
    h a ha c hc

/-! ### Separation -/

theorem isOpen_Iic (a : Ω) : IsOpen (X := StationaryStaircase) (Iic a : Set Ω) :=
  isOpen_of_forall_exists_lt fun _ hb c hc ↦ ⟨c, hc, fun _ _ hdb _ ↦ hdb.le.trans hb⟩

theorem isOpen_Ioi (a : Ω) : IsOpen (X := StationaryStaircase) (Ioi a : Set Ω) :=
  isOpen_of_forall_exists_lt fun _ hb _ _ ↦ ⟨a, hb, fun _ had _ _ ↦ had⟩

theorem isClopen_Iic (a : Ω) : IsClopen (X := StationaryStaircase) (Iic a : Set Ω) :=
  ⟨isOpen_compl_iff.1 (by
    have h : (Iic a : Set Ω)ᶜ = Ioi a := compl_Iic
    exact h ▸ isOpen_Ioi a), isOpen_Iic a⟩

instance : TotallySeparatedSpace StationaryStaircase :=
  totallySeparatedSpace_iff_exists_isClopen.2 fun (a b : Ω) hab ↦ by
    rcases lt_trichotomy a b with hlt | heq | hgt
    · exact ⟨(Iic a : Set Ω), isClopen_Iic a, le_rfl (a := a), fun h ↦ not_le_of_gt hlt h⟩
    · exact absurd heq hab
    · exact ⟨(Iic b : Set Ω)ᶜ, (isClopen_Iic b).compl, fun h ↦ not_le_of_gt hgt h,
        fun h ↦ h (le_rfl (a := b))⟩

instance : KCSquare StationaryStaircase := kcSquare_of_t2Space

instance : TotallyPathDisconnectedSpace StationaryStaircase :=
  TotallyPathDisconnectedSpace.of_totallyDisconnectedSpace

/-! ### Levels and pressing down -/

theorem isOpen_level_lt (n : ℕ) : IsOpen (X := StationaryStaircase) {a : Ω | level a < n} :=
  isOpen_of_forall_exists_lt fun a ha c hc ↦ ⟨c, hc, fun b _ _ hl ↦ by
    have h1 : level a < n := ha
    change level b < n
    omega⟩

theorem isClosed_level_ge (n : ℕ) : IsClosed (X := StationaryStaircase) {a : Ω | n ≤ level a} := by
  refine isOpen_compl_iff.1 ?_
  have h : {a : Ω | n ≤ level a}ᶜ = {a : Ω | level a < n} := by
    ext a
    exact not_le (a := n) (b := level a)
  exact h ▸ isOpen_level_lt n

/-- If an open set contains every point of level `k + 1` above `c`, it contains every point of
level `k` above some `d`. -/
theorem exists_level_inter_Ioi_subset {G : Set Ω} (hG : IsOpen (X := StationaryStaircase) G)
    {k : ℕ} {c : Ω} (h : {a : Ω | level a = k + 1} ∩ Ioi c ⊆ G) :
    ∃ d : Ω, {a : Ω | level a = k} ∩ Ioi d ⊆ G := by
  have hT : IsStationary ({a : Ω | level a = k + 1} ∩ Ioi c) :=
    isStationary_inter_club (isStationary_level _) (isClub_Ioi c)
  have hex : ∀ a : Ω, ∃ g : Ω, a ∈ {a : Ω | level a = k + 1} ∩ Ioi c →
      g < a ∧ ∀ b, g < b → b < a → level b + 1 = level a → b ∈ G := by
    intro a
    by_cases ha : a ∈ {a : Ω | level a = k + 1} ∩ Ioi c
    · rcases isOpen_iff.1 hG a (h ha) with hmin | ⟨g, hg, hgG⟩
      · exact absurd ha.2 hmin.not_lt
      · exact ⟨g, fun _ ↦ ⟨hg, hgG⟩⟩
    · exact ⟨a, fun h ↦ absurd h ha⟩
  choose g hg using hex
  obtain ⟨d, hd⟩ := CompactHausdorff.fodor_omegaOne hT fun a ha ↦ (hg a ha).1
  refine ⟨d, fun b hb ↦ ?_⟩
  obtain ⟨a, ⟨haT, hga⟩, hba⟩ := hd (isClub_Ioi b)
  have h1 : level b = k := hb.1
  have h2 : level a = k + 1 := haT.1
  exact (hg a haT).2 b (hga ▸ hb.2) hba (by omega)

/-- If an open set contains every point of level `k` above `c`, it contains every point of level
`0` above some `d`. -/
theorem exists_level_zero_inter_Ioi_subset {G : Set Ω}
    (hG : IsOpen (X := StationaryStaircase) G) :
    ∀ (k : ℕ) (c : Ω), {a : Ω | level a = k} ∩ Ioi c ⊆ G →
      ∃ d : Ω, {a : Ω | level a = 0} ∩ Ioi d ⊆ G
  | 0, c, h => ⟨c, h⟩
  | k + 1, _, h =>
    let ⟨d, hd⟩ := exists_level_inter_Ioi_subset hG h
    exists_level_zero_inter_Ioi_subset hG k d hd

/-- The stationary staircase is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace StationaryStaircase := by
  intro _
  obtain ⟨G, hGo, hFG, hG⟩ := exists_open_supersets_of_countablyMetacompactSpace
    (X := StationaryStaircase) (fun n ↦ {a : Ω | n ≤ level a})
    (fun n ↦ isClosed_level_ge n) (fun m n hmn a ha ↦ le_trans hmn ha)
    (eq_empty_of_forall_notMem fun a ha ↦
      absurd (mem_iInter.1 ha (level a + 1)) (Nat.not_succ_le_self _))
  have hex : ∀ n, ∃ d : Ω, {a : Ω | level a = 0} ∩ Ioi d ⊆ G n := fun n ↦ by
    obtain ⟨c, -⟩ := (isStationary_level 0).nonempty
    exact exists_level_zero_inter_Ioi_subset (hGo n) n c
      fun a ha ↦ hFG n (le_of_eq (show level a = n from ha.1).symm)
  choose d hd using hex
  obtain ⟨b, hb⟩ := exists_bound_of_countable (countable_range d)
  obtain ⟨a, ha0, hab⟩ := isStationary_level 0 (isClub_Ioi b)
  have hmem : a ∈ ⋂ n, G n :=
    mem_iInter.2 fun n ↦ hd n ⟨ha0, mem_Ioi.2 (lt_trans (hb (mem_range_self n)) hab)⟩
  rw [hG] at hmem
  exact hmem

/-! ### Cardinality -/

/-- The stationary staircase has `ℵ₁` points. -/
theorem mk_eq_aleph_one : #StationaryStaircase = ℵ₁ := by
  change #Ω = ℵ₁
  simp

/-- If the continuum hypothesis fails, the stationary staircase, which has `ℵ₁` points, has fewer
than continuum many points. -/
theorem mk_lt_continuum (h : continuum.{0} ≠ ℵ₁) : #StationaryStaircase < 𝔠 :=
  mk_eq_aleph_one ▸ lt_of_le_of_ne aleph_one_le_continuum h.symm

end StationaryStaircase

end TopologyByExample

end

end _Consolidated_009
