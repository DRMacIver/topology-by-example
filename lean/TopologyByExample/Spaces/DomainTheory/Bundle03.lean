/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.CountableScottLattice.Bundle01
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.DomainTheory.Bundle01
public import TopologyByExample.Theorems.DomainTheory.Bundle03
import all TopologyByExample.Theorems.DomainTheory.Bundle03
public import TopologyByExample.Theorems.DomainTheory.Bundle04
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle02

/-!
# `TopologyByExample.Spaces.DomainTheory.Bundle03`

Consolidated from 5 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CountableScottLattice
section _Consolidated_001

/-!
# A nonsober countable Scott lattice

We use the Dedekind–MacNeille completion from Lucas Wiman's solution of TBE-OP-0626,
a variant of the construction of Miao, Xi, Li and Zhao.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.CountableScottLattice

open OpenProblems.Solutions.TbeOp0626

/-- The complete lattice of cuts of the poset of rows, with its Scott topology. -/
abbrev Space := DedekindCut Pt

/-- The closed irreducible set of proper cuts has no generic point. -/
theorem not_soberSpace : ¬ SoberSpace Space := by
  intro h
  obtain ⟨x, hx⟩ := QuasiSober.sober isIrreducible_A isClosed_A
  exact not_closure_singleton_eq_A x hx

/-- The least cut belongs to every nonempty closed subset. -/
theorem ultraconnectedSpace : UltraconnectedSpace Space where
  closure_inter_closure_nonempty x y := by
    rw [Topology.IsScott.closure_singleton, Topology.IsScott.closure_singleton]
    exact ⟨⊥, Set.mem_Iic.mpr bot_le, Set.mem_Iic.mpr bot_le⟩

/-- The top cut is isolated. -/
theorem hasIsolatedPoint : HasIsolatedPoint Space := by
  have he : Aᶜ = ({⊤} : Set Space) := by
    ext x
    constructor
    · intro hx
      refine Set.mem_singleton_iff.mpr (top_unique ?_)
      rw [← DedekindCut.left_subset_left_iff, ← DedekindCut.lowerBounds_right x,
        Set.not_nonempty_iff_eq_empty.mp (show ¬ x.right.Nonempty from hx),
        lowerBounds_empty]
      exact Set.subset_univ _
    · rintro (rfl : x = ⊤) hx
      apply not_closure_singleton_eq_A ⊤
      rw [Topology.IsScott.closure_singleton]
      exact Set.Subset.antisymm
        (fun _ h ↦ Topology.IsScott.isLowerSet_of_isClosed isClosed_A h hx)
        (fun _ _ ↦ Set.mem_Iic.mpr le_top)
  exact ⟨⊤, he ▸ isClosed_A.isOpen_compl⟩

end TopologyByExample.CountableScottLattice

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.DomainTheoryFrontierSpaces
section _Consolidated_002

/-!
# Frontier non-Hausdorff and domain-theory spaces

This file defines six additional non-Hausdorff and domain-theory spaces (all living in `Type`)
together with completion theorems for `ClosedExtension NatUpperSpace` and `JohnstoneDcpoSpace`:

1. `TopologyByExample.HofmannLawsonSpace`: Hofmann–Lawson's 1978 second-countable, coherent,
   core-compact space that is not locally compact, constructed via a transfinite diagonalisation
   inside `[0, 1] × LowerOpenUnit`.
2. `TopologyByExample.TwoChainsTopScottSpace`: $V_\omega = (\mathbb{N} \times 2) \oplus 1$ with
   its Scott topology.
3. `TopologyByExample.TwoOmegaOneTopScottSpace`: $V_{\omega_1} = (\omega_1 \times 2) \oplus 1$
   with its Scott topology.
4. `TopologyByExample.SpecRealSpace`: `Option ℝ` with the generic-point plus cofinite topology.
5. `TopologyByExample.NatTwoTopsAlexSpace`: $\mathbb{N} \oplus 2$ with the Alexandrov upper-set
   topology.
6. `TopologyByExample.OmegaOneTwoCopiesAlexSpace`: $\omega_1 \times 2$ with the Alexandrov
   upper-set topology of $(\alpha, b_1) \le (\beta, b_2) \iff (\alpha, b_1) = (\beta, b_2) \lor
   \alpha < \beta$.
7. Completion theorems `natUpperClosedExt_not_scottTopologySpace`, `johnstoneDcpo_coherentSpace`,
   and `johnstoneDcpo_not_baireSpace`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

/-! ### Shared helper lemmas -/

private theorem exists_irrational_btwn {a b : ℝ} (hab : a < b) :
    ∃ r : ℝ, a < r ∧ r < b ∧ ¬ ∃ q : ℚ, (q : ℝ) = r := by
  by_contra h
  push Not at h
  have hsub : Set.Ioo a b ⊆ range ((↑) : ℚ → ℝ) := fun r hr ↦ by
    obtain ⟨q, hq⟩ := h r hr.1 hr.2
    exact ⟨q, hq⟩
  have hcnt : (Set.Ioo a b).Countable := (countable_range _).mono hsub
  have : Countable (Set.Ioo a b) := hcnt.to_subtype
  have hle : #(Set.Ioo a b) ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [Cardinal.mk_Ioo_real hab] at hle
  exact not_lt_of_ge hle Cardinal.aleph0_lt_continuum

private theorem baireSpace_of_exists_mem_every_nonempty_open {X : Type*} [TopologicalSpace X]
    (g : X) (hg : ∀ U : Set X, IsOpen U → U.Nonempty → g ∈ U) : BaireSpace X where
  baire_property f hopen hdense := by
    have hg_mem : g ∈ ⋂ n, f n := mem_iInter.2 fun n ↦
      hg (f n) (hopen n) ((hdense n).inter_open_nonempty univ isOpen_univ ⟨g, trivial⟩ |>.mono
        inter_subset_right)
    exact dense_iff_inter_open.2 fun U hU hUne ↦ ⟨g, hg U hU hUne, hg_mem⟩

