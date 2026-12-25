/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Data.Nat.Log
import TopologyByExample.Theorems.TinyBundle047
import TopologyByExample.OpenProblems.Resolved.LargeSets

/-!
# A strong colouring on the bounding number

Let `K` be a set whose cardinality is the bounding number. We construct a colouring of the pairs of
elements of `K` with countably many colours. For every family of `#K` pairwise disjoint finite
subsets of `K` and for every colour there are two members `a` and `b` of the family such that all
pairs in `a × b` have the given colour. The method is that of Todorcevic (*Partition Problems in
Topology*): the colour depends on the number of oscillations between two members of an unbounded
well-ordered scale of increasing functions.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.BoundingColouring

open LargeSets

section Count

/-- The number of the places `p < L` where `a` begins to exceed `b`. -/
private def cnt (a b : ℕ → ℕ) (L : ℕ) : ℕ :=
  ((Finset.range L).filter fun p ↦ a p ≤ b p ∧ b (p + 1) < a (p + 1)).card

/-- The number of the places where `a` begins to exceed `b`. -/
private noncomputable def osc (a b : ℕ → ℕ) : ℕ := {p | a p ≤ b p ∧ b (p + 1) < a (p + 1)}.ncard

private theorem cnt_le (a b : ℕ → ℕ) (L : ℕ) : cnt a b L ≤ L :=
  (Finset.card_filter_le _ _).trans (Finset.card_range L).le

