/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster (adapted portions), David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.TopologicalGroups
public import Mathlib.Analysis.Normed.Group.Seminorm
public import Mathlib.Analysis.Normed.Group.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Algebra.Group.Pointwise
import TopologyByExample.Cardinals.ProductWeight
import TopologyByExample.Theorems.SparseTwin049
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Topology.Algebra.Group.Neighborhood
import Mathlib.Algebra.Group.TypeTags.Hom
import Mathlib.Topology.Instances.NNReal.Lemmas
import Mathlib.Tactic

/-!
# Continuous seminorms on an abelian topological group

Every neighbourhood of zero contains the ball of radius one half for a continuous group
seminorm. We apply the path pseudometric construction to a decreasing sequence of symmetric
neighbourhoods, then take the supremum over all translates. If these seminorms can be
realized as norms of homomorphic images in a fixed normed group of weight at most κ,
its κ-th power is universal for uncountable κ.

The dyadic gauge and its three-term estimate adapt `DimensionGapsRound`, written by GPT-6.3 Astra
(OpenAI's AI model), and the chain hypotheses adapt `NormExists`, written by Claude Opus 5.6
(Anthropic's AI model), both under the direction of Deklan Webster. The gauge is the one used in
Mathlib's proof that countably generated uniformities are pseudometrizable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology
open scoped Pointwise NNReal

namespace TopologyByExample.OpenProblems.Resolved.UniversalAbelian

variable {X : Type} [AddCommGroup X]

private theorem from_gap (g : X → ℝ≥0) (hz : g 0 = 0) (hs : ∀ x, g (-x) = g x)
    (ht : ∀ x y z, g (x + y + z) ≤ 2 * max (g x) (max (g y) (g z))) :
    ∃ p : AddGroupSeminorm X, ∀ x, (g x : ℝ) ≤ 2 * p x ∧ p x ≤ g x := by
  let d (x y : X) := g (x - y)
  have hd (x : X) : d x x = 0 := by simp [d, hz]
  have hsym (x y : X) : d x y = d y x := by simpa [d] using hs (y - x)
  have hpath (a b c e : X) : d a e ≤ 2 * max (d a b) (max (d b c) (d c e)) := by
    simpa only [d, sub_add_sub_cancel] using ht (a - b) (b - c) (c - e)
  let _ := PseudoMetricSpace.ofPreNNDist d hd hsym
  have hupper (x z : X) : dist (x + z) z ≤ g x := by
    simpa only [d, add_sub_cancel_right] using
      PseudoMetricSpace.dist_ofPreNNDist_le d hd hsym (x + z) z
  let P (x : X) := ⨆ z, dist (x + z) z
  have hle (x z : X) : dist (x + z) z ≤ P x :=
    le_ciSup (show BddAbove (range fun z ↦ dist (x + z) z) from
      ⟨g x, forall_mem_range.mpr (hupper x)⟩) z
  have hneg (x : X) : P (-x) ≤ P x := by
    apply ciSup_le
    intro z
    rw [dist_comm]
    simpa only [add_neg_cancel_left] using hle x (-x + z)
  let p : AddGroupSeminorm X := {
    toFun := P
    map_zero' := by simp [P]
    add_le' := fun x y ↦ ciSup_le fun z ↦ by
      rw [add_assoc]
      exact (dist_triangle _ (y + z) z).trans (add_le_add (hle x _) (hle y z))
    neg' := fun x ↦ le_antisymm (hneg x) (by simpa only [neg_neg] using hneg (-x)) }
  refine ⟨p, fun x ↦ ⟨?_, ciSup_le (hupper x)⟩⟩
  have hlow : (g x : ℝ) ≤ 2 * dist (x + 0) 0 := by
    simpa only [d, add_sub_cancel_right] using
      PseudoMetricSpace.le_two_mul_dist_ofPreNNDist d hd hsym hpath (x + 0) 0
  exact hlow.trans (mul_le_mul_of_nonneg_left (hle x 0) zero_le_two)

private theorem dyadic {U : ℕ → Set X} (hz : ∀ n, 0 ∈ U n) (hs : ∀ n, -U n = U n)
    (ht : ∀ n, ∀ x ∈ U (n + 1), ∀ y ∈ U (n + 1), ∀ z ∈ U (n + 1), x + y + z ∈ U n) :
    ∃ p : AddGroupSeminorm X, {x | p x < 1 / 2} ⊆ U 0 ∧
      ∀ n, ∀ x ∈ U n, p x < (1 / 2) ^ n := by
  classical
  have ha : Antitone U := antitone_nat_of_succ_le fun n x hx ↦ by
    simpa using ht n x hx 0 (hz _) 0 (hz _)
  let g (x : X) : ℝ≥0 := if h : ∃ n, x ∉ U n then (1 / 2) ^ Nat.find h else 0
  have hpos : (0 : ℝ≥0) < 1 / 2 := half_pos one_pos
  have hlt : (1 / 2 : ℝ≥0) < 1 := NNReal.half_lt_self one_ne_zero
  have hmem (x : X) (n : ℕ) : g x < (1 / 2) ^ n ↔ x ∈ U n := by
    by_cases h : ∃ m, x ∉ U m
    · rw [show g x = _ from dite_eq_left h, (pow_right_strictAnti₀ hpos hlt).lt_iff_gt]
      exact ⟨fun hlt ↦ by_contra fun hn ↦ hlt.not_ge (Nat.find_min' h hn),
        fun hx ↦ lt_of_not_ge fun hle ↦ Nat.find_spec h (ha hle hx)⟩
    · rw [show g x = _ from dite_eq_right h]
      exact iff_of_true (pow_pos hpos _) (by_contra fun hn ↦ h ⟨n, hn⟩)
  have hsym (x : X) : g (-x) = g x := by
    have he (n : ℕ) : -x ∈ U n ↔ x ∈ U n := by
      change x ∈ -U n ↔ _
      rw [hs]
    simp only [g, he]
  have hg (x y z : X) : g (x + y + z) ≤ 2 * max (g x) (max (g y) (g z)) := by
    by_cases h : ∃ n, x + y + z ∉ U n
    · rw [show g (x + y + z) = _ from dite_eq_left h]
      by_contra! hbad
      have hb : max (g x) (max (g y) (g z)) < (1 / 2) ^ (Nat.find h + 1) := by
        rwa [pow_succ, mul_one_div, lt_div_iff₀' zero_lt_two]
      obtain ⟨hx, hy, hz⟩ := (max_lt_iff.mp hb).imp_right max_lt_iff.mp
      exact Nat.find_spec h
        (ht _ x ((hmem _ _).mp hx) y ((hmem _ _).mp hy) z ((hmem _ _).mp hz))
    · rw [show g (x + y + z) = _ from dite_eq_right h]
      exact zero_le
  obtain ⟨p, hp⟩ := from_gap g (by simp [g, hz]) hsym hg
  refine ⟨p, fun x hx ↦ (hmem x 0).mp ?_, fun n x hx ↦ (hp x).2.trans_lt ?_⟩
  · rw [pow_zero, ← NNReal.coe_lt_coe, NNReal.coe_one]
    exact (hp x).1.trans_lt ((lt_div_iff₀' zero_lt_two).mp hx)
  · simpa only [NNReal.coe_pow, NNReal.coe_div, NNReal.coe_one, NNReal.coe_two] using
      (NNReal.coe_lt_coe.mpr ((hmem x n).mpr hx))

variable [TopologicalSpace X] [IsTopologicalAddGroup X]

private theorem chain {V : Set X} (hV : V ∈ 𝓝 (0 : X)) :
    ∃ U : ℕ → Set X, U 0 ⊆ V ∧ (∀ n, U n ∈ 𝓝 (0 : X)) ∧ (∀ n, -U n = U n) ∧
      ∀ n, ∀ x ∈ U (n + 1), ∀ y ∈ U (n + 1), ∀ z ∈ U (n + 1), x + y + z ∈ U n := by
  let B := {S : Set X // S ∈ 𝓝 (0 : X) ∧ -S = S}
  have step (D : Set X) (hD : D ∈ 𝓝 (0 : X)) :
      ∃ E : B, ∀ x ∈ E.val, ∀ y ∈ E.val, ∀ z ∈ E.val, x + y + z ∈ D := by
    obtain ⟨A, hA, -, -, hAD⟩ := exists_closed_nhds_zero_neg_eq_add_subset hD
    obtain ⟨C, hC, -, hc, hCA⟩ := exists_closed_nhds_zero_neg_eq_add_subset hA
    refine ⟨⟨C, hC, hc⟩, fun x hx y hy z hz ↦ ?_⟩
    have hza : z ∈ A := by simpa using hCA (add_mem_add hz (mem_of_mem_nhds hC))
    exact hAD (add_mem_add (hCA (add_mem_add hx hy)) hza)
  let F (W : B) := (step W.val W.property.1).choose
  let S : ℕ → B := Nat.rec (step V hV).choose fun _ W ↦ F W
  refine ⟨fun n ↦ (S n).val, ?_, fun n ↦ (S n).property.1, fun n ↦ (S n).property.2,
    fun n ↦ (step _ (S n).property.1).choose_spec⟩
  intro x hx
  have hz := mem_of_mem_nhds (step V hV).choose.property.1
  simpa using (step V hV).choose_spec x hx 0 hz 0 hz

/-- The continuous group seminorms generate the given abelian group topology. -/
public theorem exists_continuous_seminorm {V : Set X} (hV : V ∈ 𝓝 (0 : X)) :
    ∃ p : AddGroupSeminorm X, Continuous p ∧ {x | p x < 1 / 2} ⊆ V := by
  obtain ⟨U, hsub, hn, hs, ht⟩ := chain hV
  obtain ⟨p, hp, hsmall⟩ := dyadic (fun n ↦ mem_of_mem_nhds (hn n)) hs ht
  refine ⟨p, continuous_iff_continuousAt.mpr fun x ↦ ?_, hp.trans hsub⟩
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  obtain ⟨n, hnε⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
  have he : ∀ᶠ y in 𝓝 x, y - x ∈ U n :=
    (continuous_id.sub continuous_const).continuousAt.preimage_mem_nhds
      (by simpa only [Pi.sub_apply, id_eq, sub_self] using hn n)
  filter_upwards [he] with y hy
  rw [Real.dist_eq]
  exact (abs_sub_map_le_sub p y x).trans_lt ((hsmall n _ hy).trans hnε)


open TopologicalSpace Cardinal Solutions.CompactAbelian

variable {B : Type} [NormedAddCommGroup B]

private theorem continuous_realization (f : X →+ B) {p : AddGroupSeminorm X}
    (hp : Continuous p) (hf : ∀ x, ‖f x‖ = p x) : Continuous f := by
  apply continuous_of_tendsto_nhds_zero
  rw [Metric.tendsto_nhds]
  intro ε hε
  simp only [dist_zero_right, hf]
  exact hp.continuousAt.eventually (gt_mem_nhds (by simpa using hε))

variable [T2Space X]

private theorem embedding {I : Type} (hw : topWeight X ≤ #I)
    (hu : ∀ p : AddGroupSeminorm X, Continuous p → ∃ f : X →+ B, ∀ x, ‖f x‖ = p x) :
    ∃ q : X →+ (I → B), IsEmbedding q := by
  classical
  have hn : {κ : Cardinal.{0} | ∃ A : Set (Set X), IsTopologicalBasis A ∧ #A = κ}.Nonempty :=
    ⟨_, _, isTopologicalBasis_opens, rfl⟩
  obtain ⟨A, hA, hcard⟩ := csInf_mem hn
  obtain ⟨e⟩ := (le_def _ _).mp (hcard.trans_le hw)
  have step (V : A) : ∃ f : X →+ B, Continuous f ∧
      (0 ∈ V.val → f ⁻¹' Metric.ball 0 (1 / 2) ⊆ V.val) := by
    by_cases h : 0 ∈ V.val
    · obtain ⟨p, hp, hsub⟩ := exists_continuous_seminorm ((hA.isOpen V.property).mem_nhds h)
      obtain ⟨f, hf⟩ := hu p hp
      refine ⟨f, continuous_realization f hp hf, fun _ x hx ↦ hsub ?_⟩
      simpa only [mem_preimage, Metric.mem_ball, dist_zero_right, hf, mem_ofPred_eq] using hx
    exact ⟨0, continuous_const, fun h' ↦ (h h').elim⟩
  choose f hf hsub using step
  let g := Function.extend e f (fun _ ↦ (0 : X →+ B))
  have hg (i : I) : Continuous (g i) := by
    by_cases hi : ∃ V, e V = i
    · obtain ⟨V, rfl⟩ := hi
      rw [show g (e V) = f V from e.injective.extend_apply _ _ _]
      exact hf V
    rw [show g i = (0 : X →+ B) from Function.extend_apply' _ _ _ hi]
    exact continuous_const
  let q := AddMonoidHom.pi g
  have hq : Continuous q := continuous_pi hg
  refine ⟨q, IsInducing.isEmbedding (IsTopologicalAddGroup.isInducing_iff_nhds_zero.mpr
    (le_antisymm (map_le_iff_le_comap.mp ?_) ?_))⟩
  · simpa only [Tendsto, map_zero] using hq.tendsto (0 : X)
  intro U hU
  obtain ⟨V, hv, ho, hs⟩ := hA.mem_nhds_iff.mp hU
  let a : A := ⟨V, hv⟩
  refine mem_comap.mpr ⟨(fun z : I → B ↦ z (e a)) ⁻¹' Metric.ball 0 (1 / 2),
    (continuous_apply _).continuousAt.preimage_mem_nhds
      (Metric.ball_mem_nhds _ (by norm_num)), ?_⟩
  change (g (e a)) ⁻¹' Metric.ball 0 (1 / 2) ⊆ U
  rw [show g (e a) = f a from e.injective.extend_apply _ _ _]
  exact (hsub a ho).trans hs

/-- A universal Hausdorff abelian group of weight exactly `κ`. -/
@[expose] public def UniversalAt (κ : Cardinal.{0}) : Prop :=
  ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ topWeight G = κ ∧
    ∀ (H : Type) [CommGroup H] [TopologicalSpace H],
      IsTopologicalGroup H → T2Space H → topWeight H ≤ κ →
      ∃ φ : H →* G, IsEmbedding (φ : H → G)

/-- If every continuous seminorm on a Hausdorff abelian group of weight at most κ
comes from a homomorphism to `B`, the κ power of `B` is universal at κ. -/
public theorem universal {κ : Cardinal.{0}} (hκ : ℵ₀ < κ)
    (B : Type) [NormedAddCommGroup B] (hw : topWeight B ≤ κ)
    (hu : ∀ (X : Type) [AddCommGroup X] [TopologicalSpace X] [IsTopologicalAddGroup X]
      [T2Space X], topWeight X ≤ κ → ∀ p : AddGroupSeminorm X, Continuous p →
      ∃ f : X →+ B, ∀ x, ‖f x‖ = p x) :
    UniversalAt κ := by
  let I := κ.out
  have hi : #I = κ := mk_out _
  have : Nonempty I := mk_ne_zero_iff.mp (hi.trans_ne (aleph0_pos.trans hκ).ne')
  let p : AddGroupSeminorm ℝ := ⟨norm, norm_zero, norm_add_le, norm_neg⟩
  have hr : topWeight ℝ ≤ κ :=
    (lt_aleph_one_iff.mp (topWeight_lt_aleph_one_iff.mpr inferInstance)).trans hκ.le
  obtain ⟨f, hf⟩ := hu ℝ hr p continuous_norm
  have : Nontrivial B := by
    refine ⟨f 1, 0, fun h ↦ ?_⟩
    have h1 : ‖f 1‖ = ‖(1 : ℝ)‖ := hf 1
    simp only [h, norm_zero, norm_one, zero_ne_one] at h1
  refine ⟨Multiplicative (I → B), inferInstance, inferInstance, inferInstance,
    inferInstanceAs (T2Space (I → B)), ?_, ?_⟩
  · have h := Cardinals.weight_power I B
    change max ℵ₀ (topWeight (I → B)) =
      max (lift (max ℵ₀ #I)) (lift (max ℵ₀ (topWeight B))) at h
    rw [lift_id, lift_id, hi, max_eq_right hκ.le,
      max_eq_left (max_le hκ.le hw)] at h
    exact (max_eq_right (le_of_not_gt fun h' ↦ hκ.ne
      ((max_eq_left h'.le).symm.trans h))).symm.trans h
  intro H _ _ _ _ hh
  have : T2Space (Additive H) := inferInstanceAs (T2Space H)
  obtain ⟨q, hq⟩ := embedding (X := Additive H) (I := I) (hh.trans hi.ge) (hu _ hh)
  exact ⟨AddMonoidHom.toMultiplicativeRight q, hq⟩

end TopologyByExample.OpenProblems.Resolved.UniversalAbelian
