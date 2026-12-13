/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# TBE-OP-5483: contractible, dim ≤ 1, not countable-dispersion-set Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x132NotHasCountableDispersionSetAndContractibleAndDimAH5DC970`
using the geometric Cantor fan `{(t * f c, t) | c : ℕ → Bool, t ∈ [0, 1]} ⊆ ℝ × ℝ`, where
`f : (ℕ → Bool) → ℝ` is an embedding of the Cantor set into `ℝ`. The fan is compact Polish,
straight-line contractible to `(0, 0)`, has uncountably many pairwise disjoint open rays (so no
countable dispersion set), and splits into rational-height and irrational-height zero-dimensional
subspaces (giving covering dimension ≤ 1).
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5483

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open Set Topology TopologicalSpace

/-- A chosen topological embedding of the Cantor set `ℕ → Bool` into `ℝ`. -/
noncomputable def cantorEmb : (ℕ → Bool) → ℝ :=
  cantorSet_embeddableInRealLine.out.choose

private theorem isEmbedding_cantorEmb : IsEmbedding cantorEmb :=
  cantorSet_embeddableInRealLine.out.choose_spec

/-- The geometric Cantor fan map `(c, t) ↦ (t * cantorEmb c, t)`. -/
noncomputable def fanMap (p : (ℕ → Bool) × unitInterval) : ℝ × ℝ :=
  ((p.2 : ℝ) * cantorEmb p.1, (p.2 : ℝ))

private theorem continuous_fanMap : Continuous fanMap :=
  ((continuous_subtypeVal.comp continuous_snd).mul
    (isEmbedding_cantorEmb.continuous.comp continuous_fst)).prodMk
    (continuous_subtypeVal.comp continuous_snd)

/-- The geometric Cantor fan subset of `ℝ × ℝ`. -/
noncomputable def cantorFanSet : Set (ℝ × ℝ) := range fanMap

/-- The geometric Cantor fan subspace of `ℝ × ℝ`. -/
abbrev CantorFan : Type := cantorFanSet

private theorem isCompact_cantorFanSet : IsCompact cantorFanSet :=
  isCompact_range continuous_fanMap

private theorem isClosed_cantorFanSet : IsClosed cantorFanSet :=
  isCompact_cantorFanSet.isClosed

private theorem cantorFan_contractible : ContractibleSpace CantorFan := by
  let apex : CantorFan := ⟨(0, 0), ⟨(fun _ ↦ false, 0), by simp [fanMap]⟩⟩
  refine (contractible_iff_id_nullhomotopic CantorFan).2 ⟨apex, ⟨{
    toFun := fun p ↦ ⟨((1 - (p.1 : ℝ)) * p.2.val.1, (1 - (p.1 : ℝ)) * p.2.val.2), by
      rcases p.2.property with ⟨⟨c, t⟩, hct⟩
      have h1s : 0 ≤ 1 - (p.1 : ℝ) := by linarith [p.1.property.2]
      have h1s' : 1 - (p.1 : ℝ) ≤ 1 := by linarith [p.1.property.1]
      refine ⟨(c, ⟨(1 - (p.1 : ℝ)) * (t : ℝ), mul_nonneg h1s t.property.1,
        by nlinarith [t.property.1, t.property.2]⟩), ?_⟩
      change (((1 - (p.1 : ℝ)) * (t : ℝ)) * cantorEmb c, (1 - (p.1 : ℝ)) * (t : ℝ)) = _
      have h1 : p.2.val.1 = (t : ℝ) * cantorEmb c := congrArg Prod.fst hct.symm
      have h2 : p.2.val.2 = (t : ℝ) := congrArg Prod.snd hct.symm
      rw [h1, h2]
      ext <;> simp [mul_assoc]⟩
    continuous_toFun := by
      refine Continuous.subtype_mk ?_ _
      have h1 : Continuous fun p : unitInterval × CantorFan ↦ 1 - (p.1 : ℝ) :=
        continuous_const.sub (continuous_subtypeVal.comp continuous_fst)
      have h2 : Continuous fun p : unitInterval × CantorFan ↦ p.2.val :=
        continuous_subtypeVal.comp continuous_snd
      exact (h1.mul (continuous_fst.comp h2)).prodMk (h1.mul (continuous_snd.comp h2))
    map_zero_left := fun x ↦ by ext <;> simp
    map_one_left := fun x ↦ by ext <;> simp [apex]
  }⟩⟩

