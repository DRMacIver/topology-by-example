/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointChart
import TopologyByExample.Theorems.FixedPointJointChart
import TopologyByExample.Theorems.FixedPointCollar
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Concentrating fixed points in a connected open part of a chart

Suppose a self-map takes a connected open region into a coordinate chart
containing that region. A compact set of fixed points in this region can be
concentrated near any chosen point there. Use small chart balls with a common
centre and apply the half-ball construction to the displacement in the original
chart. This works even for maps with large displacement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex

variable {X : Type} [TopologicalSpace X] {m : ℕ}

local notation "V" => Fin m → ℝ

/-- Express a continuous map with values in a chart in its coordinates. -/
theorem in_chart {e : V → X} (he : IsOpenEmbedding e)
    {Y : Type} [TopologicalSpace Y] {f : Y → X} (hf : Continuous f)
    (h : ∀ x, f x ∈ range e) :
    ∃ g : C(Y, V), ∀ x, f x = e (g x) := by
  choose g hg using h
  have hc : Continuous g := he.isEmbedding.continuous_iff.mpr
    ((funext hg : e ∘ g = f).symm ▸ hf)
  exact ⟨⟨g, hc⟩, fun x ↦ (hg x).symm⟩

/-- The open subspace of a chart has charts centred at each of its points. -/
theorem subcharts {e : V → X} (he : IsOpenEmbedding e)
    {W : Set X} (ho : IsOpen W) (hW : W ⊆ range e) (z : W) :
    ∃ a : V → W, IsOpenEmbedding a ∧ a 0 = z := by
  obtain ⟨y, hy⟩ := hW z.property
  have hw : e ⁻¹' W ∈ 𝓝 y :=
    (ho.preimage he.continuous).mem_nhds (show e y ∈ W from hy ▸ z.property)
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp hw
  let b := OpenPartialHomeomorph.univBall y r
  have hb : b.source = univ := OpenPartialHomeomorph.univBall_source _ _
  have hp (x : V) : e (b x) ∈ W := by
    apply hs
    rw [← OpenPartialHomeomorph.univBall_target y hr]
    exact b.map_source (hb.symm ▸ mem_univ _)
  refine ⟨fun x ↦ ⟨e (b x), hp x⟩, ho.isOpenEmbedding_subtypeVal.of_comp _
    (he.comp (b.isOpenEmbedding hb)), Subtype.ext ?_⟩
  change e (b 0) = z.val
  rw [show b 0 = y from OpenPartialHomeomorph.univBall_apply_zero _ _, hy]

variable [T2Space X] [NormalSpace X] [NeZero m]

