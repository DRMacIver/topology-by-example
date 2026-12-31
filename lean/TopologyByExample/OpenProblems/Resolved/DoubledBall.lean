/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Topology.MetricSpace.Polish

/-!
# Doubling a ball along a contractible compactum

Double a ball along a contractible compact subset K. The two copies are the graphs of
the distance to K and its negative. The result is locally connected because it is a
quotient of the disjoint union of the balls. A contraction of K extends to a contraction
of the ball preserving K, so both copies can be contracted together. A fixed-point-free
map on K also extends to the ball. This time interchange the two copies, so fixed points
would have to lie in K.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.DoubledBall

open Set Topology TopologicalSpace Metric
open scoped unitInterval

private abbrev E := ℝ × ℝ × ℝ

variable {K : Set E} {R : ℝ}

private def double (K : Set E) (R : ℝ) : Set (E × ℝ) :=
  {p | p.1 ∈ closedBall 0 R ∧ |p.2| = infDist p.1 K}

private theorem properties (K : Set E) (R : ℝ) :
    CompactSpace (double K R) ∧ LocallyConnectedSpace (double K R) := by
  let B := closedBall (0 : E) R
  have : CompactSpace B := isCompact_iff_compactSpace.mp (isCompact_closedBall _ _)
  have : LocallyPathConnectedSpace B :=
    (convex_closedBall (0 : E) R).locallyPathConnectedSpace
  let sign : Bool → ℝ := fun b ↦ if b then 1 else -1
  let q : B × Bool → double K R := fun z ↦ ⟨(z.1.val, sign z.2 * infDist z.1.val K),
    z.1.property, by
      rw [abs_mul, abs_of_nonneg infDist_nonneg]
      simp [sign, apply_ite abs]⟩
  have hq : Continuous q := by
    have hs : Continuous sign := continuous_of_discreteTopology
    exact (continuous_subtypeVal.comp continuous_fst |>.prodMk
      ((hs.comp continuous_snd).mul
        ((continuous_infDist_pt K).comp (continuous_subtypeVal.comp continuous_fst)))).subtype_mk _
  have hsur : Function.Surjective q := by
    rintro ⟨⟨x, t⟩, hx, ht⟩
    change |t| = infDist x K at ht
    by_cases h : 0 ≤ t
    · refine ⟨(⟨x, hx⟩, true), Subtype.ext ?_⟩
      simp [q, sign, ← ht, abs_of_nonneg h]
    · refine ⟨(⟨x, hx⟩, false), Subtype.ext ?_⟩
      simp [q, sign, ← ht, abs_of_neg (lt_of_not_ge h)]
  have : LocallyConnectedSpace B := inferInstance
  exact ⟨hsur.compactSpace hq,
    (hq.isClosedMap.isQuotientMap hq hsur).isCoinducing.locallyConnectedSpace⟩

private def signed (t d : ℝ) : ℝ := if 0 ≤ t then d else -d

private theorem abs_signed (t : ℝ) {d : ℝ} (hd : 0 ≤ d) : |signed t d| = d := by
  unfold signed
  split <;> simp [abs_of_nonneg hd]

private theorem signed_self {t d : ℝ} (ht : |t| = d) : signed t d = t := by
  rw [← ht, signed]
  split
  · exact abs_of_nonneg ‹_›
  · rw [abs_of_neg (lt_of_not_ge ‹_›), neg_neg]

private theorem continuous_signed {X : Type} [TopologicalSpace X] {t d : X → ℝ}
    (ht : Continuous t) (hd : Continuous d) (h : ∀ x, t x = 0 → d x = 0) :
    Continuous fun x ↦ signed (t x) (d x) :=
  Continuous.if_le hd hd.neg continuous_const ht fun x hx ↦ by simp [h x hx.symm]

private theorem seam (hK : IsClosed K) (hn : K.Nonempty)
    (x : double K R) (hx : x.val.2 = 0) : x.val.1 ∈ K := by
  rw [hK.mem_iff_infDist_zero hn, ← x.property.2, hx, abs_zero]

