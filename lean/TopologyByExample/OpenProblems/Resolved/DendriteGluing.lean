/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.TinyBundle052
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Analysis.Complex.Circle
import Mathlib.Topology.Metrizable.Basic

/-!
# Attaching a sequence of continua to a space

Let `B` be a space with points `x i` and let `K i` be countably many spaces with points `t i`. We
attach every `K i` to `B` by identifying `t i` with `x i`. The result `Glued x t` is described as a
subspace of the product of `B` and all `K i`, so that it is compact and metrizable if the given
spaces are, and the spaces `K i` automatically form a null sequence. We show that it is locally
connected (`locallyConnectedSpace_glued`) and contains no simple closed curve
(`noSimpleClosedCurve_glued`) if this holds for the pieces, and that maps on the pieces with small
images can be combined to a continuous map (`continuous_glue`). The proof that a circle
without a point is connected is taken from the module `FrontierMinedPolishPart02`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.DendriteWedge

variable {ι B Y : Type*} {K : ι → Type*} (x : ι → B) (t : ∀ i, K i)

/-- The points of the attached space, as a subset of a product. -/
@[expose] public def gluedSet : Set (B × ∀ i, K i) :=
  {w | ∀ i, w.2 i = t i ∨ (w.1 = x i ∧ ∀ j, j ≠ i → w.2 j = t j)}

/-- The space `B` with all `K i` attached. -/
public abbrev Glued : Type _ := gluedSet x t

/-- The points of `B` in the attached space. -/
@[expose] public def base (b : B) : Glued x t := ⟨(b, t), fun _ ↦ Or.inl rfl⟩

open Classical in
/-- The points of `K i` in the attached space. -/
@[expose] public noncomputable def arm (i : ι) (y : K i) : Glued x t :=
  ⟨(x i, Function.update t i y), fun j ↦ by
    rcases eq_or_ne j i with rfl | h
    · exact Or.inr ⟨rfl, fun k hk ↦ Function.update_of_ne hk _ _⟩
    · exact Or.inl (Function.update_of_ne h _ _)⟩

@[simp]
public theorem base_fst (b : B) : (base x t b).val.1 = b := rfl

@[simp]
public theorem base_snd (b : B) (i : ι) : (base x t b).val.2 i = t i := rfl

@[simp]
public theorem arm_fst (i : ι) (y : K i) : (arm x t i y).val.1 = x i := rfl

@[simp]
public theorem arm_snd_self (i : ι) (y : K i) : (arm x t i y).val.2 i = y := by
  classical
  exact Function.update_self _ _ _

public theorem arm_snd_of_ne {i j : ι} (h : j ≠ i) (y : K i) : (arm x t i y).val.2 j = t j := by
  classical
  exact Function.update_of_ne h _ _

@[simp]
public theorem arm_self (i : ι) : arm x t i (t i) = base x t (x i) := by
  classical
  exact Subtype.ext (Prod.ext rfl (Function.update_eq_self i t))

variable {x t}

/-- A point outside `B` lies in one of the pieces. -/
public theorem eq_arm {w : Glued x t} {i : ι} (h : w.val.2 i ≠ t i) :
    w = arm x t i (w.val.2 i) := by
  obtain ⟨h1, h2⟩ := (w.property i).resolve_left h
  refine Subtype.ext (Prod.ext h1 (funext fun j ↦ ?_))
  rcases eq_or_ne j i with rfl | hj
  · exact (arm_snd_self x t _ _).symm
  · rw [h2 j hj, arm_snd_of_ne x t hj]

/-- A point which lies in none of the pieces lies in `B`. -/
public theorem eq_base {w : Glued x t} (h : ∀ i, w.val.2 i = t i) : w = base x t w.val.1 :=
  Subtype.ext (Prod.ext rfl (funext h))

/-- Every point lies in `B` or in one of the pieces, away from the base point. -/
public theorem base_or_arm (w : Glued x t) :
    (∃ b, w = base x t b) ∨ ∃ i y, y ≠ t i ∧ w = arm x t i y := by
  by_cases h : ∀ i, w.val.2 i = t i
  · exact Or.inl ⟨_, eq_base h⟩
  · push Not at h
    obtain ⟨i, hi⟩ := h
    exact Or.inr ⟨i, _, hi, eq_arm hi⟩

section Topology

