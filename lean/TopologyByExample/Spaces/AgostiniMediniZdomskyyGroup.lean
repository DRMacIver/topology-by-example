/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Data.Finsupp.Basic
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Ordinal.FixedPoint
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.MetricSpace.Polish
public import TopologyByExample.Theorems.EventualBounds
public import TopologyByExample.Theorems.HomeomorphismGroupCore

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
