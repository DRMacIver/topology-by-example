/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GatedContinuum
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Baire.Lemmas

/-!
# Lindelöf non-σ-compact locally connected subspaces of the gated continuum

Pulling back two connected, locally connected, dense, separable, non-σ-compact
Lindelöf-controlled subspaces of the initial cube `Block = ℝ → I` along the
monotone proper projection `Gated.Space → Block` yields:

* `GatedSubspace.Meagre` (Row 3141): Lindelöf, separable, paracompact Hausdorff,
  connected, locally connected, sequentially discrete, containing `βℕ`, meagre,
  non-σ-compact, with no countable dispersion set and cardinality `2^𝔠`.
* `GatedSubspace.Baire` (Row 3152): the Baire (dense `G_δ`) counterpart.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal
open scoped unitInterval

namespace TopologyByExample.GatedSubspace

open Gated Gated.Iteration

/-! ### Monotone proper projections from `Gated.Space` -/

/-- Projection from `Gated.Space` onto its initial cube `Block = ℝ → I`. -/
def projBlock : C(Gated.Space, Block) :=
  ⟨fun x ↦ x.val.1, continuous_fst.comp continuous_subtypeVal⟩

theorem projBlock_surjective : Function.Surjective projBlock :=
  fun b ↦ ⟨Gated.start b, rfl⟩

theorem projBlock_hasConnectedFibers : HasConnectedFibers projBlock := by
  intro b
  let r0 := Gated.Iteration.restrict rules (empty_subset univ)
  let x0 : K rules ∅ := r0 (Gated.start b)
  have heq : projBlock ⁻¹' {b} = r0 ⁻¹' {x0} := by
    ext p
    simp only [mem_preimage, mem_singleton_iff]
    constructor
    · intro hp
      apply Subtype.ext
      refine Prod.ext hp (funext fun i ↦ ?_)
      simp only [Iteration.restrict, cut, mem_empty_iff_false, ↓reduceIte, ContinuousMap.coe_mk,
          r0, x0]
    · intro hp
      exact congrArg (fun q : K rules ∅ ↦ q.val.1) hp
  rw [heq]
  exact allStages.choose_spec.1.mono_empty x0

/-- Projection from `Gated.Space` onto the countable subcube `ℕ → I` via `n ↦ (n : ℝ)`. -/
def projNat : C(Gated.Space, ℕ → I) :=
  ⟨fun x n ↦ x.val.1 (n : ℝ),
    continuous_pi fun n ↦ (continuous_apply (n : ℝ)).comp projBlock.continuous⟩

theorem projNat_surjective : Function.Surjective projNat := by
  classical
  intro u
  let b : Block := fun r ↦ if h : ∃ n : ℕ, (n : ℝ) = r then u h.choose else 0
  refine ⟨Gated.start b, funext fun n ↦ ?_⟩
  change b (n : ℝ) = u n
  have hex : ∃ m : ℕ, (m : ℝ) = (n : ℝ) := ⟨n, rfl⟩
  dsimp only [b]
  rw [dite_eq_left hex]
  congr 1
  exact Nat.cast_injective hex.choose_spec