variable [TopologicalSpace B] [∀ i, TopologicalSpace (K i)]

public theorem continuous_base : Continuous (base x t) := by
  unfold base
  fun_prop

public theorem continuous_arm (i : ι) : Continuous (arm x t i) := by
  classical
  refine Continuous.subtype_mk (continuous_const.prodMk ?_) _
  exact continuous_const.update i continuous_id

public theorem continuous_fst_glued : Continuous fun w : Glued x t ↦ w.val.1 :=
  continuous_fst.comp continuous_subtypeVal

public theorem continuous_snd_glued (i : ι) : Continuous fun w : Glued x t ↦ w.val.2 i :=
  (continuous_apply i).comp (continuous_snd.comp continuous_subtypeVal)

theorem isClosed_gluedSet [T2Space B] [∀ i, T2Space (K i)] : IsClosed (gluedSet x t) := by
  have h (i : ι) : Continuous fun w : B × ∀ i, K i ↦ w.2 i :=
    (continuous_apply i).comp continuous_snd
  simp only [gluedSet, ofPred_forall, ofPred_or, ofPred_and]
  exact isClosed_iInter fun i ↦ (isClosed_eq (h i) continuous_const).union
    ((isClosed_eq continuous_fst continuous_const).inter
      (isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ isClosed_eq (h j) continuous_const))

public theorem compactSpace_glued [T2Space B] [∀ i, T2Space (K i)] [CompactSpace B]
    [∀ i, CompactSpace (K i)] : CompactSpace (Glued x t) :=
  isCompact_iff_compactSpace.1 isClosed_gluedSet.isCompact

/-- Each point of a piece is connected with its base point. -/
public theorem isPreconnected_range_arm (i : ι) [PreconnectedSpace (K i)] :
    IsPreconnected (range (arm x t i)) := isPreconnected_range (continuous_arm i)

/-- The part of an attached space over a set in `B`, restricted in finitely many pieces, is
connected. -/
theorem isPreconnected_box {V : Set B} (hV : IsPreconnected V) {U : ∀ i, Set (K i)}
    (hU : ∀ i, IsPreconnected (U i)) (ht : ∀ i, t i ∈ U i) :
    IsPreconnected {w : Glued x t | w.val.1 ∈ V ∧ ∀ i, w.val.2 i ∈ U i} := by
  rcases {w : Glued x t | w.val.1 ∈ V ∧ ∀ i, w.val.2 i ∈ U i}.eq_empty_or_nonempty with h | h
  · rw [h]
    exact isPreconnected_empty
  obtain ⟨w₀, hw₀, -⟩ := h
  have hb : IsPreconnected (base x t '' V) := hV.image _ continuous_base.continuousOn
  have hbs : base x t '' V ⊆ {w : Glued x t | w.val.1 ∈ V ∧ ∀ i, w.val.2 i ∈ U i} := by
    rintro _ ⟨b, hb, rfl⟩
    exact ⟨hb, ht⟩
  refine isPreconnected_of_forall (base x t w₀.val.1) fun w hw ↦ ?_
  rcases base_or_arm w with ⟨b, rfl⟩ | ⟨i, y, hy, rfl⟩
  · exact ⟨_, hbs, mem_image_of_mem _ hw₀, mem_image_of_mem _ hw.1, hb⟩
  · have hx : x i ∈ V := hw.1
    refine ⟨base x t '' V ∪ arm x t i '' U i, union_subset hbs ?_,
      Or.inl (mem_image_of_mem _ hw₀), Or.inr ⟨y, by simpa using hw.2 i, rfl⟩,
      hb.union (base x t (x i)) (mem_image_of_mem _ hx) ⟨t i, ht i, arm_self x t i⟩
        ((hU i).image _ (continuous_arm i).continuousOn)⟩
    rintro _ ⟨z, hz, rfl⟩
    refine ⟨hx, fun j ↦ ?_⟩
    rcases eq_or_ne j i with rfl | hj
    · simpa using hz
    · rw [arm_snd_of_ne x t hj]
      exact ht j

/-- The attached space is connected if the pieces are. -/
public theorem preconnectedSpace_glued [PreconnectedSpace B] [∀ i, PreconnectedSpace (K i)] :
    PreconnectedSpace (Glued x t) := by
  constructor
  have := isPreconnected_box (x := x) (t := t) (V := univ) isPreconnected_univ (U := fun _ ↦ univ)
    (fun _ ↦ isPreconnected_univ) fun _ ↦ mem_univ _
  simpa only [mem_univ, implies_true, and_self, ofPred_true] using this