private theorem cnt_congr {a a' b b' : ℕ → ℕ} {L : ℕ} (ha : ∀ p ≤ L, a p = a' p)
    (hb : ∀ p ≤ L, b p = b' p) : cnt a b L = cnt a' b' L := by
  unfold cnt
  congr 1
  refine Finset.filter_congr fun p hp ↦ ?_
  have h := Finset.mem_range.1 hp
  rw [ha p h.le, ha (p + 1) h, hb p h.le, hb (p + 1) h]

private theorem cnt_step {a b : ℕ → ℕ} {p₀ m l p₁ : ℕ} (hm : p₀ < m) (hl : m < l) (hp : l ≤ p₁)
    (h1 : ∀ q, p₀ ≤ q → q < m → b q < a q) (h2 : ∀ q, m ≤ q → q < l → a q ≤ b q)
    (h3 : ∀ q, l ≤ q → q ≤ p₁ → b q < a q) : cnt a b p₁ = cnt a b p₀ + 1 := by
  unfold cnt
  have h : (Finset.range p₁).filter (fun p ↦ a p ≤ b p ∧ b (p + 1) < a (p + 1)) =
      insert (l - 1) ((Finset.range p₀).filter fun p ↦ a p ≤ b p ∧ b (p + 1) < a (p + 1)) := by
    ext p
    simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_insert]
    refine ⟨fun ⟨hp1, hp2, hp3⟩ ↦ ?_, ?_⟩
    · by_cases h4 : p < p₀
      · exact .inr ⟨h4, hp2, hp3⟩
      · left
        have h5 : m ≤ p := by
          by_contra h5
          exact absurd (h1 p (not_lt.1 h4) (not_le.1 h5)) (not_lt.2 hp2)
        have h6 : l ≤ p + 1 := by
          by_contra h6
          exact absurd (h2 (p + 1) (by omega) (by omega)) (not_le.2 hp3)
        have h7 : p < l := by
          by_contra h7
          exact absurd (h3 p (by omega) (by omega)) (not_lt.2 hp2)
        omega
    · rintro (rfl | ⟨h4, h5⟩)
      · refine ⟨by omega, h2 _ (by omega) (by omega), ?_⟩
        rw [Nat.sub_add_cancel (by omega)]
        exact h3 l le_rfl hp
      · exact ⟨by omega, h5⟩
  rw [h, Finset.card_insert_of_notMem]
  simp only [Finset.mem_filter, Finset.mem_range, not_and]
  omega

private theorem osc_eq {a b : ℕ → ℕ} {L m : ℕ} (h1 : ∀ q, L ≤ q → q < m → b q < a q)
    (h2 : ∀ q, m ≤ q → a q ≤ b q) : osc a b = cnt a b L := by
  unfold osc cnt
  rw [← ncard_coe_finset]
  congr 1
  ext p
  simp only [mem_ofPred_eq, Finset.coe_filter, Finset.mem_range]
  refine ⟨fun h ↦ ⟨?_, h⟩, fun h ↦ h.2⟩
  by_contra h3
  have h4 : m ≤ p := by
    by_contra h4
    exact absurd (h1 p (not_lt.1 h3) (not_le.1 h4)) (not_lt.2 h.1)
  exact absurd (h2 (p + 1) (by omega)) (not_le.2 h.2)

end Count

section Stems

variable {K : Type} {n : ℕ} {x : K → Fin n → ℕ → ℕ}

/-- The ultrafilter `U` on `J` fixes the values of the functions `x ν i` below `m i`, and their
values at `m i` tend to infinity. -/
private structure Good (x : K → Fin n → ℕ → ℕ) (J : Set K) (U : Ultrafilter K)
    (s : Fin n → ℕ → ℕ) (m : Fin n → ℕ) : Prop where
  mem : ∀ᶠ ν in (U : Filter K), ν ∈ J
  stem (i) (p) (hp : p < m i) : ∀ᶠ ν in (U : Filter K), x ν i p = s i p
  jump (i) (B : ℕ) : ∀ᶠ ν in (U : Filter K), B ≤ x ν i (m i)

private theorem Good.exists_jump {J : Set K} {U : Ultrafilter K} {s : Fin n → ℕ → ℕ}
    {m : Fin n → ℕ} (h : Good x J U s m) (B : ℕ) :
    ∃ ν ∈ J, (∀ i, ∀ p < m i, x ν i p = s i p) ∧ ∀ i, B ≤ x ν i (m i) := by
  have h1 : ∀ᶠ ν in (U : Filter K), ∀ i, ∀ p ∈ Iio (m i), x ν i p = s i p :=
    eventually_all.2 fun i ↦ (eventually_all_finite (finite_Iio (m i))).2 fun p hp ↦ h.stem i p hp
  obtain ⟨ν, hν1, hν2, hν3⟩ := (h.mem.and (h1.and (eventually_all.2 fun i ↦ h.jump i B))).exists
  exact ⟨ν, hν1, hν2, hν3⟩

/-- The stem of a tuple of functions. -/
private def stem (x : K → Fin n → ℕ → ℕ) (L : ℕ) (ν : K) : Fin n → Fin L → ℕ := fun i p ↦ x ν i p

/-- Every large subset contains tuples that are large somewhere. -/
private def Unbounded (x : K → Fin n → ℕ → ℕ) : Prop :=
  ∀ J : Set K, Large J → ∀ g : ℕ → ℕ, ∃ ν ∈ J, ∃ p, ∀ i, g p < x ν i p

private theorem exists_good (hx : Unbounded x) {J : Set K}
    (hJ : ∀ L, ∀ ν ∈ J, Large {ν' ∈ J | stem x L ν' = stem x L ν}) {ν₀ : K} (hν₀ : ν₀ ∈ J) (L : ℕ) :
    ∃ U s m, Good x J U s m ∧ (∀ i, L ≤ m i) ∧ ∀ i, ∀ p < L, s i p = x ν₀ i p := by
  classical
  let J' := {ν' ∈ J | stem x L ν' = stem x L ν₀}
  have h1 : ∃ p, ∀ B, ∃ ν ∈ J', ∀ i, B ≤ x ν i p := by
    by_contra! h1
    choose g hg using h1
    obtain ⟨ν, hν, p, hp⟩ := hx J' (hJ L ν₀ hν₀) g
    obtain ⟨i, hi⟩ := hg p ν hν
    exact lt_asymm hi (hp i)
  obtain ⟨p₀, hp₀⟩ := h1
  choose w hwJ hw using hp₀
  let U : Ultrafilter K := (hyperfilter ℕ).map w
  have hUJ : ∀ᶠ ν in (U : Filter K), ν ∈ J' := .of_forall (f := (hyperfilter ℕ : Filter ℕ)) hwJ
  have hU (i : Fin n) (B : ℕ) : ∀ᶠ ν in (U : Filter K), B ≤ x ν i p₀ := by
    have h2 : ∀ᶠ k in (hyperfilter ℕ : Filter ℕ), B ≤ k :=
      Nat.hyperfilter_le_atTop (eventually_ge_atTop B)
    exact h2.mono fun k hk ↦ hk.trans (hw k i)
  have hex (i : Fin n) : ∃ p, ∀ B, ∀ᶠ ν in (U : Filter K), B ≤ x ν i p := ⟨p₀, hU i⟩
  have hconst (i : Fin n) (p : ℕ) (hp : p < Nat.find (hex i)) :
      ∃ c, ∀ᶠ ν in (U : Filter K), x ν i p = c := by
    have h2 := Nat.find_min (hex i) hp
    push Not at h2
    obtain ⟨B, hB⟩ := h2
    have h3 : Iio B ∈ (U.map fun ν ↦ x ν i p) := by
      refine hB.mono fun ν hν ↦ hν
    obtain ⟨c, -, hc⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_Iio B) h3
    refine ⟨c, ?_⟩
    have h4 : {c} ∈ (U.map fun ν ↦ x ν i p) := by
      rw [hc]
      exact mem_singleton c
    exact h4
  have hstem : ∀ᶠ ν in (U : Filter K), ∀ i, ∀ p < L, x ν i p = x ν₀ i p :=
    hUJ.mono fun ν hν i p hp ↦ congrFun (congrFun hν.2 i) ⟨p, hp⟩
  have hL (i : Fin n) : L ≤ Nat.find (hex i) := by
    by_contra h2
    obtain ⟨ν, h3, h4⟩ := (hstem.and (Nat.find_spec (hex i) (x ν₀ i (Nat.find (hex i)) + 1))).exists
    rw [h3 i _ (not_le.1 h2)] at h4
    omega
  choose c hc using hconst
  refine ⟨U, fun i p ↦ if hp : p < Nat.find (hex i) then c i p hp else 0,
    fun i ↦ Nat.find (hex i), ⟨hUJ.mono fun ν hν ↦ hν.1, fun i p hp ↦ ?_, fun i ↦
    Nat.find_spec (hex i)⟩, hL, fun i p hp ↦ ?_⟩
  · filter_upwards [hc i p hp] with ν hν
    rw [hν, dite_eq_left hp]
  · dsimp only
    have h2 := hp.trans_le (hL i)
    obtain ⟨ν, h3, h4⟩ := (hstem.and (hc i p h2)).exists
    rw [dite_eq_left h2, ← h4, h3 i p hp]

