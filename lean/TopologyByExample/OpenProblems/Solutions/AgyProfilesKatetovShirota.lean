/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Order.Prod.Lex.Basic
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.Theorems.CompatibleGroupSeparation
public import TopologyByExample.Theorems.NonRealcompactMeasurable
public import TopologyByExample.Theorems.Submetrizable

/-!
# Katětov–Shirota measurable-cardinal equivalences

This module proves two general ZFC theorems and derives nine open-problem equivalences merged into
`¬ TBE-OP-4886` (`¬ DiscreteSpacesRealcompact`):

1. **Submetrizable Tychonoff Katětov–Shirota theorem:** Every completely regular submetrizable
   space whose cardinality lies below every measurable cardinal is realcompact. Given a
   real-convergent ultrafilter `F`, the coarser metrizable topology forces `F` to converge to a
   point `x` in the metric `d`; if `F` failed to converge to `x` in the finer topology, complete
   regularity would yield `g ∈ C(X, ℝ)` with `g x = 0` and `g → 1` along `F`, so
   `y ↦ (d y x + |g y - 1|)⁻¹` would be continuous on `X` yet diverge along `F`.
   This establishes equivalence with `¬ TBE-OP-4886` for the eight submetrizable problems
   `TBE-OP-7175`, `7389`, `7477`, `7485`, `7488`, `7503`, `7505`, and `7644`.

2. **Extremally disconnected linearly orderable spaces are discrete:** For any point `x` in an
   extremally disconnected LOTS, if `x ∈ closure (Iio x)` then `Iio x` has a cofinal well-ordered
   subset `C` with no maximum; colouring `C` in `Fin 4` by well-founded recursion splits `Iio x`
   into two disjoint open unions of intervals whose closures both contain `x`, contradicting
   extremal disconnectedness. Dually `x ∉ closure (Ioi x)`, so `{x}` is open.
   This establishes equivalence with `¬ TBE-OP-4886` for `TBE-OP-7508`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesKatetovShirota

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

/-! ### Equivalence with `¬ DiscreteSpacesRealcompact` -/

private theorem not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable :
    ¬ DiscreteSpacesRealcompact ↔ ∃ A : Type, ¬ BelowMeasurable A := by
  have h : DiscreteSpacesRealcompact ↔ ∀ A : Type, BelowMeasurable A := by
    constructor
    · intro h A
      let : TopologicalSpace A := ⊥
      have : DiscreteTopology A := ⟨rfl⟩
      exact realcompactSpace_iff_belowMeasurable_of_discrete.mp (h A inferInstance)
    · intro h X _ _
      exact realcompactSpace_iff_belowMeasurable_of_discrete.mpr (h X)
  rw [h]
  push Not
  rfl

private theorem t2_of_metrizable {X : Type*} [TopologicalSpace X] [MetrizableSpace X] :
    T2Space X := by
  let := metrizableSpaceMetric X
  infer_instance

private theorem t2Space_of_submetrizableSpace {X : Type*} [τ : TopologicalSpace X]
    [hsub : SubmetrizableSpace X] : T2Space X := by
  obtain ⟨t, hle, hmet⟩ := hsub.exists_metrizable_le
  have ht2 : @T2Space X t := @t2_of_metrizable X t hmet
  exact @T2Space.mk X τ fun x y hxy ↦ by
    obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := @t2_separation X t ht2 x y hxy
    exact ⟨u, v, hle u hu, hle v hv, hxu, hyv, huv⟩

private theorem exists_dist_of_metrizable {X : Type*} [TopologicalSpace X] [MetrizableSpace X]
    (x : X) :
    ∃ d : X → ℝ, Continuous d ∧ (∀ y, 0 ≤ d y) ∧ (∀ y, d y = 0 ↔ y = x) ∧
      Tendsto d (𝓝 x) (𝓝 0) := by
  let := metrizableSpaceMetric X
  refine ⟨fun y ↦ dist y x, continuous_id.dist continuous_const, fun _ ↦ dist_nonneg,
    fun _ ↦ dist_eq_zero, ?_⟩
  have hcont : Continuous (fun y : X ↦ dist y x) := continuous_id.dist continuous_const
  simpa [dist_self] using hcont.tendsto x