/-- The attached space is locally connected if the pieces are locally connected and the attached
spaces are connected. -/
public theorem locallyConnectedSpace_glued [LocallyConnectedSpace B] [∀ i, T1Space (K i)]
    [∀ i, LocallyConnectedSpace (K i)] [∀ i, PreconnectedSpace (K i)] :
    LocallyConnectedSpace (Glued x t) := by
  classical
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.2 fun w O hO ↦ ?_
  rcases base_or_arm w with ⟨b, rfl⟩ | ⟨i, y, hy, rfl⟩
  · obtain ⟨O', hO', hOO⟩ := mem_nhds_subtype _ _ _ |>.1 hO
    obtain ⟨V, hV, T, hT, hVT⟩ := mem_nhds_prod_iff.1 hO'
    rw [nhds_pi, Filter.mem_pi] at hT
    obtain ⟨s, hs, U, hU, hUT⟩ := hT
    obtain ⟨V', hV', hVo, hbV, hVc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 inferInstance b V hV
    choose U' hU' hUo htU hUc using fun i ↦
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 inferInstance (t i) (U i) (hU i)
    refine ⟨{w | w.val.1 ∈ V' ∧ ∀ i, w.val.2 i ∈ if i ∈ s then U' i else univ}, ?_, ?_,
      ⟨hbV, fun i ↦ ?_⟩, ⟨⟨base x t b, hbV, fun i ↦ ?_⟩, isPreconnected_box hVc.isPreconnected
        (fun i ↦ ?_) fun i ↦ ?_⟩⟩
    · rintro w ⟨h1, h2⟩
      refine hOO (hVT ⟨hV' h1, hUT fun i hi ↦ hU' i ?_⟩)
      simpa only [hi, ↓reduceIte] using h2 i
    · have : {w : Glued x t | w.val.1 ∈ V' ∧ ∀ i, w.val.2 i ∈ if i ∈ s then U' i else univ} =
          {w | w.val.1 ∈ V'} ∩ ⋂ i ∈ s, {w | w.val.2 i ∈ U' i} := by
        ext w
        simp only [mem_ofPred_eq, mem_inter_iff, mem_iInter]
        refine and_congr_right fun _ ↦ forall_congr' fun i ↦ ?_
        by_cases hi : i ∈ s <;> simp [hi]
      rw [this]
      exact (hVo.preimage continuous_fst_glued).inter
        (hs.isOpen_biInter fun i _ ↦ (hUo i).preimage (continuous_snd_glued i))
    all_goals split_ifs
    exacts [htU i, mem_univ _, htU i, mem_univ _, (hUc i).isPreconnected, isPreconnected_univ,
      htU i, mem_univ _]
  · have h1 : arm x t i ⁻¹' O ∩ {t i}ᶜ ∈ 𝓝 y :=
      inter_mem ((continuous_arm i).continuousAt hO) (isOpen_compl_singleton.mem_nhds hy)
    obtain ⟨V, hVO, hV, hyV, hVc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 inferInstance y _ h1
    refine ⟨arm x t i '' V, image_subset_iff.2 fun z hz ↦ (hVO hz).1, ?_, mem_image_of_mem _ hyV,
      hVc.image _ (continuous_arm i).continuousOn⟩
    have : arm x t i '' V = {w | w.val.2 i ∈ V} := by
      ext w
      constructor
      · rintro ⟨z, hz, rfl⟩
        simpa using hz
      · exact fun hw ↦ ⟨_, hw, (eq_arm (hVO hw).2).symm⟩
    rw [this]
    exact hV.preimage (continuous_snd_glued i)

