/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Spaces.DoubleArrow
import TopologyByExample.Theorems.TinyBundle019
import Mathlib.Tactic

/-!
# Splitting nodes on distinct levels of a projected double arrow

The condition in TBE-OP-1346 counts the nodes of a set at each level of the
ambient tree. In the absence of closure under restrictions, an antichain with one
node per positive level satisfies that condition and has only countable chains.
We obtain such an antichain from the double arrow. Its only intrinsic level is
uncountable, so this does not decide the question about Aronszajn subtrees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Topology TopologicalSpace Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ProfileSplittingTree

open DoubleArrow

noncomputable section

private abbrev A := Ioi (⊥ : OmegaOne)
private abbrev Cube := OmegaOne → unitInterval
private abbrev Node := Σ α : OmegaOne, Iio α → unitInterval

private theorem positive_uncountable : ¬ Countable A := by
  intro h
  have hc : A.Countable := countable_coe_iff.mp h
  have hu : (univ : Set OmegaOne).Countable :=
    (hc.insert ⊥).mono fun b _ ↦
      mem_insert_iff.mpr ((bot_le : ⊥ ≤ b).eq_or_lt.imp Eq.symm id)
  have hm := Cardinal.mk_le_aleph0_iff.mpr (countable_univ_iff.mp hu)
  change Cardinal.mk (Ordinal.omega 1 : Ordinal.{0}).ToType ≤ _ at hm
  rw [Cardinal.mk_toType, Ordinal.card_omega] at hm
  exact Cardinal.aleph0_lt_aleph_one.not_ge hm

private theorem injection :
    ∃ r : OmegaOne → unitInterval, Injective r ∧ (∀ a, 0 < r a) ∧ ∀ a, r a < 1 := by
  have h : Cardinal.mk OmegaOne = ℵ₁ := by
    change Cardinal.mk (Ordinal.omega 1 : Ordinal.{0}).ToType = ℵ₁
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  obtain ⟨e⟩ : Nonempty (OmegaOne ↪ Ioo (0 : ℝ) 1) := by
    rw [← Cardinal.le_def, h, Cardinal.mk_Ioo_real zero_lt_one]
    exact Cardinal.aleph_one_le_continuum
  refine ⟨fun a ↦ ⟨e a, Ioo_subset_Icc_self (e a).prop⟩,
    fun _ _ he ↦ e.injective (Subtype.ext (congrArg (Subtype.val : unitInterval → ℝ) he)),
    fun a ↦ (e a).prop.1, fun a ↦ (e a).prop.2⟩

variable {r : OmegaOne → unitInterval} (hi : Injective r)
  (h0 : ∀ a, 0 < r a) (h1 : ∀ a, r a < 1)

private def code (p : DoubleArrow) (a : OmegaOne) : unitInterval :=
  if a = ⊥ then proj p else (Iic (lower (r a) (h0 a))).indicator (fun _ ↦ 1) p