private theorem exists_tendsto_dist_of_submetrizable {X : Type*} [τ : TopologicalSpace X]
    [hsub : SubmetrizableSpace X] (hX : BelowMeasurable X) {F : Filter X} [F.NeBot]
    (hF : @RealConvergent X τ F) :
    ∃ (x : X) (d : X → ℝ), @Continuous X ℝ τ _ d ∧ (∀ y, 0 ≤ d y) ∧ (∀ y, d y = 0 ↔ y = x) ∧
      Tendsto d F (𝓝 0) := by
  obtain ⟨t, hle, hmet⟩ := hsub.exists_metrizable_le
  have hreal_t : @RealcompactSpace X t :=
    @realcompactSpace_of_metrizable_of_belowMeasurable X t hmet hX
  have hid : @Continuous X X τ t id := continuous_id_of_le hle
  obtain ⟨x, hx_t⟩ :=
    @RealConvergent.exists_tendsto_of_realcompactSpace X τ F _ hF X t hreal_t id hid
  obtain ⟨d, hd_cont_t, hd_nonneg, hd_zero, hd_tend_t⟩ := @exists_dist_of_metrizable X t hmet x
  exact ⟨x, d, @continuous_def X ℝ τ _ d |>.mpr fun s hs ↦ hle _ (hd_cont_t.isOpen_preimage s hs),
    hd_nonneg, hd_zero, hd_tend_t.comp hx_t⟩

/-! ### Katětov–Shirota theorem for submetrizable Tychonoff spaces -/

/-- Every completely regular submetrizable space whose cardinality lies below every measurable
cardinal is realcompact. -/
theorem realcompactSpace_of_submetrizable_of_belowMeasurable {X : Type*} [τ : TopologicalSpace X]
    [CompletelyRegularSpace X] [hsub : SubmetrizableSpace X] (hX : BelowMeasurable X) :
    RealcompactSpace X := by
  have : T2Space X := t2Space_of_submetrizableSpace
  have : T0Space X := inferInstance
  have : T35Space X := {}
  refine RealcompactSpace.of_real_ultrafilters fun F hF ↦ ?_
  obtain ⟨x, d, hd_cont, hd_nonneg, hd_zero, hd_tend⟩ :=
    exists_tendsto_dist_of_submetrizable hX hF
  refine ⟨x, ?_⟩
  rw [le_nhds_iff]
  intro U hxU hUo
  by_contra hUF
  have hUc : Uᶜ ∈ F := F.compl_mem_iff_notMem.mpr hUF
  obtain ⟨g, hg_cont, hgx, hgU⟩ :=
    CompletelyRegularSpace.completely_regular_isOpen x U hUo hxU
  have hg_one : ∀ y ∈ Uᶜ, (g y : ℝ) = 1 := fun y hy ↦ by
    have := hgU hy
    simpa using congrArg Subtype.val this
  have hg_tend : Tendsto (fun y ↦ (g y : ℝ)) (F : Filter X) (𝓝 1) :=
    tendsto_nhds_of_eventually_eq (Filter.mem_of_superset hUc hg_one)
  let k : X → ℝ := fun y ↦ d y + |(g y : ℝ) - 1|
  have hk_cont : Continuous k :=
    hd_cont.add (((continuous_subtypeVal.comp hg_cont).sub continuous_const).abs)
  have hk_ne : ∀ y : X, k y ≠ 0 := fun y hy ↦ by
    have hd0 : 0 ≤ d y := hd_nonneg y
    have ha0 : 0 ≤ |(g y : ℝ) - 1| := abs_nonneg _
    have hdist0 : d y = 0 := by linarith
    have habs0 : |(g y : ℝ) - 1| = 0 := by linarith
    have hyx : y = x := (hd_zero y).mp hdist0
    have hgy1 : (g y : ℝ) = 1 := sub_eq_zero.mp (abs_eq_zero.mp habs0)
    have hgx0 : (g x : ℝ) = 0 := by simpa using congrArg Subtype.val hgx
    rw [hyx, hgx0] at hgy1
    exact zero_ne_one hgy1
  have hk_tend : Tendsto k (F : Filter X) (𝓝 0) := by
    have hsub_tend : Tendsto (fun y ↦ |(g y : ℝ) - 1|) (F : Filter X) (𝓝 |(1 : ℝ) - 1|) :=
      (hg_tend.sub tendsto_const_nhds).abs
    simpa [k] using hd_tend.add hsub_tend
  obtain ⟨L, hL⟩ := hF ⟨fun y ↦ (k y)⁻¹, hk_cont.inv₀ hk_ne⟩
  have hprod : Tendsto (fun y ↦ k y * (k y)⁻¹) (F : Filter X) (𝓝 (0 * L)) := hk_tend.mul hL
  simp only [mul_inv_cancel₀ (hk_ne _), zero_mul] at hprod
  exact one_ne_zero (tendsto_nhds_unique tendsto_const_nhds hprod)

