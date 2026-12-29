/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Weak normality of second countable rational actions

The orbit space for diagonal translation on ℝ × X is regular and
second countable. Use Urysohn separation there, then take an envelope
over the real coordinate to obtain a function with uniform Lipschitz
control along orbits.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.RationalAction

open Opit2Ch38To55 TopologicalSpace

variable {G X : Type} [Group G] [TopologicalSpace G] [TopologicalSpace X]
variable {a : G → X → X} (ha : IsGAction a)

include ha in
private def orbits : Setoid X where
  r x y := ∃ g, a g x = y
  iseqv := by
    refine ⟨fun x ↦ ⟨1, ha.2.1 x⟩, ?_, ?_⟩
    · rintro x _ ⟨g, rfl⟩
      exact ⟨g⁻¹, by rw [← ha.2.2, inv_mul_cancel, ha.2.1]⟩
    · rintro x _ _ ⟨g, rfl⟩ ⟨h, rfl⟩
      exact ⟨h * g, ha.2.2 _ _ _⟩

private abbrev proj : X → Quotient (orbits ha) := Quotient.mk (orbits ha)

private lemma qp : IsQuotientMap (proj ha) := isQuotientMap_quotient_mk'

include ha in
private lemma inv_act (x : X) (g : G) : a g⁻¹ (a g x) = x := by
  rw [← ha.2.2, inv_mul_cancel, ha.2.1]

private lemma mem_sat (V : Set X) (x : X) :
    x ∈ proj ha ⁻¹' (proj ha '' V) ↔ ∃ g, a g⁻¹ x ∈ V := by
  constructor
  · rintro ⟨v, hv, he⟩
    obtain ⟨g, rfl⟩ := Quotient.exact he
    exact ⟨g, by rwa [inv_act ha]⟩
  rintro ⟨g, hg⟩
  exact ⟨a g⁻¹ x, hg, Quotient.sound (s := orbits ha)
    ⟨g, by simpa using inv_act ha x g⁻¹⟩⟩

include ha in
private lemma c_act (g : G) : Continuous (a g) :=
  ha.1.comp (continuous_const.prodMk continuous_id)

private lemma op : IsOpenMap (proj ha) := by
  intro V hv
  apply (qp ha).isOpen_preimage.mp
  rw [show proj ha ⁻¹' (proj ha '' V) = ⋃ g : G, (a g⁻¹) ⁻¹' V from
    Set.ext fun x ↦ by rw [mem_sat ha _ _, mem_iUnion]; rfl]
  exact isOpen_iUnion fun g ↦ hv.preimage (c_act ha g⁻¹)

variable (e : G ≃ₜ ℚ) (hm : ∀ g h, e (g * h) = e g + e h)

include hm in
private lemma zero : e 1 = 0 := by simpa using hm 1 1

include hm in
private lemma neg (g : G) : e g⁻¹ = -e g := by
  apply eq_neg_of_add_eq_zero_left
  rw [← hm, inv_mul_cancel, zero e hm]

include hm in
private lemma cover {W : Set G} (hw : W ∈ 𝓝 (1 : G)) (r s : ℝ) :
    ∃ F : Set G, F.Finite ∧ ∀ g : G, (e g : ℝ) ∈ Icc r s → ∃ h ∈ F, h⁻¹ * g ∈ W := by
  rw [(Rat.isEmbedding_coe_real.comp e.isEmbedding).isInducing.nhds_eq_comap] at hw
  obtain ⟨U, hu, h⟩ := mem_comap.mp hw
  simp only [comp_apply, zero e hm, Rat.cast_zero] at hu
  obtain ⟨δ, hd, hs⟩ := Metric.mem_nhds_iff.mp hu
  have hc : Icc r s ⊆ ⋃ g : G, Metric.ball (e g : ℝ) δ := by
    intro x _
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn (show x - δ < x + δ by linarith)
    refine mem_iUnion.mpr ⟨e.symm q, ?_⟩
    rw [e.apply_symm_apply, Metric.mem_ball, Real.dist_eq, abs_lt]
    constructor <;> linarith
  obtain ⟨F, hf⟩ := isCompact_Icc.elim_finite_subcover _ (fun _ ↦ Metric.isOpen_ball) hc
  refine ⟨F, F.finite_toSet, fun g hg ↦ ?_⟩
  obtain ⟨k, hk, h'⟩ := mem_iUnion₂.mp (hf hg)
  refine ⟨k, hk, h (hs ?_)⟩
  simpa only [comp_apply, hm, neg e hm, Rat.cast_add, Rat.cast_neg, Metric.mem_ball,
    Real.dist_eq, sub_eq_neg_add, neg_zero, zero_add] using h'

