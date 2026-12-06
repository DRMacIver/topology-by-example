/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch18
import Halbeisen.Ch11.Part1

/-!
# `Halbeisen.Ch18`

This module consolidates 12 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch18.S_product_two_is_forcing_notion`: Halbeisen 18.S.product_two_is_forcing_notion: the product of two forcing notions is a forcing notion
* `Halbeisen.Ch18.S_support_monotone`: Halbeisen 18.S.support_monotone: the support is monotone along the order
* `Halbeisen.Ch18.I18_1`: Halbeisen 18.1: the four Cohen posets are equivalent
* `Halbeisen.Ch18.I18_2`: Halbeisen 18.2: Cohen forcing products up to isomorphism
* `Halbeisen.Ch18.S_ramsey_ultrafilter_almost_homogeneous`: Halbeisen 18.S.ramsey_ultrafilter_almost_homogeneous: Ramsey ultrafilters give almost homogeneous sets
* `Halbeisen.Ch18.S_colourings_are_reals`: Halbeisen 18.S.colourings_are_reals: colourings of finite sets and the reals
* `Halbeisen.Ch18.S_bc_basic_facts`: Halbeisen 18.S.bc_basic_facts: two basic facts about boolean combinations
* `Halbeisen.Ch18.I18_15`: Halbeisen 18.15: an ideal avoiding the boolean combinations of an independent family
* `Halbeisen.Ch18.S_q_i_ccc`: Halbeisen 18.S.q_i_ccc: the forcing notion Q_I satisfies the countable chain condition
* `Halbeisen.Ch18.RR136`: Halbeisen, Related Result 136: Generalized quotient forcing
* `Halbeisen.Ch18.RR137`: Halbeisen, Related Result 137: the countable chain condition of the forcing notion for a countable almost disjoint family
* `Halbeisen.Ch18.RR138`: Halbeisen, Related Result 138: the cofinality of the continuum in Easton forcing

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section S_product_two_is_forcing_notion

/-!
## Halbeisen 18.S.product_two_is_forcing_notion: the product of two forcing notions is a forcing notion

The item asserts, as an exercise left to the reader, that the product of two forcing notions
`(P₀, ≤₀, 𝟎₀)` and `(P₁, ≤₁, 𝟎₁)` is again a forcing notion. The product carries the coordinatewise
order and has the pair `(𝟎₀, 𝟎₁)` as its smallest condition. The statement is rendered with the
chapter glossary's `ForcingNotion` (a preorder with a smallest condition, without the requirement
of incompatible extensions used in Chapter 15). The conclusion has two parts: the existence of a
forcing notion on `P₀ × P₁` whose smallest condition is the pair of the smallest conditions, and
the description of the order of the product as the coordinatewise order. The witness is the pair
of the smallest conditions, and its minimality is checked coordinatewise from the two given
forcing notions; the order is Mathlib's product order, which is the coordinatewise order.

No part of the item is deferred.
-/

namespace Halbeisen

open Set

universe u v

/-- Halbeisen 18.S.product_two_is_forcing_notion. The product of two forcing notions carries a
forcing notion structure whose smallest condition is the pair of the smallest conditions, and its
order is the coordinatewise order. -/
theorem product_two_is_forcing_notion {P0 : Type u} {P1 : Type v} [Preorder P0] [Preorder P1]
    (hP0 : ForcingNotion P0) (hP1 : ForcingNotion P1) :
    (∃ h : ForcingNotion (P0 × P1), h.zero = (hP0.zero, hP1.zero)) ∧
      ∀ p q : P0 × P1, p ≤ q ↔ p.1 ≤ q.1 ∧ p.2 ≤ q.2 := by
  refine ⟨⟨⟨(hP0.zero, hP1.zero), fun p => ⟨hP0.zero_le p.1, hP1.zero_le p.2⟩⟩, rfl⟩, ?_⟩
  intro p q
  exact Iff.rfl

end Halbeisen

end S_product_two_is_forcing_notion

section S_support_monotone

/-!
## Halbeisen 18.S.support_monotone: the support is monotone along the order

This item remarks that, for conditions `p` and `q` of a product of forcing notions, `p ≤ q` (with `q`
the stronger condition) forces the support of `p` into the support of `q`. The Lean statement uses
`Halbeisen.supportOf` for the support and the pointwise order of the product, and it has one extra
hypothesis: in each factor the smallest condition is the only condition lying below it. This hypothesis
is not in the book. Where the order is antisymmetric it holds automatically, because the smallest condition is below every
condition. For a bare preorder the remark fails: take a factor with two distinct conditions that each lie
below the other, so one of them is below the smallest condition without equalling it; then a product
condition using that element has its support outside the support of the smallest condition. The hypothesis
is therefore flagged as a degenerate-case addition and as a suspected erratum; the reviewer decides.

The product is taken over an arbitrary index type, so the remark is not restricted to non-zero index
cardinals; for an empty index the support is empty and the claim is trivially true.
-/

namespace Halbeisen

universe u v

/-- Halbeisen 18.S.support_monotone. For conditions `p`, `q` of a product of forcing notions, if `p ≤ q`
then the support of `p` is contained in the support of `q`. The hypothesis `hmin` says that in each factor
the smallest condition is the only condition below it (added; see the module docstring). -/
theorem support_monotone {ι : Type u} {P : ι → Type v} [∀ i, Preorder (P i)]
    (hP : ∀ i, ForcingNotion (P i))
    (hmin : ∀ i, ∀ x : P i, x ≤ (hP i).zero → x = (hP i).zero)
    (p q : ∀ i, P i) (hpq : p ≤ q) :
    supportOf hP p ⊆ supportOf hP q := by
  intro i hi
  rw [mem_supportOf_iff] at hi ⊢
  intro hq
  apply hi
  -- `q i` is the smallest condition of its factor, so `p i ≤ q i` puts `p i` below it too.
  exact hmin i (p i) ((hpq i).trans hq.le)

end Halbeisen

end S_support_monotone

section I18_1

/-!
## Halbeisen 18.1: the four Cohen posets are equivalent

The item asserts that the four posets `C̄`, `C(ω)` and `C̄(ω)`, together with the literal Cohen
forcing `C`, are all equivalent. The equivalence `≈` is defined through generic extensions and is
not formalized here. What the proof establishes, and what is stated
here, are the three dense embeddings it uses: the inclusion of finite sequences of zeros and ones
into `Fn(ω, 2)`, the inclusion of finite sequences of naturals into `Fn(ω, ω)`, and a dense
embedding from finite sequences of naturals to finite sequences of zeros and ones. Each is a
claim about a named map, given as a local definition, and the existentials follow from them. The
chain `C ≈ C̄ ≈ C(ω) ≈ C̄(ω)` then gives the equivalence of all four by transitivity of `≈`, which
is not restated.

The sequence code of a finite sequence of naturals `p : n₀ → ω` is the book's construction: the
positions `b_k = (p(0) + ⋯ + p(k)) + k` are collected in a finite set, and the code is the
indicator sequence of that set up to `b_{n₀-1}`, with the empty sequence coded by itself. The
inclusion maps send a finite sequence to the finite partial function with the same values at the
initial segment of positions.

The item's two-clause dense embedding definition is the glossary's `IsDenseEmbedding`. The book's
word "equivalent" is read as "related by a dense embedding in one direction" for each pair; this
is the reading the book's own proof uses (a dense embedding suffices, by Fact 15.3).
-/

namespace Halbeisen

open Set

/-- Halbeisen 18.1 (auxiliary). The finite partial function with the same values as the finite
sequence `l`, defined on the initial segment of `ℕ` of length `l.length`. -/
-- LOCAL DEF
def prefixFn (α : Type) (l : List α) : FnPoset ℕ α :=
  ⟨fun i => l[i]?, by
    refine (Set.finite_Iio l.length).subset ?_
    intro i hi
    by_contra h
    have hle : l.length ≤ i := not_lt.mp h
    have hnone : l[i]? = none := List.getElem?_eq_none hle
    have hi' : (l[i]?).isSome = true := hi
    rw [hnone] at hi'
    simp at hi'⟩

/-- Halbeisen 18.1 (the inclusion `ι₁` of `C̄` into `C`). The finite sequence of zeros and ones is
viewed as a finite partial function from `ℕ` to `Fin 2`. -/
-- LOCAL DEF
def cohenBarToFn (s : CohenBar) : CohenFn :=
  prefixFn (Fin 2) s

/-- Halbeisen 18.1 (the inclusion `ι_ω` of `C̄(ω)` into `C(ω)`). The finite sequence of naturals is
viewed as a finite partial function from `ℕ` to `ℕ`. -/
-- LOCAL DEF
def cohenBarOmegaToFn (s : CohenBarOmega) : CohenOmega :=
  prefixFn ℕ s

/-- Halbeisen 18.1 (auxiliary). The set of positions `b_k = (p 0 + ⋯ + p k) + k` for `k < length p`,
where `p` is a finite sequence of naturals. -/
-- LOCAL DEF
def omegaIndexSet (p : List ℕ) : Finset ℕ :=
  (Finset.range p.length).image fun k => (p.take (k + 1)).sum + k

/-- Halbeisen 18.1 (the map `h` from `C̄(ω)` to `C̄`). The empty sequence is sent to the empty
sequence. A non-empty sequence `p` of naturals is sent to the sequence of zeros and ones of length
`p.sum + p.length`, whose entry at `j` is one exactly when `j` is a position of `omegaIndexSet p`. -/
-- LOCAL DEF
def cohenBarOmegaCode (p : CohenBarOmega) : CohenBar :=
  let q : List ℕ := p
  if q = [] then ([] : List (Fin 2))
  else
    List.ofFn fun j : Fin (q.sum + q.length) =>
      if (j : ℕ) ∈ omegaIndexSet q then (1 : Fin 2) else 0

/-- Auxiliary. The recursive form of the code: the code of the empty sequence is empty, and the code
of `a :: r` is `a` zeros, then a one, then the code of `r`. It agrees with `cohenBarOmegaCode`
(see `cohenBarOmegaCode_eq_codeList`). -/
private def cohenCodeList : List ℕ → List (Fin 2)
  | [] => []
  | a :: r => List.replicate a 0 ++ ((1 : Fin 2) :: cohenCodeList r)

private theorem cohenCodeList_length (p : List ℕ) :
    (cohenCodeList p).length = p.sum + p.length := by
  induction p with
  | nil => simp [cohenCodeList]
  | cons a r ih =>
    simp only [cohenCodeList, List.length_append, List.length_replicate, List.length_cons, ih,
      List.sum_cons]
    omega

private theorem mem_omegaIndexSet_cons (a : ℕ) (r : List ℕ) (j : ℕ) :
    j ∈ omegaIndexSet (a :: r) ↔ j = a ∨ (a + 1 ≤ j ∧ j - (a + 1) ∈ omegaIndexSet r) := by
  simp only [omegaIndexSet, Finset.mem_image, Finset.mem_range, List.length_cons]
  constructor
  · rintro ⟨k, hk, rfl⟩
    cases k with
    | zero => exact Or.inl (by simp)
    | succ k' =>
      refine Or.inr ⟨?_, k', by omega, ?_⟩
      · simp only [List.take_succ_cons, List.sum_cons]; omega
      · simp only [List.take_succ_cons, List.sum_cons]; omega
  · rintro (h | ⟨hle, k', hk', hkeq⟩)
    · exact ⟨0, by simp, by simp [h]⟩
    · exact ⟨k' + 1, by omega, by simp only [List.take_succ_cons, List.sum_cons]; omega⟩

private theorem cohenCodeList_getElem? (p : List ℕ) (j : ℕ) (hj : j < p.sum + p.length) :
    (cohenCodeList p)[j]? = some (if j ∈ omegaIndexSet p then (1 : Fin 2) else 0) := by
  induction p generalizing j with
  | nil => simp at hj
  | cons a r ih =>
    simp only [List.sum_cons, List.length_cons] at hj
    rcases lt_trichotomy j a with hja | hja | hja
    · have hnot : j ∉ omegaIndexSet (a :: r) := by
        rw [mem_omegaIndexSet_cons]
        rintro (h | ⟨h, _⟩) <;> omega
      rw [cohenCodeList, List.getElem?_append_left (by rw [List.length_replicate]; exact hja),
        List.getElem?_replicate_of_lt hja]
      simp [hnot]
    · rw [hja]
      simp [cohenCodeList, (mem_omegaIndexSet_cons a r a).mpr (Or.inl rfl)]
    · have hmem : j ∈ omegaIndexSet (a :: r) ↔ j - (a + 1) ∈ omegaIndexSet r := by
        rw [mem_omegaIndexSet_cons]
        constructor
        · rintro (h | ⟨_, h⟩)
          · exact absurd h (by omega)
          · exact h
        · intro h
          exact Or.inr ⟨by omega, h⟩
      have hidx : j - a = (j - (a + 1)) + 1 := by omega
      rw [cohenCodeList, List.getElem?_append_right (by rw [List.length_replicate]; omega),
        List.length_replicate, hidx, List.getElem?_cons_succ,
        ih (j - (a + 1)) (by omega)]
      simp only [hmem]

private theorem code_eq_cohenCodeList (q : List ℕ) :
    (if q = [] then ([] : List (Fin 2))
      else List.ofFn fun j : Fin (q.sum + q.length) =>
        if (j : ℕ) ∈ omegaIndexSet q then (1 : Fin 2) else 0) = cohenCodeList q := by
  by_cases hq : q = []
  · subst hq
    simp [cohenCodeList]
  · simp only [hq, ↓reduceIte]
    apply List.ext_getElem?
    intro n
    rw [List.getElem?_ofFn]
    split
    · next h => simp [cohenCodeList_getElem? q n h]
    · next h => exact (List.getElem?_eq_none (by rw [cohenCodeList_length]; omega)).symm

private theorem cohenBarOmegaCode_eq_cohenCodeList (p : CohenBarOmega) :
    cohenBarOmegaCode p = cohenCodeList p := by
  unfold cohenBarOmegaCode
  exact code_eq_cohenCodeList p

private theorem cohenCodeList_getElem?_self (a : ℕ) (r : List ℕ) :
    (cohenCodeList (a :: r))[a]? = some 1 := by
  simp [cohenCodeList]

private theorem cohenCodeList_getElem?_of_lt {b i : ℕ} (s : List ℕ) (h : i < b) :
    (cohenCodeList (b :: s))[i]? = some 0 := by
  rw [cohenCodeList, List.getElem?_append_left (by rw [List.length_replicate]; exact h),
    List.getElem?_replicate_of_lt h]

private theorem getElem?_eq_of_isPrefix {α : Type} {L R : List α} (h : L <+: R) {i : ℕ}
    (hi : i < L.length) : R[i]? = L[i]? := by
  obtain ⟨u, rfl⟩ := h
  exact List.getElem?_append_left hi

private theorem cohenCodeList_prefix_of (p q : List ℕ) (h : p <+: q) :
    cohenCodeList p <+: cohenCodeList q := by
  induction p generalizing q with
  | nil => exact List.nil_prefix
  | cons a r ih =>
    cases q with
    | nil => simp at h
    | cons b s =>
      rw [List.cons_prefix_cons] at h
      obtain ⟨rfl, h'⟩ := h
      show List.replicate a 0 ++ ((1 : Fin 2) :: cohenCodeList r) <+:
        List.replicate a 0 ++ ((1 : Fin 2) :: cohenCodeList s)
      rw [List.prefix_append_right_inj, List.cons_prefix_cons]
      exact ⟨rfl, ih s h'⟩

private theorem cohenCodeList_prefix_back (p q : List ℕ) (h : cohenCodeList p <+: cohenCodeList q) :
    p <+: q := by
  induction p generalizing q with
  | nil => exact List.nil_prefix
  | cons a r ih =>
    cases q with
    | nil => simp [cohenCodeList] at h
    | cons b s =>
      have hab : a = b := by
        rcases lt_trichotomy a b with hlt | heq | hgt
        · exfalso
          have key := getElem?_eq_of_isPrefix h
            (show a < (cohenCodeList (a :: r)).length by
              rw [cohenCodeList_length]; simp only [List.sum_cons, List.length_cons]; omega)
          rw [cohenCodeList_getElem?_of_lt s hlt, cohenCodeList_getElem?_self] at key
          exact absurd (Option.some.inj key) (by decide)
        · exact heq
        · exfalso
          have key := getElem?_eq_of_isPrefix h
            (show b < (cohenCodeList (a :: r)).length by
              rw [cohenCodeList_length]; simp only [List.sum_cons, List.length_cons]; omega)
          rw [cohenCodeList_getElem?_self, cohenCodeList_getElem?_of_lt r hgt] at key
          exact absurd (Option.some.inj key) (by decide)
      subst hab
      rw [List.cons_prefix_cons]
      refine ⟨rfl, ih s ?_⟩
      have h' : List.replicate a 0 ++ ((1 : Fin 2) :: cohenCodeList r) <+:
          List.replicate a 0 ++ ((1 : Fin 2) :: cohenCodeList s) := h
      rw [List.prefix_append_right_inj, List.cons_prefix_cons] at h'
      exact h'.2

private theorem cohenCodeList_surj : ∀ r : List (Fin 2), r.getLast? = some 1 →
    ∃ p : List ℕ, cohenCodeList p = r := by
  intro r
  induction r with
  | nil => intro h; simp at h
  | cons x t ih =>
    intro h
    cases t with
    | nil =>
      have hx : x = 1 := by simpa using h
      subst hx
      exact ⟨[0], by simp [cohenCodeList]⟩
    | cons y s =>
      have ht : (y :: s).getLast? = some 1 := by
        rw [List.getLast?_cons_cons] at h
        exact h
      obtain ⟨pt, hpt⟩ := ih ht
      by_cases hx : x = 1
      · subst hx
        exact ⟨0 :: pt, by simp [cohenCodeList, hpt]⟩
      · have hx0 : x = 0 := by
          fin_cases x
          · rfl
          · exact absurd rfl hx
        subst hx0
        cases pt with
        | nil => simp [cohenCodeList] at hpt
        | cons a r =>
          have key : cohenCodeList ((a + 1) :: r) = (0 : Fin 2) :: cohenCodeList (a :: r) := by
            simp [cohenCodeList, List.replicate_succ]
          exact ⟨(a + 1) :: r, by rw [key, hpt]⟩

private theorem prefixFn_le_of_isPrefix {α : Type} (s t : List α) (h : s <+: t) :
    prefixFn α s ≤ prefixFn α t := by
  obtain ⟨u, rfl⟩ := h
  show ∀ i : ℕ, (prefixFn α s).1 i ≠ none → (prefixFn α (s ++ u)).1 i = (prefixFn α s).1 i
  intro i hi
  have hi' : i < s.length := by
    by_contra hc
    apply hi
    exact List.getElem?_eq_none (not_lt.mp hc)
  exact List.getElem?_append_left hi'

private theorem isPrefix_of_prefixFn_le {α : Type} (s t : List α)
    (h : prefixFn α s ≤ prefixFn α t) : s <+: t := by
  have h' : ∀ i : ℕ, s[i]? ≠ none → t[i]? = s[i]? := h
  rw [List.prefix_iff_eq_take]
  apply List.ext_getElem?
  intro n
  rw [List.getElem?_take]
  split
  · next hn =>
    have hne : s[n]? ≠ none := by
      rw [List.getElem?_eq_getElem hn]
      simp
    exact (h' n hne).symm
  · next hn => exact List.getElem?_eq_none (show s.length ≤ n by omega)

private theorem exists_prefixFn_ge {α : Type} [Inhabited α] (q : FnPoset ℕ α) :
    ∃ s : List α, q ≤ prefixFn α s := by
  obtain ⟨N, hN⟩ := q.2.bddAbove
  refine ⟨List.ofFn (fun i : Fin (N + 1) => (q.1 i).getD default), ?_⟩
  show ∀ i : ℕ, q.1 i ≠ none → (prefixFn α (List.ofFn (fun i : Fin (N + 1) => (q.1 i).getD default))).1 i
    = q.1 i
  intro i hi
  have hmem : i ∈ {i : ℕ | (q.1 i).isSome} := by
    simp [Option.isSome_iff_ne_none, hi]
  have hiN : i ≤ N := hN hmem
  show (List.ofFn (fun i : Fin (N + 1) => (q.1 i).getD default))[i]? = q.1 i
  have hlt : i < N + 1 := by omega
  rw [List.getElem?_ofFn]
  simp only [hlt, ↓reduceDIte]
  cases hq : q.1 i with
  | none => exact absurd hq hi
  | some v => simp

private theorem prefixFn_isDenseEmbedding (α : Type) [Inhabited α] :
    IsDenseEmbedding (fun s : PrefixPoset α => prefixFn α s) := by
  constructor
  · intro s t
    rw [PrefixPoset.le_iff]
    exact ⟨fun h => prefixFn_le_of_isPrefix _ _ h, fun h => isPrefix_of_prefixFn_le _ _ h⟩
  · intro q
    obtain ⟨s, hs⟩ := exists_prefixFn_ge q
    exact ⟨s, hs⟩

/-- Halbeisen 18.1. The inclusion of finite sequences of zeros and ones into the finite partial
functions from `ℕ` to `2` is a dense embedding, so `C̄` and `C` are equivalent. -/
theorem cohenBarToFn_isDenseEmbedding : IsDenseEmbedding cohenBarToFn :=
  prefixFn_isDenseEmbedding (Fin 2)

/-- Halbeisen 18.1. The inclusion of finite sequences of naturals into the finite partial functions
from `ℕ` to `ℕ` is a dense embedding, so `C̄(ω)` and `C(ω)` are equivalent. -/
theorem cohenBarOmegaToFn_isDenseEmbedding : IsDenseEmbedding cohenBarOmegaToFn :=
  prefixFn_isDenseEmbedding ℕ

/-- Halbeisen 18.1. The map from finite sequences of naturals to finite sequences of zeros and ones
is a dense embedding, so `C̄(ω)` and `C̄` are equivalent. -/
theorem cohenBarOmegaCode_isDenseEmbedding : IsDenseEmbedding cohenBarOmegaCode := by
  have hcode : ∀ p : CohenBarOmega, cohenBarOmegaCode p = cohenCodeList p :=
    cohenBarOmegaCode_eq_cohenCodeList
  constructor
  · intro s t
    have h1 : s ≤ t ↔ (s : List ℕ) <+: (t : List ℕ) := Iff.rfl
    have h2 : cohenBarOmegaCode s ≤ cohenBarOmegaCode t ↔
        cohenCodeList s <+: cohenCodeList t := by
      rw [hcode s, hcode t]
      exact Iff.rfl
    rw [h1, h2]
    exact ⟨fun h => cohenCodeList_prefix_of _ _ h, fun h => cohenCodeList_prefix_back _ _ h⟩
  · intro q
    obtain ⟨p, hp⟩ := cohenCodeList_surj (List.append (q : List (Fin 2)) [1]) List.getLast?_concat
    refine ⟨p, ?_⟩
    rw [hcode p, hp]
    exact List.prefix_append _ _

/-- Halbeisen 18.1. The poset `C̄` admits a dense embedding into `C`, the existential form of the
first of the three dense embeddings. -/
theorem exists_dense_embedding_cohenBar_cohenFn :
    ∃ h : CohenBar → CohenFn, IsDenseEmbedding h :=
  ⟨cohenBarToFn, cohenBarToFn_isDenseEmbedding⟩

/-- Halbeisen 18.1. The poset `C̄(ω)` admits a dense embedding into `C(ω)`, the existential form of
the second of the three dense embeddings. -/
theorem exists_dense_embedding_cohenBarOmega_cohenOmega :
    ∃ h : CohenBarOmega → CohenOmega, IsDenseEmbedding h :=
  ⟨cohenBarOmegaToFn, cohenBarOmegaToFn_isDenseEmbedding⟩

/-- Halbeisen 18.1. The poset `C̄(ω)` admits a dense embedding into `C̄`, the existential form of the
third of the three dense embeddings. -/
theorem exists_dense_embedding_cohenBarOmega_cohenBar :
    ∃ h : CohenBarOmega → CohenBar, IsDenseEmbedding h :=
  ⟨cohenBarOmegaCode, cohenBarOmegaCode_isDenseEmbedding⟩

end Halbeisen

end I18_1

section I18_2

/-!
## Halbeisen 18.2: Cohen forcing products up to isomorphism

The item says that, for every ordinal `λ`, the Cohen poset `C_λ`, the Cohen power `C^λ` and the
Cohen posets indexed by the cardinality `|λ|` are equivalent, and that for every non-zero countable
ordinal `γ` the forcing notion `C` is equivalent to `C_γ` and to `C^γ`. The equivalence `≈` of
forcing notions is defined through generic extensions (Chapter 15) and is not formalized here; this
file states the order isomorphisms that the book's proof produces for each of the links, which is
the in-scope content. The initial ordinal `|λ|` is `λ.card.ord`, and `C` is `CohenFn = Fn(ω, 2)`.
Each statement is about the underlying preordered sets, not the smallest conditions. Mathlib's
`Ordinal.card` and `Cardinal.ord` supply `|λ|` and its initial ordinal.

The link `C_γ ≈ C^γ` for a countable `γ` is the general link at `λ = γ`, and the middle link
`C_{|λ|} ≈ C^{|λ|}` is the general link at `|λ|`.
Each statement is proved below by an explicit order isomorphism: a reindexing of coordinates, or
the correspondence between a finite support product and a finite partial function on the product
of the index set with `ω`.
-/

namespace Halbeisen

open Set

universe u

/-- An ordinal's index type `λ.ToType` is equivalent to the index type of the initial ordinal of
the cardinality of `λ`. -/
private noncomputable def toTypeEquivCard (lam : Ordinal.{u}) : lam.ToType ≃ lam.card.ord.ToType :=
  Classical.choice <| Cardinal.eq.1 <| by rw [Cardinal.mk_toType, Cardinal.mk_toType, Cardinal.card_ord]

/-- Transport of a finite support along an equivalence of index sets. -/
private theorem reindex_support_finite {ι ι' : Type u} (e : ι ≃ ι') (f : ι → CohenFn)
    (hf : (supportOf (fun _ : ι => cohenFnForcing) f).Finite) :
    (supportOf (fun _ : ι' => cohenFnForcing) (fun i' => f (e.symm i'))).Finite :=
  (hf.image e).subset fun i' hi' => ⟨e.symm i', hi', e.apply_symm_apply i'⟩

/-- Transport of a finite support along an equivalence of index sets, in the other direction. -/
private theorem reindex_support_finite' {ι ι' : Type u} (e : ι ≃ ι') (f : ι' → CohenFn)
    (hf : (supportOf (fun _ : ι' => cohenFnForcing) f).Finite) :
    (supportOf (fun _ : ι => cohenFnForcing) (fun i => f (e i))).Finite :=
  (hf.image e.symm).subset fun i hi => ⟨e i, hi, e.symm_apply_apply i⟩

/-- Reindexing the index set of a finite support product by an equivalence is an order isomorphism. -/
private def cohenPowerReindex {ι ι' : Type u} (e : ι ≃ ι') :
    FiniteSupportProd (P := fun _ : ι => CohenFn) (fun _ => cohenFnForcing) ≃o
      FiniteSupportProd (P := fun _ : ι' => CohenFn) (fun _ => cohenFnForcing) where
  toFun p := ⟨fun i' => p.1 (e.symm i'), reindex_support_finite e p.1 p.2⟩
  invFun q := ⟨fun i => q.1 (e i), reindex_support_finite' e q.1 q.2⟩
  left_inv p := Subtype.ext (funext fun i => congrArg p.1 (e.symm_apply_apply i))
  right_inv q := Subtype.ext (funext fun i => congrArg q.1 (e.apply_symm_apply i))
  map_rel_iff' {p q} := by
    constructor
    · intro h i
      have h' : p.1 (e.symm (e i)) ≤ q.1 (e.symm (e i)) := h (e i)
      rwa [e.symm_apply_apply] at h'
    · intro h i'
      exact h (e.symm i')

/-- Halbeisen 18.2 (helper). There is a bijection between `ℕ` and `ℕ × γ.ToType` for a non-zero
countable ordinal `γ`. -/
private theorem nat_equiv_prod (γ : Ordinal.{u}) (hγ : γ ≠ 0) (hc : γ.card ≤ Cardinal.aleph0) :
    Nonempty (ℕ ≃ (ℕ × γ.ToType)) := by
  have hT0 : Nonempty γ.ToType := by
    rw [← Cardinal.mk_ne_zero_iff, Cardinal.mk_toType]
    exact fun h => hγ (Ordinal.card_eq_zero.mp h)
  obtain ⟨t⟩ := hT0
  have hTc : Countable γ.ToType := by
    rw [← Cardinal.mk_le_aleph0_iff, Cardinal.mk_toType]
    exact hc
  have : Infinite (ℕ × γ.ToType) :=
    Infinite.of_injective (fun n : ℕ => (n, t)) (fun a b h => congrArg Prod.fst h)
  exact nonempty_equiv_of_countable

/-- The support of the function `(n, β) ↦ p(β)(n)` is finite: it is covered by the finitely many
coordinates in the support of `p`, each contributing a finite set of naturals. -/
private theorem powerToOrd_finite (lam : Ordinal.{u}) (p : CohenPowerPoset lam) :
    {x : ℕ × lam.ToType | ((p.1 x.2).1 x.1).isSome}.Finite := by
  refine (p.2.biUnion fun β _ => ((p.1 β).2.image fun n => (n, β))).subset ?_
  rintro ⟨n, β⟩ hx
  have hx' : ((p.1 β).1 n).isSome := hx
  have hβ : p.1 β ≠ (cohenFnForcing).zero := by
    intro h
    have h0 : (cohenFnForcing.zero).1 n = none := rfl
    rw [h, h0] at hx'
    simp at hx'
  refine Set.mem_biUnion (show β ∈ supportOf (fun _ : lam.ToType => cohenFnForcing) p.1 from hβ) ?_
  exact ⟨n, hx', rfl⟩

/-- The finite partial function on `ℕ × λ` determined by a finite support product: it takes the
value `p(β)(n)` at `(n, β)`. -/
private def powerToOrd (lam : Ordinal.{u}) (p : CohenPowerPoset lam) : CohenOrdPoset lam :=
  (⟨fun x => (p.1 x.2).1 x.1, powerToOrd_finite lam p⟩ : FnPoset (ℕ × lam.ToType) (Fin 2))

/-- The coordinate `β` of the function `ordToPowerFn q` has finite domain. -/
private theorem ordToPower_fiber (lam : Ordinal.{u}) (q : CohenOrdPoset lam) (β : lam.ToType) :
    {n : ℕ | (q.1 (n, β)).isSome}.Finite :=
  Set.Finite.preimage (f := fun n : ℕ => (n, β)) (fun _ _ _ _ h => congrArg Prod.fst h) q.2

/-- The family of coordinates of a finite partial function on `ℕ × λ`. -/
private def ordToPowerFn (lam : Ordinal.{u}) (q : CohenOrdPoset lam) : lam.ToType → CohenFn :=
  fun β => ⟨fun n => q.1 (n, β), ordToPower_fiber lam q β⟩

/-- The coordinates of a finite partial function on `ℕ × λ` are non-empty on finitely many indices. -/
private theorem ordToPower_support_finite (lam : Ordinal.{u}) (q : CohenOrdPoset lam) :
    (supportOf (fun _ : lam.ToType => cohenFnForcing) (ordToPowerFn lam q)).Finite := by
  refine (q.2.image Prod.snd).subset ?_
  intro β hβ
  by_contra hnot
  apply hβ
  apply Subtype.ext
  funext n
  by_contra hn
  exact hnot ⟨(n, β), Option.isSome_iff_ne_none.mpr (fun h => hn h), rfl⟩

/-- The finite support product built from a finite partial function on `ℕ × λ`. -/
private def ordToPower (lam : Ordinal.{u}) (q : CohenOrdPoset lam) : CohenPowerPoset lam :=
  ⟨ordToPowerFn lam q, ordToPower_support_finite lam q⟩

private theorem powerToOrd_ordToPower (lam : Ordinal.{u}) (q : CohenOrdPoset lam) :
    powerToOrd lam (ordToPower lam q) = q :=
  Subtype.ext (funext fun _ => rfl)

private theorem ordToPower_powerToOrd (lam : Ordinal.{u}) (p : CohenPowerPoset lam) :
    ordToPower lam (powerToOrd lam p) = p :=
  Subtype.ext (funext fun _ => Subtype.ext (funext fun _ => rfl))

/-- The order isomorphism between `C_λ` and the Cohen power `C^λ`. -/
private def cohenOrdPowerIso (lam : Ordinal.{u}) : CohenOrdPoset lam ≃o CohenPowerPoset lam where
  toFun := ordToPower lam
  invFun := powerToOrd lam
  left_inv := powerToOrd_ordToPower lam
  right_inv := ordToPower_powerToOrd lam
  map_rel_iff' {a b} := by
    constructor
    · intro h x hx
      exact h x.2 x.1 hx
    · intro h β n hn
      exact h (n, β) hn

/-- Halbeisen 18.2. For every ordinal `λ`, the Cohen poset `C_λ` is order isomorphic to `C_{|λ|}`,
the Cohen poset indexed by the initial ordinal of the cardinality of `λ`. -/
theorem cohenOrd_iso_cohenOrd_card (lam : Ordinal.{u}) :
    Nonempty (CohenOrdPoset lam ≃o CohenOrdPoset lam.card.ord) :=
  ⟨FnPoset.reindex (Equiv.prodCongr (Equiv.refl ℕ) (toTypeEquivCard lam))⟩

/-- Halbeisen 18.2. For every ordinal `λ`, the Cohen power `C^λ` is order isomorphic to `C^{|λ|}`,
the Cohen power indexed by the initial ordinal of the cardinality of `λ`. -/
theorem cohenPower_iso_cohenPower_card (lam : Ordinal.{u}) :
    Nonempty (CohenPowerPoset lam ≃o CohenPowerPoset lam.card.ord) :=
  ⟨cohenPowerReindex (toTypeEquivCard lam)⟩

/-- Halbeisen 18.2. For every ordinal `λ`, the Cohen poset `C_λ` is order isomorphic to the Cohen
power `C^λ`. -/
theorem cohenOrd_iso_cohenPower (lam : Ordinal.{u}) :
    Nonempty (CohenOrdPoset lam ≃o CohenPowerPoset lam) :=
  ⟨cohenOrdPowerIso lam⟩

/-- Halbeisen 18.2. For every non-zero countable ordinal `γ`, the Cohen forcing `C = Fn(ω, 2)` is
order isomorphic to `C_γ`. Countability of `γ` is `γ.card ≤ ℵ₀`, that is, `|γ|` is at most
countably infinite. -/
theorem cohenFn_iso_cohenOrd_of_countable (γ : Ordinal.{u}) (hγ : γ ≠ 0)
    (hc : γ.card ≤ Cardinal.aleph0) :
    Nonempty (CohenFn ≃o CohenOrdPoset γ) := by
  obtain ⟨e⟩ := nat_equiv_prod γ hγ hc
  exact ⟨FnPoset.reindex e⟩

/-- Halbeisen 18.2. For every non-zero countable ordinal `γ`, the Cohen forcing `C = Fn(ω, 2)` is
order isomorphic to the Cohen power `C^γ`. This is the composite of the two links for `γ`. -/
theorem cohenFn_iso_cohenPower_of_countable (γ : Ordinal.{u}) (hγ : γ ≠ 0)
    (hc : γ.card ≤ Cardinal.aleph0) :
    Nonempty (CohenFn ≃o CohenPowerPoset γ) := by
  obtain ⟨e₁⟩ := cohenFn_iso_cohenOrd_of_countable γ hγ hc
  obtain ⟨e₂⟩ := cohenOrd_iso_cohenPower γ
  exact ⟨e₁.trans e₂⟩

end Halbeisen

end I18_2

section S_ramsey_ultrafilter_almost_homogeneous

/-!
## Halbeisen 18.S.ramsey_ultrafilter_almost_homogeneous: Ramsey ultrafilters give almost homogeneous sets

The item observes that, if a Ramsey ultrafilter `U` exists, then an infinite set `H ⊆ ω` almost contained in every
member of `U` is almost homogeneous for every colouring of the finite subsets of `ω`. The reason is that each
colouring has a homogeneous member of `U`, and an infinite set almost contained in that member is almost
homogeneous. The file states this implication in two forms:

* a core step, for colourings with an arbitrary colour type, that an infinite set almost contained in a
  homogeneous set is almost homogeneous;
* the main form, where `U` is a Ramsey ultrafilter in the glossary sense of Chapter 11 and the conclusion is stated
  for every size `n` and every positive number `r` of colours. The passage from the defining property (two-colourings
  of pairs) to all sizes and colour counts is the Chapter 11 equivalence for free ultrafilters, imported from the
  Chapter 11 file rather than reproved here.

Not formalized: the forcing claim that the existence of such an infinite set can be forced over a model with a Ramsey
ultrafilter (class DEFERRED_META). The item has no other deferred parts.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 18.S.ramsey_ultrafilter_almost_homogeneous. Core step: when a set `x` is homogeneous for a colouring
`π` of the `n`-element subsets of `ω`, and an infinite set `H` is almost contained in `x`, the set `H` is also
almost homogeneous for `π`. Stated for an arbitrary colour type, which is more general than the book's `r` colours. -/
theorem isAlmostHomogeneous_of_almostSubset_isHomogeneous {κ : Type*} (π : Finset ℕ → κ) (n : ℕ)
    {x H : Set ℕ} (hx : IsHomogeneous π n x) (hH : H ∈ infSubsets (Set.univ : Set ℕ))
    (hsub : AlmostSubset H x) : IsAlmostHomogeneous π n H := by
  have hHinf : H.Infinite := ((mem_infSubsets_nat _ _).1 hH).2
  refine ⟨hHinf, H \ x, hsub, ?_⟩
  obtain ⟨c, hc⟩ : ∃ c, ∀ y ∈ finSubsets x n, π y = c := hx
  have h1 : H \ (H \ x) ⊆ x := fun a ha => by_contra fun h => ha.2 ⟨ha.1, h⟩
  refine ⟨c, fun y hy => hc y ?_⟩
  obtain ⟨hyS, hycard⟩ := hy
  exact ⟨fun a ha => h1 (hyS ha), hycard⟩

/-- Halbeisen 18.S.ramsey_ultrafilter_almost_homogeneous. Let `U` be a Ramsey ultrafilter on `ω`, in the glossary
sense. If an infinite set `H` is almost contained in every member of `U`, then `H` is almost homogeneous for every
colouring with `r` colours of the `n`-element subsets of `ω`, for every size `n` and every positive number `r` of
colours. -/
theorem ramsey_ultrafilter_almost_homogeneous (U : Ultrafilter ℕ) (hU : IsRamseyUltrafilter U)
    {H : Set ℕ} (hH : H ∈ infSubsets (Set.univ : Set ℕ)) (hsub : ∀ x ∈ U, AlmostSubset H x)
    (n r : ℕ) (hr : 0 < r) (π : Finset ℕ → Fin r) : IsAlmostHomogeneous π n H := by
  obtain ⟨hfree, hpairs⟩ := hU
  have hinf : ∀ z ∈ (U : Filter ℕ), z.Infinite := ((isFreeFilter_iff (U : Filter ℕ)).1 hfree).1
  have hpairs' : ∀ σ : Finset ℕ → Fin 2, ∃ x ∈ U, x.Infinite ∧ IsHomogeneous σ 2 x := fun σ => by
    obtain ⟨x, hxU, hx⟩ := hpairs σ
    exact ⟨x, hxU, hinf x hxU, hx⟩
  obtain ⟨x, hxU, _, hxhom⟩ :=
    (free_ultrafilter_ramsey_iff_homogeneous_all_arities U hfree).1 hpairs' n r hr π
  exact isAlmostHomogeneous_of_almostSubset_isHomogeneous π n hxhom hH (hsub x hxU)

end Halbeisen

end S_ramsey_ultrafilter_almost_homogeneous

section S_colourings_are_reals

/-!
## Halbeisen 18.S.colourings_are_reals: colourings of finite sets and the reals

For integers `n, r ≥ 2` the colourings of the `n`-element subsets of `ℕ` with `r` colours are put in
bijection with the real numbers. A colouring of `[ω]^n` is rendered as a function on the subtype
`↥(finSubsets Set.univ n)` of finite sets of natural numbers of size `n`, taking values in `Fin r`;
only its values on `[ω]^n` matter, so this is the book's notion. The bijection is stated as
`Nonempty (… ≃ ℝ)`.

Not formalized, as deferred in the item: the reading of the same fact in the ground model and in a
generic extension, that every "old" colouring is encoded by an "old" real. This is a meta claim
about models (class `DEFERRED_META`).
-/

namespace Halbeisen

open Set

/-- Halbeisen 18.S.colourings_are_reals. For integers `n, r ≥ 2`, the set of colourings of the
`n`-element subsets of `ℕ` with `r` colours is in bijection with the real numbers. -/
theorem colourings_nonempty_equiv_reals (n r : ℕ) (hn : 2 ≤ n) (hr : 2 ≤ r) :
    Nonempty ((↥(finSubsets (Set.univ : Set ℕ) n) → Fin r) ≃ ℝ) := by
  have hinf : (finSubsets (Set.univ : Set ℕ) n).Infinite := by
    refine Set.infinite_of_injective_forall_mem (f := fun m : ℕ => Finset.Ico m (m + n)) ?_ ?_
    · intro m m' h
      have h' : Finset.Ico m (m + n) = Finset.Ico m' (m' + n) := h
      have h1 : m ∈ Finset.Ico m' (m' + n) := by
        rw [← h']; exact Finset.mem_Ico.mpr ⟨le_refl _, by omega⟩
      have h2 : m' ∈ Finset.Ico m (m + n) := by
        rw [h']; exact Finset.mem_Ico.mpr ⟨le_refl _, by omega⟩
      rw [Finset.mem_Ico] at h1 h2
      omega
    · intro m
      show (↑(Finset.Ico m (m + n)) : Set ℕ) ⊆ Set.univ ∧ (Finset.Ico m (m + n)).card = n
      exact ⟨Set.subset_univ _, by rw [Nat.card_Ico]; omega⟩
  have : Infinite ↥(finSubsets (Set.univ : Set ℕ) n) := Set.infinite_coe_iff.mpr hinf
  have : Countable ↥(finSubsets (Set.univ : Set ℕ) n) := inferInstance
  have hD : Cardinal.mk ↥(finSubsets (Set.univ : Set ℕ) n) = Cardinal.aleph0 :=
    Cardinal.mk_eq_aleph0 _
  have hpow : ((r : ℕ) : Cardinal.{0}) ^ Cardinal.aleph0 = Cardinal.continuum := by
    apply le_antisymm
    · calc ((r : ℕ) : Cardinal.{0}) ^ Cardinal.aleph0
          ≤ Cardinal.aleph0 ^ Cardinal.aleph0 :=
            Cardinal.power_le_power_right Cardinal.natCast_le_aleph0
        _ = Cardinal.continuum := Cardinal.aleph0_power_aleph0
    · calc Cardinal.continuum = (2 : Cardinal.{0}) ^ Cardinal.aleph0 :=
            Cardinal.two_power_aleph0.symm
        _ ≤ ((r : ℕ) : Cardinal.{0}) ^ Cardinal.aleph0 :=
            Cardinal.power_le_power_right (by exact_mod_cast hr)
  have hcard : Cardinal.mk (↥(finSubsets (Set.univ : Set ℕ) n) → Fin r) = Cardinal.continuum := by
    rw [← Cardinal.power_def, Cardinal.mk_fin, hD, hpow]
  exact Cardinal.eq.mp (hcard.trans Cardinal.mk_real.symm)

end Halbeisen

end S_colourings_are_reals

section S_bc_basic_facts

/-!
## Halbeisen 18.S.bc_basic_facts: two basic facts about boolean combinations

The item records two elementary facts about the family `bc(I)` of finite boolean combinations of an independent
family `I`. First, every member of `bc(I)` is an infinite countable subset of `ω`, so `bc(I) ⊆ [ω]^ω`. Second, the
empty family has exactly one boolean combination, namely `ω` itself. Each fact becomes one theorem below, stated
through the glossary notions `booleanCombinations` (Chapter 18), `IsIndependentFamily` (Chapter 9) and `infSubsets`
(Chapter 3).

The first fact is stated for independent families. The book defines `bc(I)` only for independent `I`, and the
inclusion fails without independence, so the statement restores the hypothesis `IsIndependentFamily I`, as the
glossary's dropped-conditions record for `bc(I)` directs. The second fact needs no hypothesis: the empty family is
independent, and the claim is about the empty family alone.

Nothing from the item is deferred.
-/

namespace Halbeisen

/-- Halbeisen 18.S.bc_basic_facts. For an independent family `I`, every finite boolean combination of
members of `I` is an infinite countable subset of `ω`. -/
theorem booleanCombinations_subset_infSubsets (I : Set (Set ℕ)) (hI : IsIndependentFamily I) :
    booleanCombinations I ⊆ infSubsets (Set.univ : Set ℕ) := by
  intro x hx
  rw [mem_booleanCombinations_iff] at hx
  obtain ⟨A, B, hA, hB, hAB, rfl⟩ := hx
  rw [mem_infSubsets_nat]
  refine ⟨Set.subset_univ _, ?_⟩
  have hset : (⋂₀ (A : Set (Set ℕ))) \ ⋃₀ (B : Set (Set ℕ)) = (⋂ x ∈ A, x) ∩ ⋂ y ∈ B, yᶜ := by
    ext n
    simp [Set.mem_sInter, Set.mem_sUnion]
  rw [hset]
  exact hI.2 A B hA hB hAB

/-- Halbeisen 18.S.bc_basic_facts. The boolean combinations of the empty family consist of the single set
`ω`. -/
theorem booleanCombinations_empty :
    booleanCombinations (∅ : Set (Set ℕ)) = {(Set.univ : Set ℕ)} := by
  ext x
  rw [Set.mem_singleton_iff, mem_booleanCombinations_iff]
  constructor
  · rintro ⟨A, B, hA, hB, -, rfl⟩
    have hA' : A = ∅ := Finset.coe_eq_empty.mp (Set.subset_empty_iff.mp hA)
    have hB' : B = ∅ := Finset.coe_eq_empty.mp (Set.subset_empty_iff.mp hB)
    subst hA'
    subst hB'
    simp
  · rintro rfl
    exact ⟨∅, ∅, by simp, by simp, by simp, by simp⟩

end Halbeisen

end S_bc_basic_facts

section I18_15

/-!
## Halbeisen 18.15: an ideal avoiding the boolean combinations of an independent family

Halbeisen 18.15 is a ZFC lemma. Given an independent family of infinite subsets of `ω`, it produces
an ideal on `ω` that contains none of the boolean combinations of the family, and such that every
infinite subset of `ω` is separated from some boolean combination by this ideal: one of the two
pieces `x ∩ y` and `x \ y` lies in the ideal. The independent family is the hypothesis `IsIndependentFamily`
of Chapter 9, which the book's notation `bc(𝓘)` requires (the glossary's `booleanCombinations` does not
impose it). The ideal is `IsIdealOverOmega` of Chapter 6, and the boolean combinations are
`booleanCombinations` of Chapter 18.

The book works in an arbitrary model `V` of ZFC and asks for the ideal and the witnesses `x` in `V`.
Here the statement is made in the universe in which the Lean development is carried out, which is a
model of ZFC; the phrase "for every `y ∈ [ω]^ω ∩ V`" is read as "for every infinite subset of `ω`".
The conclusion is one theorem with the book's clauses (a) and (b) as its two conjuncts.

The proof takes a maximal ideal among the ideals that avoid the boolean combinations, obtained from
Zorn's lemma. The book instead builds the ideal by transfinite induction along an enumeration of
`[ω]^ω`; the maximal ideal found here has the same two properties, and the argument for (b) is a
direct maximality argument rather than a case split on the stage of the construction.
-/

namespace Halbeisen

open Set

/-- Every boolean combination of an independent family is an infinite set. The combination is the
intersection of the finitely many members of `A` with the complements of the finitely many members
of `B`, and independence makes this intersection infinite. -/
private theorem infinite_of_mem_booleanCombinations {fam : Set (Set ℕ)} (hfam : IsIndependentFamily fam)
    {x : Set ℕ} (hx : x ∈ booleanCombinations fam) : x.Infinite := by
  obtain ⟨A, B, hA, hB, hAB, rfl⟩ := (mem_booleanCombinations_iff fam x).1 hx
  have h := hfam.2 A B hA hB hAB
  convert h using 1
  ext n
  simp only [Set.mem_sdiff, Set.mem_sInter, Set.mem_sUnion, Finset.mem_coe, Set.mem_inter_iff,
    Set.mem_iInter, Set.mem_compl_iff]
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨fun a ha => h1 a ha, fun b hb hn => h2 ⟨b, hb, hn⟩⟩
  · rintro ⟨h1, h2⟩
    exact ⟨fun a ha => h1 a ha, fun ⟨b, hb, hn⟩ => h2 b hb hn⟩

/-- An ideal is closed under taking subsets: a subset of a member is a member. -/
private theorem mem_of_subset_of_mem {I : Set (Set ℕ)} (hI : IsIdealOverOmega I) {u v : Set ℕ}
    (hv : v ∈ I) (huv : u ⊆ v) : u ∈ I := by
  have h := hI.2.2.2 u v (Or.inr hv)
  rwa [Set.inter_eq_left.2 huv] at h

/-- Halbeisen 18.15. For an independent family `fam` of infinite subsets of `ω`, there is an ideal
`I` on `ω` which is disjoint from the boolean combinations of `fam`, and such that every infinite
`y ⊆ ω` has a boolean combination `x` with `x ∩ y` or `x \ y` in `I`. -/
theorem exists_ideal_avoiding_boolean_combinations (fam : Set (Set ℕ))
    (hfam : IsIndependentFamily fam) :
    ∃ I : Set (Set ℕ), IsIdealOverOmega I ∧
      I ∩ booleanCombinations fam = ∅ ∧
      ∀ y ∈ infSubsets (Set.univ : Set ℕ), ∃ x ∈ booleanCombinations fam,
        x ∩ y ∈ I ∨ x \ y ∈ I := by
  classical
  -- The ideals over `ω` that avoid the boolean combinations, ordered by inclusion.
  let S : Set (Set (Set ℕ)) := {J | IsIdealOverOmega J ∧ J ∩ booleanCombinations fam = ∅}
  have hbase : ({∅} : Set (Set ℕ)) ∈ S := by
    refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
    · exact Set.mem_singleton _
    · simp
    · rintro x hx y hy
      rw [Set.mem_singleton_iff] at hx hy
      subst hx hy
      simp
    · intro x y hxy
      rcases hxy with h | h <;> rw [Set.mem_singleton_iff] at h <;> subst h <;> simp
    · refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
      obtain ⟨hx1, hx2⟩ := hx
      rw [Set.mem_singleton_iff] at hx1
      subst hx1
      exact Set.finite_empty.not_infinite (infinite_of_mem_booleanCombinations hfam hx2)
  -- Zorn's lemma: a chain of such ideals has such an upper bound, namely its union.
  have H : ∀ c ⊆ S, IsChain (· ⊆ ·) c → c.Nonempty → ∃ ub ∈ S, ∀ s ∈ c, s ⊆ ub := by
    intro c hcS hc hne
    obtain ⟨J0, hJ0⟩ := hne
    refine ⟨⋃₀ c, ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩, fun s hs => Set.subset_sUnion_of_mem hs⟩
    · exact ⟨J0, hJ0, (hcS hJ0).1.1⟩
    · rintro ⟨J, hJ, hu⟩
      exact (hcS hJ).1.2.1 hu
    · rintro x ⟨J1, h1, hx⟩ y ⟨J2, h2, hy⟩
      rcases hc.total h1 h2 with h | h
      · exact ⟨J2, h2, (hcS h2).1.2.2.1 x (h hx) y hy⟩
      · exact ⟨J1, h1, (hcS h1).1.2.2.1 x hx y (h hy)⟩
    · rintro x y (⟨J, hJ, hx⟩ | ⟨J, hJ, hy⟩)
      · exact ⟨J, hJ, (hcS hJ).1.2.2.2 x y (Or.inl hx)⟩
      · exact ⟨J, hJ, (hcS hJ).1.2.2.2 x y (Or.inr hy)⟩
    · refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
      obtain ⟨⟨J, hJ, hxJ⟩, hxbc⟩ := hx
      have h : x ∈ J ∩ booleanCombinations fam := ⟨hxJ, hxbc⟩
      rw [(hcS hJ).2] at h
      exact h
  obtain ⟨M, hM0, hMmax⟩ := zorn_subset_nonempty S H {∅} hbase
  have hMS : M ∈ S := hMmax.1
  refine ⟨M, hMS.1, hMS.2, ?_⟩
  intro y hy
  by_contra hcon0
  have hcon : ∀ x ∈ booleanCombinations fam, x ∩ y ∉ M ∧ x \ y ∉ M := fun x hx =>
    ⟨fun h => hcon0 ⟨x, hx, Or.inl h⟩, fun h => hcon0 ⟨x, hx, Or.inr h⟩⟩
  -- The set `Set.univ` is a boolean combination (with empty `A` and `B`).
  have hunivbc : (Set.univ : Set ℕ) ∈ booleanCombinations fam :=
    (mem_booleanCombinations_iff fam _).2 ⟨∅, ∅, by simp, by simp, by simp, by simp⟩
  -- The ideal generated by `M` and `y`, provided it avoids the boolean combinations.
  let J : Set (Set ℕ) := {u | ∃ v ∈ M, u ⊆ v ∪ y}
  have hMJ : M ⊆ J := fun v hv => ⟨v, hv, Set.subset_union_left⟩
  have hJS : J ∈ S := by
    refine ⟨⟨⟨∅, hMS.1.1, by simp⟩, ?_, ?_, ?_⟩, ?_⟩
    · rintro ⟨v, hv, hsub⟩
      have hdiff : (Set.univ \ y) ∈ M := by
        apply mem_of_subset_of_mem hMS.1 hv
        intro n hn
        have hn' : n ∈ v ∪ y := hsub (Set.mem_univ n)
        rcases hn' with hn' | hn'
        · exact hn'
        · exact absurd hn' hn.2
      exact (hcon Set.univ hunivbc).2 hdiff
    · rintro _ ⟨v1, h1, s1⟩ _ ⟨v2, h2, s2⟩
      refine ⟨v1 ∪ v2, hMS.1.2.2.1 v1 h1 v2 h2, ?_⟩
      intro n hn
      rcases hn with hn | hn
      · rcases s1 hn with h | h
        · exact Or.inl (Or.inl h)
        · exact Or.inr h
      · rcases s2 hn with h | h
        · exact Or.inl (Or.inr h)
        · exact Or.inr h
    · rintro x z (⟨v, hv, s⟩ | ⟨v, hv, s⟩)
      · exact ⟨v, hv, fun n hn => s (Set.inter_subset_left hn)⟩
      · exact ⟨v, hv, fun n hn => s (Set.inter_subset_right hn)⟩
    · refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
      obtain ⟨⟨v, hv, hsub⟩, hxbc⟩ := hx
      have hdiff : x \ y ∈ M := by
        apply mem_of_subset_of_mem hMS.1 hv
        intro n hn
        rcases hsub hn.1 with h | h
        · exact h
        · exact absurd h hn.2
      exact (hcon x hxbc).2 hdiff
  have hJM : J ⊆ M := hMmax.2 hJS hMJ
  have hyJ : y ∈ J := ⟨∅, hMS.1.1, by simp⟩
  have hyM : y ∈ M := hJM hyJ
  have hfinal := (hcon Set.univ hunivbc).1
  rw [Set.univ_inter] at hfinal
  exact hfinal hyM

end Halbeisen

end I18_15

section S_q_i_ccc

/-!
## Halbeisen 18.S.q_i_ccc: the forcing notion Q_I satisfies the countable chain condition

The item states that the forcing notion `Q_I`, built from an ideal `I` of subsets of ω, satisfies the
countable chain condition. The Lean statement is the glossary notion `Halbeisen.CCC` applied to the
underlying poset `Halbeisen.QIPoset I` with its forcing order. The book introduces `Q_I` with respect to
an ideal `I`, so the statement takes the glossary predicate `Halbeisen.IsIdealOverOmega I` as a
hypothesis, as the book's setting does; the claim itself does not use it.

The item's proof is a counting argument: two conditions with the same finite set of naturals are
compatible, and the finite sets of naturals form a countable family, so every antichain is countable.
The proof below follows this argument. The common extension of `⟨s, E⟩` and `⟨s, F⟩` is `⟨s, E ∪ F⟩`,
which is a condition because a union of two finite subfamilies of `I` is again a finite subfamily of
`I`; the map sending a condition to its finite set of naturals is injective on any antichain, so the
antichain is countable.

Nothing in this item is deferred; the item has a single claim.
-/

namespace Halbeisen

/-- Halbeisen 18.S.q_i_ccc. The poset underlying `Q_I`, for an ideal `I` of subsets of ω, satisfies
the countable chain condition: every forcing antichain in it is countable. -/
theorem qIPoset_ccc (I : Set (Set ℕ)) (hI : IsIdealOverOmega I) : CCC (QIPoset I) := by
  -- The ideal hypothesis is not needed for the count; it is only recorded here.
  have _hI := hI
  intro A hA
  -- The union of two finite subfamilies of `I` is a finite subfamily of `I`.
  have hfin : ∀ E F : Finset (Set ℕ), E ∈ finSets I → F ∈ finSets I → E ∪ F ∈ finSets I := by
    intro E F hE hF u hu
    rcases Finset.mem_union.1 (Finset.mem_coe.1 hu) with h | h
    · exact hE (Finset.mem_coe.2 h)
    · exact hF (Finset.mem_coe.2 h)
  -- Two conditions with the same finite set of naturals are compatible.
  have hinj : Set.InjOn (fun p : QIPoset I => p.1.1) A := by
    intro p hp q hq hpq
    by_contra hne
    have hs : p.1.1 = q.1.1 := hpq
    apply hA p hp q hq hne
    refine ⟨⟨(p.1.1, p.1.2 ∪ q.1.2), hfin _ _ p.2 q.2⟩, ?_, ?_⟩
    · refine (QIPoset.le_iff _ _).2 ⟨Finset.Subset.refl _, fun u hu => Finset.mem_union_left _ hu, ?_⟩
      intro n hn hn'
      exact (hn' hn).elim
    · refine (QIPoset.le_iff _ _).2 ⟨?_, fun u hu => Finset.mem_union_right _ hu, ?_⟩
      · intro n hn
        change n ∈ p.1.1
        rw [hs]
        exact hn
      · intro n hn hn'
        have h : n ∈ p.1.1 := hn
        rw [hs] at h
        exact (hn' h).elim
  -- Finite sets of naturals form a countable family, so the antichain is countable.
  exact Set.MapsTo.countable_of_injOn (Set.mapsTo_univ _ _) hinj Set.countable_univ

end Halbeisen

end S_q_i_ccc

section RR136

/-!
## Halbeisen, Related Result 136: Generalized quotient forcing

This file records the notions and the claim of the Related Result: complete embeddings between forcing notions,
reductions of conditions, and complete subforcings, together with the book's example that the Cohen posets
`C_κ` form a complete subforcing of `C_κ'` when `κ < κ'`. The Cohen poset `C_κ` is the glossary's
`CohenOrdPoset κ`. The book writes `C_κ ⊆ C_κ'`, so the local set `cohenSubset κ κ'` is the conditions of
`C_κ'` whose domain lies below `κ` in the ordinal coordinate, carrying the order it inherits; its forcing
notion is the local `cohenSubsetForcing κ κ'`. The remaining claims of the Related Result concern generic
extensions, quotient forcing names and two-step iterations, or iterations of forcing notions, none of which the
glossary formalizes, so they are not stated here. Nothing here is proved in this formalization.
-/