/-! ### Complete regularity helpers -/

private theorem completelyRegularSpace_of_locallyCompact_t2 {X : Type*} [TopologicalSpace X]
    [LocallyCompactSpace X] [T2Space X] : CompletelyRegularSpace X := by
  have : CompactSpace (OnePoint X) := inferInstance
  have : T2Space (OnePoint X) := inferInstance
  have : NormalSpace (OnePoint X) := inferInstance
  have : CompletelyRegularSpace (OnePoint X) := inferInstance
  exact (OnePoint.isOpenEmbedding_coe (X := X)).isEmbedding.isInducing.completelyRegularSpace

private theorem completelyRegularSpace_of_zeroDimensional {X : Type*} [TopologicalSpace X]
    [hzd : ZeroDimensionalSpace X] : CompletelyRegularSpace X := by
  refine ⟨fun x s hs hxs ↦ ?_⟩
  obtain ⟨U, ⟨hUcl, hxU⟩, hUs⟩ :=
    (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp hzd x).mem_iff.mp
      (hs.isOpen_compl.mem_nhds hxs)
  classical
  let f : X → unitInterval := fun y ↦ if y ∈ U then 0 else 1
  have hf : Continuous f := by
    rw [continuous_def]
    intro V _
    have hpre : f ⁻¹' V =
        (if (0 : unitInterval) ∈ V then U else ∅) ∪
        (if (1 : unitInterval) ∈ V then Uᶜ else ∅) := by
      ext y
      by_cases hy : y ∈ U <;> simp [f, hy]
    rw [hpre]
    refine IsOpen.union ?_ ?_
    · split_ifs
      · exact hUcl.isOpen
      · exact isOpen_empty
    · split_ifs
      · exact hUcl.isClosed.isOpen_compl
      · exact isOpen_empty
  refine ⟨f, hf, by simp [f, hxU], fun y hy ↦ ?_⟩
  have hyU : y ∉ U := fun h ↦ hUs h hy
  simp [f, hyU]

/-! ### Discrete LOTS and discrete topological group witnesses -/

private theorem orderTopology_lex_discrete {A : Type} :
    ∃ (τ : TopologicalSpace (A ×ₗ ℤ)) (o : LinearOrder (A ×ₗ ℤ)),
      @OrderTopology (A ×ₗ ℤ) τ o.toPreorder ∧ @DiscreteTopology (A ×ₗ ℤ) τ := by
  classical
  let : LinearOrder A := linearOrderOfSTO WellOrderingRel
  let : TopologicalSpace (A ×ₗ ℤ) := Preorder.topology (A ×ₗ ℤ)
  have hord : OrderTopology (A ×ₗ ℤ) := ⟨rfl⟩
  have hdisc : DiscreteTopology (A ×ₗ ℤ) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro p
    obtain ⟨⟨a, k⟩, rfl⟩ : ∃ x : A × ℤ, toLex x = p := ⟨ofLex p, rfl⟩
    have hEq : ({toLex (a, k)} : Set (A ×ₗ ℤ)) = Ioo (toLex (a, k - 1)) (toLex (a, k + 1)) := by
      ext q
      obtain ⟨⟨b, m⟩, rfl⟩ : ∃ y : A × ℤ, toLex y = q := ⟨ofLex q, rfl⟩
      simp only [mem_singleton_iff, mem_Ioo, Prod.Lex.lt_iff, ofLex_toLex]
      constructor
      · intro hEq
        have hba : b = a := congrArg (fun x : A ×ₗ ℤ ↦ (ofLex x).1) hEq
        have hmk : m = k := congrArg (fun x : A ×ₗ ℤ ↦ (ofLex x).2) hEq
        subst hba hmk
        exact ⟨Or.inr ⟨rfl, by omega⟩, Or.inr ⟨rfl, by omega⟩⟩
      · rintro ⟨h1, h2⟩
        have hab : a = b := by
          rcases h1 with hlt | ⟨rfl, _⟩
          · rcases h2 with hlt2 | ⟨rfl, _⟩
            · exact (lt_asymm hlt hlt2).elim
            · exact (lt_irrefl b hlt).elim
          · rfl
        subst hab
        have hkm : m = k := by
          rcases h1 with hlt | ⟨_, hm1⟩
          · exact (lt_irrefl a hlt).elim
          · rcases h2 with hlt2 | ⟨_, hm2⟩
            · exact (lt_irrefl a hlt2).elim
            · omega
        subst hkm
        rfl
    rw [hEq]
    exact isOpen_Ioo
  exact ⟨inferInstance, inferInstance, hord, hdisc⟩

