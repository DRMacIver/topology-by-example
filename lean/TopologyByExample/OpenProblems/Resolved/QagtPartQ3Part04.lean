/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov, David R. MacIver
-/
module

import Mathlib.Algebra.Module.CharacterModule
import Mathlib.Algebra.MvPolynomial.Cardinal
import Mathlib.Algebra.MvPolynomial.Rename
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Basic.Denumerable
public import Mathlib.Data.Nat.Pairing
import Mathlib.GroupTheory.Torsion
public import Mathlib.Logic.Equiv.List
import Mathlib.NumberTheory.Padics.ProperSpace
import Mathlib.NumberTheory.Padics.RingHoms
public import Mathlib.Order.CompactlyGenerated.Basic
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.Order.WellQuasiOrder
import Mathlib.RingTheory.Algebraic.Cardinality
import Mathlib.RingTheory.AlgebraicIndependent.TranscendenceBasis
import Mathlib.RingTheory.Localization.FractionRing
public import Mathlib.Topology.AlexandrovDiscrete
import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Perfect
public import TopologyByExample.Theorems.Consolidated.GeneralLayer001
public import TopologyByExample.Theorems.Consolidated.GeneralLayer008
public import TopologyByExample.Theorems.Consolidated.GeneralLayer023
public import TopologyByExample.Theorems.Consolidated.TbeOp0221
import TopologyByExample.Theorems.SparseTwin088
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer017
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer010
import TopologyByExample.OpenProblems.Resolved.QagtPartQ3
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ3Part02
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ3Part03

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.QagtPartQ3Part04`

Consolidated from 26 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp1059.lean
section _Consolidated_001

/-!
# TBE-OP-1059: a locally compact space with a separable but no separable compact condensation

Arhangel'skii and Buzyakova (*Better subtopologies*, arXiv:2510.16254, Question 2.7) asked: if a
locally compact space admits a continuous bijection onto a separable space, must it admit a
continuous bijection onto a separable compact space? The answer is no, by I. Juhász, J. van Mill
and L. Soukup, *Condensations with extra properties*, arXiv:2511.13850v1 [math.GN] (17 November
2025; an unrefereed preprint with no journal reference), Theorems 3.1 and 3.2(1) together with
the examples of their §4.2. The preprint was read in full; the question's wording was read in the
arXiv version of Arhangel'skii–Buzyakova, not in its published version.

The witness, one of those listed in §4.2 of the preprint, is `X = ℕ × K`, where `K` is the
countable power of the one-point compactification of a discrete space of cardinality continuum.
`X` is locally compact and Hausdorff.

* No continuous bijection onto a separable compact Hausdorff space: `K` is nowhere separable, and
  the Baire category argument of the preprint's Theorem 3.2(1) applies
  (`no_compact_separable_condensation`).
* A continuous bijection onto a separable Hausdorff space: the preprint (Theorem 3.1) embeds the
  summands into disjoint fibres of a Tychonoff cube, each fibre containing one point of a
  countable dense set, using the homogeneity of the Hilbert cube. We use instead the Cantor cube
  `2 ^ (2 ^ ℕ)` with an explicit countable dense set of finitely determined functions, a coding of
  `K` into the coordinates that are not eventually-false sequences (on which distinct dense points
  already differ), and translation by exclusive or in place of homogeneity. These details are the
  agents' own; the strategy is the preprint's.

Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1059

/-- An enumeration of the countable dense set of finitely determined functions. -/
noncomputable def enumD : ℕ ≃ Dset :=
  haveI : Countable Dset := countable_Dset.to_subtype
  haveI : Infinite Dset := infinite_Dset.to_subtype
  haveI := (nonempty_denumerable Dset).some
  (Denumerable.eqv Dset).symm

/-- The base point of `Kc`. -/
def x₀ : Kc := fun _ => OnePoint.infty

/-- The map of `ℕ × Kc` into the Cantor cube: the `n`-th copy of `Kc` is coded into the fibre of
the `n`-th dense point, and translated so that its base point goes to that dense point. -/
noncomputable def condMap (p : ℕ × Kc) : (ℕ → Bool) → Bool :=
  fun s => xor ((enumD p.1 : (ℕ → Bool) → Bool) s) (xor (hmap p.2 s) (hmap x₀ s))

/-- The coding map is continuous. -/
theorem continuous_condMap : Continuous condMap := by
  refine continuous_pi fun s => ?_
  have hx : Continuous fun b : Bool × Bool => xor b.1 b.2 := continuous_of_discreteTopology
  have h1 : Continuous fun p : ℕ × Kc => (enumD p.1 : (ℕ → Bool) → Bool) s :=
    (continuous_of_discreteTopology : Continuous fun n : ℕ =>
      (enumD n : (ℕ → Bool) → Bool) s).comp continuous_fst
  have h2 : Continuous fun p : ℕ × Kc => hmap p.2 s :=
    (continuous_apply s).comp (continuous_hmap.comp continuous_snd)
  exact hx.comp (h1.prodMk (hx.comp (h2.prodMk continuous_const)))

/-- The base point of the `n`-th copy goes to the `n`-th dense point. -/
theorem condMap_x₀ (n : ℕ) : condMap (n, x₀) = enumD n := by
  funext s
  simp only [condMap, bne_self_eq_false, Bool.bne_false]

/-- The coding map is injective. -/
theorem condMap_injective : Injective condMap := by
  rintro ⟨n, x⟩ ⟨n', x'⟩ h
  have hE : EqOn (enumD n : (ℕ → Bool) → Bool) (enumD n') evZero := by
    intro s hs
    have := congrFun h s
    simpa only [condMap, hmap_eq_false hs, bne_self_eq_false, Bool.bne_false] using this
  have hn : n = n' :=
    enumD.injective (Subtype.ext (eq_of_eqOn_evZero (enumD n).property (enumD n').property hE))
  subst hn
  have hx : hmap x = hmap x' := by
    funext s
    have := congrFun h s
    simp only [condMap] at this
    revert this
    cases (enumD n : (ℕ → Bool) → Bool) s <;> cases hmap x s <;> cases hmap x' s <;>
      cases hmap x₀ s <;> simp
  rw [hmap_injective hx]

/-- Every dense point lies in the range of the coding map. -/
theorem Dset_subset_range : Dset ⊆ range condMap := fun δ hδ =>
  ⟨(enumD.symm ⟨δ, hδ⟩, x₀), by rw [condMap_x₀, Equiv.apply_symm_apply]⟩

/-- The range of the coding map is separable. -/
instance : SeparableSpace (range condMap) := by
  refine ⟨⟨Subtype.val ⁻¹' Dset, countable_Dset.preimage Subtype.val_injective, ?_⟩⟩
  rw [Subtype.dense_iff, Subtype.image_preimage_coe, inter_eq_right.mpr Dset_subset_range,
    dense_Dset.closure_eq]
  exact subset_univ _

/-- TBE-OP-1059 is refuted: `ℕ × (OnePoint (Set ℕ))^ℕ`, with `Set ℕ` discrete, is locally compact
and Hausdorff and condenses onto a separable Hausdorff space, but onto no separable compact
Hausdorff space (Juhász–van Mill–Soukup, arXiv:2511.13850, preprint). -/
theorem disproved :
    ¬ QagtPartQ3.ArhangelskiiBuzyakovaLocallyCompactOntoSeparableOntoSeparableCompact := by
  intro hP
  obtain ⟨K, _, g, _, _, _, hgc, hgb⟩ := hP (ℕ × Kc) inferInstance inferInstance
    ⟨range condMap, inferInstance, rangeFactorization condMap, inferInstance, inferInstance,
      continuous_condMap.subtype_mk _,
      ⟨fun a b h => condMap_injective (congrArg Subtype.val h), rangeFactorization_surjective⟩⟩
  exact no_compact_separable_condensation nowhereSeparable_kc g hgc hgb

end TopologyByExample.OpenProblems.Solutions.TbeOp1059

end
end _Consolidated_001

-- Source: CriticalContinuum.lean
section _Consolidated_002

/-!
# A strongly pseudocompact abelian group with critical power continuum

We answer Question 5.7(C) of Dikranjan, He and Peng, *Open questions on
products of minimal groups*, QAGT 42 (2024). The supremum is attained.

The 2-adic field F contains the rational function field E over ℚ on pairs
of variables Xᵢ, Yᵢ indexed by the reals. Let σᵢ swap the ith pair. The
swaps commute and each element is fixed by all but finitely many of them.

Let W be the additive subgroup of E generated by elements negated by
some swap. The only element of W fixed by all swaps is zero. Indeed, a
witness to membership involves only finitely many swaps. For each such
swap apply 1 + σᵢ. The resulting composite kills all generators in the
witness and doubles a fixed element at every step.

On the other hand any family of fewer than continuum many elements is
fixed by some common swap σᵢ. Multiplication by Xᵢ - Yᵢ puts the whole
family in W. Normalizing this difference by a power of 2 gives a scalar
of norm one with the same property.

Choose an E-linear functional on F^ℝ sending 1 to 1 and vanishing on
countably supported vectors. Put H equal to the inverse image of W in
the compact group K of all real-indexed families of 2-adic integers.
The sigma product witnesses strong pseudocompactness. For |J| below
continuum, simultaneous scaling puts any nonzero point of K^J inside
H^J without leaving any closed subgroup containing it. This proves
minimality.

For J the 2-adic integers, map t to the tuple indexed by a ∈ J with
entry at a the constant function of value ta. This compact subgroup
misses H^J except at zero. If t is nonzero, we can choose a so that
ta is a power of 2, fixed by every swap and hence outside W. This
proves nonminimality. The upper bound follows from `CriticalBound`.

This proof was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Function Filter Topology TopologicalSpace Cardinal
open scoped Cardinal
namespace TopologyByExample.OpenProblems.Solutions.CriticalContinuum
noncomputable section

private abbrev P := MvPolynomial (ℝ × Bool) ℚ
private abbrev E := FractionRing P
local notation "F" => ℚ_[2]
local notation "Z₂" => ℤ_[2]

/-- Embed the rational function field by choosing algebraically independent variables. -/
private theorem algebra_exists : Nonempty (Algebra E F) := by
  obtain ⟨T, ht⟩ := exists_isTranscendenceBasis ℚ F
  have hT : 𝔠 ≤ #T := by
    have := ht.isAlgebraic
    have hc := Algebra.IsAlgebraic.cardinalMk_le_max (Algebra.adjoin ℚ (range
      (Subtype.val : T → F))) F
    rw [← mk_congr ht.1.aevalEquiv.toEquiv] at hc
    have hle := (continuum_le_cardinal_of_nontriviallyNormedField F).trans
      (hc.trans (max_le_max MvPolynomial.cardinalMk_le_max le_rfl))
    by_contra! h
    have hq : #ℚ < 𝔠 := mk_le_aleph0.trans_lt aleph0_lt_continuum
    exact hle.not_gt (max_lt (max_lt (max_lt hq h) aleph0_lt_continuum) aleph0_lt_continuum)
  have hm : #(ℝ × Bool) ≤ #T := by
    rw [mk_prod, lift_id, lift_id, mk_real,
      mul_eq_left aleph0_lt_continuum.le ((lt_aleph0_of_finite Bool).le.trans
        aleph0_lt_continuum.le) (mk_ne_zero_iff.mpr inferInstance)]
    exact hT
  obtain ⟨e⟩ := hm
  let g := (MvPolynomial.aeval (R := ℚ) (fun i ↦ (e i).val)).toRingHom
  have hi : Injective g := algebraicIndependent_iff_injective_aeval.mp (ht.1.comp e e.injective)
  exact ⟨(IsFractionRing.lift (K := E) hi).toAlgebra⟩

private def flip (i : ℝ) : (ℝ × Bool) ≃ (ℝ × Bool) where
  toFun p := (p.1, if p.1 = i then !p.2 else p.2)
  invFun p := (p.1, if p.1 = i then !p.2 else p.2)
  left_inv p := by rcases p with ⟨a, b⟩; by_cases h : a = i <;> simp [h]
  right_inv p := by rcases p with ⟨a, b⟩; by_cases h : a = i <;> simp [h]

private def σ (i : ℝ) : E ≃+* E :=
  IsFractionRing.ringEquivOfRingEquiv (MvPolynomial.renameEquiv ℚ (flip i)).toRingEquiv

private theorem commute_flip (i j : ℝ) (x : E) : σ i (σ j x) = σ j (σ i x) := by
  have h : (flip i) ∘ (flip j) = (flip j) ∘ (flip i) := by
    funext ⟨a, b⟩
    simp only [flip, Equiv.coe_fn_mk, comp_apply, Prod.mk.injEq, true_and]
    split_ifs <;> rfl
  have hp (a : P) :
      MvPolynomial.rename (flip i) (MvPolynomial.rename (flip j) a) =
      MvPolynomial.rename (flip j) (MvPolynomial.rename (flip i) a) := by
    rw [MvPolynomial.rename_rename, MvPolynomial.rename_rename, h]
  obtain ⟨a, b, _, rfl⟩ := IsFractionRing.div_surjective P x
  simp only [σ, map_div₀, IsFractionRing.ringEquivOfRingEquiv_apply,
      AlgEquiv.toRingEquiv_toRingHom, IsLocalization.map_eq, RingHom.coe_coe,
      MvPolynomial.renameEquiv_apply, hp, MvPolynomial.rename_rename]

/-- A rational function involves only finitely many variables. -/
private theorem finite_moves (x : E) : {i : ℝ | σ i x ≠ x}.Finite := by
  have hpoly (p : P) : ∀ᶠ i in cofinite, MvPolynomial.rename (flip i) p = p := by
    induction p using MvPolynomial.induction_on with
    | C a => exact Eventually.of_forall fun _ ↦ MvPolynomial.rename_C _ _
    | add p q hp hq =>
      filter_upwards [hp, hq] with i hi hi'
      rw [map_add, hi, hi']
    | mul_X p a hp =>
      filter_upwards [hp, eventually_cofinite_ne a.1] with i hi ha
      rw [map_mul, hi, MvPolynomial.rename_X, show flip i a = a by simp [flip, ha.symm]]
  refine (mem_cofinite (s := {i : ℝ | σ i x = x})).mp ?_
  obtain ⟨a, b, _, rfl⟩ := IsFractionRing.div_surjective P x
  filter_upwards [hpoly a, hpoly b] with i hi hj
  simp only [σ, map_div₀, IsFractionRing.ringEquivOfRingEquiv_apply,
      AlgEquiv.toRingEquiv_toRingHom, IsLocalization.map_eq, RingHom.coe_coe,
      MvPolynomial.renameEquiv_apply, hi, hj]

private theorem flipped_nonzero (i : ℝ) : ∃ a : E, a ≠ 0 ∧ σ i a = -a := by
  let x (b : Bool) := algebraMap P E (MvPolynomial.X (i, b))
  refine ⟨x false - x true, sub_ne_zero.mpr ?_, ?_⟩
  · intro h
    have := MvPolynomial.X_injective ((IsFractionRing.injective P E) h)
    simp only [Prod.mk.injEq, Bool.false_eq_true, and_false] at this
  · rw [map_sub, neg_sub]
    simp only [σ, flip, IsFractionRing.ringEquivOfRingEquiv_apply, AlgEquiv.toRingEquiv_toRingHom,
        IsLocalization.map_eq, RingHom.coe_coe, MvPolynomial.renameEquiv_apply, Equiv.coe_fn_mk,
        MvPolynomial.rename_X, ↓reduceIte, Bool.not_false, Bool.not_true, x]

private def skew (s : Finset ℝ) : AddSubgroup E :=
  AddSubgroup.closure {x | ∃ i ∈ s, σ i x = -x}

private def W : AddSubgroup E := ⨆ s, skew s

local instance : Algebra E F := Classical.choice algebra_exists

private theorem two_nonzero : (2 : E) ≠ 0 := by
  intro he
  have h' := congrArg (algebraMap E F) he
  rw [map_ofNat, map_zero] at h'
  exact (two_ne_zero : (2 : F) ≠ 0) h'

/-- Eliminate finitely many swaps, one at a time, by applying 1 plus the swap. -/
private theorem no_fixed (x : E) (hx : x ∈ W) (h : ∀ i, σ i x = x) : x = 0 := by
  classical
  have hm : Monotone skew := by
    intro s t h
    apply AddSubgroup.closure_mono
    rintro y ⟨i, hi, hi'⟩
    exact ⟨i, h hi, hi'⟩
  obtain ⟨s, hs⟩ := (AddSubgroup.mem_iSup_of_directed hm.directed_le).mp hx
  clear hx
  induction s using Finset.induction_on generalizing x with
  | empty => simpa only [skew, Finset.notMem_empty, false_and, exists_const, ofPred_false,
      AddSubgroup.closure_empty, AddSubgroup.mem_bot] using hs
  | @insert i s _ ih =>
    have ht (y : E) (hy : y ∈ skew (insert i s)) : y + σ i y ∈ skew s := by
      induction hy using AddSubgroup.closure_induction with
      | mem y hy =>
        obtain ⟨j, hj, he⟩ := hy
        rcases Finset.mem_insert.mp hj with rfl | hj
        · rw [he, add_neg_cancel]; exact (skew s).zero_mem
        · apply AddSubgroup.subset_closure
          refine ⟨j, hj, ?_⟩
          rw [map_add, commute_flip j i, he, map_neg, neg_add]
      | zero => simp only [map_zero, add_zero, zero_mem]
      | add a b _ _ ha hb =>
        rw [map_add, add_add_add_comm]
        exact (skew s).add_mem ha hb
      | neg a _ ha =>
        rw [map_neg, ← neg_add]
        exact (skew s).neg_mem ha
    have he := ht x hs
    rw [h i] at he
    have htwo := ih (x+x) (by intro j; rw [map_add, h]) he
    rw [← two_mul] at htwo
    exact (mul_eq_zero.mp htwo).resolve_left two_nonzero

/-- Simultaneously scale a small family by a nonzero integral scalar. -/
private theorem common_flip {J : Type} (x : J → E) (hj : #J < 𝔠) :
    ∃ a : E, a ≠ 0 ∧ ‖algebraMap E F a‖ ≤ 1 ∧ ∀ j, a * x j ∈ W := by
  classical
  let s (j : J) := {i : ℝ | σ i (x j) ≠ x j}
  have hsmall : #(⋃ j, s j) < 𝔠 := by
    refine (mk_iUnion_le s).trans_lt (mul_lt_of_lt aleph0_lt_continuum.le hj ?_)
    exact lt_of_le_of_lt (ciSup_le' fun j ↦
      le_aleph0_iff_set_countable.mpr (finite_moves (x j)).countable) aleph0_lt_continuum
  obtain ⟨i, _, hi⟩ := Set.not_subset.mp
    (show ¬ (univ : Set ℝ) ⊆ ⋃ j, s j from fun h ↦
      hsmall.not_ge (by simpa only [mk_univ, mk_real] using mk_le_mk_of_subset h))
  obtain ⟨b, hb, hi'⟩ := flipped_nonzero i
  let z := algebraMap E F b
  have hz : z ≠ 0 := (map_ne_zero (algebraMap E F)).mpr hb
  let m := -z.valuation
  refine ⟨b * (2 : E) ^ m, mul_ne_zero hb (zpow_ne_zero _ two_nonzero), ?_, ?_⟩
  · rw [map_mul, map_zpow₀, map_ofNat, norm_mul]
    have he : ‖(2 : F) ^ m‖ = (2 : ℝ) ^ (-m) := by
      simpa only [norm_zpow, zpow_neg, Nat.cast_ofNat] using (Padic.norm_p_zpow (p := 2) m)
    change ‖z‖ * _ ≤ _
    rw [he, Padic.norm_eq_zpow_neg_valuation hz]
    change (2 : ℝ) ^ m * 2 ^ (-m) ≤ 1
    rw [← zpow_add₀ (by norm_num : (2 : ℝ) ≠ 0), add_neg_cancel, zpow_zero]
  · intro j
    have hs : σ i (x j) = x j := by_contra fun h ↦ hi (mem_iUnion.mpr ⟨j, h⟩)
    apply le_iSup skew {i}
    apply AddSubgroup.subset_closure
    refine ⟨i, Finset.mem_singleton_self i, ?_⟩
    rw [map_mul, map_mul, hs, hi', map_zpow₀, map_ofNat, neg_mul, neg_mul]

private theorem project_exists :
    ∃ f : (ℝ → F) →ₗ[E] E, f 1 = 1 ∧
      ∀ x : ℝ → F, (support x).Countable → f x = 0 := by
  let Q : Submodule E (ℝ → F) := {
    carrier := {x | (support x).Countable}
    zero_mem' := by simp only [mem_ofPred_eq, support_zero, countable_empty]
    add_mem' := fun {x y} hx hy ↦ (Set.Countable.union hx hy).mono (support_add x y)
    smul_mem' := by
      intro a x hx
      apply (show (support x).Countable from hx).mono
      intro i hi h
      apply hi
      rw [Pi.smul_apply, show x i = 0 from h, smul_zero] }
  have h1 : (1 : ℝ → F) ∉ Q := by
    change ¬ (support (1 : ℝ → F)).Countable
    simpa only [support, Pi.one_apply, ne_eq, one_ne_zero, not_false_eq_true,
        ofPred_true] using (not_countable_univ (α := ℝ))
  obtain ⟨f, hf, hp⟩ := Submodule.exists_le_ker_of_notMem h1
  refine ⟨(f 1)⁻¹ • f, ?_, ?_⟩
  · exact inv_mul_cancel₀ hf
  · intro x hx
    have he : f x = 0 := hp hx
    rw [LinearMap.smul_apply, he, smul_zero]

private abbrev A := Multiplicative Z₂
private abbrev K := ℝ → A
private abbrev Proj := (ℝ → F) →ₗ[E] E

local instance : T2Space (Multiplicative Z₂) := inferInstanceAs (T2Space Z₂)
local instance : CompactSpace (Multiplicative Z₂) := inferInstanceAs (CompactSpace Z₂)

private def cast (x : K) : ℝ → F := fun i ↦ (x i).toAdd

private def groupOf (f : Proj) : Subgroup K where
  carrier := {x | f (cast x) ∈ W}
  one_mem' := by
    change f (cast 1) ∈ W
    rw [show cast 1 = 0 from rfl, map_zero]
    exact W.zero_mem
  mul_mem' := by
    intro x y hx hy
    change f (cast (x*y)) ∈ W
    rw [show cast (x*y) = cast x + cast y from rfl, map_add]
    exact W.add_mem hx hy
  inv_mem' := by
    intro x hx
    change f (cast x⁻¹) ∈ W
    rw [show cast x⁻¹ = -cast x from rfl, map_neg]
    exact W.neg_mem hx

private theorem sigma_le (f : Proj) (hf : ∀ x : ℝ → F, (support x).Countable → f x = 0)
    (x : K) (hx : (mulSupport x).Countable) : x ∈ groupOf f := by
  change f (cast x) ∈ W
  rw [hf]
  · exact W.zero_mem
  · apply hx.mono
    intro t ht h
    apply ht
    change (((x t).toAdd : Z₂) : F) = 0
    rw [show x t = 1 from h]
    rfl

private def scale (a : Z₂) (x : K) : K := fun i ↦ Multiplicative.ofAdd (a * (x i).toAdd)

private theorem scale_mem {J : Type} (N : Subgroup (J → K)) (h : IsClosed (N : Set (J → K)))
    {x : J → K} (hx : x ∈ N) (a : Z₂) : (fun j ↦ scale a (x j)) ∈ N := by
  let f (a : Z₂) : J → K := fun j ↦ scale a (x j)
  have hc : Continuous f := continuous_pi fun j ↦ continuous_pi fun i ↦
    (show Continuous (fun a : Z₂ ↦ a * (x j i).toAdd) by fun_prop)
  apply PadicInt.denseRange_natCast.induction_on a (p := fun a ↦ f a ∈ N) (h.preimage hc)
  intro k
  have he : f k = x ^ k := by
    funext j i
    rw [Pi.pow_apply, Pi.pow_apply]
    apply Multiplicative.toAdd.injective
    change (k : Z₂) * (x j i).toAdd = k • (x j i).toAdd
    exact (nsmul_eq_mul _ _).symm
  rw [he]
  exact N.pow_mem hx _

private theorem scale_inj (a : Z₂) (ha : a ≠ 0) (x : K) (h : scale a x = 1) : x = 1 := by
  funext i
  apply Multiplicative.toAdd.injective
  have he : a * (x i).toAdd = 0 := congrArg Multiplicative.toAdd (congrFun h i)
  exact (mul_eq_zero.mp he).resolve_left ha

private def embed (H : Subgroup K) (J : Type) : (J → H) →* (J → K) where
  toFun x j := (x j).val
  map_one' := rfl
  map_mul' _ _ := rfl

private theorem rescale (f : Proj) {J : Type} (x : J → K) (hj : #J < 𝔠) :
    ∃ a : Z₂, a ≠ 0 ∧ ∀ j, scale a (x j) ∈ groupOf f := by
  obtain ⟨b, hb, hnorm, h⟩ := common_flip (fun j ↦ f (cast (x j))) hj
  let a : Z₂ := ⟨algebraMap E F b, hnorm⟩
  have ha : a ≠ 0 := PadicInt.coe_ne_zero.mp ((map_ne_zero (algebraMap E F)).mpr hb)
  refine ⟨a, ha, fun j ↦ ?_⟩
  change f (cast (scale a (x j))) ∈ W
  have he : cast (scale a (x j)) = b • cast (x j) := by
    funext i
    rw [Pi.smul_apply, Algebra.smul_def]
    rfl
  rw [he, map_smul]
  exact h j

open CriticalPowers QagtPartQ3

/-- Every power indexed by fewer than continuum many points is minimal. -/
private theorem small_power (f : Proj) (J : Type) (hj : #J < 𝔠) :
    IsMinimalGroup (J → groupOf f) := by
  let g := embed (groupOf f) J
  have he : IsEmbedding g := IsEmbedding.piMap (fun _ : J ↦ IsEmbedding.subtypeVal)
  apply TbeOp1153.isMinimalGroup_of_forall_closedSubgroup g he.toIsInducing he.injective
  intro N hc hn
  obtain ⟨⟨x, hx⟩, hne⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hn
  have hx' : x ≠ 1 := fun he ↦ hne (Subtype.ext he)
  obtain ⟨a, ha, h⟩ := rescale f x hj
  refine ⟨fun j ↦ ⟨_, h j⟩, ?_, scale_mem N hc hx a⟩
  intro hy
  apply hx'
  exact funext fun j ↦ scale_inj a ha (x j) (congrArg Subtype.val (congrFun hy j))

private theorem single_minimal (f : Proj) : IsMinimalGroup (groupOf f) := by
  apply TbeOp1153.isMinimalGroup_of_forall_closedSubgroup (groupOf f).subtype
    IsInducing.subtypeVal Subtype.val_injective
  intro N hc hn
  obtain ⟨⟨x, hx⟩, hne⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hn
  have hx' : x ≠ 1 := fun he ↦ hne (Subtype.ext he)
  obtain ⟨a, ha, h⟩ := rescale f (fun _ : Unit ↦ x) (by simpa using
    (show (1 : Cardinal.{0}) < 𝔠 from one_lt_aleph0.trans aleph0_lt_continuum))
  let p : (Unit → K) →* K := Pi.evalMonoidHom _ ()
  have hy : (fun _ : Unit ↦ x) ∈ N.comap p := hx
  exact ⟨⟨_, h ()⟩, fun he ↦ hx' (scale_inj a ha x (congrArg Subtype.val he)),
    scale_mem _ (hc.preimage (continuous_apply ())) hy a⟩

private def line : A →* (Z₂ → K) where
  toFun t a _ := Multiplicative.ofAdd (t.toAdd * a)
  map_one' := by
    funext a i
    apply Multiplicative.toAdd.injective
    exact zero_mul a
  map_mul' := by
    intro x y
    funext a i
    apply Multiplicative.toAdd.injective
    exact add_mul x.toAdd y.toAdd a

/-- The line of multiples of all 2-adic integers obstructs minimality. -/
private theorem large_failure (f : Proj) (hf : f 1 = 1)
    (hd : Dense (groupOf f : Set K)) : ¬ IsMinimalGroup (Z₂ → groupOf f) := by
  let g := embed (groupOf f) Z₂
  have he : IsEmbedding g := IsEmbedding.piMap (fun _ : Z₂ ↦ IsEmbedding.subtypeVal)
  have hd' : DenseRange (@Subtype.val K (fun x ↦ x ∈ groupOf f)) :=
    hd.mono (fun x hx ↦ ⟨⟨x, hx⟩, rfl⟩)
  have hg : DenseRange g := DenseRange.piMap (fun _ : Z₂ ↦ hd')
  have hc : Continuous line := continuous_pi fun a ↦ continuous_pi fun _ ↦
    (show Continuous (fun t : Z₂ ↦ t * a) by fun_prop)
  have hN : IsClosed (line.range : Set (Z₂ → K)) := (isCompact_range hc).isClosed
  have hn : line.range ≠ ⊥ := by
    obtain ⟨a, ha⟩ := exists_ne (1 : A)
    intro h
    have hm : line a ∈ line.range := ⟨a, rfl⟩
    rw [h, Subgroup.mem_bot] at hm
    apply ha
    apply Multiplicative.toAdd.injective
    have he : a.toAdd * 1 = 0 := congrArg Multiplicative.toAdd (congrFun (congrFun hm 1) 0)
    rwa [mul_one] at he
  apply TbeOp1153.not_isMinimalGroup_of_closedSubgroup g he.continuous hg _ hN hn
  rintro d ⟨a, ha⟩
  have ha1 : a = 1 := by
    apply Multiplicative.toAdd.injective
    by_contra hn
    let t := a.toAdd
    have ht : t ≠ 0 := hn
    let b : Z₂ := ↑(PadicInt.unitCoeff ht)⁻¹
    have heq : t * b = (2 : Z₂) ^ t.valuation := by
      calc
        t * b = (↑(PadicInt.unitCoeff ht) * (2 : Z₂) ^ t.valuation) * b := by
          exact congrArg (· * b) (by simpa only [Nat.cast_ofNat] using PadicInt.unitCoeff_spec ht)
        _ = _ := by rw [mul_right_comm]; simp only [Units.mul_inv, one_mul, b]
    have hm : f (cast (line a b)) ∈ W := by
      rw [ha]
      exact (d b).property
    let r := (2 : E) ^ t.valuation
    have hcast : cast (line a b) = r • (1 : ℝ → F) := by
      funext i
      change ((t * b : Z₂) : F) = _
      rw [heq, Pi.smul_apply, Pi.one_apply, Algebra.smul_def, mul_one]
      unfold r
      rw [PadicInt.coe_pow, map_pow, map_ofNat]
      rfl
    rw [hcast, map_smul, hf, smul_eq_mul, mul_one] at hm
    have hz := no_fixed r hm (fun i ↦ by unfold r; rw [map_pow, map_ofNat])
    exact pow_ne_zero _ two_nonzero hz
  apply he.injective
  rw [← ha, ha1, map_one, map_one]

/-- Some strongly pseudocompact minimal abelian group has critical power continuum. -/
public theorem exists_critical_continuum :
    ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
      IsMinimalGroup G ∧ IsStronglyPseudocompactGroup G ∧ critPowerMinimality G = 𝔠 := by
  obtain ⟨f, hf, hs⟩ := project_exists
  obtain ⟨hd, hstrong, _, _⟩ := sigma_properties (groupOf f) (sigma_le f hs)
  have hbad := large_failure f hf hd
  refine ⟨groupOf f, inferInstance, inferInstance, single_minimal f, hstrong, ?_⟩
  refine (critical_le (single_minimal f) hstrong).antisymm ?_
  unfold critPowerMinimality
  refine le_csInf ⟨#Z₂, .inl ⟨Z₂, rfl, hbad⟩⟩ ?_
  rintro _ (⟨J, rfl, hj⟩ | ⟨_, h⟩)
  · exact le_of_not_gt fun h ↦ hj (small_power f J h)
  · exact (hbad (h _)).elim

/-- The supremum of critical powers for strongly pseudocompact groups is continuum. -/
public theorem op1556 : DikranjanHePengStronglyPseudocompactCritPowerSupEqCZfc := by
  let S := {c : Cardinal.{0} | ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
    IsMinimalGroup G ∧ IsStronglyPseudocompactGroup G ∧ critPowerMinimality G = c}
  have hb : ∀ c ∈ S, c ≤ 𝔠 := by
    rintro _ ⟨G, _, _, hm, hs, rfl⟩
    exact critical_le hm hs
  obtain ⟨G, g, t, hm, hs, hg⟩ := exists_critical_continuum
  have he : 𝔠 ∈ S := ⟨G, g, t, hm, hs, hg⟩
  exact (csSup_le ⟨_, he⟩ hb).antisymm (le_csSup ⟨_, hb⟩ he)

end
end TopologyByExample.OpenProblems.Solutions.CriticalContinuum

end _Consolidated_002

-- Source: DiscreteSelection/Square.lean
section _Consolidated_003

/-!
# Finding blocks in a compact space that maps onto the square

Pass to a minimal closed set that still maps onto the unit square. Every relatively
open patch of this closed set contains the full inverse image of a nonempty open
rectangle. Inside each basic rectangle choose two vertical pieces on unused lines.
The second coordinate allows us to shrink a piece past any finite list of points.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.DiscreteSelection

private abbrev I := unitInterval

/-- Choose distinct representatives from a sequence of infinite sets. -/
private theorem exists_distinct_representatives {Y : Type*} (u : ℕ → Set Y)
    (hu : ∀ n, (u n).Infinite) : ∃ t : ℕ → Y, Injective t ∧ ∀ n, t n ∈ u n := by
  classical
  have hp (n : ℕ) (g : (m : ℕ) → m < n → Y) :
      ∃ y ∈ u n, y ∉ range (fun j : Fin n ↦ g j.val j.isLt) :=
    (hu n).exists_notMem_finite (finite_range _)
  let pick (n : ℕ) (g : (m : ℕ) → m < n → Y) := (hp n g).choose
  let t (n : ℕ) : Y := Nat.strongRecOn n pick
  have ht (n : ℕ) : t n ∈ u n ∧ t n ∉ range (fun j : Fin n ↦ t j.val) := by
    rw [show t n = pick n (fun m _ ↦ t m) from Nat.strongRecOn_eq pick n]
    exact (hp n (fun m _ ↦ t m)).choose_spec
  refine ⟨t, fun i j hij ↦ ?_, fun n ↦ (ht n).1⟩
  rcases lt_trichotomy i j with h | h | h
  · exact ((ht j).2 ⟨⟨i, h⟩, hij⟩).elim
  · exact h
  · exact ((ht i).2 ⟨⟨j, h⟩, hij.symm⟩).elim

/-- Every nonempty open subset of the interval contains a closed set with nonempty interior. -/
private theorem closed_piece {U : Set I} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ C : Set I, IsClosed C ∧ (interior C).Nonempty ∧ C ⊆ U := by
  obtain ⟨p, hp⟩ := hne
  obtain ⟨C, hC, hc, hsub⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hp)
  exact ⟨C, hc, ⟨p, mem_interior_iff_mem_nhds.mpr hC⟩, hsub⟩

/-- A countable list of nonempty open rectangles refines every nonempty open set in the square. -/
private theorem rectangle_list : ∃ u v : ℕ → Set I,
    (∀ n, IsOpen (u n) ∧ (u n).Nonempty ∧ IsOpen (v n) ∧ (v n).Nonempty) ∧
    ∀ H : Set (I × I), IsOpen H → H.Nonempty → ∃ n, u n ×ˢ v n ⊆ H := by
  let S := I × I
  obtain ⟨b, hb, hpb, _⟩ := (isBasis_countableBasis S).exists_subset_of_mem_open
    (mem_univ (0, 0)) isOpen_univ
  obtain ⟨A, hA⟩ := (countable_countableBasis S).exists_eq_range ⟨b, hb⟩
  have hA' (n : ℕ) : A n ∈ countableBasis S := hA ▸ mem_range_self n
  have hrec (n : ℕ) : ∃ u v : Set I,
      (IsOpen u ∧ u.Nonempty ∧ IsOpen v ∧ v.Nonempty) ∧ u ×ˢ v ⊆ A n := by
    obtain ⟨⟨x, y⟩, hxy⟩ := nonempty_of_mem_countableBasis (hA' n)
    obtain ⟨u, v, hu, hv, hx, hy, hsub⟩ :=
      isOpen_prod_iff.mp (isOpen_of_mem_countableBasis (hA' n)) x y hxy
    exact ⟨u, v, ⟨hu, ⟨x, hx⟩, hv, ⟨y, hy⟩⟩, hsub⟩
  choose u v huv hsub using hrec
  refine ⟨u, v, huv, fun H hH ⟨p, hp⟩ ↦ ?_⟩
  obtain ⟨c, hc, _, hcH⟩ := (isBasis_countableBasis S).exists_subset_of_mem_open hp hH
  obtain ⟨n, rfl⟩ := (hA ▸ hc : c ∈ range A)
  exact ⟨n, (hsub n).trans hcH⟩

/-- A continuous surjection onto the unit square suffices for the picker to win. -/
theorem selective_of_square {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (p : X → unitInterval × unitInterval) (hp : Continuous p) (hps : Surjective p) :
    QagtPartQ3.IsDiscretelyGSelective (QagtPartQ3.CpUnitInterval X) := by
  classical
  obtain ⟨L, hL, hLs, hmin⟩ := Sapirovskii.exists_minimal_isClosed_image_eq_univ hp hps
  have hlift (y : I × I) : ∃ x ∈ L, p x = y :=
    (show y ∈ p '' L by rw [hLs]; trivial)
  obtain ⟨u, v, huv, hbasis⟩ := rectangle_list
  have hu (n : ℕ) : (u (n / 2)).Infinite := by
    obtain ⟨x, hx⟩ := (huv (n / 2)).2.1
    exact infinite_of_mem_nhds x ((huv _).1.mem_nhds hx)
  obtain ⟨t, ht, htu⟩ := exists_distinct_representatives (fun n ↦ u (n / 2)) hu
  choose J hJ hjne hjsub using fun n ↦ closed_piece (huv n).2.2.1 (huv n).2.2.2
  let block (i : ℕ) (C : Set I) : Set X := L ∩ p ⁻¹' ({t i} ×ˢ C)
  let E (i : ℕ) := block i (J (i / 2))
  let B (i : ℕ) : Set (Set X) :=
    {A | ∃ C : Set I, IsClosed C ∧ (interior C).Nonempty ∧ C ⊆ J (i / 2) ∧ A = block i C}
  have mono (i : ℕ) {C D : Set I} (h : C ⊆ D) : block i C ⊆ block i D :=
    fun _ hx ↦ ⟨hx.1, hx.2.1, h hx.2.2⟩
  refine selective_of_blocks E B (fun i ↦ ⟨E i, J _, hJ _, hjne _, Subset.rfl, rfl⟩) ?_ ?_ ?_ ?_
  · rintro i _ ⟨C, hC, hci, hsub, rfl⟩
    obtain ⟨y, hy⟩ := hci
    obtain ⟨x, hx, hpx⟩ := hlift (t i, y)
    have hpx' : p x ∈ {t i} ×ˢ C := by
      rw [hpx]
      exact ⟨rfl, interior_subset hy⟩
    exact ⟨⟨x, hx, hpx'⟩, hL.inter ((isClosed_singleton.prod hC).preimage hp), mono i hsub⟩
  · rintro i _ ⟨C, hC, hci, hsub, rfl⟩ Q hQ
    let S := (fun x ↦ (p x).2) '' Q
    have hs : S.Finite := hQ.image _
    obtain ⟨y, hy⟩ := hci
    have hi := infinite_of_mem_nhds y (isOpen_interior.mem_nhds hy)
    obtain ⟨z, hz, hzs⟩ := hi.exists_notMem_finite hs
    obtain ⟨D, hD, hdne, hd⟩ := closed_piece (isOpen_interior.sdiff hs.isClosed) ⟨z, hz, hzs⟩
    have hdc : D ⊆ C := fun x hx ↦ interior_subset (hd hx).1
    refine ⟨block i D, ⟨D, hD, hdne, hdc.trans hsub, rfl⟩, mono i hdc, disjoint_left.mpr ?_⟩
    exact fun x hx h ↦ (hd h.2.2).2 (mem_image_of_mem _ hx)
  · intro i j hij
    exact disjoint_left.mpr fun x hx hy ↦
      hij (ht ((show (p x).1 = t i from hx.2.1).symm.trans hy.2.1))
  · intro f
    obtain ⟨z, hz, _⟩ := hlift (0, 0)
    let U := {x | dist (f.val x : ℝ) (f.val z) < 1 / 4}
    have hU : IsOpen U := Metric.isOpen_ball.preimage (continuous_subtypeVal.comp f.property)
    have hzU : z ∈ U := by simp only [one_div, mem_ofPred_eq, dist_self, inv_pos, Nat.ofNat_pos, U]
    let H := (p '' (L \ U))ᶜ
    have hH : IsOpen H := ((hL.sdiff hU).isCompact.image hp).isClosed.isOpen_compl
    have hHne : H.Nonempty := by
      by_contra! he
      have heq : p '' (L \ U) = univ := eq_univ_iff_forall.mpr fun y ↦ by
        by_contra hy
        exact (show y ∉ H by rw [he]; exact notMem_empty _) hy
      exact ((hmin _ (hL.sdiff hU) sdiff_subset heq).symm ▸ hz : z ∈ L \ U).2 hzU
    obtain ⟨n, hn⟩ := hbasis H hH hHne
    have near (i : ℕ) (hi : i / 2 = n) (x : X) (hx : x ∈ E i) : x ∈ U := by
      have hxu := (show (p x).1 = t i from hx.2.1) ▸ htu i
      have hy := hjsub _ hx.2.2
      rw [hi] at hxu hy
      exact by_contra fun h ↦ hn ⟨hxu, hy⟩ ⟨x, ⟨hx.1, h⟩, rfl⟩
    refine ⟨n, fun a ha b hb ↦ ?_⟩
    have hfa := near (2 * n) (by omega) a ha
    have hfb := near (2 * n + 1) (by omega) b hb
    change dist (f.val a : ℝ) (f.val z) < _ at hfa
    change dist (f.val b : ℝ) (f.val z) < _ at hfb
    rw [Real.dist_eq, abs_lt] at hfa hfb
    rw [abs_lt]
    constructor <;> linarith [hfa.1, hfa.2, hfb.1, hfb.2]

end TopologyByExample.OpenProblems.Solutions.DiscreteSelection

end
end _Consolidated_003

-- Source: AlexandroffDimension/Kernel.lean
section _Consolidated_004

/-!
# Alexandroff `T₀`-spaces with `Ind = m` and exactly `n` closed sets of maximal `Ind_F`

For an Alexandroff space `X` with `Ind(X) = m` let `C(X)` be the family of closed sets `F` with
`Ind_F(X) = m`. We show that the comb with a tail `Tail m c` (see `Tail.lean`) has
`|C(X)| = c + 1` when `m ≥ 2` (`card_kernel`) and `|C(X)| = c + 2` when `m = 1`
(`card_kernel_one`). Hence every pair `(m, n)` of positive integers other than `(1, 1)` is
realised (`exists_of_two_le`, `exists_of_two_le_card`); the pair `(1, 1)` is impossible.

For `m ≥ 2` the members of `C(X)` are the closed sets whose only tooth is `p m`, that is the
sets `G t = {p m} ∪ {r k : k < t}` for `t ≤ c`: they all have the same upper closure, whose
frontier is the comb of one dimension less, and any other tooth `p i` in `F` makes the frontier
of the upper closure have height `≤ i - 1 ≤ m - 2`. For `m = 1` one also has `{p 0}`.

The family was found by the agents by computer search over small finite posets (exhaustive
enumeration of posets up to isomorphism, with a program computing the dimension functions as
defined in this library), and then proved in general here. The question is Question 3.38 of
the survey *Dimension theory and Alexandroff topological spaces* by D. N. Georgiou, Y. Hattori,
A. C. Megaritis and F. Sereti (Questions and Answers in General Topology 42 (2024)); no
published answer was found by one bibliographic search. Not claimed as new; not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AlexPoset

namespace Tail

variable {m c : ℕ}

/-- The closed set `{p m} ∪ {r k : k < t}`. -/
def G (m c t : ℕ) : Set (Tail m c) :=
  {x | x = p (Fin.last m) ∨ ∃ k : Fin c, x = r k ∧ (k : ℕ) < t}

/-- Teeth of `G t`. -/
@[simp] theorem p_mem_G {i : Fin (m + 1)} {t : ℕ} : p i ∈ G m c t ↔ i = Fin.last m := by
  simp only [G, mem_ofPred_eq, p.injEq, reduceCtorEq, false_and, exists_false, or_false]

/-- No spine point lies in `G t`. -/
@[simp] theorem q_notMem_G {j : Fin m} {t : ℕ} : q j ∉ G m c t := by
  simp only [G, mem_ofPred_eq, reduceCtorEq, false_and, exists_false, or_self, not_false_eq_true]

/-- Tail points of `G t`. -/
@[simp] theorem r_mem_G {k : Fin c} {t : ℕ} : r k ∈ G m c t ↔ (k : ℕ) < t := by
  simp only [G, mem_ofPred_eq, reduceCtorEq, r.injEq, exists_eq_left', false_or]

/-- `G t` is closed. -/
theorem isClosed_G (t : ℕ) : IsClosed (G m c t) := by
  refine isClosed_iff.2 fun a b hba ha => ?_
  cases a with
  | p i =>
    rw [eq_of_le_p hba]
    exact ha
  | q j => exact absurd ha q_notMem_G
  | r k =>
    rw [r_mem_G] at ha
    cases b with
    | p i =>
      rw [p_mem_G]
      exact Fin.ext (p_le_r.1 hba)
    | q j => exact absurd hba not_q_le_r
    | r k' =>
      rw [r_mem_G]
      exact lt_of_le_of_lt (Fin.le_def.1 (r_le_r.1 hba)) ha

/-- `t ↦ G t` is injective on `t ≤ c`. -/
theorem G_injective : Function.Injective fun t : Fin (c + 1) => G m c t := by
  have key : ∀ t t' : Fin (c + 1), G m c t = G m c t' → (t : ℕ) ≤ t' := by
    intro t t' h
    by_contra hlt
    have hmem : r ⟨t', by omega⟩ ∈ G m c t := r_mem_G.2 (by simp only [Fin.val_fin_lt]; omega)
    rw [h, r_mem_G] at hmem
    exact lt_irrefl _ hmem
  intro t t' h
  exact Fin.ext (le_antisymm (key t t' h) (key t' t h.symm))

/-- For `m ≥ 1`, the closed sets whose only tooth is `p m` are the sets `G t`, `t ≤ c`. -/
theorem shape_iff (hm : 1 ≤ m) {F : Set (Tail m c)} (hF : IsClosed F) :
    (p (Fin.last m) ∈ F ∧ ∀ i : Fin (m + 1), (i : ℕ) < m → p i ∉ F) ↔
      ∃ t : Fin (c + 1), F = G m c t := by
  constructor
  · rintro ⟨hlast, hp⟩
    have hS : IsLowerSet {k : Fin c | r k ∈ F} := fun a b hab ha =>
      isClosed_iff.1 hF (r_le_r.2 hab) ha
    have key : ∀ t : Fin (c + 1), (∀ k : Fin c, r k ∈ F ↔ (k : ℕ) < t) → F = G m c t := by
      intro t ht
      ext x
      cases x with
      | p i =>
        rw [p_mem_G]
        constructor
        · intro hi
          by_contra hne
          exact hp i (by
            have := Fin.val_lt_last hne
            simpa only [gt_iff_lt] using this) hi
        · rintro rfl
          exact hlast
      | q j =>
        refine iff_of_false (fun hj => hp 0 (by simp; omega) ?_) q_notMem_G
        exact isClosed_iff.1 hF (show (p 0 : Tail m c) ≤ q j by simp) hj
      | r k => rw [r_mem_G]; exact ht k
    rcases hS.eq_univ_or_Iio with h | ⟨a, h⟩
    · refine ⟨Fin.last c, key _ fun k => ?_⟩
      have hk : k ∈ {k : Fin c | r k ∈ F} := h ▸ mem_univ k
      simpa only [Fin.val_last, Fin.is_lt, iff_true, mem_ofPred_eq] using hk
    · refine ⟨⟨a, by omega⟩, key _ fun k => ?_⟩
      have h' := Set.ext_iff.1 h k
      rw [mem_ofPred_eq, mem_Iio] at h'
      exact h'.trans Fin.lt_def
  · rintro ⟨t, rfl⟩
    refine ⟨p_mem_G.2 rfl, fun i hi hmem => ?_⟩
    rw [p_mem_G] at hmem
    subst hmem
    rw [Fin.val_last] at hi
    exact lt_irrefl _ hi

/-- A tooth outside `G t` other than `p m` is not in the upper closure of `G t`. -/
theorem p_notMem_upperClosure_G {i : Fin (m + 1)} (hi : (i : ℕ) < m) (t : ℕ) :
    p i ∉ (upperClosure (G m c t) : Set (Tail m c)) := by
  intro h
  obtain ⟨a, ha, hai⟩ := mem_upperClosure.1 h
  rw [eq_of_le_p hai, p_mem_G] at ha
  subst ha
  rw [Fin.val_last] at hi
  exact lt_irrefl _ hi

/-! ### `m ≥ 2` -/

/-- For `m ≥ 2`, `C(Tail m c)` consists of the sets `G t`, `t ≤ c`. -/
theorem kernel_eq (hm : 2 ≤ m) :
    {F : Set (Tail m c) | IsClosed F ∧ LargeIndAtClosedLe m (Tail m c) F ∧
      ¬ LargeIndAtClosedLe (m - 1) (Tail m c) F} = range fun t : Fin (c + 1) => G m c t := by
  obtain ⟨k, rfl⟩ : ∃ k, m = k + 2 := ⟨m - 2, by omega⟩
  have hsub : k + 2 - 1 = k + 1 := rfl
  ext F
  simp only [mem_ofPred_eq, mem_range, hsub, largeIndAtClosedLe_succ_iff]
  constructor
  · rintro ⟨hF, -, hn⟩
    have hlast : p (Fin.last (k + 2)) ∈ F := by
      by_contra hlast
      by_cases h : ∃ i, p i ∈ F
      · obtain ⟨i, hi⟩ := h
        have hne : i ≠ Fin.last (k + 2) := fun h' => hlast (h' ▸ hi)
        have := Fin.val_lt_last hne
        exact hn (frontier_largeInd_le hF hi (by omega))
      · exact hn (frontier_largeInd_le_of_forall hF (fun i hi => h ⟨i, hi⟩) k)
    obtain ⟨t, rfl⟩ := (shape_iff (by omega) hF).1 ⟨hlast, fun i hi hiF =>
      hn (frontier_largeInd_le hF hiF (by omega))⟩
    exact ⟨t, rfl⟩
  · rintro ⟨t, rfl⟩
    refine ⟨isClosed_G t, ?_, ?_⟩
    · have := largeIndAtClosedLe_of_largeInd (by omega)
        (largeInd_le (m := k + 2) (c := c) (by omega)) (isClosed_G (t : ℕ))
      simpa only [largeIndAtClosedLe_succ_iff] using this
    · set W := (upperClosure (G (k + 2) c t) : Set (Tail (k + 2) c))
      have hv : q (Fin.last (k + 1)) ∈ W :=
        mem_upperClosure.2 ⟨p (Fin.last (k + 2)), p_mem_G.2 rfl, by simp⟩
      have hpW : ∀ i, p ⟨min i (k + 1), by omega⟩ ∈ frontier W := by
        intro i
        rw [mem_frontier_iff (upperClosure _).upper]
        refine ⟨p_notMem_upperClosure_G (by simp only; omega) t, _, hv, ?_⟩
        simp only [p_le_q, Fin.val_last]
        omega
      have hqW : ∀ j, q ⟨min (j - 1) k, by omega⟩ ∈ frontier W := by
        intro j
        rw [mem_frontier_iff (upperClosure _).upper]
        refine ⟨fun h => ?_, _, hv, by simp only [q_le_q, Fin.le_def, Fin.val_last]; omega⟩
        obtain ⟨a, ha, haj⟩ := mem_upperClosure.1 h
        cases a with
        | p i =>
          rw [p_mem_G] at ha
          subst ha
          simp only [p_le_q, Fin.val_last] at haj
          omega
        | q _ => exact q_notMem_G ha
        | r _ => exact not_r_le_q haj
      refine not_largeInd_subtype_of_config k _ _ _ hpW hqW ⟨?_, ?_, ?_, ?_, ?_⟩
      · intro i _ a ha
        exact eq_of_le_p ha
      · intro i hi j hj h
        have := congrArg Fin.val (p_le_p.1 h.le)
        simp only at this
        omega
      · intro i j h1 h2 h3
        simp only [p_le_q]
        omega
      · intro i j h1 h2 h3 h
        simp only [p_le_q] at h
        omega
      · intro j j' h1 h2 h3
        simp only [q_le_q, Fin.le_def]
        omega

/-- For `m ≥ 2`, `|C(Tail m c)| = c + 1`. -/
theorem card_kernel (hm : 2 ≤ m) :
    #{F : Set (Tail m c) | IsClosed F ∧ LargeIndAtClosedLe m (Tail m c) F ∧
      ¬ LargeIndAtClosedLe (m - 1) (Tail m c) F} = ((c + 1 : ℕ) : Cardinal.{0}) := by
  rw [kernel_eq hm, Cardinal.mk_range_eq _ G_injective, Cardinal.mk_fin]

/-! ### `m = 1` -/

/-- The members of `C(Tail 1 c)`: `{p 0}` and the sets `G t`. -/
def H (c : ℕ) : Option (Fin (c + 1)) → Set (Tail 1 c)
  | none => {p 0}
  | some t => G 1 c t

/-- `H` is injective. -/
theorem H_injective : Function.Injective (H c) := by
  have hne : ∀ t : Fin (c + 1), ({p 0} : Set (Tail 1 c)) ≠ G 1 c t := by
    intro t h
    have : p (Fin.last 1) ∈ ({p 0} : Set (Tail 1 c)) := h ▸ p_mem_G.2 rfl
    simp only [Fin.isValue, Fin.reduceLast, mem_singleton_iff, p.injEq, Nat.reduceAdd,
        one_ne_zero] at this
  rintro (_ | t) (_ | t') h
  · rfl
  · exact absurd h (hne t')
  · exact absurd h.symm (hne t)
  · exact congrArg some (G_injective h)

/-- For `m = 1`, `C(Tail 1 c)` consists of `{p 0}` and the sets `G t`, `t ≤ c`. -/
theorem kernel_eq_one :
    {F : Set (Tail 1 c) | IsClosed F ∧ LargeIndAtClosedLe 1 (Tail 1 c) F ∧
      ¬ LargeIndAtClosedLe (1 - 1) (Tail 1 c) F} = range (H c) := by
  have hsub : 1 - 1 = 0 := rfl
  have h01 : ∀ i : Fin 2, i = 0 ∨ i = Fin.last 1 := by
    intro i
    rcases i with ⟨_ | _ | _, hi⟩
    · exact Or.inl rfl
    · exact Or.inr rfl
    · omega
  have hlast0 : (Fin.last 1 : Fin 2) ≠ 0 := by decide
  ext F
  simp only [mem_ofPred_eq, mem_range, hsub, largeIndAtClosedLe_zero_iff]
  constructor
  · rintro ⟨hF, -, hn⟩
    by_cases h0 : p 0 ∈ F <;> by_cases h1 : p (Fin.last 1) ∈ F
    · refine absurd ?_ hn
      have : (upperClosure F : Set (Tail 1 c)) = univ := by
        refine eq_univ_of_forall fun x => mem_upperClosure.2 ?_
        cases x with
        | p i => rcases h01 i with rfl | rfl <;> exact ⟨_, ‹_›, le_rfl⟩
        | q j => exact ⟨p 0, h0, by simp⟩
        | r k => exact ⟨p (Fin.last 1), h1, by simp⟩
      rw [this, frontier_univ]
    · refine ⟨none, ?_⟩
      ext x
      simp only [H, mem_singleton_iff]
      cases x with
      | p i =>
        rcases h01 i with rfl | rfl
        · simpa only [Fin.isValue, true_iff] using h0
        · simpa only [Fin.reduceLast, Fin.isValue, p.injEq, Nat.reduceAdd, one_ne_zero,
            false_iff] using h1
      | q j =>
        refine iff_of_false (by simp) (fun hj => h1 ?_)
        exact isClosed_iff.1 hF (show (p (Fin.last 1) : Tail 1 c) ≤ q j by simp) hj
      | r k =>
        refine iff_of_false (by simp) (fun hk => h1 ?_)
        exact isClosed_iff.1 hF (show (p (Fin.last 1) : Tail 1 c) ≤ r k by simp) hk
    · obtain ⟨t, rfl⟩ := (shape_iff le_rfl hF).1 ⟨h1, fun i hi => by
        rw [show i = 0 from Fin.ext (by simp; omega)]
        exact h0⟩
      exact ⟨some t, rfl⟩
    · exact absurd (frontier_upperClosure_eq_empty hF fun i => by
        rcases h01 i with rfl | rfl <;> assumption) hn
  · rintro ⟨o, rfl⟩
    have hcl : IsClosed (H c o) := by
      cases o with
      | none =>
        refine isClosed_iff.2 fun a b hba ha => ?_
        simp only [H, mem_singleton_iff] at ha ⊢
        subst ha
        exact eq_of_le_p hba
      | some t => exact isClosed_G t
    refine ⟨hcl, largeIndAtClosedLe_of_largeInd one_pos (largeInd_le le_rfl) hcl, ?_⟩
    refine Set.ne_empty_iff_nonempty.2 ?_
    cases o with
    | none =>
      refine ⟨p (Fin.last 1), ?_⟩
      rw [mem_frontier_iff (upperClosure _).upper]
      refine ⟨fun h => ?_, q 0, mem_upperClosure.2 ⟨p 0, rfl, by simp⟩, by simp⟩
      obtain ⟨a, ha, hai⟩ := mem_upperClosure.1 h
      rw [eq_of_le_p hai, H, mem_singleton_iff] at ha
      exact hlast0 (Tail.p.inj ha)
    | some t =>
      refine ⟨p 0, ?_⟩
      rw [mem_frontier_iff (upperClosure _).upper]
      exact ⟨p_notMem_upperClosure_G (by simp) t, q 0,
        mem_upperClosure.2 ⟨p (Fin.last 1), p_mem_G.2 rfl, by simp⟩, by simp⟩

/-- For `m = 1`, `|C(Tail 1 c)| = c + 2`. -/
theorem card_kernel_one :
    #{F : Set (Tail 1 c) | IsClosed F ∧ LargeIndAtClosedLe 1 (Tail 1 c) F ∧
      ¬ LargeIndAtClosedLe (1 - 1) (Tail 1 c) F} = ((c + 2 : ℕ) : Cardinal.{0}) := by
  rw [kernel_eq_one, Cardinal.mk_range_eq _ H_injective, Cardinal.mk_option, Cardinal.mk_fin]
  push_cast
  ring

end Tail

/-! ### The realisation theorems -/

/-- For `m ≥ 2` and `n ≥ 1` there is an Alexandroff `T₀`-space with `Ind = m` and exactly `n`
closed sets `F` with `Ind_F = m`: the statement of
`QagtPartQ3.GeorgiouAlexandroffT0LargeIndGeTwoExactKernelCard`. -/
theorem exists_of_two_le (m n : ℕ) (hm : 2 ≤ m) (hn : 0 < n) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      IsAlexandroffSpace X ∧ T0Space X ∧ ExactLargeInd m X ∧
      #{F : Set X | IsClosed F ∧ LargeIndAtClosedLe m X F ∧
        ¬ LargeIndAtClosedLe (m - 1) X F} = (n : Cardinal.{0}) := by
  refine ⟨Tail m (n - 1), inferInstance, isAlexandroffSpace, inferInstance,
    Tail.exactLargeInd (by omega), ?_⟩
  rw [Tail.card_kernel hm, Nat.sub_add_cancel hn]

/-- For `m ≥ 1` and `n ≥ 2` there is an Alexandroff `T₀`-space with `Ind = m` and exactly `n`
closed sets `F` with `Ind_F = m`: the statement of
`QagtPartQ3.GeorgiouAlexandroffT0LargeIndExactKernelCardGeTwo`. -/
theorem exists_of_two_le_card (m n : ℕ) (hm : 0 < m) (hn : 2 ≤ n) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      IsAlexandroffSpace X ∧ T0Space X ∧ ExactLargeInd m X ∧
      #{F : Set X | IsClosed F ∧ LargeIndAtClosedLe m X F ∧
        ¬ LargeIndAtClosedLe (m - 1) X F} = (n : Cardinal.{0}) := by
  rcases Nat.lt_or_ge m 2 with h | h
  · obtain rfl : m = 1 := by omega
    refine ⟨Tail 1 (n - 2), inferInstance, isAlexandroffSpace, inferInstance,
      Tail.exactLargeInd le_rfl, ?_⟩
    rw [Tail.card_kernel_one, Nat.sub_add_cancel hn]
  · exact exists_of_two_le m n h (by omega)

end TopologyByExample.OpenProblems.Solutions.AlexPoset

end
end _Consolidated_004

-- Source: ModCompact.lean
section _Consolidated_005

/-!
# An abelian group that is not minimizable modulo compact

A counterexample to Question 2.3 in Dikranjan, He and Peng,
*Open questions on products of minimal groups*, QAGT 42 (2024), p. 83.

Take the torsion subgroup G of a product of more than continuum many
circles. It is divisible. Every separating subgroup B of its character
group is uncountable (by size) and torsion-free (by divisibility).
An independent sequence in B can therefore be mapped onto an enumeration
of the rationals, and divisibility of ℚ extends this map to B.

Suppose G were a quotient of a minimal abelian group H by a compact
subgroup K. Embed H densely in its compact completion C by the
Prodanov–Stoyanov theorem. The characters of C trivial on K induce a
separating subgroup B on G. Extend the surjection B → ℚ to a homomorphism
p from the character group of C.

The kernel of p is proper. By the character lemma from 0898, its common
annihilator N in C is a nontrivial closed subgroup. If h in H belongs to N,
take n positive killing its image in G. For each character c of C choose
a character b from B with p(b) = p(c)/n. Then c/b^n is trivial at h,
and so is b^n. Thus every character is trivial at h and h is the identity.
This contradicts minimality of H.

This proof was developed by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Function Topology
namespace TopologyByExample.OpenProblems.Solutions.ModCompact
open TbeOp0898 CompactAbelian QagtPartQ3
noncomputable section

private abbrev I := Set (ℕ → Circle)
private abbrev L := I → AddCircle (1 : ℝ)
private abbrev D := AddCommGroup.torsion L
private abbrev G := Multiplicative D

private theorem large : ∃ v : I → G, Injective v := by
  classical
  let a : AddCircle (1 : ℝ) := ↑((1 : ℝ) / 2)
  have ha : a + a = 0 := by
    unfold a
    rw [← AddCircle.coe_add, add_halves]
    simp only [QuotientAddGroup.eq_zero_iff, AddSubgroup.mem_zmultiples]
  have hn : a ≠ 0 := by
    have h : ‖a‖ = |(1 : ℝ) / 2| :=
      (AddCircle.norm_coe_eq_abs_iff 1 one_ne_zero).mpr (by norm_num)
    intro e
    rw [e, norm_zero] at h
    norm_num at h
  let w (i : I) : L := fun j ↦ if i = j then a else 0
  have hw (i) : w i ∈ D := by
    rw [AddCommGroup.mem_torsion, isOfFinAddOrder_iff_nsmul_eq_zero]
    refine ⟨2, by decide, ?_⟩
    rw [two_smul]
    funext j
    change w i j + w i j = 0
    unfold w
    split
    · exact ha
    · exact add_zero _
  refine ⟨fun i ↦ Multiplicative.ofAdd (⟨w i, hw i⟩ : D), ?_⟩
  intro i j h
  have e : w i = w j := congrArg (fun x : G ↦ x.toAdd.val) h
  by_contra hij
  exact hn (by simpa only [↓reduceIte, Ne.symm hij, w] using congrFun e i)

private theorem all_torsion (g : G) : ∃ n : ℕ, n ≠ 0 ∧ g ^ n = 1 := by
  obtain ⟨n, hn, hz⟩ := isOfFinAddOrder_iff_nsmul_eq_zero.mp
    ((AddCommGroup.mem_torsion _).mp g.toAdd.property)
  refine ⟨n, hn.ne', Multiplicative.toAdd.injective ?_⟩
  exact Subtype.ext hz

private theorem divisible (x : G) (n : ℤ) (hn : n ≠ 0) : ∃ y : G, y ^ n = x := by
  let y := DivisibleBy.div x.toAdd.val n
  have h : n • y = x.toAdd.val := DivisibleBy.div_cancel _ hn
  have hy : y ∈ D := by
    obtain ⟨m, hm, hz⟩ := isOfFinAddOrder_iff_zsmul_eq_zero.mp
      ((AddCommGroup.mem_torsion _).mp x.toAdd.property)
    rw [AddCommGroup.mem_torsion, isOfFinAddOrder_iff_zsmul_eq_zero]
    exact ⟨m * n, mul_ne_zero hm hn, by rw [mul_smul, h, hz]⟩
  exact ⟨Multiplicative.ofAdd (⟨y, hy⟩ : D), Multiplicative.toAdd.injective (Subtype.ext h)⟩

private theorem onto_rat {M : Type} [AddCommGroup M] (hc : ¬ Countable M)
    (ht : ∀ n : ℤ, n ≠ 0 → {x : M | n • x = 0}.Countable) :
    ∃ f : M →+ ℚ, Surjective f := by
  classical
  obtain ⟨s, hs, hi⟩ := exists_uncountable_linearIndepOn hc ht
  have : Infinite s := by
    rw [infinite_coe_iff]
    exact fun h ↦ hs h.countable
  let e := Infinite.natEmbedding s
  obtain ⟨a, ha⟩ := exists_surjective_nat ℚ
  let v (i : ℕ) : M := (e i).val
  have hv : LinearIndependent ℤ v := hi.comp e e.injective
  obtain ⟨f, hf⟩ := (Module.Baer.of_divisible ℚ).extension_property
    (Finsupp.linearCombination ℤ v) hv (Finsupp.linearCombination ℤ a)
  refine ⟨f.toAddMonoidHom, fun q ↦ ?_⟩
  obtain ⟨i, rfl⟩ := ha q
  have h := DFunLike.congr_fun hf (Finsupp.single i 1)
  refine ⟨v i, ?_⟩
  simpa only [LinearMap.toAddMonoidHom_coe, LinearMap.coe_comp, comp_apply,
      Finsupp.linearCombination_single, one_smul] using h

private theorem bad_group :
    ∃ (Y : Type) (_ : CommGroup Y), (∀ g : Y, ∃ n : ℕ, n ≠ 0 ∧ g ^ n = 1) ∧
      ∀ (B : Subgroup (Y →* Circle)), (∀ g : Y, g ≠ 1 → ∃ b ∈ B, b g ≠ 1) →
        ∃ f : Additive B →+ ℚ, Surjective f := by
  refine ⟨G, inferInstance, all_torsion, fun B hb ↦ onto_rat ?_ ?_⟩
  · intro hc
    have : Countable B := hc
    obtain ⟨f, hf⟩ := exists_surjective_nat B
    obtain ⟨v, hv⟩ := large
    apply cantor_injective (fun i n ↦ (f n).val (v i))
    intro i j h
    apply hv
    by_contra he
    obtain ⟨b, hmem, hne⟩ := hb _ (div_ne_one.mpr he)
    obtain ⟨n, hn⟩ := hf ⟨b, hmem⟩
    have hl : (f n).val (v i) = (f n).val (v j) := congrFun h n
    rw [hn] at hl
    exact hne (by rw [map_div]; exact div_eq_one.mpr hl)
  · intro n hn
    refine (countable_singleton (0 : Additive B)).mono ?_
    intro b h
    change n • b = 0 at h
    apply Additive.toMul.injective
    apply Subtype.ext
    apply MonoidHom.ext
    intro g
    obtain ⟨y, rfl⟩ := divisible g n hn
    have he : b.toMul.val ^ n = 1 := congrArg (fun a : Additive B ↦ a.toMul.val) h
    rw [map_zpow]
    exact DFunLike.congr_fun he y

private theorem obstruction (G : Type) [CommGroup G]
    (ht : ∀ g : G, ∃ n : ℕ, n ≠ 0 ∧ g ^ n = 1)
    (hG : ∀ (B : Subgroup (G →* Circle)), (∀ g : G, g ≠ 1 → ∃ b ∈ B, b g ≠ 1) →
      ∃ f : Additive B →+ ℚ, Surjective f) : ¬ IsMinimizableModuloCompact G := by
  rintro ⟨H, _, _, K, π, hm, hk, hp, hker⟩
  have := hm.1
  have := hm.2.1
  obtain ⟨C, _, _, _, _, _, i, hi, hd⟩ := Prodanov.exists_compact_completion H hm
  let Γ := ContinuousMonoidHom C Circle
  let B : Subgroup (G →* Circle) :=
    { carrier := {b | ∃ c : Γ, ∀ h, c (i h) = b (π h)}
      one_mem' := ⟨1, fun _ ↦ rfl⟩
      mul_mem' := by
        rintro b d ⟨c, hc⟩ ⟨e, he⟩
        exact ⟨c * e, fun h ↦ congrArg₂ (· * ·) (hc h) (he h)⟩
      inv_mem' := by
        rintro b ⟨c, hc⟩
        exact ⟨c⁻¹, fun h ↦ congrArg Inv.inv (hc h)⟩ }
  have sep (g : G) (hg : g ≠ 1) : ∃ b ∈ B, b g ≠ 1 := by
    obtain ⟨h, rfl⟩ := hp g
    have he : i h ∉ K.map i := by
      rintro ⟨y, hy, hyh⟩
      exact hg ((hker h).mpr (hi.injective hyh ▸ hy))
    obtain ⟨c, hc, hne⟩ := exists_char_of_notMem (K.map i) (hk.image hi.continuous).isClosed he
    let u := c.toMonoidHom.comp i
    have hs : π.ker ≤ u.ker := fun x hx ↦ hc _ ⟨x, (hker _).mp hx, rfl⟩
    obtain ⟨a, ha⟩ := hp.hasRightInverse
    let b := π.liftOfRightInverseAux a ha u hs
    have hb (x : H) : c (i x) = b (π x) :=
      (π.liftOfRightInverseAux_comp_apply a ha u hs x).symm
    exact ⟨b, ⟨c, hb⟩, (hb h) ▸ hne⟩
  obtain ⟨q, hq⟩ := hG B sep
  have hh (b : B) : ∃ c : Γ, ∀ h, c (i h) = b.val (π h) := b.property
  choose e he using hh
  have ext (c d : Γ) (h : ∀ x : H, c (i x) = d (i x)) : c = d :=
    DFunLike.coe_injective (hd.equalizer c.continuous d.continuous (funext h))
  let ι : Additive B →+ Additive Γ := AddMonoidHom.mk'
    (fun b ↦ Additive.ofMul (e b.toMul)) (by
      intro b d
      apply Additive.toMul.injective
      apply ext
      intro x
      exact (he _ x).trans (congrArg₂ (· * ·) (he b.toMul x) (he d.toMul x)).symm)
  have hinj : Injective ι := by
    intro b d h
    have h' : e b.toMul = e d.toMul := congrArg Additive.toMul h
    apply Additive.toMul.injective
    apply Subtype.ext
    apply MonoidHom.ext
    intro y
    obtain ⟨x, rfl⟩ := hp y
    rw [← he, ← he, h']
  obtain ⟨p, hp'⟩ := (Module.Baer.of_divisible ℚ).extension_property_addMonoidHom ι hinj q
  let M := p.ker.toSubgroup
  let N : Subgroup C := ⨅ b : M, b.val.toMonoidHom.ker
  have hn (x : C) : x ∈ N ↔ ∀ c ∈ M, c x = 1 := by
    simp only [N, Subgroup.mem_iInf, Subtype.forall, MonoidHom.mem_ker]
    rfl
  have hc : IsClosed (N : Set C) := by
    rw [show (N : Set C) = ⋂ b : M, {x : C | b.val x = 1} by
      ext x; simp only [SetLike.mem_coe, hn, mem_iInter, mem_ofPred_eq, Subtype.forall]]
    exact isClosed_iInter fun b ↦ isClosed_eq b.val.continuous continuous_const
  have hne : N ≠ ⊥ := by
    intro hn'
    obtain ⟨b, hb⟩ := hq 1
    have hv := mem_of_separating M (fun x hx ↦
      Subgroup.mem_bot.mp (hn' ▸ (hn x).mpr hx)) (e b.toMul)
    have hz : p (ι b) = 0 := hv
    rw [← AddMonoidHom.comp_apply, hp', hb] at hz
    exact one_ne_zero hz
  apply TbeOp1153.not_isMinimalGroup_of_closedSubgroup i hi.continuous hd N hc hne _ hm
  intro h hN
  obtain ⟨n, hn', hu⟩ := ht (π h)
  by_contra hne'
  obtain ⟨c, hc'⟩ := compactAbelianCharsSeparate C inferInstance inferInstance inferInstance
    (i h) (fun hh ↦ hne' (hi.injective (hh.trans (map_one i).symm)))
  obtain ⟨b, hb⟩ := hq (p (Additive.ofMul c) / n)
  have hq' : p (ι b) = p (Additive.ofMul c) / n := by
    rw [← AddMonoidHom.comp_apply, hp', hb]
  have hv : c / e b.toMul ^ n ∈ M := by
    change p (Additive.ofMul c - n • ι b) = 0
    rw [map_sub, map_nsmul, hq', nsmul_eq_mul, mul_div_cancel₀ _ (by exact_mod_cast hn'),
      sub_self]
  have hy := (hn _).mp hN _ hv
  change (c / e b.toMul ^ n) (i h) = 1 at hy
  rw [← evalHom_apply (i h), map_div, map_pow, evalHom_apply, evalHom_apply] at hy
  rw [he, ← map_pow, hu, map_one, div_one] at hy
  exact hc' hy

/-- A compact kernel cannot suffice for every abstract abelian quotient. -/
public theorem op0887 : ¬ DikranjanHePengEveryAbelianMinimizableModCompact := by
  intro h
  obtain ⟨Y, _, ht, hs⟩ := bad_group
  exact obstruction Y ht hs (h Y)

end
end TopologyByExample.OpenProblems.Solutions.ModCompact

end _Consolidated_005

-- Source: TbeOp0826.lean
section _Consolidated_006

/-!
# TBE-OP-0826: punctured compacta of countable tightness are not cellular-compact

Problem TBE-OP-0826 (V. V. Tkachuk, *`C_p`-theory in 2022*, Questions and Answers in General
Topology 41 (2023), Problem 52, p. 111) is stated in the catalogue as follows: if `X` is a
compact Hausdorff space of countable tightness and `p ∈ X` is not isolated, must `X \ {p}` fail
to be cellular-compact? The answer is yes, in ZFC.

By one half of Theorem 5.53(f) of the survey (credited there to Tkachuk and Wilson), for a
non-isolated point `p`, if `p` has a disjoint local `π`-base then `X \ {p}` is not
cellular-compact (`DisjointLocalPiBase.not_isCellularCompact_compl_singleton`, proved here by
the agents' own argument). H. Barriga-Acosta and A. Dow, *Discrete selectivity and disjoint
local `π`-bases* (preprint dated July 22, 2025; read in full), Corollary 3.3, show that every
point of a compact space of countable tightness has a countable disjoint local `π`-base, answering
Question 5.9 of Gruenhage and Tkachuk
(`DisjointLocalPiBase.hasDisjointLocalPiBase_of_countablyTightSpace`). The module docstrings of
`DisjointLocalPiBase.Basic` and `DisjointLocalPiBase.Dichotomy` say which parts follow the
sources and which are the agents' own. Not claimed as new; not checked by a human.

## Main results

* `TopologyByExample.OpenProblems.Solutions.TbeOp0826.proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.DisjointLocalPiBase

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0826

