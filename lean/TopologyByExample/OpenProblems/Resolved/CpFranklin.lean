/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
import all TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
import TopologyByExample.Theorems.CompactHausdorffExamples
import TopologyByExample.Theorems.CompactHausdorffClasses

/-!
# Embedding the pointwise function space of Franklin's compactum

Franklin's compactum consists of countably many isolated points and
a closed copy of the one-point compactification of a discrete space.
Keep the values on the latter unchanged and encode the other values
as a null sequence added to the value at infinity. All the output
coordinates now converge cofinitely to that value. This gives a linear
topological embedding into the function space of an Eberlein compactum
although Franklin's compactum is not even Corson. K. Zakrzewski,
*Function spaces on Corson-like compacta* (arXiv:2406.07452), Example 4.15,
gives a closely similar example.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology OnePoint

namespace TopologyByExample.OpenProblems.Resolved.CpFranklin

open FranklinCompact

private inductive Tag where
  | nat (n : ℕ)
  | mad (a : madFamily)

private instance : TopologicalSpace Tag := ⊥
private instance : DiscreteTopology Tag := ⟨rfl⟩

private abbrev Y := OnePoint Tag

private noncomputable def values (f : CpSpace Space) : Y → ℝ :=
  fun y ↦ y.elim (f.val ∞) fun
    | .nat n => f.val ∞ + f.val (↑(Psi.nat n)) / (n + 1 : ℝ)
    | .mad a => f.val (↑(Psi.mad a))

private theorem continuous_values (f : CpSpace Space) : Continuous (values f) := by
  refine (OnePoint.continuous_iff_from_discrete _).2 ?_
  intro U hU
  change U ∈ 𝓝 (f.val ∞) at hU
  obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp hU
  have hB : IsOpen (f.val ⁻¹' Metric.ball (f.val ∞) ε) := Metric.isOpen_ball.preimage f.property
  have hm : (∞ : Space) ∈ f.val ⁻¹' Metric.ball (f.val ∞) ε := Metric.mem_ball_self hε
  have hc := finite_inter_range_mad_of_isCompact ((OnePoint.isOpen_def.mp hB).1 hm)
  obtain ⟨M, hM⟩ := isCompact_univ.exists_bound_of_continuousOn f.property.continuousOn
  obtain ⟨N, hN⟩ := exists_nat_gt (M / ε)
  rw [mem_map, mem_cofinite]
  refine (((finite_Iio N).image Tag.nat).union (hc.image Tag.mad)).subset ?_
  rintro (n | a) h
  · left
    refine ⟨n, ?_, rfl⟩
    change n < N
    by_contra! hn
    apply h
    apply hsub
    change dist (f.val ∞ + f.val (↑(Psi.nat n)) / (n + 1 : ℝ)) (f.val ∞) < ε
    rw [Real.dist_eq, add_sub_cancel_left, abs_div, abs_of_pos (by positivity : 0 < (n+1 : ℝ))]
    apply (div_lt_iff₀ (by positivity : 0 < (n+1 : ℝ))).2
    have hb : |f.val (↑(Psi.nat n))| ≤ M := by
      simpa only [Real.norm_eq_abs] using hM (↑(Psi.nat n)) (mem_univ _)
    have hw : (N : ℝ) ≤ n := by exact_mod_cast hn
    exact hb.trans_lt (by rw [mul_comm]; exact (div_lt_iff₀ hε).mp (by linarith))
  · exact Or.inr ⟨a, fun ha ↦ h (hsub ha), rfl⟩

private noncomputable def encode (f : CpSpace Space) : CpSpace Y :=
  ⟨values f, continuous_values f⟩

private noncomputable def decode (g : CpSpace Y) : Space → ℝ :=
  fun x ↦ x.elim (g.val ∞) fun
    | .nat n => (g.val (↑(Tag.nat n)) - g.val ∞) * (n + 1 : ℝ)
    | .mad a => g.val (↑(Tag.mad a))

private theorem eval {X : Type} [TopologicalSpace X] (x : X) :
    Continuous (fun f : CpSpace X ↦ f.val x) :=
  (continuous_apply x).comp continuous_subtypeVal

private theorem embedding : IsEmbedding encode := by
  have he : Continuous encode := by
    refine Continuous.subtype_mk (continuous_pi fun y ↦ ?_) _
    cases y using OnePoint.rec with
    | infty => exact eval _
    | coe i =>
      cases i with
      | nat n => exact (eval _).add ((eval _).div_const (n + 1 : ℝ))
      | mad a => exact eval _
  have hd : Continuous decode := by
    refine continuous_pi fun x ↦ ?_
    cases x using OnePoint.rec with
    | infty => exact eval _
    | coe i =>
      cases i with
      | nat n => exact ((eval _).sub (eval _)).mul_const (n + 1 : ℝ)
      | mad a => exact eval _
  refine IsEmbedding.of_comp he hd ?_
  have h : decode ∘ encode = (Subtype.val : CpSpace Space → Space → ℝ) := by
    funext f x
    cases x using OnePoint.rec with
    | infty => rfl
    | coe i =>
      cases i with
      | nat n =>
        change (f.val ∞ + f.val (↑(Psi.nat n)) / (n + 1 : ℝ) - f.val ∞) *
          (n + 1 : ℝ) = _
        rw [add_sub_cancel_left, div_mul_cancel₀ _ (by positivity)]
      | mad a => rfl
  rw [h]
  exact IsEmbedding.subtypeVal

/-- TBE-OP-0643. An embedding into the pointwise function space of an
Eberlein compactum does not imply Eberlein compactness. -/
public theorem op0643 : ¬ TkachukCpVol4.CompactCpEmbedsInEberleinCpIsEberlein := by
  intro h
  exact not_eberleinCompactSpace (h Space Y inferInstance compactSpace t2Space
    inferInstance CompactHausdorff.fort_eberleinCompact ⟨encode, embedding⟩)

/-- TBE-OP-0846. The same example refutes the Corson variant. -/
public theorem op0846 : ¬ TkachukCpVol4.CompactCpEmbedsInCorsonCpIsCorson := by
  intro h
  have : EberleinCompactSpace Y := CompactHausdorff.fort_eberleinCompact
  exact not_corsonCompactSpace (h Space Y inferInstance compactSpace t2Space
    inferInstance CompactHausdorff.eberleinCompact_corsonCompact ⟨encode, embedding⟩)

end TopologyByExample.OpenProblems.Resolved.CpFranklin