private theorem isScottOpenSpec_of_isOpen_of_dSpace {X : Type*} [TopologicalSpace X] [DSpace X]
    {U : Set X} (hU : IsOpen U) : IsScottOpenSpec U := by
  have : T0Space X := DSpace.t0
  refine ⟨IsOpen.isSaturated hU, fun D hDne hDdir s hs hsU ↦ ?_⟩
  obtain ⟨s', hs', hs'cl⟩ := DSpace.exists_lub_and_mem_closure D hDne hDdir
  rw [hs.eq hs'] at hsU
  obtain ⟨d, hdU, hdD⟩ := mem_closure_iff.1 hs'cl U hU hsU
  exact ⟨d, hdD, hdU⟩

private theorem exists_generic_of_finite_isIrreducible {X : Type*} [TopologicalSpace X]
    {F : Set X} (hFfin : F.Finite) (hFirr : IsIrreducible F) (hFcl : IsClosed F) :
    ∃ x ∈ F, F = closure ({x} : Set X) := by
  classical
  have hcov : F ⊆ ⋃ x ∈ hFfin.toFinset, closure ({x} : Set X) := fun x hx ↦
    mem_biUnion (hFfin.mem_toFinset.2 hx) (subset_closure rfl)
  have hstep : ∀ s : Finset X, F ⊆ ⋃ x ∈ s, closure ({x} : Set X) →
      ∃ x ∈ s, F ⊆ closure ({x} : Set X) := by
    intro s
    induction s using Finset.induction_on with
    | empty =>
      intro hsub
      obtain ⟨x, hxF⟩ := hFirr.nonempty
      have := hsub hxF
      simp at this
    | @insert a s _ ih =>
      intro hsub
      have hcov' : F ⊆ closure ({a} : Set X) ∪ ⋃ x ∈ s, closure ({x} : Set X) := by
        intro y hy
        obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.1 (hsub hy)
        rcases Finset.mem_insert.1 hx with rfl | hxs
        · exact Or.inl hyx
        · exact Or.inr (mem_biUnion hxs hyx)
      have hcl2 : IsClosed (⋃ x ∈ s, closure ({x} : Set X)) :=
        isClosed_biUnion_finset fun _ _ ↦ isClosed_closure
      rcases (isPreirreducible_iff_isClosed_union_isClosed.1 hFirr.isPreirreducible)
          _ _ isClosed_closure hcl2 hcov' with h1 | h2
      · exact ⟨a, Finset.mem_insert_self a s, h1⟩
      · obtain ⟨x, hxs, hxsub⟩ := ih h2
        exact ⟨x, Finset.mem_insert_of_mem hxs, hxsub⟩
  obtain ⟨x, hxs, hxsub⟩ := hstep hFfin.toFinset hcov
  have hxF : x ∈ F := hFfin.mem_toFinset.1 hxs
  exact ⟨x, hxF, subset_antisymm hxsub (closure_minimal (singleton_subset_iff.2 hxF) hFcl)⟩

section HofmannLawsonConstruction

private abbrev RatUnitInterval : Type := { p : ℚ × ℚ // p.1 < p.2 ∧ 0 ≤ p.1 ∧ p.2 ≤ 1 }

private abbrev HLParam : Type := RatUnitInterval × (ℚ → Closeds ℝ)

private theorem mk_closeds_real_le_continuum : #(Closeds ℝ) ≤ 𝔠 := by
  let ℬ := countableBasis ℝ
  let f : Closeds ℝ → Set ℬ := fun F ↦ {b : ℬ | (b.val : Set ℝ) ⊆ F.carrierᶜ}
  have hf : Function.Injective f := fun F₁ F₂ hEq ↦ by
    have hcomp : F₁.carrierᶜ = F₂.carrierᶜ := by
      ext x
      constructor
      · intro hx
        obtain ⟨U, hUℬ, hxU, hUF₁⟩ :=
          (isBasis_countableBasis ℝ).exists_subset_of_mem_open hx F₁.isClosed.isOpen_compl
        have hmem : (⟨U, hUℬ⟩ : ℬ) ∈ f F₁ := hUF₁
        rw [hEq] at hmem
        exact hmem hxU
      · intro hx
        obtain ⟨U, hUℬ, hxU, hUF₂⟩ :=
          (isBasis_countableBasis ℝ).exists_subset_of_mem_open hx F₂.isClosed.isOpen_compl
        have hmem : (⟨U, hUℬ⟩ : ℬ) ∈ f F₂ := hUF₂
        rw [← hEq] at hmem
        exact hmem hxU
    exact Closeds.ext (compl_injective hcomp)
  have : Countable ℬ := (countable_countableBasis ℝ).to_subtype
  have hle : #ℬ ≤ ℵ₀ := Cardinal.mk_le_aleph0
  calc #(Closeds ℝ) ≤ #(Set ℬ) := Cardinal.mk_le_of_injective hf
    _ = 2 ^ #ℬ := Cardinal.mk_set
    _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left (by norm_num) hle
    _ = 𝔠 := Cardinal.two_power_aleph0

private theorem mk_hlParam_le_continuum : #HLParam ≤ 𝔠 := by
  have hrat : #RatUnitInterval ≤ ℵ₀ := Cardinal.mk_le_aleph0
  have hfun : #(ℚ → Closeds ℝ) ≤ 𝔠 := by
    calc #(ℚ → Closeds ℝ) = #(Closeds ℝ) ^ #ℚ := by simp
      _ ≤ 𝔠 ^ ℵ₀ := by
        rw [Cardinal.mk_eq_aleph0 ℚ]
        exact Cardinal.power_le_power_right mk_closeds_real_le_continuum
      _ = 𝔠 := by
        rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.aleph0_mul_aleph0]
  have hmul : #HLParam = #RatUnitInterval * #(ℚ → Closeds ℝ) := by simp [Cardinal.mk_prod]
  rw [hmul]
  exact Cardinal.mul_le_of_le Cardinal.aleph0_lt_continuum.le
    (hrat.trans Cardinal.aleph0_lt_continuum.le) hfun

private noncomputable def hlParamDefault : HLParam :=
  (⟨(0, 1), by norm_num, le_rfl, le_rfl⟩, fun _ ↦ ⊥)

private theorem exists_surjective_hlParam :
    ∃ e : BernsteinRecursion.Index → HLParam, Function.Surjective e := by
  have hle : #HLParam ≤ #BernsteinRecursion.Index := by
    rw [BernsteinRecursion.cardinal_index]
    exact mk_hlParam_le_continuum
  obtain ⟨emb⟩ := (Cardinal.le_def HLParam BernsteinRecursion.Index).1 hle
  classical
  refine ⟨fun a ↦ if h : ∃ p : HLParam, emb p = a then h.choose else hlParamDefault, fun p ↦ ?_⟩
  refine ⟨emb p, ?_⟩
  have hex : ∃ q : HLParam, emb q = emb p := ⟨p, rfl⟩
  simp only [hex, ↓reduceDIte]
  exact emb.injective hex.choose_spec

private noncomputable def hlParam : BernsteinRecursion.Index → HLParam :=
  exists_surjective_hlParam.choose

private theorem hlParam_surjective : Function.Surjective hlParam :=
  exists_surjective_hlParam.choose_spec

private noncomputable def hlInterval (a : BernsteinRecursion.Index) : Set ℝ :=
  Set.Icc ((hlParam a).1.val.1 : ℝ) ((hlParam a).1.val.2 : ℝ)

private theorem mk_hlInterval (a : BernsteinRecursion.Index) : #(hlInterval a) = 𝔠 :=
  Cardinal.mk_Icc_real (Rat.cast_lt.2 (hlParam a).1.property.1)

private noncomputable def hlDiagPt (a : BernsteinRecursion.Index) : ℝ :=
  (BernsteinRecursion.pairs hlInterval mk_hlInterval a).1

private theorem hlDiagPt_mem_interval (a : BernsteinRecursion.Index) :
    hlDiagPt a ∈ hlInterval a :=
  (BernsteinRecursion.pairs_spec hlInterval mk_hlInterval a).1

private theorem hlDiagPt_injective : Function.Injective hlDiagPt :=
  BernsteinRecursion.first_injective hlInterval mk_hlInterval

/-- Predicate stating that `x` has a greatest rational index `q` with `x ∈ ϕ q`. -/
private def IsRatVal (ϕ : ℚ → Closeds ℝ) (x : ℝ) : Prop :=
  ∃ q : ℚ, x ∈ (ϕ q).carrier ∧ ∀ r : ℚ, q < r → x ∉ (ϕ r).carrier

/-- Diagonal subset of `[0, 1]` used in the Hofmann–Lawson construction. -/
public def hofmannLawsonDiagSet : Set ℝ :=
  { x : ℝ | ∃ a : BernsteinRecursion.Index, x = hlDiagPt a ∧ ¬ IsRatVal (hlParam a).2 x }

private theorem hlDiagPt_mem_hlDiagA_iff (a : BernsteinRecursion.Index) :
    hlDiagPt a ∈ hofmannLawsonDiagSet ↔ ¬ IsRatVal (hlParam a).2 (hlDiagPt a) := by
  constructor
  · rintro ⟨b, hEq, hnot⟩
    have hba : a = b := hlDiagPt_injective hEq
    subst hba
    exact hnot
  · intro hnot
    exact ⟨a, rfl, hnot⟩

end HofmannLawsonConstruction

@[expose] public section

/-! ### 1. `LowerOpenUnit` and `HofmannLawsonSpace` -/

/-- The open unit interval `(0, 1)` equipped with the lower-ray topology whose open sets are
`{y | y < a}` for `a ∈ [0, 1]`. -/
@[ext]
structure LowerOpenUnit : Type where
  /-- The underlying real number in `(0, 1)`. -/
  val : Set.Ioo (0 : ℝ) 1

namespace LowerOpenUnit

instance : TopologicalSpace LowerOpenUnit where
  IsOpen U := ∃ a ∈ Set.Icc (0 : ℝ) 1, U = {y : LowerOpenUnit | y.val.val < a}
  isOpen_univ := ⟨1, ⟨by norm_num, le_rfl⟩, by
    ext y; simp [y.val.property.2]⟩
  isOpen_inter s t hs ht := by
    obtain ⟨a, ha, rfl⟩ := hs
    obtain ⟨b, hb, rfl⟩ := ht
    refine ⟨min a b, ⟨le_min ha.1 hb.1, min_le_of_left_le ha.2⟩, ?_⟩
    ext y
    simp [lt_min_iff]
  isOpen_sUnion S hS := by
    let A : Set ℝ := {a : ℝ | a ∈ Set.Icc (0 : ℝ) 1 ∧ {y : LowerOpenUnit | y.val.val < a} ∈ S}
    by_cases hAne : A.Nonempty
    · have hbdd : BddAbove A := ⟨1, fun _ ha ↦ ha.1.2⟩
      have ⟨a₀, ha₀⟩ := hAne
      refine ⟨sSup A, ⟨ha₀.1.1.trans (le_csSup hbdd ha₀), csSup_le hAne fun _ ha ↦ ha.1.2⟩, ?_⟩
      ext y
      constructor
      · rintro ⟨U, hUS, hyU⟩
        obtain ⟨a, ha, rfl⟩ := hS U hUS
        exact lt_of_lt_of_le hyU (le_csSup hbdd ⟨ha, hUS⟩)
      · intro hlt
        obtain ⟨a, haA, hya⟩ := (lt_csSup_iff hbdd hAne).1 hlt
        exact ⟨{z | z.val.val < a}, haA.2, hya⟩
    · refine ⟨0, ⟨le_rfl, by norm_num⟩, ?_⟩
      ext y
      simp only [mem_sUnion, mem_ofPred_eq, iff_false_right (not_lt.2 (le_of_lt y.val.property.1)),
        not_exists, not_and]
      intro U hUS hyU
      obtain ⟨a, ha, rfl⟩ := hS U hUS
      exact hAne ⟨a, ha, hUS⟩

/-- `LowerOpenUnit` is nonempty. -/
instance instNonempty : Nonempty LowerOpenUnit :=
  ⟨⟨⟨1 / 2, by norm_num, by norm_num⟩⟩⟩

/-- Characterisation of open sets in `LowerOpenUnit`. -/
theorem isOpen_iff {U : Set LowerOpenUnit} :
    IsOpen U ↔ ∃ a ∈ Set.Icc (0 : ℝ) 1, U = {y : LowerOpenUnit | y.val.val < a} := Iff.rfl

/-- Every lower ray `{y | y.val.val < a}` is open in `LowerOpenUnit` for arbitrary `a : ℝ`. -/
theorem isOpen_lt (a : ℝ) : IsOpen {y : LowerOpenUnit | y.val.val < a} := by
  refine ⟨max 0 (min 1 a), ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩, ?_⟩
  ext y
  simp only [mem_ofPred_eq, lt_max_iff, lt_min_iff]
  have hy0 : ¬ y.val.val < 0 := not_lt.2 (le_of_lt y.val.property.1)
  have hy1 : y.val.val < 1 := y.val.property.2
  simp [hy0, hy1]

/-- The specialisation order of `LowerOpenUnit` is the reverse of `≤` on `ℝ`. -/
theorem specLE_iff {x y : LowerOpenUnit} : SpecLE x y ↔ y.val.val ≤ x.val.val := by
  rw [specLE_iff_forall_isOpen]
  constructor
  · intro h
    by_contra hlt
    push Not at hlt
    have hmem : y ∈ {z : LowerOpenUnit | z.val.val < y.val.val} :=
      h _ (isOpen_lt y.val.val) hlt
    exact lt_irrefl y.val.val hmem
  · intro hle U hU hxU
    obtain ⟨a, _, rfl⟩ := hU
    exact lt_of_le_of_lt hle hxU

/-- `LowerOpenUnit` is $T_0$. -/
instance instT0Space : T0Space LowerOpenUnit :=
  (t0Space_iff_inseparable LowerOpenUnit).2 fun x y hxy ↦ by
    have h1 := specLE_iff.1 (specLE_iff_specializes.2 hxy.symm.specializes)
    have h2 := specLE_iff.1 (specLE_iff_specializes.2 hxy.specializes)
    exact LowerOpenUnit.ext (Subtype.ext (le_antisymm h2 h1))

/-- `LowerOpenUnit` is a $C$-space. -/
instance instCSpace : CSpace LowerOpenUnit where
  exists_mem_interior_saturation U hU x hx := by
    obtain ⟨a, ha, rfl⟩ := hU
    have hxa : x.val.val < a := hx
    let m : ℝ := (x.val.val + a) / 2
    have hm0 : 0 < m := by have := x.val.property.1; dsimp [m]; linarith
    have hm1 : m < 1 := by have := ha.2; dsimp [m]; linarith
    let y : LowerOpenUnit := ⟨⟨m, hm0, hm1⟩⟩
    refine ⟨y, by change m < a; dsimp [m]; linarith,
      mem_interior.2 ⟨{z : LowerOpenUnit | z.val.val < m}, ?_, isOpen_lt m,
        by change x.val.val < m; dsimp [m]; linarith⟩⟩
    intro z hz
    rw [saturation_singleton_eq, mem_ofPred_eq, specLE_iff]
    exact le_of_lt hz

/-- `LowerOpenUnit` is locally compact. -/
instance instLocallyCompactSpace : LocallyCompactSpace LowerOpenUnit :=
  locallyCompactSpace_of_cSpace

/-- `LowerOpenUnit` is second countable. -/
instance instSecondCountableTopology : SecondCountableTopology LowerOpenUnit := by
  let ℬ : Set (Set LowerOpenUnit) := range fun q : ℚ ↦ {y : LowerOpenUnit | y.val.val < (q : ℝ)}
  have hℬbasis : IsTopologicalBasis ℬ := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hxU hU ↦ ?_
    · rintro _ ⟨q, rfl⟩
      exact isOpen_lt q
    · obtain ⟨a, _, rfl⟩ := hU
      obtain ⟨q, hxq, hqa⟩ := exists_rat_btwn (show x.val.val < a from hxU)
      exact ⟨{y | y.val.val < (q : ℝ)}, ⟨q, rfl⟩, hxq, fun _ hz ↦ lt_trans hz hqa⟩
  exact ⟨⟨ℬ, countable_range _, hℬbasis.eq_generateFrom⟩⟩

/-- Every nonempty compact subset of `LowerOpenUnit` attains a maximum value. -/
theorem exists_max_of_isCompact {K : Set LowerOpenUnit} (hK : IsCompact K) (hKne : K.Nonempty) :
    ∃ m ∈ K, ∀ y ∈ K, y.val.val ≤ m.val.val := by
  by_contra hno
  push Not at hno
  have hcov : K ⊆ ⋃ z ∈ K, {y : LowerOpenUnit | y.val.val < z.val.val} := fun y hy ↦ by
    obtain ⟨z, hzK, hyz⟩ := hno y hy
    exact mem_biUnion hzK hyz
  obtain ⟨F, hFK, hFfin, hFcov⟩ :=
    hK.elim_finite_subcover_image (fun z _ ↦ isOpen_lt z.val.val) hcov
  have hFne : F.Nonempty := by
    obtain ⟨y, hyK⟩ := hKne
    obtain ⟨z, hzF, _⟩ := mem_iUnion₂.1 (hFcov hyK)
    exact ⟨z, hzF⟩
  let vals := (hFfin.image fun z : LowerOpenUnit ↦ z.val.val).toFinset
  let mval := vals.max' ((hFfin.image _).toFinset_nonempty.2 (hFne.image _))
  have hm_mem : mval ∈ (fun z : LowerOpenUnit ↦ z.val.val) '' F :=
    (hFfin.image _).mem_toFinset.1 (Finset.max'_mem _ _)
  obtain ⟨z₀, hz₀F, hz₀eq⟩ := hm_mem
  obtain ⟨z₁, hz₁F, hz₁lt⟩ := mem_iUnion₂.1 (hFcov (hFK hz₀F))
  have hle : z₁.val.val ≤ mval :=
    Finset.le_max' vals z₁.val.val ((hFfin.image _).mem_toFinset.2 ⟨z₁, hz₁F, rfl⟩)
  rw [← hz₀eq] at hle
  exact not_lt_of_ge hle hz₁lt

end LowerOpenUnit

private theorem exists_matching_lowerOpenUnit (x : ℝ) {a b : ℝ} (ha : 0 ≤ a) (hab : a < b)
    (hb : b ≤ 1) :
    ∃ y : LowerOpenUnit, a < y.val.val ∧ y.val.val < b ∧
      (x ∈ hofmannLawsonDiagSet ↔ ∃ q : ℚ, (q : ℝ) = y.val.val) := by
  by_cases hx : x ∈ hofmannLawsonDiagSet
  · obtain ⟨q, haq, hqb⟩ := exists_rat_btwn hab
    exact ⟨⟨⟨(q : ℝ), lt_of_le_of_lt ha haq, lt_of_lt_of_le hqb hb⟩⟩, haq, hqb,
      ⟨fun _ ↦ ⟨q, rfl⟩, fun _ ↦ hx⟩⟩
  · obtain ⟨r, har, hrb, hirr⟩ := exists_irrational_btwn hab
    exact ⟨⟨⟨r, lt_of_le_of_lt ha har, lt_of_lt_of_le hrb hb⟩⟩, har, hrb,
      ⟨fun h ↦ (hx h).elim, fun h ↦ (hirr h).elim⟩⟩

/-- Ambient locally compact space `[0, 1] × LowerOpenUnit` for the Hofmann–Lawson construction. -/
abbrev HLAmbient : Type := Set.Icc (0 : ℝ) 1 × LowerOpenUnit

/-- The Hofmann–Lawson (1978) space: a second-countable, coherent, core-compact $T_0$ space that
is not locally compact. Constructed as a subspace of `[0, 1] × LowerOpenUnit` where the
rationality of the second coordinate matches membership of the first coordinate in a
transfinite diagonal set. -/
@[ext]
structure HofmannLawsonSpace : Type where
  /-- The underlying point in `[0, 1] × LowerOpenUnit`. -/
  val : HLAmbient
  /-- Rationality of the second coordinate matches membership in `hofmannLawsonDiagSet`. -/
  prop : val.1.val ∈ hofmannLawsonDiagSet ↔ ∃ q : ℚ, (q : ℝ) = val.2.val.val

namespace HofmannLawsonSpace

instance : TopologicalSpace HofmannLawsonSpace :=
  TopologicalSpace.induced HofmannLawsonSpace.val inferInstance

/-- The inclusion `HofmannLawsonSpace → [0, 1] × LowerOpenUnit` is a topological embedding. -/
theorem isEmbedding_val : IsEmbedding HofmannLawsonSpace.val :=
  ⟨⟨rfl⟩, fun _ _ h ↦ HofmannLawsonSpace.ext h⟩

/-- `HofmannLawsonSpace` is nonempty. -/
instance instNonempty : Nonempty HofmannLawsonSpace := by
  obtain ⟨y, _, _, hy⟩ := exists_matching_lowerOpenUnit 0 le_rfl zero_lt_one le_rfl
  exact ⟨⟨(⟨0, le_rfl, by norm_num⟩, y), hy⟩⟩

/-- `HofmannLawsonSpace` is $T_0$. -/
instance instT0Space : T0Space HofmannLawsonSpace := isEmbedding_val.t0Space

/-- `HofmannLawsonSpace` is second countable. -/
instance instSecondCountableTopology : SecondCountableTopology HofmannLawsonSpace :=
  isEmbedding_val.isInducing.secondCountableTopology

/-- Specialisation order in `HofmannLawsonSpace`: equality in coordinate 1, reversed `≤` in
coordinate 2. -/
theorem specLE_iff {p q : HofmannLawsonSpace} :
    SpecLE p q ↔ p.val.1 = q.val.1 ∧ q.val.2.val.val ≤ p.val.2.val.val := by
  rw [specLE_iff_specializes, ← isEmbedding_val.isInducing.specializes_iff]
  constructor
  · intro h
    exact ⟨(specializes_iff_eq.1 (h.map continuous_fst)).symm,
      LowerOpenUnit.specLE_iff.1 (specLE_iff_specializes.2 (h.map continuous_snd))⟩
  · rintro ⟨h1, h2⟩
    exact (specializes_iff_eq.2 h1.symm).prod
      (specLE_iff_specializes.1 (LowerOpenUnit.specLE_iff.2 h2))

/-- Open preimages from `HLAmbient` reflect inclusion: `val ⁻¹' U₁ ⊆ val ⁻¹' U₂ ↔ U₁ ⊆ U₂`. -/
private theorem preimage_val_subset_iff {U₁ U₂ : Set HLAmbient} (hU₁ : IsOpen U₁)
    (hU₂ : IsOpen U₂) :
    HofmannLawsonSpace.val ⁻¹' U₁ ⊆ HofmannLawsonSpace.val ⁻¹' U₂ ↔ U₁ ⊆ U₂ := by
  refine ⟨fun hsub p hpU₁ ↦ ?_, fun hsub _ hp ↦ hsub hp⟩
  obtain ⟨V, W, hV, hW, hp1V, hp2W, hVW⟩ := isOpen_prod_iff.1 hU₁ p.1 p.2 hpU₁
  obtain ⟨a, ha, rfl⟩ := LowerOpenUnit.isOpen_iff.1 hW
  obtain ⟨y', hpy', hy'a, hy'prop⟩ :=
    exists_matching_lowerOpenUnit p.1.val (le_of_lt p.2.val.property.1) hp2W ha.2
  let q : HofmannLawsonSpace := ⟨(p.1, y'), hy'prop⟩
  have hqU₁ : q ∈ HofmannLawsonSpace.val ⁻¹' U₁ := hVW ⟨hp1V, hy'a⟩
  have hqU₂ : (p.1, y') ∈ U₂ := hsub hqU₁
  obtain ⟨V₂, W₂, _, hW₂, hp1V₂, hy'W₂, hV₂W₂⟩ := isOpen_prod_iff.1 hU₂ p.1 y' hqU₂
  obtain ⟨b, _, rfl⟩ := LowerOpenUnit.isOpen_iff.1 hW₂
  exact hV₂W₂ ⟨hp1V₂, lt_trans hpy' hy'W₂⟩

/-- `HofmannLawsonSpace` is core-compact. -/
instance instCoreCompactSpace : CoreCompactSpace HofmannLawsonSpace where
  exists_wayBelowOpen U hU p hp := by
    have : CoreCompactSpace HLAmbient := coreCompactSpace_of_locallyCompactSpace
    obtain ⟨U', hU', rfl⟩ := isOpen_induced_iff.1 hU
    obtain ⟨V', hV', hpV', hV'U', hV'wb⟩ :=
      CoreCompactSpace.exists_wayBelowOpen U' hU' p.val hp
    refine ⟨HofmannLawsonSpace.val ⁻¹' V', hV'.preimage isEmbedding_val.continuous, hpV',
      preimage_mono hV'U', fun 𝒰 h𝒰 hcov ↦ ?_⟩
    have hchoose : ∀ W : 𝒰, ∃ W' : Set HLAmbient,
        IsOpen W' ∧ HofmannLawsonSpace.val ⁻¹' W' = W.val :=
      fun W ↦ isOpen_induced_iff.1 (h𝒰 W.val W.property)
    choose lift hliftOpen hliftEq using hchoose
    let 𝒰' : Set (Set HLAmbient) := range lift
    have h𝒰'open : ∀ A ∈ 𝒰', IsOpen A := by
      rintro _ ⟨W, rfl⟩
      exact hliftOpen W
    have hpre_sub : HofmannLawsonSpace.val ⁻¹' U' ⊆ HofmannLawsonSpace.val ⁻¹' (⋃₀ 𝒰') := by
      intro x hxU'
      obtain ⟨W, hW𝒰, hxW⟩ := mem_sUnion.1 (hcov hxU')
      refine mem_sUnion.2 ⟨lift ⟨W, hW𝒰⟩, ⟨⟨W, hW𝒰⟩, rfl⟩, ?_⟩
      change x ∈ HofmannLawsonSpace.val ⁻¹' lift ⟨W, hW𝒰⟩
      rwa [hliftEq ⟨W, hW𝒰⟩]
    have hcov' : U' ⊆ ⋃₀ 𝒰' :=
      (preimage_val_subset_iff hU' (isOpen_sUnion h𝒰'open)).1 hpre_sub
    obtain ⟨ℱ', hℱ'sub, hℱ'fin, hV'cov⟩ := hV'wb 𝒰' h𝒰'open hcov'
    refine ⟨(preimage HofmannLawsonSpace.val) '' ℱ', ?_, hℱ'fin.image _, fun x hxV ↦ ?_⟩
    · rintro _ ⟨A, hAℱ', rfl⟩
      obtain ⟨W, rfl⟩ := hℱ'sub hAℱ'
      rw [hliftEq W]
      exact W.property
    · obtain ⟨A, hAℱ', hxA⟩ := mem_sUnion.1 (hV'cov hxV)
      exact mem_sUnion.2 ⟨HofmannLawsonSpace.val ⁻¹' A, ⟨A, hAℱ', rfl⟩, hxA⟩

/-- Every nonempty fibre of a compact set `K` in `HofmannLawsonSpace` over `x ∈ [0, 1]` attains a
maximum in coordinate 2. -/
private theorem exists_max_fibre_of_isCompact {K : Set HofmannLawsonSpace} (hK : IsCompact K)
    {x : Set.Icc (0 : ℝ) 1} (hx : ∃ p ∈ K, p.val.1 = x) :
    ∃ p ∈ K, p.val.1 = x ∧ ∀ q ∈ K, q.val.1 = x → q.val.2.val.val ≤ p.val.2.val.val := by
  let S : Set HofmannLawsonSpace := K ∩ {p | p.val.1 = x}
  have hScl : IsClosed {p : HofmannLawsonSpace | p.val.1 = x} :=
    isClosed_singleton.preimage (continuous_fst.comp isEmbedding_val.continuous)
  have hScomp : IsCompact S := hK.inter_right hScl
  let F : Set LowerOpenUnit := (fun p : HofmannLawsonSpace ↦ p.val.2) '' S
  have hFcomp : IsCompact F := hScomp.image (continuous_snd.comp isEmbedding_val.continuous)
  obtain ⟨p₀, hp₀K, hp₀x⟩ := hx
  obtain ⟨m, ⟨p, ⟨hpK, hpx⟩, rfl⟩, hmax⟩ :=
    LowerOpenUnit.exists_max_of_isCompact hFcomp ⟨p₀.val.2, p₀, ⟨hp₀K, hp₀x⟩, rfl⟩
  exact ⟨p, hpK, hpx, fun q hqK hqx ↦ hmax q.val.2 ⟨q, ⟨hqK, hqx⟩, rfl⟩⟩

/-- The projection to `[0, 1]` of the points of a compact set `K` with coordinate 2 at least `a`
is closed in `[0, 1]`. -/
private theorem isClosed_proj_ge {K : Set HofmannLawsonSpace} (hK : IsCompact K) (a : ℝ) :
    IsClosed ((fun p : HofmannLawsonSpace ↦ p.val.1) ''
      (K ∩ {p | a ≤ p.val.2.val.val})) := by
  have hcl : IsClosed {p : HofmannLawsonSpace | a ≤ p.val.2.val.val} := by
    have hopen : IsOpen {p : HofmannLawsonSpace | p.val.2.val.val < a} :=
      (LowerOpenUnit.isOpen_lt a).preimage (continuous_snd.comp isEmbedding_val.continuous)
    have hEq : {p : HofmannLawsonSpace | a ≤ p.val.2.val.val} =
        {p : HofmannLawsonSpace | p.val.2.val.val < a}ᶜ := by
      ext p; simp [not_lt]
    rw [hEq]
    exact hopen.isClosed_compl
  exact ((hK.inter_right hcl).image (continuous_fst.comp isEmbedding_val.continuous)).isClosed

/-- `HofmannLawsonSpace` is not locally compact. -/
theorem not_locallyCompactSpace : ¬LocallyCompactSpace HofmannLawsonSpace := fun hlc ↦ by
  let p₀ : HofmannLawsonSpace := Classical.arbitrary HofmannLawsonSpace
  obtain ⟨K, hKnhds, _, hKcomp⟩ := hlc.local_compact_nhds p₀ univ Filter.univ_mem
  obtain ⟨W, hWK, hWopen, hp₀W⟩ := mem_nhds_iff.1 hKnhds
  obtain ⟨W', hW'open, rfl⟩ := isOpen_induced_iff.1 hWopen
  obtain ⟨V, O, hVopen, hOopen, hp₀1V, hp₀2O, hVO⟩ :=
    isOpen_prod_iff.1 hW'open p₀.val.1 p₀.val.2 hp₀W
  obtain ⟨b, hb, rfl⟩ := LowerOpenUnit.isOpen_iff.1 hOopen
  have hbpos : 0 < b := lt_trans p₀.val.2.val.property.1 hp₀2O
  obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.1 hVopen p₀.val.1 hp₀1V
  let lo : ℝ := max 0 (p₀.val.1.val - ε / 2)
  let hi : ℝ := min 1 (p₀.val.1.val + ε / 2)
  have hlohi : lo < hi := by
    have h0 := p₀.val.1.property.1
    have h1 := p₀.val.1.property.2
    dsimp [lo, hi]
    simp only [max_lt_iff, lt_min_iff]
    exact ⟨⟨zero_lt_one, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  obtain ⟨c, hloc, hchi⟩ := exists_rat_btwn hlohi
  obtain ⟨d, hcd, hdhi⟩ := exists_rat_btwn hchi
  have hc0 : (0 : ℚ) ≤ c := by
    have : (0 : ℝ) ≤ c := le_trans (le_max_left _ _) (le_of_lt hloc)
    exact_mod_cast this
  have hd1 : d ≤ (1 : ℚ) := by
    have : (d : ℝ) ≤ 1 := le_trans (le_of_lt hdhi) (min_le_left _ _)
    exact_mod_cast this
  have hcd_sub : ∀ x : ℝ, (c : ℝ) ≤ x → x ≤ (d : ℝ) →
      ∃ hx : x ∈ Set.Icc (0 : ℝ) 1, (⟨x, hx⟩ : Set.Icc (0 : ℝ) 1) ∈ V := fun x hcx hxd ↦ by
    have h0x : 0 ≤ x := le_trans (le_trans (le_max_left _ _) (le_of_lt hloc)) hcx
    have hx1 : x ≤ 1 := le_trans hxd (le_trans (le_of_lt hdhi) (min_le_left _ _))
    refine ⟨⟨h0x, hx1⟩, hεsub ?_⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    have hlo2 : p₀.val.1.val - ε / 2 < x :=
      lt_of_le_of_lt (le_max_right _ _) (lt_of_lt_of_le hloc hcx)
    have hhi2 : x < p₀.val.1.val + ε / 2 :=
      lt_of_le_of_lt hxd (lt_of_lt_of_le hdhi (min_le_right _ _))
    constructor <;> linarith
  let F : ℚ → Closeds ℝ := fun q ↦
    ⟨Subtype.val '' ((fun p : HofmannLawsonSpace ↦ p.val.1) ''
        (K ∩ {p | (q : ℝ) ≤ p.val.2.val.val})),
      ((isClosed_proj_ge hKcomp q).isCompact.image continuous_subtypeVal).isClosed⟩
  let param₀ : HLParam := (⟨(c, d), Rat.cast_lt.1 hcd, hc0, hd1⟩, F)
  obtain ⟨a, ha⟩ := hlParam_surjective param₀
  let x : ℝ := hlDiagPt a
  have hx_mem : x ∈ Set.Icc (c : ℝ) (d : ℝ) := by
    have hmem := hlDiagPt_mem_interval a
    simp only [hlInterval, ha, param₀] at hmem
    exact hmem
  obtain ⟨hx01, hxV⟩ := hcd_sub x hx_mem.1 hx_mem.2
  let x' : Set.Icc (0 : ℝ) 1 := ⟨x, hx01⟩
  have hfib_ne : ∃ p ∈ K, p.val.1 = x' := by
    obtain ⟨y, _, hyb, hyprop⟩ := exists_matching_lowerOpenUnit x le_rfl hbpos hb.2
    exact ⟨⟨(x', y), hyprop⟩, hWK (hVO ⟨hxV, hyb⟩), rfl⟩
  obtain ⟨p, hpK, hpx, hpmax⟩ := exists_max_fibre_of_isCompact hKcomp hfib_ne
  have hF_iff : ∀ q : ℚ, x ∈ (F q).carrier ↔ (q : ℝ) ≤ p.val.2.val.val := fun q ↦ by
    constructor
    · rintro ⟨_, ⟨p₁, ⟨hp₁K, hqle⟩, rfl⟩, hp₁x⟩
      have hEq : p₁.val.1 = x' := Subtype.ext hp₁x
      exact le_trans hqle (hpmax p₁ hp₁K hEq)
    · intro hle
      exact ⟨x', ⟨p, ⟨hpK, hle⟩, hpx⟩, rfl⟩
  have hrat_iff : (∃ q : ℚ, (q : ℝ) = p.val.2.val.val) ↔ IsRatVal F x := by
    constructor
    · rintro ⟨q, hq⟩
      refine ⟨q, (hF_iff q).2 (le_of_eq hq), fun r hqr hmem ↦ ?_⟩
      have hle : (r : ℝ) ≤ p.val.2.val.val := (hF_iff r).1 hmem
      rw [← hq] at hle
      exact not_lt_of_ge hle (Rat.cast_lt.2 hqr)
    · rintro ⟨q, hqF, hqmax⟩
      refine ⟨q, le_antisymm ((hF_iff q).1 hqF) ?_⟩
      by_contra hlt
      push Not at hlt
      obtain ⟨r, hqr, hrp⟩ := exists_rat_btwn hlt
      exact hqmax r (Rat.cast_lt.1 hqr) ((hF_iff r).2 (le_of_lt hrp))
  have hdiag : x ∈ hofmannLawsonDiagSet ↔ ¬ IsRatVal F x := by
    have := hlDiagPt_mem_hlDiagA_iff a
    simpa only [x, ha, param₀] using this
  have hprop : x ∈ hofmannLawsonDiagSet ↔ ∃ q : ℚ, (q : ℝ) = p.val.2.val.val := by
    have := p.prop
    rwa [hpx] at this
  exact iff_not_self (hrat_iff.symm.trans (hprop.symm.trans hdiag))

/-- `HofmannLawsonSpace` is coherent: binary intersections of compact saturated sets are compact. -/
instance instCoherentSpace : CoherentSpace HofmannLawsonSpace where
  isCompact_inter K₁ K₂ hK₁ hS₁ hK₂ hS₂ := by
    refine isCompact_iff_finite_subcover.2 fun {ι} U hU hcov ↦ ?_
    classical
    have hchooseU : ∀ i : ι, ∃ U' : Set HLAmbient,
        IsOpen U' ∧ HofmannLawsonSpace.val ⁻¹' U' = U i :=
      fun i ↦ isOpen_induced_iff.1 (hU i)
    choose U' hU'open hU'eq using hchooseU
    let C₁ : Set (Set.Icc (0 : ℝ) 1) := (fun p : HofmannLawsonSpace ↦ p.val.1) '' K₁
    let C₂ : Set (Set.Icc (0 : ℝ) 1) := (fun p : HofmannLawsonSpace ↦ p.val.1) '' K₂
    have hCcomp : IsCompact (C₁ ∩ C₂) :=
      (hK₁.image (continuous_fst.comp isEmbedding_val.continuous)).inter_right
        (hK₂.image (continuous_fst.comp isEmbedding_val.continuous)).isClosed
    have hstep : ∀ x : ↥(C₁ ∩ C₂), ∃ (i : ι) (W : Set (Set.Icc (0 : ℝ) 1)),
        IsOpen W ∧ x.val ∈ W ∧ ∀ p ∈ K₁ ∩ K₂, p.val.1 ∈ W → p ∈ U i := by
      intro x
      obtain ⟨p₁, hp₁K, hp₁x, hp₁max⟩ := exists_max_fibre_of_isCompact hK₁ x.property.1
      obtain ⟨p₂, hp₂K, hp₂x, hp₂max⟩ := exists_max_fibre_of_isCompact hK₂ x.property.2
      have hmin : ∃ p ∈ K₁ ∩ K₂, p.val.1 = x.val ∧
          ((∀ q ∈ K₁, q.val.1 = x.val → q.val.2.val.val ≤ p.val.2.val.val) ∨
           (∀ q ∈ K₂, q.val.1 = x.val → q.val.2.val.val ≤ p.val.2.val.val)) := by
        by_cases hle : p₁.val.2.val.val ≤ p₂.val.2.val.val
        · have hp₁K₂ : p₁ ∈ K₂ := isSaturated_iff_forall_specLE.1 hS₂ p₂ hp₂K p₁
            (specLE_iff.2 ⟨hp₂x.trans hp₁x.symm, hle⟩)
          exact ⟨p₁, ⟨hp₁K, hp₁K₂⟩, hp₁x, Or.inl hp₁max⟩
        · push Not at hle
          have hp₂K₁ : p₂ ∈ K₁ := isSaturated_iff_forall_specLE.1 hS₁ p₁ hp₁K p₂
            (specLE_iff.2 ⟨hp₁x.trans hp₂x.symm, le_of_lt hle⟩)
          exact ⟨p₂, ⟨hp₂K₁, hp₂K⟩, hp₂x, Or.inr hp₂max⟩
      obtain ⟨p, hpK, hpx, hpbound⟩ := hmin
      obtain ⟨i, hpi⟩ := mem_iUnion.1 (hcov hpK)
      have hpU' : p.val ∈ U' i := by
        change p ∈ HofmannLawsonSpace.val ⁻¹' U' i
        rwa [hU'eq i]
      obtain ⟨V, O, hVopen, hOopen, hp1V, hp2O, hVO⟩ :=
        isOpen_prod_iff.1 (hU'open i) p.val.1 p.val.2 hpU'
      obtain ⟨a, _, rfl⟩ := LowerOpenUnit.isOpen_iff.1 hOopen
      let E₁ : Set (Set.Icc (0 : ℝ) 1) :=
        (fun q : HofmannLawsonSpace ↦ q.val.1) '' (K₁ ∩ {q | a ≤ q.val.2.val.val})
      let E₂ : Set (Set.Icc (0 : ℝ) 1) :=
        (fun q : HofmannLawsonSpace ↦ q.val.1) '' (K₂ ∩ {q | a ≤ q.val.2.val.val})
      let W : Set (Set.Icc (0 : ℝ) 1) := V ∩ (E₁ ∩ E₂)ᶜ
      have hWopen : IsOpen W :=
        hVopen.inter ((isClosed_proj_ge hK₁ a).inter (isClosed_proj_ge hK₂ a)).isOpen_compl
      have hxW : x.val ∈ W := by
        refine ⟨hpx ▸ hp1V, fun ⟨hxE₁, hxE₂⟩ ↦ ?_⟩
        rcases hpbound with h1 | h2
        · obtain ⟨q, ⟨hqK₁, hqa⟩, hqx⟩ := hxE₁
          exact not_lt_of_ge (le_trans hqa (h1 q hqK₁ hqx)) hp2O
        · obtain ⟨q, ⟨hqK₂, hqa⟩, hqx⟩ := hxE₂
          exact not_lt_of_ge (le_trans hqa (h2 q hqK₂ hqx)) hp2O
      refine ⟨i, W, hWopen, hxW, fun q hqK hqW ↦ ?_⟩
      have hqlt : q.val.2.val.val < a := by
        by_contra hge
        push Not at hge
        exact hqW.2 ⟨⟨q, ⟨hqK.1, hge⟩, rfl⟩, ⟨q, ⟨hqK.2, hge⟩, rfl⟩⟩
      rw [← hU'eq i]
      exact hVO ⟨hqW.1, hqlt⟩
    choose idx W hWopen hxW hWsub using hstep
    have hCcov : C₁ ∩ C₂ ⊆ ⋃ x : ↥(C₁ ∩ C₂), W x := fun x hx ↦
      mem_iUnion.2 ⟨⟨x, hx⟩, hxW ⟨x, hx⟩⟩
    obtain ⟨s, hs⟩ := hCcomp.elim_finite_subcover W hWopen hCcov
    refine ⟨s.image idx, fun p hpK ↦ ?_⟩
    have hpC : p.val.1 ∈ C₁ ∩ C₂ := ⟨⟨p, hpK.1, rfl⟩, ⟨p, hpK.2, rfl⟩⟩
    obtain ⟨x, hxs, hpxW⟩ := mem_iUnion₂.1 (hs hpC)
    exact mem_biUnion (Finset.mem_image_of_mem idx hxs) (hWsub x p hpK hpxW)

/-- `HofmannLawsonSpace` is not a $d$-space. -/
theorem not_dSpace : ¬DSpace HofmannLawsonSpace := fun hD ↦ by
  obtain ⟨a, ha⟩ := hlParam_surjective hlParamDefault
  let x : ℝ := hlDiagPt a
  have hx01 : x ∈ Set.Icc (0 : ℝ) 1 := by
    have hmem := hlDiagPt_mem_interval a
    simpa only [hlInterval, ha, hlParamDefault, Rat.cast_zero, Rat.cast_one] using hmem
  have hxA : x ∈ hofmannLawsonDiagSet := by
    refine (hlDiagPt_mem_hlDiagA_iff a).2 ?_
    rintro ⟨q, hq, _⟩
    simp only [ha, hlParamDefault] at hq
    exact hq
  let x' : Set.Icc (0 : ℝ) 1 := ⟨x, hx01⟩
  obtain ⟨r, hr0, hr1, hrirr⟩ := exists_irrational_btwn zero_lt_one
  let D : Set HofmannLawsonSpace := {p | p.val.1 = x' ∧ r < p.val.2.val.val}
  have hDne : D.Nonempty := by
    obtain ⟨q, hrq, hq1⟩ := exists_rat_btwn hr1
    refine ⟨⟨(x', ⟨⟨(q : ℝ), lt_trans hr0 hrq, hq1⟩⟩), ⟨fun _ ↦ ⟨q, rfl⟩, fun _ ↦ hxA⟩⟩, rfl, hrq⟩
  have hDdir : DirectedOn SpecLE D := fun p₁ hp₁ p₂ hp₂ ↦ by
    by_cases hle : p₁.val.2.val.val ≤ p₂.val.2.val.val
    · exact ⟨p₁, hp₁, specLE_refl p₁, specLE_iff.2 ⟨hp₂.1.trans hp₁.1.symm, hle⟩⟩
    · exact ⟨p₂, hp₂, specLE_iff.2 ⟨hp₁.1.trans hp₂.1.symm, le_of_not_ge hle⟩, specLE_refl p₂⟩
  obtain ⟨s, hsLUB, hscl⟩ := hD.exists_lub_and_mem_closure D hDne hDdir
  obtain ⟨d₀, hd₀⟩ := hDne
  have hsx : s.val.1 = x' := (specLE_iff.1 (hsLUB.1 d₀ hd₀)).1.symm.trans hd₀.1
  have hsr_le : s.val.2.val.val ≤ r := by
    by_contra hlt
    push Not at hlt
    obtain ⟨q, hrq, hqs⟩ := exists_rat_btwn hlt
    let d : HofmannLawsonSpace :=
      ⟨(x', ⟨⟨(q : ℝ), lt_trans hr0 hrq, lt_trans hqs s.val.2.val.property.2⟩⟩),
        ⟨fun _ ↦ ⟨q, rfl⟩, fun _ ↦ hxA⟩⟩
    have hle := (specLE_iff.1 (hsLUB.1 d ⟨rfl, hrq⟩)).2
    exact not_lt_of_ge hle hqs
  have hsr_lt : s.val.2.val.val < r :=
    lt_of_le_of_ne hsr_le fun hEq ↦ hrirr (hEq ▸ s.prop.1 (hsx.symm ▸ hxA))
  let U : Set HofmannLawsonSpace := {p | p.val.2.val.val < r}
  have hUopen : IsOpen U :=
    (LowerOpenUnit.isOpen_lt r).preimage (continuous_snd.comp isEmbedding_val.continuous)
  obtain ⟨d, hdU, hdD⟩ := mem_closure_iff.1 hscl U hUopen hsr_lt
  exact not_lt_of_gt hdD.2 hdU

/-- `HofmannLawsonSpace` is not $T_D$. -/
theorem not_tdSpace : ¬TDSpace HofmannLawsonSpace := fun h ↦ by
  let p : HofmannLawsonSpace := Classical.arbitrary HofmannLawsonSpace
  obtain ⟨U, F, hU, hF, hEq⟩ := h.isLocallyClosed_singleton p
  have hpUF : p ∈ U ∩ F := hEq.symm ▸ mem_singleton p
  obtain ⟨U', hU', rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨V, O, _, hOopen, hp1V, hp2O, hVO⟩ := isOpen_prod_iff.1 hU' p.val.1 p.val.2 hpUF.1
  obtain ⟨a, ha, rfl⟩ := LowerOpenUnit.isOpen_iff.1 hOopen
  obtain ⟨y', hpy', hy'a, hy'prop⟩ :=
    exists_matching_lowerOpenUnit p.val.1.val (le_of_lt p.val.2.val.property.1) hp2O ha.2
  let q : HofmannLawsonSpace := ⟨(p.val.1, y'), hy'prop⟩
  have hqU : q ∈ HofmannLawsonSpace.val ⁻¹' U' := hVO ⟨hp1V, hy'a⟩
  have hqF : q ∈ F :=
    closure_minimal (singleton_subset_iff.2 hpUF.2) hF (specLE_iff.2 ⟨rfl, le_of_lt hpy'⟩)
  have hqp : q = p := mem_singleton_iff.1 (hEq ▸ ⟨hqU, hqF⟩)
  exact ne_of_gt hpy' (congrArg (fun z : HofmannLawsonSpace ↦ z.val.2.val.val) hqp)

/-- `HofmannLawsonSpace` does not have the Scott topology of its specialisation order. -/
theorem not_scottTopologySpace : ¬ScottTopologySpace HofmannLawsonSpace := fun h ↦ by
  let p₀ : HofmannLawsonSpace := Classical.arbitrary HofmannLawsonSpace
  let S : Set HofmannLawsonSpace := {p | p.val.1 = p₀.val.1}
  have hSscott : IsScottOpenSpec S := by
    refine ⟨isSaturated_iff_forall_specLE.2 fun p hp q hpq ↦
        (specLE_iff.1 hpq).1.symm.trans hp,
      fun D ⟨d, hdD⟩ _ s hs hsS ↦ ?_⟩
    exact ⟨d, hdD, (specLE_iff.1 (hs.1 d hdD)).1.trans hsS⟩
  have hSopen : IsOpen S := (h.isOpen_iff_isScottOpenSpec S).2 hSscott
  obtain ⟨U', hU', hU'eq⟩ := isOpen_induced_iff.1 hSopen
  have hp₀U' : p₀.val ∈ U' := by
    change p₀ ∈ HofmannLawsonSpace.val ⁻¹' U'
    rw [hU'eq]; rfl
  obtain ⟨V, O, hVopen, hOopen, hp₀1V, hp₀2O, hVO⟩ := isOpen_prod_iff.1 hU' p₀.val.1 p₀.val.2 hp₀U'
  obtain ⟨a, ha, rfl⟩ := LowerOpenUnit.isOpen_iff.1 hOopen
  obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.1 hVopen p₀.val.1 hp₀1V
  have hx₁ : ∃ x₁ : Set.Icc (0 : ℝ) 1, x₁ ∈ V ∧ x₁ ≠ p₀.val.1 := by
    by_cases hlt : p₀.val.1.val < 1
    · let δ := min (ε / 2) ((1 - p₀.val.1.val) / 2)
      have hδpos : 0 < δ := lt_min (by linarith) (by linarith)
      let x₁ : Set.Icc (0 : ℝ) 1 := ⟨p₀.val.1.val + δ,
        ⟨by linarith [p₀.val.1.property.1],
          by linarith [min_le_right (ε / 2) ((1 - p₀.val.1.val) / 2)]⟩⟩
      refine ⟨x₁, hεsub ?_, fun hEq ↦ by
        have := congrArg Subtype.val hEq; dsimp [x₁] at this; linarith⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
      have hδle : δ ≤ ε / 2 := min_le_left _ _
      constructor <;> dsimp [x₁] <;> linarith
    · have hgt : 0 < p₀.val.1.val := by linarith [p₀.val.1.property.2]
      let δ := min (ε / 2) (p₀.val.1.val / 2)
      have hδpos : 0 < δ := lt_min (by linarith) (by linarith)
      let x₁ : Set.Icc (0 : ℝ) 1 := ⟨p₀.val.1.val - δ,
        ⟨by linarith [min_le_right (ε / 2) (p₀.val.1.val / 2)], by linarith [p₀.val.1.property.2]⟩⟩
      refine ⟨x₁, hεsub ?_, fun hEq ↦ by
        have := congrArg Subtype.val hEq; dsimp [x₁] at this; linarith⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
      have hδle : δ ≤ ε / 2 := min_le_left _ _
      constructor <;> dsimp [x₁] <;> linarith
  obtain ⟨x₁, hx₁V, hx₁ne⟩ := hx₁
  obtain ⟨y₁, _, hy₁a, hy₁prop⟩ :=
    exists_matching_lowerOpenUnit x₁.val le_rfl (lt_trans p₀.val.2.val.property.1 hp₀2O) ha.2
  let p₁ : HofmannLawsonSpace := ⟨(x₁, y₁), hy₁prop⟩
  have hp₁S : p₁ ∈ S := by
    rw [← hU'eq]
    exact hVO ⟨hx₁V, hy₁a⟩
  exact hx₁ne hp₁S

/-- `HofmannLawsonSpace` is not compact. -/
theorem not_compactSpace : ¬CompactSpace HofmannLawsonSpace := fun h ↦ by
  let U : ℕ → Set HofmannLawsonSpace := fun n ↦ {p | p.val.2.val.val < 1 - 1 / ((n : ℝ) + 2)}
  have hUopen : ∀ n : ℕ, IsOpen (U n) := fun n ↦
    (LowerOpenUnit.isOpen_lt _).preimage (continuous_snd.comp isEmbedding_val.continuous)
  have hcov : (univ : Set HofmannLawsonSpace) ⊆ ⋃ n, U n := fun p _ ↦ by
    have hpos : 0 < 1 - p.val.2.val.val := sub_pos.2 p.val.2.val.property.2
    obtain ⟨n, hn⟩ := exists_nat_gt (1 / (1 - p.val.2.val.val))
    refine mem_iUnion.2 ⟨n, ?_⟩
    have hn2 : 1 / (1 - p.val.2.val.val) < (n : ℝ) + 2 := by linarith
    have hdiv : 1 / ((n : ℝ) + 2) < 1 - p.val.2.val.val := by
      rw [div_lt_iff₀ (by positivity : (0 : ℝ) < (n : ℝ) + 2)]
      have := (div_lt_iff₀ hpos).1 hn2
      linarith
    change p.val.2.val.val < 1 - 1 / ((n : ℝ) + 2)
    linarith
  obtain ⟨t, ht⟩ := h.isCompact_univ.elim_finite_subcover U hUopen hcov
  let M : ℕ := t.sup id
  have hlt1 : 1 - 1 / ((M : ℝ) + 2) < 1 := by
    have : (0 : ℝ) < 1 / ((M : ℝ) + 2) := by positivity
    linarith
  have hge0 : (0 : ℝ) ≤ 1 - 1 / ((M : ℝ) + 2) := by
    have : 1 / ((M : ℝ) + 2) ≤ 1 := by
      rw [div_le_one (by positivity : (0 : ℝ) < (M : ℝ) + 2)]
      linarith
    linarith
  obtain ⟨y, hygt, _, hyprop⟩ := exists_matching_lowerOpenUnit 0 hge0 hlt1 le_rfl
  let p : HofmannLawsonSpace := ⟨(⟨0, le_rfl, by norm_num⟩, y), hyprop⟩
  obtain ⟨n, hnt, hpn⟩ := mem_iUnion₂.1 (ht (mem_univ p))
  have hnM : (n : ℝ) ≤ (M : ℝ) := Nat.cast_le.2 (Finset.le_sup (f := id) hnt)
  have hle : 1 - 1 / ((n : ℝ) + 2) ≤ 1 - 1 / ((M : ℝ) + 2) := by
    have hdiv : 1 / ((M : ℝ) + 2) ≤ 1 / ((n : ℝ) + 2) :=
      one_div_le_one_div_of_le (by positivity) (by linarith)
    linarith
  exact not_lt_of_ge (le_trans hle (le_of_lt hygt)) hpn

/-- `HofmannLawsonSpace` is uncountable. -/
theorem not_countable : ¬Countable HofmannLawsonSpace := fun h ↦ by
  have hsurj : Function.Surjective (fun p : HofmannLawsonSpace ↦ p.val.1) := fun x ↦ by
    obtain ⟨y, _, _, hyprop⟩ := exists_matching_lowerOpenUnit x.val le_rfl zero_lt_one le_rfl
    exact ⟨⟨(x, y), hyprop⟩, rfl⟩
  have : Countable (Set.Icc (0 : ℝ) 1) := hsurj.countable
  have hle : #(Set.Icc (0 : ℝ) 1) ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [Cardinal.mk_Icc_real zero_lt_one] at hle
  exact not_lt_of_ge hle Cardinal.aleph0_lt_continuum

/-- `HofmannLawsonSpace` is not a Baire space. -/
theorem not_baireSpace : ¬BaireSpace HofmannLawsonSpace := fun hb ↦ by
  let U : ℕ → Set HofmannLawsonSpace := fun n ↦ {p | p.val.2.val.val < 1 / ((n : ℝ) + 2)}
  have hUopen : ∀ n : ℕ, IsOpen (U n) := fun n ↦
    (LowerOpenUnit.isOpen_lt _).preimage (continuous_snd.comp isEmbedding_val.continuous)
  have hUdense : ∀ n : ℕ, Dense (U n) := fun n ↦ by
    refine dense_iff_inter_open.2 fun W hW ⟨p, hpW⟩ ↦ ?_
    obtain ⟨W', hW', rfl⟩ := isOpen_induced_iff.1 hW
    obtain ⟨V, O, _, hOopen, hp1V, hp2O, hVO⟩ := isOpen_prod_iff.1 hW' p.val.1 p.val.2 hpW
    obtain ⟨a, ha, rfl⟩ := LowerOpenUnit.isOpen_iff.1 hOopen
    have hapos : 0 < a := lt_trans p.val.2.val.property.1 hp2O
    let b : ℝ := min a (1 / ((n : ℝ) + 2))
    have hbpos : 0 < b := lt_min hapos (by positivity)
    have hb1 : b ≤ 1 := le_trans (min_le_left _ _) ha.2
    obtain ⟨y, _, hyb, hyprop⟩ := exists_matching_lowerOpenUnit p.val.1.val le_rfl hbpos hb1
    exact ⟨⟨(p.val.1, y), hyprop⟩, hVO ⟨hp1V, lt_of_lt_of_le hyb (min_le_left _ _)⟩,
      lt_of_lt_of_le hyb (min_le_right _ _)⟩
  have hinter : (⋂ n, U n) = ∅ := by
    ext p
    simp only [mem_iInter, mem_empty_iff_false, iff_false, not_forall]
    have hpos : 0 < p.val.2.val.val := p.val.2.val.property.1
    obtain ⟨n, hn⟩ := exists_nat_gt (1 / p.val.2.val.val)
    refine ⟨n, fun hlt ↦ not_lt_of_gt (show p.val.2.val.val < 1 / ((n : ℝ) + 2) from hlt) ?_⟩
    have hn2 : 1 / p.val.2.val.val < (n : ℝ) + 2 := by linarith
    rw [div_lt_iff₀ (by positivity : (0 : ℝ) < (n : ℝ) + 2)]
    have := (div_lt_iff₀ hpos).1 hn2
    linarith
  have hd := hb.baire_property U hUopen hUdense
  rw [hinter] at hd
  have : Classical.arbitrary HofmannLawsonSpace ∈ closure (∅ : Set HofmannLawsonSpace) := hd _
  simp at this

end HofmannLawsonSpace

/-! ### 2. `TwoChainsTopScottSpace` -/

/-- $V_\omega = (\mathbb{N} \times 2) \oplus 1$ equipped with its Scott topology: two disjoint
$\omega$-chains sharing a common top element. -/
@[ext]
structure TwoChainsTopScottSpace : Type where
  /-- The underlying element of `(ℕ × Bool) ⊕ Unit` (`inr ()` is the top element). -/
  val : (ℕ × Bool) ⊕ Unit

namespace TwoChainsTopScottSpace

/-- The partial order on $V_\omega$: two disjoint $\omega$-chains below a common top element. -/
def vle (x y : TwoChainsTopScottSpace) : Prop :=
  y.val = Sum.inr () ∨
    ∃ (m n : ℕ) (b : Bool), x.val = Sum.inl (m, b) ∧ y.val = Sum.inl (n, b) ∧ m ≤ n

private theorem vle_refl (x : TwoChainsTopScottSpace) : vle x x := by
  cases hx : x.val with
  | inr u => exact Or.inl (by cases u; exact hx)
  | inl p => exact Or.inr ⟨p.1, p.1, p.2, hx, hx, le_rfl⟩

private theorem vle_antisymm {x y : TwoChainsTopScottSpace} (hxy : vle x y) (hyx : vle y x) :
    x = y := by
  rcases hxy with hy | ⟨m, n, b, hx, hy, hmn⟩
  · rcases hyx with hx | ⟨_, _, _, hy', _, _⟩
    · exact TwoChainsTopScottSpace.ext (hx.trans hy.symm)
    · rw [hy] at hy'; exact (Sum.inr_ne_inl hy').elim
  · rcases hyx with hx' | ⟨n', m', b', hy', hx', hnm⟩
    · rw [hx] at hx'; exact (Sum.inl_ne_inr hx').elim
    · have h1 := Sum.inl.inj (hx.symm.trans hx')
      have h2 := Sum.inl.inj (hy.symm.trans hy')
      have hmn' : m = n := le_antisymm hmn (by
        have hm' : m = m' := congrArg Prod.fst h1
        have hn' : n = n' := congrArg Prod.fst h2
        omega)
      exact TwoChainsTopScottSpace.ext (hx.trans (by rw [hmn', ← hy]))

/-- Basic nonempty open set `U_{M, N}` in `TwoChainsTopScottSpace`. -/
def basicOpen (M N : ℕ) : Set TwoChainsTopScottSpace :=
  {x | match x.val with
    | Sum.inr () => True
    | Sum.inl (m, false) => M ≤ m
    | Sum.inl (n, true) => N ≤ n}

@[simp]
private theorem mem_basicOpen_inr (M N : ℕ) :
    (⟨Sum.inr ()⟩ : TwoChainsTopScottSpace) ∈ basicOpen M N := trivial

@[simp]
private theorem mem_basicOpen_inl_false (M N m : ℕ) :
    (⟨Sum.inl (m, false)⟩ : TwoChainsTopScottSpace) ∈ basicOpen M N ↔ M ≤ m := Iff.rfl

@[simp]
private theorem mem_basicOpen_inl_true (M N n : ℕ) :
    (⟨Sum.inl (n, true)⟩ : TwoChainsTopScottSpace) ∈ basicOpen M N ↔ N ≤ n := Iff.rfl

instance : TopologicalSpace TwoChainsTopScottSpace where
  IsOpen U := U = ∅ ∨ ∃ M N : ℕ, U = basicOpen M N
  isOpen_univ := Or.inr ⟨0, 0, by
    ext ⟨⟨m, b⟩ | u⟩
    · cases b <;> simp
    · cases u; simp⟩
  isOpen_inter s t hs ht := by
    rcases hs with rfl | ⟨M₁, N₁, rfl⟩
    · exact Or.inl (empty_inter t)
    · rcases ht with rfl | ⟨M₂, N₂, rfl⟩
      · exact Or.inl (inter_empty _)
      · refine Or.inr ⟨max M₁ M₂, max N₁ N₂, ?_⟩
        ext ⟨⟨m, b⟩ | u⟩
        · cases b <;> simp [max_le_iff]
        · cases u; simp
  isOpen_sUnion S hS := by
    classical
    by_cases hne : (⋃₀ S).Nonempty
    · obtain ⟨x₀, U₀, hU₀S, hx₀U₀⟩ := hne
      rcases hS U₀ hU₀S with rfl | ⟨M₀, N₀, rfl⟩
      · exact hx₀U₀.elim
      · have hexF : ∃ m : ℕ, (⟨Sum.inl (m, false)⟩ : TwoChainsTopScottSpace) ∈ ⋃₀ S :=
          ⟨M₀, basicOpen M₀ N₀, hU₀S, (mem_basicOpen_inl_false M₀ N₀ M₀).2 le_rfl⟩
        have hexT : ∃ n : ℕ, (⟨Sum.inl (n, true)⟩ : TwoChainsTopScottSpace) ∈ ⋃₀ S :=
          ⟨N₀, basicOpen M₀ N₀, hU₀S, (mem_basicOpen_inl_true M₀ N₀ N₀).2 le_rfl⟩
        let M := Nat.find hexF
        let N := Nat.find hexT
        refine Or.inr ⟨M, N, ?_⟩
        ext ⟨⟨m, b⟩ | ⟨⟩⟩
        · cases b
          · constructor
            · intro hm
              exact Nat.find_min' hexF hm
            · intro hMm
              obtain ⟨U, hUS, hMU⟩ := Nat.find_spec hexF
              rcases hS U hUS with rfl | ⟨M', N', rfl⟩
              · exact hMU.elim
              · exact ⟨basicOpen M' N', hUS,
                  (mem_basicOpen_inl_false M' N' m).2
                    (le_trans ((mem_basicOpen_inl_false M' N' M).1 hMU) hMm)⟩
          · constructor
            · intro hm
              exact Nat.find_min' hexT hm
            · intro hNm
              obtain ⟨U, hUS, hNU⟩ := Nat.find_spec hexT
              rcases hS U hUS with rfl | ⟨M', N', rfl⟩
              · exact hNU.elim
              · exact ⟨basicOpen M' N', hUS,
                  (mem_basicOpen_inl_true M' N' m).2
                    (le_trans ((mem_basicOpen_inl_true M' N' N).1 hNU) hNm)⟩
        · exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨basicOpen M₀ N₀, hU₀S, trivial⟩⟩
    · exact Or.inl (Set.not_nonempty_iff_eq_empty.1 hne)

/-- `TwoChainsTopScottSpace` is nonempty. -/
instance instNonempty : Nonempty TwoChainsTopScottSpace := ⟨⟨Sum.inr ()⟩⟩

/-- Characterisation of open sets in `TwoChainsTopScottSpace`. -/
theorem isOpen_iff {U : Set TwoChainsTopScottSpace} :
    IsOpen U ↔ U = ∅ ∨ ∃ M N : ℕ, U = basicOpen M N := Iff.rfl

/-- The specialisation order of `TwoChainsTopScottSpace` coincides with `vle`. -/
theorem specLE_iff {x y : TwoChainsTopScottSpace} : SpecLE x y ↔ vle x y := by
  rw [specLE_iff_forall_isOpen]
  constructor
  · intro h
    cases x with | mk xv =>
    cases y with | mk yv =>
    cases yv with
    | inr u => cases u; exact Or.inl rfl
    | inl q =>
      rcases q with ⟨n, bq⟩
      cases xv with
      | inr u =>
        cases u
        have hmem := h _ (Or.inr ⟨n + 1, n + 1, rfl⟩) (mem_basicOpen_inr (n + 1) (n + 1))
        cases bq
        · exact (Nat.not_succ_le_self n ((mem_basicOpen_inl_false _ _ _).1 hmem)).elim
        · exact (Nat.not_succ_le_self n ((mem_basicOpen_inl_true _ _ _).1 hmem)).elim
      | inl p =>
        rcases p with ⟨m, bp⟩
        cases bp
        · have hmem := h _ (Or.inr ⟨m, n + 1, rfl⟩) ((mem_basicOpen_inl_false m (n + 1) m).2 le_rfl)
          cases bq
          · exact Or.inr ⟨m, n, false, rfl, rfl, (mem_basicOpen_inl_false _ _ _).1 hmem⟩
          · exact (Nat.not_succ_le_self n ((mem_basicOpen_inl_true _ _ _).1 hmem)).elim
        · have hmem := h _ (Or.inr ⟨n + 1, m, rfl⟩) ((mem_basicOpen_inl_true (n + 1) m m).2 le_rfl)
          cases bq
          · exact (Nat.not_succ_le_self n ((mem_basicOpen_inl_false _ _ _).1 hmem)).elim
          · exact Or.inr ⟨m, n, true, rfl, rfl, (mem_basicOpen_inl_true _ _ _).1 hmem⟩
  · intro hxy U hU hxU
    rcases hU with rfl | ⟨M, N, rfl⟩
    · exact hxU.elim
    · rcases hxy with hy | ⟨m, n, b, hx, hy, hmn⟩
      · exact TwoChainsTopScottSpace.ext hy ▸ mem_basicOpen_inr M N
      · have hx' : x = ⟨Sum.inl (m, b)⟩ := TwoChainsTopScottSpace.ext hx
        have hy' : y = ⟨Sum.inl (n, b)⟩ := TwoChainsTopScottSpace.ext hy
        subst hx'; subst hy'
        cases b
        · exact (mem_basicOpen_inl_false M N n).2
            (le_trans ((mem_basicOpen_inl_false M N m).1 hxU) hmn)
        · exact (mem_basicOpen_inl_true M N n).2
            (le_trans ((mem_basicOpen_inl_true M N m).1 hxU) hmn)

/-- `TwoChainsTopScottSpace` is $T_0$. -/
instance instT0Space : T0Space TwoChainsTopScottSpace :=
  (t0Space_iff_inseparable TwoChainsTopScottSpace).2 fun _ _ hxy ↦
    vle_antisymm (specLE_iff.1 (specLE_iff_specializes.2 hxy.symm.specializes))
      (specLE_iff.1 (specLE_iff_specializes.2 hxy.specializes))

/-- `TwoChainsTopScottSpace` is a $d$-space. -/
instance instDSpace : DSpace TwoChainsTopScottSpace where
  t0 := inferInstance
  exists_lub_and_mem_closure D hDne hDdir := by
    classical
    by_cases htop : (⟨Sum.inr ()⟩ : TwoChainsTopScottSpace) ∈ D
    · exact ⟨⟨Sum.inr ()⟩, ⟨fun _ _ ↦ specLE_iff.2 (Or.inl rfl), fun _ hu ↦ hu _ htop⟩,
        subset_closure htop⟩
    · obtain ⟨d₀, hd₀D⟩ := hDne
      cases hd₀val : d₀.val with
      | inr u =>
        cases u
        exact (htop (TwoChainsTopScottSpace.ext hd₀val ▸ hd₀D)).elim
      | inl p₀ =>
        rcases p₀ with ⟨m₁, b₀⟩
        have hsame : ∀ d ∈ D, ∃ m : ℕ, d.val = Sum.inl (m, b₀) := fun d hd ↦ by
          obtain ⟨u, huD, hd₀u, hdu⟩ := hDdir d₀ hd₀D d hd
          have hunot : u.val ≠ Sum.inr () := fun h ↦ htop (TwoChainsTopScottSpace.ext h ▸ huD)
          obtain ⟨_, _, b₁, h1, hu1, _⟩ := (specLE_iff.1 hd₀u).resolve_left hunot
          obtain ⟨m, _, b₂, hd2, hu2, _⟩ := (specLE_iff.1 hdu).resolve_left hunot
          have hb₁ : b₁ = b₀ := (congrArg Prod.snd (Sum.inl.inj (hd₀val.symm.trans h1))).symm
          have hb₂ : b₂ = b₁ := (congrArg Prod.snd (Sum.inl.inj (hu1.symm.trans hu2))).symm
          exact ⟨m, by rw [hd2, hb₂, hb₁]⟩
        let S : Set ℕ := {m : ℕ | (⟨Sum.inl (m, b₀)⟩ : TwoChainsTopScottSpace) ∈ D}
        have hSne : S.Nonempty := ⟨m₁, show (⟨Sum.inl (m₁, b₀)⟩ : TwoChainsTopScottSpace) ∈ D from
          TwoChainsTopScottSpace.ext hd₀val ▸ hd₀D⟩
        by_cases hbdd : ∃ M : ℕ, ∀ m ∈ S, m ≤ M
        · obtain ⟨M, hM⟩ := hbdd
          have hSfin : S.Finite := (Set.finite_Iic M).subset hM
          let m₀ := hSfin.toFinset.max' (hSfin.toFinset_nonempty.2 hSne)
          have hm₀D : (⟨Sum.inl (m₀, b₀)⟩ : TwoChainsTopScottSpace) ∈ D :=
            hSfin.mem_toFinset.1 (Finset.max'_mem _ _)
          refine ⟨⟨Sum.inl (m₀, b₀)⟩, ⟨fun d hd ↦ ?_, fun u hu ↦ hu _ hm₀D⟩,
            subset_closure hm₀D⟩
          obtain ⟨m, hdm⟩ := hsame d hd
          have hmS : m ∈ S := show (⟨Sum.inl (m, b₀)⟩ : TwoChainsTopScottSpace) ∈ D from
            TwoChainsTopScottSpace.ext hdm ▸ hd
          exact specLE_iff.2 (Or.inr ⟨m, m₀, b₀, hdm, rfl,
            Finset.le_max' _ m (hSfin.mem_toFinset.2 hmS)⟩)
        · push Not at hbdd
          refine ⟨⟨Sum.inr ()⟩, ⟨fun _ _ ↦ specLE_iff.2 (Or.inl rfl), fun u hu ↦ ?_⟩, ?_⟩
          · cases huval : u.val with
            | inr v => cases v; exact specLE_iff.2 (Or.inl huval)
            | inl q =>
              obtain ⟨m, hmS, hmq⟩ := hbdd q.1
              have hle := specLE_iff.1 (hu _ hmS)
              rcases hle with h | ⟨m', n', _, h1, h2, hmn⟩
              · rw [huval] at h; exact (Sum.inl_ne_inr h).elim
              · have hm' : m = m' := congrArg Prod.fst (Sum.inl.inj h1)
                have hn' : q.1 = n' := congrArg Prod.fst (Sum.inl.inj (huval.symm.trans h2))
                omega
          · rw [mem_closure_iff]
            rintro U (rfl | ⟨M, N, rfl⟩) htopU
            · exact htopU.elim
            · obtain ⟨m, hmS, hmgt⟩ := hbdd (max M N)
              refine ⟨⟨Sum.inl (m, b₀)⟩, ?_, hmS⟩
              cases b₀
              · exact (mem_basicOpen_inl_false M N m).2 (by omega)
              · exact (mem_basicOpen_inl_true M N m).2 (by omega)

/-- `TwoChainsTopScottSpace` is sober. -/
instance instSoberSpace : SoberSpace TwoChainsTopScottSpace where
  toT0Space := inferInstance
  sober {F} hFirr hFcl := by
    rcases isOpen_iff.1 hFcl.isOpen_compl with hEq | ⟨M, N, hEq⟩
    · have hFuniv : F = univ := compl_empty_iff.1 hEq
      refine ⟨⟨Sum.inr ()⟩, subset_antisymm (hFuniv ▸ subset_univ _) fun _ _ ↦ ?_⟩
      exact specLE_iff.2 (Or.inl rfl)
    · have hFfin : F.Finite := by
        have hsub : F ⊆ ((fun m ↦ (⟨Sum.inl (m, false)⟩ : TwoChainsTopScottSpace)) '' Set.Iio M) ∪
            ((fun n ↦ (⟨Sum.inl (n, true)⟩ : TwoChainsTopScottSpace)) '' Set.Iio N) := by
          rintro ⟨x⟩ hxF
          have hnot : (⟨x⟩ : TwoChainsTopScottSpace) ∉ basicOpen M N := by
            rw [← hEq]; exact not_not.2 hxF
          cases x with
          | inr u => cases u; exact (hnot trivial).elim
          | inl p =>
            rcases p with ⟨m, b⟩
            cases b
            · exact Or.inl ⟨m, not_le.1 fun hle ↦ hnot ((mem_basicOpen_inl_false M N m).2 hle), rfl⟩
            · exact Or.inr ⟨m, not_le.1 fun hle ↦ hnot ((mem_basicOpen_inl_true M N m).2 hle), rfl⟩
        exact (((Set.finite_Iio M).image _).union ((Set.finite_Iio N).image _)).subset hsub
      obtain ⟨x, _, hxEq⟩ := exists_generic_of_finite_isIrreducible hFfin hFirr hFcl
      exact ⟨x, hxEq.symm⟩

/-- `TwoChainsTopScottSpace` has the Scott topology of its specialisation order. -/
instance instScottTopologySpace : ScottTopologySpace TwoChainsTopScottSpace where
  isOpen_iff_isScottOpenSpec U := by
    refine ⟨isScottOpenSpec_of_isOpen_of_dSpace, fun ⟨hsat, hdir⟩ ↦ ?_⟩
    classical
    by_cases hne : U.Nonempty
    · obtain ⟨x₀, hx₀U⟩ := hne
      have htopU : (⟨Sum.inr ()⟩ : TwoChainsTopScottSpace) ∈ U :=
        isSaturated_iff_forall_specLE.1 hsat x₀ hx₀U ⟨Sum.inr ()⟩ (specLE_iff.2 (Or.inl rfl))
      have hbranch : ∀ b : Bool, ∃ m : ℕ, (⟨Sum.inl (m, b)⟩ : TwoChainsTopScottSpace) ∈ U := by
        intro b
        let D : Set TwoChainsTopScottSpace := range fun m : ℕ ↦ ⟨Sum.inl (m, b)⟩
        have hDdir : DirectedOn SpecLE D := by
          rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
          exact ⟨⟨Sum.inl (max m n, b)⟩, ⟨max m n, rfl⟩,
            specLE_iff.2 (Or.inr ⟨m, max m n, b, rfl, rfl, le_max_left _ _⟩),
            specLE_iff.2 (Or.inr ⟨n, max m n, b, rfl, rfl, le_max_right _ _⟩)⟩
        have hDlub : IsSpecLUB D ⟨Sum.inr ()⟩ := by
          refine ⟨fun _ _ ↦ specLE_iff.2 (Or.inl rfl), fun u hu ↦ ?_⟩
          cases huval : u.val with
          | inr v => cases v; exact specLE_iff.2 (Or.inl huval)
          | inl q =>
            have hle := specLE_iff.1 (hu ⟨Sum.inl (q.1 + 1, b)⟩ ⟨q.1 + 1, rfl⟩)
            rcases hle with h | ⟨m', n', _, h1, h2, hmn⟩
            · rw [huval] at h; exact (Sum.inl_ne_inr h).elim
            · have hm' : q.1 + 1 = m' := congrArg Prod.fst (Sum.inl.inj h1)
              have hn' : q.1 = n' := congrArg Prod.fst (Sum.inl.inj (huval.symm.trans h2))
              omega
        obtain ⟨_, ⟨m, rfl⟩, hmU⟩ :=
          hdir D ⟨⟨Sum.inl (0, b)⟩, 0, rfl⟩ hDdir ⟨Sum.inr ()⟩ hDlub htopU
        exact ⟨m, hmU⟩
      let M := Nat.find (hbranch false)
      let N := Nat.find (hbranch true)
      refine Or.inr ⟨M, N, ?_⟩
      ext ⟨⟨m, b⟩ | ⟨⟩⟩
      · cases b
        · exact ⟨fun hm ↦ Nat.find_min' (hbranch false) hm, fun hMm ↦
            isSaturated_iff_forall_specLE.1 hsat _ (Nat.find_spec (hbranch false)) _
              (specLE_iff.2 (Or.inr ⟨M, m, false, rfl, rfl, hMm⟩))⟩
        · exact ⟨fun hm ↦ Nat.find_min' (hbranch true) hm, fun hNm ↦
            isSaturated_iff_forall_specLE.1 hsat _ (Nat.find_spec (hbranch true)) _
              (specLE_iff.2 (Or.inr ⟨N, m, true, rfl, rfl, hNm⟩))⟩
      · exact ⟨fun _ ↦ trivial, fun _ ↦ htopU⟩
    · exact Or.inl (Set.not_nonempty_iff_eq_empty.1 hne)

/-- `TwoChainsTopScottSpace` is Noetherian. -/
instance instNoetherianSpace : NoetherianSpace TwoChainsTopScottSpace := by
  rw [noetherianSpace_iff_isCompact]
  intro s
  classical
  have hbranch : ∀ b : Bool,
      IsCompact (s ∩ {x : TwoChainsTopScottSpace | ∃ m, x.val = Sum.inl (m, b)}) := by
    intro b
    by_cases hex : ∃ m : ℕ, (⟨Sum.inl (m, b)⟩ : TwoChainsTopScottSpace) ∈ s
    · let m₀ := Nat.find hex
      have hm₀ : (⟨Sum.inl (m₀, b)⟩ : TwoChainsTopScottSpace) ∈ s := Nat.find_spec hex
      refine isCompact_iff_finite_subcover.2 fun U hU hcov ↦ ?_
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov ⟨hm₀, m₀, rfl⟩)
      refine ⟨{i}, fun x ⟨hxs, m, hxm⟩ ↦ mem_biUnion (Finset.mem_singleton_self i) ?_⟩
      have hm₀le : m₀ ≤ m := Nat.find_min' hex (TwoChainsTopScottSpace.ext hxm ▸ hxs)
      exact specLE_iff_forall_isOpen.1 (specLE_iff.2 (Or.inr ⟨m₀, m, b, rfl, hxm, hm₀le⟩))
        (U i) (hU i) hi
    · have hempty : s ∩ {x : TwoChainsTopScottSpace | ∃ m, x.val = Sum.inl (m, b)} = ∅ := by
        ext x
        simp only [mem_inter_iff, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and,
          not_exists]
        intro hxs m hxm
        exact hex ⟨m, TwoChainsTopScottSpace.ext hxm ▸ hxs⟩
      rw [hempty]
      exact isCompact_empty
  have htop : IsCompact (s ∩ {⟨Sum.inr ()⟩}) :=
    ((finite_singleton _).subset inter_subset_right).isCompact
  have hEq : s = (s ∩ {x | ∃ m, x.val = Sum.inl (m, false)}) ∪
      (s ∩ {x | ∃ m, x.val = Sum.inl (m, true)}) ∪ (s ∩ {⟨Sum.inr ()⟩}) := by
    ext ⟨⟨m, b⟩ | ⟨⟩⟩
    · cases b <;> simp
    · simp
  rw [hEq]
  exact ((hbranch false).union (hbranch true)).union htop

/-- `TwoChainsTopScottSpace` is countable. -/
instance instCountable : Countable TwoChainsTopScottSpace :=
  Function.Injective.countable (f := TwoChainsTopScottSpace.val)
    fun _ _ h ↦ TwoChainsTopScottSpace.ext h

/-- `TwoChainsTopScottSpace` is second countable. -/
instance instSecondCountableTopology : SecondCountableTopology TwoChainsTopScottSpace := by
  let ℬ : Set (Set TwoChainsTopScottSpace) :=
    insert ∅ (range fun p : ℕ × ℕ ↦ basicOpen p.1 p.2)
  have hℬeq : ℬ = {U : Set TwoChainsTopScottSpace | IsOpen U} := by
    ext U
    simp only [ℬ, mem_insert_iff, mem_range, Prod.exists, mem_ofPred_eq, isOpen_iff]
    exact ⟨fun h ↦ h.imp id (fun ⟨M, N, hEq⟩ ↦ ⟨M, N, hEq.symm⟩),
      fun h ↦ h.imp id (fun ⟨M, N, hEq⟩ ↦ ⟨M, N, hEq.symm⟩)⟩
  have hℬbasis : IsTopologicalBasis ℬ := by
    rw [hℬeq]
    exact isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h) fun _ U hx hU ↦ ⟨U, hU, hx, Subset.rfl⟩
  exact ⟨⟨ℬ, (countable_range _).insert ∅, hℬbasis.eq_generateFrom⟩⟩

/-- `TwoChainsTopScottSpace` is a Baire space. -/
instance instBaireSpace : BaireSpace TwoChainsTopScottSpace :=
  baireSpace_of_exists_mem_every_nonempty_open ⟨Sum.inr ()⟩ fun _ hU hUne ↦ by
    rcases hU with rfl | ⟨_, _, rfl⟩
    · exact (hUne.ne_empty rfl).elim
    · trivial

/-- `TwoChainsTopScottSpace` is not a $C$-space. -/
theorem not_cSpace : ¬CSpace TwoChainsTopScottSpace := fun h ↦ by
  obtain ⟨y, _, hmem⟩ := h.exists_mem_interior_saturation univ isOpen_univ ⟨Sum.inr ()⟩ trivial
  obtain ⟨W, hWsat, hWopen, htopW⟩ := mem_interior.1 hmem
  rcases hWopen with rfl | ⟨M, N, rfl⟩
  · exact htopW
  · have hF : vle y ⟨Sum.inl (M, false)⟩ := by
      have := hWsat ((mem_basicOpen_inl_false M N M).2 le_rfl)
      rwa [saturation_singleton_eq, mem_ofPred_eq, specLE_iff] at this
    have hT : vle y ⟨Sum.inl (N, true)⟩ := by
      have := hWsat ((mem_basicOpen_inl_true M N N).2 le_rfl)
      rwa [saturation_singleton_eq, mem_ofPred_eq, specLE_iff] at this
    rcases hF with h1 | ⟨_, _, b₁, hy1, hF1, _⟩
    · exact Sum.inl_ne_inr h1
    · rcases hT with h2 | ⟨_, _, b₂, hy2, hT2, _⟩
      · exact Sum.inl_ne_inr h2
      · have hb1 : b₁ = false := (congrArg Prod.snd (Sum.inl.inj hF1)).symm
        have hb2 : b₂ = true := (congrArg Prod.snd (Sum.inl.inj hT2)).symm
        have hbeq : b₁ = b₂ := congrArg Prod.snd (Sum.inl.inj (hy1.symm.trans hy2))
        exact Bool.false_ne_true (hb1.symm.trans (hbeq.trans hb2))

/-- `TwoChainsTopScottSpace` is not $T_D$. -/
theorem not_tdSpace : ¬TDSpace TwoChainsTopScottSpace := fun h ↦ by
  obtain ⟨U, F, hU, hF, hEq⟩ := h.isLocallyClosed_singleton ⟨Sum.inr ()⟩
  have htop : (⟨Sum.inr ()⟩ : TwoChainsTopScottSpace) ∈ U ∩ F := hEq.symm ▸ mem_singleton _
  rcases hU with rfl | ⟨M, N, rfl⟩
  · exact htop.1
  · have hmemU : (⟨Sum.inl (M, false)⟩ : TwoChainsTopScottSpace) ∈ basicOpen M N :=
      (mem_basicOpen_inl_false M N M).2 le_rfl
    have hmemF : (⟨Sum.inl (M, false)⟩ : TwoChainsTopScottSpace) ∈ F :=
      closure_minimal (singleton_subset_iff.2 htop.2) hF (specLE_iff.2 (Or.inl rfl))
    have hsing : (⟨Sum.inl (M, false)⟩ : TwoChainsTopScottSpace) = ⟨Sum.inr ()⟩ :=
      mem_singleton_iff.1 (hEq ▸ ⟨hmemU, hmemF⟩)
    exact Sum.inl_ne_inr (congrArg val hsing)

/-- `TwoChainsTopScottSpace` is infinite (not finite). -/
theorem not_finite : ¬Finite TwoChainsTopScottSpace := by
  rw [not_finite_iff_infinite]
  exact Infinite.of_injective (fun n : ℕ ↦ (⟨Sum.inl (n, false)⟩ : TwoChainsTopScottSpace))
    fun _ _ h ↦ congrArg Prod.fst (Sum.inl.inj (congrArg val h))

end TwoChainsTopScottSpace

/-! ### 3. `TwoOmegaOneTopScottSpace` -/

/-- $V_{\omega_1} = (\omega_1 \times 2) \oplus 1$ equipped with its Scott topology: two disjoint
copies of $\omega_1$ sharing a common top element. -/
@[ext]
structure TwoOmegaOneTopScottSpace : Type where
  /-- The underlying element of `(OmegaOne × Bool) ⊕ Unit` (`inr ()` is the top element). -/
  val : (OmegaOne × Bool) ⊕ Unit

namespace TwoOmegaOneTopScottSpace

/-- Non-limit ordinals in `OmegaOne`: `⊥` or a successor ordinal. -/
def IsNonLimit (α : OmegaOne) : Prop :=
  α = ⊥ ∨ ∃ β : OmegaOne, α = Order.succ β

/-- The partial order on $V_{\omega_1}$: two disjoint $\omega_1$-chains below a common top. -/
def vle (x y : TwoOmegaOneTopScottSpace) : Prop :=
  y.val = Sum.inr () ∨
    ∃ (α β : OmegaOne) (b : Bool), x.val = Sum.inl (α, b) ∧ y.val = Sum.inl (β, b) ∧ α ≤ β

private theorem vle_antisymm {x y : TwoOmegaOneTopScottSpace} (hxy : vle x y) (hyx : vle y x) :
    x = y := by
  rcases hxy with hy | ⟨α, β, b, hx, hy, hαβ⟩
  · rcases hyx with hx | ⟨_, _, _, hy', _, _⟩
    · exact TwoOmegaOneTopScottSpace.ext (hx.trans hy.symm)
    · rw [hy] at hy'; exact (Sum.inr_ne_inl hy').elim
  · rcases hyx with hx' | ⟨β', α', _, hy', hx', hβα⟩
    · rw [hx] at hx'; exact (Sum.inl_ne_inr hx').elim
    · have h1 : α = α' := congrArg Prod.fst (Sum.inl.inj (hx.symm.trans hx'))
      have h2 : β = β' := congrArg Prod.fst (Sum.inl.inj (hy.symm.trans hy'))
      have hEq : α = β := le_antisymm hαβ (h1 ▸ h2 ▸ hβα)
      exact TwoOmegaOneTopScottSpace.ext (hx.trans (by rw [hEq, ← hy]))

/-- Basic nonempty open set `U_{α, β}` in `TwoOmegaOneTopScottSpace`. -/
def basicOpen (α β : OmegaOne) : Set TwoOmegaOneTopScottSpace :=
  {x | match x.val with
    | Sum.inr () => True
    | Sum.inl (γ, false) => α ≤ γ
    | Sum.inl (δ, true) => β ≤ δ}

@[simp]
private theorem mem_basicOpen_inr (α β : OmegaOne) :
    (⟨Sum.inr ()⟩ : TwoOmegaOneTopScottSpace) ∈ basicOpen α β := trivial

@[simp]
private theorem mem_basicOpen_inl_false (α β γ : OmegaOne) :
    (⟨Sum.inl (γ, false)⟩ : TwoOmegaOneTopScottSpace) ∈ basicOpen α β ↔ α ≤ γ := Iff.rfl

@[simp]
private theorem mem_basicOpen_inl_true (α β δ : OmegaOne) :
    (⟨Sum.inl (δ, true)⟩ : TwoOmegaOneTopScottSpace) ∈ basicOpen α β ↔ β ≤ δ := Iff.rfl

private theorem isNonLimit_max {α β : OmegaOne} (hα : IsNonLimit α) (hβ : IsNonLimit β) :
    IsNonLimit (max α β) := by
  rcases le_total α β with h | h
  · rwa [max_eq_right h]
  · rwa [max_eq_left h]

instance : TopologicalSpace TwoOmegaOneTopScottSpace where
  IsOpen U := U = ∅ ∨ ∃ α β : OmegaOne, IsNonLimit α ∧ IsNonLimit β ∧ U = basicOpen α β
  isOpen_univ := Or.inr ⟨⊥, ⊥, Or.inl rfl, Or.inl rfl, by
    ext ⟨⟨γ, b⟩ | u⟩
    · cases b <;> simp
    · cases u; simp⟩
  isOpen_inter s t hs ht := by
    rcases hs with rfl | ⟨α₁, β₁, hα₁, hβ₁, rfl⟩
    · exact Or.inl (empty_inter t)
    · rcases ht with rfl | ⟨α₂, β₂, hα₂, hβ₂, rfl⟩
      · exact Or.inl (inter_empty _)
      · refine Or.inr ⟨max α₁ α₂, max β₁ β₂, isNonLimit_max hα₁ hα₂, isNonLimit_max hβ₁ hβ₂, ?_⟩
        ext ⟨⟨γ, b⟩ | u⟩
        · cases b <;> simp [max_le_iff]
        · cases u; simp
  isOpen_sUnion S hS := by
    let A : Set OmegaOne := {α | IsNonLimit α ∧ ∃ β, IsNonLimit β ∧ basicOpen α β ∈ S}
    let B : Set OmegaOne := {β | IsNonLimit β ∧ ∃ α, IsNonLimit α ∧ basicOpen α β ∈ S}
    by_cases hne : (⋃₀ S).Nonempty
    · obtain ⟨x₀, U₀, hU₀S, hx₀U₀⟩ := hne
      rcases hS U₀ hU₀S with rfl | ⟨α₀, β₀, hα₀, hβ₀, rfl⟩
      · exact hx₀U₀.elim
      · have hAne : A.Nonempty := ⟨α₀, hα₀, β₀, hβ₀, hU₀S⟩
        have hBne : B.Nonempty := ⟨β₀, hβ₀, α₀, hα₀, hU₀S⟩
        let αm := WellFounded.min wellFounded_lt A hAne
        let βm := WellFounded.min wellFounded_lt B hBne
        have hαmA : αm ∈ A := WellFounded.min_mem wellFounded_lt A hAne
        have hβmB : βm ∈ B := WellFounded.min_mem wellFounded_lt B hBne
        refine Or.inr ⟨αm, βm, hαmA.1, hβmB.1, ?_⟩
        ext ⟨⟨γ, b⟩ | ⟨⟩⟩
        · cases b
          · constructor
            · rintro ⟨U, hUS, hγU⟩
              rcases hS U hUS with rfl | ⟨α, β, hα, hβ, rfl⟩
              · exact hγU.elim
              · exact (mem_basicOpen_inl_false αm βm γ).2
                  (le_trans (not_lt.1 (WellFounded.not_lt_min wellFounded_lt A ⟨hα, β, hβ, hUS⟩))
                    ((mem_basicOpen_inl_false α β γ).1 hγU))
            · intro hle
              obtain ⟨β, _, hmem⟩ := hαmA.2
              exact ⟨basicOpen αm β, hmem, (mem_basicOpen_inl_false αm β γ).2
                ((mem_basicOpen_inl_false αm βm γ).1 hle)⟩
          · constructor
            · rintro ⟨U, hUS, hγU⟩
              rcases hS U hUS with rfl | ⟨α, β, hα, hβ, rfl⟩
              · exact hγU.elim
              · exact (mem_basicOpen_inl_true αm βm γ).2
                  (le_trans (not_lt.1 (WellFounded.not_lt_min wellFounded_lt B ⟨hβ, α, hα, hUS⟩))
                    ((mem_basicOpen_inl_true α β γ).1 hγU))
            · intro hle
              obtain ⟨α, _, hmem⟩ := hβmB.2
              exact ⟨basicOpen α βm, hmem, (mem_basicOpen_inl_true α βm γ).2
                ((mem_basicOpen_inl_true αm βm γ).1 hle)⟩
        · exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨basicOpen α₀ β₀, hU₀S, trivial⟩⟩
    · exact Or.inl (Set.not_nonempty_iff_eq_empty.1 hne)

/-- `TwoOmegaOneTopScottSpace` is nonempty. -/
instance instNonempty : Nonempty TwoOmegaOneTopScottSpace := ⟨⟨Sum.inr ()⟩⟩

/-- Characterisation of open sets in `TwoOmegaOneTopScottSpace`. -/
theorem isOpen_iff {U : Set TwoOmegaOneTopScottSpace} :
    IsOpen U ↔ U = ∅ ∨ ∃ α β : OmegaOne, IsNonLimit α ∧ IsNonLimit β ∧ U = basicOpen α β := Iff.rfl

/-- The specialisation order of `TwoOmegaOneTopScottSpace` coincides with `vle`. -/
theorem specLE_iff {x y : TwoOmegaOneTopScottSpace} : SpecLE x y ↔ vle x y := by
  rw [specLE_iff_forall_isOpen]
  constructor
  · intro h
    cases x with | mk xv =>
    cases y with | mk yv =>
    cases yv with
    | inr u => cases u; exact Or.inl rfl
    | inl q =>
      rcases q with ⟨β, bq⟩
      cases xv with
      | inr u =>
        cases u
        have hmem := h _
          (Or.inr ⟨Order.succ β, Order.succ β, Or.inr ⟨β, rfl⟩, Or.inr ⟨β, rfl⟩, rfl⟩)
          (mem_basicOpen_inr _ _)
        cases bq
        · exact (not_le_of_gt (Order.lt_succ β) ((mem_basicOpen_inl_false _ _ _).1 hmem)).elim
        · exact (not_le_of_gt (Order.lt_succ β) ((mem_basicOpen_inl_true _ _ _).1 hmem)).elim
      | inl p =>
        rcases p with ⟨α, bp⟩
        cases bp
        · cases bq
          · by_contra hnot
            have hlt : β < α := by
              by_contra hle
              exact hnot (Or.inr ⟨α, β, false, rfl, rfl, not_lt.1 hle⟩)
            have hmem := h _ (Or.inr ⟨Order.succ β, ⊥, Or.inr ⟨β, rfl⟩, Or.inl rfl, rfl⟩)
              ((mem_basicOpen_inl_false _ _ _).2 (Order.succ_le_of_lt hlt))
            exact not_le_of_gt (Order.lt_succ β) ((mem_basicOpen_inl_false _ _ _).1 hmem)
          · have hmem := h _ (Or.inr ⟨⊥, Order.succ β, Or.inl rfl, Or.inr ⟨β, rfl⟩, rfl⟩)
              ((mem_basicOpen_inl_false _ _ _).2 bot_le)
            exact (not_le_of_gt (Order.lt_succ β) ((mem_basicOpen_inl_true _ _ _).1 hmem)).elim
        · cases bq
          · have hmem := h _ (Or.inr ⟨Order.succ β, ⊥, Or.inr ⟨β, rfl⟩, Or.inl rfl, rfl⟩)
              ((mem_basicOpen_inl_true _ _ _).2 bot_le)
            exact (not_le_of_gt (Order.lt_succ β) ((mem_basicOpen_inl_false _ _ _).1 hmem)).elim
          · by_contra hnot
            have hlt : β < α := by
              by_contra hle
              exact hnot (Or.inr ⟨α, β, true, rfl, rfl, not_lt.1 hle⟩)
            have hmem := h _ (Or.inr ⟨⊥, Order.succ β, Or.inl rfl, Or.inr ⟨β, rfl⟩, rfl⟩)
              ((mem_basicOpen_inl_true _ _ _).2 (Order.succ_le_of_lt hlt))
            exact not_le_of_gt (Order.lt_succ β) ((mem_basicOpen_inl_true _ _ _).1 hmem)
  · intro hxy U hU hxU
    rcases hU with rfl | ⟨α, β, _, _, rfl⟩
    · exact hxU.elim
    · rcases hxy with hy | ⟨α', β', b, hx, hy, hle⟩
      · exact TwoOmegaOneTopScottSpace.ext hy ▸ mem_basicOpen_inr α β
      · have hx' : x = ⟨Sum.inl (α', b)⟩ := TwoOmegaOneTopScottSpace.ext hx
        have hy' : y = ⟨Sum.inl (β', b)⟩ := TwoOmegaOneTopScottSpace.ext hy
        subst hx'; subst hy'
        cases b
        · exact (mem_basicOpen_inl_false α β β').2
            (le_trans ((mem_basicOpen_inl_false α β α').1 hxU) hle)
        · exact (mem_basicOpen_inl_true α β β').2
            (le_trans ((mem_basicOpen_inl_true α β α').1 hxU) hle)

/-- `TwoOmegaOneTopScottSpace` is $T_0$. -/
instance instT0Space : T0Space TwoOmegaOneTopScottSpace :=
  (t0Space_iff_inseparable TwoOmegaOneTopScottSpace).2 fun _ _ hxy ↦
    vle_antisymm (specLE_iff.1 (specLE_iff_specializes.2 hxy.symm.specializes))
      (specLE_iff.1 (specLE_iff_specializes.2 hxy.specializes))

/-- `TwoOmegaOneTopScottSpace` is a $d$-space. -/
instance instDSpace : DSpace TwoOmegaOneTopScottSpace where
  t0 := inferInstance
  exists_lub_and_mem_closure D hDne hDdir := by
    by_cases htop : (⟨Sum.inr ()⟩ : TwoOmegaOneTopScottSpace) ∈ D
    · exact ⟨⟨Sum.inr ()⟩, ⟨fun _ _ ↦ specLE_iff.2 (Or.inl rfl), fun _ hu ↦ hu _ htop⟩,
        subset_closure htop⟩
    · obtain ⟨d₀, hd₀D⟩ := hDne
      cases hd₀val : d₀.val with
      | inr u =>
        cases u
        exact (htop (TwoOmegaOneTopScottSpace.ext hd₀val ▸ hd₀D)).elim
      | inl p₀ =>
        rcases p₀ with ⟨α₀, b₀⟩
        have hsame : ∀ d ∈ D, ∃ α : OmegaOne, d.val = Sum.inl (α, b₀) := fun d hd ↦ by
          obtain ⟨u, huD, hd₀u, hdu⟩ := hDdir d₀ hd₀D d hd
          have hunot : u.val ≠ Sum.inr () := fun h ↦ htop (TwoOmegaOneTopScottSpace.ext h ▸ huD)
          obtain ⟨_, _, b₁, h1, hu1, _⟩ := (specLE_iff.1 hd₀u).resolve_left hunot
          obtain ⟨α, _, b₂, hd2, hu2, _⟩ := (specLE_iff.1 hdu).resolve_left hunot
          have hb₁ : b₁ = b₀ := (congrArg Prod.snd (Sum.inl.inj (hd₀val.symm.trans h1))).symm
          have hb₂ : b₂ = b₁ := (congrArg Prod.snd (Sum.inl.inj (hu1.symm.trans hu2))).symm
          exact ⟨α, by rw [hd2, hb₂, hb₁]⟩
        let A : Set OmegaOne :=
          {α : OmegaOne | (⟨Sum.inl (α, b₀)⟩ : TwoOmegaOneTopScottSpace) ∈ D}
        have hAne : A.Nonempty := ⟨α₀, show (⟨Sum.inl (α₀, b₀)⟩ : TwoOmegaOneTopScottSpace) ∈ D from
          TwoOmegaOneTopScottSpace.ext hd₀val ▸ hd₀D⟩
        by_cases hbdd : BddAbove A
        · let s : OmegaOne := sSup A
          refine ⟨⟨Sum.inl (s, b₀)⟩, ⟨fun d hd ↦ ?_, fun u hu ↦ ?_⟩, ?_⟩
          · obtain ⟨α, hdm⟩ := hsame d hd
            have hαA : α ∈ A := show (⟨Sum.inl (α, b₀)⟩ : TwoOmegaOneTopScottSpace) ∈ D from
              TwoOmegaOneTopScottSpace.ext hdm ▸ hd
            exact specLE_iff.2 (Or.inr ⟨α, s, b₀, hdm, rfl, le_csSup hbdd hαA⟩)
          · cases huval : u.val with
            | inr v => cases v; exact specLE_iff.2 (Or.inl huval)
            | inl q =>
              rcases q with ⟨β, bq⟩
              have hq : ∀ α ∈ A, α ≤ β ∧ b₀ = bq := fun α hαA ↦ by
                rcases specLE_iff.1 (hu _ hαA) with h | ⟨α', β', b, h1, h2, hle⟩
                · rw [huval] at h; exact (Sum.inl_ne_inr h).elim
                · have hα' : α = α' := congrArg Prod.fst (Sum.inl.inj h1)
                  have hβ' : β = β' := congrArg Prod.fst (Sum.inl.inj (huval.symm.trans h2))
                  have hb1 : b₀ = b := congrArg Prod.snd (Sum.inl.inj h1)
                  have hb2 : bq = b := congrArg Prod.snd (Sum.inl.inj (huval.symm.trans h2))
                  exact ⟨hα' ▸ hβ' ▸ hle, hb1.trans hb2.symm⟩
              have hbq : b₀ = bq := (hq _ hAne.some_mem).2
              exact specLE_iff.2 (Or.inr ⟨s, β, b₀, rfl, by rw [huval, hbq],
                csSup_le hAne fun α hαA ↦ (hq α hαA).1⟩)
          · rw [mem_closure_iff]
            rintro U (rfl | ⟨α, β, hα, hβ, rfl⟩) hsU
            · exact hsU.elim
            · cases b₀
              · have hsle : α ≤ s := (mem_basicOpen_inl_false α β s).1 hsU
                rcases hα with rfl | ⟨α', rfl⟩
                · obtain ⟨γ, hγA⟩ := hAne
                  exact ⟨⟨Sum.inl (γ, false)⟩, (mem_basicOpen_inl_false ⊥ β γ).2 bot_le, hγA⟩
                · obtain ⟨γ, hγA, hα'γ⟩ := (lt_csSup_iff hbdd hAne).1
                    (lt_of_lt_of_le (Order.lt_succ α') hsle)
                  exact ⟨⟨Sum.inl (γ, false)⟩,
                    (mem_basicOpen_inl_false _ β γ).2 (Order.succ_le_of_lt hα'γ), hγA⟩
              · have hsle : β ≤ s := (mem_basicOpen_inl_true α β s).1 hsU
                rcases hβ with rfl | ⟨β', rfl⟩
                · obtain ⟨γ, hγA⟩ := hAne
                  exact ⟨⟨Sum.inl (γ, true)⟩, (mem_basicOpen_inl_true α ⊥ γ).2 bot_le, hγA⟩
                · obtain ⟨γ, hγA, hβ'γ⟩ := (lt_csSup_iff hbdd hAne).1
                    (lt_of_lt_of_le (Order.lt_succ β') hsle)
                  exact ⟨⟨Sum.inl (γ, true)⟩,
                    (mem_basicOpen_inl_true α _ γ).2 (Order.succ_le_of_lt hβ'γ), hγA⟩
        · refine ⟨⟨Sum.inr ()⟩, ⟨fun _ _ ↦ specLE_iff.2 (Or.inl rfl), fun u hu ↦ ?_⟩, ?_⟩
          · cases huval : u.val with
            | inr v => cases v; exact specLE_iff.2 (Or.inl huval)
            | inl q =>
              exfalso
              apply hbdd
              refine ⟨q.1, fun α hαA ↦ ?_⟩
              rcases specLE_iff.1 (hu _ hαA) with h | ⟨α', β', _, h1, h2, hle⟩
              · rw [huval] at h; exact (Sum.inl_ne_inr h).elim
              · have hα' : α = α' := congrArg Prod.fst (Sum.inl.inj h1)
                have hβ' : q.1 = β' := congrArg Prod.fst (Sum.inl.inj (huval.symm.trans h2))
                exact hα' ▸ hβ' ▸ hle
          · rw [mem_closure_iff]
            rintro U (rfl | ⟨α, β, _, _, rfl⟩) htopU
            · exact htopU.elim
            · have hnot : ¬ (∀ γ ∈ A, γ ≤ max α β) := fun h ↦ hbdd ⟨max α β, h⟩
              push Not at hnot
              obtain ⟨γ, hγA, hγgt⟩ := hnot
              refine ⟨⟨Sum.inl (γ, b₀)⟩, ?_, hγA⟩
              cases b₀
              · exact (mem_basicOpen_inl_false α β γ).2 (le_trans (le_max_left α β) (le_of_lt hγgt))
              · exact (mem_basicOpen_inl_true α β γ).2 (le_trans (le_max_right α β) (le_of_lt hγgt))

/-- `TwoOmegaOneTopScottSpace` is sober. -/
instance instSoberSpace : SoberSpace TwoOmegaOneTopScottSpace where
  toT0Space := inferInstance
  sober {F} hFirr hFcl := by
    rcases isOpen_iff.1 hFcl.isOpen_compl with hEq | ⟨α, β, hα, hβ, hEq⟩
    · have hFuniv : F = univ := compl_empty_iff.1 hEq
      refine ⟨⟨Sum.inr ()⟩, subset_antisymm (hFuniv ▸ subset_univ _) fun _ _ ↦ ?_⟩
      exact specLE_iff.2 (Or.inl rfl)
    · have hFeq : F = (basicOpen α β)ᶜ := compl_injective (by simpa [compl_compl] using hEq)
      let F₁ : Set TwoOmegaOneTopScottSpace := (basicOpen α ⊥)ᶜ
      let F₂ : Set TwoOmegaOneTopScottSpace := (basicOpen ⊥ β)ᶜ
      have hF₁cl : IsClosed F₁ := isClosed_compl_iff.2 (Or.inr ⟨α, ⊥, hα, Or.inl rfl, rfl⟩)
      have hF₂cl : IsClosed F₂ := isClosed_compl_iff.2 (Or.inr ⟨⊥, β, Or.inl rfl, hβ, rfl⟩)
      have hcov : F ⊆ F₁ ∪ F₂ := by
        rw [hFeq]
        rintro ⟨x⟩ hx
        cases x with
        | inr u => cases u; exact (hx trivial).elim
        | inl p =>
          rcases p with ⟨γ, b⟩
          cases b
          · left; exact fun h ↦ hx ((mem_basicOpen_inl_false α β γ).2
              ((mem_basicOpen_inl_false α ⊥ γ).1 h))
          · right; exact fun h ↦ hx ((mem_basicOpen_inl_true α β γ).2
              ((mem_basicOpen_inl_true ⊥ β γ).1 h))
      rcases (isPreirreducible_iff_isClosed_union_isClosed.1 hFirr.isPreirreducible)
          F₁ F₂ hF₁cl hF₂cl hcov with hsub₁ | hsub₂
      · have hαne : α ≠ ⊥ := by
          rintro rfl
          obtain ⟨⟨x⟩, hxF⟩ := hFirr.nonempty
          have hx1 := hsub₁ hxF
          cases x with
          | inr u => cases u; exact hx1 trivial
          | inl p =>
            rcases p with ⟨γ, b⟩
            cases b
            · exact hx1 ((mem_basicOpen_inl_false ⊥ ⊥ γ).2 bot_le)
            · exact hx1 ((mem_basicOpen_inl_true ⊥ ⊥ γ).2 bot_le)
        obtain ⟨α', rfl⟩ := hα.resolve_left hαne
        refine ⟨⟨Sum.inl (α', false)⟩, ?_⟩
        have hmemF : (⟨Sum.inl (α', false)⟩ : TwoOmegaOneTopScottSpace) ∈ F := by
          rw [hFeq]; exact fun h ↦ not_le_of_gt (Order.lt_succ α')
            ((mem_basicOpen_inl_false _ β α').1 h)
        refine subset_antisymm (closure_minimal (singleton_subset_iff.2 hmemF) hFcl)
          fun ⟨x⟩ hxF ↦ ?_
        have hx1 := hsub₁ hxF
        cases x with
        | inr u => cases u; exact (hx1 trivial).elim
        | inl p =>
          rcases p with ⟨γ, b⟩
          cases b
          · have hlt : γ < Order.succ α' :=
              not_le.1 fun h ↦ hx1 ((mem_basicOpen_inl_false _ ⊥ γ).2 h)
            exact specLE_iff.2 (Or.inr ⟨γ, α', false, rfl, rfl, Order.lt_succ_iff.1 hlt⟩)
          · exact (hx1 ((mem_basicOpen_inl_true _ ⊥ γ).2 bot_le)).elim
      · have hβne : β ≠ ⊥ := by
          rintro rfl
          obtain ⟨⟨x⟩, hxF⟩ := hFirr.nonempty
          have hx2 := hsub₂ hxF
          cases x with
          | inr u => cases u; exact hx2 trivial
          | inl p =>
            rcases p with ⟨γ, b⟩
            cases b
            · exact hx2 ((mem_basicOpen_inl_false ⊥ ⊥ γ).2 bot_le)
            · exact hx2 ((mem_basicOpen_inl_true ⊥ ⊥ γ).2 bot_le)
        obtain ⟨β', rfl⟩ := hβ.resolve_left hβne
        refine ⟨⟨Sum.inl (β', true)⟩, ?_⟩
        have hmemF : (⟨Sum.inl (β', true)⟩ : TwoOmegaOneTopScottSpace) ∈ F := by
          rw [hFeq]; exact fun h ↦ not_le_of_gt (Order.lt_succ β')
            ((mem_basicOpen_inl_true α _ β').1 h)
        refine subset_antisymm (closure_minimal (singleton_subset_iff.2 hmemF) hFcl)
          fun ⟨x⟩ hxF ↦ ?_
        have hx2 := hsub₂ hxF
        cases x with
        | inr u => cases u; exact (hx2 trivial).elim
        | inl p =>
          rcases p with ⟨γ, b⟩
          cases b
          · exact (hx2 ((mem_basicOpen_inl_false ⊥ _ γ).2 bot_le)).elim
          · have hlt : γ < Order.succ β' :=
              not_le.1 fun h ↦ hx2 ((mem_basicOpen_inl_true ⊥ _ γ).2 h)
            exact specLE_iff.2 (Or.inr ⟨γ, β', true, rfl, rfl, Order.lt_succ_iff.1 hlt⟩)

/-- `TwoOmegaOneTopScottSpace` has the Scott topology of its specialisation order. -/
instance instScottTopologySpace : ScottTopologySpace TwoOmegaOneTopScottSpace where
  isOpen_iff_isScottOpenSpec U := by
    refine ⟨isScottOpenSpec_of_isOpen_of_dSpace, fun ⟨hsat, hdir⟩ ↦ ?_⟩
    by_cases hne : U.Nonempty
    · obtain ⟨x₀, hx₀U⟩ := hne
      have htopU : (⟨Sum.inr ()⟩ : TwoOmegaOneTopScottSpace) ∈ U :=
        isSaturated_iff_forall_specLE.1 hsat x₀ hx₀U ⟨Sum.inr ()⟩ (specLE_iff.2 (Or.inl rfl))
      have hbranch : ∀ b : Bool, ∃ α : OmegaOne, IsNonLimit α ∧
          (⟨Sum.inl (α, b)⟩ : TwoOmegaOneTopScottSpace) ∈ U ∧
          ∀ γ : OmegaOne, (⟨Sum.inl (γ, b)⟩ : TwoOmegaOneTopScottSpace) ∈ U → α ≤ γ := by
        intro b
        let D : Set TwoOmegaOneTopScottSpace := range fun γ : OmegaOne ↦ ⟨Sum.inl (γ, b)⟩
        have hDdir : DirectedOn SpecLE D := by
          rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩
          exact ⟨⟨Sum.inl (max α β, b)⟩, ⟨max α β, rfl⟩,
            specLE_iff.2 (Or.inr ⟨α, max α β, b, rfl, rfl, le_max_left _ _⟩),
            specLE_iff.2 (Or.inr ⟨β, max α β, b, rfl, rfl, le_max_right _ _⟩)⟩
        have hDlub : IsSpecLUB D ⟨Sum.inr ()⟩ := by
          refine ⟨fun _ _ ↦ specLE_iff.2 (Or.inl rfl), fun u hu ↦ ?_⟩
          cases huval : u.val with
          | inr v => cases v; exact specLE_iff.2 (Or.inl huval)
          | inl q =>
            have hle := specLE_iff.1 (hu ⟨Sum.inl (Order.succ q.1, b)⟩ ⟨Order.succ q.1, rfl⟩)
            rcases hle with h | ⟨α', β', _, h1, h2, hle⟩
            · rw [huval] at h; exact (Sum.inl_ne_inr h).elim
            · have hα' : Order.succ q.1 = α' := congrArg Prod.fst (Sum.inl.inj h1)
              have hβ' : q.1 = β' := congrArg Prod.fst (Sum.inl.inj (huval.symm.trans h2))
              exact (not_le_of_gt (Order.lt_succ q.1) (hα' ▸ hβ' ▸ hle)).elim
        obtain ⟨_, ⟨γ₀, rfl⟩, hγ₀U⟩ :=
          hdir D ⟨⟨Sum.inl (⊥, b)⟩, ⊥, rfl⟩ hDdir ⟨Sum.inr ()⟩ hDlub htopU
        let A : Set OmegaOne := {γ | (⟨Sum.inl (γ, b)⟩ : TwoOmegaOneTopScottSpace) ∈ U}
        let α := WellFounded.min wellFounded_lt A ⟨γ₀, hγ₀U⟩
        have hαA : α ∈ A := WellFounded.min_mem wellFounded_lt A ⟨γ₀, hγ₀U⟩
        have hαmin : ∀ γ ∈ A, α ≤ γ := fun γ hγ ↦
          not_lt.1 (WellFounded.not_lt_min wellFounded_lt A hγ)
        have hαnl : IsNonLimit α := by
          by_contra hlim
          dsimp only [IsNonLimit] at hlim
          push Not at hlim
          have hbot : ⊥ < α := bot_lt_iff_ne_bot.2 hlim.1
          let D' : Set TwoOmegaOneTopScottSpace := {x | ∃ γ < α, x = ⟨Sum.inl (γ, b)⟩}
          have hD'ne : D'.Nonempty := ⟨⟨Sum.inl (⊥, b)⟩, ⊥, hbot, rfl⟩
          have hD'dir : DirectedOn SpecLE D' := by
            rintro _ ⟨γ₁, hγ₁, rfl⟩ _ ⟨γ₂, hγ₂, rfl⟩
            exact ⟨⟨Sum.inl (max γ₁ γ₂, b)⟩, ⟨max γ₁ γ₂, max_lt hγ₁ hγ₂, rfl⟩,
              specLE_iff.2 (Or.inr ⟨γ₁, max γ₁ γ₂, b, rfl, rfl, le_max_left _ _⟩),
              specLE_iff.2 (Or.inr ⟨γ₂, max γ₁ γ₂, b, rfl, rfl, le_max_right _ _⟩)⟩
          have hD'lub : IsSpecLUB D' ⟨Sum.inl (α, b)⟩ := by
            refine ⟨by rintro _ ⟨γ, hγ, rfl⟩
                       exact specLE_iff.2 (Or.inr ⟨γ, α, b, rfl, rfl, le_of_lt hγ⟩),
              fun u hu ↦ ?_⟩
            cases huval : u.val with
            | inr v => cases v; exact specLE_iff.2 (Or.inl huval)
            | inl q =>
              rcases q with ⟨q₁, bq⟩
              have h0 := specLE_iff.1 (hu ⟨Sum.inl (⊥, b)⟩ ⟨⊥, hbot, rfl⟩)
              rcases h0 with h | ⟨_, _, b', h1, h2, _⟩
              · rw [huval] at h; exact (Sum.inl_ne_inr h).elim
              · have hbq : bq = b :=
                  (congrArg Prod.snd (Sum.inl.inj (huval.symm.trans h2))).trans
                    (congrArg Prod.snd (Sum.inl.inj h1)).symm
                have hαq : α ≤ q₁ := by
                  by_contra hlt
                  push Not at hlt
                  have hsucc_lt : Order.succ q₁ < α :=
                    lt_of_le_of_ne (Order.succ_le_of_lt hlt) (fun hEq ↦ hlim.2 q₁ hEq.symm)
                  have hle := specLE_iff.1 (hu _ ⟨Order.succ q₁, hsucc_lt, rfl⟩)
                  rcases hle with h | ⟨α', β', _, h3, h4, hle⟩
                  · rw [huval] at h; exact (Sum.inl_ne_inr h).elim
                  · have hα' : Order.succ q₁ = α' := congrArg Prod.fst (Sum.inl.inj h3)
                    have hβ' : q₁ = β' := congrArg Prod.fst (Sum.inl.inj (huval.symm.trans h4))
                    exact not_le_of_gt (Order.lt_succ q₁) (hα' ▸ hβ' ▸ hle)
                exact specLE_iff.2 (Or.inr ⟨α, q₁, b, rfl, by rw [huval, hbq], hαq⟩)
          obtain ⟨_, ⟨γ, hγα, rfl⟩, hγU⟩ := hdir D' hD'ne hD'dir ⟨Sum.inl (α, b)⟩ hD'lub hαA
          exact not_le_of_gt hγα (hαmin γ hγU)
        exact ⟨α, hαnl, hαA, hαmin⟩
      obtain ⟨α, hαnl, hαU, hαmin⟩ := hbranch false
      obtain ⟨β, hβnl, hβU, hβmin⟩ := hbranch true
      refine Or.inr ⟨α, β, hαnl, hβnl, ?_⟩
      ext ⟨⟨γ, b⟩ | ⟨⟩⟩
      · cases b
        · exact ⟨fun hγ ↦ hαmin γ hγ, fun hle ↦
            isSaturated_iff_forall_specLE.1 hsat _ hαU _
              (specLE_iff.2 (Or.inr ⟨α, γ, false, rfl, rfl, hle⟩))⟩
        · exact ⟨fun hγ ↦ hβmin γ hγ, fun hle ↦
            isSaturated_iff_forall_specLE.1 hsat _ hβU _
              (specLE_iff.2 (Or.inr ⟨β, γ, true, rfl, rfl, hle⟩))⟩
      · exact ⟨fun _ ↦ trivial, fun _ ↦ htopU⟩
    · exact Or.inl (Set.not_nonempty_iff_eq_empty.1 hne)

/-- `TwoOmegaOneTopScottSpace` is Noetherian. -/
instance instNoetherianSpace : NoetherianSpace TwoOmegaOneTopScottSpace := by
  rw [noetherianSpace_iff_isCompact]
  intro s
  have hbranch : ∀ b : Bool,
      IsCompact (s ∩ {x : TwoOmegaOneTopScottSpace | ∃ γ, x.val = Sum.inl (γ, b)}) := by
    intro b
    let A : Set OmegaOne := {γ | (⟨Sum.inl (γ, b)⟩ : TwoOmegaOneTopScottSpace) ∈ s}
    by_cases hAne : A.Nonempty
    · let α₀ := WellFounded.min wellFounded_lt A hAne
      have hα₀ : (⟨Sum.inl (α₀, b)⟩ : TwoOmegaOneTopScottSpace) ∈ s :=
        WellFounded.min_mem wellFounded_lt A hAne
      refine isCompact_iff_finite_subcover.2 fun U hU hcov ↦ ?_
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov ⟨hα₀, α₀, rfl⟩)
      refine ⟨{i}, fun x ⟨hxs, γ, hxγ⟩ ↦ mem_biUnion (Finset.mem_singleton_self i) ?_⟩
      have hle : α₀ ≤ γ := not_lt.1 (WellFounded.not_lt_min wellFounded_lt A
        (show (⟨Sum.inl (γ, b)⟩ : TwoOmegaOneTopScottSpace) ∈ s from
          TwoOmegaOneTopScottSpace.ext hxγ ▸ hxs))
      exact specLE_iff_forall_isOpen.1 (specLE_iff.2 (Or.inr ⟨α₀, γ, b, rfl, hxγ, hle⟩))
        (U i) (hU i) hi
    · have hempty : s ∩ {x : TwoOmegaOneTopScottSpace | ∃ γ, x.val = Sum.inl (γ, b)} = ∅ := by
        ext x
        simp only [mem_inter_iff, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and,
          not_exists]
        intro hxs γ hxγ
        exact hAne ⟨γ, show (⟨Sum.inl (γ, b)⟩ : TwoOmegaOneTopScottSpace) ∈ s from
          TwoOmegaOneTopScottSpace.ext hxγ ▸ hxs⟩
      rw [hempty]
      exact isCompact_empty
  have htop : IsCompact (s ∩ {⟨Sum.inr ()⟩}) :=
    ((finite_singleton _).subset inter_subset_right).isCompact
  have hEq : s = (s ∩ {x | ∃ γ, x.val = Sum.inl (γ, false)}) ∪
      (s ∩ {x | ∃ γ, x.val = Sum.inl (γ, true)}) ∪ (s ∩ {⟨Sum.inr ()⟩}) := by
    ext ⟨⟨γ, b⟩ | ⟨⟩⟩
    · cases b <;> simp
    · simp
  rw [hEq]
  exact ((hbranch false).union (hbranch true)).union htop

/-- `TwoOmegaOneTopScottSpace` is a Baire space. -/
instance instBaireSpace : BaireSpace TwoOmegaOneTopScottSpace :=
  baireSpace_of_exists_mem_every_nonempty_open ⟨Sum.inr ()⟩ fun _ hU hUne ↦ by
    rcases hU with rfl | ⟨_, _, _, _, rfl⟩
    · exact (hUne.ne_empty rfl).elim
    · trivial

/-- `TwoOmegaOneTopScottSpace` is uncountable. -/
theorem not_countable : ¬Countable TwoOmegaOneTopScottSpace := fun _ ↦ by
  have : Countable OmegaOne :=
    Function.Injective.countable (f := fun α : OmegaOne ↦
      (⟨Sum.inl (α, false)⟩ : TwoOmegaOneTopScottSpace)) fun _ _ h ↦
        congrArg Prod.fst (Sum.inl.inj (congrArg val h))
  exact not_countable_iff.2 OmegaOne.instUncountable inferInstance

/-- `TwoOmegaOneTopScottSpace` is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology TwoOmegaOneTopScottSpace := fun _ ↦
  not_countable (countable_of_noetherian_of_sober_of_firstCountable (X := TwoOmegaOneTopScottSpace))

/-- `TwoOmegaOneTopScottSpace` is not a $C$-space. -/
theorem not_cSpace : ¬CSpace TwoOmegaOneTopScottSpace := fun h ↦ by
  obtain ⟨y, _, hmem⟩ := h.exists_mem_interior_saturation univ isOpen_univ ⟨Sum.inr ()⟩ trivial
  obtain ⟨W, hWsat, hWopen, htopW⟩ := mem_interior.1 hmem
  rcases hWopen with rfl | ⟨α, β, _, _, rfl⟩
  · exact htopW
  · have hF : vle y ⟨Sum.inl (α, false)⟩ := by
      have := hWsat ((mem_basicOpen_inl_false α β α).2 le_rfl)
      rwa [saturation_singleton_eq, mem_ofPred_eq, specLE_iff] at this
    have hT : vle y ⟨Sum.inl (β, true)⟩ := by
      have := hWsat ((mem_basicOpen_inl_true α β β).2 le_rfl)
      rwa [saturation_singleton_eq, mem_ofPred_eq, specLE_iff] at this
    rcases hF with h1 | ⟨_, _, b₁, hy1, hF1, _⟩
    · exact Sum.inl_ne_inr h1
    · rcases hT with h2 | ⟨_, _, b₂, hy2, hT2, _⟩
      · exact Sum.inl_ne_inr h2
      · have hb1 : b₁ = false := (congrArg Prod.snd (Sum.inl.inj hF1)).symm
        have hb2 : b₂ = true := (congrArg Prod.snd (Sum.inl.inj hT2)).symm
        have hbeq : b₁ = b₂ := congrArg Prod.snd (Sum.inl.inj (hy1.symm.trans hy2))
        exact Bool.false_ne_true (hb1.symm.trans (hbeq.trans hb2))

/-- `TwoOmegaOneTopScottSpace` is not $T_D$. -/
theorem not_tdSpace : ¬TDSpace TwoOmegaOneTopScottSpace := fun h ↦ by
  obtain ⟨U, F, hU, hF, hEq⟩ := h.isLocallyClosed_singleton ⟨Sum.inr ()⟩
  have htop : (⟨Sum.inr ()⟩ : TwoOmegaOneTopScottSpace) ∈ U ∩ F := hEq.symm ▸ mem_singleton _
  rcases hU with rfl | ⟨α, β, _, _, rfl⟩
  · exact htop.1
  · have hmemU : (⟨Sum.inl (α, false)⟩ : TwoOmegaOneTopScottSpace) ∈ basicOpen α β :=
      (mem_basicOpen_inl_false α β α).2 le_rfl
    have hmemF : (⟨Sum.inl (α, false)⟩ : TwoOmegaOneTopScottSpace) ∈ F :=
      closure_minimal (singleton_subset_iff.2 htop.2) hF (specLE_iff.2 (Or.inl rfl))
    have hsing : (⟨Sum.inl (α, false)⟩ : TwoOmegaOneTopScottSpace) = ⟨Sum.inr ()⟩ :=
      mem_singleton_iff.1 (hEq ▸ ⟨hmemU, hmemF⟩)
    exact Sum.inl_ne_inr (congrArg val hsing)

end TwoOmegaOneTopScottSpace

/-! ### 4. `SpecRealSpace` -/

/-- `Option ℝ` with the Zariski / generic-point plus cofinite topology: `none` is the generic
point, `some r` (`r : ℝ`) are closed points, and nonempty open sets are cofinite sets containing
`none`. -/
@[ext]
structure SpecRealSpace : Type where
  /-- The underlying point (`none` for the generic point, `some r` for `r : ℝ`). -/
  val : Option ℝ

namespace SpecRealSpace

instance : TopologicalSpace SpecRealSpace where
  IsOpen U := U = ∅ ∨ ((⟨none⟩ : SpecRealSpace) ∈ U ∧ Uᶜ.Finite)
  isOpen_univ := Or.inr ⟨trivial, by simp⟩
  isOpen_inter s t hs ht := by
    rcases hs with rfl | ⟨hs0, hsfin⟩
    · exact Or.inl (empty_inter t)
    · rcases ht with rfl | ⟨ht0, htfin⟩
      · exact Or.inl (inter_empty _)
      · refine Or.inr ⟨⟨hs0, ht0⟩, ?_⟩
        rw [compl_inter]
        exact hsfin.union htfin
  isOpen_sUnion S hS := by
    by_cases hne : (⋃₀ S).Nonempty
    · obtain ⟨_, U, hUS, hxU⟩ := hne
      rcases hS U hUS with rfl | ⟨hU0, hUfin⟩
      · exact hxU.elim
      · refine Or.inr ⟨⟨U, hUS, hU0⟩,
          hUfin.subset (compl_subset_compl.2 (subset_sUnion_of_mem hUS))⟩
    · exact Or.inl (Set.not_nonempty_iff_eq_empty.1 hne)

/-- `SpecRealSpace` is nonempty. -/
instance instNonempty : Nonempty SpecRealSpace := ⟨⟨none⟩⟩

/-- Characterisation of open sets in `SpecRealSpace`. -/
theorem isOpen_iff {U : Set SpecRealSpace} :
    IsOpen U ↔ U = ∅ ∨ ((⟨none⟩ : SpecRealSpace) ∈ U ∧ Uᶜ.Finite) := Iff.rfl

/-- Characterisation of closed sets in `SpecRealSpace`. -/
theorem isClosed_iff {F : Set SpecRealSpace} :
    IsClosed F ↔ F = univ ∨ ((⟨none⟩ : SpecRealSpace) ∉ F ∧ F.Finite) := by
  rw [← isOpen_compl_iff, isOpen_iff, compl_empty_iff, mem_compl_iff, compl_compl]

/-- The specialisation order of `SpecRealSpace`: `x ≤ y ↔ x = y ∨ y = ⟨none⟩`. -/
theorem specLE_iff {x y : SpecRealSpace} : SpecLE x y ↔ x = y ∨ y = ⟨none⟩ := by
  rw [specLE_iff_forall_isOpen]
  constructor
  · intro h
    by_contra hnot
    push Not at hnot
    have hopen : IsOpen ({y}ᶜ : Set SpecRealSpace) :=
      Or.inr ⟨fun heq ↦ hnot.2 (mem_singleton_iff.1 heq).symm, by simp⟩
    exact h _ hopen hnot.1 rfl
  · rintro (rfl | rfl) U hU hxU
    · exact hxU
    · rcases hU with rfl | ⟨h0, _⟩
      · exact hxU.elim
      · exact h0

/-- `SpecRealSpace` is $T_0$. -/
instance instT0Space : T0Space SpecRealSpace :=
  (t0Space_iff_inseparable SpecRealSpace).2 fun _ _ hxy ↦ by
    have h1 := specLE_iff.1 (specLE_iff_specializes.2 hxy.symm.specializes)
    have h2 := specLE_iff.1 (specLE_iff_specializes.2 hxy.specializes)
    rcases h1 with rfl | rfl
    · rfl
    · rcases h2 with rfl | rfl <;> rfl

/-- `SpecRealSpace` is sober. -/
instance instSoberSpace : SoberSpace SpecRealSpace where
  toT0Space := inferInstance
  sober {F} hFirr hFcl := by
    rcases isClosed_iff.1 hFcl with rfl | ⟨_, hFfin⟩
    · exact ⟨⟨none⟩, subset_antisymm (subset_univ _) fun _ _ ↦ specLE_iff.2 (Or.inr rfl)⟩
    · obtain ⟨x, _, hxEq⟩ := exists_generic_of_finite_isIrreducible hFfin hFirr hFcl
      exact ⟨x, hxEq.symm⟩

/-- `SpecRealSpace` is Noetherian. -/
instance instNoetherianSpace : NoetherianSpace SpecRealSpace := by
  rw [noetherianSpace_iff_isCompact]
  intro s
  classical
  by_cases hne : s.Nonempty
  · refine isCompact_iff_finite_subcover.2 fun U hU hcov ↦ ?_
    obtain ⟨x₀, hx₀s⟩ := hne
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov hx₀s)
    rcases hU i₀ with hUi₀ | ⟨_, hfin⟩
    · exact (hUi₀ ▸ hi₀).elim
    · have hrem_fin : (s \ U i₀).Finite := hfin.subset fun _ hy ↦ hy.2
      have hchoose : ∀ y : ↥(s \ U i₀), ∃ i, y.val ∈ U i := fun y ↦ mem_iUnion.1 (hcov y.property.1)
      choose idx hidx using hchoose
      let t : Finset _ := insert i₀ (hrem_fin.toFinset.attach.image fun y ↦
        idx ⟨y.val, hrem_fin.mem_toFinset.1 y.property⟩)
      refine ⟨t, fun y hy ↦ ?_⟩
      by_cases hyi₀ : y ∈ U i₀
      · exact mem_biUnion (Finset.mem_insert_self i₀ _) hyi₀
      · have hyrem : y ∈ s \ U i₀ := ⟨hy, hyi₀⟩
        refine mem_biUnion (Finset.mem_insert_of_mem (Finset.mem_image.2
          ⟨⟨y, hrem_fin.mem_toFinset.2 hyrem⟩, Finset.mem_attach _ _, rfl⟩)) ?_
        exact hidx ⟨y, hyrem⟩
  · rw [Set.not_nonempty_iff_eq_empty.1 hne]
    exact isCompact_empty

/-- `SpecRealSpace` is a Baire space. -/
instance instBaireSpace : BaireSpace SpecRealSpace :=
  baireSpace_of_exists_mem_every_nonempty_open ⟨none⟩ fun _ hU hUne ↦ by
    rcases hU with rfl | ⟨h0, _⟩
    · exact (hUne.ne_empty rfl).elim
    · exact h0

/-- `SpecRealSpace` is uncountable. -/
theorem not_countable : ¬Countable SpecRealSpace := fun _ ↦ by
  have : Countable ℝ :=
    Function.Injective.countable (f := fun r : ℝ ↦ (⟨some r⟩ : SpecRealSpace))
      fun _ _ h ↦ Option.some_injective _ (congrArg val h)
  have hle : #ℝ ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [Cardinal.mk_real] at hle
  exact not_lt_of_ge hle Cardinal.aleph0_lt_continuum

/-- `SpecRealSpace` is not finite. -/
theorem not_finite : ¬Finite SpecRealSpace := fun _ ↦ not_countable inferInstance

/-- `SpecRealSpace` is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology SpecRealSpace := fun _ ↦
  not_countable (countable_of_noetherian_of_sober_of_firstCountable (X := SpecRealSpace))

/-- `SpecRealSpace` is not a $C$-space. -/
theorem not_cSpace : ¬CSpace SpecRealSpace := fun h ↦ by
  obtain ⟨y, _, hmem⟩ := h.exists_mem_interior_saturation univ isOpen_univ ⟨none⟩ trivial
  obtain ⟨U, hUsat, hUopen, h0U⟩ := mem_interior.1 hmem
  have hsat_fin : (saturation ({y} : Set SpecRealSpace)).Finite := by
    have hsub : saturation ({y} : Set SpecRealSpace) ⊆ {y, ⟨none⟩} := by
      intro z hz
      rw [saturation_singleton_eq, mem_ofPred_eq, specLE_iff] at hz
      rcases hz with rfl | rfl
      · exact Or.inl rfl
      · exact Or.inr rfl
    exact ((finite_singleton _).insert y).subset hsub
  rcases hUopen with rfl | ⟨_, hUcomp_fin⟩
  · exact h0U
  · have huniv_fin : (univ : Set SpecRealSpace).Finite := by
      rw [← union_compl_self U]
      exact (hsat_fin.subset hUsat).union hUcomp_fin
    exact not_finite (Set.finite_univ_iff.1 huniv_fin)

/-- `SpecRealSpace` does not have the Scott topology of its specialisation order. -/
theorem not_scottTopologySpace : ¬ScottTopologySpace SpecRealSpace := fun h ↦ by
  have hscott : IsScottOpenSpec ({⟨none⟩} : Set SpecRealSpace) := by
    refine ⟨isSaturated_iff_forall_specLE.2 fun x hx y hxy ↦ ?_,
      fun D hDne hDdir s hs hsmem ↦ ?_⟩
    · rw [mem_singleton_iff] at hx
      subst hx
      rcases specLE_iff.1 hxy with rfl | rfl <;> rfl
    · rw [mem_singleton_iff] at hsmem
      subst hsmem
      by_cases h0D : (⟨none⟩ : SpecRealSpace) ∈ D
      · exact ⟨⟨none⟩, h0D, rfl⟩
      · obtain ⟨d, hdD⟩ := hDne
        have hub : ∀ e ∈ D, SpecLE e d := fun e heD ↦ by
          obtain ⟨u, huD, hdu, heu⟩ := hDdir d hdD e heD
          have hu_ne : u ≠ ⟨none⟩ := fun hEq ↦ h0D (hEq ▸ huD)
          have hdu_eq : d = u := (specLE_iff.1 hdu).resolve_right hu_ne
          have heu_eq : e = u := (specLE_iff.1 heu).resolve_right hu_ne
          rw [heu_eq, ← hdu_eq]
          exact specLE_refl d
        rcases specLE_iff.1 (hs.2 d hub) with hEq | hEq <;> exact (h0D (hEq ▸ hdD)).elim
  have hopen : IsOpen ({⟨none⟩} : Set SpecRealSpace) :=
    (h.isOpen_iff_isScottOpenSpec {⟨none⟩}).2 hscott
  rcases hopen with hEq | ⟨_, hfin⟩
  · have : (⟨none⟩ : SpecRealSpace) ∈ (∅ : Set SpecRealSpace) := hEq ▸ rfl
    exact this
  · have huniv_fin : (univ : Set SpecRealSpace).Finite := by
      rw [← union_compl_self ({⟨none⟩} : Set SpecRealSpace)]
      exact (finite_singleton _).union hfin
    exact not_finite (Set.finite_univ_iff.1 huniv_fin)

/-- `SpecRealSpace` is not $T_D$. -/
theorem not_tdSpace : ¬TDSpace SpecRealSpace := fun h ↦ by
  obtain ⟨U, F, hU, hF, hEq⟩ := h.isLocallyClosed_singleton ⟨none⟩
  have h0UF : (⟨none⟩ : SpecRealSpace) ∈ U ∩ F := hEq.symm ▸ mem_singleton _
  have hFuniv : F = univ := by
    rcases isClosed_iff.1 hF with rfl | ⟨h0F, _⟩
    · rfl
    · exact (h0F h0UF.2).elim
  rw [hFuniv, inter_univ] at hEq
  have hopen : IsOpen ({⟨none⟩} : Set SpecRealSpace) := hEq ▸ hU
  rcases hopen with hEmp | ⟨_, hfin⟩
  · have : (⟨none⟩ : SpecRealSpace) ∈ (∅ : Set SpecRealSpace) := hEmp ▸ rfl
    exact this
  · have huniv_fin : (univ : Set SpecRealSpace).Finite := by
      rw [← union_compl_self ({⟨none⟩} : Set SpecRealSpace)]
      exact (finite_singleton _).union hfin
    exact not_finite (Set.finite_univ_iff.1 huniv_fin)

end SpecRealSpace

/-! ### 5. `NatTwoTopsAlexSpace` -/

/-- `ℕ ⊕ Bool` with the Alexandrov upper-set topology where `inl m ≤ inl n ↔ m ≤ n`,
`inl m ≤ inr b`, and `inr b₁ ≤ inr b₂ ↔ b₁ = b₂`. -/
@[ext]
structure NatTwoTopsAlexSpace : Type where
  /-- The underlying element of `ℕ ⊕ Bool`. -/
  val : ℕ ⊕ Bool

namespace NatTwoTopsAlexSpace

/-- The partial order on `ℕ ⊕ Bool`: an $\omega$-chain strictly below two incomparable tops. -/
def ntle (x y : NatTwoTopsAlexSpace) : Prop :=
  x = y ∨ (x.val.isLeft ∧ y.val.isRight) ∨
    ∃ m n : ℕ, x.val = Sum.inl m ∧ y.val = Sum.inl n ∧ m ≤ n

private theorem ntle_refl (x : NatTwoTopsAlexSpace) : ntle x x := Or.inl rfl

private theorem ntle_antisymm {x y : NatTwoTopsAlexSpace} (hxy : ntle x y) (hyx : ntle y x) :
    x = y := by
  rcases hxy with rfl | ⟨hxL, hyR⟩ | ⟨m, n, hx, hy, hmn⟩
  · rfl
  · rcases hyx with rfl | ⟨hyL, _⟩ | ⟨_, _, hy, _, _⟩
    · rfl
    · cases h : y.val <;> simp [h] at hyR hyL
    · rw [hy] at hyR; simp at hyR
  · rcases hyx with rfl | ⟨_, hxR⟩ | ⟨n', m', hy', hx', hnm⟩
    · rfl
    · rw [hx] at hxR; simp at hxR
    · have hm : m = m' := Sum.inl.inj (hx.symm.trans hx')
      have hn : n = n' := Sum.inl.inj (hy.symm.trans hy')
      have hEq : m = n := le_antisymm hmn (hm ▸ hn ▸ hnm)
      exact NatTwoTopsAlexSpace.ext (hx.trans (by rw [hEq, ← hy]))

private theorem ntle_trans {x y z : NatTwoTopsAlexSpace} (hxy : ntle x y) (hyz : ntle y z) :
    ntle x z := by
  rcases hxy with rfl | ⟨hxL, hyR⟩ | ⟨m, n, hx, hy, hmn⟩
  · exact hyz
  · rcases hyz with rfl | ⟨hyL, _⟩ | ⟨_, _, hy, _, _⟩
    · exact Or.inr (Or.inl ⟨hxL, hyR⟩)
    · cases h : y.val <;> simp [h] at hyR hyL
    · rw [hy] at hyR; simp at hyR
  · rcases hyz with rfl | ⟨_, hzR⟩ | ⟨n', k, hy', hz, hnk⟩
    · exact Or.inr (Or.inr ⟨m, n, hx, hy, hmn⟩)
    · exact Or.inr (Or.inl ⟨by simp [hx], hzR⟩)
    · have hn : n = n' := Sum.inl.inj (hy.symm.trans hy')
      exact Or.inr (Or.inr ⟨m, k, hx, hz, le_trans hmn (hn ▸ hnk)⟩)

instance : TopologicalSpace NatTwoTopsAlexSpace where
  IsOpen U := ∀ x ∈ U, ∀ y, ntle x y → y ∈ U
  isOpen_univ _ _ _ _ := trivial
  isOpen_inter _ _ hs ht x hx y hxy := ⟨hs x hx.1 y hxy, ht x hx.2 y hxy⟩
  isOpen_sUnion _ hS := fun x ⟨U, hUS, hxU⟩ y hxy ↦ ⟨U, hUS, hS U hUS x hxU y hxy⟩

/-- `NatTwoTopsAlexSpace` is nonempty. -/
instance instNonempty : Nonempty NatTwoTopsAlexSpace := ⟨⟨Sum.inl 0⟩⟩

/-- Characterisation of open sets in `NatTwoTopsAlexSpace`. -/
theorem isOpen_iff {U : Set NatTwoTopsAlexSpace} :
    IsOpen U ↔ ∀ x ∈ U, ∀ y, ntle x y → y ∈ U := Iff.rfl

/-- The specialisation order of `NatTwoTopsAlexSpace` coincides with `ntle`. -/
theorem specLE_iff {x y : NatTwoTopsAlexSpace} : SpecLE x y ↔ ntle x y := by
  rw [specLE_iff_forall_isOpen]
  constructor
  · intro h
    exact h {z | ntle x z} (fun _ ha _ hab ↦ ntle_trans ha hab) (ntle_refl x)
  · intro hxy U hU hxU
    exact hU x hxU y hxy

/-- `NatTwoTopsAlexSpace` is $T_0$. -/
instance instT0Space : T0Space NatTwoTopsAlexSpace :=
  (t0Space_iff_inseparable NatTwoTopsAlexSpace).2 fun _ _ hxy ↦
    ntle_antisymm (specLE_iff.1 (specLE_iff_specializes.2 hxy.symm.specializes))
      (specLE_iff.1 (specLE_iff_specializes.2 hxy.specializes))

/-- `NatTwoTopsAlexSpace` is Alexandrov-discrete. -/
instance instAlexandrovDiscrete : AlexandrovDiscrete NatTwoTopsAlexSpace where
  isOpen_sInter _ hS x hx y hxy U hUS := hS U hUS x (hx U hUS) y hxy

/-- `NatTwoTopsAlexSpace` has the Scott topology of its specialisation order. -/
instance instScottTopologySpace : ScottTopologySpace NatTwoTopsAlexSpace where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro hU
      refine ⟨IsOpen.isSaturated hU, fun D hDne _ s hs hsU ↦ ?_⟩
      suffices hsD : s ∈ D from ⟨s, hsD, hsU⟩
      cases hsv : s.val with
      | inr b =>
        by_contra hsnot
        have hub : ∀ d ∈ D, SpecLE d ⟨Sum.inr !b⟩ := fun d hd ↦ by
          have hdle := specLE_iff.1 (hs.1 d hd)
          rcases hdle with rfl | ⟨hdL, _⟩ | ⟨_, _, _, hs', _⟩
          · exact (hsnot hd).elim
          · exact specLE_iff.2 (Or.inr (Or.inl ⟨hdL, rfl⟩))
          · rw [hsv] at hs'; exact (Sum.inr_ne_inl hs').elim
        have hsb := specLE_iff.1 (hs.2 ⟨Sum.inr !b⟩ hub)
        rcases hsb with hEq | ⟨hsL, _⟩ | ⟨_, _, hs', _, _⟩
        · have hb : b = !b := Sum.inr.inj (hsv.symm.trans (congrArg val hEq))
          cases b <;> simp at hb
        · rw [hsv] at hsL; simp at hsL
        · rw [hsv] at hs'; exact Sum.inr_ne_inl hs'
      | inl n =>
        classical
        let S : Set ℕ := {m : ℕ | (⟨Sum.inl m⟩ : NatTwoTopsAlexSpace) ∈ D}
        have hSsub : S ⊆ Set.Iic n := fun m hm ↦ by
          rcases specLE_iff.1 (hs.1 _ hm) with hEq | ⟨_, hsR⟩ | ⟨m', n', h1, h2, hle⟩
          · exact le_of_eq (Sum.inl.inj ((congrArg val hEq).trans hsv))
          · rw [hsv] at hsR; simp at hsR
          · have hm' : m = m' := Sum.inl.inj h1
            have hn' : n = n' := Sum.inl.inj (hsv.symm.trans h2)
            exact hm' ▸ hn' ▸ hle
        have hSne : S.Nonempty := by
          obtain ⟨d, hdD⟩ := hDne
          cases hdv : d.val with
          | inl m =>
            exact ⟨m, show (⟨Sum.inl m⟩ : NatTwoTopsAlexSpace) ∈ D from
              NatTwoTopsAlexSpace.ext hdv ▸ hdD⟩
          | inr b =>
            rcases specLE_iff.1 (hs.1 d hdD) with rfl | ⟨hdL, _⟩ | ⟨_, _, hd', _, _⟩
            · rw [hdv] at hsv; exact (Sum.inr_ne_inl hsv).elim
            · rw [hdv] at hdL; simp at hdL
            · rw [hdv] at hd'; exact (Sum.inr_ne_inl hd').elim
        have hSfin : S.Finite := (Set.finite_Iic n).subset hSsub
        let m₀ := hSfin.toFinset.max' (hSfin.toFinset_nonempty.2 hSne)
        have hm₀D : (⟨Sum.inl m₀⟩ : NatTwoTopsAlexSpace) ∈ D :=
          hSfin.mem_toFinset.1 (Finset.max'_mem _ _)
        have hub : ∀ d ∈ D, SpecLE d ⟨Sum.inl m₀⟩ := fun d hd ↦ by
          cases hdv : d.val with
          | inl m =>
            have hmS : m ∈ S := show (⟨Sum.inl m⟩ : NatTwoTopsAlexSpace) ∈ D from
              NatTwoTopsAlexSpace.ext hdv ▸ hd
            exact specLE_iff.2 (Or.inr (Or.inr ⟨m, m₀, hdv, rfl,
              Finset.le_max' _ m (hSfin.mem_toFinset.2 hmS)⟩))
          | inr b =>
            rcases specLE_iff.1 (hs.1 d hd) with rfl | ⟨hdL, _⟩ | ⟨_, _, hd', _, _⟩
            · rw [hdv] at hsv; exact (Sum.inr_ne_inl hsv).elim
            · rw [hdv] at hdL; simp at hdL
            · rw [hdv] at hd'; exact (Sum.inr_ne_inl hd').elim
        have hsm₀ := specLE_iff.1 (hs.2 ⟨Sum.inl m₀⟩ hub)
        have hEq : s = ⟨Sum.inl m₀⟩ := ntle_antisymm hsm₀ (specLE_iff.1 (hs.1 _ hm₀D))
        exact hEq.symm ▸ hm₀D
    · rintro ⟨hsat, _⟩ x hx y hxy
      exact isSaturated_iff_forall_specLE.1 hsat x hx y (specLE_iff.2 hxy)

/-- `NatTwoTopsAlexSpace` is Noetherian. -/
instance instNoetherianSpace : NoetherianSpace NatTwoTopsAlexSpace := by
  rw [noetherianSpace_iff_isCompact]
  intro s
  classical
  by_cases hex : ∃ m : ℕ, (⟨Sum.inl m⟩ : NatTwoTopsAlexSpace) ∈ s
  · let m₀ := Nat.find hex
    have hm₀ : (⟨Sum.inl m₀⟩ : NatTwoTopsAlexSpace) ∈ s := Nat.find_spec hex
    refine isCompact_iff_finite_subcover.2 fun U hU hcov ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov hm₀)
    refine ⟨{i}, fun x hx ↦ mem_biUnion (Finset.mem_singleton_self i) ?_⟩
    have hle : ntle ⟨Sum.inl m₀⟩ x := by
      cases hxv : x.val with
      | inr b => exact Or.inr (Or.inl ⟨rfl, by simp [hxv]⟩)
      | inl m => exact Or.inr (Or.inr ⟨m₀, m, rfl, hxv,
          Nat.find_min' hex (NatTwoTopsAlexSpace.ext hxv ▸ hx)⟩)
    exact hU i _ hi x hle
  · have hsub : s ⊆ {⟨Sum.inr false⟩, ⟨Sum.inr true⟩} := fun ⟨x⟩ hx ↦ by
      cases x with
      | inl m => exact (hex ⟨m, hx⟩).elim
      | inr b => cases b <;> simp
    exact (((finite_singleton _).insert _).subset hsub).isCompact

/-- `NatTwoTopsAlexSpace` is countable. -/
instance instCountable : Countable NatTwoTopsAlexSpace :=
  Function.Injective.countable (f := NatTwoTopsAlexSpace.val)
    fun _ _ h ↦ NatTwoTopsAlexSpace.ext h

/-- `NatTwoTopsAlexSpace` is a Baire space. -/
instance instBaireSpace : BaireSpace NatTwoTopsAlexSpace where
  baire_property f _ hdense := by
    have hopen_top : ∀ b : Bool, IsOpen ({⟨Sum.inr b⟩} : Set NatTwoTopsAlexSpace) :=
      fun b x hx y hxy ↦ by
        rw [mem_singleton_iff] at hx
        subst hx
        rcases hxy with rfl | ⟨hL, _⟩ | ⟨_, _, h1, _, _⟩
        · rfl
        · simp at hL
        · exact (Sum.inr_ne_inl h1).elim
    have hmem_top : ∀ (b : Bool) (n : ℕ), (⟨Sum.inr b⟩ : NatTwoTopsAlexSpace) ∈ f n := fun b n ↦ by
      obtain ⟨z, hz1, hz2⟩ :=
        (hdense n).inter_open_nonempty {⟨Sum.inr b⟩} (hopen_top b) (singleton_nonempty _)
      rw [mem_singleton_iff.1 hz1] at hz2
      exact hz2
    refine dense_iff_inter_open.2 fun W hW ⟨x, hxW⟩ ↦ ?_
    cases hxv : x.val with
    | inl m =>
      exact ⟨⟨Sum.inr false⟩, hW x hxW _ (Or.inr (Or.inl ⟨by simp [hxv], rfl⟩)),
        mem_iInter.2 fun n ↦ hmem_top false n⟩
    | inr b =>
      exact ⟨⟨Sum.inr b⟩, NatTwoTopsAlexSpace.ext hxv ▸ hxW,
        mem_iInter.2 fun n ↦ hmem_top b n⟩

/-- `NatTwoTopsAlexSpace` is infinite (not finite). -/
theorem not_finite : ¬Finite NatTwoTopsAlexSpace := by
  rw [not_finite_iff_infinite]
  exact Infinite.of_injective (fun n : ℕ ↦ (⟨Sum.inl n⟩ : NatTwoTopsAlexSpace))
    fun _ _ h ↦ Sum.inl.inj (congrArg val h)

/-- `NatTwoTopsAlexSpace` is not a $d$-space. -/
theorem not_dSpace : ¬DSpace NatTwoTopsAlexSpace := fun _ ↦
  not_finite finite_of_noetherian_of_alexandrov_of_dSpace

/-- `NatTwoTopsAlexSpace` is not $T_1$. -/
theorem not_t1Space : ¬T1Space NatTwoTopsAlexSpace := fun _ ↦ by
  have hle : SpecLE (⟨Sum.inl 0⟩ : NatTwoTopsAlexSpace) ⟨Sum.inl 1⟩ :=
    specLE_iff.2 (Or.inr (Or.inr ⟨0, 1, rfl, rfl, Nat.zero_le 1⟩))
  simp [SpecLE] at hle

end NatTwoTopsAlexSpace

/-! ### 6. `OmegaOneTwoCopiesAlexSpace` -/

/-- `OmegaOne × Bool` with the Alexandrov upper-set topology of
`(α, b₁) ≤ (β, b₂) ↔ (α, b₁) = (β, b₂) ∨ α < β`. -/
@[ext]
structure OmegaOneTwoCopiesAlexSpace : Type where
  /-- The underlying pair in `OmegaOne × Bool`. -/
  val : OmegaOne × Bool

namespace OmegaOneTwoCopiesAlexSpace

/-- The partial order on `OmegaOne × Bool`: equality or strict inequality in coordinate 1. -/
def otle (x y : OmegaOneTwoCopiesAlexSpace) : Prop :=
  x = y ∨ x.val.1 < y.val.1

private theorem otle_refl (x : OmegaOneTwoCopiesAlexSpace) : otle x x := Or.inl rfl

private theorem otle_antisymm {x y : OmegaOneTwoCopiesAlexSpace} (hxy : otle x y) (hyx : otle y x) :
    x = y := by
  rcases hxy with rfl | h1
  · rfl
  · rcases hyx with rfl | h2
    · rfl
    · exact (lt_asymm h1 h2).elim

private theorem otle_trans {x y z : OmegaOneTwoCopiesAlexSpace} (hxy : otle x y) (hyz : otle y z) :
    otle x z := by
  rcases hxy with rfl | h1
  · exact hyz
  · rcases hyz with rfl | h2
    · exact Or.inr h1
    · exact Or.inr (lt_trans h1 h2)

instance : TopologicalSpace OmegaOneTwoCopiesAlexSpace where
  IsOpen U := ∀ x ∈ U, ∀ y, otle x y → y ∈ U
  isOpen_univ _ _ _ _ := trivial
  isOpen_inter _ _ hs ht x hx y hxy := ⟨hs x hx.1 y hxy, ht x hx.2 y hxy⟩
  isOpen_sUnion _ hS := fun x ⟨U, hUS, hxU⟩ y hxy ↦ ⟨U, hUS, hS U hUS x hxU y hxy⟩

/-- `OmegaOneTwoCopiesAlexSpace` is nonempty. -/
instance instNonempty : Nonempty OmegaOneTwoCopiesAlexSpace := ⟨⟨(⊥, false)⟩⟩

/-- Characterisation of open sets in `OmegaOneTwoCopiesAlexSpace`. -/
theorem isOpen_iff {U : Set OmegaOneTwoCopiesAlexSpace} :
    IsOpen U ↔ ∀ x ∈ U, ∀ y, otle x y → y ∈ U := Iff.rfl

/-- The specialisation order of `OmegaOneTwoCopiesAlexSpace` coincides with `otle`. -/
theorem specLE_iff {x y : OmegaOneTwoCopiesAlexSpace} : SpecLE x y ↔ otle x y := by
  rw [specLE_iff_forall_isOpen]
  constructor
  · intro h
    exact h {z | otle x z} (fun _ ha _ hab ↦ otle_trans ha hab) (otle_refl x)
  · intro hxy U hU hxU
    exact hU x hxU y hxy

/-- `OmegaOneTwoCopiesAlexSpace` is $T_0$. -/
instance instT0Space : T0Space OmegaOneTwoCopiesAlexSpace :=
  (t0Space_iff_inseparable OmegaOneTwoCopiesAlexSpace).2 fun _ _ hxy ↦
    otle_antisymm (specLE_iff.1 (specLE_iff_specializes.2 hxy.symm.specializes))
      (specLE_iff.1 (specLE_iff_specializes.2 hxy.specializes))

/-- `OmegaOneTwoCopiesAlexSpace` is Alexandrov-discrete. -/
instance instAlexandrovDiscrete : AlexandrovDiscrete OmegaOneTwoCopiesAlexSpace where
  isOpen_sInter _ hS x hx y hxy U hUS := hS U hUS x (hx U hUS) y hxy

/-- `OmegaOneTwoCopiesAlexSpace` has the Scott topology of its specialisation order. -/
instance instScottTopologySpace : ScottTopologySpace OmegaOneTwoCopiesAlexSpace where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro hU
      refine ⟨IsOpen.isSaturated hU, fun D _ _ s hs hsU ↦ ?_⟩
      suffices hsD : s ∈ D from ⟨s, hsD, hsU⟩
      by_contra hsnot
      let s' : OmegaOneTwoCopiesAlexSpace := ⟨(s.val.1, !s.val.2)⟩
      have hub : ∀ d ∈ D, SpecLE d s' := fun d hd ↦ by
        rcases specLE_iff.1 (hs.1 d hd) with rfl | hlt
        · exact (hsnot hd).elim
        · exact specLE_iff.2 (Or.inr hlt)
      rcases specLE_iff.1 (hs.2 s' hub) with hEq | hlt
      · have hb : s.val.2 = !s.val.2 := congrArg (fun z : OmegaOneTwoCopiesAlexSpace ↦ z.val.2) hEq
        cases h : s.val.2 <;> simp [h] at hb
      · exact lt_irrefl s.val.1 hlt
    · rintro ⟨hsat, _⟩ x hx y hxy
      exact isSaturated_iff_forall_specLE.1 hsat x hx y (specLE_iff.2 hxy)

/-- `OmegaOneTwoCopiesAlexSpace` is Noetherian. -/
instance instNoetherianSpace : NoetherianSpace OmegaOneTwoCopiesAlexSpace := by
  rw [noetherianSpace_iff_isCompact]
  intro s
  by_cases hne : s.Nonempty
  · let A : Set OmegaOne := (fun x : OmegaOneTwoCopiesAlexSpace ↦ x.val.1) '' s
    have hAne : A.Nonempty := hne.image _
    let α₀ := WellFounded.min wellFounded_lt A hAne
    obtain ⟨x₀, hx₀s, hx₀eq⟩ := WellFounded.min_mem wellFounded_lt A hAne
    refine isCompact_iff_finite_subcover.2 fun U hU hcov ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov hx₀s)
    let x₁ : OmegaOneTwoCopiesAlexSpace := ⟨(α₀, !x₀.val.2)⟩
    have hcover_rest : ∀ y ∈ s, y ≠ x₁ → y ∈ U i₀ := fun y hys hyne ↦ by
      have hle : α₀ ≤ y.val.1 :=
        not_lt.1 (WellFounded.not_lt_min wellFounded_lt A ⟨y, hys, rfl⟩)
      rcases eq_or_lt_of_le hle with hEq | hlt
      · have hyx₀ : y = x₀ := by
          apply OmegaOneTwoCopiesAlexSpace.ext
          apply Prod.ext (hEq.symm.trans hx₀eq.symm)
          by_contra hbn
          apply hyne
          apply OmegaOneTwoCopiesAlexSpace.ext
          apply Prod.ext hEq.symm
          dsimp [x₁]
          cases h1 : y.val.2 <;> cases h2 : x₀.val.2 <;> simp_all
        exact hyx₀ ▸ hi₀
      · have hlt' : x₀.val.1 < y.val.1 := by
          rw [show x₀.val.1 = α₀ from hx₀eq]
          exact hlt
        exact hU i₀ x₀ hi₀ y (Or.inr hlt')
    classical
    by_cases hx₁s : x₁ ∈ s
    · obtain ⟨i₁, hi₁⟩ := mem_iUnion.1 (hcov hx₁s)
      refine ⟨{i₀, i₁}, fun y hys ↦ ?_⟩
      by_cases hyx₁ : y = x₁
      · exact mem_biUnion (Finset.mem_insert_of_mem (Finset.mem_singleton_self i₁)) (hyx₁ ▸ hi₁)
      · exact mem_biUnion (Finset.mem_insert_self i₀ _) (hcover_rest y hys hyx₁)
    · refine ⟨{i₀}, fun y hys ↦ mem_biUnion (Finset.mem_singleton_self i₀) ?_⟩
      exact hcover_rest y hys fun hEq ↦ hx₁s (hEq ▸ hys)
  · rw [Set.not_nonempty_iff_eq_empty.1 hne]
    exact isCompact_empty

/-- `OmegaOneTwoCopiesAlexSpace` is a Baire space. -/
instance instBaireSpace : BaireSpace OmegaOneTwoCopiesAlexSpace where
  baire_property f hopen hdense := by
    refine dense_iff_inter_open.2 fun W hW ⟨x₀, hx₀W⟩ ↦ ?_
    have hpick : ∀ n : ℕ, ∃ y : OmegaOneTwoCopiesAlexSpace, y ∈ f n := fun n ↦ by
      obtain ⟨y, _, hyf⟩ := (hdense n).inter_open_nonempty univ isOpen_univ ⟨x₀, trivial⟩
      exact ⟨y, hyf⟩
    choose y hy using hpick
    obtain ⟨c, hc⟩ :=
      OmegaOne.bddAbove_of_countable ((countable_range fun n : ℕ ↦ (y n).val.1).insert x₀.val.1)
    let z : OmegaOneTwoCopiesAlexSpace := ⟨(Order.succ c, false)⟩
    have hx₀z : x₀.val.1 < z.val.1 := lt_of_le_of_lt (hc (mem_insert _ _)) (Order.lt_succ c)
    refine ⟨z, hW x₀ hx₀W z (Or.inr hx₀z), mem_iInter.2 fun n ↦ ?_⟩
    have hynz : (y n).val.1 < z.val.1 :=
      lt_of_le_of_lt (hc (mem_insert_of_mem _ ⟨n, rfl⟩)) (Order.lt_succ c)
    exact hopen n (y n) (hy n) z (Or.inr hynz)

/-- `OmegaOneTwoCopiesAlexSpace` is uncountable. -/
theorem not_countable : ¬Countable OmegaOneTwoCopiesAlexSpace := fun _ ↦ by
  have : Countable OmegaOne :=
    Function.Injective.countable (f := fun α : OmegaOne ↦
      (⟨(α, false)⟩ : OmegaOneTwoCopiesAlexSpace)) fun _ _ h ↦
        congrArg (fun p : OmegaOne × Bool ↦ p.1) (congrArg val h)
  exact not_countable_iff.2 OmegaOne.instUncountable inferInstance

/-- `OmegaOneTwoCopiesAlexSpace` is not finite. -/
theorem not_finite : ¬Finite OmegaOneTwoCopiesAlexSpace := fun _ ↦ not_countable inferInstance

/-- `OmegaOneTwoCopiesAlexSpace` is not a $d$-space. -/
theorem not_dSpace : ¬DSpace OmegaOneTwoCopiesAlexSpace := fun _ ↦
  not_finite finite_of_noetherian_of_alexandrov_of_dSpace

/-- `OmegaOneTwoCopiesAlexSpace` is not $T_1$. -/
theorem not_t1Space : ¬T1Space OmegaOneTwoCopiesAlexSpace := fun _ ↦ by
  have hle : SpecLE (⟨(⊥, false)⟩ : OmegaOneTwoCopiesAlexSpace) ⟨(Order.succ ⊥, false)⟩ :=
    specLE_iff.2 (Or.inr (Order.lt_succ ⊥))
  have hEq : (⟨(⊥, false)⟩ : OmegaOneTwoCopiesAlexSpace) = ⟨(Order.succ ⊥, false)⟩ := by
    simpa [SpecLE] using hle
  exact ne_of_lt (Order.lt_succ ⊥) (congrArg (fun z : OmegaOneTwoCopiesAlexSpace ↦ z.val.1) hEq)

end OmegaOneTwoCopiesAlexSpace

/-! ### 7. Completion theorems for `ClosedExtension NatUpperSpace` and `JohnstoneDcpoSpace` -/

/-- The closed extension of `NatUpperSpace` does not have the Scott topology of its specialisation
order: the directed chain `ClosedExtension.some '' univ` has least upper bound
`ClosedExtension.point`, yet `{ClosedExtension.point}` is open and misses the chain. -/
theorem natUpperClosedExt_not_scottTopologySpace :
    ¬ScottTopologySpace (ClosedExtension NatUpperSpace) := fun h ↦ by
  let D : Set (ClosedExtension NatUpperSpace) := range (ClosedExtension.some : NatUpperSpace → _)
  have hDne : D.Nonempty := ⟨ClosedExtension.some ⟨0⟩, ⟨0⟩, rfl⟩
  have hDdir : DirectedOn SpecLE D := by
    rintro _ ⟨⟨m⟩, rfl⟩ _ ⟨⟨n⟩, rfl⟩
    refine ⟨ClosedExtension.some ⟨max m n⟩, ⟨⟨max m n⟩, rfl⟩, ?_, ?_⟩
    · exact (NatUpperSpace.specLE_iff.2 (le_max_left m n)).map ClosedExtension.continuous_some
    · exact (NatUpperSpace.specLE_iff.2 (le_max_right m n)).map ClosedExtension.continuous_some
  have hDlub : IsSpecLUB D (ClosedExtension.point : ClosedExtension NatUpperSpace) := by
    refine ⟨fun d _ ↦ specLE_iff_specializes.2 (ClosedExtension.point_specializes d), fun u hu ↦ ?_⟩
    cases u with
    | point => exact specLE_refl _
    | coe x =>
      have hle := hu (ClosedExtension.some ⟨x.val + 1⟩) ⟨⟨x.val + 1⟩, rfl⟩
      rw [specLE_iff_specializes, ClosedExtension.isEmbedding_some.isInducing.specializes_iff,
        ← specLE_iff_specializes, NatUpperSpace.specLE_iff] at hle
      exact (Nat.not_succ_le_self x.val hle).elim
  have hscott := (h.isOpen_iff_isScottOpenSpec {ClosedExtension.point}).1
    ClosedExtension.isOpen_singleton_point
  obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hscott.2 D hDne hDdir ClosedExtension.point hDlub rfl
  exact ClosedExtension.some_ne_point x (mem_singleton_iff.1 hx)

/-- Every compact subset of `JohnstoneDcpoSpace` meets only finitely many finite columns. -/
private theorem johnstoneDcpo_finite_finCols_of_isCompact {K : Set JohnstoneDcpoSpace}
    (hK : IsCompact K) :
    {m : ℕ | ∃ k : ℕ, (⟨m, (k : WithTop ℕ)⟩ : JohnstoneDcpoSpace) ∈ K}.Finite := by
  classical
  by_contra hinf
  have hunb : ∀ M : ℕ, ∃ m ≥ M, ∃ k : ℕ, (⟨m, (k : WithTop ℕ)⟩ : JohnstoneDcpoSpace) ∈ K := by
    intro M
    by_contra hno
    push Not at hno
    exact hinf ((Set.finite_Iio M).subset fun m ⟨k, hk⟩ ↦ by
      by_contra hge
      exact hno m (not_lt.1 hge) k hk)
  let f : ℕ → ℕ := fun m ↦
    if h : ∃ k : ℕ, (⟨m, (k : WithTop ℕ)⟩ : JohnstoneDcpoSpace) ∈ K then h.choose else 0
  have hf_mem : ∀ m : ℕ, (∃ k : ℕ, (⟨m, (k : WithTop ℕ)⟩ : JohnstoneDcpoSpace) ∈ K) →
      (⟨m, (f m : WithTop ℕ)⟩ : JohnstoneDcpoSpace) ∈ K := fun m h ↦ by
    simp only [f, h, ↓reduceDIte]
    exact h.choose_spec
  let W : ℕ → Set JohnstoneDcpoSpace :=
    fun M ↦ {x | ¬ (M ≤ x.m ∧ ∃ a : ℕ, x.n = (a : WithTop ℕ) ∧ a ≤ f x.m)}
  have hWopen : ∀ M : ℕ, IsOpen (W M) := fun M ↦ by
    refine ⟨fun x hx y hxy ⟨hMy, a, hyn, haf⟩ ↦ hx ?_, fun m _ ↦ ⟨f m + 1, fun a ha hbad ↦ ?_⟩⟩
    · rcases hxy with ⟨hxm, hxn⟩ | ⟨hyt, _, _, _⟩
      · cases hxval : x.n with
        | top =>
          rw [hxval, hyn] at hxn
          exact (WithTop.not_top_le_coe a hxn).elim
        | coe b =>
          rw [hxval, hyn] at hxn
          exact ⟨hxm ▸ hMy, b, rfl, le_trans (WithTop.coe_le_coe.1 hxn) (hxm ▸ haf)⟩
      · rw [hyn] at hyt
        exact (WithTop.coe_ne_top hyt).elim
    · obtain ⟨_, b, hba, hbf⟩ := hbad
      have hEq : b = a := WithTop.coe_injective hba.symm
      exact Nat.not_succ_le_self (f m) (le_trans ha (hEq ▸ hbf))
  have hcov : K ⊆ ⋃ M, W M := fun x _ ↦
    mem_iUnion.2 ⟨x.m + 1, fun hbad ↦ Nat.not_succ_le_self x.m hbad.1⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover W hWopen hcov
  obtain ⟨m, hm, hex⟩ := hunb (t.sup id + 1)
  obtain ⟨M, hMt, hmem⟩ := mem_iUnion₂.1 (ht (hf_mem m hex))
  have hMm : M ≤ m := le_trans (le_trans (Finset.le_sup (f := id) hMt) (Nat.le_succ _)) hm
  exact hmem ⟨hMm, f m, rfl, le_rfl⟩

/-- Every subset of `JohnstoneDcpoSpace` meeting only finitely many finite columns is compact. -/
private theorem johnstoneDcpo_isCompact_of_finite_finCols {S : Set JohnstoneDcpoSpace}
    (hfin : {m : ℕ | ∃ k : ℕ, (⟨m, (k : WithTop ℕ)⟩ : JohnstoneDcpoSpace) ∈ S}.Finite) :
    IsCompact S := by
  classical
  have htop_comp : IsCompact (S ∩ {x : JohnstoneDcpoSpace | x.n = ⊤}) := by
    refine isCompact_iff_finite_subcover.2 fun U hU hcov ↦ ?_
    by_cases hne : (S ∩ {x : JohnstoneDcpoSpace | x.n = ⊤}).Nonempty
    · obtain ⟨x₀, hx₀S, hx₀n⟩ := hne
      obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov ⟨hx₀S, hx₀n⟩)
      have htop₀ : (⟨x₀.m, ⊤⟩ : JohnstoneDcpoSpace) ∈ U i₀ := by
        have hEq : x₀ = ⟨x₀.m, ⊤⟩ := JohnstoneDcpoSpace.ext rfl hx₀n
        exact hEq ▸ hi₀
      obtain ⟨N, hN⟩ := (hU i₀).2 x₀.m htop₀
      have htail : ∀ m ≥ N, (⟨m, ⊤⟩ : JohnstoneDcpoSpace) ∈ U i₀ := fun m hm ↦
        (hU i₀).1 ⟨x₀.m, (N : WithTop ℕ)⟩ (hN N le_rfl) ⟨m, ⊤⟩ (Or.inr ⟨rfl, N, rfl, hm⟩)
      have hrem_fin : ((S ∩ {x : JohnstoneDcpoSpace | x.n = ⊤}) \ U i₀).Finite := by
        refine ((Set.finite_Iio N).image (fun m : ℕ ↦ (⟨m, ⊤⟩ : JohnstoneDcpoSpace))).subset ?_
        rintro ⟨m, n⟩ ⟨⟨_, hn⟩, hnot⟩
        subst hn
        have hlt : m < N := by
          by_contra hge
          push Not at hge
          exact hnot (htail m hge)
        exact ⟨m, hlt, rfl⟩
      have hchoose : ∀ x : ↥((S ∩ {x : JohnstoneDcpoSpace | x.n = ⊤}) \ U i₀), ∃ i, x.val ∈ U i :=
        fun x ↦ mem_iUnion.1 (hcov x.property.1)
      choose idx hidx using hchoose
      let t : Finset _ := insert i₀ (hrem_fin.toFinset.attach.image fun x ↦
        idx ⟨x.val, hrem_fin.mem_toFinset.1 x.property⟩)
      refine ⟨t, fun x hx ↦ ?_⟩
      by_cases hxi₀ : x ∈ U i₀
      · exact mem_biUnion (Finset.mem_insert_self i₀ _) hxi₀
      · refine mem_biUnion (Finset.mem_insert_of_mem (Finset.mem_image.2
          ⟨⟨x, hrem_fin.mem_toFinset.2 ⟨hx, hxi₀⟩⟩, Finset.mem_attach _ _, rfl⟩)) ?_
        exact hidx ⟨x, hx, hxi₀⟩
    · exact ⟨∅, by simp [Set.not_nonempty_iff_eq_empty.1 hne]⟩
  have hcol_comp : ∀ m : ℕ, IsCompact (S ∩ {x : JohnstoneDcpoSpace | x.m = m ∧ x.n ≠ ⊤}) := by
    intro m
    by_cases hex : ∃ k : ℕ, (⟨m, (k : WithTop ℕ)⟩ : JohnstoneDcpoSpace) ∈ S
    · let k₀ := Nat.find hex
      have hk₀ : (⟨m, (k₀ : WithTop ℕ)⟩ : JohnstoneDcpoSpace) ∈ S := Nat.find_spec hex
      refine isCompact_iff_finite_subcover.2 fun U hU hcov ↦ ?_
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov ⟨hk₀, rfl, WithTop.coe_ne_top⟩)
      refine ⟨{i}, fun x ⟨hxS, hxm, hxn⟩ ↦ mem_biUnion (Finset.mem_singleton_self i) ?_⟩
      cases hxval : x.n with
      | top => exact (hxn hxval).elim
      | coe k =>
        have hEq : x = ⟨m, (k : WithTop ℕ)⟩ := JohnstoneDcpoSpace.ext hxm hxval
        have hk₀le : k₀ ≤ k := Nat.find_min' hex (hEq ▸ hxS)
        exact (hU i).1 _ hi x (Or.inl ⟨hxm.symm, by rw [hxval]; exact WithTop.coe_le_coe.2 hk₀le⟩)
    · have hempty : S ∩ {x : JohnstoneDcpoSpace | x.m = m ∧ x.n ≠ ⊤} = ∅ := by
        ext x
        simp only [mem_inter_iff, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
        intro hxS hxm hxn
        cases hxval : x.n with
        | top => exact hxn hxval
        | coe k =>
          have hEq : x = ⟨m, (k : WithTop ℕ)⟩ := JohnstoneDcpoSpace.ext hxm hxval
          exact hex ⟨k, hEq ▸ hxS⟩
      rw [hempty]
      exact isCompact_empty
  have hEq : S = (S ∩ {x : JohnstoneDcpoSpace | x.n = ⊤}) ∪
      ⋃ m ∈ hfin.toFinset, (S ∩ {x : JohnstoneDcpoSpace | x.m = m ∧ x.n ≠ ⊤}) := by
    ext x
    constructor
    · intro hxS
      cases hxval : x.n with
      | top => exact Or.inl ⟨hxS, hxval⟩
      | coe k =>
        right
        have hEqx : x = ⟨x.m, (k : WithTop ℕ)⟩ := JohnstoneDcpoSpace.ext rfl hxval
        refine mem_biUnion (hfin.mem_toFinset.2 ⟨k, hEqx ▸ hxS⟩) ?_
        exact ⟨hxS, rfl, hxval ▸ WithTop.coe_ne_top⟩
    · rintro (⟨hxS, _⟩ | hmem)
      · exact hxS
      · obtain ⟨_, _, hxS, _⟩ := mem_iUnion₂.1 hmem
        exact hxS
  rw [hEq]
  exact htop_comp.union (hfin.toFinset.isCompact_biUnion fun m _ ↦ hcol_comp m)

/-- `JohnstoneDcpoSpace` is coherent: binary intersections of compact saturated sets are compact. -/
theorem johnstoneDcpo_coherentSpace : CoherentSpace JohnstoneDcpoSpace where
  isCompact_inter _ _ hK₁ _ _ _ :=
    johnstoneDcpo_isCompact_of_finite_finCols
      ((johnstoneDcpo_finite_finCols_of_isCompact hK₁).subset fun _ ⟨k, hk⟩ ↦ ⟨k, hk.1⟩)

/-- `JohnstoneDcpoSpace` is not a Baire space: the open sets
`W k = {x | k ≤ x.m ∧ (x.n = ⊤ ∨ ∃ r ≥ k, x.n = r)}` are dense yet have empty intersection. -/
theorem johnstoneDcpo_not_baireSpace : ¬BaireSpace JohnstoneDcpoSpace := fun hb ↦ by
  let W : ℕ → Set JohnstoneDcpoSpace :=
    fun k ↦ {x | k ≤ x.m ∧ (x.n = ⊤ ∨ ∃ r : ℕ, x.n = (r : WithTop ℕ) ∧ k ≤ r)}
  have hWopen : ∀ k : ℕ, IsOpen (W k) := fun k ↦ by
    refine ⟨fun x hx y hxy ↦ ?_, fun m hm ↦ ⟨k, fun r hr ↦ ⟨hm.1, Or.inr ⟨r, rfl, hr⟩⟩⟩⟩
    rcases hxy with ⟨hxm, hxn⟩ | ⟨hyt, r, hxr, hry⟩
    · refine ⟨hxm ▸ hx.1, ?_⟩
      rcases hx.2 with hxtop | ⟨r, hxr, hkr⟩
      · exact Or.inl (top_unique (hxtop ▸ hxn))
      · cases hyv : y.n with
        | top => exact Or.inl rfl
        | coe r' =>
          rw [hxr, hyv] at hxn
          exact Or.inr ⟨r', rfl, le_trans hkr (WithTop.coe_le_coe.1 hxn)⟩
    · rcases hx.2 with hxtop | ⟨r', hxr', hkr'⟩
      · rw [hxtop] at hxr
        exact (WithTop.top_ne_coe hxr).elim
      · have hEq : r = r' := WithTop.coe_injective (hxr.symm.trans hxr')
        exact ⟨le_trans hkr' (hEq ▸ hry), Or.inl hyt⟩
  have hWdense : ∀ k : ℕ, Dense (W k) := fun k ↦ by
    refine dense_iff_inter_open.2 fun U hU ⟨x, hxU⟩ ↦ ?_
    have htopU : (⟨x.m, ⊤⟩ : JohnstoneDcpoSpace) ∈ U :=
      hU.1 x hxU ⟨x.m, ⊤⟩ (Or.inl ⟨rfl, le_top⟩)
    obtain ⟨N, hN⟩ := hU.2 x.m htopU
    let m' := max k N
    have hm'U : (⟨m', ⊤⟩ : JohnstoneDcpoSpace) ∈ U :=
      hU.1 ⟨x.m, (N : WithTop ℕ)⟩ (hN N le_rfl) ⟨m', ⊤⟩ (Or.inr ⟨rfl, N, rfl, le_max_right k N⟩)
    exact ⟨⟨m', ⊤⟩, hm'U, le_max_left k N, Or.inl rfl⟩
  have hinter : (⋂ k, W k) = ∅ := by
    ext x
    simp only [mem_iInter, mem_empty_iff_false, iff_false, not_forall]
    exact ⟨x.m + 1, fun h ↦ Nat.not_succ_le_self x.m h.1⟩
  have hd := hb.baire_property W hWopen hWdense
  rw [hinter] at hd
  have : (⟨0, ⊤⟩ : JohnstoneDcpoSpace) ∈ closure (∅ : Set JohnstoneDcpoSpace) := hd ⟨0, ⊤⟩
  simp at this

end

end TopologyByExample

end _Consolidated_002

-- Source: TopologyByExample.Spaces.FiniteSupportScott
section _Consolidated_003

/-!
# A Scott space not generated by compact Hausdorff tests

Finite supports are ordered by inclusion. An extra maximal point for each
omitted coordinate prevents families with incomplete support from having the
full point as a least upper bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FiniteSupportScott

/-- Finite sets of coordinates and maximal points. -/
inductive Space
  /-- A finite set of real coordinates. -/
  | fin (s : Finset ℝ)
  /-- A maximal point supporting every coordinate. -/
  | full
  /-- An isolated maximal point missing one coordinate. -/
  | miss (r : ℝ)

open Space

instance : Nontrivial Space := ⟨full, miss 0, by simp⟩

/-- The coordinates present at a point. -/
def support : Space → Set ℝ
  | fin s => s
  | full => univ
  | miss a => {a}ᶜ

instance : TopologicalSpace Space where
  IsOpen U := (∀ F, fin F ∈ U → ∀ z, (F : Set ℝ) ⊆ support z → z ∈ U) ∧
    (full ∈ U → ∃ F, fin F ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, fun _ ↦ ⟨∅, trivial⟩⟩
  isOpen_inter U V hu hv := by
    classical
    refine ⟨fun F hf z hz ↦ ⟨hu.1 F hf.1 z hz, hv.1 F hf.2 z hz⟩, fun h ↦ ?_⟩
    obtain ⟨F, hf⟩ := hu.2 h.1
    obtain ⟨G, hg⟩ := hv.2 h.2
    exact ⟨F ∪ G, hu.1 F hf _ (by simp [support]), hv.1 G hg _ (by simp [support])⟩
  isOpen_sUnion S h := by
    constructor
    · rintro F ⟨U, hu, hf⟩ z hz
      exact ⟨U, hu, (h U hu).1 _ hf z hz⟩
    rintro ⟨U, hu, hf⟩
    obtain ⟨F, hm⟩ := (h U hu).2 hf
    exact ⟨F, U, hu, hm⟩

private theorem op {U : Set Space} : IsOpen U ↔
    (∀ F, fin F ∈ U → ∀ z, (F : Set ℝ) ⊆ support z → z ∈ U) ∧
    (full ∈ U → ∃ F, fin F ∈ U) := Iff.rfl

private theorem open_miss (a : ℝ) : IsOpen ({miss a} : Set Space) := by
  simp [op]

private theorem open_cone (F : Finset ℝ) :
    IsOpen {z | (F : Set ℝ) ⊆ support z} :=
  ⟨fun _ h _ h' ↦ Set.Subset.trans h h', fun _ ↦ ⟨F, Subset.rfl⟩⟩

private theorem coordinate (r : ℝ) : IsOpen {z | r ∈ support z} := by
  classical
  simpa only [Finset.coe_singleton, singleton_subset_iff] using open_cone {r}

private theorem fin_le {F : Finset ℝ} {z : Space} :
    SpecLE (fin F) z ↔ (F : Set ℝ) ⊆ support z :=
  ⟨fun h ↦ specLE_iff_forall_isOpen.mp h _ (open_cone F) Subset.rfl,
    fun hs ↦ specLE_iff_forall_isOpen.mpr fun _ h hf ↦ (op.mp h).1 F hf z hs⟩

private theorem miss_le {a : ℝ} {z : Space} (h : SpecLE (miss a) z) : z = miss a :=
  specLE_iff_forall_isOpen.mp h _ (open_miss a) rfl

private theorem full_of_forall {z : Space} (h : ∀ a, a ∈ support z) : z = full := by
  cases z with
  | fin F =>
    exact (not_countable_univ ((F.countable_toSet).mono (fun a _ ↦ h a))).elim
  | full => rfl
  | miss a => exact (h a rfl).elim

private theorem full_le {z : Space} (h : SpecLE full z) : z = full :=
  full_of_forall fun a ↦ specLE_iff_forall_isOpen.mp h _ (coordinate a) trivial

/-- Finite points compare by their supports. All other points are maximal. -/
theorem specialization (z : Space) :
    (∀ F : Finset ℝ, SpecLE (fin F) z ↔ (F : Set ℝ) ⊆ support z) ∧
    (SpecLE full z ↔ z = full) ∧ ∀ a, SpecLE (miss a) z ↔ z = miss a :=
  ⟨fun _ ↦ fin_le, ⟨full_le, by rintro rfl; exact specLE_refl _⟩,
    fun _ ↦ ⟨miss_le, by rintro rfl; exact specLE_refl _⟩⟩

/-- The empty finite support is below every point. -/
theorem focal : HasFocalPoint Space :=
  ⟨fin ∅, fun _ ↦ specLE_iff_specializes.mp (fin_le.mpr (by simp))⟩

private theorem cone_saturation (F : Finset ℝ) : IsOpen (saturation {fin F}) := by
  rw [saturation_singleton_eq]
  simpa only [fin_le] using open_cone F

/-- Every point has a neighbourhood basis of open principal upper sets. -/
theorem bSpace : BSpace Space := by
  constructor
  rintro U hu (F | _ | a) hx
  · exact ⟨_, hx, cone_saturation F, mem_saturation_singleton _⟩
  · obtain ⟨F, hf⟩ := (op.mp hu).2 hx
    exact ⟨_, hf, cone_saturation F, mem_saturation_iff.mpr ⟨_, rfl,
      fin_le.mpr (subset_univ _)⟩⟩
  refine ⟨_, hx, ?_, mem_saturation_singleton _⟩
  rw [TopologyByExample.IsOpen.isSaturated (open_miss a)]
  exact open_miss a

private theorem directed_support {D : Set Space} {z : Space} (hd : D.Nonempty)
    (hc : DirectedOn SpecLE D) (hz : IsSpecLUB D z) (hfin : D ⊆ range fin)
    (F : Finset ℝ) (hs : (F : Set ℝ) ⊆ support z) :
    ∃ d ∈ D, (F : Set ℝ) ⊆ support d := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    obtain ⟨d, hm⟩ := hd
    exact ⟨d, hm, by simp⟩
  | @insert a F ha ih =>
    obtain ⟨x, hx, hsx⟩ := ih fun t ht ↦ hs (Finset.mem_insert_of_mem ht)
    obtain ⟨y, hy, hay⟩ : ∃ y ∈ D, a ∈ support y := by
      by_contra! hn
      have hm : SpecLE z (miss a) := hz.2 _ fun d h ↦ by
        obtain ⟨G, rfl⟩ := hfin h
        exact fin_le.mpr fun t ht he ↦ hn _ h ((show t = a from he) ▸ ht)
      exact specLE_iff_forall_isOpen.mp hm _ (coordinate a)
        (hs (Finset.mem_insert_self _ _)) rfl
    obtain ⟨w, hw, hwx, hwy⟩ := hc x hx y hy
    refine ⟨w, hw, fun t ht ↦ ?_⟩
    rcases Finset.mem_insert.mp ht with rfl | h
    · exact specLE_iff_forall_isOpen.mp hwy _ (coordinate t) hay
    exact specLE_iff_forall_isOpen.mp hwx _ (coordinate t) (hsx h)

/-- Nonempty directed sets of finite supports approaching the full point
must cover every coordinate. -/
theorem scott : ScottTopologySpace Space := by
  constructor
  intro U
  constructor
  · intro hu
    refine ⟨TopologyByExample.IsOpen.isSaturated hu, fun D hd hc z hz hm ↦ ?_⟩
    by_cases hfin : D ⊆ range fin
    · obtain ⟨F, hf, hs⟩ : ∃ F, fin F ∈ U ∧ (F : Set ℝ) ⊆ support z := by
        cases z with
        | fin G => exact ⟨G, hm, Subset.rfl⟩
        | full =>
          obtain ⟨F, h⟩ := (op.mp hu).2 hm
          exact ⟨F, h, subset_univ _⟩
        | miss a =>
          have h : SpecLE (miss a) full := hz.2 _ fun d h ↦ by
            obtain ⟨G, rfl⟩ := hfin h
            exact fin_le.mpr (subset_univ _)
          cases miss_le h
      obtain ⟨d, h, ht⟩ := directed_support hd hc hz hfin F hs
      exact ⟨d, h, (op.mp hu).1 F hf d ht⟩
    obtain ⟨d, h, hn⟩ := not_subset.mp hfin
    cases d with
    | fin G => exact (hn ⟨G, rfl⟩).elim
    | full => exact ⟨_, h, full_le (hz.1 full h) ▸ hm⟩
    | miss a => exact ⟨_, h, miss_le (hz.1 (miss a) h) ▸ hm⟩
  intro h
  refine op.mpr ⟨fun _ hf _ hs ↦ isSaturated_iff_forall_specLE.mp h.1 _ hf _ (fin_le.mpr hs),
    fun ht ↦ ?_⟩
  have hd : DirectedOn SpecLE (range fin) := by
    classical
    rintro _ ⟨F, rfl⟩ _ ⟨G, rfl⟩
    exact ⟨fin (F ∪ G), mem_range_self _, fin_le.mpr (by simp [support]),
      fin_le.mpr (by simp [support])⟩
  have hz : IsSpecLUB (range fin) full := by
    constructor
    · rintro _ ⟨F, rfl⟩
      exact fin_le.mpr (subset_univ _)
    intro z h
    have he : z = full := full_of_forall fun t ↦
      fin_le.mp (h (fin {t}) (mem_range_self _)) (by simp)
    rw [he]
    exact specLE_refl _
  obtain ⟨_, ⟨F, rfl⟩, hf⟩ := h.2 (range fin) (range_nonempty _) hd full hz ht
  exact ⟨F, hf⟩

private theorem compact_test {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    (f : K → Space) (hf : Continuous f) : IsOpen (f ⁻¹' (range fin)ᶜ) := by
  classical
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  have htop : f x = full ∨ ∃ r, f x = miss r := by
    cases he : f x with
    | fin F => exact (hx ⟨F, he.symm⟩).elim
    | full => exact .inl rfl
    | miss r => exact .inr ⟨r, rfl⟩
  rcases htop with htop | ⟨r, hr⟩
  · by_contra hn
    obtain ⟨A, ha, hc, hs⟩ : ∃ A : ℕ → Set K, (∀ n, A n ∈ 𝓝 x) ∧
        (∀ n, IsClosed (A n)) ∧ ∀ n, A n ⊆ {z | (n : ℝ) ∈ support (f z)} := by
      choose A ha hc hs using fun n : ℕ ↦ exists_mem_nhds_isClosed_subset
        (((coordinate n).preimage hf).mem_nhds (show (n : ℝ) ∈ support (f x) by
          rw [htop]; trivial))
      exact ⟨A, ha, hc, hs⟩
    have aux (n : ℕ) : ∃ z ∈ ⋂ i ∈ Iic n, A i, f z ∈ range fin := by
      by_contra! h
      exact hn (mem_of_superset ((biInter_mem (finite_Iic n)).mpr fun i _ ↦ ha i) h)
    choose z hz he using aux
    obtain ⟨y, hy⟩ := exists_clusterPt_of_compactSpace (map z atTop)
    have hcl : MapClusterPt y atTop z := hy
    have hall (n : ℕ) : (n : ℝ) ∈ support (f y) := by
      apply hs n
      apply (hc n).mem_of_mapClusterPt hcl
      filter_upwards [eventually_ge_atTop n] with i hi
      exact mem_iInter₂.mp (hz i) n hi
    cases hfy : f y with
    | fin F =>
      have hsub : range (Nat.cast : ℕ → ℝ) ⊆ (F : Set ℝ) := by
        rintro _ ⟨n, rfl⟩
        have hh := hall n
        rw [hfy] at hh
        exact hh
      exact (infinite_range_of_injective Nat.cast_injective) (F.finite_toSet.subset hsub)
    | miss a =>
      obtain ⟨n, hm⟩ := (mapClusterPt_iff_frequently.mp hcl _
        (((open_miss a).preimage hf).mem_nhds hfy)).exists
      obtain ⟨F, he'⟩ := he n
      exact Space.noConfusion (he'.trans (show f (z n) = miss a from hm))
    | full =>
      have hc : (⋃ n, support (f (z n))).Countable := by
        apply countable_iUnion
        intro n
        obtain ⟨F, he'⟩ := he n
        rw [← he']
        exact F.countable_toSet
      apply not_countable_univ (hc.mono ?_)
      intro r _
      obtain ⟨n, hm⟩ := (mapClusterPt_iff_frequently.mp hcl _
        (((coordinate r).preimage hf).mem_nhds
          (show r ∈ support (f y) by rw [hfy]; trivial))).exists
      exact mem_iUnion.mpr ⟨n, hm⟩
  apply mem_of_superset (((open_miss r).preimage hf).mem_nhds hr)
  rintro z hz ⟨F, he⟩
  exact Space.noConfusion (he.trans (show f z = miss r from hz))

/-- The set of maximal points passes all compact Hausdorff openness tests without being open. -/
theorem not_k2 : ¬CompactlyGeneratedSpace Space := by
  intro _
  have ho := CompactlyGeneratedSpace.isOpen' (s := (range fin)ᶜ)
    (fun _ _ _ _ f hf ↦ compact_test f hf)
  obtain ⟨F, hn⟩ := (op.mp ho).2 (by simp)
  exact hn (mem_range_self _)

end TopologyByExample.FiniteSupportScott

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.JiaDcpo
section _Consolidated_004

/-!
# Jia's countable well-filtered non-sober dcpo

We use the description of Xiaodong Jia's example in Jean Goubault-Larrecq's
*X. Jia’s well-filtered, non-sober dcpo*. For well-filteredness we only need to
bound the blocks meeting a compact saturated set. Minimal closed transversals
of filtered families are then bounded irreducible closed sets and hence have
generic points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- Countably many blocks of columns, each of order type ω + 1. -/
inductive JiaDcpo
  | fin (i j k : ℕ)
  | top (i j : ℕ)

namespace JiaDcpo

private def code : JiaDcpo → ℕ × ℕ × Option ℕ
  | fin i j k => (i, j, some k)
  | top i j => (i, j, none)

instance : Countable JiaDcpo :=
  Function.Injective.countable (f := code) (by
    intro x y
    cases x <;> cases y <;> simp [code])

instance : Nonempty JiaDcpo := ⟨top 0 0⟩
instance : Nontrivial JiaDcpo := ⟨top 0 0, top 0 1, by simp⟩

/-- The block number. -/
def block : JiaDcpo → ℕ
  | fin i _ _ | top i _ => i

/-- The column number within the block. -/
def column : JiaDcpo → ℕ
  | fin _ j _ | top _ j => j

/-- Vertical order with extra comparisons to the next block. -/
def below : JiaDcpo → JiaDcpo → Prop
  | fin i j k, fin a b c => i = a ∧ j = b ∧ k ≤ c
  | fin i j k, top a b => i = a ∧ j = b ∨ i + 1 = a ∧ k ≤ b
  | top _ _, fin _ _ _ => False
  | top i j, top a b => i = a ∧ j = b

instance : PartialOrder JiaDcpo where
  le := below
  le_refl x := by cases x <;> simp [below]
  le_trans x y z := by cases x <;> cases y <;> cases z <;> simp only [below] <;> grind
  le_antisymm x y := by cases x <;> cases y <;> simp only [below] <;> grind

@[simp] theorem fin_le_fin {i j k a b c : ℕ} :
    fin i j k ≤ fin a b c ↔ i = a ∧ j = b ∧ k ≤ c := Iff.rfl

@[simp] theorem fin_le_top {i j k a b : ℕ} :
    fin i j k ≤ top a b ↔ i = a ∧ j = b ∨ i + 1 = a ∧ k ≤ b := Iff.rfl

@[simp] theorem top_le_top {i j a b : ℕ} :
    top i j ≤ top a b ↔ i = a ∧ j = b := Iff.rfl

@[simp] theorem not_top_le_fin {i j a b c : ℕ} : ¬top i j ≤ fin a b c := id

private theorem le_top_self (x : JiaDcpo) : x ≤ top x.block x.column := by
  cases x <;> simp [block, column]

private theorem block_mono {x y : JiaDcpo} (h : x ≤ y) :
    x.block ≤ y.block ∧ y.block ≤ x.block + 1 := by
  cases x <;> cases y <;> simp [block] at * <;> omega

instance : TopologicalSpace JiaDcpo where
  IsOpen U := IsUpperSet U ∧ ∀ i j, top i j ∈ U → ∃ k, fin i j k ∈ U
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, fun _ _ _ ↦ ⟨0, trivial⟩⟩
  isOpen_inter A B ha hb := by
    refine ⟨ha.1.inter hb.1, fun i j h ↦ ?_⟩
    obtain ⟨k, hk⟩ := ha.2 i j h.1
    obtain ⟨l, hl⟩ := hb.2 i j h.2
    exact ⟨max k l, ha.1 (by simp) hk, hb.1 (by simp) hl⟩
  isOpen_sUnion S h := by
    constructor
    · rintro x y hxy ⟨W, hw, hx⟩
      exact ⟨W, hw, (h W hw).1 hxy hx⟩
    · rintro i j ⟨W, hw, ht⟩
      obtain ⟨k, hk⟩ := (h W hw).2 i j ht
      exact ⟨k, W, hw, hk⟩

private theorem isOpen_not_le (y : JiaDcpo) : IsOpen {x | ¬x ≤ y} := by
  refine ⟨fun _ _ hxy hn h ↦ hn (hxy.trans h), fun i j ht ↦ ?_⟩
  cases y with
  | fin a b c => exact ⟨c + 1, by simp⟩
  | top a b =>
    refine ⟨b + 1, ?_⟩
    simpa using ht

/-- Specialisation recovers the indicated order. -/
theorem spec_iff {x y : JiaDcpo} : SpecLE x y ↔ x ≤ y := by
  rw [specLE_iff_forall_isOpen]
  exact ⟨fun h ↦ by_contra fun hn ↦ h _ (isOpen_not_le y) hn le_rfl,
    fun h _ ho hx ↦ ho.1 h hx⟩

instance : T0Space JiaDcpo := by
  apply (t0Space_iff_or_notMem_closure _).mpr
  intro x y hne
  exact or_iff_not_imp_left.mpr fun h hy ↦
    hne (le_antisymm (spec_iff.mp (not_not.mp h)) (spec_iff.mp hy))

private theorem column_lub (i j : ℕ) :
    IsSpecLUB (range (fin i j)) (top i j) := by
  constructor
  · rintro _ ⟨k, rfl⟩
    simp [spec_iff]
  · intro y hy
    cases y with
    | fin a b c =>
      have h := spec_iff.mp (hy _ (mem_range_self (c + 1)))
      simp at h
    | top a b =>
      have h := spec_iff.mp (hy _ (mem_range_self (b + 1)))
      simpa [spec_iff] using h

private theorem directed_hits {U D : Set JiaDcpo} (ho : IsOpen U) (hne : D.Nonempty)
    (hd : DirectedOn SpecLE D) {x : JiaDcpo} (hs : IsSpecLUB D x) (hx : x ∈ U) :
    (D ∩ U).Nonempty := by
  by_cases htop : ∃ i j, top i j ∈ D
  · obtain ⟨i, j, hij⟩ := htop
    have hmax : ∀ z ∈ D, SpecLE z (top i j) := by
      intro z hz
      obtain ⟨y, _, hy, hzy⟩ := hd _ hij z hz
      have he : y = top i j := by cases y <;> simp [spec_iff] at hy ⊢; grind
      exact he ▸ hzy
    exact ⟨_, hij, ho.1 (spec_iff.mp (hs.2 _ hmax)) hx⟩
  push Not at htop
  obtain ⟨y, hy⟩ := hne
  cases y with
  | top i j => exact (htop i j hy).elim
  | fin i j k =>
    have hfinite (z : JiaDcpo) (hz : z ∈ D) : ∃ l, z = fin i j l := by
      obtain ⟨w, hw, hw₁, hw₂⟩ := hd _ hy z hz
      cases w with
      | top a b => exact (htop a b hw).elim
      | fin a b c =>
        cases z <;> simp [spec_iff] at hw₁ hw₂ ⊢; grind
    have hcol := hs.2 (top i j) (by
      intro z hz
      obtain ⟨l, rfl⟩ := hfinite z hz
      simp [spec_iff])
    obtain ⟨l, hl⟩ := ho.2 i j (ho.1 (spec_iff.mp hcol) hx)
    by_contra h
    let S := {n : ℕ | fin i j n ∈ D}
    have hb : BddAbove S := by
      refine ⟨l, fun n hn ↦ ?_⟩
      exact le_of_not_ge fun he ↦ h ⟨fin i j n, hn, ho.1 (by simpa using he) hl⟩
    have hm : fin i j (sSup S) ∈ D := Nat.sSup_mem (s := S) ⟨k, hy⟩ hb
    have hmax := hs.2 _ (show ∀ z ∈ D, SpecLE z (fin i j (sSup S)) by
      intro z hz
      obtain ⟨n, rfl⟩ := hfinite z hz
      simpa [spec_iff] using le_csSup hb (show n ∈ S from hz))
    exact h ⟨_, hm, ho.1 (spec_iff.mp hmax) hx⟩

instance : ScottTopologySpace JiaDcpo where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro ho
      exact ⟨IsOpen.isSaturated ho, fun _ hn hd _ hs hx ↦ directed_hits ho hn hd hs hx⟩
    intro h
    refine ⟨fun _ _ hxy hx ↦ isSaturated_iff_forall_specLE.mp h.1 _ hx _ (spec_iff.mpr hxy),
      fun i j ht ↦ ?_⟩
    have hd : DirectedOn SpecLE (range (fin i j)) := by
      rintro _ ⟨n, rfl⟩ _ ⟨m, rfl⟩
      exact ⟨_, mem_range_self (max n m), by simp [spec_iff], by simp [spec_iff]⟩
    obtain ⟨_, ⟨k, rfl⟩, hk⟩ := h.2 _ (range_nonempty _) hd _ (column_lub i j) ht
    exact ⟨k, hk⟩

private theorem isOpen_avoid (f : ℕ → ℕ) (n : ℕ) :
    IsOpen {x | ∀ a ≥ n, ¬ x ≤ top a (f a)} := by
  refine ⟨fun _ _ hxy hx a ha h ↦ hx a ha (hxy.trans h), fun i j ht ↦ ?_⟩
  refine ⟨f (i + 1) + 1, fun a ha h ↦ ?_⟩
  rcases fin_le_top.mp h with he | ⟨rfl, hbad⟩
  · exact ht a ha (top_le_top.mpr he)
  · omega

/-- Every compact set meets only finitely many blocks. -/
theorem bounded_blocks {K : Set JiaDcpo} (hk : IsCompact K) : BddAbove (block '' K) := by
  classical
  have hp (i : ℕ) : ∃ j, i ∈ block '' K → ∃ x ∈ K, x ≤ top i j := by
    by_cases h : i ∈ block '' K
    · obtain ⟨x, hx, rfl⟩ := h
      exact ⟨x.column, fun _ ↦ ⟨x, hx, le_top_self x⟩⟩
    · exact ⟨0, fun hi ↦ (h hi).elim⟩
  choose f hf using hp
  let U := fun n ↦ {x | ∀ a ≥ n, ¬ x ≤ top a (f a)}
  have hcov : K ⊆ ⋃ n, U n := by
    intro x _
    refine mem_iUnion.mpr ⟨x.block + 2, fun a ha h ↦ ?_⟩
    have hh : a ≤ x.block + 1 := (block_mono h).2
    omega
  have hdir : Directed (· ⊆ ·) U := fun i j ↦
    ⟨max i j, fun _ h a ha ↦ h a ((le_max_left i j).trans ha),
      fun _ h a ha ↦ h a ((le_max_right i j).trans ha)⟩
  obtain ⟨n, hn⟩ := hk.elim_directed_cover U (isOpen_avoid f) hcov hdir
  refine ⟨n, fun i hi ↦ ?_⟩
  obtain ⟨x, hx, hle⟩ := hf i hi
  exact le_of_not_ge fun h ↦ hn hx i h hle

/-- The whole dcpo has unbounded block numbers. -/
theorem not_compactSpace : ¬CompactSpace JiaDcpo := by
  intro h
  obtain ⟨n, hn⟩ := bounded_blocks (isCompact_univ (X := JiaDcpo))
  exact Nat.not_succ_le_self n (hn (mem_image_of_mem block (mem_univ (top (n + 1) 0))))

private theorem block_open (i j : ℕ) :
    IsOpen {x : JiaDcpo | i < x.block ∨ i = x.block ∧ j = x.column} := by
  constructor
  · intro x y hxy hx
    cases x <;> cases y <;> simp [block, column] at * <;> grind
  · intro a b ht
    exact ⟨0, ht⟩

private theorem generic_of_bounded {A : Set JiaDcpo} (hir : IsIrreducible A)
    (hc : IsClosed A) (hb : BddAbove (block '' A)) : ∃ x, IsGenericPoint x A := by
  let i := sSup (block '' A)
  obtain ⟨y, hy, hby⟩ := Nat.sSup_mem (hir.nonempty.image block) hb
  let j := y.column
  let W := {x : JiaDcpo | i < x.block ∨ i = x.block ∧ j = x.column}
  have hyw : y ∈ W := Or.inr ⟨hby.symm, rfl⟩
  have hw (x : JiaDcpo) (hx : x ∈ A ∩ W) : x.block = i ∧ x.column = j := by
    have hle : x.block ≤ i := le_csSup hb (mem_image_of_mem block hx.1)
    exact ⟨((hx.2.resolve_left hle.not_gt).1).symm, ((hx.2.resolve_left hle.not_gt).2).symm⟩
  have hm : ∃ p ∈ A, ∀ x ∈ A ∩ W, x ≤ p := by
    by_cases ht : top i j ∈ A
    · refine ⟨top i j, ht, fun x hx ↦ ?_⟩
      simpa only [(hw x hx).1, (hw x hx).2] using le_top_self x
    have hfin (x : JiaDcpo) (hx : x ∈ A ∩ W) : ∃ k, x = fin i j k := by
      obtain ⟨ha, hb⟩ := hw x hx
      cases x <;> simp [block, column] at ha hb ⊢ <;> grind
    obtain ⟨l, hl⟩ := hc.isOpen_compl.2 i j ht
    let S := {n : ℕ | fin i j n ∈ A}
    have hb' : BddAbove S := by
      refine ⟨l, fun n hn ↦ ?_⟩
      exact le_of_not_ge fun he ↦ hc.isOpen_compl.1
        (show fin i j l ≤ fin i j n by simpa using he) hl hn
    have hne : S.Nonempty := by
      obtain ⟨k, hk⟩ := hfin y ⟨hy, hyw⟩
      exact ⟨k, show fin i j k ∈ A from hk ▸ hy⟩
    refine ⟨fin i j (sSup S), Nat.sSup_mem hne hb', fun x hx ↦ ?_⟩
    obtain ⟨k, rfl⟩ := hfin x hx
    exact fin_le_fin.mpr ⟨rfl, rfl, le_csSup hb' hx.1⟩
  obtain ⟨p, hp, hmax⟩ := hm
  refine ⟨p, subset_antisymm (closure_minimal (singleton_subset_iff.mpr hp) hc) ?_⟩
  intro x hx
  apply mem_closure_iff.mpr
  intro U hu hxu
  obtain ⟨z, hz, hzw, hzu⟩ := hir.isPreirreducible W U (block_open i j) hu
    ⟨y, hy, hyw⟩ ⟨x, hx, hxu⟩
  exact ⟨p, hu.1 (hmax z ⟨hz, hzw⟩) hzu, rfl⟩

/-- A minimal closed transversal is bounded in block number and hence has a generic point. -/
theorem wellFilteredSpace : WellFilteredSpace JiaDcpo := by
  apply wellFiltered_of_generic
  rintro A ⟨𝒦, ⟨K, hK⟩, hd, hk, hm⟩ hir hc
  apply generic_of_bounded hir hc
  obtain ⟨n, hn⟩ := bounded_blocks (hk K hK).1
  let F := {x : JiaDcpo | x.block ≤ n}
  have hF : IsClosed F := by
    apply isOpen_compl_iff.mp
    exact ⟨fun _ _ hx h h' ↦ h ((block_mono hx).1.trans h'), fun _ _ ht ↦ ⟨0, ht⟩⟩
  have hmeet : ∀ L ∈ 𝒦, (L ∩ (A ∩ F)).Nonempty := by
    intro L hL
    obtain ⟨M, hM, hmk, hml⟩ := hd K hK L hL
    obtain ⟨z, hz, hza⟩ := hm.prop.2 M hM
    exact ⟨z, hml hz, hza, hn (mem_image_of_mem block (hmk hz))⟩
  have ha : A ⊆ F := (hm.2 ⟨hc.inter hF, hmeet⟩ inter_subset_left).trans inter_subset_right
  exact ⟨n, by rintro _ ⟨x, hx, rfl⟩; exact ha hx⟩

private theorem hits_later {U : Set JiaDcpo} (ho : IsOpen U) {x : JiaDcpo} (hx : x ∈ U)
    {n : ℕ} (hn : x.block < n) : ∃ k, ∀ j ≥ k, top n j ∈ U := by
  have step (i j : ℕ) (ht : top i j ∈ U) : ∃ k, ∀ l ≥ k, top (i + 1) l ∈ U := by
    obtain ⟨k, hk⟩ := ho.2 i j ht
    exact ⟨k, fun l hl ↦ ho.1 (fin_le_top.mpr (Or.inr ⟨rfl, hl⟩)) hk⟩
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases he : x.block = n
    · subst n
      exact step _ _ (ho.1 (le_top_self x) hx)
    obtain ⟨k, hk⟩ := ih (by omega)
    exact step n k (hk k le_rfl)

instance : PreirreducibleSpace JiaDcpo where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
    let n := max x.block y.block + 1
    obtain ⟨k, hk⟩ := hits_later hu hx (n := n) (by dsimp [n]; omega)
    obtain ⟨l, hl⟩ := hits_later hv hy (n := n) (by dsimp [n]; omega)
    exact ⟨top n (max k l), trivial, hk _ (le_max_left _ _), hl _ (le_max_right _ _)⟩

/-- The irreducible whole space has no greatest element. -/
theorem not_soberSpace : ¬SoberSpace JiaDcpo := by
  intro h
  have hi : IsIrreducible (univ : Set JiaDcpo) :=
    ⟨univ_nonempty, PreirreducibleSpace.isPreirreducible_univ⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hi isClosed_univ
  have hle : top (x.block + 1) 0 ≤ x :=
    spec_iff.mp (specLE_iff_specializes.mpr (hx.specializes trivial))
  exact Nat.not_succ_le_self _ (block_mono hle).1

/-- The open tails of blocks are dense and have empty intersection. -/
theorem not_baireSpace : ¬BaireSpace JiaDcpo := by
  intro h
  let U := fun n ↦ {x : JiaDcpo | n < x.block}
  have ho (n : ℕ) : IsOpen (U n) :=
    ⟨fun _ _ hxy hx ↦ lt_of_lt_of_le hx (block_mono hxy).1, fun _ _ ht ↦ ⟨0, ht⟩⟩
  have hd (n : ℕ) : Dense (U n) := by
    apply dense_iff_inter_open.mpr
    rintro W hw ⟨x, hx⟩
    let m := max n x.block + 1
    obtain ⟨k, hk⟩ := hits_later hw hx (n := m) (by dsimp [m]; omega)
    exact ⟨top m k, hk k le_rfl, show n < m by dsimp [m]; omega⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  exact (lt_irrefl x.block) (mem_iInter.mp hx x.block)

/-- The intersection of two principal upper sets can be a discrete infinite top row. -/
theorem not_coherentSpace : ¬CoherentSpace JiaDcpo := by
  intro h
  let A := fun j : ℕ ↦ saturation ({fin 0 j 0} : Set JiaDcpo)
  have hc : IsCompact (A 0 ∩ A 1) :=
    h.isCompact_inter _ _ (isCompact_saturation_singleton _) (isSaturated_saturation _)
      (isCompact_saturation_singleton _) (isSaturated_saturation _)
  have he : A 0 ∩ A 1 = range (top 1) := by
    ext x
    cases x <;> simp [A, saturation_singleton_eq, spec_iff] <;> grind
  rw [he] at hc
  let W := fun j ↦ {x : JiaDcpo | 1 < x.block ∨ 1 = x.block ∧ j = x.column}
  have hcov : range (top 1) ⊆ ⋃ j, W j := by
    rintro _ ⟨j, rfl⟩
    exact mem_iUnion.mpr ⟨j, Or.inr ⟨rfl, rfl⟩⟩
  obtain ⟨I, hi⟩ := hc.elim_finite_subcover W (block_open 1) hcov
  obtain ⟨j, hj⟩ := I.finite_toSet.exists_notMem
  obtain ⟨k, hk, hkj⟩ := mem_iUnion₂.mp (hi (mem_range_self j))
  have heq : k = j := by simpa [W, block, column] using hkj
  exact hj (heq ▸ hk)

end JiaDcpo

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.KhalimskyOmegaOne
section _Consolidated_005

/-!
# The Khalimsky topology on `ω₁ + 1`

We equip `ω₁ + 1 = WithTop OmegaOne` with a Khalimsky-type topology
`TopologyByExample.KhalimskyOmegaOne`:

* Every odd countable ordinal `α` (`OmegaOne.toOrd α % 2 = 1`) is isolated (`{ofOrd α}` is open).
* Every even successor ordinal `α = Order.succ β` requires both its immediate neighbours
  `ofOrd β` and `ofOrd (Order.succ α)` in every open set containing `ofOrd α`.
* Every nonzero limit ordinal `α` (which is even) requires `ofOrd (Order.succ α)` together with an
  open order interval `(β, α)` for some `β < α` in every open set containing `ofOrd α`.
* The bottom ordinal `⊥` requires `ofOrd (Order.succ ⊥)` in every open set containing `ofOrd ⊥`.
* The top point `top` requires a tail `{ofOrd γ | β < γ}` for some `β : OmegaOne` in every open
  set containing `top`.

This space is T₀, not T₁, not normal, countably compact (hence countably metacompact), connected,
locally connected, scattered, strongly connected, not path connected, not biconnected, and not
totally path disconnected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Order unitInterval
open scoped Ordinal

namespace TopologyByExample

/-- The Khalimsky topology on `ω₁ + 1`: a structure wrapping `WithTop OmegaOne` so that the usual
order topology on `WithTop OmegaOne` does not interfere. -/
@[ext]
structure KhalimskyOmegaOne : Type where
  /-- The underlying element of `ω₁ + 1`. -/
  toVal : WithTop OmegaOne

namespace KhalimskyOmegaOne

/-- Embed a countable ordinal into `KhalimskyOmegaOne`. -/
def ofOrd (α : OmegaOne) : KhalimskyOmegaOne :=
  ⟨(α : WithTop OmegaOne)⟩

/-- The top point `ω₁` of `KhalimskyOmegaOne`. -/
def top : KhalimskyOmegaOne :=
  ⟨⊤⟩

theorem ofOrd_injective : Function.Injective ofOrd := fun _ _ h ↦
  WithTop.coe_injective (congrArg KhalimskyOmegaOne.toVal h)

theorem ofOrd_ne_top (α : OmegaOne) : ofOrd α ≠ top := fun h ↦
  WithTop.coe_ne_top (congrArg KhalimskyOmegaOne.toVal h)

/-! ### Parity on countable ordinals -/

/-- A countable ordinal is odd if its ordinal remainder modulo `2` is `1`. -/
def isOdd (α : OmegaOne) : Prop :=
  OmegaOne.toOrd α % 2 = 1

private theorem toOrd_bot : OmegaOne.toOrd (⊥ : OmegaOne) = 0 := by
  change OmegaOne.toOrd (OmegaOne.mk ⟨0, Ordinal.omega_pos 1⟩) = 0
  exact OmegaOne.toOrd_mk _

theorem not_isOdd_bot : ¬isOdd (⊥ : OmegaOne) := by
  rw [isOdd, toOrd_bot, Ordinal.zero_mod]
  exact zero_ne_one

theorem isOdd_succ_iff (α : OmegaOne) : isOdd (Order.succ α) ↔ ¬isOdd α := by
  rw [isOdd, isOdd, OmegaOne.toOrd_succ, Ordinal.add_one_mod_two]
  rcases Ordinal.mod_two_eq_zero_or_one (OmegaOne.toOrd α) with h | h
  · rw [h, zero_add]
    have h12 : (1 : Ordinal) < 2 := by
      rw [← one_add_one_eq_two]
      exact lt_add_of_pos_right (1 : Ordinal) zero_lt_one
    rw [Ordinal.mod_eq_of_lt h12]
    simp
  · rw [h, one_add_one_eq_two, Ordinal.mod_self]
    simp

theorem not_isOdd_of_isSuccLimit {α : OmegaOne} (hα : Order.IsSuccLimit α) : ¬isOdd α := by
  intro hodd
  have hdiv : 2 * (OmegaOne.toOrd α / 2) + 1 = OmegaOne.toOrd α := by
    rw [← hodd]
    exact Ordinal.div_add_mod (OmegaOne.toOrd α) 2
  have hlt : 2 * (OmegaOne.toOrd α / 2) < OmegaOne.toOrd α :=
    (lt_add_of_pos_right (2 * (OmegaOne.toOrd α / 2))
      (zero_lt_one : (0 : Ordinal) < 1)).trans_eq hdiv
  let β : OmegaOne := OmegaOne.mk ⟨2 * (OmegaOne.toOrd α / 2),
    hlt.trans (OmegaOne.toOrd_lt_omega_one α)⟩
  have hβα : β < α := by
    rw [← OmegaOne.toOrd_lt_toOrd, OmegaOne.toOrd_mk]
    exact hlt
  have hsucc_eq : Order.succ β = α := by
    apply OmegaOne.toOrd_injective
    rw [OmegaOne.toOrd_succ, OmegaOne.toOrd_mk]
    exact hdiv
  exact (hα.succ_lt hβα).ne hsucc_eq

/-- Every countable ordinal is either `⊥`, a successor, or a limit ordinal. -/
theorem ord_cases (α : OmegaOne) :
    α = ⊥ ∨ (∃ β : OmegaOne, α = Order.succ β) ∨ Order.IsSuccLimit α := by
  by_cases hbot : α = ⊥
  · exact Or.inl hbot
  · by_cases hlim : Order.IsSuccPrelimit α
    · exact Or.inr (Or.inr ⟨not_isMin_of_lt (bot_lt_iff_ne_bot.mpr hbot), hlim⟩)
    · rw [isSuccPrelimit_iff_succ_lt] at hlim
      push Not at hlim
      obtain ⟨β, hβα, hle⟩ := hlim
      exact Or.inr (Or.inl ⟨β, le_antisymm hle (Order.succ_le_of_lt hβα)⟩)

/-- The smallest odd ordinal `≥ α`. -/
def oddAbove (α : OmegaOne) : OmegaOne :=
  open Classical in if isOdd α then α else Order.succ α

theorem le_oddAbove (α : OmegaOne) : α ≤ oddAbove α := by
  classical
  dsimp only [oddAbove]
  split_ifs
  · exact le_rfl
  · exact Order.le_succ α

theorem isOdd_oddAbove (α : OmegaOne) : isOdd (oddAbove α) := by
  classical
  dsimp only [oddAbove]
  split_ifs with h
  · exact h
  · exact (isOdd_succ_iff α).mpr h

/-- The smallest even ordinal `≥ α`. -/
def evenAbove (α : OmegaOne) : OmegaOne :=
  open Classical in if isOdd α then Order.succ α else α

theorem le_evenAbove (α : OmegaOne) : α ≤ evenAbove α := by
  classical
  dsimp only [evenAbove]
  split_ifs
  · exact Order.le_succ α
  · exact le_rfl

theorem not_isOdd_evenAbove (α : OmegaOne) : ¬isOdd (evenAbove α) := by
  classical
  dsimp only [evenAbove]
  split_ifs with h
  · exact fun h' ↦ (isOdd_succ_iff α).mp h' h
  · exact h

/-! ### The Khalimsky topology on `ω₁ + 1` -/

instance instTopologicalSpace : TopologicalSpace KhalimskyOmegaOne where
  IsOpen U :=
    (top ∈ U → ∃ β : OmegaOne, ∀ γ : OmegaOne, β < γ → ofOrd γ ∈ U) ∧
    (∀ α : OmegaOne, ofOrd α ∈ U → ¬isOdd α →
      ofOrd (Order.succ α) ∈ U ∧
      (∀ β : OmegaOne, α = Order.succ β → ofOrd β ∈ U) ∧
      (Order.IsSuccLimit α → ∃ β < α, ∀ γ : OmegaOne, β < γ → γ < α → ofOrd γ ∈ U))
  isOpen_univ :=
    ⟨fun _ ↦ ⟨⊥, fun _ _ ↦ mem_univ _⟩,
     fun α _ _ ↦ ⟨mem_univ _, fun _ _ ↦ mem_univ _,
       fun hα ↦ ⟨⊥, bot_lt_iff_ne_bot.mpr (fun h ↦ hα.not_isMin (h ▸ isMin_bot)),
         fun _ _ _ ↦ mem_univ _⟩⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    refine ⟨fun htop ↦ ?_, fun α hα heven ↦ ?_⟩
    · obtain ⟨β₁, hβ₁⟩ := h₁.1 htop.1
      obtain ⟨β₂, hβ₂⟩ := h₂.1 htop.2
      exact ⟨max β₁ β₂, fun γ hγ ↦
        ⟨hβ₁ γ ((le_max_left _ _).trans_lt hγ), hβ₂ γ ((le_max_right _ _).trans_lt hγ)⟩⟩
    · obtain ⟨hs₁, hp₁, hl₁⟩ := h₁.2 α hα.1 heven
      obtain ⟨hs₂, hp₂, hl₂⟩ := h₂.2 α hα.2 heven
      refine ⟨⟨hs₁, hs₂⟩, fun β hβ ↦ ⟨hp₁ β hβ, hp₂ β hβ⟩, fun hlim ↦ ?_⟩
      obtain ⟨β₁, hβ₁lt, hβ₁⟩ := hl₁ hlim
      obtain ⟨β₂, hβ₂lt, hβ₂⟩ := hl₂ hlim
      exact ⟨max β₁ β₂, max_lt hβ₁lt hβ₂lt, fun γ hγ₁ hγ₂ ↦
        ⟨hβ₁ γ ((le_max_left _ _).trans_lt hγ₁) hγ₂,
         hβ₂ γ ((le_max_right _ _).trans_lt hγ₁) hγ₂⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun ⟨U, hUS, htop⟩ ↦ ?_, fun α ⟨U, hUS, hαU⟩ heven ↦ ?_⟩
    · obtain ⟨β, hβ⟩ := (hS U hUS).1 htop
      exact ⟨β, fun γ hγ ↦ ⟨U, hUS, hβ γ hγ⟩⟩
    · obtain ⟨hs, hp, hl⟩ := (hS U hUS).2 α hαU heven
      refine ⟨⟨U, hUS, hs⟩, fun β hβ ↦ ⟨U, hUS, hp β hβ⟩, fun hlim ↦ ?_⟩
      obtain ⟨β, hβlt, hβ⟩ := hl hlim
      exact ⟨β, hβlt, fun γ hγ₁ hγ₂ ↦ ⟨U, hUS, hβ γ hγ₁ hγ₂⟩⟩

theorem isOpen_iff {U : Set KhalimskyOmegaOne} :
    IsOpen U ↔
      (top ∈ U → ∃ β : OmegaOne, ∀ γ : OmegaOne, β < γ → ofOrd γ ∈ U) ∧
      (∀ α : OmegaOne, ofOrd α ∈ U → ¬isOdd α →
        ofOrd (Order.succ α) ∈ U ∧
        (∀ β : OmegaOne, α = Order.succ β → ofOrd β ∈ U) ∧
        (Order.IsSuccLimit α → ∃ β < α, ∀ γ : OmegaOne, β < γ → γ < α → ofOrd γ ∈ U)) :=
  Iff.rfl

instance : Nonempty KhalimskyOmegaOne := ⟨ofOrd ⊥⟩

instance : Nontrivial KhalimskyOmegaOne := ⟨⟨ofOrd ⊥, top, ofOrd_ne_top ⊥⟩⟩

/-- `KhalimskyOmegaOne` is not a subsingleton. -/
theorem not_subsingleton : ¬Subsingleton KhalimskyOmegaOne :=
  not_subsingleton_iff_nontrivial.mpr inferInstance

/-! ### Basic open and closed sets -/

/-- Every odd countable ordinal is an open singleton. -/
theorem isOpen_singleton_of_isOdd {α : OmegaOne} (hα : isOdd α) :
    IsOpen ({ofOrd α} : Set KhalimskyOmegaOne) := by
  refine ⟨fun h ↦ (ofOrd_ne_top α h.symm).elim, fun γ hγ heven ↦ ?_⟩
  have heq : γ = α := ofOrd_injective hγ
  exact (heven (heq ▸ hα)).elim

/-- The closed initial segment `{ofOrd γ | γ ≤ α}` up to `α`. -/
def seg (α : OmegaOne) : Set KhalimskyOmegaOne :=
  {x | ∃ γ : OmegaOne, γ ≤ α ∧ x = ofOrd γ}

/-- For every odd `α`, `seg α` is open. -/
theorem isOpen_seg_of_isOdd {α : OmegaOne} (hα : isOdd α) : IsOpen (seg α) := by
  refine ⟨fun ⟨γ, _, hEq⟩ ↦ (ofOrd_ne_top γ hEq.symm).elim, fun γ ⟨δ, hδα, hEq⟩ heven ↦ ?_⟩
  have hγδ : γ = δ := ofOrd_injective hEq
  subst hγδ
  have hlt : γ < α := lt_of_le_of_ne hδα fun h ↦ heven (h ▸ hα)
  refine ⟨⟨Order.succ γ, Order.succ_le_of_lt hlt, rfl⟩,
    fun β hβ ↦ ⟨β, (hβ ▸ Order.lt_succ β).le.trans hδα, rfl⟩,
    fun hlim ↦ ⟨⊥, bot_lt_iff_ne_bot.mpr (fun h ↦ hlim.not_isMin (h ▸ isMin_bot)),
      fun η _ hηγ ↦ ⟨η, hηγ.le.trans hδα, rfl⟩⟩⟩

/-- The strict tail `{ofOrd γ | β < γ} ∪ {top}` above `β`. -/
def tail (β : OmegaOne) : Set KhalimskyOmegaOne :=
  {x | x = top ∨ ∃ γ : OmegaOne, β < γ ∧ x = ofOrd γ}

/-- For every even `β`, `tail β` is open. -/
theorem isOpen_tail_of_not_isOdd {β : OmegaOne} (hβ : ¬isOdd β) : IsOpen (tail β) := by
  refine ⟨fun _ ↦ ⟨β, fun γ hγ ↦ Or.inr ⟨γ, hγ, rfl⟩⟩, fun α hα heven ↦ ?_⟩
  rcases hα with htop | ⟨γ, hβγ, hEq⟩
  · exact (ofOrd_ne_top α htop).elim
  · have hαγ : α = γ := ofOrd_injective hEq
    subst hαγ
    refine ⟨Or.inr ⟨Order.succ α, hβγ.trans (Order.lt_succ α), rfl⟩, fun δ hδ ↦ ?_,
      fun _ ↦ ⟨β, hβγ, fun η hβη _ ↦ Or.inr ⟨η, hβη, rfl⟩⟩⟩
    have hβle : β ≤ δ := Order.le_of_lt_succ (hδ ▸ hβγ)
    have hδodd : isOdd δ := by
      have hsucc := (isOdd_succ_iff δ).not_left
      exact not_not.mp (fun hnot ↦ heven (hδ ▸ (isOdd_succ_iff δ).mpr hnot))
    have hβne : β ≠ δ := fun h ↦ hβ (h ▸ hδodd)
    exact Or.inr ⟨δ, lt_of_le_of_ne hβle hβne, rfl⟩

/-- Every even countable ordinal is a closed singleton. -/
theorem isClosed_singleton_of_not_isOdd {α : OmegaOne} (hα : ¬isOdd α) :
    IsClosed ({ofOrd α} : Set KhalimskyOmegaOne) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun _ ↦ ⟨α, fun γ hγ hEq ↦ hγ.ne' (ofOrd_injective hEq)⟩, fun γ hγ heven ↦ ?_⟩
  have hγne : γ ≠ α := fun h ↦ hγ (congrArg ofOrd h)
  refine ⟨fun hEq ↦ hα ((ofOrd_injective hEq) ▸ (isOdd_succ_iff γ).mpr heven),
    fun β hβ hEq ↦ ?_, fun hlim ↦ ?_⟩
  · have hβodd : isOdd β := not_not.mp fun hnot ↦ heven (hβ ▸ (isOdd_succ_iff β).mpr hnot)
    exact hα ((ofOrd_injective hEq) ▸ hβodd)
  · rcases lt_or_gt_of_ne hγne with hlt | hgt
    · exact ⟨⊥, bot_lt_iff_ne_bot.mpr (fun h ↦ hlim.not_isMin (h ▸ isMin_bot)),
        fun η _ hηγ hEq ↦ (hηγ.trans hlt).ne (ofOrd_injective hEq)⟩
    · exact ⟨α, hgt, fun η hαη _ hEq ↦ hαη.ne' (ofOrd_injective hEq)⟩

/-- `{top}` is closed. -/
theorem isClosed_singleton_top : IsClosed ({top} : Set KhalimskyOmegaOne) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun h ↦ (h rfl).elim, fun α _ _ ↦
    ⟨ofOrd_ne_top _, fun β _ ↦ ofOrd_ne_top β,
      fun hlim ↦ ⟨⊥, bot_lt_iff_ne_bot.mpr (fun h ↦ hlim.not_isMin (h ▸ isMin_bot)),
        fun η _ _ ↦ ofOrd_ne_top η⟩⟩⟩

/-! ### Separation axioms and specialization pairs -/

/-- `KhalimskyOmegaOne` is T₀. -/
theorem t0Space : T0Space KhalimskyOmegaOne := by
  refine ⟨fun x y hxy ↦ ?_⟩
  rcases x with ⟨x⟩
  rcases y with ⟨y⟩
  cases x with
  | top =>
    cases y with
    | top => rfl
    | coe α =>
      have hopen := isOpen_tail_of_not_isOdd (not_isOdd_evenAbove α)
      have hmem : ofOrd α ∈ tail (evenAbove α) :=
        (inseparable_iff_forall_isOpen.mp hxy _ hopen).mp (Or.inl rfl)
      rcases hmem with htop | ⟨γ, hlt, hEq⟩
      · exact (ofOrd_ne_top α htop).elim
      · have hαγ : α = γ := ofOrd_injective hEq
        exact ((le_evenAbove α).trans_lt (hαγ ▸ hlt)).false.elim
  | coe α =>
    cases y with
    | top =>
      have hopen := isOpen_tail_of_not_isOdd (not_isOdd_evenAbove α)
      have hmem : ofOrd α ∈ tail (evenAbove α) :=
        (inseparable_iff_forall_isOpen.mp hxy _ hopen).mpr (Or.inl rfl)
      rcases hmem with htop | ⟨γ, hlt, hEq⟩
      · exact (ofOrd_ne_top α htop).elim
      · have hαγ : α = γ := ofOrd_injective hEq
        exact ((le_evenAbove α).trans_lt (hαγ ▸ hlt)).false.elim
    | coe β =>
      by_contra hne
      have hαβ : α ≠ β := fun h ↦ hne (congrArg ofOrd h)
      wlog hlt : α < β generalizing α β
      · exact this β α hxy.symm (Ne.symm hne) hαβ.symm (lt_of_le_of_ne (not_lt.mp hlt) hαβ.symm)
      by_cases hodd : isOdd α
      · have hmem : ofOrd β ∈ ({ofOrd α} : Set KhalimskyOmegaOne) :=
          (inseparable_iff_forall_isOpen.mp hxy _ (isOpen_singleton_of_isOdd hodd)).mp rfl
        exact hlt.ne' (ofOrd_injective hmem)
      · have hmem : ofOrd α ∈ tail α :=
          (inseparable_iff_forall_isOpen.mp hxy _ (isOpen_tail_of_not_isOdd hodd)).mpr
            (Or.inr ⟨β, hlt, rfl⟩)
        rcases hmem with htop | ⟨γ, hαγ, hEq⟩
        · exact (ofOrd_ne_top α htop).elim
        · exact hαγ.ne (ofOrd_injective hEq)

/-- For every even ordinal `α`, `ofOrd (Order.succ α)` specializes to `ofOrd α`. -/
theorem specializes_succ_of_not_isOdd {α : OmegaOne} (hα : ¬isOdd α) :
    ofOrd (Order.succ α) ⤳ ofOrd α := by
  rw [specializes_iff_forall_open]
  intro U hU hmem
  exact (hU.2 α hmem hα).1

/-- For every odd ordinal `α`, `ofOrd α` specializes to `ofOrd (Order.succ α)`. -/
theorem specializes_of_isOdd {α : OmegaOne} (hα : isOdd α) :
    ofOrd α ⤳ ofOrd (Order.succ α) := by
  rw [specializes_iff_forall_open]
  intro U hU hmem
  have heven : ¬isOdd (Order.succ α) := fun h ↦ (isOdd_succ_iff α).mp h hα
  exact (hU.2 (Order.succ α) hmem heven).2.1 α rfl

/-- `KhalimskyOmegaOne` is not T₁: `ofOrd (Order.succ ⊥)` specializes to `ofOrd ⊥`. -/
theorem not_t1Space : ¬T1Space KhalimskyOmegaOne := by
  intro h
  have hspec := specializes_succ_of_not_isOdd not_isOdd_bot
  have heq : ofOrd (Order.succ ⊥) = ofOrd ⊥ := hspec.eq
  exact (Order.lt_succ (⊥ : OmegaOne)).ne' (ofOrd_injective heq)

/-- `KhalimskyOmegaOne` is not normal: `{ofOrd ⊥}` and `{ofOrd (Order.succ (Order.succ ⊥))}` are
disjoint closed sets whose open neighbourhoods all contain `ofOrd (Order.succ ⊥)`. -/
theorem not_normalSpace : ¬NormalSpace KhalimskyOmegaOne := by
  intro h
  let two : OmegaOne := Order.succ (Order.succ ⊥)
  have htwo_even : ¬isOdd two := by
    intro hodd
    have h1 := (isOdd_succ_iff (Order.succ ⊥)).mp hodd
    exact h1 ((isOdd_succ_iff ⊥).mpr not_isOdd_bot)
  have hdisj : Disjoint ({ofOrd ⊥} : Set KhalimskyOmegaOne) {ofOrd two} := by
    rw [disjoint_singleton]
    intro hEq
    exact ((Order.lt_succ (⊥ : OmegaOne)).trans (Order.lt_succ _)).ne (ofOrd_injective hEq)
  obtain ⟨U, V, hU, hV, hsubU, hsubV, hUV⟩ :=
    normal_separation (isClosed_singleton_of_not_isOdd not_isOdd_bot)
      (isClosed_singleton_of_not_isOdd htwo_even) hdisj
  have h1U : ofOrd (Order.succ ⊥) ∈ U := (hU.2 ⊥ (hsubU rfl) not_isOdd_bot).1
  have h1V : ofOrd (Order.succ ⊥) ∈ V := (hV.2 two (hsubV rfl) htwo_even).2.1 (Order.succ ⊥) rfl
  exact hUV.le_bot ⟨h1U, h1V⟩

/-- `KhalimskyOmegaOne` is not biconnected, having two disjoint specialization pairs. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace KhalimskyOmegaOne := by
  let a0 : OmegaOne := ⊥
  let a1 : OmegaOne := Order.succ a0
  let a2 : OmegaOne := Order.succ a1
  let a3 : OmegaOne := Order.succ a2
  have h01 : a0 < a1 := Order.lt_succ a0
  have h12 : a1 < a2 := Order.lt_succ a1
  have h23 : a2 < a3 := Order.lt_succ a2
  have ha2_even : ¬isOdd a2 := fun h ↦
    (isOdd_succ_iff a1).mp h ((isOdd_succ_iff a0).mpr not_isOdd_bot)
  apply not_biconnected_of_specialization_pairs
    (specializes_succ_of_not_isOdd not_isOdd_bot)
    (specializes_succ_of_not_isOdd ha2_even)
  simp [ofOrd_injective.eq_iff, a0, a1, a2, a3, h01.ne', h12.ne, h23.ne',
    (h01.trans h12).ne, (h12.trans h23).ne, (h01.trans (h12.trans h23)).ne]

/-- `KhalimskyOmegaOne` is not totally path disconnected, as `ofOrd (Order.succ ⊥)` specializes
to `ofOrd ⊥`. -/
theorem not_totallyPathDisconnectedSpace : ¬TotallyPathDisconnectedSpace KhalimskyOmegaOne := by
  intro h
  have hjoin : Joined (ofOrd (Order.succ ⊥)) (ofOrd ⊥) :=
    ((specializes_succ_of_not_isOdd not_isOdd_bot).joinedIn (F := univ)
      (mem_univ _) (mem_univ _)).joined
  exact (Order.lt_succ (⊥ : OmegaOne)).ne' (ofOrd_injective (h.eq_of_joined _ _ hjoin))

/-! ### Scatteredness -/

/-- `KhalimskyOmegaOne` is scattered: every nonempty subset has an isolated point. -/
theorem scatteredSpace : ScatteredSpace KhalimskyOmegaOne := by
  rw [scatteredSpace_iff_exists_isolated]
  intro S hS
  by_cases hord : ∃ α : OmegaOne, ofOrd α ∈ S
  · let A : Set OmegaOne := {α | ofOrd α ∈ S}
    let α₀ : OmegaOne := wellFounded_lt.min A hord
    have hα₀S : ofOrd α₀ ∈ S := wellFounded_lt.min_mem A hord
    by_cases hodd : isOdd α₀
    · refine ⟨ofOrd α₀, hα₀S, {ofOrd α₀}, (isOpen_singleton_of_isOdd hodd).mem_nhds rfl, ?_⟩
      rintro x ⟨hx, -⟩
      exact hx
    · by_cases hsuccS : ofOrd (Order.succ α₀) ∈ S
      · have hodd_s : isOdd (Order.succ α₀) := (isOdd_succ_iff α₀).mpr hodd
        refine ⟨ofOrd (Order.succ α₀), hsuccS, {ofOrd (Order.succ α₀)},
          (isOpen_singleton_of_isOdd hodd_s).mem_nhds rfl, ?_⟩
        rintro x ⟨hx, -⟩
        exact hx
      · have hodd_s : isOdd (Order.succ α₀) := (isOdd_succ_iff α₀).mpr hodd
        refine ⟨ofOrd α₀, hα₀S, seg (Order.succ α₀),
          (isOpen_seg_of_isOdd hodd_s).mem_nhds ⟨α₀, Order.le_succ α₀, rfl⟩, ?_⟩
        rintro x ⟨⟨γ, hγle, rfl⟩, hγS⟩
        have hαle : α₀ ≤ γ := not_lt.mp fun hlt ↦ wellFounded_lt.not_lt_min A hγS hlt
        have hne : γ ≠ Order.succ α₀ := fun h ↦ hsuccS (h ▸ hγS)
        have hγle' : γ ≤ α₀ := Order.le_of_lt_succ (lt_of_le_of_ne hγle hne)
        exact mem_singleton_iff.mpr (congrArg ofOrd (le_antisymm hγle' hαle))
  · push Not at hord
    obtain ⟨x, hxS⟩ := hS
    rcases x with ⟨v⟩
    cases v with
    | coe α => exact (hord α hxS).elim
    | top =>
      refine ⟨top, hxS, univ, univ_mem, ?_⟩
      rintro ⟨y⟩ ⟨-, hyS⟩
      cases y with
      | top => rfl
      | coe α => exact (hord α hyS).elim

/-! ### Connectedness, local connectedness, and strong connectedness -/

private theorem isPreconnected_pair_succ (α : OmegaOne) :
    IsPreconnected ({ofOrd α, ofOrd (Order.succ α)} : Set KhalimskyOmegaOne) := by
  by_cases hodd : isOdd α
  · have hcl : ({ofOrd α, ofOrd (Order.succ α)} : Set KhalimskyOmegaOne) ⊆ closure {ofOrd α} := by
      rintro x (rfl | rfl)
      · exact subset_closure rfl
      · exact (specializes_of_isOdd hodd).mem_closure
    exact isPreconnected_singleton.subset_closure (by simp) hcl
  · have hcl : ({ofOrd α, ofOrd (Order.succ α)} : Set KhalimskyOmegaOne) ⊆
        closure {ofOrd (Order.succ α)} := by
      rintro x (rfl | rfl)
      · exact (specializes_succ_of_not_isOdd hodd).mem_closure
      · exact subset_closure rfl
    exact isPreconnected_singleton.subset_closure (by simp) hcl

/-- Every initial segment `seg α` is preconnected. -/
theorem isPreconnected_seg (α : OmegaOne) : IsPreconnected (seg α) := by
  induction α using WellFoundedLT.induction with
  | _ α ih =>
    rcases ord_cases α with rfl | ⟨β, rfl⟩ | hlim
    · have heq : seg (⊥ : OmegaOne) = {ofOrd ⊥} := by
        ext x
        simp only [seg, mem_ofPred_eq, le_bot_iff, mem_singleton_iff]
        exact ⟨fun ⟨γ, hγ, hEq⟩ ↦ hEq.trans (congrArg ofOrd hγ), fun h ↦ ⟨⊥, rfl, h⟩⟩
      rw [heq]
      exact isPreconnected_singleton
    · have heq : seg (Order.succ β) = seg β ∪ {ofOrd β, ofOrd (Order.succ β)} := by
        ext x
        simp only [seg, mem_ofPred_eq, mem_union, mem_insert_iff, mem_singleton_iff]
        constructor
        · rintro ⟨γ, hγ, rfl⟩
          rcases Order.le_succ_iff_eq_or_le.mp hγ with rfl | hle
          · exact Or.inr (Or.inr rfl)
          · exact Or.inl ⟨γ, hle, rfl⟩
        · rintro (⟨γ, hγ, rfl⟩ | rfl | rfl)
          · exact ⟨γ, hγ.trans (Order.le_succ β), rfl⟩
          · exact ⟨β, Order.le_succ β, rfl⟩
          · exact ⟨Order.succ β, le_rfl, rfl⟩
      rw [heq]
      exact (ih β (Order.lt_succ β)).union (ofOrd β) ⟨β, le_rfl, rfl⟩ (Or.inl rfl)
        (isPreconnected_pair_succ β)
    · let below : Set KhalimskyOmegaOne := ⋃ β : {β : OmegaOne // β < α}, seg β.val
      have hbelow_pc : IsPreconnected below :=
        isPreconnected_iUnion ⟨ofOrd ⊥, mem_iInter.mpr fun β ↦ ⟨⊥, bot_le, rfl⟩⟩
          (fun β ↦ ih β.val β.property)
      have hα_cl : ofOrd α ∈ closure below := by
        rw [mem_closure_iff]
        intro U hU hαU
        obtain ⟨β, hβα, hsub⟩ := (hU.2 α hαU (not_isOdd_of_isSuccLimit hlim)).2.2 hlim
        have hsβ : Order.succ β < α := hlim.succ_lt hβα
        refine ⟨ofOrd (Order.succ β), hsub _ (Order.lt_succ β) hsβ,
          mem_iUnion.mpr ⟨⟨Order.succ β, hsβ⟩, Order.succ β, le_rfl, rfl⟩⟩
      have hsub1 : below ⊆ seg α := by
        rintro x hx
        obtain ⟨⟨β, hβα⟩, γ, hγβ, rfl⟩ := mem_iUnion.mp hx
        exact ⟨γ, hγβ.trans hβα.le, rfl⟩
      have hsub2 : seg α ⊆ closure below := by
        rintro x ⟨γ, hγα, rfl⟩
        rcases eq_or_lt_of_le hγα with rfl | hlt
        · exact hα_cl
        · exact subset_closure (mem_iUnion.mpr ⟨⟨γ, hlt⟩, γ, le_rfl, rfl⟩)
      exact hbelow_pc.subset_closure hsub1 hsub2

/-- The half-open interval `{ofOrd γ | β < γ ∧ γ ≤ α}`. -/
def ordIoc (β α : OmegaOne) : Set KhalimskyOmegaOne :=
  {x | ∃ γ : OmegaOne, β < γ ∧ γ ≤ α ∧ x = ofOrd γ}

/-- Every nonempty half-open interval `ordIoc β α` (`β < α`) is preconnected. -/
theorem isPreconnected_ordIoc {β α : OmegaOne} (hβα : β < α) :
    IsPreconnected (ordIoc β α) := by
  induction α using WellFoundedLT.induction with
  | _ α ih =>
    rcases ord_cases α with rfl | ⟨δ, rfl⟩ | hlim
    · exact (not_lt_bot hβα).elim
    · rcases eq_or_lt_of_le (Order.le_of_lt_succ hβα) with rfl | hβδ
      · have heq : ordIoc β (Order.succ β) = {ofOrd (Order.succ β)} := by
          ext x
          simp only [ordIoc, mem_ofPred_eq, mem_singleton_iff]
          constructor
          · rintro ⟨γ, h1, h2, rfl⟩
            exact congrArg ofOrd (le_antisymm h2 (Order.succ_le_of_lt h1))
          · rintro rfl
            exact ⟨Order.succ β, Order.lt_succ β, le_rfl, rfl⟩
        rw [heq]
        exact isPreconnected_singleton
      · have heq : ordIoc β (Order.succ δ) = ordIoc β δ ∪ {ofOrd δ, ofOrd (Order.succ δ)} := by
          ext x
          simp only [ordIoc, mem_ofPred_eq, mem_union, mem_insert_iff, mem_singleton_iff]
          constructor
          · rintro ⟨γ, h1, h2, rfl⟩
            rcases Order.le_succ_iff_eq_or_le.mp h2 with rfl | hle
            · exact Or.inr (Or.inr rfl)
            · exact Or.inl ⟨γ, h1, hle, rfl⟩
          · rintro (⟨γ, h1, h2, rfl⟩ | rfl | rfl)
            · exact ⟨γ, h1, h2.trans (Order.le_succ δ), rfl⟩
            · exact ⟨δ, hβδ, Order.le_succ δ, rfl⟩
            · exact ⟨Order.succ δ, hβδ.trans (Order.lt_succ δ), le_rfl, rfl⟩
        rw [heq]
        exact (ih δ (Order.lt_succ δ) hβδ).union (ofOrd δ) ⟨δ, hβδ, le_rfl, rfl⟩ (Or.inl rfl)
          (isPreconnected_pair_succ δ)
    · let below : Set KhalimskyOmegaOne :=
        ⋃ δ : {δ : OmegaOne // β < δ ∧ δ < α}, ordIoc β δ.val
      have hbelow_pc : IsPreconnected below :=
        isPreconnected_iUnion
          ⟨ofOrd (Order.succ β), mem_iInter.mpr fun δ ↦
            ⟨Order.succ β, Order.lt_succ β, Order.succ_le_of_lt δ.property.1, rfl⟩⟩
          (fun δ ↦ ih δ.val δ.property.2 δ.property.1)
      have hα_cl : ofOrd α ∈ closure below := by
        rw [mem_closure_iff]
        intro U hU hαU
        obtain ⟨β', hβ'α, hsub⟩ := (hU.2 α hαU (not_isOdd_of_isSuccLimit hlim)).2.2 hlim
        let m : OmegaOne := max β β'
        have hmα : m < α := max_lt hβα hβ'α
        have hsm : Order.succ m < α := hlim.succ_lt hmα
        have hβlt : β < Order.succ m := (le_max_left β β').trans_lt (Order.lt_succ m)
        have hβ'lt : β' < Order.succ m := (le_max_right β β').trans_lt (Order.lt_succ m)
        refine ⟨ofOrd (Order.succ m), hsub _ hβ'lt hsm,
          mem_iUnion.mpr ⟨⟨Order.succ m, hβlt, hsm⟩, Order.succ m, hβlt, le_rfl, rfl⟩⟩
      have hsub1 : below ⊆ ordIoc β α := by
        rintro x hx
        obtain ⟨⟨δ, _, hδα⟩, γ, hβγ, hγδ, rfl⟩ := mem_iUnion.mp hx
        exact ⟨γ, hβγ, hγδ.trans hδα.le, rfl⟩
      have hsub2 : ordIoc β α ⊆ closure below := by
        rintro x ⟨γ, hβγ, hγα, rfl⟩
        rcases eq_or_lt_of_le hγα with rfl | hlt
        · exact hα_cl
        · exact subset_closure (mem_iUnion.mpr ⟨⟨γ, hβγ, hlt⟩, γ, hβγ, le_rfl, rfl⟩)
      exact hbelow_pc.subset_closure hsub1 hsub2

/-- Every tail `tail β` is preconnected. -/
theorem isPreconnected_tail (β : OmegaOne) : IsPreconnected (tail β) := by
  let below : Set KhalimskyOmegaOne := ⋃ α : {α : OmegaOne // β < α}, ordIoc β α.val
  have hbelow_pc : IsPreconnected below :=
    isPreconnected_iUnion
      ⟨ofOrd (Order.succ β), mem_iInter.mpr fun α ↦
        ⟨Order.succ β, Order.lt_succ β, Order.succ_le_of_lt α.property, rfl⟩⟩
      (fun α ↦ isPreconnected_ordIoc α.property)
  have htop_cl : top ∈ closure below := by
    rw [mem_closure_iff]
    intro U hU htopU
    obtain ⟨β', hβ'⟩ := hU.1 htopU
    let γ : OmegaOne := Order.succ (max β β')
    have hβγ : β < γ := (le_max_left β β').trans_lt (Order.lt_succ _)
    have hβ'γ : β' < γ := (le_max_right β β').trans_lt (Order.lt_succ _)
    exact ⟨ofOrd γ, hβ' γ hβ'γ, mem_iUnion.mpr ⟨⟨γ, hβγ⟩, γ, hβγ, le_rfl, rfl⟩⟩
  have hsub1 : below ⊆ tail β := by
    rintro x hx
    obtain ⟨_, γ, hβγ, _, rfl⟩ := mem_iUnion.mp hx
    exact Or.inr ⟨γ, hβγ, rfl⟩
  have hsub2 : tail β ⊆ closure below := by
    rintro x (rfl | ⟨γ, hβγ, rfl⟩)
    · exact htop_cl
    · exact subset_closure (mem_iUnion.mpr ⟨⟨γ, hβγ⟩, γ, hβγ, le_rfl, rfl⟩)
  exact hbelow_pc.subset_closure hsub1 hsub2

/-- `KhalimskyOmegaOne` is connected. -/
theorem preconnectedSpace : PreconnectedSpace KhalimskyOmegaOne := by
  rw [preconnectedSpace_iff_univ]
  let below : Set KhalimskyOmegaOne := ⋃ α : OmegaOne, seg α
  have hbelow_pc : IsPreconnected below :=
    isPreconnected_iUnion ⟨ofOrd ⊥, mem_iInter.mpr fun _ ↦ ⟨⊥, bot_le, rfl⟩⟩ isPreconnected_seg
  have htop_cl : top ∈ closure below := by
    rw [mem_closure_iff]
    intro U hU htopU
    obtain ⟨β, hβ⟩ := hU.1 htopU
    exact ⟨ofOrd (Order.succ β), hβ _ (Order.lt_succ β),
      mem_iUnion.mpr ⟨Order.succ β, Order.succ β, le_rfl, rfl⟩⟩
  have hsub2 : (univ : Set KhalimskyOmegaOne) ⊆ closure below := by
    rintro ⟨v⟩ _
    cases v with
    | top => exact htop_cl
    | coe α => exact subset_closure (mem_iUnion.mpr ⟨α, α, le_rfl, rfl⟩)
  exact hbelow_pc.subset_closure (subset_univ _) hsub2

/-- `KhalimskyOmegaOne` is locally connected: every open neighbourhood of a point contains an open
connected neighbourhood. -/
theorem locallyConnectedSpace : LocallyConnectedSpace KhalimskyOmegaOne := by
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun x U hU ↦ ?_
  obtain ⟨O, hOU, hO, hxO⟩ := mem_nhds_iff.mp hU
  rcases x with ⟨v⟩
  cases v with
  | top =>
    obtain ⟨β, hβ⟩ := hO.1 hxO
    let β' : OmegaOne := evenAbove β
    have hV_open : IsOpen (tail β') := isOpen_tail_of_not_isOdd (not_isOdd_evenAbove β)
    have hV_sub : tail β' ⊆ O := by
      rintro y (rfl | ⟨γ, hγ, rfl⟩)
      · exact hxO
      · exact hβ γ ((le_evenAbove β).trans_lt hγ)
    exact ⟨tail β', hV_open.mem_nhds (Or.inl rfl), isPreconnected_tail β', hV_sub.trans hOU⟩
  | coe α =>
    by_cases hodd : isOdd α
    · exact ⟨{ofOrd α}, (isOpen_singleton_of_isOdd hodd).mem_nhds rfl, isPreconnected_singleton,
        singleton_subset_iff.mpr (hOU hxO)⟩
    · rcases ord_cases α with rfl | ⟨β, rfl⟩ | hlim
      · have h1O : ofOrd (Order.succ ⊥) ∈ O := (hO.2 ⊥ hxO not_isOdd_bot).1
        have hV_open : IsOpen (seg (Order.succ ⊥)) :=
          isOpen_seg_of_isOdd ((isOdd_succ_iff ⊥).mpr not_isOdd_bot)
        have hV_sub : seg (Order.succ ⊥) ⊆ O := by
          rintro y ⟨γ, hγle, rfl⟩
          rcases Order.le_succ_iff_eq_or_le.mp hγle with rfl | hle
          · exact h1O
          · rw [le_bot_iff.mp hle]; exact hxO
        exact ⟨seg (Order.succ ⊥), hV_open.mem_nhds ⟨⊥, Order.le_succ ⊥, rfl⟩,
          isPreconnected_seg (Order.succ ⊥), hV_sub.trans hOU⟩
      · have hβodd : isOdd β := not_not.mp fun hnot ↦ hodd ((isOdd_succ_iff β).mpr hnot)
        have hβO : ofOrd β ∈ O := (hO.2 (Order.succ β) hxO hodd).2.1 β rfl
        have hsO : ofOrd (Order.succ (Order.succ β)) ∈ O := (hO.2 (Order.succ β) hxO hodd).1
        let V : Set KhalimskyOmegaOne :=
          {ofOrd β, ofOrd (Order.succ β), ofOrd (Order.succ (Order.succ β))}
        have hV_open : IsOpen V := by
          refine ⟨fun h ↦ by
            rcases h with h | h | h <;> exact (ofOrd_ne_top _ h.symm).elim,
            fun γ hγ hγeven ↦ ?_⟩
          rcases hγ with h | h | h
          · exact (hγeven ((ofOrd_injective h) ▸ hβodd)).elim
          · have hγeq : γ = Order.succ β := ofOrd_injective h
            subst hγeq
            refine ⟨Or.inr (Or.inr rfl), fun δ hδ ↦ ?_, fun hlim ↦ ?_⟩
            · have hδeq : δ = β := Order.succ_injective hδ.symm
              subst hδeq
              exact Or.inl rfl
            · exact (hlim.succ_lt (Order.lt_succ β)).false.elim
          · have hγeq : γ = Order.succ (Order.succ β) := ofOrd_injective h
            exact (hγeven (hγeq ▸ (isOdd_succ_iff (Order.succ β)).mpr hodd)).elim
        have hV_pc : IsPreconnected V := by
          have hEq : V = {ofOrd β, ofOrd (Order.succ β)} ∪
              {ofOrd (Order.succ β), ofOrd (Order.succ (Order.succ β))} := by
            ext y
            simp only [V, mem_insert_iff, mem_singleton_iff, mem_union]
            tauto
          rw [hEq]
          exact (isPreconnected_pair_succ β).union (ofOrd (Order.succ β)) (Or.inr rfl) (Or.inl rfl)
            (isPreconnected_pair_succ (Order.succ β))
        have hV_sub : V ⊆ O := by
          rintro y (rfl | rfl | rfl)
          · exact hβO
          · exact hxO
          · exact hsO
        exact ⟨V, hV_open.mem_nhds (Or.inr (Or.inl rfl)), hV_pc, hV_sub.trans hOU⟩
      · obtain ⟨β, hβα, hsub⟩ := (hO.2 α hxO hodd).2.2 hlim
        have hsO : ofOrd (Order.succ α) ∈ O := (hO.2 α hxO hodd).1
        let β' : OmegaOne := evenAbove β
        have hβ'α : β' < α := by
          classical
          dsimp only [β', evenAbove]
          split_ifs
          · exact hlim.succ_lt hβα
          · exact hβα
        have hV_eq : ordIoc β' (Order.succ α) = tail β' ∩ seg (Order.succ α) := by
          ext y
          simp only [ordIoc, tail, seg, mem_ofPred_eq, mem_inter_iff]
          constructor
          · rintro ⟨γ, h1, h2, rfl⟩
            exact ⟨Or.inr ⟨γ, h1, rfl⟩, ⟨γ, h2, rfl⟩⟩
          · rintro ⟨rfl | ⟨γ₁, h1, rfl⟩, ⟨γ₂, h2, hEq⟩⟩
            · exact (ofOrd_ne_top γ₂ hEq.symm).elim
            · have heq : γ₁ = γ₂ := ofOrd_injective hEq
              subst heq
              exact ⟨γ₁, h1, h2, rfl⟩
        have hV_open : IsOpen (ordIoc β' (Order.succ α)) := by
          rw [hV_eq]
          exact (isOpen_tail_of_not_isOdd (not_isOdd_evenAbove β)).inter
            (isOpen_seg_of_isOdd ((isOdd_succ_iff α).mpr hodd))
        have hV_sub : ordIoc β' (Order.succ α) ⊆ O := by
          rintro y ⟨γ, h1, h2, rfl⟩
          rcases Order.le_succ_iff_eq_or_le.mp h2 with rfl | hγα
          · exact hsO
          · rcases eq_or_lt_of_le hγα with rfl | hlt
            · exact hxO
            · exact hsub γ ((le_evenAbove β).trans_lt h1) hlt
        exact ⟨ordIoc β' (Order.succ α),
          hV_open.mem_nhds ⟨α, hβ'α, Order.le_succ α, rfl⟩,
          isPreconnected_ordIoc (hβ'α.trans (Order.lt_succ α)),
          hV_sub.trans hOU⟩

/-- `KhalimskyOmegaOne` is strongly connected, being connected, locally connected, and scattered. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace KhalimskyOmegaOne := by
  let _ := preconnectedSpace
  let _ := locallyConnectedSpace
  let _ := scatteredSpace
  exact stronglyConnectedSpace_of_preconnectedSpace_locallyConnectedSpace_scatteredSpace

/-! ### Failure of path connectedness -/

/-- `KhalimskyOmegaOne` is not path connected: no continuous path joins `ofOrd ⊥` to `top`. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace KhalimskyOmegaOne := by
  intro hpc
  obtain ⟨γ⟩ := hpc.joined (ofOrd ⊥) top
  let F : Set unitInterval := γ ⁻¹' {top}
  have hF_closed : IsClosed F := isClosed_singleton_top.preimage γ.continuous
  have hF_comp : IsCompact F := hF_closed.isCompact
  have h1F : (1 : unitInterval) ∈ F := γ.target
  let Fℝ : Set ℝ := Subtype.val '' F
  have hFℝ_closed : IsClosed Fℝ := (hF_comp.image continuous_subtypeVal).isClosed
  have hFℝ_ne : Fℝ.Nonempty := ⟨1, 1, h1F, rfl⟩
  have hFℝ_bdd : BddBelow Fℝ := ⟨0, fun _ ⟨t, _, ht⟩ ↦ ht ▸ t.property.1⟩
  have hinf_mem : sInf Fℝ ∈ Fℝ := hFℝ_closed.csInf_mem hFℝ_ne hFℝ_bdd
  obtain ⟨t₀, ht₀F, ht₀val⟩ := hinf_mem
  have ht₀_pos : (0 : ℝ) < (t₀ : ℝ) := by
    refine lt_of_le_of_ne t₀.property.1 fun h0 ↦ ?_
    have ht₀0 : t₀ = 0 := Subtype.ext h0.symm
    have htop0 : γ 0 = top := ht₀0 ▸ ht₀F
    exact ofOrd_ne_top ⊥ (γ.source.symm.trans htop0)
  have hlt_ne_top : ∀ t : unitInterval, (t : ℝ) < (t₀ : ℝ) → γ t ≠ top := by
    intro t ht hEq
    have hle : (t₀ : ℝ) ≤ (t : ℝ) := ht₀val ▸ csInf_le hFℝ_bdd ⟨t, hEq, rfl⟩
    linarith
  let seq : ℕ → unitInterval := fun n ↦
    ⟨(t₀ : ℝ) * ((n : ℝ) + 1) / ((n : ℝ) + 2), by
      have hpos : (0 : ℝ) < (n : ℝ) + 2 := by positivity
      have hnum_le : (n : ℝ) + 1 ≤ (n : ℝ) + 2 := by linarith
      constructor
      · positivity
      · have hfrac : ((n : ℝ) + 1) / ((n : ℝ) + 2) ≤ 1 :=
          (div_le_one hpos).mpr hnum_le
        calc (t₀ : ℝ) * ((n : ℝ) + 1) / ((n : ℝ) + 2)
            = (t₀ : ℝ) * (((n : ℝ) + 1) / ((n : ℝ) + 2)) := by ring
          _ ≤ (t₀ : ℝ) * 1 := mul_le_mul_of_nonneg_left hfrac t₀.property.1
          _ ≤ 1 := by linarith [t₀.property.2]⟩
  have hseq_lt : ∀ n : ℕ, (seq n : ℝ) < (t₀ : ℝ) := by
    intro n
    have hpos : (0 : ℝ) < (n : ℝ) + 2 := by positivity
    have hfrac : ((n : ℝ) + 1) / ((n : ℝ) + 2) < 1 := (div_lt_one hpos).mpr (by linarith)
    calc (seq n : ℝ) = (t₀ : ℝ) * (((n : ℝ) + 1) / ((n : ℝ) + 2)) := by
          dsimp only [seq]; ring
      _ < (t₀ : ℝ) * 1 := mul_lt_mul_of_pos_left hfrac ht₀_pos
      _ = (t₀ : ℝ) := mul_one _
  have hseq_tend : Tendsto seq atTop (𝓝 t₀) := by
    rw [tendsto_subtype_rng]
    have hdiv : Tendsto (fun n : ℕ ↦ ((n : ℝ) + 1) / ((n : ℝ) + 2)) atTop (𝓝 1) := by
      have hinv : Tendsto (fun n : ℕ ↦ ((n : ℝ) + 2)⁻¹) atTop (𝓝 0) :=
        tendsto_inv_atTop_zero.comp (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
      have hsub : Tendsto (fun n : ℕ ↦ (1 : ℝ) - ((n : ℝ) + 2)⁻¹) atTop (𝓝 (1 - 0)) :=
        tendsto_const_nhds.sub hinv
      rw [sub_zero] at hsub
      refine hsub.congr fun n ↦ ?_
      have hne : (n : ℝ) + 2 ≠ 0 := by positivity
      field_simp [hne]
      ring
    have hmul : Tendsto (fun n : ℕ ↦ (t₀ : ℝ) * (((n : ℝ) + 1) / ((n : ℝ) + 2)))
        atTop (𝓝 ((t₀ : ℝ) * 1)) :=
      tendsto_const_nhds.mul hdiv
    rw [mul_one] at hmul
    exact hmul.congr fun n ↦ by dsimp only [seq]; ring
  have hbdd_n : ∀ n : ℕ, ∃ β : OmegaOne, γ (seq n) ∈ seg β := by
    intro n
    have hcomp : IsCompact (γ '' Icc (0 : unitInterval) (seq n)) :=
      isCompact_Icc.image γ.continuous
    have hcov : γ '' Icc (0 : unitInterval) (seq n) ⊆ ⋃ α : OmegaOne, seg (oddAbove α) := by
      rintro _ ⟨t, ht, rfl⟩
      have hne : γ t ≠ top := hlt_ne_top t (lt_of_le_of_lt ht.2 (hseq_lt n))
      rcases hγ : γ t with ⟨v⟩
      cases v with
      | top => exact (hne hγ).elim
      | coe α => exact mem_iUnion.mpr ⟨α, α, le_oddAbove α, rfl⟩
    obtain ⟨T, hT⟩ := hcomp.elim_finite_subcover (fun α : OmegaOne ↦ seg (oddAbove α))
      (fun α ↦ isOpen_seg_of_isOdd (isOdd_oddAbove α)) hcov
    let β : OmegaOne := T.sup oddAbove
    refine ⟨β, ?_⟩
    have hmem : γ (seq n) ∈ ⋃ α ∈ T, seg (oddAbove α) :=
      hT ⟨seq n, ⟨(seq n).property.1, le_rfl⟩, rfl⟩
    obtain ⟨α, hαT, δ, hδα, hEq⟩ := mem_iUnion₂.mp hmem
    exact ⟨δ, hδα.trans (Finset.le_sup (f := oddAbove) hαT), hEq⟩
  choose β hβ using hbdd_n
  obtain ⟨M, hM⟩ := OmegaOne.bddAbove_of_countable (countable_range β)
  let M' : OmegaOne := evenAbove M
  have htail_open : IsOpen (tail M') := isOpen_tail_of_not_isOdd (not_isOdd_evenAbove M)
  have htop_mem : γ t₀ ∈ tail M' := Or.inl ht₀F
  have hev : ∀ᶠ n in atTop, γ (seq n) ∈ tail M' :=
    ((γ.continuous.tendsto t₀).comp hseq_tend).eventually (htail_open.mem_nhds htop_mem)
  obtain ⟨n, hn⟩ := hev.exists
  obtain ⟨δ, hδle, hδeq⟩ := hβ n
  rw [hδeq] at hn
  rcases hn with htop | ⟨δ', hM'lt, hEq⟩
  · exact ofOrd_ne_top δ htop
  · have hδeq' : δ = δ' := ofOrd_injective hEq
    subst hδeq'
    have hle : δ ≤ M' := hδle.trans ((hM (mem_range_self n)).trans (le_evenAbove M))
    exact (hle.trans_lt hM'lt).false

/-! ### Countable compactness -/

/-- `KhalimskyOmegaOne` is countably compact, hence countably metacompact. -/
theorem countablyCompactSpace : CountablyCompactSpace KhalimskyOmegaOne := by
  rw [← isCountablyCompact_univ_iff, isCountablyCompact_iff_seq_clusterPt]
  intro u _
  by_cases htop : ∃ᶠ n in atTop, u n = top
  · refine ⟨top, mem_univ _, ?_⟩
    rw [mapClusterPt_iff_frequently]
    intro U hU
    exact htop.mono fun n hn ↦ hn.symm ▸ mem_of_mem_nhds hU
  · rw [Filter.not_frequently] at htop
    obtain ⟨N, hN⟩ := eventually_atTop.mp htop
    let ordOf : KhalimskyOmegaOne → OmegaOne := fun x ↦ x.toVal.untopD ⊥
    have hu_ofOrd : ∀ n ≥ N, u n = ofOrd (ordOf (u n)) := by
      intro n hn
      rcases hu : u n with ⟨v⟩
      cases v with
      | top => exact (hN n hn hu).elim
      | coe α => rfl
    let A : Set OmegaOne := {α | {n : ℕ | ∃ γ ≤ α, u n = ofOrd γ}.Infinite}
    have hA_ne : A.Nonempty := by
      obtain ⟨M, hM⟩ := OmegaOne.bddAbove_of_countable (countable_range fun n ↦ ordOf (u n))
      refine ⟨M, (Set.Ici_infinite N).mono fun n hn ↦ ?_⟩
      exact ⟨ordOf (u n), hM (mem_range_self n), hu_ofOrd n hn⟩
    let α₀ : OmegaOne := wellFounded_lt.min A hA_ne
    have hα₀A : α₀ ∈ A := wellFounded_lt.min_mem A hA_ne
    refine ⟨ofOrd α₀, mem_univ _, ?_⟩
    rw [mapClusterPt_iff_frequently]
    by_cases heq_inf : {n : ℕ | u n = ofOrd α₀}.Infinite
    · intro U hU
      have hfreq : ∃ᶠ n in atTop, u n = ofOrd α₀ := by
        rw [Filter.frequently_atTop]
        intro k
        obtain ⟨n, hn, hnk⟩ := heq_inf.exists_gt k
        exact ⟨n, hnk.le, hn⟩
      exact hfreq.mono fun n hn ↦ hn.symm ▸ mem_of_mem_nhds hU
    · have hlt_inf : {n : ℕ | ∃ γ < α₀, u n = ofOrd γ}.Infinite := by
        have hsub : {n : ℕ | ∃ γ ≤ α₀, u n = ofOrd γ} ⊆
            {n : ℕ | u n = ofOrd α₀} ∪ {n : ℕ | ∃ γ < α₀, u n = ofOrd γ} := by
          rintro n ⟨γ, hγle, hEq⟩
          rcases eq_or_lt_of_le hγle with rfl | hlt
          · exact Or.inl hEq
          · exact Or.inr ⟨γ, hlt, hEq⟩
        have hunion : ({n : ℕ | u n = ofOrd α₀} ∪ {n : ℕ | ∃ γ < α₀, u n = ofOrd γ}).Infinite :=
          hα₀A.mono hsub
        by_contra hlt_fin
        rw [Set.not_infinite] at heq_inf hlt_fin
        exact hunion (heq_inf.union hlt_fin)
      have hlim : Order.IsSuccLimit α₀ := by
        rcases ord_cases α₀ with hbot | ⟨β, hsucc⟩ | hlim
        · obtain ⟨n, γ, hγlt, _⟩ := hlt_inf.nonempty
          exact (not_lt_bot (hbot ▸ hγlt)).elim
        · have hβA : β ∈ A := hlt_inf.mono (by
            rintro n ⟨γ, hγlt, hEq⟩
            exact ⟨γ, Order.le_of_lt_succ (hsucc ▸ hγlt), hEq⟩)
          have hβlt : β < α₀ := hsucc ▸ Order.lt_succ β
          exact (wellFounded_lt.not_lt_min A hβA hβlt).elim
        · exact hlim
      intro U hU
      obtain ⟨O, hOU, hO, hα₀O⟩ := mem_nhds_iff.mp hU
      obtain ⟨β, hβα₀, hsub⟩ := (hO.2 α₀ hα₀O (not_isOdd_of_isSuccLimit hlim)).2.2 hlim
      have hβ_fin : {n : ℕ | ∃ γ ≤ β, u n = ofOrd γ}.Finite := by
        by_contra hinf
        exact wellFounded_lt.not_lt_min A hinf hβα₀
      have hbtwn_inf : {n : ℕ | ∃ γ : OmegaOne, β < γ ∧ γ < α₀ ∧ u n = ofOrd γ}.Infinite := by
        have hsub' : {n : ℕ | ∃ γ < α₀, u n = ofOrd γ} ⊆
            {n : ℕ | ∃ γ ≤ β, u n = ofOrd γ} ∪
              {n : ℕ | ∃ γ : OmegaOne, β < γ ∧ γ < α₀ ∧ u n = ofOrd γ} := by
          rintro n ⟨γ, hγα, hEq⟩
          rcases le_or_gt γ β with hle | hgt
          · exact Or.inl ⟨γ, hle, hEq⟩
          · exact Or.inr ⟨γ, hgt, hγα, hEq⟩
        by_contra hfin
        rw [Set.not_infinite] at hfin
        exact (hlt_inf.mono hsub') (hβ_fin.union hfin)
      rw [Filter.frequently_atTop]
      intro k
      obtain ⟨n, ⟨γ, hβγ, hγα, hEq⟩, hnk⟩ := hbtwn_inf.exists_gt k
      exact ⟨n, hnk.le, hOU (hEq ▸ hsub γ hβγ hγα)⟩

/-- `KhalimskyOmegaOne` has a closed point, namely `top`. -/
theorem hasClosedPoint : HasClosedPoint KhalimskyOmegaOne :=
  ⟨top, isClosed_singleton_top⟩

end KhalimskyOmegaOne

end TopologyByExample

end

end _Consolidated_005