/-- The circle without one point is connected. -/
theorem circle_isPreconnected_compl (x : Circle) : IsPreconnected ({x}ᶜ : Set Circle) := by
  let f : ℝ → Circle := fun t ↦ x * Circle.exp t
  have hf : Continuous f := continuous_const.mul Circle.exp.continuous
  have hEq : f '' Set.Ioo (0 : ℝ) (2 * Real.pi) = {x}ᶜ := by
    ext z
    simp only [Set.mem_image, Set.mem_Ioo, Set.mem_compl_iff, Set.mem_singleton_iff]
    constructor
    · rintro ⟨t, ⟨ht0, ht2⟩, rfl⟩ heq
      have h1 : Circle.exp t = 1 := by
        simpa [f] using congrArg (x⁻¹ * ·) heq
      have hc : Complex.exp (t * Complex.I) = 1 := congrArg Subtype.val h1
      rw [Complex.exp_eq_one_iff] at hc
      obtain ⟨n, hn⟩ := hc
      have hr : t = n * (2 * Real.pi) := by
        simpa only [Complex.mul_im, Complex.ofReal_re, Complex.I_im, mul_one, Complex.ofReal_im,
            Complex.I_re, mul_zero, add_zero, Complex.intCast_re, Complex.mul_re, Complex.re_ofNat,
            Complex.im_ofNat, sub_zero, zero_mul, Complex.intCast_im,
            sub_self] using congrArg Complex.im hn
      have hn0 : (0 : ℝ) < n := by nlinarith [Real.pi_pos]
      have hn1 : (n : ℝ) < 1 := by nlinarith [Real.pi_pos]
      have hni0 : 0 < n := by exact_mod_cast hn0
      have hni1 : n < 1 := by exact_mod_cast hn1
      omega
    · intro hzx
      let w : Circle := x⁻¹ * z
      have hw1 : w ≠ 1 := fun hw ↦ hzx (by simpa [w] using congrArg (x * ·) hw)
      have harg_ne : Complex.arg (w : ℂ) ≠ 0 := fun ha ↦ by
        apply hw1
        apply Subtype.ext
        have habs := Complex.norm_mul_exp_arg_mul_I (w : ℂ)
        rw [Circle.norm_coe w, ha] at habs
        simpa only [Circle.coe_one, Complex.ofReal_one, Complex.ofReal_zero, zero_mul,
            Complex.exp_zero, mul_one] using habs.symm
      by_cases hpos : 0 < Complex.arg (w : ℂ)
      · refine ⟨Complex.arg (w : ℂ), ⟨hpos, lt_of_le_of_lt (Complex.arg_le_pi _)
          (by linarith [Real.pi_pos])⟩, ?_⟩
        have hexp : Circle.exp (Complex.arg (w : ℂ)) = w := by
          apply Subtype.ext
          have habs := Complex.norm_mul_exp_arg_mul_I (w : ℂ)
          rw [Circle.norm_coe w] at habs
          rw [Circle.coe_exp]
          simpa only [Complex.ofReal_one, one_mul] using habs
        change x * Circle.exp (Complex.arg (w : ℂ)) = z
        rw [hexp]; simp only [mul_inv_cancel_left, w]
      · have hneg : Complex.arg (w : ℂ) < 0 := lt_of_le_of_ne (not_lt.1 hpos) harg_ne
        refine ⟨Complex.arg (w : ℂ) + 2 * Real.pi,
          ⟨by linarith [Complex.neg_pi_lt_arg (w : ℂ)], by linarith⟩, ?_⟩
        have hexp : Circle.exp (Complex.arg (w : ℂ) + 2 * Real.pi) = w := by
          apply Subtype.ext
          have habs := Complex.norm_mul_exp_arg_mul_I (w : ℂ)
          rw [Circle.norm_coe w] at habs
          rw [Circle.coe_exp]
          have hper : ((Complex.arg (w : ℂ) + 2 * Real.pi : ℝ) : ℂ) * Complex.I =
              (Complex.arg (w : ℂ) : ℂ) * Complex.I + 2 * Real.pi * Complex.I := by
            push_cast; ring
          rw [hper, Complex.exp_add, Complex.exp_two_pi_mul_I, mul_one]
          simpa only [Complex.ofReal_one, one_mul] using habs
        change x * Circle.exp (Complex.arg (w : ℂ) + 2 * Real.pi) = z
        rw [hexp]; simp only [mul_inv_cancel_left, w]
  rw [← hEq]
  exact isPreconnected_Ioo.image f hf.continuousOn