private theorem not_countable_cantor : ¬Countable (ℕ → Bool) := fun _ ↦ by
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ → Bool)
  let bad : ℕ → Bool := fun n ↦ !e n n
  obtain ⟨k, hk⟩ := he bad
  have hkk : e k k = !e k k := congrFun hk k
  cases h : e k k <;> simp [h] at hkk

private theorem cantorFan_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet CantorFan := by
  rintro ⟨D, hDc, hDtd⟩
  have hray_mem : ∀ (c : ℕ → Bool) (t : unitInterval),
      fanMap (c, t) ∈ cantorFanSet := fun c t ↦ ⟨(c, t), rfl⟩
  let ray (c : ℕ → Bool) : Set CantorFan :=
    {x : CantorFan | ∃ t : unitInterval, 0 < (t : ℝ) ∧ x.val = fanMap (c, t)}
  have hdisj : Pairwise fun c₁ c₂ ↦ Disjoint (ray c₁) (ray c₂) := by
    intro c₁ c₂ hne
    rw [disjoint_left]
    rintro x ⟨t₁, ht₁, h1⟩ ⟨t₂, ht₂, h2⟩
    have heq := h1.symm.trans h2
    have ht : (t₁ : ℝ) = (t₂ : ℝ) := congrArg Prod.snd heq
    have hf : (t₁ : ℝ) * cantorEmb c₁ = (t₂ : ℝ) * cantorEmb c₂ := congrArg Prod.fst heq
    rw [ht] at hf
    have hc : cantorEmb c₁ = cantorEmb c₂ := mul_left_cancel₀ (ne_of_gt (ht ▸ ht₁)) hf
    exact hne (isEmbedding_cantorEmb.injective hc)
  have hex : ∃ c : ℕ → Bool, Disjoint (ray c) D := by
    by_contra hall
    push Not at hall
    have hpick : ∀ c : ℕ → Bool, ∃ x : CantorFan, x ∈ ray c ∧ x ∈ D := fun c ↦
      not_disjoint_iff.1 (hall c)
    choose g hg_ray hg_D using hpick
    have hginj : Function.Injective g := fun c₁ c₂ heq ↦ by
      by_contra hne
      exact disjoint_left.1 (hdisj hne) (hg_ray c₁) (heq ▸ hg_ray c₂)
    have hsub : Countable (ℕ → Bool) := by
      have _ : Countable D := hDc.to_subtype
      exact Function.Injective.countable (f := fun c ↦ (⟨g c, hg_D c⟩ : D))
        (fun _ _ h ↦ hginj (congrArg Subtype.val h))
    exact not_countable_cantor hsub
  obtain ⟨c, hcd⟩ := hex
  have hsubD : ray c ⊆ Dᶜ := fun x hx ↦ disjoint_left.1 hcd hx
  have hconn : IsPreconnected (ray c) := by
    let φ : Ioc (0 : ℝ) 1 → CantorFan := fun t ↦
      ⟨fanMap (c, ⟨t.val, le_of_lt t.property.1, t.property.2⟩), hray_mem c _⟩
    have hφc : Continuous φ :=
      (continuous_fanMap.comp
        (continuous_const.prodMk (continuous_subtypeVal.subtype_mk _))).subtype_mk _
    have hEq : range φ = ray c := by
      ext x
      constructor
      · rintro ⟨t, rfl⟩
        exact ⟨⟨t.val, le_of_lt t.property.1, t.property.2⟩, t.property.1, rfl⟩
      · rintro ⟨t, ht, hx⟩
        exact ⟨⟨t.val, ht, t.property.2⟩, Subtype.ext hx.symm⟩
    have _ : PreconnectedSpace (Ioc (0 : ℝ) 1) :=
      isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ioc
    rw [← hEq]
    exact isPreconnected_range hφc
  have hsub : (ray c).Subsingleton := hDtd (ray c) hsubD hconn
  let p1 : CantorFan := ⟨fanMap (c, ⟨1 / 2, by norm_num, by norm_num⟩), hray_mem c _⟩
  let p2 : CantorFan := ⟨fanMap (c, 1), hray_mem c 1⟩
  have hp1 : p1 ∈ ray c := ⟨⟨1 / 2, by norm_num, by norm_num⟩, by norm_num, rfl⟩
  have hp2 : p2 ∈ ray c := ⟨1, zero_lt_one, rfl⟩
  have heq := congrArg (Prod.snd ∘ Subtype.val) (hsub hp1 hp2)
  norm_num [p1, p2, fanMap] at heq

