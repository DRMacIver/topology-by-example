/-
Copyright (c) 2026 David R. MacIver et al. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Data.Finsupp.Lex
public import Mathlib.Data.ZMod.Defs
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination
public import Mathlib.Order.Filter.Cocardinal
public import Mathlib.Order.Filter.Ultrafilter.Cardinality
public import Mathlib.Order.WithBot
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Ordinal.FixedPoint
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.Order.Group
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Sequences
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle04
public import TopologyByExample.Spaces.DowVanMillEDDowker.Bundle01
public import TopologyByExample.Spaces.General.Bundle04
public import TopologyByExample.Spaces.General.Bundle06
public import TopologyByExample.Spaces.General.Bundle14
import all TopologyByExample.Spaces.GroupsAndActions.Bundle01
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.Polish.Bundle03
public import TopologyByExample.Spaces.SetTheoretic.Bundle03
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.General.Bundle02
import all TopologyByExample.Theorems.General.Bundle05
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupCore
import all TopologyByExample.Theorems.HomeomorphismGroups.Bundle01
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle03
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Polish.Bundle04
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Spaces.GroupsAndActions.Bundle03`

Consolidated from 13 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.AgostiniMediniZdomskyyGroup
section _Consolidated_001

/-!
# Agostini–Medini–Zdomskyy (2025): a ZFC non-Polish $\lambda$-group

This file formalizes the main ZFC constructions and theorems of Claudio Agostini, Andrea Medini,
and Lyubomyr Zdomskyy, *Countable dense homogeneity and topological groups*
(arXiv:2501.09455, January 2025):

* `rothberger_isGδ_of_cardinal_lt_boundingNumber` (Lemma 2.1, Rothberger): every subspace
  `Y ⊆ (ℕ → ℤ)` of cardinality `< 𝔟` is a $\lambda$-set (every countable subset is $G_\delta$).
* `amzGroup` and Theorem 3.3 (`amzGroup_dense`, `amzGroup_card`, `amzGroup_isLambdaSet`,
  `amzGroup_not_baireSpace`, `amzGroup_not_polish`, `amzGroup_not_locallyPrecompact`):
  a dense subgroup of `ℤ^ω` of cardinality `𝔟` that is a $\lambda$-set, crowded, zero-dimensional,
  separable metrizable, meager (hence non-Polish), and not locally precompact. Combined with
  Medvedev's theorems, this yields the first ZFC example of a non-Polish countable dense
  homogeneous topological group.
* `exists_homeo_sub_id_uncountable` (Lemma 4.2): every crowded Baire countable dense homogeneous
  separable $T_1$ topological group admits a homeomorphism `h` such that `(h - id)[X]` is
  uncountable.

This file was written by Gemini (Google's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal Ordinal
open TopologyByExample.CardinalCharacteristics

universe u

namespace TopologyByExample.AgostiniMediniZdomskyy

/-! ### Section 1: Cofinality of `𝔟` and Rothberger's Lemma (AMZ Lemma 2.1) -/

/-- Every countable subset of `Iio boundingNumber.ord` has a strict upper bound in
`Iio boundingNumber.ord` (equivalently, `cf(𝔟) > ℵ₀`). -/
theorem exists_upper_bound_Iio_boundingNumber
    {S : Set (Iio boundingNumber.ord)} (hS : S.Countable) :
    ∃ δ : Iio boundingNumber.ord, ∀ α ∈ S, α < δ := by
  by_contra! h
  -- Obtain an unbounded family `F ⊆ (ℕ → ℕ)` of cardinality `𝔟`.
  obtain ⟨F, hF_unb, hF_card⟩ := exists_unbounded_cardinal_eq
  have hord_card : #(Iio boundingNumber.ord) = Cardinal.lift.{1, 0} boundingNumber := by
    rw [Ordinal.cardinalMk_Iio, Cardinal.card_ord]
  have heq : Nonempty (Iio boundingNumber.ord ≃ ULift.{1, 0} F) := by
    rw [← Cardinal.eq, hord_card, Cardinal.mk_uLift, hF_card]
  obtain ⟨e⟩ := heq
  -- For each `α ∈ S`, `{e β | β ≤ α}` has cardinality `< 𝔟`, hence is eventually bounded.
  have hpiece : ∀ α : Iio boundingNumber.ord,
      ∃ g : ℕ → ℕ, ∀ β : Iio boundingNumber.ord, β ≤ α → (e β).down.val ≤ᶠ[atTop] g := by
    intro α
    let P : Set (ℕ → ℕ) := (fun β : Iio boundingNumber.ord ↦ (e β).down.val) '' Iic α
    have hP_card : #P < boundingNumber := by
      apply Cardinal.lift_lt.{0, 1}.mp
      have h1 : Cardinal.lift.{1, 0} #P ≤ #(Iic α) := by
        simpa [Cardinal.mk_uLift] using
          Cardinal.mk_le_of_surjective (f := fun x : Iic α ↦
            ULift.up (⟨(e x.val).down.val, ⟨x.val, x.property, rfl⟩⟩ : P))
            (by rintro ⟨⟨_, ⟨β, hβ, rfl⟩⟩⟩; exact ⟨⟨β, hβ⟩, rfl⟩)
      have h2 : #(Iic α) ≤ #(Iio (Order.succ α.val)) := by
        refine Cardinal.mk_le_of_injective (f := fun x : Iic α ↦
          ⟨x.val.val, Order.lt_succ_of_le (show x.val.val ≤ α.val from x.property)⟩) ?_
        intro a b hab
        exact Subtype.ext (Subtype.ext (Subtype.mk.inj hab))
      have h3 : #(Iio (Order.succ α.val)) < Cardinal.lift.{1, 0} boundingNumber := by
        rw [Ordinal.cardinalMk_Iio, Cardinal.lift_lt]
        have hlt : Order.succ α.val < boundingNumber.ord :=
          (Cardinal.isSuccLimit_ord aleph0_lt_boundingNumber.le).succ_lt α.property
        exact Cardinal.lt_ord.mp hlt
      exact (h1.trans h2).trans_lt h3
    obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt hP_card
    exact ⟨g, fun β hβα ↦ hg (e β).down.val ⟨β, hβα, rfl⟩⟩
  choose g hg using hpiece
  -- Since `S` is countable, `{g α | α ∈ S}` is eventually bounded by some `G`.
  obtain ⟨G, hG⟩ := isEventuallyBounded_of_countable (hS.image g)
  apply hF_unb
  refine ⟨G, fun f hf ↦ ?_⟩
  let β : Iio boundingNumber.ord := e.symm (ULift.up ⟨f, hf⟩)
  obtain ⟨α, hαS, hβα⟩ := h β
  have h1 : (e β).down.val ≤ᶠ[atTop] g α := hg α β hβα
  have h2 : g α ≤ᶠ[atTop] G := hG (g α) ⟨α, hαS, rfl⟩
  have heβ : (e β).down.val = f :=
    congrArg (fun x : ULift.{1, 0} F ↦ x.down.val) (e.apply_symm_apply (ULift.up ⟨f, hf⟩))
  rw [← heβ]
  exact h1.trans h2

/-- Cardinality of `Finsupp A ℕ` is `< lift 𝔟` whenever `#A < lift 𝔟`. -/
theorem card_finsupp_nat_lt_boundingNumber {A : Type u}
    (hA : #A < Cardinal.lift.{u, 0} boundingNumber) :
    #(A →₀ ℕ) < Cardinal.lift.{u, 0} boundingNumber := by
  classical
  let graph : (A →₀ ℕ) → Finset (A × ℕ) := fun c ↦ c.support.image fun a ↦ (a, c a)
  have hgraph_inj : Function.Injective graph := by
    intro c₁ c₂ hEq
    ext a
    by_cases h1 : a ∈ c₁.support
    · have hmem : (a, c₁ a) ∈ graph c₂ := hEq ▸ Finset.mem_image_of_mem _ h1
      obtain ⟨b, -, hb⟩ := Finset.mem_image.mp hmem
      have hab : b = a := (Prod.mk.inj hb).1
      rw [← (Prod.mk.inj hb).2, hab]
    · have hc₁ : c₁ a = 0 := Finsupp.notMem_support_iff.mp h1
      by_cases h2 : a ∈ c₂.support
      · have hmem : (a, c₂ a) ∈ graph c₁ := hEq.symm ▸ Finset.mem_image_of_mem _ h2
        obtain ⟨b, hb, hEq'⟩ := Finset.mem_image.mp hmem
        exact absurd ((Prod.mk.inj hEq').1 ▸ hb) h1
      · rw [hc₁, Finsupp.notMem_support_iff.mp h2]
  have h1 : #(A →₀ ℕ) ≤ #(Finset (A × ℕ)) := Cardinal.mk_le_of_injective hgraph_inj
  have hlt0 : ℵ₀ < Cardinal.lift.{u, 0} boundingNumber := by
    simpa [Cardinal.lift_aleph0] using Cardinal.lift_lt.{0, u}.mpr aleph0_lt_boundingNumber
  have hprod : #(A × ℕ) < Cardinal.lift.{u, 0} boundingNumber := by
    rw [Cardinal.mk_prod, Cardinal.lift_uzero, Cardinal.mk_nat, Cardinal.lift_aleph0]
    exact Cardinal.mul_lt_of_lt hlt0.le hA hlt0
  have hfin : #(Finset (A × ℕ)) ≤ max #(A × ℕ) ℵ₀ := by
    by_cases hinf : Infinite (A × ℕ)
    · rw [Cardinal.mk_finset_of_infinite]
      exact le_max_left _ _
    · rw [not_infinite_iff_finite] at hinf
      let : Fintype (A × ℕ) := Fintype.ofFinite (A × ℕ)
      have : #(Finset (A × ℕ)) < ℵ₀ := Cardinal.lt_aleph0_of_finite _
      exact this.le.trans (le_max_right _ _)
  exact (h1.trans hfin).trans_lt (max_lt hprod hlt0)

/-- **Rothberger's Lemma (AMZ Lemma 2.1)** for subspaces of `ℕ → ℤ`: if `Y ⊆ (ℕ → ℤ)` has
cardinality `< 𝔟`, then every countable subset `C ⊆ Y` is a `G_δ`-subset of `Y` (in fact
`C = Y ∩ G` for a `G_δ`-subset `G` of `ℕ → ℤ`). -/
theorem rothberger_isGδ_of_cardinal_lt_boundingNumber {Y C : Set (ℕ → ℤ)}
    (hY : #Y < boundingNumber) (hCY : C ⊆ Y) (hC : C.Countable) :
    ∃ G : Set (ℕ → ℤ), IsGδ G ∧ C = Y ∩ G := by
  classical
  by_cases hCe : C = ∅
  · exact ⟨∅, isOpen_empty.isGδ, by simp [hCe]⟩
  -- Enumerate `C` with every element repeated infinitely often: `e (Nat.pair i j) = c i`.
  have hCne : C.Nonempty := ne_empty_iff_nonempty.mp hCe
  have : Countable C := hC.to_subtype
  have : Nonempty C := hCne.to_subtype
  obtain ⟨c, hc_surj⟩ := exists_surjective_nat C
  let e : ℕ → (ℕ → ℤ) := fun k ↦ (c (Nat.unpair k).1).val
  have he_mem : ∀ k, e k ∈ C := fun k ↦ (c (Nat.unpair k).1).property
  have he_inf : ∀ x ∈ C, ∀ N : ℕ, ∃ k ≥ N, e k = x := by
    intro x hxC N
    obtain ⟨i, hi⟩ := hc_surj ⟨x, hxC⟩
    refine ⟨Nat.pair i N, ?_, ?_⟩
    · exact Nat.right_le_pair i N
    · simp only [e, Nat.unpair_pair, hi]
  -- For each `y ∈ Y \ C` and `k : ℕ`, `y ≠ e k`, so `∃ m, y m ≠ e k m`.
  have hdiff : ∀ y ∈ Y \ C, ∀ k : ℕ, ∃ m : ℕ, y m ≠ e k m := by
    intro y ⟨_, hyC⟩ k
    by_contra! hall
    exact hyC ((funext hall).symm ▸ he_mem k)
  let φ : (Y \ C : Set (ℕ → ℤ)) → (ℕ → ℕ) :=
    fun y k ↦ Nat.find (hdiff y.val y.property k)
  have hφ_card : #(range φ) < boundingNumber := by
    have h1 : #(range φ) ≤ #(Y \ C : Set (ℕ → ℤ)) := Cardinal.mk_range_le
    have h2 : #(Y \ C : Set (ℕ → ℤ)) ≤ #Y := Cardinal.mk_le_mk_of_subset sdiff_subset
    exact (h1.trans h2).trans_lt hY
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt hφ_card
  -- Define `U N = ⋃ k ≥ N, {z | ∀ m ≤ g k, z m = e k m}`.
  let U : ℕ → Set (ℕ → ℤ) := fun N ↦
    ⋃ k ≥ N, {z : ℕ → ℤ | ∀ m ≤ g k, z m = e k m}
  have hUo : ∀ N, IsOpen (U N) := fun N ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ by
    have hEq : {z : ℕ → ℤ | ∀ m ≤ g k, z m = e k m} =
        ⋂ m ∈ Finset.Iic (g k), (fun z : ℕ → ℤ ↦ z m) ⁻¹' {e k m} := by
      ext z; simp [Finset.mem_Iic]
    rw [hEq]
    exact isOpen_biInter_finset fun m _ ↦
      (isOpen_discrete _).preimage (continuous_apply m)
  refine ⟨⋂ N : ℕ, U N, .iInter_of_isOpen hUo, ?_⟩
  ext y
  constructor
  · intro hyC
    refine ⟨hCY hyC, mem_iInter.mpr fun N ↦ ?_⟩
    obtain ⟨k, hkN, hke⟩ := he_inf y hyC N
    exact mem_iUnion₂.mpr ⟨k, hkN, fun m _ ↦ by rw [hke]⟩
  · rintro ⟨hyY, hyG⟩
    by_contra hyC
    have hbd : φ ⟨y, hyY, hyC⟩ ≤ᶠ[atTop] g := hg _ ⟨⟨y, hyY, hyC⟩, rfl⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp hbd
    obtain ⟨k, hkN, hky⟩ := mem_iUnion₂.mp (mem_iInter.mp hyG N)
    have hspec : y (φ ⟨y, hyY, hyC⟩ k) ≠ e k (φ ⟨y, hyY, hyC⟩ k) :=
      Nat.find_spec (hdiff y ⟨hyY, hyC⟩ k)
    exact hspec (hky _ (hN k hkN))

/-! ### Section 2: Transfinite construction of the dominating sequence `(f_α)_{α < 𝔟}` -/

/-- At stage `α < 𝔟.ord`, every family of `ℕ`-linear combinations of `prev : ∀ β < α, ℕ → ℤ`
is eventually bounded by some `g : ℕ → ℕ`. -/
theorem exists_bound_nextDomFn (α : Iio boundingNumber.ord)
    (prev : ∀ β : Iio boundingNumber.ord, β < α → (ℕ → ℤ)) :
    ∃ g : ℕ → ℕ, ∀ c : {β : Iio boundingNumber.ord // β < α} →₀ ℕ,
      (fun n ↦ c.sum fun β k ↦ k * (prev β.val β.property n).toNat) ≤ᶠ[atTop] g := by
  classical
  let A := {β : Iio boundingNumber.ord // β < α}
  have hA_card : #A < Cardinal.lift.{1, 0} boundingNumber := by
    have h1 : #A ≤ #(Iio α.val) := by
      refine Cardinal.mk_le_of_injective (f := fun x : A ↦ ⟨x.val.val, x.property⟩) ?_
      intro a b hab
      exact Subtype.ext (Subtype.ext (Subtype.mk.inj hab))
    have h2 : #(Iio α.val) < Cardinal.lift.{1, 0} boundingNumber := by
      rw [Ordinal.cardinalMk_Iio, Cardinal.lift_lt]
      exact Cardinal.lt_ord.mp α.property
    exact h1.trans_lt h2
  let comb : (A →₀ ℕ) → (ℕ → ℕ) :=
    fun c n ↦ c.sum fun β k ↦ k * (prev β.val β.property n).toNat
  have hcomb_card : #(range comb) < boundingNumber := by
    apply Cardinal.lift_lt.{0, 1}.mp
    have hle : Cardinal.lift.{1, 0} #(range comb) ≤ #(A →₀ ℕ) := by
      rw [← Cardinal.mk_uLift]
      exact Cardinal.mk_le_of_surjective (f := fun c : A →₀ ℕ ↦
        ULift.up (⟨comb c, c, rfl⟩ : range comb))
        (by rintro ⟨⟨_, c, rfl⟩⟩; exact ⟨c, rfl⟩)
    exact hle.trans_lt (card_finsupp_nat_lt_boundingNumber hA_card)
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt hcomb_card
  exact ⟨g, fun c ↦ hg (comb c) ⟨c, rfl⟩⟩

/-- At stage `α < 𝔟.ord`, given functions `prev : ∀ β < α, ℕ → ℤ`, choose a strictly positive
`f : ℕ → ℤ` that eventually strictly dominates every `ℕ`-linear combination of `prev`. -/
def nextDomFn (α : Iio boundingNumber.ord)
    (prev : ∀ β : Iio boundingNumber.ord, β < α → (ℕ → ℤ)) (n : ℕ) : ℤ :=
  (Classical.choose (exists_bound_nextDomFn α prev) n : ℤ) + 1

private theorem nextDomFn_pos (α : Iio boundingNumber.ord)
    (prev : ∀ β : Iio boundingNumber.ord, β < α → (ℕ → ℤ)) (n : ℕ) :
    0 < nextDomFn α prev n := by
  unfold nextDomFn
  omega

private theorem nextDomFn_dom (α : Iio boundingNumber.ord)
    (prev : ∀ β : Iio boundingNumber.ord, β < α → (ℕ → ℤ))
    (hprev_pos : ∀ β (h : β < α) n, 0 < prev β h n)
    (c : {β : Iio boundingNumber.ord // β < α} →₀ ℕ) :
    ∀ᶠ n in atTop, (c.sum fun β k ↦ (k : ℤ) * prev β.val β.property n) < nextDomFn α prev n := by
  have hg := Classical.choose_spec (exists_bound_nextDomFn α prev) c
  filter_upwards [hg] with n hn
  have hcast : (c.sum fun β k ↦ (k : ℤ) * prev β.val β.property n) =
      ((c.sum fun β k ↦ k * (prev β.val β.property n).toNat : ℕ) : ℤ) := by
    simp only [Finsupp.sum, Nat.cast_sum, Nat.cast_mul]
    refine Finset.sum_congr rfl fun β _ ↦ ?_
    rw [Int.toNat_of_nonneg (hprev_pos β.val β.property n).le]
  rw [hcast, nextDomFn]
  have hn' : ((c.sum fun β k ↦ k * (prev β.val β.property n).toNat : ℕ) : ℤ) ≤
      (Classical.choose (exists_bound_nextDomFn α prev) n : ℤ) :=
    Int.ofNat_le.mpr hn
  linarith

/-- The transfinite sequence `(f_α)_{α < 𝔟.ord}` in `ℕ → ℤ` of AMZ Theorem 3.3. -/
def domSeq : Iio boundingNumber.ord → (ℕ → ℤ) :=
  WellFounded.fix wellFounded_lt nextDomFn

theorem domSeq_eq (α : Iio boundingNumber.ord) :
    domSeq α = nextDomFn α (fun β _ ↦ domSeq β) :=
  WellFounded.fix_eq wellFounded_lt nextDomFn α

theorem domSeq_pos (α : Iio boundingNumber.ord) (n : ℕ) : 0 < domSeq α n := by
  rw [domSeq_eq]
  exact nextDomFn_pos α _ n

/-- Condition (2) of AMZ Theorem 3.3: `f_α` eventually strictly dominates every `ℕ`-linear
combination of `{f_β | β < α}`. -/
theorem domSeq_dom (α : Iio boundingNumber.ord) (s : Finset (Iio boundingNumber.ord))
    (hs : ∀ β ∈ s, β < α) (k : Iio boundingNumber.ord → ℕ) :
    ∀ᶠ n in atTop, (∑ β ∈ s, (k β : ℤ) * domSeq β n) < domSeq α n := by
  classical
  let A := {β : Iio boundingNumber.ord // β < α}
  let emb : {x : Iio boundingNumber.ord // x ∈ s} ↪ A :=
    ⟨fun x ↦ ⟨x.val, hs x.val x.property⟩, fun _ _ h ↦ Subtype.ext (Subtype.mk.inj h)⟩
  let sA : Finset A := s.attach.map emb
  let c : A →₀ ℕ := Finsupp.onFinset sA (fun β ↦ if β.val ∈ s then k β.val else 0)
    (fun β hβ ↦ by
      have hmem : β.val ∈ s := by by_contra h; simp [h] at hβ
      exact Finset.mem_map.mpr ⟨⟨β.val, hmem⟩, Finset.mem_attach _ _, rfl⟩)
  rw [domSeq_eq]
  filter_upwards [nextDomFn_dom α (fun β _ ↦ domSeq β) (fun β _ n ↦ domSeq_pos β n) c] with n hn
  have hsum : (∑ β ∈ s, (k β : ℤ) * domSeq β n) =
      c.sum fun β m ↦ (m : ℤ) * domSeq β.val n := by
    have h1 : (c.sum fun β m ↦ (m : ℤ) * domSeq β.val n) =
        ∑ β ∈ sA, (c β : ℤ) * domSeq β.val n :=
      Finsupp.sum_of_support_subset c (fun β hβ ↦ by
        have hmem : β.val ∈ s := by
          by_contra h
          have : c β = 0 := by simp [c, h]
          exact Finsupp.mem_support_iff.mp hβ this
        exact Finset.mem_map.mpr ⟨⟨β.val, hmem⟩, Finset.mem_attach _ _, rfl⟩) _
        (fun _ _ ↦ by simp)
    rw [h1, Finset.sum_map, ← Finset.sum_attach s (fun β ↦ (k β : ℤ) * domSeq β n)]
    refine Finset.sum_congr rfl fun x _ ↦ ?_
    have hemb : (emb x).val = x.val := rfl
    simp [c, hemb, x.property]
  rwa [hsum]

theorem domSeq_injective : Function.Injective domSeq := by
  intro α β hEq
  rcases lt_trichotomy α β with hlt | rfl | hgt
  · have hdom := domSeq_dom β {α} (by simpa using hlt) (fun _ ↦ 1)
    simp only [Finset.sum_singleton, Nat.cast_one, one_mul, hEq] at hdom
    obtain ⟨n, hn⟩ := hdom.exists
    exact absurd hn (lt_irrefl _)
  · rfl
  · have hdom := domSeq_dom α {β} (by simpa using hgt) (fun _ ↦ 1)
    simp only [Finset.sum_singleton, Nat.cast_one, one_mul, hEq] at hdom
    obtain ⟨n, hn⟩ := hdom.exists
    exact absurd hn (lt_irrefl _)

/-! ### Section 3: The subgroup `amzGroup ≤ ℤ^ω` (AMZ Theorem 3.3) -/

/-- The subgroup `Q = {z ∈ ℤ^ω | z =* 0}` of eventually zero integer sequences. -/
def finSuppSubgroup : AddSubgroup (ℕ → ℤ) where
  carrier := {z : ℕ → ℤ | ∀ᶠ n in atTop, z n = 0}
  zero_mem' := Eventually.of_forall fun _ ↦ rfl
  add_mem' {a b} ha hb := by
    filter_upwards [ha, hb] with n han hbn
    simp [han, hbn]
  neg_mem' {a} ha := by
    filter_upwards [ha] with n han
    simp [han]

/-- **The Agostini–Medini–Zdomskyy $\lambda$-group** `X = Q + ⟨{f_α : α < 𝔟}⟩ ≤ ℤ^ω`. -/
def amzGroup : AddSubgroup (ℕ → ℤ) :=
  finSuppSubgroup ⊔ (Finsupp.linearCombination ℤ domSeq).range.toAddSubgroup

theorem domSeq_mem_amzGroup (α : Iio boundingNumber.ord) : domSeq α ∈ amzGroup := by
  refine AddSubgroup.mem_sup_right ?_
  exact ⟨Finsupp.single α 1, by simp⟩

theorem finSuppSubgroup_le_amzGroup : finSuppSubgroup ≤ amzGroup :=
  le_sup_left

/-- Every element of `amzGroup` decomposes as `q + ∑ α, c α • domSeq α` with `q ∈ Q`. -/
theorem mem_amzGroup_iff (z : ℕ → ℤ) :
    z ∈ amzGroup ↔ ∃ q ∈ finSuppSubgroup, ∃ c : Iio boundingNumber.ord →₀ ℤ,
      z = q + Finsupp.linearCombination ℤ domSeq c := by
  rw [amzGroup, AddSubgroup.mem_sup]
  constructor
  · rintro ⟨q, hq, _, ⟨c, rfl⟩, rfl⟩
    exact ⟨q, hq, c, rfl⟩
  · rintro ⟨q, hq, c, rfl⟩
    exact ⟨q, hq, _, ⟨c, rfl⟩, rfl⟩

/-- `amzGroup` is dense in `ℕ → ℤ` (since `Q ⊆ amzGroup` is dense). -/
theorem amzGroup_dense : Dense (amzGroup : Set (ℕ → ℤ)) := by
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  rw [isOpen_pi_iff] at hUo
  obtain ⟨I, V, hV, hsub⟩ := hUo x hxU
  classical
  let q : ℕ → ℤ := fun n ↦ if n ∈ I then x n else 0
  have hqQ : q ∈ finSuppSubgroup := by
    change ∀ᶠ n in atTop, q n = 0
    by_cases hIe : I.Nonempty
    · filter_upwards [eventually_gt_atTop (I.max' hIe)] with n hn
      have hnot : n ∉ I := fun hmem ↦ (Finset.le_max' I n hmem).not_gt hn
      simp [q, hnot]
    · rw [Finset.not_nonempty_iff_eq_empty] at hIe
      exact Eventually.of_forall fun n ↦ by simp [q, hIe]
  refine ⟨q, hsub fun i hi ↦ ?_, finSuppSubgroup_le_amzGroup hqQ⟩
  have hqi : q i = x i := by simp [q, Finset.mem_coe.mp hi]
  rw [hqi]
  exact (hV i hi).2

/-- `finSuppSubgroup` is countable. -/
theorem finSuppSubgroup_countable : (finSuppSubgroup : Set (ℕ → ℤ)).Countable := by
  classical
  let toFin : finSuppSubgroup → Σ N : ℕ, Fin N → ℤ := fun z ↦
    let N := Nat.find (eventually_atTop.mp z.property)
    ⟨N, fun i ↦ z.val i.val⟩
  have h_inj : Function.Injective toFin := by
    intro a b hEq
    have hN : Nat.find (eventually_atTop.mp a.property) =
        Nat.find (eventually_atTop.mp b.property) := congrArg Sigma.fst hEq
    apply Subtype.ext
    ext n
    by_cases hn : n < Nat.find (eventually_atTop.mp a.property)
    · have hfn := congrArg (fun p : Σ N : ℕ, Fin N → ℤ ↦
          if h : n < p.1 then p.2 ⟨n, h⟩ else 0) hEq
      have hn' : n < Nat.find (eventually_atTop.mp b.property) := hN ▸ hn
      simpa [toFin, hn, hn'] using hfn
    · have ha0 : a.val n = 0 := Nat.find_spec (eventually_atTop.mp a.property) n (not_lt.mp hn)
      have hb0 : b.val n = 0 :=
        Nat.find_spec (eventually_atTop.mp b.property) n (hN ▸ not_lt.mp hn)
      rw [ha0, hb0]
  exact Set.countable_coe_iff.mp (Function.Injective.countable h_inj)

/-- `amzGroup` has cardinality `𝔟`. -/
theorem amzGroup_card : #(amzGroup : Set (ℕ → ℤ)) = boundingNumber := by
  apply Cardinal.lift_inj.{0, 1}.mp
  apply le_antisymm
  · let Φ : finSuppSubgroup × (Iio boundingNumber.ord →₀ ℤ) → ULift.{1, 0} amzGroup :=
      fun p ↦ ULift.up ⟨p.1.val + Finsupp.linearCombination ℤ domSeq p.2,
        (mem_amzGroup_iff _).mpr ⟨p.1.val, p.1.property, p.2, rfl⟩⟩
    have hΦ_surj : Function.Surjective Φ := by
      rintro ⟨⟨z, hz⟩⟩
      obtain ⟨q, hq, c, rfl⟩ := (mem_amzGroup_iff z).mp hz
      exact ⟨(⟨q, hq⟩, c), rfl⟩
    have h1 : Cardinal.lift.{1, 0} #(amzGroup : Set (ℕ → ℤ)) ≤
        #(finSuppSubgroup × (Iio boundingNumber.ord →₀ ℤ)) := by
      simpa [Cardinal.mk_uLift] using Cardinal.mk_le_of_surjective hΦ_surj
    have hQ : Cardinal.lift.{1, 0} #finSuppSubgroup ≤ ℵ₀ := by
      simpa [Cardinal.lift_aleph0] using
        Cardinal.lift_le.{1, 0}.mpr
          (Cardinal.le_aleph0_iff_set_countable.mpr finSuppSubgroup_countable)
    classical
    let graph : (Iio boundingNumber.ord →₀ ℤ) → Finset (Iio boundingNumber.ord × ℤ) :=
      fun c ↦ c.support.image fun α ↦ (α, c α)
    have hgraph_inj : Function.Injective graph := by
      intro c₁ c₂ hEq
      ext α
      by_cases h1 : α ∈ c₁.support
      · have hmem : (α, c₁ α) ∈ graph c₂ := hEq ▸ Finset.mem_image_of_mem _ h1
        obtain ⟨β, -, hβ⟩ := Finset.mem_image.mp hmem
        have hαβ : β = α := (Prod.mk.inj hβ).1
        rw [← (Prod.mk.inj hβ).2, hαβ]
      · have hc₁ : c₁ α = 0 := Finsupp.notMem_support_iff.mp h1
        by_cases h2 : α ∈ c₂.support
        · have hmem : (α, c₂ α) ∈ graph c₁ := hEq.symm ▸ Finset.mem_image_of_mem _ h2
          obtain ⟨β, hβ, hEq'⟩ := Finset.mem_image.mp hmem
          exact absurd ((Prod.mk.inj hEq').1 ▸ hβ) h1
        · rw [hc₁, Finsupp.notMem_support_iff.mp h2]
    have hlt0 : ℵ₀ < Cardinal.lift.{1, 0} boundingNumber := by
      simpa [Cardinal.lift_aleph0] using Cardinal.lift_lt.{0, 1}.mpr aleph0_lt_boundingNumber
    have hord_card : #(Iio boundingNumber.ord) = Cardinal.lift.{1, 0} boundingNumber := by
      rw [Ordinal.cardinalMk_Iio, Cardinal.card_ord]
    have hprod_card : #(Iio boundingNumber.ord × ℤ) = Cardinal.lift.{1, 0} boundingNumber := by
      rw [Cardinal.mk_prod, Cardinal.lift_uzero, hord_card, Cardinal.mk_int,
        Cardinal.lift_aleph0]
      exact Cardinal.mul_eq_left hlt0.le hlt0.le Cardinal.aleph0_ne_zero
    have hinf_prod : Infinite (Iio boundingNumber.ord × ℤ) := by
      rw [← Cardinal.aleph0_le_mk_iff, hprod_card]
      exact hlt0.le
    have hFinsupp : #(Iio boundingNumber.ord →₀ ℤ) ≤ Cardinal.lift.{1, 0} boundingNumber := by
      calc #(Iio boundingNumber.ord →₀ ℤ)
          ≤ #(Finset (Iio boundingNumber.ord × ℤ)) := Cardinal.mk_le_of_injective hgraph_inj
        _ = #(Iio boundingNumber.ord × ℤ) := @Cardinal.mk_finset_of_infinite _ hinf_prod
        _ = Cardinal.lift.{1, 0} boundingNumber := hprod_card
    calc Cardinal.lift.{1, 0} #(amzGroup : Set (ℕ → ℤ))
        ≤ #(finSuppSubgroup × (Iio boundingNumber.ord →₀ ℤ)) := h1
      _ = Cardinal.lift.{1, 0} #finSuppSubgroup * #(Iio boundingNumber.ord →₀ ℤ) := by
            rw [Cardinal.mk_prod, Cardinal.lift_uzero]
      _ ≤ ℵ₀ * Cardinal.lift.{1, 0} boundingNumber := mul_le_mul' hQ hFinsupp
      _ = Cardinal.lift.{1, 0} boundingNumber :=
            Cardinal.mul_eq_right hlt0.le hlt0.le Cardinal.aleph0_ne_zero
  · have hord_card : #(Iio boundingNumber.ord) = Cardinal.lift.{1, 0} boundingNumber := by
      rw [Ordinal.cardinalMk_Iio, Cardinal.card_ord]
    rw [← hord_card, ← Cardinal.mk_uLift]
    exact Cardinal.mk_le_of_injective
      (f := fun α ↦ ULift.up (⟨domSeq α, domSeq_mem_amzGroup α⟩ : amzGroup))
      fun α β h ↦ domSeq_injective (Subtype.mk.inj (ULift.up.inj h))

/-- Key domination estimate of AMZ Theorem 3.3 (the Claim):
1. If `z = q + ∑ c_β f_β` has all `β ∈ c.support` strictly below `δ`, then `|z| ≤* f_δ`.
2. If `z = q + ∑ c_β f_β` has `c.support` nonempty with maximum `α > δ`, then `f_δ <* |z|`. -/
private theorem abs_le_domSeq_of_support_lt {q : ℕ → ℤ} (hq : q ∈ finSuppSubgroup)
    {c : Iio boundingNumber.ord →₀ ℤ} {δ : Iio boundingNumber.ord}
    (hlt : ∀ β ∈ c.support, β < δ) :
    ∀ᶠ n in atTop, |(q + Finsupp.linearCombination ℤ domSeq c) n| ≤ domSeq δ n := by
  have hdom := domSeq_dom δ c.support hlt (fun β ↦ (c β).natAbs)
  filter_upwards [hq, hdom] with n hqn hn
  simp only [Pi.add_apply, hqn, zero_add, Finsupp.linearCombination_apply, Finsupp.sum,
    Finset.sum_apply, zsmul_eq_mul]
  have htri : |∑ β ∈ c.support, c β * domSeq β n| ≤
      ∑ β ∈ c.support, |c β * domSeq β n| := Finset.abs_sum_le_sum_abs _ _
  have heq : ∑ β ∈ c.support, |c β * domSeq β n| =
      ∑ β ∈ c.support, ((c β).natAbs : ℤ) * domSeq β n := by
    refine Finset.sum_congr rfl fun β _ ↦ ?_
    rw [abs_mul, abs_of_pos (domSeq_pos β n), Int.natCast_natAbs]
  exact (htri.trans_eq heq).trans hn.le

private theorem domSeq_lt_abs_of_max_gt {q : ℕ → ℤ} (hq : q ∈ finSuppSubgroup)
    {c : Iio boundingNumber.ord →₀ ℤ} (hne : c.support.Nonempty) {δ : Iio boundingNumber.ord}
    (hgt : δ < c.support.max' hne) :
    ∀ᶠ n in atTop, domSeq δ n < |(q + Finsupp.linearCombination ℤ domSeq c) n| := by
  classical
  set α := c.support.max' hne
  have hα_mem : α ∈ c.support := Finset.max'_mem _ hne
  have hcα_ne : c α ≠ 0 := Finsupp.mem_support_iff.mp hα_mem
  let s := insert δ (c.support.erase α)
  have hs_lt : ∀ β ∈ s, β < α := by
    intro β hβ
    rcases Finset.mem_insert.mp hβ with rfl | hβ'
    · exact hgt
    · exact lt_of_le_of_ne (Finset.le_max' _ _ (Finset.mem_of_mem_erase hβ'))
        (Finset.ne_of_mem_erase hβ')
  let k : Iio boundingNumber.ord → ℕ :=
    fun β ↦ (if β = δ then 1 else 0) + (if β ∈ c.support.erase α then (c β).natAbs else 0)
  have hdom := domSeq_dom α s hs_lt k
  filter_upwards [hq, hdom] with n hqn hn
  have hsum_split : (q + Finsupp.linearCombination ℤ domSeq c) n =
      c α * domSeq α n + ∑ β ∈ c.support.erase α, c β * domSeq β n := by
    simp only [Pi.add_apply, hqn, zero_add, Finsupp.linearCombination_apply, Finsupp.sum,
      Finset.sum_apply, zsmul_eq_mul]
    exact (Finset.add_sum_erase c.support (fun β ↦ c β * domSeq β n) hα_mem).symm
  have hsum_le : domSeq δ n + ∑ β ∈ c.support.erase α, ((c β).natAbs : ℤ) * domSeq β n ≤
      ∑ β ∈ s, (k β : ℤ) * domSeq β n := by
    have h1 : domSeq δ n = ∑ β ∈ s, ((if β = δ then (1 : ℕ) else 0) : ℤ) * domSeq β n := by
      rw [Finset.sum_eq_single δ]
      · simp
      · intro β _ hβδ; simp [hβδ]
      · intro hnot; exact absurd (Finset.mem_insert_self δ _) hnot
    have h2 : ∑ β ∈ c.support.erase α, ((c β).natAbs : ℤ) * domSeq β n =
        ∑ β ∈ s, ((if β ∈ c.support.erase α then (c β).natAbs else 0) : ℤ) * domSeq β n := by
      rw [← Finset.sum_subset (Finset.subset_insert δ (c.support.erase α))]
      · refine Finset.sum_congr rfl fun β hβ ↦ by simp [hβ]
      · intro β _ hβnot; simp [hβnot]
    rw [h1, h2, ← Finset.sum_add_distrib]
    refine Finset.sum_le_sum fun β _ ↦ ?_
    simp only [k, Nat.cast_add, add_mul, Nat.cast_ite, Nat.cast_one, Nat.cast_zero]
    exact le_rfl
  have hrest_abs : |∑ β ∈ c.support.erase α, c β * domSeq β n| ≤
      ∑ β ∈ c.support.erase α, ((c β).natAbs : ℤ) * domSeq β n := by
    calc |∑ β ∈ c.support.erase α, c β * domSeq β n|
        ≤ ∑ β ∈ c.support.erase α, |c β * domSeq β n| := Finset.abs_sum_le_sum_abs _ _
      _ = ∑ β ∈ c.support.erase α, ((c β).natAbs : ℤ) * domSeq β n := by
          refine Finset.sum_congr rfl fun β _ ↦ ?_
          rw [abs_mul, abs_of_pos (domSeq_pos β n), Int.natCast_natAbs]
  have hlead : domSeq α n ≤ |c α * domSeq α n| := by
    rw [abs_mul, abs_of_pos (domSeq_pos α n)]
    have h1 : (1 : ℤ) ≤ |c α| := Int.one_le_abs hcα_ne
    nlinarith [domSeq_pos α n]
  have hrev := abs_sub_abs_le_abs_add (c α * domSeq α n)
    (∑ β ∈ c.support.erase α, c β * domSeq β n)
  rw [hsum_split]
  linarith

/-- **AMZ Theorem 3.3**: `amzGroup` is a $\lambda$-set (every countable subset is $G_\delta$). -/
theorem amzGroup_isLambdaSet (C : Set amzGroup) (hC : C.Countable) : IsGδ C := by
  classical
  -- For each `x ∈ C`, choose a decomposition `x.val = q_x + ∑ c_x • domSeq`.
  have hdecomp : ∀ x : C, ∃ q ∈ finSuppSubgroup, ∃ c : Iio boundingNumber.ord →₀ ℤ,
      x.val.val = q + Finsupp.linearCombination ℤ domSeq c :=
    fun x ↦ (mem_amzGroup_iff x.val.val).mp x.val.property
  choose qC hqC cC hEqC using hdecomp
  -- Collect all ordinals appearing in the supports of `cC x` for `x ∈ C`: countable set!
  let S : Set (Iio boundingNumber.ord) := ⋃ x : C, (cC x).support
  have hS_cnt : S.Countable := by
    have : Countable C := hC.to_subtype
    exact countable_iUnion fun x ↦ (cC x).support.countable_toSet
  obtain ⟨δ, hδ⟩ := exists_upper_bound_Iio_boundingNumber hS_cnt
  -- Define the `G_δ` set `G = {z ∈ ℤ^ω | ∀ N, ∃ n ≥ N, |z n| ≤ domSeq δ n}` in `ℕ → ℤ`.
  let G : Set (ℕ → ℤ) := ⋂ N : ℕ, ⋃ n ≥ N, {z : ℕ → ℤ | |z n| ≤ domSeq δ n}
  have hG_gd : IsGδ G := .iInter_of_isOpen fun N ↦ isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ by
    have hEq : {z : ℕ → ℤ | |z n| ≤ domSeq δ n} =
        (fun z : ℕ → ℤ ↦ z n) ⁻¹' {k : ℤ | |k| ≤ domSeq δ n} := rfl
    rw [hEq]
    exact (isOpen_discrete _).preimage (continuous_apply n)
  -- `Subtype.val '' C ⊆ amzGroup ∩ G`.
  have hC_sub : (Subtype.val '' C : Set (ℕ → ℤ)) ⊆ (amzGroup : Set (ℕ → ℤ)) ∩ G := by
    rintro _ ⟨x, hxC, rfl⟩
    refine ⟨x.property, mem_iInter.mpr fun N ↦ ?_⟩
    have hlt : ∀ β ∈ (cC ⟨x, hxC⟩).support, β < δ := fun β hβ ↦
      hδ β (mem_iUnion.mpr ⟨⟨x, hxC⟩, hβ⟩)
    have hle := abs_le_domSeq_of_support_lt (hqC ⟨x, hxC⟩) hlt
    rw [← hEqC ⟨x, hxC⟩] at hle
    obtain ⟨M, hM⟩ := eventually_atTop.mp hle
    exact mem_iUnion₂.mpr ⟨max N M, le_max_left N M, hM (max N M) (le_max_right N M)⟩
  -- `#(amzGroup ∩ G) < 𝔟`: every `y ∈ amzGroup ∩ G` has a decomposition with support `⊆ Iic δ`.
  have hXG_card : #((amzGroup : Set (ℕ → ℤ)) ∩ G : Set (ℕ → ℤ)) < boundingNumber := by
    let Y := ((amzGroup : Set (ℕ → ℤ)) ∩ G : Set (ℕ → ℤ))
    let A := {β : Iio boundingNumber.ord // β ≤ δ}
    let Ψ : finSuppSubgroup × (A →₀ ℤ) → (ℕ → ℤ) :=
      fun p ↦ p.1.val + Finsupp.linearCombination ℤ (fun β : A ↦ domSeq β.val) p.2
    have hY_sub : Y ⊆ range Ψ := by
      intro y ⟨hyX, hyG⟩
      obtain ⟨q, hq, c, rfl⟩ := (mem_amzGroup_iff y).mp hyX
      have hle_δ : ∀ β ∈ c.support, β ≤ δ := by
        by_contra! hnot
        obtain ⟨β₀, hβ₀, hδβ₀⟩ := hnot
        have hne : c.support.Nonempty := ⟨β₀, hβ₀⟩
        have hgt : δ < c.support.max' hne := hδβ₀.trans_le (Finset.le_max' _ _ hβ₀)
        have hstrict := domSeq_lt_abs_of_max_gt hq hne hgt
        obtain ⟨N, hN⟩ := eventually_atTop.mp hstrict
        obtain ⟨n, hnN, hnle⟩ := mem_iUnion₂.mp (mem_iInter.mp hyG N)
        exact (hN n hnN).not_ge hnle
      let emb : {x : Iio boundingNumber.ord // x ∈ c.support} ↪ A :=
        ⟨fun x ↦ ⟨x.val, hle_δ x.val x.property⟩, fun _ _ h ↦ Subtype.ext (Subtype.mk.inj h)⟩
      let sA : Finset A := c.support.attach.map emb
      let cA : A →₀ ℤ := Finsupp.onFinset sA (fun β ↦ c β.val) (fun β hβ ↦
        Finset.mem_map.mpr ⟨⟨β.val, Finsupp.mem_support_iff.mpr hβ⟩, Finset.mem_attach _ _, rfl⟩)
      refine ⟨(⟨q, hq⟩, cA), ?_⟩
      dsimp only [Ψ]
      congr 1
      ext n
      simp only [Finsupp.linearCombination_apply, Finsupp.sum, Finset.sum_apply, zsmul_eq_mul,
        Pi.mul_apply, Pi.intCast_apply]
      have h1 : (cA.sum fun β v ↦ v * domSeq β.val n) =
          ∑ β ∈ sA, cA β * domSeq β.val n :=
        Finsupp.sum_of_support_subset cA (fun β hβ ↦ by
          have hc0 : c β.val ≠ 0 := by simpa [cA] using Finsupp.mem_support_iff.mp hβ
          exact Finset.mem_map.mpr
            ⟨⟨β.val, Finsupp.mem_support_iff.mpr hc0⟩, Finset.mem_attach _ _, rfl⟩) _
          (fun _ _ ↦ by simp)
      change (cA.sum fun β v ↦ v * domSeq β.val n) = ∑ β ∈ c.support, c β * domSeq β n
      rw [h1, Finset.sum_map, ← Finset.sum_attach c.support (fun β ↦ c β * domSeq β n)]
      refine Finset.sum_congr rfl fun x _ ↦ by
        have hemb : (emb x).val = x.val := rfl
        simp [cA, hemb]
    have hA_card : #A < Cardinal.lift.{1, 0} boundingNumber := by
      have h1 : #A ≤ #(Iio (Order.succ δ.val)) := by
        refine Cardinal.mk_le_of_injective (f := fun x : A ↦
          ⟨x.val.val, Order.lt_succ_of_le (show x.val.val ≤ δ.val from x.property)⟩) ?_
        intro a b hab
        exact Subtype.ext (Subtype.ext (Subtype.mk.inj hab))
      have h2 : #(Iio (Order.succ δ.val)) < Cardinal.lift.{1, 0} boundingNumber := by
        rw [Ordinal.cardinalMk_Iio, Cardinal.lift_lt]
        exact Cardinal.lt_ord.mp
          ((Cardinal.isSuccLimit_ord aleph0_lt_boundingNumber.le).succ_lt δ.property)
      exact h1.trans_lt h2
    have hlt0 : ℵ₀ < Cardinal.lift.{1, 0} boundingNumber := by
      simpa [Cardinal.lift_aleph0] using Cardinal.lift_lt.{0, 1}.mpr aleph0_lt_boundingNumber
    have hFinsupp_card : #(A →₀ ℤ) < Cardinal.lift.{1, 0} boundingNumber := by
      let graph : (A →₀ ℤ) → Finset (A × ℤ) := fun c ↦ c.support.image fun a ↦ (a, c a)
      have hgraph_inj : Function.Injective graph := by
        intro c₁ c₂ hEq
        ext a
        by_cases h1 : a ∈ c₁.support
        · have hmem : (a, c₁ a) ∈ graph c₂ := hEq ▸ Finset.mem_image_of_mem _ h1
          obtain ⟨b, -, hb⟩ := Finset.mem_image.mp hmem
          have hab : b = a := (Prod.mk.inj hb).1
          rw [← (Prod.mk.inj hb).2, hab]
        · have hc₁ : c₁ a = 0 := Finsupp.notMem_support_iff.mp h1
          by_cases h2 : a ∈ c₂.support
          · have hmem : (a, c₂ a) ∈ graph c₁ := hEq.symm ▸ Finset.mem_image_of_mem _ h2
            obtain ⟨b, hb, hEq'⟩ := Finset.mem_image.mp hmem
            exact absurd ((Prod.mk.inj hEq').1 ▸ hb) h1
          · rw [hc₁, Finsupp.notMem_support_iff.mp h2]
      have hprod : #(A × ℤ) < Cardinal.lift.{1, 0} boundingNumber := by
        rw [Cardinal.mk_prod, Cardinal.lift_uzero, Cardinal.mk_int, Cardinal.lift_aleph0]
        exact Cardinal.mul_lt_of_lt hlt0.le hA_card hlt0
      have hfin : #(Finset (A × ℤ)) ≤ max #(A × ℤ) ℵ₀ := by
        by_cases hinf : Infinite (A × ℤ)
        · rw [Cardinal.mk_finset_of_infinite]; exact le_max_left _ _
        · rw [not_infinite_iff_finite] at hinf
          let : Fintype (A × ℤ) := Fintype.ofFinite (A × ℤ)
          exact (Cardinal.lt_aleph0_of_finite _).le.trans (le_max_right _ _)
      exact ((Cardinal.mk_le_of_injective hgraph_inj).trans hfin).trans_lt (max_lt hprod hlt0)
    have hQ : Cardinal.lift.{1, 0} #finSuppSubgroup ≤ ℵ₀ := by
      simpa [Cardinal.lift_aleph0] using
        Cardinal.lift_le.{1, 0}.mpr
          (Cardinal.le_aleph0_iff_set_countable.mpr finSuppSubgroup_countable)
    have hprod_lt : #(finSuppSubgroup × (A →₀ ℤ)) < Cardinal.lift.{1, 0} boundingNumber := by
      rw [Cardinal.mk_prod, Cardinal.lift_uzero]
      exact Cardinal.mul_lt_of_lt hlt0.le (hQ.trans_lt hlt0) hFinsupp_card
    apply Cardinal.lift_lt.{0, 1}.mp
    have hle_ran : Cardinal.lift.{1, 0} #Y ≤ #(finSuppSubgroup × (A →₀ ℤ)) := by
      have h1 : Cardinal.lift.{1, 0} #Y ≤ Cardinal.lift.{1, 0} #(range Ψ) :=
        Cardinal.lift_le.mpr (Cardinal.mk_le_mk_of_subset hY_sub)
      have h2 : Cardinal.lift.{1, 0} #(range Ψ) ≤ #(finSuppSubgroup × (A →₀ ℤ)) := by
        rw [← Cardinal.mk_uLift]
        exact Cardinal.mk_le_of_surjective (f := fun p ↦ ULift.up (⟨Ψ p, p, rfl⟩ : range Ψ))
          (by rintro ⟨⟨_, p, rfl⟩⟩; exact ⟨p, rfl⟩)
      exact h1.trans h2
    exact hle_ran.trans_lt hprod_lt
  -- Apply Rothberger's Lemma to `Y = amzGroup ∩ G`!
  obtain ⟨G', hG'_gd, hEqG'⟩ :=
    rothberger_isGδ_of_cardinal_lt_boundingNumber hXG_card hC_sub (hC.image Subtype.val)
  have hC_pre : C = Subtype.val ⁻¹' (G ∩ G') := by
    ext x
    constructor
    · intro hxC
      have hmem : x.val ∈ ((amzGroup : Set (ℕ → ℤ)) ∩ G) ∩ G' :=
        hEqG' ▸ ⟨x, hxC, rfl⟩
      exact ⟨hmem.1.2, hmem.2⟩
    · rintro ⟨hxG, hxG'⟩
      have hmem : x.val ∈ Subtype.val '' C := hEqG'.symm ▸ ⟨⟨x.property, hxG⟩, hxG'⟩
      obtain ⟨y, hyC, hyEq⟩ := hmem
      exact Subtype.ext hyEq ▸ hyC
  rw [hC_pre]
  exact (hG_gd.inter hG'_gd).preimage continuous_subtypeVal

/-- `amzGroup` has no isolated points (it is crowded). -/
theorem amzGroup_no_isolated (x : amzGroup) : ¬ IsOpen ({x} : Set amzGroup) := by
  intro hopen
  obtain ⟨U, hUo, hUeq⟩ := isOpen_induced_iff.mp hopen
  have hxU : x.val ∈ U := by
    have : x ∈ Subtype.val ⁻¹' U := hUeq.symm ▸ mem_singleton x
    exact this
  rw [isOpen_pi_iff] at hUo
  obtain ⟨I, V, hV, hsub⟩ := hUo x.val hxU
  -- Pick `m ∉ I` and perturb `x` at coordinate `m` by `1`: stays in `amzGroup ∩ U`!
  obtain ⟨m, hmI⟩ := (infinite_univ.sdiff I.finite_toSet).nonempty
  have hm_not : m ∉ I := hmI.2
  let e_m : ℕ → ℤ := fun n ↦ if n = m then 1 else 0
  have he_m : e_m ∈ finSuppSubgroup := by
    change ∀ᶠ n in atTop, e_m n = 0
    filter_upwards [eventually_gt_atTop m] with n hn
    simp [e_m, ne_of_gt hn]
  let y : amzGroup := ⟨x.val + e_m, amzGroup.add_mem x.property (finSuppSubgroup_le_amzGroup he_m)⟩
  have hyU : y.val ∈ U := hsub fun i hi ↦ by
    have him : i ≠ m := fun h ↦ hm_not (h ▸ hi)
    simpa [y, e_m, him] using (hV i hi).2
  have hyx : y = x := by
    have : y ∈ ({x} : Set amzGroup) := hUeq ▸ (show y ∈ Subtype.val ⁻¹' U from hyU)
    exact this
  have h0 : (y.val m : ℤ) = x.val m := congrArg (fun z : amzGroup ↦ z.val m) hyx
  simp only [y, Pi.add_apply, e_m, ↓reduceIte] at h0
  omega

/-- `amzGroup` is NOT a Baire space (every crowded separable $\lambda$-set is meager). -/
theorem amzGroup_not_baireSpace : ¬ BaireSpace amzGroup := by
  intro hBaire
  -- `D = {x : amzGroup | x.val ∈ finSuppSubgroup}` is countable and dense in `amzGroup`.
  let D : Set amzGroup := {x : amzGroup | x.val ∈ finSuppSubgroup}
  have hD_cnt : D.Countable :=
    finSuppSubgroup_countable.preimage Subtype.val_injective
  have hD_dense : Dense D := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    obtain ⟨U₀, hU₀o, hU₀eq⟩ := isOpen_induced_iff.mp hUo
    have hxU₀ : x.val ∈ U₀ := by
      have : x ∈ Subtype.val ⁻¹' U₀ := hU₀eq ▸ hxU
      exact this
    rw [isOpen_pi_iff] at hU₀o
    obtain ⟨I, V, hV, hsub⟩ := hU₀o x.val hxU₀
    classical
    let q : ℕ → ℤ := fun n ↦ if n ∈ I then x.val n else 0
    have hqQ : q ∈ finSuppSubgroup := by
      change ∀ᶠ n in atTop, q n = 0
      by_cases hIe : I.Nonempty
      · filter_upwards [eventually_gt_atTop (I.max' hIe)] with n hn
        have hnot : n ∉ I := fun hmem ↦ (Finset.le_max' I n hmem).not_gt hn
        simp [q, hnot]
      · rw [Finset.not_nonempty_iff_eq_empty] at hIe
        exact Eventually.of_forall fun n ↦ by simp [q, hIe]
    refine ⟨⟨q, finSuppSubgroup_le_amzGroup hqQ⟩, ?_, hqQ⟩
    rw [← hU₀eq]
    refine hsub fun i hi ↦ ?_
    have hqi : q i = x.val i := by simp [q, Finset.mem_coe.mp hi]
    change q i ∈ V i
    rw [hqi]
    exact (hV i hi).2
  have hD_gd : IsGδ D := amzGroup_isLambdaSet D hD_cnt
  -- `Dᶜ` is a countable union of closed sets with empty interior (since `D` is dense), hence
  -- `D` is residual, and `D` itself is a countable union of closed nowhere dense singletons.
  -- Equivalently, `⋂ x ∈ D, {x}ᶜ` is a countable intersection of dense open sets, so by Baire
  -- `(⋂ x ∈ D, {x}ᶜ) ∩ D` would be dense (hence nonempty), contradiction!
  have hD_open_compl : ∀ x : amzGroup, IsOpen ({x}ᶜ : Set amzGroup) :=
    fun x ↦ isClosed_singleton.isOpen_compl
  have hD_dense_compl : ∀ x : amzGroup, Dense ({x}ᶜ : Set amzGroup) := by
    intro x
    rw [dense_iff_inter_open]
    intro U hUo ⟨y, hyU⟩
    by_cases hyx : y = x
    · subst hyx
      by_contra! hdisj
      have hU_eq : U = {y} := by
        ext z
        constructor
        · intro hzU
          by_contra hzy
          have : z ∈ U ∩ {y}ᶜ := ⟨hzU, hzy⟩
          rw [hdisj] at this
          exact this
        · rintro rfl; exact hyU
      exact amzGroup_no_isolated y (hU_eq ▸ hUo)
    · exact ⟨y, hyU, hyx⟩
  -- Write `D = ⋂ k : ℕ, U k` with each `U k` open and dense.
  obtain ⟨𝒮, h𝒮o, h𝒮cnt, h𝒮eq⟩ := hD_gd
  have hS_dense : ∀ V ∈ 𝒮, Dense V := fun V hV ↦
    hD_dense.mono (h𝒮eq ▸ sInter_subset_of_mem hV)
  -- Take the countable family `ℱ = 𝒮 ∪ (fun x ↦ {x}ᶜ) '' D` of dense open sets!
  let ℱ : Set (Set amzGroup) := 𝒮 ∪ (fun x : amzGroup ↦ ({x}ᶜ : Set amzGroup)) '' D
  have hℱ_cnt : ℱ.Countable := h𝒮cnt.union (hD_cnt.image _)
  have hℱ_open : ∀ V ∈ ℱ, IsOpen V := by
    rintro V (hV | ⟨x, -, rfl⟩)
    · exact h𝒮o V hV
    · exact hD_open_compl x
  have hℱ_dense : ∀ V ∈ ℱ, Dense V := by
    rintro V (hV | ⟨x, -, rfl⟩)
    · exact hS_dense V hV
    · exact hD_dense_compl x
  have hInter_dense : Dense (⋂₀ ℱ) := dense_sInter_of_isOpen hℱ_open hℱ_cnt hℱ_dense
  have : Nonempty amzGroup := ⟨0⟩
  obtain ⟨x, hx⟩ := hInter_dense.nonempty
  have hxD : x ∈ D := by
    rw [h𝒮eq]
    exact fun V hV ↦ hx V (Or.inl hV)
  exact hx ({x}ᶜ) (Or.inr ⟨x, hxD, rfl⟩) rfl

/-- `amzGroup` is NOT a Polish space (since every Polish space is Baire). -/
theorem amzGroup_not_polish : ¬ PolishSpace amzGroup := fun _ ↦
  amzGroup_not_baireSpace inferInstance

/-- `amzGroup` is NOT locally precompact (no neighbourhood of `0` can be covered by finitely many
translates of every smaller neighbourhood of `0`). -/
theorem amzGroup_not_locallyPrecompact :
    ¬ ∃ U ∈ 𝓝 (0 : amzGroup), ∀ V ∈ 𝓝 (0 : amzGroup),
      ∃ F : Finset amzGroup, U ⊆ ⋃ a ∈ F, (fun x ↦ a + x) '' V := by
  rintro ⟨U, hU, hpre⟩
  obtain ⟨W, hWU, hWo, h0W⟩ := mem_nhds_iff.mp hU
  obtain ⟨W₀, hW₀o, hW₀eq⟩ := isOpen_induced_iff.mp hWo
  have h0W₀ : (0 : ℕ → ℤ) ∈ W₀ := by
    have : (0 : amzGroup) ∈ Subtype.val ⁻¹' W₀ := hW₀eq ▸ h0W
    exact this
  rw [isOpen_pi_iff] at hW₀o
  obtain ⟨I, V₀, hV₀, hsub₀⟩ := hW₀o 0 h0W₀
  obtain ⟨m, hmI⟩ := (infinite_univ.sdiff I.finite_toSet).nonempty
  have hm_not : m ∉ I := hmI.2
  -- Take the open neighbourhood `V = {x ∈ amzGroup | x.val m = 0}` of `0`.
  let V : Set amzGroup := {x : amzGroup | x.val m = 0}
  have hV_nhds : V ∈ 𝓝 (0 : amzGroup) := by
    have hVo : IsOpen V := by
      change IsOpen (Subtype.val ⁻¹' ((fun p : ℕ → ℤ ↦ p m) ⁻¹' ({0} : Set ℤ)))
      exact ((isOpen_discrete ({0} : Set ℤ)).preimage (continuous_apply m)).preimage
        continuous_subtypeVal
    exact hVo.mem_nhds rfl
  obtain ⟨F, hF⟩ := hpre V hV_nhds
  -- Pick `k : ℤ` not in `{a.val m | a ∈ F}` (since `ℤ` is infinite).
  obtain ⟨k, hk⟩ := (infinite_univ.sdiff (F.image fun a : amzGroup ↦ a.val m).finite_toSet).nonempty
  let z : ℕ → ℤ := fun n ↦ if n = m then k else 0
  have hzQ : z ∈ finSuppSubgroup := by
    change ∀ᶠ n in atTop, z n = 0
    filter_upwards [eventually_gt_atTop m] with n hn
    simp [z, ne_of_gt hn]
  let zx : amzGroup := ⟨z, finSuppSubgroup_le_amzGroup hzQ⟩
  have hzxU : zx ∈ U := by
    apply hWU
    rw [← hW₀eq]
    exact hsub₀ fun i hi ↦ by
      have him : i ≠ m := fun h ↦ hm_not (h ▸ hi)
      simpa [zx, z, him] using (hV₀ i hi).2
  obtain ⟨a, haF, v, hvV, hEq⟩ := mem_iUnion₂.mp (hF hzxU)
  have hm_eq : a.val m + v.val m = k := by
    have h1 := congrArg (fun w : amzGroup ↦ w.val m) hEq
    simpa [zx, z] using h1
  have hv0 : v.val m = 0 := hvV
  rw [hv0, add_zero] at hm_eq
  exact hk.2 (Finset.mem_image.mpr ⟨a, haF, hm_eq⟩)

/-! ### Section 4: Uncountable displacement in crowded Baire CDH groups (AMZ Lemma 4.2) -/

/-- **AMZ Lemma 4.2**: Let `G` be a crowded Baire separable $T_1$ countable dense homogeneous
topological group. Then there exists a homeomorphism `h : G ≃ₜ G` such that `(h - id)[G]` is
uncountable. -/
theorem exists_homeo_sub_id_uncountable {G : Type*} [TopologicalSpace G] [AddGroup G]
    [IsTopologicalAddGroup G] [TopologicalSpace.SeparableSpace G] [T1Space G] [BaireSpace G]
    [CountableDenseHomogeneousSpace G] [Nonempty G]
    (hcrowded : ∀ x : G, ¬ IsOpen ({x} : Set G)) :
    ∃ h : G ≃ₜ G, ¬ (range fun x : G ↦ h x - x).Countable := by
  -- Step 1: Fix a countable dense subgroup `D` of `G`.
  obtain ⟨S, hS_cnt, hS_dense⟩ := TopologicalSpace.exists_countable_dense G
  let D : AddSubgroup G := AddSubgroup.closure S
  have hD_cnt : (D : Set G).Countable := by
    -- `AddSubgroup.closure S` is countable when `S` is countable.
    have hEq : (D : Set G) = ⋃ l : List (S ⊕ S),
        {(l.map fun s ↦ Sum.elim Subtype.val (fun x ↦ -x.val) s).sum} := by
      ext x
      constructor
      · intro hx
        refine AddSubgroup.closure_induction (p := fun y _ ↦ y ∈ ⋃ l : List (S ⊕ S),
            {(l.map fun s ↦ Sum.elim Subtype.val (fun z ↦ -z.val) s).sum})
          (fun y hy ↦ mem_iUnion.mpr ⟨[Sum.inl ⟨y, hy⟩], by simp⟩)
          (mem_iUnion.mpr ⟨[], by simp⟩)
          (fun a b _ _ iha ihb ↦ by
            obtain ⟨la, rfl⟩ := mem_iUnion.mp iha
            obtain ⟨lb, rfl⟩ := mem_iUnion.mp ihb
            exact mem_iUnion.mpr ⟨la ++ lb, by simp⟩)
          (fun _ _ iha ↦ by
            obtain ⟨la, rfl⟩ := mem_iUnion.mp iha
            refine mem_iUnion.mpr ⟨(la.reverse.map Sum.swap), ?_⟩
            have hrev : ∀ l : List (S ⊕ S),
                -(l.map fun s ↦ Sum.elim Subtype.val (fun z ↦ -z.val) s).sum =
                ((l.reverse.map Sum.swap).map
                  fun s ↦ Sum.elim Subtype.val (fun z ↦ -z.val) s).sum := by
              intro l
              induction l with
              | nil => simp
              | cons s t ih =>
                simp only [List.reverse_cons, List.map_append, List.map_cons,
                  List.sum_append, List.sum_cons, neg_add_rev]
                rw [ih]
                cases s <;> simp
            exact hrev la)
          hx
      · intro hx
        obtain ⟨l, rfl⟩ := mem_iUnion.mp hx
        clear hx
        induction l with
        | nil => exact D.zero_mem
        | cons s t ih =>
          simp only [List.map_cons, List.sum_cons]
          refine D.add_mem ?_ ih
          cases s with
          | inl a => exact AddSubgroup.subset_closure a.property
          | inr a => exact D.neg_mem (AddSubgroup.subset_closure a.property)
    rw [hEq]
    have : Countable S := hS_cnt.to_subtype
    exact countable_iUnion fun _ ↦ countable_singleton _
  have hD_dense : Dense (D : Set G) := hS_dense.mono AddSubgroup.subset_closure
  -- Step 2: `G` is uncountable (a crowded Baire `T1` space is uncountable).
  have hG_unc : ¬ (univ : Set G).Countable := by
    intro hcnt
    have hopen : ∀ x : G, IsOpen ({x}ᶜ : Set G) := fun x ↦ isClosed_singleton.isOpen_compl
    have hdense : ∀ x : G, Dense ({x}ᶜ : Set G) := fun x ↦ by
      rw [dense_iff_inter_open]
      intro U hUo ⟨y, hyU⟩
      by_cases hyx : y = x
      · subst hyx
        by_contra! hdisj
        have hU_eq : U = {y} := by
          ext z
          constructor
          · intro hzU; by_contra hzy
            have : z ∈ U ∩ {y}ᶜ := ⟨hzU, hzy⟩
            rw [hdisj] at this; exact this
          · rintro rfl; exact hyU
        exact hcrowded y (hU_eq ▸ hUo)
      · exact ⟨y, hyU, hyx⟩
    have : Countable G := Set.countable_univ_iff.mp hcnt
    have hne := (dense_iInter_of_isOpen hopen hdense).nonempty
    obtain ⟨x, hx⟩ := hne
    exact (mem_iInter.mp hx x) rfl
  -- Step 3: Pick `x₀ ∈ G \ D`, set `E = x₀ + D`, and pick `h : G ≃ₜ G` with `h '' (D ∪ E) = D`.
  have hex_x₀ : ∃ x₀ : G, x₀ ∉ (D : Set G) := by
    by_contra! hall
    exact hG_unc (hD_cnt.mono fun x _ ↦ hall x)
  obtain ⟨x₀, hx₀⟩ := hex_x₀
  let E : Set G := (fun d : G ↦ x₀ + d) '' (D : Set G)
  have hDE_disj : Disjoint (D : Set G) E := by
    rw [disjoint_left]
    rintro _ hd ⟨d', hd', rfl⟩
    have : x₀ = (x₀ + d') - d' := (add_sub_cancel_right x₀ d').symm
    rw [this] at hx₀
    exact hx₀ (D.sub_mem hd hd')
  have hE_dense : Dense E := by
    have hhomeo : IsInducing (fun d : G ↦ x₀ + d) := (Homeomorph.addLeft x₀).isInducing
    exact (Homeomorph.addLeft x₀).surjective.denseRange.dense_image
      (Homeomorph.addLeft x₀).continuous hD_dense
  have hDE_cnt : ((D : Set G) ∪ E).Countable := hD_cnt.union (hD_cnt.image _)
  have hDE_dense : Dense ((D : Set G) ∪ E) := hD_dense.mono subset_union_left
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out ((D : Set G) ∪ E) (D : Set G)
    hDE_cnt hDE_dense hD_cnt hD_dense
  refine ⟨h, fun hcnt ↦ ?_⟩
  -- Step 4: If `f = h - id` has countable range, Baire category gives a nonempty open `U` on
  -- which `f` is constant, say `h z = x₁ + z` for all `z ∈ U`.
  let f : G → G := fun z ↦ h z - z
  have hf_cont : Continuous f := h.continuous.sub continuous_id
  have hclosed : ∀ y : G, IsClosed (f ⁻¹' {y}) := fun y ↦ isClosed_singleton.preimage hf_cont
  have hex_int : ∃ y ∈ range f, (interior (f ⁻¹' {y})).Nonempty := by
    by_contra! hall
    have hdense_compl : ∀ y ∈ range f, Dense (f ⁻¹' {y})ᶜ := fun y hy ↦ by
      rw [dense_iff_inter_open]
      intro U hUo ⟨z, hzU⟩
      by_contra! hdisj
      have hsub : U ⊆ f ⁻¹' {y} := fun w hwU ↦ by
        by_contra hnot
        have : w ∈ U ∩ (f ⁻¹' {y})ᶜ := ⟨hwU, hnot⟩
        rw [hdisj] at this; exact this
      have hz_int : z ∈ interior (f ⁻¹' {y}) := mem_interior.mpr ⟨U, hsub, hUo, hzU⟩
      rw [hall y hy] at hz_int
      exact hz_int
    have hInter_dense : Dense (⋂ y ∈ range f, (f ⁻¹' {y})ᶜ) := by
      have hEq : (⋂ y ∈ range f, (f ⁻¹' {y})ᶜ) = ⋂₀ ((fun y ↦ (f ⁻¹' {y})ᶜ) '' range f) := by
        ext z; simp
      rw [hEq]
      refine dense_sInter_of_isOpen ?_ (hcnt.image _) ?_
      · rintro _ ⟨y, -, rfl⟩; exact (hclosed y).isOpen_compl
      · rintro _ ⟨y, hy, rfl⟩; exact hdense_compl y hy
    obtain ⟨z, hz⟩ := hInter_dense.nonempty
    exact (mem_iInter₂.mp hz (f z) ⟨z, rfl⟩) rfl
  obtain ⟨x₁, -, U_pt, hU_pt⟩ := hex_int
  let U : Set G := interior (f ⁻¹' {x₁})
  have hUo : IsOpen U := isOpen_interior
  have hUne : U.Nonempty := ⟨U_pt, hU_pt⟩
  obtain ⟨x, hxU, hxD⟩ := (dense_iff_inter_open.mp hD_dense) U hUo hUne
  obtain ⟨y, hyU, hyE⟩ := (dense_iff_inter_open.mp hE_dense) U hUo hUne
  have hfx : h x - x = x₁ := interior_subset hxU
  have hfy : h y - y = x₁ := interior_subset hyU
  have hhxD : h x ∈ (D : Set G) := hh ▸ ⟨x, Or.inl hxD, rfl⟩
  have hhyD : h y ∈ (D : Set G) := hh ▸ ⟨y, Or.inr hyE, rfl⟩
  have hx₁D : x₁ ∈ (D : Set G) := hfx ▸ D.sub_mem hhxD hxD
  have hyD : y ∈ (D : Set G) := by
    have : y = -x₁ + h y := by
      rw [← hfy]
      simp [sub_eq_add_neg]
    rw [this]
    exact D.add_mem (D.neg_mem hx₁D) hhyD
  exact disjoint_left.mp hDE_disj hyD hyE

end TopologyByExample.AgostiniMediniZdomskyy

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.ContactRigidity
section _Consolidated_002

/-!
# Automorphisms and connectedness of the contact graph

The leaves are characterized by the property that their neighbors form a clique.
Each leaf determines its corresponding point. The induced point permutation respects
the incidence blocks, so the original incidence space determines the automorphism.

Any two points can be joined through a third point sharing a block with each of them.
Thus a predicate constant across edges is constant on the whole graph.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

public section

open Set

namespace TopologyByExample.Spaces.ContactGraph

open V

variable {M : Incidence.Model} {A : Type}

private def CliqueAt (x : V M A) : Prop :=
  ∀ y z, Touch x y → Touch x z → Touch y z

private theorem clique_leaf (x : M.G) : CliqueAt (leaf x : V M A) := by
  intro y z hy hz
  cases y <;> cases z <;> simp_all [Touch]

private theorem leaf_of_clique {v : V M A} (hv : CliqueAt v) :
    ∃ x, v = leaf x := by
  cases v with
  | leaf x => exact ⟨x, rfl⟩
  | pt x =>
    obtain ⟨s, hs⟩ := M.labels.infinite.nonempty
    have h : Touch (pt x : V M A) (block (x * s⁻¹)) := by
      simpa [Touch, mul_assoc] using hs
    exact False.elim (hv (leaf x) _ rfl h)
  | block i =>
    obtain ⟨s, hs, t, ht, hne⟩ := M.labels.infinite.nontrivial
    have h₁ : Touch (block i : V M A) (pt (i * s)) := by simpa [Touch] using hs
    have h₂ : Touch (block i : V M A) (pt (i * t)) := by simpa [Touch] using ht
    have he : i * s = i * t := hv _ _ h₁ h₂
    exact (hne (mul_left_cancel he)).elim
  | apex _ =>
    exact False.elim (hv (leaf 1) (block 1) trivial trivial)

private theorem inverse_touch (e : V M A ≃ V M A)
    (h : ∀ x y, Touch (e x) (e y) ↔ Touch x y) (x y : V M A) :
    Touch (e.symm x) (e.symm y) ↔ Touch x y := by
  simpa using (h (e.symm x) (e.symm y)).symm

private theorem map_leaf (e : V M A ≃ V M A)
    (h : ∀ x y, Touch (e x) (e y) ↔ Touch x y) (x : M.G) :
    ∃ y, e (leaf x) = leaf y := by
  apply leaf_of_clique
  intro u v
  obtain ⟨y, rfl⟩ := e.surjective u
  obtain ⟨z, rfl⟩ := e.surjective v
  exact fun hy hz ↦ (h y z).mpr (clique_leaf x y z ((h _ _).mp hy) ((h _ _).mp hz))

private theorem map_pair (e : V M A ≃ V M A)
    (h : ∀ x y, Touch (e x) (e y) ↔ Touch x y) (x : M.G) :
    ∃ y, e (pt x) = pt y ∧ e (leaf x) = leaf y := by
  obtain ⟨y, hy⟩ := map_leaf e h x
  refine ⟨y, ?_, hy⟩
  have ht : Touch (e (pt x)) (leaf y) := by
    rw [← hy]
    exact (h (pt x) (leaf x)).mpr rfl
  have hn : e (pt x) ≠ leaf y :=
    fun he ↦ by cases e.injective (he.trans hy.symm)
  obtain ⟨z, hz⟩ := exists_ne x
  have hm : ¬ Touch (e (pt x)) (e (leaf z)) := fun hu ↦ hz.symm ((h _ _).mp hu)
  revert ht hn hm
  cases e (pt x) with
  | pt w => exact fun hw _ _ ↦ congrArg V.pt (show w = y from hw)
  | block _ => exact fun hw _ _ ↦ False.elim hw
  | leaf w => exact fun hw ne _ ↦ (ne (congrArg V.leaf (show w = y from hw))).elim
  | apex _ => exact fun _ _ no ↦ (no (by cases e (leaf z) <;> trivial)).elim

private theorem map_block (e : V M A ≃ V M A)
    (h : ∀ x y, Touch (e x) (e y) ↔ Touch x y) (i : M.G) :
    ∃ j, e (block i) = block j := by
  have hn (x : M.G) : ¬ Touch (e (block i)) (leaf x) := by
    obtain ⟨y, hy⟩ := map_leaf e.symm (inverse_touch e h) x
    intro ht
    rw [← e.apply_symm_apply (leaf x), hy] at ht
    exact (h (block i) (leaf y)).mp ht
  revert hn
  cases e (block i) with
  | pt x => exact fun no ↦ (no x rfl).elim
  | block j => exact fun _ ↦ ⟨j, rfl⟩
  | leaf x => exact fun no ↦ (no x rfl).elim
  | apex _ => exact fun no ↦ (no 1 trivial).elim

private def vertex (x : M.X) : V M A := pt x.val

private theorem vertex_inj : Function.Injective (vertex : M.X → V M A) :=
  fun _ _ he ↦ Incidence.Point.ext (V.pt.inj he)

private theorem maps_points (e : V M A ≃ V M A)
    (h : ∀ x y, Touch (e x) (e y) ↔ Touch x y) :
    MapsTo e (range vertex) (range vertex) := by
  rintro _ ⟨x, rfl⟩
  obtain ⟨y, hy, _⟩ := map_pair e h x.val
  exact ⟨⟨y⟩, hy.symm⟩

private theorem maps_blocks (e : V M A ≃ V M A)
    (h : ∀ x y, Touch (e x) (e y) ↔ Touch x y) {f : M.X ≃ M.X}
    (hf : ∀ x, e (vertex x) = vertex (f x)) (i : M.G) :
    ∃ j, MapsTo f (Incidence.block M.S i) (Incidence.block M.S j) := by
  obtain ⟨j, hj⟩ := map_block e h i
  refine ⟨j, fun x hx ↦ ?_⟩
  have ht := (h (vertex x) (block i)).mpr hx
  rw [hf, hj] at ht
  exact ht

private theorem point_shift (e : V M A ≃ V M A)
    (h : ∀ x y, Touch (e x) (e y) ↔ Touch x y) :
    ∃ g : M.G, ∀ x : M.G, e (pt x) = pt (g * x) := by
  have hi := inverse_touch e h
  obtain ⟨f, hf⟩ := Incidence.Axes.line_equiv
    (vertex_inj (M := M) (A := A)) (vertex_inj (M := M) (A := A)) e
    (maps_points e h) (maps_points e.symm hi)
  have hk (x : M.X) : e.symm (vertex x) = vertex (f.symm x) := by
    apply e.injective
    rw [e.apply_symm_apply, hf, f.apply_symm_apply]
  have hu := maps_blocks e h (f := f) hf
  have hv := maps_blocks e.symm hi (f := f.symm) hk
  let F : M.X ≃ₜ M.X :=
    ⟨f, Incidence.Axes.block_continuous f hu hv, Incidence.Axes.block_continuous f.symm hv hu⟩
  obtain ⟨g, hg⟩ := Incidence.shift_form M.sharp F
  exact ⟨g, fun x ↦ (hf ⟨x⟩).trans (congrArg V.pt (hg ⟨x⟩))⟩

private theorem apex_of_universal {x : V M A} (h : ∀ y, Touch x y) :
    ∃ a, x = apex a := by
  cases x with
  | pt x =>
    obtain ⟨y, hy⟩ := exists_ne x
    exact (hy.symm (h (pt y))).elim
  | block _ => exact False.elim (h (leaf 1))
  | leaf _ => exact False.elim (h (block 1))
  | apex a => exact ⟨a, rfl⟩

/-- Every contact-preserving permutation is a left translation. -/
theorem rigid [Subsingleton A] (e : V M A ≃ V M A)
    (h : ∀ x y, Touch (e x) (e y) ↔ Touch x y) :
    ∃ g : M.G, ∀ x, e x = shift g x := by
  obtain ⟨g, hg⟩ := point_shift e h
  refine ⟨g, ?_⟩
  intro v
  cases v with
  | pt x => exact hg x
  | leaf x =>
    obtain ⟨y, hy, hl⟩ := map_pair e h x
    exact hl.trans (congrArg V.leaf (V.pt.inj (hy.symm.trans (hg x))))
  | block i =>
    obtain ⟨j, hj⟩ := map_block e h i
    have he : Incidence.block M.S j = Incidence.block M.S (g * i) := by
      ext x
      have ht := h (pt (g⁻¹ * x.val)) (block i)
      rw [hg, mul_inv_cancel_left, hj] at ht
      change j⁻¹ * x.val ∈ M.S ↔ (g * i)⁻¹ * x.val ∈ M.S
      change j⁻¹ * x.val ∈ M.S ↔ i⁻¹ * (g⁻¹ * x.val) ∈ M.S at ht
      simpa only [mul_inv_rev, mul_assoc] using ht
    exact hj.trans (congrArg V.block (Incidence.block_injective M.labels M.fc he))
  | apex a =>
    have ha (y : V M A) : Touch (e (apex a)) y := by
      obtain ⟨z, rfl⟩ := e.surjective y
      exact (h (apex a) z).mpr (by cases z <;> trivial)
    obtain ⟨b, hb⟩ := apex_of_universal ha
    exact hb.trans (congrArg V.apex (Subsingleton.elim b a))

/-- A predicate agreeing at touching vertices is constant on the contact graph. -/
theorem constant_of_touch {P : V M A → Prop}
    (h : ∀ x y, Touch x y → (P x ↔ P y)) (x y : V M A) : P x ↔ P y := by
  have pts (u v : M.X) : P (pt u.val) ↔ P (pt v.val) := by
    let bad (p : M.X) :=
      {q : M.X | ¬ ∃ i, p ∈ Incidence.block M.S i ∧ q ∈ Incidence.block M.S i}
    have hf (p : M.X) : (bad p).Finite := M.exceptional p
    obtain ⟨w, hw⟩ := ((hf u).union (hf v)).exists_notMem
    have step (p : M.X) (hp : w ∉ bad p) : P (pt p.val) ↔ P (pt w.val) := by
      change ¬¬ ∃ i, p ∈ Incidence.block M.S i ∧ w ∈ Incidence.block M.S i at hp
      obtain ⟨i, hi, hj⟩ := not_not.mp hp
      exact (h (pt p.val) (block i) hi).trans (h (block i) (pt w.val) hj)
    exact (step u (fun hu ↦ hw (Or.inl hu))).trans (step v (fun hv ↦ hw (Or.inr hv))).symm
  have to_one (z : V M A) : P z ↔ P (pt 1) := by
    cases z with
    | pt a => exact pts ⟨a⟩ ⟨1⟩
    | block i =>
      obtain ⟨s, hs⟩ := M.labels.infinite.nonempty
      have ht : Touch (block i : V M A) (pt (i * s)) := by simpa [Touch] using hs
      exact (h _ _ ht).trans (pts ⟨i * s⟩ ⟨1⟩)
    | leaf a => exact (h (leaf a) (pt a) rfl).trans (pts ⟨a⟩ ⟨1⟩)
    | apex a => exact h (apex a) (pt 1) trivial
  exact (to_one x).trans (to_one y).symm

end TopologyByExample.Spaces.ContactGraph

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.ContactAction
section _Consolidated_003

/-!
# A connected Hausdorff space with a prescribed translation action

The contact relation can be read from the topology. Thus every homeomorphism
preserves the graph, hence acts by a simultaneous translation of its three layers.
The marker at the identity isolates each translation in the compact-open topology.

The action and discreteness were separated by Codex (OpenAI GPT-6).
This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.ContactGraph

open V HomeoGroups
open Incidence (Model)

variable {M : Model} {A : Type}

/-- A topology realizing the translation action on the contact graph. -/
structure Realized (M : Model) (A : Type) [TopologicalSpace (V M A)] : Prop where
  haus : T2Space (V M A)
  conn : PreconnectedSpace (V M A)
  move : ∀ g : M.G, ∃ e : V M A ≃ₜ V M A, ∀ x, e x = shift g x
  only : ∀ e : V M A ≃ₜ V M A, ∃ g : M.G, ∀ x, e x = shift g x

/-- Contact is detected by intersection of neighbourhood closures. -/
@[expose] def Detects (M : Model) (A : Type) [TopologicalSpace (V M A)] : Prop :=
  ∀ x y : V M A, Touch x y ↔ ∀ U W : Set (V M A), IsOpen U → IsOpen W → x ∈ U → y ∈ W →
    (closure U ∩ closure W).Nonempty

theorem Detects.connected [TopologicalSpace (V M A)] (h : Detects M A) :
    PreconnectedSpace (V M A) := by
  apply preconnectedSpace_iff_clopen.mpr
  intro U hu
  have imp (x y : V M A) (hxy : Touch x y) (hx : x ∈ U) : y ∈ U := by
    by_contra hy
    have hi := (h x y).mp hxy U Uᶜ hu.isOpen hu.isClosed.isOpen_compl hx hy
    rw [hu.isClosed.closure_eq, hu.isOpen.isClosed_compl.closure_eq, inter_compl_self] at hi
    exact not_nonempty_empty hi
  rcases U.eq_empty_or_nonempty with h | ⟨x, hx⟩
  · exact Or.inl h
  refine Or.inr (eq_univ_of_forall fun y ↦ ?_)
  exact (constant_of_touch (P := (· ∈ U))
    (fun a b h ↦ ⟨imp a b h, imp b a (symm h)⟩) x y).mp hx

theorem Detects.translations [TopologicalSpace (V M A)] [Subsingleton A] (hd : Detects M A) :
    ∀ e : V M A ≃ₜ V M A, ∃ g : M.G, ∀ x, e x = shift g x := by
  have fwd (e : V M A ≃ₜ V M A) (x y) (h : Touch x y) : Touch (e x) (e y) := by
    apply (hd _ _).mpr
    intro U W hu hw hx hy
    obtain ⟨z, hz, hz'⟩ := (hd _ _).mp h _ _
      (hu.preimage e.continuous) (hw.preimage e.continuous) hx hy
    rw [← e.preimage_closure] at hz hz'
    exact ⟨e z, hz, hz'⟩
  intro e
  apply rigid e.toEquiv
  intro x y
  refine ⟨fun h ↦ ?_, fwd e _ _⟩
  change Touch (e x) (e y) at h
  simpa using fwd e.symm _ _ h

/-- The finite tests realize the translation action. -/
theorem realize (P : Paint M A) [Subsingleton A] : @Realized M A P.topology := by
  let := P.topology
  have h : Detects M A := P.touch_iff
  exact ⟨P.t2, h.connected, fun g ↦ ⟨P.shiftHomeomorph g, fun _ ↦ rfl⟩, h.translations⟩

/-- The open marker test on a single point isolates each translation. -/
theorem Paint.discrete (P : Paint M A) [Subsingleton A] (hP : P.Marked) :
    letI := P.topology
    @DiscreteTopology (V M A ≃ₜ V M A) (compactOpenHomeoTopology (V M A)) := by
  let := P.topology
  let : TopologicalSpace (V M A ≃ₜ V M A) := compactOpenHomeoTopology (V M A)
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro f
  let U := {x | P.c x ⊆ {3}}
  let x : V M A := pt 1
  have he : {f} = {e : V M A ≃ₜ V M A | MapsTo e {x} (f.symm ⁻¹' U)} := by
    ext e
    constructor
    · rintro rfl y rfl
      change P.c (e.symm (e x)) ⊆ {3}
      rw [Homeomorph.symm_apply_apply, show P.c x = {3} from hP.2]
    intro h
    obtain ⟨g, hg⟩ := (realize P).only (e.trans f.symm)
    have hs : P.c ((e.trans f.symm) x) ⊆ {3} := h (mem_singleton x)
    rw [hg, show shift g x = pt g from congrArg pt (mul_one g)] at hs
    obtain ⟨i, hi⟩ := (P.valid.legal (pt g)).1
    obtain rfl := mem_singleton_iff.mp (hs hi)
    have hg1 := (hP.1 g).mp hi
    subst g
    apply Homeomorph.ext
    intro z
    exact f.symm_apply_eq.mp ((hg z).trans (shift_one z))
  rw [he]
  exact (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton
    (P.isOpen_marker.preimage f.symm.continuous)).preimage continuous_induced_dom

namespace Realized

variable [TopologicalSpace (V M A)] (r : Realized M A)

omit [TopologicalSpace (V M A)] in
private theorem at_one {g h : M.G} (he : ∀ x : V M A, shift g x = shift h x) : g = h := by
  simpa [shift] using he (pt 1)

private theorem iter (e : V M A ≃ₜ V M A) (g : M.G) (h : ∀ x, e x = shift g x)
    (n : ℕ) (x : V M A) : (e : V M A → V M A)^[n] x = shift (g ^ n) x := by
  induction n with
  | zero => simp
  | succ n ih => rw [Function.iterate_succ_apply', ih, h, pow_succ', shift_mul]

include r

theorem countable : CountableHomeomorphismGroup (V M A) := by
  choose e he using r.move
  refine ⟨Function.Surjective.countable (f := e) ?_⟩
  intro f
  obtain ⟨g, hg⟩ := r.only f
  exact ⟨g, Homeomorph.ext fun x ↦ (he g x).trans (hg x).symm⟩

theorem orbits [Subsingleton A] : FinitelyManyOrbitsSpace (V M A) := by
  let S := ({pt 1, block 1, leaf 1} : Set (V M A)) ∪ range apex
  have hf : S.Finite := (((finite_singleton _).insert _).insert _).union (finite_range _)
  have : Finite S := hf.to_subtype
  refine ⟨Finite.of_surjective (fun x : S ↦ Quotient.mk (homeoOrbitSetoid _) x.val) ?_⟩
  rintro ⟨x⟩
  suffices ∃ y ∈ S, ∃ g, shift g y = x by
    obtain ⟨y, hy, g, hg⟩ := this
    obtain ⟨e, he⟩ := r.move g
    exact ⟨⟨y, hy⟩, Quotient.sound ⟨e, (he y).trans hg⟩⟩
  cases x with
  | pt a => exact ⟨pt 1, by simp [S], a, by simp [shift]⟩
  | block a => exact ⟨block 1, by simp [S], a, by simp [shift]⟩
  | leaf a => exact ⟨leaf 1, by simp [S], a, by simp [shift]⟩
  | apex a => exact ⟨apex a, Or.inr (mem_range_self a), 1, rfl⟩

theorem not_open : ¬OpenOrbitsSpace (V M A) := by
  intro h
  have := r.conn
  have : HomogeneousSpace (V M A) := openOrbits_connected_homogeneous
  obtain ⟨e, he⟩ := HomogeneousSpace.out (pt 1 : V M A) (leaf 1)
  obtain ⟨g, hg⟩ := r.only e
  rw [hg, shift] at he
  cases he

omit r in
theorem cog (disc : @DiscreteTopology (V M A ≃ₜ V M A) (compactOpenHomeoTopology (V M A))) :
    CompactOpenHomeoGroup (V M A) := by
  let : TopologicalSpace (V M A ≃ₜ V M A) := compactOpenHomeoTopology (V M A)
  have : DiscreteTopology (V M A ≃ₜ V M A) := disc
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

theorem abelian (hc : ∀ a b : M.G, a * b = b * a) :
    AbelianHomeomorphismGroup (V M A) := by
  constructor
  intro e f
  obtain ⟨g, hg⟩ := r.only e
  obtain ⟨h, hh⟩ := r.only f
  apply Homeomorph.ext
  intro x
  change f (e x) = e (f x)
  rw [hh, hg, hg, hh, ← shift_mul, ← shift_mul, hc]

theorem nonabelian (hn : ∃ a b : M.G, a * b ≠ b * a) :
    ¬AbelianHomeomorphismGroup (V M A) := by
  intro h
  obtain ⟨g, k, hne⟩ := hn
  obtain ⟨e, he⟩ := r.move g
  obtain ⟨f, hf⟩ := r.move k
  apply hne
  apply at_one (A := A)
  intro x
  have hx : e (f x) = f (e x) := DFunLike.congr_fun (h.out f e) x
  rwa [he, hf, hf, he, ← shift_mul, ← shift_mul] at hx

theorem torsion (ht : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    TorsionHomeomorphismGroup (V M A) := by
  constructor
  intro e
  obtain ⟨g, hg⟩ := r.only e
  obtain ⟨n, hn, h⟩ := ht g
  exact ⟨n, hn, funext fun x ↦ by rw [iter e g hg, h, shift_one]; rfl⟩

theorem nontorsion (ht : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    ¬TorsionHomeomorphismGroup (V M A) := by
  intro h
  obtain ⟨g, hg⟩ := ht
  obtain ⟨e, he⟩ := r.move g
  obtain ⟨n, hn, hpow⟩ := h.out e
  apply hg n hn
  apply at_one (A := A)
  intro x
  rw [← iter e g he, hpow, shift_one, id_eq]

theorem fixed [Nonempty A] : HomeomorphismFixedPointProperty (V M A) := by
  obtain ⟨a⟩ := ‹Nonempty A›
  constructor
  intro e
  obtain ⟨g, hg⟩ := r.only e
  exact ⟨apex a, hg _⟩

theorem free [IsEmpty A] : ¬HomeomorphismFixedPointProperty (V M A) := by
  intro h
  obtain ⟨g, hn⟩ := exists_ne (1 : M.G)
  obtain ⟨e, he⟩ := r.move g
  obtain ⟨x, hx⟩ := h.out e
  rw [he] at hx
  cases x with
  | apex a => exact isEmptyElim a
  | _ => simp [shift, hn] at hx

end Realized

end TopologyByExample.Spaces.ContactGraph

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.DispersionDoubleHomeomorphisms
section _Consolidated_004

/-!
# Compact-open composition on the two-point Erdős dispersion double

A norm-preserving homeomorphism of complete dyadic Erdős space, extended over the point at
infinity, preserves the distances to infinity and to the image of the zero vector. So it
preserves the displacement used to build the double, and it acts on both copies at once. The
composition argument for the complete Erdős dispersion space therefore applies to the double:
composition in `Homeo(X)` is not continuous for the compact-open topology.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.DispersionDouble

open CompleteErdosSpace CompleteErdosInfinity

/-- The distance from an original point to the image of the zero vector depends only on the
norm. -/
theorem dist_ofErdos_join (x : CompleteErdosSpace) :
    dist (ofErdos x) join = max (NormInfinity.height x.val ^ 2 * ‖x.val‖)
      |NormInfinity.height x.val - 1| := by
  change dist (NormInfinity.embed x.val) (NormInfinity.embed (0 : CompleteErdosSpace).val) = _
  rw [Prod.dist_eq]
  have h0 : NormInfinity.height ((0 : CompleteErdosSpace).val) = 1 := by
    simp [NormInfinity.height]
    rfl
  change max (dist (NormInfinity.height x.val ^ 2 • x.val)
    (NormInfinity.height (0 : CompleteErdosSpace).val ^ 2 • (0 : CompleteErdosSpace).val))
    (dist (NormInfinity.height x.val) (NormInfinity.height (0 : CompleteErdosSpace).val)) = _
  rw [h0, show (0 : CompleteErdosSpace).val = 0 from rfl, smul_zero, dist_zero_right, norm_smul,
    Real.norm_of_nonneg (sq_nonneg _), Real.dist_eq]

/-- An extended norm-preserving homeomorphism preserves the displacement. -/
theorem displacement_extend (T : CompleteErdosSpace ≃ₜ CompleteErdosSpace)
    (hT : ∀ x, ‖(T x).val‖ = ‖x.val‖) (z : Seed) :
    displacement (extend T hT z) = displacement z := by
  unfold displacement
  rw [dist_extend_point]
  congr 1
  obtain rfl | ⟨c, rfl⟩ := eq_point_or_mem_range z
  · rw [extend_point]
  · rw [extend_ofErdos, dist_ofErdos_join, dist_ofErdos_join, hT]
    simp [NormInfinity.height, hT]

/-- A self-map of the seed preserving the displacement acts on the double. -/
def liftFun (F : Seed → Seed) (hF : ∀ z, displacement (F z) = displacement z) (z : Space) :
    Space :=
  ⟨(F z.val.1, z.val.2), by
    rcases z.property with h | h
    · exact Or.inl (by rw [hF]; exact h)
    · exact Or.inr (by rw [hF]; exact h)⟩

/-- A displacement-preserving homeomorphism of the seed acts on the double. -/
def lift (F : Seed ≃ₜ Seed) (hF : ∀ z, displacement (F z) = displacement z) :
    Space ≃ₜ Space where
  toFun := liftFun F hF
  invFun := liftFun F.symm fun z ↦ by rw [← hF (F.symm z), F.apply_symm_apply]
  left_inv z := Subtype.ext (Prod.ext (F.symm_apply_apply _) rfl)
  right_inv z := Subtype.ext (Prod.ext (F.apply_symm_apply _) rfl)
  continuous_toFun := (((F.continuous.comp continuous_fst).prodMk continuous_snd).comp
    continuous_subtypeVal).subtype_mk _
  continuous_invFun := (((F.symm.continuous.comp continuous_fst).prodMk continuous_snd).comp
    continuous_subtypeVal).subtype_mk _

/-- A lifted homeomorphism moves a point exactly as far as its projection is moved. -/
theorem dist_lift (F : Seed ≃ₜ Seed) (hF : ∀ z, displacement (F z) = displacement z)
    (z : Space) : dist (lift F hF z) z = dist (F (projection z)) (projection z) := by
  change dist (F z.val.1, z.val.2) z.val = _
  rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg]
  rfl

/-- The two-point Erdős dispersion double does not have a compact-open topological
homeomorphism group: composition is discontinuous. -/
theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup Space := by
  set x₀ := ofErdos geometricPoint
  have hh₀pos : 0 < dist x₀ CompleteErdosInfinity.point := dist_pos.mpr (ofErdos_ne_point _)
  refine HomeoGroups.not_compactOpenHomeoGroup_of_uniform_composition Topology.IsInducing.id
    (upper x₀) (W := ball (upper x₀) (dist x₀ CompleteErdosInfinity.point ^ 2 / 2)) isOpen_ball
    (mem_ball_self (by positivity)) ?_
  intro K hK V hV
  obtain ⟨ε, hε, hεV⟩ := mem_uniformity_dist.mp hV
  obtain ⟨T, S, hT, hS, h₁, h₂, h₃⟩ :=
    exists_swaps (projection '' K) (hK.image continuous_projection) hε
  refine ⟨lift (extend T hT) (displacement_extend T hT), lift (extend S hS)
    (displacement_extend S hS), fun k hk ↦ hεV ?_, fun k hk ↦ hεV ?_, fun h ↦ ?_⟩
  · rw [id, id, dist_lift]
    exact h₁ _ ⟨k, hk, rfl⟩
  · rw [id, id, dist_lift]
    exact h₂ _ ⟨k, hk, rfl⟩
  · rw [mem_ball] at h
    have hd : dist (lift (extend S hS) (displacement_extend S hS)
        (lift (extend T hT) (displacement_extend T hT) (upper x₀))) (upper x₀) ≥
        dist (extend S hS (extend T hT x₀)) x₀ := by
      change dist (extend S hS (extend T hT x₀), (upper x₀).val.2) (x₀, (upper x₀).val.2) ≥ _
      rw [Prod.dist_eq]
      exact le_max_left _ _
    linarith

end TopologyByExample.DispersionDouble

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.DowVanMillEDDowker
section _Consolidated_005

/-!
# An extremally disconnected Dowker space

Problem TBE-OP-0265 (Rudin's lecture notes, problem B2) asks whether there is an extremally
disconnected Dowker space, that is, a normal `T₁` space that is not countably paracompact and in
which the closure of every open set is open. Dow and van Mill answered yes in ZFC
(*An extremally disconnected Dowker space*, Proc. Amer. Math. Soc. 86 (1982), 669–672).

Their idea, formalized in the helper files:

* Rudin's Dowker space `R` is a normal Hausdorff P-space. Index a Cantor cube by the clopen subsets
  of `R`; the Stone space `K` of its regular open algebra is an extremally disconnected compactum
  (`TbeOp0265/RegularOpenStone.lean`).
* Regular open subsets of a Cantor cube depend on countably many coordinates
  (`TbeOp0265/CantorCube.lean`). Using translations and the P-space property, `R` maps
  continuously into `K` so that every clopen subset of `R` is the trace of a clopen subset of `K`
  (`TbeOp0265/PSpaceLift.lean`).
* By Gleason's theorem `K` embeds in the remainder of the space of ultrafilters on a set `D`;
  the subspace `D ∪ R` is extremally disconnected, normal, and not countably paracompact
  (`TbeOp0265/Main.lean`).

Where Dow and van Mill invoke Efimov's theorem that an extremally disconnected compactum embeds in
some `βκ`, this formalization uses Gleason's projectivity theorem from Mathlib instead. Normality
and the failure of countable paracompactness are checked directly rather than through
`X × [0, 1]`.

## Main results

* `exists_extremallyDisconnected_dowker`: if some normal Hausdorff P-space is not countably
  paracompact, then there is an extremally disconnected Dowker space.

The paper of Dow and van Mill and the statement of the problem in Pearl's *Problems from
Topology Proceedings* (p. 106) were read directly in writing these files.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0265


universe u

/-- If a normal Hausdorff P-space is not countably paracompact, then there is an extremally
disconnected Dowker space (in the same universe). -/
theorem exists_extremallyDisconnected_dowker {R : Type u} [TopologicalSpace R] [T2Space R]
    [NormalSpace R] [PSpace R] (hR : ¬ CountablyParacompactSpace R) :
    ∃ (X : Type u) (_ : TopologicalSpace X), IsDowkerSpace X ∧ ExtremallyDisconnected X :=
  ⟨EDSpace R, inferInstance, ⟨inferInstance, inferInstance, not_countablyParacompactSpace R hR⟩,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0265

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.IntegerGroup
section _Consolidated_006

/-!
# A meagre linearly ordered group that is a Lindelöf P-space

Take the finitely supported integer functions on the countable ordinals, ordered by
their first differing coordinate. A neighbourhood of a point prescribes its values
on a countable initial segment. This makes the group a P-space. It is meagre because
any bound on the coefficients can be exceeded beyond that segment. Lindelöfness follows
by induction on support size, branching over just the prescribed coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IntegerGroup

/-- The direct sum of `ω₁` copies of the integers with lexicographic order topology. -/
def Space : Type := Lex (OmegaOne →₀ ℤ)

instance : AddCommGroup Space := inferInstanceAs (AddCommGroup (Lex (OmegaOne →₀ ℤ)))

instance : LinearOrder Space := inferInstanceAs (LinearOrder (Lex (OmegaOne →₀ ℤ)))

instance : IsOrderedAddMonoid Space :=
  inferInstanceAs (IsOrderedAddMonoid (Lex (OmegaOne →₀ ℤ)))

instance : Nontrivial Space := inferInstanceAs (Nontrivial (Lex (OmegaOne →₀ ℤ)))

instance : TopologicalSpace Space := Preorder.topology Space

instance : OrderTopology Space := ⟨rfl⟩

/-- The space has the topology of its lexicographic linear order. -/
theorem linearlyOrderable :
    ∃ o : LinearOrder Space, @OrderTopology Space _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

instance : AdmitsTopologicalGroupStructure Space :=
  ⟨inferInstanceAs (Group (Multiplicative Space)),
    inferInstanceAs (IsTopologicalGroup (Multiplicative Space))⟩

/-- A point viewed as a finitely supported function. -/
def coeff (x : Space) : OmegaOne →₀ ℤ := ofLex x

/-- A finitely supported function viewed as a point. -/
def point (t : OmegaOne →₀ ℤ) : Space := toLex t

/-- Two points are compared at the first coordinate where they differ. -/
theorem lt_iff {x y : Space} :
    x < y ↔ ∃ i, (∀ j < i, coeff x j = coeff y j) ∧ coeff x i < coeff y i :=
  Iff.rfl

/-- The points agreeing with `x` through the coordinate `b`. -/
def cylinder (x : Space) (b : OmegaOne) : Set Space :=
  {y | ∀ i ≤ b, coeff y i = coeff x i}

/-- Fixing a sufficiently long initial segment confines a point to a given neighbourhood. -/
theorem exists_cylinder_subset {x : Space} {U : Set Space} (hU : U ∈ 𝓝 x) :
    ∃ b : OmegaOne, cylinder x b ⊆ U := by
  obtain ⟨l, u, ⟨hl, hu⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hU
  obtain ⟨i, hi, hi'⟩ := lt_iff.mp hl
  obtain ⟨j, hj, hj'⟩ := lt_iff.mp hu
  refine ⟨max i j, fun y hy ↦ hsub ⟨lt_iff.mpr ⟨i, ?_, ?_⟩, lt_iff.mpr ⟨j, ?_, ?_⟩⟩⟩
  · exact fun k hk ↦ (hi k hk).trans (hy k (hk.le.trans (le_max_left _ _))).symm
  · rwa [hy i (le_max_left _ _)]
  · exact fun k hk ↦ (hy k (hk.le.trans (le_max_right _ _))).trans (hj k hk)
  · rwa [hy j (le_max_right _ _)]

/-- If both ends of an interval agree up to `b`, then so does every point in it. -/
private theorem between {l y u : Space} {b : OmegaOne} (hl : l < y) (hu : y < u)
    (h : ∀ i ≤ b, coeff l i = coeff u i) : ∀ i ≤ b, coeff y i = coeff l i := by
  obtain ⟨j, hj, hj'⟩ := lt_iff.mp hl
  obtain ⟨k, hk, hk'⟩ := lt_iff.mp hu
  suffices b < j from fun i hi ↦ (hj i (hi.trans_lt this)).symm
  by_contra! hbj
  rcases lt_trichotomy j k with hjk | he | hkj
  · exact hj'.ne ((h _ hbj).trans (hk j hjk).symm)
  · subst k
    exact (hj'.trans hk').ne (h _ hbj)
  · exact hk'.ne ((hj k hkj).symm.trans (h _ (hkj.le.trans hbj)))

/-- Change a coordinate beyond the prescribed segment in both directions to find a
small open interval. -/
theorem cylinder_mem_nhds (x : Space) (b : OmegaOne) : cylinder x b ∈ 𝓝 x := by
  obtain ⟨i, hi⟩ := exists_gt b
  let y (z : ℤ) := point ((coeff x).update i (coeff x i + z))
  have h (z : ℤ) (j : OmegaOne) (hj : j < i) : coeff (y z) j = coeff x j := by
    simp [y, point, coeff, Finsupp.update_apply, hj.ne]
  have he (z : ℤ) : coeff (y z) i = coeff x i + z := by
    simp [y, point, coeff, Finsupp.update_apply]
  have hl : y (-1) < x := lt_iff.mpr ⟨i, h (-1), by rw [he]; omega⟩
  have hu : x < y 1 := lt_iff.mpr ⟨i, fun j hj ↦ (h 1 j hj).symm, by rw [he]; omega⟩
  refine Filter.mem_of_superset (Ioo_mem_nhds hl hu) ?_
  intro z hz j hj
  have hagree : ∀ k ≤ b, coeff (y (-1)) k = coeff (y 1) k :=
    fun k hk ↦ (h _ k (hk.trans_lt hi)).trans (h _ k (hk.trans_lt hi)).symm
  exact (between hz.1 hz.2 hagree j hj).trans (h _ j (hj.trans_lt hi))

instance : PSpace Space where
  isOpen_of_isGδ U hU := by
    obtain ⟨V, ho, rfl⟩ := hU.eq_iInter_nat
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    choose b hb using fun n ↦ exists_cylinder_subset ((ho n).mem_nhds (mem_iInter.mp hx n))
    obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
    refine Filter.mem_of_superset (cylinder_mem_nhds x c) fun y hy ↦ mem_iInter.mpr ?_
    exact fun n ↦ hb n (fun i hi ↦ hy i (hi.trans (hc (mem_range_self n))))

/-- A fixed upper bound on the coefficients defines a closed nowhere dense set. -/
theorem isNowhereDense_bounded (n : ℕ) : IsNowhereDense {x | ∀ i, coeff x i ≤ (n : ℤ)} := by
  have hclosed : IsClosed {x | ∀ i, coeff x i ≤ (n : ℤ)} := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro x hx
    obtain ⟨i, hi⟩ := not_forall.mp hx
    refine Filter.mem_of_superset (cylinder_mem_nhds x i) fun y hy h ↦ hi ?_
    rw [← hy i le_rfl]
    exact h i
  apply hclosed.isNowhereDense_iff.mpr
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  obtain ⟨b, hb⟩ := exists_cylinder_subset (mem_interior_iff_mem_nhds.mp hx)
  obtain ⟨i, hi⟩ := exists_gt b
  let y := point ((coeff x).update i ((n : ℤ) + 1))
  have hy : y ∈ cylinder x b := by
    intro j hj
    simp [y, point, coeff, Finsupp.update_apply, (hj.trans_lt hi).ne]
  have hy' := hb hy i
  simp [y, point, coeff, Finsupp.update_apply] at hy'

/-- Each point has finite support and hence bounded coefficients. -/
theorem isMeagre_univ : IsMeagre (univ : Set Space) := by
  have he : (⋃ n : ℕ, {x | ∀ i, coeff x i ≤ (n : ℤ)}) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨z, hz⟩ := ((coeff x).support.finite_toSet.image (coeff x)).bddAbove
    obtain ⟨n, hn⟩ := exists_nat_ge z
    refine mem_iUnion.mpr ⟨n, fun i ↦ ?_⟩
    by_cases hi : coeff x i = 0
    · rw [hi]
      exact Int.natCast_nonneg _
    exact (hz (mem_image_of_mem _ (Finsupp.mem_support_iff.mpr hi))).trans hn
  rw [← he]
  exact isMeagre_iUnion fun n ↦ (isNowhereDense_bounded n).isMeagre

/-- The group is of first category. -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set Space) :=
  fun h ↦ h isMeagre_univ

/-- A nonempty meagre space fails the Baire property. -/
theorem not_baireSpace : ¬BaireSpace Space :=
  fun _ ↦ not_isMeagre_of_isOpen isOpen_univ univ_nonempty isMeagre_univ

/-- The order has no isolated points, so the topology cannot be discrete. -/
theorem not_discreteTopology : ¬DiscreteTopology Space :=
  fun _ ↦ not_baireSpace inferInstance

/-- Cover perturbations on at most `n` coordinates using countably many members of an
open cover. Outside a neighbourhood of the centre one of the prescribed coordinates must
change. Choose this coordinate and its new value, then apply the induction hypothesis. -/
private theorem countable_subcover {ι : Type} (U : ι → Set Space) (ho : ∀ i, IsOpen (U i))
    (hcov : univ ⊆ ⋃ i, U i) (n : ℕ) (x : Space) :
    ∃ s : Set ι, s.Countable ∧ ∀ t : OmegaOne →₀ ℤ, t.support.card ≤ n →
      ∃ i ∈ s, x + point t ∈ U i := by
  induction n generalizing x with
  | zero =>
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ x))
    refine ⟨{i}, countable_singleton _, fun t ht ↦ ⟨i, rfl, ?_⟩⟩
    have he : t = 0 :=
      Finsupp.support_eq_empty.mp (Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero ht))
    rw [he, show point 0 = 0 from rfl, add_zero]
    exact hi
  | succ n ih =>
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ x))
    obtain ⟨b, hb⟩ := exists_cylinder_subset ((ho i).mem_nhds hi)
    have : Countable (Iic b) := (OmegaOne.countable_Iic b).to_subtype
    choose s hs h using fun a : Iic b × ℤ ↦ ih (x + point (Finsupp.single a.1.val a.2))
    refine ⟨insert i (⋃ a, s a), (countable_iUnion hs).insert i, fun t ht ↦ ?_⟩
    by_cases hchange : ∃ j ≤ b, t j ≠ 0
    · obtain ⟨j, hj, hne⟩ := hchange
      let a : Iic b × ℤ := (⟨j, hj⟩, t j)
      have hsmall : (t.erase j).support.card ≤ n := by
        rw [Finsupp.support_erase, Finset.card_erase_of_mem (Finsupp.mem_support_iff.mpr hne)]
        omega
      obtain ⟨k, hk, hmem⟩ := h a (t.erase j) hsmall
      refine ⟨k, mem_insert_of_mem i (mem_iUnion.mpr ⟨a, hk⟩), ?_⟩
      rw [add_assoc] at hmem
      change x + point (Finsupp.single j (t j) + t.erase j) ∈ U k at hmem
      rwa [Finsupp.single_add_erase] at hmem
    · refine ⟨i, mem_insert _ _, hb ?_⟩
      intro j hj
      have he : t j = 0 := by_contra fun h ↦ hchange ⟨j, hj, h⟩
      change coeff x j + t j = coeff x j
      rw [he, add_zero]

instance : LindelofSpace Space := by
  refine ⟨isLindelof_iff_countable_subcover.mpr ?_⟩
  intro ι U ho hcov
  choose s hs h using fun n ↦ countable_subcover U ho hcov n 0
  refine ⟨⋃ n, s n, countable_iUnion hs, fun x _ ↦ ?_⟩
  obtain ⟨i, hi, hx⟩ := h _ (coeff x) le_rfl
  rw [zero_add] at hx
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion.mpr ⟨_, hi⟩, hx⟩

end TopologyByExample.IntegerGroup

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.LargeRigidTree
section _Consolidated_007

/-!
# A rigid zero-dimensional tree of each uncountable cardinality

The nodes are finite lists. Openness at a node means that the children belonging to the
open set are large for its ultrafilter. Following J. E. Vaughan, *Two spaces homeomorphic
to Seq(p)*, Comment. Math. Univ. Carolin. 42 (2001), 209–218, formula (1) and Lemma 2.2,
projection to the first child shows that continuous injections take a node to one with
a Rudin–Keisler smaller or equal ultrafilter.

For homeomorphisms the inverse gives the reverse inequality. We distinguish the nodes
by the sets of ultrafilters obtainable by pushforward. A cardinality bound gives enough
different sets even with prescribed behavior on two coordinates of the alphabet.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.LargeRigidTree

/-- The first coordinate distinguishes labels, the second avoids countable sets
and the last tends to infinity. -/
abbrev Letter (A : Type) := A × A × ℕ

/-- Nodes of the tree, with the most recent letter at the front. -/
def Space (A : Type) := List (Letter A)

variable (A : Type) [Uncountable A]

private theorem mk_letter : #(Letter A) = #A := by
  rw [Letter, mk_prod, mk_prod, lift_id, lift_id, lift_id, mk_nat,
    mul_eq_left (aleph0_le_mk A) (aleph0_le_mk A) aleph0_ne_zero, mul_eq_self (aleph0_le_mk A)]

/-- The tree has the same cardinality as its index set. -/
theorem cardinality : #(Space A) = #A :=
  (mk_list_eq_mk (Letter A)).trans (mk_letter A)

/-- There are uncountably many nodes. -/
instance uncountable : Uncountable (Space A) := by
  constructor
  intro h
  exact (aleph0_lt_mk (α := A)).not_ge ((cardinality A) ▸ (mk_le_aleph0 (α := Space A)))

variable {A}

/-- The filter extended to obtain a label with first projection `v`. -/
def base (v : Ultrafilter A) : Filter (Letter A) :=
  (v : Filter A) ×ˢ ((cocountable : Filter A) ×ˢ (atTop : Filter ℕ))

instance (v : Ultrafilter A) : (base v).NeBot := by
  have : (cocountable : Filter A).NeBot := by
    rw [neBot_iff]
    intro h
    have he : (∅ : Set A) ∈ cocountable := h.symm ▸ (show (∅ : Set A) ∈ (⊥ : Filter A) by simp)
    exact not_countable_univ (α := A) (by simpa using mem_cocountable.mp he)
  unfold base
  infer_instance

/-- The set of ultrafilters on `A` obtainable as images of a given label. -/
def images (u : Ultrafilter (Letter A)) : Set (Ultrafilter A) :=
  range fun g : Letter A → A ↦ u.map g

/-- The possible image sets of labels extending the prescribed filters. -/
def labels (A : Type) [Uncountable A] : Set (Set (Ultrafilter A)) :=
  range fun v : Ultrafilter A ↦ images (Ultrafilter.of (base v))

private theorem fst_eq (v : Ultrafilter A) :
    (Ultrafilter.of (base v)).map Prod.fst = v :=
  Ultrafilter.eq_of_le (tendsto_fst.mono_left (Ultrafilter.of_le (base v)))

/-- Every node can be given a different set of images. -/
theorem many_labels : #(Space A) ≤ #(labels A) := by
  have cover : (⋃ s : labels A, s.val) = univ := by
    apply eq_univ_of_forall
    intro v
    exact mem_iUnion.mpr ⟨⟨_, v, rfl⟩, Prod.fst, fst_eq v⟩
  have small : ∀ s : labels A, #s.val ≤ 2 ^ #A := by
    rintro ⟨s, v, rfl⟩
    apply (mk_range_le (f := fun g : Letter A → A ↦ (Ultrafilter.of (base v)).map g)).trans
    rw [mk_arrow, lift_id, lift_id, mk_letter, power_self_eq (aleph0_le_mk A)]
  by_contra! h
  rw [cardinality] at h
  have hc := mk_iUnion_le fun s : labels A ↦ s.val
  rw [cover, mk_univ, mk_ultrafilter_of_infinite] at hc
  apply (cantor (2 ^ #A)).not_ge
  apply hc.trans
  exact (mul_le_mul' (h.le.trans (cantor _).le) (ciSup_le' small)).trans_eq
    (mul_eq_self ((aleph0_le_mk A).trans (cantor _).le))

/-- Assign labels to the nodes using pairwise distinct sets of pushforwards. -/
def assign (A : Type) [Uncountable A] : Space A ↪ labels A :=
  Classical.choice ((le_def _ _).mp many_labels)

/-- The ultrafilter at a node. -/
def u (x : Space A) : Ultrafilter (Letter A) :=
  Ultrafilter.of (base (assign A x).property.choose)

private theorem images_eq (x : Space A) : images (u x) = (assign A x).val :=
  (assign A x).property.choose_spec

private theorem tendsto_snd_u (x : Space A) :
    Tendsto Prod.snd (u x : Filter (Letter A)) (cocountable ×ˢ atTop) :=
  tendsto_snd.mono_left (Ultrafilter.of_le (base _))

private theorem late (x : Space A) (n : ℕ) :
    ∀ᶠ d in (u x : Filter (Letter A)), n < d.2.2 :=
  (tendsto_snd_u x).snd.eventually (eventually_gt_atTop n)

/-- Openness is tested on immediate children. -/
def TreeOpen (U : Set (Space A)) : Prop :=
  ∀ x ∈ U, ∀ᶠ d in (u x : Filter (Letter A)), d :: x ∈ U

instance : TopologicalSpace (Space A) where
  IsOpen := TreeOpen
  isOpen_univ := fun _ _ ↦ Eventually.of_forall fun _ ↦ mem_univ _
  isOpen_inter := fun _ _ hs ht x hx ↦ (hs x hx.1).and (ht x hx.2)
  isOpen_sUnion := by
    intro S hS x hx
    obtain ⟨s, hs, hx⟩ := mem_sUnion.mp hx
    exact (hS s hs x hx).mono fun _ hd ↦ mem_sUnion.mpr ⟨s, hs, hd⟩

/-- Characterization of the tree topology. -/
theorem isOpen_iff {U : Set (Space A)} : IsOpen U ↔ TreeOpen U := Iff.rfl

/-- The first letter beyond the given node, with a default outside its proper descendants. -/
def project (y z : Space A) : Letter A :=
  Classical.epsilon fun d ↦ d :: y <:+ z

private theorem project_eq {d : Letter A} {y z : Space A} (h : d :: y <:+ z) :
    project y z = d := by
  have hp : project y z :: y <:+ z :=
    Classical.epsilon_spec (show ∃ e : Letter A, e :: y <:+ z from ⟨d, h⟩)
  rcases List.suffix_or_suffix_of_suffix hp h with he | he
  · exact (List.cons.inj (he.eq_of_length rfl)).1
  exact (List.cons.inj (he.eq_of_length rfl)).1.symm

private theorem test_open (y : Space A) {S : Set (Letter A)} (hs : S ∈ u y) :
    IsOpen (insert y {z : Space A | ∃ d ∈ S, d :: y <:+ z}) := by
  apply isOpen_iff.mpr
  rintro z (rfl | ⟨d, hd, hz⟩)
  · exact (show ∀ᶠ d in (u z : Filter (Letter A)), d ∈ S from hs).mono
      fun d hd ↦ Or.inr ⟨d, hd, by rfl⟩
  exact Eventually.of_forall fun e ↦ Or.inr ⟨d, hd, hz.trans (List.suffix_cons _ _)⟩

omit [Uncountable A] in
private theorem child_ne (x : Space A) (d : Letter A) : d :: x ≠ x := by
  intro h
  exact Nat.succ_ne_self (List.length x) (congrArg List.length h)

private theorem project_map {h : Space A → Space A} (hc : Continuous h)
    (hi : Function.Injective h) (x : Space A) :
    (u x).map (fun d ↦ project (h x) (h (d :: x))) = u (h x) := by
  apply Ultrafilter.eq_of_le
  intro S hs
  apply Ultrafilter.mem_map.mpr
  have ho := (test_open (h x) hs).preimage hc
  filter_upwards [isOpen_iff.mp ho x (mem_insert _ _)] with d hd
  rcases hd with he | ⟨e, he, hz⟩
  · exact (hi.ne (child_ne x d) he).elim
  change project (h x) (h (d :: x)) ∈ S
  rwa [project_eq hz]

private theorem images_subset (h : Space A ≃ₜ Space A) (x : Space A) :
    images (u (h x)) ⊆ images (u x) := by
  rintro v ⟨g, rfl⟩
  change (u (h x)).map g ∈ images (u x)
  rw [← project_map h.continuous h.injective x, Ultrafilter.map_map]
  exact ⟨_, rfl⟩

/-- Every homeomorphism preserves the full set of pushforwards at each node. -/
instance rigid : RigidSpace (Space A) := by
  constructor
  intro h
  apply Homeomorph.ext
  intro x
  apply (assign A).injective
  apply Subtype.ext
  rw [← images_eq, ← images_eq]
  exact (images_subset h x).antisymm (by simpa using images_subset h.symm (h x))

/-- The row of the most recent letter, with row zero reserved for the root. -/
def row : Space A → ℕ
  | [] => 0
  | d :: _ => d.2.2 + 1

/-- Every set of bounded rows is closed. -/
theorem isClosed_of_bounded {S : Set (Space A)} (n : ℕ) (h : ∀ x ∈ S, row x ≤ n) :
    IsClosed S := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff.mpr
  intro x _
  filter_upwards [late x n] with d hd
  intro hs
  exact hd.not_ge (Nat.le_of_succ_le (h _ hs))

/-- Every countable set is closed since the middle coordinate avoids countably many values. -/
theorem isClosed_of_countable {S : Set (Space A)} (hS : S.Countable) : IsClosed S := by
  let mid (x : Space A) := (List.headD x (Classical.arbitrary _)).2.1
  have h : (mid '' S)ᶜ ∈ (cocountable : Filter A) :=
    mem_cocountable.mpr (by simpa using hS.image mid)
  apply isOpen_compl_iff.mp
  apply isOpen_iff.mpr
  intro x _
  filter_upwards [(tendsto_snd_u x).fst.eventually h] with d hd
  exact fun hs ↦ hd ⟨d :: x, hs, rfl⟩

/-- Singletons are closed. -/
instance t1 : T1Space (Space A) :=
  ⟨fun x ↦ isClosed_of_countable (countable_singleton x)⟩

/-- Prune a cone by keeping only the paths within the given open neighborhood. -/
instance zeroDimensional : ZeroDimensionalSpace (Space A) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
    (fun (U : Set (Space A)) (h : IsClopen U) ↦ h.isOpen)
  intro x U hx hU
  let V : Set (Space A) := {z | x <:+ z ∧ ∀ y : Space A, x <:+ y → y <:+ z → y ∈ U}
  have hv : V ⊆ U := fun z hz ↦ hz.2 z hz.1 (by rfl)
  refine ⟨V, ⟨?_, ?_⟩, ⟨by rfl, ?_⟩, hv⟩
  · apply isOpen_compl_iff.mp
    apply isOpen_iff.mpr
    intro z hz
    filter_upwards [late z (row x)] with d hd
    intro h
    rcases List.suffix_cons_iff.mp h.1 with he | he
    · rw [he] at hd
      exact Nat.not_succ_lt_self hd
    exact hz ⟨he, fun y hxy hyz ↦ h.2 y hxy (hyz.trans (List.suffix_cons _ _))⟩
  · apply isOpen_iff.mpr
    intro z hz
    filter_upwards [isOpen_iff.mp hU z (hv hz)] with d hd
    refine ⟨hz.1.trans (List.suffix_cons _ _), ?_⟩
    intro y hxy hy
    rcases List.suffix_cons_iff.mp hy with he | he
    · exact he.symm ▸ hd
    exact hz.2 y hxy he
  · intro y hxy hyx
    exact hxy.eq_of_length (le_antisymm hxy.length_le hyx.length_le) ▸ hx

/-- There are no isolated points. -/
theorem not_isOpen_singleton (x : Space A) : ¬IsOpen ({x} : Set (Space A)) := by
  intro h
  obtain ⟨d, hd⟩ := (isOpen_iff.mp h x rfl).exists
  exact child_ne x d hd

private theorem closure_compl (x : Space A) : x ∈ closure ({x}ᶜ : Set (Space A)) := by
  apply mem_closure_iff.mpr
  intro U ho hx
  obtain ⟨d, hd⟩ := (isOpen_iff.mp ho x hx).exists
  exact ⟨d :: x, hd, child_ne x d⟩

variable (A)

/-- The tree is crowded and every countable subset is closed. -/
theorem not_countablyTight : ¬CountablyTightSpace (Space A) := by
  intro h
  obtain ⟨C, hsub, hc, hx⟩ := h.out _ _ (closure_compl ([] : Space A))
  rw [(isClosed_of_countable hc).closure_eq] at hx
  exact hsub hx rfl

/-- A Lindelöf tree would be covered by countably many countable initial rows. -/
theorem not_lindelof : ¬LindelofSpace (Space A) := by
  intro h
  let S (n : ℕ) := {x : Space A | row x ≤ n}
  have hc (n : ℕ) : (S n).Countable := by
    apply (isClosed_of_bounded n (S := S n) fun _ h ↦ h).isLindelof.countable_of_isDiscrete
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro y hy
    refine ⟨(S n \ {y})ᶜ, (isClosed_of_bounded n (S := S n \ {y}) fun _ h ↦ h.1).isOpen_compl, ?_⟩
    ext z
    by_cases he : z = y
    · simpa [he] using hy
    simp [he]
  apply not_countable_univ (α := Space A)
  apply (countable_iUnion hc).mono
  exact fun x _ ↦ mem_iUnion.mpr ⟨row x, le_refl (row x)⟩

/-- The root has uncountably many disjoint nonempty open child cones. -/
theorem not_ccc :
    ¬(∀ S : Set (Set (Space A)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro h
  let cone (a : A) : Set (Space A) := {x | [(a, a, 0)] <:+ x}
  have ho (a : A) : IsOpen (cone a) := by
    apply isOpen_iff.mpr
    exact fun _ hx ↦ Eventually.of_forall fun _ ↦ hx.trans (List.suffix_cons _ _)
  have hm (a : A) : [(a, a, 0)] ∈ cone a := List.suffix_refl _
  have he {a b : A} {x : Space A} (ha : x ∈ cone a) (hb : x ∈ cone b) : a = b :=
    congrArg Prod.fst ((project_eq ha).symm.trans (project_eq hb))
  have hd : (range cone).PairwiseDisjoint id := by
    apply pairwiseDisjoint_range_iff.mpr
    exact fun _ _ hne ↦ disjoint_left.mpr fun _ ha hb ↦ hne (congrArg cone (he ha hb))
  have hi : Function.Injective cone := fun a b hab ↦ he (hm a) (hab ▸ hm a)
  have hc := h (range cone) (by rintro _ ⟨a, rfl⟩; exact ⟨ho a, _, hm a⟩) hd
  apply not_countable_univ (α := A)
  apply (hc.preimage hi).mono
  exact fun a _ ↦ ⟨a, rfl⟩

/-- The initial rows form a countable cover by nowhere dense sets. -/
theorem meagre : IsMeagre (univ : Set (Space A)) := by
  let S (n : ℕ) := {x : Space A | row x ≤ n}
  have hn (n : ℕ) : IsNowhereDense (S n) := by
    rw [IsNowhereDense, (isClosed_of_bounded n (S := S n) fun _ h ↦ h).closure_eq]
    apply Set.not_nonempty_iff_eq_empty.mp
    rintro ⟨x, hx⟩
    obtain ⟨d, hd, hy⟩ := ((late x n).and (isOpen_iff.mp isOpen_interior x hx)).exists
    exact hd.not_ge (Nat.le_of_succ_le (interior_subset (s := S n) hy))
  apply (isMeagre_iUnion fun n ↦ (hn n).isMeagre).mono
  exact fun x _ ↦ mem_iUnion.mpr ⟨row x, le_refl (row x)⟩

variable {A}

/-- An infinite compact set would contain a countably infinite closed discrete subspace. -/
instance anticompact : AnticompactSpace (Space A) := by
  constructor
  intro K hk
  by_contra hinf
  obtain ⟨s, hs, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite hinf
  apply hi
  apply (hk.of_isClosed_subset (isClosed_of_countable hc) hs).finite
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro y hy
  have h := isClosed_of_countable (hc.mono (sdiff_subset (t := {y})))
  refine ⟨_, h.isOpen_compl, ?_⟩
  ext z
  by_cases he : z = y
  · simpa [he] using hy
  simp [he]

/-- Every convergent sequence is eventually constant. -/
instance sequentiallyDiscrete : SequentiallyDiscreteSpace (Space A) :=
  AnticompactSpace.sequentiallyDiscreteSpace

/-- The ultrafilter at each boundary node concentrates on the closure of an open set. -/
instance extremallyDisconnected : ExtremallyDisconnected (Space A) := by
  constructor
  intro U hU
  apply isOpen_iff.mpr
  intro x hx
  by_cases h : x ∈ U
  · exact (isOpen_iff.mp hU x h).mono fun _ hd ↦ subset_closure (s := U) hd
  by_contra hn
  have ho : IsOpen (insert x (closure U)ᶜ) := by
    apply isOpen_iff.mpr
    rintro y (he | hy)
    · subst y
      have hb : ∀ᶠ d in (u x : Filter (Letter A)), d :: x ∉ closure U :=
        Ultrafilter.compl_mem_iff_notMem.mpr hn
      exact hb.mono fun _ hd ↦ Or.inr hd
    exact (isOpen_iff.mp isClosed_closure.isOpen_compl y hy).mono fun _ hd ↦ Or.inr hd
  obtain ⟨y, hy, hyU⟩ := (mem_closure_iff (s := U)).mp hx _ ho (mem_insert _ _)
  rcases hy with rfl | hy
  · exact h hyU
  exact hy (subset_closure hyU)

/-- Every subset of the tree is a countable intersection of open sets. -/
theorem isGdelta (S : Set (Space A)) : IsGδ S := by
  let V (n : ℕ) := {x : Space A | x ∈ S ∨ n < row x}
  have ho (n : ℕ) : IsOpen (V n) := by
    apply isOpen_iff.mpr
    intro x _
    exact (late x n).mono fun _ hd ↦ Or.inr (Nat.lt_succ_of_lt hd)
  have he : S = ⋂ n, V n := by
    ext x
    exact ⟨fun hx ↦ mem_iInter.mpr fun _ ↦ Or.inl hx,
      fun hx ↦ (show x ∈ S ∨ row x < row x from mem_iInter.mp hx (row x)).resolve_right
        (lt_irrefl _)⟩
  exact he.symm ▸ IsGδ.iInter_of_isOpen ho

/-- A well-ordered set converging to the root from outside would have a countable cofinal
subset by the row coordinate. That subset is closed. -/
theorem not_radial (A : Type) [Uncountable A] : ¬RadialSpace (Space A) := by
  intro h
  let x : Space A := []
  obtain ⟨S, hn, hl, _, hs, ht⟩ := h.out _ _ (closure_compl x)
  obtain ⟨V, ho, hc, he⟩ := isGdelta ({x} : Set (Space A))
  have hv (i : V) : ∃ a : S, ∀ b : S, a ≤ b → b.val ∈ i.val := by
    have hi : x ∈ i.val := sInter_subset_of_mem i.property (he ▸ (mem_singleton x))
    exact eventually_atTop.mp (ht.eventually ((ho _ i.property).eventually_mem hi))
  choose f hf using hv
  let C := range fun i : V ↦ (f i).val
  have : Countable V := hc.to_subtype
  have hC : IsClosed C := isClosed_of_countable (countable_range _)
  have hx : x ∈ Cᶜ := by
    rintro ⟨i, hi⟩
    exact hs (f i).property hi
  obtain ⟨a, ha⟩ := eventually_atTop.mp (ht.eventually (hC.isOpen_compl.eventually_mem hx))
  apply hs a.property
  rw [he]
  refine mem_sInter.mpr fun U hU ↦ ?_
  let i : V := ⟨U, hU⟩
  exact hf i a (le_of_not_ge fun hle ↦ ha (f i) hle ⟨i, rfl⟩)

/-! ### Locally constant maps on the tree -/

private def truncate (n : ℕ) (x : Space A) : Space A :=
  List.recOn (motive := fun _ ↦ Space A) x [] fun d y z ↦ if d.2.2 < n then d :: y else z

omit [Uncountable A] in
private theorem truncate_eq {x : Space A} {n : ℕ} (h : row x ≤ n) : truncate n x = x := by
  cases x with
  | nil => rfl
  | cons d x =>
    change (if d.2.2 < n then d :: x else truncate n x) = _
    exact ite_eq_left h

/-- Truncations taking values in the discrete set of nodes separate points. -/
instance submetrizable : SubmetrizableSpace (Space A) := by
  let f (x : Space A) (n : ℕ) : WithTopology (Space A) ⊥ :=
    WithTopology.toTopology ⊥ (truncate n x)
  have hi : Function.Injective f := by
    intro x y he
    let n := max (row x) (row y)
    have h : truncate n x = truncate n y :=
      congrArg WithTopology.ofTopology (congrFun he n)
    exact (truncate_eq (le_max_left _ _)).symm.trans (h.trans (truncate_eq (le_max_right _ _)))
  have hc : Continuous f := by
    apply continuous_pi
    intro n
    apply IsLocallyConstant.continuous
    intro S
    apply isOpen_iff.mpr
    intro x hx
    filter_upwards [late x n] with d hd
    have he : truncate n (d :: x) = truncate n x := ite_eq_right hd.le.not_gt
    change WithTopology.toTopology ⊥ (truncate n (d :: x)) ∈ S
    rwa [he]
  refine ⟨⟨_, continuous_iff_le_induced.mp hc, ?_⟩⟩
  exact @IsEmbedding.metrizableSpace _ _ (TopologicalSpace.induced f inferInstance) _ _ _
    (IsEmbedding.induced hi)

open Classical in
private def index {ι : Type} [Nonempty ι] (U : ι → Set (Space A)) (x : Space A) : ι :=
  List.recOn (motive := fun _ ↦ ι) x (Classical.epsilon fun i ↦ [] ∈ U i) fun d y i ↦
    if d :: y ∈ U i then i else Classical.epsilon fun j ↦ d :: y ∈ U j

omit [Uncountable A] in
private theorem mem_index {ι : Type} [Nonempty ι] (U : ι → Set (Space A)) (x : Space A)
    (hx : ∃ i, x ∈ U i) : x ∈ U (index U x) := by
  classical
  cases x with
  | nil => exact Classical.epsilon_spec hx
  | cons d x =>
    change d :: x ∈ U (if d :: x ∈ U (index U x) then index U x else
      Classical.epsilon fun j ↦ d :: x ∈ U j)
    split
    · assumption
    exact Classical.epsilon_spec hx

private theorem open_index {ι : Type} [Nonempty ι] {U : ι → Set (Space A)}
    (ho : ∀ i, IsOpen (U i)) (i : ι) :
    IsOpen {x : Space A | x ∈ U i ∧ index U x = i} := by
  classical
  apply isOpen_iff.mpr
  rintro x ⟨hx, he⟩
  filter_upwards [isOpen_iff.mp (ho i) x hx] with d hd
  refine ⟨hd, ?_⟩
  change (if d :: x ∈ U (index U x) then index U x else
    Classical.epsilon fun j ↦ d :: x ∈ U j) = i
  rw [he, ite_eq_left hd]

/-- Every subspace admits disjoint open refinements. Assign a node its parent's index
when possible, choosing a fresh index only when the parent index no longer covers it. -/
instance hereditarilyParacompact : HereditarilyParacompactSpace (Space A) := by
  constructor
  intro S
  constructor
  intro ι V ho hc
  rcases isEmpty_or_nonempty ι with hi | hi
  · refine ⟨ι, V, ho, hc, fun _ ↦ ⟨univ, univ_mem, Set.toFinite _⟩, fun i ↦ ⟨i, subset_rfl⟩⟩
  choose U hu he using fun i ↦ isOpen_induced_iff.mp (ho i)
  let T (i : ι) : Set S := {x | x.val ∈ U i ∧ index U x.val = i}
  have ht (i : ι) : IsOpen (T i) := (open_index hu i).preimage continuous_subtypeVal
  have hm (x : S) : x ∈ T (index U x.val) := by
    refine ⟨mem_index U x.val ?_, rfl⟩
    obtain ⟨i, hx⟩ := mem_iUnion.mp (show x ∈ ⋃ i, V i from hc.symm ▸ mem_univ x)
    exact ⟨i, show x ∈ Subtype.val ⁻¹' U i from (he i).symm ▸ hx⟩
  refine ⟨ι, T, ht, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨_, hm x⟩, ?_, ?_⟩
  · intro x
    refine ⟨_, (ht _).mem_nhds (hm x), (finite_singleton (index U x.val)).subset ?_⟩
    rintro i ⟨y, hy, hy'⟩
    exact hy.2.symm.trans hy'.2
  intro i
  exact ⟨i, by rw [← he i]; exact fun _ h ↦ h.1⟩

/-- The full tree is paracompact. -/
instance paracompact : ParacompactSpace (Space A) :=
  (Homeomorph.Set.univ (Space A)).paracompactSpace_iff.mp (hereditarilyParacompact.out univ)

/-- The tree admits open point-star refinements. -/
instance fullyT4 : FullyT4Space (Space A) :=
  fullyT4Space_of_normalSpace_of_paracompactSpace

/-- The tree is normal and all its subsets are countable intersections of open sets. -/
instance perfectlyNormal : PerfectlyNormalSpace (Space A) where
  closed_gdelta := fun {_} _ ↦ isGdelta _

/-- A base must separate the nodes of the first row, which form a closed discrete set
indexed by the alphabet, so it has at least `#A` members. -/
theorem mk_le_of_isTopologicalBasis {B : Set (Set (Space A))}
    (hb : TopologicalSpace.IsTopologicalBasis B) : #A ≤ #B := by
  let f : A → Space A := fun a ↦ [(a, a, 0)]
  let S := Set.range f
  have hrow : ∀ x ∈ S, row x ≤ 1 := by rintro _ ⟨a, rfl⟩; exact le_rfl
  have choose_basic (a : A) : ∃ V ∈ B, f a ∈ V ∧ V ⊆ (S \ {f a})ᶜ :=
    hb.exists_subset_of_mem_open (by simp)
      (isClosed_of_bounded 1 (S := S \ {f a}) fun x hx ↦ hrow x hx.1).isOpen_compl
  choose V hv hm hsub using choose_basic
  have hi : Function.Injective (fun a ↦ (⟨V a, hv a⟩ : B)) := by
    intro a b e
    have e' : V a = V b := congrArg Subtype.val e
    have eq : f a = f b := by
      by_contra ne
      exact hsub b (e' ▸ hm a) ⟨Set.mem_range_self _, ne⟩
    exact congrArg (fun x : Letter A ↦ x.1) (List.cons.inj eq).1
  exact mk_le_of_injective hi

/-- The weight is more than the continuum when the alphabet is. -/
theorem not_weightAtMostContinuum (h : 𝔠 < #A) : ¬WeightAtMostContinuum (Space A) :=
  fun hw ↦ by
    obtain ⟨B, hb, hc⟩ := hw.out
    exact ((mk_le_of_isTopologicalBasis hb).trans hc).not_gt h

/-- The tree over the reals has cardinality continuum. -/
theorem real_cardinality : #(Space ℝ) = 𝔠 :=
  (cardinality ℝ).trans mk_real

/-- The tree over `ℝ × 𝒫(ℝ)` has cardinality `2 ^ 𝔠`. -/
theorem realPowerset_cardinality : #(Space (ℝ × Set ℝ)) = 2 ^ 𝔠 := by
  rw [cardinality, mk_prod, mk_set, mk_real, lift_id, lift_id]
  exact mul_eq_right (aleph0_lt_continuum.le.trans (cantor _).le)
    (cantor _).le (aleph0_pos.trans aleph0_lt_continuum).ne'

/-- The tree over `ℝ × 𝒫(ℝ)` has weight more than the continuum. -/
theorem realPowerset_not_weightAtMostContinuum :
    ¬WeightAtMostContinuum (Space (ℝ × Set ℝ)) := by
  apply not_weightAtMostContinuum
  rw [mk_prod, mk_set, mk_real, lift_id, lift_id, mul_eq_right
    (aleph0_lt_continuum.le.trans (cantor _).le) (cantor _).le
    (aleph0_pos.trans aleph0_lt_continuum).ne']
  exact cantor _

/-- The tree over `ℝ × 𝒫(𝒫(ℝ))` has more than `2 ^ 𝔠` nodes. -/
theorem realDoublePowerset_not_cardinality_le :
    ¬#(Space (ℝ × Set (Set ℝ))) ≤ 2 ^ 𝔠 := by
  rw [cardinality]
  have h : #(Set (Set ℝ)) ≤ #(ℝ × Set (Set ℝ)) :=
    mk_le_of_injective (f := fun x ↦ ((0 : ℝ), x)) (fun _ _ e ↦ congrArg Prod.snd e)
  rw [mk_set, mk_set, mk_real] at h
  exact ((cantor _).trans_le h).not_ge

end TopologyByExample.LargeRigidTree

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.LexicographicHomogeneous
section _Consolidated_008

/-!
# Homogeneity of the lexicographic integer power

Coordinatewise translation preserves the order at the first differing index.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.LexicographicIntegerOmegaOne

/-- Coordinatewise translations act transitively in the lexicographic order topology. -/
theorem homogeneousSpace : HomogeneousSpace LexicographicIntegerOmegaOne := by
  refine ⟨fun x y ↦ ?_⟩
  let d : OmegaOne → ℤ := fun i ↦ y i - x i
  let e : LexicographicIntegerOmegaOne ≃ LexicographicIntegerOmegaOne :=
    { toFun := fun z ↦ toLex (fun i ↦ d i + z i)
      invFun := fun z ↦ toLex (fun i ↦ z i - d i)
      left_inv := fun z ↦ funext fun i ↦ add_sub_cancel_left (d i) (z i)
      right_inv := fun z ↦ funext fun i ↦ add_sub_cancel (d i) (z i) }
  have hm : StrictMono e := by
    rintro u v ⟨i, h, hi⟩
    exact ⟨i, fun j hj ↦ congrArg (d j + ·) (h j hj), add_lt_add_right hi _⟩
  let f : LexicographicIntegerOmegaOne ≃o LexicographicIntegerOmegaOne :=
    { toEquiv := e, map_rel_iff' := hm.le_iff_le }
  exact ⟨f.toHomeomorph, funext fun i ↦ sub_add_cancel (y i) (x i)⟩

end TopologyByExample.LexicographicIntegerOmegaOne

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.OmegaOneOmegaTwoPGroup
section _Consolidated_009

/-!
# A non-radial Hausdorff topological P-group

We construct a Hausdorff abelian topological group `OmegaOneOmegaTwoPGroup` whose underlying
topology is a P-space (hence anticompact, sequentially discrete, and with no nontrivial convergent
sequences) that is not radial.

The underlying group is `(A₁ →₀ ZMod 2) × (A₂ →₀ ZMod 2)` where `|A₁| = ℵ₁` and `|A₂| = ℵ₂`, with
basic open neighborhoods of `x` given by matching `x.fst` on a countable subset `C₁ ⊆ A₁` and
`x.snd` on a subset `C₂ ⊆ A₂` of cardinality at most `ℵ₁`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample

/-- Carrier of size `ℵ₁` in `Type 0` for `OmegaOneOmegaTwoPGroup`. -/
abbrev PGroupA1 : Type := (Cardinal.aleph 1).out

/-- Carrier of size `ℵ₂` in `Type 0` for `OmegaOneOmegaTwoPGroup`. -/
abbrev PGroupA2 : Type := (Cardinal.aleph 2).out

/-- The `(ℵ₁, ℵ₂)` cocountable–co-`ℵ₁` Boolean topological P-group. -/
@[ext]
structure OmegaOneOmegaTwoPGroup : Type where
  /-- First coordinate in `PGroupA1 →₀ ZMod 2`. -/
  fst : PGroupA1 →₀ ZMod 2
  /-- Second coordinate in `PGroupA2 →₀ ZMod 2`. -/
  snd : PGroupA2 →₀ ZMod 2

namespace OmegaOneOmegaTwoPGroup

noncomputable instance instAddCommGroup : AddCommGroup OmegaOneOmegaTwoPGroup where
  add x y := ⟨x.fst + y.fst, x.snd + y.snd⟩
  zero := ⟨0, 0⟩
  neg x := ⟨-x.fst, -x.snd⟩
  sub x y := ⟨x.fst - y.fst, x.snd - y.snd⟩
  nsmul n x := ⟨n • x.fst, n • x.snd⟩
  zsmul n x := ⟨n • x.fst, n • x.snd⟩
  add_assoc _ _ _ := OmegaOneOmegaTwoPGroup.ext (add_assoc _ _ _) (add_assoc _ _ _)
  zero_add _ := OmegaOneOmegaTwoPGroup.ext (zero_add _) (zero_add _)
  add_zero _ := OmegaOneOmegaTwoPGroup.ext (add_zero _) (add_zero _)
  add_comm _ _ := OmegaOneOmegaTwoPGroup.ext (add_comm _ _) (add_comm _ _)
  neg_add_cancel _ := OmegaOneOmegaTwoPGroup.ext (neg_add_cancel _) (neg_add_cancel _)
  sub_eq_add_neg _ _ := OmegaOneOmegaTwoPGroup.ext (sub_eq_add_neg _ _) (sub_eq_add_neg _ _)
  nsmul_zero _ := OmegaOneOmegaTwoPGroup.ext (zero_nsmul _) (zero_nsmul _)
  nsmul_succ _ _ := OmegaOneOmegaTwoPGroup.ext (succ_nsmul _ _) (succ_nsmul _ _)
  zsmul_zero' _ := OmegaOneOmegaTwoPGroup.ext (zero_zsmul _) (zero_zsmul _)
  zsmul_succ' n a := OmegaOneOmegaTwoPGroup.ext (SubNegMonoid.zsmul_succ' n a.fst)
    (SubNegMonoid.zsmul_succ' n a.snd)
  zsmul_neg' n a := OmegaOneOmegaTwoPGroup.ext (SubNegMonoid.zsmul_neg' n a.fst)
    (SubNegMonoid.zsmul_neg' n a.snd)

private lemma mk_A1 : Cardinal.mk PGroupA1 = Cardinal.aleph 1 :=
  Cardinal.mk_out (Cardinal.aleph 1)

private lemma mk_A2 : Cardinal.mk PGroupA2 = Cardinal.aleph 2 :=
  Cardinal.mk_out (Cardinal.aleph 2)

/-- Open sets of `OmegaOneOmegaTwoPGroup`. -/
def IsOpenSet (U : Set OmegaOneOmegaTwoPGroup) : Prop :=
  ∀ x ∈ U, ∃ (C₁ : Set PGroupA1) (C₂ : Set PGroupA2),
    C₁.Countable ∧ Cardinal.mk C₂ ≤ Cardinal.aleph 1 ∧
    ∀ y : OmegaOneOmegaTwoPGroup,
      (∀ a₁ ∈ C₁, y.fst a₁ = x.fst a₁) → (∀ a₂ ∈ C₂, y.snd a₂ = x.snd a₂) → y ∈ U

instance instTopologicalSpace : TopologicalSpace OmegaOneOmegaTwoPGroup where
  IsOpen := IsOpenSet
  isOpen_univ _ _ := ⟨∅, ∅, countable_empty, by simp, fun _ _ _ ↦ trivial⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨C₁, C₂, hC₁, hC₂, hUx⟩ := hU x hx.1
    obtain ⟨D₁, D₂, hD₁, hD₂, hVx⟩ := hV x hx.2
    refine ⟨C₁ ∪ D₁, C₂ ∪ D₂, hC₁.union hD₁, ?_, fun y h1 h2 ↦
      ⟨hUx y (fun a ha ↦ h1 a (Or.inl ha)) (fun a ha ↦ h2 a (Or.inl ha)),
       hVx y (fun a ha ↦ h1 a (Or.inr ha)) (fun a ha ↦ h2 a (Or.inr ha))⟩⟩
    calc Cardinal.mk ↑(C₂ ∪ D₂) ≤ Cardinal.mk C₂ + Cardinal.mk D₂ := Cardinal.mk_union_le C₂ D₂
      _ ≤ Cardinal.aleph 1 + Cardinal.aleph 1 := add_le_add hC₂ hD₂
      _ = Cardinal.aleph 1 := Cardinal.add_eq_self (Cardinal.aleph0_le_aleph 1)
  isOpen_sUnion S hS x hx := by
    rcases mem_sUnion.mp hx with ⟨U, hUS, hxU⟩
    obtain ⟨C₁, C₂, hC₁, hC₂, hUx⟩ := hS U hUS x hxU
    exact ⟨C₁, C₂, hC₁, hC₂, fun y h1 h2 ↦ mem_sUnion.mpr ⟨U, hUS, hUx y h1 h2⟩⟩

private lemma isOpen_ball (x : OmegaOneOmegaTwoPGroup) (C₁ : Set PGroupA1) (C₂ : Set PGroupA2)
    (hC₁ : C₁.Countable) (hC₂ : Cardinal.mk C₂ ≤ Cardinal.aleph 1) :
    IsOpen {y : OmegaOneOmegaTwoPGroup |
      (∀ a₁ ∈ C₁, y.fst a₁ = x.fst a₁) ∧ (∀ a₂ ∈ C₂, y.snd a₂ = x.snd a₂)} := by
  intro y ⟨hy1, hy2⟩
  refine ⟨C₁, C₂, hC₁, hC₂, fun z hz1 hz2 ↦
    ⟨fun a₁ ha₁ ↦ (hz1 a₁ ha₁).trans (hy1 a₁ ha₁),
     fun a₂ ha₂ ↦ (hz2 a₂ ha₂).trans (hy2 a₂ ha₂)⟩⟩

/-- `OmegaOneOmegaTwoPGroup` is an additive topological group. -/
instance instIsTopologicalAddGroup : IsTopologicalAddGroup OmegaOneOmegaTwoPGroup where
  continuous_add := by
    rw [continuous_iff_continuousAt]
    rintro ⟨x, y⟩
    rw [ContinuousAt, tendsto_def]
    intro U hU
    rw [mem_nhds_iff] at hU
    obtain ⟨V, hVU, hVopen, hxyV⟩ := hU
    obtain ⟨C₁, C₂, hC₁, hC₂, hVxy⟩ := hVopen (x + y) hxyV
    let Bx := {x' : OmegaOneOmegaTwoPGroup |
      (∀ a₁ ∈ C₁, x'.fst a₁ = x.fst a₁) ∧ (∀ a₂ ∈ C₂, x'.snd a₂ = x.snd a₂)}
    let By := {y' : OmegaOneOmegaTwoPGroup |
      (∀ a₁ ∈ C₁, y'.fst a₁ = y.fst a₁) ∧ (∀ a₂ ∈ C₂, y'.snd a₂ = y.snd a₂)}
    have hBx : Bx ∈ 𝓝 x := (isOpen_ball x C₁ C₂ hC₁ hC₂).mem_nhds ⟨fun _ _ ↦ rfl, fun _ _ ↦ rfl⟩
    have hBy : By ∈ 𝓝 y := (isOpen_ball y C₁ C₂ hC₁ hC₂).mem_nhds ⟨fun _ _ ↦ rfl, fun _ _ ↦ rfl⟩
    have hprod : Bx ×ˢ By ∈ 𝓝 (x, y) := by
      rw [nhds_prod_eq]
      exact prod_mem_prod hBx hBy
    refine Filter.mem_of_superset hprod ?_
    rintro ⟨x', y'⟩ ⟨⟨hx1, hx2⟩, ⟨hy1, hy2⟩⟩
    exact hVU (hVxy (x' + y')
      (fun a₁ ha₁ ↦ by
        change (x'.fst + y'.fst) a₁ = (x.fst + y.fst) a₁
        simp [hx1 a₁ ha₁, hy1 a₁ ha₁])
      (fun a₂ ha₂ ↦ by
        change (x'.snd + y'.snd) a₂ = (x.snd + y.snd) a₂
        simp [hx2 a₂ ha₂, hy2 a₂ ha₂]))
  continuous_neg := by
    rw [continuous_def]
    intro U hU x hx
    obtain ⟨C₁, C₂, hC₁, hC₂, hUx⟩ := hU (-x) hx
    refine ⟨C₁, C₂, hC₁, hC₂, fun y hy1 hy2 ↦ hUx (-y)
      (fun a₁ ha₁ ↦ by
        change (-y.fst) a₁ = (-x.fst) a₁
        simp [hy1 a₁ ha₁])
      (fun a₂ ha₂ ↦ by
        change (-y.snd) a₂ = (-x.snd) a₂
        simp [hy2 a₂ ha₂])⟩

/-- `OmegaOneOmegaTwoPGroup` admits a topological group structure. -/
theorem admitsTopologicalGroupStructure :
    AdmitsTopologicalGroupStructure OmegaOneOmegaTwoPGroup := by
  let g : Group OmegaOneOmegaTwoPGroup := {
    mul := (· + ·)
    one := 0
    inv := (- ·)
    mul_assoc := add_assoc
    one_mul := zero_add
    mul_one := add_zero
    inv_mul_cancel := neg_add_cancel
  }
  have htg : @IsTopologicalGroup OmegaOneOmegaTwoPGroup _ g :=
    @IsTopologicalGroup.mk OmegaOneOmegaTwoPGroup _ g
      ⟨continuous_add (M := OmegaOneOmegaTwoPGroup)⟩
      ⟨continuous_neg (G := OmegaOneOmegaTwoPGroup)⟩
  exact ⟨g, htg⟩

/-- `OmegaOneOmegaTwoPGroup` is homogeneous. -/
theorem homogeneousSpace : HomogeneousSpace OmegaOneOmegaTwoPGroup := by
  refine ⟨fun x y ↦ ⟨Homeomorph.addRight (y - x), by simp⟩⟩

/-- `OmegaOneOmegaTwoPGroup` is Hausdorff. -/
instance instT2Space : T2Space OmegaOneOmegaTwoPGroup := by
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases h1 : x.fst ≠ y.fst
  · have hex : ∃ a₁ : PGroupA1, x.fst a₁ ≠ y.fst a₁ := by
      by_contra hall; push Not at hall; exact h1 (Finsupp.ext hall)
    obtain ⟨a₁, ha₁⟩ := hex
    refine ⟨{z | z.fst a₁ = x.fst a₁}, {z | z.fst a₁ = y.fst a₁}, ?_, ?_, rfl, rfl, ?_⟩
    · intro z hz; exact ⟨{a₁}, ∅, countable_singleton a₁, by simp,
        fun w hw _ ↦ (hw a₁ rfl).trans hz⟩
    · intro z hz; exact ⟨{a₁}, ∅, countable_singleton a₁, by simp,
        fun w hw _ ↦ (hw a₁ rfl).trans hz⟩
    · rw [Set.disjoint_left]; intro z hzx hzy; exact ha₁ (hzx.symm.trans hzy)
  · push Not at h1
    have h2 : x.snd ≠ y.snd := fun h2 ↦ hxy (OmegaOneOmegaTwoPGroup.ext h1 h2)
    have hex : ∃ a₂ : PGroupA2, x.snd a₂ ≠ y.snd a₂ := by
      by_contra hall; push Not at hall; exact h2 (Finsupp.ext hall)
    obtain ⟨a₂, ha₂⟩ := hex
    have h1le : Cardinal.mk ({a₂} : Set PGroupA2) ≤ Cardinal.aleph 1 := by
      rw [Cardinal.mk_singleton]
      exact (Cardinal.one_le_aleph0).trans (Cardinal.aleph0_le_aleph 1)
    refine ⟨{z | z.snd a₂ = x.snd a₂}, {z | z.snd a₂ = y.snd a₂}, ?_, ?_, rfl, rfl, ?_⟩
    · intro z hz; exact ⟨∅, {a₂}, countable_empty, h1le,
        fun w _ hw ↦ (hw a₂ rfl).trans hz⟩
    · intro z hz; exact ⟨∅, {a₂}, countable_empty, h1le,
        fun w _ hw ↦ (hw a₂ rfl).trans hz⟩
    · rw [Set.disjoint_left]; intro z hzx hzy; exact ha₂ (hzx.symm.trans hzy)

/-- `OmegaOneOmegaTwoPGroup` is a P-space. -/
theorem pSpace : PSpace OmegaOneOmegaTwoPGroup := by
  refine ⟨fun s hs ↦ ?_⟩
  rw [isGδ_iff_eq_iInter_nat] at hs
  obtain ⟨U, hUopen, rfl⟩ := hs
  intro x hx
  rw [mem_iInter] at hx
  have hpick : ∀ n : ℕ, ∃ (C₁ : Set PGroupA1) (C₂ : Set PGroupA2),
      C₁.Countable ∧ Cardinal.mk C₂ ≤ Cardinal.aleph 1 ∧
      ∀ y : OmegaOneOmegaTwoPGroup,
        (∀ a₁ ∈ C₁, y.fst a₁ = x.fst a₁) → (∀ a₂ ∈ C₂, y.snd a₂ = x.snd a₂) → y ∈ U n :=
    fun n ↦ hUopen n x (hx n)
  let C₁ : ℕ → Set PGroupA1 := fun n ↦ (hpick n).choose
  let C₂ : ℕ → Set PGroupA2 := fun n ↦ (hpick n).choose_spec.choose
  refine ⟨⋃ n, C₁ n, ⋃ n, C₂ n, countable_iUnion fun n ↦ (hpick n).choose_spec.choose_spec.1,
    ?_, fun y h1 h2 ↦ mem_iInter.mpr fun n ↦
      (hpick n).choose_spec.choose_spec.2.2 y
        (fun a₁ ha₁ ↦ h1 a₁ (mem_iUnion.mpr ⟨n, ha₁⟩))
        (fun a₂ ha₂ ↦ h2 a₂ (mem_iUnion.mpr ⟨n, ha₂⟩))⟩
  have hsup : ⨆ n : ℕ, Cardinal.mk (C₂ n) ≤ Cardinal.aleph 1 :=
    ciSup_le fun n ↦ (hpick n).choose_spec.choose_spec.2.1
  calc Cardinal.mk ↑(⋃ n, C₂ n)
      ≤ Cardinal.mk ℕ * ⨆ n : ℕ, Cardinal.mk (C₂ n) := Cardinal.mk_iUnion_le C₂
    _ ≤ Cardinal.aleph0 * Cardinal.aleph 1 := by
        rw [Cardinal.mk_nat]
        exact mul_le_mul' le_rfl hsup
    _ = Cardinal.aleph 1 :=
        Cardinal.mul_eq_right (Cardinal.aleph0_le_aleph 1)
          (Cardinal.aleph0_le_aleph 1) Cardinal.aleph0_ne_zero

/-- `OmegaOneOmegaTwoPGroup` is sequentially discrete. -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace OmegaOneOmegaTwoPGroup := by
  classical
  refine ⟨fun f x hf ↦ ?_⟩
  let U : Set OmegaOneOmegaTwoPGroup := ⋂ n : ℕ, if f n ≠ x then ({f n}ᶜ : Set _) else univ
  have hU_gdelta : IsGδ U := by
    rw [isGδ_iff_eq_iInter_nat]
    refine ⟨fun n ↦ if f n ≠ x then ({f n}ᶜ : Set _) else univ, fun n ↦ ?_, rfl⟩
    dsimp only
    split_ifs
    · exact isClosed_singleton.isOpen_compl
    · exact isOpen_univ
  have hU_open : IsOpen U := pSpace.isOpen_of_isGδ U hU_gdelta
  have hxU : x ∈ U := by
    rw [mem_iInter]
    intro n
    split_ifs with h
    · exact fun heq ↦ h heq.symm
    · trivial
  have hev : ∀ᶠ n in atTop, f n ∈ U := hf.eventually (hU_open.mem_nhds hxU)
  refine hev.mono fun n hn ↦ ?_
  rw [mem_iInter] at hn
  have hn' : f n ∈ if f n ≠ x then ({f n}ᶜ : Set _) else univ := hn n
  by_contra hne
  split_ifs at hn' with h
  · exact hn' rfl
  · exact h hne

/-- `OmegaOneOmegaTwoPGroup` has no nontrivial convergent sequences. -/
theorem not_hasNontrivialConvergentSequence :
    ¬ HasNontrivialConvergentSequence OmegaOneOmegaTwoPGroup := by
  rintro ⟨f, x, hfinj, hf⟩
  have hev := sequentiallyDiscreteSpace.eventually_eq_of_tendsto f x hf
  rw [Filter.eventually_atTop] at hev
  obtain ⟨N, hN⟩ := hev
  have hEq : f N = f (N + 1) := (hN N le_rfl).trans (hN (N + 1) (Nat.le_succ N)).symm
  exact Nat.ne_of_lt (Nat.lt_succ_self N) (hfinj hEq)

/-- `OmegaOneOmegaTwoPGroup` is anticompact. -/
theorem anticompactSpace : AnticompactSpace OmegaOneOmegaTwoPGroup := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  have hKinf : K.Infinite := hinf
  have : Infinite K := hKinf.to_subtype
  let f : ℕ → OmegaOneOmegaTwoPGroup := fun n ↦ (Infinite.natEmbedding K n).val
  have hfK : ∀ n, f n ∈ K := fun n ↦ (Infinite.natEmbedding K n).property
  have hfinj : Function.Injective f := fun a b h ↦
    (Infinite.natEmbedding K).injective (Subtype.ext h)
  let U : ℕ → Set OmegaOneOmegaTwoPGroup := fun n ↦ ⋂ k : ℕ, ({f (n + k)}ᶜ : Set _)
  have hUopen : ∀ n : ℕ, IsOpen (U n) := fun n ↦ by
    apply pSpace.isOpen_of_isGδ
    rw [isGδ_iff_eq_iInter_nat]
    exact ⟨fun k ↦ ({f (n + k)}ᶜ : Set _), fun _ ↦ isClosed_singleton.isOpen_compl, rfl⟩
  have hcov : K ⊆ ⋃ n : ℕ, U n := by
    intro y _
    by_cases hy : ∃ m : ℕ, f m = y
    · obtain ⟨m, rfl⟩ := hy
      refine mem_iUnion.mpr ⟨m + 1, mem_iInter.mpr fun k heq ↦ ?_⟩
      have := hfinj heq
      omega
    · push Not at hy
      exact mem_iUnion.mpr ⟨0, mem_iInter.mpr fun k heq ↦ hy (0 + k) heq.symm⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUopen hcov
  let N : ℕ := t.sup id + 1
  have hfNK : f N ∈ K := hfK N
  have hfNcov := ht hfNK
  rcases mem_iUnion₂.mp hfNcov with ⟨n, hnt, hfNn⟩
  have hnle : n ≤ N := le_trans (Finset.le_sup (f := id) hnt) (Nat.le_succ _)
  have hmem := mem_iInter.mp hfNn (N - n)
  rw [Nat.add_sub_cancel' hnle] at hmem
  exact hmem rfl

/-- `OmegaOneOmegaTwoPGroup` is not radial. -/
theorem not_radialSpace : ¬ RadialSpace OmegaOneOmegaTwoPGroup := by
  intro hRad
  let A : Set OmegaOneOmegaTwoPGroup := {x | x.fst ≠ 0 ∧ x.snd ≠ 0}
  have h0_cl : (0 : OmegaOneOmegaTwoPGroup) ∈ closure A := by
    rw [mem_closure_iff]
    intro U hU h0U
    obtain ⟨C₁, C₂, hC₁, hC₂, hU0⟩ := hU 0 h0U
    have h1 : ∃ a₁ : PGroupA1, a₁ ∉ C₁ := by
      by_contra hall; push Not at hall
      have hle : Cardinal.mk PGroupA1 ≤ Cardinal.aleph0 := by
        have heq : C₁ = univ := eq_univ_iff_forall.mpr hall
        rw [← Cardinal.mk_univ, ← heq]
        exact Cardinal.le_aleph0_iff_set_countable.mpr hC₁
      rw [mk_A1] at hle
      exact not_lt_of_ge hle (by simp)
    have h2 : ∃ a₂ : PGroupA2, a₂ ∉ C₂ := by
      by_contra hall; push Not at hall
      have hle : Cardinal.mk PGroupA2 ≤ Cardinal.aleph 1 := by
        have heq : C₂ = univ := eq_univ_iff_forall.mpr hall
        rw [← Cardinal.mk_univ, ← heq]
        exact hC₂
      rw [mk_A2] at hle
      exact not_lt_of_ge hle (Cardinal.aleph_lt_aleph.mpr (show (1 : Ordinal) < 2 by norm_num))
    obtain ⟨a₁, ha₁⟩ := h1
    obtain ⟨a₂, ha₂⟩ := h2
    let y : OmegaOneOmegaTwoPGroup :=
      ⟨Finsupp.single a₁ (1 : ZMod 2), Finsupp.single a₂ (1 : ZMod 2)⟩
    refine ⟨y, hU0 y (fun b hb ↦ ?_) (fun b hb ↦ ?_), ?_, ?_⟩
    · have hne : a₁ ≠ b := fun h ↦ ha₁ (h ▸ hb)
      exact Finsupp.single_eq_of_ne hne.symm
    · have hne : a₂ ≠ b := fun h ↦ ha₂ (h ▸ hb)
      exact Finsupp.single_eq_of_ne hne.symm
    · intro hEq
      have := congrArg (fun f : PGroupA1 →₀ ZMod 2 ↦ f a₁) hEq
      simp [y] at this
    · intro hEq
      have := congrArg (fun f : PGroupA2 →₀ ZMod 2 ↦ f a₂) hEq
      simp [y] at this
  obtain ⟨S, hSne, hSlin, _, hSA, hStend⟩ := hRad.out A 0 h0_cl
  have havoid₁ : ∀ a₁ : PGroupA1, ∃ s : S, ∀ t : S, s ≤ t → t.val.fst a₁ = 0 := by
    intro a₁
    let U : Set OmegaOneOmegaTwoPGroup := {x | x.fst a₁ = 0}
    have hUopen : IsOpen U := fun x hx ↦
      ⟨{a₁}, ∅, countable_singleton a₁, by simp, fun y hy _ ↦ (hy a₁ rfl).trans hx⟩
    have h0U : (0 : OmegaOneOmegaTwoPGroup) ∈ U := rfl
    have hev : ∀ᶠ t : S in atTop, t.val ∈ U := hStend.eventually (hUopen.mem_nhds h0U)
    rw [Filter.eventually_atTop] at hev
    exact hev
  let sfun : PGroupA1 → S := fun a₁ ↦ (havoid₁ a₁).choose
  have hsfun_spec : ∀ (a₁ : PGroupA1) (t : S), sfun a₁ ≤ t → t.val.fst a₁ = 0 :=
    fun a₁ ↦ (havoid₁ a₁).choose_spec
  let C₂ : Set PGroupA2 := ⋃ a₁ : PGroupA1, ((sfun a₁).val.snd.support : Set PGroupA2)
  have hA1_ne : Nonempty PGroupA1 := Cardinal.mk_ne_zero_iff.mp (by
    rw [mk_A1]; exact (lt_of_lt_of_le Cardinal.aleph0_pos (Cardinal.aleph0_le_aleph 1)).ne')
  have hC₂_card : Cardinal.mk C₂ ≤ Cardinal.aleph 1 := by
    have hsup : ⨆ a₁ : PGroupA1, Cardinal.mk (((sfun a₁).val.snd.support : Set PGroupA2)) ≤
        Cardinal.aleph0 :=
      ciSup_le fun a₁ ↦ (Cardinal.lt_aleph0_of_finite _).le
    calc Cardinal.mk C₂
        ≤ Cardinal.mk PGroupA1 *
            ⨆ a₁ : PGroupA1, Cardinal.mk (((sfun a₁).val.snd.support : Set PGroupA2)) :=
            Cardinal.mk_iUnion_le _
      _ ≤ Cardinal.aleph 1 * Cardinal.aleph0 := by
            rw [mk_A1]
            exact mul_le_mul' le_rfl hsup
      _ = Cardinal.aleph 1 :=
            Cardinal.mul_eq_left (Cardinal.aleph0_le_aleph 1)
              (Cardinal.aleph0_le_aleph 1) Cardinal.aleph0_ne_zero
  let V : Set OmegaOneOmegaTwoPGroup := {x | ∀ a₂ ∈ C₂, x.snd a₂ = 0}
  have hVopen : IsOpen V := fun x hx ↦
    ⟨∅, C₂, countable_empty, hC₂_card, fun y _ hy a₂ ha₂ ↦ (hy a₂ ha₂).trans (hx a₂ ha₂)⟩
  have h0V : (0 : OmegaOneOmegaTwoPGroup) ∈ V := fun _ _ ↦ rfl
  have hev : ∀ᶠ t : S in atTop, t.val ∈ V := hStend.eventually (hVopen.mem_nhds h0V)
  rw [Filter.eventually_atTop] at hev
  obtain ⟨u, hu⟩ := hev
  have hu1_ne : u.val.fst ≠ 0 := (hSA u.property).1
  have hex_a₁ : ∃ a₁ : PGroupA1, u.val.fst a₁ ≠ 0 := by
    by_contra hall; push Not at hall; exact hu1_ne (Finsupp.ext hall)
  obtain ⟨a₁, ha₁⟩ := hex_a₁
  have hult : u < sfun a₁ := by
    by_contra h
    exact ha₁ (hsfun_spec a₁ u (not_lt.mp h))
  have htV : (sfun a₁).val ∈ V := hu (sfun a₁) hult.le
  have ht2_zero : (sfun a₁).val.snd = 0 := by
    ext a₂
    by_cases hmem : a₂ ∈ (sfun a₁).val.snd.support
    · exact htV a₂ (mem_iUnion.mpr ⟨a₁, hmem⟩)
    · exact Finsupp.notMem_support_iff.mp hmem
  exact (hSA (sfun a₁).property).2 ht2_zero

end OmegaOneOmegaTwoPGroup

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.OmegaOneSuccFinsetCosets
section _Consolidated_010

/-!
# A homogeneous Noetherian space that is not sequential

The points are the finite sets of indices in `ω₁ + 1`, realised as `WithTop OmegaOne`. For a
level `β` and a point `x`, let `C β x` be the set of points that agree with `x` at every index
above `β`. A set `U` is open when every `y ∈ U` lies outside some finite union `F` of sets
`C α x` with `α < ω₁` such that `U` contains the complement of `F`.

* Symmetric difference with a fixed finite set maps each `C α x` onto another such set, so it is a
  homeomorphism; these maps act transitively and the space is homogeneous.
* Every subset of a class `C β x` is compact, by well-founded induction on `β`: in an open cover
  of `t ⊆ C β x`, one member contains the complement of a finite union of classes, none of which
  of level at least `β` meets `t`; the classes of lower level meet `t` in compact sets. Since the
  whole space is `C ⊤ x`, every subset is compact, which says the space is Noetherian.
* The points not containing the top index form a set `A` that is not closed: a finite union of
  classes of levels below some countable `β` contains at most finitely many of the singletons
  `{γ}` with `γ > β`. But `A` is sequentially closed: the points of a sequence in `A` involve
  only countably many indices, all below some countable `β`, so the sequence lies in the closed
  set `C β ∅ ⊆ A`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open scoped symmDiff

namespace TopologyByExample.OmegaOneSuccFinsetCosets

/-- Finite sets of indices in `ω₁ + 1`. -/
def Space : Type := Finset (WithTop OmegaOne)

/-- The finite set of indices of a point. -/
def toFinset : Space → Finset (WithTop OmegaOne) := id

/-- The point with a given finite set of indices. -/
def ofFinset : Finset (WithTop OmegaOne) → Space := id

/-- The indices of the point with given indices. -/
@[simp] theorem toFinset_ofFinset (s : Finset (WithTop OmegaOne)) : toFinset (ofFinset s) = s :=
  rfl

/-- The points agreeing with `x` at every index above `β`. -/
def C (β : WithTop OmegaOne) (x : Space) : Set Space :=
  {y | ∀ i, β < i → (i ∈ toFinset y ↔ i ∈ toFinset x)}

/-- The finite union of the classes indexed by `s`. -/
def F (s : Finset (OmegaOne × Space)) : Set Space := ⋃ p ∈ s, C (p.1 : WithTop OmegaOne) p.2

/-- The union of two finite unions of classes. -/
theorem F_union [DecidableEq (OmegaOne × Space)] (s₁ s₂ : Finset (OmegaOne × Space)) :
    F (s₁ ∪ s₂) = F s₁ ∪ F s₂ :=
  Finset.set_biUnion_union _ _ _

/-- The topology: `U` is open when each of its points has a neighbourhood that is the complement
of a finite union of classes. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ y ∈ U, ∃ s, y ∉ F s ∧ (F s)ᶜ ⊆ U
  isOpen_univ _ _ := ⟨∅, by simp [F], subset_univ _⟩
  isOpen_inter U V hU hV y hy := by
    classical
    obtain ⟨s₁, hy₁, h₁⟩ := hU y hy.1
    obtain ⟨s₂, hy₂, h₂⟩ := hV y hy.2
    refine ⟨s₁ ∪ s₂, by rw [F_union]; exact fun h ↦ h.elim hy₁ hy₂, ?_⟩
    rw [F_union, compl_union]
    exact subset_inter (inter_subset_left.trans h₁) (inter_subset_right.trans h₂)
  isOpen_sUnion S hS := by
    rintro y ⟨U, hUS, hyU⟩
    obtain ⟨s, hys, hs⟩ := hS U hUS y hyU
    exact ⟨s, hys, hs.trans (subset_sUnion_of_mem hUS)⟩

/-- The open sets of `Space`. -/
theorem isOpen_iff {U : Set Space} : IsOpen U ↔ ∀ y ∈ U, ∃ s, y ∉ F s ∧ (F s)ᶜ ⊆ U := by
  rfl

/-- Every class of countable level is closed. -/
theorem isClosed_C (α : OmegaOne) (x : Space) : IsClosed (C (α : WithTop OmegaOne) x) := by
  classical
  refine ⟨isOpen_iff.2 fun y hy ↦ ⟨{(α, x)}, by simpa [F] using hy, ?_⟩⟩
  simp [F]

/-- Every subset of a class is compact. -/
theorem isCompact_of_subset_C (β : WithTop OmegaOne) :
    ∀ (x : Space) (t : Set Space), t ⊆ C β x → IsCompact t := by
  induction β using WellFoundedLT.induction with
  | _ β IH =>
  intro x t ht
  refine isCompact_of_finite_subcover fun U hU hcov ↦ ?_
  rcases t.eq_empty_or_nonempty with rfl | ⟨y, hy⟩
  · exact ⟨∅, empty_subset _⟩
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov hy)
  obtain ⟨s, hys, hsU⟩ := isOpen_iff.1 (hU i₀) y hi₀
  have hK : IsCompact (⋃ p ∈ s, t ∩ C (p.1 : WithTop OmegaOne) p.2) := by
    refine s.isCompact_biUnion fun p hp ↦ ?_
    by_cases hlt : (p.1 : WithTop OmegaOne) < β
    · exact IH _ hlt p.2 _ inter_subset_right
    · have hempty : t ∩ C (p.1 : WithTop OmegaOne) p.2 = ∅ := by
        refine eq_empty_of_forall_notMem fun w ⟨hwt, hwC⟩ ↦ hys ?_
        refine mem_biUnion hp fun i hi ↦ ?_
        have hβi : β < i := lt_of_le_of_lt (not_lt.1 hlt) hi
        rw [ht hy i hβi, ← ht hwt i hβi]
        exact hwC i hi
      rw [hempty]
      exact isCompact_empty
  obtain ⟨r, hr⟩ := hK.elim_finite_subcover U hU fun z hz ↦ by
    obtain ⟨p, -, hzp⟩ := mem_iUnion₂.1 hz
    exact hcov hzp.1
  classical
  refine ⟨insert i₀ r, fun z hz ↦ ?_⟩
  by_cases hzU : z ∈ U i₀
  · exact mem_biUnion (Finset.mem_insert_self _ _) hzU
  · have hzF : z ∈ F s := not_not.1 fun h ↦ hzU (hsU h)
    obtain ⟨p, hp, hzp⟩ := mem_iUnion₂.1 hzF
    obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.1 (hr (mem_biUnion hp ⟨hz, hzp⟩))
    exact mem_biUnion (Finset.mem_insert_of_mem hi) hzi

/-- The space is Noetherian. -/
instance : TopologicalSpace.NoetherianSpace Space :=
  TopologicalSpace.noetherianSpace_iff_isCompact.2 fun t ↦
    isCompact_of_subset_C ⊤ (ofFinset ∅) t fun _ _ _ hi ↦ absurd hi not_top_lt

section Translation

variable [DecidableEq (WithTop OmegaOne)]

/-- Symmetric difference with a fixed point. -/
def translateFun (h x : Space) : Space := ofFinset (toFinset x ∆ toFinset h)

/-- Membership in a translate. -/
theorem mem_translateFun (h x : Space) (i : WithTop OmegaOne) :
    i ∈ toFinset (translateFun h x) ↔ ¬ (i ∈ toFinset x ↔ i ∈ toFinset h) := by
  change i ∈ toFinset x ∆ toFinset h ↔ _
  rw [Finset.mem_symmDiff]
  tauto

/-- Translation preserves the classes. -/
theorem translateFun_mem_C_iff (h : Space) {β : WithTop OmegaOne} {x y : Space} :
    translateFun h y ∈ C β (translateFun h x) ↔ y ∈ C β x := by
  refine forall_congr' fun i ↦ imp_congr_right fun _ ↦ ?_
  rw [mem_translateFun, mem_translateFun]
  tauto

/-- Translation by a fixed point is an involution. -/
theorem translateFun_involutive (h : Space) : Function.Involutive (translateFun h) := fun x ↦
  symmDiff_symmDiff_cancel_right (toFinset h) (toFinset x)

/-- Translation by a fixed point is continuous. -/
theorem continuous_translateFun (h : Space) : Continuous (translateFun h) := by
  refine continuous_def.2 fun U hU ↦ isOpen_iff.2 fun z hz ↦ ?_
  classical
  obtain ⟨s, hzs, hsU⟩ := isOpen_iff.1 hU _ hz
  have key : ∀ w, w ∈ F (s.image fun p ↦ (p.1, translateFun h p.2)) ↔
      translateFun h w ∈ F s := by
    intro w
    constructor
    · intro hw
      obtain ⟨q, hq, hwq⟩ := mem_iUnion₂.1 hw
      obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 hq
      refine mem_iUnion₂.2 ⟨p, hp, ?_⟩
      have := (translateFun_mem_C_iff h).2 hwq
      rwa [translateFun_involutive h] at this
    · intro hw
      obtain ⟨p, hp, hwp⟩ := mem_iUnion₂.1 hw
      refine mem_iUnion₂.2 ⟨(p.1, translateFun h p.2), Finset.mem_image_of_mem _ hp, ?_⟩
      exact (translateFun_mem_C_iff h).1 (by rw [translateFun_involutive h]; exact hwp)
  exact ⟨_, fun hz' ↦ hzs ((key z).1 hz'), fun w hw ↦ hsU fun hw' ↦ hw ((key w).2 hw')⟩

/-- Translation by a fixed point, as a homeomorphism. -/
def translate (h : Space) : Space ≃ₜ Space where
  toFun := translateFun h
  invFun := translateFun h
  left_inv := translateFun_involutive h
  right_inv := translateFun_involutive h
  continuous_toFun := continuous_translateFun h
  continuous_invFun := continuous_translateFun h

end Translation

/-- The space is homogeneous. -/
instance : TopologyByExample.HomogeneousSpace Space := by
  classical
  refine ⟨fun x y ↦ ⟨translate (translateFun x y), ?_⟩⟩
  change toFinset x ∆ (toFinset y ∆ toFinset x) = toFinset y
  rw [symmDiff_comm (toFinset y), symmDiff_symmDiff_cancel_left]

/-- The points not containing the top index. -/
def A : Set Space := {y | (⊤ : WithTop OmegaOne) ∉ toFinset y}

/-- The set `A` is not closed. -/
theorem not_isClosed_A : ¬ IsClosed A := by
  intro hA
  have hp : ofFinset {⊤} ∈ Aᶜ := by simp [A]
  obtain ⟨s, -, hs⟩ := isOpen_iff.1 hA.isOpen_compl _ hp
  have hAF : A ⊆ F s := fun y hy ↦ not_not.1 fun h ↦ hs h hy
  obtain ⟨γ, hγ⟩ := (s.image Prod.fst).bddAbove
  let T : Finset (WithTop OmegaOne) := s.biUnion fun q ↦ toFinset q.2
  have hsub : Ioi γ ⊆ (fun δ : OmegaOne ↦ (δ : WithTop OmegaOne)) ⁻¹' (T : Set _) := by
    intro δ hδ
    have hmem : ofFinset {(δ : WithTop OmegaOne)} ∈ A := by simp [A]
    obtain ⟨q, hq, hδq⟩ := mem_iUnion₂.1 (hAF hmem)
    have hlt : (q.1 : WithTop OmegaOne) < δ :=
      WithTop.coe_lt_coe.2 (lt_of_le_of_lt (hγ (Finset.mem_image_of_mem _ hq)) hδ)
    have := (hδq _ hlt).1 (by simp)
    exact Finset.mem_biUnion.2 ⟨q, hq, this⟩
  exact (Set.Ioi_infinite γ) ((T.finite_toSet.preimage WithTop.coe_injective.injOn).subset hsub)

/-- The set `A` is sequentially closed. -/
theorem isSeqClosed_A : IsSeqClosed A := by
  intro u p hu hlim
  let S : Set OmegaOne :=
    ⋃ n, (fun δ : OmegaOne ↦ (δ : WithTop OmegaOne)) ⁻¹' (toFinset (u n) : Set _)
  have hS : S.Countable := countable_iUnion fun n ↦
    ((toFinset (u n)).finite_toSet.preimage WithTop.coe_injective.injOn).countable
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hS
  have hC : ∀ n, u n ∈ C (β : WithTop OmegaOne) (ofFinset ∅) := by
    intro n i hi
    rw [toFinset_ofFinset, iff_false_intro (Finset.notMem_empty i), iff_false]
    intro hin
    induction i with
    | top => exact hu n hin
    | coe δ =>
      exact absurd (hβ (mem_iUnion.2 ⟨n, hin⟩)) (not_le.2 (WithTop.coe_lt_coe.1 hi))
  have hp := (isClosed_C β (ofFinset ∅)).mem_of_tendsto hlim (Eventually.of_forall hC)
  intro hpA
  exact (by simp : (⊤ : WithTop OmegaOne) ∉ toFinset (ofFinset ∅))
    ((hp ⊤ (WithTop.coe_lt_top β)).1 hpA)

/-- The space is not sequential. -/
theorem not_sequentialSpace : ¬ SequentialSpace Space := fun _ ↦
  not_isClosed_A isSeqClosed_A.isClosed

end TopologyByExample.OmegaOneSuccFinsetCosets

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.ParityGroup
section _Consolidated_011

/-!
# A Fréchet–Urysohn group of even finitely supported functions that is not normal

Take coordinates `K`: a marker `m`, rows `row i` (`i : ℝ`), columns `col n` (`n : ℕ`) and cells
`cell i n`. Let `E` be the group of finitely supported `x : K → ZMod 2` whose coordinate sum is
`0`, with the product topology of discrete factors.

* `E` is a topological group, and it is Fréchet–Urysohn (hence radial): a point in the closure of
  a set is the limit of points of the set chosen to agree with it on the supports of all earlier
  choices.
* The sets `A = {e_m + e_row i}` and `B = {e_m + e_col n}` are closed and disjoint in `E`; the only
  other candidate limit point `e_m` has odd coordinate sum.
* They cannot be separated: points `e_m + e_row i + e_col n + e_cell i n` lie near `A` for large
  `n`, and near `B` for all but finitely many `i`, and uncountably many rows share a bound.

The declarations are in the namespace `TopologyByExample.ParityGroup`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ParityGroup

/-- The coordinates. -/
inductive K : Type where
  /-- The marker. -/
  | m : K
  /-- A row. -/
  | row (i : ℝ) : K
  /-- A column. -/
  | col (n : ℕ) : K
  /-- A cell. -/
  | cell (i : ℝ) (n : ℕ) : K

noncomputable instance : DecidableEq K := Classical.decEq K

/-- Finitely supported vectors with coordinate sum zero. -/
def E : AddSubgroup (K → ZMod 2) where
  carrier := {x | ∃ s : Finset K, (∀ k ∉ s, x k = 0) ∧ ∑ k ∈ s, x k = 0}
  zero_mem' := ⟨∅, fun _ _ ↦ rfl, by simp⟩
  add_mem' := by
    rintro x y ⟨s, hs, hs0⟩ ⟨t, ht, ht0⟩
    refine ⟨s ∪ t, fun k hk ↦ ?_, ?_⟩
    · simp only [Finset.mem_union, not_or] at hk
      simp [hs k hk.1, ht k hk.2]
    · rw [show ∑ k ∈ s ∪ t, (x + y) k = ∑ k ∈ s ∪ t, (x k + y k) from rfl, Finset.sum_add_distrib,
        ← Finset.sum_subset Finset.subset_union_left fun k _ hk ↦ hs k hk,
        ← Finset.sum_subset Finset.subset_union_right fun k _ hk ↦ ht k hk, hs0, ht0, add_zero]
  neg_mem' := by
    rintro x ⟨s, hs, hs0⟩
    exact ⟨s, fun k hk ↦ by simp [hs k hk], by simp [hs0]⟩

theorem memE {x : K → ZMod 2} :
    x ∈ E ↔ ∃ s : Finset K, (∀ k ∉ s, x k = 0) ∧ ∑ k ∈ s, x k = 0 := Iff.rfl

/-- A support of an element of `E`. -/
noncomputable def supp (y : E) : Finset K := (memE.1 y.property).choose

theorem eqZeroOfNotMemSupp (y : E) {k : K} (hk : k ∉ supp y) : (y : K → ZMod 2) k = 0 :=
  (memE.1 y.property).choose_spec.1 k hk

/-- Agreement with `y` on a finite set of coordinates. -/
def agree (y : E) (F : Finset K) : Set E :=
  ⋂ k ∈ F, (fun z : E ↦ (z : K → ZMod 2) k) ⁻¹' {(y : K → ZMod 2) k}

theorem memAgree {y z : E} {F : Finset K} :
    z ∈ agree y F ↔ ∀ k ∈ F, (z : K → ZMod 2) k = (y : K → ZMod 2) k := by
  simp [agree]

/-- Agreement with `y` on a finite set of coordinates is a neighbourhood. -/
theorem isOpenAgree (y : E) (F : Finset K) : IsOpen (agree y F) :=
  isOpen_biInter_finset fun k _ ↦ (isOpen_discrete _).preimage
    (show Continuous fun z : E ↦ (z : K → ZMod 2) k from
      (continuous_apply k).comp continuous_subtypeVal)

/-- Every open set contains an agreement neighbourhood of each of its points. -/
theorem existsAgree {U : Set E} (hU : IsOpen U) {y : E} (hy : y ∈ U) :
    ∃ F : Finset K, ∀ z : E, (∀ k ∈ F, (z : K → ZMod 2) k = (y : K → ZMod 2) k) → z ∈ U := by
  obtain ⟨U', hU', rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hU' _ hy
  refine ⟨I, fun z hz ↦ hsub fun k hk ↦ ?_⟩
  rw [hz k hk]
  exact (hu k hk).2

instance : FrechetUrysohnSpace E := by
  classical
  refine ⟨fun s x hx ↦ ?_⟩
  have hstep : ∀ T : Finset K, ∃ a ∈ s, ∀ k ∈ T, (a : K → ZMod 2) k = (x : K → ZMod 2) k :=
    fun T ↦ by
      obtain ⟨a, ha, has⟩ := mem_closure_iff.1 hx _ (isOpenAgree x T) (memAgree.2 fun _ _ ↦ rfl)
      exact ⟨a, has, memAgree.1 ha⟩
  choose step hsteps hagree using hstep
  let T : ℕ → Finset K := fun n ↦ Nat.rec (supp x) (fun _ t ↦ t ∪ supp (step t)) n
  have hTsucc : ∀ n, T (n + 1) = T n ∪ supp (step (T n)) := fun _ ↦ rfl
  have hmono : Monotone T :=
    monotone_nat_of_le_succ fun n ↦ by rw [hTsucc]; exact Finset.subset_union_left
  refine ⟨fun n ↦ step (T n), fun n ↦ hsteps _, ?_⟩
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro k
  rw [nhds_discrete, tendsto_pure]
  rcases em (∃ n, k ∈ T n) with h | h
  · obtain ⟨n₀, hn₀⟩ := h
    filter_upwards [eventually_ge_atTop n₀] with n hn
    exact hagree _ k (hmono hn hn₀)
  · push Not at h
    refine Eventually.of_forall fun n ↦ ?_
    have h1 : k ∉ supp (step (T n)) := fun hk ↦ h (n + 1) (by
      rw [hTsucc]; exact Finset.mem_union_right _ hk)
    rw [eqZeroOfNotMemSupp _ h1, eqZeroOfNotMemSupp x (h 0)]

/-- The indicator vector of a finite set of coordinates. -/
noncomputable def vec (s : Finset K) : K → ZMod 2 := fun k ↦ if k ∈ s then 1 else 0

theorem vecMem {s : Finset K} (h : (s.card : ZMod 2) = 0) : vec s ∈ E :=
  ⟨s, fun k hk ↦ by simp [vec, hk], by
    have : ∀ k ∈ s, vec s k = 1 := fun k hk ↦ by simp [vec, hk]
    rw [Finset.sum_congr rfl this, Finset.sum_const, nsmul_one, h]⟩

theorem zmodTwo : ∀ z : ZMod 2, z ≠ 0 → z = 1 := by decide

/-- A line of points `e_m + e_(L i)`. -/
def line {ι : Type} (L : ι → K) : Set E :=
  {y | ∃ i, (y : K → ZMod 2) = vec {K.m, L i}}

theorem vecPair {k : K} (hk : k ≠ K.m) : ({K.m, k} : Finset K).card = 2 :=
  Finset.card_pair hk.symm

theorem isClosedLine {ι : Type} {L : ι → K} (hL : Function.Injective L) (hm : ∀ i, L i ≠ K.m) :
    IsClosed (line L) := by
  refine closure_subset_iff_isClosed.1 fun g hg ↦ ?_
  -- any agreement neighbourhood of `g` meets the line
  have hmeet : ∀ F : Finset K, ∃ i, ∀ k ∈ F, vec {K.m, L i} k = (g : K → ZMod 2) k := by
    intro F
    obtain ⟨y, hyF, i, hi⟩ := mem_closure_iff.1 hg _ (isOpenAgree g F) (memAgree.2 fun _ _ ↦ rfl)
    exact ⟨i, fun k hk ↦ by rw [← hi]; exact memAgree.1 hyF k hk⟩
  have hgm : (g : K → ZMod 2) K.m = 1 := by
    obtain ⟨i, hi⟩ := hmeet {K.m}
    rw [← hi K.m (by simp)]
    simp [vec]
  by_cases hrow : ∃ i, (g : K → ZMod 2) (L i) ≠ 0
  · obtain ⟨i, hi⟩ := hrow
    refine ⟨i, funext fun k ↦ ?_⟩
    obtain ⟨j, hj⟩ := hmeet {L i, k}
    have hji : j = i := by
      have := hj (L i) (by simp)
      rw [zmodTwo _ hi] at this
      by_contra hne
      have h1 : L i ≠ L j := fun h ↦ hne (hL h).symm
      simp [vec, h1, hm i] at this
    subst hji
    exact (hj k (by simp)).symm
  · push Not at hrow
    exfalso
    obtain ⟨s, hs, hs0⟩ := g.property
    have hzero : ∀ k ≠ K.m, (g : K → ZMod 2) k = 0 := by
      intro k hk
      by_contra hne
      obtain ⟨i, hi⟩ := hmeet {k}
      have := hi k (by simp)
      rw [zmodTwo _ hne] at this
      by_cases hki : ∃ j, k = L j
      · obtain ⟨j, rfl⟩ := hki
        exact hne (hrow j)
      · push Not at hki
        exact hki i (by simpa [vec, hk] using this)
    have hms : K.m ∈ s := by
      by_contra h
      rw [hs _ h] at hgm
      exact zero_ne_one hgm
    rw [Finset.sum_eq_single K.m (fun k _ hk ↦ hzero k hk) (fun h ↦ absurd hms h), hgm] at hs0
    exact one_ne_zero hs0

/-- The row points `e_m + e_row i`. -/
def rows : Set E := line K.row

/-- The column points `e_m + e_col n`. -/
def cols : Set E := line K.col

/-- The cell points. -/
noncomputable def cellPt (i : ℝ) (n : ℕ) : E :=
  ⟨vec {K.m, K.row i, K.col n, K.cell i n}, vecMem (by
    rw [Finset.card_insert_of_notMem (by simp), Finset.card_insert_of_notMem (by simp),
      Finset.card_pair (by simp)]
    decide)⟩

/-- A bound beyond which no column or cell coordinate of `F` lies. -/
def bound (F : Finset K) : ℕ :=
  F.sup fun k ↦ match k with
    | K.col n => n + 1
    | K.cell _ n => n + 1
    | _ => 0

theorem colNotMem {F : Finset K} {n : ℕ} (hn : bound F ≤ n) : K.col n ∉ F := fun h ↦ by
  have := Finset.le_sup (f := fun k ↦ match k with
    | K.col n => n + 1
    | K.cell _ n => n + 1
    | _ => 0) h
  simp only at this
  exact absurd (this.trans hn) (by omega)

theorem cellNotMem {F : Finset K} {i : ℝ} {n : ℕ} (hn : bound F ≤ n) : K.cell i n ∉ F :=
  fun h ↦ by
    have := Finset.le_sup (f := fun k ↦ match k with
      | K.col n => n + 1
      | K.cell _ n => n + 1
      | _ => 0) h
    simp only at this
    exact absurd (this.trans hn) (by omega)

theorem notNormalSpace : ¬ NormalSpace E := by
  intro _
  have hrows : IsClosed rows := isClosedLine (fun _ _ h ↦ K.row.inj h) fun _ ↦ K.noConfusion
  have hcols : IsClosed cols := isClosedLine (fun _ _ h ↦ K.col.inj h) fun _ ↦ K.noConfusion
  have hdisj : Disjoint rows cols := by
    rw [Set.disjoint_left]
    rintro y ⟨i, hi⟩ ⟨n, hn⟩
    have := congrFun (hi.symm.trans hn) (K.row i)
    simp [vec] at this
  obtain ⟨U, V, hU, hV, hrU, hcV, hUV⟩ := normal_separation hrows hcols hdisj
  have hrowMem : ∀ i, (⟨vec {K.m, K.row i}, vecMem (by
      rw [vecPair K.noConfusion]; decide)⟩ : E) ∈ rows := fun i ↦ ⟨i, rfl⟩
  have hF : ∀ i : ℝ, ∃ F : Finset K, ∀ z : E,
      (∀ k ∈ F, (z : K → ZMod 2) k = vec {K.m, K.row i} k) → z ∈ U :=
    fun i ↦ existsAgree hU (hrU (hrowMem i))
  choose F hF using hF
  have hcellU : ∀ i n, bound (F i) ≤ n → cellPt i n ∈ U := by
    intro i n hn
    refine hF i _ fun k hk ↦ ?_
    have h1 : k ≠ K.col n := fun h ↦ colNotMem hn (h ▸ hk)
    have h2 : k ≠ K.cell i n := fun h ↦ cellNotMem hn (h ▸ hk)
    simp [cellPt, vec, h1, h2]
  -- some bound is shared by infinitely many rows
  obtain ⟨N, hN⟩ : ∃ N, {i : ℝ | bound (F i) ≤ N}.Infinite := by
    by_contra h
    push Not at h
    have : (univ : Set ℝ).Countable := by
      have : (univ : Set ℝ) = ⋃ N, {i : ℝ | bound (F i) ≤ N} :=
        (eq_univ_of_forall fun i ↦ mem_iUnion.2 ⟨bound (F i), by simp⟩).symm
      rw [this]
      exact countable_iUnion fun N ↦ (h N).countable
    exact Cardinal.not_countable_real this
  have hcolMem : (⟨vec {K.m, K.col N}, vecMem (by
      rw [vecPair K.noConfusion]; decide)⟩ : E) ∈ cols := ⟨N, rfl⟩
  obtain ⟨G, hG⟩ := existsAgree hV (hcV hcolMem)
  have hbad : {i : ℝ | K.row i ∈ G ∨ K.cell i N ∈ G}.Finite := by
    have h1 : {i : ℝ | K.row i ∈ G}.Finite :=
      (G.finite_toSet.preimage fun _ _ _ _ h ↦ K.row.inj h)
    have h2 : {i : ℝ | K.cell i N ∈ G}.Finite :=
      (G.finite_toSet.preimage (f := fun i ↦ K.cell i N) fun _ _ _ _ h ↦ (K.cell.inj h).1)
    exact (h1.union h2).subset fun i hi ↦ hi
  obtain ⟨i, hiN, hig⟩ := (hN.sdiff hbad).nonempty
  simp only [mem_ofPred_eq, not_or] at hig
  have hV' : cellPt i N ∈ V := by
    refine hG _ fun k hk ↦ ?_
    have h1 : k ≠ K.row i := fun h ↦ hig.1 (h ▸ hk)
    have h2 : k ≠ K.cell i N := fun h ↦ hig.2 (h ▸ hk)
    simp [cellPt, vec, h1, h2]
  exact Set.disjoint_left.1 hUV (hcellU i N hiN) hV'

end TopologyByExample.ParityGroup

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.PsiSpaceFrechetGroup
section _Consolidated_012

/-!
# A first-countable Tychonoff space with no embedding into a Fréchet-Urysohn group

The Mrówka-Isbell space `Ψ(𝒜)` of an infinite maximal almost-disjoint family `𝒜` on `ℕ` is
first countable and Tychonoff. We show that it has no topological embedding into a Hausdorff
Fréchet-Urysohn topological group. This bears on the general case of Open Problem 4.7.1 of
Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008); the compact case
of that problem is not addressed.

Suppose `e : Ψ(𝒜) → G` were such an embedding. Write `P A` for the image of the point attached
to `A ∈ 𝒜` and `N n` for the image of the isolated point `n`.

* The group `G` is not discrete, so the Fréchet-Urysohn property gives a sequence `t i → 1`
  with `t i ≠ 1`.
* Choose distinct members `a i` of `𝒜`. The set `S i` of elements `t i * (P (a i))⁻¹ * N n`
  with `n ∈ a i` which differ from `1` has `t i` in its closure. The identity is not in its
  closure, because the image of a basic neighbourhood of the point of `a i` is compact.
* Hence `1` is in the closure of the union of the `S i`, and a sequence
  `g j = t (i j) * (P (a (i j)))⁻¹ * N (n j)` in the union converges to `1`. The second fact
  forces `i j → ∞`, so `(P (a (i j)))⁻¹ * N (n j) → 1`.
* By maximality of `𝒜` the sequence of isolated points `n j` has a cluster point `x` in
  `Ψ(𝒜)`. Along an ultrafilter witnessing this, `P (a (i j))` converges to `e x`, so the
  points attached to the pairwise distinct sets `a (i j)` converge to `x` in `Ψ(𝒜)`. This is
  impossible, since the attached points form a closed discrete set.

The diagonal step is the argument behind the theorem of P. J. Nyikos (*Metrizability and the
Fréchet-Urysohn property in topological groups*, Proc. Amer. Math. Soc. 83 (1981)) that
Fréchet-Urysohn topological groups have Arhangel'skii's property `α₄`. No novelty is claimed
for the observation that this excludes the Mrówka-Isbell space.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.PsiSpace

variable {𝒜 : Set (Set ℕ)} {G : Type*} [Group G] [TopologicalSpace G]

/-- The elements `t * (e (point A))⁻¹ * e (nat n)` with `n ∈ A` which differ from the
identity. -/
def translatedTail (e : PsiSpace 𝒜 → G) (A : 𝒜) (t : G) : Set G :=
  {g | g ≠ 1 ∧ ∃ n ∈ A.val, g = t * (e (point A))⁻¹ * e (nat n)}

/-- A nontrivial translation `t` is a limit of its translated tail. -/
theorem mem_closure_translatedTail [IsTopologicalGroup G] [T1Space G] {e : PsiSpace 𝒜 → G}
    (he : Continuous e) (A : 𝒜) (hA : A.val.Infinite) {t : G} (ht : t ≠ 1) :
    t ∈ closure (translatedTail e A t) := by
  have : Infinite (A.val \ ((∅ : Finset ℕ) : Set ℕ) : Set ℕ) :=
    (hA.sdiff (Finset.finite_toSet _)).to_subtype
  have hlim : Tendsto (fun n : (A.val \ ((∅ : Finset ℕ) : Set ℕ) : Set ℕ) =>
      t * (e (point A))⁻¹ * e (nat n.val)) cofinite (𝓝 t) := by
    have h := ((he.tendsto (point A)).comp (tendsto_nat_cofinite A ∅)).const_mul
      (t * (e (point A))⁻¹)
    simpa using h
  refine mem_closure_of_tendsto hlim ?_
  filter_upwards [hlim.eventually_ne ht] with n hn
  exact ⟨hn, n.val, n.property.1, rfl⟩

/-- The identity is not a limit of a translated tail with nontrivial translation. -/
theorem one_notMem_closure_translatedTail [IsTopologicalGroup G] [T2Space G]
    {e : PsiSpace 𝒜 → G} (he : IsEmbedding e) (A : 𝒜) {t : G} (ht : t ≠ 1) :
    (1 : G) ∉ closure (translatedTail e A t) := by
  intro h
  obtain ⟨q, hq⟩ : ∃ q : G, q = e (point A) * t⁻¹ := ⟨_, rfl⟩
  let T : Set (PsiSpace 𝒜) := {x | x ∈ basic A ∅ ∧ e x ≠ q}
  have hmaps : MapsTo (fun g => q * g) (translatedTail e A t) (e '' T) := by
    rintro g ⟨hg1, n, hn, rfl⟩
    refine ⟨nat n, ⟨inl_mem_basic_iff.2 ⟨hn, by simp⟩, fun hnq => hg1 ?_⟩, ?_⟩
    · rw [hnq, hq]
      group
    · change e (nat n) = q * (t * (e (point A))⁻¹ * e (nat n))
      rw [hq]
      group
  have hq1 : q ∈ closure (e '' T) := by
    simpa using map_mem_closure (continuous_const_mul q) h hmaps
  have hclosed : IsClosed (e '' basic A ∅) :=
    ((isCompact_basic A ∅).image he.continuous).isClosed
  have hT : T ⊆ basic A ∅ := fun x hx => hx.1
  obtain ⟨x, hxb, hxq⟩ := closure_minimal (image_mono hT) hclosed hq1
  have hxT : x ∈ closure T := by
    rw [he.isInducing.closure_eq_preimage_closure_image, mem_preimage, hxq]
    exact hq1
  cases x with
  | nat m =>
    obtain ⟨y, hy, hyT⟩ := mem_closure_iff.1 hxT _ (isOpen_singleton_nat m) rfl
    rw [mem_singleton_iff] at hy
    subst hy
    exact hyT.2 hxq
  | point B =>
    obtain rfl := inr_mem_basic_iff.1 hxb
    have h2 : e (point B) * t⁻¹ = e (point B) := hq.symm.trans hxq.symm
    exact ht (inv_eq_one.1 (mul_eq_left.1 h2))

/-- A Fréchet-Urysohn group containing a copy of a family space with an infinite member has
a nontrivial sequence converging to the identity. -/
theorem exists_seq_tendsto_one_of_isEmbedding [IsTopologicalGroup G] [FrechetUrysohnSpace G]
    {e : PsiSpace 𝒜 → G} (he : IsEmbedding e) (B : 𝒜) (hB : B.val.Infinite) :
    ∃ t : ℕ → G, Tendsto t atTop (𝓝 1) ∧ ∀ i, t i ≠ 1 := by
  have : Infinite (B.val \ ((∅ : Finset ℕ) : Set ℕ) : Set ℕ) :=
    (hB.sdiff (Finset.finite_toSet _)).to_subtype
  have hlim : Tendsto (fun n : (B.val \ ((∅ : Finset ℕ) : Set ℕ) : Set ℕ) =>
      (e (point B))⁻¹ * e (nat n.val)) cofinite (𝓝 1) := by
    have h := ((he.continuous.tendsto (point B)).comp (tendsto_nat_cofinite B ∅)).const_mul
      (e (point B))⁻¹
    simpa using h
  have hcl : (1 : G) ∈ closure ({1}ᶜ : Set G) := by
    refine mem_closure_of_tendsto hlim (Eventually.of_forall fun n hn => ?_)
    cases he.injective (inv_mul_eq_one.1 hn)
  obtain ⟨t, ht, htlim⟩ := mem_closure_iff_seq_limit.1 hcl
  exact ⟨t, htlim, ht⟩

/-- In the space of a maximal almost-disjoint family, every sequence of natural-number points
has a cluster point. -/
theorem exists_mapClusterPt_nat (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) (n : ℕ → ℕ) :
    ∃ x : PsiSpace 𝒜, MapClusterPt x atTop fun j => (nat (n j) : PsiSpace 𝒜) := by
  by_cases h : ∃ m, ∃ᶠ j in atTop, n j = m
  · obtain ⟨m, hm⟩ := h
    refine ⟨nat m, mapClusterPt_iff_frequently.2 fun s hs => hm.mono fun j hj => ?_⟩
    rw [hj]
    exact mem_of_mem_nhds hs
  · have h' : ∀ m, ∀ᶠ j in atTop, n j ≠ m := fun m => not_frequently.1 fun hm => h ⟨m, hm⟩
    have hcof : ∀ F : Finset ℕ, ∀ᶠ j in atTop, n j ∉ F := fun F => by
      filter_upwards [(eventually_all_finset F).2 fun m _ => h' m] with j hj hmem
      exact hj _ hmem rfl
    have hrange : (range n).Infinite := by
      intro hfin
      obtain ⟨j, hj⟩ := (hcof hfin.toFinset).exists
      exact hj (hfin.mem_toFinset.2 (mem_range_self j))
    obtain ⟨A, hA, hinf⟩ := h𝒜.meets_infinite (range n) hrange
    refine ⟨point ⟨A, hA⟩, mapClusterPt_iff_frequently.2 fun s hs => ?_⟩
    obtain ⟨F, hF⟩ := mem_nhds_point_iff.1 hs
    have hfreq : ∃ᶠ j in atTop, n j ∈ A := by
      intro hev
      obtain ⟨j₀, hj₀⟩ := eventually_atTop.1 hev
      refine hinf (((finite_Iio j₀).image n).subset ?_)
      rintro _ ⟨hmA, j, rfl⟩
      exact ⟨j, not_le.1 fun hle => hj₀ j hle hmA, rfl⟩
    exact (hfreq.and_eventually (hcof F)).mono fun j hj => hF (inl_mem_basic_iff.2 hj)

/-- The space of an infinite maximal almost-disjoint family does not embed in a Hausdorff
Fréchet-Urysohn topological group. -/
theorem not_isEmbedding_frechetUrysohnGroup (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜)
    (hinf : 𝒜.Infinite)
    [IsTopologicalGroup G] [T2Space G] [FrechetUrysohnSpace G] (e : PsiSpace 𝒜 → G) :
    ¬ IsEmbedding e := by
  intro he
  have : Infinite 𝒜 := hinf.to_subtype
  let a : ℕ ↪ 𝒜 := Infinite.natEmbedding 𝒜
  have hmem (i : ℕ) : (a i).val.Infinite := h𝒜.infinite_members _ (a i).property
  obtain ⟨t, htlim, htne⟩ :=
    exists_seq_tendsto_one_of_isEmbedding he (a 0) (hmem 0)
  -- The identity is a limit of the union of the translated tails.
  have hcl : (1 : G) ∈ closure (⋃ i, translatedTail e (a i) (t i)) :=
    isClosed_closure.mem_of_tendsto htlim (Eventually.of_forall fun i =>
      closure_mono (subset_iUnion (fun i => translatedTail e (a i) (t i)) i)
        (mem_closure_translatedTail he.continuous (a i) (hmem i) (htne i)))
  obtain ⟨g, hgS, hglim⟩ := mem_closure_iff_seq_limit.1 hcl
  simp only [mem_iUnion] at hgS
  choose i hi using hgS
  choose n hnmem hgeq using fun j => (hi j).2
  -- The indices of the tails used tend to infinity.
  have hitop : Tendsto i atTop atTop := by
    refine tendsto_atTop.2 fun b => ?_
    have h1 : ∀ m ∈ Finset.range b, ∀ᶠ j in atTop, i j ≠ m := by
      intro m _
      have hnot := one_notMem_closure_translatedTail he (a m) (htne m)
      filter_upwards [hglim.eventually (isClosed_closure.isOpen_compl.mem_nhds hnot)]
        with j hj hij
      exact hj (subset_closure (hij ▸ hi j))
    filter_upwards [(eventually_all_finset _).2 h1] with j hj
    by_contra hlt
    exact hj (i j) (Finset.mem_range.2 (not_le.1 hlt)) rfl
  have hstar : Tendsto (fun j => (e (point (a (i j))))⁻¹ * e (nat (n j))) atTop (𝓝 1) := by
    have hfun : (fun j => (e (point (a (i j))))⁻¹ * e (nat (n j))) =
        fun j => (t (i j))⁻¹ * g j := by
      funext j
      rw [hgeq j]
      group
    rw [hfun]
    simpa using (htlim.comp hitop).inv.mul hglim
  -- Pass to an ultrafilter along which the natural-number points converge.
  obtain ⟨x, hx⟩ := exists_mapClusterPt_nat h𝒜 n
  obtain ⟨U, hU, hUx⟩ := mapClusterPt_iff_ultrafilter.1 hx
  have hN : Tendsto (fun j => e (nat (n j))) U (𝓝 (e x)) := (he.continuous.tendsto x).comp hUx
  have hP : Tendsto (fun j => e (point (a (i j)))) U (𝓝 (e x)) := by
    have hfun : (fun j => e (point (a (i j)))) =
        fun j => e (nat (n j)) * ((e (point (a (i j))))⁻¹ * e (nat (n j)))⁻¹ := by
      funext j
      group
    rw [hfun]
    simpa using hN.mul (hstar.mono_left hU).inv
  have hPsi : Tendsto (fun j => (point (a (i j)) : PsiSpace 𝒜)) U (𝓝 x) :=
    he.isInducing.tendsto_nhds_iff.2 hP
  cases x with
  | nat m =>
    obtain ⟨j, hj⟩ := (hPsi.eventually ((isOpen_singleton_nat m).mem_nhds rfl)).exists
    cases hj
  | point A =>
    have h1 := hPsi.eventually ((isOpen_basic A ∅).mem_nhds (mem_basic A ∅))
    have hfin : {m | a m = A}.Finite :=
      Set.Subsingleton.finite fun m hm m' hm' => a.injective (hm.trans hm'.symm)
    have h2 : ∀ᶠ m in atTop, a m ≠ A := by
      have := hfin.compl_mem_cofinite
      rwa [Nat.cofinite_eq_atTop] at this
    obtain ⟨j, hj1, hj2⟩ := (h1.and ((hitop.mono_left hU).eventually h2)).exists
    exact hj2 (inr_mem_basic_iff.1 hj1)

end TopologyByExample.PsiSpace

namespace TopologyByExample.MADPsiSpace

/-- The MAD Ψ-space does not embed in a Hausdorff Fréchet-Urysohn topological group. -/
theorem not_isEmbedding_frechetUrysohnGroup {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] [FrechetUrysohnSpace G] (e : MADPsiSpace → G) :
    ¬ Topology.IsEmbedding e :=
  PsiSpace.not_isEmbedding_frechetUrysohnGroup maximal_infiniteMADFamily
    infinite_infiniteMADFamily e

end TopologyByExample.MADPsiSpace

end

end _Consolidated_012

-- Source: TopologyByExample.Spaces.RSWHomeoGroup
section _Consolidated_013

/-!
# The homeomorphism group of the Rubin–Schori–Walsh space

The Rubin–Schori–Walsh space is a separable metrizable space with a dense set of isolated points
that is not `σ`-compact. Permuting isolated points therefore makes inversion discontinuous for the
compact-open topology on its homeomorphism group
(`TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_dense_isolated_not_sigmaCompact`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

/-- The homeomorphism group of the Rubin–Schori–Walsh space is not a topological group in the
compact-open topology. -/
theorem rswSpace_not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup RSWSpace :=
  HomeoGroups.not_compactOpenHomeoGroup_of_dense_isolated_not_sigmaCompact
    rswSpace_dense_isolated rswSpace_not_sigmaCompact

end TopologyByExample

end

end _Consolidated_013