/-- **Barriga-Acosta–Dow and Tkachuk–Wilson.** For a compact Hausdorff space `X` of countable
tightness and a non-isolated point `p`, `X \ {p}` is not cellular-compact. -/
theorem proved : QagtPartQ3.TkachukCompactCountablyTightPuncturedCellularCompact := by
  intro X _ p _ _ _ hp
  exact not_isCellularCompact_compl_singleton hp (hasDisjointLocalPiBase_of_countablyTightSpace p)

end TopologyByExample.OpenProblems.Solutions.TbeOp0826

end
end _Consolidated_006

-- Source: TbeOp0221/BIrred.lean
section _Consolidated_007

/-!
# Irreducibility of `B`

If two Scott-closed subsets of `B` together contain every top, one of them contains every top.
Equivalently, two Scott-open sets each containing a top meet. The proof climbs: from a top in
an open set, the words of a copy below it reach a top one level higher in the same open set;
at a common level, the numbers of a copy and their one-letter extensions build a branch of
tops in the second open set, and the words along this branch below the top of the first open
set reach one of them.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0221

open Set BElt

namespace Word

/-- Iterated one-letter extensions of `s`, choosing the letter by `c`. -/
def iter (s : Word) (c : Word → ℕ) : ℕ → Word
  | 0 => s
  | j + 1 => (iter s c j).snoc (c (iter s c j))

