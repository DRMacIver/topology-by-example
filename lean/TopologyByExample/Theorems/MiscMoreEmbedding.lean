/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.NestedRectangles
public import Mathlib.Topology.TietzeExtension

/-!
# Finite-dimensional embeddings

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace EuclideanEmbeddable

open PolishSpaces

/-- The compact Hilbert cube cannot embed in a finite real power. -/
theorem noCube : ¬ EuclideanEmbeddable (ℕ → unitInterval) := by
  rintro ⟨ι, hi, f, hf⟩
  let _ := Fintype.ofFinite ι
  let n := Fintype.card ι
  let e : Fin n ≃ ι := (Fintype.equivFin ι).symm
  let φ : ℝ ≃o Ioo (-1 : ℝ) 1 := orderIsoIooNegOneOne ℝ
  let g : (ℕ → unitInterval) → Metric.closedBall (0 : Fin n → ℝ) 1 :=
    fun x ↦ ⟨fun i ↦ (φ (f x (e i))).val, by
      rw [Metric.mem_closedBall, dist_zero_right]
      apply (pi_norm_le_iff_of_nonneg zero_le_one).mpr
      intro i
      rw [Real.norm_eq_abs, abs_le]
      exact ⟨(φ _).property.1.le, (φ _).property.2.le⟩⟩
  have hg : Continuous g := Continuous.subtype_mk
    (continuous_pi fun i ↦ continuous_subtypeVal.comp
      (φ.continuous.comp ((continuous_apply (e i)).comp hf.continuous))) _
  have hinj : Function.Injective g := by
    intro x y h
    refine hf.injective (funext fun i ↦ ?_)
    obtain ⟨j, rfl⟩ := e.surjective i
    exact φ.injective (Subtype.ext (congrFun (congrArg Subtype.val h) j))
  let _ := CWComplexes.finiteDimensional_closedBall_fin n
  exact not_finiteDimensionalSpace_hilbertCube
    (finiteDimensionalSpace_of_isClosedEmbedding (hg.isClosedEmbedding hinj))

/-- The countable real power contains a Hilbert cube. -/
theorem noRealPower : ¬ EuclideanEmbeddable (ℕ → ℝ) := by
  let f : (ℕ → unitInterval) → (ℕ → ℝ) := fun x n ↦ x n
  have hc : Continuous f := continuous_pi fun i ↦ continuous_subtypeVal.comp (continuous_apply i)
  have hi : Function.Injective f := fun _ _ h ↦ funext fun i ↦ Subtype.ext (congrFun h i)
  exact fun h ↦ noCube (of_embedding (hc.isClosedEmbedding hi).isEmbedding h)

private lemma same_nat {m n : ℕ} (h : dist (m : ℝ) (n : ℝ) < 1) : m = n := by
  rw [Real.dist_eq, abs_lt] at h
  rcases lt_trichotomy m n with hmn | hmn | hmn
  · have : (m : ℝ) + 1 ≤ n := by exact_mod_cast hmn
    linarith
  · exact hmn
  · have : (n : ℝ) + 1 ≤ m := by exact_mod_cast hmn
    linarith

/-- Two extra coordinates repair the inverse at a countable closed discrete set. -/
theorem of_exceptional {X Y : Type} [TopologicalSpace X] [MetrizableSpace X]
    [TopologicalSpace Y] (hY : EuclideanEmbeddable Y)
    (f : X → Y) (hf : Continuous f) (hi : Function.Injective f)
    (s : Set X) [Countable s] [DiscreteTopology s] (hs : IsClosed s)
    (ho : ∀ x ∉ s, 𝓝 x = comap f (𝓝 (f x))) : EuclideanEmbeddable X := by
  let _ := metrizableSpaceMetric X
  obtain ⟨k, hk⟩ := Countable.exists_injective_nat s
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq hs
    (⟨fun x ↦ (k x : ℝ), continuous_of_discreteTopology⟩ : C(s, ℝ))
  have eq (x : s) : g x = k x := DFunLike.congr_fun hg x
  let t := (fun a ↦ (a, g a)) '' s
  let d := fun x ↦ Metric.infDist (x, g x) t
  have hd : Continuous d :=
    (Metric.continuous_infDist_pt t).comp (continuous_id.prodMk g.continuous)
  let F := fun x ↦ (f x, g x, d x)
  have hF : Continuous F := hf.prodMk (g.continuous.prodMk hd)
  refine of_embedding (f := F) ⟨isInducing_iff_nhds.mpr ?_, fun _ _ h ↦ hi
    (congrArg Prod.fst h)⟩ (prod hY (prod real real))
  intro x
  refine le_antisymm (tendsto_iff_comap.mp (hF.continuousAt)) ?_
  by_cases hx : x ∈ s
  · have ht : (x, g x) ∈ t := ⟨x, hx, rfl⟩
    have hz : d x = 0 := Metric.infDist_zero_of_mem ht
    have h₁ : Tendsto g (comap F (𝓝 (F x))) (𝓝 (g x)) :=
      (continuous_fst.comp continuous_snd).continuousAt.tendsto.comp tendsto_comap
    have h₂ : Tendsto d (comap F (𝓝 (F x))) (𝓝 (d x)) :=
      (continuous_snd.comp continuous_snd).continuousAt.tendsto.comp tendsto_comap
    rw [hz] at h₂
    refine Metric.nhds_basis_ball.ge_iff.mpr fun ε hε ↦ ?_
    have hp : 0 < min ε (1 / 2 : ℝ) := by positivity
    filter_upwards [h₁ (Metric.ball_mem_nhds _ (show 0 < (1 / 2 : ℝ) by norm_num)),
      h₂ (gt_mem_nhds hp)] with y hy hy'
    obtain ⟨_, ⟨a, ha, rfl⟩, h⟩ := (Metric.infDist_lt_iff
      (show t.Nonempty from ⟨_, ht⟩)).mp hy'
    rw [Prod.dist_eq, max_lt_iff] at h
    have hae : a = x := by
      apply congrArg Subtype.val (hk (a₁ := (⟨a, ha⟩ : s)) (a₂ := ⟨x, hx⟩) ?_)
      apply same_nat
      rw [← eq, ← eq]
      change dist (g a) (g x) < 1
      have h₃ : dist (g y) (g a) < 1 / 2 := lt_of_lt_of_le h.2 (min_le_right ..)
      change dist (g y) (g x) < 1 / 2 at hy
      linarith [dist_triangle_left (g a) (g x) (g y), dist_comm (g a) (g y),
        dist_comm (g x) (g y)]
    subst a
    exact lt_of_lt_of_le h.1 (min_le_left ..)
  · rw [ho x hx]
    exact tendsto_iff_comap.mp (show Tendsto (Prod.fst ∘ F) _ _ from
      continuous_fst.continuousAt.tendsto.comp tendsto_comap)

