/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.OscillatoryGraph
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.SparseTwin025
import all TopologyByExample.Spaces.SparseTwin025
public import TopologyByExample.Spaces.SparseTwin052
public import TopologyByExample.Spaces.SparseTwin057
public import TopologyByExample.Theorems.TinyBundle063
public import TopologyByExample.Theorems.IndecomposableHomogeneity
public import TopologyByExample.Theorems.SolenoidProducts
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.LeafBundle017`

Sparse DAG bundle of 7 module(s) preserving tree sparsity for parallel builds.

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
  · exact ⟨∅, isOpen_empty.isGδ, by simp only [hCe, empty_subset, inf_of_le_right]⟩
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
      ext z; simp only [mem_ofPred_eq, Finset.mem_Iic, mem_iInter, mem_preimage, mem_singleton_iff]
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
      have hmem : β.val ∈ s := by by_contra h; simp only [h, ↓reduceIte, ne_eq,
          not_true_eq_false] at hβ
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
          have : c β = 0 := by simp only [Finsupp.onFinset_apply, h, ↓reduceIte, c]
          exact Finsupp.mem_support_iff.mp hβ this
        exact Finset.mem_map.mpr ⟨⟨β.val, hmem⟩, Finset.mem_attach _ _, rfl⟩) _
        (fun _ _ ↦ by simp only [CharP.cast_eq_zero, zero_mul])
    rw [h1, Finset.sum_map, ← Finset.sum_attach s (fun β ↦ (k β : ℤ) * domSeq β n)]
    refine Finset.sum_congr rfl fun x _ ↦ ?_
    have hemb : (emb x).val = x.val := rfl
    simp only [Finsupp.onFinset_apply, hemb, x.property, ↓reduceIte, c]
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
    simp only [Pi.add_apply, han, hbn, add_zero]
  neg_mem' {a} ha := by
    filter_upwards [ha] with n han
    simp only [Pi.neg_apply, han, neg_zero]

/-- **The Agostini–Medini–Zdomskyy $\lambda$-group** `X = Q + ⟨{f_α : α < 𝔟}⟩ ≤ ℤ^ω`. -/
def amzGroup : AddSubgroup (ℕ → ℤ) :=
  finSuppSubgroup ⊔ (Finsupp.linearCombination ℤ domSeq).range.toAddSubgroup

theorem domSeq_mem_amzGroup (α : Iio boundingNumber.ord) : domSeq α ∈ amzGroup := by
  refine AddSubgroup.mem_sup_right ?_
  exact ⟨Finsupp.single α 1, by simp only [Finsupp.linearCombination_single, one_smul]⟩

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
      simp only [hnot, ↓reduceIte, q]
    · rw [Finset.not_nonempty_iff_eq_empty] at hIe
      exact Eventually.of_forall fun n ↦ by simp only [hIe, Finset.notMem_empty, ↓reduceIte, q]
  refine ⟨q, hsub fun i hi ↦ ?_, finSuppSubgroup_le_amzGroup hqQ⟩
  have hqi : q i = x i := by simp only [Finset.mem_coe.mp hi, ↓reduceIte, q]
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
      simpa only [SetLike.coe_sort_coe, mk_prod, Cardinal.lift_uzero,
          mk_uLift] using Cardinal.mk_le_of_surjective hΦ_surj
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
      · simp only [↓reduceIte, Nat.cast_one, one_mul]
      · intro β _ hβδ; simp only [hβδ, ↓reduceIte, zero_mul]
      · intro hnot; exact absurd (Finset.mem_insert_self δ _) hnot
    have h2 : ∑ β ∈ c.support.erase α, ((c β).natAbs : ℤ) * domSeq β n =
        ∑ β ∈ s, ((if β ∈ c.support.erase α then (c β).natAbs else 0) : ℤ) * domSeq β n := by
      rw [← Finset.sum_subset (Finset.subset_insert δ (c.support.erase α))]
      · refine Finset.sum_congr rfl fun β hβ ↦ by simp only [Nat.cast_natAbs, Int.cast_abs,
          Int.cast_eq, hβ, ↓reduceIte]
      · intro β _ hβnot; simp only [hβnot, ↓reduceIte, zero_mul]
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
          have hc0 : c β.val ≠ 0 := by simpa only [ne_eq, Finsupp.onFinset_apply,
              cA] using Finsupp.mem_support_iff.mp hβ
          exact Finset.mem_map.mpr
            ⟨⟨β.val, Finsupp.mem_support_iff.mpr hc0⟩, Finset.mem_attach _ _, rfl⟩) _
          (fun _ _ ↦ by simp only [zero_mul])
      change (cA.sum fun β v ↦ v * domSeq β.val n) = ∑ β ∈ c.support, c β * domSeq β n
      rw [h1, Finset.sum_map, ← Finset.sum_attach c.support (fun β ↦ c β * domSeq β n)]
      refine Finset.sum_congr rfl fun x _ ↦ by
        have hemb : (emb x).val = x.val := rfl
        simp only [Finsupp.onFinset_apply, hemb, cA]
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
    simp only [ne_of_gt hn, ↓reduceIte, e_m]
  let y : amzGroup := ⟨x.val + e_m, amzGroup.add_mem x.property (finSuppSubgroup_le_amzGroup he_m)⟩
  have hyU : y.val ∈ U := hsub fun i hi ↦ by
    have him : i ≠ m := fun h ↦ hm_not (h ▸ hi)
    simpa only [Pi.add_apply, him, ↓reduceIte, add_zero, e_m, y] using (hV i hi).2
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
        simp only [hnot, ↓reduceIte, q]
      · rw [Finset.not_nonempty_iff_eq_empty] at hIe
        exact Eventually.of_forall fun n ↦ by simp only [hIe, Finset.notMem_empty, ↓reduceIte, q]
    refine ⟨⟨q, finSuppSubgroup_le_amzGroup hqQ⟩, ?_, hqQ⟩
    rw [← hU₀eq]
    refine hsub fun i hi ↦ ?_
    have hqi : q i = x.val i := by simp only [Finset.mem_coe.mp hi, ↓reduceIte, q]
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
    simp only [ne_of_gt hn, ↓reduceIte, z]
  let zx : amzGroup := ⟨z, finSuppSubgroup_le_amzGroup hzQ⟩
  have hzxU : zx ∈ U := by
    apply hWU
    rw [← hW₀eq]
    exact hsub₀ fun i hi ↦ by
      have him : i ≠ m := fun h ↦ hm_not (h ▸ hi)
      simpa only [him, ↓reduceIte, Pi.zero_apply, z, zx] using (hV₀ i hi).2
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
          (mem_iUnion.mpr ⟨[], by simp only [List.map_nil, List.sum_nil, mem_singleton_iff]⟩)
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
              | nil => simp only [List.map_nil, List.sum_nil, neg_zero, List.reverse_nil]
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
        ext z; simp only [mem_range, iInter_exists, iInter_iInter_eq', mem_iInter, mem_compl_iff,
            mem_preimage, mem_singleton_iff, sInter_image]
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
      simp only [sub_eq_add_neg, neg_add_rev, neg_neg, neg_add_cancel_right]
    rw [this]
    exact D.add_mem (D.neg_mem hx₁D) hhyD
  exact disjoint_left.mp hDE_disj hyD hyE

end TopologyByExample.AgostiniMediniZdomskyy

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.ArensHomeoFixed
section _Consolidated_002

/-!
# A fixed-point-free homeomorphism of the simplified Arens square

Reflection exchanges the two corners. Squaring the height simultaneously moves every point
of the open square. The inverse reflects in the same axis and takes square roots.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.SimplifiedArensSquare

private structure Height where
  f : ℝ → ℝ
  cont : Continuous f
  zero : f 0 = 0
  bounds : ∀ y, 0 < y → y < 1 → 0 < f y ∧ f y < 1

private def Height.move (h : Height) (p : SimplifiedArensSquare) : SimplifiedArensSquare :=
  ⟨(1 - p.toPlane.1, h.f p.toPlane.2), by
    rcases p.cases with rfl | rfl | ⟨hx, hx', hy, hy'⟩
    · exact .inr (.inl (by simp only [toPlane_left, sub_zero, h.zero]))
    · exact .inl (by simp only [toPlane_right, sub_self, h.zero])
    · exact .inr (.inr ⟨sub_pos.mpr hx', sub_lt_self _ hx, h.bounds _ hy hy'⟩)⟩

private theorem Height.move_left (h : Height) : h.move left = right :=
  toPlane_injective (show (1 - (0 : ℝ), h.f 0) = (1, 0) by simp only [sub_zero, h.zero])

private theorem Height.move_right (h : Height) : h.move right = left :=
  toPlane_injective (show (1 - (1 : ℝ), h.f 0) = (0, 0) by simp only [sub_self, h.zero])

private theorem Height.pos (h : Height) {p : SimplifiedArensSquare} (hp : p.toPlane.2 ≠ 0) :
    0 < (h.move p).toPlane.2 :=
  (h.bounds _ (bounds_of_ne hp).2.2.1 (bounds_of_ne hp).2.2.2).1

private theorem Height.small (h : Height) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ p : SimplifiedArensSquare, p.toPlane.2 < δ → (h.move p).toPlane.2 < ε := by
  obtain ⟨δ, hδ, hsub⟩ := Metric.isOpen_iff.mp (isOpen_Iio.preimage h.cont) 0
    (show h.f 0 < ε by rwa [h.zero])
  refine ⟨δ, hδ, fun p hp ↦ hsub ?_⟩
  simpa only [Metric.mem_ball, dist_zero_right, Real.norm_eq_abs,
      abs_of_nonneg p.snd_nonneg] using hp

private theorem Height.continuous_move (h : Height) : Continuous h.move := by
  refine continuous_iff_continuousAt.mpr fun p ↦
    ((hasBasis_nhds p).tendsto_iff (hasBasis_nhds (h.move p))).mpr fun ε hε ↦ ?_
  obtain ⟨δ, hδ, hsmall⟩ := h.small hε
  rcases p.cases with rfl | rfl | hp
  · rw [h.move_left, basic_right]
    refine ⟨δ, hδ, fun q hq ↦ ?_⟩
    rw [basic_left] at hq
    rcases hq with rfl | ⟨hx, hy, hn⟩
    · exact Or.inl h.move_left
    exact Or.inr ⟨show 1 / 2 < 1 - q.toPlane.1 by linarith, hsmall q hy, (h.pos hn).ne'⟩
  · rw [h.move_right, basic_left]
    refine ⟨δ, hδ, fun q hq ↦ ?_⟩
    rw [basic_right] at hq
    rcases hq with rfl | ⟨hx, hy, hn⟩
    · exact Or.inl h.move_right
    exact Or.inr ⟨show 1 - q.toPlane.1 < 1 / 2 by linarith, hsmall q hy, (h.pos hn).ne'⟩
  · let F : ℝ × ℝ → ℝ × ℝ := fun z ↦ (1 - z.1, h.f z.2)
    have hc : Continuous F :=
      (continuous_const.sub continuous_fst).prodMk (h.cont.comp _root_.continuous_snd)
    obtain ⟨r, hr, hdist⟩ := Metric.continuousAt_iff.mp (hc.continuousAt (x := p.toPlane)) ε hε
    refine ⟨r, hr, fun q hq ↦ ?_⟩
    rw [basic_of_ne hp.2.2.1.ne'] at hq
    rw [basic_of_ne (h.pos hp.2.2.1.ne').ne']
    exact ⟨hdist hq.1, (h.pos hq.2).ne'⟩

private def square : Height where
  f y := y ^ 2
  cont := continuous_id.pow 2
  zero := by norm_num
  bounds y hy hy' := ⟨by positivity, by nlinarith⟩

private def root : Height where
  f := Real.sqrt
  cont := Real.continuous_sqrt
  zero := Real.sqrt_zero
  bounds y hy hy' := ⟨Real.sqrt_pos.mpr hy, (Real.sqrt_lt' one_pos).mpr (by simpa only [one_pow])⟩

/-- Reflection in the vertical midline combined with squaring the height. -/
def reflectSquare : SimplifiedArensSquare ≃ₜ SimplifiedArensSquare where
  toFun := square.move
  invFun := root.move
  left_inv p := by
    apply toPlane_injective
    exact Prod.ext (sub_sub_cancel _ _) (Real.sqrt_sq p.snd_nonneg)
  right_inv p := by
    apply toPlane_injective
    exact Prod.ext (sub_sub_cancel _ _) (Real.sq_sqrt p.snd_nonneg)
  continuous_toFun := square.continuous_move
  continuous_invFun := root.continuous_move

/-- The simplified Arens square admits a fixed-point-free homeomorphism. -/
theorem not_homeomorphismFixedPointProperty :
    ¬HomeomorphismFixedPointProperty SimplifiedArensSquare := by
  intro h
  obtain ⟨p, hp⟩ := h.out reflectSquare
  have hx : 1 - p.toPlane.1 = p.toPlane.1 := congrArg (fun x ↦ x.toPlane.1) hp
  have hy : p.toPlane.2 ^ 2 = p.toPlane.2 := congrArg (fun x ↦ x.toPlane.2) hp
  rcases p.cases with rfl | rfl | hb
  · norm_num at hx
  · norm_num at hx
  · nlinarith [hb.2.2.1, hb.2.2.2]

end TopologyByExample.SimplifiedArensSquare

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.CubeIsolatedPoint
section _Consolidated_003

/-!
# Two compact nonmetrizable Cantor cubes with an isolated point

Adjoin a point to the cube indexed by a free ultrafilter and to the cube indexed by
the subsets of the real line. The former fails countable dense homogeneity, while
the latter has no countable dense set. Each new point is fixed by every homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Cardinal
open TopologyByExample.HomeoGroups
open TopologyByExample.OpenProblems.Solutions

namespace TopologyByExample.CubeIsolatedPoint

variable {ι : Type} [Infinite ι]

/-- An infinite Boolean cube is homeomorphic to its countable power. -/
theorem power_equiv : Nonempty ((ι → Bool) ≃ₜ (ℕ → ι → Bool)) := by
  obtain ⟨e⟩ : Nonempty (ι ≃ ℕ × ι) := by
    rw [← Cardinal.eq, mk_prod, mk_nat, lift_id, lift_id, aleph0_mul_mk_eq]
  exact ⟨(Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) e).trans Homeomorph.piCurry⟩

/-- An infinite Boolean cube has no isolated points. -/
theorem crowded : ¬HasIsolatedPoint (ι → Bool) := by
  obtain ⟨e⟩ := power_equiv (ι := ι)
  exact fun h ↦ PolishSpaces.piNat_not_hasIsolatedPoint
    ((Homeomorph.hasIsolatedPoint_iff e).mp h)

private theorem not_torsion : ¬TorsionHomeomorphismGroup ((ι → Bool) ⊕ Unit) := by
  obtain ⟨e⟩ := power_equiv (ι := ι)
  exact sum_unit_not_torsion fun h ↦ countablePower_not_torsion
    ((Homeomorph.torsionHomeomorphismGroup_iff e).mp h)

omit [Infinite ι] in
private theorem slh : StronglyLocallyHomogeneousSpace ((ι → Bool) ⊕ Unit) := by
  obtain ⟨g, hg⟩ := PolishSpaces.bool_admitsTopologicalGroupStructure.out
  have : AdmitsTopologicalGroupStructure (ι → Bool) := ⟨⟨inferInstance, inferInstance⟩⟩
  have : BihomogeneousSpace (ι → Bool) := PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous
  have : HomogeneousSpace (ι → Bool) := PolishSpaces.bihomogeneous_homogeneous
  exact sum_unit_slh_iff.mpr
    (ClopenTranslationSwap.stronglyLocallyHomogeneousSpace_of_zeroDimensional HomogeneousSpace.out)

open PolishSpaces TbeOp5061.UltrafilterCantorCube in
/-- A compact nonmetrizable strongly locally homogeneous space with the homeomorphism
fixed-point property that fails countable dense homogeneity. -/
theorem exists_not_cdh :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬TorsionHomeomorphismGroup X ∧ ¬HomogeneousSpace X ∧
      HomeomorphismFixedPointProperty X ∧ StronglyLocallyHomogeneousSpace X ∧
      ¬CountableDenseHomogeneousSpace X ∧ T2Space X ∧ CompactSpace X ∧ ¬MetrizableSpace X := by
  have : Infinite Idx := Infinite.of_injective coordSeq (by
    intro m n h
    exact Set.singleton_injective (compl_injective (congrArg Subtype.val h)))
  have hno : ¬HasIsolatedPoint Cube := crowded
  refine ⟨Cube ⊕ Unit, inferInstance, inferInstance, not_torsion, sum_unit_not_homogeneous hno,
    sum_unit_hfpp hno, CubeIsolatedPoint.slh, fun h ↦ not_cdh ((sum_unit_cdh_iff hno).mp h),
    inferInstance, inferInstance, sum_unit_not_metrizable ?_⟩
  intro hm
  let := metrizableSpaceMetric Cube
  have : SecondCountableTopology Cube := EMetric.secondCountable_of_sigmaCompact Cube
  exact not_cdh
    (compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_countableDenseHomogeneous
      hno)

/-- A compact nonmetrizable strongly locally homogeneous space with the homeomorphism
fixed-point property that is countable dense homogeneous. -/
theorem exists_cdh :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬TorsionHomeomorphismGroup X ∧ ¬HomogeneousSpace X ∧
      HomeomorphismFixedPointProperty X ∧ StronglyLocallyHomogeneousSpace X ∧
      CountableDenseHomogeneousSpace X ∧ T2Space X ∧ CompactSpace X ∧ ¬MetrizableSpace X := by
  have hno : ¬HasIsolatedPoint CantorCubeTwoToC.Space := crowded
  have hns : ¬SeparableSpace CantorCubeTwoToC.Space :=
    fun _ ↦ CantorCubeTwoToC.not_weightAtMostContinuum
      CompactHausdorff.separable_regular_weightAtMostContinuum
  have : CountableDenseHomogeneousSpace CantorCubeTwoToC.Space :=
    not_separable_countableDenseHomogeneous hns
  refine ⟨CantorCubeTwoToC.Space ⊕ Unit, inferInstance, inferInstance, not_torsion,
    sum_unit_not_homogeneous hno, sum_unit_hfpp hno, slh, sum_unit_cdh, inferInstance,
    inferInstance, sum_unit_not_metrizable ?_⟩
  intro hm
  let := metrizableSpaceMetric CantorCubeTwoToC.Space
  have : SecondCountableTopology CantorCubeTwoToC.Space :=
    EMetric.secondCountable_of_sigmaCompact _
  exact hns inferInstance

end TopologyByExample.CubeIsolatedPoint

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.CubeOrbitExamples
section _Consolidated_004

/-!
# Isolated points, Cantor cubes and solenoids

Two isolated points can be exchanged, whereas one is fixed. Adding the dyadic
solenoid keeps the orbits open but destroys strong local homogeneity. The size of
the cube controls countable dense homogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace
open TopologyByExample.HomeoGroups TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions
open TopologyByExample.OpenProblems.Solutions.TbeOp5061.UltrafilterCantorCube
open TopologyByExample.OpenProblems.Solutions.SolenoidProducts

namespace TopologyByExample.CubeOrbitExamples

private theorem no_hfpp {X : Type} [TopologicalSpace X] [Nontrivial X]
    (h : AdmitsTopologicalGroupStructure X) : ¬HomeomorphismFixedPointProperty X :=
  fun _ ↦ not_subsingleton X admitsGroup_hfpp_subsingleton

private theorem cube_group {ι : Type} : AdmitsTopologicalGroupStructure (ι → Bool) := by
  obtain ⟨g, hg⟩ := bool_admitsTopologicalGroupStructure.out
  exact ⟨⟨inferInstance, inferInstance⟩⟩

private theorem cube_slh {ι : Type} : StronglyLocallyHomogeneousSpace (ι → Bool) := by
  have : AdmitsTopologicalGroupStructure (ι → Bool) := cube_group
  have : BihomogeneousSpace (ι → Bool) := admitsTopologicalGroupStructure_bihomogeneous
  have : HomogeneousSpace (ι → Bool) := bihomogeneous_homogeneous
  exact ClopenTranslationSwap.stronglyLocallyHomogeneousSpace_of_zeroDimensional
    HomogeneousSpace.out

private theorem pair_not_hfpp {ι : Type} [Infinite ι] :
    ¬HomeomorphismFixedPointProperty ((ι → Bool) ⊕ Bool) :=
  sum_not_hfpp_of_both (no_hfpp cube_group) (no_hfpp bool_admitsTopologicalGroupStructure)

private theorem pair_slh {ι : Type} : StronglyLocallyHomogeneousSpace ((ι → Bool) ⊕ Bool) :=
  sum_slh_iff.mpr ⟨cube_slh, discrete_slh⟩

private theorem pair_not_torsion {ι : Type} [Infinite ι] :
    ¬TorsionHomeomorphismGroup ((ι → Bool) ⊕ Bool) := by
  obtain ⟨e⟩ := CubeIsolatedPoint.power_equiv (ι := ι)
  exact fun _ ↦ countablePower_not_torsion ((Homeomorph.torsionHomeomorphismGroup_iff e).mp
    (sum_torsion_reflects (Y := Bool)).1)

private theorem pair_not_homogeneous {ι : Type} [Infinite ι] :
    ¬HomogeneousSpace ((ι → Bool) ⊕ Bool) :=
  sum_not_homogeneous_of_inv (sum_preserves_inl_of_noIso_discrete CubeIsolatedPoint.crowded)

private theorem pair_not_metrizable {X : Type} [TopologicalSpace X] (h : ¬MetrizableSpace X) :
    ¬MetrizableSpace (X ⊕ Bool) := fun hm ↦ h (metrizableSpace_sum_iff.mp hm).1

private instance : Infinite Idx := Infinite.of_injective coordSeq (by
  intro m n h
  exact Set.singleton_injective (compl_injective (congrArg Subtype.val h)))

private theorem small_not_metrizable : ¬MetrizableSpace Cube := by
  intro hm
  let := metrizableSpaceMetric Cube
  have : SecondCountableTopology Cube := EMetric.secondCountable_of_sigmaCompact Cube
  exact not_cdh
    (compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_countableDenseHomogeneous
      CubeIsolatedPoint.crowded)

private theorem small_separable : SeparableSpace Cube :=
  by_contra fun h ↦ not_cdh (not_separable_countableDenseHomogeneous h)

private theorem large_not_separable : ¬SeparableSpace CantorCubeTwoToC.Space :=
  fun _ ↦ CantorCubeTwoToC.not_weightAtMostContinuum
    CompactHausdorff.separable_regular_weightAtMostContinuum

private theorem large_not_metrizable : ¬MetrizableSpace CantorCubeTwoToC.Space := by
  intro hm
  let := metrizableSpaceMetric CantorCubeTwoToC.Space
  have : SecondCountableTopology CantorCubeTwoToC.Space :=
    EMetric.secondCountable_of_sigmaCompact _
  exact large_not_separable inferInstance

/-- Two isolated points and a separable Cantor cube give strong local homogeneity
without countable dense homogeneity or the homeomorphism fixed-point property. -/
theorem pair_not_cdh :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬TorsionHomeomorphismGroup X ∧ ¬HomogeneousSpace X ∧
      ¬HomeomorphismFixedPointProperty X ∧ StronglyLocallyHomogeneousSpace X ∧
      ¬CountableDenseHomogeneousSpace X ∧ T2Space X ∧ CompactSpace X ∧ ¬MetrizableSpace X := by
  have : SeparableSpace Cube := small_separable
  exact ⟨Cube ⊕ Bool, inferInstance, inferInstance, pair_not_torsion, pair_not_homogeneous,
    pair_not_hfpp, pair_slh, fun h ↦ not_cdh
      ((sum_cdh_iff_of_noIsolatedPoint_discrete CubeIsolatedPoint.crowded).mp h).1,
    inferInstance, inferInstance, pair_not_metrizable small_not_metrizable⟩

/-- Two isolated points and a nonseparable Cantor cube give strong local homogeneity
and countable dense homogeneity without the homeomorphism fixed-point property. -/
theorem pair_cdh :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬TorsionHomeomorphismGroup X ∧ ¬HomogeneousSpace X ∧
      ¬HomeomorphismFixedPointProperty X ∧ StronglyLocallyHomogeneousSpace X ∧
      CountableDenseHomogeneousSpace X ∧ T2Space X ∧ CompactSpace X ∧ ¬MetrizableSpace X :=
  ⟨CantorCubeTwoToC.Space ⊕ Bool, inferInstance, inferInstance, pair_not_torsion,
    pair_not_homogeneous, pair_not_hfpp, pair_slh, not_separable_countableDenseHomogeneous
      (fun h ↦ large_not_separable (separableSpace_sum_iff.mp h).1),
    inferInstance, inferInstance, pair_not_metrizable large_not_metrizable⟩


section Solenoid

variable {ι A : Type} [TopologicalSpace A]

private abbrev WithSolenoid (ι A : Type) := S ⊕ ((ι → Bool) ⊕ A)

private theorem withSolenoid_not_abelian [Infinite ι] :
    ¬AbelianHomeomorphismGroup (WithSolenoid ι A) := by
  intro _
  have : AbelianHomeomorphismGroup ((ι → Bool) ⊕ A) := (sum_abelian_reflects (X := S)).2
  obtain ⟨e⟩ := CubeIsolatedPoint.power_equiv (ι := ι)
  exact countablePower_not_abelian
    ((Homeomorph.abelianHomeomorphismGroup_iff e).mp (sum_abelian_reflects (Y := A)).1)

private theorem withSolenoid_not_torsion :
    ¬TorsionHomeomorphismGroup (WithSolenoid ι A) :=
  fun _ ↦ dyadicSolenoid_not_torsion (sum_torsion_reflects (Y := (ι → Bool) ⊕ A)).1

private theorem withSolenoid_not_slh : ¬StronglyLocallyHomogeneousSpace (WithSolenoid ι A) :=
  fun h ↦ TbeOp5105.not_slh_of_indecomposable DyadicSolenoid.indecomposable (sum_slh_iff.mp h).1

private theorem withSolenoid_not_metrizable (h : ¬MetrizableSpace (ι → Bool)) :
    ¬MetrizableSpace (WithSolenoid ι A) :=
  fun hm ↦ h (metrizableSpace_sum_iff.mp (metrizableSpace_sum_iff.mp hm).2).1

private theorem withSolenoid_cdh :
    CountableDenseHomogeneousSpace (WithSolenoid (Set ℝ) A) :=
  not_separable_countableDenseHomogeneous fun h ↦
    large_not_separable (separableSpace_sum_iff.mp (separableSpace_sum_iff.mp h).2).1

private theorem withSolenoid_not_hfpp [Infinite ι] :
    ¬HomeomorphismFixedPointProperty (WithSolenoid ι Bool) :=
  sum_not_hfpp_of_both (no_hfpp dyadicSolenoid_admitsTopologicalGroupStructure) pair_not_hfpp

private theorem withSolenoid_hfpp [Infinite ι] :
    HomeomorphismFixedPointProperty (WithSolenoid ι Unit) := by
  have : HomeomorphismFixedPointProperty ((ι → Bool) ⊕ Unit) :=
    sum_unit_hfpp CubeIsolatedPoint.crowded
  exact sum_hfpp_of_right_of_inv sum_preserves_inl_of_connected_nontrivial_totallyDisconnected

variable [DiscreteTopology A]

private theorem withSolenoid_openOrbits : OpenOrbitsSpace (WithSolenoid ι A) := by
  have : BihomogeneousSpace S := solenoid_bihomogeneous
  have : HomogeneousSpace S := bihomogeneous_homogeneous
  have : OpenOrbitsSpace S := homogeneous_openOrbits
  have : StronglyLocallyHomogeneousSpace ((ι → Bool) ⊕ A) :=
    sum_slh_iff.mpr ⟨cube_slh, discrete_slh⟩
  have : OpenOrbitsSpace ((ι → Bool) ⊕ A) := slh_openOrbits
  exact sum_openOrbits

private theorem withSolenoid_not_homogeneous : ¬HomogeneousSpace (WithSolenoid ι A) :=
  sum_not_homogeneous_of_connected_nontrivial_totallyDisconnected

private theorem withSolenoid_not_cdh [Finite A] :
    ¬CountableDenseHomogeneousSpace (WithSolenoid Idx A) := by
  have : SeparableSpace Cube := small_separable
  exact fun h ↦ solenoid_not_cdh
    (sum_cdh_iff_of_connected_nontrivial_totallyDisconnected.mp h).1

end Solenoid

/-- The solenoid, a separable Cantor cube and two isolated points give open
orbits without the homeomorphism fixed-point property. -/
theorem solenoid_not_hfpp_not_cdh :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬AbelianHomeomorphismGroup X ∧ ¬TorsionHomeomorphismGroup X ∧
      ¬HomogeneousSpace X ∧ OpenOrbitsSpace X ∧ ¬HomeomorphismFixedPointProperty X ∧
      ¬StronglyLocallyHomogeneousSpace X ∧ ¬CountableDenseHomogeneousSpace X ∧
      T2Space X ∧ CompactSpace X ∧ ¬MetrizableSpace X :=
  ⟨WithSolenoid Idx Bool, inferInstance, inferInstance, withSolenoid_not_abelian,
    withSolenoid_not_torsion, withSolenoid_not_homogeneous, withSolenoid_openOrbits,
    withSolenoid_not_hfpp, withSolenoid_not_slh, withSolenoid_not_cdh,
    inferInstance, inferInstance, withSolenoid_not_metrizable small_not_metrizable⟩

/-- The solenoid, a nonseparable Cantor cube and two isolated points give open
orbits without the homeomorphism fixed-point property. -/
theorem solenoid_not_hfpp_cdh :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬AbelianHomeomorphismGroup X ∧ ¬TorsionHomeomorphismGroup X ∧
      ¬HomogeneousSpace X ∧ OpenOrbitsSpace X ∧ ¬HomeomorphismFixedPointProperty X ∧
      ¬StronglyLocallyHomogeneousSpace X ∧ CountableDenseHomogeneousSpace X ∧
      T2Space X ∧ CompactSpace X ∧ ¬MetrizableSpace X :=
  ⟨WithSolenoid (Set ℝ) Bool, inferInstance, inferInstance, withSolenoid_not_abelian,
    withSolenoid_not_torsion, withSolenoid_not_homogeneous, withSolenoid_openOrbits,
    withSolenoid_not_hfpp, withSolenoid_not_slh, withSolenoid_cdh,
    inferInstance, inferInstance, withSolenoid_not_metrizable large_not_metrizable⟩

/-- The solenoid, a separable Cantor cube and one isolated point give open
orbits with the homeomorphism fixed-point property. -/
theorem solenoid_hfpp_not_cdh :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬AbelianHomeomorphismGroup X ∧ ¬TorsionHomeomorphismGroup X ∧
      ¬HomogeneousSpace X ∧ OpenOrbitsSpace X ∧ HomeomorphismFixedPointProperty X ∧
      ¬StronglyLocallyHomogeneousSpace X ∧ ¬CountableDenseHomogeneousSpace X ∧
      T2Space X ∧ CompactSpace X ∧ ¬MetrizableSpace X :=
  ⟨WithSolenoid Idx Unit, inferInstance, inferInstance, withSolenoid_not_abelian,
    withSolenoid_not_torsion, withSolenoid_not_homogeneous, withSolenoid_openOrbits,
    withSolenoid_hfpp, withSolenoid_not_slh, withSolenoid_not_cdh,
    inferInstance, inferInstance, withSolenoid_not_metrizable small_not_metrizable⟩

/-- The solenoid, a nonseparable Cantor cube and one isolated point give open
orbits with the homeomorphism fixed-point property. -/
theorem solenoid_hfpp_cdh :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬AbelianHomeomorphismGroup X ∧ ¬TorsionHomeomorphismGroup X ∧
      ¬HomogeneousSpace X ∧ OpenOrbitsSpace X ∧ HomeomorphismFixedPointProperty X ∧
      ¬StronglyLocallyHomogeneousSpace X ∧ CountableDenseHomogeneousSpace X ∧
      T2Space X ∧ CompactSpace X ∧ ¬MetrizableSpace X :=
  ⟨WithSolenoid (Set ℝ) Unit, inferInstance, inferInstance, withSolenoid_not_abelian,
    withSolenoid_not_torsion, withSolenoid_not_homogeneous, withSolenoid_openOrbits,
    withSolenoid_hfpp, withSolenoid_not_slh, withSolenoid_cdh,
    inferInstance, inferInstance, withSolenoid_not_metrizable large_not_metrizable⟩

end TopologyByExample.CubeOrbitExamples

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.OscillatoryHomeoFixed
section _Consolidated_005

/-!
# Rational translations of the oscillatory graph

At a pole, subtracting the continuous remainder from the vertical coordinate
recovers a single weighted sine. Rational translation preserves the sine argument
at the corresponding pole, changing only the weight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.OscillatoryGraph

private theorem continuous_height : Continuous (fun p : Space ↦ oscillation (projection p)) := by
  have h : (fun p : Space ↦ oscillation (projection p)) = fun p ↦ p.val.2 := by
    funext p
    exact (Set.mem_graphOn.mp p.property).2
  rw [h]
  exact continuous_snd.comp continuous_subtypeVal

private theorem continuousAt_pole_term (n : ℕ) {p : Space} (hp : projection p = rational n) :
    ContinuousAt (fun z ↦ term n (projection z)) p := by
  have hr : ContinuousAt (remainder n) (projection p) := hp.symm ▸ continuousAt_remainder n
  have he : (fun z ↦ term n (projection z)) =
      fun z ↦ oscillation (projection z) - remainder n (projection z) := by
    funext z
    rw [oscillation_eq_term_add_remainder n, add_sub_cancel_right]
  rw [he]
  exact continuous_height.continuousAt.sub (hr.comp continuous_projection.continuousAt)

private theorem continuous_shift_height (r : ℚ) :
    Continuous (fun p : Space ↦ oscillation (projection p + r)) := by
  have hx : Continuous (fun p : Space ↦ projection p + r) :=
    continuous_projection.add continuous_const
  apply continuous_iff_continuousAt.mpr
  intro p
  by_cases h : ∀ m, projection p + r ≠ rational m
  · exact (continuousAt_oscillation h).comp (f := fun z ↦ projection z + r) hx.continuousAt
  push Not at h
  obtain ⟨m, hm⟩ := h
  obtain ⟨n, hn⟩ := rational_surjective ((Denumerable.eqv ℚ).symm m - r)
  have hp : projection p = rational n := by
    rw [hn, Rat.cast_sub]
    exact eq_sub_iff_add_eq.mpr hm
  have hr : ContinuousAt (remainder m) (projection p + r) := hm.symm ▸ continuousAt_remainder m
  have he : (fun z : Space ↦ oscillation (projection z + r)) =
      fun z ↦ weight m / weight n * term n (projection z) + remainder m (projection z + r) := by
    funext z
    rw [oscillation_eq_term_add_remainder m, term, term, ← hm, ← hp,
      add_sub_add_right_eq_sub, ← mul_assoc, div_mul_cancel₀ _ (weight_pos n).ne']
  rw [he]
  exact (continuousAt_const.mul (continuousAt_pole_term n hp)).add
    (hr.comp (f := fun z ↦ projection z + r) hx.continuousAt)

private theorem continuous_shift (r : ℚ) :
    Continuous (fun p : Space ↦ point (projection p + r)) :=
  ((continuous_projection.add continuous_const).prodMk (continuous_shift_height r)).subtype_mk _

/-- Translate the horizontal coordinate by a rational and follow the graph. -/
def translation (r : ℚ) : Space ≃ₜ Space where
  toFun p := point (projection p + r)
  invFun p := point (projection p + (-r : ℚ))
  left_inv := by intro p; simp only [projection_point, Rat.cast_neg, add_neg_cancel_right,
      point_projection]
  right_inv := by intro p; simp only [Rat.cast_neg, projection_point, neg_add_cancel_right,
      point_projection]
  continuous_toFun := continuous_shift r
  continuous_invFun := continuous_shift (-r)

/-- Translation by one on the graph has no fixed point. -/
theorem not_homeomorphismFixedPointProperty : ¬HomeomorphismFixedPointProperty Space := by
  intro h
  obtain ⟨p, hp⟩ := h.out (translation 1)
  have he : projection p + ((1 : ℚ) : ℝ) = projection p := congrArg projection hp
  simp only [Rat.cast_one, add_eq_left, one_ne_zero] at he

end TopologyByExample.OscillatoryGraph

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.ShadowedRigid
section _Consolidated_006

/-!
# A space with a cofinite shadow copy

Let `Y` be a rigid, Hausdorff, locally arc connected space without isolated points and of
cardinality at least the continuum. Add to `Y` a shadow copy: a set is open when its trace on `Y`
is open, its trace on the shadows is empty or cofinite, and it contains `y` whenever it contains
the shadow of `y`.

The points of `Y` are separated by open sets from some other point, while a shadow is separated
from no point; so a homeomorphism preserves `Y`, restricts to a homeomorphism of `Y`, hence is the
identity on `Y`, and then fixes each shadow, the only shadow in the closure of its point. The tails
of the shadows of a sequence of distinct points, together with those points, are compact saturated
sets with empty intersection, so the space is not well-filtered. Near a point of `Y` the space is
`Y`; an open set containing a shadow is arc connected: a point of `Y` leaves its path component
towards a shadow along an arc of `Y` whose endpoint is replaced by that shadow, and shadows are
joined through the cofinite shadow set, along which every injective path is continuous.

The rigid square gives the example.

The declarations are in the namespace `TopologyByExample.ShadowedRigid`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Function Cardinal
open scoped unitInterval

namespace TopologyByExample.ShadowedRigid

/-- The points of `Y` together with a shadow copy of them. -/
inductive Pt (Y : Type)
  | base (y : Y)
  | shadow (y : Y)

namespace Pt

variable {Y : Type} [TopologicalSpace Y]

/-- Open sets: open trace on `Y`, empty or cofinite trace on the shadows, and closed under
passing from a shadow to its point. -/
def IsOpenSet (U : Set (Pt Y)) : Prop :=
  IsOpen (base ⁻¹' U) ∧ ((shadow ⁻¹' U).Nonempty → (shadow ⁻¹' U)ᶜ.Finite) ∧
    ∀ y, shadow y ∈ U → base y ∈ U

/-- The topology of the shadowed space. -/
instance : TopologicalSpace (Pt Y) where
  IsOpen := IsOpenSet
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ by simp, fun _ _ ↦ mem_univ _⟩
  isOpen_inter s t hs ht := by
    have hs' : IsOpenSet s := hs
    have ht' : IsOpenSet t := ht
    refine ⟨hs'.1.inter ht'.1, fun hne ↦ ?_, fun y hy ↦ ⟨hs'.2.2 y hy.1, ht'.2.2 y hy.2⟩⟩
    obtain ⟨y₀, hy₀⟩ := hne
    have h1 := hs'.2.1 ⟨y₀, hy₀.1⟩
    have h2 := ht'.2.1 ⟨y₀, hy₀.2⟩
    refine (h1.union h2).subset fun y hy ↦ ?_
    by_contra h
    simp only [mem_union, mem_compl_iff, not_or, not_not, mem_preimage] at h
    exact hy ⟨h.1, h.2⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    · rintro ⟨y, s, hsS, hys⟩
      exact ((hS s hsS).2.1 ⟨y, hys⟩).subset fun z hz hzs ↦ hz ⟨s, hsS, hzs⟩
    · rintro y ⟨s, hsS, hys⟩
      exact ⟨s, hsS, (hS s hsS).2.2 y hys⟩

/-- Openness in the shadowed space. -/
theorem isOpenIff {U : Set (Pt Y)} : IsOpen U ↔ IsOpenSet U := Iff.rfl

omit [TopologicalSpace Y] in
/-- The inclusion of `Y` is injective. -/
theorem baseInjective : Injective (base : Y → Pt Y) := fun _ _ h ↦ Pt.base.inj h

omit [TopologicalSpace Y] in
/-- The shadow map is injective. -/
theorem shadowInjective : Injective (shadow : Y → Pt Y) := fun _ _ h ↦ Pt.shadow.inj h

/-- The inclusion of `Y` is continuous. -/
theorem continuousBase : Continuous (base : Y → Pt Y) := continuous_def.2 fun _ hU ↦ hU.1

/-- The inclusion of `Y` is open. -/
theorem isOpenImageBase {V : Set Y} (hV : IsOpen V) : IsOpen (base '' V : Set (Pt Y)) := by
  refine ⟨by rwa [preimage_image_eq _ baseInjective], ?_, ?_⟩
  · rintro ⟨y, z, -, h⟩
    cases h
  · rintro y ⟨z, -, h⟩
    cases h

/-- The complement of a point of `Y` and its shadow is open. -/
theorem isOpenAway [T1Space Y] (y : Y) :
    IsOpen ({p | p ≠ base y ∧ p ≠ shadow y} : Set (Pt Y)) := by
  refine ⟨?_, fun _ ↦ ?_, fun z hz ↦ ⟨?_, ?_⟩⟩
  · have : (base ⁻¹' {p : Pt Y | p ≠ base y ∧ p ≠ shadow y}) = {y}ᶜ := by
      ext z
      simp only [ne_eq, preimage_ofPred_eq, base.injEq, reduceCtorEq, not_false_eq_true, and_true,
          mem_ofPred_eq, mem_compl_iff, mem_singleton_iff]
    rw [this]
    exact isOpen_compl_singleton
  · refine (finite_singleton y).subset fun z hz ↦ ?_
    simp only [mem_compl_iff, mem_preimage, mem_ofPred_eq, ne_eq, reduceCtorEq,
      not_false_eq_true, Pt.shadow.injEq, true_and, not_not] at hz
    exact hz
  · simp only [ne_eq, Pt.base.injEq]
    intro h
    subst h
    exact hz.2 rfl
  · simp only [ne_eq, reduceCtorEq, not_false_eq_true]

/-- The complement of a shadow is open. -/
theorem isOpenNotShadow (y : Y) : IsOpen ({p | p ≠ shadow y} : Set (Pt Y)) := by
  refine ⟨?_, fun _ ↦ ?_, fun z _ ↦ by simp⟩
  · have : (base ⁻¹' {p : Pt Y | p ≠ shadow y}) = Set.univ := by
      ext z
      simp only [ne_eq, preimage_ofPred_eq, reduceCtorEq, not_false_eq_true, ofPred_true, mem_univ]
    rw [this]
    exact isOpen_univ
  · refine (finite_singleton y).subset fun z hz ↦ ?_
    simpa only [mem_singleton_iff, ne_eq, preimage_ofPred_eq, shadow.injEq,
        compl_ne_eq_singleton] using hz

/-- The points of the closure of a point. -/
theorem memClosureSingleton [T1Space Y] {x q : Pt Y} (h : x ∈ closure ({q} : Set (Pt Y))) :
    x = q ∨ ∃ y, q = base y ∧ x = shadow y := by
  cases q with
  | shadow w =>
    left
    by_contra hne
    obtain ⟨z, hz, hzq⟩ := mem_closure_iff.1 h _ (isOpenNotShadow w) hne
    exact hz hzq
  | base w =>
    by_contra hne
    push Not at hne
    have hx : x ∈ {p : Pt Y | p ≠ base w ∧ p ≠ shadow w} := ⟨hne.1, hne.2 w rfl⟩
    obtain ⟨z, hz, hzq⟩ := mem_closure_iff.1 h _ (isOpenAway w) hx
    rw [mem_singleton_iff] at hzq
    exact hz.1 hzq

/-- A shadow lies in the closure of its point. -/
theorem shadowMemClosure (y : Y) : shadow y ∈ closure ({base y} : Set (Pt Y)) :=
  mem_closure_iff.2 fun _ hU hy ↦ ⟨base y, hU.2.2 y hy, rfl⟩

/-- A point is separated from some other point. -/
def Sep (p : Pt Y) : Prop :=
  ∃ q, q ≠ p ∧ ∃ U V : Set (Pt Y), IsOpen U ∧ IsOpen V ∧ p ∈ U ∧ q ∈ V ∧ Disjoint U V

/-- A point of a nontrivial Hausdorff `Y` is separated from another point. -/
theorem sepBase [T2Space Y] [Nontrivial Y] (y : Y) : Sep (base y) := by
  obtain ⟨z, hz⟩ := exists_ne y
  obtain ⟨U, V, hU, hV, hyU, hzV, hUV⟩ := t2_separation hz.symm
  exact ⟨base z, fun h ↦ hz (baseInjective h), base '' U, base '' V, isOpenImageBase hU,
    isOpenImageBase hV, mem_image_of_mem _ hyU, mem_image_of_mem _ hzV,
    (disjoint_image_iff baseInjective).2 hUV⟩

/-- A shadow is separated from no point. -/
theorem notSepShadow [Infinite Y] (hinf : ∀ U : Set Y, IsOpen U → U.Nonempty → U.Infinite)
    (y : Y) : ¬ Sep (shadow y) := by
  rintro ⟨q, -, U, V, hU, hV, hpU, hqV, hUV⟩
  have hUf := hU.2.1 ⟨y, hpU⟩
  cases q with
  | shadow z =>
    have hVf := hV.2.1 ⟨z, hqV⟩
    obtain ⟨w, hw⟩ := ((hUf.union hVf).infinite_compl).nonempty
    simp only [mem_compl_iff, mem_union, mem_preimage, not_or, not_not] at hw
    exact disjoint_left.1 hUV hw.1 hw.2
  | base z =>
    obtain ⟨w, hwV, hwU⟩ := ((hinf _ hV.1 ⟨z, hqV⟩).sdiff hUf).nonempty
    simp only [mem_compl_iff, mem_preimage, not_not] at hwU
    exact disjoint_left.1 hUV (hU.2.2 w hwU) hwV

/-- Homeomorphisms preserve separation from some point. -/
theorem sepMap (h : Pt Y ≃ₜ Pt Y) {p : Pt Y} (hp : Sep p) : Sep (h p) := by
  obtain ⟨q, hq, U, V, hU, hV, hpU, hqV, hUV⟩ := hp
  exact ⟨h q, h.injective.ne hq, h '' U, h '' V, h.isOpenMap U hU, h.isOpenMap V hV,
    mem_image_of_mem _ hpU, mem_image_of_mem _ hqV, (disjoint_image_iff h.injective).2 hUV⟩

/-- The underlying point of `Y`. -/
def proj : Pt Y → Y
  | base y => y
  | shadow y => y

section Rigid

variable [T2Space Y] [Infinite Y] (hinf : ∀ U : Set Y, IsOpen U → U.Nonempty → U.Infinite)
include hinf

omit [T2Space Y] in
/-- A point separated from another point lies in `Y`. -/
theorem baseOfSep {p : Pt Y} (hp : Sep p) : p = base (proj p) := by
  cases p with
  | base y => rfl
  | shadow y => exact absurd hp (notSepShadow hinf y)

/-- A homeomorphism maps `Y` into `Y`. -/
theorem mapBase (h : Pt Y ≃ₜ Pt Y) (y : Y) : h (base y) = base (proj (h (base y))) :=
  baseOfSep hinf (sepMap h (sepBase y))

/-- The restriction of a homeomorphism to `Y` is continuous. -/
theorem continuousProj (h : Pt Y ≃ₜ Pt Y) : Continuous fun y : Y ↦ proj (h (base y)) := by
  refine continuous_def.2 fun V hV ↦ ?_
  have : (fun y : Y ↦ proj (h (base y))) ⁻¹' V = base ⁻¹' (h ⁻¹' (base '' V)) := by
    ext y
    simp only [mem_preimage]
    rw [mapBase hinf h y, baseInjective.mem_set_image]
    rfl
  rw [this]
  exact ((isOpenImageBase hV).preimage h.continuous).1

/-- The shadowed space of a rigid space is rigid. -/
theorem rigidSpace [RigidSpace Y] : RigidSpace (Pt Y) := by
  refine ⟨fun h ↦ ?_⟩
  let g : Y ≃ₜ Y :=
    { toFun := fun y ↦ proj (h (base y))
      invFun := fun y ↦ proj (h.symm (base y))
      left_inv := fun y ↦ by
        change proj (h.symm (base (proj (h (base y))))) = y
        rw [← mapBase hinf h y, h.symm_apply_apply]
        rfl
      right_inv := fun y ↦ by
        change proj (h (base (proj (h.symm (base y))))) = y
        rw [← mapBase hinf h.symm y, h.apply_symm_apply]
        rfl
      continuous_toFun := continuousProj hinf h
      continuous_invFun := continuousProj hinf h.symm }
  have hg := RigidSpace.out g
  have hb : ∀ y, h (base y) = base y := fun y ↦ by
    rw [mapBase hinf h y]
    exact congrArg base (congrArg (fun f : Y ≃ₜ Y ↦ f y) hg)
  ext p
  cases p with
  | base y => exact hb y
  | shadow y =>
    have hmem : h (shadow y) ∈ closure ({base y} : Set (Pt Y)) := by
      have := mem_closure_image h.continuous.continuousAt (shadowMemClosure y)
      rwa [image_singleton, hb y] at this
    rcases memClosureSingleton hmem with he | ⟨z, hz, he⟩
    · exfalso
      have hs := sepMap h.symm (he ▸ sepBase y : Sep (h (shadow y)))
      rw [h.symm_apply_apply] at hs
      exact notSepShadow hinf y hs
    · rw [he, (baseInjective hz).symm]
      rfl

end Rigid

section WellFiltered

variable [T1Space Y] [Infinite Y]

/-- The tail of a sequence of distinct points, with their shadows. -/
def tail (e : ℕ ↪ Y) (m : ℕ) : Set (Pt Y) :=
  {p | ∃ n, m ≤ n ∧ (p = base (e n) ∨ p = shadow (e n))}

omit [TopologicalSpace Y] [T1Space Y] [Infinite Y] in
/-- The tails decrease. -/
theorem tailMono (e : ℕ ↪ Y) {a b : ℕ} (hab : a ≤ b) : tail e b ⊆ tail e a := by
  rintro p ⟨n, hn, hp⟩
  exact ⟨n, hab.trans hn, hp⟩

omit [T1Space Y] [Infinite Y] in
/-- Each tail is compact. -/
theorem isCompactTail (e : ℕ ↪ Y) (m : ℕ) : IsCompact (tail e m) := by
  classical
  refine isCompact_of_finite_subcover fun U hU hcover ↦ ?_
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcover (show shadow (e m) ∈ tail e m from
    ⟨m, le_rfl, Or.inr rfl⟩))
  have hfin : (shadow ⁻¹' U i₀)ᶜ.Finite := (hU i₀).2.1 ⟨_, hi₀⟩
  have hF : (tail e m \ U i₀).Finite := by
    refine ((hfin.image base).union (hfin.image shadow)).subset ?_
    rintro p ⟨⟨n, -, rfl | rfl⟩, hpU⟩
    · exact Or.inl ⟨e n, fun h ↦ hpU ((hU i₀).2.2 _ h), rfl⟩
    · exact Or.inr ⟨e n, hpU, rfl⟩
  obtain ⟨t, ht⟩ := hF.isCompact.elim_finite_subcover U hU (fun p hp ↦ hcover hp.1)
  refine ⟨insert i₀ t, fun p hp ↦ ?_⟩
  by_cases hpU : p ∈ U i₀
  · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hpU⟩
  · obtain ⟨i, hi, hpi⟩ := mem_iUnion₂.1 (ht ⟨hp, hpU⟩)
    exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hi, hpi⟩

omit [Infinite Y] in
/-- Each tail is saturated. -/
theorem isSaturatedTail (e : ℕ ↪ Y) (m : ℕ) : IsSaturated (tail e m) := by
  refine isSaturated_iff_forall_specLE.2 fun x hx q hxq ↦ ?_
  rcases memClosureSingleton hxq with rfl | ⟨y, rfl, rfl⟩
  · exact hx
  · obtain ⟨n, hn, h | h⟩ := hx
    · cases h
    · cases h
      exact ⟨n, hn, Or.inl rfl⟩

omit [TopologicalSpace Y] [T1Space Y] [Infinite Y] in
/-- The tails have empty intersection. -/
theorem sInterTail (e : ℕ ↪ Y) : ⋂₀ range (tail e) = ∅ := by
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  obtain ⟨n, -, h1⟩ := mem_sInter.1 hx _ (mem_range_self 0)
  obtain ⟨k, hk, h2⟩ := mem_sInter.1 hx _ (mem_range_self (n + 1))
  rcases h1 with rfl | rfl <;> rcases h2 with h | h <;>
    simp only [Pt.base.injEq, Pt.shadow.injEq, reduceCtorEq, e.injective.eq_iff] at h <;> omega

/-- The shadowed space of an infinite `T₁` space is not well-filtered. -/
theorem notWellFilteredSpace : ¬ WellFilteredSpace (Pt Y) := by
  intro hW
  let e := Infinite.natEmbedding Y
  obtain ⟨K, ⟨m, rfl⟩, hK⟩ := hW.exists_subset_of_sInter_subset (range (tail e))
    ⟨_, mem_range_self 0⟩
    (by
      rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
      exact ⟨tail e (max a b), mem_range_self _, tailMono e (le_max_left a b),
        tailMono e (le_max_right a b)⟩)
    (by
      rintro _ ⟨m, rfl⟩
      exact ⟨isCompactTail e m, isSaturatedTail e m⟩)
    ∅ isOpen_empty (by rw [sInterTail])
  exact hK (show base (e m) ∈ tail e m from ⟨m, le_rfl, Or.inl rfl⟩)

end WellFiltered

section Arcs

/-- Injective paths staying in a set make the set arc connected. -/
theorem injectivelyPathConnectedSpaceOf {X : Type*} [TopologicalSpace X] (S : Set X)
    (h : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → ∃ p : Path x y, Injective p ∧ ∀ t, p t ∈ S) :
    InjectivelyPathConnectedSpace S := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp, hpS⟩ := h x x.property y y.property fun h ↦ hxy (Subtype.ext h)
  exact ⟨⟨⟨fun t ↦ ⟨p t, hpS t⟩, p.continuous.subtype_mk _⟩, Subtype.ext p.source,
    Subtype.ext p.target⟩, fun s t hst ↦ hp (congrArg Subtype.val hst)⟩

/-- A property of all values passes to a concatenation. -/
theorem transForall {X : Type*} [TopologicalSpace X] {x y z : X} (p : Path x y) (q : Path y z)
    (Q : X → Prop) (hp : ∀ t, Q (p t)) (hq : ∀ t, Q (q t)) : ∀ t, Q (p.trans q t) := by
  intro t
  rw [Path.trans_apply]
  split_ifs
  · exact hp _
  · exact hq _

/-- Concatenation of injective paths meeting only at the junction is injective. -/
theorem injectiveTrans {X : Type*} [TopologicalSpace X] {x y z : X} (p : Path x y) (q : Path y z)
    (hp : Injective p) (hq : Injective q) (hmeet : ∀ s t, p s = q t → q t = y) :
    Injective (p.trans q) := by
  refine injective_path_trans p q hp hq fun s t h ↦ ?_
  have hy := hmeet s t h
  exact ⟨hp (h.trans (hy.trans p.target.symm)), hq (hy.trans q.source.symm)⟩

/-- Reversal keeps injectivity. -/
theorem injectiveSymm {X : Type*} [TopologicalSpace X] {x y : X} (p : Path x y)
    (hp : Injective p) : Injective p.symm := by
  intro s t h
  simp only [Path.symm_apply] at h
  exact unitInterval.symm_involutive.injective (hp h)

/-- Every injective map into the shadows is a continuous path. -/
theorem continuousShadow {φ : I → Y} (hφ : Injective φ) :
    Continuous fun t ↦ (shadow (φ t) : Pt Y) := by
  refine continuous_def.2 fun O hO ↦ ?_
  by_cases hne : (shadow ⁻¹' O).Nonempty
  · have hfin : (φ ⁻¹' (shadow ⁻¹' O)ᶜ).Finite := (hO.2.1 hne).preimage hφ.injOn
    have hcl : IsClosed (φ ⁻¹' (shadow ⁻¹' O)ᶜ) := hfin.isClosed
    have := hcl.isOpen_compl
    rw [← preimage_compl, compl_compl] at this
    exact this
  · have : (fun t ↦ (shadow (φ t) : Pt Y)) ⁻¹' O = ∅ :=
      eq_empty_of_forall_notMem fun t ht ↦ hne ⟨φ t, ht⟩
    rw [this]
    exact isOpen_empty

omit [TopologicalSpace Y] in
/-- An injective map of the interval into a cofinite set with prescribed distinct endpoints. -/
theorem existsCoreMap (hcard : 𝔠 ≤ #Y) {S : Set Y} (hS : Sᶜ.Finite) {c d : Y} (hc : c ∈ S)
    (hd : d ∈ S) (hcd : c ≠ d) :
    ∃ φ : I → Y, Injective φ ∧ φ 0 = c ∧ φ 1 = d ∧ ∀ t, φ t ∈ S := by
  have : Infinite Y := Cardinal.infinite_iff.2 (aleph0_lt_continuum.le.trans hcard)
  set S' : Set Y := S \ {c, d}
  have hfin : (S'ᶜ).Finite := by
    refine (hS.union (toFinite ({c, d} : Set Y))).subset fun z hz ↦ ?_
    simp only [S', mem_compl_iff, mem_sdiff, not_and, not_not] at hz
    by_cases hzS : z ∈ S
    · exact Or.inr (hz hzS)
    · exact Or.inl hzS
  have hmk : #S' = #Y := by
    have := mk_compl_of_infinite (S'ᶜ) (hfin.lt_aleph0.trans_le (aleph0_le_mk Y))
    rwa [compl_compl] at this
  obtain ⟨j⟩ := (Cardinal.le_def I S').1 (by rw [mk_unitInterval, hmk]; exact hcard)
  classical
  refine ⟨fun t ↦ if t = 0 then c else if t = 1 then d else (j t : Y), ?_, by simp, ?_, ?_⟩
  · have hj : ∀ t, (j t : Y) ≠ c ∧ (j t : Y) ≠ d := fun t ↦ by
      have := (j t).property
      simp only [S', mem_sdiff, mem_insert_iff, mem_singleton_iff, not_or] at this
      exact this.2
    intro s t hst
    simp only at hst
    by_cases hs0 : s = 0
    · by_cases ht0 : t = 0
      · rw [hs0, ht0]
      · by_cases ht1 : t = 1
        · simp only [hs0, ht1, ↓reduceIte, one_ne_zero] at hst
          exact (hcd hst).elim
        · simp only [hs0, ht0, ht1, ↓reduceIte] at hst
          exact ((hj t).1 hst.symm).elim
    · by_cases hs1 : s = 1
      · by_cases ht0 : t = 0
        · simp only [hs1, ht0, ↓reduceIte, one_ne_zero] at hst
          exact (hcd hst.symm).elim
        · by_cases ht1 : t = 1
          · rw [hs1, ht1]
          · simp only [hs1, ht0, ht1, ↓reduceIte, one_ne_zero] at hst
            exact ((hj t).2 hst.symm).elim
      · by_cases ht0 : t = 0
        · simp only [hs0, hs1, ht0, ↓reduceIte] at hst
          exact ((hj s).1 hst).elim
        · by_cases ht1 : t = 1
          · simp only [hs0, hs1, ht1, ↓reduceIte, one_ne_zero] at hst
            exact ((hj s).2 hst).elim
          · simp only [hs0, hs1, ht0, ht1, ↓reduceIte] at hst
            exact j.injective (Subtype.ext hst)
  · simp only [one_ne_zero, ↓reduceIte]
  · intro t
    by_cases h0 : t = 0
    · simp only [h0, ↓reduceIte, hc]
    · by_cases h1 : t = 1
      · simp only [h1, one_ne_zero, ↓reduceIte, hd]
      · simp only [h0, h1, ↓reduceIte]
        exact (j t).property.1

/-- An arc of `Y` whose endpoint is replaced by its shadow. -/
noncomputable def approach {a w : Y} (α : Path a w) : Path (base a) (shadow w : Pt Y) where
  toFun t := by
    classical
    exact if t = 1 then shadow w else base (α t)
  continuous_toFun := by
    classical
    refine continuous_def.2 fun O hO ↦ ?_
    by_cases hw : shadow w ∈ O
    · have : (fun t ↦ if t = 1 then (shadow w : Pt Y) else base (α t)) ⁻¹' O =
          α ⁻¹' (base ⁻¹' O) := by
        ext t
        by_cases ht : t = 1
        · subst ht
          simp only [mem_preimage, ↓reduceIte, Path.target]
          exact ⟨fun _ ↦ hO.2.2 w hw, fun _ ↦ hw⟩
        · simp only [mem_preimage, ht, ↓reduceIte]
      rw [this]
      exact hO.1.preimage α.continuous
    · have : (fun t ↦ if t = 1 then (shadow w : Pt Y) else base (α t)) ⁻¹' O =
          α ⁻¹' (base ⁻¹' O) ∩ {1}ᶜ := by
        ext t
        by_cases ht : t = 1
        · subst ht
          simp only [mem_preimage, ↓reduceIte, hw, mem_inter_iff, Path.target, mem_compl_iff,
              mem_singleton_iff, not_true_eq_false, and_false]
        · simp only [mem_preimage, ht, ↓reduceIte, mem_inter_iff, mem_compl_iff, mem_singleton_iff,
            not_false_eq_true, and_true]
      rw [this]
      exact (hO.1.preimage α.continuous).inter isOpen_compl_singleton
  source' := by simp only [zero_ne_one, ↓reduceIte, Path.source]
  target' := by simp only [↓reduceIte]

/-- Values of an approach arc. -/
theorem approachApply {a w : Y} (α : Path a w) (t : I) :
    approach α t = shadow w ∨ approach α t = base (α t) := by
  classical
  change (if t = 1 then shadow w else base (α t)) = shadow w ∨
    (if t = 1 then shadow w else base (α t)) = base (α t)
  by_cases ht : t = 1
  · simp only [ht, ↓reduceIte, Path.target, reduceCtorEq, or_false]
  · simp only [ht, ↓reduceIte, reduceCtorEq, or_true]

/-- An approach arc meets the shadows only at its endpoint. -/
theorem approachShadow {a w z : Y} (α : Path a w) {t : I} (h : approach α t = shadow z) :
    t = 1 ∧ z = w := by
  classical
  change (if t = 1 then shadow w else base (α t)) = shadow z at h
  by_cases ht : t = 1
  · simp only [ht, ↓reduceIte, Pt.shadow.injEq] at h
    exact ⟨ht, h.symm⟩
  · simp only [ht, ↓reduceIte, reduceCtorEq] at h

/-- An approach arc along an injective path is injective. -/
theorem approachInjective {a w : Y} (α : Path a w) (hα : Injective α) :
    Injective (approach α) := by
  classical
  intro s t h
  change (if s = 1 then shadow w else base (α s)) = (if t = 1 then shadow w else base (α t)) at h
  by_cases hs : s = 1 <;> by_cases ht : t = 1 <;> simp only [hs, ht, ↓reduceIte, reduceCtorEq,
    Pt.base.injEq] at h
  · rw [hs, ht]
  · exact hα h

end Arcs

section LocallyArc

variable [T2Space Y] [LocallyArcConnectedSpace Y]
  (hinf : ∀ U : Set Y, IsOpen U → U.Nonempty → U.Infinite) (hcard : 𝔠 ≤ #Y)
include hinf hcard

omit hcard in
/-- Inside an open set containing a shadow, a point of `Y` reaches a shadow by an arc. -/
theorem existsApproach {U : Set (Pt Y)} (hU : IsOpen U) {s : Y} (hs : shadow s ∈ U) {a : Y}
    (ha : base a ∈ U) (E : Set Y) (hE : E.Finite) :
    ∃ w, w ∉ E ∧ shadow w ∈ U ∧ ∃ α : Path a w, Injective α ∧
      ∀ t, α t ∈ pathComponentIn (base ⁻¹' U) a := by
  set A : Set Y := base ⁻¹' U
  have haA : a ∈ A := ha
  set P := pathComponentIn A a
  have hPo : IsOpen P := hU.1.pathComponentIn a
  have hPinf := hinf P hPo ⟨a, mem_pathComponentIn_self haA⟩
  have hfin : (shadow ⁻¹' U)ᶜ.Finite := hU.2.1 ⟨s, hs⟩
  obtain ⟨w, hwP, hw⟩ := (hPinf.sdiff ((hfin.union hE).union (finite_singleton a))).nonempty
  simp only [mem_union, mem_compl_iff, mem_preimage, mem_singleton_iff, not_or, not_not] at hw
  obtain ⟨⟨hwU, hwE⟩, hwa⟩ := hw
  have hJ : JoinedIn P a w := (isPathConnected_pathComponentIn haA).joinedIn a
    (mem_pathComponentIn_self haA) w hwP
  obtain ⟨r, hr, hrr⟩ := PathLoopErasure.path_contains_injective hJ.somePath (Ne.symm hwa)
  refine ⟨w, hwE, hwU, r, hr, fun t ↦ ?_⟩
  obtain ⟨u, hu⟩ := hrr ⟨t, rfl⟩
  rw [← hu]
  exact hJ.somePath_mem u

omit [T2Space Y] [LocallyArcConnectedSpace Y] hinf in
/-- An arc in `U` from a point of `Y` to a shadow, continuing an approach arc through shadows. -/
theorem arcFromApproach {U : Set (Pt Y)} (hU : IsOpen U) {a w c : Y} (α : Path a w)
    (hα : Injective α) (hαP : ∀ t, α t ∈ pathComponentIn (base ⁻¹' U) a) (hwU : shadow w ∈ U)
    (hc : shadow c ∈ U) :
    ∃ p : Path (base a) (shadow c : Pt Y), Injective p ∧ ∀ t, p t ∈ U ∧
      ((∃ z, p t = shadow z) ∨ ∃ z ∈ pathComponentIn (base ⁻¹' U) a, p t = base z) := by
  have hγ : ∀ t, approach α t ∈ U ∧ ((∃ z, approach α t = shadow z) ∨
      ∃ z ∈ pathComponentIn (base ⁻¹' U) a, approach α t = base z) := by
    intro t
    rcases approachApply α t with h | h <;> rw [h]
    · exact ⟨hwU, Or.inl ⟨w, rfl⟩⟩
    · exact ⟨(pathComponentIn_subset (hαP t) : α t ∈ base ⁻¹' U), Or.inr ⟨α t, hαP t, rfl⟩⟩
  by_cases hwc : w = c
  · subst hwc
    exact ⟨approach α, approachInjective α hα, hγ⟩
  obtain ⟨φ, hφ, hφ0, hφ1, hφS⟩ := existsCoreMap hcard (hU.2.1 ⟨c, hc⟩) hwU hc hwc
  let q : Path (shadow w : Pt Y) (shadow c) :=
    { toFun := fun t ↦ shadow (φ t)
      continuous_toFun := continuousShadow hφ
      source' := by simp only [hφ0]
      target' := by simp only [hφ1] }
  have hq : Injective q := fun s t h ↦ hφ (shadowInjective h)
  refine ⟨(approach α).trans q, injectiveTrans _ _ (approachInjective α hα) hq ?_,
    transForall _ _ (fun x ↦ x ∈ U ∧ ((∃ z, x = shadow z) ∨
      ∃ z ∈ pathComponentIn (base ⁻¹' U) a, x = base z)) hγ
      fun t ↦ ⟨hφS t, Or.inl ⟨φ t, rfl⟩⟩⟩
  intro s t h
  change approach α s = shadow (φ t) at h
  obtain ⟨-, hz⟩ := approachShadow α h
  change shadow (φ t) = shadow w
  rw [hz]

/-- An open set containing a shadow is arc connected. -/
theorem injectivelyPathConnectedOfShadow {U : Set (Pt Y)} (hU : IsOpen U) {s : Y}
    (hs : shadow s ∈ U) :
    InjectivelyPathConnectedSpace U := by
  have key : ∀ x ∈ U, ∀ y ∈ U, x ≠ y → (∃ c, y = shadow c) →
      ∃ p : Path x y, Injective p ∧ ∀ t, p t ∈ U := by
    rintro x hx y hy hxy ⟨c, rfl⟩
    cases x with
    | base a =>
      obtain ⟨w, -, hwU, α, hα, hαP⟩ := existsApproach hinf hU hy hx ∅ finite_empty
      obtain ⟨p, hp, hpU⟩ := arcFromApproach hcard hU α hα hαP hwU hy
      exact ⟨p, hp, fun t ↦ (hpU t).1⟩
    | shadow b =>
      have hbc : b ≠ c := fun h ↦ hxy (by rw [h])
      obtain ⟨φ, hφ, hφ0, hφ1, hφS⟩ := existsCoreMap hcard (hU.2.1 ⟨c, hy⟩) hx hy hbc
      exact ⟨{ toFun := fun t ↦ shadow (φ t)
               continuous_toFun := continuousShadow hφ
               source' := by simp only [hφ0]
               target' := by simp only [hφ1] }, fun s t h ↦ hφ (shadowInjective h), hφS⟩
  refine injectivelyPathConnectedSpaceOf U fun x hx y hy hxy ↦ ?_
  cases y with
  | shadow c => exact key x hx _ hy hxy ⟨c, rfl⟩
  | base b =>
    cases x with
    | shadow c =>
      obtain ⟨p, hp, hpU⟩ := key _ hy _ hx (Ne.symm hxy) ⟨c, rfl⟩
      exact ⟨p.symm, injectiveSymm p hp, fun t ↦ hpU _⟩
    | base a =>
      set A : Set Y := base ⁻¹' U
      by_cases hab : b ∈ pathComponentIn A a
      · have hab' : a ≠ b := fun h ↦ hxy (by rw [h])
        obtain ⟨r, hr, hrr⟩ := PathLoopErasure.path_contains_injective hab.somePath hab'
        refine ⟨r.map continuousBase, baseInjective.comp hr, fun t ↦ ?_⟩
        obtain ⟨u, hu⟩ := hrr ⟨t, rfl⟩
        change base (r t) ∈ U
        rw [← hu]
        exact hab.somePath_mem u
      · obtain ⟨w₁, -, hw₁U, α, hα, hαP⟩ := existsApproach hinf hU hs hx ∅ finite_empty
        obtain ⟨w, -, hwU, β, hβ, hβP⟩ := existsApproach hinf hU hs hy ∅ finite_empty
        have hdisj : ∀ z, z ∈ pathComponentIn A a → z ∉ pathComponentIn A b := by
          intro z hza hzb
          apply hab
          rw [← pathComponentIn_congr hza, pathComponentIn_congr hzb]
          exact mem_pathComponentIn_self (show b ∈ A from hy)
        obtain ⟨p, hp, hpU⟩ := arcFromApproach hcard hU α hα hαP hw₁U hwU
        let p₃ := (approach β).symm
        have hp₃ : Injective p₃ := injectiveSymm _ (approachInjective β hβ)
        have hp₃U : ∀ t, p₃ t ∈ U ∧ (p₃ t = shadow w ∨
            ∃ z ∈ pathComponentIn A b, p₃ t = base z) := by
          intro t
          rcases approachApply β (σ t) with h | h
          · refine ⟨?_, Or.inl ?_⟩
            · change approach β (σ t) ∈ U
              rw [h]
              exact hwU
            · exact h
          · refine ⟨?_, Or.inr ⟨β (σ t), hβP _, h⟩⟩
            change approach β (σ t) ∈ U
            rw [h]
            exact (pathComponentIn_subset (hβP _) : β (σ t) ∈ base ⁻¹' U)
        refine ⟨p.trans p₃, injectiveTrans _ _ hp hp₃ ?_,
          transForall _ _ (· ∈ U) (fun t ↦ (hpU t).1) fun t ↦ (hp₃U t).1⟩
        intro s' t h
        rcases (hp₃U t).2 with h3 | ⟨z, hzb, h3⟩
        · exact h3
        · exfalso
          rw [h3] at h
          rcases (hpU s').2 with ⟨z', h1⟩ | ⟨z', hza, h1⟩
          · rw [h1] at h
            cases h
          · rw [h1] at h
            have hzz := baseInjective h
            subst hzz
            exact hdisj _ hza hzb
/-- The shadowed space is locally injectively path connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace (Pt Y) := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  cases x with
  | base y =>
    obtain ⟨V, hV, hyV, hVU, hVarc⟩ :=
      LocallyInjectivelyPathConnectedSpace.exists_open y (base ⁻¹' U) hU.1 hx
    exact ⟨base '' V, isOpenImageBase hV, mem_image_of_mem _ hyV, image_subset_iff.2 hVU,
      injectivelyPathConnectedSpace_image continuousBase baseInjective V⟩
  | shadow s => exact ⟨U, hU, hx, subset_rfl, injectivelyPathConnectedOfShadow hinf hcard hU hx⟩

end LocallyArc

end Pt

end TopologyByExample.ShadowedRigid

end
end _Consolidated_006

-- Source: TopologyByExample.Spaces.TorsionNormal
section _Consolidated_007

/-!
# Failure of normality at the apex and the first marker

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace

open Point

/-- The apex and the lowest marker are disjoint closed points without disjoint neighbourhoods. -/
theorem not_normalSpace : ¬ NormalSpace Point := by
  intro h
  have ha : IsClosed ({apex} : Set Point) := by
    rw [← isOpen_compl_iff]
    refine ⟨fun m _ x hx ↦ ?_, fun hx ↦ (hx rfl).elim⟩
    rintro (rfl : x = apex)
    exact hx
  have hm : IsClosed ({mark 0} : Set Point) := by
    rw [← isOpen_compl_iff]
    refine ⟨fun m hm x hx ↦ ?_, fun _ ↦ ⟨0, fun x hx ↦ ?_⟩⟩
    · rintro (rfl : x = mark 0)
      exact hm (congrArg mark (Nat.eq_zero_of_le_zero hx))
    · rintro (rfl : x = mark 0)
      exact hx
  obtain ⟨U, V, hu, hv, hU, hV, hd⟩ := normal_separation ha hm (by simp)
  obtain ⟨n, hn⟩ := hu.2 (hU rfl)
  exact disjoint_left.mp hd (hn (show leaf n 0 ∈ hood n from Or.inl ⟨rfl, le_rfl⟩))
    (hv.1 0 (hV rfl) (Nat.zero_le n))

/-- Any leaf is an isolated point. -/
theorem hasIsolatedPoint : HasIsolatedPoint Point := ⟨_, leaf_open 0 0⟩

/-- Two distinct leaves have disjoint open neighbourhoods. -/
theorem not_preirreducibleSpace : ¬ PreirreducibleSpace Point := by
  intro h
  obtain ⟨z, -, rfl, hz⟩ := h.isPreirreducible_univ _ _ (leaf_open 0 0) (leaf_open 1 0)
    ⟨_, trivial, rfl⟩ ⟨_, trivial, rfl⟩
  cases hz

/-- Every neighbourhood of the first marker is dense. -/
theorem preconnectedSpace : PreconnectedSpace Point := by
  apply preconnectedSpace_iff_clopen.mpr
  have aux (U : Set Point) (hu : IsClopen U) (hm : mark 0 ∈ U) : U = univ := by
    apply eq_univ_of_forall
    rintro (_ | i | ⟨j, t⟩)
    · by_contra hn
      obtain ⟨n, h⟩ := hu.isClosed.isOpen_compl.2 hn
      exact h (show leaf n 0 ∈ hood n from Or.inl ⟨rfl, le_rfl⟩)
        (hu.isOpen.1 0 hm (Nat.zero_le n))
    · exact hu.isOpen.1 0 hm (Nat.zero_le i)
    · exact hu.isOpen.1 0 hm (Nat.zero_le j)
  intro U hu
  by_cases h : mark 0 ∈ U
  · exact Or.inr (aux U hu h)
  · left
    simpa only [compl_compl, compl_univ] using congrArg (·ᶜ) (aux _ hu.compl h)

end TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace

end
end _Consolidated_007