private theorem concentrate_step {e a : V → X} (he : IsOpenEmbedding e)
    {W : Set X} (hW : W ⊆ range e) (ha : IsOpenEmbedding a) (hs : range a ⊆ W)
    (f : C(X, X)) (hf : MapsTo f W (range e))
    {K : Set V} (hk : IsCompact K) (hm : ∀ x ∈ K, f (a x) ≠ a x) :
    ∃ g : C(X, X), MapsTo g W (range e) ∧
      (∀ y ∉ a '' ball 0 1, g y = f y) ∧
      ∀ x, ‖x‖ ≤ 1 → x ≠ 0 → x ∈ K ∨ ‖x‖ ≤ 1 / 2 → g (a x) ≠ a x := by
  obtain ⟨A, hA⟩ := in_chart he ha.continuous fun x ↦ hW (hs (mem_range_self x))
  obtain ⟨B, hB⟩ := in_chart he (f.continuous.comp ha.continuous)
    fun x ↦ hf (hs (mem_range_self x))
  let F : C(V, V) := ⟨fun x ↦ B x - A x + x, by fun_prop⟩
  have hF (x : V) : F x - x = B x - A x := add_sub_cancel_right _ _
  have hn (x : V) (hx : x ∈ K) : F x ≠ x := by
    intro h
    have h' := hF x
    rw [h, sub_self] at h'
    exact hm x hx ((hB x).trans (by rw [sub_eq_zero.mp h'.symm, ← hA]))
  obtain ⟨C, hC⟩ := (isCompact_closedBall (0 : V) 1).exists_bound_of_continuousOn
    (F.continuous.sub continuous_id).continuousOn
  have hc : 0 ≤ C :=
    (norm_nonneg _).trans (hC 0 (mem_closedBall_self zero_le_one))
  obtain ⟨G, hG, -, hG'⟩ := move_half_ball hk F hn (ε := 2 * C + 1)
    (by positivity) (fun x hx ↦ (hC x (mem_closedBall_zero_iff.mpr hx)).trans_lt (by linarith))
  let H : C(Unit × V, X) :=
    ⟨fun p ↦ e (G p.2 - p.2 + A p.2), he.continuous.comp (by fun_prop)⟩
  have hb (z : Unit) (x : V) (hx : ‖x‖ = 1) :
      H (z, x) = (f.comp .snd) (z, a x) := by
    change e (G x - x + A x) = (f ∘ a) x
    rw [hG _ hx, hF, sub_add_cancel, hB]
  obtain ⟨p, hp, hq⟩ := paste ha (f.comp .snd) H hb
  let g : C(X, X) := ⟨fun y ↦ p ((), y), p.continuous.comp (continuous_const.prodMk continuous_id)⟩
  refine ⟨g, ?_, hq (), ?_⟩
  · intro y hy
    by_cases h : y ∈ a '' ball 0 1
    · obtain ⟨x, hx, rfl⟩ := h
      exact ⟨_, (hp () x (mem_ball_zero_iff.mp hx).le).symm⟩
    exact (hq () y h).symm ▸ hf hy
  · intro x hx hx' hx'' heq
    have h : e (G x - x + A x) = e (A x) := (hp () x hx).symm.trans (heq.trans (hA x))
    exact hG' _ hx hx' hx'' (sub_eq_zero.mp
      (add_right_cancel ((he.injective h).trans (zero_add _).symm)))

/-- Concentrate the fixed points in an open part of a chart near any prescribed
point. The replacement agrees with the map near each point outside the region. -/
theorem concentrate {e : V → X} (he : IsOpenEmbedding e)
    {W U : Set X} (ho : IsOpen W) (hc : IsConnected W) (hW : W ⊆ range e)
    (hu : IsOpen U) (hz : (W ∩ U).Nonempty)
    (f : C(X, X)) (hf : MapsTo f W (range e))
    (hk : IsCompact {x | x ∈ W ∧ f x = x}) :
    ∃ g : C(X, X), MapsTo g W (range e) ∧
      (∀ y ∉ W, g =ᶠ[𝓝 y] f) ∧ ∀ y ∈ W, g y = y → y ∈ U := by
  classical
  obtain ⟨z, hzw, hzu⟩ := hz
  have : ConnectedSpace W := isConnected_iff_connectedSpace.mp hc
  choose b hb hb₀ hb' using joint_chart NeZero.one_le (subcharts he ho hW) ⟨z, hzw⟩
  let a (i : W) : V → X := Subtype.val ∘ b i
  have ha (i : W) : IsOpenEmbedding (a i) :=
    ho.isOpenEmbedding_subtypeVal.comp (hb i)
  have hs (i : W) : range (a i) ⊆ W := by
    rintro _ ⟨x, rfl⟩
    exact (b i x).property
  have ha₀ (i : W) : a i 0 = z := congrArg Subtype.val (hb₀ i)
  let P (i : W) := a i '' ball 0 (1 / 2)
  have hp (i : W) : IsOpen (P i) := (ha i).isOpenMap _ isOpen_ball
  obtain ⟨s, hs'⟩ := hk.elim_finite_subcover P hp (by
    intro y hy
    obtain ⟨x, hx, heq⟩ := hb' ⟨y, hy.1⟩
    exact mem_iUnion.mpr ⟨⟨y, hy.1⟩, x, hx, congrArg Subtype.val heq⟩)
  suffices aux : ∀ (t : Finset W) (g : C(X, X)), MapsTo g W (range e) →
      (∀ y ∉ W, g =ᶠ[𝓝 y] f) →
      (∀ y ∈ W, g y = y → y ∈ U ∪ ⋃ i ∈ t, P i) →
      ∃ g : C(X, X), MapsTo g W (range e) ∧
        (∀ y ∉ W, g =ᶠ[𝓝 y] f) ∧ ∀ y ∈ W, g y = y → y ∈ U by
    exact aux s f hf (fun _ _ ↦ .rfl) fun y hy h ↦ Or.inr (hs' ⟨hy, h⟩)
  intro t
  induction t using Finset.induction_on with
  | empty =>
    intro g hg hgf hfix
    simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, union_empty] at hfix
    exact ⟨g, hg, hgf, hfix⟩
  | @insert i t _ ih =>
    intro g hg hgf hfix
    let Q := U ∪ ⋃ j ∈ t, P j
    have hq : IsOpen Q := hu.union (isOpen_biUnion fun j _ ↦ hp j)
    have hfix' (y : X) (hy : y ∈ W) (h : g y = y) : y ∈ P i ∪ Q := by
      have hm := hfix y hy h
      rw [Finset.set_biUnion_insert, ← union_assoc, union_comm U, union_assoc] at hm
      exact hm
    let K := closedBall (0 : V) 1 ∩ (a i ⁻¹' (P i ∪ Q))ᶜ
    have hK : IsCompact K := (isCompact_closedBall _ _).inter_right
      (((hp i).union hq).preimage (ha i).continuous).isClosed_compl
    obtain ⟨g', hg', hh, hm⟩ := concentrate_step he hW (ha i) (hs i) g hg hK
      fun x hx h ↦ hx.2 (hfix' _ (hs i (mem_range_self x)) h)
    refine ih g' hg' ?_ ?_
    · intro y hy
      apply EventuallyEq.trans _ (hgf y hy)
      have hcl := ((isCompact_closedBall (0 : V) 1).image (ha i).continuous).isClosed
      have hny : y ∉ a i '' closedBall 0 1 := fun h ↦ hy (hs i (image_subset_range _ _ h))
      filter_upwards [hcl.isOpen_compl.mem_nhds hny] with x hx
      exact hh x (fun h ↦ hx (image_mono ball_subset_closedBall h))
    · intro y hy h
      by_contra hn
      by_cases h' : y ∈ a i '' ball 0 1
      · obtain ⟨x, hx, rfl⟩ := h'
        have hx' : x ≠ 0 := by
          rintro rfl
          exact hn (Or.inl ((ha₀ i).symm ▸ hzu))
        apply hm x (mem_ball_zero_iff.mp hx).le hx' _ h
        by_cases hp' : a i x ∈ P i
        · exact Or.inr (mem_ball_zero_iff.mp ((ha i).injective.mem_set_image.mp hp')).le
        exact Or.inl ⟨ball_subset_closedBall hx, fun h ↦ h.elim hp' hn⟩
      exact h' (image_mono (ball_subset_ball (by norm_num : (1 : ℝ) / 2 ≤ 1))
        ((hfix' _ hy ((hh _ h').symm.trans h)).resolve_right hn))

assert_standard_axioms concentrate

end TopologyByExample.FixedPointIndex
