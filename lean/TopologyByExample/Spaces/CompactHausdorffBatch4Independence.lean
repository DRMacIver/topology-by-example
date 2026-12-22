/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.CompactHausdorffParacompactOrderTheorems
public import TopologyByExample.Theorems.SparseTwin085
import TopologyByExample.Spaces.CantorSet
import Mathlib.Tactic.TypeStar

/-!
# Conditional compact Hausdorff cubes and independence theorems

This file delivers conditional `Type 0` compact Hausdorff spaces and Lean-verified conditional
exclusion theorems for the Compact Hausdorff spaces study:

## Part 1: High-yield conditional `Type 0` compacta

1. `TopologyByExample.CantorCubeOmegaOne.Space` (`OmegaOne → Bool`, i.e., `{0, 1}^{ω₁}`) and
   `TopologyByExample.TychonoffCubeOmegaOne.Space` (`OmegaOne → unitInterval`, i.e., `[0, 1]^{ω₁}`):
   - Unconditional ZFC properties: compact, Hausdorff, dyadic, separable, weight `≤ 𝔠`, has a
     nontrivial convergent sequence, non-metrizable, not countably tight, not completely normal,
     not radial, not scattered; zero-dimensional and disconnected for `{0, 1}^{ω₁}`, connected and
     not zero-dimensional for `[0, 1]^{ω₁}`.
   - Under `¬CH` (`ℵ₁ < 𝔠`): neither space contains `βℕ`.
   - Under `2^{ℵ₁} = 𝔠`: both spaces have cardinality `≤ 𝔠` and contain no copy of `βℕ`.
   - Sequential compactness characterization: both spaces are sequentially compact if and only if
     `ℵ₁ < 𝔰` (hence fail sequential compactness under `𝔰 = ℵ₁`, and are sequentially compact under
     `ℵ₁ < 𝔱`).
2. `TopologyByExample.StoneCechOmegaOne.Space` (`Ultrafilter OmegaOne`, i.e., `βD(ω₁)`):
   - Unconditional ZFC: compact, Hausdorff, zero-dimensional, extremally disconnected, F-space,
     not scattered, fails ccc, contains `βℕ`, has no nontrivial convergent sequence.
   - Under `2^{ℵ₁} = 𝔠`: weight `≤ 𝔠`, closing `ED ∧ w ≤ 𝔠 ∧ ¬ccc`.
3. `TopologyByExample.SuslinDoubleArrow.Space`: the lexicographic double arrow over the compact
   Suslin interval `SuslinCantorCone.Height L` (specialized to `SuslinLine.chosenLine h` under
   `SuslinLine.ExistsBinarySouslinTree`):
   - Compact, Hausdorff, linearly orderable, zero-dimensional, disconnected, first countable,
     hereditarily paracompact, perfectly normal, completely normal, ccc, cardinality `≤ 𝔠`,
     weight `≤ 𝔠`, non-separable, non-scattered, non-metrizable.

## Part 2: Conditional exclusion theorems

4. `TopologyByExample.CompactHausdorff.two_pow_aleph_one_le_mk_of_compact_t2_not_seqCompact` and
   `TopologyByExample.CompactHausdorff.ch_compact_t2_cardAtMostContinuum_sequentiallyCompact`:
   every compact Hausdorff non-sequentially-compact space has cardinality at least `2^{ℵ₁}`; hence
   under CH (`𝔠 = ℵ₁`), every compact Hausdorff space of cardinality at most `𝔠` is sequentially
   compact.
5. `TopologyByExample.CompactHausdorff`
   `.ch_compact_t2_extremallyDisconnected_weightAtMostContinuum_ccc`:
   under CH (`𝔠 = ℵ₁`), every extremally disconnected compact Hausdorff space of weight at most `𝔠`
   satisfies the countable chain condition.
6. `TopologyByExample.CompactHausdorff.maAlephOne_compact_t2_linearlyOrderable_ccc_separable`:
   under `MA(ℵ₁)`, every compact Hausdorff linearly orderable space with the countable chain
   condition is separable.
7. `TopologyByExample.CompactHausdorff.maAlephOne_corsonCompact_ccc_metrizable`:
   under `MA(ℵ₁)`, every ccc Corson compact space is metrizable.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function Prod.Lex
open scoped Ordinal TopologyByExample

namespace TopologyByExample

open CardinalCharacteristics SetTheory

universe u v

/-! ### Shared cardinal, basis, and `βℕ` helpers -/

/-- `OmegaOne` has cardinality `ℵ₁`. -/
private theorem mk_omegaOne : #OmegaOne = Cardinal.aleph.{0} 1 := by
  change #(ω₁ : Ordinal.{0}).ToType = _
  rw [Cardinal.mk_toType, Ordinal.card_omega]

/-- `OmegaOne × ℕ` has the same cardinality as `OmegaOne`. -/
private theorem nonempty_equiv_omegaOne_prod_nat : Nonempty (OmegaOne × ℕ ≃ OmegaOne) := by
  apply Cardinal.eq.1
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_omegaOne, Cardinal.mk_nat]
  exact Cardinal.mul_eq_left Cardinal.aleph0_lt_aleph_one.le Cardinal.aleph0_lt_aleph_one.le
    Cardinal.aleph0_pos.ne'

/-- The cardinality of `Finset α` is at most `max ℵ₀ #α`. -/
private theorem mk_finset_le_max_aleph0 {α : Type u} :
    #(Finset α) ≤ max Cardinal.aleph0 #α := by
  by_cases hinf : Infinite α
  · rw [Cardinal.mk_finset_of_infinite]
    exact le_max_right _ _
  · have : Finite α := not_infinite_iff_finite.1 hinf
    have : Countable (Finset α) := inferInstance
    exact Cardinal.mk_le_aleph0.trans (le_max_left _ _)

