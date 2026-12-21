/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.Theorems.PolishProductDimension
import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# Fixed-point-free homeomorphisms of contractible continua in dimension two

The cylinder of a contractible metric continuum of dimension at most one
has dimension exactly two. A fixed-point-free homeomorphism extends over
the cylinder by acting trivially in the second coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp1242

namespace TopologyByExample.OpenProblems.Resolved.ContractibleCylinderDimension

private theorem increasingPair {m : ℕ} {s : Set (Fin m)} (hs : 1 < s.ncard) :
    ∃ a ∈ s, ∃ b ∈ s, a < b := by
  obtain ⟨a, ha, b, hb, hne⟩ := one_lt_ncard_iff_nontrivial.mp hs
  rcases lt_or_gt_of_ne hne with h | h
  · exact ⟨a, ha, b, hb, h⟩
  · exact ⟨b, hb, a, ha, h⟩

private theorem atMostThree {m n : ℕ} {s : Set (Fin m)} {t : Set (Fin n)}
    {r : Set (Fin m × Fin n)} (hs : s.ncard ≤ 2) (ht : t.ncard ≤ 2)
    (hr : r ⊆ s ×ˢ t)
    (hc : ∀ i i' j j', i < i' → j < j' → (i, j') ∈ r → (i', j) ∉ r) :
    r.ncard ≤ 3 := by
  have hle := ncard_le_ncard hr
  rw [ncard_prod] at hle
  by_cases h1 : s.ncard ≤ 1
  · exact hle.trans ((Nat.mul_le_mul h1 ht).trans (by decide))
  by_cases h2 : t.ncard ≤ 1
  · exact hle.trans ((Nat.mul_le_mul hs h2).trans (by decide))
  obtain ⟨a, ha, b, hb, hab⟩ := increasingPair (lt_of_not_ge h1)
  obtain ⟨c, hc', d, hd, hcd⟩ := increasingPair (lt_of_not_ge h2)
  have hlt : r ⊂ s ×ˢ t :=
    ⟨hr, fun h => hc a b c d hab hcd (h ⟨ha, hd⟩) (h ⟨hb, hc'⟩)⟩
  have h := ncard_lt_ncard hlt
  rw [ncard_prod] at h
  exact Nat.le_of_lt_succ (h.trans_le (Nat.mul_le_mul hs ht))

private theorem weight {X : Type} [MetricSpace X] (U : Set X) (ho : IsOpen U) :
    ∃ f : X → ℝ, Continuous f ∧ ∀ x, x ∈ U ↔ 0 < f x := by
  by_cases h : Uᶜ.Nonempty
  · refine ⟨_, Metric.continuous_infDist_pt Uᶜ, fun x => ?_⟩
    simpa only [notMem_compl_iff] using
      (ho.isClosed_compl.notMem_iff_infDist_pos h (x := x))
  · simp only [not_nonempty_iff_eq_empty, compl_empty_iff] at h
    subst U
    exact ⟨fun _ => 1, continuous_const, fun _ => iff_of_true trivial zero_lt_one⟩

private theorem fineCover {X : Type} [MetricSpace X] [CompactSpace X]
    (hd : CoveringDimLe 1 X) {δ : ℝ} (hδ : 0 < δ) :
    ∃ (m : ℕ) (U : Fin m → Set X),
      (∀ i, IsOpen (U i) ∧ ∃ x, U i ⊆ Metric.ball x δ) ∧
      (⋃ i, U i) = univ ∧ ∀ x, {i | x ∈ U i}.ncard ≤ 2 := by
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun x : X => Metric.ball x δ)
    (fun _ => Metric.isOpen_ball) (fun x _ => mem_iUnion.mpr ⟨x, Metric.mem_ball_self hδ⟩)
  have hcov : (⋃ i : s, Metric.ball i.val δ) = univ := by
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hs (mem_univ x))
    exact mem_iUnion.mpr ⟨⟨y, hy⟩, hxy⟩
  obtain ⟨m, U, hu, hc, ho⟩ := coveringDimLe_exists_refinement hd _
    (fun _ => Metric.isOpen_ball) hcov
  refine ⟨m, U, fun i => ⟨(hu i).1, ?_⟩, hc, ho⟩
  obtain ⟨x, hx⟩ := (hu i).2
  exact ⟨x.val, hx⟩