/-- The preimage of any Lindelöf subspace of `ℕ → I` under `projNat` is Lindelöf. -/
private theorem lindelofSpace_preimage_projNat (N : Set (ℕ → I)) [LindelofSpace N] :
    LindelofSpace ↥(projNat ⁻¹' N) := by
  let G : Set (Gated.Space × N) := {p | projNat p.1 = p.2.val}
  have hG_closed : IsClosed G :=
    isClosed_eq (projNat.continuous.comp continuous_fst)
      (continuous_subtypeVal.comp continuous_snd)
  have : LindelofSpace G :=
    isLindelof_iff_lindelofSpace.mp hG_closed.isLindelof
  let e : ↥(projNat ⁻¹' N) ≃ₜ G :=
    { toFun := fun x ↦ ⟨(x.val, ⟨projNat x.val, x.property⟩), rfl⟩
      invFun := fun p ↦ ⟨p.val.1, by
        change projNat p.val.1 ∈ N
        rw [p.property]
        exact p.val.2.property⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun p ↦ Subtype.ext (Prod.ext rfl (Subtype.ext p.property))
      continuous_toFun :=
        (continuous_subtypeVal.prodMk
          ((projNat.continuous.comp continuous_subtypeVal).subtype_mk _)).subtype_mk _
      continuous_invFun := (continuous_fst.comp continuous_subtypeVal).subtype_mk fun p ↦ by
        change projNat p.val.1 ∈ N
        rw [p.property]
        exact p.val.2.property }
  refine isLindelof_univ_iff.mp ?_
  simpa only [image_univ, e.symm.surjective.range_eq] using isLindelof_univ.image e.symm.continuous

/-! ### Base subsets of `Block` and `ℕ → I` -/

/-- `ℕ`-subcube `[0, 1)^ℕ ⊆ I^ℕ`. -/
def natBaire : Set (ℕ → I) :=
  {u | ∀ n : ℕ, (u n : ℝ) < 1}

/-- Meagre connected locally connected subset of `[0, 1)^ℕ` with coordinate `0` or `1` rational. -/
def natMeagre : Set (ℕ → I) :=
  {u | (∀ n : ℕ, (u n : ℝ) < 1) ∧ ((∃ q : ℚ, (u 0 : ℝ) = q) ∨ (∃ q : ℚ, (u 1 : ℝ) = q))}

/-- Initial-block preimage of `natBaire`. -/
def baseBaire : Set Block :=
  {b | ∀ n : ℕ, (b (n : ℝ) : ℝ) < 1}

/-- Initial-block preimage of `natMeagre`. -/
def baseMeagre : Set Block :=
  {b | (∀ n : ℕ, (b (n : ℝ) : ℝ) < 1) ∧
    ((∃ q : ℚ, (b 0 : ℝ) = q) ∨ (∃ q : ℚ, (b 1 : ℝ) = q))}

private theorem baseMeagre_subset_baseBaire : baseMeagre ⊆ baseBaire :=
  fun _ hb ↦ hb.1

private theorem zero_mem_baseMeagre : (0 : Block) ∈ baseMeagre :=
  ⟨fun _ ↦ by change (0 : ℝ) < 1; norm_num, Or.inl ⟨0, by simp⟩⟩

private theorem projBlock_preimage_baseMeagre_eq :
    projBlock ⁻¹' baseMeagre = projNat ⁻¹' natMeagre := by
  ext x
  simp only [mem_preimage, baseMeagre, natMeagre, projBlock, projNat, ContinuousMap.coe_mk,
    mem_ofPred_eq, Nat.cast_zero, Nat.cast_one]

/-! ### Helpers on unit interval convexity and rational approximation -/

/-- Convex combination `(1 - t) * a + t * b` inside `I`. -/
private def seg (a b t : I) : I :=
  ⟨(1 - (t : ℝ)) * (a : ℝ) + (t : ℝ) * (b : ℝ), by
    have ha0 := a.property.1; have ha1 := a.property.2
    have hb0 := b.property.1; have hb1 := b.property.2
    have ht0 := t.property.1; have ht1 := t.property.2
    constructor <;> nlinarith⟩

private theorem continuous_seg (a b : I) : Continuous (seg a b) :=
  Continuous.subtype_mk
    (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
      (continuous_subtypeVal.mul continuous_const)) _

private theorem seg_zero (a b : I) : seg a b 0 = a := by
  ext; simp only [seg, Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero, Subtype.coe_eta]

private theorem seg_one (a b : I) : seg a b 1 = b := by
  ext; simp only [seg, Icc.coe_one, sub_self, zero_mul, one_mul, zero_add, Subtype.coe_eta]

private theorem seg_coe (a b t : I) :
    (seg a b t : ℝ) = (1 - (t : ℝ)) * (a : ℝ) + (t : ℝ) * (b : ℝ) := rfl

private theorem seg_mem_Ioo {a b t : I} {l u : ℝ} (ha : l < (a : ℝ) ∧ (a : ℝ) < u)
    (hb : l < (b : ℝ) ∧ (b : ℝ) < u) : l < (seg a b t : ℝ) ∧ (seg a b t : ℝ) < u := by
  have ht0 := t.property.1; have ht1 := t.property.2
  rcases ha with ⟨ha1, ha2⟩
  rcases hb with ⟨hb1, hb2⟩
  rw [seg_coe]
  by_cases ht : (t : ℝ) = 0
  · rw [ht]; constructor <;> linarith
  · have ht_pos : 0 < (t : ℝ) := lt_of_le_of_ne ht0 (Ne.symm ht)
    constructor <;> nlinarith

private theorem seg_lt_one {a b t : I} (ha : (a : ℝ) < 1) (hb : (b : ℝ) < 1) :
    (seg a b t : ℝ) < 1 := by
  have ht0 := t.property.1; have ht1 := t.property.2
  rw [seg_coe]
  by_cases ht : (t : ℝ) = 0
  · rw [ht]; linarith
  · have ht_pos : 0 < (t : ℝ) := lt_of_le_of_ne ht0 (Ne.symm ht)
    nlinarith

/-- Coordinatewise affine path in `Block = ℝ → I`. -/
private def blockPath (a b : Block) : Path a b :=
  ⟨⟨fun t r ↦ seg (a r) (b r) t, continuous_pi fun r ↦ continuous_seg (a r) (b r)⟩,
    funext fun _ ↦ seg_zero _ _, funext fun _ ↦ seg_one _ _⟩

private theorem exists_open_box_I {u : Set I} (hu : IsOpen u) {x : I} (hx : x ∈ u) :
    ∃ (l r : ℝ), l < (x : ℝ) ∧ (x : ℝ) < r ∧ ∀ y : I, l < (y : ℝ) → (y : ℝ) < r → y ∈ u := by
  obtain ⟨O, hO, hOu⟩ := Topology.IsInducing.subtypeVal.isOpen_iff.mp hu
  have hxO : (x : ℝ) ∈ O := by rwa [← hOu] at hx
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hO (x : ℝ) hxO
  refine ⟨(x : ℝ) - ε, (x : ℝ) + ε, by linarith, by linarith, fun y hl hr ↦ ?_⟩
  rw [← hOu]
  apply hball
  rw [Metric.mem_ball, Real.dist_eq, abs_lt]
  constructor <;> linarith

private theorem exists_rat_in_open_lt_one {l r : ℝ} (hlr : l < r) (hl1 : l < 1) (hr0 : 0 < r) :
    ∃ (y : I) (q : ℚ), (y : ℝ) = q ∧ l < (y : ℝ) ∧ (y : ℝ) < r ∧ (y : ℝ) < 1 := by
  let a : ℝ := max l 0
  let b : ℝ := min r 1
  have hab : a < b := by
    dsimp only [a, b]
    rw [max_lt_iff, lt_min_iff, lt_min_iff]
    exact ⟨⟨hlr, hl1⟩, ⟨hr0, by norm_num⟩⟩
  obtain ⟨q, hqa, hqb⟩ := exists_rat_btwn hab
  have hq0 : (0 : ℝ) ≤ (q : ℝ) := le_trans (le_max_right l 0) hqa.le
  have hq1 : (q : ℝ) ≤ 1 := le_trans hqb.le (min_le_right r 1)
  refine ⟨⟨q, hq0, hq1⟩, q, rfl, ?_, ?_, ?_⟩
  · exact lt_of_le_of_lt (le_max_left l 0) hqa
  · exact lt_of_lt_of_le hqb (min_le_left r 1)
  · exact lt_of_lt_of_le hqb (min_le_right r 1)

private theorem exists_ne_rat_in_open_lt_one {l r : ℝ} (hlr : l < r) (hl1 : l < 1) (hr0 : 0 < r)
    (q₀ : ℚ) :
    ∃ y : I, (y : ℝ) ≠ q₀ ∧ l < (y : ℝ) ∧ (y : ℝ) < r ∧ (y : ℝ) < 1 := by
  let a : ℝ := max l 0
  let b : ℝ := min r 1
  have hab : a < b := by
    dsimp only [a, b]
    rw [max_lt_iff, lt_min_iff, lt_min_iff]
    exact ⟨⟨hlr, hl1⟩, ⟨hr0, by norm_num⟩⟩
  let m₁ : ℝ := (a + b) / 2
  let m₂ : ℝ := (a + m₁) / 2
  have hm₁ : a < m₁ ∧ m₁ < b := ⟨by dsimp [m₁]; linarith, by dsimp [m₁]; linarith⟩
  have hm₂ : a < m₂ ∧ m₂ < b := ⟨by dsimp [m₂, m₁]; linarith, by dsimp [m₂, m₁]; linarith⟩
  have hne : m₁ ≠ m₂ := by dsimp [m₂, m₁]; linarith
  by_cases h : m₁ = (q₀ : ℝ)
  · refine ⟨⟨m₂, le_trans (le_max_right l 0) hm₂.1.le, le_trans hm₂.2.le (min_le_right r 1)⟩,
      fun heq ↦ hne (h.trans heq.symm),
      lt_of_le_of_lt (le_max_left l 0) hm₂.1,
      lt_of_lt_of_le hm₂.2 (min_le_left r 1),
      lt_of_lt_of_le hm₂.2 (min_le_right r 1)⟩
  · refine ⟨⟨m₁, le_trans (le_max_right l 0) hm₁.1.le, le_trans hm₁.2.le (min_le_right r 1)⟩,
      h,
      lt_of_le_of_lt (le_max_left l 0) hm₁.1,
      lt_of_lt_of_le hm₁.2 (min_le_left r 1),
      lt_of_lt_of_le hm₁.2 (min_le_right r 1)⟩

/-! ### Connectedness and local connectedness of `baseBaire` and `baseMeagre` -/

private theorem isPreconnected_baseBaire : IsPreconnected baseBaire := by
  have hpc : IsPathConnected baseBaire :=
    ⟨0, baseMeagre_subset_baseBaire zero_mem_baseMeagre, fun x hx ↦
      ⟨blockPath 0 x, fun t n ↦ seg_lt_one (by change (0 : ℝ) < 1; norm_num) (hx n)⟩⟩
  exact hpc.isConnected.isPreconnected

private theorem isPreconnected_baseMeagre : IsPreconnected baseMeagre := by
  have hpc : IsPathConnected baseMeagre := by
    refine ⟨0, zero_mem_baseMeagre, fun x hx ↦ ?_⟩
    rcases hx.2 with ⟨q, hq⟩ | ⟨q, hq⟩
    · let mid : Block := fun r ↦ if r = 0 then x 0 else 0
      have h1 : JoinedIn baseMeagre 0 mid := by
        refine ⟨blockPath 0 mid, fun t ↦ ⟨fun n ↦ seg_lt_one (by change (0 : ℝ) < 1; norm_num) ?_,
          Or.inr ⟨0, ?_⟩⟩⟩
        · dsimp [mid]; split_ifs
          · simpa only [unitInterval.coe_lt_one, CharP.cast_eq_zero] using hx.1 0
          · change (0 : ℝ) < 1; norm_num
        · change (seg 0 (mid 1) t : ℝ) = (0 : ℚ)
          simp only [seg, Icc.coe_zero, mul_zero, one_ne_zero, ↓reduceIte, add_zero, Icc.mk_zero,
              Rat.cast_zero, mid]
      have h2 : JoinedIn baseMeagre mid x := by
        refine ⟨blockPath mid x, fun t ↦ ⟨fun n ↦ seg_lt_one ?_ (hx.1 n), Or.inl ⟨q, ?_⟩⟩⟩
        · dsimp [mid]; split_ifs
          · simpa only [unitInterval.coe_lt_one, CharP.cast_eq_zero] using hx.1 0
          · change (0 : ℝ) < 1; norm_num
        · change (seg (mid 0) (x 0) t : ℝ) = q
          simp only [mid, ↓reduceIte, seg]
          rw [hq]; ring
      exact h1.trans h2
    · let mid : Block := fun r ↦ if r = 1 then x 1 else 0
      have h1 : JoinedIn baseMeagre 0 mid := by
        refine ⟨blockPath 0 mid, fun t ↦ ⟨fun n ↦ seg_lt_one (by change (0 : ℝ) < 1; norm_num) ?_,
          Or.inl ⟨0, ?_⟩⟩⟩
        · dsimp [mid]; split_ifs
          · simpa only [unitInterval.coe_lt_one, Nat.cast_one] using hx.1 1
          · change (0 : ℝ) < 1; norm_num
        · change (seg 0 (mid 0) t : ℝ) = (0 : ℚ)
          simp only [seg, Icc.coe_zero, mul_zero, zero_ne_one, ↓reduceIte, add_zero, Icc.mk_zero,
              Rat.cast_zero, mid]
      have h2 : JoinedIn baseMeagre mid x := by
        refine ⟨blockPath mid x, fun t ↦ ⟨fun n ↦ seg_lt_one ?_ (hx.1 n), Or.inr ⟨q, ?_⟩⟩⟩
        · dsimp [mid]; split_ifs
          · simpa only [unitInterval.coe_lt_one, Nat.cast_one] using hx.1 1
          · change (0 : ℝ) < 1; norm_num
        · change (seg (mid 1) (x 1) t : ℝ) = q
          simp only [mid, ↓reduceIte, seg]
          rw [hq]; ring
      exact h1.trans h2
  exact hpc.isConnected.isPreconnected

private theorem locallyConnectedSpace_baseBaire : LocallyConnectedSpace baseBaire := by
  classical
  apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
  intro x U hU
  rw [nhds_subtype, mem_comap] at hU
  obtain ⟨U', hU', hU'sub⟩ := hU
  obtain ⟨O, hO_sub, hO_open, hxO⟩ := mem_nhds_iff.mp hU'
  rw [isOpen_pi_iff] at hO_open
  obtain ⟨S, u, hu, hSu⟩ := hO_open x.val hxO
  have hbox : ∀ r ∈ S, ∃ (l u' : ℝ), l < (x.val r : ℝ) ∧ (x.val r : ℝ) < u' ∧
      ∀ y : I, l < (y : ℝ) → (y : ℝ) < u' → y ∈ u r :=
    fun r hr ↦ exists_open_box_I (hu r hr).1 (hu r hr).2
  choose l r_hi hl hr hlr_sub using hbox
  let l' : ℝ → ℝ := fun s ↦ if hs : s ∈ S then l s hs else 0
  let r' : ℝ → ℝ := fun s ↦ if hs : s ∈ S then r_hi s hs else 1
  let W : Set Block := ⋂ s ∈ S, (fun b : Block ↦ (b s : ℝ)) ⁻¹' Ioo (l' s) (r' s)
  have hW_open : IsOpen W :=
    isOpen_biInter_finset fun s _ ↦
      isOpen_Ioo.preimage (continuous_subtypeVal.comp (continuous_apply s))
  have hxW : x.val ∈ W := mem_iInter₂.mpr fun s hs ↦ by
    simp only [mem_preimage, mem_Ioo, l', r', dite_eq_left hs]
    exact ⟨hl s hs, hr s hs⟩
  have hW_sub : W ⊆ O := fun b hb ↦ hSu fun s hs ↦ by
    have hs' : s ∈ S := hs
    have hbs := mem_iInter₂.mp hb s hs'
    simp only [mem_preimage, mem_Ioo, l', r', dite_eq_left hs'] at hbs
    exact hlr_sub s hs' (b s) hbs.1 hbs.2
  refine ⟨Subtype.val ⁻¹' W, fun y hy ↦ hU'sub (hO_sub (hW_sub hy)),
    hW_open.preimage continuous_subtypeVal, hxW, ⟨⟨x, hxW⟩, ?_⟩⟩
  refine Topology.IsInducing.subtypeVal.isPreconnected_image.mp ?_
  rw [Subtype.image_preimage_coe, inter_comm]
  have hpc : IsPathConnected (W ∩ baseBaire) := by
    refine ⟨x.val, ⟨hxW, x.property⟩, ?_⟩
    rintro y ⟨hyW, hyB⟩
    refine ⟨blockPath x.val y, fun t ↦ ⟨mem_iInter₂.mpr fun s hs ↦ ?_,
      fun n ↦ seg_lt_one (x.property n) (hyB n)⟩⟩
    exact seg_mem_Ioo (mem_iInter₂.mp hxW s hs) (mem_iInter₂.mp hyW s hs)
  exact hpc.isConnected.isPreconnected

private theorem locallyConnectedSpace_baseMeagre : LocallyConnectedSpace baseMeagre := by
  classical
  apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
  intro x U hU
  rw [nhds_subtype, mem_comap] at hU
  obtain ⟨U', hU', hU'sub⟩ := hU
  obtain ⟨O, hO_sub, hO_open, hxO⟩ := mem_nhds_iff.mp hU'
  rw [isOpen_pi_iff] at hO_open
  obtain ⟨S₀, u₀, hu₀, hS₀u⟩ := hO_open x.val hxO
  let S : Finset ℝ := insert 0 (insert 1 S₀)
  let u : ℝ → Set I := fun r ↦ if r ∈ S₀ then u₀ r else Set.univ
  have hu : ∀ r ∈ S, IsOpen (u r) ∧ x.val r ∈ u r := fun r _ ↦ by
    dsimp [u]; split_ifs with h
    · exact hu₀ r h
    · exact ⟨isOpen_univ, trivial⟩
  have hbox : ∀ r ∈ S, ∃ (l u' : ℝ), l < (x.val r : ℝ) ∧ (x.val r : ℝ) < u' ∧
      ∀ y : I, l < (y : ℝ) → (y : ℝ) < u' → y ∈ u r :=
    fun r hr ↦ exists_open_box_I (hu r hr).1 (hu r hr).2
  choose l r_hi hl hr hlr_sub using hbox
  have h0S : (0 : ℝ) ∈ S := Finset.mem_insert_self 0 _
  have h1S : (1 : ℝ) ∈ S := Finset.mem_insert_of_mem (Finset.mem_insert_self 1 _)
  have hx0lt1 : (x.val 0 : ℝ) < 1 := by simpa using x.property.1 0
  have hx1lt1 : (x.val 1 : ℝ) < 1 := by simpa using x.property.1 1
  obtain ⟨y0, q0, hq0, hy0l, hy0r, hy0lt1⟩ := exists_rat_in_open_lt_one
    (lt_trans (hl 0 h0S) (hr 0 h0S))
    (lt_trans (hl 0 h0S) hx0lt1)
    (lt_of_le_of_lt (x.val 0).property.1 (hr 0 h0S))
  obtain ⟨y1, q1, hq1, hy1l, hy1r, hy1lt1⟩ := exists_rat_in_open_lt_one
    (lt_trans (hl 1 h1S) (hr 1 h1S))
    (lt_trans (hl 1 h1S) hx1lt1)
    (lt_of_le_of_lt (x.val 1).property.1 (hr 1 h1S))
  let l' : ℝ → ℝ := fun s ↦ if hs : s ∈ S then l s hs else 0
  let r' : ℝ → ℝ := fun s ↦ if hs : s ∈ S then r_hi s hs else 1
  let W : Set Block := ⋂ s ∈ S, (fun b : Block ↦ (b s : ℝ)) ⁻¹' Ioo (l' s) (r' s)
  have hW_open : IsOpen W :=
    isOpen_biInter_finset fun s _ ↦
      isOpen_Ioo.preimage (continuous_subtypeVal.comp (continuous_apply s))
  have hxW : x.val ∈ W := mem_iInter₂.mpr fun s hs ↦ by
    simp only [mem_preimage, mem_Ioo, l', r', dite_eq_left hs]
    exact ⟨hl s hs, hr s hs⟩
  have hW_sub : W ⊆ O := fun b hb ↦ hS₀u fun s hs ↦ by
    have hs₀ : s ∈ S₀ := hs
    have hsS : s ∈ S := Finset.mem_insert_of_mem (Finset.mem_insert_of_mem hs₀)
    have hbs := mem_iInter₂.mp hb s hsS
    simp only [mem_preimage, mem_Ioo, l', r', dite_eq_left hsS] at hbs
    have hmem := hlr_sub s hsS (b s) hbs.1 hbs.2
    simpa only [hs₀, ↓reduceIte, u] using hmem
  let anchor : Block := fun r ↦ if r = 0 then y0 else if r = 1 then y1 else x.val r
  have hanchorW : anchor ∈ W := mem_iInter₂.mpr fun s hs ↦ by
    simp only [mem_preimage, mem_Ioo, l', r', dite_eq_left hs, anchor]
    split_ifs with h0 h1
    · subst h0; exact ⟨hy0l, hy0r⟩
    · subst h1; exact ⟨hy1l, hy1r⟩
    · exact ⟨hl s hs, hr s hs⟩
  have hanchorM : anchor ∈ baseMeagre := by
    refine ⟨fun n ↦ ?_, Or.inl ⟨q0, by simp [anchor, hq0]⟩⟩
    dsimp [anchor]; split_ifs with h0 h1
    · exact hy0lt1
    · exact hy1lt1
    · exact x.property.1 n
  refine ⟨Subtype.val ⁻¹' W, fun y hy ↦ hU'sub (hO_sub (hW_sub hy)),
    hW_open.preimage continuous_subtypeVal, hxW, ⟨⟨x, hxW⟩, ?_⟩⟩
  refine Topology.IsInducing.subtypeVal.isPreconnected_image.mp ?_
  rw [Subtype.image_preimage_coe, inter_comm]
  have hpc : IsPathConnected (W ∩ baseMeagre) := by
    refine ⟨anchor, ⟨hanchorW, hanchorM⟩, ?_⟩
    rintro y ⟨hyW, hyM⟩
    rcases hyM.2 with ⟨q, hq⟩ | ⟨q, hq⟩
    · let mid : Block := fun r ↦ if r = 0 then y 0 else anchor r
      have hmidW : mid ∈ W := mem_iInter₂.mpr fun s hs ↦ by
        change l' s < (mid s : ℝ) ∧ (mid s : ℝ) < r' s
        dsimp [mid]; split_ifs with h0
        · subst h0; exact mem_iInter₂.mp hyW 0 hs
        · exact mem_iInter₂.mp hanchorW s hs
      have hmidB : ∀ n : ℕ, (mid (n : ℝ) : ℝ) < 1 := fun n ↦ by
        dsimp [mid]; split_ifs with h0
        · simpa only [unitInterval.coe_lt_one, CharP.cast_eq_zero] using hyM.1 0
        · exact hanchorM.1 n
      have h1 : JoinedIn (W ∩ baseMeagre) anchor mid := by
        refine ⟨blockPath anchor mid, fun t ↦
          ⟨mem_iInter₂.mpr fun s hs ↦
            seg_mem_Ioo (mem_iInter₂.mp hanchorW s hs) (mem_iInter₂.mp hmidW s hs),
          fun n ↦ seg_lt_one (hanchorM.1 n) (hmidB n), Or.inr ⟨q1, ?_⟩⟩⟩
        change (seg (anchor 1) (mid 1) t : ℝ) = q1
        have h10 : (1 : ℝ) ≠ 0 := one_ne_zero
        simp only [mid, anchor, h10, ↓reduceIte, seg, hq1]
        ring
      have h2 : JoinedIn (W ∩ baseMeagre) mid y := by
        refine ⟨blockPath mid y, fun t ↦
          ⟨mem_iInter₂.mpr fun s hs ↦
            seg_mem_Ioo (mem_iInter₂.mp hmidW s hs) (mem_iInter₂.mp hyW s hs),
          fun n ↦ seg_lt_one (hmidB n) (hyM.1 n), Or.inl ⟨q, ?_⟩⟩⟩
        change (seg (mid 0) (y 0) t : ℝ) = q
        simp only [mid, ↓reduceIte, seg, hq]
        ring
      exact h1.trans h2
    · let mid : Block := fun r ↦ if r = 1 then y 1 else anchor r
      have hmidW : mid ∈ W := mem_iInter₂.mpr fun s hs ↦ by
        change l' s < (mid s : ℝ) ∧ (mid s : ℝ) < r' s
        dsimp [mid]; split_ifs with h1
        · subst h1; exact mem_iInter₂.mp hyW 1 hs
        · exact mem_iInter₂.mp hanchorW s hs
      have hmidB : ∀ n : ℕ, (mid (n : ℝ) : ℝ) < 1 := fun n ↦ by
        dsimp [mid]; split_ifs with h1
        · simpa only [unitInterval.coe_lt_one, Nat.cast_one] using hyM.1 1
        · exact hanchorM.1 n
      have h1 : JoinedIn (W ∩ baseMeagre) anchor mid := by
        refine ⟨blockPath anchor mid, fun t ↦
          ⟨mem_iInter₂.mpr fun s hs ↦
            seg_mem_Ioo (mem_iInter₂.mp hanchorW s hs) (mem_iInter₂.mp hmidW s hs),
          fun n ↦ seg_lt_one (hanchorM.1 n) (hmidB n), Or.inl ⟨q0, ?_⟩⟩⟩
        change (seg (anchor 0) (mid 0) t : ℝ) = q0
        have h01 : (0 : ℝ) ≠ 1 := zero_ne_one
        simp only [mid, anchor, h01, ↓reduceIte, seg, hq0]
        ring
      have h2 : JoinedIn (W ∩ baseMeagre) mid y := by
        refine ⟨blockPath mid y, fun t ↦
          ⟨mem_iInter₂.mpr fun s hs ↦
            seg_mem_Ioo (mem_iInter₂.mp hmidW s hs) (mem_iInter₂.mp hyW s hs),
          fun n ↦ seg_lt_one (hmidB n) (hyM.1 n), Or.inr ⟨q, ?_⟩⟩⟩
        change (seg (mid 1) (y 1) t : ℝ) = q
        simp only [mid, ↓reduceIte, seg, hq]
        ring
      exact h1.trans h2
  exact hpc.isConnected.isPreconnected

/-! ### Density, separability, non-σ-compactness, and non-dispersion helpers -/

private theorem dense_baseMeagre : Dense baseMeagre := by
  classical
  rw [dense_iff_inter_open]
  rintro U hU ⟨x, hx⟩
  rw [isOpen_pi_iff] at hU
  obtain ⟨S, u, hu, hSu⟩ := hU x hx
  have hbox : ∀ r ∈ S, ∃ (l u' : ℝ), l < (x r : ℝ) ∧ (x r : ℝ) < u' ∧
      ∀ y : I, l < (y : ℝ) → (y : ℝ) < u' → y ∈ u r :=
    fun r hr ↦ exists_open_box_I (hu r hr).1 (hu r hr).2
  choose l r_hi hl hr hlr_sub using hbox
  have hpick : ∀ r : ℝ, ∃ y : I, (∀ hs : r ∈ S, y ∈ u r) ∧ (y : ℝ) < 1 ∧
      (r = 0 → ∃ q : ℚ, (y : ℝ) = q) := by
    intro r
    by_cases hs : r ∈ S
    · obtain ⟨y, q, hq, hyl, hyr, hylt1⟩ := exists_rat_in_open_lt_one
        (lt_trans (hl r hs) (hr r hs))
        (lt_of_lt_of_le (hl r hs) (x r).property.2)
        (lt_of_le_of_lt (x r).property.1 (hr r hs))
      exact ⟨y, fun _ ↦ hlr_sub r hs y hyl hyr, hylt1, fun _ ↦ ⟨q, hq⟩⟩
    · exact ⟨0, fun h ↦ (hs h).elim, by change (0 : ℝ) < 1; norm_num, fun _ ↦ ⟨0, by simp⟩⟩
  choose y hyu hylt1 hyrat using hpick
  refine ⟨y, hSu fun r hr ↦ hyu r hr, fun n ↦ hylt1 (n : ℝ), Or.inl (hyrat 0 rfl)⟩

private theorem separableSpace_block : SeparableSpace Block :=
  Prod.fst_surjective.denseRange.separableSpace
    (continuous_fst (X := Block) (Y := OmegaOne → Block))

private theorem separableSpace_omegaBlock : SeparableSpace (OmegaOne → Block) :=
  Prod.snd_surjective.denseRange.separableSpace
    (continuous_snd (X := Block) (Y := OmegaOne → Block))

private theorem separableSpace_baseBaire : SeparableSpace baseBaire := by
  classical
  let : SeparableSpace Block := separableSpace_block
  let Rrest := {r : ℝ // ¬ ∃ n : ℕ, (n : ℝ) = r}
  have : SeparableSpace (Rrest → I) := by
    let res : Block → (Rrest → I) := fun b r ↦ b r.val
    have hres_cont : Continuous res := continuous_pi fun r ↦ continuous_apply r.val
    have hres_surj : Function.Surjective res := fun g ↦
      ⟨fun r ↦ if h : ¬ ∃ n : ℕ, (n : ℝ) = r then g ⟨r, h⟩ else 0,
        funext fun r ↦ by simp [res, r.property]⟩
    exact hres_surj.denseRange.separableSpace hres_cont
  let e : (ℕ → {t : I // (t : ℝ) < 1}) × (Rrest → I) ≃ₜ baseBaire :=
    { toFun := fun p ↦ ⟨fun r ↦ if h : ∃ n : ℕ, (n : ℝ) = r then (p.1 h.choose).val
          else p.2 ⟨r, h⟩, fun n ↦ by
        have h : ∃ m : ℕ, (m : ℝ) = (n : ℝ) := ⟨n, rfl⟩
        dsimp only
        rw [dite_eq_left h]
        exact (p.1 h.choose).property⟩
      invFun := fun b ↦ (fun n ↦ ⟨b.val (n : ℝ), b.property n⟩, fun r ↦ b.val r.val)
      left_inv := fun ⟨f, g⟩ ↦ Prod.ext (funext fun n ↦ by
        have h : ∃ m : ℕ, (m : ℝ) = (n : ℝ) := ⟨n, rfl⟩
        apply Subtype.ext
        change (if h' : ∃ m : ℕ, (m : ℝ) = (n : ℝ) then (f h'.choose).val else g ⟨n, h'⟩) =
          (f n).val
        rw [dite_eq_left h]
        congr 2
        exact Nat.cast_injective h.choose_spec) (funext fun r ↦ by
        change (if h' : ∃ m : ℕ, (m : ℝ) = r.val then (f h'.choose).val else g ⟨r.val, h'⟩) = g r
        rw [dite_eq_right r.property])
      right_inv := fun b ↦ Subtype.ext (funext fun r ↦ by
        dsimp only
        by_cases h : ∃ n : ℕ, (n : ℝ) = r
        · rw [dite_eq_left h]; exact congrArg b.val h.choose_spec
        · rw [dite_eq_right h])
      continuous_toFun := by
        refine Continuous.subtype_mk (continuous_pi fun r ↦ ?_) _
        by_cases h : ∃ n : ℕ, (n : ℝ) = r
        · simp only [dite_eq_left h]
          exact continuous_subtypeVal.comp ((continuous_apply h.choose).comp continuous_fst)
        · simp only [dite_eq_right h]
          exact (continuous_apply (⟨r, h⟩ : Rrest)).comp continuous_snd
      continuous_invFun :=
        (continuous_pi fun n : ℕ ↦
          ((continuous_apply (n : ℝ)).comp continuous_subtypeVal).subtype_mk
            fun b : baseBaire ↦ b.property n).prodMk
          (continuous_pi fun r : Rrest ↦ (continuous_apply r.val).comp continuous_subtypeVal) }
  exact e.surjective.denseRange.separableSpace e.continuous

private theorem separableSpace_baseMeagre : SeparableSpace baseMeagre := by
  classical
  let : SeparableSpace baseBaire := separableSpace_baseBaire
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense baseBaire
  let ratI : Set ℚ := {q : ℚ | (0 : ℝ) ≤ q ∧ (q : ℝ) < 1}
  let mk0 (q : ratI) (b : baseBaire) : baseMeagre :=
    ⟨fun r ↦ if r = 0 then ⟨q.val, q.property.1, q.property.2.le⟩ else b.val r,
      ⟨fun n ↦ by
        dsimp; split_ifs with h0
        · exact q.property.2
        · exact b.property n, Or.inl ⟨q.val, by simp⟩⟩⟩
  let mk1 (q : ratI) (b : baseBaire) : baseMeagre :=
    ⟨fun r ↦ if r = 1 then ⟨q.val, q.property.1, q.property.2.le⟩ else b.val r,
      ⟨fun n ↦ by
        dsimp; split_ifs with h1
        · exact q.property.2
        · exact b.property n, Or.inr ⟨q.val, by simp⟩⟩⟩
  let S : Set baseMeagre := (⋃ q : ratI, mk0 q '' D) ∪ (⋃ q : ratI, mk1 q '' D)
  have hScnt : S.Countable :=
    (countable_iUnion fun _ ↦ hDcnt.image _).union (countable_iUnion fun _ ↦ hDcnt.image _)
  refine ⟨S, hScnt, fun x ↦ mem_closure_iff.mpr fun U hU hxU ↦ ?_⟩
  rcases x.property.2 with ⟨q, hq⟩ | ⟨q, hq⟩
  · have hqI : q ∈ ratI := ⟨hq ▸ (x.val 0).property.1, by
      rw [← hq]; simpa using x.property.1 0⟩
    have hcont : Continuous (mk0 ⟨q, hqI⟩) := by
      refine Continuous.subtype_mk (continuous_pi fun r ↦ ?_) _
      by_cases hr : r = 0
      · simp only [hr, ↓reduceIte]; exact continuous_const
      · simp only [hr, ↓reduceIte]; exact (continuous_apply r).comp continuous_subtypeVal
    have hx_eq : mk0 ⟨q, hqI⟩ ⟨x.val, x.property.1⟩ = x := by
      apply Subtype.ext; funext r; dsimp [mk0]; split_ifs with hr
      · subst hr; exact Subtype.ext hq.symm
      · rfl
    have hopen : IsOpen (mk0 ⟨q, hqI⟩ ⁻¹' U) := hU.preimage hcont
    have hne : (mk0 ⟨q, hqI⟩ ⁻¹' U).Nonempty :=
      ⟨⟨x.val, x.property.1⟩, by rwa [mem_preimage, hx_eq]⟩
    obtain ⟨d, hdU, hdD⟩ := hDdense.inter_open_nonempty _ hopen hne
    exact ⟨mk0 ⟨q, hqI⟩ d, hdU, Or.inl (mem_iUnion.mpr ⟨⟨q, hqI⟩, d, hdD, rfl⟩)⟩
  · have hqI : q ∈ ratI := ⟨hq ▸ (x.val 1).property.1, by
      rw [← hq]; simpa using x.property.1 1⟩
    have hcont : Continuous (mk1 ⟨q, hqI⟩) := by
      refine Continuous.subtype_mk (continuous_pi fun r ↦ ?_) _
      by_cases hr : r = 1
      · simp only [hr, ↓reduceIte]; exact continuous_const
      · simp only [hr, ↓reduceIte]; exact (continuous_apply r).comp continuous_subtypeVal
    have hx_eq : mk1 ⟨q, hqI⟩ ⟨x.val, x.property.1⟩ = x := by
      apply Subtype.ext; funext r; dsimp [mk1]; split_ifs with hr
      · subst hr; exact Subtype.ext hq.symm
      · rfl
    have hopen : IsOpen (mk1 ⟨q, hqI⟩ ⁻¹' U) := hU.preimage hcont
    have hne : (mk1 ⟨q, hqI⟩ ⁻¹' U).Nonempty :=
      ⟨⟨x.val, x.property.1⟩, by rwa [mem_preimage, hx_eq]⟩
    obtain ⟨d, hdU, hdD⟩ := hDdense.inter_open_nonempty _ hopen hne
    exact ⟨mk1 ⟨q, hqI⟩ d, hdU, Or.inr (mem_iUnion.mpr ⟨⟨q, hqI⟩, d, hdD, rfl⟩)⟩

/-- Any subspace `projBlock ⁻¹' M` for a dense separable `M ⊆ Block` is separable and dense in
`Gated.Space`. -/
private theorem separable_and_dense_preimage {M : Set Block} (hMdense : Dense M)
    (hMsep : SeparableSpace M) :
    SeparableSpace ↥(projBlock ⁻¹' M) ∧ Dense (projBlock ⁻¹' M) := by
  let := hMsep
  let := separableSpace_omegaBlock
  obtain ⟨D₁, hD₁cnt, hD₁dense⟩ := exists_countable_dense M
  obtain ⟨D₂, hD₂cnt, hD₂dense⟩ := exists_countable_dense (OmegaOne → Block)
  have hD₁_block : Dense (Subtype.val '' D₁ : Set Block) := by
    rw [dense_iff_closure_eq]
    have h1 : M ⊆ closure (Subtype.val '' D₁) := by
      intro x hx
      exact image_closure_subset_closure_image continuous_subtypeVal
        (mem_image_of_mem Subtype.val (hD₁dense ⟨x, hx⟩))
    exact eq_univ_of_subset (hMdense.closure_eq ▸ closure_minimal h1 isClosed_closure) rfl
  have hprod_dense : Dense ((Subtype.val '' D₁) ×ˢ D₂ : Set A) := hD₁_block.prod hD₂dense
  let D : Set ↥(projBlock ⁻¹' M) :=
    (fun p : ↥((Subtype.val '' D₁) ×ˢ D₂) ↦
      (⟨param rules univ p.val, by
        rcases p.property.1 with ⟨m, _, hm⟩
        change p.val.1 ∈ M
        exact hm ▸ m.property⟩ : ↥(projBlock ⁻¹' M))) '' Set.univ
  have hDcnt : D.Countable := by
    have hc : ((Subtype.val '' D₁) ×ˢ D₂ : Set A).Countable := (hD₁cnt.image _).prod hD₂cnt
    have : Countable ↥((Subtype.val '' D₁) ×ˢ D₂) := hc.to_subtype
    exact countable_univ.image _
  have hDdense_amb : ∀ V : Set Gated.Space, IsOpen V → V.Nonempty →
      ∃ d ∈ D, d.val ∈ V := by
    intro V hV hVne
    obtain ⟨p, hpint, hpD⟩ := hprod_dense.inter_open_nonempty _ isOpen_interior
      (allStages.choose_spec.1.dense V hV hVne)
    have hpM : param rules univ p ∈ projBlock ⁻¹' M := by
      rcases hpD.1 with ⟨m, _, hm⟩
      change p.1 ∈ M
      exact hm ▸ m.property
    have hpV : param rules univ p ∈ V :=
      (interior_subset hpint : p ∈ param rules univ ⁻¹' V)
    exact ⟨⟨param rules univ p, hpM⟩, ⟨⟨p, hpD⟩, trivial, rfl⟩, hpV⟩
  refine ⟨⟨D, hDcnt, fun x ↦ mem_closure_iff.mpr fun U hU hxU ↦ ?_⟩, ?_⟩
  · obtain ⟨V, hVopen, hVU⟩ := Topology.IsInducing.subtypeVal.isOpen_iff.mp hU
    have hxV : x.val ∈ V := by rwa [← hVU] at hxU
    obtain ⟨d, hdD, hdV⟩ := hDdense_amb V hVopen ⟨x.val, hxV⟩
    exact ⟨d, by rwa [← hVU], hdD⟩
  · rw [dense_iff_inter_open]
    intro V hV hVne
    obtain ⟨d, _, hdV⟩ := hDdense_amb V hV hVne
    exact ⟨d.val, hdV, d.property⟩

private theorem not_sigmaCompact_of_sub {N : Set (ℕ → I)} (hsub1 : natMeagre ⊆ N)
    (hsub2 : N ⊆ natBaire) : ¬ SigmaCompactSpace N := by
  intro hsc
  obtain ⟨K, hKc, hKcov⟩ := hsc.exists_compact_covering
  have hbd : ∀ k : ℕ, ∃ m : ℝ, m < 1 ∧ ∀ u ∈ K k, (u.val (k + 2) : ℝ) ≤ m := by
    intro k
    by_cases hne : (K k).Nonempty
    · have hcont : Continuous (fun u : N ↦ (u.val (k + 2) : ℝ)) :=
        continuous_subtypeVal.comp ((continuous_apply (k + 2)).comp continuous_subtypeVal)
      obtain ⟨u₀, _, hu₀⟩ := (hKc k).exists_isMaxOn hne hcont.continuousOn
      exact ⟨(u₀.val (k + 2) : ℝ), hsub2 u₀.property (k + 2), fun u hu ↦ hu₀ hu⟩
    · rw [not_nonempty_iff_eq_empty] at hne
      exact ⟨0, by norm_num, fun u hu ↦ by simp [hne] at hu⟩
  choose m hm_lt hm_le using hbd
  let u : ℕ → I := fun n ↦ match n with
    | 0 => 0
    | 1 => 0
    | k + 2 =>
        ⟨max 0 ((m k + 1) / 2), le_max_left _ _, max_le (by norm_num) (by linarith [hm_lt k])⟩
  have huM : u ∈ natMeagre := by
    refine ⟨fun n ↦ ?_, Or.inl ⟨0, by simp [u]⟩⟩
    cases n with
    | zero => change (0 : ℝ) < 1; norm_num
    | succ n =>
      cases n with
      | zero => change (0 : ℝ) < 1; norm_num
      | succ k =>
        change max (0 : ℝ) ((m k + 1) / 2) < 1
        exact max_lt (by norm_num) (by linarith [hm_lt k])
  have huN : u ∈ N := hsub1 huM
  obtain ⟨k, hk⟩ := mem_iUnion.mp (by rw [hKcov]; exact mem_univ (⟨u, huN⟩ : N))
  have hle := hm_le k ⟨u, huN⟩ hk
  have hgt : m k < (u (k + 2) : ℝ) := by
    change m k < max (0 : ℝ) ((m k + 1) / 2)
    exact lt_of_lt_of_le (by linarith [hm_lt k]) (le_max_right _ _)
  linarith

private theorem containsBetaNat_of_sup {M : Set Block} (hM : baseMeagre ⊆ M) :
    ContainsBetaNat ↥(projBlock ⁻¹' M) := by
  let F : Set Gated.Space := {x | ∀ n : ℕ, x.val.1 (n : ℝ) = 0}
  have hF_closed : IsClosed F := by
    have heq : F = ⋂ n : ℕ, ((fun x : Gated.Space ↦ x.val.1 (n : ℝ)) ⁻¹' {0}) := by
      ext x; simp only [mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff, F]
    rw [heq]
    exact isClosed_iInter fun n ↦ isClosed_singleton.preimage
      ((continuous_apply (n : ℝ)).comp projBlock.continuous)
  have hF_sub : F ⊆ projBlock ⁻¹' M := fun x hx ↦ hM ⟨fun n ↦ by
    change (x.val.1 (n : ℝ) : ℝ) < 1
    rw [hx n]; norm_num, Or.inl ⟨0, by
    change (x.val.1 0 : ℝ) = (0 : ℚ)
    have h0 : x.val.1 0 = 0 := by simpa only [CharP.cast_eq_zero] using hx 0
    rw [h0]; simp⟩⟩
  have hF_inf : F.Infinite := by
    classical
    let g : I → Gated.Space := fun t ↦ Gated.start (fun r ↦ if r = -1 then t else 0)
    have hginj : Function.Injective g := fun t₁ t₂ h ↦ by
      have h1 := congrArg (fun b : Block ↦ b (-1)) (Gated.start_injective h)
      simpa only [↓reduceIte] using h1
    have hgrange : range g ⊆ F := by
      rintro _ ⟨t, rfl⟩ n
      change (if (n : ℝ) = -1 then t else 0) = 0
      have hne : (n : ℝ) ≠ -1 := by linarith [Nat.cast_nonneg (α := ℝ) n]
      simp only [hne, ↓reduceIte]
    exact (infinite_range_of_injective hginj).mono hgrange
  obtain ⟨u, hu⟩ := (Gated.closed_beta F hF_closed hF_inf).out
  let v : Ultrafilter ℕ → ↥(projBlock ⁻¹' M) := fun p ↦ ⟨(u p).val, hF_sub (u p).property⟩
  refine ⟨⟨v, ?_⟩⟩
  have hv_cont : Continuous v := (continuous_subtypeVal.comp hu.continuous).subtype_mk _
  have hcomp : Topology.IsEmbedding (Subtype.val ∘ v) :=
    show Topology.IsEmbedding (Subtype.val ∘ u) from Topology.IsEmbedding.subtypeVal.comp hu
  exact Topology.IsEmbedding.of_comp hv_cont continuous_subtypeVal hcomp

private theorem not_hasCountableDispersionSet_of_sup {M : Set Block} (hM : baseMeagre ⊆ M) :
    ¬ HasCountableDispersionSet ↥(projBlock ⁻¹' M) := by
  classical
  rintro ⟨C, hCcnt, hCtd⟩
  let S₂ : Set I := (fun x : ↥(projBlock ⁻¹' M) ↦ x.val.val.1 (2 : ℝ)) '' C
  have hS₂cnt : S₂.Countable := hCcnt.image _
  have hIoo_unc : ¬ ({t : I | (t : ℝ) < 1}).Countable := by
    intro hcnt
    have h1 : (Ioo (0 : ℝ) 1).Countable := by
      have hsub : Ioo (0 : ℝ) 1 ⊆ Subtype.val '' {t : I | (t : ℝ) < 1} := fun r hr ↦
        ⟨⟨r, hr.1.le, hr.2.le⟩, hr.2, rfl⟩
      exact (hcnt.image Subtype.val).mono hsub
    have hle : #(Ioo (0 : ℝ) 1) ≤ ℵ₀ := h1.le_aleph0
    rw [Cardinal.mk_Ioo_real (by norm_num : (0 : ℝ) < 1)] at hle
    exact not_lt_of_ge hle Cardinal.aleph0_lt_continuum
  have hex : ∃ t₂ : I, (t₂ : ℝ) < 1 ∧ t₂ ∉ S₂ := by
    by_contra hall
    push Not at hall
    exact hIoo_unc (hS₂cnt.mono hall)
  obtain ⟨t₂, ht₂lt1, ht₂not⟩ := hex
  let B₀ : Set Block := {b | b 0 = 0 ∧ b 2 = t₂ ∧ ∀ n : ℕ, (b (n : ℝ) : ℝ) < 1}
  have hB₀_sub : B₀ ⊆ baseMeagre := fun b hb ↦
    ⟨hb.2.2, Or.inl ⟨0, by rw [hb.1]; simp⟩⟩
  let b₀ : Block := fun r ↦ if r = 2 then t₂ else 0
  let b₁ : Block := fun r ↦ if r = 2 then t₂ else if r = -1 then 1 else 0
  have hb₀ : b₀ ∈ B₀ := by
    refine ⟨by simp [b₀], by simp [b₀], fun n ↦ ?_⟩
    dsimp [b₀]; split_ifs
    · exact ht₂lt1
    · change (0 : ℝ) < 1; norm_num
  have hb₁ : b₁ ∈ B₀ := by
    refine ⟨by simp [b₁], by simp [b₁], fun n ↦ ?_⟩
    dsimp [b₁]; split_ifs with h2 hneg
    · exact ht₂lt1
    · exfalso; linarith [Nat.cast_nonneg (α := ℝ) n]
    · change (0 : ℝ) < 1; norm_num
  have hB₀_conn : IsPreconnected B₀ := by
    have hpc : IsPathConnected B₀ := by
      refine ⟨b₀, hb₀, fun b hb ↦ ⟨blockPath b₀ b, fun t ↦ ?_⟩⟩
      refine ⟨?_, ?_, fun n ↦ seg_lt_one (hb₀.2.2 n) (hb.2.2 n)⟩
      · ext; change (1 - (t : ℝ)) * (b₀ 0 : ℝ) + (t : ℝ) * (b 0 : ℝ) = 0
        simp only [OfNat.zero_ne_ofNat, ↓reduceIte, Icc.coe_zero, mul_zero, hb.1, add_zero, b₀]
      · ext; change (1 - (t : ℝ)) * (b₀ 2 : ℝ) + (t : ℝ) * (b 2 : ℝ) = (t₂ : ℝ)
        simp only [b₀, ↓reduceIte, hb.2.1]; ring
    exact hpc.isConnected.isPreconnected
  let H : Set Gated.Space := projBlock ⁻¹' B₀
  have hH_conn : IsPreconnected H :=
    isPreconnected_preimage_of_connectedFibers projBlock.continuous.isClosedMap
      projBlock_hasConnectedFibers hB₀_conn
      (by rw [range_eq_univ.mpr projBlock_surjective]; exact subset_univ _)
  have hH_sub_M : H ⊆ projBlock ⁻¹' M := fun x hx ↦ hM (hB₀_sub hx)
  let H' : Set ↥(projBlock ⁻¹' M) := Subtype.val ⁻¹' H
  have hH'_sub : H' ⊆ Cᶜ := fun x hx hxC ↦ by
    apply ht₂not
    exact ⟨x, hxC, hx.2.1⟩
  have hH'_conn : IsPreconnected H' := by
    refine Topology.IsInducing.subtypeVal.isPreconnected_image.mp ?_
    rwa [Subtype.image_preimage_coe, inter_eq_right.mpr hH_sub_M]
  have hsubsing := hCtd H' hH'_sub hH'_conn
  let x₀ : ↥(projBlock ⁻¹' M) := ⟨Gated.start b₀, hM (hB₀_sub hb₀)⟩
  let x₁ : ↥(projBlock ⁻¹' M) := ⟨Gated.start b₁, hM (hB₀_sub hb₁)⟩
  have heq : x₀ = x₁ := hsubsing hb₀ hb₁
  have hb_eq : b₀ = b₁ := Gated.start_injective (congrArg Subtype.val heq)
  have hneg := congrArg (fun b : Block ↦ (b (-1) : ℝ)) hb_eq
  norm_num [b₀, b₁] at hneg

/-! ### Space 1: `GatedSubspace.Meagre` (Row 3141) -/

/-- Lindelöf, separable, paracompact Hausdorff, connected, locally connected, sequentially discrete,
meagre, non-σ-compact subspace of `Gated.Space` with no countable dispersion set (Row 3141). -/
abbrev Meagre : Type := ↥(projBlock ⁻¹' baseMeagre)

namespace Meagre

instance : Nonempty Meagre := ⟨⟨Gated.start 0, zero_mem_baseMeagre⟩⟩

instance : Nontrivial Meagre := by
  classical
  let b₁ : Block := fun r ↦ if r = -1 then 1 else 0
  have hb₁ : b₁ ∈ baseMeagre := by
    refine ⟨fun n ↦ ?_, Or.inl ⟨0, by simp [b₁]⟩⟩
    have hne : (n : ℝ) ≠ -1 := by linarith [Nat.cast_nonneg (α := ℝ) n]
    simp only [hne, ↓reduceIte, Icc.coe_zero, zero_lt_one, b₁]
  refine ⟨⟨Gated.start 0, zero_mem_baseMeagre⟩, ⟨Gated.start b₁, hb₁⟩, fun h ↦ ?_⟩
  have h01 := Gated.start_injective (congrArg Subtype.val h)
  have hv := congrArg (fun b : Block ↦ (b (-1) : ℝ)) h01
  norm_num [b₁] at hv

instance : LindelofSpace Meagre := by
  have : LindelofSpace ↥(projNat ⁻¹' natMeagre) := lindelofSpace_preimage_projNat natMeagre
  let e := (Homeomorph.setCongr projBlock_preimage_baseMeagre_eq).symm
  refine isLindelof_univ_iff.mp ?_
  simpa only [image_univ, e.surjective.range_eq] using isLindelof_univ.image e.continuous

instance : ParacompactSpace Meagre :=
  paracompactSpace_of_regularSpace_of_lindelofSpace

instance : NormalSpace Meagre :=
  normalSpace_of_paracompactSpace_of_t2Space

instance : SeparableSpace Meagre :=
  (separable_and_dense_preimage dense_baseMeagre separableSpace_baseMeagre).1

instance : ConnectedSpace Meagre := by
  have hconn : IsPreconnected (projBlock ⁻¹' baseMeagre) :=
    isPreconnected_preimage_of_connectedFibers projBlock.continuous.isClosedMap
      projBlock_hasConnectedFibers isPreconnected_baseMeagre
      (by rw [range_eq_univ.mpr projBlock_surjective]; exact subset_univ _)
  exact Subtype.connectedSpace ⟨⟨Gated.start 0, zero_mem_baseMeagre⟩, hconn⟩

instance : LocallyConnectedSpace Meagre :=
  allStages.choose_spec.1.loc_preimage baseMeagre locallyConnectedSpace_baseMeagre

instance : SequentiallyDiscreteSpace Meagre where
  eventually_eq_of_tendsto u x h := by
    filter_upwards [SequentiallyDiscreteSpace.eventually_eq_of_tendsto
      (fun n ↦ (u n).val) x.val ((continuous_subtypeVal.tendsto x).comp h)] with n hn
    exact Subtype.ext hn

theorem containsBetaNat : ContainsBetaNat Meagre :=
  containsBetaNat_of_sup Subset.rfl

theorem card_le : #Meagre ≤ 2 ^ 𝔠 :=
  (mk_set_le _).trans Gated.card.le

theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace Meagre := by
  intro hsc
  apply not_sigmaCompact_of_sub Subset.rfl (fun _ hu ↦ hu.1)
  have hmem : ∀ x : Meagre, projNat x.val ∈ natMeagre := fun x ↦
    ⟨x.property.1, by
      simpa only [projBlock, projNat, ContinuousMap.coe_mk, Nat.cast_zero, Nat.cast_one]
        using x.property.2⟩
  let g : C(Meagre, natMeagre) :=
    ⟨fun x ↦ ⟨projNat x.val, hmem x⟩,
      (projNat.continuous.comp continuous_subtypeVal).subtype_mk hmem⟩
  have hg : Function.Surjective g := by
    rintro ⟨u, hu⟩
    obtain ⟨x, hx⟩ := projNat_surjective u
    have hxM : x ∈ projBlock ⁻¹' baseMeagre := by
      rw [projBlock_preimage_baseMeagre_eq, mem_preimage, hx]
      exact hu
    exact ⟨⟨x, hxM⟩, Subtype.ext hx⟩
  exact sigmaCompactSpace_of_surjective g.continuous hg

theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet Meagre :=
  not_hasCountableDispersionSet_of_sup Subset.rfl

theorem isMeagre_univ : IsMeagre (Set.univ : Set Meagre) := by
  classical
  have hnd : ∀ (idx : Fin 2) (q : ℚ),
      IsNowhereDense ({x : Meagre | (x.val.val.1 (idx.val : ℝ) : ℝ) = q}) := by
    intro idx q
    let S : Set Meagre := {x | (x.val.val.1 (idx.val : ℝ) : ℝ) = q}
    have hcl : IsClosed S :=
      isClosed_singleton.preimage
        (continuous_subtypeVal.comp
          ((continuous_apply (idx.val : ℝ)).comp
            (projBlock.continuous.comp continuous_subtypeVal)))
    change interior (closure S) = ∅
    rw [hcl.closure_eq]
    by_contra hne
    obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp hne
    obtain ⟨V, hVopen, hVS⟩ :=
      Topology.IsInducing.subtypeVal.isOpen_iff.mp (isOpen_interior (s := S))
    have hxV : x.val ∈ V := by rwa [← hVS] at hx
    obtain ⟨p, hpint⟩ := allStages.choose_spec.1.dense V hVopen ⟨x.val, hxV⟩
    have hopenA : IsOpen (interior (param rules univ ⁻¹' V)) := isOpen_interior
    rw [isOpen_prod_iff] at hopenA
    obtain ⟨W₁, W₂, hW₁, _, hp₁W₁, hp₂W₂, hWsub⟩ := hopenA p.1 p.2 hpint
    rw [isOpen_pi_iff] at hW₁
    obtain ⟨F, u, hu, hFu⟩ := hW₁ p.1 hp₁W₁
    have hbox : ∀ r ∈ F, ∃ (l u' : ℝ), l < (p.1 r : ℝ) ∧ (p.1 r : ℝ) < u' ∧
        ∀ y : I, l < (y : ℝ) → (y : ℝ) < u' → y ∈ u r :=
      fun r hr ↦ exists_open_box_I (hu r hr).1 (hu r hr).2
    choose l r_hi hl hr hlr_sub using hbox
    let other : ℝ := if idx.val = 0 then 1 else 0
    have hne_idx : (idx.val : ℝ) ≠ other := by
      fin_cases idx <;> simp [other]
    have hpick : ∀ r : ℝ, ∃ y : I, (∀ hs : r ∈ F, y ∈ u r) ∧ (y : ℝ) < 1 ∧
        (r = (idx.val : ℝ) → (y : ℝ) ≠ q) ∧
        (r = other → ∃ q' : ℚ, (y : ℝ) = q') := by
      intro r
      by_cases hs : r ∈ F
      · by_cases hi : r = (idx.val : ℝ)
        · obtain ⟨y, hyne, hyl, hyr, hylt1⟩ := exists_ne_rat_in_open_lt_one
            (lt_trans (hl r hs) (hr r hs))
            (lt_of_lt_of_le (hl r hs) (p.1 r).property.2)
            (lt_of_le_of_lt (p.1 r).property.1 (hr r hs)) q
          exact ⟨y, fun _ ↦ hlr_sub r hs y hyl hyr, hylt1, fun _ ↦ hyne,
            fun hoth ↦ (hne_idx (hi.symm.trans hoth)).elim⟩
        · obtain ⟨y, q', hq', hyl, hyr, hylt1⟩ := exists_rat_in_open_lt_one
            (lt_trans (hl r hs) (hr r hs))
            (lt_of_lt_of_le (hl r hs) (p.1 r).property.2)
            (lt_of_le_of_lt (p.1 r).property.1 (hr r hs))
          exact ⟨y, fun _ ↦ hlr_sub r hs y hyl hyr, hylt1, fun h ↦ (hi h).elim, fun _ ↦ ⟨q', hq'⟩⟩
      · by_cases hi : r = (idx.val : ℝ)
        · obtain ⟨y, hyne, _, _, hylt1⟩ := exists_ne_rat_in_open_lt_one
            (show (0 : ℝ) < 1 by norm_num) (by norm_num) (by norm_num) q
          exact ⟨y, fun h ↦ (hs h).elim, hylt1, fun _ ↦ hyne,
            fun hoth ↦ (hne_idx (hi.symm.trans hoth)).elim⟩
        · exact ⟨0, fun h ↦ (hs h).elim, by change (0 : ℝ) < 1; norm_num, fun h ↦ (hi h).elim,
            fun _ ↦ ⟨0, by simp⟩⟩
    choose y hyu hylt1 hyne hyrat using hpick
    have hyM : y ∈ baseMeagre := by
      refine ⟨fun n ↦ hylt1 (n : ℝ), ?_⟩
      fin_cases idx
      · exact Or.inr (hyrat 1 rfl)
      · exact Or.inl (hyrat 0 rfl)
    have hyW₁ : y ∈ W₁ := hFu fun r hr ↦ hyu r hr
    let z : Meagre := ⟨param rules univ (y, p.2), hyM⟩
    have hz_in_int : (y, p.2) ∈ interior (param rules univ ⁻¹' V) := hWsub ⟨hyW₁, hp₂W₂⟩
    have hzV : z.val ∈ V := (interior_subset hz_in_int : (y, p.2) ∈ param rules univ ⁻¹' V)
    have hzInt : z ∈ interior S := by rwa [← hVS]
    have hzS : z ∈ S := interior_subset hzInt
    exact hyne (idx.val : ℝ) rfl hzS
  have huniv : (Set.univ : Set Meagre) =
      (⋃ q : ℚ, {x : Meagre | (x.val.val.1 ((0 : Fin 2).val : ℝ) : ℝ) = q}) ∪
      (⋃ q : ℚ, {x : Meagre | (x.val.val.1 ((1 : Fin 2).val : ℝ) : ℝ) = q}) := by
    ext x
    simp only [mem_univ, mem_union, mem_iUnion, mem_ofPred_eq, Fin.val_zero, Fin.val_one,
      Nat.cast_zero, Nat.cast_one, true_iff]
    exact x.property.2
  rw [huniv]
  exact (isMeagre_iUnion fun q ↦ (hnd 0 q).isMeagre).union
    (isMeagre_iUnion fun q ↦ (hnd 1 q).isMeagre)

theorem not_secondCategory : ¬ ¬ IsMeagre (Set.univ : Set Meagre) :=
  not_not_intro isMeagre_univ

end Meagre

/-! ### Space 2: `GatedSubspace.Baire` (Row 3152) -/

/-- Lindelöf, separable, paracompact Hausdorff, connected, locally connected, sequentially discrete,
Baire, non-σ-compact subspace of `Gated.Space` with no countable dispersion set (Row 3152). -/
abbrev Baire : Type := ↥(projBlock ⁻¹' baseBaire)

namespace Baire

instance : Nonempty Baire := ⟨⟨Gated.start 0, baseMeagre_subset_baseBaire zero_mem_baseMeagre⟩⟩

instance : Nontrivial Baire := by
  classical
  let b₁ : Block := fun r ↦ if r = -1 then 1 else 0
  have hb₁ : b₁ ∈ baseBaire := fun n ↦ by
    have hne : (n : ℝ) ≠ -1 := by linarith [Nat.cast_nonneg (α := ℝ) n]
    simp only [hne, ↓reduceIte, Icc.coe_zero, zero_lt_one, b₁]
  refine ⟨⟨Gated.start 0, baseMeagre_subset_baseBaire zero_mem_baseMeagre⟩,
    ⟨Gated.start b₁, hb₁⟩, fun h ↦ ?_⟩
  have h01 := Gated.start_injective (congrArg Subtype.val h)
  have hv := congrArg (fun b : Block ↦ (b (-1) : ℝ)) h01
  norm_num [b₁] at hv

instance : LindelofSpace Baire :=
  lindelofSpace_preimage_projNat natBaire

instance : ParacompactSpace Baire :=
  paracompactSpace_of_regularSpace_of_lindelofSpace

instance : NormalSpace Baire :=
  normalSpace_of_paracompactSpace_of_t2Space

private theorem dense_baseBaire : Dense baseBaire :=
  dense_baseMeagre.mono baseMeagre_subset_baseBaire

instance : SeparableSpace Baire :=
  (separable_and_dense_preimage dense_baseBaire separableSpace_baseBaire).1

instance : ConnectedSpace Baire := by
  have hconn : IsPreconnected (projBlock ⁻¹' baseBaire) :=
    isPreconnected_preimage_of_connectedFibers projBlock.continuous.isClosedMap
      projBlock_hasConnectedFibers isPreconnected_baseBaire
      (by rw [range_eq_univ.mpr projBlock_surjective]; exact subset_univ _)
  exact Subtype.connectedSpace ⟨⟨Gated.start 0, baseMeagre_subset_baseBaire zero_mem_baseMeagre⟩,
    hconn⟩

instance : LocallyConnectedSpace Baire :=
  allStages.choose_spec.1.loc_preimage baseBaire locallyConnectedSpace_baseBaire

instance : SequentiallyDiscreteSpace Baire where
  eventually_eq_of_tendsto u x h := by
    filter_upwards [SequentiallyDiscreteSpace.eventually_eq_of_tendsto
      (fun n ↦ (u n).val) x.val ((continuous_subtypeVal.tendsto x).comp h)] with n hn
    exact Subtype.ext hn

instance : BaireSpace Baire := by
  have hdense : Dense (projBlock ⁻¹' baseBaire) :=
    (separable_and_dense_preimage dense_baseBaire separableSpace_baseBaire).2
  let G : ℕ → Set Gated.Space := fun n ↦ {x : Gated.Space | (x.val.1 (n : ℝ) : ℝ) < 1}
  have hG_open : ∀ n : ℕ, IsOpen (G n) := fun n ↦
    isOpen_Iio.preimage
      (continuous_subtypeVal.comp ((continuous_apply (n : ℝ)).comp projBlock.continuous))
  have hG_inter : projBlock ⁻¹' baseBaire = ⋂ n : ℕ, G n := by
    ext x; simp only [projBlock, ContinuousMap.coe_mk, baseBaire, unitInterval.coe_lt_one,
        preimage_ofPred_eq, mem_ofPred_eq, mem_iInter, G]
  have hG_dense : ∀ n : ℕ, Dense (G n) := fun n ↦
    hdense.mono (hG_inter ▸ iInter_subset G n)
  refine ⟨fun f hf_open hf_dense ↦ ?_⟩
  have hV : ∀ n : ℕ, ∃ V : Set Gated.Space, IsOpen V ∧ Subtype.val ⁻¹' V = f n :=
    fun n ↦ Topology.IsInducing.subtypeVal.isOpen_iff.mp (hf_open n)
  choose V hV_open hV_eq using hV
  have hV_dense : ∀ n : ℕ, Dense (V n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro W hW hWne
    obtain ⟨x, hxW, hxB⟩ := hdense.inter_open_nonempty W hW hWne
    obtain ⟨y, hyW, hyfn⟩ := (hf_dense n).inter_open_nonempty (Subtype.val ⁻¹' W)
      (hW.preimage continuous_subtypeVal) ⟨⟨x, hxB⟩, hxW⟩
    exact ⟨y.val, hyW, by rwa [← hV_eq n] at hyfn⟩
  have hfam : Dense (⋂ i : ℕ ⊕ ℕ, Sum.elim G V i) :=
    dense_iInter_of_isOpen (fun i ↦ Sum.casesOn i hG_open hV_open)
      (fun i ↦ Sum.casesOn i hG_dense hV_dense)
  rw [dense_iff_inter_open]
  intro U hU hUne
  obtain ⟨W, hW_open, hWU⟩ := Topology.IsInducing.subtypeVal.isOpen_iff.mp hU
  obtain ⟨x, hxU⟩ := hUne
  have hxW : x.val ∈ W := by rwa [← hWU] at hxU
  obtain ⟨y, hyW, hyAll⟩ := hfam.inter_open_nonempty W hW_open ⟨x.val, hxW⟩
  have hyB : y ∈ projBlock ⁻¹' baseBaire := by
    rw [hG_inter]
    exact mem_iInter.mpr fun n ↦ mem_iInter.mp hyAll (Sum.inl n)
  refine ⟨⟨y, hyB⟩, by rwa [← hWU], mem_iInter.mpr fun n ↦ ?_⟩
  rw [← hV_eq n]
  exact mem_iInter.mp hyAll (Sum.inr n)

theorem containsBetaNat : ContainsBetaNat Baire :=
  containsBetaNat_of_sup baseMeagre_subset_baseBaire

theorem card_le : #Baire ≤ 2 ^ 𝔠 :=
  (mk_set_le _).trans Gated.card.le

theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace Baire := by
  intro hsc
  apply not_sigmaCompact_of_sub (fun _ hu ↦ hu.1) Subset.rfl
  let g : C(Baire, natBaire) :=
    ⟨fun x ↦ ⟨projNat x.val, x.property⟩,
      (projNat.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  have hg : Function.Surjective g := by
    rintro ⟨u, hu⟩
    obtain ⟨x, hx⟩ := projNat_surjective u
    refine ⟨⟨x, ?_⟩, Subtype.ext hx⟩
    change projNat x ∈ natBaire
    rwa [hx]
  exact sigmaCompactSpace_of_surjective g.continuous hg

theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet Baire :=
  not_hasCountableDispersionSet_of_sup baseMeagre_subset_baseBaire

end Baire

end TopologyByExample.GatedSubspace