/-- A topological space admitting a basis of cardinality strictly smaller than `𝔠` cannot contain
a copy of `βℕ` (every basic clopen set of `βℕ` is compact, hence a finite union of basic open
sets). -/
private theorem not_containsBetaNat_of_basis_lt_continuum {X : Type} [TopologicalSpace X]
    {B : Set (Set X)} (hB : IsTopologicalBasis B) (hBcard : #B < 𝔠) :
    ¬ContainsBetaNat X := by
  classical
  rintro ⟨⟨f, hf⟩⟩
  let B' : Set (Set (Ultrafilter ℕ)) := (fun U ↦ f ⁻¹' U) '' B
  have hB'_basis : IsTopologicalBasis B' := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨U, hUB, rfl⟩
      exact (hB.isOpen hUB).preimage hf.continuous
    · intro u W huW hWo
      obtain ⟨V, hVo, rfl⟩ := hf.isInducing.isOpen_iff.1 hWo
      obtain ⟨U, hUB, huU, hUV⟩ := hB.isOpen_iff.1 hVo (f u) huW
      exact ⟨f ⁻¹' U, ⟨U, hUB, rfl⟩, huU, preimage_mono hUV⟩
  have hB'card : #B' < 𝔠 := lt_of_le_of_lt Cardinal.mk_image_le hBcard
  have hfin : ∀ S : Set ℕ, ∃ F : Finset B', {u : Ultrafilter ℕ | S ∈ u} = ⋃ V ∈ F, V.val := by
    intro S
    have hcl : IsClosed {u : Ultrafilter ℕ | S ∈ u} := ultrafilter_isClosed_basic S
    have hop : IsOpen {u : Ultrafilter ℕ | S ∈ u} := ultrafilter_isOpen_basic S
    have hcov : ∀ u : {u : Ultrafilter ℕ | S ∈ u},
        ∃ V : B', u.val ∈ V.val ∧ V.val ⊆ {v | S ∈ v} := by
      intro u
      obtain ⟨V, hVB, huV, hVsub⟩ := hB'_basis.isOpen_iff.1 hop u.val u.property
      exact ⟨⟨V, hVB⟩, huV, hVsub⟩
    choose V hVmem hVsub using hcov
    obtain ⟨t, ht⟩ := hcl.isCompact.elim_finite_subcover
      (fun u : {u : Ultrafilter ℕ | S ∈ u} ↦ (V u).val) (fun u ↦ hB'_basis.isOpen (V u).property)
      (fun u hu ↦ mem_iUnion.2 ⟨⟨u, hu⟩, hVmem ⟨u, hu⟩⟩)
    refine ⟨t.image V, Subset.antisymm ?_ ?_⟩
    · intro u hu
      obtain ⟨v, hvt, huv⟩ := mem_iUnion₂.1 (ht hu)
      exact mem_iUnion₂.2 ⟨V v, Finset.mem_image_of_mem V hvt, huv⟩
    · refine iUnion₂_subset fun W hW ↦ ?_
      rcases Finset.mem_image.1 hW with ⟨v, _, rfl⟩
      exact hVsub v
  choose F hF using hfin
  have hFinj : Injective F := by
    intro S₁ S₂ hEq
    have hset : {u : Ultrafilter ℕ | S₁ ∈ u} = {u : Ultrafilter ℕ | S₂ ∈ u} := by
      rw [hF S₁, hF S₂, hEq]
    ext n
    have hn : (pure n : Ultrafilter ℕ) ∈ {u : Ultrafilter ℕ | S₁ ∈ u} ↔
        (pure n : Ultrafilter ℕ) ∈ {u : Ultrafilter ℕ | S₂ ∈ u} := by rw [hset]
    simpa only [mem_ofPred_eq, Ultrafilter.mem_pure] using hn
  have hle : 𝔠 ≤ #(Finset B') := by
    calc
      𝔠 = #(Set ℕ) := Cardinal.mk_set_nat.symm
      _ ≤ #(Finset B') := Cardinal.mk_le_of_injective hFinj
  have hlt : #(Finset B') < 𝔠 :=
    lt_of_le_of_lt mk_finset_le_max_aleph0 (max_lt Cardinal.aleph0_lt_continuum hB'card)
  exact not_lt_of_ge hle hlt

/-- Continuous surjections preserve sequential compactness. -/
private theorem seqCompactSpace_of_continuous_surjective {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [SeqCompactSpace X]
    {f : X → Y} (hf : Continuous f) (hsurj : Surjective f) : SeqCompactSpace Y := by
  rw [seqCompactSpace_iff]
  intro y _
  choose x hx using fun n ↦ hsurj (y n)
  obtain ⟨a, -, φ, hφ, hlim⟩ := SeqCompactSpace.isSeqCompact_univ (x := x) fun _ ↦ mem_univ _
  refine ⟨f a, mem_univ (f a), φ, hφ, ?_⟩
  have hcomp : y ∘ φ = f ∘ (x ∘ φ) := funext fun k ↦ (hx (φ k)).symm
  rw [hcomp]
  exact (hf.tendsto a).comp hlim

/-- Closed subspaces of sequentially compact spaces are sequentially compact. -/
private theorem seqCompactSpace_of_isClosedEmbedding {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [SeqCompactSpace Y]
    {f : X → Y} (hf : IsClosedEmbedding f) : SeqCompactSpace X := by
  rw [seqCompactSpace_iff]
  intro x _
  obtain ⟨y, -, φ, hφ, hlim⟩ := SeqCompactSpace.isSeqCompact_univ (x := f ∘ x) fun _ ↦ mem_univ _
  have hyr : y ∈ range f :=
    hf.isClosed_range.mem_of_tendsto hlim (Eventually.of_forall fun k ↦ ⟨x (φ k), rfl⟩)
  obtain ⟨a, rfl⟩ := hyr
  exact ⟨a, mem_univ a, φ, hφ, hf.isEmbedding.tendsto_nhds_iff.2 hlim⟩

/-! ### Part 1.1: The Cantor cube `{0, 1}^{ω₁}` (`OmegaOne → Bool`) -/

namespace CantorCubeOmegaOne

/-- The Cantor cube of weight `ℵ₁`, realized in `Type` as `OmegaOne → Bool`. -/
abbrev Space : Type := OmegaOne → Bool

/-- `{0, 1}^{ω₁}` is compact. -/
theorem compactSpace : CompactSpace Space := inferInstance

/-- `{0, 1}^{ω₁}` is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- `{0, 1}^{ω₁}` is nonempty. -/
theorem nonempty : Nonempty Space := ⟨fun _ ↦ false⟩

/-- `{0, 1}^{ω₁}` is nontrivial. -/
theorem nontrivial : Nontrivial Space :=
  ⟨⟨fun _ ↦ false, fun _ ↦ true, fun h ↦ Bool.false_ne_true (congrFun h ⊥)⟩⟩

/-- `{0, 1}^{ω₁}` is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace Space := inferInstance

/-- `{0, 1}^{ω₁}` is not preconnected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace Space := by
  have : Nontrivial Space := nontrivial
  exact not_preconnectedSpace_of_nontrivial

/-- `{0, 1}^{ω₁}` is not connected. -/
theorem not_connectedSpace : ¬ConnectedSpace Space := fun h ↦
  not_preconnectedSpace h.toPreconnectedSpace

/-- `{0, 1}^{ω₁}` is dyadic. -/
theorem dyadicSpace : DyadicSpace Space :=
  ⟨⟨inferInstance, inferInstance, Or.inr ⟨OmegaOne, id, continuous_id, surjective_id⟩⟩⟩

/-- `{0, 1}^{ω₁}` has a topological basis of cardinality at most `ℵ₁` (finite cylinders). -/
theorem exists_basis_card_le_aleph_one :
    ∃ B : Set (Set Space), IsTopologicalBasis B ∧ #B ≤ Cardinal.aleph.{0} 1 := by
  classical
  let cyl : Finset (OmegaOne × Bool) → Set Space := fun F ↦ {f : Space | ∀ p ∈ F, f p.1 = p.2}
  refine ⟨range cyl, ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨F, rfl⟩
      have hEq : cyl F = ⋂ p ∈ F, (fun f : Space ↦ f p.1) ⁻¹' {p.2} := by
        ext f; simp only [Prod.forall, Bool.forall_bool, mem_ofPred_eq, mem_iInter, mem_preimage,
            mem_singleton_iff, cyl]
      rw [hEq]
      exact isOpen_biInter_finset fun p _ ↦ (isOpen_discrete _).preimage (continuous_apply p.1)
    · intro f U hfU hUo
      obtain ⟨I, t, ht, hIt⟩ := isOpen_pi_iff.1 hUo f hfU
      let F : Finset (OmegaOne × Bool) := I.image fun α ↦ (α, f α)
      refine ⟨cyl F, ⟨F, rfl⟩, fun p hp ↦ ?_, fun g hg ↦ hIt fun α hα ↦ ?_⟩
      · rcases Finset.mem_image.1 hp with ⟨α, _, rfl⟩; rfl
      · have hga : g α = f α := hg (α, f α) (Finset.mem_image.2 ⟨α, hα, rfl⟩)
        rw [hga]
        exact (ht α hα).2
  · have hprod : #(OmegaOne × Bool) ≤ Cardinal.aleph.{0} 1 := by
      rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_omegaOne]
      have h2 : #Bool ≤ Cardinal.aleph.{0} 1 :=
        Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_aleph_one.le
      exact (mul_le_mul_right h2 _).trans_eq (Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le)
    calc
      #(range cyl) ≤ #(Finset (OmegaOne × Bool)) := Cardinal.mk_range_le
      _ ≤ max Cardinal.aleph0 #(OmegaOne × Bool) := mk_finset_le_max_aleph0
      _ ≤ Cardinal.aleph.{0} 1 := max_le Cardinal.aleph0_lt_aleph_one.le hprod

/-- `{0, 1}^{ω₁}` has weight at most `𝔠`. -/
theorem weightAtMostContinuum : WeightAtMostContinuum Space := by
  obtain ⟨B, hB, hBcard⟩ := exists_basis_card_le_aleph_one
  exact ⟨⟨B, hB, hBcard.trans Cardinal.aleph_one_le_continuum⟩⟩

/-- `{0, 1}^{ω₁}` is separable (Hewitt–Marczewski–Pondiczery via dyadic spaces of weight `≤ 𝔠`). -/
theorem separableSpace : SeparableSpace Space :=
  have : DyadicSpace Space := dyadicSpace
  have : WeightAtMostContinuum Space := weightAtMostContinuum
  CompactHausdorff.dyadic_weightAtMostContinuum_separable

/-- `{0, 1}^{ω₁}` has a nontrivial convergent sequence (indicator functions of countably many
distinct coordinates converging to the all-`false` function). -/
theorem hasNontrivialConvergentSequence : HasNontrivialConvergentSequence Space := by
  classical
  let c : ℕ ↪ OmegaOne := Infinite.natEmbedding OmegaOne
  let f : ℕ → Space := fun n α ↦ decide (α = c n)
  refine ⟨⟨f, fun _ ↦ false, ?_, ?_⟩⟩
  · intro m n hmn
    have hval := congrFun hmn (c m)
    simp only [f, decide_true] at hval
    exact c.injective (of_decide_eq_true hval.symm)
  · rw [tendsto_pi_nhds]
    intro α
    by_cases hα : ∃ n : ℕ, α = c n
    · rcases hα with ⟨n₀, rfl⟩
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [eventually_gt_atTop n₀] with n hn
      have hne : c n₀ ≠ c n := fun h ↦ (ne_of_lt hn) (c.injective h)
      simp only [hne, decide_false, f]
    · push Not at hα
      have hEq : (fun n : ℕ ↦ f n α) = fun _ ↦ false := funext fun n ↦ by simp only [hα n,
          decide_false, f]
      rw [hEq]
      exact tendsto_const_nhds

/-- `{0, 1}^{ω₁}` does not have countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Space :=
  CompactHausdorff.not_countablyTight_cantorCube_omegaOne

/-- `{0, 1}^{ω₁}` is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace Space :=
  CompactHausdorff.not_completelyNormal_cantorCube_omegaOne

/-- `{0, 1}^{ω₁}` is not radial. -/
theorem not_radialSpace : ¬RadialSpace Space :=
  CompactHausdorff.not_radial_cantorCube_omegaOne

/-- `{0, 1}^{ω₁}` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace Space :=
  CompactHausdorff.not_scattered_cantorCube_omegaOne

/-- `{0, 1}^{ω₁}` is not metrizable. -/
theorem not_metrizableSpace : ¬MetrizableSpace Space := fun _ ↦ by
  have : CompletelyNormalSpace Space := inferInstance
  exact not_completelyNormalSpace this

/-- Under `¬CH` (`ℵ₁ < 𝔠`), `{0, 1}^{ω₁}` contains no copy of `βℕ`. -/
theorem not_containsBetaNat_of_not_ch (h : Cardinal.aleph.{0} 1 < 𝔠) :
    ¬ContainsBetaNat Space := by
  obtain ⟨B, hB, hBcard⟩ := exists_basis_card_le_aleph_one
  exact not_containsBetaNat_of_basis_lt_continuum hB (lt_of_le_of_lt hBcard h)

/-- Under `CH` (`𝔠 = ℵ₁`), `{0, 1}^{ω₁}` contains `βℕ` via `u ↦ (α ↦ [e.symm α ∈ u])`. -/
theorem containsBetaNat_of_ch (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ContainsBetaNat Space := by
  classical
  have heq : #(Set ℕ) = #OmegaOne := by rw [Cardinal.mk_set_nat, mk_omegaOne, h]
  obtain ⟨e⟩ := Cardinal.eq.1 heq
  let f : Ultrafilter ℕ → Space := fun u α ↦ decide (e.symm α ∈ u)
  have hf_cont : Continuous f := by
    refine continuous_pi fun α ↦ continuous_discrete_rng.2 fun b ↦ ?_
    cases b
    · have hEq : (fun u : Ultrafilter ℕ ↦ decide (e.symm α ∈ u)) ⁻¹' {false} =
          {u : Ultrafilter ℕ | (e.symm α)ᶜ ∈ u} := by
        ext u; simp only [mem_preimage, mem_singleton_iff, decide_eq_false_iff_not,
            Ultrafilter.compl_mem_iff_notMem, mem_ofPred_eq]
      rw [hEq]; exact ultrafilter_isOpen_basic _
    · have hEq : (fun u : Ultrafilter ℕ ↦ decide (e.symm α ∈ u)) ⁻¹' {true} =
          {u : Ultrafilter ℕ | e.symm α ∈ u} := by ext u; simp only [mem_preimage,
              mem_singleton_iff, decide_eq_true_eq, mem_ofPred_eq]
      rw [hEq]; exact ultrafilter_isOpen_basic _
  have hf_inj : Injective f := fun u v huv ↦ by
    apply Ultrafilter.coe_injective
    ext S
    have h1 := congrFun huv (e S)
    simpa only [Ultrafilter.mem_coe, Equiv.symm_apply_apply, decide_eq_decide, f] using h1
  exact ⟨⟨f, (hf_cont.isClosedEmbedding hf_inj).isEmbedding⟩⟩

/-- Under `¬CH` (`𝔠 ≠ ℵ₁`), `{0, 1}^{ω₁}` contains no copy of `βℕ`. -/
theorem not_containsBetaNat_of_ne_ch (h : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) :
    ¬ContainsBetaNat Space :=
  not_containsBetaNat_of_not_ch (lt_of_le_of_ne Cardinal.aleph_one_le_continuum (Ne.symm h))

/-- Under `2^{ℵ₁} ≠ 𝔠`, `{0, 1}^{ω₁}` does not have cardinality at most `𝔠`. -/
theorem not_cardinalityAtMostContinuum_of_two_pow_aleph_one_ne
    (h : ¬((2 : Cardinal.{0}) ^ Cardinal.aleph.{0} 1 = 𝔠)) :
    ¬CardinalityAtMostContinuum Space := by
  intro hle
  change #(OmegaOne → Bool) ≤ 𝔠 at hle
  rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_bool, mk_omegaOne] at hle
  have hge : 𝔠 ≤ (2 : Cardinal.{0}) ^ Cardinal.aleph.{0} 1 := by
    rw [← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left (by norm_num) Cardinal.aleph0_lt_aleph_one.le
  exact h (le_antisymm hle hge)

/-- Under `2^{ℵ₁} = 𝔠`, `{0, 1}^{ω₁}` has cardinality at most `𝔠`. -/
theorem cardinalityAtMostContinuum_of_two_pow_aleph_one
    (h2 : (2 : Cardinal.{0}) ^ Cardinal.aleph.{0} 1 = 𝔠) :
    CardinalityAtMostContinuum Space := by
  change #(OmegaOne → Bool) ≤ 𝔠
  rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_bool, mk_omegaOne, h2]

/-- Under `2^{ℵ₁} = 𝔠`, `{0, 1}^{ω₁}` contains no copy of `βℕ`. -/
theorem not_containsBetaNat_of_two_pow_aleph_one
    (h2 : (2 : Cardinal.{0}) ^ Cardinal.aleph.{0} 1 = 𝔠) :
    ¬ContainsBetaNat Space := fun hβ ↦
  @CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum Space _ hβ
    (cardinalityAtMostContinuum_of_two_pow_aleph_one h2)

/-- `{0, 1}^{ω₁}` is sequentially compact if and only if `ℵ₁ < 𝔰`. -/
theorem seqCompactSpace_iff_aleph_one_lt_splittingNumber :
    SeqCompactSpace Space ↔ Cardinal.aleph.{0} 1 < splittingNumber := by
  classical
  constructor
  · intro hseq
    by_contra hle
    have hsp_le : splittingNumber ≤ Cardinal.aleph.{0} 1 := le_of_not_gt hle
    obtain ⟨S, ⟨hSinf, hSsplit⟩, hScard⟩ := splittingNumber_exists_witness
    have hSne : S.Nonempty := by
      obtain ⟨s, hs, _⟩ := hSsplit Set.univ infinite_univ
      exact ⟨s, hs⟩
    have hmkS : #S ≤ #OmegaOne := by rw [hScard, mk_omegaOne]; exact hsp_le
    obtain ⟨f⟩ := (Cardinal.le_def S OmegaOne).1 hmkS
    have : Nonempty S := hSne.to_subtype
    let g : OmegaOne → S := Function.invFun f
    have hg_surj : Surjective g := Function.invFun_surjective f.injective
    let x : ℕ → Space := fun n α ↦ decide (n ∈ (g α).val)
    obtain ⟨y, -, φ, hφ, hx⟩ := hseq.isSeqCompact_univ (x := x) fun _ ↦ mem_univ _
    let A : Set ℕ := range φ
    have hAinf : A.Infinite := infinite_range_of_injective hφ.injective
    obtain ⟨s, hsS, hsA⟩ := hSsplit A hAinf
    obtain ⟨α, hα⟩ := hg_surj ⟨s, hsS⟩
    have hcoord : Tendsto (fun k ↦ x (φ k) α) atTop (𝓝 (y α)) :=
      ((continuous_apply α).tendsto y).comp hx
    obtain ⟨N, hN⟩ := eventually_atTop.1
      (hcoord.eventually ((isOpen_discrete ({y α} : Set Bool)).mem_nhds rfl))
    have hEqs : (g α).val = s := congrArg Subtype.val hα
    cases hy : y α with
    | true =>
      have hsub : A \ s ⊆ φ '' Iio N := by
        rintro _ ⟨⟨k, rfl⟩, hks⟩
        refine ⟨k, ?_, rfl⟩
        by_contra hge
        have hval : x (φ k) α = true := (hN k (le_of_not_gt hge)).trans hy
        simp only [x, hEqs, decide_eq_true_eq] at hval
        exact hks hval
      exact hsA.2 (((finite_lt_nat N).image φ).subset hsub)
    | false =>
      have hsub : A ∩ s ⊆ φ '' Iio N := by
        rintro _ ⟨⟨k, rfl⟩, hks⟩
        refine ⟨k, ?_, rfl⟩
        by_contra hge
        have hval : x (φ k) α = false := (hN k (le_of_not_gt hge)).trans hy
        simp only [x, hEqs, decide_eq_false_iff_not] at hval
        exact hval hks
      exact hsA.1 (((finite_lt_nat N).image φ).subset hsub)
  · intro hlt
    rw [seqCompactSpace_iff]
    intro x _
    by_contra hno
    push Not at hno
    let T : OmegaOne → Set ℕ := fun α ↦ {n : ℕ | x n α = true}
    let S : Set (Set ℕ) := {s : Set ℕ | s.Infinite ∧ s ∈ range T}
    have hSsplit : IsSplittingFamily S := by
      refine ⟨fun _ hs ↦ hs.1, fun A hAinf ↦ ?_⟩
      by_contra hnot
      push Not at hnot
      let φ : ℕ → ℕ := Nat.nth (· ∈ A)
      have hφ_mono : StrictMono φ := Nat.nth_strictMono hAinf
      have hφ_mem : ∀ k, φ k ∈ A := Nat.nth_mem_of_infinite hAinf
      have hconst : ∀ α : OmegaOne, ∃ b : Bool, ∀ᶠ k in atTop, x (φ k) α = b := by
        intro α
        by_cases hTinf : (T α).Infinite
        · have hns : ¬Splits (T α) A := hnot (T α) ⟨hTinf, ⟨α, rfl⟩⟩
          unfold Splits at hns
          rw [not_and_or, Set.not_infinite, Set.not_infinite] at hns
          rcases hns with hfin | hfin
          · refine ⟨false, ?_⟩
            have hpre : (φ ⁻¹' (A ∩ T α)).Finite := hfin.preimage hφ_mono.injective.injOn
            obtain ⟨N, hN⟩ := hpre.bddAbove
            refine eventually_atTop.2 ⟨N + 1, fun k hk ↦ ?_⟩
            by_cases hxt : x (φ k) α = true
            · have hkN : k ≤ N := hN ⟨hφ_mem k, hxt⟩
              omega
            · exact Bool.eq_false_iff.2 hxt
          · refine ⟨true, ?_⟩
            have hpre : (φ ⁻¹' (A \ T α)).Finite := hfin.preimage hφ_mono.injective.injOn
            obtain ⟨N, hN⟩ := hpre.bddAbove
            refine eventually_atTop.2 ⟨N + 1, fun k hk ↦ ?_⟩
            by_contra hxt
            have hkN : k ≤ N := hN ⟨hφ_mem k, hxt⟩
            omega
        · rw [Set.not_infinite] at hTinf
          refine ⟨false, ?_⟩
          have hpre : (φ ⁻¹' T α).Finite := hTinf.preimage hφ_mono.injective.injOn
          obtain ⟨N, hN⟩ := hpre.bddAbove
          refine eventually_atTop.2 ⟨N + 1, fun k hk ↦ ?_⟩
          by_cases hxt : x (φ k) α = true
          · have hkN : k ≤ N := hN hxt
            omega
          · exact Bool.eq_false_iff.2 hxt
      choose y hy using hconst
      have htend : Tendsto (x ∘ φ) atTop (𝓝 y) := by
        rw [tendsto_pi_nhds]
        intro α
        exact tendsto_const_nhds.congr' (by filter_upwards [hy α] with k hk; exact hk.symm)
      exact hno y (mem_univ y) φ hφ_mono htend
    have hScard : #S ≤ Cardinal.aleph.{0} 1 := by
      calc
        #S ≤ #(range T) := Cardinal.mk_le_mk_of_subset fun _ hs ↦ hs.2
        _ ≤ #OmegaOne := Cardinal.mk_range_le
        _ = Cardinal.aleph.{0} 1 := mk_omegaOne
    exact not_lt_of_ge ((splittingNumber_le_of_witness hSsplit).trans hScard) hlt

/-- Under `𝔰 ≠ ℵ₁`, `{0, 1}^{ω₁}` is sequentially compact. -/
theorem seqCompactSpace_of_splittingNumber_ne_aleph_one
    (hs : ¬(splittingNumber = Cardinal.aleph.{0} 1)) : SeqCompactSpace Space :=
  seqCompactSpace_iff_aleph_one_lt_splittingNumber.2
    (lt_of_le_of_ne aleph_one_le_splittingNumber (Ne.symm hs))

/-- Under `𝔰 = ℵ₁`, `{0, 1}^{ω₁}` is not sequentially compact. -/
theorem not_seqCompactSpace_of_splittingNumber_eq_aleph_one
    (hs : splittingNumber = Cardinal.aleph.{0} 1) : ¬SeqCompactSpace Space := by
  rw [seqCompactSpace_iff_aleph_one_lt_splittingNumber, hs]
  exact lt_irrefl _

/-- Every splitting family has cardinality at least `𝔱` (equivalently, `𝔱 ≤ 𝔰`). -/
private theorem towerNumber_le_splittingNumber :
    TopologyByExample.towerNumber ≤ splittingNumber := by
  classical
  obtain ⟨S, ⟨hSinf, hSsplit⟩, hScard⟩ := splittingNumber_exists_witness
  rw [← hScard]
  let idx : Ordinal.{0} := (#S).ord
  have heq_idx : #idx.ToType = #S := by
    rw [Cardinal.mk_toType, Cardinal.card_ord]
  let e : idx.ToType ≃ S := Classical.choice (Cardinal.eq.1 heq_idx)
  by_contra hlt
  have hSlt : #S < TopologyByExample.towerNumber := lt_of_not_ge hlt
  -- Build a strictly almost decreasing chain along `idx.ToType` avoiding being split by `e α`.
  let refineSet : Set ℕ → Set ℕ → Set ℕ := fun B s ↦
    let C : Set ℕ := if (B ∩ s).Infinite then B ∩ s else B \ s
    if hC : C.Infinite then (exists_infinite_subset_infinite_sdiff hC).choose else ∅
  have hrefine_spec : ∀ {B : Set ℕ} (s : Set ℕ), B.Infinite →
      (refineSet B s).Infinite ∧ refineSet B s ⊆ B ∧ (B \ refineSet B s).Infinite ∧
        ((refineSet B s ⊆ s) ∨ Disjoint (refineSet B s) s) := by
    intro B s hBinf
    let C : Set ℕ := if (B ∩ s).Infinite then B ∩ s else B \ s
    have hCsub : C ⊆ B := by
      dsimp only [C]
      split_ifs
      · exact inter_subset_left
      · exact sdiff_subset
    have hCinf : C.Infinite := by
      dsimp only [C]
      split_ifs with h1
      · exact h1
      · rw [Set.not_infinite] at h1
        have hEq : B \ s = B \ (B ∩ s) := by ext n; simp only [Set.mem_sdiff, sdiff_inf_self_left]
        rw [hEq]
        exact hBinf.sdiff h1
    have hCside : C ⊆ s ∨ Disjoint C s := by
      dsimp only [C]
      split_ifs
      · exact Or.inl inter_subset_right
      · exact Or.inr disjoint_sdiff_self_left
    have hsp := (exists_infinite_subset_infinite_sdiff hCinf).choose_spec
    have hEq : refineSet B s = (exists_infinite_subset_infinite_sdiff hCinf).choose := by
      dsimp only [refineSet]
      exact dite_eq_left_of_eq_true (eq_true hCinf)
    rw [hEq]
    refine ⟨hsp.2.1, hsp.1.trans hCsub, hsp.2.2.mono (sdiff_subset_sdiff hCsub Subset.rfl), ?_⟩
    rcases hCside with h1 | h2
    · exact Or.inl (hsp.1.trans h1)
    · exact Or.inr (h2.mono_left hsp.1)
  let A : idx.ToType → Set ℕ :=
    wellFounded_lt.fix fun α rec ↦
      let T : Iio α → Set ℕ := fun β ↦ rec β.val β.property
      if h : (∃ P : Set ℕ, P.Infinite ∧ ∀ β : Iio α, P ⊆* T β) then
        refineSet h.choose (e α).val
      else ∅
  have hA_prop : ∀ α : idx.ToType,
      (A α).Infinite ∧ (∀ β < α, A α ⊆* A β ∧ (A β \ A α).Infinite) ∧
        (A α ⊆ (e α).val ∨ Disjoint (A α) (e α).val) := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      have hpi : ∃ P : Set ℕ, P.Infinite ∧ ∀ β : Iio α, P ⊆* A β.val := by
        by_contra hno
        push Not at hno
        have hT : IsTower (fun β : Iio α ↦ A β.val) :=
          ⟨fun β ↦ (ih β.val β.property).1,
           fun β₁ β₂ hle ↦ by
             rcases hle.eq_or_lt with rfl | hlt'
             · exact AlmostSubset.rfl
             · exact ((ih β₂.val β₂.property).2.1 β₁.val hlt').1,
           fun β₁ β₂ hlt' ↦ ((ih β₂.val β₂.property).2.1 β₁.val hlt').2,
           fun P hP ↦ hno P hP⟩
        have hle1 : TopologyByExample.towerNumber ≤ #(Iio α) := towerNumber_le_mk hT
        have hle2 : #(Iio α) ≤ #idx.ToType := Cardinal.mk_subtype_le _
        rw [heq_idx] at hle2
        exact not_lt_of_ge (hle1.trans hle2) hSlt
      have hAeq : A α = refineSet hpi.choose (e α).val := by
        dsimp only [A]
        rw [WellFounded.fix_eq]
        exact dite_eq_left_of_eq_true (eq_true hpi)
      rw [hAeq]
      have hspec := hrefine_spec (e α).val hpi.choose_spec.1
      refine ⟨hspec.1, fun β hβ ↦ ?_, hspec.2.2.2⟩
      have hPβ : hpi.choose ⊆* A β := hpi.choose_spec.2 ⟨β, hβ⟩
      exact ⟨(almostSubset_of_subset hspec.2.1).trans hPβ, hPβ.infinite_sdiff hspec.2.2.1⟩
  have hpi_all : ∃ P : Set ℕ, P.Infinite ∧ ∀ α : idx.ToType, P ⊆* A α := by
    by_contra hno
    push Not at hno
    have hT : IsTower A :=
      ⟨fun α ↦ (hA_prop α).1,
       fun α₁ α₂ hle ↦ by
         rcases hle.eq_or_lt with rfl | hlt'
         · exact AlmostSubset.rfl
         · exact ((hA_prop α₂).2.1 α₁ hlt').1,
       fun α₁ α₂ hlt' ↦ ((hA_prop α₂).2.1 α₁ hlt').2,
       fun P hP ↦ hno P hP⟩
    have hle := towerNumber_le_mk hT
    rw [heq_idx] at hle
    exact not_lt_of_ge hle hSlt
  obtain ⟨P, hPinf, hPA⟩ := hpi_all
  obtain ⟨s, hsS, hsP⟩ := hSsplit P hPinf
  let α : idx.ToType := e.symm ⟨s, hsS⟩
  have hαs : (e α).val = s := congrArg Subtype.val (e.apply_symm_apply ⟨s, hsS⟩)
  have hPα : P ⊆* A α := hPA α
  rcases (hA_prop α).2.2 with hsub | hdisj
  · rw [hαs] at hsub
    exact hsP.2 (hPα.trans_subset hsub)
  · rw [hαs] at hdisj
    have hsub' : P ∩ s ⊆ P \ A α := fun n ⟨hnP, hns⟩ ↦
      ⟨hnP, fun hnA ↦ (disjoint_left.1 hdisj) hnA hns⟩
    exact hsP.1 (hPα.subset hsub')

/-- Under `ℵ₁ < 𝔱`, `{0, 1}^{ω₁}` is sequentially compact. -/
theorem seqCompactSpace_of_aleph_one_lt_towerNumber
    (ht : Cardinal.aleph.{0} 1 < TopologyByExample.towerNumber) : SeqCompactSpace Space :=
  seqCompactSpace_iff_aleph_one_lt_splittingNumber.2 (ht.trans_le towerNumber_le_splittingNumber)

end CantorCubeOmegaOne

/-! ### Part 1.2: The Tychonoff cube `[0, 1]^{ω₁}` (`OmegaOne → unitInterval`) -/

namespace TychonoffCubeOmegaOne

/-- The Tychonoff cube of weight `ℵ₁`, realized in `Type` as `OmegaOne → unitInterval`. -/
abbrev Space : Type := OmegaOne → unitInterval

/-- `[0, 1]^{ω₁}` is compact. -/
theorem compactSpace : CompactSpace Space := inferInstance

/-- `[0, 1]^{ω₁}` is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- `[0, 1]^{ω₁}` is nonempty. -/
theorem nonempty : Nonempty Space := ⟨fun _ ↦ 0⟩

/-- `[0, 1]^{ω₁}` is nontrivial. -/
theorem nontrivial : Nontrivial Space :=
  ⟨⟨fun _ ↦ 0, fun _ ↦ 1, fun h ↦ zero_ne_one (congrArg Subtype.val (congrFun h ⊥))⟩⟩

/-- `[0, 1]^{ω₁}` is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace Space := inferInstance

/-- `[0, 1]^{ω₁}` is connected. -/
theorem connectedSpace : ConnectedSpace Space := inferInstance

/-- `[0, 1]^{ω₁}` is not zero-dimensional (it is connected, Hausdorff, and nontrivial). -/
theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace Space := fun _ ↦ by
  have : Nontrivial Space := nontrivial
  exact not_preconnectedSpace_of_nontrivial preconnectedSpace

/-- Continuous surjection from `{0, 1}^{ω₁}` onto `[0, 1]^{ω₁}` via `{0, 1}^ℕ ↠ [0, 1]` and
`ω₁ × ℕ ≃ ω₁`. -/
private theorem exists_continuous_surjective_from_cantor :
    ∃ f : CantorCubeOmegaOne.Space → Space, Continuous f ∧ Surjective f := by
  obtain ⟨g, hg_cont, hg_surj⟩ :=
    CantorSet.exists_continuous_surjective_of_compactSpace unitInterval
  let e : OmegaOne × ℕ ≃ OmegaOne := Classical.choice nonempty_equiv_omegaOne_prod_nat
  let f : CantorCubeOmegaOne.Space → Space := fun h α ↦ g (fun n ↦ h (e (α, n)))
  refine ⟨f, ?_, ?_⟩
  · exact continuous_pi fun α ↦ hg_cont.comp (continuous_pi fun n ↦ continuous_apply (e (α, n)))
  · intro φ
    choose ψ hψ using fun α : OmegaOne ↦ hg_surj (φ α)
    refine ⟨fun β ↦ ψ (e.symm β).1 (e.symm β).2, funext fun α ↦ ?_⟩
    have heq : (fun n ↦ ψ (e.symm (e (α, n))).1 (e.symm (e (α, n))).2) = ψ α := by
      funext n; simp only [Equiv.symm_apply_apply]
    simpa only [f, heq] using hψ α

/-- `[0, 1]^{ω₁}` is dyadic. -/
theorem dyadicSpace : DyadicSpace Space := by
  obtain ⟨f, hf_cont, hf_surj⟩ := exists_continuous_surjective_from_cantor
  exact ⟨⟨inferInstance, inferInstance, Or.inr ⟨OmegaOne, f, hf_cont, hf_surj⟩⟩⟩

/-- Closed embedding of `{0, 1}^{ω₁}` into `[0, 1]^{ω₁}`. -/
private def fromCantor : CantorCubeOmegaOne.Space → Space :=
  fun f α ↦ if f α then (1 : unitInterval) else 0

private theorem isClosedEmbedding_fromCantor : IsClosedEmbedding fromCantor := by
  have hcont : Continuous fromCantor :=
    continuous_pi fun α ↦
      (continuous_of_discreteTopology (f := fun b : Bool ↦
        if b then (1 : unitInterval) else 0)).comp (continuous_apply α)
  have hinj : Injective fromCantor := by
    intro f g hfg
    funext α
    have hα := congrFun hfg α
    cases hf : f α <;> cases hg : g α
    · rfl
    · simp only [fromCantor, hf, hg, ite_true] at hα
      exact False.elim (zero_ne_one (congrArg Subtype.val hα))
    · simp only [fromCantor, hf, hg, ite_true] at hα
      exact False.elim (one_ne_zero (congrArg Subtype.val hα))
    · rfl
  exact hcont.isClosedEmbedding hinj

/-- `[0, 1]^{ω₁}` has a topological basis of cardinality at most `ℵ₁` (continuous Hausdorff image
of `{0, 1}^{ω₁}`). -/
theorem exists_basis_card_le_aleph_one :
    ∃ B : Set (Set Space), IsTopologicalBasis B ∧ #B ≤ Cardinal.aleph.{0} 1 := by
  classical
  obtain ⟨f, hf_cont, hf_surj⟩ := exists_continuous_surjective_from_cantor
  obtain ⟨B₀, hB₀, hB₀card⟩ := CantorCubeOmegaOne.exists_basis_card_le_aleph_one
  let V : Finset B₀ → Set Space := fun F ↦ (f '' (⋃ b ∈ F, b.val)ᶜ)ᶜ
  refine ⟨range V, ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨F, rfl⟩
      have hUo : IsOpen (⋃ b ∈ F, b.val) := isOpen_biUnion fun b _ ↦ hB₀.isOpen b.property
      exact (hUo.isClosed_compl.isCompact.image hf_cont).isClosed.isOpen_compl
    · intro y W hyW hWo
      have hK : IsCompact (f ⁻¹' {y}) := (isClosed_singleton.preimage hf_cont).isCompact
      have hpre : IsOpen (f ⁻¹' W) := hWo.preimage hf_cont
      have hcov : ∀ x : f ⁻¹' {y}, ∃ b : B₀, x.val ∈ b.val ∧ b.val ⊆ f ⁻¹' W := fun x ↦ by
        have hxW : x.val ∈ f ⁻¹' W := by
          change f x.val ∈ W
          rw [mem_singleton_iff.1 x.property]
          exact hyW
        obtain ⟨U, hUB, hxU, hUW⟩ := hB₀.isOpen_iff.1 hpre x.val hxW
        exact ⟨⟨U, hUB⟩, hxU, hUW⟩
      choose b hbmem hbsub using hcov
      obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun x : f ⁻¹' {y} ↦ (b x).val)
        (fun x ↦ hB₀.isOpen (b x).property) (fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, hbmem ⟨x, hx⟩⟩)
      let F : Finset B₀ := t.image b
      refine ⟨V F, ⟨F, rfl⟩, ?_, ?_⟩
      · rintro ⟨x, hxnot, hfx⟩
        obtain ⟨x₀, hx₀t, hxx₀⟩ := mem_iUnion₂.1 (ht hfx)
        exact hxnot (mem_iUnion₂.2 ⟨b x₀, Finset.mem_image_of_mem b hx₀t, hxx₀⟩)
      · intro z hz
        obtain ⟨x, rfl⟩ := hf_surj z
        have hxU : x ∈ ⋃ c ∈ F, c.val := by
          by_contra hnot
          exact hz ⟨x, hnot, rfl⟩
        obtain ⟨c, hcF, hxc⟩ := mem_iUnion₂.1 hxU
        rcases Finset.mem_image.1 hcF with ⟨x₀, _, rfl⟩
        exact hbsub x₀ hxc
  · calc
      #(range V) ≤ #(Finset B₀) := Cardinal.mk_range_le
      _ ≤ max Cardinal.aleph0 #B₀ := mk_finset_le_max_aleph0
      _ ≤ Cardinal.aleph.{0} 1 := max_le Cardinal.aleph0_lt_aleph_one.le hB₀card

/-- `[0, 1]^{ω₁}` has weight at most `𝔠`. -/
theorem weightAtMostContinuum : WeightAtMostContinuum Space := by
  obtain ⟨B, hB, hBcard⟩ := exists_basis_card_le_aleph_one
  exact ⟨⟨B, hB, hBcard.trans Cardinal.aleph_one_le_continuum⟩⟩

/-- `[0, 1]^{ω₁}` is separable. -/
theorem separableSpace : SeparableSpace Space :=
  have : DyadicSpace Space := dyadicSpace
  have : WeightAtMostContinuum Space := weightAtMostContinuum
  CompactHausdorff.dyadic_weightAtMostContinuum_separable

/-- `[0, 1]^{ω₁}` has a nontrivial convergent sequence. -/
theorem hasNontrivialConvergentSequence : HasNontrivialConvergentSequence Space := by
  obtain ⟨g, x, hginj, hglim⟩ := CantorCubeOmegaOne.hasNontrivialConvergentSequence.out
  exact ⟨⟨fromCantor ∘ g, fromCantor x, isClosedEmbedding_fromCantor.injective.comp hginj,
    (isClosedEmbedding_fromCantor.continuous.tendsto x).comp hglim⟩⟩

/-- `[0, 1]^{ω₁}` is not metrizable. -/
theorem not_metrizableSpace : ¬MetrizableSpace Space := fun _ ↦
  CantorCubeOmegaOne.not_metrizableSpace
    isClosedEmbedding_fromCantor.isEmbedding.metrizableSpace

/-- Under `¬CH` (`ℵ₁ < 𝔠`), `[0, 1]^{ω₁}` contains no copy of `βℕ`. -/
theorem not_containsBetaNat_of_not_ch (h : Cardinal.aleph.{0} 1 < 𝔠) :
    ¬ContainsBetaNat Space := by
  obtain ⟨B, hB, hBcard⟩ := exists_basis_card_le_aleph_one
  exact not_containsBetaNat_of_basis_lt_continuum hB (lt_of_le_of_lt hBcard h)

/-- Under `CH` (`𝔠 = ℵ₁`), `[0, 1]^{ω₁}` contains `{0, 1}^{ω₁}` and hence `βℕ`. -/
theorem containsBetaNat_of_ch (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ContainsBetaNat Space := by
  obtain ⟨⟨f, hf⟩⟩ := CantorCubeOmegaOne.containsBetaNat_of_ch h
  exact ⟨⟨fromCantor ∘ f, isClosedEmbedding_fromCantor.isEmbedding.comp hf⟩⟩

/-- Under `¬CH` (`𝔠 ≠ ℵ₁`), `[0, 1]^{ω₁}` contains no copy of `βℕ`. -/
theorem not_containsBetaNat_of_ne_ch (h : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) :
    ¬ContainsBetaNat Space :=
  not_containsBetaNat_of_not_ch (lt_of_le_of_ne Cardinal.aleph_one_le_continuum (Ne.symm h))

/-- Under `2^{ℵ₁} ≠ 𝔠`, `[0, 1]^{ω₁}` does not have cardinality at most `𝔠`. -/
theorem not_cardinalityAtMostContinuum_of_two_pow_aleph_one_ne
    (h : ¬((2 : Cardinal.{0}) ^ Cardinal.aleph.{0} 1 = 𝔠)) :
    ¬CardinalityAtMostContinuum Space := fun hle ↦
  CantorCubeOmegaOne.not_cardinalityAtMostContinuum_of_two_pow_aleph_one_ne h
    ((Cardinal.mk_le_of_injective isClosedEmbedding_fromCantor.injective).trans hle)

/-- Under `2^{ℵ₁} = 𝔠`, `[0, 1]^{ω₁}` has cardinality at most `𝔠`. -/
theorem cardinalityAtMostContinuum_of_two_pow_aleph_one
    (h2 : (2 : Cardinal.{0}) ^ Cardinal.aleph.{0} 1 = 𝔠) :
    CardinalityAtMostContinuum Space := by
  change #(OmegaOne → unitInterval) ≤ 𝔠
  rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id, mk_omegaOne, mk_unitInterval]
  refine le_of_eq ?_
  calc
    𝔠 ^ Cardinal.aleph.{0} 1 = (2 ^ ℵ₀) ^ Cardinal.aleph.{0} 1 := by rw [Cardinal.two_power_aleph0]
    _ = 2 ^ (ℵ₀ * Cardinal.aleph.{0} 1) := by rw [← Cardinal.power_mul]
    _ = 2 ^ Cardinal.aleph.{0} 1 := by
      rw [Cardinal.mul_eq_right Cardinal.aleph0_lt_aleph_one.le Cardinal.aleph0_lt_aleph_one.le
        Cardinal.aleph0_pos.ne']
    _ = 𝔠 := h2

/-- Under `2^{ℵ₁} = 𝔠`, `[0, 1]^{ω₁}` contains no copy of `βℕ`. -/
theorem not_containsBetaNat_of_two_pow_aleph_one
    (h2 : (2 : Cardinal.{0}) ^ Cardinal.aleph.{0} 1 = 𝔠) :
    ¬ContainsBetaNat Space := fun hβ ↦
  @CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum Space _ hβ
    (cardinalityAtMostContinuum_of_two_pow_aleph_one h2)

/-- `[0, 1]^{ω₁}` is sequentially compact if and only if `ℵ₁ < 𝔰`. -/
theorem seqCompactSpace_iff_aleph_one_lt_splittingNumber :
    SeqCompactSpace Space ↔ Cardinal.aleph.{0} 1 < splittingNumber := by
  constructor
  · intro hseq
    have : SeqCompactSpace CantorCubeOmegaOne.Space :=
      seqCompactSpace_of_isClosedEmbedding isClosedEmbedding_fromCantor
    exact CantorCubeOmegaOne.seqCompactSpace_iff_aleph_one_lt_splittingNumber.1 this
  · intro hlt
    have : SeqCompactSpace CantorCubeOmegaOne.Space :=
      CantorCubeOmegaOne.seqCompactSpace_iff_aleph_one_lt_splittingNumber.2 hlt
    obtain ⟨f, hf_cont, hf_surj⟩ := exists_continuous_surjective_from_cantor
    exact seqCompactSpace_of_continuous_surjective hf_cont hf_surj

/-- Under `𝔰 ≠ ℵ₁`, `[0, 1]^{ω₁}` is sequentially compact. -/
theorem seqCompactSpace_of_splittingNumber_ne_aleph_one
    (hs : ¬(splittingNumber = Cardinal.aleph.{0} 1)) : SeqCompactSpace Space :=
  seqCompactSpace_iff_aleph_one_lt_splittingNumber.2
    (lt_of_le_of_ne aleph_one_le_splittingNumber (Ne.symm hs))

/-- Under `𝔰 = ℵ₁`, `[0, 1]^{ω₁}` is not sequentially compact. -/
theorem not_seqCompactSpace_of_splittingNumber_eq_aleph_one
    (hs : splittingNumber = Cardinal.aleph.{0} 1) : ¬SeqCompactSpace Space := by
  rw [seqCompactSpace_iff_aleph_one_lt_splittingNumber, hs]
  exact lt_irrefl _

/-- Under `ℵ₁ < 𝔱`, `[0, 1]^{ω₁}` is sequentially compact. -/
theorem seqCompactSpace_of_aleph_one_lt_towerNumber
    (ht : Cardinal.aleph.{0} 1 < TopologyByExample.towerNumber) : SeqCompactSpace Space := by
  have : SeqCompactSpace CantorCubeOmegaOne.Space :=
    CantorCubeOmegaOne.seqCompactSpace_of_aleph_one_lt_towerNumber ht
  obtain ⟨f, hf_cont, hf_surj⟩ := exists_continuous_surjective_from_cantor
  exact seqCompactSpace_of_continuous_surjective hf_cont hf_surj

end TychonoffCubeOmegaOne

/-! ### Part 1.3: The Stone–Čech compactification `βD(ω₁)` (`Ultrafilter OmegaOne`) -/

namespace StoneCechOmegaOne

/-- The Stone–Čech compactification of the discrete space of cardinality `ℵ₁`, realized in `Type`
as `Ultrafilter OmegaOne`. -/
abbrev Space : Type := Ultrafilter OmegaOne

/-- `βD(ω₁)` is compact. -/
theorem compactSpace : CompactSpace Space := inferInstance

/-- `βD(ω₁)` is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- `βD(ω₁)` is nonempty. -/
theorem nonempty : Nonempty Space := ⟨pure ⊥⟩

/-- `βD(ω₁)` is nontrivial. -/
theorem nontrivial : Nontrivial Space :=
  ⟨⟨pure ⊥, pure (Order.succ (⊥ : OmegaOne)),
    fun h ↦ (Order.lt_succ (⊥ : OmegaOne)).ne (Ultrafilter.pure_injective h)⟩⟩

/-- `βD(ω₁)` is extremally disconnected. -/
theorem extremallyDisconnected : ExtremallyDisconnected Space :=
  extremallyDisconnected_ultrafilter OmegaOne

/-- `βD(ω₁)` is zero-dimensional (the basic ultrafilter sets form a clopen basis). -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace Space := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_ ultrafilterBasis_is_basis
  rintro _ ⟨S, rfl⟩
  exact ⟨ultrafilter_isClosed_basic S, ultrafilter_isOpen_basic S⟩

/-- `βD(ω₁)` is not connected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace Space := by
  have : ZeroDimensionalSpace Space := zeroDimensionalSpace
  have : Nontrivial Space := nontrivial
  exact not_preconnectedSpace_of_nontrivial

/-- `βD(ω₁)` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace Space :=
  not_scatteredSpace_ultrafilter OmegaOne

/-- `βD(ω₁)` does not satisfy the countable chain condition (`ω₁` isolated principal
ultrafilters). -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro h
  have hopen : ∀ α : OmegaOne, IsOpen ({(pure α : Space)} : Set Space) := by
    intro α
    have hEq : ({(pure α : Space)} : Set Space) = {u : Space | ({α} : Set OmegaOne) ∈ u} := by
      ext u
      simp only [mem_singleton_iff, mem_ofPred_eq]
      constructor
      · rintro rfl; exact mem_singleton α
      · intro hu; exact Ultrafilter.eq_of_le (Filter.le_pure_iff.2 hu)
    rw [hEq]
    exact ultrafilter_isOpen_basic {α}
  let U : OmegaOne → Set Space := fun α ↦ {pure α}
  have hU_inj : Injective U := fun _ _ heq ↦
    Ultrafilter.pure_injective (singleton_injective heq)
  have hcnt : (range U).Countable := h (range U)
    (forall_mem_range.2 fun α ↦ ⟨hopen α, singleton_nonempty _⟩)
    (by
      rintro _ ⟨α₁, rfl⟩ _ ⟨α₂, rfl⟩ hne
      exact disjoint_singleton.2 fun heq ↦ hne (congrArg singleton heq))
  have huniv : (Set.univ : Set OmegaOne).Countable :=
    countable_of_injective_of_countable_image hU_inj.injOn (by simpa only [image_univ] using hcnt)
  exact not_countable_univ huniv

/-- `βD(ω₁)` contains a copy of `βℕ`. -/
theorem containsBetaNat : ContainsBetaNat Space := by
  let c : ℕ ↪ OmegaOne := Infinite.natEmbedding OmegaOne
  let f : Ultrafilter ℕ → Space := fun u ↦ u.map c
  have hf_cont : Continuous f := by
    refine ultrafilterBasis_is_basis.continuous_iff.2 ?_
    rintro _ ⟨A, rfl⟩
    exact ultrafilter_isOpen_basic (c ⁻¹' A)
  have hf_inj : Injective f := by
    intro u v huv
    apply Ultrafilter.coe_injective
    ext A
    have hpre : c ⁻¹' (c '' A) = A := c.injective.preimage_image A
    have hmem : (c '' A ∈ f u) ↔ (c '' A ∈ f v) := by rw [huv]
    simp only [f, Ultrafilter.mem_map, hpre] at hmem
    exact hmem
  exact ⟨⟨f, (hf_cont.isClosedEmbedding hf_inj).isEmbedding⟩⟩

/-- `βD(ω₁)` is an F-space. -/
theorem fSpace : FSpace Space :=
  have : ExtremallyDisconnected Space := extremallyDisconnected
  CompactHausdorff.extremallyDisconnected_fSpace

/-- `βD(ω₁)` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence : ¬HasNontrivialConvergentSequence Space :=
  have : FSpace Space := fSpace
  CompactHausdorff.fSpace_completelyRegular_t2_not_hasNontrivialConvergentSequence

/-- Under `2^{ℵ₁} ≠ 𝔠`, `βD(ω₁)` does not have weight at most `𝔠`. -/
theorem not_weightAtMostContinuum_of_two_pow_aleph_one_ne
    (h2 : ¬((2 : Cardinal.{0}) ^ Cardinal.aleph.{0} 1 = 𝔠)) :
    ¬WeightAtMostContinuum Space := by
  intro hw
  obtain ⟨B, hB, hBcard⟩ := hw.out
  have hfin : ∀ S : Set OmegaOne, ∃ F : Finset B, {u : Space | S ∈ u} = ⋃ V ∈ F, V.val := by
    intro S
    have hcl : IsClosed {u : Space | S ∈ u} := ultrafilter_isClosed_basic S
    have hop : IsOpen {u : Space | S ∈ u} := ultrafilter_isOpen_basic S
    have hcov : ∀ u : {u : Space | S ∈ u}, ∃ V : B, u.val ∈ V.val ∧ V.val ⊆ {v | S ∈ v} := by
      intro u
      obtain ⟨V, hVB, huV, hVsub⟩ := hB.isOpen_iff.1 hop u.val u.property
      exact ⟨⟨V, hVB⟩, huV, hVsub⟩
    choose V hVmem hVsub using hcov
    obtain ⟨t, ht⟩ := hcl.isCompact.elim_finite_subcover
      (fun u : {u : Space | S ∈ u} ↦ (V u).val) (fun u ↦ hB.isOpen (V u).property)
      (fun u hu ↦ mem_iUnion.2 ⟨⟨u, hu⟩, hVmem ⟨u, hu⟩⟩)
    refine ⟨t.image V, Subset.antisymm ?_ ?_⟩
    · intro u hu
      obtain ⟨v, hvt, huv⟩ := mem_iUnion₂.1 (ht hu)
      exact mem_iUnion₂.2 ⟨V v, Finset.mem_image_of_mem V hvt, huv⟩
    · refine iUnion₂_subset fun W hW ↦ ?_
      rcases Finset.mem_image.1 hW with ⟨v, _, rfl⟩
      exact hVsub v
  choose F hF using hfin
  have hFinj : Injective F := by
    intro S₁ S₂ hEq
    have hset : {u : Space | S₁ ∈ u} = {u : Space | S₂ ∈ u} := by rw [hF S₁, hF S₂, hEq]
    ext α
    have hα : (pure α : Space) ∈ {u : Space | S₁ ∈ u} ↔ (pure α : Space) ∈ {u : Space | S₂ ∈ u} :=
      by rw [hset]
    simpa only [mem_ofPred_eq, Ultrafilter.mem_pure] using hα
  have hle : (2 : Cardinal.{0}) ^ Cardinal.aleph.{0} 1 ≤ 𝔠 := by
    calc
      (2 : Cardinal.{0}) ^ Cardinal.aleph.{0} 1 = #(Set OmegaOne) := by
        rw [Cardinal.mk_set, mk_omegaOne]
      _ ≤ #(Finset B) := Cardinal.mk_le_of_injective hFinj
      _ ≤ max ℵ₀ #B := mk_finset_le_max_aleph0
      _ ≤ 𝔠 := max_le Cardinal.aleph0_lt_continuum.le hBcard
  have hge : 𝔠 ≤ (2 : Cardinal.{0}) ^ Cardinal.aleph.{0} 1 := by
    rw [← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left (by norm_num) Cardinal.aleph0_lt_aleph_one.le
  exact h2 (le_antisymm hle hge)

/-- Under `2^{ℵ₁} = 𝔠`, `βD(ω₁)` has weight at most `𝔠`. -/
theorem weightAtMostContinuum_of_two_pow_aleph_one
    (h2 : (2 : Cardinal.{0}) ^ Cardinal.aleph.{0} 1 = 𝔠) : WeightAtMostContinuum Space := by
  refine ⟨⟨ultrafilterBasis OmegaOne, ultrafilterBasis_is_basis, ?_⟩⟩
  have hEq : ultrafilterBasis OmegaOne = range fun S : Set OmegaOne ↦ {u : Space | S ∈ u} := by
    ext U; simp only [ultrafilterBasis, mem_range]
  rw [hEq]
  calc
    #(range fun S : Set OmegaOne ↦ {u : Space | S ∈ u}) ≤ #(Set OmegaOne) := Cardinal.mk_range_le
    _ = 2 ^ #OmegaOne := Cardinal.mk_set
    _ = 2 ^ Cardinal.aleph.{0} 1 := by rw [mk_omegaOne]
    _ = 𝔠 := h2

end StoneCechOmegaOne

/-! ### Part 1.4: The Suslin double arrow (`SuslinDoubleArrow`) -/

namespace SuslinDoubleArrow

section StandardLine

variable (L : SuslinLine.StandardLine)

/-- The compact Suslin interval underlying the Suslin double arrow. -/
abbrev Base : Type := SuslinCantorCone.Height L

/-- The least point `(⊥, 1)` of the Suslin double arrow inside `Base L ×ₗ Bool`. -/
abbrev leftEnd : Base L ×ₗ Bool := toLex (⊥, true)

/-- The greatest point `(⊤, 0)` of the Suslin double arrow inside `Base L ×ₗ Bool`. -/
abbrev rightEnd : Base L ×ₗ Bool := toLex (⊤, false)

/-- In `Base L`, the bottom endpoint is strictly less than the top endpoint. -/
theorem bot_lt_top_base : (⊥ : Base L) < ⊤ :=
  SuslinCantorCone.default_lt_upper L

/-- The left endpoint of the Suslin double arrow lies below its right endpoint. -/
instance instFactLeftEndLeRightEnd : Fact (leftEnd L ≤ rightEnd L) :=
  ⟨toLex_le_toLex.2 (Or.inl (bot_lt_top_base L))⟩

/-- The Suslin double arrow: the closed interval `[(⊥, 1), (⊤, 0)]` in `Base L ×ₗ Bool`, living in
`Type`, equipped with its order topology. -/
abbrev Space : Type := Icc (leftEnd L) (rightEnd L)

/-- The Suslin double arrow carries its order topology. -/
instance instTopologicalSpace : TopologicalSpace (Space L) := Preorder.topology _

/-- The topology on the Suslin double arrow is its order topology. -/
instance instOrderTopology : OrderTopology (Space L) := ⟨rfl⟩

/-- `Base L` is densely ordered (as a closed interval of a densely ordered line). -/
instance instDenselyOrderedBase : DenselyOrdered (Base L) := inferInstance

/-- `Base L` is first countable (being an order-connected subset of first-countable `L.Reduced`). -/
instance instFirstCountableBase : FirstCountableTopology (Base L) :=
  OrdConnected.firstCountableTopology exists_countable_cofinal_Iio exists_countable_coinitial_Ioi

/-- Membership characterization for the Suslin double arrow inside `Base L ×ₗ Bool`. -/
theorem mem_iff {x : Base L} {b : Bool} :
    toLex (x, b) ∈ Icc (leftEnd L) (rightEnd L) ↔ (⊥ < x ∨ b = true) ∧ (x < ⊤ ∨ b = false) := by
  have h0 : ⊥ < x ∨ ⊥ = x := bot_le.lt_or_eq
  have h1 : x < ⊤ ∨ x = ⊤ := le_top.lt_or_eq
  simp only [mem_Icc, toLex_le_toLex]
  cases b <;> simp (config := { decide := true }) <;> tauto

/-- Lower-arrow point `(x, false)` for `⊥ < x`. -/
def lower (x : Base L) (hx : ⊥ < x) : Space L :=
  ⟨toLex (x, false), (mem_iff L).2 (by simp [hx])⟩

/-- Upper-arrow point `(x, true)` for `x < ⊤`. -/
def upper (x : Base L) (hx : x < ⊤) : Space L :=
  ⟨toLex (x, true), (mem_iff L).2 (by simp [hx])⟩

/-- Every point of the Suslin double arrow is either a lower-arrow or an upper-arrow point. -/
@[elab_as_elim]
theorem induction {motive : Space L → Prop} (lower : ∀ x hx, motive (lower L x hx))
    (upper : ∀ x hx, motive (upper L x hx)) (p : Space L) : motive p := by
  obtain ⟨q, hq⟩ := p
  obtain ⟨⟨x, b⟩, rfl⟩ := toLex.surjective q
  cases b
  · exact lower x (by simpa only [Bool.false_eq_true, or_false] using ((mem_iff L).1 hq).1)
  · exact upper x (by simpa only [Bool.true_eq_false, or_false] using ((mem_iff L).1 hq).2)

/-- The projection `(x, b) ↦ x` from the Suslin double arrow onto `Base L`. -/
def proj (p : Space L) : Base L := (ofLex (p : Base L ×ₗ Bool)).1

@[simp] theorem proj_lower {x : Base L} {hx : ⊥ < x} : proj L (lower L x hx) = x := rfl
@[simp] theorem proj_upper {x : Base L} {hx : x < ⊤} : proj L (upper L x hx) = x := rfl

@[simp] theorem lower_lt_lower {x y : Base L} {hx : ⊥ < x} {hy : ⊥ < y} :
    lower L x hx < lower L y hy ↔ x < y := by
  change toLex (x, false) < toLex (y, false) ↔ x < y; simp only [toLex_lt_toLex, lt_self_iff_false,
      and_false, or_false]

@[simp] theorem upper_lt_upper {x y : Base L} {hx : x < ⊤} {hy : y < ⊤} :
    upper L x hx < upper L y hy ↔ x < y := by
  change toLex (x, true) < toLex (y, true) ↔ x < y; simp only [toLex_lt_toLex, lt_self_iff_false,
      and_false, or_false]

@[simp] theorem lower_lt_upper {x y : Base L} {hx : ⊥ < x} {hy : y < ⊤} :
    lower L x hx < upper L y hy ↔ x ≤ y := by
  change toLex (x, false) < toLex (y, true) ↔ x ≤ y
  rw [toLex_lt_toLex]; simp only [Bool.false_lt_true, and_true, le_iff_lt_or_eq]

@[simp] theorem upper_lt_lower {x y : Base L} {hx : x < ⊤} {hy : ⊥ < y} :
    upper L x hx < lower L y hy ↔ x < y := by
  change toLex (x, true) < toLex (y, false) ↔ x < y; simp only [toLex_lt_toLex,
      or_iff_left_iff_imp, isEmpty_Prop, not_and, not_lt, Bool.le_true, implies_true,
      IsEmpty.forall_iff]

@[simp] theorem lower_le_lower {x y : Base L} {hx : ⊥ < x} {hy : ⊥ < y} :
    lower L x hx ≤ lower L y hy ↔ x ≤ y := by
  change toLex (x, false) ≤ toLex (y, false) ↔ x ≤ y
  rw [toLex_le_toLex]; simp only [Std.le_refl, and_true, le_iff_lt_or_eq]

@[simp] theorem upper_le_upper {x y : Base L} {hx : x < ⊤} {hy : y < ⊤} :
    upper L x hx ≤ upper L y hy ↔ x ≤ y := by
  change toLex (x, true) ≤ toLex (y, true) ↔ x ≤ y
  rw [toLex_le_toLex]; simp only [Std.le_refl, and_true, le_iff_lt_or_eq]

@[simp] theorem lower_le_upper {x y : Base L} {hx : ⊥ < x} {hy : y < ⊤} :
    lower L x hx ≤ upper L y hy ↔ x ≤ y := by
  change toLex (x, false) ≤ toLex (y, true) ↔ x ≤ y
  rw [toLex_le_toLex]; simp only [le_iff_lt_or_eq, Bool.false_lt_true, Bool.false_eq_true,
      or_false, and_true]

@[simp] theorem upper_le_lower {x y : Base L} {hx : x < ⊤} {hy : ⊥ < y} :
    upper L x hx ≤ lower L y hy ↔ x < y := by
  change toLex (x, true) ≤ toLex (y, false) ↔ x < y; simp only [toLex_le_toLex,
      or_iff_left_iff_imp, isEmpty_Prop, not_and, not_le, Bool.false_lt_true, implies_true,
      IsEmpty.forall_iff]

/-- `(x, false)` is immediately below `(x, true)`. -/
theorem lower_covBy_upper {x : Base L} {hx : ⊥ < x} {hx' : x < ⊤} :
    lower L x hx ⋖ upper L x hx' := by
  have h : toLex (x, false) ⋖ toLex (x, true) := toLex_covBy_toLex_iff.2 (Or.inl ⟨rfl, by simp⟩)
  exact ⟨h.1, fun _ h₁ h₂ ↦ h.2 h₁ h₂⟩

/-- The projection onto `Base L` is monotone. -/
theorem monotone_proj : Monotone (proj L) := fun _ _ h ↦ monotone_fst_ofLex h

/-- The projection onto `Base L` is surjective. -/
theorem surjective_proj : Surjective (proj L) := fun x ↦ by
  rcases (bot_le (a := x)).lt_or_eq with hx | hx
  · exact ⟨lower L x hx, rfl⟩
  · exact ⟨upper L ⊥ (bot_lt_top_base L), hx⟩

/-- The projection onto `Base L` is continuous. -/
theorem continuous_proj : Continuous (proj L) :=
  (monotone_proj L).continuous_of_surjective (surjective_proj L)

/-- A point with strictly smaller projection is strictly smaller. -/
theorem lt_of_proj_lt {p q : Space L} (h : proj L p < proj L q) : p < q :=
  lt_of_not_ge fun h' ↦ (monotone_proj L h').not_gt h

/-- The Suslin double arrow is compact. -/
theorem compactSpace : CompactSpace (Space L) := inferInstance

/-- The Suslin double arrow is Hausdorff. -/
theorem t2Space : T2Space (Space L) := inferInstance

/-- The Suslin double arrow is nonempty. -/
theorem nonempty : Nonempty (Space L) := ⟨upper L ⊥ (bot_lt_top_base L)⟩

/-- The Suslin double arrow is nontrivial. -/
theorem nontrivial : Nontrivial (Space L) :=
  ⟨⟨upper L ⊥ (bot_lt_top_base L), lower L ⊤ (bot_lt_top_base L),
    (upper_lt_lower L |>.2 (bot_lt_top_base L)).ne⟩⟩

/-- The Suslin double arrow is linearly orderable. -/
theorem exists_linearOrder_orderTopology :
    ∃ o : LinearOrder (Space L), @OrderTopology (Space L) _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

/-- The Suslin double arrow is first countable. -/
instance instFirstCountableTopology : FirstCountableTopology (Space L) :=
  OrdConnected.firstCountableTopology
    (ProdLex.exists_countable_cofinal_Iio exists_countable_cofinal_Iio
      exists_countable_cofinal_Iio_of_countable)
    (ProdLex.exists_countable_coinitial_Ioi exists_countable_coinitial_Ioi
      exists_countable_coinitial_Ioi_of_countable)

/-- Between any two distinct points of the Suslin double arrow there is a jump `(z, 0) ⋖ (z, 1)`. -/
theorem exists_covBy_between {p q : Space L} (h : p < q) :
    ∃ c d, p ≤ c ∧ c ⋖ d ∧ d ≤ q := by
  rcases (monotone_proj L h.le).lt_or_eq with hpq | hpq
  · obtain ⟨z, hpz, hzq⟩ := exists_between hpq
    have h0 : ⊥ < z := bot_le.trans_lt hpz
    have h1 : z < ⊤ := hzq.trans_le le_top
    refine ⟨lower L z h0, upper L z h1, ?_, lower_covBy_upper L, ?_⟩
    · induction p using induction L <;> simp only [proj_lower, proj_upper] at hpz <;>
        simp [hpz, hpz.le]
    · induction q using induction L <;> simp only [proj_lower, proj_upper] at hzq <;>
        simp [hzq, hzq.le]
  · induction p using induction L with
    | lower x hx =>
      induction q using induction L with
      | lower y hy => exact absurd hpq ((lower_lt_lower L).1 h).ne
      | upper y hy =>
        obtain rfl : x = y := hpq
        exact ⟨_, _, le_rfl, lower_covBy_upper L, le_rfl⟩
    | upper x hx =>
      induction q using induction L with
      | lower y hy => exact absurd hpq ((upper_lt_lower L).1 h).ne
      | upper y hy => exact absurd hpq ((upper_lt_upper L).1 h).ne

/-- The Suslin double arrow is totally separated. -/
instance instTotallySeparatedSpace : TotallySeparatedSpace (Space L) :=
  totallySeparatedSpace_of_exists_covBy fun _ _ ↦ exists_covBy_between L

/-- The Suslin double arrow is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace (Space L) := inferInstance

/-- The Suslin double arrow is not connected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace (Space L) := by
  have : Nontrivial (Space L) := nontrivial L
  exact not_preconnectedSpace_of_nontrivial

/-- Every nonempty open set in the Suslin double arrow contains the preimage of a nonempty open
interval of `Base L`. -/
private theorem exists_proj_preimage_Ioo_subset {U : Set (Space L)} (hUo : IsOpen U)
    (hUne : U.Nonempty) : ∃ a b : Base L, a < b ∧ proj L ⁻¹' Ioo a b ⊆ U := by
  obtain ⟨p, hpU⟩ := hUne
  induction p using induction L with
  | lower x hx =>
    obtain ⟨l, hl, hlU⟩ := exists_Ioc_subset_of_mem_nhds (hUo.mem_nhds hpU)
      ⟨upper L ⊥ (bot_lt_top_base L), by simpa using hx⟩
    have hlx : proj L l < x := by induction l using induction L <;> simpa using hl
    refine ⟨proj L l, x, hlx, fun q hq ↦ hlU ⟨lt_of_proj_lt L hq.1, ?_⟩⟩
    exact (lt_of_proj_lt L (by simpa using hq.2)).le
  | upper x hx =>
    obtain ⟨u, hu, huU⟩ := exists_Ico_subset_of_mem_nhds (hUo.mem_nhds hpU)
      ⟨lower L ⊤ (bot_lt_top_base L), by simpa using hx⟩
    have hxu : x < proj L u := by induction u using induction L <;> simpa using hu
    refine ⟨x, proj L u, hxu, fun q hq ↦ huU ⟨?_, lt_of_proj_lt L hq.2⟩⟩
    exact (lt_of_proj_lt L (by simpa using hq.1)).le

/-- The Suslin double arrow satisfies the countable chain condition. -/
theorem countableChainCondition :
    ∀ S : Set (Set (Space L)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  classical
  intro S hS hdisj
  choose a b hab hsub using fun s : S ↦
    exists_proj_preimage_Ioo_subset L (hS s.val s.property).1 (hS s.val s.property).2
  let J : S → Set L.Reduced := fun s ↦ Ioo (a s).val (b s).val
  have hJne : ∀ s : S, (J s).Nonempty := fun s ↦ nonempty_Ioo.2 (hab s)
  have hJdisj : Pairwise fun s₁ s₂ : S ↦ Disjoint (J s₁) (J s₂) := by
    intro s₁ s₂ hne
    rw [disjoint_left]
    intro r hr₁ hr₂
    have hrB : r ∈ Icc (default : L.Reduced) (SuslinCantorCone.upper L) :=
      ⟨(a s₁).property.1.trans hr₁.1.le, hr₁.2.le.trans (b s₁).property.2⟩
    let z : Base L := ⟨r, hrB⟩
    obtain ⟨q, hq⟩ := surjective_proj L z
    have hq₁ : q ∈ s₁.val := hsub s₁ (by rw [mem_preimage, hq]; exact hr₁)
    have hq₂ : q ∈ s₂.val := hsub s₂ (by rw [mem_preimage, hq]; exact hr₂)
    exact (disjoint_left.1 (hdisj s₁.property s₂.property (Subtype.coe_ne_coe.2 hne))) hq₁ hq₂
  have hJinj : Injective J := fun s₁ s₂ hEq ↦ by
    by_contra hne
    obtain ⟨r, hr⟩ := hJne s₁
    exact (disjoint_left.1 (hJdisj hne)) hr (hEq ▸ hr)
  have hcnt : (range J).Countable := L.reduced_ccc (range J)
    (forall_mem_range.2 fun s ↦ ⟨isOpen_Ioo, hJne s⟩)
    (by rintro _ ⟨s₁, rfl⟩ _ ⟨s₂, rfl⟩ hne; exact hJdisj fun h ↦ hne (congrArg J h))
  exact Set.countable_coe_iff.1 (countable_univ_iff.1 (by
    have hpre : (J ⁻¹' range J).Countable := hcnt.preimage hJinj
    rwa [preimage_range] at hpre))

/-- The Suslin double arrow is not separable (it maps continuously onto the nonseparable Suslin
interval). -/
theorem not_separableSpace : ¬SeparableSpace (Space L) := fun _ ↦
  SuslinCantorCone.height_not_separable L
    ((surjective_proj L).denseRange.separableSpace (continuous_proj L))

/-- The Suslin double arrow is not scattered (it has no isolated points). -/
theorem not_scatteredSpace : ¬ScatteredSpace (Space L) := fun h ↦ by
  refine univ_nonempty.ne_empty (h.eq_empty_of_preperfect Set.univ ?_)
  rw [preperfect_iff_nhds]
  intro p _ U hU
  obtain ⟨V, hVU, hVo, hpV⟩ := mem_nhds_iff.1 hU
  induction p using induction L with
  | lower x hx =>
    obtain ⟨l, hl, hlV⟩ := exists_Ioc_subset_of_mem_nhds (hVo.mem_nhds hpV)
      ⟨upper L ⊥ (bot_lt_top_base L), by simpa using hx⟩
    have hlx : proj L l < x := by induction l using induction L <;> simpa using hl
    obtain ⟨z, hlz, hzx⟩ := exists_between hlx
    have hz0 : ⊥ < z := bot_le.trans_lt hlz
    refine ⟨lower L z hz0, ⟨hVU (hlV ⟨lt_of_proj_lt L hlz, ?_⟩), mem_univ _⟩, ?_⟩
    · exact ((lower_le_lower L).2 hzx.le)
    · exact ((lower_lt_lower L).2 hzx).ne
  | upper x hx =>
    obtain ⟨u, hu, huV⟩ := exists_Ico_subset_of_mem_nhds (hVo.mem_nhds hpV)
      ⟨lower L ⊤ (bot_lt_top_base L), by simpa using hx⟩
    have hxu : x < proj L u := by induction u using induction L <;> simpa using hu
    obtain ⟨z, hxz, hzu⟩ := exists_between hxu
    have hz1 : z < ⊤ := hzu.trans_le le_top
    refine ⟨upper L z hz1, ⟨hVU (huV ⟨?_, lt_of_proj_lt L hzu⟩), mem_univ _⟩, ?_⟩
    · exact ((upper_le_upper L).2 hxz.le)
    · exact ((upper_lt_upper L).2 hxz).ne'

/-- The Suslin double arrow has cardinality at most `𝔠` (Arhangel'skiĭ's theorem). -/
theorem cardinalityAtMostContinuum : CardinalityAtMostContinuum (Space L) :=
  CompactHausdorff.arhangelskii_firstCountable_compact_t2

/-- The Suslin double arrow has weight at most `𝔠`. -/
theorem weightAtMostContinuum : WeightAtMostContinuum (Space L) :=
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight (cardinalityAtMostContinuum L)

/-- The Suslin double arrow is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace (Space L) :=
  CompactHausdorff.compact_linearlyOrderable_firstCountable_hereditarilyParacompact
    (exists_linearOrder_orderTopology L)

/-- The Suslin double arrow is perfectly normal. -/
theorem perfectlyNormalSpace : PerfectlyNormalSpace (Space L) :=
  have : HereditarilyParacompactSpace (Space L) := hereditarilyParacompactSpace L
  CompactHausdorff.hereditarilyParacompact_ccc_normal_t1_perfectlyNormal
    (countableChainCondition L)

/-- The Suslin double arrow is completely normal. -/
theorem completelyNormalSpace : CompletelyNormalSpace (Space L) := inferInstance

/-- The Suslin double arrow is not metrizable. -/
theorem not_metrizableSpace : ¬MetrizableSpace (Space L) := fun _ ↦ by
  let := TopologicalSpace.metrizableSpaceMetric (Space L)
  exact not_separableSpace L inferInstance

end StandardLine

/-- The conditional Suslin double arrow built from `ExistsBinarySouslinTree`. -/
abbrev ConditionalSpace (h : SuslinLine.ExistsBinarySouslinTree) : Type :=
  Space (SuslinLine.chosenLine h)

namespace Conditional

variable {h : SuslinLine.ExistsBinarySouslinTree}

/-- The conditional Suslin double arrow is compact. -/
theorem compactSpace : CompactSpace (ConditionalSpace h) :=
  SuslinDoubleArrow.compactSpace (SuslinLine.chosenLine h)

/-- The conditional Suslin double arrow is Hausdorff. -/
theorem t2Space : T2Space (ConditionalSpace h) :=
  SuslinDoubleArrow.t2Space (SuslinLine.chosenLine h)

/-- The conditional Suslin double arrow is nonempty. -/
theorem nonempty : Nonempty (ConditionalSpace h) :=
  SuslinDoubleArrow.nonempty (SuslinLine.chosenLine h)

/-- The conditional Suslin double arrow is nontrivial. -/
theorem nontrivial : Nontrivial (ConditionalSpace h) :=
  SuslinDoubleArrow.nontrivial (SuslinLine.chosenLine h)

/-- The conditional Suslin double arrow is linearly orderable. -/
theorem exists_linearOrder_orderTopology :
    ∃ o : LinearOrder (ConditionalSpace h),
      @OrderTopology (ConditionalSpace h) _ o.toPreorder :=
  SuslinDoubleArrow.exists_linearOrder_orderTopology (SuslinLine.chosenLine h)

/-- The conditional Suslin double arrow is first countable. -/
theorem firstCountableTopology : FirstCountableTopology (ConditionalSpace h) :=
  SuslinDoubleArrow.instFirstCountableTopology (SuslinLine.chosenLine h)

/-- The conditional Suslin double arrow is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace (ConditionalSpace h) :=
  SuslinDoubleArrow.zeroDimensionalSpace (SuslinLine.chosenLine h)

/-- The conditional Suslin double arrow is not connected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace (ConditionalSpace h) :=
  SuslinDoubleArrow.not_preconnectedSpace (SuslinLine.chosenLine h)

/-- The conditional Suslin double arrow satisfies the countable chain condition. -/
theorem countableChainCondition :
    ∀ S : Set (Set (ConditionalSpace h)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  SuslinDoubleArrow.countableChainCondition (SuslinLine.chosenLine h)

/-- The conditional Suslin double arrow is not separable. -/
theorem not_separableSpace : ¬SeparableSpace (ConditionalSpace h) :=
  SuslinDoubleArrow.not_separableSpace (SuslinLine.chosenLine h)

/-- The conditional Suslin double arrow is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace (ConditionalSpace h) :=
  SuslinDoubleArrow.not_scatteredSpace (SuslinLine.chosenLine h)

/-- The conditional Suslin double arrow is perfectly normal. -/
theorem perfectlyNormalSpace : PerfectlyNormalSpace (ConditionalSpace h) :=
  SuslinDoubleArrow.perfectlyNormalSpace (SuslinLine.chosenLine h)

end Conditional

end SuslinDoubleArrow

/-! ### Part 2: Conditional exclusion theorems -/

namespace CompactHausdorff

/-! #### 2.1: Cardinality lower bound `2^{ℵ₁}` for non-sequentially-compact compacta, and CH -/

/-- In a compact Hausdorff space, if a sequence `x : ℕ → X` has no convergent subsequence, then
every infinite `A ⊆ ℕ` contains two infinite subsets `A₀, A₁ ⊆ A` whose images under `x` have
disjoint closures. -/
private theorem exists_disjoint_closure_split_of_no_conv_subseq {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] {x : ℕ → X}
    (hno : ∀ (y : X) (φ : ℕ → ℕ), StrictMono φ → ¬Tendsto (x ∘ φ) atTop (𝓝 y))
    {A : Set ℕ} (hA : A.Infinite) :
    ∃ A₀ A₁ : Set ℕ, A₀ ⊆ A ∧ A₁ ⊆ A ∧ A₀.Infinite ∧ A₁.Infinite ∧
      Disjoint (closure (x '' A₀)) (closure (x '' A₁)) := by
  classical
  let e : ℕ → ℕ := Nat.nth (· ∈ A)
  have he_mono : StrictMono e := Nat.nth_strictMono hA
  have he_mem : ∀ k, e k ∈ A := Nat.nth_mem_of_infinite hA
  obtain ⟨p₀, -, hp₀⟩ := isCompact_univ.exists_clusterPt (f := Filter.map (x ∘ e) atTop)
    (le_principal_iff.2 univ_mem)
  have htwo : ∃ p₁ : X, p₁ ≠ p₀ ∧ MapClusterPt p₁ atTop (x ∘ e) := by
    by_contra hall
    push Not at hall
    refine hno p₀ e he_mono ?_
    rw [tendsto_nhds]
    intro W hWo hp₀W
    by_contra hnot
    change ¬∀ᶠ k in atTop, x (e k) ∈ W at hnot
    rw [Filter.not_eventually] at hnot
    let S : Set ℕ := {k : ℕ | x (e k) ∉ W}
    have hSinf : S.Infinite := infinite_of_forall_exists_gt fun m ↦ by
      obtain ⟨k, hk, hxk⟩ := Filter.frequently_atTop.1 hnot (m + 1)
      exact ⟨k, hxk, by omega⟩
    let ψ : ℕ → ℕ := Nat.nth (· ∈ S)
    have hψ_mono : StrictMono ψ := Nat.nth_strictMono hSinf
    have hψ_mem : ∀ m, x (e (ψ m)) ∈ Wᶜ := Nat.nth_mem_of_infinite hSinf
    obtain ⟨p₁, hp₁W, hp₁⟩ := hWo.isClosed_compl.isCompact.exists_clusterPt
      (f := Filter.map (x ∘ e ∘ ψ) atTop)
      (le_principal_iff.2 (mem_map.2 (Eventually.of_forall hψ_mem)))
    have hne : p₁ ≠ p₀ := fun h ↦ hp₁W (h ▸ hp₀W)
    refine hall p₁ hne ?_
    rw [mapClusterPt_iff_frequently]
    intro U hU
    have hfreq := mapClusterPt_iff_frequently.1 hp₁ U hU
    rw [Filter.frequently_atTop] at hfreq ⊢
    intro N
    obtain ⟨m, hm, hxm⟩ := hfreq N
    exact ⟨ψ m, hm.trans (hψ_mono.id_le m), hxm⟩
  obtain ⟨p₁, hp₁₀, hp₁⟩ := htwo
  obtain ⟨V₀, V₁, hV₀o, hV₁o, hp₀V₀, hp₁V₁, hVdisj⟩ := t2_separation hp₁₀.symm
  obtain ⟨K₀, hK₀nhd, hK₀c, hK₀V₀⟩ := exists_mem_nhds_isClosed_subset (hV₀o.mem_nhds hp₀V₀)
  obtain ⟨U₀, hU₀K₀, hU₀o, hp₀U₀⟩ := mem_nhds_iff.1 hK₀nhd
  obtain ⟨K₁, hK₁nhd, hK₁c, hK₁V₁⟩ := exists_mem_nhds_isClosed_subset (hV₁o.mem_nhds hp₁V₁)
  obtain ⟨U₁, hU₁K₁, hU₁o, hp₁U₁⟩ := mem_nhds_iff.1 hK₁nhd
  let A₀ : Set ℕ := {n ∈ A | x n ∈ U₀}
  let A₁ : Set ℕ := {n ∈ A | x n ∈ U₁}
  have hA₀inf : A₀.Infinite := by
    have hfreq := mapClusterPt_iff_frequently.1 hp₀ U₀ (hU₀o.mem_nhds hp₀U₀)
    refine infinite_of_forall_exists_gt fun m ↦ ?_
    obtain ⟨k, hk, hxk⟩ := Filter.frequently_atTop.1 hfreq (m + 1)
    exact ⟨e k, ⟨he_mem k, hxk⟩, lt_of_lt_of_le (Nat.lt_succ_self m) (hk.trans (he_mono.id_le k))⟩
  have hA₁inf : A₁.Infinite := by
    have hfreq := mapClusterPt_iff_frequently.1 hp₁ U₁ (hU₁o.mem_nhds hp₁U₁)
    refine infinite_of_forall_exists_gt fun m ↦ ?_
    obtain ⟨k, hk, hxk⟩ := Filter.frequently_atTop.1 hfreq (m + 1)
    exact ⟨e k, ⟨he_mem k, hxk⟩, lt_of_lt_of_le (Nat.lt_succ_self m) (hk.trans (he_mono.id_le k))⟩
  have hcl₀ : closure (x '' A₀) ⊆ V₀ :=
    (closure_mono (by rintro _ ⟨n, hn, rfl⟩; exact hn.2)).trans
      ((closure_minimal hU₀K₀ hK₀c).trans hK₀V₀)
  have hcl₁ : closure (x '' A₁) ⊆ V₁ :=
    (closure_mono (by rintro _ ⟨n, hn, rfl⟩; exact hn.2)).trans
      ((closure_minimal hU₁K₁ hK₁c).trans hK₁V₁)
  exact ⟨A₀, A₁, fun _ h ↦ h.1, fun _ h ↦ h.1, hA₀inf, hA₁inf, hVdisj.mono hcl₀ hcl₁⟩

/-- **ZFC cardinality lower bound for non-sequentially-compact compacta**: every compact Hausdorff
space that is not sequentially compact has cardinality at least `2^{ℵ₁}`. -/
theorem two_pow_aleph_one_le_mk_of_compact_t2_not_seqCompact {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hns : ¬SeqCompactSpace X) :
    (2 : Cardinal.{u}) ^ Cardinal.aleph.{u} 1 ≤ #X := by
  classical
  have hseq : ∃ x : ℕ → X, ∀ (y : X) (φ : ℕ → ℕ), StrictMono φ → ¬Tendsto (x ∘ φ) atTop (𝓝 y) := by
    by_contra h
    push Not at h
    apply hns
    rw [seqCompactSpace_iff]
    intro x _
    obtain ⟨y, φ, hφ, hy⟩ := h x
    exact ⟨y, mem_univ y, φ, hφ, hy⟩
  obtain ⟨x, hxno⟩ := hseq
  let restrict : OmegaOne → (OmegaOne → Bool) → (OmegaOne → Bool) :=
    fun α f β ↦ if β < α then f β else false
  let splitPair : Set ℕ → Set ℕ × Set ℕ := fun B ↦
    if hB : B.Infinite then
      let h := exists_disjoint_closure_split_of_no_conv_subseq hxno hB
      (h.choose, h.choose_spec.choose)
    else (∅, ∅)
  have hsplit_spec : ∀ {B : Set ℕ}, B.Infinite →
      (splitPair B).1 ⊆ B ∧ (splitPair B).2 ⊆ B ∧
      (splitPair B).1.Infinite ∧ (splitPair B).2.Infinite ∧
      Disjoint (closure (x '' (splitPair B).1)) (closure (x '' (splitPair B).2)) := by
    intro B hB
    dsimp only [splitPair]
    rw [dite_eq_left_of_eq_true (eq_true hB)]
    exact (exists_disjoint_closure_split_of_no_conv_subseq hxno hB).choose_spec.choose_spec
  let A : OmegaOne → (OmegaOne → Bool) → Set ℕ :=
    wellFounded_lt.fix fun α rec f ↦
      let f' := restrict α f
      if h0 : α = ⊥ then Set.univ
      else if hsucc : ∃ β : OmegaOne, α = Order.succ β then
        let β := hsucc.choose
        have hβα : β < α := hsucc.choose_spec ▸ Order.lt_succ β
        let B := rec β hβα f'
        if f' β then (splitPair B).2 else (splitPair B).1
      else
        let T : Iio α → Set ℕ := fun β ↦ rec β.val β.property f'
        if h : (∀ β : Iio α, (T β).Infinite) ∧ (∀ β₁ β₂ : Iio α, β₁ ≤ β₂ → T β₂ ⊆* T β₁) then
          have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
          (exists_infinite_forall_almostSubset h.1 h.2).choose
        else ∅
  have hA_dep : ∀ (α : OmegaOne) (f g : OmegaOne → Bool),
      (∀ β < α, f β = g β) → A α f = A α g := by
    intro α f g hfg
    have hres : restrict α f = restrict α g := by
      funext β
      dsimp only [restrict]
      split_ifs with hβα
      · exact hfg β hβα
      · rfl
    dsimp only [A]
    rw [WellFounded.fix_eq]
    simp only [hres]
  have hA_succ : ∀ (β : OmegaOne) (f : OmegaOne → Bool),
      A (Order.succ β) f = if f β then (splitPair (A β f)).2 else (splitPair (A β f)).1 := by
    intro β f
    have h0 : Order.succ β ≠ ⊥ := (Order.lt_succ β).ne_bot
    have hsucc : ∃ γ : OmegaOne, Order.succ β = Order.succ γ := ⟨β, rfl⟩
    have hγ : hsucc.choose = β := Order.succ_injective hsucc.choose_spec.symm
    have hres : A β (restrict (Order.succ β) f) = A β f :=
      hA_dep β _ _ fun δ hδ ↦ by
        simp only [restrict, hδ.trans (Order.lt_succ β), ↓reduceIte]
    have hfβ : restrict (Order.succ β) f β = f β := by
      simp only [restrict, Order.lt_succ β, ↓reduceIte]
    dsimp only [A]
    rw [WellFounded.fix_eq, dite_eq_right_of_eq_false (eq_false h0),
      dite_eq_left_of_eq_true (eq_true hsucc)]
    simp only [hγ, hfβ]
    change (if f β then (splitPair (A β (restrict (Order.succ β) f))).2
        else (splitPair (A β (restrict (Order.succ β) f))).1) = _
    rw [hres]
  have hA_props : ∀ (α : OmegaOne) (f : OmegaOne → Bool),
      (A α f).Infinite ∧ ∀ β ≤ α, A α f ⊆* A β f := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      intro f
      by_cases h0 : α = ⊥
      · subst h0
        have hEq : A ⊥ f = Set.univ := by
          dsimp only [A]; rw [WellFounded.fix_eq]; simp only [↓reduceDIte]
        rw [hEq]
        exact ⟨infinite_univ, fun β hβ ↦ by
          have : β = ⊥ := le_bot_iff.1 hβ
          subst this; exact hEq.symm ▸ AlmostSubset.rfl⟩
      · by_cases hsucc : ∃ β : OmegaOne, α = Order.succ β
        · rcases hsucc with ⟨β, rfl⟩
          have hβα : β < Order.succ β := Order.lt_succ β
          have hβih := ih β hβα f
          have hsp := hsplit_spec hβih.1
          rw [hA_succ β f]
          refine ⟨?_, fun γ hγ ↦ ?_⟩
          · cases f β
            · exact hsp.2.2.1
            · exact hsp.2.2.2.1
          rcases hγ.eq_or_lt with rfl | hγlt
          · exact (hA_succ β f).symm ▸ AlmostSubset.rfl
          · have hγβ : γ ≤ β := Order.le_of_lt_succ hγlt
            have hsub : (if f β then (splitPair (A β f)).2 else (splitPair (A β f)).1) ⊆ A β f := by
              cases f β
              · exact hsp.1
              · exact hsp.2.1
            exact (almostSubset_of_subset hsub).trans (hβih.2 γ hγβ)
        · have hres_eq : ∀ β : Iio α, A β.val (restrict α f) = A β.val f := fun β ↦
            hA_dep β.val _ _ fun δ hδ ↦ by
              simp only [restrict, hδ.trans β.property, ↓reduceIte]
          have hok : (∀ β : Iio α, (A β.val (restrict α f)).Infinite) ∧
              (∀ β₁ β₂ : Iio α, β₁ ≤ β₂ → A β₂.val (restrict α f) ⊆* A β₁.val (restrict α f)) :=
            ⟨fun β ↦ (ih β.val β.property (restrict α f)).1,
             fun β₁ β₂ hle ↦ (ih β₂.val β₂.property (restrict α f)).2 β₁.val hle⟩
          have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
          have hAeq : A α f = (exists_infinite_forall_almostSubset hok.1 hok.2).choose := by
            dsimp only [A]
            rw [WellFounded.fix_eq, dite_eq_right_of_eq_false (eq_false h0),
              dite_eq_right_of_eq_false (eq_false hsucc)]
            exact dite_eq_left_of_eq_true (eq_true hok)
          have hspec := (exists_infinite_forall_almostSubset hok.1 hok.2).choose_spec
          rw [hAeq]
          refine ⟨hspec.1, fun β hβ ↦ ?_⟩
          rcases hβ.eq_or_lt with rfl | hβlt
          · exact hAeq.symm ▸ AlmostSubset.rfl
          · simpa only [hres_eq ⟨β, hβlt⟩] using hspec.2 ⟨β, hβlt⟩
  -- For any `B ⊆ ℕ`, let `K B` be the tail cluster set `⋂ n, closure (x '' (B ∩ Ici n))`.
  let K : Set ℕ → Set X := fun B ↦ ⋂ n : ℕ, closure (x '' (B ∩ Ici n))
  have hK_closed : ∀ B : Set ℕ, IsClosed (K B) := fun _ ↦ isClosed_iInter fun _ ↦ isClosed_closure
  have hK_nonempty : ∀ {B : Set ℕ}, B.Infinite → (K B).Nonempty := fun {B} hB ↦ by
    refine IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n : ℕ ↦ closure (x '' (B ∩ Ici n)))
      (fun n ↦ closure_mono (image_mono
        (inter_subset_inter_right B (Ici_subset_Ici.2 (Nat.le_succ n)))))
      (fun n ↦ ?_) (isClosed_closure.isCompact) (fun _ ↦ isClosed_closure)
    obtain ⟨k, hkB, hkn⟩ := hB.exists_gt n
    exact ⟨x k, subset_closure ⟨k, ⟨hkB, hkn.le⟩, rfl⟩⟩
  have hK_mono : ∀ {B C : Set ℕ}, B ⊆* C → K B ⊆ K C := by
    intro B C hBC y hy
    rw [mem_iInter] at hy ⊢
    intro m
    obtain ⟨N, hN⟩ := hBC.bddAbove
    have hsub : B ∩ Ici (max m (N + 1)) ⊆ C ∩ Ici m := by
      intro n ⟨hnB, hnle⟩
      refine ⟨?_, (le_max_left m (N + 1)).trans hnle⟩
      by_contra hnC
      have hleN : n ≤ N := hN ⟨hnB, hnC⟩
      have hgeN : N + 1 ≤ n := (le_max_right m (N + 1)).trans hnle
      omega
    exact closure_mono (image_mono hsub) (hy (max m (N + 1)))
  have hK_sub_closure : ∀ B : Set ℕ, K B ⊆ closure (x '' B) := fun B y hy ↦
    closure_mono (image_mono inter_subset_left) (mem_iInter.1 hy 0)
  have hbranch : ∀ f : OmegaOne → Bool, (⋂ α : OmegaOne, K (A α f)).Nonempty := fun f ↦
    IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (fun α : OmegaOne ↦ K (A α f))
      (fun α₁ α₂ ↦ ⟨max α₁ α₂,
        hK_mono ((hA_props (max α₁ α₂) f).2 α₁ (le_max_left _ _)),
        hK_mono ((hA_props (max α₁ α₂) f).2 α₂ (le_max_right _ _))⟩)
      (fun α ↦ hK_nonempty (hA_props α f).1)
      (fun α ↦ (hK_closed (A α f)).isCompact)
      (fun α ↦ hK_closed (A α f))
  choose y hy using hbranch
  have hy_inj : Injective y := by
    intro f g hfg
    by_contra hne
    have hdiff : {α : OmegaOne | f α ≠ g α}.Nonempty := by
      by_contra hemp
      rw [not_nonempty_iff_eq_empty] at hemp
      apply hne
      funext α
      by_contra hα
      have : α ∈ {α : OmegaOne | f α ≠ g α} := hα
      rw [hemp] at this
      exact this
    let γ : OmegaOne := wellFounded_lt.min _ hdiff
    have hγne : f γ ≠ g γ := wellFounded_lt.min_mem _ hdiff
    have hlt_eq : ∀ β < γ, f β = g β := fun β hβ ↦ by
      by_contra hβne
      exact wellFounded_lt.not_lt_min _ hβne hβ
    have hAγ : A γ f = A γ g := hA_dep γ f g hlt_eq
    have hsp := hsplit_spec (hA_props γ f).1
    have hyf : y f ∈ closure (x '' A (Order.succ γ) f) :=
      hK_sub_closure _ (mem_iInter.1 (hy f) (Order.succ γ))
    have hyg : y g ∈ closure (x '' A (Order.succ γ) g) :=
      hK_sub_closure _ (mem_iInter.1 (hy g) (Order.succ γ))
    rw [hA_succ γ f] at hyf
    rw [hA_succ γ g, ← hAγ] at hyg
    rw [hfg] at hyf
    cases hfγ : f γ <;> cases hgγ : g γ
    · exact hγne (hfγ.trans hgγ.symm)
    · simp only [hfγ, hgγ, Bool.false_eq_true, ↓reduceIte] at hyf hyg
      exact (disjoint_left.1 hsp.2.2.2.2) hyf hyg
    · simp only [hfγ, hgγ, Bool.false_eq_true, ↓reduceIte] at hyf hyg
      exact (disjoint_left.1 hsp.2.2.2.2) hyg hyf
    · exact hγne (hfγ.trans hgγ.symm)
  have hlift : Cardinal.lift.{u, 0} #(OmegaOne → Bool) ≤ Cardinal.lift.{0, u} #X :=
    Cardinal.lift_mk_le'.2 ⟨⟨y, hy_inj⟩⟩
  rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_bool, mk_omegaOne,
    Cardinal.lift_uzero, Cardinal.lift_power, Cardinal.lift_ofNat, Cardinal.lift_aleph,
    Ordinal.lift_one] at hlift
  exact hlift

/-- **CH exclusion theorem**: under the Continuum Hypothesis (`𝔠 = ℵ₁`), every compact Hausdorff
space of cardinality at most `𝔠` is sequentially compact. -/
theorem ch_compact_t2_cardAtMostContinuum_sequentiallyCompact {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hCH : Cardinal.continuum.{0} = Cardinal.aleph.{0} 1)
    (hcard : CardinalityAtMostContinuum X) : SeqCompactSpace X := by
  by_contra hns
  have h1 : (2 : Cardinal.{u}) ^ Cardinal.aleph.{u} 1 ≤ #X :=
    two_pow_aleph_one_le_mk_of_compact_t2_not_seqCompact hns
  have hCHu : (𝔠 : Cardinal.{u}) = Cardinal.aleph.{u} 1 := by
    have := congrArg Cardinal.lift.{u, 0} hCH
    simpa only [lift_continuum, lift_aleph, Ordinal.lift_one] using this
  have h2 : (2 : Cardinal.{u}) ^ (𝔠 : Cardinal.{u}) ≤ 𝔠 := by
    rw [hCHu]
    exact h1.trans (hCHu ▸ hcard)
  exact not_lt_of_ge h2 (Cardinal.cantor 𝔠)

/-! #### 2.2: CH exclusion for extremally disconnected compacta of weight `≤ 𝔠` -/

/-- **ZFC weight lower bound for non-ccc extremally disconnected compacta**: any topological basis
`B` of a compact extremally disconnected space failing ccc satisfies `2^{ℵ₁} ≤ #(Finset B)`. -/
theorem two_pow_aleph_one_le_mk_finset_basis_of_compact_ed_not_ccc {X : Type u}
    [TopologicalSpace X] [CompactSpace X] [ExtremallyDisconnected X]
    {B : Set (Set X)} (hB : IsTopologicalBasis B)
    (hnccc : ¬∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    (2 : Cardinal.{u}) ^ Cardinal.aleph.{u} 1 ≤ #(Finset B) := by
  classical
  push Not at hnccc
  obtain ⟨S, hS, hSdisj, hSnc⟩ := hnccc
  have hS_aleph1 : Cardinal.aleph.{u} 1 ≤ #S := by
    have hlt : Cardinal.aleph0 < #S := by
      rwa [Cardinal.aleph0_lt_mk_iff, not_countable_iff.symm, Set.countable_coe_iff]
    rw [← Cardinal.succ_aleph0]
    exact Order.succ_le_of_lt hlt
  have hmk_le : Cardinal.lift.{u, 0} #OmegaOne ≤ Cardinal.lift.{0, u} #S := by
    rw [mk_omegaOne, Cardinal.lift_uzero, Cardinal.lift_aleph, Ordinal.lift_one]
    exact hS_aleph1
  obtain ⟨⟨Usub, hUsub_inj⟩⟩ := Cardinal.lift_mk_le'.1 hmk_le
  let U : OmegaOne → Set X := fun α ↦ (Usub α).val
  have hUo : ∀ α, IsOpen (U α) := fun α ↦ (hS _ (Usub α).property).1
  have hUne : ∀ α, (U α).Nonempty := fun α ↦ (hS _ (Usub α).property).2
  have hUdisj : Pairwise fun α β ↦ Disjoint (U α) (U β) := fun α β hne ↦
    hSdisj (Usub α).property (Usub β).property fun h ↦ hne (hUsub_inj (Subtype.ext h))
  let W : Set OmegaOne → Set X := fun A ↦ closure (⋃ α ∈ A, U α)
  have hW_clopen : ∀ A : Set OmegaOne, IsClopen (W A) := fun A ↦
    ⟨isClosed_closure, ExtremallyDisconnected.open_closure _ (isOpen_biUnion fun α _ ↦ hUo α)⟩
  have hW_inj : Injective W := by
    intro A₁ A₂ hEq
    ext α
    constructor
    · intro hα₁
      by_contra hα₂
      have hdisj : Disjoint (U α) (⋃ β ∈ A₂, U β) := by
        rw [disjoint_left]
        intro x hxα hxU
        rcases mem_iUnion₂.1 hxU with ⟨β, hβ₂, hxβ⟩
        have hne : α ≠ β := fun h ↦ hα₂ (h ▸ hβ₂)
        exact (disjoint_left.1 (hUdisj hne)) hxα hxβ
      obtain ⟨x, hxα⟩ := hUne α
      have hxW : x ∈ W A₂ := hEq ▸ subset_closure (mem_iUnion₂.2 ⟨α, hα₁, hxα⟩)
      obtain ⟨y, hyα, hyU⟩ := mem_closure_iff.1 hxW (U α) (hUo α) hxα
      exact (disjoint_left.1 hdisj) hyα hyU
    · intro hα₂
      by_contra hα₁
      have hdisj : Disjoint (U α) (⋃ β ∈ A₁, U β) := by
        rw [disjoint_left]
        intro x hxα hxU
        rcases mem_iUnion₂.1 hxU with ⟨β, hβ₁, hxβ⟩
        have hne : α ≠ β := fun h ↦ hα₁ (h ▸ hβ₁)
        exact (disjoint_left.1 (hUdisj hne)) hxα hxβ
      obtain ⟨x, hxα⟩ := hUne α
      have hxW : x ∈ W A₁ := hEq.symm ▸ subset_closure (mem_iUnion₂.2 ⟨α, hα₂, hxα⟩)
      obtain ⟨y, hyα, hyU⟩ := mem_closure_iff.1 hxW (U α) (hUo α) hxα
      exact (disjoint_left.1 hdisj) hyα hyU
  have hfin : ∀ A : Set OmegaOne, ∃ F : Finset B, W A = ⋃ V ∈ F, V.val := by
    intro A
    have hcl := hW_clopen A
    have hcov : ∀ x : W A, ∃ V : B, x.val ∈ V.val ∧ V.val ⊆ W A := by
      intro x
      obtain ⟨V, hVB, hxV, hVsub⟩ := hB.isOpen_iff.1 hcl.isOpen x.val x.property
      exact ⟨⟨V, hVB⟩, hxV, hVsub⟩
    choose V hVmem hVsub using hcov
    obtain ⟨t, ht⟩ := hcl.isClosed.isCompact.elim_finite_subcover
      (fun x : W A ↦ (V x).val) (fun x ↦ hB.isOpen (V x).property)
      (fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, hVmem ⟨x, hx⟩⟩)
    refine ⟨t.image V, Subset.antisymm ?_ ?_⟩
    · intro x hx
      obtain ⟨y, hyt, hxy⟩ := mem_iUnion₂.1 (ht hx)
      exact mem_iUnion₂.2 ⟨V y, Finset.mem_image_of_mem V hyt, hxy⟩
    · refine iUnion₂_subset fun G hG ↦ ?_
      rcases Finset.mem_image.1 hG with ⟨y, _, rfl⟩
      exact hVsub y
  choose F hF using hfin
  have hFinj : Injective F := fun A₁ A₂ hEq ↦ hW_inj (by rw [hF A₁, hF A₂, hEq])
  have hlift : Cardinal.lift.{u, 0} #(Set OmegaOne) ≤ Cardinal.lift.{0, u} #(Finset B) :=
    Cardinal.lift_mk_le'.2 ⟨⟨F, hFinj⟩⟩
  rw [Cardinal.mk_set, mk_omegaOne, Cardinal.lift_uzero, Cardinal.lift_power, Cardinal.lift_ofNat,
    Cardinal.lift_aleph, Ordinal.lift_one] at hlift
  exact hlift

/-- **CH exclusion theorem**: under the Continuum Hypothesis (`𝔠 = ℵ₁`), every extremally
disconnected compact space of weight at most `𝔠` satisfies the countable chain condition. -/
theorem ch_compact_t2_extremallyDisconnected_weightAtMostContinuum_ccc {X : Type u}
    [TopologicalSpace X] [CompactSpace X] [ExtremallyDisconnected X]
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph.{0} 1)
    (hw : WeightAtMostContinuum X) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  by_contra hnccc
  obtain ⟨B, hB, hBcard⟩ := hw.out
  have h1 := two_pow_aleph_one_le_mk_finset_basis_of_compact_ed_not_ccc hB hnccc
  have h2 : #(Finset B) ≤ 𝔠 :=
    mk_finset_le_max_aleph0.trans (max_le Cardinal.aleph0_lt_continuum.le hBcard)
  have hCHu : (𝔠 : Cardinal.{u}) = Cardinal.aleph.{u} 1 := by
    have := congrArg Cardinal.lift.{u, 0} hCH
    simpa only [lift_continuum, lift_aleph, Ordinal.lift_one] using this
  have h3 : (2 : Cardinal.{u}) ^ (𝔠 : Cardinal.{u}) ≤ 𝔠 := by
    rw [hCHu]
    exact h1.trans (hCHu ▸ h2)
  exact not_lt_of_ge h3 (Cardinal.cantor 𝔠)

/-! #### 2.3: `MA(ℵ₁)` excludes nonseparable ccc compact linearly orderable spaces -/

/-- Every uncountable subset of `OmegaOne` receives a strictly monotone map from `OmegaOne`. -/
private theorem exists_strictMono_omegaOne_of_uncountable {B : Set OmegaOne} (hB : ¬B.Countable) :
    ∃ β : OmegaOne → OmegaOne, StrictMono β ∧ ∀ γ, β γ ∈ B := by
  classical
  have hgt : ∀ m : OmegaOne, ∃ b ∈ B, m < b := by
    intro m
    by_contra h
    push Not at h
    exact hB ((OmegaOne.countable_Iic m).mono fun b hb ↦ h b hb)
  let β : OmegaOne → OmegaOne := wellFounded_lt.fix fun γ rec ↦
    let S : Set OmegaOne := range fun δ : Iio γ ↦ rec δ.val δ.property
    have hSc : S.Countable := by
      have : Countable (Iio γ) := (OmegaOne.countable_Iio γ).to_subtype
      exact countable_range _
    let m : OmegaOne := (OmegaOne.bddAbove_of_countable hSc).choose
    (hgt m).choose
  have hspec : ∀ γ : OmegaOne, β γ ∈ B ∧ ∀ δ < γ, β δ < β γ := by
    intro γ
    let S : Set OmegaOne := range fun δ : Iio γ ↦ β δ.val
    have hSc : S.Countable := by
      have : Countable (Iio γ) := (OmegaOne.countable_Iio γ).to_subtype
      exact countable_range _
    let m : OmegaOne := (OmegaOne.bddAbove_of_countable hSc).choose
    have hm : ∀ x ∈ S, x ≤ m := (OmegaOne.bddAbove_of_countable hSc).choose_spec
    have hβ_eq : β γ = (hgt m).choose := by
      dsimp only [β]
      rw [WellFounded.fix_eq]
    have hch := (hgt m).choose_spec
    rw [← hβ_eq] at hch
    refine ⟨hch.1, fun δ hδ ↦ lt_of_le_of_lt (hm (β δ) ⟨⟨δ, hδ⟩, rfl⟩) hch.2⟩
  exact ⟨β, fun _ _ h ↦ (hspec _).2 _ h, fun γ ↦ (hspec γ).1⟩

/-- The set of countable ordinals of even parity is uncountable. -/
private theorem not_countable_even_omegaOne :
    ¬{α : OmegaOne | OmegaOne.toOrd α % 2 = 0}.Countable := by
  intro hc
  let E : Set OmegaOne := {α : OmegaOne | OmegaOne.toOrd α % 2 = 0}
  let O : Set OmegaOne := {α : OmegaOne | OmegaOne.toOrd α % 2 = 1}
  have hO_sub : O ⊆ Order.succ ⁻¹' E := by
    intro α hα
    change OmegaOne.toOrd (Order.succ α) % 2 = 0
    rw [OmegaOne.toOrd_succ, Ordinal.add_one_mod_two, hα]
    norm_num
  have hOc : O.Countable := (hc.preimage Order.succ_injective).mono hO_sub
  have huniv : (Set.univ : Set OmegaOne) ⊆ E ∪ O := fun α _ ↦
    Ordinal.mod_two_eq_zero_or_one (OmegaOne.toOrd α)
  exact not_countable_univ ((hc.union hOc).mono huniv)

/-- A ccc linearly ordered space admits no strictly monotone map from `OmegaOne`. -/
private theorem not_exists_strictMono_omegaOne_of_ccc {X : Type u} [LinearOrder X]
    [TopologicalSpace X] [OrderTopology X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (q : OmegaOne → X) (hq : StrictMono q) : False := by
  let E : Set OmegaOne := {α : OmegaOne | OmegaOne.toOrd α % 2 = 0}
  let U : OmegaOne → Set X := fun α ↦ Ioo (q α) (q (Order.succ (Order.succ α)))
  have hUne : ∀ α, (U α).Nonempty := fun α ↦
    ⟨q (Order.succ α), hq (Order.lt_succ α), hq (Order.lt_succ (Order.succ α))⟩
  have hstep : ∀ {α β : OmegaOne}, α ∈ E → β ∈ E → α < β → Order.succ (Order.succ α) ≤ β := by
    intro α β hα hβ hlt
    have hne : Order.succ α ≠ β := by
      intro heq
      have h1 : OmegaOne.toOrd (Order.succ α) % 2 = 1 := by
        rw [OmegaOne.toOrd_succ, Ordinal.add_one_mod_two, hα, zero_add]
        exact Ordinal.mod_eq_of_lt one_lt_two
      rw [heq, hβ] at h1
      exact zero_ne_one h1
    have hlt' : Order.succ α < β := (Order.succ_le_of_lt hlt).lt_of_ne hne
    exact Order.succ_le_of_lt hlt'
  have hUdisj : ∀ α ∈ E, ∀ β ∈ E, α ≠ β → Disjoint (U α) (U β) := by
    intro α hα β hβ hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · rw [disjoint_left]
      intro x hxα hxβ
      exact not_lt_of_ge ((hq.monotone (hstep hα hβ hlt)).trans hxβ.1.le) hxα.2
    · rw [disjoint_left]
      intro x hxα hxβ
      exact not_lt_of_ge ((hq.monotone (hstep hβ hα hgt)).trans hxα.1.le) hxβ.2
  have hUinj : InjOn U E := fun α hα β hβ hEq ↦ by
    by_contra hne
    obtain ⟨x, hx⟩ := hUne α
    exact (disjoint_left.1 (hUdisj α hα β hβ hne)) hx (hEq ▸ hx)
  have hcnt : (U '' E).Countable := hccc (U '' E)
    (by rintro _ ⟨α, _, rfl⟩; exact ⟨isOpen_Ioo, hUne α⟩)
    (by
      rintro _ ⟨α, hα, rfl⟩ _ ⟨β, hβ, rfl⟩ hne
      exact hUdisj α hα β hβ fun h ↦ hne (congrArg U h))
  exact not_countable_even_omegaOne (countable_of_injective_of_countable_image hUinj hcnt)

/-- In any linear order, if `z` lies between `a` and `c`, then `z` lies between `a` and `b` or
between `b` and `c`. -/
private theorem mem_Icc_min_max_or {α : Type*} [LinearOrder α] {a b c z : α}
    (h1 : min a c ≤ z) (h2 : z ≤ max a c) :
    (min a b ≤ z ∧ z ≤ max a b) ∨ (min b c ≤ z ∧ z ≤ max b c) := by
  rcases le_total z b with hzb | hbz
  · rcases le_total a c with hac | hca
    · rw [min_eq_left hac] at h1
      exact Or.inl ⟨(min_le_left _ _).trans h1, hzb.trans (le_max_right _ _)⟩
    · rw [min_eq_right hca] at h1
      exact Or.inr ⟨(min_le_right _ _).trans h1, hzb.trans (le_max_left _ _)⟩
  · rcases le_total a c with hac | hca
    · rw [max_eq_right hac] at h2
      exact Or.inr ⟨(min_le_left _ _).trans hbz, h2.trans (le_max_right _ _)⟩
    · rw [max_eq_left hca] at h2
      exact Or.inl ⟨(min_le_right _ _).trans hbz, h2.trans (le_max_left _ _)⟩

/-- Wrapper for a subtype carrying a custom forcing preorder without colliding with `Subtype`'s
inherited order instances. -/
private structure ForcedNode {α : Type} (Q : α → Prop) where
  val : α
  prop : Q val

private theorem ForcedNode.ext_val {α : Type} {Q : α → Prop} {a b : ForcedNode Q}
    (h : a.val = b.val) : a = b := by
  cases a; cases b; cases h; rfl

/-- From a nowhere-separable open subset `O` of a linearly ordered topological space, build an
`ω₁`-indexed tree of nonempty open order-convex sets `C α` with witnesses `p α ∈ C α`. -/
private theorem exists_open_convex_tree_of_nowhere_separable {X : Type u} [LinearOrder X]
    [TopologicalSpace X] [OrderTopology X] {O : Set X} (hOo : IsOpen O) (hOne : O.Nonempty)
    (hOnowhere : ∀ V ⊆ O, IsOpen V → V.Nonempty → ¬SeparableSpace V) :
    ∃ (p : OmegaOne → X) (C : OmegaOne → Set X),
      (∀ α, IsOpen (C α)) ∧ (∀ α, p α ∈ C α) ∧ (∀ α, (C α).OrdConnected) ∧
      (∀ {β α : OmegaOne}, β < α → p β ∉ C α) ∧
      (∀ {β α : OmegaOne}, β < α → (C α ∩ C β).Nonempty → C α ⊆ C β) := by
  classical
  have hstep : ∀ E : Set X, E ⊆ O → E.Countable → (O \ closure E).Nonempty := by
    intro E hEO hEc
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
    have hsepO : SeparableSpace O := by
      refine ⟨⟨Subtype.val ⁻¹' E, hEc.preimage Subtype.val_injective, ?_⟩⟩
      rw [dense_iff_inter_open]
      intro U hUo ⟨⟨y, hyO⟩, hyU⟩
      obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hUo
      have hycl : y ∈ closure E := hemp hyO
      obtain ⟨z, ⟨hzV, hzO⟩, hzE⟩ := mem_closure_iff.1 hycl (V ∩ O) (hVo.inter hOo) ⟨hyU, hyO⟩
      exact ⟨⟨z, hzO⟩, hzV, hzE⟩
    exact hOnowhere O Subset.rfl hOo hOne hsepO
  let p : OmegaOne → X :=
    wellFounded_lt.fix fun α rec ↦
      let E : Set X := range fun β : Iio α ↦ rec β.val β.property
      if h : E ⊆ O ∧ E.Countable then (hstep E h.1 h.2).choose else hOne.some
  have hp_spec : ∀ α : OmegaOne, p α ∈ O ∧ p α ∉ closure (p '' Iio α) := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      let E : Set X := range fun β : Iio α ↦ p β.val
      have hEeq : E = p '' Iio α := by
        ext x
        simp only [E, mem_range, mem_image, mem_Iio, Subtype.exists, exists_prop]
      have hEO : E ⊆ O := by
        rintro _ ⟨β, rfl⟩
        exact (ih β.val β.property).1
      have hEc : E.Countable := by
        have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
        exact countable_range _
      have hp_eq : p α = (hstep E hEO hEc).choose := by
        dsimp only [p]
        rw [WellFounded.fix_eq]
        exact dite_eq_left_of_eq_true (eq_true ⟨hEO, hEc⟩)
      rw [hp_eq, ← hEeq]
      exact (hstep E hEO hEc).choose_spec
  let W : OmegaOne → Set X := fun α ↦ O \ closure (p '' Iio α)
  have hWo : ∀ α, IsOpen (W α) := fun α ↦ hOo.sdiff isClosed_closure
  have hpW : ∀ α, p α ∈ W α := fun α ↦ hp_spec α
  have hW_anti : ∀ {β α : OmegaOne}, β ≤ α → W α ⊆ W β := fun {β α} hle x ⟨hxO, hxnot⟩ ↦
    ⟨hxO, fun hxβ ↦ hxnot (closure_mono (image_mono (Iio_subset_Iio hle)) hxβ)⟩
  have hp_notW : ∀ {β α : OmegaOne}, β < α → p β ∉ W α := fun {β α} hlt hmem ↦
    hmem.2 (subset_closure ⟨β, hlt, rfl⟩)
  let C : OmegaOne → Set X := fun α ↦
    {y : X | ∀ z : X, min (p α) y ≤ z → z ≤ max (p α) y → z ∈ W α}
  have hpC : ∀ α, p α ∈ C α := fun α z h1 h2 ↦ by
    have hzeq : z = p α := le_antisymm (by simpa using h2) (by simpa using h1)
    exact hzeq ▸ hpW α
  have hCW : ∀ α, C α ⊆ W α := fun α y hy ↦ hy y (min_le_right _ _) (le_max_right _ _)
  have hC_ordConn : ∀ α, (C α).OrdConnected := fun α ↦
    ⟨fun y₁ hy₁ y₂ hy₂ w ⟨h1w, hw2⟩ z hz1 hz2 ↦ by
      rcases le_total (p α) w with hpw | hwp
      · have hzw : z ≤ w := by simpa only [max_eq_right hpw] using hz2
        have hpz : p α ≤ z := by simpa only [min_eq_left hpw] using hz1
        exact hy₂ z (le_trans (min_le_left _ _) hpz)
          (le_trans hzw (le_trans hw2 (le_max_right _ _)))
      · have hwz : w ≤ z := by simpa only [min_eq_right hwp] using hz1
        have hzp : z ≤ p α := by simpa only [max_eq_left hwp] using hz2
        exact hy₁ z (le_trans (min_le_right _ _) (le_trans h1w hwz))
          (le_trans hzp (le_max_left _ _))⟩
  have hCo : ∀ α, IsOpen (C α) := fun α ↦ by
    rw [isOpen_iff_mem_nhds]
    intro y hyC
    have hJ : ∃ J : Set X, J ∈ 𝓝 y ∧ J ⊆ W α ∧ J.OrdConnected := by
      rcases orderTopology_nhds_cases ((hWo α).mem_nhds (hCW α hyC)) with
          huniv | ⟨a, hay, haW⟩ | ⟨b, hyb, hbW⟩ | ⟨a, b, hay, hyb, habW⟩
      · exact ⟨Set.univ, univ_mem, fun z _ ↦ huniv z, ordConnected_univ⟩
      · exact ⟨Ioi a, isOpen_Ioi.mem_nhds hay, haW, ordConnected_Ioi⟩
      · exact ⟨Iio b, isOpen_Iio.mem_nhds hyb, hbW, ordConnected_Iio⟩
      · exact ⟨Ioo a b, isOpen_Ioo.mem_nhds ⟨hay, hyb⟩, habW, ordConnected_Ioo⟩
    obtain ⟨J, hJnhd, hJW, hJconn⟩ := hJ
    refine mem_of_superset hJnhd fun y' hy' z hz1 hz2 ↦ ?_
    have hyJ : y ∈ J := mem_of_mem_nhds hJnhd
    rcases mem_Icc_min_max_or (b := y) hz1 hz2 with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact hyC z h1 h2
    · rcases le_total y y' with hyy' | hy'y
      · exact hJW (hJconn.out hyJ hy' ⟨by simpa only [min_eq_left hyy'] using h1,
          by simpa only [max_eq_right hyy'] using h2⟩)
      · exact hJW (hJconn.out hy' hyJ ⟨by simpa only [min_eq_right hy'y] using h1,
          by simpa only [max_eq_left hy'y] using h2⟩)
  have htree : ∀ {β α : OmegaOne}, β < α → (C α ∩ C β).Nonempty → C α ⊆ C β := by
    rintro β α hlt ⟨w, hwα, hwβ⟩ y hyα z hz1 hz2
    rcases mem_Icc_min_max_or (b := w) hz1 hz2 with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact hwβ z h1 h2
    · rcases le_total w y with hwy | hyw
      · exact hW_anti hlt.le (hCW α ((hC_ordConn α).out hwα hyα
          ⟨by simpa only [min_eq_left hwy] using h1, by simpa only [max_eq_right hwy] using h2⟩))
      · exact hW_anti hlt.le (hCW α ((hC_ordConn α).out hyα hwα
          ⟨by simpa only [min_eq_right hyw] using h1, by simpa only [max_eq_left hyw] using h2⟩))
  exact ⟨p, C, hCo, hpC, hC_ordConn, fun hlt hmem ↦ hp_notW hlt (hCW _ hmem), htree⟩

/-- **`MA(ℵ₁)` excludes Suslin lines and Suslin compacta**: under `MA(ℵ₁)`, every linearly
orderable space satisfying the countable chain condition is separable (in particular every compact
Hausdorff linearly orderable ccc space is separable). -/
theorem maAlephOne_compact_t2_linearlyOrderable_ccc_separable {X : Type u} [TopologicalSpace X]
    (hMA : MartinsAxiomKappa (Cardinal.aleph.{0} 1))
    (ho : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    SeparableSpace X := by
  classical
  rcases ho with ⟨o, ho⟩
  let := o
  by_contra hns
  obtain ⟨O, hOo, hOne, hOnowhere⟩ := exists_open_nowhere_separable_of_ccc hccc hns
  obtain ⟨p, C, hCo, hpC, hC_ordConn, hp_notC, htree⟩ :=
    exists_open_convex_tree_of_nowhere_separable hOo hOne hOnowhere
  have hle_of_sub : ∀ {α β : OmegaOne}, C α ⊆ C β → β ≤ α := by
    intro α β hsub
    by_contra hgt
    exact hp_notC (lt_of_not_ge hgt) (hsub (hpC α))
  have hC_inj : Injective C := fun α β hEq ↦
    le_antisymm (hle_of_sub hEq.symm.subset) (hle_of_sub hEq.subset)
  let Alive : OmegaOne → Prop := fun α ↦ ¬{η : OmegaOne | C η ⊆ C α}.Countable
  -- Every uncountable subset `S` of `OmegaOne` contains an `Alive` element.
  have hexists_alive : ∀ S : Set OmegaOne, ¬S.Countable → ∃ α ∈ S, Alive α := by
    intro S hSnc
    let M : Set OmegaOne := {η ∈ S | ∀ β ∈ S, β < η → ¬C η ⊆ C β}
    have hMdisj : ∀ η₁ ∈ M, ∀ η₂ ∈ M, η₁ ≠ η₂ → Disjoint (C η₁) (C η₂) := by
      intro η₁ h₁ η₂ h₂ hne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · rw [disjoint_left]
        intro x hx₁ hx₂
        exact h₂.2 η₁ h₁.1 hlt (htree hlt ⟨x, hx₂, hx₁⟩)
      · rw [disjoint_left]
        intro x hx₁ hx₂
        exact h₁.2 η₂ h₂.1 hgt (htree hgt ⟨x, hx₁, hx₂⟩)
    have hMc : M.Countable := by
      have hcnt : (C '' M).Countable := hccc (C '' M)
        (by rintro _ ⟨η, _, rfl⟩; exact ⟨hCo η, ⟨p η, hpC η⟩⟩)
        (by
          rintro _ ⟨η₁, h₁, rfl⟩ _ ⟨η₂, h₂, rfl⟩ hne
          exact hMdisj η₁ h₁ η₂ h₂ fun h ↦ hne (congrArg C h))
      exact countable_of_injective_of_countable_image hC_inj.injOn hcnt
    have hcov : S ⊆ ⋃ η ∈ M, {ξ ∈ S | C ξ ⊆ C η} := by
      intro ξ hξS
      let T : Set OmegaOne := {β ∈ S | C ξ ⊆ C β}
      have hTne : T.Nonempty := ⟨ξ, hξS, Subset.rfl⟩
      let η : OmegaOne := wellFounded_lt.min T hTne
      have hηT : η ∈ T := wellFounded_lt.min_mem T hTne
      have hηM : η ∈ M := ⟨hηT.1, fun β hβS hlt hsub ↦
        wellFounded_lt.not_lt_min T ⟨hβS, hηT.2.trans hsub⟩ hlt⟩
      exact mem_iUnion₂.2 ⟨η, hηM, hξS, hηT.2⟩
    by_contra hno
    push Not at hno
    have hSc : S.Countable := (hMc.biUnion fun η hηM ↦
      (not_not.1 (hno η hηM.1)).mono fun _ (h : _ ∈ {ξ ∈ S | C ξ ⊆ C η}) ↦ h.2).mono hcov
    exact hSnc hSc
  -- Forcing poset `P` of `Alive` nodes ordered by reverse inclusion of `C`.
  let P : Type := ForcedNode Alive
  let instPreP : Preorder P :=
    { le := fun a b ↦ C b.val ⊆ C a.val
      le_refl := fun _ ↦ Subset.rfl
      le_trans := fun _ _ _ h1 h2 ↦ h2.trans h1 }
  have hPne : Nonempty P := by
    obtain ⟨α, -, hα⟩ := hexists_alive Set.univ (fun hc ↦ not_countable_univ hc)
    exact ⟨⟨α, hα⟩⟩
  have hPccc : SetTheory.CCC P := by
    intro A hA
    have hAdisj : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → Disjoint (C a.val) (C b.val) := by
      intro a ha b hb hne
      have hval_ne : a.val ≠ b.val := fun h ↦ hne (ForcedNode.ext_val h)
      rcases lt_or_gt_of_ne hval_ne with hlt | hgt
      · rw [disjoint_left]
        intro x hxa hxb
        have hsub : C b.val ⊆ C a.val := htree hlt ⟨x, hxb, hxa⟩
        exact hA a ha b hb hne ⟨b, hsub, Subset.rfl⟩
      · rw [disjoint_left]
        intro x hxa hxb
        have hsub : C a.val ⊆ C b.val := htree hgt ⟨x, hxa, hxb⟩
        exact hA a ha b hb hne ⟨a, Subset.rfl, hsub⟩
    have hmap_inj : Injective (fun a : P ↦ C a.val) := fun a b h ↦ ForcedNode.ext_val (hC_inj h)
    have hcnt : ((fun a : P ↦ C a.val) '' A).Countable := hccc _
      (by rintro _ ⟨a, _, rfl⟩; exact ⟨hCo a.val, ⟨p a.val, hpC a.val⟩⟩)
      (by
        rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ hne
        exact hAdisj a ha b hb fun h ↦ hne (congrArg (fun q : P ↦ C q.val) h))
    exact countable_of_injective_of_countable_image hmap_inj.injOn hcnt
  let D : OmegaOne → Set P := fun γ ↦ {a : P | γ < a.val}
  have hD_prop : ∀ d ∈ range D, IsUpperSet d ∧ IsCofinal d := by
    rintro _ ⟨γ, rfl⟩
    refine ⟨fun a b hab hγa ↦ lt_of_lt_of_le hγa (hle_of_sub hab), fun a ↦ ?_⟩
    let S : Set OmegaOne := {η : OmegaOne | γ < η ∧ C η ⊆ C a.val}
    have hSnc : ¬S.Countable := fun hSc ↦ a.prop <|
      (hSc.union (OmegaOne.countable_Iic γ)).mono fun η hη ↦ by
        rcases lt_or_ge γ η with hlt | hge
        · exact Or.inl ⟨hlt, hη⟩
        · exact Or.inr hge
    obtain ⟨η, ⟨hγη, hηsub⟩, hηalive⟩ := hexists_alive S hSnc
    exact ⟨⟨η, hηalive⟩, hγη, hηsub⟩
  have hDcard : #(range D) ≤ Cardinal.aleph.{0} 1 :=
    Cardinal.mk_range_le.trans_eq mk_omegaOne
  obtain ⟨G, ⟨⟨_, hGdir, _⟩, hGmeet⟩⟩ := hMA P hPccc (range D) hD_prop hDcard
  have hGnc : ¬G.Countable := by
    intro hGc
    obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (hGc.image ForcedNode.val)
    obtain ⟨a, haG, hγα⟩ := hGmeet (D γ) ⟨γ, rfl⟩
    exact not_lt_of_ge (hγ ⟨a, haG, rfl⟩) hγα
  let GLeft : Set P := {a ∈ G | ∀ b ∈ G, a.val < b.val → ∀ y ∈ C b.val, p a.val < y}
  let GR : Set P := {a ∈ G | ∀ b ∈ G, a.val < b.val → ∀ y ∈ C b.val, y < p a.val}
  have hG_part : G ⊆ GLeft ∪ GR := by
    intro a haG
    obtain ⟨b₀, hb₀G, hab₀⟩ := hGmeet (D a.val) ⟨a.val, rfl⟩
    have hne : p a.val ≠ p b₀.val := fun h ↦ hp_notC hab₀ (h ▸ hpC b₀.val)
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · left
      refine ⟨haG, fun b hbG hab y hyb ↦ ?_⟩
      obtain ⟨c, _, hbc, hb₀c⟩ := hGdir b hbG b₀ hb₀G
      have hpc_lt : p a.val < p c.val := by
        rcases lt_or_gt_of_ne (fun h : p a.val = p c.val ↦
            hp_notC (hab.trans_le (hle_of_sub hbc)) (h ▸ hpC c.val)) with h | h
        · exact h
        · exact False.elim (hp_notC hab₀
            ((hC_ordConn b₀.val).out (hb₀c (hpC c.val)) (hpC b₀.val) ⟨h.le, hlt.le⟩))
      rcases lt_or_gt_of_ne (fun h : p a.val = y ↦ hp_notC hab (h ▸ hyb)) with h | h
      · exact h
      · exact False.elim (hp_notC hab
          ((hC_ordConn b.val).out hyb (hbc (hpC c.val)) ⟨h.le, hpc_lt.le⟩))
    · right
      refine ⟨haG, fun b hbG hab y hyb ↦ ?_⟩
      obtain ⟨c, _, hbc, hb₀c⟩ := hGdir b hbG b₀ hb₀G
      have hpc_gt : p c.val < p a.val := by
        rcases lt_or_gt_of_ne (fun h : p a.val = p c.val ↦
            hp_notC (hab.trans_le (hle_of_sub hbc)) (h ▸ hpC c.val)) with h | h
        · exact False.elim (hp_notC hab₀
            ((hC_ordConn b₀.val).out (hpC b₀.val) (hb₀c (hpC c.val)) ⟨hgt.le, h.le⟩))
        · exact h
      rcases lt_or_gt_of_ne (fun h : y = p a.val ↦ hp_notC hab (h ▸ hyb)) with h | h
      · exact h
      · exact False.elim (hp_notC hab
          ((hC_ordConn b.val).out (hbc (hpC c.val)) hyb ⟨hpc_gt.le, h.le⟩))
  have hsplit_nc : ¬GLeft.Countable ∨ ¬GR.Countable := by
    by_contra hboth
    push Not at hboth
    exact hGnc ((hboth.1.union hboth.2).mono hG_part)
  rcases hsplit_nc with hGLnc | hGRnc
  · have hval_inj : Injective (ForcedNode.val : P → OmegaOne) := fun _ _ h ↦ ForcedNode.ext_val h
    have hBLnc : ¬(ForcedNode.val '' GLeft).Countable := fun hc ↦
      hGLnc (countable_of_injective_of_countable_image hval_inj.injOn hc)
    obtain ⟨β, hβ_mono, hβBL⟩ := exists_strictMono_omegaOne_of_uncountable hBLnc
    have hq_mono : StrictMono (fun γ ↦ p (β γ)) := by
      intro γ₁ γ₂ hγ
      obtain ⟨a₁, ha₁, hEq₁⟩ := hβBL γ₁
      obtain ⟨a₂, ha₂, hEq₂⟩ := hβBL γ₂
      dsimp only
      rw [← hEq₁, ← hEq₂]
      exact ha₁.2 a₂ ha₂.1 (hEq₁.symm ▸ hEq₂.symm ▸ hβ_mono hγ) (p a₂.val) (hpC a₂.val)
    exact not_exists_strictMono_omegaOne_of_ccc hccc (fun γ ↦ p (β γ)) hq_mono
  · have hval_inj : Injective (ForcedNode.val : P → OmegaOne) := fun _ _ h ↦ ForcedNode.ext_val h
    have hBRnc : ¬(ForcedNode.val '' GR).Countable := fun hc ↦
      hGRnc (countable_of_injective_of_countable_image hval_inj.injOn hc)
    obtain ⟨β, hβ_mono, hβBR⟩ := exists_strictMono_omegaOne_of_uncountable hBRnc
    have hq_mono : StrictMono (fun γ ↦ OrderDual.toDual (p (β γ))) := by
      intro γ₁ γ₂ hγ
      obtain ⟨a₁, ha₁, hEq₁⟩ := hβBR γ₁
      obtain ⟨a₂, ha₂, hEq₂⟩ := hβBR γ₂
      change p (β γ₂) < p (β γ₁)
      rw [← hEq₁, ← hEq₂]
      exact ha₁.2 a₂ ha₂.1 (hEq₁.symm ▸ hEq₂.symm ▸ hβ_mono hγ) (p a₂.val) (hpC a₂.val)
    exact not_exists_strictMono_omegaOne_of_ccc (X := Xᵒᵈ) hccc
      (fun γ ↦ OrderDual.toDual (p (β γ))) hq_mono

/-! #### 2.4: `MA(ℵ₁)` implies every ccc Corson compactum is metrizable -/

/-- Under `MA(ℵ₁)`, every ccc topological space in `Type` has caliber `ω₁`: every `ω₁`-indexed
family of nonempty open sets has an uncountable subfamily with the finite intersection property. -/
private theorem maAlephOne_ccc_caliber_omegaOne {X : Type} [TopologicalSpace X]
    (hMA : MartinsAxiomKappa (Cardinal.aleph.{0} 1))
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (U : OmegaOne → Set X) (hUo : ∀ α, IsOpen (U α)) (hUne : ∀ α, (U α).Nonempty) :
    ∃ I : Set OmegaOne, ¬I.Countable ∧
      ∀ F : Finset OmegaOne, (F : Set OmegaOne) ⊆ I → (⋂ α ∈ F, U α).Nonempty := by
  classical
  let Good : Set X → Prop := fun V ↦
    IsOpen V ∧ V.Nonempty ∧
      ∀ W ⊆ V, IsOpen W → W.Nonempty → ¬{α : OmegaOne | (W ∩ U α).Nonempty}.Countable
  let P : Type := ForcedNode Good
  let instPreP : Preorder P :=
    { le := fun V₁ V₂ ↦ V₂.val ⊆ V₁.val
      le_refl := fun _ ↦ Subset.rfl
      le_trans := fun _ _ _ h1 h2 ↦ h2.trans h1 }
  have hPne : Nonempty P := by
    let F : Set (Set X) :=
      {V : Set X | IsOpen V ∧ V.Nonempty ∧ {α : OmegaOne | (V ∩ U α).Nonempty}.Countable}
    obtain ⟨M, hMF, hMdisj, hMmax⟩ := exists_maximal_disjoint_subfamily F
    have hMc : M.Countable := hccc M (fun V hV ↦ ⟨(hMF hV).1, (hMF hV).2.1⟩) hMdisj
    let Bad : Set OmegaOne := ⋃ V ∈ M, {α : OmegaOne | (V ∩ U α).Nonempty}
    have hBadc : Bad.Countable := hMc.biUnion fun V hV ↦ (hMF hV).2.2
    have hex : ∃ α₀ : OmegaOne, α₀ ∉ Bad := by
      by_contra h
      push Not at h
      exact not_countable_univ (hBadc.mono fun α _ ↦ h α)
    obtain ⟨α₀, hα₀⟩ := hex
    refine ⟨⟨U α₀, hUo α₀, hUne α₀, fun W hWsub hWo hWne hWcnt ↦ ?_⟩⟩
    have hWdisj : ∀ V ∈ M, Disjoint W V := fun V hVM ↦ by
      rw [disjoint_left]
      intro x hxW hxV
      exact hα₀ (mem_iUnion₂.2 ⟨V, hVM, x, hxV, hWsub hxW⟩)
    have hWM : W ∈ M := hMmax W ⟨hWo, hWne, hWcnt⟩ hWdisj
    exact hWne.ne_empty (disjoint_self.1 (hWdisj W hWM))
  have hPccc : SetTheory.CCC P := by
    intro A hA
    have hAdisj : ∀ V₁ ∈ A, ∀ V₂ ∈ A, V₁ ≠ V₂ → Disjoint V₁.val V₂.val := by
      intro V₁ h₁ V₂ h₂ hne
      rw [disjoint_left]
      intro x hx₁ hx₂
      have hgood : Good (V₁.val ∩ V₂.val) :=
        ⟨V₁.prop.1.inter V₂.prop.1, ⟨x, hx₁, hx₂⟩, fun W hW hWo hWne ↦
          V₁.prop.2.2 W (hW.trans inter_subset_left) hWo hWne⟩
      exact hA V₁ h₁ V₂ h₂ hne ⟨⟨V₁.val ∩ V₂.val, hgood⟩, inter_subset_left, inter_subset_right⟩
    have hval_inj : Injective (ForcedNode.val : P → Set X) := fun _ _ h ↦ ForcedNode.ext_val h
    have hcnt : (ForcedNode.val '' A).Countable := hccc (ForcedNode.val '' A)
      (by rintro _ ⟨V, _, rfl⟩; exact ⟨V.prop.1, V.prop.2.1⟩)
      (by
        rintro _ ⟨V₁, h₁, rfl⟩ _ ⟨V₂, h₂, rfl⟩ hne
        exact hAdisj V₁ h₁ V₂ h₂ fun h ↦ hne (congrArg ForcedNode.val h))
    exact countable_of_injective_of_countable_image hval_inj.injOn hcnt
  let D : OmegaOne → Set P := fun γ ↦ {V : P | ∃ α : OmegaOne, γ < α ∧ V.val ⊆ U α}
  have hD_prop : ∀ d ∈ range D, IsUpperSet d ∧ IsCofinal d := by
    rintro _ ⟨γ, rfl⟩
    refine ⟨fun V₁ V₂ h12 ⟨α, hγα, hsub⟩ ↦ ⟨α, hγα, Subset.trans h12 hsub⟩, fun V ↦ ?_⟩
    have hnc : ¬{α : OmegaOne | (V.val ∩ U α).Nonempty}.Countable :=
      V.prop.2.2 V.val Subset.rfl V.prop.1 V.prop.2.1
    have hex : ∃ α : OmegaOne, γ < α ∧ (V.val ∩ U α).Nonempty := by
      by_contra h
      push Not at h
      refine hnc ((OmegaOne.countable_Iic γ).mono fun α hα ↦ ?_)
      by_contra hgt
      exact hα.ne_empty (h α (lt_of_not_ge hgt))
    obtain ⟨α, hγα, hne⟩ := hex
    have hgood : Good (V.val ∩ U α) :=
      ⟨V.prop.1.inter (hUo α), hne, fun W hW hWo hWne ↦
        V.prop.2.2 W (hW.trans inter_subset_left) hWo hWne⟩
    exact ⟨⟨V.val ∩ U α, hgood⟩, ⟨α, hγα, inter_subset_right⟩, inter_subset_left⟩
  have hDcard : #(range D) ≤ Cardinal.aleph.{0} 1 :=
    Cardinal.mk_range_le.trans_eq mk_omegaOne
  obtain ⟨G, ⟨⟨V₀, hV₀G⟩, hGdir, _⟩, hGmeet⟩ := hMA P hPccc (range D) hD_prop hDcard
  let I : Set OmegaOne := {α : OmegaOne | ∃ V ∈ G, V.val ⊆ U α}
  refine ⟨I, ?_, ?_⟩
  · intro hIc
    obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable hIc
    obtain ⟨V, hVG, α, hγα, hVU⟩ := hGmeet (D γ) ⟨γ, rfl⟩
    exact not_lt_of_ge (hγ ⟨V, hVG, hVU⟩) hγα
  · intro F hFI
    have hpick : ∀ α : F, ∃ V : P, V ∈ G ∧ V.val ⊆ U α.val := fun α ↦ hFI α.property
    choose W hWG hWU using hpick
    have hfin : ∃ V ∈ G, ∀ α : F, V.val ⊆ (W α).val := by
      have hGfin : ∀ t : Finset F, ∃ V ∈ G, ∀ α ∈ t, V.val ⊆ (W α).val := by
        intro t
        induction t using Finset.induction_on with
        | empty => exact ⟨V₀, hV₀G, fun _ h ↦ False.elim (Finset.notMem_empty _ h)⟩
        | insert a s _ ih =>
          obtain ⟨V₁, hV₁G, hV₁⟩ := ih
          obtain ⟨V₂, hV₂G, h1, h2⟩ := hGdir V₁ hV₁G (W a) (hWG a)
          refine ⟨V₂, hV₂G, fun α hα ↦ ?_⟩
          rcases Finset.mem_insert.1 hα with rfl | hαs
          · exact h2
          · exact Subset.trans h1 (hV₁ α hαs)
      obtain ⟨V, hVG, hV⟩ := hGfin Finset.univ
      exact ⟨V, hVG, fun α ↦ hV α (Finset.mem_univ α)⟩
    obtain ⟨V, _, hV⟩ := hfin
    obtain ⟨x, hxV⟩ := V.prop.2.1
    exact ⟨x, mem_iInter₂.2 fun α hαF ↦ hWU ⟨α, hαF⟩ (hV ⟨α, hαF⟩ hxV)⟩

/-- **`MA(ℵ₁)` implies every ccc Corson compactum is metrizable**: if the active coordinate set
were uncountable, caliber `ω₁` on a quotient in `Type` yields a point of the Corson compactum with
uncountable support, a contradiction. -/
theorem maAlephOne_corsonCompact_ccc_metrizable {X : Type u} [TopologicalSpace X]
    [hC : CorsonCompactSpace X]
    (hMA : MartinsAxiomKappa (Cardinal.aleph.{0} 1))
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    MetrizableSpace X := by
  classical
  rcases hC.out with ⟨hK, hT2, Γ, e, he, hsupp⟩
  let Γ' : Set Γ := {γ : Γ | ∃ x : X, e x γ ≠ 0}
  by_cases hcnt : Γ'.Countable
  · have hzero : ∀ (x : X) (γ : Γ), γ ∉ Γ' → e x γ = 0 := fun x γ hγ ↦ by
      by_contra hne; exact hγ ⟨x, hne⟩
    let g : X → (Γ' → ℝ) := fun x γ ↦ e x γ.val
    let extMap : (Γ' → ℝ) → (Γ → ℝ) := fun u γ ↦ if h : γ ∈ Γ' then u ⟨γ, h⟩ else 0
    have hext_cont : Continuous extMap := by
      refine continuous_pi fun γ ↦ ?_
      by_cases hγ : γ ∈ Γ'
      · simpa [extMap, hγ] using (continuous_apply (⟨γ, hγ⟩ : Γ') : Continuous fun u : Γ' → ℝ ↦ _)
      · simpa [extMap, hγ] using (continuous_const : Continuous fun _ : Γ' → ℝ ↦ (0 : ℝ))
    have hcomp : extMap ∘ g = e := by
      funext x γ
      by_cases hγ : γ ∈ Γ'
      · simp only [comp_apply, hγ, ↓reduceDIte, extMap, g]
      · simp only [comp_apply, hγ, ↓reduceDIte, hzero x γ hγ, extMap]
    have hg_cont : Continuous g :=
      continuous_pi fun γ ↦ (continuous_apply γ.val).comp he.continuous
    have hg_ind : IsInducing g := .of_comp hg_cont hext_cont (by rw [hcomp]; exact he.isInducing)
    have : Countable Γ' := hcnt.to_subtype
    have : SecondCountableTopology (Γ' → ℝ) := inferInstance
    have : SecondCountableTopology X := hg_ind.secondCountableTopology
    exact metrizableSpace_of_t3_secondCountable X
  · exfalso
    have hΓ_aleph1 : Cardinal.aleph.{u} 1 ≤ #Γ' := by
      have hlt : Cardinal.aleph0 < #Γ' := by
        rwa [Cardinal.aleph0_lt_mk_iff, not_countable_iff.symm, Set.countable_coe_iff]
      rw [← Cardinal.succ_aleph0]
      exact Order.succ_le_of_lt hlt
    have hmk_le : Cardinal.lift.{u, 0} #OmegaOne ≤ Cardinal.lift.{0, u} #Γ' := by
      rw [mk_omegaOne, Cardinal.lift_uzero, Cardinal.lift_aleph, Ordinal.lift_one]
      exact hΓ_aleph1
    obtain ⟨⟨g, hg_inj⟩⟩ := Cardinal.lift_mk_le'.1 hmk_le
    let q : X → (OmegaOne → ℝ) := fun x α ↦ e x (g α).val
    have hq_cont : Continuous q :=
      continuous_pi fun α ↦ (continuous_apply (g α).val).comp he.continuous
    let Y : Type := range q
    have : CompactSpace Y := isCompact_iff_compactSpace.1 (isCompact_range hq_cont)
    have hYccc : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable :=
      ccc_of_continuous_surjective (hq_cont.rangeFactorization) rangeFactorization_surjective hccc
    have hpick : ∀ α : OmegaOne, ∃ y : Y, y.val α ≠ 0 := fun α ↦ by
      obtain ⟨x, hx⟩ := (g α).property
      exact ⟨⟨q x, ⟨x, rfl⟩⟩, hx⟩
    choose y₀ hy₀ using hpick
    let r : OmegaOne → ℝ := fun α ↦ |(y₀ α).val α| / 2
    have hr_pos : ∀ α, 0 < r α := fun α ↦ half_pos (abs_pos.2 (hy₀ α))
    let U : OmegaOne → Set Y := fun α ↦ {y : Y | r α < |y.val α|}
    have hUo : ∀ α, IsOpen (U α) := fun α ↦
      isOpen_lt continuous_const (((continuous_apply α).comp continuous_subtypeVal).abs)
    have hUne : ∀ α, (U α).Nonempty := fun α ↦
      ⟨y₀ α, half_lt_self (abs_pos.2 (hy₀ α))⟩
    obtain ⟨I, hInc, hIfip⟩ := maAlephOne_ccc_caliber_omegaOne hMA hYccc U hUo hUne
    let K : OmegaOne → Set Y := fun α ↦ {y : Y | r α ≤ |y.val α|}
    have hKc : ∀ α, IsClosed (K α) := fun α ↦
      isClosed_le continuous_const (((continuous_apply α).comp continuous_subtypeVal).abs)
    have hUK : ∀ α, U α ⊆ K α := fun α _ (hy : r α < _) ↦ le_of_lt hy
    have hne : (⋂ α : I, K α.val).Nonempty := by
      by_contra hemp
      rw [not_nonempty_iff_eq_empty] at hemp
      obtain ⟨t, ht⟩ := isCompact_iff_finite_subfamily_closed.1 isCompact_univ
        (fun α : I ↦ K α.val) (fun α ↦ hKc α.val) (by rw [hemp]; exact disjoint_empty _)
      let F : Finset OmegaOne := t.image Subtype.val
      have hFI : (F : Set OmegaOne) ⊆ I := by
        intro α hα
        rcases Finset.mem_image.1 (Finset.mem_coe.1 hα) with ⟨β, _, rfl⟩
        exact β.property
      obtain ⟨y, hy⟩ := hIfip F hFI
      exact (disjoint_left.1 ht) (mem_univ y) (mem_iInter₂.2 fun α hαt ↦
        hUK α.val (mem_iInter₂.1 hy α.val (Finset.mem_image_of_mem Subtype.val hαt)))
    obtain ⟨⟨_, ⟨z, rfl⟩⟩, hz⟩ := hne
    have hsub : (fun α : OmegaOne ↦ (g α).val) '' I ⊆ {γ : Γ | e z γ ≠ 0} := by
      rintro _ ⟨α, hαI, rfl⟩
      have hle : r α ≤ |e z (g α).val| := mem_iInter.1 hz ⟨α, hαI⟩
      exact abs_pos.1 (lt_of_lt_of_le (hr_pos α) hle)
    have hinj_g : Injective (fun α : OmegaOne ↦ (g α).val) :=
      Subtype.val_injective.comp hg_inj
    exact hInc (countable_of_injective_of_countable_image hinj_g.injOn ((hsupp z).mono hsub))

end CompactHausdorff

end TopologyByExample