private theorem clamp (hr : 0 < R) :
    ∃ r : E → E, Continuous r ∧ (∀ x, r x ∈ closedBall 0 R) ∧
      ∀ x ∈ closedBall 0 R, r x = x := by
  have hpos : ∀ x : E, 0 < max R ‖x‖ := fun _ ↦ hr.trans_le (le_max_left _ _)
  refine ⟨fun x ↦ (R / max R ‖x‖) • x,
    (continuous_const.div (continuous_const.max continuous_id.norm)
      (fun x ↦ (hpos x).ne')).smul continuous_id, fun x ↦ ?_, fun x hx ↦ ?_⟩
  · rw [mem_closedBall, dist_zero_right, norm_smul, Real.norm_eq_abs,
      abs_of_pos (div_pos hr (hpos x))]
    exact (mul_le_mul_of_nonneg_left (le_max_right _ _) (div_pos hr (hpos x)).le).trans
      (div_mul_cancel₀ _ (hpos x).ne').le
  · rw [mem_closedBall, dist_zero_right] at hx
    dsimp only
    rw [max_eq_left hx, div_self hr.ne', one_smul]

private theorem swap (hK : IsClosed K) (hn : K.Nonempty) (hr : 0 < R)
    (hB : K ⊆ closedBall 0 R) (hf : ¬ FixedPointProperty K) :
    ¬ FixedPointProperty (double K R) := by
  obtain ⟨f, hfc, hne⟩ : ∃ f : K → K, Continuous f ∧ ∀ x, f x ≠ x := by
    by_contra! h
    exact hf ⟨h⟩
  let f' : C(K, E) := ⟨fun x ↦ (f x).val, continuous_subtypeVal.comp hfc⟩
  obtain ⟨g, hg⟩ := f'.exists_extension' hK.isClosedEmbedding_subtypeVal
  obtain ⟨r, hrc, hrB, hrid⟩ := clamp hr
  let F : double K R → E := fun x ↦ r (g x.val.1)
  have hF : Continuous F := hrc.comp (g.continuous.comp (continuous_fst.comp continuous_subtypeVal))
  have heq (x : double K R) (hx : x.val.1 ∈ K) : F x = (f ⟨x.val.1, hx⟩).val := by
    unfold F
    have := congrFun hg ⟨x.val.1, hx⟩
    change g x.val.1 = (f ⟨x.val.1, hx⟩).val at this
    rw [this, hrid _ (hB (f _).property)]
  let G : double K R → double K R := fun x ↦
    ⟨(F x, -signed x.val.2 (infDist (F x) K)),
      hrB _, by rw [abs_neg, abs_signed _ infDist_nonneg]⟩
  have hG : Continuous G := by
    refine (hF.prodMk (continuous_signed (continuous_snd.comp continuous_subtypeVal)
      ((continuous_infDist_pt K).comp hF) ?_).neg).subtype_mk _
    intro x hx
    change infDist (F x) K = 0
    rw [heq x (seam hK hn x hx)]
    exact infDist_zero_of_mem (f _).property
  intro hp
  obtain ⟨x, hx⟩ := hp.out G hG
  have hx₁ : F x = x.val.1 := congrArg (fun y ↦ y.val.1) hx
  have hx₂ : -signed x.val.2 (infDist (F x) K) = x.val.2 :=
    congrArg (fun y ↦ y.val.2) hx
  rw [hx₁, signed_self x.property.2] at hx₂
  have hxK := seam hK hn x (by linarith)
  rw [heq x hxK] at hx₁
  exact hne ⟨_, hxK⟩ (Subtype.ext hx₁)

/-- Extend the homotopy on K, correcting the two endpoint errors by linear interpolation
before retracting into the ball. -/
private theorem extend_contraction (hK : IsClosed K) (hc : ContractibleSpace K)
    (hr : 0 < R) (hB : K ⊆ closedBall 0 R) :
    ∃ (p : K) (H : I × E → E), Continuous H ∧
      (∀ z, H z ∈ closedBall 0 R) ∧ (∀ t x, x ∈ K → H (t, x) ∈ K) ∧
      (∀ x ∈ closedBall 0 R, H (0, x) = x) ∧ ∀ x, H (1, x) = p.val := by
  obtain ⟨p, ⟨G⟩⟩ := id_nullhomotopic K
  let g : C(I × K, E) := ⟨fun z ↦ (G z).val, continuous_subtypeVal.comp G.continuous⟩
  obtain ⟨F, hF⟩ := g.exists_extension'
    ((IsClosedEmbedding.id (X := I)).prodMap hK.isClosedEmbedding_subtypeVal)
  have heq (t : I) (x : K) : F (t, x.val) = (G (t, x)).val := congrFun hF (t, x)
  obtain ⟨r, hrc, hrB, hrid⟩ := clamp hr
  let H : I × E → E := fun z ↦ r (F z +
    (1 - z.1.val) • (z.2 - F (0, z.2)) + z.1.val • (p.val - F (1, z.2)))
  refine ⟨p, H, hrc.comp (by fun_prop), fun _ ↦ hrB _, ?_, ?_, ?_⟩
  · intro t x hx
    let y : K := ⟨x, hx⟩
    change H (t, y.val) ∈ K
    have h0 : F (0, y.val) = y.val := (heq 0 y).trans (congrArg Subtype.val (G.apply_zero y))
    have h1 : F (1, y.val) = p.val := (heq 1 y).trans (congrArg Subtype.val (G.apply_one y))
    simp only [H, h0, h1, sub_self, smul_zero, add_zero, heq t y]
    rw [hrid _ (hB (G _).property)]
    exact (G _).property
  · intro x hx
    simp only [H, Set.Icc.coe_zero, sub_zero, one_smul, zero_smul, add_zero,
      add_sub_cancel, hrid x hx]
  · intro x
    simp only [H, Set.Icc.coe_one, sub_self, one_smul, zero_smul, add_zero,
      add_sub_cancel, hrid p.val (hB p.property)]

private theorem contract (hK : IsClosed K) (hc : ContractibleSpace K)
    (hr : 0 < R) (hB : K ⊆ closedBall 0 R) : ContractibleSpace (double K R) := by
  obtain ⟨p, H, hH, hHB, hHK, h0, h1⟩ := extend_contraction hK hc hr hB
  let F : I × double K R → E := fun z ↦ H (z.1, z.2.val.1)
  have hF : Continuous F :=
    hH.comp (continuous_fst.prodMk
      (continuous_fst.comp (continuous_subtypeVal.comp continuous_snd)))
  let G : I × double K R → double K R := fun z ↦
    ⟨(F z, signed z.2.val.2 (infDist (F z) K)), hHB _, abs_signed _ infDist_nonneg⟩
  have hG : Continuous G := by
    refine (hF.prodMk (continuous_signed
      (continuous_snd.comp (continuous_subtypeVal.comp continuous_snd))
      ((continuous_infDist_pt K).comp hF) ?_)).subtype_mk _
    intro z hz
    exact infDist_zero_of_mem (hHK _ _ (seam hK ⟨p, p.property⟩ z.2 hz))
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨⟨(p.val, 0), hB p.property, by rw [abs_zero, infDist_zero_of_mem p.property]⟩,
    ⟨⟨⟨G, hG⟩, fun x ↦ Subtype.ext ?_, fun x ↦ Subtype.ext ?_⟩⟩⟩
  · simp only [G, F, h0 _ x.property.1, signed_self x.property.2, Prod.mk.eta,
      ContinuousMap.id_apply]
  · simp [G, F, h1, infDist_zero_of_mem p.property, signed]

/-- A compact contractible subspace of three-space without the fixed-point property
gives a locally connected example in four-space. -/
public theorem of_compactum {S : Set (ℝ × ℝ × ℝ)} (hs : CompactSpace S)
    (hc : ContractibleSpace S) (hf : ¬ FixedPointProperty S) :
    FrontierMined.PolishObstructionRowMUA11598 := by
  have hsc := isCompact_iff_compactSpace.mpr hs
  obtain ⟨R, hr, hB⟩ := hsc.isBounded.subset_closedBall_lt 0 0
  obtain ⟨hp, hl⟩ := properties S R
  obtain ⟨p, _⟩ := id_nullhomotopic S
  exact ⟨double S R, inferInstance, inferInstance, inferInstance, hp,
    contract hsc.isClosed hc hr hB, swap hsc.isClosed ⟨p, p.property⟩ hr hB hf, hl⟩

end TopologyByExample.OpenProblems.Resolved.DoubledBall
