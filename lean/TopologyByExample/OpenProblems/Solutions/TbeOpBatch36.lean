/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlexandrovCountablyParacompact
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08

/-!
# Batch 36: Alexandrov countable paracompactness and `I² × ParticularPointNat`

This module proves 6 open frontier problems. Four are recorded from this module (`TBE-OP-10935`,
`10936`, `11052` and `11056`); `TBE-OP-9604` and `10593` are alternative proofs of problems already
recorded from other proofs.
* `TBE-OP-9604` (disproved): every locally relatively compact Alexandrov-discrete space is countably
  paracompact (`countablyParacompactSpace_of_alexandrovDiscrete_locallyRelativelyCompact`).
* `TBE-OP-10593`, `TBE-OP-10935`, `TBE-OP-10936`, `TBE-OP-11052`, `TBE-OP-11056` (proved):
  `(I × I) × ParticularPointNat` has the fixed-point property, is arc connected and locally arc
  connected, and is neither countably metacompact, countably paracompact, semiregular, nor strongly
  connected.

This file was written by Antigravity (Google DeepMind's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter
open scoped Topology unitInterval

namespace TopologyByExample.OpenProblems.Solutions.Batch36

/-! ### Part 1: Disproof of TBE-OP-9604 -/

/-- Disproof of TBE-OP-9604: every locally relatively compact Alexandrov space is countably
paracompact. -/
theorem tbeOp9604 : ¬TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9604 := by
  rintro ⟨X, _, hAlex, hLRC, hnotCP⟩
  exact hnotCP countablyParacompactSpace_of_alexandrovDiscrete_locallyRelativelyCompact

/-! ### Part 3: `(I × I) × ParticularPointNat` -/

/-- `Option ℕ` with the particular-point topology at `none`. -/
@[ext]
structure ParticularPointNat : Type where
  /-- Underlying `Option ℕ` point. -/
  val : Option ℕ

private def ppnNone : ParticularPointNat := ⟨none⟩
private def ppnSome (n : ℕ) : ParticularPointNat := ⟨some n⟩

private lemma ppnSome_injective : Function.Injective ppnSome := fun _ _ h ↦
  Option.some.inj (congrArg ParticularPointNat.val h)

private lemma ppnSome_ne_none (n : ℕ) : ppnSome n ≠ ppnNone := fun h ↦
  Option.some_ne_none n (congrArg ParticularPointNat.val h)

instance : TopologicalSpace ParticularPointNat where
  IsOpen U := U = ∅ ∨ (⟨none⟩ : ParticularPointNat) ∈ U
  isOpen_univ := Or.inr (mem_univ _)
  isOpen_inter U V hU hV := by
    rcases hU with rfl | hUn
    · exact Or.inl (empty_inter _)
    rcases hV with rfl | hVn
    · exact Or.inl (inter_empty _)
    exact Or.inr ⟨hUn, hVn⟩
  isOpen_sUnion S hS := by
    by_cases hne : ∃ U ∈ S, U.Nonempty
    · obtain ⟨U₀, hU₀S, x, hxU₀⟩ := hne
      rcases hS U₀ hU₀S with rfl | hU₀n
      · exact hxU₀.elim
      exact Or.inr (mem_sUnion.mpr ⟨U₀, hU₀S, hU₀n⟩)
    · refine Or.inl ?_
      ext x
      simp only [mem_sUnion, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro U hUS hxU
      exact hne ⟨U, hUS, x, hxU⟩

private lemma ppn_hyperconnected (U V : Set ParticularPointNat)
    (hU : IsOpen U) (hV : IsOpen V) (hUne : U.Nonempty) (hVne : V.Nonempty) :
    (U ∩ V).Nonempty := by
  rcases hU with rfl | hUn
  · exact absurd hUne not_nonempty_empty
  rcases hV with rfl | hVn
  · exact absurd hVne not_nonempty_empty
  exact ⟨ppnNone, hUn, hVn⟩

private lemma ppn_fpp : FixedPointProperty ParticularPointNat := by
  refine ⟨fun f hf ↦ ?_⟩
  rcases hval : (f ppnNone).val with _ | a
  · exact ⟨ppnNone, ParticularPointNat.ext hval⟩
  · have hfn : f ppnNone = ppnSome a := ParticularPointNat.ext hval
    have hopen0 : IsOpen ({ppnNone} : Set ParticularPointNat) := Or.inr (mem_singleton _)
    have hpre0 : IsOpen (f ⁻¹' {ppnNone}) := hopen0.preimage hf
    have hno0 : f ⁻¹' {ppnNone} = ∅ := by
      rcases hpre0 with hemp | hn
      · exact hemp
      · exfalso
        have : f ppnNone = ppnNone := hn
        rw [hfn] at this
        exact ppnSome_ne_none a this
    refine ⟨ppnSome a, ?_⟩
    rcases hval2 : (f (ppnSome a)).val with _ | b
    · exfalso
      have hmem : ppnSome a ∈ f ⁻¹' {ppnNone} := ParticularPointNat.ext hval2
      rw [hno0] at hmem
      exact hmem
    · have hf2 : f (ppnSome a) = ppnSome b := ParticularPointNat.ext hval2
      by_cases hab : b = a
      · rw [hf2, hab]
      · exfalso
        have hopenb : IsOpen ({ppnNone, ppnSome b} : Set ParticularPointNat) :=
          Or.inr (mem_insert _ _)
        have hpreb : IsOpen (f ⁻¹' {ppnNone, ppnSome b}) := hopenb.preimage hf
        rcases hpreb with hemp | hn
        · have hmem : ppnSome a ∈ f ⁻¹' {ppnNone, ppnSome b} :=
            Or.inr (mem_singleton_iff.mpr hf2)
          rw [hemp] at hmem
          exact hmem
        · rcases hn with h1 | h1
          · change f ppnNone = ppnNone at h1
            rw [hfn] at h1
            exact ppnSome_ne_none a h1
          · change f ppnNone ∈ {ppnSome b} at h1
            rw [hfn] at h1
            exact hab (ppnSome_injective (mem_singleton_iff.mp h1)).symm

/-- The product `(I × I) × ParticularPointNat`. -/
abbrev SqPPN : Type := (I × I) × ParticularPointNat

private lemma sqppn_fpp : FixedPointProperty SqPPN := by
  have hX : FixedPointProperty (I × I) := unitInterval_sq_fixedPointProperty
  refine ⟨fun f hf ↦ ?_⟩
  have hconst : ∀ x y₁ y₂, (f (x, y₁)).1 = (f (x, y₂)).1 := fun x y₁ y₂ ↦ by
    by_contra hne
    obtain ⟨U, V, hUo, hVo, h1U, h2V, hdisj⟩ := t2_separation hne
    have hg : Continuous (fun y : ParticularPointNat ↦ (f (x, y)).1) :=
      continuous_fst.comp (hf.comp (continuous_const.prodMk continuous_id))
    obtain ⟨y, hyU, hyV⟩ := ppn_hyperconnected _ _ (hUo.preimage hg) (hVo.preimage hg)
      ⟨y₁, h1U⟩ ⟨y₂, h2V⟩
    exact Set.disjoint_left.mp hdisj hyU hyV
  obtain ⟨x₀, hx₀⟩ := hX.out (fun x ↦ (f (x, ppnNone)).1)
    (continuous_fst.comp (hf.comp (continuous_id.prodMk continuous_const)))
  obtain ⟨y₁, hy₁⟩ := ppn_fpp.out (fun y ↦ (f (x₀, y)).2)
    (continuous_snd.comp (hf.comp (continuous_const.prodMk continuous_id)))
  refine ⟨(x₀, y₁), Prod.ext ?_ hy₁⟩
  calc (f (x₀, y₁)).1 = (f (x₀, ppnNone)).1 := hconst x₀ y₁ ppnNone
    _ = x₀ := hx₀

private lemma sqppn_mem_none_of_isOpen {W : Set SqPPN} (hW : IsOpen W)
    {x : I × I} {y : ParticularPointNat} (hxy : (x, y) ∈ W) :
    (x, ppnNone) ∈ W := by
  rw [isOpen_prod_iff] at hW
  obtain ⟨A, B, _, hBo, hxA, hyB, hAB⟩ := hW x y hxy
  rcases hBo with rfl | hnB
  · exact hyB.elim
  · exact hAB ⟨hxA, hnB⟩

private lemma sqppn_not_countablyMetacompact : ¬CountablyMetacompactSpace SqPPN := by
  intro h
  let U : ℕ → Set SqPPN := fun n ↦ univ ×ˢ {ppnNone, ppnSome n}
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ isOpen_univ.prod (Or.inr (mem_insert _ _))
  have hcov : ⋃₀ range U = univ := by
    ext ⟨x, y⟩
    simp only [mem_sUnion, mem_range, mem_univ, iff_true]
    rcases hy : y.val with _ | n
    · have hyn : y = ppnNone := ParticularPointNat.ext hy
      rw [hyn]
      exact ⟨U 0, ⟨0, rfl⟩, ⟨mem_univ _, mem_insert _ _⟩⟩
    · have hyn : y = ppnSome n := ParticularPointNat.ext hy
      rw [hyn]
      exact ⟨U n, ⟨n, rfl⟩, ⟨mem_univ _, Or.inr rfl⟩⟩
  obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := h.pointFinite_refinement (range U) (countable_range U)
    (by rintro _ ⟨n, rfl⟩; exact hUo n) hcov
  have hpick : ∀ k : ℕ, ∃ v : V, (((0, 0) : I × I), ppnSome k) ∈ v.val := by
    intro k
    have hxk : (((0, 0) : I × I), ppnSome k) ∈ ⋃₀ V := by rw [hVcov]; exact mem_univ _
    obtain ⟨v, hvV, hkv⟩ := mem_sUnion.mp hxk
    exact ⟨⟨v, hvV⟩, hkv⟩
  choose v hv using hpick
  have hv_inj : Function.Injective v := by
    intro j k hjk
    obtain ⟨u, ⟨n, rfl⟩, hvu⟩ := hVref (v j).val (v j).property
    have hj : ppnSome j ∈ ({ppnNone, ppnSome n} : Set ParticularPointNat) := (hvu (hv j)).2
    have hk : ppnSome k ∈ ({ppnNone, ppnSome n} : Set ParticularPointNat) :=
      (hvu (hjk ▸ hv k)).2
    rcases hj with h1 | h1
    · exact absurd h1 (ppnSome_ne_none j)
    rcases hk with h2 | h2
    · exact absurd h2 (ppnSome_ne_none k)
    exact (ppnSome_injective (mem_singleton_iff.mp h1)).trans
      (ppnSome_injective (mem_singleton_iff.mp h2)).symm
  have hnone_mem : ∀ k : ℕ, (((0, 0) : I × I), ppnNone) ∈ (v k).val := fun k ↦
    sqppn_mem_none_of_isOpen (hVo (v k).val (v k).property) (hv k)
  have hinf : Set.Infinite {w : V | (((0, 0) : I × I), ppnNone) ∈ (w : Set SqPPN)} :=
    (infinite_range_of_injective hv_inj).mono (by rintro _ ⟨k, rfl⟩; exact hnone_mem k)
  exact hinf (hVpf ((0, 0), ppnNone))

private lemma sqppn_not_countablyParacompact : ¬CountablyParacompactSpace SqPPN :=
  fun _ ↦ sqppn_not_countablyMetacompact inferInstance

private lemma sqppn_not_semiregular : ¬SemiregularSpace SqPPN := by
  intro h
  let U : Set SqPPN := univ ×ˢ ({ppnNone} : Set ParticularPointNat)
  have hUo : IsOpen U := isOpen_univ.prod (Or.inr (mem_singleton _))
  have hxU : (((0, 0) : I × I), ppnNone) ∈ U := ⟨mem_univ _, rfl⟩
  obtain ⟨W, hWreg, hxW, hWU⟩ := h.isTopologicalBasis.exists_subset_of_mem_open hxU hUo
  change interior (closure W) = W at hWreg
  have hWo : IsOpen W := by rw [← hWreg]; exact isOpen_interior
  rw [isOpen_prod_iff] at hWo
  obtain ⟨A, B, hAo, hBo, hxA, hnB, hAB⟩ := hWo (0, 0) ppnNone hxW
  have hBdense : closure B = univ := by
    ext y
    simp only [mem_closure_iff, mem_univ, iff_true]
    intro O hOo hyO
    exact ppn_hyperconnected O B hOo hBo ⟨y, hyO⟩ ⟨ppnNone, hnB⟩
  have hsub : A ×ˢ (univ : Set ParticularPointNat) ⊆ closure W := by
    rw [← hBdense]
    calc A ×ˢ closure B ⊆ closure A ×ˢ closure B := prod_mono subset_closure subset_rfl
      _ = closure (A ×ˢ B) := closure_prod_eq.symm
      _ ⊆ closure W := closure_mono hAB
  have hint : A ×ˢ (univ : Set ParticularPointNat) ⊆ W := by
    rw [← hWreg]
    exact interior_maximal hsub (hAo.prod isOpen_univ)
  have hbad : (((0, 0) : I × I), ppnSome 0) ∈ U := hWU (hint ⟨hxA, mem_univ _⟩)
  exact ppnSome_ne_none 0 (mem_singleton_iff.mp hbad.2)

private lemma sqppn_not_stronglyConnected : ¬StronglyConnectedSpace SqPPN := by
  intro h
  let f : C(SqPPN, ℝ) := ⟨fun p ↦ (p.1.1 : ℝ),
    continuous_subtypeVal.comp (continuous_fst.comp continuous_fst)⟩
  have heq := h.apply_eq_apply f ((0, 0), ppnNone) ((1, 0), ppnNone)
  change (0 : ℝ) = (1 : ℝ) at heq
  exact zero_ne_one heq

/-- Continuous path in `ParticularPointNat` taking arbitrary endpoints and `ppnNone` on `(0, 1)`. -/
private lemma continuous_ppnBridge (y₁ y₂ : ParticularPointNat) :
    Continuous (fun t : I ↦ if t = 0 then y₁ else if t = 1 then y₂ else ppnNone) := by
  rw [continuous_def]
  intro U hUo
  rcases hUo with rfl | hnU
  · exact isOpen_empty
  · have hsub : ∀ t : I, t ≠ 0 → t ≠ 1 →
        (if t = 0 then y₁ else if t = 1 then y₂ else ppnNone) ∈ U := by
      intro t h0 h1
      simp only [h0, h1, ↓reduceIte]
      exact hnU
    have hcl : IsClosed
        ((fun t : I ↦ if t = 0 then y₁ else if t = 1 then y₂ else ppnNone) ⁻¹' U)ᶜ := by
      have hfin : ((fun t : I ↦ if t = 0 then y₁ else if t = 1 then y₂ else ppnNone) ⁻¹' U)ᶜ ⊆
          {(0 : I), (1 : I)} := by
        intro t ht
        by_contra hnot
        simp only [mem_insert_iff, mem_singleton_iff, not_or] at hnot
        exact ht (hsub t hnot.1 hnot.2)
      exact ((finite_singleton (1 : I)).insert 0).subset hfin |>.isClosed
    exact isClosed_compl_iff.mp hcl

/-- Given a nonempty open rectangle `B = S₁ ×ˢ S₂` in `I × I` where `S₁, S₂` are convex intervals
with `a < b` in `S₁` and `c < d` in `S₂`, any point `p ∈ B` lies on a continuous loop
`γ : I → I × I` staying in `B` with `γ 0 = γ 1 = p` and `γ` injective on `[0, 1)`. -/
private lemma exists_inj_loop_in_box {a b c d : ℝ} (hab : a < b) (hcd : c < d)
    (ha0 : 0 ≤ a) (hb1 : b ≤ 1) (hc0 : 0 ≤ c) (hd1 : d ≤ 1)
    {p : I × I} (hp1 : a ≤ p.1.val ∧ p.1.val ≤ b) (hp2 : c ≤ p.2.val ∧ p.2.val ≤ d) :
    ∃ γ : Path p p,
      (∀ t : I, a ≤ (γ t).1.val ∧ (γ t).1.val ≤ b ∧ c ≤ (γ t).2.val ∧ (γ t).2.val ≤ d) ∧
      (∀ s t : I, s < 1 → t < 1 → γ s = γ t → s = t) := by
  -- Pick a second point `q` and third point `r` forming a nondegenerate triangle `(p, q, r)`
  -- inside `[a, b] × [c, d]`:
  let x1 : ℝ := if p.1.val - a ≥ b - p.1.val then a else b
  let y1 : ℝ := if p.2.val - c ≥ d - p.2.val then c else d
  have hx1_mem : a ≤ x1 ∧ x1 ≤ b := by
    dsimp [x1]; split_ifs <;> constructor <;> linarith
  have hy1_mem : c ≤ y1 ∧ y1 ≤ d := by
    dsimp [y1]; split_ifs <;> constructor <;> linarith
  have hx1_ne : x1 ≠ p.1.val := by
    dsimp [x1]; split_ifs <;> linarith
  have hy1_ne : y1 ≠ p.2.val := by
    dsimp [y1]; split_ifs <;> linarith
  -- Triangle vertices in `ℝ × ℝ`: `P = (p.1, p.2)`, `Q = (x1, p.2)`, `R = (x1, y1)`!
  -- Edge 1 (t ∈ [0, 1/3]): P → Q:  `(p.1 + 3t(x1 - p.1), p.2)`
  -- Edge 2 (t ∈ [1/3, 2/3]): Q → R: `(x1, p.2 + (3t - 1)(y1 - p.2))`
  -- Edge 3 (t ∈ [2/3, 1]): R → P: `(x1 + (3t - 2)(p.1 - x1), y1 + (3t - 2)(p.2 - y1))`
  let fx : ℝ → ℝ := fun t ↦
    if t ≤ 1 / 3 then p.1.val + (3 * t) * (x1 - p.1.val)
    else if t ≤ 2 / 3 then x1
    else x1 + (3 * t - 2) * (p.1.val - x1)
  let fy : ℝ → ℝ := fun t ↦
    if t ≤ 1 / 3 then p.2.val
    else if t ≤ 2 / 3 then p.2.val + (3 * t - 1) * (y1 - p.2.val)
    else y1 + (3 * t - 2) * (p.2.val - y1)
  have hfx_bounds : ∀ t : I, a ≤ fx t.val ∧ fx t.val ≤ b := fun t ↦ by
    have ht0 : 0 ≤ t.val := t.property.1
    have ht1 : t.val ≤ 1 := t.property.2
    dsimp [fx]
    split_ifs with h1 h2
    · constructor <;> nlinarith
    · exact hx1_mem
    · constructor <;> nlinarith
  have hfy_bounds : ∀ t : I, c ≤ fy t.val ∧ fy t.val ≤ d := fun t ↦ by
    have ht0 : 0 ≤ t.val := t.property.1
    have ht1 : t.val ≤ 1 := t.property.2
    dsimp [fy]
    split_ifs with h1 h2
    · exact hp2
    · constructor <;> nlinarith
    · constructor <;> nlinarith
  have hfx_cont : Continuous fx := by
    have hc1 : Continuous (fun t : ℝ ↦ p.1.val + (3 * t) * (x1 - p.1.val)) := by fun_prop
    have hc2 : Continuous (fun _ : ℝ ↦ x1) := continuous_const
    have hc3 : Continuous (fun t : ℝ ↦ x1 + (3 * t - 2) * (p.1.val - x1)) := by fun_prop
    have h23 : Continuous (fun t : ℝ ↦
        if t ≤ 2 / 3 then x1 else x1 + (3 * t - 2) * (p.1.val - x1)) :=
      hc2.if_le hc3 continuous_id continuous_const (fun t ht ↦ by rw [ht]; ring)
    exact hc1.if_le h23 continuous_id continuous_const (fun t ht ↦ by
      rw [ht]; simp only [show (1 / 3 : ℝ) ≤ 2 / 3 by norm_num, ↓reduceIte]; ring)
  have hfy_cont : Continuous fy := by
    have hc1 : Continuous (fun _ : ℝ ↦ p.2.val) := continuous_const
    have hc2 : Continuous (fun t : ℝ ↦ p.2.val + (3 * t - 1) * (y1 - p.2.val)) := by fun_prop
    have hc3 : Continuous (fun t : ℝ ↦ y1 + (3 * t - 2) * (p.2.val - y1)) := by fun_prop
    have h23 : Continuous (fun t : ℝ ↦
        if t ≤ 2 / 3 then p.2.val + (3 * t - 1) * (y1 - p.2.val)
        else y1 + (3 * t - 2) * (p.2.val - y1)) :=
      hc2.if_le hc3 continuous_id continuous_const (fun t ht ↦ by rw [ht]; ring)
    exact hc1.if_le h23 continuous_id continuous_const (fun t ht ↦ by
      rw [ht]; simp only [show (1 / 3 : ℝ) ≤ 2 / 3 by norm_num, ↓reduceIte]; ring)
  let γ : Path p p := {
    toFun := fun t ↦
      (⟨fx t.val, le_trans ha0 (hfx_bounds t).1, le_trans (hfx_bounds t).2 hb1⟩,
       ⟨fy t.val, le_trans hc0 (hfy_bounds t).1, le_trans (hfy_bounds t).2 hd1⟩)
    continuous_toFun := by
      refine Continuous.prodMk ?_ ?_
      · exact (hfx_cont.comp continuous_subtypeVal).subtype_mk _
      · exact (hfy_cont.comp continuous_subtypeVal).subtype_mk _
    source' := by
      ext
      · change fx 0 = p.1.val
        simp [fx]
      · change fy 0 = p.2.val
        simp [fy]
    target' := by
      ext
      · change fx 1 = p.1.val
        simp only [fx, show ¬((1 : ℝ) ≤ 1 / 3) by norm_num, show ¬((1 : ℝ) ≤ 2 / 3) by norm_num,
          ↓reduceIte]
        ring
      · change fy 1 = p.2.val
        simp only [fy, show ¬((1 : ℝ) ≤ 1 / 3) by norm_num, show ¬((1 : ℝ) ≤ 2 / 3) by norm_num,
          ↓reduceIte]
        ring
  }
  refine ⟨γ, fun t ↦ ⟨(hfx_bounds t).1, (hfx_bounds t).2, (hfy_bounds t).1, (hfy_bounds t).2⟩, ?_⟩
  intro s t hs1 ht1 heq
  have h1 : fx s.val = fx t.val := congrArg (fun q : I × I ↦ q.1.val) heq
  have h2 : fy s.val = fy t.val := congrArg (fun q : I × I ↦ q.2.val) heq
  have hs0 : 0 ≤ s.val := s.property.1
  have ht0 : 0 ≤ t.val := t.property.1
  have hs_lt : s.val < 1 := hs1
  have ht_lt : t.val < 1 := ht1
  have hst : s.val = t.val := by
    dsimp [fx, fy] at h1 h2
    split_ifs at h1 h2 with h1s h2s h1t h2t h1t' h2t'
    all_goals first
      | (have hmul : (3 * s.val) * (x1 - p.1.val) = (3 * t.val) * (x1 - p.1.val) := by linarith
         have := mul_right_cancel₀ (sub_ne_zero.mpr hx1_ne) hmul
         linarith)
      | (have hmul : (3 * s.val - 1) * (y1 - p.2.val) = (3 * t.val - 1) * (y1 - p.2.val) := by
           linarith
         have := mul_right_cancel₀ (sub_ne_zero.mpr hy1_ne) hmul
         linarith)
      | (exfalso; have := mul_eq_zero.mp (by linarith : (3 * s.val - 1) * (y1 - p.2.val) = 0)
         rcases this with h | h
         · linarith
         · exact hy1_ne (sub_eq_zero.mp h))
      | (exfalso; have := mul_eq_zero.mp (by linarith : (3 * t.val - 1) * (y1 - p.2.val) = 0)
         rcases this with h | h
         · linarith
         · exact hy1_ne (sub_eq_zero.mp h))
      | (exfalso; have := mul_eq_zero.mp (by linarith : (3 * s.val - 3) * (p.2.val - y1) = 0)
         rcases this with h | h
         · linarith
         · exact hy1_ne (sub_eq_zero.mp h).symm)
      | (exfalso; have := mul_eq_zero.mp (by linarith : (3 * t.val - 3) * (p.2.val - y1) = 0)
         rcases this with h | h
         · linarith
         · exact hy1_ne (sub_eq_zero.mp h).symm)
      | (exfalso; have := mul_eq_zero.mp (by linarith : (3 * s.val - 2) * (p.1.val - x1) = 0)
         rcases this with h | h
         · linarith
         · exact hx1_ne (sub_eq_zero.mp h).symm)
      | (exfalso; have := mul_eq_zero.mp (by linarith : (3 * t.val - 2) * (p.1.val - x1) = 0)
         rcases this with h | h
         · linarith
         · exact hx1_ne (sub_eq_zero.mp h).symm)
  exact Subtype.ext hst

private lemma injectivelyPathConnected_box_prod {A : Set (I × I)} {B : Set ParticularPointNat}
    {a b c d : ℝ} (hab : a < b) (hcd : c < d)
    (ha0 : 0 ≤ a) (hb1 : b ≤ 1) (hc0 : 0 ≤ c) (hd1 : d ≤ 1)
    (hAbox : ∀ x : I × I, a ≤ x.1.val → x.1.val ≤ b → c ≤ x.2.val → x.2.val ≤ d → x ∈ A)
    (hAsub : ∀ x ∈ A, a ≤ x.1.val ∧ x.1.val ≤ b ∧ c ≤ x.2.val ∧ x.2.val ≤ d)
    (hnB : ppnNone ∈ B) :
    InjectivelyPathConnectedSpace ((A ×ˢ B : Set SqPPN)) := by
  refine ⟨fun ⟨⟨p₁, y₁⟩, hp₁A, hy₁B⟩ ⟨⟨p₂, y₂⟩, hp₂A, hy₂B⟩ hne ↦ ?_⟩
  have hbridge_cont := continuous_ppnBridge y₁ y₂
  have hbridge_mem : ∀ t : I,
      (if t = 0 then y₁ else if t = 1 then y₂ else ppnNone) ∈ B := fun t ↦ by
    split_ifs <;> assumption
  by_cases hp : p₁ = p₂
  · subst hp
    have hyne : y₁ ≠ y₂ := fun h ↦ hne (Subtype.ext (Prod.ext rfl h))
    obtain ⟨γ, hγbox, hγinj⟩ := exists_inj_loop_in_box hab hcd ha0 hb1 hc0 hd1
      ⟨(hAsub p₁ hp₁A).1, (hAsub p₁ hp₁A).2.1⟩ ⟨(hAsub p₁ hp₁A).2.2.1, (hAsub p₁ hp₁A).2.2.2⟩
    refine ⟨{
      toFun := fun t ↦ ⟨(γ t, if t = 0 then y₁ else if t = 1 then y₂ else ppnNone),
        hAbox (γ t) (hγbox t).1 (hγbox t).2.1 (hγbox t).2.2.1 (hγbox t).2.2.2, hbridge_mem t⟩
      continuous_toFun := (γ.continuous.prodMk hbridge_cont).subtype_mk _
      source' := Subtype.ext (Prod.ext γ.source (by simp))
      target' := Subtype.ext (Prod.ext γ.target (by simp))
    }, ?_⟩
    intro s t heq
    have h1 : γ s = γ t := congrArg (fun z : (A ×ˢ B : Set SqPPN) ↦ z.val.1) heq
    have h2 : (if s = 0 then y₁ else if s = 1 then y₂ else ppnNone) =
        (if t = 0 then y₁ else if t = 1 then y₂ else ppnNone) :=
      congrArg (fun z : (A ×ˢ B : Set SqPPN) ↦ z.val.2) heq
    by_cases hs1 : s = 1
    · by_cases ht1 : t = 1
      · exact hs1.trans ht1.symm
      · have ht_lt : t < 1 := Subtype.mk_lt_mk.mpr
          (lt_of_le_of_ne t.property.2 (fun h ↦ ht1 (Subtype.ext h)))
        have h0_lt : (0 : I) < 1 := zero_lt_one
        have hγ0t : γ 0 = γ t :=
          γ.source.trans (γ.target.symm.trans ((congrArg γ hs1.symm).trans h1))
        have ht0 : (0 : I) = t := hγinj 0 t h0_lt ht_lt hγ0t
        subst hs1
        rw [← ht0] at h2
        simp only [one_ne_zero, ↓reduceIte] at h2
        exact absurd h2.symm hyne
    · by_cases ht1 : t = 1
      · have hs_lt : s < 1 := Subtype.mk_lt_mk.mpr
          (lt_of_le_of_ne s.property.2 (fun h ↦ hs1 (Subtype.ext h)))
        have h0_lt : (0 : I) < 1 := zero_lt_one
        have hγs0 : γ s = γ 0 :=
          h1.trans ((congrArg γ ht1).trans (γ.target.trans γ.source.symm))
        have hs0 : s = 0 := hγinj s 0 hs_lt h0_lt hγs0
        subst ht1
        rw [hs0] at h2
        simp only [one_ne_zero, ↓reduceIte] at h2
        exact absurd h2 hyne
      · exact hγinj s t
          (Subtype.mk_lt_mk.mpr (lt_of_le_of_ne s.property.2 (fun h ↦ hs1 (Subtype.ext h))))
          (Subtype.mk_lt_mk.mpr (lt_of_le_of_ne t.property.2 (fun h ↦ ht1 (Subtype.ext h)))) h1
  · -- Straight-line segment in `I × I` from `p₁` to `p₂`!
    let seg : Path p₁ p₂ := {
      toFun := fun t ↦
        (⟨(1 - t.val) * p₁.1.val + t.val * p₂.1.val,
          by nlinarith [t.property.1, t.property.2, p₁.1.property.1, p₂.1.property.1],
          by nlinarith [t.property.1, t.property.2, p₁.1.property.2, p₂.1.property.2]⟩,
         ⟨(1 - t.val) * p₁.2.val + t.val * p₂.2.val,
          by nlinarith [t.property.1, t.property.2, p₁.2.property.1, p₂.2.property.1],
          by nlinarith [t.property.1, t.property.2, p₁.2.property.2, p₂.2.property.2]⟩)
      continuous_toFun := by
        refine Continuous.prodMk ?_ ?_
        · exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const |>.add
            (continuous_subtypeVal.mul continuous_const)).subtype_mk _
        · exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const |>.add
            (continuous_subtypeVal.mul continuous_const)).subtype_mk _
      source' := by ext <;> simp
      target' := by ext <;> simp
    }
    have hseg_mem : ∀ t : I, seg t ∈ A := fun t ↦ by
      have hp1 := hAsub p₁ hp₁A
      have hp2 := hAsub p₂ hp₂A
      exact hAbox (seg t)
        (by dsimp [seg]; nlinarith [t.property.1, t.property.2, hp1.1, hp2.1])
        (by dsimp [seg]; nlinarith [t.property.1, t.property.2, hp1.2.1, hp2.2.1])
        (by dsimp [seg]; nlinarith [t.property.1, t.property.2, hp1.2.2.1, hp2.2.2.1])
        (by dsimp [seg]; nlinarith [t.property.1, t.property.2, hp1.2.2.2, hp2.2.2.2])
    have hseg_inj : Function.Injective seg := by
      intro s t heq
      have h1 : (1 - s.val) * p₁.1.val + s.val * p₂.1.val =
          (1 - t.val) * p₁.1.val + t.val * p₂.1.val :=
        congrArg (fun q : I × I ↦ q.1.val) heq
      have h2 : (1 - s.val) * p₁.2.val + s.val * p₂.2.val =
          (1 - t.val) * p₁.2.val + t.val * p₂.2.val :=
        congrArg (fun q : I × I ↦ q.2.val) heq
      by_cases h1ne : p₂.1.val ≠ p₁.1.val
      · have : (s.val - t.val) * (p₂.1.val - p₁.1.val) = 0 := by linarith
        rcases mul_eq_zero.mp this with h | h
        · exact Subtype.ext (sub_eq_zero.mp h)
        · exact absurd (sub_eq_zero.mp h) h1ne
      · push Not at h1ne
        have h2ne : p₂.2.val ≠ p₁.2.val := fun h2eq ↦
          hp (Prod.ext (Subtype.ext h1ne.symm) (Subtype.ext h2eq.symm))
        have : (s.val - t.val) * (p₂.2.val - p₁.2.val) = 0 := by linarith
        rcases mul_eq_zero.mp this with h | h
        · exact Subtype.ext (sub_eq_zero.mp h)
        · exact absurd (sub_eq_zero.mp h) h2ne
    refine ⟨{
      toFun := fun t ↦ ⟨(seg t, if t = 0 then y₁ else if t = 1 then y₂ else ppnNone),
        hseg_mem t, hbridge_mem t⟩
      continuous_toFun := (seg.continuous.prodMk hbridge_cont).subtype_mk _
      source' := Subtype.ext (Prod.ext seg.source (by simp))
      target' := Subtype.ext (Prod.ext seg.target (by simp))
    }, fun s t heq ↦ hseg_inj (congrArg (fun z : (A ×ˢ B : Set SqPPN) ↦ z.val.1) heq)⟩

private lemma sqppn_injectivelyPathConnected : InjectivelyPathConnectedSpace SqPPN := by
  have h : InjectivelyPathConnectedSpace
      (((univ : Set (I × I)) ×ˢ (univ : Set ParticularPointNat) : Set SqPPN)) :=
    injectivelyPathConnected_box_prod (a := 0) (b := 1) (c := 0) (d := 1) zero_lt_one zero_lt_one
      le_rfl le_rfl le_rfl le_rfl (fun _ _ _ _ _ ↦ mem_univ _)
      (fun x _ ↦ ⟨x.1.property.1, x.1.property.2, x.2.property.1, x.2.property.2⟩) (mem_univ _)
  have heq : ((univ : Set (I × I)) ×ˢ (univ : Set ParticularPointNat) : Set SqPPN) = univ :=
    univ_prod_univ
  exact injectivelyPathConnectedSpace_of_homeomorph
    ((Homeomorph.setCongr heq).trans (Homeomorph.Set.univ SqPPN)) h

private lemma sqppn_locallyInjectivelyPathConnected : LocallyInjectivelyPathConnectedSpace SqPPN
    := by
  refine ⟨fun ⟨p, y⟩ U hUo hmem ↦ ?_⟩
  rw [isOpen_prod_iff] at hUo
  obtain ⟨A, B, hAo, hBo, hpA, hyB, hAB⟩ := hUo p y hmem
  have hnB : ppnNone ∈ B := by
    rcases hBo with rfl | hn
    · exact hyB.elim
    · exact hn
  rw [isOpen_prod_iff] at hAo
  obtain ⟨A₁, A₂, hA₁o, hA₂o, hp1, hp2, hA₁₂⟩ := hAo p.1 p.2 hpA
  obtain ⟨ε₁, hε₁, hball₁⟩ := Metric.isOpen_iff.mp hA₁o p.1 hp1
  obtain ⟨ε₂, hε₂, hball₂⟩ := Metric.isOpen_iff.mp hA₂o p.2 hp2
  let S₁ : Set I := {x : I | p.1.val - ε₁ / 2 < x.val ∧ x.val < p.1.val + ε₁ / 2}
  let S₂ : Set I := {x : I | p.2.val - ε₂ / 2 < x.val ∧ x.val < p.2.val + ε₂ / 2}
  have hS₁o : IsOpen S₁ :=
    (isOpen_Ioo.preimage continuous_subtypeVal)
  have hS₂o : IsOpen S₂ :=
    (isOpen_Ioo.preimage continuous_subtypeVal)
  have hpS₁ : p.1 ∈ S₁ := ⟨by linarith, by linarith⟩
  have hpS₂ : p.2 ∈ S₂ := ⟨by linarith, by linarith⟩
  have hS₁sub : S₁ ⊆ A₁ := fun x hx ↦ hball₁ (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    constructor <;> linarith [hx.1, hx.2])
  have hS₂sub : S₂ ⊆ A₂ := fun x hx ↦ hball₂ (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    constructor <;> linarith [hx.1, hx.2])
  --Wait: `S₁ ×ˢ S₂` is open and convex, and we can use `injectivelyPathConnected_box_prod` on ANY
  -- open box?
  -- No, `injectivelyPathConnected_box_prod` needs a CLOSED box `[a', b'] × [c', d'] ⊆ S₁ ×ˢ S₂` for
  -- each pair!
  -- Even simpler: for any two points `q₁, q₂ ∈ S₁ ×ˢ S₂`, if `q₁ ≠ q₂` use straight segment;
  -- if `q₁ = q₂`, pick a tiny closed box `[a', b'] × [c', d'] ⊆ S₁ ×ˢ S₂` containing `q₁`!
  refine ⟨(S₁ ×ˢ S₂) ×ˢ B, (hS₁o.prod hS₂o).prod hBo, ⟨⟨hpS₁, hpS₂⟩, hyB⟩,
    fun z hz ↦ hAB ⟨hA₁₂ ⟨hS₁sub hz.1.1, hS₂sub hz.1.2⟩, hz.2⟩, ?_⟩
  refine ⟨fun ⟨⟨q₁, z₁⟩, ⟨hq11, hq12⟩, hz₁B⟩ ⟨⟨q₂, z₂⟩, ⟨hq21, hq22⟩, hz₂B⟩ hne ↦ ?_⟩
  have hbridge_cont := continuous_ppnBridge z₁ z₂
  have hbridge_mem : ∀ t : I,
      (if t = 0 then z₁ else if t = 1 then z₂ else ppnNone) ∈ B := fun t ↦ by
    split_ifs <;> assumption
  by_cases hq : q₁ = q₂
  · subst hq
    have hzne : z₁ ≠ z₂ := fun h ↦ hne (Subtype.ext (Prod.ext rfl h))
    -- Pick a tiny closed box inside `S₁ ×ˢ S₂` containing `q₁`:
    let δ₁ : ℝ := min (q₁.1.val - (p.1.val - ε₁ / 2)) ((p.1.val + ε₁ / 2) - q₁.1.val) / 2
    let δ₂ : ℝ := min (q₁.2.val - (p.2.val - ε₂ / 2)) ((p.2.val + ε₂ / 2) - q₁.2.val) / 2
    have hδ₁ : 0 < δ₁ := by
      dsimp [δ₁]; apply half_pos; exact lt_min (by linarith [hq11.1]) (by linarith [hq11.2])
    have hδ₂ : 0 < δ₂ := by
      dsimp [δ₂]; apply half_pos; exact lt_min (by linarith [hq12.1]) (by linarith [hq12.2])
    let a' : ℝ := max 0 (q₁.1.val - δ₁)
    let b' : ℝ := min 1 (q₁.1.val + δ₁)
    let c' : ℝ := max 0 (q₁.2.val - δ₂)
    let d' : ℝ := min 1 (q₁.2.val + δ₂)
    have ha'b' : a' < b' := by
      dsimp [a', b']; simp only [max_lt_iff, lt_min_iff]
      have h0 : (0 : ℝ) ≤ q₁.1.val := q₁.1.property.1
      have h1 : q₁.1.val ≤ (1 : ℝ) := q₁.1.property.2
      exact ⟨⟨zero_lt_one, by linarith⟩, ⟨by linarith, by linarith⟩⟩
    have hc'd' : c' < d' := by
      dsimp [c', d']; simp only [max_lt_iff, lt_min_iff]
      have h0 : (0 : ℝ) ≤ q₁.2.val := q₁.2.property.1
      have h1 : q₁.2.val ≤ (1 : ℝ) := q₁.2.property.2
      exact ⟨⟨zero_lt_one, by linarith⟩, ⟨by linarith, by linarith⟩⟩
    obtain ⟨γ, hγbox, hγinj⟩ := exists_inj_loop_in_box ha'b' hc'd'
      (le_max_left _ _) (min_le_left _ _) (le_max_left _ _) (min_le_left _ _)
      ⟨max_le q₁.1.property.1 (by linarith), le_min q₁.1.property.2 (by linarith)⟩
      ⟨max_le q₁.2.property.1 (by linarith), le_min q₁.2.property.2 (by linarith)⟩
    have hγmem : ∀ t : I, γ t ∈ S₁ ×ˢ S₂ := fun t ↦ by
      have hb := hγbox t
      have hδ1l : δ₁ ≤ (q₁.1.val - (p.1.val - ε₁ / 2)) / 2 :=
        div_le_div_of_nonneg_right (min_le_left _ _) (by norm_num)
      have hδ1r : δ₁ ≤ ((p.1.val + ε₁ / 2) - q₁.1.val) / 2 :=
        div_le_div_of_nonneg_right (min_le_right _ _) (by norm_num)
      have hδ2l : δ₂ ≤ (q₁.2.val - (p.2.val - ε₂ / 2)) / 2 :=
        div_le_div_of_nonneg_right (min_le_left _ _) (by norm_num)
      have hδ2r : δ₂ ≤ ((p.2.val + ε₂ / 2) - q₁.2.val) / 2 :=
        div_le_div_of_nonneg_right (min_le_right _ _) (by norm_num)
      refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
      · linarith [le_max_right (0 : ℝ) (q₁.1.val - δ₁), hb.1, hq11.1]
      · linarith [min_le_right (1 : ℝ) (q₁.1.val + δ₁), hb.2.1, hq11.2]
      · linarith [le_max_right (0 : ℝ) (q₁.2.val - δ₂), hb.2.2.1, hq12.1]
      · linarith [min_le_right (1 : ℝ) (q₁.2.val + δ₂), hb.2.2.2, hq12.2]
    refine ⟨{
      toFun := fun t ↦ ⟨(γ t, if t = 0 then z₁ else if t = 1 then z₂ else ppnNone),
        hγmem t, hbridge_mem t⟩
      continuous_toFun := (γ.continuous.prodMk hbridge_cont).subtype_mk _
      source' := Subtype.ext (Prod.ext γ.source (by simp))
      target' := Subtype.ext (Prod.ext γ.target (by simp))
    }, ?_⟩
    intro s t heq
    have h1 : γ s = γ t := congrArg (fun w : ((S₁ ×ˢ S₂) ×ˢ B : Set SqPPN) ↦ w.val.1) heq
    have h2 : (if s = 0 then z₁ else if s = 1 then z₂ else ppnNone) =
        (if t = 0 then z₁ else if t = 1 then z₂ else ppnNone) :=
      congrArg (fun w : ((S₁ ×ˢ S₂) ×ˢ B : Set SqPPN) ↦ w.val.2) heq
    by_cases hs1 : s = 1
    · by_cases ht1 : t = 1
      · exact hs1.trans ht1.symm
      · have ht_lt : t < 1 := Subtype.mk_lt_mk.mpr
          (lt_of_le_of_ne t.property.2 (fun h ↦ ht1 (Subtype.ext h)))
        have hγ0t : γ 0 = γ t :=
          γ.source.trans (γ.target.symm.trans ((congrArg γ hs1.symm).trans h1))
        have ht0 : (0 : I) = t := hγinj 0 t zero_lt_one ht_lt hγ0t
        subst hs1
        rw [← ht0] at h2
        simp only [one_ne_zero, ↓reduceIte] at h2
        exact absurd h2.symm hzne
    · by_cases ht1 : t = 1
      · have hs_lt : s < 1 := Subtype.mk_lt_mk.mpr
          (lt_of_le_of_ne s.property.2 (fun h ↦ hs1 (Subtype.ext h)))
        have hγs0 : γ s = γ 0 :=
          h1.trans ((congrArg γ ht1).trans (γ.target.trans γ.source.symm))
        have hs0 : s = 0 := hγinj s 0 hs_lt zero_lt_one hγs0
        subst ht1
        rw [hs0] at h2
        simp only [one_ne_zero, ↓reduceIte] at h2
        exact absurd h2 hzne
      · exact hγinj s t
          (Subtype.mk_lt_mk.mpr (lt_of_le_of_ne s.property.2 (fun h ↦ hs1 (Subtype.ext h))))
          (Subtype.mk_lt_mk.mpr (lt_of_le_of_ne t.property.2 (fun h ↦ ht1 (Subtype.ext h)))) h1
  · let seg : Path q₁ q₂ := {
      toFun := fun t ↦
        (⟨(1 - t.val) * q₁.1.val + t.val * q₂.1.val,
          by nlinarith [t.property.1, t.property.2, q₁.1.property.1, q₂.1.property.1],
          by nlinarith [t.property.1, t.property.2, q₁.1.property.2, q₂.1.property.2]⟩,
         ⟨(1 - t.val) * q₁.2.val + t.val * q₂.2.val,
          by nlinarith [t.property.1, t.property.2, q₁.2.property.1, q₂.2.property.1],
          by nlinarith [t.property.1, t.property.2, q₁.2.property.2, q₂.2.property.2]⟩)
      continuous_toFun := by
        refine Continuous.prodMk ?_ ?_
        · exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const |>.add
            (continuous_subtypeVal.mul continuous_const)).subtype_mk _
        · exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const |>.add
            (continuous_subtypeVal.mul continuous_const)).subtype_mk _
      source' := by ext <;> simp
      target' := by ext <;> simp
    }
    have hseg_mem : ∀ t : I, seg t ∈ S₁ ×ˢ S₂ := fun t ↦ by
      have h11 : p.1.val - ε₁ / 2 < q₁.1.val ∧ q₁.1.val < p.1.val + ε₁ / 2 := hq11
      have h21 : p.1.val - ε₁ / 2 < q₂.1.val ∧ q₂.1.val < p.1.val + ε₁ / 2 := hq21
      have h12 : p.2.val - ε₂ / 2 < q₁.2.val ∧ q₁.2.val < p.2.val + ε₂ / 2 := hq12
      have h22 : p.2.val - ε₂ / 2 < q₂.2.val ∧ q₂.2.val < p.2.val + ε₂ / 2 := hq22
      have hcvx : ∀ {lo hi x y u : ℝ}, lo < x → x < hi → lo < y → y < hi →
          0 ≤ u → u ≤ 1 → lo < (1 - u) * x + u * y ∧ (1 - u) * x + u * y < hi := by
        intro lo hi x y u hx1 hx2 hy1 hy2 hu0 hu1
        by_cases hu : u = 0
        · subst hu; simpa using ⟨hx1, hx2⟩
        · have hupos : 0 < u := lt_of_le_of_ne hu0 (Ne.symm hu)
          exact ⟨by nlinarith, by nlinarith⟩
      exact ⟨hcvx h11.1 h11.2 h21.1 h21.2 t.property.1 t.property.2,
        hcvx h12.1 h12.2 h22.1 h22.2 t.property.1 t.property.2⟩
    have hseg_inj : Function.Injective seg := by
      intro s t heq
      have h1 : (1 - s.val) * q₁.1.val + s.val * q₂.1.val =
          (1 - t.val) * q₁.1.val + t.val * q₂.1.val :=
        congrArg (fun w : I × I ↦ w.1.val) heq
      have h2 : (1 - s.val) * q₁.2.val + s.val * q₂.2.val =
          (1 - t.val) * q₁.2.val + t.val * q₂.2.val :=
        congrArg (fun w : I × I ↦ w.2.val) heq
      by_cases h1ne : q₂.1.val ≠ q₁.1.val
      · have : (s.val - t.val) * (q₂.1.val - q₁.1.val) = 0 := by linarith
        rcases mul_eq_zero.mp this with h | h
        · exact Subtype.ext (sub_eq_zero.mp h)
        · exact absurd (sub_eq_zero.mp h) h1ne
      · push Not at h1ne
        have h2ne : q₂.2.val ≠ q₁.2.val := fun h2eq ↦
          hq (Prod.ext (Subtype.ext h1ne.symm) (Subtype.ext h2eq.symm))
        have : (s.val - t.val) * (q₂.2.val - q₁.2.val) = 0 := by linarith
        rcases mul_eq_zero.mp this with h | h
        · exact Subtype.ext (sub_eq_zero.mp h)
        · exact absurd (sub_eq_zero.mp h) h2ne
    refine ⟨{
      toFun := fun t ↦ ⟨(seg t, if t = 0 then z₁ else if t = 1 then z₂ else ppnNone),
        hseg_mem t, hbridge_mem t⟩
      continuous_toFun := (seg.continuous.prodMk hbridge_cont).subtype_mk _
      source' := Subtype.ext (Prod.ext seg.source (by simp))
      target' := Subtype.ext (Prod.ext seg.target (by simp))
    }, fun s t heq ↦ hseg_inj (congrArg (fun w : ((S₁ ×ˢ S₂) ×ˢ B : Set SqPPN) ↦ w.val.1) heq)⟩

/-! ### Solutions to TBE-OP-10593, 10935, 10936, 11052, 11056 -/

/-- Solution to TBE-OP-10593. -/
theorem tbeOp10593 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10593 :=
  ⟨SqPPN, inferInstance, sqppn_fpp, sqppn_not_semiregular, sqppn_not_stronglyConnected⟩

/-- Solution to TBE-OP-10935. -/
theorem tbeOp10935 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10935 :=
  ⟨SqPPN, inferInstance, sqppn_injectivelyPathConnected, sqppn_fpp, sqppn_not_countablyMetacompact⟩

/-- Solution to TBE-OP-10936. -/
theorem tbeOp10936 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10936 :=
  ⟨SqPPN, inferInstance, sqppn_injectivelyPathConnected, sqppn_fpp, sqppn_not_countablyParacompact⟩

/-- Solution to TBE-OP-11052. -/
theorem tbeOp11052 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11052 :=
  ⟨SqPPN, inferInstance, sqppn_fpp, sqppn_locallyInjectivelyPathConnected,
      sqppn_not_countablyMetacompact⟩

/-- Solution to TBE-OP-11056. -/
theorem tbeOp11056 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11056 :=
  ⟨SqPPN, inferInstance, sqppn_fpp, sqppn_locallyInjectivelyPathConnected,
      sqppn_not_countablyParacompact⟩

end TopologyByExample.OpenProblems.Solutions.Batch36