private theorem exists_bound (f : Fin n → ℕ → ℕ) (m : Fin n → ℕ) :
    ∃ B, ∀ i, ∀ p ≤ m i, f i p < B := by
  refine ⟨(∑ i, ∑ p ∈ Finset.range (m i + 1), f i p) + 1, fun i p hp ↦ Nat.lt_succ_of_le ?_⟩
  exact (Finset.single_le_sum (f := fun p ↦ f i p) (fun _ _ ↦ Nat.zero_le _)
    (Finset.mem_range.2 (Nat.lt_succ_of_le hp))).trans
    (Finset.single_le_sum (f := fun i ↦ ∑ p ∈ Finset.range (m i + 1), f i p)
      (fun _ _ ↦ Nat.zero_le _) (Finset.mem_univ i))

private theorem exists_length (m : Fin n → ℕ) (L : ℕ) : ∃ M, L ≤ M ∧ ∀ i, m i < M :=
  ⟨L + ∑ i, m i + 1, by omega, fun i ↦ by
    have := Finset.single_le_sum (f := m) (fun _ _ ↦ Nat.zero_le _) (Finset.mem_univ i)
    omega⟩

/-- The state after some oscillations: a lower tuple that exceeds the fixed values of the upper
tuples at the end. -/
private structure State (x : K → Fin n → ℕ → ℕ) (J J₁ : Set K) (L₀ : ℕ) (e : Fin n → Fin n → ℕ)
    (ν : K) (L : ℕ) (U : Ultrafilter K) (t : Fin n → ℕ → ℕ) (m : Fin n → ℕ) : Prop where
  mem : ν ∈ J
  le : L₀ ≤ L
  good : Good x J₁ U t m
  lt (j) : L < m j
  above (i j) : ∀ p < m j, t j p < x ν i L
  count (i j) : cnt (x ν i) (t j) L = e i j

variable (hmono : ∀ ν i, Monotone (x ν i)) (hx : Unbounded x) {J J₁ : Set K}
  (hJ : ∀ L, ∀ ν ∈ J, Large {ν' ∈ J | stem x L ν' = stem x L ν})
  (hJ₁ : ∀ L, ∀ ν ∈ J₁, Large {ν' ∈ J₁ | stem x L ν' = stem x L ν})