/-- The attached space has no simple closed curve if the pieces have none. -/
public theorem noSimpleClosedCurve_glued [T1Space B] [∀ i, T1Space (K i)]
    (hB : NoSimpleClosedCurve B) (hK : ∀ i, NoSimpleClosedCurve (K i)) :
    NoSimpleClosedCurve (Glued x t) := by
  intro e he
  by_cases h : ∀ θ i, (e θ).val.2 i = t i
  · refine hB ⟨fun θ ↦ (e θ).val.1, continuous_fst_glued.comp e.continuous⟩ fun θ θ' hθ ↦ he ?_
    rw [eq_base (h θ), eq_base (h θ')]
    exact congrArg (base x t) hθ
  push Not at h
  obtain ⟨θ₀, i, h₀⟩ := h
  have harm : ∀ θ, e θ = arm x t i ((e θ).val.2 i) := by
    -- the circle without the preimage of the base point is connected
    have hC : IsPreconnected {θ | e θ ≠ base x t (x i)} := by
      by_cases h1 : ∃ θ₁, e θ₁ = base x t (x i)
      · obtain ⟨θ₁, h1⟩ := h1
        have : {θ | e θ ≠ base x t (x i)} = {θ₁}ᶜ := by
          ext θ
          rw [mem_ofPred_eq, ← h1, he.ne_iff]
          rfl
        rw [this]
        exact circle_isPreconnected_compl θ₁
      · push Not at h1
        simpa only [ne_eq, h1, not_false_eq_true, ofPred_true] using
          (isPreconnected_univ : IsPreconnected (univ : Set Circle))
    have hr : range (arm x t i) = {w | w.val.1 = x i ∧ ∀ j, j ≠ i → w.val.2 j = t j} := by
      ext w
      constructor
      · rintro ⟨y, rfl⟩
        exact ⟨rfl, fun j hj ↦ arm_snd_of_ne x t hj y⟩
      · rintro ⟨h1, h2⟩
        by_cases h3 : w.val.2 i = t i
        · refine ⟨t i, ?_⟩
          rw [arm_self, ← h1]
          exact (eq_base fun j ↦ by
            rcases eq_or_ne j i with rfl | hj
            exacts [h3, h2 j hj]).symm
        · exact ⟨_, (eq_arm h3).symm⟩
    have hcl : IsClosed (range (arm x t i)) := by
      rw [hr]
      simp only [ofPred_and, ofPred_forall]
      exact (isClosed_singleton.preimage continuous_fst_glued).inter
        (isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
          isClosed_singleton.preimage (continuous_snd_glued j))
    have hmem : ∀ θ, e θ ≠ base x t (x i) → e θ ∈ range (arm x t i) := by
      by_contra! h1
      obtain ⟨θ₁, h1, h2⟩ := h1
      obtain ⟨θ, h3, h4, h5⟩ := hC {θ | (e θ).val.2 i ≠ t i} (e ⁻¹' (range (arm x t i))ᶜ)
        (isOpen_compl_singleton.preimage ((continuous_snd_glued i).comp e.continuous))
        (hcl.isOpen_compl.preimage e.continuous)
        (fun θ hθ ↦ by
          by_cases h3 : (e θ).val.2 i = t i
          · refine Or.inr ?_
            rintro ⟨y, hy⟩
            refine hθ ?_
            rw [← hy, arm_snd_self] at h3
            rw [← hy, h3, arm_self]
          · exact Or.inl h3)
        ⟨θ₀, fun h3 ↦ h₀ (by rw [h3]; rfl), h₀⟩ ⟨θ₁, h1, h2⟩
      exact h5 ⟨_, (eq_arm h4).symm⟩
    intro θ
    by_cases h1 : e θ = base x t (x i)
    · rw [h1, base_snd, arm_self]
    · obtain ⟨y, hy⟩ := hmem θ h1
      rw [← hy, arm_snd_self]
  refine hK i ⟨fun θ ↦ (e θ).val.2 i, (continuous_snd_glued i).comp e.continuous⟩
    fun θ θ' hθ ↦ he ?_
  rw [harm θ, harm θ']
  exact congrArg (arm x t i) hθ

end Topology

open Classical in
/-- The map on the attached space given by maps on the pieces. -/
@[expose] public noncomputable def glue (f : B → Y) (g : ∀ i, K i → Y) (w : Glued x t) : Y :=
  if h : ∃ i, w.val.2 i ≠ t i then g h.choose (w.val.2 h.choose) else f w.val.1

@[simp]
public theorem glue_base (f : B → Y) (g : ∀ i, K i → Y) (b : B) :
    glue f g (base x t b) = f b := by
  have : ¬ ∃ i, (base x t b).val.2 i ≠ t i := by simp
  rw [glue, dite_eq_right this]
  rfl

public theorem glue_arm_of_ne (f : B → Y) (g : ∀ i, K i → Y) {i : ι} {y : K i} (hy : y ≠ t i) :
    glue f g (arm x t i y) = g i y := by
  have h : ∃ j, (arm x t i y).val.2 j ≠ t j := ⟨i, by simpa using hy⟩
  have hc : h.choose = i := by
    by_contra hne
    exact h.choose_spec (arm_snd_of_ne x t hne y)
  rw [glue, dite_eq_left h]
  generalize h.choose = j at hc
  subst hc
  rw [arm_snd_self]

public theorem glue_arm (f : B → Y) (g : ∀ i, K i → Y) (hfg : ∀ i, g i (t i) = f (x i)) (i : ι)
    (y : K i) : glue f g (arm x t i y) = g i y := by
  rcases eq_or_ne y (t i) with rfl | hy
  · rw [arm_self, glue_base, hfg]
  · exact glue_arm_of_ne f g hy

/-- Maps on the pieces whose images are small define a continuous map. -/
public theorem continuous_glue [TopologicalSpace B] [∀ i, TopologicalSpace (K i)]
    [∀ i, T1Space (K i)] [MetricSpace Y] {f : B → Y} {g : ∀ i, K i → Y} (hf : Continuous f)
    (hg : ∀ i, Continuous (g i)) (hfg : ∀ i, g i (t i) = f (x i))
    (hs : ∀ ε > 0, ∀ᶠ i in cofinite, ∀ y, dist (g i y) (g i (t i)) < ε) :
    Continuous (glue f g : Glued x t → Y) := by
  refine continuous_iff_continuousAt.2 fun w ↦ ?_
  rcases base_or_arm w with ⟨b, rfl⟩ | ⟨i, y, hy, rfl⟩
  · refine Metric.tendsto_nhds.2 fun ε hε ↦ ?_
    have hfin := hs (ε / 2) (half_pos hε)
    rw [eventually_cofinite] at hfin
    have h1 : ∀ᶠ w : Glued x t in 𝓝 (base x t b), dist (f w.val.1) (f b) < ε / 2 :=
      Metric.tendsto_nhds.1 ((hf.comp continuous_fst_glued).tendsto (base x t b)) _ (half_pos hε)
    have h2 : ∀ᶠ w : Glued x t in 𝓝 (base x t b),
        ∀ i ∈ {i | ¬ ∀ y, dist (g i y) (g i (t i)) < ε / 2},
          dist (g i (w.val.2 i)) (g i (t i)) < ε / 2 := by
      refine (eventually_all_finite hfin).2 fun i _ ↦ ?_
      exact Metric.tendsto_nhds.1 (((hg i).comp (continuous_snd_glued i)).tendsto (base x t b)) _
        (half_pos hε)
    filter_upwards [h1, h2] with w h3 h4
    rw [glue_base]
    rcases base_or_arm w with ⟨c, rfl⟩ | ⟨i, y, hy, rfl⟩
    · rw [glue_base]
      exact h3.trans (half_lt_self hε)
    · rw [glue_arm f g hfg]
      have h5 : dist (g i y) (g i (t i)) < ε / 2 := by
        by_cases h6 : ∀ y, dist (g i y) (g i (t i)) < ε / 2
        · exact h6 y
        · simpa using h4 i h6
      rw [arm_fst, ← hfg] at h3
      linarith [dist_triangle (g i y) (g i (t i)) (f b)]
  · have h1 : ∀ᶠ w : Glued x t in 𝓝 (arm x t i y), glue f g w = g i (w.val.2 i) := by
      have h2 : {w : Glued x t | w.val.2 i ≠ t i} ∈ 𝓝 (arm x t i y) :=
        (isOpen_compl_singleton.preimage (continuous_snd_glued i)).mem_nhds (by simpa using hy)
      filter_upwards [h2] with w hw
      rw [eq_arm hw, glue_arm f g hfg, arm_snd_self]
    exact (((hg i).comp (continuous_snd_glued i)).continuousAt).congr
      (h1.mono fun _ h ↦ h.symm)

end TopologyByExample.OpenProblems.Resolved.DendriteWedge