private theorem not_realcompactSpace_lex_discrete {A : Type} (hA : ¬ BelowMeasurable A) :
    ∃ (X : Type) (τ : TopologicalSpace X) (o : LinearOrder X),
      @OrderTopology X τ o.toPreorder ∧ @DiscreteTopology X τ ∧ ¬ @RealcompactSpace X τ := by
  obtain ⟨τ, o, hord, hdisc⟩ := orderTopology_lex_discrete (A := A)
  refine ⟨A ×ₗ ℤ, τ, o, hord, hdisc, fun hrc ↦ hA ?_⟩
  have hbm : BelowMeasurable (A ×ₗ ℤ) :=
    @realcompactSpace_iff_belowMeasurable_of_discrete (A ×ₗ ℤ) τ hdisc |>.mp hrc
  exact BelowMeasurable.of_le
    (Cardinal.mk_le_of_injective (f := fun a : A ↦ toLex (a, (0 : ℤ)))
      fun a b h ↦ congrArg (fun p ↦ (ofLex p).1) h) hbm

private theorem not_realcompactSpace_group_discrete {A : Type} (hA : ¬ BelowMeasurable A) :
    ∃ (X : Type) (τ : TopologicalSpace X),
      @AdmitsTopologicalGroupStructure X τ ∧ @DiscreteTopology X τ ∧ ¬ @RealcompactSpace X τ := by
  let G := Multiplicative (A →₀ ℤ)
  let τ : TopologicalSpace G := ⊥
  have hdisc : @DiscreteTopology G τ := ⟨rfl⟩
  have hgrp : @IsTopologicalGroup G τ inferInstance := by
    let : TopologicalSpace G := τ
    exact { continuous_mul := continuous_of_discreteTopology
            continuous_inv := continuous_of_discreteTopology }
  have hadm : @AdmitsTopologicalGroupStructure G τ := ⟨⟨inferInstance, hgrp⟩⟩
  refine ⟨G, τ, hadm, hdisc, fun hrc ↦ hA ?_⟩
  have hbm : BelowMeasurable G :=
    @realcompactSpace_iff_belowMeasurable_of_discrete G τ hdisc |>.mp hrc
  have hinj : Function.Injective (fun a : A ↦ Multiplicative.ofAdd (Finsupp.single a (1 : ℤ))) := by
    intro a b h
    have h' : Finsupp.single a (1 : ℤ) = Finsupp.single b (1 : ℤ) :=
      Multiplicative.ofAdd.injective h
    exact (Finsupp.single_left_inj (one_ne_zero : (1 : ℤ) ≠ 0)).mp h'
  exact BelowMeasurable.of_le (Cardinal.mk_le_of_injective hinj) hbm

/-! ### Extremally disconnected LOTS are discrete -/