/-- The length of the `j`-th iterated extension. -/
theorem len_iter (s : Word) (c : Word → ℕ) (j : ℕ) : (s.iter c j).len = s.len + j := by
  induction j with
  | zero => rfl
  | succ j ih =>
    change ((s.iter c j).snoc _).len = _
    rw [len_snoc, ih]
    omega

/-- The iterated extensions increase for the prefix relation. -/
theorem pre_iter (s : Word) (c : Word → ℕ) {i j : ℕ} (h : i ≤ j) :
    (s.iter c i).Pre (s.iter c j) := by
  induction j, h using Nat.le_induction with
  | base => exact Pre.refl _
  | succ j _ ih => exact ih.trans (pre_snoc _ _)

end Word

/-- The complement of a Scott-closed set is an upper set. -/
theorem not_mem_of_le {G : Set BElt} (hG : ScottClosed G) {b c : BElt} (h : b ≤ c)
    (hb : b ∉ G) : c ∉ G := fun hc ↦ hb (hG.1 h hc)

/-- If the least upper bound of an increasing sequence lies outside a Scott-closed set, so does
some term. -/
theorem exists_not_mem_of_isLUB {G : Set BElt} (hG : ScottClosed G) (f : ℕ → BElt)
    (hf : ∀ i j, i ≤ j → f i ≤ f j) {x : BElt} (hx : IsLUB (range f) x) (hxG : x ∉ G) :
    ∃ j, f j ∉ G := by
  by_contra h
  push Not at h
  refine hxG (hG.2 (range_subset_iff.mpr h) (range_nonempty f) ?_ hx)
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
  exact ⟨f (max i j), mem_range_self _, hf _ _ (le_max_left _ _), hf _ _ (le_max_right _ _)⟩

/-- The top of a copy is the least upper bound of a branch of words in the copy. -/
theorem isLUB_word_iter (m n a b : ℕ) (s : Word) (c : Word → ℕ) :
    IsLUB (range fun j ↦ word m n a b (s.iter c j)) (top m n) := by
  refine ⟨?_, fun u hu ↦ (eq_top_of_upperBounds_word (a := a) (b := b) ?_ ?_ hu).ge⟩
  · rintro _ ⟨j, rfl⟩; exact Or.inl ⟨rfl, rfl⟩
  · rintro _ ⟨j, rfl⟩; exact ⟨_, rfl⟩
  · intro L
    exact ⟨s.iter c L, by rw [Word.len_iter]; omega, mem_range_self L⟩

/-- The top of a copy is the least upper bound of the numbers in the copy. -/
theorem isLUB_num (m n a b : ℕ) : IsLUB (range fun k ↦ num m n a b k) (top m n) := by
  refine ⟨?_, fun u hu ↦ (eq_top_of_upperBounds_num (a := a) (b := b) ?_ ?_ hu).ge⟩
  · rintro _ ⟨k, rfl⟩; exact Or.inl ⟨rfl, rfl⟩
  · rintro _ ⟨k, rfl⟩; exact ⟨_, rfl⟩
  · intro K; exact ⟨K, le_rfl, mem_range_self K⟩

/-- A branch of words in a copy is increasing. -/
theorem word_iter_mono (m n a b : ℕ) (s : Word) (c : Word → ℕ) :
    ∀ i j, i ≤ j → word m n a b (s.iter c i) ≤ word m n a b (s.iter c j) :=
  fun _ _ hij ↦ word_le_word.mpr ⟨rfl, rfl, rfl, rfl, Word.pre_iter _ _ hij⟩

/-- The numbers in a copy are increasing. -/
theorem num_mono (m n a b : ℕ) : ∀ i j, i ≤ j → num m n a b i ≤ num m n a b j :=
  fun _ _ hij ↦ num_le_num.mpr ⟨rfl, rfl, rfl, rfl, hij⟩

/-- A Scott-open set containing a top contains a top one level higher. -/
theorem climb {G : Set BElt} (hG : ScottClosed G) {m n : ℕ} (h : top m n ∉ G) :
    ∃ m', top m' (n + 1) ∉ G := by
  obtain ⟨j, hj⟩ := exists_not_mem_of_isLUB hG _ (word_iter_mono m n m 0 (0, []) fun _ ↦ 0)
    (isLUB_word_iter m n m 0 (0, []) fun _ ↦ 0) h
  exact ⟨code m 0 (Word.iter (0, []) (fun _ ↦ 0) j), not_mem_of_le hG
    (word_le_top.mpr (Or.inr ⟨rfl, rfl, _, Word.Pre.refl _, rfl⟩)) hj⟩

/-- A Scott-open set containing a top contains a top at every higher level. -/
theorem climb_le {G : Set BElt} (hG : ScottClosed G) {m n : ℕ} (h : top m n ∉ G) :
    ∀ N, n ≤ N → ∃ m', top m' N ∉ G := by
  intro N hN
  induction N, hN using Nat.le_induction with
  | base => exact ⟨m, h⟩
  | succ N _ ih =>
    obtain ⟨m', h'⟩ := ih
    exact climb hG h'

