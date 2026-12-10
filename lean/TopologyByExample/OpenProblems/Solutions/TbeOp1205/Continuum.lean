/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse

/-!
# A double `sin (1/x)` continuum is chainable

The plane continuum `doubleSine ⊆ ℝ × ℝ` is the union of the graph of
`u t = (1 + cos (2π / t)) / 2` over `(0, 1]`, its point reflection through the origin, and the
segment `{0} × [-1, 1]`. We prove that it is a chainable metric continuum in the sense of
`IsChainableContinuum`: it is compact (closed and bounded), connected (each oscillating branch
accumulates on half of the segment), nondegenerate, and for every `ε > 0` it admits a continuous
surjection onto `[0, 1]` whose fibres have diameter less than `ε`.

The `ε`-map is pasted from three pieces: on `|x| ≤ δ` it records the height, and on `x ≥ δ`
(resp. `x ≤ -δ`) an affine function of `x`. Since `u δ = 1` for `δ = 1 / m`, the pieces agree on
the seams; we write the pasted map as a single formula (`epsMap`).

The example and argument were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for
help on this problem, and checked by the agents and by Lean. It has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1205

/-- The oscillating height `u t = (1 + cos (2π / t)) / 2`, with values in `[0, 1]`. -/
noncomputable def u (t : ℝ) : ℝ := (1 + cos (2 * π / t)) / 2

theorem u_nonneg (t : ℝ) : 0 ≤ u t := by
  unfold u; linarith [neg_one_le_cos (2 * π / t)]

theorem u_le_one (t : ℝ) : u t ≤ 1 := by
  unfold u; linarith [cos_le_one (2 * π / t)]

theorem u_one_div_nat (m : ℕ) : u (1 / m) = 1 := by
  unfold u
  rw [div_div_eq_mul_div, div_one, show 2 * π * (m : ℝ) = m * (2 * π) by ring,
    cos_nat_mul_two_pi]
  norm_num

theorem u_one_div_half (m : ℕ) : u (1 / (m + 1 / 2)) = 0 := by
  unfold u
  rw [div_div_eq_mul_div, div_one,
    show 2 * π * ((m : ℝ) + 1 / 2) = π + m * (2 * π) by ring, cos_add_nat_mul_two_pi, cos_pi]
  norm_num

theorem continuousAt_u {t : ℝ} (ht : t ≠ 0) : ContinuousAt u t := by
  unfold u
  fun_prop (disch := exact ht)

/-- The double `sin (1/x)` continuum: the graph of `u` over `(0, 1]`, the graph of
`x ↦ -u (-x)` over `[-1, 0)` and the segment `{0} × [-1, 1]`. -/
def doubleSine : Set (ℝ × ℝ) :=
  {p | p.1 ∈ Icc (-1) 1 ∧ p.2 ∈ Icc (-1) 1 ∧ (0 < p.1 → p.2 = u p.1) ∧
    (p.1 < 0 → p.2 = -u (-p.1))}