/-- Two covers of multiplicity two give a cover of multiplicity three by
discarding pairs of indices in opposite order. -/
public theorem productDimension {X Y : Type} [MetricSpace X] [MetricSpace Y]
    [CompactSpace X] [CompactSpace Y] (hx : CoveringDimLe 1 X) (hy : CoveringDimLe 1 Y) :
    CoveringDimLe 2 (X × Y) := by
  apply coveringDimLe_of_finite_refinement
  intro k U hU hcov
  obtain ⟨δ, hδ, hball⟩ := lebesgue_number_lemma_of_metric isCompact_univ hU hcov.ge
  obtain ⟨m, A, ha, hac, hao⟩ := fineCover hx hδ
  obtain ⟨n, B, hb, hbc, hbo⟩ := fineCover hy hδ
  choose f hf hfa using fun i => weight (A i) (ha i).1
  choose g hg hgb using fun j => weight (B j) (hb j).1
  let V (p : Fin m × Fin n) : Set (X × Y) :=
    (A p.1 ×ˢ B p.2) ∩
      (⋂ i : Set.Iio p.1, {z | f i.val z.1 < g p.2 z.2}) ∩
      (⋂ j : Set.Iio p.2, {z | g j.val z.2 < f p.1 z.1})
  refine ⟨Fin m × Fin n, inferInstance, V, ?_, ?_, ?_⟩
  · rintro ⟨i, j⟩
    obtain ⟨x, hx'⟩ := (ha i).2
    obtain ⟨y, hy'⟩ := (hb j).2
    obtain ⟨l, hl⟩ := hball (x, y) (mem_univ _)
    refine ⟨?_, l, fun z hz => hl ?_⟩
    · exact (((ha i).1.prod (hb j).1).inter
        (isOpen_iInter_of_finite fun a : Set.Iio i => isOpen_lt ((hf a.val).comp continuous_fst)
          ((hg j).comp continuous_snd))).inter
        (isOpen_iInter_of_finite fun b : Set.Iio j => isOpen_lt ((hg b.val).comp continuous_snd)
          ((hf i).comp continuous_fst))
    · rw [Metric.mem_ball, Prod.dist_eq]
      exact max_lt (Metric.mem_ball.mp (hx' hz.1.1.1)) (Metric.mem_ball.mp (hy' hz.1.1.2))
  · refine eq_univ_of_forall ?_
    rintro ⟨x, y⟩
    have hax : {i | x ∈ A i}.Nonempty := mem_iUnion.mp (hac ▸ mem_univ x)
    have hby : {j | y ∈ B j}.Nonempty := mem_iUnion.mp (hbc ▸ mem_univ y)
    obtain ⟨i, hi, hmin⟩ := exists_min_image _ id (toFinite _) hax
    obtain ⟨j, hj, hmin'⟩ := exists_min_image _ id (toFinite _) hby
    refine mem_iUnion.mpr ⟨(i, j), ⟨⟨hi, hj⟩, mem_iInter.mpr fun a => ?_⟩,
      mem_iInter.mpr fun b => ?_⟩
    · exact lt_of_le_of_lt (le_of_not_gt fun h => a.property.not_ge
        (hmin a.val ((hfa a.val x).mpr h))) ((hgb j y).mp hj)
    · exact lt_of_le_of_lt (le_of_not_gt fun h => b.property.not_ge
        (hmin' b.val ((hgb b.val y).mpr h))) ((hfa i x).mp hi)
  · rintro ⟨x, y⟩
    refine atMostThree (hao x) (hbo y) (fun _ h => h.1.1) ?_
    intro i i' j j' hi hj h₁ h₂
    have hlt : g j y < f i x := mem_iInter.mp h₁.2 ⟨j, hj⟩
    exact hlt.not_ge (show f i x < g j y from mem_iInter.mp h₂.1.2 ⟨i, hi⟩).le

private theorem cylinderContractible {X : Type} [TopologicalSpace X]
    (hc : Opit2Ch18To37.IsContractibleSpace X) :
    Opit2Ch18To37.IsContractibleSpace (X × unitInterval) := by
  obtain ⟨x, H, hH, h0, h1⟩ := hc
  refine ⟨(x, 0), fun p => (H (p.1.1, p.2), p.1.2 * unitInterval.symm p.2), ?_, ?_, ?_⟩
  · exact (hH.comp (continuous_fst.fst.prodMk continuous_snd)).prodMk
      (continuous_fst.snd.mul (unitInterval.continuous_symm.comp continuous_snd))
  · rintro ⟨y, t⟩
    simp only [h0, unitInterval.symm_zero, mul_one]
  · rintro ⟨y, t⟩
    simp only [h1, unitInterval.symm_one, mul_zero]

/-- The existence of a counterexample in exact dimension two is equivalent to
failure of the fixed point assertion in dimension at most two. -/
public theorem lyskoManka :
    Opit2Ch18To37.LyskoMankaTwoDimContractibleHomeoFpp ↔
      ¬ PearlTopologyProceedings1.PearlF40TwoDimContractibleContinuumFpfHomeo := by
  constructor
  · rintro h ⟨X, t, hc, h2, -, hk, f, hf⟩
    obtain ⟨x, hx⟩ := h X hc hk h2 f
    exact hf x hx
  · intro h X t hc hk h2 f
    by_contra hf
    apply h
    by_cases h1 : CoveringDimLe 1 X
    · obtain ⟨⟨hnt, hcp, hcn, ht⟩, hm⟩ := hc
      let := metrizableSpaceMetric X
      have hdim : CoveringDimLe 2 (X × unitInterval) := productDimension h1
        (coveringDimLe_of_coveringDimLe_shrink PolishSpaces.unitInterval_dimAtMostOne.out)
      have hnot : ¬ CoveringDimLe 1 (X × unitInterval) := fun hd =>
        PolishSpaces.prod_not_dimAtMostOne_of_connected_compact
          (X := X) (Y := unitInterval) ⟨coveringDimLe_shrink_of_coveringDimLe hd⟩
      refine ⟨X × unitInterval, inferInstance, ⟨⟨inferInstance, inferInstance, inferInstance,
        inferInstance⟩, inferInstance⟩, hdim, hnot, cylinderContractible hk,
        f.prodCongr (Homeomorph.refl unitInterval), ?_⟩
      exact fun p hp => hf ⟨p.1, congrArg Prod.fst hp⟩
    · exact ⟨X, t, hc, h2, h1, hk, f, fun x hx => hf ⟨x, hx⟩⟩

end TopologyByExample.OpenProblems.Resolved.ContractibleCylinderDimension