private theorem irrat_zeroDimensional :
    ZeroDimensionalSpace {t : ℝ // ¬∃ q : ℚ, t = (q : ℝ)} := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen) (fun x U hxU hUo ↦ ?_)
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 hUo x hxU
  obtain ⟨q₁, hq₁1, hq₁2⟩ := exists_rat_btwn (sub_lt_self x.val hr)
  obtain ⟨q₂, hq₂1, hq₂2⟩ := exists_rat_btwn (lt_add_of_pos_right x.val hr)
  let C : Set {t : ℝ // ¬∃ q : ℚ, t = (q : ℝ)} :=
    {y | (q₁ : ℝ) < y.val ∧ y.val < (q₂ : ℝ)}
  have hCo : IsOpen C :=
    (isOpen_Ioo (a := (q₁ : ℝ)) (b := (q₂ : ℝ))).preimage continuous_subtypeVal
  have hCc : IsClosed C := by
    have hEq : C = Subtype.val ⁻¹' Icc (q₁ : ℝ) (q₂ : ℝ) := by
      ext y
      simp only [C, mem_ofPred_eq, mem_preimage, mem_Icc]
      refine ⟨fun ⟨h1, h2⟩ ↦ ⟨h1.le, h2.le⟩, fun ⟨h1, h2⟩ ↦ ⟨?_, ?_⟩⟩
      · exact lt_of_le_of_ne h1 (fun he ↦ y.property ⟨q₁, he.symm⟩)
      · exact lt_of_le_of_ne h2 (fun he ↦ y.property ⟨q₂, he⟩)
    rw [hEq]
    exact isClosed_Icc.preimage continuous_subtypeVal
  refine ⟨C, ⟨hCc, hCo⟩, ⟨hq₁2, hq₂1⟩, fun y ⟨hy1, hy2⟩ ↦ hball ?_⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
  constructor <;> linarith

private theorem prod_zeroDimensional {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [ZeroDimensionalSpace A] [ZeroDimensionalSpace B] : ZeroDimensionalSpace (A × B) := by
  have hA := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := A)).1 inferInstance
  have hB := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := B)).1 inferInstance
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen) (fun p U hpU hUo ↦ ?_)
  obtain ⟨V, W, hVo, hWo, hpV, hpW, hsub⟩ := isOpen_prod_iff.1 hUo p.1 p.2 hpU
  obtain ⟨C, hCcl, hpC, hCV⟩ := hA.exists_subset_of_mem_open hpV hVo
  obtain ⟨D, hDcl, hpD, hDW⟩ := hB.exists_subset_of_mem_open hpW hWo
  exact ⟨C ×ˢ D, hCcl.prod hDcl, ⟨hpC, hpD⟩, (Set.prod_mono hCV hDW).trans hsub⟩

