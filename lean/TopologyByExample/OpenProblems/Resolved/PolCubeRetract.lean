/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.RSWPol
import TopologyByExample.Theorems.WeakDimensionUnion
import TopologyByExample.Theorems.ZeroDimensionalUnions
import TopologyByExample.Theorems.WedgeAndTailProperties
import TopologyByExample.Theorems.PolishSpacesAtlasBase
import TopologyByExample.Theorems.PolishSpacesClassic2
import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# A retract of the Hilbert cube containing Pol's compactum

Given a closed set in the Hilbert cube, clip successive coordinates to upper bounds
depending continuously on the preceding output coordinates. The range contains the
closed set, and every added point has finite support. Thus a weakly infinite-dimensional
compactum lies in a weakly infinite-dimensional retract of the Hilbert cube.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace Metric Filter

namespace TopologyByExample.OpenProblems.Resolved.PolCubeRetract

open PolishSpaces FrontierMined

local notation "I" => unitInterval
local notation "H" => (ℕ → I)

private def head (n : ℕ) (x : H) (i : Fin n) : I := x i

private theorem cont_head (n : ℕ) : Continuous (head n) :=
  continuous_pi fun i ↦ continuous_apply i.val

variable (A : Set H)

private noncomputable def bound (n : ℕ) (u : Fin n → I) : I :=
  ⟨max 0 (1 - (n + 1 : ℝ) * infDist u (head n '' A)),
    le_max_left _ _, max_le zero_le_one (sub_le_self _ (mul_nonneg (by positivity)
      infDist_nonneg))⟩

private theorem cont_bound (n : ℕ) : Continuous (bound A n) :=
  (continuous_const.max (continuous_const.sub
    (continuous_const.mul (continuous_infDist_pt _)))).subtype_mk _

private noncomputable def clip (x : H) (n : ℕ) : I :=
  min (x n) (bound A n fun i ↦ clip x i.val)
termination_by n
decreasing_by exact i.isLt

private theorem clip_eq (x : H) (n : ℕ) :
    clip A x n = min (x n) (bound A n (head n (clip A x))) := by
  rw [clip]
  rfl

private theorem cont_clip : Continuous (clip A) := by
  refine continuous_pi fun n ↦ ?_
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    simp only [clip_eq A _ n]
    exact (continuous_apply n).min ((cont_bound A n).comp
      (continuous_pi fun i ↦ ih i.val i.isLt))

private theorem fixed {x : H} (h : ∀ n, x n ≤ bound A n (head n x)) :
    clip A x = x := by
  funext n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    have he : head n (clip A x) = head n x := funext fun i ↦ ih i.val i.isLt
    rw [clip_eq, he, min_eq_left (h n)]

private theorem fixed_range {x : H} (hx : x ∈ range (clip A)) : clip A x = x := by
  obtain ⟨y, rfl⟩ := hx
  apply fixed
  intro n
  exact (clip_eq A y n).le.trans (min_le_right _ _)

private theorem mem_range_of_mem {x : H} (hx : x ∈ A) : x ∈ range (clip A) := by
  refine ⟨x, fixed A fun n ↦ ?_⟩
  change (x n : ℝ) ≤ max 0 (1 - (n + 1 : ℝ) * infDist (head n x) (head n '' A))
  rw [infDist_zero_of_mem (mem_image_of_mem _ hx), mul_zero, sub_zero]
  exact (x n).property.2.trans (le_max_right _ _)

private theorem approx {x : H} (ha : A.Nonempty) (hx : x ∈ range (clip A)) (n : ℕ)
    (hn : x n ≠ 0) : ∃ a ∈ A, dist (head n x) (head n a) < 1 / (n + 1 : ℝ) := by
  have hb : 0 < bound A n (head n x) := by
    have he := clip_eq A x n
    rw [fixed_range A hx] at he
    exact lt_of_lt_of_le (lt_of_le_of_ne (x n).property.1 hn.symm)
      (he.le.trans (min_le_right _ _))
  change (0 : ℝ) < max 0 (1 - (n + 1 : ℝ) * infDist (head n x) (head n '' A)) at hb
  have hd : infDist (head n x) (head n '' A) < 1 / (n + 1 : ℝ) := by
    rw [lt_div_iff₀ (by positivity), mul_comm]
    exact sub_pos.mp ((lt_max_iff.mp hb).resolve_left (lt_irrefl _))
  obtain ⟨_, ⟨a, ha', rfl⟩, he⟩ := (infDist_lt_iff (ha.image (head n))).mp hd
  exact ⟨a, ha', he⟩