include h1 in
private theorem continuous_code : Continuous (code h0) := by
  apply continuous_pi
  intro a
  by_cases h : a = ⊥
  · simpa only [code, h, ↓reduceIte] using continuous_proj
  have hc : IsClopen (Iic (lower (r a) (h0 a))) :=
    isClopen_Iic_of_covBy (lower_covBy_upper (hx' := h1 a))
  simpa only [code, ite_eq_right h] using
    hc.continuous_indicator (continuous_const (y := (1 : unitInterval)))

private abbrev lo (a : OmegaOne) : Cube := code h0 (lower (r a) (h0 a))
private abbrev up (a : OmegaOne) : Cube := code h0 (upper (r a) (h1 a))

include hi in
private theorem differs (a : A) (b : OmegaOne) :
    lo h0 a b ≠ up h0 h1 a b ↔ b = a.val := by
  by_cases hb : b = ⊥
  · simp [lo, up, code, hb, (show ⊥ < a.val from a.prop).ne]
  by_cases h : b = a.val
  · subst b
    simp [lo, up, code, hb]
  have hn : r a ≠ r b := fun he ↦ h (hi he.symm)
  simp [lo, up, code, hb, h, indicator, le_iff_lt_or_eq, hn]

include hi h1 in
private theorem nonmetric : ¬ MetrizableSpace (range (code h0)) := by
  intro hm
  have : CompactSpace (range (code h0)) :=
    isCompact_iff_compactSpace.mp (isCompact_range (continuous_code h0 h1))
  let := metrizableSpaceMetric (range (code h0))
  let p (a : A) : range (code h0) × range (code h0) :=
    (⟨lo h0 a, mem_range_self _⟩, ⟨up h0 h1 a, mem_range_self _⟩)
  let U (a : A) := {z : range (code h0) × range (code h0) | z.1.val a ≠ z.2.val a}
  have ho (a) : IsOpen (U a) := isOpen_ne_fun
    ((continuous_apply _).comp (continuous_subtypeVal.comp continuous_fst))
    ((continuous_apply _).comp (continuous_subtypeVal.comp continuous_snd))
  have he (a b : A) : p b ∈ U a ↔ a = b :=
    (differs hi h0 h1 b a).trans Subtype.val_inj
  have hd : IsDiscrete (range p) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨a, rfl⟩
    refine ⟨U a, ho a, ?_⟩
    ext z
    constructor
    · rintro ⟨hz, b, rfl⟩
      exact congrArg p ((he a b).mp hz).symm
    rintro rfl
    exact ⟨(he a a).mpr rfl, mem_range_self _⟩
  have hc := (HereditarilyLindelofSpace.isLindelof (range p)).countable_of_isDiscrete hd
  have hp : Injective p := fun a b h ↦ (he a b).mp (h ▸ (he a a).mpr rfl)
  exact positive_uncountable (countable_univ_iff.mp ((hc.preimage hp).mono
    fun a _ ↦ mem_range_self (f := p) a))

/-- The ambient-level version of the splitting tree question is false in ZFC. -/
public theorem op1346 :
    ¬ Opit2Ch01To17.GruenhageMooreNonmetrizablePerfectCompactumTreeAronszajn := by
  obtain ⟨r, hi, h0, h1⟩ := injection
  let k := code h0
  have hc : Continuous k := continuous_code h0 h1
  have hp : PerfectlyNormalSpace (range k) := SuslinCantorCone.perfectlyNormalSpace_image
    hc.rangeFactorization rangeFactorization_surjective
  let p (a : A) : Node := ⟨a.val, fun b ↦ lo h0 (succ a.val) b.val⟩
  have pinj : Injective p := fun _ _ h ↦ Subtype.ext (congrArg Sigma.fst h)
  intro h
  apply h (range k) (isCompact_range hc) hp (nonmetric hi h0 h1)
  refine ⟨range p, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨a, rfl⟩
    let i : A := ⟨succ a.val, show ⊥ < succ a.val from bot_lt_of_lt (lt_succ a.val)⟩
    refine ⟨lo h0 i, mem_range_self _, up h0 h1 i, mem_range_self _, ?_,
      i.val, le_succ _, (differs hi h0 h1 i _).mpr rfl⟩
    intro b
    refine ⟨rfl, Eq.symm (of_not_not ?_)⟩
    exact fun hn ↦ ((show b.val < a.val from b.prop).trans (lt_succ _)).ne
      ((differs hi h0 h1 i _).mp hn)
  · intro hc'
    exact positive_uncountable (countable_univ_iff.mp ((hc'.preimage pinj).mono
      fun a _ ↦ mem_range_self (f := p) a))
  · intro α
    apply Set.Subsingleton.countable
    rintro _ ⟨⟨a, rfl⟩, ha⟩ _ ⟨⟨b, rfl⟩, hb⟩
    exact congrArg p (Subtype.ext (ha.trans hb.symm))
  intro C hC hchain
  apply Set.Subsingleton.countable
  have he (a b : A) (ha : p a ∈ C) (hb : p b ∈ C) (hab : a.val ≤ b.val) : a = b := by
    have h := hchain _ ha _ hb hab ⟨⊥, a.prop⟩
    have hr : r (succ a.val) = r (succ b.val) := by simpa [p, lo, code] using h
    exact Subtype.ext (succ_injective (hi hr))
  intro x hx y hy
  obtain ⟨a, rfl⟩ := hC hx
  obtain ⟨b, rfl⟩ := hC hy
  exact congrArg p ((le_total a.val b.val).elim (he a b hx hy)
    fun h ↦ (he b a hy hx h).symm)

assert_standard_axioms op1346

end

end TopologyByExample.OpenProblems.Resolved.ProfileSplittingTree