include hmono hx hJ hJ₁

private theorem exists_state (hJn : J.Nonempty) (hJ₁n : J₁.Nonempty) (L₀ : ℕ) :
    ∃ e ν L U t m, State x J J₁ L₀ e ν L U t m := by
  obtain ⟨ν₀, hν₀⟩ := hJn
  obtain ⟨μ₀, hμ₀⟩ := hJ₁n
  obtain ⟨V, s, l, hV, hl, -⟩ := exists_good hx hJ hν₀ L₀
  obtain ⟨L, hL, hlL⟩ := exists_length l L₀
  obtain ⟨U, t, m, hU, hm, -⟩ := exists_good hx hJ₁ hμ₀ (L + 1)
  obtain ⟨B, hB⟩ := exists_bound t m
  obtain ⟨ν, hν, -, hν'⟩ := hV.exists_jump B
  exact ⟨fun i j ↦ cnt (x ν i) (t j) L, ν, L, U, t, m, hν, hL, hU, hm, fun i j p hp ↦
    (hB j p hp.le).trans_le ((hν' i).trans (hmono ν i (hlL i).le)), fun i j ↦ rfl⟩

private theorem State.next {L₀ : ℕ} {e : Fin n → Fin n → ℕ} {ν : K} {L : ℕ} {U : Ultrafilter K}
    {t : Fin n → ℕ → ℕ} {m : Fin n → ℕ} (h : State x J J₁ L₀ e ν L U t m) :
    ∃ ν' L' U' t' m', State x J J₁ L₀ (fun i j ↦ e i j + 1) ν' L' U' t' m' := by
  obtain ⟨M, hLM, hmM⟩ := exists_length m (L + 1)
  obtain ⟨V, s, l, hV, hl, hs⟩ := exists_good hx hJ h.mem M
  obtain ⟨B, hB⟩ := exists_bound s l
  obtain ⟨μ, hμ, hμt, hμm⟩ := h.good.exists_jump B
  obtain ⟨L', hL', hlL'⟩ := exists_length l L
  obtain ⟨U', t', m', hU', hm', ht'⟩ := exists_good hx hJ₁ hμ (L' + 1)
  obtain ⟨B', hB'⟩ := exists_bound t' m'
  obtain ⟨ν', hν', hν's, hν'l⟩ := hV.exists_jump B'
  refine ⟨ν', L', U', t', m', hν', h.le.trans hL', hU', hm', fun i j p hp ↦
    (hB' j p hp.le).trans_le ((hν'l i).trans (hmono ν' i (hlL' i).le)), fun i j ↦ ?_⟩
  have h1 : ∀ p ≤ L, x ν' i p = x ν i p := fun p hp ↦ by
    rw [hν's i p (by have := hl i; omega), hs i p (by omega)]
  have h2 : ∀ p ≤ L', t' j p = x μ j p := fun p hp ↦ ht' j p (by omega)
  have h3 : ∀ p < m j, x μ j p = t j p := hμt j
  have hmj := h.lt j
  have hmM' := hmM j
  have hli := hl i
  have hlL := hlL' i
  rw [cnt_step (p₀ := L) (m := m j) (l := l i) hmj (by omega) hlL.le, ← h.count i j,
    cnt_congr h1 fun p hp ↦ (h2 p (by omega)).trans (h3 p (by omega))]
  · intro q hq hqm
    rw [h2 q (by omega), h3 q hqm]
    exact (h.above i j q hqm).trans_le ((h1 L le_rfl).ge.trans (hmono ν' i hq))
  · intro q hq hql
    rw [h2 q (by omega), hν's i q hql]
    exact (hB i q hql.le).le.trans ((hμm j).trans (hmono μ j hq))
  · intro q hq hqL
    exact (hB' j q (by have := hm' j; omega)).trans_le ((hν'l i).trans (hmono ν' i hq))

private theorem exists_osc {J₀ : Set K} (hJ₀ : ∀ L, ∀ ν ∈ J, ∃ ν' ∈ J₀, stem x L ν' = stem x L ν)
    (hJn : J.Nonempty) (hJ₁n : J₁.Nonempty) {f : ℕ → ℕ}
    (hf : ∀ ν ∈ J₀, ∀ i, ∀ᶠ p in atTop, x ν i p ≤ f p) {m₀ : ℕ}
    (hf₁ : ∀ μ ∈ J₁, ∀ i, ∀ p ≥ m₀, f p ≤ x μ i p) :
    ∃ e : Fin n → Fin n → ℕ, ∀ k, ∃ ν ∈ J₀, ∃ μ ∈ J₁, ∀ i j, osc (x ν i) (x μ j) = e i j + k := by
  obtain ⟨e, ν, L, U, t, m, h⟩ := exists_state hmono hx hJ hJ₁ hJn hJ₁n m₀
  have hk (k : ℕ) : ∃ ν L U t m, State x J J₁ m₀ (fun i j ↦ e i j + k) ν L U t m := by
    induction k with
    | zero => exact ⟨ν, L, U, t, m, h⟩
    | succ k ih =>
      obtain ⟨ν, L, U, t, m, h⟩ := ih
      exact h.next hmono hx hJ hJ₁
  refine ⟨e, fun k ↦ ?_⟩
  obtain ⟨ν, L, U, t, m, h⟩ := hk k
  obtain ⟨ν', hν', hst⟩ := hJ₀ (L + 1) ν h.mem
  have hst' (i) (p) (hp : p ≤ L) : x ν' i p = x ν i p :=
    congrFun (congrFun hst i) ⟨p, Nat.lt_succ_of_le hp⟩
  obtain ⟨N, hN⟩ := eventually_atTop.1 (eventually_all.2 (hf ν' hν'))
  obtain ⟨B, hB⟩ := exists_bound (x ν') fun _ ↦ N
  obtain ⟨μ, hμ, hμt, hμm⟩ := h.good.exists_jump B
  refine ⟨ν', hν', μ, hμ, fun i j ↦ ?_⟩
  have hmj := h.lt j
  have hL := h.le
  rw [osc_eq (L := L) (m := m j), ← h.count i j]
  · exact cnt_congr (hst' i) fun p hp ↦ hμt j p (by omega)
  · intro q hq hqm
    rw [hμt j q hqm]
    exact (h.above i j q hqm).trans_le ((hst' i L le_rfl).ge.trans (hmono ν' i hq))
  · intro q hq
    rcases le_total q N with h1 | h1
    · exact (hB i q h1).le.trans ((hμm j).trans (hmono μ j hq))
    · exact (hN q h1 i).trans (hf₁ μ hμ j q (by omega))

end Stems

/-- A function that is constant on long intervals. -/
private theorem exists_long : ∃ o : ℕ → ℕ, ∀ C l, ∃ k, ∀ e ≤ C, o (e + k) = l := by
  refine ⟨fun p ↦ (Nat.log 2 p).unpair.1, fun C l ↦ ⟨2 ^ Nat.pair l C, fun e he ↦ ?_⟩⟩
  have h1 : e < 2 ^ Nat.pair l C :=
    (he.trans (Nat.right_le_pair l C)).trans_lt Nat.lt_two_pow_self
  have h2 : Nat.log 2 (e + 2 ^ Nat.pair l C) = Nat.pair l C :=
    Nat.log_eq_of_pow_le_of_lt_pow (Nat.le_add_left _ _) (by rw [pow_succ]; omega)
  change (Nat.log 2 _).unpair.1 = l
  rw [h2, Nat.unpair_pair]

open CardinalCharacteristics in
/-- The colouring on the bounding number. The type `K` has uncountable regular cardinality, it is
embedded in the set of all sequences of natural numbers, and for every family of `#K` pairwise
disjoint finite sets and every colour `l` there are two members with all pairs of colour `l`. The
colour is `none` for the pairs in the opposite order. -/
public theorem exists_colouring : ∃ K : Type, (#K).IsRegular ∧ ℵ₀ < #K ∧
    (∃ r : K → ℕ → ℕ, Injective r) ∧ ∃ c : K → K → Option ℕ, ∀ a : K → Finset K,
      (∀ ν μ, ν ≠ μ → Disjoint (a ν) (a μ)) → ∀ l, ∃ ν μ, ∀ ξ ∈ a ν, ∀ η ∈ a μ,
        c ξ η = some l ∧ c η ξ = none := by
  classical
  obtain ⟨F, hF, hlt, hub⟩ := exists_bounding_scale
  obtain ⟨o, ho⟩ := exists_long
  have hc : #BoundingIndex = boundingNumber := cardinal_boundingIndex
  have hK : (#BoundingIndex).IsRegular := hc ▸ isRegular_boundingNumber
  have hK₀ : ℵ₀ < #BoundingIndex := hc ▸ aleph0_lt_boundingNumber
  have hIic (γ : BoundingIndex) : ¬ Large (Iic γ) := by
    rw [not_large, ← insert_Iio]
    exact (mk_insert_le).trans_lt (add_lt_of_lt hK.aleph0_le
      ((cardinal_initial_boundingIndex γ).trans_eq hc.symm) (one_lt_aleph0.trans hK₀))
  refine ⟨BoundingIndex, hK, hK₀, ⟨F, fun ξ η h ↦ ?_⟩,
    fun ξ η ↦ if ξ < η then some (o (osc (F ξ) (F η))) else none, fun a ha l ↦ ?_⟩
  · rcases lt_trichotomy ξ η with h1 | h1 | h1
    · obtain ⟨p, hp⟩ := (hlt _ _ h1).exists
      exact (hp.ne (congrFun h p)).elim
    · exact h1
    · obtain ⟨p, hp⟩ := (hlt _ _ h1).exists
      exact (hp.ne (congrFun h p).symm).elim
  have hne : Nonempty BoundingIndex := (large_univ.nonempty hK₀).to_type
  obtain ⟨n, hn⟩ := large_univ.exists_fibre hK hK₀ fun ν ↦ (a ν).card
  have henum (ν : BoundingIndex) : ∃ e : Fin n → BoundingIndex, (∀ i, e i ∈ a ν ∨ e i = ν) ∧
      ((a ν).card = n → ∀ ξ ∈ a ν, ∃ i, e i = ξ) := by
    by_cases h : (a ν).card = n
    · exact ⟨fun i ↦ ((a ν).equivFinOfCardEq h).symm i, fun i ↦ .inl (Subtype.property _),
        fun _ ξ hξ ↦ ⟨(a ν).equivFinOfCardEq h ⟨ξ, hξ⟩, by simp⟩⟩
    · exact ⟨fun _ ↦ ν, fun _ ↦ .inr rfl, fun h' ↦ (h h').elim⟩
  choose e he hea using henum
  have hbelow (γ : BoundingIndex) : ¬ Large {ν | ∃ i, e ν i ≤ γ} := by
    choose g hg using fun ν : {ν | ∃ ξ ∈ a ν, ξ ≤ γ} ↦ ν.property
    have h1 : ¬ Large {ν | ∃ ξ ∈ a ν, ξ ≤ γ} := by
      rw [not_large]
      refine (mk_le_of_injective (f := fun ν ↦ (⟨g ν, (hg ν).2⟩ : Iic γ)) fun ν μ h ↦ ?_).trans_lt
        (not_large.1 (hIic γ))
      have h1 : g ν = g μ := congrArg Subtype.val h
      by_contra h2
      exact Finset.disjoint_left.1 (ha ν μ fun h3 ↦ h2 (Subtype.ext h3)) (hg ν).1
        (h1 ▸ (hg μ).1)
    refine fun h2 ↦ not_large_iUnion hK hK₀ (B := fun b : Bool ↦ cond b (Iic γ)
      {ν | ∃ ξ ∈ a ν, ξ ≤ γ}) (by rintro (_ | _); exacts [h1, hIic γ]) (h2.mono ?_)
    rintro ν ⟨i, hi⟩
    rcases he ν i with h3 | h3
    · exact mem_iUnion.2 ⟨false, _, h3, hi⟩
    · exact mem_iUnion.2 ⟨true, h3 ▸ hi⟩
  let x (ν : BoundingIndex) (i : Fin n) : ℕ → ℕ := F (e ν i)
  have hx : Unbounded x := fun J hJ g ↦ by
    have h1 : ∃ δ, ¬ F δ ≤ᶠ[atTop] g := by
      by_contra! h1
      exact hub ⟨g, forall_mem_range.2 h1⟩
    obtain ⟨δ, hδ⟩ := h1
    obtain ⟨ν, hν, hν'⟩ := (hJ.diff hK (hbelow δ)).nonempty hK₀
    have h2 : ∀ᶠ p in atTop, ∀ i, F δ p < x ν i p :=
      eventually_all.2 fun i ↦ hlt _ _ (not_le.1 fun h ↦ hν' ⟨i, h⟩)
    have h3 : ∃ᶠ p in atTop, g p < F δ p := by
      refine (not_eventually.1 hδ).mono fun p hp ↦ not_le.1 hp
    obtain ⟨p, h4, h5⟩ := (h3.and_eventually h2).exists
    exact ⟨ν, hν, p, fun i ↦ h4.trans (h5 i)⟩
  obtain ⟨J, hJn, hJL, hJ⟩ := hn.exists_hereditary hK hK₀ (stem x)
  obtain ⟨J₀, hJ₀J, hJ₀c, hJ₀⟩ := exists_countable_dense J (stem x)
  have : Countable J₀ := hJ₀c.to_subtype
  have hγ : ∃ γ, ∀ ν ∈ J₀, ∀ i, e ν i < γ := by
    by_contra! h1
    refine not_large_iUnion hK hK₀ (B := fun p : J₀ × Fin n ↦ Iic (e p.1 p.2))
      (fun p ↦ hIic _) (large_univ.mono fun γ _ ↦ ?_)
    obtain ⟨ν, hν, i, hi⟩ := h1 γ
    exact mem_iUnion.2 ⟨(⟨ν, hν⟩, i), hi⟩
  obtain ⟨γ, hγ⟩ := hγ
  have hm₀ (μ : BoundingIndex) : ∃ m₀, (∀ i, γ < e μ i) → ∀ i, ∀ p ≥ m₀, F γ p ≤ x μ i p := by
    by_cases h1 : ∀ i, γ < e μ i
    · obtain ⟨m₀, h2⟩ := eventually_atTop.1 (eventually_all.2 fun i ↦ hlt _ _ (h1 i))
      exact ⟨m₀, fun _ i p hp ↦ (h2 p hp i).le⟩
    · exact ⟨0, fun h2 ↦ (h1 h2).elim⟩
  choose m₀ hm₀ using hm₀
  obtain ⟨M, hM⟩ := (hJL.diff hK (hbelow γ)).exists_fibre hK hK₀ m₀
  obtain ⟨J₁, hJ₁M, hJ₁L, hJ₁⟩ := hM.exists_hereditary hK hK₀ (stem x)
  have hγ₁ (μ) (hμ : μ ∈ J₁) (i) : γ < e μ i :=
    not_le.1 fun h ↦ (hJ₁M hμ).1.2 ⟨i, h⟩
  obtain ⟨E, hE⟩ := exists_osc (fun ν i ↦ (hF _).monotone) hx hJ hJ₁ hJ₀
    (hJL.nonempty hK₀) (hJ₁L.nonempty hK₀) (f := F γ)
    (fun ν hν i ↦ (hlt _ _ (hγ ν hν i)).mono fun p hp ↦ hp.le) (m₀ := M)
    fun μ hμ i p hp ↦ hm₀ μ (hγ₁ μ hμ) i p ((hJ₁M hμ).2.trans_le hp)
  obtain ⟨k, hk⟩ := ho (∑ i, ∑ j, E i j) l
  obtain ⟨ν, hν, μ, hμ, h⟩ := hE k
  refine ⟨ν, μ, fun ξ hξ η hη ↦ ?_⟩
  obtain ⟨i, rfl⟩ := hea ν (hJn (hJ₀J hν)).2 ξ hξ
  obtain ⟨j, rfl⟩ := hea μ (hJn (hJ₁M hμ).1.1).2 η hη
  have h1 := (hγ ν hν i).trans (hγ₁ μ hμ j)
  dsimp only
  rw [ite_eq_left h1, ite_eq_right h1.not_gt]
  refine ⟨congrArg some ?_, rfl⟩
  rw [h i j]
  exact hk _ ((Finset.single_le_sum (f := fun j ↦ E i j) (fun _ _ ↦ Nat.zero_le _)
    (Finset.mem_univ j)).trans (Finset.single_le_sum (f := fun i ↦ ∑ j, E i j)
      (fun _ _ ↦ Nat.zero_le _) (Finset.mem_univ i)))

end TopologyByExample.OpenProblems.Resolved.BoundingColouring