private theorem support {x : H} (ha : A.Nonempty) (hc : IsClosed A)
    (hx : x ∈ range (clip A)) (hn : x ∉ A) : ∃ k, ∀ n ≥ k, x n = 0 := by
  by_contra! h
  choose n hn' he using h
  choose a ha' hd using fun k ↦ approx A ha hx (n k) (he k)
  apply hn
  apply hc.mem_of_tendsto (b := atTop) (f := a) _ (Eventually.of_forall ha')
  refine tendsto_pi_nhds.mpr fun i ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  have ht : Tendsto n atTop atTop := tendsto_atTop_mono hn' tendsto_id
  filter_upwards [eventually_gt_atTop i,
    (tendsto_one_div_add_atTop_nhds_zero_nat.comp ht).eventually (gt_mem_nhds hε)] with k hk hk'
  rw [dist_comm]
  exact lt_of_le_of_lt (dist_le_pi_dist (head (n k) x) (head (n k) (a k))
    (⟨i, hk.trans_le (hn' k)⟩ : Fin (n k))) ((hd k).trans hk')

private theorem dim_fin (n : ℕ) : CountableDimensionalSpace (Fin n → I) := by
  induction n with
  | zero => exact countableDimensional_of_subsingleton
  | succ n ih =>
    have : EmbeddableInRealLine I := ⟨Subtype.val, IsEmbedding.subtypeVal⟩
    have : CountableDimensionalSpace I := embeddableInRealLine_countableDimensional
    have : CountableDimensionalSpace (I × (Fin n → I)) := prod_countableDimensional
    let f : (Fin (n + 1) → I) → I × (Fin n → I) := fun x ↦ (x 0, fun i ↦ x i.succ)
    have hf : Continuous f := (continuous_apply 0).prodMk (continuous_pi fun i ↦
      continuous_apply i.succ)
    refine countableDimensionalSpace_of_isEmbedding (hf.isClosedEmbedding ?_).isEmbedding
    intro x y h
    exact funext fun i ↦ Fin.cases (congrArg Prod.fst h)
      (fun j ↦ congrFun (congrArg Prod.snd h) j) i

private theorem dim_slice (k : ℕ) :
    WeaklyInfiniteDimensionalSpace {x : range (clip A) | ∀ n ≥ k, x.val n = 0} := by
  let S := {x : range (clip A) | ∀ n ≥ k, x.val n = 0}
  let f : S → Fin k → I := fun x ↦ head k x.val.val
  have hf : Continuous f := (cont_head k).comp (continuous_subtypeVal.comp continuous_subtypeVal)
  have hi : Function.Injective f := by
    intro x y h
    refine Subtype.ext (Subtype.ext (funext fun n ↦ ?_))
    rcases lt_or_ge n k with hn | hn
    · exact congrFun h ⟨n, hn⟩
    · exact (x.property n hn).trans (y.property n hn).symm
  have hs : IsClosed S := by
    simp only [S, ofPred_forall]
    exact isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
      isClosed_eq ((continuous_apply n).comp continuous_subtypeVal) continuous_const
  have : CompactSpace (range (clip A)) := isCompact_iff_compactSpace.mp
    (isCompact_range (cont_clip A))
  have : CompactSpace S := isCompact_iff_compactSpace.mp hs.isCompact
  have := dim_fin k
  have : CountableDimensionalSpace S :=
    countableDimensionalSpace_of_isEmbedding (hf.isClosedEmbedding hi).isEmbedding
  exact countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

private theorem range_fpp : FixedPointProperty (range (clip A)) := by
  refine ⟨fun f hf ↦ ?_⟩
  let r := Set.rangeFactorization (clip A)
  have hr : Continuous r := (cont_clip A).rangeFactorization
  obtain ⟨x, hx⟩ := fixedPointProperty_hilbertCube.out (Subtype.val ∘ f ∘ r)
    (continuous_subtypeVal.comp (hf.comp hr))
  refine ⟨r x, Subtype.ext ?_⟩
  change (f (r x)).val = clip A x
  have hm : x ∈ range (clip A) := hx ▸ (f (r x)).property
  exact hx.trans (fixed_range A hm).symm

private theorem model :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ MetrizableSpace X ∧
      LocallyConnectedSpace X ∧ FixedPointProperty X ∧ ¬ CountableDimensionalSpace X ∧
      WeaklyInfiniteDimensionalSpace X := by
  have : CompactSpace PolCompactum := polCompactum_compact
  have : HasIsolatedPoint PolCompactum := polCompactum_hasIsolatedPoint
  obtain ⟨p, -⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := PolCompactum)
  let := metrizableSpaceMetric PolCompactum
  obtain ⟨e, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := PolCompactum)
  let K := range e
  let X := range (clip K)
  let j : PolCompactum → X := fun x ↦ ⟨e x, mem_range_of_mem K (mem_range_self x)⟩
  have hj : IsEmbedding j := (IsEmbedding.of_comp_iff IsEmbedding.subtypeVal).mp he
  have hc := cont_clip K
  have : CompactSpace X := isCompact_iff_compactSpace.mp (isCompact_range hc)
  refine ⟨X, inferInstance, inferInstance, inferInstance, ?_, range_fpp K,
    fun _ ↦ polCompactum_not_countableDimensional (countableDimensionalSpace_of_isEmbedding hj),
    ?_⟩
  · have hq := hc.rangeFactorization.isClosedMap.isQuotientMap hc.rangeFactorization
      Set.rangeFactorization_surjective
    have hp : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
      ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
    have : LocallyPathConnectedSpace H := Pi.locallyPathConnectedSpace_iff.mpr (.inr
      ⟨fun _ ↦ (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace,
        finite_empty.subset fun _ h ↦ h hp⟩)
    exact hq.isCoinducing.locallyConnectedSpace
  · let S (k : ℕ) := {x : X | ∀ n ≥ k, x.val n = 0}
    refine weaklyInfiniteDimensional_of_countable_union (F := consSet (range j) S) ?_ ?_
    · rw [iUnion_consSet]
      refine eq_univ_of_forall fun x ↦ ?_
      by_cases hx : x.val ∈ K
      · obtain ⟨a, ha⟩ := hx
        exact Or.inl ⟨a, Subtype.ext ha⟩
      exact Or.inr (mem_iUnion.mpr (support K ⟨e p, mem_range_self p⟩
        (isCompact_range he.continuous).isClosed x.property hx))
    · rintro (_ | n)
      · exact (Homeomorph.weaklyInfiniteDimensionalSpace_iff hj.toHomeomorph).mp
          polCompactum_weaklyInfiniteDimensional
      · exact dim_slice K n

/-- A compact locally connected Polish space with the fixed-point property lying
between countable dimension and strong infinite dimension. -/
public theorem op11603 : PolishObstructionRowMUA11603 := by
  obtain ⟨X, t, hc, hm, hl, hf, hn, hw⟩ := model
  let := metrizableSpaceMetric X
  exact ⟨X, t, inferInstance, inferInstance, hl, hf, hn, hw⟩

private noncomputable abbrev P := PseudoArcConstruction.Space

private theorem not_path : ¬ PathPreconnectedSpace P := by
  intro hp
  have : TotallyPathDisconnectedSpace P := PseudoArcConstruction.totallyPathDisconnectedSpace
  have he := TotallyPathDisconnectedSpace.eq_of_joined _ _ (hp.joined
    ⟨(0, 0), PseudoArcConstruction.zero_mem_carrier⟩
    ⟨(1, 0), PseudoArcConstruction.one_mem_carrier⟩)
  have := congrArg (fun p : P ↦ p.val.1) he
  norm_num at this

/-- Wedging the retract with the pseudo-arc forces failure of path connectedness
while preserving compactness, fixed points and the two dimension conditions. -/
public theorem op11609 : PolishObstructionRowMUA11609 := by
  obtain ⟨X, t, hc, hm, -, hf, hn, hw⟩ := model
  have : Nonempty X := (hf.out id continuous_id).nonempty
  have : HasClosedPoint X := hasClosedPoint_of_t1Space
  have : HasClosedPoint P := hasClosedPoint_of_t1Space
  have : CompactSpace (ClosedPointWedge X P) :=
    Solutions.Sweep30E2Wedges.closedPointWedge_compactSpace_iff.mpr ⟨hc, inferInstance⟩
  have : MetrizableSpace (ClosedPointWedge X P) :=
    ClosedPointWedge.metrizableSpace_iff.mpr ⟨hm, inferInstance⟩
  let := metrizableSpaceMetric (ClosedPointWedge X P)
  have : DimAtMostOneSpace P := pseudoArc_dimAtMostOne
  have : FiniteDimensionalSpace P := dimAtMostOne_finiteDimensional
  have : CountableDimensionalSpace P :=
    finiteDimensional_secondCountable_regular_countableDimensional
  exact ⟨ClosedPointWedge X P, inferInstance, inferInstance, inferInstance,
    fun h ↦ not_path (ClosedPointWedge.pathPreconnectedSpace_iff.mp h).2,
    wedge_fixedPointProperty_iff.mpr ⟨hf, pseudoArc_fixedPointProperty⟩,
    inferInstance, fun h ↦ hn (wedge_countableDimensional_iff.mp h).1,
    wedge_weaklyInfiniteDimensional_iff.mpr ⟨hw,
      countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional⟩⟩

end TopologyByExample.OpenProblems.Resolved.PolCubeRetract