include hm in
private lemma regular [RegularSpace X] (p : X → ℝ) (hp : Continuous p)
    (hs : ∀ g x, p (a g x) = p x + e g) : RegularSpace (Quotient (orbits ha)) := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro q O ho
  obtain ⟨x, rfl⟩ := (qp ha).surjective q
  obtain ⟨U, hu, hc, hU⟩ := exists_mem_nhds_isClosed_subset
    ((qp ha).continuous.continuousAt.preimage_mem_nhds ho)
  have h : {z : G × X | a z.1 z.2 ∈ U} ∈ 𝓝 (1, x) :=
    ha.1.continuousAt.preimage_mem_nhds (by simpa only [ha.2.1] using hu)
  obtain ⟨W, hw, V, hv, hWV⟩ := mem_nhds_prod_iff.mp h
  let T := V ∩ p ⁻¹' Ioo (p x - 1) (p x + 1)
  have ht : T ∈ 𝓝 x :=
    inter_mem hv (hp.continuousAt.preimage_mem_nhds (Ioo_mem_nhds (by linarith) (by linarith)))
  refine ⟨closure (proj ha '' T), mem_of_superset ((op ha).image_mem_nhds ht)
    subset_closure, isClosed_closure, ?_⟩
  intro q hq
  obtain ⟨y, rfl⟩ := (qp ha).surjective q
  have hy : y ∈ closure (proj ha ⁻¹' (proj ha '' T)) := by
    rwa [← (op ha).preimage_closure_eq_closure_preimage (qp ha).continuous]
  let B := p ⁻¹' Ioo (p y - 1) (p y + 1)
  have hB : y ∈ B := ⟨by linarith, by linarith⟩
  have h' := (isOpen_Ioo.preimage hp).inter_closure (show y ∈ B ∩ _ from ⟨hB, hy⟩)
  obtain ⟨F, hf, hh⟩ := cover e hm hw (p y - p x - 2) (p y - p x + 2)
  have hb : B ∩ (proj ha ⁻¹' (proj ha '' T)) ⊆ ⋃ g ∈ F, (a g⁻¹) ⁻¹' U := by
    rintro z ⟨⟨hz₁, hz₂⟩, hz⟩
    obtain ⟨g, hg, hg₁, hg₂⟩ := (mem_sat ha _ _).mp hz
    rw [hs, neg e hm, Rat.cast_neg] at hg₁ hg₂
    obtain ⟨k, hk, hk'⟩ := hh g ⟨by linarith, by linarith⟩
    refine mem_iUnion₂.mpr ⟨k, hk, ?_⟩
    have hwv := hWV (show (k⁻¹ * g, a g⁻¹ z) ∈ W ×ˢ V from ⟨hk', hg⟩)
    simpa only [mem_ofPred_eq, mem_preimage, ← ha.2.2, mul_inv_cancel_right] using hwv
  obtain ⟨k, -, hk⟩ := mem_iUnion₂.mp
    (closure_minimal hb (hf.isClosed_biUnion fun g _ ↦ hc.preimage (c_act ha _)) h')
  have heq : proj ha (a k⁻¹ y) = proj ha y :=
    Quotient.sound (s := orbits ha) ⟨k, by simpa using inv_act ha y k⁻¹⟩
  exact heq ▸ (show proj ha (a k⁻¹ y) ∈ O from hU hk)

private lemma closed (A : Set X) (hc : IsClosed A) (hinv : ∀ g, ∀ x ∈ A, a g x ∈ A) :
    IsClosed (proj ha '' A) := by
  apply (qp ha).isClosed_preimage.mp
  rwa [show proj ha ⁻¹' (proj ha '' A) = A from by
    refine Subset.antisymm ?_ (subset_preimage_image _ _)
    rintro x ⟨v, hv, he⟩
    obtain ⟨g, rfl⟩ := Quotient.exact he
    exact hinv g _ hv]

include hm ha in
private lemma sep [RegularSpace X] [SecondCountableTopology X]
    (A B : Set X) (hc : IsClosed A) (hd : IsClosed B)
    (hA : ∀ g, ∀ x ∈ A, a g x ∈ A) (hB : ∀ g, ∀ x ∈ B, a g x ∈ B) (hs : Disjoint A B) :
    ∃ f : ℝ × X → ℝ, Continuous f ∧ (∀ z, f z ∈ Icc 0 1) ∧
      (∀ g t x, f (t + e g, a g x) = f (t, x)) ∧
      (∀ t, ∀ x ∈ A, f (t, x) = 0) ∧ (∀ t, ∀ x ∈ B, f (t, x) = 1) := by
  let b (g : G) (z : ℝ × X) := (z.1 + (e g : ℝ), a g z.2)
  have hb : IsGAction b := by
    refine ⟨(continuous_snd.fst.add
      ((Rat.isEmbedding_coe_real.continuous.comp e.continuous).comp continuous_fst)).prodMk
      (ha.1.comp (continuous_fst.prodMk continuous_snd.snd)), ?_, ?_⟩
    · intro z
      simp [b, zero e hm, ha.2.1]
    rintro g k ⟨t, x⟩
    simp only [b, hm, Rat.cast_add, ha.2.2, Prod.mk.injEq, and_true]
    ring
  have : RegularSpace (Quotient (orbits hb)) := regular hb e hm Prod.fst continuous_fst
    (fun _ _ ↦ rfl)
  have hc' := closed hb (Prod.snd ⁻¹' A) (hc.preimage continuous_snd)
    (fun g z hz ↦ hA g z.2 hz)
  have hd' := closed hb (Prod.snd ⁻¹' B) (hd.preimage continuous_snd)
    (fun g z hz ↦ hB g z.2 hz)
  obtain ⟨f, hz, ho, hu⟩ := exists_continuous_zero_one_of_isClosed hc' hd' (by
    rw [Set.disjoint_left]
    rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, he⟩
    obtain ⟨g, rfl⟩ := Quotient.exact he
    exact Set.disjoint_left.mp hs hv (hB g _ hw))
  refine ⟨f ∘ proj hb, f.continuous.comp (qp hb).continuous, fun z ↦ hu _,
    fun g t x ↦ ?_, fun t x hx ↦ hz (mem_image_of_mem _ hx),
    fun t x hx ↦ ho (mem_image_of_mem _ hx)⟩
  apply Eq.symm
  apply congrArg f
  exact Quotient.sound (s := orbits hb) ⟨g, rfl⟩

private lemma envelope {f : ℝ × X → ℝ} (hf : Continuous f) (hu : ∀ z, f z ∈ Icc 0 1) :
    ∃ u : X → ℝ, Continuous u ∧ (∀ t x, f (t, x) - |t| ≤ u x) ∧
      ∀ x, ∃ t, f (t, x) - |t| = u x := by
  let K := Icc (-1 : ℝ) 1
  let H (x : X) (t : ℝ) := f (t, x) - |t|
  have hc : Continuous (uncurry H) :=
    (hf.comp continuous_swap).sub continuous_snd.abs
  have hk : ∀ x, IsCompact (H x '' K) := fun x ↦ isCompact_Icc.image
    ((hf.comp (continuous_id.prodMk continuous_const)).sub continuous_id.abs)
  have hz : (0 : ℝ) ∈ K := ⟨by norm_num, by norm_num⟩
  refine ⟨fun x ↦ sSup (H x '' K), isCompact_Icc.continuous_sSup (f := H) hc, ?_,
    fun x ↦ ?_⟩
  case refine_2 =>
    obtain ⟨t, -, ht⟩ := (hk x).sSup_mem ⟨_, mem_image_of_mem _ hz⟩
    exact ⟨t, ht⟩
  intro t x
  by_cases h : t ∈ K
  · exact le_csSup (hk x).bddAbove (mem_image_of_mem _ h)
  have h₁ : 1 ≤ |t| := le_of_not_ge (fun h' ↦ h (abs_le.mp h'))
  apply le_trans _ (le_csSup (hk x).bddAbove (mem_image_of_mem _ hz))
  simp only [H, abs_zero, sub_zero]
  linarith [(hu (t, x)).2, (hu (0, x)).1]

include hm ha in
private lemma invariant_separator [RegularSpace X] [SecondCountableTopology X]
    (A B : Set X) (hc : IsClosed A) (hd : IsClosed B)
    (hA : ∀ g, ∀ x ∈ A, a g x ∈ A) (hB : ∀ g, ∀ x ∈ B, a g x ∈ B) (hs : Disjoint A B) :
    ∃ u : X → ℝ, IsRUCGFunc a u ∧ (∀ x ∈ A, u x = 0) ∧ (∀ x ∈ B, u x = 1) := by
  obtain ⟨f, hf, hu, he, h₀, h₁⟩ := sep ha e hm A B hc hd hA hB hs
  obtain ⟨u, hcont, hb, hmax⟩ := envelope hf hu
  have hl (x : X) : f (0, x) ≤ u x := by simpa using hb 0 x
  have hm' (g : G) (x : X) : u x - u (a g x) ≤ |(e g : ℝ)| := by
    obtain ⟨t, ht⟩ := hmax x
    have h := hb (t + e g) (a g x)
    rw [he] at h
    linarith [abs_add_le t (e g : ℝ)]
  refine ⟨u, ⟨hcont, ⟨1, fun x ↦ ?_⟩, fun ε hε ↦ ?_⟩, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨t, ht⟩ := hmax x
    rw [abs_of_nonneg ((hu (0, x)).1.trans (hl x))]
    linarith [(hu (t, x)).2, abs_nonneg t]
  · refine ⟨{g | |(e g : ℝ)| < ε}, isOpen_lt
      (Rat.isEmbedding_coe_real.continuous.comp e.continuous).abs continuous_const,
      by simpa [zero e hm] using hε, fun g hg x ↦ ?_⟩
    refine lt_of_le_of_lt (abs_sub_le_iff.mpr ⟨?_, hm' g x⟩) hg
    simpa only [inv_act ha, neg e hm, Rat.cast_neg, abs_neg] using hm' g⁻¹ (a g x)
  · obtain ⟨t, ht⟩ := hmax x
    linarith [hl x, h₀ 0 x hx, h₀ t x hx, abs_nonneg t]
  obtain ⟨t, ht⟩ := hmax x
  linarith [hl x, h₁ 0 x hx, h₁ t x hx, abs_nonneg t]

/-- Closed disjoint invariant subsets of a second countable Tychonoff
rational space admit a uniformly continuous separator along the orbits. -/
public theorem op3273 : MegrelishviliSecondCountableRatSpaceWeaklyQNormal := by
  rintro G _ _ _ ⟨e, hm⟩ X _ a _ _ ha
  refine ⟨ha, ?_⟩
  rintro A B hc hd hA hB ⟨U, -, h, hs⟩
  apply invariant_separator ha e hm A B hc hd hA hB
  exact Set.disjoint_left.mpr fun x hx hy ↦ Set.disjoint_left.mp hs
    (show ∃ g ∈ U, ∃ z ∈ A, a g z = x from ⟨1, h, x, hx, ha.2.1 x⟩)
    ⟨1, h, x, hy, ha.2.1 x⟩

assert_standard_axioms op3273

end TopologyByExample.OpenProblems.Resolved.RationalAction