/-- If two Scott-closed subsets of `B` together contain every top, one of them contains every
top. -/
theorem tops_irred {G₁ G₂ : Set BElt} (h₁ : ScottClosed G₁) (h₂ : ScottClosed G₂)
    (hcov : ∀ t, tp t ∈ G₁ ∨ tp t ∈ G₂) : (∀ t, tp t ∈ G₁) ∨ (∀ t, tp t ∈ G₂) := by
  by_contra hc
  push Not at hc
  obtain ⟨⟨⟨m1, n1⟩, ht1⟩, ⟨⟨m2, n2⟩, ht2⟩⟩ := hc
  obtain ⟨p1, hp1⟩ := climb_le h₁ ht1 (max n1 n2) (le_max_left _ _)
  obtain ⟨p2, hp2⟩ := climb_le h₂ ht2 (max n1 n2) (le_max_right _ _)
  set N := max n1 n2
  obtain ⟨k0, hk0⟩ := exists_not_mem_of_isLUB h₂ _ (num_mono p2 N p1 p2) (isLUB_num p2 N p1 p2)
    hp2
  have stepb : ∀ s : Word, top (code p1 p2 s) (N + 1) ∉ G₂ →
      ∃ k, ∀ k', k ≤ k' → top (code p1 p2 (s.snoc k')) (N + 1) ∉ G₂ := by
    intro s hs
    obtain ⟨k, hk⟩ := exists_not_mem_of_isLUB h₂ _ (num_mono (code p1 p2 s) (N + 1) p1 p2)
      (isLUB_num (code p1 p2 s) (N + 1) p1 p2) hs
    refine ⟨k, fun k' hk' ↦ not_mem_of_le h₂ ?_ hk⟩
    exact Or.inr (Or.inr ⟨s, rfl, rfl, k', hk', rfl⟩)
  classical
  let c : Word → ℕ := fun s ↦
    if hs : top (code p1 p2 s) (N + 1) ∉ G₂ then (stepb s hs).choose else 0
  have hβ : ∀ j, top (code p1 p2 (Word.iter (k0, []) c j)) (N + 1) ∉ G₂ := by
    intro j
    induction j with
    | zero =>
      refine not_mem_of_le h₂ ?_ hk0
      change num p2 N p1 p2 k0 ≤ top (code p1 p2 (k0, [])) (N + 1)
      exact Or.inr (Or.inl ⟨rfl, rfl, k0, le_rfl, rfl⟩)
    | succ j ih =>
      have e : c (Word.iter (k0, []) c j) = (stepb _ ih).choose := by
        simp only [c, ih, not_false_eq_true, ↓reduceDIte]
      change top (code p1 p2 ((Word.iter (k0, []) c j).snoc (c (Word.iter (k0, []) c j))))
        (N + 1) ∉ G₂
      rw [e]
      exact (stepb _ ih).choose_spec _ le_rfl
  obtain ⟨j, hj⟩ := exists_not_mem_of_isLUB h₁ _ (word_iter_mono p1 N p1 p2 (k0, []) c)
    (isLUB_word_iter p1 N p1 p2 (k0, []) c) hp1
  have h1 : top (code p1 p2 (Word.iter (k0, []) c j)) (N + 1) ∉ G₁ :=
    not_mem_of_le h₁ (word_le_top.mpr (Or.inr ⟨rfl, rfl, _, Word.Pre.refl _, rfl⟩)) hj
  rcases hcov (code p1 p2 (Word.iter (k0, []) c j), N + 1) with h | h
  · exact h1 h
  · exact hβ j h

end TopologyByExample.OpenProblems.Solutions.TbeOp0221

end
end _Consolidated_007

-- Source: TbeOp0221/Ext.lean
section _Consolidated_008

/-!
# Extending `B` by chains and a top

For a family `σ : I → ℕ → ℕ × ℕ` of injective sequences of tops, `Ext σ` adds to `B` a chain
`chain i 0 < chain i 1 < ⋯` for each `i : I`, with `chain i n` below the tops `σ i n'` for
`n ≤ n'`, and a global top above everything. Both sober dcpos of the construction are of this
form. We show that `Ext σ` is a dcpo and describe its directed sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0221

open Set BElt

/-- The underlying elements of the extensions of `B`. -/
inductive PElt (I : Type) : Type
  /-- The `n`-th element of the chain indexed by `i`. -/
  | chain (i : I) (n : ℕ)
  /-- An element of `B`. -/
  | base (b : BElt)
  /-- The global top. -/
  | top

/-- The extension of `B` by the chains of `σ` and a global top. -/
def Ext {I : Type} (_σ : I → ℕ → ℕ × ℕ) : Type := PElt I

namespace Ext

variable {I : Type} {σ : I → ℕ → ℕ × ℕ}

/-- The order of `Ext σ`. -/
def le (σ : I → ℕ → ℕ × ℕ) : Ext σ → Ext σ → Prop
  | .chain i n, .chain i' n' => i = i' ∧ n ≤ n'
  | .chain i n, .base b => ∃ n', n ≤ n' ∧ b = tp (σ i n')
  | .chain _ _, .top => True
  | .base b, .base b' => b ≤ b'
  | .base _, .top => True
  | .top, .top => True
  | _, _ => False

instance : LE (Ext σ) := ⟨le σ⟩

/-- The chain elements. -/
def chain (i : I) (n : ℕ) : Ext σ := PElt.chain i n
/-- The elements of `B`. -/
def base (b : BElt) : Ext σ := PElt.base b
/-- The global top. -/
def top : Ext σ := PElt.top

@[simp] theorem chain_le_chain {i i' : I} {n n' : ℕ} :
    (chain i n : Ext σ) ≤ chain i' n' ↔ i = i' ∧ n ≤ n' := Iff.rfl
@[simp] theorem chain_le_base {i : I} {n : ℕ} {b : BElt} :
    (chain i n : Ext σ) ≤ base b ↔ ∃ n', n ≤ n' ∧ b = tp (σ i n') := Iff.rfl
@[simp] theorem le_top (x : Ext σ) : x ≤ top := by
  cases x <;> exact trivial
@[simp] theorem base_le_base {b b' : BElt} : (base b : Ext σ) ≤ base b' ↔ b ≤ b' := Iff.rfl
@[simp] theorem not_base_le_chain {b : BElt} {i : I} {n : ℕ} : ¬ (base b : Ext σ) ≤ chain i n :=
  id
@[simp] theorem not_top_le_chain {i : I} {n : ℕ} : ¬ (top : Ext σ) ≤ chain i n := id
@[simp] theorem not_top_le_base {b : BElt} : ¬ (top : Ext σ) ≤ base b := id

/-- Every element of `Ext σ` is a chain element, an element of `B` or the global top. -/
theorem cases' (x : Ext σ) : (∃ i n, x = chain i n) ∨ (∃ b, x = base b) ∨ x = top := by
  cases x with
  | chain i n => exact Or.inl ⟨i, n, rfl⟩
  | base b => exact Or.inr (Or.inl ⟨b, rfl⟩)
  | top => exact Or.inr (Or.inr rfl)

/-- The inclusion of `B` in `Ext σ` is injective. -/
theorem base_injective : Function.Injective (base : BElt → Ext σ) := fun _ _ h ↦ by
  cases h; rfl

instance : PartialOrder (Ext σ) where
  le := le σ
  le_refl x := by
    cases x with
    | chain i n => exact ⟨rfl, le_rfl⟩
    | base b => exact le_refl b
    | top => trivial
  le_trans x y z hxy hyz := by
    change le σ x y at hxy
    change le σ y z at hyz
    cases x <;> cases y <;> cases z <;> simp only [le] at hxy hyz ⊢
    · exact ⟨hxy.1.trans hyz.1, hxy.2.trans hyz.2⟩
    · obtain ⟨rfl, h1⟩ := hxy
      obtain ⟨n', h2, rfl⟩ := hyz
      exact ⟨n', h1.trans h2, rfl⟩
    · obtain ⟨n', h1, rfl⟩ := hxy
      exact ⟨n', h1, (eq_of_top_le hyz)⟩
    · exact hxy.trans hyz
  le_antisymm x y hxy hyx := by
    change le σ x y at hxy
    change le σ y x at hyx
    cases x <;> cases y <;> simp only [le] at hxy hyx
    · obtain ⟨rfl, h1⟩ := hxy
      rw [le_antisymm h1 hyx.2]
    · rw [le_antisymm hxy hyx]
    · rfl

/-- `x` is the global top or a top of `B`. -/
def IsTopType (x : Ext σ) : Prop := x = top ∨ ∃ t, x = base (tp t)

/-- Above a top of `B` there are only that top and the global top. -/
theorem eq_of_base_tp_le {t : ℕ × ℕ} {x : Ext σ} (h : base (tp t) ≤ x) :
    x = base (tp t) ∨ x = top := by
  rcases cases' x with ⟨i, n, rfl⟩ | ⟨b, rfl⟩ | rfl
  · exact absurd h not_base_le_chain
  · exact Or.inl (congrArg base (eq_of_top_le (base_le_base.mp h)))
  · exact Or.inr rfl

/-- If a directed set contains a top of `B` and not the global top, that top is greatest. -/
theorem le_of_base_tp_mem {D : Set (Ext σ)} (hD : DirectedOn (· ≤ ·) D) (htop : top ∉ D)
    {t : ℕ × ℕ} (ht : base (tp t) ∈ D) {d : Ext σ} (hd : d ∈ D) : d ≤ base (tp t) := by
  obtain ⟨e, he, h1, h2⟩ := hD _ ht _ hd
  rcases eq_of_base_tp_le h1 with rfl | rfl
  · exact h2
  · exact absurd he htop

/-- The structure of a directed subset of `Ext σ` without a greatest element. -/
theorem classify {D : Set (Ext σ)} (hD : DirectedOn (· ≤ ·) D) (hne : D.Nonempty)
    (hng : ∀ g ∈ D, ∃ d ∈ D, ¬ d ≤ g) :
    (∃ i, (∀ d ∈ D, ∃ n, d = chain i n) ∧ ∀ N, ∃ n, N ≤ n ∧ chain i n ∈ D) ∨
      (∃ D' : Set BElt, D = base '' D' ∧ D'.Nonempty ∧ DirectedOn (· ≤ ·) D' ∧
        ∀ g ∈ D', ∃ d ∈ D', ¬ d ≤ g) := by
  have htop : top ∉ D := fun h ↦ by
    obtain ⟨d, hd, hnd⟩ := hng _ h
    exact hnd (le_top d)
  have hnotp : ∀ t, base (tp t) ∉ D := fun t h ↦ by
    obtain ⟨d, hd, hnd⟩ := hng _ h
    exact hnd (le_of_base_tp_mem hD htop h hd)
  obtain ⟨d0, hd0⟩ := hne
  rcases cases' d0 with ⟨i, n0, rfl⟩ | ⟨b0, rfl⟩ | rfl
  · have hall : ∀ d ∈ D, ∃ n, d = chain i n := by
      intro d hd
      obtain ⟨e, he, h1, h2⟩ := hD _ hd0 _ hd
      rcases cases' e with ⟨i', n', rfl⟩ | ⟨b, rfl⟩ | rfl
      · obtain ⟨rfl, -⟩ := h1
        rcases cases' d with ⟨i'', n'', rfl⟩ | ⟨b, rfl⟩ | rfl
        · obtain ⟨rfl, -⟩ := h2; exact ⟨n'', rfl⟩
        · exact absurd h2 not_base_le_chain
        · exact absurd h2 not_top_le_chain
      · obtain ⟨n', -, rfl⟩ := h1
        exact absurd he (hnotp _)
      · exact absurd he htop
    refine Or.inl ⟨i, hall, ?_⟩
    by_contra hb
    push Not at hb
    obtain ⟨K, hK⟩ := hb
    have hbdd : BddAbove {n | (chain i n : Ext σ) ∈ D} := ⟨K, fun k hk ↦ by
      by_contra h
      exact hK k (by simp only [not_le] at h; omega) hk⟩
    obtain ⟨g, hg, hgmax⟩ := hbdd.exists_isGreatest_of_nonempty ⟨n0, hd0⟩
    obtain ⟨d, hd, hnd⟩ := hng _ hg
    obtain ⟨k, rfl⟩ := hall d hd
    exact hnd ⟨rfl, hgmax hd⟩
  · have hall : ∀ d ∈ D, ∃ b, d = base b := by
      intro d hd
      obtain ⟨e, he, h1, h2⟩ := hD _ hd0 _ hd
      rcases cases' e with ⟨i', n', rfl⟩ | ⟨b, rfl⟩ | rfl
      · exact absurd h1 not_base_le_chain
      · rcases cases' d with ⟨i'', n'', rfl⟩ | ⟨b', rfl⟩ | rfl
        · obtain ⟨n', -, rfl⟩ := h2
          exact absurd he (hnotp _)
        · exact ⟨b', rfl⟩
        · exact absurd h2 not_top_le_base
      · exact absurd he htop
    refine Or.inr ⟨base ⁻¹' D, ?_, ⟨b0, hd0⟩, ?_, ?_⟩
    · ext x
      constructor
      · intro hx
        obtain ⟨b, rfl⟩ := hall x hx
        exact ⟨b, hx, rfl⟩
      · rintro ⟨b, hb, rfl⟩; exact hb
    · intro x hx y hy
      obtain ⟨e, he, h1, h2⟩ := hD _ hx _ hy
      obtain ⟨b, rfl⟩ := hall e he
      exact ⟨b, he, h1, h2⟩
    · intro g hg
      obtain ⟨d, hd, hnd⟩ := hng _ hg
      obtain ⟨b, rfl⟩ := hall d hd
      exact ⟨b, hd, hnd⟩
  · exact absurd hd0 htop

/-- The only upper bound of an unbounded part of a chain is the global top. -/
theorem eq_top_of_upperBounds_chain (hσ : ∀ i, Function.Injective (σ i)) {D : Set (Ext σ)}
    {i : I} (hunb : ∀ N, ∃ n, N ≤ n ∧ chain i n ∈ D)
    {u : Ext σ} (hu : u ∈ upperBounds D) : u = top := by
  rcases cases' u with ⟨i', N, rfl⟩ | ⟨b, rfl⟩ | rfl
  · obtain ⟨n, hn, hnD⟩ := hunb (N + 1)
    have := (hu hnD).2
    omega
  · obtain ⟨n1, -, hn1⟩ := hunb 0
    obtain ⟨n1', -, rfl⟩ := chain_le_base.mp (hu hn1)
    obtain ⟨n2, hn2, hn2D⟩ := hunb (n1' + 1)
    obtain ⟨n2', hn2', he⟩ := chain_le_base.mp (hu hn2D)
    have h := top_le_top.mp he.le
    have := hσ i (Prod.ext h.1 h.2)
    omega
  · rfl

/-- The least upper bound of the image in `Ext σ` of a nonempty subset of `B`. -/
theorem isLUB_base {D : Set BElt} (hne : D.Nonempty) {b : BElt} (h : IsLUB D b) :
    IsLUB (base '' D : Set (Ext σ)) (base b) := by
  refine ⟨?_, fun u hu ↦ ?_⟩
  · rintro _ ⟨d, hd, rfl⟩; exact base_le_base.mpr (h.1 hd)
  · obtain ⟨d0, hd0⟩ := hne
    rcases cases' u with ⟨i, n, rfl⟩ | ⟨b', rfl⟩ | rfl
    · exact absurd (hu ⟨d0, hd0, rfl⟩) not_base_le_chain
    · exact base_le_base.mpr (h.2 fun d hd ↦ base_le_base.mp (hu ⟨d, hd, rfl⟩))
    · exact le_top _

/-- A directed set whose least upper bound is not in it has no greatest element. -/
theorem noGreatest_of_isLUB {α : Type*} [PartialOrder α] {D : Set α} {x : α} (hx : IsLUB D x)
    (hxD : x ∉ D) : ∀ g ∈ D, ∃ d ∈ D, ¬ d ≤ g := by
  intro g hg
  by_contra h
  push Not at h
  exact hxD (le_antisymm (hx.2 h) (hx.1 hg) ▸ hg)

/-- The least upper bound of a directed set not containing it is the global top or a top of
`B`, and it is described by the structure of the directed set. -/
theorem lub_cases (hσ : ∀ i, Function.Injective (σ i)) {D : Set (Ext σ)}
    (hD : DirectedOn (· ≤ ·) D) (hne : D.Nonempty) {x : Ext σ} (hx : IsLUB D x) (hxD : x ∉ D) :
    (x = top ∧ ∃ i, (∀ d ∈ D, ∃ n, d = chain i n) ∧ ∀ N, ∃ n, N ≤ n ∧ chain i n ∈ D) ∨
      (∃ D' : Set BElt, ∃ t : ℕ × ℕ, D = base '' D' ∧ D'.Nonempty ∧ DirectedOn (· ≤ ·) D' ∧
        x = base (tp t) ∧ IsLUB D' (tp t) ∧ tp t ∉ D') := by
  rcases classify hD hne (noGreatest_of_isLUB hx hxD) with ⟨i, hall, hunb⟩ |
    ⟨D', rfl, hne', hD', hng'⟩
  · exact Or.inl ⟨eq_top_of_upperBounds_chain hσ hunb hx.1, i, hall, hunb⟩
  · obtain ⟨m, n, hnot, hle, hub⟩ := exists_top_of_noGreatest hD' hne' hng'
    have hlub : IsLUB D' (BElt.top m n) := ⟨hle, fun u hu ↦ (hub u hu).ge⟩
    have := (isLUB_base (σ := σ) hne' hlub).unique hx
    exact Or.inr ⟨D', (m, n), rfl, hne', hD', this.symm, hlub, hnot⟩

/-- A least upper bound of a directed set not attained in it is a top. -/
theorem lub_isTopType (hσ : ∀ i, Function.Injective (σ i)) {D : Set (Ext σ)}
    (hD : DirectedOn (· ≤ ·) D) (hne : D.Nonempty) {x : Ext σ} (hx : IsLUB D x) (hxD : x ∉ D) :
    IsTopType x := by
  rcases lub_cases hσ hD hne hx hxD with ⟨rfl, -⟩ | ⟨D', t, -, -, -, rfl, -⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨t, rfl⟩

end Ext

end TopologyByExample.OpenProblems.Solutions.TbeOp0221

end
end _Consolidated_008

-- Source: CSigma/Criterion.lean
section _Consolidated_009

/-!
# A sufficient condition for a dcpo to be `C_σ`-determined

Call a dcpo `D` *lower-closure stable* if the lower closure of every subset closed under directed
suprema is again closed under directed suprema, hence Scott-closed. This file proves that such a
dcpo is `C_σ`-determined (`isCSigmaDetermined_of_lowerClosure`): every dcpo whose lattice of
Scott-closed sets is isomorphic to that of `D` is order-isomorphic to `D`.

The argument combines three steps of Chen and He (*Cσ-unique dcpos: intrinsic characterizations
and counterexamples*, arXiv:2609.40191, preprint):

* the proof of their Proposition 5.3: by Zorn's lemma every element of a Scott-closed set lies
  below a maximal one, the maximal elements form an antichain, and lower-closure stability splits
  a Scott-closed set with two maximal elements into two proper Scott-closed pieces, so nonempty
  irreducible Scott-closed sets are principal (`exists_eq_Iic_of_coprime`);
* the proof of their Theorem 5.4: a sub-dcpo of `D` whose traces determine the Scott-closed sets
  is all of `D`;
* in place of their appeal to the two-element reflection (their Theorems 2.5 and 3.7), a direct
  argument: given an isomorphism `Φ` of Scott-closed-set lattices from `D` to a dcpo `Q`, the
  inverse image under `Φ` of the principal ideal of `y ∈ Q` is a nonempty irreducible Scott-closed
  set of `D`, hence a principal ideal `↓ g y`; then `Φ C = g⁻¹ C` for every Scott-closed `C`, `g`
  is an order embedding whose range is closed under directed suprema, and the previous step shows
  that `g` is onto.

Neither the criterion itself nor the direct argument in the last item is stated in the paper;
they are our own and replace the paper's use of results of He, Lyu, Chen and Kou on the
two-element reflection, which were not read.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.CSigma

open TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.TbeOp0221

variable {D : Type} [PartialOrder D]

/-- The lower closure of every subset closed under directed suprema is closed under directed
suprema. -/
def LowerClosureStable (D : Type) [PartialOrder D] : Prop :=
  ∀ T : Set D, DirSupClosed T → DirSupClosed (lowerClosure T : Set D)

/-- Under lower-closure stability, the lower closure of a set closed under directed suprema is
Scott-closed. -/
theorem scottClosed_lowerClosure (h : LowerClosureStable D) {T : Set D} (hT : DirSupClosed T) :
    ScottClosed (lowerClosure T : Set D) :=
  ⟨(lowerClosure T).lower, h T hT⟩

/-- In a dcpo, every element of a Scott-closed set lies below a maximal element of it. -/
theorem exists_le_maximal (hD : IsDcpo D) {C : Set D} (hC : ScottClosed C) {x : D} (hx : x ∈ C) :
    ∃ m, x ≤ m ∧ Maximal (· ∈ C) m := by
  refine zorn_le_nonempty₀ C (fun c hcC hc y hy ↦ ?_) x hx
  have hne : c.Nonempty := ⟨y, hy⟩
  have hdir : DirectedOn (· ≤ ·) c := hc.directedOn
  obtain ⟨s, hs1, hs2⟩ := hD c hne fun a ha b hb ↦ hdir a ha b hb
  exact ⟨s, hC.2 hcC hne hdir ⟨hs1, fun u hu ↦ hs2 u hu⟩, hs1⟩

/-- A set of pairwise incomparable elements is closed under directed suprema. -/
theorem dirSupClosed_of_maximal {C M : Set D} (hM : ∀ m ∈ M, Maximal (· ∈ C) m) :
    DirSupClosed M := by
  intro d hd hne hdir a ha
  obtain ⟨x, hx⟩ := hne
  have hsing : ∀ y ∈ d, y = x := fun y hy ↦ by
    obtain ⟨z, hz, hxz, hyz⟩ := hdir x hx y hy
    have h1 := (hM x (hd hx)).eq_of_le (hM z (hd hz)).1 hxz
    have h2 := (hM y (hd hy)).eq_of_le (hM z (hd hz)).1 hyz
    rw [h2, ← h1]
  have : a = x := le_antisymm (ha.2 fun y hy ↦ (hsing y hy).le) (ha.1 hx)
  rw [this]; exact hd hx

/-- Order-theoretic co-primeness of a set with respect to Scott-closed sets. -/
def IsCoprime (C : Set D) : Prop :=
  ∀ A B : Set D, ScottClosed A → ScottClosed B → C ⊆ A ∪ B → C ⊆ A ∨ C ⊆ B

/-- **Chen–He, proof of Proposition 5.3.** In a lower-closure stable dcpo every nonempty
co-prime Scott-closed set is a principal ideal. -/
theorem exists_eq_Iic_of_coprime (hD : IsDcpo D) (h : LowerClosureStable D) {C : Set D}
    (hC : ScottClosed C) (hne : C.Nonempty) (hco : IsCoprime C) : ∃ x, C = Iic x := by
  obtain ⟨c, hc⟩ := hne
  obtain ⟨m, -, hm⟩ := exists_le_maximal hD hC hc
  let M : Set D := {z | Maximal (· ∈ C) z ∧ z ≠ m}
  have hMd : DirSupClosed M := dirSupClosed_of_maximal fun z hz ↦ hz.1
  have hcover : C ⊆ Iic m ∪ (lowerClosure M : Set D) := by
    intro y hy
    obtain ⟨z, hyz, hz⟩ := exists_le_maximal hD hC hy
    by_cases hzm : z = m
    · exact Or.inl (hzm ▸ hyz)
    · exact Or.inr ⟨z, ⟨hz, hzm⟩, hyz⟩
  rcases hco _ _ (scottClosed_Iic m) (scottClosed_lowerClosure h hMd) hcover with h1 | h2
  · exact ⟨m, Subset.antisymm h1 fun y hy ↦ hC.1 hy hm.1⟩
  · obtain ⟨z, ⟨hz, hzm⟩, hmz⟩ := h2 hm.1
    exact absurd (hm.eq_of_le hz.1 hmz).symm hzm

/-- Packaging a Scott-closed set as a closed set of the catalogue's Scott topology. -/
def toClosed (F : Set D) (hF : ScottClosed F) : {F : Set D // IsClosed[scottTop D] F} :=
  ⟨F, isClosed_scottTop_iff.2 hF⟩

/-- **A sufficient condition for `C_σ`-determinacy.** A lower-closure stable dcpo is
`C_σ`-determined. -/
theorem isCSigmaDetermined_of_lowerClosure (hD : IsDcpo D) (h : LowerClosureStable D) :
    IsCSigmaDetermined D := by
  refine ⟨hD, fun Q _ hQ ⟨e, he⟩ ↦ ?_⟩
  -- the inverse of `e` is also an order isomorphism
  have he' : ∀ G₁ G₂, G₁.val ⊆ G₂.val ↔ (e.symm G₁).val ⊆ (e.symm G₂).val := fun G₁ G₂ ↦ by
    have := he (e.symm G₁) (e.symm G₂)
    rwa [Equiv.apply_symm_apply, Equiv.apply_symm_apply, Iff.comm] at this
  let cQ (y : Q) : {F : Set Q // IsClosed[scottTop Q] F} := toClosed (Iic y) (scottClosed_Iic y)
  -- the inverse image of a principal ideal is a principal ideal
  have hprin : ∀ y : Q, ∃ x : D, (e.symm (cQ y)).val = Iic x := by
    intro y
    have hCc : ScottClosed (e.symm (cQ y)).val := isClosed_scottTop_iff.1 (e.symm (cQ y)).property
    refine exists_eq_Iic_of_coprime hD h hCc ?_ ?_
    · by_contra hemp
      rw [not_nonempty_iff_eq_empty] at hemp
      have h1 : (e.symm (cQ y)).val ⊆ (e.symm (toClosed (D := Q) ∅ scottClosed_empty)).val := by
        rw [hemp]; exact empty_subset _
      exact ((he' _ _).2 h1 (show y ∈ Iic y from le_rfl) : y ∈ (∅ : Set Q))
    · intro A B hA hB hsub
      let U := toClosed (A ∪ B) (ScottClosed.union hA hB)
      have hW : ScottClosed ((e (toClosed A hA)).val ∪ (e (toClosed B hB)).val) :=
        ScottClosed.union (isClosed_scottTop_iff.1 (e (toClosed A hA)).property)
          (isClosed_scottTop_iff.1 (e (toClosed B hB)).property)
      let W := toClosed _ hW
      have hAZ : (toClosed A hA).val ⊆ (e.symm W).val := by
        rw [he, Equiv.apply_symm_apply]; exact subset_union_left
      have hBZ : (toClosed B hB).val ⊆ (e.symm W).val := by
        rw [he, Equiv.apply_symm_apply]; exact subset_union_right
      have hUZ : U.val ⊆ (e.symm W).val := union_subset hAZ hBZ
      have h1 : (e.symm (cQ y)).val ⊆ U.val := hsub
      have h2 : (cQ y).val ⊆ (e U).val := by
        rw [he', Equiv.symm_apply_apply]; exact h1
      have h3 : (e U).val ⊆ W.val := by
        have := (he U (e.symm W)).1 hUZ
        rwa [Equiv.apply_symm_apply] at this
      rcases h3 (h2 (show y ∈ Iic y from le_rfl)) with hy | hy
      · left
        have hle : (cQ y).val ⊆ (e (toClosed A hA)).val := fun z hz ↦
          (isClosed_scottTop_iff.1 (e (toClosed A hA)).property).1 hz hy
        have := (he' _ _).1 hle
        rwa [Equiv.symm_apply_apply] at this
      · right
        have hle : (cQ y).val ⊆ (e (toClosed B hB)).val := fun z hz ↦
          (isClosed_scottTop_iff.1 (e (toClosed B hB)).property).1 hz hy
        have := (he' _ _).1 hle
        rwa [Equiv.symm_apply_apply] at this
  choose g hg using hprin
  -- `e` is inverse image under `g`
  have hpre : ∀ (F : Set D) (hF : ScottClosed F) (y : Q),
      y ∈ (e (toClosed F hF)).val ↔ g y ∈ F := by
    intro F hF y
    have hcl : ScottClosed (e (toClosed F hF)).val :=
      isClosed_scottTop_iff.1 (e (toClosed F hF)).property
    constructor
    · intro hy
      have hle : (cQ y).val ⊆ (e (toClosed F hF)).val := fun z hz ↦ hcl.1 hz hy
      have := (he' _ _).1 hle
      rw [Equiv.symm_apply_apply, hg] at this
      exact this (show g y ∈ Iic (g y) from le_rfl)
    · intro hy
      have hle : (e.symm (cQ y)).val ⊆ (toClosed F hF).val := by
        rw [hg]; exact fun z hz ↦ hF.1 hz hy
      have := (he' (cQ y) (e (toClosed F hF))).2 (by rwa [Equiv.symm_apply_apply])
      exact this (show y ∈ Iic y from le_rfl)
  -- `g` is an order embedding
  have hemb : ∀ y y' : Q, g y ≤ g y' ↔ y ≤ y' := by
    intro y y'
    rw [← Iic_subset_Iic, ← hg, ← hg, ← he']
    exact Iic_subset_Iic
  have hinj : Function.Injective g := fun y y' hyy ↦
    le_antisymm ((hemb y y').1 hyy.le) ((hemb y' y).1 hyy.ge)
  -- the range of `g` is closed under directed suprema
  have hrange : DirSupClosed (range g) := by
    intro d hd hne hdir a ha
    have hneA : (g ⁻¹' d).Nonempty := by
      obtain ⟨_, hx⟩ := hne
      obtain ⟨y, rfl⟩ := hd hx
      exact ⟨y, hx⟩
    have hdirA : DirectedOn (· ≤ ·) (g ⁻¹' d) := by
      intro y hy y' hy'
      obtain ⟨z, hz, hyz, hyz'⟩ := hdir _ hy _ hy'
      obtain ⟨w, rfl⟩ := hd hz
      exact ⟨w, hz, (hemb _ _).1 hyz, (hemb _ _).1 hyz'⟩
    obtain ⟨s, hs1, hs2⟩ := hQ (g ⁻¹' d) hneA fun x hx y hy ↦ hdirA x hx y hy
    have h1 : a ≤ g s := ha.2 fun x hx ↦ by
      obtain ⟨y, rfl⟩ := hd hx
      exact (hemb _ _).2 (hs1 y hx)
    have hcl : ScottClosed (e (toClosed (Iic a) (scottClosed_Iic a))).val :=
      isClosed_scottTop_iff.1 (e (toClosed (Iic a) (scottClosed_Iic a))).property
    have hsub : g ⁻¹' d ⊆ (e (toClosed (Iic a) (scottClosed_Iic a))).val := fun y hy ↦
      (hpre _ _ y).2 (ha.1 hy)
    have hsin := hcl.2 hsub hneA hdirA ⟨hs1, fun u hu ↦ hs2 u hu⟩
    have h2 : g s ≤ a := (hpre _ _ s).1 hsin
    exact ⟨s, le_antisymm h2 h1⟩
  -- `g` is onto
  have hsurj : Function.Surjective g := by
    intro x
    let T : Set D := range g ∩ Iic x
    have hT : DirSupClosed T := fun d hd hne hdir a ha ↦
      ⟨hrange (fun z hz ↦ (hd hz).1) hne hdir ha, ha.2 fun z hz ↦ (hd hz).2⟩
    have hF := scottClosed_lowerClosure h hT
    have heq : e (toClosed _ hF) = e (toClosed (Iic x) (scottClosed_Iic x)) := by
      apply Subtype.ext
      ext y
      rw [hpre, hpre]
      constructor
      · rintro ⟨t, ⟨-, htx⟩, hyt⟩; exact hyt.trans htx
      · intro hyx; exact ⟨g y, ⟨⟨y, rfl⟩, hyx⟩, le_rfl⟩
    have := congrArg Subtype.val (e.injective heq)
    have hx : x ∈ (lowerClosure T : Set D) := by
      change x ∈ (toClosed _ hF).val
      rw [this]; exact (le_rfl : x ≤ x)
    obtain ⟨t, ⟨⟨y, rfl⟩, hyx⟩, hxy⟩ := hx
    exact ⟨y, le_antisymm hyx hxy⟩
  let φ : Q ≃ D := Equiv.ofBijective g ⟨hinj, hsurj⟩
  refine ⟨φ.symm, fun x x' ↦ ?_⟩
  rw [← hemb, show g (φ.symm x) = x from φ.apply_symm_apply x,
    show g (φ.symm x') = x' from φ.apply_symm_apply x']

/-- **Chen–He, Lemma 5.2 (general form).** A dcpo in which no principal filter contains an
infinite antichain is lower-closure stable. -/
theorem lowerClosureStable_of_antichain (hD : IsDcpo D)
    (hA : ∀ b : D, ∀ M ⊆ Ici b, IsAntichain (· ≤ ·) M → M.Finite) : LowerClosureStable D := by
  classical
  intro T hT d hd hne hdir a ha
  obtain ⟨b0, hb0⟩ := hne
  let d0 := d ∩ Ici b0
  have hd0 : d0 ⊆ d := inter_subset_left
  have hcof : ∀ x ∈ d, ∃ c ∈ d0, x ≤ c := fun x hx ↦ by
    obtain ⟨c, hc, hb0c, hxc⟩ := hdir b0 hb0 x hx
    exact ⟨c, ⟨hc, hb0c⟩, hxc⟩
  have hdir0 : DirectedOn (· ≤ ·) d0 := DirectedOn.of_cofinal hdir hd0 hcof
  have ha0 : IsLUB d0 a := (isLUB_iff_of_cofinal hd0 hcof).2 ha
  let T0 := T ∩ Ici b0
  -- every element of `T0` lies below a maximal element of `T0`
  have hmax : ∀ t ∈ T0, ∃ m, t ≤ m ∧ Maximal (· ∈ T0) m := fun t ht ↦ by
    refine zorn_le_nonempty₀ T0 (fun c hcT hc y hy ↦ ?_) t ht
    have hne : c.Nonempty := ⟨y, hy⟩
    have hcdir : DirectedOn (· ≤ ·) c := hc.directedOn
    obtain ⟨s, hs1, hs2⟩ := hD c hne fun a ha b hb ↦ hcdir a ha b hb
    have hs : IsLUB c s := ⟨hs1, fun u hu ↦ hs2 u hu⟩
    exact ⟨s, ⟨hT (fun z hz ↦ (hcT hz).1) hne hcdir hs, ((hcT hy).2).trans (hs1 y hy)⟩, hs1⟩
  let M := {m | Maximal (· ∈ T0) m}
  have hMfin : M.Finite := hA b0 M (fun m hm ↦ hm.1.2) fun x hx y hy hxy hle ↦
    hxy (hx.eq_of_le hy.1 hle)
  have hcover : ∀ x ∈ d0, ∃ m ∈ M, x ≤ m := fun x hx ↦ by
    obtain ⟨t, htT, hxt⟩ := hd hx.1
    obtain ⟨m, htm, hm⟩ := hmax t ⟨htT, hx.2.trans hxt⟩
    exact ⟨m, hm, hxt.trans htm⟩
  let f : D → D := fun x ↦ if h : ∃ m ∈ M, x ≤ m then h.choose else b0
  obtain ⟨m, hm⟩ := exists_cofinal_fiber hdir0 ⟨b0, hb0, le_rfl⟩ f hMfin.toFinset fun x hx ↦ by
    rw [Set.Finite.mem_toFinset]
    simp only [f, dite_eq_left (hcover x hx)]
    exact (hcover x hx).choose_spec.1
  have hmub : m ∈ upperBounds d0 := fun x hx ↦ by
    obtain ⟨y, hy, hfy, hxy⟩ := hm x hx
    have := (hcover y hy).choose_spec.2
    simp only [f, dite_eq_left (hcover y hy)] at hfy
    rw [hfy] at this
    exact hxy.trans this
  obtain ⟨y, hy, hfy, -⟩ := hm b0 ⟨hb0, le_rfl⟩
  have hmM : m ∈ M := by
    have := (hcover y hy).choose_spec.1
    simp only [f, dite_eq_left (hcover y hy)] at hfy
    rwa [hfy] at this
  exact ⟨m, hmM.1.1, ha0.2 hmub⟩

end TopologyByExample.OpenProblems.Solutions.CSigma

end
end _Consolidated_009

-- Source: CSigma/FrameProfile.lean
section _Consolidated_010

/-!
# The profile lattice of Chen–He

Fix a complete lattice `A` (the coordinate lattice). A *profile* is a function `ℕ → A` taking
the value `⊤` at all but finitely many coordinates; profiles are ordered coordinatewise. They
have all nonempty joins (computed coordinatewise) but no least element, so we adjoin a new
bottom: `WithBot (Profile A)` is a complete lattice. This is the frame `F = {⊥} ∪ F₀` of Chen and
He (*Cσ-unique dcpos: intrinsic characterizations and counterexamples*, arXiv:2609.40191,
preprint, Section 6.2 and Theorem 6.3), there built over the countable coordinate lattice
`Down(R)` of lower sets of the Rado order; here the coordinate lattice is arbitrary. We prove
only what the counterexample needs: the complete-lattice structure, the coordinatewise formula
for joins of sets containing a profile, and (for countable `A`) an injective choice of *private
coordinates* `priv k` for keys `k = (q, H)`, avoiding `H` and the support of `q` (Chen–He's
`h_F`, equation (34); there the key also records an upper bound `a` of `q`).

The arXiv version of Chen–He (v1) was read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.CSigma

variable {A : Type} [CompleteLattice A]

/-- The support of a function into `A`: the coordinates where it is not `⊤`. -/
def supp (f : ℕ → A) : Set ℕ := {s | f s ≠ ⊤}

theorem mem_supp {f : ℕ → A} {s : ℕ} : s ∈ supp f ↔ f s ≠ ⊤ := Iff.rfl

/-- Profiles: functions `ℕ → A` of finite support. -/
def Profile (A : Type) [CompleteLattice A] : Type := {f : ℕ → A // (supp f).Finite}

namespace Profile

instance : PartialOrder (Profile A) :=
  inferInstanceAs (PartialOrder {f : ℕ → A // (supp f).Finite})

theorem le_iff {f g : Profile A} : f ≤ g ↔ ∀ s, f.val s ≤ g.val s := Iff.rfl

theorem ext' {f g : Profile A} (h : ∀ s, f.val s = g.val s) : f = g := Subtype.ext (funext h)

/-- A larger profile has a smaller support. -/
theorem supp_anti {f g : Profile A} (h : f ≤ g) : supp g.val ⊆ supp f.val := by
  intro s hs hf
  apply hs
  rw [← top_le_iff, ← hf]
  exact le_iff.1 h s

/-- A function equal to `⊤` outside a finite set is a profile. -/
def mk (f : ℕ → A) (K : Set ℕ) (hK : K.Finite) (h : ∀ s, f s ≠ ⊤ → s ∈ K) : Profile A :=
  ⟨f, hK.subset h⟩

/-- The coordinatewise join of a set `T` of profiles containing `f₀`. -/
def sup (T : Set (Profile A)) (f₀ : Profile A) (h₀ : f₀ ∈ T) : Profile A :=
  mk (fun s ↦ ⨆ f ∈ T, f.val s) _ f₀.property fun s hs h ↦ hs (by
    rw [← top_le_iff, ← h]
    exact le_iSup₂ (f := fun (f : Profile A) (_ : f ∈ T) ↦ f.val s) f₀ h₀)

end Profile

open Profile

/-- The profiles in a subset of `WithBot (Profile A)`. -/
def profs (S : Set (WithBot (Profile A))) : Set (Profile A) := {f | (f : WithBot (Profile A)) ∈ S}

/-- A set containing a profile has the coordinatewise join of its profiles as least upper
bound. -/
theorem isLUB_coe_sup (S : Set (WithBot (Profile A))) (f₀ : Profile A) (h₀ : f₀ ∈ profs S) :
    IsLUB S ((Profile.sup (profs S) f₀ h₀ : Profile A) : WithBot (Profile A)) := by
  constructor
  · intro x hx
    induction x using WithBot.recBotCoe with
    | bot => exact bot_le
    | coe f =>
      exact WithBot.coe_le_coe.2 fun i ↦
        le_iSup₂ (f := fun (f : Profile A) (_ : f ∈ profs S) ↦ f.val i) f hx
  · intro u hu
    induction u using WithBot.recBotCoe with
    | bot => exact absurd (hu h₀) (WithBot.not_coe_le_bot f₀)
    | coe v =>
      exact WithBot.coe_le_coe.2 fun i ↦ iSup₂_le fun f hf ↦
        le_iff.1 (WithBot.coe_le_coe.1 (hu hf)) i

/-- A set containing no profile has least upper bound `⊥`. -/
theorem isLUB_bot_of_profs_eq (S : Set (WithBot (Profile A))) (h : profs S = ∅) :
    IsLUB S ⊥ := by
  refine ⟨fun x hx ↦ ?_, fun _ _ ↦ bot_le⟩
  induction x using WithBot.recBotCoe with
  | bot => exact le_rfl
  | coe f => exact absurd (show f ∈ profs S from hx) (by rw [h]; exact notMem_empty f)

/-- Every subset of `WithBot (Profile A)` has a least upper bound. -/
theorem exists_isLUB (S : Set (WithBot (Profile A))) : ∃ x, IsLUB S x := by
  by_cases h : (profs S).Nonempty
  · obtain ⟨f₀, h₀⟩ := h
    exact ⟨_, isLUB_coe_sup S f₀ h₀⟩
  · exact ⟨⊥, isLUB_bot_of_profs_eq S (not_nonempty_iff_eq_empty.1 h)⟩

noncomputable instance : SupSet (WithBot (Profile A)) :=
  ⟨fun S ↦ Classical.choose (exists_isLUB S)⟩

/-- `WithBot (Profile A)`, with its `WithBot` order, is a complete lattice. -/
noncomputable instance : CompleteLattice (WithBot (Profile A)) :=
  completeLatticeOfSup _ fun S ↦ Classical.choose_spec (exists_isLUB S)

/-- A set whose least upper bound is a profile contains a profile. -/
theorem profs_nonempty_of_isLUB {S : Set (WithBot (Profile A))} {a : Profile A}
    (h : IsLUB S (a : WithBot (Profile A))) : (profs S).Nonempty := by
  by_contra hS
  have := h.unique (isLUB_bot_of_profs_eq S (not_nonempty_iff_eq_empty.1 hS))
  exact WithBot.coe_ne_bot this

/-- If the least upper bound of `S` is a profile `a`, then `a` is the coordinatewise join of the
profiles of `S`. -/
theorem eq_iSup_of_isLUB {S : Set (WithBot (Profile A))} {a : Profile A}
    (h : IsLUB S (a : WithBot (Profile A))) (i : ℕ) : a.val i = ⨆ f ∈ profs S, f.val i := by
  obtain ⟨f₀, h₀⟩ := profs_nonempty_of_isLUB h
  have := WithBot.coe_inj.1 (h.unique (isLUB_coe_sup S f₀ h₀))
  rw [this]
  rfl

/-- If the least upper bound of `S` is a profile `a`, then each coordinate of `a` is the least
upper bound of the corresponding coordinates of the profiles of `S`. -/
theorem isLUB_coord {S : Set (WithBot (Profile A))} {a : Profile A}
    (h : IsLUB S (a : WithBot (Profile A))) (i : ℕ) :
    IsLUB ((fun f : Profile A ↦ f.val i) '' profs S) (a.val i) := by
  rw [eq_iSup_of_isLUB h i, ← sSup_image]
  exact isLUB_sSup _

/-- A set of profiles whose coordinates have least upper bounds those of `a` has least upper
bound `a`. -/
theorem isLUB_of_coord {S : Set (WithBot (Profile A))} {a : Profile A}
    (hne : (profs S).Nonempty) (h : ∀ i, a.val i = ⨆ f ∈ profs S, f.val i) :
    IsLUB S (a : WithBot (Profile A)) := by
  obtain ⟨f₀, h₀⟩ := hne
  convert isLUB_coe_sup S f₀ h₀ using 2
  exact Profile.ext' h

/-- Profiles form a countable set when the coordinate lattice is countable. -/
instance [Countable A] : Countable (Profile A) := by
  classical
  let φ : Profile A → Finset (ℕ × A) :=
    fun f ↦ f.property.toFinset.image fun s ↦ (s, f.val s)
  have key : ∀ f g : Profile A, φ f = φ g → ∀ s, f.val s ≠ ⊤ → f.val s = g.val s := by
    intro f g hfg s hs
    have hmem : (s, f.val s) ∈ φ g := by
      rw [← hfg]
      exact Finset.mem_image.2 ⟨s, f.property.mem_toFinset.2 hs, rfl⟩
    obtain ⟨s', -, hs'⟩ := Finset.mem_image.1 hmem
    obtain ⟨rfl, h⟩ := Prod.mk.inj hs'
    exact h.symm
  refine Function.Injective.countable (f := φ) fun f g hfg ↦ Profile.ext' fun s ↦ ?_
  by_cases hf : f.val s = ⊤
  · by_cases hg : g.val s = ⊤
    · rw [hf, hg]
    · exact (key g f hfg.symm s hg).symm
  · exact key f g hfg s hf

/-! ### Private coordinates -/

/-- Keys of private rows: an endpoint profile and a finite set of coordinates. -/
abbrev Key (A : Type) [CompleteLattice A] : Type := Profile A × Finset ℕ

variable [Countable A]

/-- An injective coding of keys by natural numbers. -/
noncomputable def enc : Key A → ℕ := Classical.choose (Countable.exists_injective_nat (Key A))

theorem enc_injective : Injective (enc (A := A)) :=
  Classical.choose_spec (Countable.exists_injective_nat (Key A))

/-- The private coordinate of a key `(q, H)`: injective in the key, and outside `H` and the
support of `q`. -/
noncomputable def priv (k : Key A) : ℕ :=
  Nat.pair (enc k) ((k.2 ∪ k.1.property.toFinset).sup id + 1)

theorem priv_injective : Injective (priv (A := A)) := fun _ _ h ↦
  enc_injective (Nat.pair_eq_pair.1 h).1

theorem lt_priv (k : Key A) {x : ℕ} (hx : x ∈ k.2 ∪ k.1.property.toFinset) : x < priv k :=
  (Nat.lt_succ_of_le (Finset.le_sup (f := id) hx)).trans_le (Nat.right_le_pair _ _)

theorem priv_notMem (k : Key A) : priv k ∉ k.2 := fun h ↦
  (lt_priv k (Finset.mem_union_left _ h)).false

theorem val_priv (k : Key A) : k.1.val (priv k) = ⊤ := by
  by_contra h
  exact (lt_priv k (Finset.mem_union_right _ (k.1.property.mem_toFinset.2 h))).false

end TopologyByExample.OpenProblems.Solutions.CSigma

end
end _Consolidated_010

-- Source: ScottSober/Sober.lean
section _Consolidated_011

/-!
# Countable meet-continuous lattices are Scott sober

Xu and Ji (*Every countable meet-continuous lattice is Scott sober*, arXiv:2609.19612, preprint,
Theorem 1.1) prove that the Scott space of a countable meet-continuous complete lattice is
sober. Their proof has three parts: a countable family of directed sets detecting Scott
openness (their Proposition 3.3, here `scottOpen_of_tests` in `Isolation.lean`); a selection
argument by successive finite choices showing that the Scott topology of a product of two such
lattices is the product topology (their Proposition 4.1); and the standard argument that joint
continuity of binary join makes every irreducible closed set directed.

We combine the last two parts: the selection argument is run only for the Scott-open set
`{(u, v) | u ⊔ v ∉ C}` determined by a Scott-closed set `C`, and directly produces Scott-open
sets `U ∋ x`, `V ∋ y` with `u ⊔ v ∉ C` for `u ∈ U`, `v ∈ V` (`sup_mem_of_tests`). The tests are
indexed by `ℕ` and visited through the pairing function, one left and one right test per stage,
and a member of a test is added whenever one is compatible with all points chosen so far,
rather than only when the test is triggered. This rearrangement of the argument is ours. The
product-topology identity itself is not formalized.

## Main result

* `isSoberSpace_of_countable`: a countable meet-continuous complete lattice is sober in its
  Scott topology.

The arXiv version (v1) of Xu–Ji, an unrefereed preprint, was read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.TbeOp0221
  TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Solutions.ScottSober

variable {K : Type} [CompleteLattice K]

/-- If, for each `g` in a finite set `G`, some member of a nonempty directed set `D` has a
property that persists upwards, then a single member of `D` has it for all `g ∈ G`. -/
theorem exists_mem_forall_finset {D : Set K} (hD : D.Nonempty) (hdir : DirectedOn (· ≤ ·) D)
    {P : K → K → Prop} (hP : ∀ g e e', e ≤ e' → P g e → P g e') (G : Finset K)
    (hG : ∀ g ∈ G, ∃ e ∈ D, P g e) : ∃ e ∈ D, ∀ g ∈ G, P g e := by
  classical
  induction G using Finset.induction_on with
  | empty => obtain ⟨e, he⟩ := hD; exact ⟨e, he, by simp⟩
  | insert a G _ ih =>
    obtain ⟨e₁, he₁, h₁⟩ := ih fun g hg ↦ hG g (Finset.mem_insert_of_mem hg)
    obtain ⟨e₂, he₂, h₂⟩ := hG a (Finset.mem_insert_self a G)
    obtain ⟨e, he, h₁e, h₂e⟩ := hdir e₁ he₁ e₂ he₂
    refine ⟨e, he, fun g hg ↦ ?_⟩
    rcases Finset.mem_insert.1 hg with rfl | hg
    · exact hP _ _ _ h₂e h₂
    · exact hP _ _ _ h₁e (h₁ g hg)

/-- A Scott-closed set containing `sSup D ⊔ g` misses some `e ⊔ g`, `e ∈ D`, unless it
contains `sSup D ⊔ g`. -/
theorem exists_sup_notMem {C : Set K} (hC : ScottClosed C) {D : Set K} (hD : D.Nonempty)
    (hdir : DirectedOn (· ≤ ·) D) {g : K} (hg : sSup D ⊔ g ∉ C) : ∃ e ∈ D, e ⊔ g ∉ C := by
  by_contra! h
  apply hg
  refine hC.2 (d := (· ⊔ g) '' D) (by rintro _ ⟨e, he, rfl⟩; exact h e he) (hD.image _) ?_ ?_
  · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    obtain ⟨z, hz, hxz, hyz⟩ := hdir x hx y hy
    exact ⟨z ⊔ g, ⟨z, hz, rfl⟩, sup_le_sup_right hxz g, sup_le_sup_right hyz g⟩
  · refine ⟨?_, fun u hu ↦ ?_⟩
    · rintro _ ⟨e, he, rfl⟩
      exact sup_le_sup_right (le_sSup he) g
    · obtain ⟨e₀, he₀⟩ := hD
      exact sup_le (sSup_le fun e he ↦ le_sup_left.trans (hu ⟨e, he, rfl⟩))
        (le_sup_right.trans (hu ⟨e₀, he₀, rfl⟩))

/-- The complement of a Scott-open set is Scott-closed. -/
theorem ScottOpen.scottClosed_compl {U : Set K} (hU : ScottOpen U) : ScottClosed Uᶜ := by
  refine ⟨hU.1.compl, fun d hd hne hdir a ha haU ↦ ?_⟩
  obtain ⟨z, hzd, hzU⟩ := hU.2 d hne hdir (ha.sSup_eq ▸ haU)
  exact hd hzd hzU

/-- **Selection argument** (after Xu–Ji, Proposition 4.1, specialised to binary join). Let `T` be
a countable family of nonempty directed sets detecting Scott openness. A Scott-closed irreducible
set is closed under binary joins. -/
theorem sup_mem_of_tests (T : ℕ → Set K) (hT : ∀ n, (T n).Nonempty ∧ DirectedOn (· ≤ ·) (T n))
    (hcompl : ∀ U : Set K, IsUpperSet U → (∀ n, sSup (T n) ∈ U → (T n ∩ U).Nonempty) →
      ScottOpen U)
    {C : Set K} (hC : ScottClosed C) (hirr : OrdIrred C) {x y : K} (hx : x ∈ C) (hy : y ∈ C) :
    x ⊔ y ∈ C := by
  classical
  by_contra hxy
  -- `P g e`: `e ⊔ g ∉ C`, which persists upwards in `e`
  have hP : ∀ g e e' : K, e ≤ e' → e ⊔ g ∉ C → e' ⊔ g ∉ C := fun g e e' h he he' ↦
    he (hC.1 (sup_le_sup_right h g) he')
  let Good : Finset K → Finset K → Prop := fun F G ↦ ∀ f ∈ F, ∀ g ∈ G, f ⊔ g ∉ C
  let stepL : Set K → Finset K → Finset K → Finset K := fun D F G ↦
    if h : ∃ e ∈ D, ∀ g ∈ G, e ⊔ g ∉ C then insert (Classical.choose h) F else F
  let stepR : Set K → Finset K → Finset K → Finset K := fun D F G ↦
    if h : ∃ e ∈ D, ∀ f ∈ F, e ⊔ f ∉ C then insert (Classical.choose h) G else G
  have hL : ∀ D F G, Good F G → Good (stepL D F G) G := by
    intro D F G hg f hf g hgG
    simp only [stepL] at hf
    split_ifs at hf with h
    · rcases Finset.mem_insert.1 hf with rfl | hf
      · exact (Classical.choose_spec h).2 g hgG
      · exact hg f hf g hgG
    · exact hg f hf g hgG
  have hR : ∀ D F G, Good F G → Good F (stepR D F G) := by
    intro D F G hg f hf g hgG
    simp only [stepR] at hgG
    split_ifs at hgG with h
    · rcases Finset.mem_insert.1 hgG with rfl | hgG
      · rw [sup_comm]; exact (Classical.choose_spec h).2 f hf
      · exact hg f hf g hgG
    · exact hg f hf g hgG
  let step : ℕ → Finset K × Finset K → Finset K × Finset K := fun n s ↦
    (stepL (T n.unpair.1) s.1 s.2, stepR (T n.unpair.1) (stepL (T n.unpair.1) s.1 s.2) s.2)
  obtain ⟨st, hst0, hst⟩ : ∃ st : ℕ → Finset K × Finset K, st 0 = ({x}, {y}) ∧
      ∀ n, st (n + 1) = step n (st n) :=
    ⟨fun n ↦ Nat.rec ({x}, {y}) (fun n s ↦ step n s) n, rfl, fun _ ↦ rfl⟩
  have hgood : ∀ n, Good (st n).1 (st n).2 := by
    intro n
    induction n with
    | zero =>
      rw [hst0]
      intro f hf g hg
      rw [Finset.mem_singleton.1 hf, Finset.mem_singleton.1 hg]
      exact hxy
    | succ n ih => rw [hst]; exact hR _ _ _ (hL _ _ _ ih)
  have hsubL : ∀ D F G, F ⊆ stepL D F G := fun D F G ↦ by
    simp only [stepL]; split_ifs
    · exact Finset.subset_insert _ _
    · exact subset_rfl
  have hsubR : ∀ D F G, G ⊆ stepR D F G := fun D F G ↦ by
    simp only [stepR]; split_ifs
    · exact Finset.subset_insert _ _
    · exact subset_rfl
  have hmono1 : Monotone fun n ↦ (st n).1 := monotone_nat_of_le_succ fun n ↦ by
    simp only [hst]; exact hsubL _ _ _
  have hmono2 : Monotone fun n ↦ (st n).2 := monotone_nat_of_le_succ fun n ↦ by
    simp only [hst]; exact hsubR _ _ _
  let U : Set K := {u | ∃ n, ∃ f ∈ (st n).1, f ≤ u}
  let V : Set K := {v | ∃ n, ∃ g ∈ (st n).2, g ≤ v}
  have hUV : ∀ u ∈ U, ∀ v ∈ V, u ⊔ v ∉ C := by
    rintro u ⟨n, f, hf, hfu⟩ v ⟨m, g, hg, hgv⟩ huv
    exact hgood (max n m) f (hmono1 (le_max_left n m) hf) g (hmono2 (le_max_right n m) hg)
      (hC.1 (sup_le_sup hfu hgv) huv)
  have hupU : IsUpperSet U := fun a b hab ⟨n, f, hf, hfa⟩ ↦ ⟨n, f, hf, hfa.trans hab⟩
  have hupV : IsUpperSet V := fun a b hab ⟨n, g, hg, hga⟩ ↦ ⟨n, g, hg, hga.trans hab⟩
  have hUo : ScottOpen U := hcompl U hupU fun n ⟨k, f, hf, hfs⟩ ↦ by
    set N := Nat.pair n k
    have hkN : k ≤ N := Nat.right_le_pair n k
    have hN : N.unpair.1 = n := by simp only [Nat.unpair_pair, N]
    have hex : ∃ e ∈ T n, ∀ g ∈ (st N).2, e ⊔ g ∉ C := by
      refine exists_mem_forall_finset (hT n).1 (hT n).2 hP _ fun g hg ↦ ?_
      refine exists_sup_notMem hC (hT n).1 (hT n).2 fun h ↦ ?_
      exact hgood N f (hmono1 hkN hf) g hg (hC.1 (sup_le_sup_right hfs g) h)
    have hmem : (st (N + 1)).1 = stepL (T n) (st N).1 (st N).2 := by
      rw [hst]; simp only [step, hN]
    have hins : stepL (T n) (st N).1 (st N).2 = insert (Classical.choose hex) (st N).1 :=
      dite_eq_left_of_eq_true (eq_true hex)
    exact ⟨Classical.choose hex, (Classical.choose_spec hex).1, N + 1, _,
      hmem ▸ hins ▸ Finset.mem_insert_self _ _, le_rfl⟩
  have hVo : ScottOpen V := hcompl V hupV fun n ⟨k, g, hg, hgs⟩ ↦ by
    set N := Nat.pair n k
    have hkN : k ≤ N := Nat.right_le_pair n k
    have hN : N.unpair.1 = n := by simp only [Nat.unpair_pair, N]
    set F' := stepL (T n) (st N).1 (st N).2
    have hgood' : Good F' (st N).2 := hL _ _ _ (hgood N)
    have hex : ∃ e ∈ T n, ∀ f ∈ F', e ⊔ f ∉ C := by
      refine exists_mem_forall_finset (hT n).1 (hT n).2 hP _ fun f hf ↦ ?_
      refine exists_sup_notMem hC (hT n).1 (hT n).2 fun h ↦ ?_
      exact hgood' f hf g (hmono2 hkN hg) (hC.1 (sup_comm f g ▸ sup_le_sup_right hgs f) h)
    have hmem : (st (N + 1)).2 = stepR (T n) F' (st N).2 := by
      rw [hst]; simp only [step, hN, F']
    have hins : stepR (T n) F' (st N).2 = insert (Classical.choose hex) (st N).2 :=
      dite_eq_left_of_eq_true (eq_true hex)
    exact ⟨Classical.choose hex, (Classical.choose_spec hex).1, N + 1, _,
      hmem ▸ hins ▸ Finset.mem_insert_self _ _, le_rfl⟩
  have hcov : C ⊆ Uᶜ ∪ Vᶜ := by
    intro z hz
    by_contra h
    simp only [mem_union, mem_compl_iff, not_or, not_not] at h
    exact hUV z h.1 z h.2 (by rwa [sup_idem])
  rcases hirr.2 _ _ hUo.scottClosed_compl hVo.scottClosed_compl hcov with h | h
  · exact h hx ⟨0, x, by rw [hst0]; exact Finset.mem_singleton_self x, le_rfl⟩
  · exact h hy ⟨0, y, by rw [hst0]; exact Finset.mem_singleton_self y, le_rfl⟩

/-- **Xu–Ji, Theorem 1.1 (sobriety).** A countable meet-continuous complete lattice is sober in
its Scott topology. -/
theorem isSoberSpace_of_countable [Countable K] (hK : MeetContinuous K) :
    @IsSoberSpace K (scottTop K) := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat (K × K)
  let T : ℕ → Set K := fun n ↦ if IsTest (e n).1 (e n).2 then testSet (e n).1 (e n).2 else {⊥}
  have hT : ∀ n, (T n).Nonempty ∧ DirectedOn (· ≤ ·) (T n) := fun n ↦ by
    simp only [T]
    split_ifs with h
    · exact ⟨h.nonempty, h.directedOn⟩
    · exact ⟨singleton_nonempty _, fun a ha b hb ↦
        ⟨⊥, rfl, (mem_singleton_iff.1 ha).le, (mem_singleton_iff.1 hb).le⟩⟩
  have hcompl : ∀ U : Set K, IsUpperSet U → (∀ n, sSup (T n) ∈ U → (T n ∩ U).Nonempty) →
      ScottOpen U := fun U hU h ↦ scottOpen_of_tests hK hU fun t d htest htd ↦ by
    obtain ⟨n, hn⟩ := he (t, d)
    have hTn : T n = testSet t d := by simp only [T, hn, htest, ↓reduceIte]
    exact hTn ▸ h n (hTn ▸ htest.sSup_eq ▸ htd)
  refine isSoberSpace_of_forall fun C hC hirr ↦ ⟨sSup C, ?_⟩
  have hdir : DirectedOn (· ≤ ·) C := fun a ha b hb ↦
    ⟨a ⊔ b, sup_mem_of_tests T hT hcompl hC hirr ha hb, le_sup_left, le_sup_right⟩
  have hmem : sSup C ∈ C := hC.2 subset_rfl hirr.1 hdir (isLUB_sSup C)
  exact Subset.antisymm (fun z hz ↦ le_sSup hz) fun z hz ↦ hC.1 hz hmem

end TopologyByExample.OpenProblems.Solutions.ScottSober

end
end _Consolidated_011

-- Source: TbeOp0635.lean
section _Consolidated_012

/-!
# TBE-OP-0635: Lindelöf scattered subspaces of Eberlein compacta are σ-compact

Tkachuk asked (*Cp-theory in 2022*, Problem 100) whether every Lindelöf scattered subspace of an
Eberlein compact space is σ-compact; Avilés and Krupski quote the same question as Question 4.1
of his 2022 paper in the Houston Journal of Mathematics. They answered it affirmatively: every
Lindelöf scattered subspace of a Σ-product of first-countable spaces is σ-compact (their
Theorem 1.2). Since Eberlein compacta are Corson compact, that is, embed in a Σ-product of real
lines, this gives the answer (their Corollaries 1.3 and 1.4, stated there as answering Tkachuk's
question).

We formalise only the Eberlein case. If `e : X → ℝ^Γ` is an embedding of the compact space `X`
with `{γ | ε ≤ |e x γ|}` finite for every `x` and `ε > 0`, then for each point `p` the sets
`{z | 1/(n+1) < |e z ξ - e p ξ|}` (for `ξ ∈ Γ`, `n ∈ ℕ`) are open `F_σ` sets avoiding `p`, they
cover `X \ {p}`, and each point lies in only countably many of them, since points of `X` have
countable support. These are the sets `U_{ξ,n}` of the proof of Theorem 1.2 of Avilés and Krupski,
and the abstract theorem `isSigmaCompact_of_isLindelof_of_isScatteredSet` (their proof, with the
compact space `X` itself as ambient space) applies. The departures from their presentation (the
induction on Cantor–Bendixson rank organised as a minimal counterexample, Lemma 2.4 used in the
special case where the refinement is the family itself, and a reconstructed proof of Tkachuk's
Lemma 2.3) are described in the module docstrings of `TbeOp0635.SigmaCompact` and
`TbeOp0635.BlockPointFinite`.

The paper of Avilés and Krupski (arXiv version 3) and Tkachuk's survey were read directly;
Tkachuk's 2022 paper and Alster's paper were not.

## References

* V. V. Tkachuk, *Cp-theory in 2022*, Questions Answers Gen. Topology 41 (2023) 75–133,
  Problem 100 (p. 129).
* V. V. Tkachuk, *Lindelöf scattered subspaces of nice σ-products are σ-compact*, Houston J.
  Math. 48 (2022) 171–181, Question 4.1 (not read).
* A. Avilés and M. Krupski, *Every Lindelöf scattered subspace of a Σ-product of real lines is
  σ-compact*, Topology Appl. 363 (2025) 109234 (arXiv:2411.10035), Theorem 1.2 and
  Corollary 1.4.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0635

/-- The support of a point in an Eberlein embedding is countable. -/
theorem countable_ne_zero {Γ : Type} (f : Γ → ℝ)
    (hf : ∀ ε : ℝ, 0 < ε → {γ : Γ | ε ≤ |f γ|}.Finite) : {γ | f γ ≠ 0}.Countable := by
  refine (countable_iUnion fun n : ℕ ↦ (hf (1 / (n + 1)) Nat.one_div_pos_of_nat).countable).mono ?_
  intro γ hγ
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.2 hγ)
  exact mem_iUnion.2 ⟨n, hn.le⟩

/-- In an Eberlein compact space every point has a family as in `IsPointFamily`. -/
theorem exists_isPointFamily_of_eberlein {X Γ : Type} [TopologicalSpace X] (e : X → (Γ → ℝ))
    (he : Topology.IsEmbedding e) (hfin : ∀ (x : X) (ε : ℝ), 0 < ε → {γ : Γ | ε ≤ |e x γ|}.Finite)
    (p : X) : ∃ 𝒰, IsPointFamily p 𝒰 := by
  let d : Γ → X → ℝ := fun ξ z ↦ |e z ξ - e p ξ|
  have hd : ∀ ξ, Continuous (d ξ) := fun ξ ↦
    (((continuous_apply ξ).comp he.continuous).sub continuous_const).abs
  have hdp : ∀ ξ, d ξ p = 0 := fun ξ ↦ by simp only [sub_self, abs_zero, d]
  let f : Γ × ℕ → Set X := fun q ↦ {z | 1 / ((q.2 : ℝ) + 1) < d q.1 z}
  refine ⟨range f, ?_, ?_, ?_⟩
  · rintro _ ⟨⟨ξ, n⟩, rfl⟩
    refine ⟨isOpen_lt continuous_const (hd ξ), fun m ↦ {z | 1 / ((n : ℝ) + 1) +
      1 / ((m : ℝ) + 1) ≤ d ξ z}, fun m ↦ ⟨isClosed_le continuous_const (hd ξ), ?_⟩, ?_⟩
    · simp only [mem_ofPred_eq, hdp, not_le]
      positivity
    · ext z
      simp only [f, mem_ofPred_eq, mem_iUnion]
      constructor
      · intro hz
        obtain ⟨m, hm⟩ := exists_nat_one_div_lt (sub_pos.2 hz)
        exact ⟨m, by linarith⟩
      · rintro ⟨m, hm⟩
        have : (0 : ℝ) < 1 / ((m : ℝ) + 1) := Nat.one_div_pos_of_nat
        linarith
  · ext z
    simp only [mem_sUnion, mem_range, exists_exists_eq_and, mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro ⟨⟨ξ, n⟩, hz⟩ rfl
      have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := Nat.one_div_pos_of_nat
      simp only [f, mem_ofPred_eq, hdp] at hz
      linarith
    · intro hzp
      obtain ⟨ξ, hξ⟩ := Function.ne_iff.1 (he.injective.ne hzp)
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.2 (sub_ne_zero.2 hξ))
      exact ⟨(ξ, n), hn⟩
  · intro x
    have hS : {ξ | e x ξ ≠ e p ξ}.Countable :=
      ((countable_ne_zero _ (hfin x)).union (countable_ne_zero _ (hfin p))).mono fun ξ hξ ↦ by
        by_contra hcon
        simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hcon
        exact hξ (hcon.1.trans hcon.2.symm)
    refine ((hS.prod (countable_univ (α := ℕ))).image f).mono ?_
    rintro _ ⟨⟨⟨ξ, n⟩, rfl⟩, hx⟩
    refine ⟨(ξ, n), ⟨fun h ↦ ?_, mem_univ _⟩, rfl⟩
    have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := Nat.one_div_pos_of_nat
    simp only [f, mem_ofPred_eq, d, h, sub_self, abs_zero] at hx
    linarith

/-- A scattered subspace is a scattered set. -/
theorem isScatteredSet_of_scatteredSpace {X : Type} [TopologicalSpace X] {Y : Set X}
    (hY : ScatteredSpace Y) : IsScatteredSet Y := by
  intro s hsY hne
  by_contra hcon
  push Not at hcon
  obtain ⟨x, hx⟩ := hne
  have hpre : Preperfect (Subtype.val ⁻¹' s : Set Y) := by
    rintro ⟨y, hyY⟩ hys
    rw [accPt_iff_nhds]
    intro U hU
    obtain ⟨u, hu, huU⟩ := mem_nhds_subtype Y ⟨y, hyY⟩ U |>.1 hU
    by_contra hno
    push Not at hno
    refine hcon y hys (interior u) isOpen_interior ?_
    ext z
    simp only [mem_inter_iff, mem_singleton_iff]
    constructor
    · rintro ⟨hzu, hzs⟩
      have := hno ⟨z, hsY hzs⟩ ⟨huU (show z ∈ u from interior_subset hzu), hzs⟩
      exact congrArg Subtype.val this
    · rintro rfl
      exact ⟨mem_interior_iff_mem_nhds.2 hu, hys⟩
  have := hY.eq_empty_of_preperfect _ hpre
  exact (this ▸ (show (⟨x, hsY hx⟩ : Y) ∈ (Subtype.val ⁻¹' s : Set Y) from hx) :
    (⟨x, hsY hx⟩ : Y) ∈ (∅ : Set Y))

/-- **TBE-OP-0635** (Tkachuk, *Cp-theory in 2022*, Problem 100), answered by Avilés and Krupski:
every Lindelöf scattered subspace of an Eberlein compact space is σ-compact. -/
theorem proved : QagtPartQ3.TkachukEberleinCompactLindelofScatteredSubspaceSigmaCompact := by
  intro X _ Y hE hL hS
  obtain ⟨hc, ht2, Γ, e, he, hfin⟩ := hE.out
  rw [← isSigmaCompact_iff_sigmaCompactSpace]
  exact isSigmaCompact_of_isLindelof_of_isScatteredSet
    (exists_isPointFamily_of_eberlein e he hfin) (isLindelof_iff_lindelofSpace.2 hL)
    (isScatteredSet_of_scatteredSpace hS)

end TopologyByExample.OpenProblems.Solutions.TbeOp0635

end
end _Consolidated_012

-- Source: CriticalSupremum.lean
section _Consolidated_013

/-!
# The supremum of critical powers is attained

We answer Question 4.20(e) of Dikranjan, He and Peng, *Open questions on
products of minimal groups*, QAGT 42 (2024). The proposed non-attainment
is impossible in ZFC.

The Prodanov–Stoyanov theorem embeds every minimal abelian group densely
in a compact abelian group. A nonminimal power is then already detected
on at most continuum many coordinates. The example for TBE-OP-1556 attains
this bound even among strongly pseudocompact groups.

This proof was developed with OpenAI Codex under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace Cardinal
open scoped Cardinal
namespace TopologyByExample.OpenProblems.Solutions.CriticalSupremum
open CriticalPowers CriticalContinuum QagtPartQ3

/-- Every minimal abelian group has critical power at most continuum. -/
public theorem critical_le_continuum {G : Type} [CommGroup G] [TopologicalSpace G]
    (hm : IsMinimalGroup G) : critPowerMinimality G ≤ 𝔠 := by
  have := hm.1
  have := hm.2.1
  unfold critPowerMinimality
  by_cases h : ∀ I : Type, IsMinimalGroup (I → G)
  · exact (csInf_le (OrderBot.bddBelow _) (Or.inr ⟨rfl, h⟩)).trans
      (one_lt_aleph0.trans aleph0_lt_continuum).le
  push Not at h
  obtain ⟨I, hi⟩ := h
  obtain ⟨K, _, _, _, _, _, f, hf, hfd⟩ := Prodanov.exists_compact_completion G hm
  obtain ⟨J, hj, hj'⟩ := small_failure f hf hfd I hi
  exact (csInf_le (OrderBot.bddBelow _) (Or.inl ⟨J, rfl, hj'⟩)).trans hj

/-- The critical power of some minimal abelian group attains the supremum in ZFC. -/
public theorem op1990 : ¬ DikranjanHePengCritPowerMinimalitySupNotAttained := by
  intro h
  obtain ⟨G, g, t, hm, _, hg⟩ := exists_critical_continuum
  have hlt := h G hm
  apply hlt.not_ge
  rw [hg]
  refine csSup_le ⟨𝔠, ⟨G, g, t, hm, hg⟩⟩ ?_
  rintro _ ⟨D, _, _, hd, rfl⟩
  exact critical_le_continuum hd

end TopologyByExample.OpenProblems.Solutions.CriticalSupremum

end _Consolidated_013

-- Source: TbeOp1440.lean
section _Consolidated_014

/-!
# Discrete selection on non-scattered compacta and on the Stone–Čech remainder

We answer Problems 50 and 51 on p. 110 of V. V. Tkachuk, *Cₚ-theory in 2022*,
Questions and Answers in General Topology 41 (2023), 75–133. The solutions use the
discrete selection game of Definition 5.35. The finite interpolation of responses
and the two-point exclusion argument follow the solution of TBE-OP-3187 and the proof
of Theorem 5.49 in the survey. Here the paired compact sets arise from an irreducible
map onto the square. This dispenses with the countable-character hypothesis.
No source read establishes the general answer. We make no claim of priority.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions

/-- Player P can win the discrete selection game on the interval-valued continuous functions
on every non-scattered compact Hausdorff space. -/
theorem TbeOp1440.proved : QagtPartQ3.TkachukNonScatteredCompactCpIDiscretelyGSelective := by
  intro X _ _ _ h
  obtain ⟨p, hp, hs⟩ := DiscreteSelection.exists_square_of_not_scattered h
  exact DiscreteSelection.selective_of_square p hp hs

/-- In particular Player P can win on the interval-valued functions on the free ultrafilters. -/
theorem TbeOp1434.proved : QagtPartQ3.TkachukBetaNatRemainderCpIDiscretelyGSelective := by
  have eq_set : {u : Ultrafilter ℕ | SetTheory.IsFreeUltrafilter u} =
      {u : Ultrafilter ℕ | u ∉ range (pure : ℕ → Ultrafilter ℕ)} := by
    ext u
    change ((u : Filter ℕ) ≤ cofinite) ↔ _
    constructor
    · rintro h ⟨n, rfl⟩
      have h' := le_cofinite_iff_compl_singleton_mem.mp h n
      simp only [Ultrafilter.coe_pure, mem_pure, mem_compl_iff, mem_singleton_iff,
          not_true_eq_false] at h'
    · intro h
      rcases u.le_cofinite_or_eq_pure with h' | ⟨n, rfl⟩
      · exact h'
      · exact (h ⟨n, rfl⟩).elim
  let e : BetaNatRemainder ≃ₜ TopologyByExample.StoneCechRemainder := Homeomorph.setCongr eq_set
  exact TbeOp1440.proved BetaNatRemainder e.symm.compactSpace inferInstance
    (fun hs ↦ StoneCechRemainder.not_scatteredSpace ((Homeomorph.scatteredSpace_iff e).mp hs))

end TopologyByExample.OpenProblems.Solutions

end
end _Consolidated_014

-- Source: TbeOp4951.lean
section _Consolidated_015

/-!
# TBE-OP-4951: exact number of closed sets of maximal `Ind_F`

We prove `QagtPartQ3.GeorgiouAlexandroffT0LargeIndExactKernelCardGeTwo` (follow-up to `TBE-OP-4780`
with `n ≥ 2`): for all integers `m ≥ 1` and `n ≥ 2` there is an Alexandroff `T₀`-space `X` with
`Ind(X) = m` and exactly `n` closed sets `F` with `Ind_F(X) = m`.

The space is `Tail 1 (n - 2)` for `m = 1` and `Tail m (n - 1)` for `m ≥ 2`. `Tail m c` is the
partial order with teeth `p 0, …, p m`, a spine `q 0 < ⋯ < q (m - 1)` with `p i < q j` iff
`i - 1 ≤ j`, and a chain `r 0 < ⋯ < r (c - 1)` above `p m` only, with the upper-set topology. In an
upper-set space the upper closure `↑F` is the smallest open set containing `F`, so
`Ind_F(X) ≤ k + 1` exactly when the frontier of `↑F` has `Ind ≤ k`. For `m ≥ 2` the closed sets with
`Ind_F = m` are `{p m} ∪ {r k : k < t}`, `t ≤ c`; for `m = 1` there is also `{p 0}`.

The question is Question 3.38 of the survey *Dimension theory and Alexandroff topological spaces*
by D. N. Georgiou, Y. Hattori, A. C. Megaritis and F. Sereti (Questions and Answers in General
Topology 42 (2024)), read and compared with the statement; the survey asks it for all positive
`m, n`; this problem and its companion are the catalogue's split of that question around the
pair `(1, 1)`, which is impossible (`TBE-OP-4780`). No published answer was found by one
bibliographic search.
The family was found by the agents by computer search over small finite posets (exhaustive
enumeration of posets up to isomorphism, with a program computing the dimension functions as
defined in this library) and then proved in general. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4951

/-- Positive answer to `TBE-OP-4951`. -/
theorem proved : GeorgiouAlexandroffT0LargeIndExactKernelCardGeTwo :=
  AlexPoset.exists_of_two_le_card

end TopologyByExample.OpenProblems.Solutions.TbeOp4951

end
end _Consolidated_015

-- Source: TbeOp4952.lean
section _Consolidated_016

/-!
# TBE-OP-4952: exact number of closed sets of maximal `Ind_F`

We prove `QagtPartQ3.GeorgiouAlexandroffT0LargeIndGeTwoExactKernelCard` (follow-up to `TBE-OP-4780`
with `m ≥ 2`): for all integers `m ≥ 2` and `n ≥ 1` there is an Alexandroff `T₀`-space `X` with
`Ind(X) = m` and exactly `n` closed sets `F` with `Ind_F(X) = m`.

The space is `Tail m (n - 1)`. `Tail m c` is the partial order with teeth `p 0, …, p m`, a spine
`q 0 < ⋯ < q (m - 1)` with `p i < q j` iff `i - 1 ≤ j`, and a chain `r 0 < ⋯ < r (c - 1)` above
`p m` only, with the upper-set topology. In an upper-set space the upper closure `↑F` is the
smallest open set containing `F`, so `Ind_F(X) ≤ k + 1` exactly when the frontier of `↑F` has
`Ind ≤ k`. For `m ≥ 2` the closed sets with `Ind_F = m` are `{p m} ∪ {r k : k < t}`, `t ≤ c`; for
`m = 1` there is also `{p 0}`.

The question is Question 3.38 of the survey *Dimension theory and Alexandroff topological spaces*
by D. N. Georgiou, Y. Hattori, A. C. Megaritis and F. Sereti (Questions and Answers in General
Topology 42 (2024)), read and compared with the statement; the survey asks it for all positive
`m, n`; this problem and its companion are the catalogue's split of that question around the
pair `(1, 1)`, which is impossible (`TBE-OP-4780`). No published answer was found by one
bibliographic search.
The family was found by the agents by computer search over small finite posets (exhaustive
enumeration of posets up to isomorphism, with a program computing the dimension functions as
defined in this library) and then proved in general. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4952

/-- Positive answer to `TBE-OP-4952`. -/
theorem proved : GeorgiouAlexandroffT0LargeIndGeTwoExactKernelCard :=
  AlexPoset.exists_of_two_le

end TopologyByExample.OpenProblems.Solutions.TbeOp4952

end
end _Consolidated_016

-- Source: TbeOp3157.lean
section _Consolidated_017

/-!
# TBE-OP-3157: a crowded countably compact space whose `C_p` fails the Banakh property

We prove `disproved : ¬ TkachukCrowdedCountablyCompactCpBanakh`, the negative answer to
Problem 85 of Tkachuk's survey *C_p-theory in 2022* (Questions and Answers in General Topology
41 (2023)): there is a nonempty crowded countably compact Tychonoff space `X` such that `C_p(X)`
does not have the Banakh property (B).

The answer is recorded by A. V. Osipov (arXiv:2501.06898, preprint, Corollary 3.2 and
Proposition 3.6): by Juhász and van Mill there are crowded countably compact spaces all of whose
countable subsets are scattered, such spaces have Sakai's property (κ), and by Krupski,
Kucharski and Marciszewski (Theorem 1.1 of *Characterizing function spaces which have the
property (B) of Banakh*) `C_p(X)` fails (B) exactly when `X` has (κ).

The Lean proof follows this route directly. `TbeOp3157.Space` is the set of free ultrafilters on
`ℕ` lying outside the closure of every countable dense-in-itself subset of `βℕ`; weak P-points of
`ℕ*` (Kunen) make limits of discrete sequences stay in this set, which gives countable
compactness and crowdedness, and every countable subset is scattered. Cantor–Bendixson ranks
then give point-finite clopen expansions of countable subsets (`TbeOp3157.Expansion`), and the
finite-coordinate argument of Krupski, Kucharski and Marciszewski turns these into a sequence
converging to `0` in `C_p(X)` that escapes any given countable family of closed nowhere dense
sets.

The construction and the proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean; they are a reconstruction of the published argument, not
a transcription of it. Not claimed as new.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3157

private abbrev Y := CpSpace Space

private def zeroMap : Y := ⟨fun _ => 0, continuous_const⟩

private def bound (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

private theorem bound_pos (n : ℕ) : 0 < bound n := by
  unfold bound
  positivity

private theorem stage {F : Set Y} (hF : IsClosed F ∧ IsNowhereDense F)
    (n : ℕ) (P : Finset Space) :
    ∃ f : Y, ∃ T : Finset Space, (∀ x ∈ P, |f.val x| < bound n) ∧
      ∀ g : Y, (∀ x ∈ T, g.val x = f.val x) → g ∉ F := by
  classical
  let O := ⋂ x ∈ (P : Set Space), {g : Y | |g.val x| < bound n}
  have ho : IsOpen O := P.finite_toSet.isOpen_biInter fun x _ =>
    isOpen_lt (TbeOp3160.continuous_eval x).abs continuous_const
  have hz : zeroMap ∈ O := mem_iInter₂.mpr fun x _ => by
    change |(0 : ℝ)| < bound n
    simpa only [abs_zero] using bound_pos n
  obtain ⟨hop, hd⟩ := isClosed_isNowhereDense_iff_compl.mp hF
  obtain ⟨f, hf, hsmall⟩ := hd.exists_mem_open ho ⟨_, hz⟩
  obtain ⟨T, ht, V, hV, hsub⟩ := TbeOp3160.exists_finite_of_mem_nhds (hop.mem_nhds hf)
  refine ⟨f, ht.toFinset, mem_iInter₂.mp hsmall, fun g h => hsub g fun x hx => ?_⟩
  rw [h x (ht.mem_toFinset.mpr hx)]
  exact mem_of_mem_nhds (hV x)

open Classical in
private def history (T : ℕ → Finset Space → Finset Space) : ℕ → Finset Space
  | 0 => ∅
  | n + 1 => (history T n) ∪ T n (history T n)

private theorem not_banakh : ¬ HasBanakhProp Y := by
  classical
  rintro ⟨F, hF, habsorb⟩
  choose f T hsmall havoid using fun n P => stage (hF n) n P
  let P := history T
  have hstep (n : ℕ) : P (n + 1) = P n ∪ T n (P n) := rfl
  have hmono : Monotone P := monotone_nat_of_le_succ fun n => by
    rw [hstep]
    exact Finset.subset_union_left
  let D := ⋃ n, (P n : Set Space)
  have hD : D.Countable := countable_iUnion fun n => (P n).finite_toSet.countable
  obtain ⟨U, hU, hfin⟩ := pointFinite_clopen hD
  let S (n : ℕ) := {z : D | z.val ∈ P (n + 1) ∧ z.val ∉ P n}
  have hs (n : ℕ) : (S n).Finite :=
    ((P (n + 1)).finite_toSet.preimage Subtype.val_injective.injOn).subset fun _ hz => hz.1
  let O (n : ℕ) := ⋃ z ∈ S n, U z
  have ho (n : ℕ) : IsClopen (O n) := (hs n).isClopen_biUnion fun z _ => (hU z).1
  let clip (n : ℕ) (r : ℝ) := max (-(bound n)) (min r (bound n))
  let g (n : ℕ) : Y := ⟨(O n).piecewise (f n (P n)).val (fun x => clip n ((f n (P n)).val x)), by
    apply Continuous.piecewise (fun x hx => ((ho n).frontier_eq ▸ hx).elim) (f n (P n)).property
    exact continuous_const.max ((f n (P n)).property.min continuous_const)⟩
  have hesc (n : ℕ) : g n ∉ F n := by
    apply havoid n (P n)
    intro x hx
    by_cases hm : x ∈ O n
    · simp only [piecewise, hm, ↓reduceIte, g]
    have hx' : x ∈ P (n + 1) := by
      rw [hstep]
      exact Finset.mem_union_right _ hx
    have hxp : x ∈ P n := by
      by_contra hn
      let z : D := ⟨x, mem_iUnion.mpr ⟨n + 1, hx'⟩⟩
      exact hm (mem_iUnion₂.mpr ⟨z, ⟨hx', hn⟩, (hU z).2⟩)
    have hh := abs_lt.mp (hsmall n (P n) x hxp)
    simp only [piecewise, hm, ↓reduceIte, min_eq_left hh.2.le, max_eq_right hh.1.le, clip, g]
  have hout (x : Space) : ∀ᶠ n in atTop, x ∉ O n := by
    have hall : ∀ᶠ n in atTop, ∀ z ∈ {z : D | x ∈ U z}, z.val ∈ P n := by
      apply (hfin x).eventually_all.mpr
      intro z _
      obtain ⟨i, hi⟩ := mem_iUnion.mp z.property
      exact (eventually_ge_atTop i).mono fun n hn => hmono hn hi
    filter_upwards [hall] with n hn
    intro hx
    obtain ⟨z, hz, hzU⟩ := mem_iUnion₂.mp hx
    exact hz.2 (hn z hzU)
  have ht : Tendsto g atTop (𝓝 zeroMap) := by
    apply tendsto_subtype_rng.mpr
    apply tendsto_pi_nhds.mpr
    intro x
    have hδ : Tendsto bound atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
    have hl : Tendsto (fun n => -(bound n)) atTop (𝓝 0) := by simpa only [neg_zero] using hδ.neg
    apply tendsto_of_tendsto_of_tendsto_of_le_of_le' hl hδ
    · filter_upwards [hout x] with n hn
      simp only [piecewise, hn, ↓reduceIte, le_sup_left, clip, g]
    · filter_upwards [hout x] with n hn
      simpa [g, piecewise, hn, clip] using (bound_pos n).le
  obtain ⟨n, hn⟩ := habsorb _ ht.isCompact_insert_range
  exact hesc n (hn (mem_insert_of_mem _ (mem_range_self n)))

/-- The crowded countably compact Tychonoff domain constructed above refutes Tkachuk's
Problem 85 concerning the Banakh property of the full real pointwise function space. -/
theorem disproved : ¬ TkachukCrowdedCountablyCompactCpBanakh := by
  intro h
  exact not_banakh (h Space inferInstance inferInstance crowded inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp3157

end
end _Consolidated_017

-- Source: TbeOp3158.lean
section _Consolidated_018

/-!
# TBE-OP-3158: a crowded countably compact space whose `C_p(X, [0, 1])` fails the Banakh property

We prove `disproved : ¬ TkachukCrowdedCountablyCompactCpIBanakh`, the negative answer to
Problem 86 of Tkachuk's survey *C_p-theory in 2022* (Questions and Answers in General Topology
41 (2023)): there is a nonempty crowded countably compact Tychonoff space `X` such that
`C_p(X, [0, 1])` does not have the Banakh property (B).

Using the same crowded countably compact Tychonoff space `TbeOp3157.Space` (whose countable
subsets all admit point-finite clopen expansions by `TbeOp3157.pointFinite_clopen`), the
finite-coordinate clipping argument of Krupski, Kucharski and Marciszewski adapts verbatim to
`[0, 1]`-valued continuous functions: clamping outside the clopen expansion `O n` to `[0, 1/(n+1)]`
produces a sequence converging pointwise to `0` in `C_p(X, [0, 1])` that escapes every member of
a given countable family of closed nowhere dense sets.

## References

* I. Juhász, J. van Mill, *Countably compact spaces all countable subsets of which are scattered*,
  Comment. Math. Univ. Carolin. 22 (1981), 851–855.
* M. Krupski, K. Kucharski, W. Marciszewski, *Characterizing function spaces which have the
  property (B) of Banakh*, RACSAM 119 (2025), Art. 75 (arXiv:2407.18618), Theorem 1.1.
* A. V. Osipov, *The κ-Fréchet–Urysohn property for C_p(X) is equivalent to Baireness of B_1(X)*,
  arXiv:2501.06898v2, Corollary 3.2 and Proposition 3.6.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.TbeOp3157

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3158

private abbrev I01 := Set.Icc (0 : ℝ) 1

private abbrev Y := CpUnitInterval TbeOp3157.Space

private def zeroI : I01 := ⟨0, le_rfl, zero_le_one⟩

private def zeroMap : Y := ⟨fun _ ↦ zeroI, continuous_const⟩

private def bound (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

private theorem bound_pos (n : ℕ) : 0 < bound n := by
  unfold bound
  positivity

private theorem continuous_eval (x : TbeOp3157.Space) : Continuous (fun f : Y ↦ (f.val x).val) :=
  continuous_subtypeVal.comp ((continuous_apply x).comp continuous_subtypeVal)

private theorem exists_finite_of_mem_nhds {f : Y} {U : Set Y} (hU : U ∈ 𝓝 f) :
    ∃ T : Set TbeOp3157.Space, T.Finite ∧
      ∃ V : TbeOp3157.Space → Set I01, (∀ x, V x ∈ 𝓝 (f.val x)) ∧
        ∀ g : Y, (∀ x ∈ T, g.val x ∈ V x) → g ∈ U := by
  rw [nhds_subtype_eq_comap, mem_comap] at hU
  obtain ⟨W, hW, hWU⟩ := hU
  rw [nhds_pi, Filter.mem_pi'] at hW
  obtain ⟨T, V, hV, hVW⟩ := hW
  refine ⟨T, T.finite_toSet, V, hV, fun g hg ↦ hWU (hVW ?_)⟩
  intro x hx
  exact hg x hx

private theorem stage {F : Set Y} (hF : IsClosed F ∧ IsNowhereDense F)
    (n : ℕ) (P : Finset TbeOp3157.Space) :
    ∃ f : Y, ∃ T : Finset TbeOp3157.Space, (∀ x ∈ P, (f.val x).val < bound n) ∧
      ∀ g : Y, (∀ x ∈ T, g.val x = f.val x) → g ∉ F := by
  classical
  let O := ⋂ x ∈ (P : Set TbeOp3157.Space), {g : Y | (g.val x).val < bound n}
  have ho : IsOpen O := P.finite_toSet.isOpen_biInter fun x _ ↦
    isOpen_lt (continuous_eval x) continuous_const
  have hz : zeroMap ∈ O := mem_iInter₂.mpr fun x _ ↦ by
    change (0 : ℝ) < bound n
    exact bound_pos n
  have hcomp : IsOpen Fᶜ ∧ Dense Fᶜ := by
    refine ⟨hF.1.isOpen_compl, ?_⟩
    rw [← interior_eq_empty_iff_dense_compl]
    have hnd : interior (closure F) = ∅ := hF.2
    rwa [hF.1.closure_eq] at hnd
  obtain ⟨f, hf, hsmall⟩ := hcomp.2.exists_mem_open ho ⟨_, hz⟩
  obtain ⟨T, ht, V, hV, hsub⟩ := exists_finite_of_mem_nhds (hcomp.1.mem_nhds hf)
  refine ⟨f, ht.toFinset, mem_iInter₂.mp hsmall, fun g h ↦ hsub g fun x hx ↦ ?_⟩
  rw [h x (ht.mem_toFinset.mpr hx)]
  exact mem_of_mem_nhds (hV x)

open Classical in
private def history (T : ℕ → Finset TbeOp3157.Space → Finset TbeOp3157.Space) :
    ℕ → Finset TbeOp3157.Space
  | 0 => ∅
  | n + 1 => history T n ∪ T n (history T n)

private def clip (n : ℕ) (r : I01) : I01 :=
  ⟨min r.val (bound n), le_min r.property.1 (bound_pos n).le,
    (min_le_left _ _).trans r.property.2⟩

private theorem continuous_clip (n : ℕ) : Continuous (clip n) :=
  (continuous_subtypeVal.min continuous_const).subtype_mk _

private theorem not_banakh : ¬ HasBanakhProp Y := by
  classical
  rintro ⟨F, hF, habsorb⟩
  choose f T hsmall havoid using fun n P ↦ stage (hF n) n P
  let P := history T
  have hstep (n : ℕ) : P (n + 1) = P n ∪ T n (P n) := rfl
  have hmono : Monotone P := monotone_nat_of_le_succ fun n ↦ by
    rw [hstep]
    exact Finset.subset_union_left
  let D := ⋃ n, (P n : Set TbeOp3157.Space)
  have hD : D.Countable := countable_iUnion fun n ↦ (P n).finite_toSet.countable
  obtain ⟨U, hU, hfin⟩ := pointFinite_clopen hD
  let S (n : ℕ) := {z : D | z.val ∈ P (n + 1) ∧ z.val ∉ P n}
  have hs (n : ℕ) : (S n).Finite :=
    ((P (n + 1)).finite_toSet.preimage Subtype.val_injective.injOn).subset fun _ hz ↦ hz.1
  let O (n : ℕ) := ⋃ z ∈ S n, U z
  have ho (n : ℕ) : IsClopen (O n) := (hs n).isClopen_biUnion fun z _ ↦ (hU z).1
  let g (n : ℕ) : Y :=
    ⟨(O n).piecewise (f n (P n)).val (fun x ↦ clip n ((f n (P n)).val x)), by
      apply Continuous.piecewise (fun x hx ↦ ((ho n).frontier_eq ▸ hx).elim) (f n (P n)).property
      exact (continuous_clip n).comp (f n (P n)).property⟩
  have hesc (n : ℕ) : g n ∉ F n := by
    apply havoid n (P n)
    intro x hx
    by_cases hm : x ∈ O n
    · simp only [piecewise, hm, ↓reduceIte, g]
    have hx' : x ∈ P (n + 1) := by
      rw [hstep]
      exact Finset.mem_union_right _ hx
    have hxp : x ∈ P n := by
      by_contra hn
      let z : D := ⟨x, mem_iUnion.mpr ⟨n + 1, hx'⟩⟩
      exact hm (mem_iUnion₂.mpr ⟨z, ⟨hx', hn⟩, (hU z).2⟩)
    have hh := hsmall n (P n) x hxp
    apply Subtype.ext
    simp only [piecewise, hm, ↓reduceIte, clip, min_eq_left hh.le, Subtype.coe_eta, g]
  have hout (x : TbeOp3157.Space) : ∀ᶠ n in atTop, x ∉ O n := by
    have hall : ∀ᶠ n in atTop, ∀ z ∈ {z : D | x ∈ U z}, z.val ∈ P n := by
      apply (hfin x).eventually_all.mpr
      intro z _
      obtain ⟨i, hi⟩ := mem_iUnion.mp z.property
      exact (eventually_ge_atTop i).mono fun n hn ↦ hmono hn hi
    filter_upwards [hall] with n hn
    intro hx
    obtain ⟨z, hz, hzU⟩ := mem_iUnion₂.mp hx
    exact hz.2 (hn z hzU)
  have ht : Tendsto g atTop (𝓝 zeroMap) := by
    apply tendsto_subtype_rng.mpr
    apply tendsto_pi_nhds.mpr
    intro x
    apply tendsto_subtype_rng.mpr
    have hδ : Tendsto bound atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
    apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hδ
    · exact Eventually.of_forall fun n ↦ ((g n).val x).property.1
    · filter_upwards [hout x] with n hn
      simp only [piecewise, hn, ↓reduceIte, clip, inf_le_right, g]
  obtain ⟨n, hn⟩ := habsorb _ ht.isCompact_insert_range
  exact hesc n (hn (mem_insert_of_mem _ (mem_range_self n)))

/-- The crowded countably compact Tychonoff space `TbeOp3157.Space` refutes Tkachuk's
Problem 86 concerning the Banakh property of `C_p(X, [0, 1])`. -/
theorem disproved : ¬ TkachukCrowdedCountablyCompactCpIBanakh := by
  intro h
  exact not_banakh (h TbeOp3157.Space inferInstance inferInstance crowded inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp3158

end
end _Consolidated_018

-- Source: TbeOp0828.lean
section _Consolidated_019

/-!
# TBE-OP-0828: punctured compact sequential spaces are not cellular-compact

Problem TBE-OP-0828 (V. V. Tkachuk, *`C_p`-theory in 2022*, Questions and Answers in General
Topology 41 (2023), Problem 53, p. 111) is stated in the catalogue as follows: in ZFC, if `X` is
a compact Hausdorff sequential space and `p ∈ X` is not isolated, must `X \ {p}` fail to be
cellular-compact? The answer is yes, in ZFC: sequential spaces are countably tight
(`CompactHausdorff.sequential_countablyTight`), so this is a special case of TBE-OP-0826, which
follows from Corollary 3.3 of H. Barriga-Acosta and A. Dow, *Discrete selectivity and disjoint
local `π`-bases* (preprint dated July 22, 2025; read in full) and one half of Theorem 5.53(f) of
the survey; see `TopologyByExample.OpenProblems.Solutions.TbeOp0826`. Not claimed as new; not
checked by a human.

## Main results

* `TopologyByExample.OpenProblems.Solutions.TbeOp0828.proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0828

/-- **Barriga-Acosta–Dow and Tkachuk–Wilson.** For a compact Hausdorff sequential space `X` and a
non-isolated point `p`, `X \ {p}` is not cellular-compact (in ZFC). -/
theorem proved : QagtPartQ3.TkachukCompactSequentialPuncturedCellularCompactZfc := by
  intro X _ p hc ht _ hp
  exact TbeOp0826.proved X p hc ht CompactHausdorff.sequential_countablyTight hp

end TopologyByExample.OpenProblems.Solutions.TbeOp0828

end
end _Consolidated_019

-- Source: TbeOp0221/ExtSober.lean
section _Consolidated_020

/-!
# Sobriety of the extensions of `B`, reduced to sets of tops

`Ext σ` is a dcpo. A Scott-closed irreducible subset `A` of `Ext σ` that is not principal is
determined by the set `Z` of tops of `B` it contains: `A` lies below `Z`, `Z` is closed under
approximation, each top of `Z` is approximable from the others, `Z` is irreducible with respect
to covers by approximation-closed sets meeting no chain of `σ` infinitely often (`CatcherFree`),
and `Z` itself is catcher-free. Hence `Ext σ` is sober as soon as no such `Z` is catcher-free.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0221

open Set BElt TopologyByExample.OpenProblems.QagtPartQ3

variable {I : Type} {σ : I → ℕ → ℕ × ℕ}

/-- Tops of `B` are comparable only when equal. -/
theorem tp_le_tp_iff {t y : ℕ × ℕ} : tp t ≤ tp y ↔ t = y := by
  constructor
  · intro h
    obtain ⟨h1, h2⟩ := top_le_top.mp h
    exact Prod.ext h1 h2
  · rintro rfl; exact le_rfl

/-- No chain of `σ` meets `Y` infinitely often. -/
def CatcherFree (σ : I → ℕ → ℕ × ℕ) (Y : Set (ℕ × ℕ)) : Prop :=
  ¬ ∃ i, ∀ N, ∃ n, N ≤ n ∧ σ i n ∈ Y

/-- Subsets of catcher-free sets are catcher-free. -/
theorem CatcherFree.mono {Y Y' : Set (ℕ × ℕ)} (h : CatcherFree σ Y') (hY : Y ⊆ Y') :
    CatcherFree σ Y := fun ⟨i, hi⟩ ↦ h ⟨i, fun N ↦ by
      obtain ⟨n, hn, hy⟩ := hi N
      exact ⟨n, hn, hY hy⟩⟩

/-- Adding finitely many tops to a catcher-free set keeps it catcher-free. -/
theorem CatcherFree.union_finite (hσ : ∀ i, Function.Injective (σ i)) {Y F : Set (ℕ × ℕ)}
    (h : CatcherFree σ Y) (hF : F.Finite) : CatcherFree σ (Y ∪ F) := by
  rintro ⟨i, hi⟩
  apply h
  refine ⟨i, fun N ↦ ?_⟩
  have hfin : {n | σ i n ∈ F}.Finite := hF.preimage (hσ i).injOn
  obtain ⟨K, hK⟩ := hfin.bddAbove
  obtain ⟨n, hn, hy⟩ := hi (max N (K + 1))
  refine ⟨n, le_of_max_le_left hn, ?_⟩
  rcases hy with hy | hy
  · exact hy
  · have := hK hy
    have := le_of_max_le_right hn
    omega

/-- The combinatorial conditions on the tops of a non-principal irreducible closed set. -/
def IrrZ (σ : I → ℕ → ℕ × ℕ) (Z : Set (ℕ × ℕ)) : Prop :=
  Z.Nonempty ∧ ApproxClosed Z ∧ (∀ t ∈ Z, Approx (Z \ {t}) t) ∧
    ∀ Z₁ Z₂, ApproxClosed Z₁ → ApproxClosed Z₂ → CatcherFree σ Z₁ → CatcherFree σ Z₂ →
      Z ⊆ Z₁ ∪ Z₂ → Z ⊆ Z₁ ∨ Z ⊆ Z₂

namespace Ext

/-- Every nonempty directed subset of `Ext σ` has a least upper bound. -/
theorem exists_isLUB (hσ : ∀ i, Function.Injective (σ i)) {D : Set (Ext σ)} (hne : D.Nonempty)
    (hD : DirectedOn (· ≤ ·) D) : ∃ s, IsLUB D s := by
  by_cases hg : ∃ g ∈ D, ∀ d ∈ D, d ≤ g
  · obtain ⟨g, hg, hgmax⟩ := hg
    exact ⟨g, hgmax, fun u hu ↦ hu hg⟩
  push Not at hg
  have hng : ∀ g ∈ D, ∃ d ∈ D, ¬ d ≤ g := hg
  rcases classify hD hne hng with ⟨i, -, hunb⟩ | ⟨D', rfl, hne', hD', hng'⟩
  · exact ⟨top, fun d _ ↦ le_top d, fun u hu ↦ (eq_top_of_upperBounds_chain hσ hunb hu).ge⟩
  · obtain ⟨m, n, -, hle, hub⟩ := exists_top_of_noGreatest hD' hne' hng'
    exact ⟨base (BElt.top m n), isLUB_base hne' ⟨hle, fun u hu ↦ (hub u hu).ge⟩⟩

/-- `Ext σ` is a dcpo. -/
theorem isDcpo (hσ : ∀ i, Function.Injective (σ i)) : IsDcpo (Ext σ) := by
  intro D hne hD
  obtain ⟨s, hs⟩ := exists_isLUB hσ hne (fun a ha b hb ↦ hD a ha b hb)
  exact ⟨s, fun a ha ↦ hs.1 ha, fun u hu ↦ hs.2 hu⟩

/-- The lower set of `Ext σ` generated by a set of tops. -/
def gen (σ : I → ℕ → ℕ × ℕ) (Y : Set (ℕ × ℕ)) : Set (Ext σ) := {x | ∃ t ∈ Y, x ≤ base (tp t)}

/-- A top of `B` lies below a set of tops exactly when it belongs to it. -/
theorem base_tp_mem_gen {Y : Set (ℕ × ℕ)} {t : ℕ × ℕ} :
    (base (tp t) : Ext σ) ∈ gen σ Y ↔ t ∈ Y := by
  constructor
  · rintro ⟨y, hy, h⟩
    rwa [tp_le_tp_iff.mp (base_le_base.mp h)]
  · intro ht; exact ⟨t, ht, le_rfl⟩

/-- The lower set generated by an approximation-closed catcher-free set of tops is
Scott-closed. -/
theorem scottClosed_gen (hσ : ∀ i, Function.Injective (σ i)) {Y : Set (ℕ × ℕ)}
    (hY : ApproxClosed Y) (hc : CatcherFree σ Y) : ScottClosed (gen σ Y) := by
  refine ⟨fun x y hxy ⟨t, ht, hx⟩ ↦ ⟨t, ht, hxy.trans hx⟩, ?_⟩
  intro d hd hne hdir a ha
  by_cases had : a ∈ d
  · exact hd had
  rcases lub_cases hσ hdir hne ha had with ⟨-, i, hall, hunb⟩ | ⟨D', t, rfl, hne', -, rfl, hlub,
    hnot⟩
  · exfalso
    apply hc
    refine ⟨i, fun N ↦ ?_⟩
    obtain ⟨n, hn, hnd⟩ := hunb N
    obtain ⟨y, hy, hle⟩ := hd hnd
    obtain ⟨n', hn', he⟩ := chain_le_base.mp hle
    rw [tp_le_tp_iff.mp he.le] at hy
    exact ⟨n', hn.trans hn', hy⟩
  · by_cases ht : t ∈ Y
    · exact base_tp_mem_gen.mpr ht
    · refine base_tp_mem_gen.mpr (hY t ⟨D', hne', ?_, hlub, hnot, fun x hx ↦ ?_⟩)
      · intro x hx y hy
        obtain ⟨_, ⟨e, he, rfl⟩, h1, h2⟩ := hdir _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
        exact ⟨e, he, h1, h2⟩
      · obtain ⟨y, hy, hle⟩ := hd ⟨x, hx, rfl⟩
        exact ⟨y, hy, fun h ↦ ht (h ▸ hy), hle⟩

/-- A Scott-closed set with a greatest element is principal. -/
theorem eq_Iic_of_greatest {A : Set (Ext σ)} (hA : ScottClosed A) {g : Ext σ} (hg : g ∈ A)
    (hmax : ∀ y ∈ A, y ≤ g) : A = Iic g :=
  Subset.antisymm hmax fun _ hy ↦ hA.1 hy hg

/-- A Scott-closed irreducible set containing no top is principal. -/
theorem principal_of_noTopType (hσ : ∀ i, Function.Injective (σ i)) {A : Set (Ext σ)}
    (hA : ScottClosed A) (hirr : OrdIrred A) (hnt : ∀ z ∈ A, ¬ IsTopType z) :
    ∃ g, A = Iic g := by
  have hsub : ∀ G ⊆ A, IsLowerSet G → ScottClosed G := by
    intro G hGA hG
    refine ⟨hG, fun d hd hne hdir a ha ↦ ?_⟩
    by_contra haG
    have had : a ∉ d := fun h ↦ haG (hd h)
    exact hnt a (hA.2 (hd.trans hGA) hne hdir ha) (lub_isTopType hσ hdir hne ha had)
  have hdirA : DirectedOn (· ≤ ·) A := by
    intro x hx y hy
    have h1 : IsLowerSet {z | z ∈ A ∧ ¬ x ≤ z} := fun z z' hzz' ⟨hz, hxz⟩ ↦
      ⟨hA.1 hzz' hz, fun h ↦ hxz (h.trans hzz')⟩
    have h2 : IsLowerSet {z | z ∈ A ∧ ∃ w ∈ A, x ≤ w ∧ z ≤ w} := fun z z' hzz' ⟨hz, w, hw, h⟩ ↦
      ⟨hA.1 hzz' hz, w, hw, h.1, hzz'.trans h.2⟩
    rcases hirr.2 _ _ (hsub {z | z ∈ A ∧ ¬ x ≤ z} (fun z hz ↦ hz.1) h1)
      (hsub {z | z ∈ A ∧ ∃ w ∈ A, x ≤ w ∧ z ≤ w} (fun z hz ↦ hz.1) h2)
      (fun z hz ↦ by
        by_cases hxz : x ≤ z
        · exact Or.inr ⟨hz, z, hz, hxz, le_rfl⟩
        · exact Or.inl ⟨hz, hxz⟩) with h | h
    · exact absurd le_rfl (h hx).2
    · obtain ⟨-, w, hw, h1, h2⟩ := h hy
      exact ⟨w, hw, h1, h2⟩
  obtain ⟨s, hs⟩ := exists_isLUB hσ hirr.1 hdirA
  have hsA : s ∈ A := hA.2 subset_rfl hirr.1 hdirA hs
  exact ⟨s, eq_Iic_of_greatest hA hsA fun y hy ↦ hs.1 hy⟩

/-- If a Scott-closed irreducible set meets a down-closed set `C` without tops in an element
`x` all of whose upper bounds in `A` lie in `C`, and no directed subset of `C` has its least
upper bound in `A` outside it, then `A ⊆ C`. -/
theorem subset_component (hσ : ∀ i, Function.Injective (σ i)) {A C : Set (Ext σ)}
    (hA : ScottClosed A) (hirr : OrdIrred A) {x : Ext σ} (hxA : x ∈ A)
    (hC1 : ∀ y z, y ≤ z → z ∈ C → y ∈ C) (hC3 : ∀ z ∈ C, ¬ IsTopType z)
    (hup : ∀ z ∈ A, x ≤ z → z ∈ C)
    (hC4 : ∀ d ⊆ C, d.Nonempty → DirectedOn (· ≤ ·) d → ∀ a, IsLUB d a → a ∉ d → a ∉ A) :
    A ⊆ C := by
  have hF1 : ScottClosed {y | y ∈ A ∧ y ∈ C} := by
    refine ⟨fun y y' hyy' ⟨hy, hyC⟩ ↦ ⟨hA.1 hyy' hy, hC1 _ _ hyy' hyC⟩, ?_⟩
    intro d hd hne hdir a ha
    by_contra haF
    have had : a ∉ d := fun h ↦ haF (hd h)
    exact hC4 d (fun z hz ↦ (hd hz).2) hne hdir a ha had
      (hA.2 (fun z hz ↦ (hd hz).1) hne hdir ha)
  have hF2 : ScottClosed {y | ∃ z ∈ A, z ∉ C ∧ y ≤ z} := by
    refine ⟨fun y y' hyy' ⟨z, hz, hzC, hyz⟩ ↦ ⟨z, hz, hzC, hyy'.trans hyz⟩, ?_⟩
    intro d hd hne hdir a ha
    have hdA : d ⊆ A := fun z hz ↦ by
      obtain ⟨w, hw, -, hzw⟩ := hd hz
      exact hA.1 hzw hw
    have haA := hA.2 hdA hne hdir ha
    by_cases haC : a ∈ C
    · by_cases had : a ∈ d
      · exact hd had
      · exact absurd (lub_isTopType hσ hdir hne ha had) (hC3 a haC)
    · exact ⟨a, haA, haC, le_rfl⟩
  rcases hirr.2 _ _ hF1 hF2 (fun y hy ↦ by
    by_cases hyC : y ∈ C
    · exact Or.inl ⟨hy, hyC⟩
    · exact Or.inr ⟨y, hy, hyC, le_rfl⟩) with h | h
  · exact fun y hy ↦ (h hy).2
  · obtain ⟨z, hz, hzC, hxz⟩ := h hxA
    exact absurd (hup z hz hxz) hzC

end Ext

end TopologyByExample.OpenProblems.Solutions.TbeOp0221

end
end _Consolidated_020

-- Source: CSigma/Factors.lean
section _Consolidated_021

/-!
# The two factors `K` and `(0, 1]`

This file sets up the two `C_σ`-determined dcpos of Chen and He's product counterexample
(*Cσ-unique dcpos: intrinsic characterizations and counterexamples*, arXiv:2609.40191, preprint,
§5.1 and §5.2).

* `KDcpo` is the dcpo `K` of finite-support profiles `ℕ → ℕ∞` (a profile has finitely many
  coordinates different from `⊤`), ordered coordinatewise. Every nonempty subset has the
  coordinatewise supremum (Chen–He, Proposition 5.1), so `K` is a dcpo with a greatest element,
  and principal filters contain no infinite antichain (by Dickson's lemma on the finitely many
  non-`⊤` coordinates). Chen–He index the coordinates by positive integers and take the values in
  the positive integers with `∞` adjoined; we use `ℕ` and `ℕ∞`, an isomorphic choice.
* `UnitIoc` is the chain `(0, 1]` of real numbers.

Both are `C_σ`-determined (`KDcpo.isCSigmaDetermined`, Chen–He Theorem 5.4;
`UnitIoc.isCSigmaDetermined`), by the criterion `isCSigmaDetermined_of_lowerClosure`. Chen–He
deduce the second from the continuity of `(0, 1]` and a result of Zhao and Xu (not read); we use
the criterion instead, which applies because in a chain every nonempty set has a supremum.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.CSigma

open TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.TbeOp0221

/-! ### The dcpo `K` -/

/-- Chen–He's dcpo `K`: profiles `ℕ → ℕ∞` with finitely many coordinates different from `⊤`,
ordered coordinatewise. -/
noncomputable def KDcpo : Type := {f : ℕ → ℕ∞ // {i | f i ≠ ⊤}.Finite}

namespace KDcpo

noncomputable instance : PartialOrder KDcpo := Subtype.partialOrder _

/-- The support of a profile: the coordinates whose value is finite. -/
def supp (f : KDcpo) : Set ℕ := {i | f.val i ≠ ⊤}

theorem supp_finite (f : KDcpo) : f.supp.Finite := f.property

theorem le_def {f g : KDcpo} : f ≤ g ↔ ∀ i, f.val i ≤ g.val i := Iff.rfl

theorem ext {f g : KDcpo} (h : ∀ i, f.val i = g.val i) : f = g := Subtype.ext (funext h)

/-- Supports decrease along the order. -/
theorem supp_anti {f g : KDcpo} (h : f ≤ g) : g.supp ⊆ f.supp := fun i hi hf ↦
  hi (top_unique ((le_of_eq hf.symm).trans (le_def.1 h i)))

/-- The greatest profile, constantly `⊤`. -/
noncomputable def top : KDcpo := ⟨fun _ ↦ ⊤, by simp⟩

theorem le_top' (f : KDcpo) : f ≤ top := le_def.2 fun _ ↦ le_top

/-- The coordinatewise supremum of a nonempty set of profiles. -/
noncomputable def sup (A : Set KDcpo) (hA : A.Nonempty) : KDcpo :=
  ⟨fun i ↦ ⨆ f ∈ A, f.val i, by
    obtain ⟨f0, hf0⟩ := hA
    refine f0.property.subset fun i hi hf ↦ hi (top_unique ?_)
    exact (le_of_eq hf.symm).trans
      (le_iSup₂ (f := fun (f : KDcpo) (_ : f ∈ A) ↦ f.val i) f0 hf0)⟩

/-- **Chen–He, Proposition 5.1.** The coordinatewise supremum is the least upper bound. -/
theorem isLUB_sup (A : Set KDcpo) (hA : A.Nonempty) : IsLUB A (sup A hA) :=
  ⟨fun f hf ↦ le_def.2 fun i ↦ le_iSup₂ (f := fun (f : KDcpo) (_ : f ∈ A) ↦ f.val i) f hf,
    fun _ hg ↦ le_def.2 fun i ↦ iSup₂_le fun _ hf ↦ le_def.1 (hg hf) i⟩

/-- Least upper bounds in `K` of nonempty sets are coordinatewise. -/
theorem val_of_isLUB {A : Set KDcpo} (hA : A.Nonempty) {x : KDcpo} (h : IsLUB A x) (i : ℕ) :
    x.val i = ⨆ f ∈ A, f.val i := by
  rw [h.unique (isLUB_sup A hA)]
  rfl

/-- A coordinate is outside the support iff its value is `⊤`. -/
theorem not_mem_supp {f : KDcpo} {i : ℕ} : i ∉ f.supp ↔ f.val i = ⊤ := not_not

/-- `K` is a dcpo. -/
theorem isDcpo : IsDcpo KDcpo := fun A hA _ ↦
  ⟨sup A hA, (isLUB_sup A hA).1, fun _ hu ↦ (isLUB_sup A hA).2 hu⟩

/-- Restriction of a profile to the support of `f`. -/
def restr (f : KDcpo) (g : KDcpo) : f.supp → ℕ∞ := fun i ↦ g.val i.val

/-- **Chen–He, Proposition 5.1.** No principal filter of `K` contains an infinite antichain. -/
theorem finite_of_isAntichain (f : KDcpo) (M : Set KDcpo) (hM : M ⊆ Ici f)
    (hA : IsAntichain (· ≤ ·) M) : M.Finite := by
  have : Finite f.supp := f.supp_finite.to_subtype
  -- on `Ici f`, the order is the order of the restrictions to the support of `f`
  have hle : ∀ g ∈ M, ∀ h ∈ M, restr f g ≤ restr f h → g ≤ h := by
    intro g hg h hh hgh
    refine le_def.2 fun i ↦ ?_
    by_cases hi : i ∈ f.supp
    · exact hgh ⟨i, hi⟩
    · have : h.val i = ⊤ := top_unique (by
        have := le_def.1 (hM hh) i
        rwa [not_mem_supp.1 hi] at this)
      rw [this]; exact le_top
  have hinj : InjOn (restr f) M := fun g hg h hh hgh ↦
    le_antisymm (hle g hg h hh hgh.le) (hle h hh g hg hgh.ge)
  have hA' : IsAntichain (· ≤ ·) (restr f '' M) := by
    rintro _ ⟨g, hg, rfl⟩ _ ⟨h, hh, rfl⟩ hne hgh
    exact hA hg hh (fun heq ↦ hne (heq ▸ rfl)) (hle g hg h hh hgh)
  exact (Set.finite_image_iff hinj).1 (WellQuasiOrderedLE.finite_of_isAntichain hA')

/-- `K` is lower-closure stable (Chen–He, Lemma 5.2). -/
theorem lowerClosureStable : LowerClosureStable KDcpo :=
  lowerClosureStable_of_antichain isDcpo finite_of_isAntichain

/-- **Chen–He, Theorem 5.4.** `K` is `C_σ`-determined. -/
theorem isCSigmaDetermined : IsCSigmaDetermined KDcpo :=
  isCSigmaDetermined_of_lowerClosure isDcpo lowerClosureStable

/-- `K` is countable. -/
instance : Countable KDcpo := by
  classical
  let φ : KDcpo → Σ s : Finset ℕ, (s → ℕ∞) := fun f ↦
    ⟨f.supp_finite.toFinset, fun i ↦ f.val i.val⟩
  let ψ : (Σ s : Finset ℕ, (s → ℕ∞)) → ℕ → ℕ∞ := fun p i ↦
    if hi : i ∈ p.1 then p.2 ⟨i, hi⟩ else ⊤
  have hψφ : ∀ f, ψ (φ f) = f.val := fun f ↦ funext fun i ↦ by
    by_cases hi : i ∈ f.supp
    · have hi' : i ∈ f.supp_finite.toFinset := by simpa only [Finite.mem_toFinset] using hi
      simp only [ne_eq, hi', ↓reduceDIte, ψ, φ]
    · have hi' : i ∉ f.supp_finite.toFinset := by simpa only [Finite.mem_toFinset] using hi
      simp only [ψ, φ, hi', dite_false]
      exact (not_mem_supp.1 hi).symm
  refine Function.Injective.countable (f := φ) fun f g hfg ↦ Subtype.ext ?_
  rw [← hψφ f, ← hψφ g, hfg]

end KDcpo

/-! ### The chain `(0, 1]` -/

/-- The chain `(0, 1]` of real numbers. -/
abbrev UnitIoc : Type := Ioc (0 : ℝ) 1

namespace UnitIoc

/-- Least upper bounds in `(0, 1]` are least upper bounds in `ℝ`. -/
theorem isLUB_val {A : Set UnitIoc} {x : UnitIoc} (hA : A.Nonempty) (h : IsLUB A x) :
    IsLUB (Subtype.val '' A) x.val := by
  have hbdd : BddAbove (Subtype.val '' A) := ⟨1, by rintro _ ⟨a, -, rfl⟩; exact a.property.2⟩
  have hne : (Subtype.val '' A).Nonempty := hA.image _
  have hs := isLUB_csSup hne hbdd
  obtain ⟨a, ha⟩ := hA
  have hpos : 0 < sSup (Subtype.val '' A) := lt_of_lt_of_le a.property.1 (hs.1 ⟨a, ha, rfl⟩)
  have hle1 : sSup (Subtype.val '' A) ≤ 1 := hs.2 (by rintro _ ⟨b, -, rfl⟩; exact b.property.2)
  let s : UnitIoc := ⟨_, hpos, hle1⟩
  have hs' : IsLUB A s := ⟨fun b hb ↦ hs.1 ⟨b, hb, rfl⟩, fun u hu ↦ hs.2 (by
    rintro _ ⟨b, hb, rfl⟩; exact hu hb)⟩
  rw [h.unique hs']
  exact hs

/-- Every nonempty subset of `(0, 1]` has a least upper bound. -/
theorem exists_isLUB {A : Set UnitIoc} (hA : A.Nonempty) : ∃ x, IsLUB A x := by
  have hbdd : BddAbove (Subtype.val '' A) := ⟨1, by rintro _ ⟨a, -, rfl⟩; exact a.property.2⟩
  have hs := isLUB_csSup (hA.image Subtype.val) hbdd
  obtain ⟨a, ha⟩ := hA
  have hpos : 0 < sSup (Subtype.val '' A) := lt_of_lt_of_le a.property.1 (hs.1 ⟨a, ha, rfl⟩)
  have hle1 : sSup (Subtype.val '' A) ≤ 1 := hs.2 (by rintro _ ⟨b, -, rfl⟩; exact b.property.2)
  exact ⟨⟨_, hpos, hle1⟩, fun b hb ↦ hs.1 ⟨b, hb, rfl⟩, fun u hu ↦ hs.2 (by
    rintro _ ⟨b, hb, rfl⟩; exact hu hb)⟩

/-- `(0, 1]` is a dcpo. -/
theorem isDcpo : IsDcpo UnitIoc := fun A hA _ ↦ by
  obtain ⟨x, hx⟩ := exists_isLUB hA
  exact ⟨x, hx.1, fun _ hu ↦ hx.2 hu⟩

/-- `(0, 1]` is lower-closure stable: a nonempty subset closed under directed suprema contains its
supremum. -/
theorem lowerClosureStable : LowerClosureStable UnitIoc := by
  intro T hT d hd hne hdir a ha
  have hTne : T.Nonempty := by
    obtain ⟨x, hx⟩ := hne
    obtain ⟨t, ht, -⟩ := hd hx
    exact ⟨t, ht⟩
  obtain ⟨s, hs⟩ := exists_isLUB hTne
  have hsT : s ∈ T := hT subset_rfl hTne (IsChain.directedOn (isChain_of_trichotomous T)) hs
  refine ⟨s, hsT, ha.2 fun x hx ↦ ?_⟩
  obtain ⟨t, ht, hxt⟩ := hd hx
  exact hxt.trans (hs.1 ht)

/-- `(0, 1]` is `C_σ`-determined. -/
theorem isCSigmaDetermined : IsCSigmaDetermined UnitIoc :=
  isCSigmaDetermined_of_lowerClosure isDcpo lowerClosureStable

end UnitIoc

end TopologyByExample.OpenProblems.Solutions.CSigma

end
end _Consolidated_021

-- Source: CSigma/FrameRows.lean
section _Consolidated_022

/-!
# Markers, private rows and the retained profiles

This file sets up the retained sub-dcpo of Chen and He (*Cσ-unique dcpos: intrinsic
characterizations and counterexamples*, arXiv:2609.40191, preprint, Section 6.3) over a
*coordinate system*: a countable complete lattice `A` with sequences `t e : ℕ → A` such that `t`
is monotone with `⨆ n, x ⊓ t n = x` for every `x`, every element below some `t n` is compact,
`t n ≤ e n ≠ ⊤`, and the `e n` are pairwise incomparable (Chen–He's Lemma 6.2 for the lattice
`Down(R)`; there the coordinate lattice is a frame, and of the frame law only the identity
`⨆ n, x ⊓ t n = x` is used here).

A *marker* profile has some coordinate equal to some `e i`. For a key `k = (q, H)` the *row*
`row k n` agrees with `q` off `H ∪ {priv k}`, equals `q ⊓ t n` on `H` and `t n` at the private
coordinate `priv k`. The retained profiles `Ret` are generated inductively from the markers by
adding all rows of retained endpoints `q`. Chen–He build the same set in stages and key rows by
triples `(a, H, q)` with `q ≤ a`, defining the row as the meet `q ∧ u_(a,H),n ∧ z`; when `q ≤ a`
this is our `row (q, H) n`, so we drop `a` from the key. `cert` assigns to each retained profile a
marker or row certificate.

The arXiv version of Chen–He (v1) was read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.CSigma

open Profile

/-- A coordinate system for the profile construction. -/
structure CoordSystem (A : Type) [CompleteLattice A] where
  /-- The compact approximants of `⊤`. -/
  t : ℕ → A
  /-- The marker values. -/
  e : ℕ → A
  t_mono : Monotone t
  iSup_inf_t : ∀ x, ⨆ n, x ⊓ t n = x
  compact : ∀ n x, x ≤ t n → IsCompactElement x
  t_le_e : ∀ n, t n ≤ e n
  e_ne_top : ∀ n, e n ≠ ⊤
  e_anti : ∀ n m, e n ≤ e m → n = m

variable {A : Type} [CompleteLattice A]

namespace Profile

/-- Change one coordinate of a profile. -/
def update (f : Profile A) (r : ℕ) (v : A) : Profile A :=
  mk (Function.update f.val r v) (insert r (supp f.val)) (f.property.insert r) fun s hs ↦ by
    by_cases h : s = r
    · exact Or.inl h
    · rw [Function.update_of_ne h] at hs
      exact Or.inr hs

theorem update_val (f : Profile A) (r : ℕ) (v : A) (s : ℕ) :
    (f.update r v).val s = Function.update f.val r v s := rfl

/-- The profile with value `v` at `r` and `⊤` elsewhere. -/
def single (r : ℕ) (v : A) : Profile A :=
  mk (fun s ↦ if s = r then v else ⊤) {r} (finite_singleton r) fun s hs ↦ by
    by_contra h
    have h' : s ≠ r := h
    simp only [h', ↓reduceIte, ne_eq, not_true_eq_false] at hs

theorem single_val (r : ℕ) (v : A) (s : ℕ) :
    (single r v).val s = if s = r then v else ⊤ := rfl

end Profile

namespace CoordSystem

variable (C : CoordSystem A)

theorem iSup_t : ⨆ n, C.t n = ⊤ := by
  simpa only [le_top, inf_of_le_right] using C.iSup_inf_t ⊤

theorem t_ne_top (n : ℕ) : C.t n ≠ ⊤ := fun h ↦
  C.e_ne_top n (top_le_iff.1 (h ▸ C.t_le_e n))

variable [Countable A]

/-- The values of the row `row k n`. -/
noncomputable def rowFun (k : Key A) (n : ℕ) : ℕ → A := fun s ↦
  if s = priv k then C.t n else if s ∈ k.2 then k.1.val s ⊓ C.t n else k.1.val s

/-- The private row of the key `k` at level `n`. -/
noncomputable def row (k : Key A) (n : ℕ) : Profile A :=
  Profile.mk (C.rowFun k n) (insert (priv k) (supp k.1.val ∪ ↑k.2))
    ((k.1.property.union k.2.finite_toSet).insert _) fun s hs ↦ by
    unfold rowFun at hs
    by_cases h : s = priv k
    · exact Or.inl h
    by_cases hH : s ∈ k.2
    · exact Or.inr (Or.inr hH)
    · simp only [h, hH] at hs
      exact Or.inr (Or.inl hs)

theorem row_priv (k : Key A) (n : ℕ) : (C.row k n).val (priv k) = C.t n := by
  change C.rowFun k n _ = _
  simp only [rowFun, ↓reduceIte]

theorem row_of_mem (k : Key A) (n : ℕ) {s : ℕ} (hs : s ∈ k.2) :
    (C.row k n).val s = k.1.val s ⊓ C.t n := by
  have : s ≠ priv k := fun h ↦ priv_notMem k (h ▸ hs)
  change C.rowFun k n s = _
  simp only [rowFun, this, ↓reduceIte, hs]

theorem row_of_notMem (k : Key A) (n : ℕ) {s : ℕ} (hs : s ∉ k.2) (hp : s ≠ priv k) :
    (C.row k n).val s = k.1.val s := by
  change C.rowFun k n s = _
  simp only [rowFun, hp, ↓reduceIte, hs]

theorem row_le (k : Key A) (n : ℕ) : C.row k n ≤ k.1 := by
  intro s
  by_cases hp : s = priv k
  · subst hp; rw [val_priv]; exact le_top
  by_cases hs : s ∈ k.2
  · rw [C.row_of_mem k n hs]; exact inf_le_left
  · rw [C.row_of_notMem k n hs hp]

theorem row_mono (k : Key A) : Monotone (C.row k) := by
  intro n m hnm s
  by_cases hp : s = priv k
  · subst hp; rw [row_priv, row_priv]; exact C.t_mono hnm
  by_cases hs : s ∈ k.2
  · rw [C.row_of_mem k n hs, C.row_of_mem k m hs]; exact inf_le_inf_left _ (C.t_mono hnm)
  · rw [C.row_of_notMem k n hs hp, C.row_of_notMem k m hs hp]

/-- The rows of `k` increase to the endpoint `k.1` (Chen–He, Lemma 6.6). -/
theorem iSup_row (k : Key A) (s : ℕ) : ⨆ n, (C.row k n).val s = k.1.val s := by
  by_cases hp : s = priv k
  · subst hp; simp only [row_priv, val_priv, C.iSup_t]
  by_cases hs : s ∈ k.2
  · simp only [C.row_of_mem k _ hs, C.iSup_inf_t]
  · simp only [C.row_of_notMem k _ hs hp, iSup_const]

/-- The retained profiles: markers, and rows of retained endpoints. -/
inductive Ret : Profile A → Prop
  | marker {f : Profile A} (s i : ℕ) (h : f.val s = C.e i) : Ret f
  | row (k : Key A) (hk : Ret k.1) (n : ℕ) : Ret (C.row k n)

/-- The retained set: `⊥` and the retained profiles. -/
def retained : Set (WithBot (Profile A)) := {x | ∀ f : Profile A, x = ↑f → C.Ret f}

theorem bot_mem_retained : (⊥ : WithBot (Profile A)) ∈ C.retained := fun _ h ↦
  absurd h.symm WithBot.coe_ne_bot

theorem coe_mem_retained {f : Profile A} : (f : WithBot (Profile A)) ∈ C.retained ↔ C.Ret f :=
  ⟨fun h ↦ h f rfl, fun h _ hg ↦ WithBot.coe_inj.1 hg ▸ h⟩

/-- A retained profile is not the top profile. -/
theorem Ret.exists_ne_top {f : Profile A} (hf : C.Ret f) : ∃ s, f.val s ≠ ⊤ := by
  cases hf with
  | marker s i h => exact ⟨s, h ▸ C.e_ne_top i⟩
  | row k _ n => exact ⟨priv k, by rw [row_priv]; exact C.t_ne_top n⟩

/-- The certificate of a point: `(true, s)` for a marker at `s`, `(false, priv k)` for a row
of the key `k`. -/
noncomputable def cert (x : WithBot (Profile A)) : Bool × ℕ := by
  classical exact
  if h : ∃ s, ∃ f : Profile A, x = ↑f ∧ ∃ i, f.val s = C.e i then (true, Classical.choose h)
  else if h' : ∃ k : Key A, ∃ n, x = ↑(C.row k n) ∧ C.Ret k.1 then
    (false, priv (Classical.choose h'))
  else (false, 0)

/-- Certificates of retained profiles lie in the support and certify what they say. -/
theorem cert_spec {f : Profile A} (hf : C.Ret f) :
    (C.cert f).2 ∈ supp f.val ∧ ((C.cert f).1 = true → ∃ i, f.val (C.cert f).2 = C.e i) ∧
      ((C.cert f).1 = false → ∃ k n, priv k = (C.cert f).2 ∧ f = C.row k n ∧ C.Ret k.1) := by
  classical
  unfold cert
  split_ifs with h h'
  · obtain ⟨g, hg, i, hi⟩ := Classical.choose_spec h
    obtain rfl := WithBot.coe_inj.1 hg
    exact ⟨fun h0 ↦ C.e_ne_top i (hi ▸ h0), fun _ ↦ ⟨i, hi⟩, fun h ↦ by simp only at h⟩
  · obtain ⟨n, hn, hk⟩ := Classical.choose_spec h'
    have hn' := WithBot.coe_inj.1 hn
    refine ⟨?_, fun h ↦ by simp only at h, fun _ ↦ ⟨_, n, rfl, hn', hk⟩⟩
    have hv := C.row_priv (Classical.choose h') n
    rw [← hn'] at hv
    change f.val (priv _) ≠ ⊤
    rw [hv]
    exact C.t_ne_top n
  · exfalso
    cases hf with
    | marker s i hs => exact h ⟨s, _, rfl, i, hs⟩
    | row k hk n => exact h' ⟨k, n, rfl, hk⟩

end CoordSystem

end TopologyByExample.OpenProblems.Solutions.CSigma

end
end _Consolidated_022

-- Source: CSigma/FrameMeet.lean
section _Consolidated_023

/-!
# The profile lattice is meet-continuous and Scott sober

For a frame `A`, the complete lattice `WithBot (Profile A)` of finite-support profiles with a new
bottom (Chen–He, *Cσ-unique dcpos: intrinsic characterizations and counterexamples*,
arXiv:2609.40191, preprint, Section 6.2) satisfies the frame law `x ⊓ sSup D = ⨆ d ∈ D, x ⊓ d`
for every set `D` (part of their Theorem 6.3, stated there for the coordinate frame `Down(R)`;
the argument works over any frame `A`), so in particular it is meet-continuous. We prove the
inequality `≤`, the other one holding in every complete lattice; as in Chen–He's proof, the
case of `x = ⊥` or of a set `D` without profiles is immediate, and otherwise the meet of two
profiles is their coordinatewise meet and the join of the profiles in `D` is coordinatewise, so
the law follows from the frame law of `A` coordinate by coordinate. When `A` is countable, the
lattice is countable, so by Xu–Ji's theorem (`isSoberSpace_of_countable`; X. Xu, W. Ji,
*Every countable meet-continuous lattice is Scott sober*, arXiv:2609.19612, preprint,
Theorem 1.1) its Scott space is sober; this is how Chen–He obtain sobriety in the proof of their
Theorem 6.11.

The arXiv versions (v1) of Chen–He and of Xu–Ji, both unrefereed preprints, were read
directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
  TopologyByExample.OpenProblems.Solutions.ScottSober

namespace TopologyByExample.OpenProblems.Solutions.CSigma

variable {A : Type} [Order.Frame A]

/-- The coordinatewise meet of two profiles. -/
def profileInf (f g : Profile A) : Profile A :=
  Profile.mk (fun s ↦ f.val s ⊓ g.val s) (supp f.val ∪ supp g.val) (f.property.union g.property)
    fun s hs ↦ by
      by_contra h
      simp only [mem_union, mem_supp, not_or, not_not] at h
      exact hs (by rw [h.1, h.2, inf_top_eq])

/-- The coordinates of `profileInf f g`. -/
theorem profileInf_val (f g : Profile A) (s : ℕ) :
    (profileInf f g).val s = f.val s ⊓ g.val s := rfl

/-- **Chen–He, Theorem 6.3 (frame law, one inequality).** Meets distribute over arbitrary joins
in `WithBot (Profile A)`; in particular this lattice is meet-continuous. -/
theorem inf_sSup_le_withBotProfile (x : WithBot (Profile A)) (D : Set (WithBot (Profile A))) :
    x ⊓ sSup D ≤ ⨆ d ∈ D, x ⊓ d := by
  induction x using WithBot.recBotCoe with
  | bot => rw [bot_inf_eq]; exact bot_le
  | coe f =>
    by_cases hD : (profs D).Nonempty
    · obtain ⟨f₀, h₀⟩ := hD
      set h := Profile.sup (profs D) f₀ h₀
      have hLUB : IsLUB D (h : WithBot (Profile A)) := isLUB_coe_sup D f₀ h₀
      rw [← hLUB.unique (isLUB_sSup D)]
      have hlow : ∀ d ∈ profs D, ((profileInf f d : Profile A) : WithBot (Profile A)) ≤
          ⨆ d ∈ D, (f : WithBot (Profile A)) ⊓ d := fun d hd ↦
        le_iSup₂_of_le (f := fun d (_ : d ∈ D) ↦ (f : WithBot (Profile A)) ⊓ d) _ hd
          (le_inf (WithBot.coe_le_coe.2 fun s ↦ inf_le_left)
            (WithBot.coe_le_coe.2 fun s ↦ inf_le_right))
      obtain ⟨v, hv⟩ : ∃ v : Profile A, ⨆ d ∈ D, (f : WithBot (Profile A)) ⊓ d = v := by
        induction hw : ⨆ d ∈ D, (f : WithBot (Profile A)) ⊓ d using WithBot.recBotCoe with
        | bot => exact absurd (hw ▸ hlow f₀ h₀) (WithBot.not_coe_le_bot _)
        | coe v => exact ⟨v, rfl⟩
      rw [hv] at hlow ⊢
      induction hz : (f : WithBot (Profile A)) ⊓ (h : WithBot (Profile A))
        using WithBot.recBotCoe with
      | bot => exact bot_le
      | coe g =>
        have hgf : g ≤ f := WithBot.coe_le_coe.1 (hz ▸ inf_le_left)
        have hgh : g ≤ h := WithBot.coe_le_coe.1 (hz ▸ inf_le_right)
        refine WithBot.coe_le_coe.2 fun s ↦ ?_
        calc g.val s ≤ f.val s ⊓ h.val s := le_inf (hgf s) (hgh s)
          _ = f.val s ⊓ ⨆ d ∈ profs D, d.val s := by rw [eq_iSup_of_isLUB hLUB s]
          _ = ⨆ d ∈ profs D, f.val s ⊓ d.val s := inf_iSup₂_eq _
          _ ≤ v.val s := iSup₂_le fun d hd ↦ WithBot.coe_le_coe.1 (hlow d hd) s
    · rw [← (isLUB_bot_of_profs_eq D (not_nonempty_iff_eq_empty.1 hD)).unique (isLUB_sSup D),
        inf_bot_eq]
      exact bot_le

/-- `WithBot (Profile A)` is meet-continuous. -/
theorem meetContinuous_withBotProfile : MeetContinuous (WithBot (Profile A)) :=
  fun x D _ _ ↦ inf_sSup_le_withBotProfile x D

/-- Profiles over a countable lattice, with a new bottom, form a countable set. -/
instance [Countable A] : Countable (WithBot (Profile A)) :=
  inferInstanceAs (Countable (Option (Profile A)))

/-- **Chen–He, Theorem 6.11 (sobriety).** Over a countable frame, the Scott space of
`WithBot (Profile A)` is sober. -/
theorem isSoberSpace_withBotProfile [Countable A] :
    @IsSoberSpace (WithBot (Profile A)) (scottTop (WithBot (Profile A))) :=
  isSoberSpace_of_countable meetContinuous_withBotProfile

end TopologyByExample.OpenProblems.Solutions.CSigma

end
end _Consolidated_023

-- Source: TbeOp1077.lean
section _Consolidated_024

/-!
# TBE-OP-1077: punctured compact Fréchet–Urysohn spaces are not cellular-compact

Problem TBE-OP-1077 (V. V. Tkachuk, *`C_p`-theory in 2022*, Questions and Answers in General
Topology 41 (2023), Problem 54, p. 111) is stated in the catalogue as follows: in ZFC, if `X` is
a compact Hausdorff Fréchet–Urysohn space and `p ∈ X` is not isolated, must `X \ {p}` fail to be
cellular-compact? The answer is yes, in ZFC: Fréchet–Urysohn spaces are sequential, so this is a
special case of TBE-OP-0828 and TBE-OP-0826. Corollary 3.3 of H. Barriga-Acosta and A. Dow,
*Discrete selectivity and disjoint local `π`-bases* (preprint dated July 22, 2025; read in full)
names the Fréchet–Urysohn case explicitly; see
`TopologyByExample.OpenProblems.Solutions.TbeOp0826`. Not claimed as new; not checked by a human.

## Main results

* `TopologyByExample.OpenProblems.Solutions.TbeOp1077.proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1077

/-- **Barriga-Acosta–Dow and Tkachuk–Wilson.** For a compact Hausdorff Fréchet–Urysohn space `X`
and a non-isolated point `p`, `X \ {p}` is not cellular-compact (in ZFC). -/
theorem proved : QagtPartQ3.TkachukCompactFrechetPuncturedCellularCompactZfc := by
  intro X _ p hc ht _ hp
  exact TbeOp0828.proved X p hc ht inferInstance hp

end TopologyByExample.OpenProblems.Solutions.TbeOp1077

end
end _Consolidated_024

-- Source: TbeOp0221/Reduction.lean
section _Consolidated_025

/-!
# Reduction of the sobriety of `Ext σ` to sets of tops

If no set of tops satisfying `IrrZ σ` is catcher-free, every Scott-closed irreducible subset of
`Ext σ` is principal, so the Scott space of `Ext σ` is sober.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0221

open Set BElt TopologyByExample.OpenProblems.QagtPartQ3

variable {I : Type} {σ : I → ℕ → ℕ × ℕ}

namespace Ext

/-- The elements of one copy, inside `Ext σ`. -/
def copySet (σ : I → ℕ → ℕ × ℕ) (m n a b : ℕ) : Set (Ext σ) :=
  {y | (∃ k, y = base (num m n a b k)) ∨ ∃ w, y = base (word m n a b w)}

/-- A number of a copy is not a top. -/
theorem base_num_ne_tp {m n a b k : ℕ} {t : ℕ × ℕ} : (base (num m n a b k) : Ext σ) ≠ base (tp t) :=
  fun h ↦ by cases base_injective h
/-- A word of a copy is not a top. -/
theorem base_word_ne_tp {m n a b : ℕ} {w : Word} {t : ℕ × ℕ} :
    (base (word m n a b w) : Ext σ) ≠ base (tp t) := fun h ↦ by cases base_injective h

/-- The elements of a copy lie below its top. -/
theorem copySet_le_home {m n a b : ℕ} {y : Ext σ} (hy : y ∈ copySet σ m n a b) :
    y ≤ base (BElt.top m n) := by
  rcases hy with ⟨k, rfl⟩ | ⟨w, rfl⟩
  · exact base_le_base.mpr (Or.inl ⟨rfl, rfl⟩)
  · exact base_le_base.mpr (Or.inl ⟨rfl, rfl⟩)

/-- A copy is a lower set. -/
theorem copySet_down {m n a b : ℕ} {y z : Ext σ} (h : y ≤ z) (hz : z ∈ copySet σ m n a b) :
    y ∈ copySet σ m n a b := by
  rcases hz with ⟨k, rfl⟩ | ⟨w, rfl⟩
  · rcases cases' y with ⟨j, n', rfl⟩ | ⟨b', rfl⟩ | rfl
    · obtain ⟨_, -, he⟩ := chain_le_base.mp h; cases he
    · cases b' with
      | top => exact absurd (base_le_base.mp h) not_top_le_num
      | num m' n' a' b' k' =>
        obtain ⟨rfl, rfl, rfl, rfl, -⟩ := base_le_base.mp h; exact Or.inl ⟨k', rfl⟩
      | word => exact absurd (base_le_base.mp h) not_word_le_num
    · exact absurd h not_top_le_base
  · rcases cases' y with ⟨j, n', rfl⟩ | ⟨b', rfl⟩ | rfl
    · obtain ⟨_, -, he⟩ := chain_le_base.mp h; cases he
    · cases b' with
      | top => exact absurd (base_le_base.mp h) not_top_le_word
      | num => exact absurd (base_le_base.mp h) not_num_le_word
      | word m' n' a' b' w' =>
        obtain ⟨rfl, rfl, rfl, rfl, -⟩ := base_le_base.mp h; exact Or.inr ⟨w', rfl⟩
    · exact absurd h not_top_le_base

/-- A copy contains no top. -/
theorem copySet_not_topType {m n a b : ℕ} {y : Ext σ} (hy : y ∈ copySet σ m n a b) :
    ¬ IsTopType y := by
  rintro (rfl | ⟨t, rfl⟩)
  · rcases hy with ⟨k, h⟩ | ⟨w, h⟩ <;> cases h
  · rcases hy with ⟨k, h⟩ | ⟨w, h⟩
    · exact base_num_ne_tp h.symm
    · exact base_word_ne_tp h.symm

/-- An element above a copy element lies in the copy or is a top. -/
theorem copySet_up {m n a b : ℕ} {y z : Ext σ} (hy : y ∈ copySet σ m n a b) (h : y ≤ z) :
    z ∈ copySet σ m n a b ∨ z = top ∨ ∃ t, z = base (tp t) := by
  rcases cases' z with ⟨j, n', rfl⟩ | ⟨b', rfl⟩ | rfl
  · rcases hy with ⟨k, rfl⟩ | ⟨w, rfl⟩ <;> exact absurd h not_base_le_chain
  · cases b' with
    | top m' n' => exact Or.inr (Or.inr ⟨(m', n'), rfl⟩)
    | num m' n' a' b' k' =>
      rcases hy with ⟨k, rfl⟩ | ⟨w, rfl⟩
      · obtain ⟨rfl, rfl, rfl, rfl, -⟩ := base_le_base.mp h; exact Or.inl (Or.inl ⟨k', rfl⟩)
      · exact absurd (base_le_base.mp h) not_word_le_num
    | word m' n' a' b' w' =>
      rcases hy with ⟨k, rfl⟩ | ⟨w, rfl⟩
      · exact absurd (base_le_base.mp h) not_num_le_word
      · obtain ⟨rfl, rfl, rfl, rfl, -⟩ := base_le_base.mp h; exact Or.inl (Or.inr ⟨w', rfl⟩)
  · exact Or.inr (Or.inl rfl)

/-- If no set of tops satisfying `IrrZ σ` is catcher-free, every Scott-closed irreducible subset
of `Ext σ` is principal. -/
theorem principal_of_irrZ (hσ : ∀ i, Function.Injective (σ i))
    (hcomb : ∀ Z, IrrZ σ Z → ¬ CatcherFree σ Z) (A : Set (Ext σ)) (hA : ScottClosed A)
    (hirr : OrdIrred A) : ∃ g, A = Iic g := by
  by_contra hnp
  push Not at hnp
  have hng : ∀ g ∈ A, ∃ y ∈ A, ¬ y ≤ g := by
    intro g hg
    by_contra h
    push Not at h
    exact hnp g (eq_Iic_of_greatest hA hg h)
  have htop : top ∉ A := fun h ↦ by
    obtain ⟨y, hy, hyn⟩ := hng _ h
    exact hyn (le_top y)
  set Z : Set (ℕ × ℕ) := {t | base (tp t) ∈ A} with hZdef
  have hcf : CatcherFree σ Z := by
    rintro ⟨i, hi⟩
    have hall : ∀ n, (chain i n : Ext σ) ∈ A := fun n ↦ by
      obtain ⟨n', hn', hz⟩ := hi n
      exact hA.1 (chain_le_base.mpr ⟨n', hn', rfl⟩) hz
    have hlub : IsLUB (range (chain i : ℕ → Ext σ)) top :=
      ⟨fun _ _ ↦ le_top _, fun u hu ↦
        (eq_top_of_upperBounds_chain (D := range (chain i : ℕ → Ext σ)) hσ
          (fun N ↦ ⟨N, le_rfl, mem_range_self N⟩) hu).ge⟩
    have hdir : DirectedOn (· ≤ ·) (range (chain i : ℕ → Ext σ)) := by
      rintro _ ⟨p, rfl⟩ _ ⟨q, rfl⟩
      exact ⟨chain i (max p q), ⟨_, rfl⟩, ⟨rfl, le_max_left _ _⟩, ⟨rfl, le_max_right _ _⟩⟩
    exact htop (hA.2 (range_subset_iff.mpr hall) ⟨_, ⟨0, rfl⟩⟩ hdir hlub)
  have hac : ApproxClosed Z := by
    rintro t ⟨D, hne, hD, hlub, -, hw⟩
    change base (tp t) ∈ A
    refine hA.2 (d := base '' D) ?_ (hne.image _) ?_ (isLUB_base hne hlub)
    · rintro _ ⟨d, hd, rfl⟩
      obtain ⟨y, hy, -, hdy⟩ := hw d hd
      exact hA.1 (base_le_base.mpr hdy) hy
    · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
      obtain ⟨e, he, h1, h2⟩ := hD _ hx _ hy
      exact ⟨base e, ⟨e, he, rfl⟩, base_le_base.mpr h1, base_le_base.mpr h2⟩
  have hR0 : ∀ x ∈ A, ∃ t ∈ Z, x ≤ base (tp t) := by
    intro x hxA
    by_contra hx
    push Not at hx
    have finish : ∀ C : Set (Ext σ), A ⊆ C → (∀ z ∈ C, ¬ IsTopType z) → False :=
      fun C hAC hC3 ↦ by
        obtain ⟨g, hg⟩ := principal_of_noTopType hσ hA hirr fun z hz ↦ hC3 z (hAC hz)
        exact hnp g hg
    rcases cases' x with ⟨i, n, rfl⟩ | ⟨b, rfl⟩ | rfl
    · refine finish (range (chain i)) ?_ ?_
      · refine subset_component hσ hA hirr hxA ?_ ?_ ?_ ?_
        · rintro y _ hyz ⟨k, rfl⟩
          rcases cases' y with ⟨j, n', rfl⟩ | ⟨b', rfl⟩ | rfl
          · obtain ⟨rfl, -⟩ := hyz; exact ⟨n', rfl⟩
          · exact absurd hyz not_base_le_chain
          · exact absurd hyz not_top_le_chain
        · rintro _ ⟨k, rfl⟩ (h | ⟨t, h⟩) <;> cases h
        · intro z hz hxz
          rcases cases' z with ⟨j, n', rfl⟩ | ⟨b', rfl⟩ | rfl
          · obtain ⟨rfl, -⟩ := hxz; exact ⟨n', rfl⟩
          · obtain ⟨n', -, rfl⟩ := chain_le_base.mp hxz
            exact absurd hxz (hx _ hz)
          · exact absurd hz htop
        · intro d hd hne hdir a ha had haA
          rcases lub_cases hσ hdir hne ha had with ⟨rfl, -⟩ | ⟨D', t, rfl, ⟨e, he⟩, -⟩
          · exact htop haA
          · obtain ⟨k, hk⟩ := hd ⟨e, he, rfl⟩
            cases hk
      · rintro _ ⟨k, rfl⟩ (h | ⟨t, h⟩) <;> cases h
    · cases b with
      | top m n => exact hx (m, n) hxA le_rfl
      | num m n a b k =>
        refine finish (copySet σ m n a b) ?_ fun z hz ↦ copySet_not_topType hz
        refine subset_component hσ hA hirr hxA (fun y z hyz hz ↦ copySet_down hyz hz)
          (fun z hz ↦ copySet_not_topType hz) ?_ ?_
        · intro z hz hxz
          rcases copySet_up (Or.inl ⟨k, rfl⟩) hxz with h | rfl | ⟨t, rfl⟩
          · exact h
          · exact absurd hz htop
          · exact absurd hxz (hx t hz)
        · intro d hd hne hdir a' ha had haA
          rcases lub_cases hσ hdir hne ha had with ⟨rfl, -⟩ | ⟨D', t, rfl, hne', -, rfl, hlub, -⟩
          · exact htop haA
          · have : tp t ≤ BElt.top m n := hlub.2 fun d' hd' ↦
              base_le_base.mp (copySet_le_home (hd ⟨d', hd', rfl⟩))
            rw [show t = (m, n) from tp_le_tp_iff.mp this] at haA
            exact hx (m, n) haA (base_le_base.mpr (Or.inl ⟨rfl, rfl⟩))
      | word m n a b w =>
        refine finish (copySet σ m n a b) ?_ fun z hz ↦ copySet_not_topType hz
        refine subset_component hσ hA hirr hxA (fun y z hyz hz ↦ copySet_down hyz hz)
          (fun z hz ↦ copySet_not_topType hz) ?_ ?_
        · intro z hz hxz
          rcases copySet_up (Or.inr ⟨w, rfl⟩) hxz with h | rfl | ⟨t, rfl⟩
          · exact h
          · exact absurd hz htop
          · exact absurd hxz (hx t hz)
        · intro d hd hne hdir a' ha had haA
          rcases lub_cases hσ hdir hne ha had with ⟨rfl, -⟩ | ⟨D', t, rfl, hne', -, rfl, hlub, -⟩
          · exact htop haA
          · have : tp t ≤ BElt.top m n := hlub.2 fun d' hd' ↦
              base_le_base.mp (copySet_le_home (hd ⟨d', hd', rfl⟩))
            rw [show t = (m, n) from tp_le_tp_iff.mp this] at haA
            exact hx (m, n) haA (base_le_base.mpr (Or.inl ⟨rfl, rfl⟩))
    · exact htop hxA
  apply hcomb Z _ hcf
  refine ⟨?_, hac, ?_, ?_⟩
  · obtain ⟨x, hx⟩ := hirr.1
    obtain ⟨t, ht, -⟩ := hR0 x hx
    exact ⟨t, ht⟩
  · intro t ht
    by_contra hnot
    have hac' : ApproxClosed (Z \ {t}) := by
      intro t' ht'
      refine ⟨hac t' (ht'.mono sdiff_subset), fun h ↦ ?_⟩
      rw [mem_singleton_iff] at h
      exact hnot (h ▸ ht')
    rcases hirr.2 _ _ (scottClosed_Iic (base (tp t)))
      (scottClosed_gen hσ hac' (hcf.mono sdiff_subset)) (fun x hx ↦ by
        obtain ⟨t', ht', hle⟩ := hR0 x hx
        by_cases htt : t' = t
        · exact Or.inl (htt ▸ hle)
        · exact Or.inr ⟨t', ⟨ht', htt⟩, hle⟩) with h | h
    · exact hnp _ (eq_Iic_of_greatest hA ht h)
    · exact (base_tp_mem_gen.mp (h ht)).2 rfl
  · intro Z₁ Z₂ h₁ h₂ hc₁ hc₂ hcov
    rcases hirr.2 _ _ (scottClosed_gen hσ h₁ hc₁) (scottClosed_gen hσ h₂ hc₂) (fun x hx ↦ by
        obtain ⟨t, ht, hle⟩ := hR0 x hx
        rcases hcov ht with h | h
        · exact Or.inl ⟨t, h, hle⟩
        · exact Or.inr ⟨t, h, hle⟩) with h | h
    · exact Or.inl fun t ht ↦ base_tp_mem_gen.mp (h ht)
    · exact Or.inr fun t ht ↦ base_tp_mem_gen.mp (h ht)

end Ext

end TopologyByExample.OpenProblems.Solutions.TbeOp0221

end
end _Consolidated_025

-- Source: TbeOp0221/Comb.lean
section _Consolidated_026

/-!
# The combinatorics of irreducible sets of tops, and the two sober dcpos

For a set `Z` of tops satisfying `IrrZ σ` and catcher-free for `σ`:

* the levels of `Z` are unbounded (`levels_unbounded`): at a highest level, every top would be
  approximated by one-letter extensions of its word inside its block, and two such extensions
  split `Z`;
* some level of `Z` meets infinitely many blocks (`exists_level_blocks_infinite`): otherwise
  cutting `Z` at a level with infinitely many tops splits it.

The first sober dcpo `P₁` has a chain picking one top per level; the second, `P₂`, has a chain
picking one top per block at a fixed level. These facts make both sober.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0221

open Set BElt TopologyByExample.OpenProblems.QagtPartQ3

variable {I : Type} {σ : I → ℕ → ℕ × ℕ}

/-- An infinite set of natural numbers is unbounded. -/
theorem unbounded_of_infinite {S : Set ℕ} (h : S.Infinite) : ∀ N, ∃ n ∈ S, N ≤ n := by
  intro N
  by_contra hc
  push Not at hc
  exact h ((Set.finite_Iio N).subset fun n hn ↦ hc n hn)

/-- The levels of an irreducible catcher-free set of tops are unbounded. -/
theorem levels_unbounded {Z : Set (ℕ × ℕ)} (hZ : IrrZ σ Z) (hcf : CatcherFree σ Z) :
    ∀ N, ∃ t ∈ Z, N ≤ t.2 := by
  by_contra hc
  push Not at hc
  obtain ⟨N, hN⟩ := hc
  have hbdd : BddAbove (Prod.snd '' Z) := ⟨N, by rintro _ ⟨t, ht, rfl⟩; exact (hN t ht).le⟩
  obtain ⟨ns, ⟨t0, ht0, rfl⟩, hmax⟩ :=
    hbdd.exists_isGreatest_of_nonempty (hZ.1.image Prod.snd)
  have hlev : ∀ t ∈ Z, t.2 ≤ t0.2 := fun t ht ↦ hmax ⟨t, ht, rfl⟩
  obtain ⟨m0, n0⟩ := t0
  simp only at hlev
  rcases (hZ.2.2.1 _ ht0).cases with ⟨b, hb⟩ | ⟨a, ha⟩ | ⟨a, b, s, hs, hsk⟩
  · obtain ⟨w, -, hw⟩ := hb 0
    have := hlev _ hw.1
    simp only [add_le_iff_nonpos_right, nonpos_iff_eq_zero, one_ne_zero] at this
  · obtain ⟨k, -, hk⟩ := ha 0
    have := hlev _ hk.1
    simp only [add_le_iff_nonpos_right, nonpos_iff_eq_zero, one_ne_zero] at this
  obtain ⟨k1, -, hk1⟩ := hsk 0
  obtain ⟨k2, hk2, hk2'⟩ := hsk (k1 + 1)
  have hk12 : k1 ≠ k2 := by omega
  set S1 : Set (ℕ × ℕ) := {t | ∃ w, t = (code a b w, n0) ∧ (s.snoc k1).Pre w} with hS1
  have hZ1 : ApproxClosed {t | t ∈ Z ∧ (t.2 ≠ n0 ∨ t ∈ S1)} := by
    rintro ⟨m, n⟩ h
    have htZ : (m, n) ∈ Z := hZ.2.1 _ (h.mono fun t ht ↦ ht.1)
    refine ⟨htZ, ?_⟩
    by_contra hcon
    push Not at hcon
    obtain ⟨hn, hnS⟩ := hcon
    simp only at hn
    subst hn
    rcases h.cases with ⟨b', hb'⟩ | ⟨a', ha'⟩ | ⟨a', b', s', hs', hsk'⟩
    · obtain ⟨w, -, hw⟩ := hb' 0
      have := hlev _ hw.1
      simp only [add_le_iff_nonpos_right, nonpos_iff_eq_zero, one_ne_zero] at this
    · obtain ⟨k, -, hk⟩ := ha' 0
      have := hlev _ hk.1
      simp only [add_le_iff_nonpos_right, nonpos_iff_eq_zero, one_ne_zero] at this
    · have mem : ∀ K, ∃ k, K ≤ k ∧ (s.snoc k1).Pre (s'.snoc k) ∧ a' = a ∧ b' = b := by
        intro K
        obtain ⟨k, hk, hkZ, hkS⟩ := hsk' K
        rcases hkS with h1 | ⟨w, hw, hpre⟩
        · exact absurd rfl h1
        · obtain ⟨rfl, rfl, rfl⟩ := code_inj (congrArg Prod.fst hw)
          exact ⟨k, hk, hpre, rfl, rfl⟩
      obtain ⟨j1, -, hj1, rfl, rfl⟩ := mem 0
      obtain ⟨j2, hj2, hj2', -⟩ := mem (j1 + 1)
      have hpre := Word.pre_of_pre_snoc_snoc (show j1 ≠ j2 by omega) hj1 hj2'
      exact hnS ⟨s', by rw [hs'], hpre⟩
  have hZ2 : ApproxClosed (Z \ S1) := by
    rintro ⟨m, n⟩ h
    have htZ : (m, n) ∈ Z := hZ.2.1 _ (h.mono sdiff_subset)
    refine ⟨htZ, ?_⟩
    rintro ⟨w, hw, hpre⟩
    simp only [Prod.mk.injEq] at hw
    obtain ⟨rfl, rfl⟩ := hw
    rcases h.cases with ⟨b', hb'⟩ | ⟨a', ha'⟩ | ⟨a', b', s', hs', hsk'⟩
    · obtain ⟨w', -, hw'⟩ := hb' 0
      have := hlev _ hw'.1
      simp only [add_le_iff_nonpos_right, nonpos_iff_eq_zero, one_ne_zero] at this
    · obtain ⟨k, -, hk⟩ := ha' 0
      have := hlev _ hk.1
      simp only [add_le_iff_nonpos_right, nonpos_iff_eq_zero, one_ne_zero] at this
    · have e := code_inj hs'
      obtain ⟨k, -, -, hkS⟩ := hsk' 0
      rw [← e.1, ← e.2.1, ← e.2.2] at hkS
      exact hkS ⟨w.snoc k, rfl, hpre.trans (Word.pre_snoc w k)⟩
  rcases hZ.2.2.2 _ _ hZ1 hZ2 (hcf.mono fun t ht ↦ ht.1) (hcf.mono sdiff_subset)
    (fun t ht ↦ by
      by_cases htS : t ∈ S1
      · exact Or.inl ⟨ht, Or.inr htS⟩
      · exact Or.inr ⟨ht, htS⟩) with h | h
  · rcases (h hk2'.1).2 with h1 | ⟨w, hw, hpre⟩
    · exact h1 rfl
    · have := (code_inj (congrArg Prod.fst hw)).2.2
      subst this
      have h3 := hpre.eq_of_len_le (by rw [Word.len_snoc, Word.len_snoc])
      exact hk12 (snoc_injective s h3)
  · exact (h hk1.1).2 ⟨s.snoc k1, rfl, Word.Pre.refl _⟩

/-- The blocks met by `Z` at level `ℓ`. -/
def blocks (Z : Set (ℕ × ℕ)) (ℓ : ℕ) : Set (ℕ × ℕ) := {p | ∃ w, (code p.1 p.2 w, ℓ) ∈ Z}

/-- Some level of an irreducible catcher-free set of tops meets infinitely many blocks. -/
theorem exists_level_blocks_infinite (hσ : ∀ i, Function.Injective (σ i)) {Z : Set (ℕ × ℕ)}
    (hZ : IrrZ σ Z) (hcf : CatcherFree σ Z) : ∃ ℓ, (blocks Z ℓ).Infinite := by
  by_contra hc
  push Not at hc
  have hfin : ∀ ℓ, (blocks Z ℓ).Finite := hc
  have hunb := levels_unbounded hZ hcf
  obtain ⟨t, ht⟩ := hZ.1
  obtain ⟨a, b, n1, -, hinf⟩ := (hZ.2.2.1 t ht).exists_infinite
  have hLinf : {t | t ∈ Z ∧ t.2 = n1}.Infinite := by
    have : ((fun w ↦ (code a b w, n1)) '' {w : Word | (code a b w, n1) ∈ Z \ {t}}).Infinite :=
      hinf.image fun w _ w' _ h ↦ (code_inj (congrArg Prod.fst h)).2.2
    exact this.mono (by rintro _ ⟨w, hw, rfl⟩; exact ⟨hw.1, rfl⟩)
  set X1 : Set (ℕ × ℕ) := (fun p ↦ (p.1, n1 - 1)) '' blocks Z n1 ∪
    (fun p ↦ (p.2, n1 - 1)) '' blocks Z n1 with hX1
  set X2 : Set (ℕ × ℕ) := (fun p ↦ (p.1, n1)) '' blocks Z (n1 + 1) ∪
    (fun p ↦ (p.2, n1)) '' blocks Z (n1 + 1) with hX2
  have hX1f : X1.Finite := ((hfin n1).image _).union ((hfin n1).image _)
  have hX2f : X2.Finite := ((hfin (n1 + 1)).image _).union ((hfin (n1 + 1)).image _)
  have hZ1 : ApproxClosed ({t | t ∈ Z ∧ t.2 = n1} ∪ X1) := by
    rintro ⟨m, n⟩ h
    have h' := h.of_union_finite hX1f
    have htZ : (m, n) ∈ Z := hZ.2.1 _ (h'.mono fun t ht ↦ ht.1)
    rcases h'.cases with ⟨b', hb'⟩ | ⟨a', ha'⟩ | ⟨a', b', s', -, hsk'⟩
    · obtain ⟨w, -, hw, hlev⟩ := hb' 0
      simp only at hlev
      right; left
      refine ⟨(m, b'), ⟨w, hlev ▸ hw⟩, ?_⟩
      simp only [Prod.mk.injEq, true_and]
      omega
    · obtain ⟨k, -, hk, hlev⟩ := ha' 0
      simp only at hlev
      right; right
      refine ⟨(a', m), ⟨(k, []), hlev ▸ hk⟩, ?_⟩
      simp only [Prod.mk.injEq, true_and]
      omega
    · obtain ⟨k, -, -, hlev⟩ := hsk' 0
      exact Or.inl ⟨htZ, hlev⟩
  have hZ2 : ApproxClosed ({t | t ∈ Z ∧ t.2 ≠ n1} ∪ X2) := by
    rintro ⟨m, n⟩ h
    have h' := h.of_union_finite hX2f
    have htZ : (m, n) ∈ Z := hZ.2.1 _ (h'.mono fun t ht ↦ ht.1)
    by_cases hn : n = n1
    · subst hn
      rcases h'.cases with ⟨b', hb'⟩ | ⟨a', ha'⟩ | ⟨a', b', s', -, hsk'⟩
      · obtain ⟨w, -, hw, -⟩ := hb' 0
        exact Or.inr (Or.inl ⟨(m, b'), ⟨w, hw⟩, rfl⟩)
      · obtain ⟨k, -, hk, -⟩ := ha' 0
        exact Or.inr (Or.inr ⟨(a', m), ⟨(k, []), hk⟩, rfl⟩)
      · obtain ⟨k, -, -, hlev⟩ := hsk' 0
        exact absurd rfl hlev
    · exact Or.inl ⟨htZ, hn⟩
  have hc1 : CatcherFree σ ({t | t ∈ Z ∧ t.2 = n1} ∪ X1) :=
    (hcf.union_finite hσ hX1f).mono (union_subset_union_left _ fun t ht ↦ ht.1)
  have hc2 : CatcherFree σ ({t | t ∈ Z ∧ t.2 ≠ n1} ∪ X2) :=
    (hcf.union_finite hσ hX2f).mono (union_subset_union_left _ fun t ht ↦ ht.1)
  rcases hZ.2.2.2 _ _ hZ1 hZ2 hc1 hc2 (fun t ht ↦ by
      by_cases hn : t.2 = n1
      · exact Or.inl (Or.inl ⟨ht, hn⟩)
      · exact Or.inr (Or.inl ⟨ht, hn⟩)) with h | h
  · obtain ⟨t, ht, hn⟩ := hunb (n1 + 1)
    rcases h ht with ⟨-, h1⟩ | ⟨p, -, rfl⟩ | ⟨p, -, rfl⟩
    · omega
    · simp only at hn; omega
    · simp only at hn; omega
  · apply hLinf
    refine hX2f.subset fun t ht ↦ ?_
    rcases h ht.1 with ⟨-, h1⟩ | h1
    · exact absurd ht.2 h1
    · exact h1

/-! ### The two sober dcpos -/

/-- The chains of the first dcpo: one top `(g n, n)` at each level `n`. -/
def σ₁ : (ℕ → ℕ) → ℕ → ℕ × ℕ := fun g n ↦ (g n, n)

/-- The chains of the second dcpo: at the level `ℓ`, one top in the block `Nat.unpair n`. -/
def σ₂ : ℕ × (ℕ → Word) → ℕ → ℕ × ℕ :=
  fun p n ↦ (code (Nat.unpair n).1 (Nat.unpair n).2 (p.2 n), p.1)

/-- The chains of the first dcpo are injective. -/
theorem σ₁_injective (g : ℕ → ℕ) : Function.Injective (σ₁ g) := fun _ _ h ↦
  congrArg Prod.snd h

/-- The chains of the second dcpo are injective. -/
theorem σ₂_injective (p : ℕ × (ℕ → Word)) : Function.Injective (σ₂ p) := fun n n' h ↦ by
  obtain ⟨h1, h2, -⟩ := code_inj (congrArg Prod.fst h)
  rw [← Nat.pair_unpair n, ← Nat.pair_unpair n', h1, h2]

/-- The first sober dcpo. -/
abbrev P₁ : Type := Ext σ₁
/-- The second sober dcpo. -/
abbrev P₂ : Type := Ext σ₂

/-- No irreducible set of tops is catcher-free for the chains of the first dcpo. -/
theorem comb₁ : ∀ Z, IrrZ σ₁ Z → ¬ CatcherFree σ₁ Z := by
  intro Z hZ hcf
  have hunb := levels_unbounded hZ hcf
  classical
  let g : ℕ → ℕ := fun n ↦ if h : ∃ m, (m, n) ∈ Z then h.choose else 0
  apply hcf
  refine ⟨g, fun N ↦ ?_⟩
  obtain ⟨⟨m, n⟩, ht, hn⟩ := hunb N
  have hex : ∃ m, (m, n) ∈ Z := ⟨m, ht⟩
  refine ⟨n, hn, ?_⟩
  change (g n, n) ∈ Z
  simp only [g, hex, ↓reduceDIte]
  exact hex.choose_spec

/-- No irreducible set of tops is catcher-free for the chains of the second dcpo. -/
theorem comb₂ : ∀ Z, IrrZ σ₂ Z → ¬ CatcherFree σ₂ Z := by
  intro Z hZ hcf
  obtain ⟨ℓ, hinf⟩ := exists_level_blocks_infinite σ₂_injective hZ hcf
  classical
  let h : ℕ → Word := fun n ↦
    if hh : ∃ w, (code (Nat.unpair n).1 (Nat.unpair n).2 w, ℓ) ∈ Z then hh.choose else (0, [])
  have hS : {n | ∃ w, (code (Nat.unpair n).1 (Nat.unpair n).2 w, ℓ) ∈ Z}.Infinite := by
    intro hfin
    apply hinf
    refine (hfin.image Nat.unpair).subset fun p hp ↦ ⟨Nat.pair p.1 p.2, ?_, ?_⟩
    · simpa only [Prod.exists, mem_ofPred_eq, Nat.unpair_pair, Prod.mk.eta, blocks] using hp
    · simp only [Nat.unpair_pair, Prod.mk.eta]
  apply hcf
  refine ⟨(ℓ, h), fun N ↦ ?_⟩
  obtain ⟨n, hn, hNn⟩ := unbounded_of_infinite hS N
  refine ⟨n, hNn, ?_⟩
  change (code (Nat.unpair n).1 (Nat.unpair n).2 (h n), ℓ) ∈ Z
  have hn' : ∃ w, (code (Nat.unpair n).1 (Nat.unpair n).2 w, ℓ) ∈ Z := hn
  simp only [h, hn', ↓reduceDIte]
  exact hn'.choose_spec

/-- The Scott space of `P₁` is sober. -/
theorem P₁_sober : @IsSoberSpace P₁ (scottTop P₁) :=
  isSoberSpace_of_forall (Ext.principal_of_irrZ σ₁_injective comb₁)

/-- The Scott space of `P₂` is sober. -/
theorem P₂_sober : @IsSoberSpace P₂ (scottTop P₂) :=
  isSoberSpace_of_forall (Ext.principal_of_irrZ σ₂_injective comb₂)

end TopologyByExample.OpenProblems.Solutions.TbeOp0221

end
end _Consolidated_026