namespace Halbeisen

open Set

universe u v

-- LOCAL DEF
/-- Halbeisen, Related Result 136 (local notion). Given a map `i` from `Q` to `P` and a condition `p` of `P`,
the condition `q` of `Q` is a reduction of `p` to `Q` when every extension `q'` of `q` in `Q` has an image
under `i` that is compatible with `p` in `P`. -/
def IsReduction {Q : Type v} {P : Type u} [Preorder Q] [Preorder P] (i : Q → P) (p : P) (q : Q) : Prop :=
  ∀ q' : Q, q ≤ q' → Compatible (· ≤ ·) (i q') p

-- LOCAL DEF
/-- Halbeisen, Related Result 136 (local notion). The map `i` from the forcing notion `Q` to the forcing
notion `P` is a complete embedding when it sends the smallest condition of `Q` to that of `P`, preserves the
order, preserves incompatibility in both directions, and gives every condition of `P` a reduction to `Q`. -/
def IsCompleteEmbedding {Q : Type v} {P : Type u} [Preorder Q] [Preorder P]
    (hQ : ForcingNotion Q) (hP : ForcingNotion P) (i : Q → P) : Prop :=
  i hQ.zero = hP.zero ∧
  (∀ q q' : Q, q ≤ q' → i q ≤ i q') ∧
  (∀ q q' : Q, Incompatible (· ≤ ·) q q' ↔ Incompatible (· ≤ ·) (i q) (i q')) ∧
  ∀ p : P, ∃ q : Q, IsReduction i p q

-- LOCAL DEF
/-- Halbeisen, Related Result 136 (local notion). A subset `Q` of the forcing notion `P`, carrying its
induced order and the forcing notion `hQ` (with its own smallest condition), is a complete subforcing when the
inclusion map is a complete embedding. -/
def IsCompleteSubforcing {P : Type u} [Preorder P] (hP : ForcingNotion P) (Q : Set P)
    (hQ : ForcingNotion Q) : Prop :=
  IsCompleteEmbedding hQ hP Subtype.val

-- LOCAL DEF
/-- Halbeisen, Related Result 136 (local notion). For ordinals `κ` and `κ'`, the book's inclusion
`C_κ ⊆ C_κ'` is rendered as the set of conditions of `C_κ'` whose domain lies in `ω × κ`, i.e. the finite
partial functions with values in `2` whose ordinal coordinates are below `κ`. It carries the order of
`C_κ'`, which is the order of `Fn(ω × κ, 2)` on these conditions. -/
def cohenSubset (κ κ' : Ordinal.{u}) : Set (CohenOrdPoset κ') :=
  {p | ∀ x : ℕ × κ'.ToType, (p : FnPoset (ℕ × κ'.ToType) (Fin 2)).1 x ≠ none →
    (Ordinal.ToType.toOrd x.2).1 < κ}

-- LOCAL DEF
/-- Halbeisen, Related Result 136 (local notion). The forcing notion on `cohenSubset κ κ'`: its smallest
condition is the empty finite partial function, which lies in the subset, and every condition of the subset
extends it. -/
def cohenSubsetForcing (κ κ' : Ordinal.{u}) : ForcingNotion (cohenSubset κ κ') where
  zero := ⟨default, by rw [cohenSubset, Set.mem_ofPred_eq]; intro x hx; exact absurd rfl hx⟩
  zero_le _p := fun _ hi => absurd rfl hi

/-- Halbeisen, Related Result 136. For ordinals `κ < κ'`, the forcing notion `C_κ` is a complete subforcing
of `C_κ'`, the inclusion `C_κ ⊆ C_κ'` being rendered by `cohenSubset κ κ'`. The book gives this as a natural
example of a complete subforcing; it is stated here as a claim and not proved. -/
def RelatedResult.cohen_subset_complete_subforcing : Prop :=
  ∀ κ κ' : Ordinal.{u}, κ < κ' →
    IsCompleteSubforcing (cohenOrdForcing κ') (cohenSubset κ κ') (cohenSubsetForcing κ κ')

end Halbeisen

end RR136

section RR137

/-!
## Halbeisen, Related Result 137: the countable chain condition of the forcing notion for a countable almost disjoint family

The item builds, for a countable almost disjoint family `𝒜` of infinite subsets of `ω`, a forcing notion
`Q_𝒜` whose conditions pair a finite sequence of naturals with a finite subfamily of `𝒜`, and remarks
that this notion satisfies the countable chain condition. Only that remark is stated here. The
generic-real and mad-family claims and the iterated construction are not stated (they are
meta-level claims about generic extensions, recorded as deferred parts of the item).

The glossary's `QUPoset` is the forcing `Q_𝒰` for an ultrafilter, whose order requires the new
naturals to lie in every member of the finite subfamily. The order of `Q_𝒜` is different: the new
naturals must avoid every member of the subfamily. So `Q_𝒜` is defined here as a local notion.

The book calls the first coordinate `s` of a condition a finite sequence of naturals, but then uses
`s ⊆ s'` and `s' \ s` and speaks of the generic real as generated by the finite sets `s`. Taken
literally for sequences (sets of ordered pairs), `s' \ s` would never meet a subset of `ω`, and the
side condition of the order would be vacuous. We follow the reading of the cited source (Kunen,
Chapter II, Lemmas 2.14-2.17): `s` is a finite set of naturals, so a condition is a `Finset ℕ` with a
finite subfamily of `𝒜`. The forcing notion is given as a preorder; its smallest condition is not
stated, since the claim concerns only the chain condition.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF
/-- Halbeisen, Related Result 137. The underlying type of `Q_𝒜`: the pairs `⟨s, X⟩` with `s` a finite
set of naturals and `X` a finite subfamily of `𝒜`. -/
def QAPoset (𝒜 : Set (Set ℕ)) : Type :=
  {x : Finset ℕ × Finset (Set ℕ) // x.2 ∈ finSets 𝒜}

-- LOCAL DEF
/-- Halbeisen, Related Result 137. The relation `⟨s, X⟩ ≤ ⟨s', X'⟩` of `Q_𝒜`: `s ⊆ s'`, `X ⊆ X'`, and
no natural in `s' \ s` lies in a member of `X`. -/
def QAPoset.Rel {𝒜 : Set (Set ℕ)} (p q : QAPoset 𝒜) : Prop :=
  p.1.1 ⊆ q.1.1 ∧ p.1.2 ⊆ q.1.2 ∧ ∀ n ∈ q.1.1, n ∉ p.1.1 → ∀ u ∈ p.1.2, n ∉ u

/-- Halbeisen, Related Result 137. The order of `Q_𝒜` is the relation `QAPoset.Rel`; the relation is
reflexive and transitive, so it is a preorder. -/
instance QAPoset.instPreorder (𝒜 : Set (Set ℕ)) : Preorder (QAPoset 𝒜) where
  le := QAPoset.Rel
  le_refl p := ⟨Finset.Subset.refl _, Finset.Subset.refl _, fun n hn hn' => absurd hn hn'⟩
  le_trans p q r hpq hqr := by
    refine ⟨Finset.Subset.trans hpq.1 hqr.1, Finset.Subset.trans hpq.2.1 hqr.2.1, ?_⟩
    intro n hn hnp u hu
    by_cases hq : n ∈ q.1.1
    · exact hpq.2.2 n hq hnp u hu
    · exact hqr.2.2 n hn hq u (hpq.2.1 hu)

/-- Halbeisen, Related Result 137. The countable chain condition for `Q_𝒜`: whenever `𝒜` is a
countable almost disjoint family, every antichain of `Q_𝒜` is countable. The book says this is not
hard and refers to Kunen's Chapter II, Lemma 2.14. -/
def RelatedResult.qA_ccc : Prop :=
  ∀ 𝒜 : Set (Set ℕ), 𝒜.Countable → IsAlmostDisjointFamily 𝒜 → CCC (QAPoset 𝒜)

end Halbeisen

end RR137

section RR138

/-!
## Halbeisen, Related Result 138: the cofinality of the continuum in Easton forcing

This file records the one claim of the Related Result that is a statement of ZFC alone: the cofinality of
the continuum is greater than ω. The book uses it to explain why the value `ω_{ω+ω}` cannot be forced for
`2^ω`. The remaining claims concern forcing constructions over models of ZFC: the Easton forcing that
prescribes exponentiation on the regular cardinals, the particular instance `2^{ω_n} = ω_{ω₁+n}`, and the
non-forceability of `2^ω = ω_{ω+ω}`. The glossary has no notion of consistency or of forcing over a model,
so these are recorded as deferred parts of this item and are not stated.

The cardinal ω is `Cardinal.aleph0`, the continuum is `Cardinal.continuum`, and the cofinality of an infinite
cardinal `κ` is `κ.ord.cof`, the glossary's convention. The continuum is infinite, so the restriction of the
glossary's cofinality notion to infinite limit ordinals holds for `Cardinal.continuum.ord` without a separate
clause.

Nothing in this file is proved. The Related Result is a cited claim of the book.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 138 (cofinality of the continuum). The cofinality of `2^ω` is greater than ω.
This is the ZFC fact the book gives as the reason that `2^ω = ω_{ω+ω}` cannot be forced, since `ω_{ω+ω}`
has cofinality ω. -/
def RelatedResult.cof_continuum_gt_aleph0 : Prop :=
  Cardinal.aleph0.{0} < (Cardinal.continuum.{0}).ord.cof

end Halbeisen

end RR138