theorem isClosed_doubleSine : IsClosed doubleSine := by
  have h1 : IsClosed {p : ℝ × ℝ | 0 < p.1 → p.2 = u p.1} := by
    rw [← isOpen_compl_iff]
    have : {p : ℝ × ℝ | 0 < p.1 → p.2 = u p.1}ᶜ =
        {p : ℝ × ℝ | 0 < p.1} ∩ (fun p : ℝ × ℝ => p.2 - u p.1) ⁻¹' {0}ᶜ := by
      ext p; simp [sub_eq_zero]
    rw [this]
    refine ContinuousOn.isOpen_inter_preimage ?_ (isOpen_lt continuous_const continuous_fst)
      isOpen_compl_singleton
    intro p hp
    exact (continuous_snd.continuousAt.sub
      ((continuousAt_u (ne_of_gt hp)).comp continuous_fst.continuousAt)).continuousWithinAt
  have h2 : IsClosed {p : ℝ × ℝ | p.1 < 0 → p.2 = -u (-p.1)} := by
    rw [← isOpen_compl_iff]
    have : {p : ℝ × ℝ | p.1 < 0 → p.2 = -u (-p.1)}ᶜ =
        {p : ℝ × ℝ | p.1 < 0} ∩ (fun p : ℝ × ℝ => p.2 + u (-p.1)) ⁻¹' {0}ᶜ := by
      ext p; simp [add_eq_zero_iff_eq_neg]
    rw [this]
    refine ContinuousOn.isOpen_inter_preimage ?_ (isOpen_lt continuous_fst continuous_const)
      isOpen_compl_singleton
    intro p hp
    have hp' : -p.1 ≠ 0 := by have : p.1 < 0 := hp; linarith
    exact (continuous_snd.continuousAt.add ((continuousAt_u hp').comp
      (f := fun q : ℝ × ℝ => -q.1) (x := p) (by fun_prop))).continuousWithinAt
  exact (isClosed_Icc.preimage continuous_fst).inter
    ((isClosed_Icc.preimage continuous_snd).inter (h1.inter h2))

theorem isCompact_doubleSine : IsCompact doubleSine :=
  (isCompact_Icc.prod isCompact_Icc).of_isClosed_subset isClosed_doubleSine
    fun _ hp => ⟨hp.1, hp.2.1⟩

/-- Every height `h ∈ [0, 1]` is attained by `u` along a sequence of parameters tending
to `0`. -/
theorem exists_seq {h : ℝ} (h0 : 0 ≤ h) (h1 : h ≤ 1) :
    ∃ t : ℕ → ℝ, Tendsto t atTop (𝓝 0) ∧ ∀ n, t n ∈ Ioc 0 1 ∧ u (t n) = h := by
  set θ := arccos (2 * h - 1) / (2 * π) with hθdef
  have hθ : 0 ≤ θ := div_nonneg (arccos_nonneg _) (by positivity)
  refine ⟨fun n => 1 / ((n : ℝ) + 1 + θ), ?_, fun n => ⟨⟨by positivity, ?_⟩, ?_⟩⟩
  · simp only [one_div]
    exact tendsto_inv_atTop_zero.comp (tendsto_atTop_add_const_right atTop θ
      (tendsto_atTop_add_const_right atTop (1 : ℝ) tendsto_natCast_atTop_atTop))
  · rw [div_le_one (by positivity)]
    have : (0 : ℝ) ≤ n := n.cast_nonneg
    linarith
  · unfold u
    rw [div_div_eq_mul_div, div_one,
      show 2 * π * ((n : ℝ) + 1 + θ) = arccos (2 * h - 1) + ((n + 1 : ℕ) : ℝ) * (2 * π) by
        rw [hθdef]; push_cast; field_simp; ring,
      cos_add_nat_mul_two_pi, cos_arccos (by linarith) (by linarith)]
    ring

/-- The right branch: the graph of `u` over `(0, 1]`. -/
noncomputable def rightBranch : Set (ℝ × ℝ) := (fun t => (t, u t)) '' Ioc 0 1

/-- The left branch: the reflection of `rightBranch` through the origin. -/
noncomputable def leftBranch : Set (ℝ × ℝ) := (fun t => (-t, -u t)) '' Ioc 0 1

theorem continuousOn_branch : ContinuousOn u (Ioc 0 1) :=
  fun _ ht => (continuousAt_u (ne_of_gt ht.1)).continuousWithinAt

theorem isPreconnected_rightPart :
    IsPreconnected (rightBranch ∪ (fun y => ((0 : ℝ), y)) '' Icc 0 1) := by
  have hR : IsPreconnected rightBranch :=
    isPreconnected_Ioc.image _ (continuousOn_id.prodMk continuousOn_branch)
  refine hR.subset_closure subset_union_left (union_subset subset_closure ?_)
  rintro _ ⟨h, ⟨h0, h1⟩, rfl⟩
  obtain ⟨t, ht, htu⟩ := exists_seq h0 h1
  refine mem_closure_of_tendsto (f := fun n => (t n, u (t n))) (b := atTop) ?_
    (Eventually.of_forall fun n => ⟨t n, (htu n).1, rfl⟩)
  simp only [fun n => (htu n).2]
  exact ht.prodMk_nhds tendsto_const_nhds

theorem isPreconnected_leftPart :
    IsPreconnected (leftBranch ∪ (fun y => ((0 : ℝ), y)) '' Icc (-1) 0) := by
  have hL : IsPreconnected leftBranch :=
    isPreconnected_Ioc.image _ (continuousOn_id.neg.prodMk continuousOn_branch.neg)
  refine hL.subset_closure subset_union_left (union_subset subset_closure ?_)
  rintro _ ⟨h, ⟨h0, h1⟩, rfl⟩
  obtain ⟨t, ht, htu⟩ := exists_seq (h := -h) (by linarith) (by linarith)
  refine mem_closure_of_tendsto (f := fun n => (-t n, -u (t n))) (b := atTop) ?_
    (Eventually.of_forall fun n => ⟨t n, (htu n).1, rfl⟩)
  simp only [fun n => (htu n).2, neg_neg]
  simpa using ht.neg.prodMk_nhds tendsto_const_nhds

theorem doubleSine_eq : doubleSine = (rightBranch ∪ (fun y => ((0 : ℝ), y)) '' Icc 0 1) ∪
    (leftBranch ∪ (fun y => ((0 : ℝ), y)) '' Icc (-1) 0) := by
  ext ⟨x, y⟩
  constructor
  · rintro ⟨⟨hx0, hx1⟩, ⟨hy0, hy1⟩, hR, hL⟩
    simp only at hx0 hx1 hy0 hy1 hR hL
    rcases lt_trichotomy x 0 with hx | rfl | hx
    · refine Or.inr (Or.inl ⟨-x, ⟨by linarith, by linarith⟩, ?_⟩)
      simp [hL hx]
    · rcases le_total 0 y with hy | hy
      · exact Or.inl (Or.inr ⟨y, ⟨hy, hy1⟩, rfl⟩)
      · exact Or.inr (Or.inr ⟨y, ⟨hy0, hy⟩, rfl⟩)
    · exact Or.inl (Or.inl ⟨x, ⟨hx, hx1⟩, by simp [hR hx]⟩)
  · rintro (((⟨t, ⟨ht0, ht1⟩, he⟩ | ⟨t, ⟨ht0, ht1⟩, he⟩)) |
      (⟨t, ⟨ht0, ht1⟩, he⟩ | ⟨t, ⟨ht0, ht1⟩, he⟩)) <;>
      simp only [Prod.mk.injEq] at he <;> obtain ⟨rfl, rfl⟩ := he
    · exact ⟨⟨by linarith, ht1⟩, ⟨by linarith [u_nonneg t], u_le_one t⟩, fun _ => rfl,
        fun h => absurd h (by linarith)⟩
    · exact ⟨⟨by norm_num, by norm_num⟩, ⟨by linarith, ht1⟩, fun h => absurd h (by simp),
        fun h => absurd h (by simp)⟩
    · exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith [u_le_one t], by linarith [u_nonneg t]⟩,
        fun h => absurd h (by linarith), fun _ => by simp⟩
    · exact ⟨⟨by norm_num, by norm_num⟩, ⟨ht0, by linarith⟩, fun h => absurd h (by simp),
        fun h => absurd h (by simp)⟩

theorem zero_mem_doubleSine : ((0 : ℝ), (0 : ℝ)) ∈ doubleSine :=
  ⟨⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩, fun h => absurd h (by simp),
    fun h => absurd h (by simp)⟩

theorem isConnected_doubleSine : IsConnected doubleSine := by
  refine ⟨⟨_, zero_mem_doubleSine⟩, ?_⟩
  rw [doubleSine_eq]
  exact IsPreconnected.union ((0 : ℝ), (0 : ℝ)) (Or.inr ⟨0, ⟨le_rfl, zero_le_one⟩, rfl⟩)
    (Or.inr ⟨0, ⟨by norm_num, le_rfl⟩, rfl⟩) isPreconnected_rightPart isPreconnected_leftPart

/-- The pasted `ε`-map with parameter `δ`, before rescaling: on `doubleSine` it is the height on
`|x| ≤ δ`, `1 + (x - δ) / (1 - δ)` on `x ≥ δ` and `-1 + (x + δ) / (1 - δ)` on `x ≤ -δ`. -/
noncomputable def epsMap (δ : ℝ) (p : ℝ × ℝ) : ℝ :=
  p.2 + (1 - u (max p.1 δ)) - (1 - u (-min p.1 (-δ))) + (max p.1 δ - δ) / (1 - δ) +
    (min p.1 (-δ) + δ) / (1 - δ)

theorem continuous_epsMap {δ : ℝ} (hδ : 0 < δ) : Continuous (epsMap δ) := by
  have h1 : Continuous fun p : ℝ × ℝ => u (max p.1 δ) :=
    continuous_iff_continuousAt.2 fun p =>
      (continuousAt_u (ne_of_gt (lt_of_lt_of_le hδ (le_max_right p.1 _)))).comp
        (f := fun q : ℝ × ℝ => max q.1 δ) (x := p) (by fun_prop)
  have h2 : Continuous fun p : ℝ × ℝ => u (-min p.1 (-δ)) :=
    continuous_iff_continuousAt.2 fun p =>
      (continuousAt_u (ne_of_gt (lt_of_lt_of_le hδ
        (by linarith [min_le_right p.1 (-δ)])))).comp
        (f := fun q : ℝ × ℝ => -min q.1 (-δ)) (x := p) (by fun_prop)
  unfold epsMap
  fun_prop

section Pieces

variable {m : ℕ} {p : ℝ × ℝ}

theorem epsMap_mid (h1 : -(1 / (m : ℝ)) ≤ p.1) (h2 : p.1 ≤ 1 / m) :
    epsMap (1 / m) p = p.2 := by
  unfold epsMap
  rw [max_eq_right h2, min_eq_right h1, neg_neg, u_one_div_nat]
  ring

theorem epsMap_right (hp : p ∈ doubleSine) (h : 1 / (m : ℝ) < p.1) :
    epsMap (1 / m) p = 1 + (p.1 - 1 / m) / (1 - 1 / m) := by
  have hδ : (0 : ℝ) ≤ 1 / m := by positivity
  unfold epsMap
  rw [max_eq_left h.le, min_eq_right (by linarith), neg_neg, u_one_div_nat,
    hp.2.2.1 (by linarith)]
  ring

theorem epsMap_left (hp : p ∈ doubleSine) (h : p.1 < -(1 / (m : ℝ))) :
    epsMap (1 / m) p = -1 + (p.1 + 1 / m) / (1 - 1 / m) := by
  have hδ : (0 : ℝ) ≤ 1 / m := by positivity
  unfold epsMap
  rw [max_eq_right (by linarith), min_eq_left h.le, u_one_div_nat,
    hp.2.2.2 (by linarith)]
  ring

end Pieces

/-- For every `ε > 0` the double `sin (1/x)` continuum admits a continuous surjection onto
`[0, 1]` all of whose fibres have diameter less than `ε`. -/
theorem exists_epsMap (ε : ℝ) (hε : 0 < ε) :
    ∃ f : doubleSine → Set.Icc (0 : ℝ) 1, Continuous f ∧ Function.Surjective f ∧
      ∀ y : Set.Icc (0 : ℝ) 1, ∀ x₁ x₂ : doubleSine, f x₁ = y → f x₂ = y → dist x₁ x₂ < ε := by
  obtain ⟨m, hm⟩ := exists_nat_gt (max 2 (2 / ε))
  have hm2 : (2 : ℝ) < m := lt_of_le_of_lt (le_max_left _ _) hm
  have hmε : 2 / ε < m := lt_of_le_of_lt (le_max_right _ _) hm
  set δ : ℝ := 1 / m with hδdef
  have hm0 : (0 : ℝ) < m := by linarith
  have hδ0 : 0 < δ := by positivity
  have hδ1 : δ < 1 / 2 := by
    rw [hδdef, div_lt_div_iff₀ hm0 (by norm_num)]; linarith
  have h2δ : 2 * δ < ε := by
    rw [div_lt_iff₀ hε] at hmε
    rw [hδdef, ← lt_div_iff₀' (by norm_num : (0 : ℝ) < 2), div_lt_iff₀ hm0]
    linarith
  have h1δ : 0 < 1 - δ := by linarith
  -- value ranges of the three pieces
  have hmid : ∀ p ∈ doubleSine, -δ ≤ p.1 → p.1 ≤ δ → epsMap δ p = p.2 :=
    fun _ _ h1 h2 => epsMap_mid h1 h2
  have hright : ∀ p ∈ doubleSine, δ < p.1 →
      epsMap δ p = 1 + (p.1 - δ) / (1 - δ) ∧ 1 < epsMap δ p ∧ epsMap δ p ≤ 2 := by
    intro p hp h
    have he := epsMap_right hp h
    rw [← hδdef] at he
    refine ⟨he, ?_, ?_⟩ <;> rw [he]
    · have : 0 < (p.1 - δ) / (1 - δ) := div_pos (by linarith) h1δ
      linarith
    · have : (p.1 - δ) / (1 - δ) ≤ 1 := (div_le_one h1δ).2 (by linarith [hp.1.2])
      linarith
  have hleft : ∀ p ∈ doubleSine, p.1 < -δ →
      epsMap δ p = -1 + (p.1 + δ) / (1 - δ) ∧ epsMap δ p < -1 ∧ -2 ≤ epsMap δ p := by
    intro p hp h
    have he := epsMap_left hp h
    rw [← hδdef] at he
    refine ⟨he, ?_, ?_⟩ <;> rw [he]
    · have : (p.1 + δ) / (1 - δ) < 0 := div_neg_of_neg_of_pos (by linarith) h1δ
      linarith
    · have : -1 ≤ (p.1 + δ) / (1 - δ) := by
        rw [le_div_iff₀ h1δ]; linarith [hp.1.1]
      linarith
  have hbound : ∀ p ∈ doubleSine, -2 ≤ epsMap δ p ∧ epsMap δ p ≤ 2 := by
    intro p hp
    rcases lt_or_ge δ p.1 with h | h
    · obtain ⟨-, h1, h2⟩ := hright p hp h; exact ⟨by linarith, h2⟩
    rcases lt_or_ge p.1 (-δ) with h' | h'
    · obtain ⟨-, h1, h2⟩ := hleft p hp h'; exact ⟨h2, by linarith⟩
    rw [hmid p hp h' h]
    exact ⟨by linarith [hp.2.1.1], by linarith [hp.2.1.2]⟩
  let f : doubleSine → Set.Icc (0 : ℝ) 1 := fun p =>
    ⟨(epsMap δ p.val + 2) / 4, by linarith [(hbound p.val p.property).1],
      by linarith [(hbound p.val p.property).2]⟩
  refine ⟨f, ?_, ?_, ?_⟩
  · exact Continuous.subtype_mk
      ((((continuous_epsMap hδ0).comp continuous_subtypeVal).add continuous_const).div_const 4) _
  · rintro ⟨c, hc0, hc1⟩
    have key : ∀ p : doubleSine, epsMap δ p.val = 4 * c - 2 → f p = ⟨c, hc0, hc1⟩ := by
      intro p hp; apply Subtype.ext; simp only [f, hp]; ring
    rcases lt_or_ge (4 * c - 2) 1 with h | h
    · rcases lt_or_ge (4 * c - 2) (-1) with h' | h'
      · -- left branch
        set x := -δ + (4 * c - 2 + 1) * (1 - δ) with hx
        have hxneg : x < -δ := by nlinarith
        have hx1 : -1 ≤ x := by nlinarith
        have hmem : (x, -u (-x)) ∈ doubleSine :=
          ⟨⟨hx1, by linarith⟩, ⟨by linarith [u_le_one (-x)], by linarith [u_nonneg (-x)]⟩,
            fun h => absurd h (by linarith), fun _ => rfl⟩
        refine ⟨⟨_, hmem⟩, key _ ?_⟩
        rw [(hleft _ hmem hxneg).1]
        field_simp
        ring
      · have hmem : ((0 : ℝ), 4 * c - 2) ∈ doubleSine :=
          ⟨⟨by norm_num, by norm_num⟩, ⟨h', h.le⟩, fun h => absurd h (by simp),
            fun h => absurd h (by simp)⟩
        exact ⟨⟨_, hmem⟩, key _ (hmid _ hmem (by simp; linarith) (by simp; linarith))⟩
    · set x := δ + (4 * c - 2 - 1) * (1 - δ) with hx
      rcases eq_or_lt_of_le h with h' | h'
      · have hmem : ((0 : ℝ), 4 * c - 2) ∈ doubleSine :=
          ⟨⟨by norm_num, by norm_num⟩, ⟨by linarith, h'.symm.le⟩, fun h => absurd h (by simp),
            fun h => absurd h (by simp)⟩
        exact ⟨⟨_, hmem⟩, key _ (hmid _ hmem (by simp; linarith) (by simp; linarith))⟩
      have hxpos : δ < x := by nlinarith
      have hx1 : x ≤ 1 := by nlinarith
      have hmem : (x, u x) ∈ doubleSine :=
        ⟨⟨by linarith, hx1⟩, ⟨by linarith [u_nonneg x], u_le_one x⟩, fun _ => rfl,
          fun h => absurd h (by linarith)⟩
      refine ⟨⟨_, hmem⟩, key _ ?_⟩
      rw [(hright _ hmem hxpos).1]
      field_simp
      ring
  · intro y a b ha hb
    have hab : epsMap δ a.val = epsMap δ b.val := by
      have := congrArg Subtype.val (ha.trans hb.symm)
      simp only [f] at this
      linarith
    rw [Subtype.dist_eq, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
    have ha' := a.property
    have hb' := b.property
    rcases lt_or_ge δ a.val.1 with h1 | h1
    · obtain ⟨ea, ga, -⟩ := hright _ ha' h1
      rcases lt_or_ge δ b.val.1 with h2 | h2
      · obtain ⟨eb, -, -⟩ := hright _ hb' h2
        have hx : a.val.1 = b.val.1 := by
          rw [ea, eb] at hab
          have := (div_left_inj₀ h1δ.ne').1 (by linarith : (a.val.1 - δ) / (1 - δ) =
            (b.val.1 - δ) / (1 - δ))
          linarith
        have hy : a.val.2 = b.val.2 := by
          rw [ha'.2.2.1 (by linarith), hb'.2.2.1 (by linarith), hx]
        rw [hx, hy]; simpa using hε
      · rcases lt_or_ge b.val.1 (-δ) with h3 | h3
        · linarith [(hleft _ hb' h3).2.1]
        · linarith [hmid _ hb' h3 h2, hb'.2.1.2]
    rcases lt_or_ge a.val.1 (-δ) with h1' | h1'
    · obtain ⟨ea, ga, -⟩ := hleft _ ha' h1'
      rcases lt_or_ge b.val.1 (-δ) with h2 | h2
      · obtain ⟨eb, -, -⟩ := hleft _ hb' h2
        have hx : a.val.1 = b.val.1 := by
          rw [ea, eb] at hab
          have := (div_left_inj₀ h1δ.ne').1 (by linarith : (a.val.1 + δ) / (1 - δ) =
            (b.val.1 + δ) / (1 - δ))
          linarith
        have hy : a.val.2 = b.val.2 := by
          rw [ha'.2.2.2 (by linarith), hb'.2.2.2 (by linarith), hx]
        rw [hx, hy]; simpa using hε
      · rcases lt_or_ge δ b.val.1 with h3 | h3
        · linarith [(hright _ hb' h3).2.1]
        · linarith [hmid _ hb' h2 h3, hb'.2.1.1]
    rcases lt_or_ge δ b.val.1 with h3 | h3
    · linarith [(hright _ hb' h3).2.1, hmid _ ha' h1' h1, ha'.2.1.2]
    rcases lt_or_ge b.val.1 (-δ) with h4 | h4
    · linarith [(hleft _ hb' h4).2.1, hmid _ ha' h1' h1, ha'.2.1.1]
    have hy : a.val.2 = b.val.2 := by rw [← hmid _ ha' h1' h1, ← hmid _ hb' h4 h3, hab]
    rw [hy, sub_self, abs_zero, max_lt_iff]
    exact ⟨by rw [abs_lt]; constructor <;> linarith, hε⟩

/-- The double `sin (1/x)` continuum has at least two points. -/
instance : Nontrivial doubleSine := by
  have h1 : ((0 : ℝ), (1 : ℝ)) ∈ doubleSine :=
    ⟨⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩, fun h => absurd h (by simp),
      fun h => absurd h (by simp)⟩
  exact ⟨⟨⟨_, zero_mem_doubleSine⟩, ⟨_, h1⟩, by simp⟩⟩

/-- The double `sin (1/x)` continuum is a chainable metric continuum. -/
theorem isChainableContinuum : OpenProblems.IsChainableContinuum doubleSine := by
  have : CompactSpace doubleSine := isCompact_iff_compactSpace.1 isCompact_doubleSine
  have : ConnectedSpace doubleSine := isConnected_iff_connectedSpace.1 isConnected_doubleSine
  exact ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩,
    exists_epsMap⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1205
