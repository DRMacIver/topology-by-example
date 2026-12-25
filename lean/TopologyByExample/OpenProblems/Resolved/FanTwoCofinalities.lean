/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Independence.Constructibility
public import TopologyByExample.Cardinals.GchBaseConsistency
public import TopologyByExample.OpenProblems.FrontierMined.Admissions
public import TopologyByExample.OpenProblems.Resolved.FanLargeCofinality

/-!
# Two threshold cofinalities for the ordinal fan

If every set is constructible, then `2 ^ ℵ₁ = ℵ₂` and there are two presentations of the ordinal
fan with threshold cofinalities `ℵ₁` and `ℵ₂`. For the first one the enumerations are chosen
against countable families which guess every function from `ω₁` to the natural numbers on a club.
Then each threshold is bounded outside a countable set, and it lies below one of `ℵ₁` explicit
thresholds. The second one dominates `2 ^ ℵ₁` functions with countably many restrictions to each
countable ordinal. The axiom of constructibility holds in a countable transitive model of ZFC.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Order Cardinal
open TopologyByExample.Cardinals.Standard TopologyByExample.Cardinals.Standard.OrdinalFanOrder

namespace TopologyByExample.OpenProblems.Resolved.FanCofinalities

open OmegaOne VaughanSpace

/-- A club contains a point closed under a given function. -/
theorem exists_closed_point {C : Set OmegaOne} (hC : IsClub C) (F : OmegaOne → OmegaOne) :
    ∃ δ ∈ C, ⊥ < δ ∧ ∀ a < δ, F a < δ := by
  have hstep (b : OmegaOne) : ∃ c ∈ C, b < c ∧ ∀ a ≤ b, F a < c := by
    obtain ⟨d, hd⟩ := bddAbove_of_countable (((countable_Iic b).image F).insert b)
    obtain ⟨c, hc, hdc⟩ := hC.isCofinal (succ d)
    have hdc' : d < c := (lt_succ d).trans_le hdc
    exact ⟨c, hc, (hd (mem_insert _ _)).trans_lt hdc',
      fun a ha ↦ (hd (mem_insert_of_mem _ ⟨a, ha, rfl⟩)).trans_lt hdc'⟩
  choose s hsC hs hsF using hstep
  let y (n : ℕ) : OmegaOne := s^[n + 1] ⊥
  have hy (n : ℕ) : y (n + 1) = s (y n) := Function.iterate_succ_apply' s (n + 1) ⊥
  have hyC (n : ℕ) : y n ∈ C := by
    change s^[n + 1] ⊥ ∈ C
    rw [Function.iterate_succ_apply']
    exact hsC _
  have hlub : IsLUB (range y) (⨆ n, y n) :=
    isLUB_ciSup (bddAbove_of_countable (countable_range y))
  have hmono : StrictMono y := strictMono_nat_of_lt_succ fun n ↦ (hs _).trans_eq (hy n).symm
  have hle (n : ℕ) : y n < ⨆ n, y n := (hmono (Nat.lt_succ_self n)).trans_le
    (hlub.1 (mem_range_self _))
  refine ⟨_, hC.dirSupClosed (range_subset_iff.mpr hyC) (range_nonempty y)
    (hmono.monotone.directed_le.directedOn_range) hlub, bot_le.trans_lt (hle 0), fun a ha ↦ ?_⟩
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := (lt_isLUB_iff hlub).mp ha
  exact ((hsF _ a hn.le).trans_eq (hy n).symm).trans (hle (n + 1))

/-- Countable families of functions which guess each unbounded function at a place where it is
already unbounded. -/
theorem exists_function_guesses (hL : Forcing.Satisfies (univ : Set ZFSet.{0}) Forcing.axL.{0}) :
    ∃ S : OmegaOne → ℕ → OmegaOne → ℕ, ∀ g : OmegaOne → ℕ, (∀ β n, ∃ a, β < a ∧ n < g a) →
      ∃ δ i, (∀ a < δ, S δ i a = g a) ∧ ⊥ < δ ∧ ∀ β < δ, ∀ n, ∃ a, β < a ∧ a < δ ∧ n < g a := by
  classical
  obtain ⟨A, hA, hAC⟩ := KurepaPairs.exists_pairs hL
  choose E hE using fun δ ↦ countable_iff_exists_subset_range.mp ((hA δ).image Prod.fst)
  obtain ⟨h⟩ : Nonempty (OmegaOne × ℕ ↪ OmegaOne) := by
    rw [← Cardinal.le_def, mk_prod, lift_id, lift_id, mk_nat]
    refine (mul_le_max_of_aleph0_le_right le_rfl).trans (max_le le_rfl ?_)
    exact aleph0_le_mk OmegaOne
  refine ⟨fun δ i a ↦ sInf {n | h (a, n) ∈ E δ i}, fun g hg ↦ ?_⟩
  choose x hx hxg using hg
  obtain ⟨C, hC, hCA⟩ := hAC (range fun a ↦ h (a, g a))
  have hF (β : OmegaOne) : ∃ d, ∀ n, h (β, n) < d ∧ x β n < d := by
    obtain ⟨d, hd⟩ := bddAbove_of_countable
      ((countable_range fun n ↦ h (β, n)).union (countable_range (x β)))
    exact ⟨succ d, fun n ↦ ⟨(hd (.inl ⟨n, rfl⟩)).trans_lt (lt_succ d),
      (hd (.inr ⟨n, rfl⟩)).trans_lt (lt_succ d)⟩⟩
  choose F hF using hF
  obtain ⟨δ, hδC, hδ, hδF⟩ := exists_closed_point hC F
  obtain ⟨i, hi⟩ := hE δ ⟨_, hCA δ hδC, rfl⟩
  dsimp only at hi
  refine ⟨δ, i, fun a ha ↦ ?_, hδ, fun β hβ n ↦
    ⟨x β n, hx β n, ((hF β n).2).trans (hδF β hβ), hxg β n⟩⟩
  have hset : {n | h (a, n) ∈ E δ i} = {g a} := by
    ext n
    rw [mem_ofPred_eq, hi, mem_singleton_iff]
    constructor
    · rintro ⟨⟨b, hb⟩, -⟩
      obtain ⟨rfl, rfl⟩ := Prod.ext_iff.mp (h.injective hb)
      rfl
    · rintro rfl
      exact ⟨⟨a, rfl⟩, ((hF a _).1).trans (hδF a ha)⟩
  dsimp only
  rw [hset, csInf_singleton]

/-- The recursion step: one enumeration takes values below each function of a countable family
infinitely often. -/
theorem exists_small_enumeration (S : ℕ → OmegaOne → ℕ) {μ : OmegaOne} (hμ : ⊥ < μ)
    (F : OmegaOne → OmegaOne → ℕ) : ∃ e : ℕ → OmegaOne, range e = Iio μ ∧
      ((∀ ν < μ, F ν ν = 0) → ∀ i, (∀ β < μ, ∀ n, ∃ a, β < a ∧ a < μ ∧ n < S i a) →
        {a | a < μ ∧ step e F a < S i a}.Infinite) := by
  classical
  obtain ⟨v, hv⟩ := (countable_Iio μ).exists_eq_range ⟨⊥, hμ⟩
  have hvμ (n : ℕ) : v n < μ := by
    have : v n ∈ Iio μ := hv ▸ mem_range_self n
    exact this
  let I : Set ℕ := {i | ∀ β < μ, ∀ n, ∃ a, β < a ∧ a < μ ∧ n < S i a}
  rcases I.eq_empty_or_nonempty with hI | hI
  · let m (n : ℕ) : OmegaOne := (Finset.range (n + 1)).sup' Finset.nonempty_range_add_one v
    obtain ⟨e, he, -⟩ := exists_enumeration hμ (m := m) (fun i j hij ↦ Finset.sup'_mono _
      (Finset.range_mono (Nat.add_le_add_right hij 1)) _)
      (fun n ↦ (Finset.sup'_lt_iff _).mpr fun i _ ↦ hvμ i) (fun a ha ↦ by
        obtain ⟨n, rfl⟩ : a ∈ range v := hv ▸ ha
        exact ⟨n, Finset.le_sup' v (Finset.self_mem_range_succ n)⟩) (J := fun k ↦ 2 * k) rfl
      fun k ↦ by omega
    exact ⟨e, he, fun _ i hi ↦ (hI ▸ hi : i ∈ (∅ : Set ℕ)).elim⟩
  obtain ⟨ι, hι⟩ := I.to_countable.exists_eq_range hI
  have hιI (k : ℕ) : ι k ∈ I := hι ▸ mem_range_self k
  have hnext (k : ℕ) (b : Iio μ) : ∃ a : Iio μ, b < a ∧ v k < a.val ∧
      2 * (k + 1) < S (ι k.unpair.1) a.val := by
    obtain ⟨a, h1, h2, h3⟩ := hιI k.unpair.1 (max b.val (v k)) (max_lt b.property (hvμ k))
      (2 * (k + 1))
    exact ⟨⟨a, h2⟩, Subtype.coe_lt_coe.mp ((le_max_left b.val (v k)).trans_lt h1),
      (le_max_right _ _).trans_lt h1, h3⟩
  choose s hs hsv hsS using hnext
  let m (k : ℕ) : Iio μ := k.rec ⟨⊥, hμ⟩ fun k b ↦ s k b
  have hm (k : ℕ) : m (k + 1) = s k (m k) := rfl
  have hmono : StrictMono fun k ↦ (m k).val := strictMono_nat_of_lt_succ fun k ↦ by
    rw [hm]
    exact hs k (m k)
  obtain ⟨e, he, hstep⟩ := exists_enumeration hμ hmono.monotone (fun k ↦ (m k).property)
    (fun a ha ↦ by
      obtain ⟨n, rfl⟩ : a ∈ range v := hv ▸ ha
      exact ⟨n + 1, by rw [hm]; exact (hsv n (m n)).le⟩) (J := fun k ↦ 2 * k) rfl
    fun k ↦ by omega
  refine ⟨e, he, fun hF i hi ↦ ?_⟩
  obtain ⟨j, rfl⟩ : i ∈ range ι := hι ▸ hi
  have hinj : Function.Injective fun n ↦ (m (Nat.pair j n + 1)).val := fun n n' h ↦ by
    have h1 := Nat.succ_injective (hmono.injective h)
    exact (Nat.pair_eq_pair.mp h1).2
  refine (infinite_range_of_injective hinj).mono ?_
  rintro _ ⟨n, rfl⟩
  have hmem : (m (Nat.pair j n + 1)).val < μ := (m (Nat.pair j n + 1)).property
  refine ⟨hmem, ?_⟩
  dsimp only
  rw [hstep _ (Nat.pair j n + 1) le_rfl (fun i hi ↦ hmono hi), hF _ hmem, max_eq_left
    (Nat.zero_le _), hm]
  have h1 := hsS (Nat.pair j n) (m (Nat.pair j n))
  rwa [Nat.unpair_pair] at h1

/-- A presentation whose threshold cofinality is `ℵ₁`. -/
theorem admits_small (hL : Forcing.Satisfies (univ : Set ZFSet.{0}) Forcing.axL.{0}) :
    AdmitsOrdinalFanCof ℵ₁ := by
  classical
  obtain ⟨S, hS⟩ := exists_function_guesses hL
  obtain ⟨e, f, h, hQ, hf⟩ := exists_presentation _ fun μ hμ F ↦
    exists_small_enumeration (S μ) hμ F
  -- each threshold is bounded outside a countable set
  have hbdd (g : PosetFor f) : ∃ β n, ∀ j : Column, β < j.val → g.val j ≤ n := by
    by_contra! hn
    let G (a : OmegaOne) : ℕ :=
      if ha : ¬IsSuccLimit a ∧ tipColour a = false then g.val ⟨a, ha⟩ else 0
    have hG (j : Column) : G j.val = g.val j := dite_eq_left j.property
    obtain ⟨δ, i, h1, h2, h3⟩ := hS G fun β n ↦ by
      obtain ⟨j, hj, hjn⟩ := hn β n
      exact ⟨j.val, hj, by rwa [hG]⟩
    have hinf := hQ δ h2 (fun ν hν ↦ by rw [cut, ite_eq_left hν]; exact h.2.2.1 ν ν le_rfl) i
      fun β hβ n ↦ by
        obtain ⟨a, h4, h5, h6⟩ := h3 β hβ n
        exact ⟨a, h4, h5, by rwa [h1 a h5]⟩
    refine hinf (((g.property δ).image Subtype.val).subset ?_)
    rintro a ⟨ha, hlt⟩
    rw [h1 a ha, ← hf δ a ha] at hlt
    have hc : ¬IsSuccLimit a ∧ tipColour a = false := by
      by_contra hc
      simp only [G, dite_eq_right hc] at hlt
      omega
    exact ⟨⟨a, hc⟩, ⟨ha, by rwa [← hG]⟩, rfl⟩
  refine ⟨e, f, h, le_antisymm ?_ (aleph_one_le_cof h)⟩
  let T (p : OmegaOne × ℕ × (Column →₀ ℕ)) : PosetFor f := threshold h p.1 p.2.1 p.2.2
  refine (Order.cof_le (s := range T) fun g ↦ ?_).trans (mk_range_le.trans ?_)
  · obtain ⟨β, n, hn⟩ := hbdd g
    let t : Column →₀ ℕ := Finsupp.onFinset (g.property (succ β)).toFinset
      (fun j ↦ if j.val < succ β ∧ f (succ β) j.val < g.val j then g.val j else 0) fun j hj ↦ by
        rw [Finite.mem_toFinset]
        by_contra hc
        exact hj (ite_eq_right hc)
    refine ⟨T (succ β, n, t), mem_range_self _, fun j ↦ ?_⟩
    change g.val j ≤ max (if j.val < succ β then f (succ β) j.val else n) (t j)
    by_cases hj : j.val < succ β
    · rw [ite_eq_left hj]
      by_cases hlt : f (succ β) j.val < g.val j
      · refine le_max_of_le_right ?_
        change _ ≤ if j.val < succ β ∧ f (succ β) j.val < g.val j then g.val j else 0
        rw [ite_eq_left ⟨hj, hlt⟩]
      · exact le_max_of_le_left (not_lt.mp hlt)
    · rw [ite_eq_right hj]
      exact le_max_of_le_left (hn j ((lt_succ β).trans_le (not_lt.mp hj)))
  · have h2 : #OmegaOne = ℵ₁ := by
      change #(Ordinal.omega 1).ToType = _
      rw [mk_toType, Ordinal.card_omega]
    have h3 : #(Column →₀ ℕ) = ℵ₁ := by
      rw [mk_finsupp_of_infinite, mk_column, mk_nat, max_eq_left aleph0_lt_aleph_one.le]
    rw [mk_prod, mk_prod, lift_id, lift_id, lift_id, lift_id, h2, h3, mk_nat,
      aleph0_mul_eq aleph0_lt_aleph_one.le, mul_eq_self aleph0_lt_aleph_one.le]

/-- Under the axiom of constructibility `2 ^ ℵ₁ = ℵ₂` and the ordinal fan has presentations of
threshold cofinalities `ℵ₁` and `ℵ₂`. -/
theorem op11196_of_axL (hL : Forcing.Satisfies (univ : Set ZFSet.{0}) Forcing.axL.{0}) :
    FrontierMined.TwoOrdinalFanCofinalities := by
  have h : 2 ^ (ℵ₁ : Cardinal.{0}) = Cardinal.aleph 2 := by
    rw [Cardinals.gchIn_univ_iff.mp (Forcing.gchIn_of_satisfies_axL hL) ℵ₁
      aleph0_lt_aleph_one.le, Cardinal.succ_aleph,
      one_add_one_eq_two]
  exact ⟨h, admits_small hL, h ▸ admits_large hL⟩

end TopologyByExample.OpenProblems.Resolved.FanCofinalities