open RationalTangentDisc in
/-- The usual plane coordinates require correction only at the rational boundary. -/
theorem rationalTangent : EuclideanEmbeddable RationalTangentDisc := by
  have hc : axisPart.Countable := by
    apply (countable_range ofRat).mono
    intro x hx
    obtain ⟨q, hq⟩ := exists_rat_of_mem_carrier x.val_mem hx
    exact ⟨q, val_injective hq.symm⟩
  let _ := hc.to_subtype
  have hf := Niemytzki.continuous_toPlane.comp continuous_val
  refine of_exceptional (prod real real) _ hf
    (Niemytzki.toPlane_injective.comp val_injective) axisPart
    (isClosed_eq hf.snd continuous_const) ?_
  intro x hx
  rw [nhds_eq_comap, Niemytzki.nhds_of_ne_zero hx, comap_comap]
  rfl

end EuclideanEmbeddable

namespace NestedRectangles

/-- The limit line would occupy a real interval approached by other rectangles. -/
theorem noRealLine : ¬ EmbeddableInRealLine NestedRectangles := by
  rintro ⟨f, hf⟩
  let l : ℝ → NestedRectangles := fun y ↦ ⟨(1, y), Or.inl (by simp)⟩
  have hl : Continuous l := (continuous_const.prodMk continuous_id).subtype_mk _
  have ne : f (l 0) ≠ f (l 1) :=
    fun h ↦ zero_ne_one (congrArg (fun x : NestedRectangles ↦ x.val.2) (hf.injective h))
  obtain ⟨a, b, hab⟩ : ∃ a b : ℝ, f (l a) < f (l b) :=
    ne.lt_or_gt.elim (fun h ↦ ⟨0, 1, h⟩) (fun h ↦ ⟨1, 0, h⟩)
  have sub : Icc (f (l a)) (f (l b)) ⊆ range (f ∘ l) :=
    (isPreconnected_range (hf.continuous.comp hl)).Icc_subset ⟨a, rfl⟩ ⟨b, rfl⟩
  obtain ⟨c, hac, hcb⟩ := exists_between hab
  obtain ⟨y, rfl⟩ := sub ⟨hac.le, hcb.le⟩
  let p := fun n ↦ ((halfWidth n, y) : ℝ × ℝ)
  have ht : Tendsto p atTop (𝓝 (l y).val) := tendsto_halfWidth.prodMk_nhds tendsto_const_nhds
  have hm : f ⁻¹' Ioo (f (l a)) (f (l b)) ∈ 𝓝 (l y) :=
    hf.continuous.continuousAt (Ioo_mem_nhds hac hcb)
  rw [IsEmbedding.subtypeVal.nhds_eq_comap] at hm
  obtain ⟨u, hu, hsub⟩ := hm
  obtain ⟨n, hnu, hn⟩ := ((ht.eventually hu).and
    (tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop |y|))).exists
  have hpn : p n ∈ nestedRectangles := Or.inr (mem_iUnion.mpr
    ⟨n, Or.inl ⟨abs_of_pos (halfWidth_pos n), hn.trans (by simp)⟩⟩)
  have hh : f ⟨p n, hpn⟩ ∈ Ioo (f (l a)) (f (l b)) := hsub hnu
  obtain ⟨z, hz⟩ := sub (Ioo_subset_Icc_self hh)
  exact (halfWidth_lt_one n).ne' (congrArg (fun x : NestedRectangles ↦ x.val.1)
    (hf.injective hz))

end NestedRectangles

end TopologyByExample