/-- In an extremally disconnected linearly ordered topological space, no point lies in the closure
of its strict lower ray `Iio x`. -/
private theorem not_mem_closure_Iio_of_extremallyDisconnected {X : Type*} [TopologicalSpace X]
    [LinearOrder X] [OrderTopology X] [ExtremallyDisconnected X] (x : X) :
    x ∉ closure (Iio x) := by
  classical
  intro hx_cl
  have hno_max : ∀ a < x, ∃ b, a < b ∧ b < x := by
    intro a ha
    have hne : (Ioi a ∩ Iio x).Nonempty :=
      mem_closure_iff.mp hx_cl (Ioi a) isOpen_Ioi ha
    obtain ⟨b, hba, hbx⟩ := hne
    exact ⟨b, hba, hbx⟩
  obtain ⟨y₀, hy₀⟩ : ∃ y, y < x := by
    obtain ⟨y, _, hy⟩ := mem_closure_iff.mp hx_cl univ isOpen_univ (mem_univ x)
    exact ⟨y, hy⟩
  -- Build a cofinal well-ordered subset `C ⊆ Iio x` via left-to-right maxima of `WellOrderingRel`.
  let hwfW : WellFounded (WellOrderingRel (α := X)) :=
    (inferInstance : IsWellOrder X WellOrderingRel).wf
  let C : Set X := {y | y < x ∧ ∀ z, z < x → WellOrderingRel z y → z < y}
  have hC_sub : ∀ c : C, c.val < x := fun c ↦ c.property.1
  have hC_wf : WellFounded (fun a b : C ↦ a < b) := by
    refine ⟨fun c ↦ ?_⟩
    suffices ∀ y : X, ∀ hy : y ∈ C, Acc (fun a b : C ↦ a < b) ⟨y, hy⟩ from this c.val c.property
    intro y
    refine hwfW.induction (C := fun y ↦ ∀ hy : y ∈ C, Acc (fun a b : C ↦ a < b) ⟨y, hy⟩) y
      fun y ih hy ↦ Acc.intro _ fun b hby ↦ ?_
    have hrel : WellOrderingRel b.val y := by
      rcases @trichotomous _ WellOrderingRel _ b.val y with h | heq | h
      · exact h
      · exact False.elim (ne_of_lt hby (Subtype.ext heq))
      · exact False.elim (lt_asymm hby (b.property.2 y hy.1 h))
    exact ih b.val hrel b.property
  have hC_cofinal : ∀ a < x, ∃ c : C, a ≤ c.val := by
    intro a ha
    let S : Set X := {w | a ≤ w ∧ w < x}
    have hSne : S.Nonempty := ⟨a, le_rfl, ha⟩
    let w := hwfW.min S hSne
    have hwS : w ∈ S := hwfW.min_mem S hSne
    refine ⟨⟨w, hwS.2, fun z hzx hzw ↦ ?_⟩, hwS.1⟩
    by_contra hle
    have haw : a ≤ z := hwS.1.trans (not_lt.mp hle)
    exact hwfW.not_lt_min S ⟨haw, hzx⟩ hzw
  have hC_no_max : ∀ c : C, ∃ d : C, c < d := by
    intro c
    obtain ⟨b, hcb, hbx⟩ := hno_max c.val (hC_sub c)
    obtain ⟨d, hbd⟩ := hC_cofinal b hbx
    exact ⟨d, show c.val < d.val from lt_of_lt_of_le hcb hbd⟩
  let succ : C → C := fun c ↦ hC_wf.min {d : C | c < d} (hC_no_max c)
  have hlt_succ : ∀ c : C, c < succ c := fun c ↦
    hC_wf.min_mem {d : C | c < d} (hC_no_max c)
  have hsucc_le : ∀ {c d : C}, c < d → succ c ≤ d := fun {c d} hcd ↦ by
    by_contra hlt
    exact hC_wf.not_lt_min {e : C | c < e} hcd (not_le.mp hlt)
  -- Colour `C` in `Fin 4` by well-founded recursion so `col (succ c) = col c + 1`.
  let col : C → Fin 4 := hC_wf.fix fun c rec ↦
    if h : ∃ p : C, succ p = c then
      rec h.choose (lt_of_lt_of_eq (hlt_succ h.choose) h.choose_spec) + 1
    else
      0
  have hcol_succ : ∀ c : C, col (succ c) = col c + 1 := by
    intro c
    dsimp only [col]
    rw [WellFounded.fix_eq]
    have hex : ∃ p : C, succ p = succ c := ⟨c, rfl⟩
    simp only [hex, ↓reduceDIte]
    have heq : hex.choose = c := by
      have hspec : succ hex.choose = succ c := hex.choose_spec
      rcases lt_trichotomy hex.choose c with hlt | heq | hgt
      · exfalso
        have h1 : succ hex.choose ≤ c := hsucc_le hlt
        rw [hspec] at h1
        exact not_lt_of_ge h1 (hlt_succ c)
      · exact heq
      · exfalso
        have h1 : succ c ≤ hex.choose := hsucc_le hgt
        exact not_lt_of_ge (le_of_eq_of_le hspec h1) (hlt_succ hex.choose)
    exact congrArg (· + 1) (congrArg col heq)
  let U : Set X := ⋃ c ∈ {c : C | col c = 0}, Ioo c.val (succ (succ c)).val
  let V : Set X := ⋃ c ∈ {c : C | col c = 2}, Ioo c.val (succ (succ c)).val
  have hUo : IsOpen U := isOpen_biUnion fun _ _ ↦ isOpen_Ioo
  have hVo : IsOpen V := isOpen_biUnion fun _ _ ↦ isOpen_Ioo
  have hdisj : Disjoint U V := by
    rw [Set.disjoint_left]
    intro y hyU hyV
    simp only [U, V, mem_iUnion, mem_ofPred_eq, mem_Ioo] at hyU hyV
    obtain ⟨c₁, hc₁, hy1a, hy1b⟩ := hyU
    obtain ⟨c₂, hc₂, hy2a, hy2b⟩ := hyV
    rcases lt_trichotomy c₁ c₂ with hlt | rfl | hgt
    · have hle1 : succ c₁ ≤ c₂ := hsucc_le hlt
      have hne1 : succ c₁ ≠ c₂ := by
        intro heq
        have := hcol_succ c₁
        rw [heq, hc₁, hc₂] at this
        exact absurd this (by decide)
      have hle2 : succ (succ c₁) ≤ c₂ := hsucc_le (lt_of_le_of_ne hle1 hne1)
      exact not_lt_of_ge (hle2 : (succ (succ c₁)).val ≤ c₂.val) (hy2a.trans hy1b)
    · rw [hc₁] at hc₂
      exact absurd hc₂ (by decide)
    · have hle1 : succ c₂ ≤ c₁ := hsucc_le hgt
      have hne1 : succ c₂ ≠ c₁ := by
        intro heq
        have := hcol_succ c₂
        rw [heq, hc₂, hc₁] at this
        exact absurd this (by decide)
      have hle2 : succ (succ c₂) ≤ c₁ := hsucc_le (lt_of_le_of_ne hle1 hne1)
      exact not_lt_of_ge (hle2 : (succ (succ c₂)).val ≤ c₁.val) (hy1a.trans hy2b)
  -- Show `x ∈ closure U` and `x ∈ closure V`.
  have hx_in_cl : ∀ target : Fin 4,
      x ∈ closure (⋃ c ∈ {c : C | col c = target}, Ioo c.val (succ (succ c)).val) := by
    intro target
    rw [mem_closure_iff]
    intro W hWo hxW
    obtain ⟨a, hax, hsub⟩ : ∃ a < x, Ioo a x ⊆ W := by
      have hnhds : W ∈ 𝓝[<] x := nhdsWithin_le_nhds (hWo.mem_nhds hxW)
      exact (mem_nhdsLT_iff_exists_Ioo_subset' hy₀).mp hnhds
    obtain ⟨c₀, hac₀⟩ := hC_cofinal a hax
    have hhit : ∃ c : C, c₀ ≤ c ∧ col c = target := by
      let c₁ := succ c₀
      let c₂ := succ c₁
      let c₃ := succ c₂
      have h1 : col c₁ = col c₀ + 1 := hcol_succ c₀
      have h2 : col c₂ = col c₀ + 2 := by rw [hcol_succ c₁, h1, add_assoc]; rfl
      have h3 : col c₃ = col c₀ + 3 := by rw [hcol_succ c₂, h2, add_assoc]; rfl
      have hsub4 : ∀ u v : Fin 4, v = u ∨ v = u + 1 ∨ v = u + 2 ∨ v = u + 3 := by decide
      rcases hsub4 (col c₀) target with h | h | h | h
      · exact ⟨c₀, le_rfl, h.symm⟩
      · exact ⟨c₁, (hlt_succ c₀).le, h1.trans h.symm⟩
      · exact ⟨c₂, ((hlt_succ c₀).trans (hlt_succ c₁)).le, h2.trans h.symm⟩
      · exact ⟨c₃, (((hlt_succ c₀).trans (hlt_succ c₁)).trans (hlt_succ c₂)).le, h3.trans h.symm⟩
    obtain ⟨c, hc₀c, hcolc⟩ := hhit
    refine ⟨(succ c).val, hsub ⟨?_, hC_sub (succ c)⟩, ?_⟩
    · exact lt_of_le_of_lt (hac₀.trans hc₀c) (hlt_succ c)
    · exact mem_biUnion hcolc ⟨hlt_succ c, hlt_succ (succ c)⟩
  have hxU : x ∈ closure U := hx_in_cl 0
  have hxV : x ∈ closure V := hx_in_cl 2
  have hclU_open : IsOpen (closure U) := ExtremallyDisconnected.open_closure U hUo
  have hcl_disj : Disjoint (closure U) V := by
    rw [Set.disjoint_left]
    intro y hyU hyV
    have ⟨z, hzV, hzU⟩ := mem_closure_iff.mp hyU V hVo hyV
    exact Set.disjoint_left.mp hdisj hzU hzV
  obtain ⟨y, hyU, hyV⟩ := mem_closure_iff.mp hxV (closure U) hclU_open hxU
  exact Set.disjoint_left.mp hcl_disj hyU hyV

/-- Every extremally disconnected linearly ordered topological space is discrete. -/
theorem discreteTopology_of_extremallyDisconnected_orderTopology {X : Type*} [TopologicalSpace X]
    [LinearOrder X] [OrderTopology X] [ExtremallyDisconnected X] : DiscreteTopology X := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  have hleft : x ∉ closure (Iio x) := not_mem_closure_Iio_of_extremallyDisconnected x
  have hright : x ∉ closure (Ioi x) := by
    have hed : ExtremallyDisconnected Xᵒᵈ :=
      ⟨fun U hU ↦ @ExtremallyDisconnected.open_closure X _ _ U hU⟩
    exact @not_mem_closure_Iio_of_extremallyDisconnected Xᵒᵈ _ _ _ hed (OrderDual.toDual x)
  have heq : ({x} : Set X) = (closure (Iio x))ᶜ ∩ (closure (Ioi x))ᶜ := by
    ext y
    simp only [mem_singleton_iff, mem_inter_iff, mem_compl_iff]
    constructor
    · rintro rfl
      exact ⟨hleft, hright⟩
    · rintro ⟨h1, h2⟩
      rcases lt_trichotomy y x with hlt | rfl | hgt
      · exact False.elim (h1 (subset_closure hlt))
      · rfl
      · exact False.elim (h2 (subset_closure hgt))
  rw [heq]
  exact isClosed_closure.isOpen_compl.inter isClosed_closure.isOpen_compl

/-! ### Nine equivalences merged into `¬ TBE-OP-4886` -/

/-- `TBE-OP-7175`: perfectly normal submetrizable non-realcompact iff `¬ TBE-OP-4886`. -/
theorem op7175_iff_not_op4886 :
    Curated100Frontier7175 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  constructor
  · rintro ⟨X, _, _, _, hrc⟩
    have : T2Space X := t2Space_of_submetrizableSpace
    have : NormalSpace X := inferInstance
    have : CompletelyRegularSpace X := inferInstance
    exact ⟨X, fun hX ↦ hrc (realcompactSpace_of_submetrizable_of_belowMeasurable hX)⟩
  · rintro ⟨A, hA⟩
    let : TopologicalSpace A := ⊥
    have : DiscreteTopology A := ⟨rfl⟩
    exact ⟨A, ⊥, inferInstance, inferInstance,
      fun hrc ↦ hA (realcompactSpace_iff_belowMeasurable_of_discrete.mp hrc)⟩

/-- `TBE-OP-7389`: locally compact submetrizable non-realcompact iff `¬ TBE-OP-4886`. -/
theorem op7389_iff_not_op4886 :
    Curated100Frontier7389 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  constructor
  · rintro ⟨X, _, _, _, hrc⟩
    have : T2Space X := t2Space_of_submetrizableSpace
    have : CompletelyRegularSpace X := completelyRegularSpace_of_locallyCompact_t2
    exact ⟨X, fun hX ↦ hrc (realcompactSpace_of_submetrizable_of_belowMeasurable hX)⟩
  · rintro ⟨A, hA⟩
    let : TopologicalSpace A := ⊥
    have : DiscreteTopology A := ⟨rfl⟩
    exact ⟨A, ⊥, inferInstance, inferInstance,
      fun hrc ↦ hA (realcompactSpace_iff_belowMeasurable_of_discrete.mp hrc)⟩

/-- `TBE-OP-7477`: completely regular submetrizable non-realcompact iff `¬ TBE-OP-4886`. -/
theorem op7477_iff_not_op4886 :
    Curated100Frontier7477 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  constructor
  · rintro ⟨X, _, _, _, hrc⟩
    exact ⟨X, fun hX ↦ hrc (realcompactSpace_of_submetrizable_of_belowMeasurable hX)⟩
  · rintro ⟨A, hA⟩
    let : TopologicalSpace A := ⊥
    have : DiscreteTopology A := ⟨rfl⟩
    exact ⟨A, ⊥, inferInstance, inferInstance,
      fun hrc ↦ hA (realcompactSpace_iff_belowMeasurable_of_discrete.mp hrc)⟩

/-- `TBE-OP-7485`: normal submetrizable non-realcompact iff `¬ TBE-OP-4886`. -/
theorem op7485_iff_not_op4886 :
    Curated100Frontier7485 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  constructor
  · rintro ⟨X, _, _, _, hrc⟩
    have : T2Space X := t2Space_of_submetrizableSpace
    have : CompletelyRegularSpace X := inferInstance
    exact ⟨X, fun hX ↦ hrc (realcompactSpace_of_submetrizable_of_belowMeasurable hX)⟩
  · rintro ⟨A, hA⟩
    let : TopologicalSpace A := ⊥
    have : DiscreteTopology A := ⟨rfl⟩
    exact ⟨A, ⊥, inferInstance, inferInstance,
      fun hrc ↦ hA (realcompactSpace_iff_belowMeasurable_of_discrete.mp hrc)⟩

/-- `TBE-OP-7488`: completely normal submetrizable non-realcompact iff `¬ TBE-OP-4886`. -/
theorem op7488_iff_not_op4886 :
    Curated100Frontier7488 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  constructor
  · rintro ⟨X, _, _, _, hrc⟩
    have : T2Space X := t2Space_of_submetrizableSpace
    have : NormalSpace X := inferInstance
    have : CompletelyRegularSpace X := inferInstance
    exact ⟨X, fun hX ↦ hrc (realcompactSpace_of_submetrizable_of_belowMeasurable hX)⟩
  · rintro ⟨A, hA⟩
    let : TopologicalSpace A := ⊥
    have : DiscreteTopology A := ⟨rfl⟩
    exact ⟨A, ⊥, inferInstance, inferInstance,
      fun hrc ↦ hA (realcompactSpace_iff_belowMeasurable_of_discrete.mp hrc)⟩

/-- `TBE-OP-7503`: linearly orderable submetrizable non-realcompact iff `¬ TBE-OP-4886`. -/
theorem op7503_iff_not_op4886 :
    Curated100Frontier7503 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  constructor
  · rintro ⟨X, _, ⟨o, hord⟩, _, hrc⟩
    have : NormalSpace X := inferInstance
    have : CompletelyRegularSpace X := inferInstance
    exact ⟨X, fun hX ↦ hrc (realcompactSpace_of_submetrizable_of_belowMeasurable hX)⟩
  · rintro ⟨A, hA⟩
    obtain ⟨X, τ, o, hord, hdisc, hrc⟩ := not_realcompactSpace_lex_discrete hA
    exact ⟨X, τ, ⟨o, hord⟩, @SubmetrizableSpace.of_metrizableSpace X τ inferInstance, hrc⟩

/-- `TBE-OP-7505`: topological-group-admitting submetrizable non-realcompact iff `¬ TBE-OP-4886`. -/
theorem op7505_iff_not_op4886 :
    Curated100Frontier7505 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  constructor
  · rintro ⟨X, _, _, _, hrc⟩
    have : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
    exact ⟨X, fun hX ↦ hrc (realcompactSpace_of_submetrizable_of_belowMeasurable hX)⟩
  · rintro ⟨A, hA⟩
    obtain ⟨X, τ, hadm, hdisc, hrc⟩ := not_realcompactSpace_group_discrete hA
    exact ⟨X, τ, hadm, @SubmetrizableSpace.of_metrizableSpace X τ inferInstance, hrc⟩

/-- `TBE-OP-7644`: zero-dimensional submetrizable non-realcompact iff `¬ TBE-OP-4886`. -/
theorem op7644_iff_not_op4886 :
    Curated100Frontier7644 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  constructor
  · rintro ⟨X, _, _, _, hrc⟩
    have : CompletelyRegularSpace X := completelyRegularSpace_of_zeroDimensional
    exact ⟨X, fun hX ↦ hrc (realcompactSpace_of_submetrizable_of_belowMeasurable hX)⟩
  · rintro ⟨A, hA⟩
    let : TopologicalSpace A := ⊥
    have : DiscreteTopology A := ⟨rfl⟩
    exact ⟨A, ⊥, inferInstance, inferInstance,
      fun hrc ↦ hA (realcompactSpace_iff_belowMeasurable_of_discrete.mp hrc)⟩

/-- `TBE-OP-7508`: extremally disconnected linearly orderable non-realcompact iff
`¬ TBE-OP-4886`. -/
theorem op7508_iff_not_op4886 :
    Curated100Frontier7508 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  constructor
  · rintro ⟨X, _, _, ⟨o, hord⟩, hrc⟩
    have : DiscreteTopology X := discreteTopology_of_extremallyDisconnected_orderTopology
    exact ⟨X, fun hX ↦ hrc (realcompactSpace_iff_belowMeasurable_of_discrete.mpr hX)⟩
  · rintro ⟨A, hA⟩
    obtain ⟨X, τ, o, hord, hdisc, hrc⟩ := not_realcompactSpace_lex_discrete hA
    have : @ExtremallyDisconnected X τ := by
      let : TopologicalSpace X := τ
      exact ⟨fun U _ ↦ isOpen_discrete _⟩
    exact ⟨X, τ, this, ⟨o, hord⟩, hrc⟩

end TopologyByExample.OpenProblems.Solutions.AgyProfilesKatetovShirota
