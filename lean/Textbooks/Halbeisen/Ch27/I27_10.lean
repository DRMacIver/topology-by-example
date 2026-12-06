/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05
import Halbeisen.Glossary.Ch27

/-!
# Halbeisen 27.10: a tail-splitting family indexed by ω₁ under CH

Under CH we index a splitting family of infinite subsets of ω by the ordinals below ω₁, written as a map
`Set.Iio omegaOne → Set ℕ`. The book's `[ω]^ω` is `infSubsets Set.univ`, its "`x_α` splits `y`" is
`Splits`, and `ω₁` is `omegaOne` from the Chapter 5 glossary.

Erratum. The book's main clause says that once `x_α` splits an infinite `y`, every later `x_β` splits
`y` too. Read literally this is refutable in ZFC: for `α < β`, `x_α` cannot split `x_β` (or `x_β` would
split itself), and from this one shows that no such family is splitting. The book's construction gives
instead that each infinite `y` is split by every `x_β` from some stage on (a tail-splitting family, in the
book's later terminology), and this is enough for the "in particular" clause because ω₁ is regular. We
state that reading: the book's statement says "whenever `x_α` splits `y`, every later member does"; we
assert "every `y` is split by all members beyond some stage".

Nothing in this item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

open Classical in
/-- A choice of two points `a < b` of `f n` with `N < a`. It is only used through `pickPair_spec`. -/
private noncomputable def pickPair (f : ℕ → Set ℕ) (n N : ℕ) : ℕ × ℕ :=
  if h : ∃ p : ℕ × ℕ, p.1 ∈ f n ∧ p.2 ∈ f n ∧ N < p.1 ∧ p.1 < p.2 then h.choose else (0, 0)

private theorem pickPair_spec {f : ℕ → Set ℕ} (hf : ∀ n, (f n).Infinite) (n N : ℕ) :
    (pickPair f n N).1 ∈ f n ∧ (pickPair f n N).2 ∈ f n ∧ N < (pickPair f n N).1 ∧
      (pickPair f n N).1 < (pickPair f n N).2 := by
  have h : ∃ p : ℕ × ℕ, p.1 ∈ f n ∧ p.2 ∈ f n ∧ N < p.1 ∧ p.1 < p.2 := by
    obtain ⟨a, ha, hNa⟩ := (hf n).exists_gt N
    obtain ⟨b, hb, hab⟩ := (hf n).exists_gt a
    exact ⟨(a, b), ha, hb, hNa, hab⟩
  unfold pickPair
  simp only [h, ↓reduceDIte]
  exact h.choose_spec

/-- The running top point of the construction: `seqM f k` bounds every point used in the first `k`
stages, and the next stage picks its points above it. -/
private noncomputable def seqM (f : ℕ → Set ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => (pickPair f (Nat.unpair k).1 (seqM f k)).2

/-- The point chosen at stage `k`. It lies in `f (Nat.unpair k).1` and above `seqM f k`. -/
private noncomputable def seqA (f : ℕ → Set ℕ) (k : ℕ) : ℕ :=
  (pickPair f (Nat.unpair k).1 (seqM f k)).1

/-- Every sequence of infinite subsets of `ℕ` is split by one infinite set. The witness is the range of
`seqA`. Stage `k` works on the family member with index `(Nat.unpair k).1`: it puts a fresh point of that
member into the set and a later fresh point of it outside the set. Each index recurs at arbitrarily late
stages, so every member is split. -/
private theorem exists_split_nat {f : ℕ → Set ℕ} (hf : ∀ n, (f n).Infinite) :
    ∃ x ∈ infSubsets (Set.univ : Set ℕ), ∀ n, Splits x (f n) := by
  have hspec : ∀ k, seqM f k < seqA f k ∧ seqA f k < seqM f (k + 1) ∧
      seqA f k ∈ f (Nat.unpair k).1 ∧ seqM f (k + 1) ∈ f (Nat.unpair k).1 := by
    intro k
    have hs := pickPair_spec hf (Nat.unpair k).1 (seqM f k)
    exact ⟨hs.2.2.1, hs.2.2.2, hs.1, hs.2.1⟩
  have hMlt : ∀ k, seqM f k < seqA f k := fun k => (hspec k).1
  have hAlt : ∀ k, seqA f k < seqM f (k + 1) := fun k => (hspec k).2.1
  have hAmem : ∀ k, seqA f k ∈ f (Nat.unpair k).1 := fun k => (hspec k).2.2.1
  have hBmem : ∀ k, seqM f (k + 1) ∈ f (Nat.unpair k).1 := fun k => (hspec k).2.2.2
  have hMmono : StrictMono (seqM f) := strictMono_nat_of_lt_succ fun k => (hMlt k).trans (hAlt k)
  have hAmono : StrictMono (seqA f) :=
    strictMono_nat_of_lt_succ fun k => (hAlt k).trans (hMlt (k + 1))
  have hsel : ∀ n N : ℕ, ∃ k, N ≤ k ∧ (Nat.unpair k).1 = n := fun n N =>
    ⟨Nat.pair n N, Nat.right_le_pair n N, by rw [Nat.unpair_pair]⟩
  have hnot : ∀ k j, seqM f (k + 1) ≠ seqA f j := by
    intro k j h
    by_cases hjk : j ≤ k
    · have h1 := hAmono.monotone hjk
      have h2 := hAlt k
      omega
    · have hkj : k + 1 ≤ j := by omega
      have h1 := hMmono.monotone hkj
      have h2 := hMlt j
      omega
  have hbound : ∀ k, k ≤ seqM f k := fun k => hMmono.id_le k
  refine ⟨Set.range (seqA f),
    (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, Set.infinite_range_of_injective hAmono.injective⟩,
    fun n => ?_⟩
  unfold Splits
  constructor
  · apply Set.infinite_of_forall_exists_gt
    intro N
    obtain ⟨k, hNk, hk⟩ := hsel n N
    have hmem : seqA f k ∈ f n := by
      have h := hAmem k
      rw [hk] at h
      exact h
    refine ⟨seqA f k, ⟨hmem, k, rfl⟩, ?_⟩
    have := hbound k
    have := hMlt k
    omega
  · apply Set.infinite_of_forall_exists_gt
    intro N
    obtain ⟨k, hNk, hk⟩ := hsel n N
    have hmem : seqM f (k + 1) ∈ f n := by
      have h := hBmem k
      rw [hk] at h
      exact h
    refine ⟨seqM f (k + 1), ⟨hmem, ?_⟩, ?_⟩
    · rintro ⟨j, hj⟩
      exact hnot k j hj.symm
    · have := hbound (k + 1)
      omega

/-- A countable family of infinite subsets of `ℕ` is split by a single infinite set. -/
private theorem exists_split_of_countable {T : Set (Set ℕ)} (hT : T.Countable)
    (hinf : ∀ z ∈ T, z.Infinite) :
    ∃ x ∈ infSubsets (Set.univ : Set ℕ), ∀ z ∈ T, Splits x z := by
  rcases T.eq_empty_or_nonempty with h | h
  · exact ⟨Set.univ, (mem_infSubsets_nat _ _).2 ⟨subset_rfl, Set.infinite_univ⟩, by simp [h]⟩
  · obtain ⟨f, rfl⟩ := hT.exists_eq_range h
    obtain ⟨x, hx, hs⟩ := exists_split_nat (f := f) (fun n => hinf (f n) ⟨n, rfl⟩)
    refine ⟨x, hx, ?_⟩
    rintro z ⟨n, rfl⟩
    exact hs n

/-- Halbeisen 27.10 (repaired reading, see the module docstring). Under CH there is a family `x` of
infinite subsets of ω indexed by the ordinals below ω₁ whose range is a splitting family, such that every
infinite `y` is split by all `x β` beyond some stage `γ < ω₁`, and such that every countable family
`{y i : i ∈ ω}` of infinite sets is split by a single member `x α`. -/
theorem splitting_family_tail_under_CH (hCH : CH) :
    ∃ x : Set.Iio omegaOne → Set ℕ, IsSplittingFamily (Set.range x) ∧
      (∀ y ∈ infSubsets (Set.univ : Set ℕ), ∃ γ : Set.Iio omegaOne,
        ∀ β : Set.Iio omegaOne, γ < β → Splits (x β) y) ∧
      ∀ y : ℕ → Set ℕ, (∀ i, y i ∈ infSubsets (Set.univ : Set ℕ)) →
        ∃ α : Set.Iio omegaOne, ∀ i, Splits (x α) (y i) := by
  -- The cardinal of `[ω]^ω` is at most `𝔠 = ℵ₁ = |ω₁|`, so there is a surjection from `ω₁`.
  have hcard : Cardinal.lift.{1} #(infSubsets (Set.univ : Set ℕ)) ≤ #(Set.Iio omegaOne) := by
    rw [Ordinal.cardinalMk_Iio, card_omegaOne, hCH]
    exact Cardinal.lift_le.2 mk_infSubsets_le_continuum
  obtain ⟨e, he⟩ : ∃ e : Set.Iio omegaOne → infSubsets (Set.univ : Set ℕ), Function.Surjective e := by
    rw [Function.exists_surjective_iff]
    have hemb : Nonempty (infSubsets (Set.univ : Set ℕ) ↪ Set.Iio omegaOne) :=
      Cardinal.lift_mk_le'.1 (by rw [Cardinal.lift_id'.{0, 1}]; exact hcard)
    exact ⟨⟨fun _ => ⟨Set.univ, (mem_infSubsets_nat _ _).2 ⟨subset_rfl, Set.infinite_univ⟩⟩⟩, hemb⟩
  obtain ⟨enum, henum_mem, henum_surj⟩ : ∃ enum : Set.Iio omegaOne → Set ℕ,
      (∀ β, enum β ∈ infSubsets (Set.univ : Set ℕ)) ∧
        ∀ z ∈ infSubsets (Set.univ : Set ℕ), ∃ β, enum β = z :=
    ⟨fun β => (e β : Set ℕ), fun β => (e β).2, fun z hz => by
      obtain ⟨β, hβ⟩ := he ⟨z, hz⟩
      exact ⟨β, congrArg Subtype.val hβ⟩⟩
  have hlim : Order.IsSuccLimit omegaOne := Cardinal.isSuccLimit_ord (Cardinal.aleph0_le_aleph 1)
  have hω : omegaOne = Ordinal.omega 1 := by
    unfold omegaOne
    exact Cardinal.ord_aleph 1
  -- For each `α < ω₁` the family `{enum β : β < α}` is countable, hence split by one infinite set.
  have hexist : ∀ α : Set.Iio omegaOne, ∃ z ∈ infSubsets (Set.univ : Set ℕ),
      ∀ β : Set.Iio omegaOne, β < α → Splits z (enum β) := by
    intro α
    have hα : (α : Ordinal) < Ordinal.omega 1 := lt_of_lt_of_eq α.2 hω
    have hc : ((Subtype.val : Set.Iio omegaOne → Ordinal) ⁻¹' Set.Iio (α : Ordinal)).Countable :=
      (Cardinal.countable_Iio_of_lt_omega_one hα).preimage Subtype.val_injective
    obtain ⟨z, hz, hsplit⟩ := exists_split_of_countable (hc.image enum) (by
      rintro z ⟨β, -, rfl⟩
      exact ((mem_infSubsets_nat _ _).1 (henum_mem β)).2)
    exact ⟨z, hz, fun β hβ => hsplit _ ⟨β, Subtype.coe_lt_coe.2 hβ, rfl⟩⟩
  choose x hxmem hxsplit using hexist
  -- Every element of `ω₁` lies below a strictly larger one.
  have hsucc : ∀ β : Set.Iio omegaOne, ∃ α : Set.Iio omegaOne, β < α := by
    intro β
    refine ⟨⟨Order.succ (β : Ordinal), hlim.succ_lt β.2⟩, ?_⟩
    show (β : Ordinal) < Order.succ (β : Ordinal)
    exact Order.lt_succ _
  refine ⟨x, ?_, ?_, ?_⟩
  · unfold IsSplittingFamily
    refine ⟨?_, ?_⟩
    · rintro _ ⟨α, rfl⟩
      exact hxmem α
    · intro y hy
      obtain ⟨β, rfl⟩ := henum_surj y hy
      obtain ⟨α, hα⟩ := hsucc β
      exact ⟨x α, ⟨α, rfl⟩, hxsplit α β hα⟩
  · intro y hy
    obtain ⟨β, rfl⟩ := henum_surj y hy
    exact ⟨β, fun α hα => hxsplit α β hα⟩
  · intro y hy
    choose δ hδ using fun i => henum_surj (y i) (hy i)
    have hδlt : ∀ i, (δ i : Ordinal) < omegaOne := fun i => (δ i).2
    have hc : (⨆ i, (δ i : Ordinal)) < omegaOne :=
      lt_of_lt_of_eq (Ordinal.iSup_lt_omega_one fun i => lt_of_lt_of_eq (hδlt i) hω) hω.symm
    have hsc : Order.succ (⨆ i, (δ i : Ordinal)) < omegaOne := hlim.succ_lt hc
    refine ⟨⟨Order.succ (⨆ i, (δ i : Ordinal)), hsc⟩, fun i => ?_⟩
    have hle : (δ i : Ordinal) ≤ ⨆ i, (δ i : Ordinal) :=
      le_ciSup (Ordinal.bddAbove_of_small) i
    have hlt : δ i < (⟨Order.succ (⨆ i, (δ i : Ordinal)), hsc⟩ : Set.Iio omegaOne) := by
      show (δ i : Ordinal) < Order.succ (⨆ i, (δ i : Ordinal))
      exact lt_of_le_of_lt hle (Order.lt_succ _)
    have hs := hxsplit _ (δ i) hlt
    rw [hδ i] at hs
    exact hs

end Halbeisen
