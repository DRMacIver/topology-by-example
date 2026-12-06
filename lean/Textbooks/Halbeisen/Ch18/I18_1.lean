/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch18

/-!
# Halbeisen 18.1: the four Cohen posets are equivalent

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

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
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
