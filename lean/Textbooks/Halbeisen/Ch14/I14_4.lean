/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.4: the continuum version of Martin's Axiom fails

The item states that the statement MA(𝔠), Martin's Axiom for families of exactly the size of the
continuum, is false. In the glossary this is the negation of `Halbeisen.MAκ` at `Cardinal.continuum`,
where `MAκ κ` asks for generic filters on every nonempty ccc poset in `Type` and every family of at
most `κ` open dense sets. The statement is a single negated claim with no extra hypotheses.

The poset is the space of finite partial functions from `ℕ` to `Bool` (the book's `Fn(ω, 2)`). Its
family of dense sets has one member for each function `g : ℕ → Bool`, the sets of conditions that
disagree with `g` at some point of their domain, together with one member for each `n : ℕ`, the
conditions defined at `n`. There are `𝔠` such members. A generic filter would give a function
`f : ℕ → Bool` (the union of the filter), and the member belonging to `f` then forces `f` to differ
from itself at some point, which is impossible.

The chain condition is not taken from Corollary 14.3 (the book's route through the Δ-system lemma):
the poset is countable, so every antichain in it is countable. Countability is proved directly below.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Helper: membership in the domain of a finite partial function. -/
private theorem fn_mem_dom_iff (p : FnPoset ℕ Bool) (n : ℕ) : n ∈ p.dom ↔ p.1 n ≠ none := by
  simp [FnPoset.dom, Option.isSome_iff_ne_none]

/-- Helper: the graph of a finite partial function from `ℕ` to `Bool`, as a set of pairs, is
finite. -/
private theorem fn_graph_finite (p : FnPoset ℕ Bool) :
    {x : ℕ × Bool | p.1 x.1 = some x.2}.Finite := by
  refine (p.2.prod (Set.finite_univ (α := Bool))).subset ?_
  rintro ⟨i, b⟩ hx
  have hi : p.1 i ≠ none := by
    intro h
    have h1 : p.1 i = some b := hx
    rw [h] at h1
    simp at h1
  exact ⟨(fn_mem_dom_iff p i).2 hi, Set.mem_univ _⟩

/-- Helper: the poset of finite partial functions from `ℕ` to `Bool` is countable,
since a partial function is determined by its (finite) graph. -/
private theorem fn_countable : Countable (FnPoset ℕ Bool) := by
  let f : FnPoset ℕ Bool → Finset (ℕ × Bool) := fun p => (fn_graph_finite p).toFinset
  refine Function.Injective.countable (f := f) ?_
  intro p q h
  have hg : {x : ℕ × Bool | p.1 x.1 = some x.2} = {x : ℕ × Bool | q.1 x.1 = some x.2} := by
    have := congrArg (fun s : Finset (ℕ × Bool) => (s : Set (ℕ × Bool))) h
    simpa [f] using this
  have key : ∀ i b, p.1 i = some b ↔ q.1 i = some b := fun i b => by
    have := Set.ext_iff.1 hg (i, b)
    simpa using this
  apply Subtype.ext
  funext i
  cases hp : p.1 i with
  | none =>
    cases hq : q.1 i with
    | none => rfl
    | some c =>
      have h2 : p.1 i = some c := (key i c).2 hq
      rw [hp] at h2
      exact absurd h2 (by simp)
  | some b => exact ((key i b).1 hp).symm

/-- Helper: the poset of finite partial functions from `ℕ` to `Bool` satisfies the
countable chain condition, since it is countable. -/
private theorem fn_ccc : CCC (FnPoset ℕ Bool) := by
  have := fn_countable
  intro A _
  exact Set.to_countable A

/-- Helper: a finite partial function has some undefined point, since its domain is
finite and `ℕ` is infinite. -/
private theorem fn_exists_none (p : FnPoset ℕ Bool) : ∃ n, p.1 n = none := by
  obtain ⟨n, hn⟩ := p.2.infinite_compl.nonempty
  refine ⟨n, ?_⟩
  simpa [FnPoset.dom] using hn

/-- Helper: a finite partial function can be extended to take any prescribed value
at any undefined point. -/
private theorem fn_extend (p : FnPoset ℕ Bool) (n : ℕ) (hn : p.1 n = none) (b : Bool) :
    ∃ q : FnPoset ℕ Bool, p ≤ q ∧ q.1 n = some b := by
  refine ⟨⟨Function.update p.1 n (some b), ?_⟩, ?_, by simp⟩
  · refine (p.2.insert n).subset ?_
    intro i hi
    by_cases h : i = n
    · subst h
      exact Set.mem_insert _ _
    · right
      have hi' : (p.1 i).isSome = true := by
        simpa [Function.update_of_ne h] using hi
      exact hi'
  · intro i hi
    have hin : i ≠ n := by
      rintro rfl
      exact hi hn
    simp [Function.update_of_ne hin]

/-- Helper: the dense set of conditions disagreeing with `g` at some point of their
domain. -/
private def fnDg (g : ℕ → Bool) : Set (FnPoset ℕ Bool) :=
  {p | ∃ n ∈ p.dom, p.1 n = some (!g n)}

/-- Helper: the dense set of conditions defined at `n`. -/
private def fnDn (n : ℕ) : Set (FnPoset ℕ Bool) :=
  {p | n ∈ p.dom}

/-- Helper: the family of dense sets, indexed by functions `g : ℕ → Bool` and by
natural numbers `n`. -/
private def fnFamily : ((ℕ → Bool) ⊕ ℕ) → Set (FnPoset ℕ Bool) :=
  Sum.elim fnDg fnDn

/-- Helper: each member of `fnDg g` is an upper set. -/
private theorem fnDg_isUpperSet (g : ℕ → Bool) : IsUpperSet (fnDg g) := by
  rintro p q hpq ⟨n, hn, hpn⟩
  have hne : p.1 n ≠ none := by
    rw [hpn]
    exact Option.some_ne_none _
  have hq : q.1 n = p.1 n := hpq n hne
  exact ⟨n, (fn_mem_dom_iff q n).2 (by rw [hq]; exact hne), by rw [hq, hpn]⟩

/-- Helper: each member of `fnDn n` is an upper set. -/
private theorem fnDn_isUpperSet (n : ℕ) : IsUpperSet (fnDn n) := by
  intro p q hpq hp
  have hne : p.1 n ≠ none := (fn_mem_dom_iff p n).1 hp
  have hq : q.1 n = p.1 n := hpq n hne
  exact (fn_mem_dom_iff q n).2 (by rw [hq]; exact hne)

/-- Helper: each `fnDg g` is dense. -/
private theorem fnDg_isCofinal (g : ℕ → Bool) : IsCofinal (fnDg g) := by
  intro p
  obtain ⟨n, hn⟩ := fn_exists_none p
  obtain ⟨q, hpq, hq⟩ := fn_extend p n hn (!g n)
  exact ⟨q, ⟨n, (fn_mem_dom_iff q n).2 (by rw [hq]; exact Option.some_ne_none _), hq⟩, hpq⟩

/-- Helper: each `fnDn n` is dense. -/
private theorem fnDn_isCofinal (n : ℕ) : IsCofinal (fnDn n) := by
  intro p
  by_cases hp : p.1 n = none
  · obtain ⟨q, hpq, hq⟩ := fn_extend p n hp false
    exact ⟨q, (fn_mem_dom_iff q n).2 (by rw [hq]; exact Option.some_ne_none _), hpq⟩
  · exact ⟨p, (fn_mem_dom_iff p n).2 hp, le_rfl⟩

/-- Helper: every member of the family is open and dense. -/
private theorem fnFamily_open_dense :
    ∀ d ∈ Set.range fnFamily, IsUpperSet d ∧ IsCofinal d := by
  rintro _ ⟨s, rfl⟩
  cases s with
  | inl g => exact ⟨fnDg_isUpperSet g, fnDg_isCofinal g⟩
  | inr n => exact ⟨fnDn_isUpperSet n, fnDn_isCofinal n⟩

/-- Helper: the family has at most `𝔠` members. -/
private theorem fnFamily_card_le : Cardinal.mk (Set.range fnFamily) ≤ Cardinal.continuum.{0} := by
  refine Cardinal.mk_range_le.trans ?_
  simp [Cardinal.mk_sum, Cardinal.two_power_aleph0, Cardinal.continuum_add_aleph0]

/-- Helper: a nonempty value of an option is the value `some` of its `getD` default. -/
private theorem option_eq_some_getD {x : Option Bool} (hx : x ≠ none) :
    x = some (x.getD false) := by
  cases x with
  | none => exact absurd rfl hx
  | some b => rfl

/-- Helper: there is no generic filter for the family. Given a filter `G` meeting
every member of the family, the union of `G` is a function `f : ℕ → Bool`, and `G` meets `fnDg f`,
which would force `f` to differ from itself. -/
private theorem fn_no_generic (G : Set (FnPoset ℕ Bool))
    (hG : IsGenericFilter (Set.range fnFamily) G) : False := by
  obtain ⟨⟨_, hdir, _⟩, hmeet⟩ := hG
  have hcons : ∀ p ∈ G, ∀ q ∈ G, ∀ n, p.1 n ≠ none → q.1 n ≠ none → p.1 n = q.1 n := by
    intro p hp q hq n hpn hqn
    obtain ⟨r, _, hpr, hqr⟩ := hdir p hp q hq
    exact (hpr n hpn).symm.trans (hqr n hqn)
  have hex : ∀ n, ∃ p, p ∈ G ∧ p.1 n ≠ none := by
    intro n
    obtain ⟨p, hpG, hpn⟩ := hmeet (fnDn n) ⟨Sum.inr n, rfl⟩
    exact ⟨p, hpG, (fn_mem_dom_iff p n).1 hpn⟩
  choose W hWG hWn using hex
  obtain ⟨f, hval⟩ : ∃ f : ℕ → Bool, ∀ p ∈ G, ∀ n, p.1 n ≠ none → p.1 n = some (f n) :=
    ⟨fun n => ((W n).1 n).getD false, fun p hp n hpn => by
      rw [hcons p hp (W n) (hWG n) n hpn (hWn n)]
      exact option_eq_some_getD (hWn n)⟩
  obtain ⟨p, hpG, hpf⟩ := hmeet (fnDg f) ⟨Sum.inl f, rfl⟩
  obtain ⟨n, _, hpn⟩ := hpf
  have hne : p.1 n ≠ none := by
    rw [hpn]
    exact Option.some_ne_none _
  have h2 := hval p hpG n hne
  rw [hpn] at h2
  have h3 := Option.some.inj h2
  generalize f n = b at h3
  cases b <;> simp at h3

/-- Halbeisen 14.4. The statement MA(𝔠) fails: there is a ccc poset and a family of at most 𝔠
open dense subsets of it with no generic filter. -/
theorem not_maKappa_continuum : ¬ MAκ Cardinal.continuum.{0} := by
  intro h
  obtain ⟨G, hG⟩ := h (FnPoset ℕ Bool) fn_ccc (Set.range fnFamily) fnFamily_open_dense
    fnFamily_card_le
  exact fn_no_generic G hG

end Halbeisen