private theorem isInducing_of_left_inv {A B C : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [TopologicalSpace C] {i : A → C} (hi : IsInducing i) {g : A → B} (hg : Continuous g)
    {h : B → C} (hh : Continuous h) (hinv : ∀ a, h (g a) = i a) : IsInducing g := by
  rw [isInducing_iff]
  refine le_antisymm hg.le_induced ?_
  intro U hUo
  rw [hi.isOpen_iff] at hUo
  obtain ⟨V, hVo, rfl⟩ := hUo
  refine ⟨h ⁻¹' V, hVo.preimage hh, ?_⟩
  ext a
  simp [hinv a]

private theorem cantorFan_dimAtMostOne : DimAtMostOneSpace CantorFan := by
  let S₁ : Set CantorFan := {p | ∃ q : ℚ, p.val.2 = (q : ℝ)}
  let S₂ : Set CantorFan := {p | ¬∃ q : ℚ, p.val.2 = (q : ℝ)}
  have hcov : S₁ ∪ S₂ = univ := by
    ext p; exact ⟨fun _ ↦ trivial, fun _ ↦ em _⟩
  have hRangeZD : ZeroDimensionalSpace (range cantorEmb) :=
    (Homeomorph.zeroDimensionalSpace_iff isEmbedding_cantorEmb.toHomeomorph.symm).2 inferInstance
  have hS₁ : ZeroDimensionalSpace S₁ := by
    let e : ℕ ≃ ℚ := (Denumerable.eqv ℚ).symm
    let D : ℕ → Set S₁ := fun n ↦ {p : S₁ | p.val.val.2 = ((e n : ℚ) : ℝ)}
    have hDc : ∀ n, IsClosed (D n) := fun n ↦
      isClosed_eq (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal))
        continuous_const
    have hDcov : (⋃ n, D n) = univ := by
      ext p
      simp only [mem_iUnion, D, mem_ofPred_eq, mem_univ, iff_true]
      obtain ⟨q, hq⟩ := p.property
      exact ⟨e.symm q, by simpa using hq⟩
    have hDzd : ∀ n, ZeroDimensionalSpace (D n) := fun n ↦ by
      by_cases h0 : (e n : ℝ) = 0
      · have _ : Subsingleton (D n) := ⟨fun a b ↦ by
          apply Subtype.ext; apply Subtype.ext; apply Subtype.ext
          rcases a.val.val.property with ⟨⟨ca, ta⟩, ha⟩
          rcases b.val.val.property with ⟨⟨cb, tb⟩, hb⟩
          have hta : (ta : ℝ) = 0 := by
            have := congrArg Prod.snd ha
            rw [a.property, h0] at this; exact this
          have htb : (tb : ℝ) = 0 := by
            have := congrArg Prod.snd hb
            rw [b.property, h0] at this; exact this
          rw [← ha, ← hb]
          simp [fanMap, hta, htb]⟩
        rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
        refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen) ?_
        exact fun x U hxU _ ↦ ⟨univ, isClopen_univ, trivial,
          fun y _ ↦ Subsingleton.elim y x ▸ hxU⟩
      · let g : D n → range cantorEmb := fun p ↦ ⟨p.val.val.val.1 / (e n : ℝ), by
          rcases p.val.val.property with ⟨⟨c, t⟩, hct⟩
          have ht : (t : ℝ) = (e n : ℝ) := (congrArg Prod.snd hct).trans p.property
          have h1 : p.val.val.val.1 = (e n : ℝ) * cantorEmb c := by
            rw [← hct]; simp [fanMap, ht]
          exact ⟨c, by rw [h1, mul_div_cancel_left₀ _ h0]⟩⟩
        have hg : Continuous g :=
          (((continuous_fst.comp (continuous_subtypeVal.comp
            (continuous_subtypeVal.comp continuous_subtypeVal))).div_const _)).subtype_mk _
        let h : range cantorEmb → ℝ × ℝ := fun y ↦ ((e n : ℝ) * y.val, (e n : ℝ))
        have hh : Continuous h :=
          (continuous_const.mul continuous_subtypeVal).prodMk continuous_const
        have hi : IsInducing (fun p : D n ↦ p.val.val.val) :=
          IsInducing.subtypeVal.comp (IsInducing.subtypeVal.comp IsInducing.subtypeVal)
        have hind : IsInducing g := isInducing_of_left_inv hi hg hh fun p ↦ by
          ext
          · simp [h, g, mul_div_cancel₀ _ h0]
          · exact p.property.symm
        exact zeroDimensionalSpace_of_isInducing hind
    exact zeroDimensionalSpace_of_countable_isClosed_union D hDc hDcov hDzd
  have hS₂ : ZeroDimensionalSpace S₂ := by
    let Irr := {t : ℝ // ¬∃ q : ℚ, t = (q : ℝ)}
    have _ : ZeroDimensionalSpace Irr := irrat_zeroDimensional
    have _ : ZeroDimensionalSpace (range cantorEmb × Irr) := prod_zeroDimensional
    let g : S₂ → range cantorEmb × Irr := fun p ↦
      (⟨p.val.val.1 / p.val.val.2, by
        rcases p.val.property with ⟨⟨c, t⟩, hct⟩
        have h2 : p.val.val.2 = (t : ℝ) := (congrArg Prod.snd hct).symm
        have ht0 : (t : ℝ) ≠ 0 := fun h ↦ p.property ⟨0, by rw [h2, h]; simp⟩
        have h1 : p.val.val.1 = (t : ℝ) * cantorEmb c := (congrArg Prod.fst hct).symm
        exact ⟨c, by rw [h1, h2, mul_div_cancel_left₀ _ ht0]⟩⟩,
       ⟨p.val.val.2, p.property⟩)
    have hg : Continuous g := by
      have hp : Continuous fun p : S₂ ↦ p.val.val :=
        continuous_subtypeVal.comp continuous_subtypeVal
      have hne : ∀ p : S₂, p.val.val.2 ≠ 0 := fun p h ↦ p.property ⟨0, by simpa using h⟩
      refine Continuous.prodMk ?_ ((continuous_snd.comp hp).subtype_mk _)
      exact ((continuous_fst.comp hp).div (continuous_snd.comp hp) hne).subtype_mk _
    let h : range cantorEmb × Irr → ℝ × ℝ := fun z ↦ (z.2.val * z.1.val, z.2.val)
    have hh : Continuous h :=
      ((continuous_subtypeVal.comp continuous_snd).mul
        (continuous_subtypeVal.comp continuous_fst)).prodMk
        (continuous_subtypeVal.comp continuous_snd)
    have hi : IsInducing (fun p : S₂ ↦ p.val.val) :=
      IsInducing.subtypeVal.comp IsInducing.subtypeVal
    have hind : IsInducing g := isInducing_of_left_inv hi hg hh fun p ↦ by
      have hne : p.val.val.2 ≠ 0 := fun h0 ↦ p.property ⟨0, by simpa using h0⟩
      ext
      · simp [h, g, mul_div_cancel₀ _ hne]
      · simp [h, g]
    exact zeroDimensionalSpace_of_isInducing hind
  exact dimAtMostOne_of_union_two_zeroDimensional S₁ S₂ hcov

/-- TBE-OP-5483: the geometric Cantor fan is a contractible Polish space of dimension ≤ 1 without a
countable dispersion set. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x132NotHasCountableDispersionSetAndContractibleAndDimAH5DC970 :=
  by
  have _ : IsCompletelyMetrizableSpace CantorFan :=
    isClosed_cantorFanSet.isCompletelyMetrizableSpace
  exact ⟨CantorFan, inferInstance, inferInstance, cantorFan_contractible, cantorFan_dimAtMostOne,
    cantorFan_not_hasCountableDispersionSet, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5483
