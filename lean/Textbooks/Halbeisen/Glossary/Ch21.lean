/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import Halbeisen.Glossary.Basic
import Halbeisen.Glossary.Ch04
import Halbeisen.Glossary.Ch09
import Halbeisen.Glossary.Ch03
import Halbeisen.Glossary.Ch06
import Halbeisen.Glossary.Ch10
import Halbeisen.Glossary.Ch11
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen glossary, Chapter 21: Properties of Forcing Extensions

This file gives the glossary of the notions that Chapter 21 introduces before its results: the
domination and splitting relations on functions and sets (Chapter 9's, reused), the eventual
non-strict domination `≤*`, the Laver family
of slalom functions, the sets `H_κ` built from the transitive closure, the regular cardinal `χ = ℶ_ω⁺`
with the model `H_χ`, the beth function, separative forcing notions, and the relation `f ≤_k g`.
The beth function is Mathlib's `Cardinal.beth`; the other notions are defined here. The bridge
lemmas connect each definition to the Mathlib or Chapter 3 and Chapter 9 notion it corresponds to.

Conventions fixed by the chapter's opening paragraphs and section openings:

* `ω` is `ℕ`. A function `ω → ω` is a `ℕ → ℕ`. The book identifies such functions with reals; no
  Lean statement needs the identification, so it is a remark only.
* The finite subsets of `ω`, `fin(ω)`, are `Finset ℕ`. The values of the Laver functions lie in it.
* The forcing order is the one of Chapter 14: `p ≤ q` says that `q` is stronger than `p`.
  Incompatibility `p ⊥ q` is `Halbeisen.Incompatible (· ≤ ·) p q`, which is the Chapter 6 notion at
  the forcing order. The book assumes that all forcing notions are separative without loss of
  generality. This is the Lean predicate `IsSeparative`, and a statement uses it only as a hypothesis.
* Domination: the book's `g <* f` ("`g` is dominated by `f`") is Chapter 9's `EventuallyLT g f`, the
  strict relation holding from some point on, with the dominated function as the first argument; no
  new name is defined for it. The non-strict relation `f ≤_k g` is `LeFrom k f g`. The book's
  `f ≤* g` (for all but finitely many `n`, `f n ≤ g n`), which the chapter uses without defining it,
  is `EventuallyLE f g`, the non-strict analogue of `EventuallyLT`, bridged to `Filter.atTop`.
* `x splits y` for `x, y` infinite subsets of `ω` is Chapter 9's `Halbeisen.Splits`.
* `H_κ` is a class of pure sets, so it is a `ZFClass` (Mathlib's `Set ZFSet`), and its clauses use the
  Chapter 3 notions `vLevel` (the set `V_κ`, read at `κ.ord.toZFSet`) and `transitiveClosure` (the
  set `TC(x)`), with `ZFSet.card` for cardinality.
* The beth function is Mathlib's `Cardinal.beth` at ordinals, with `ℶ_0 = ℵ₀`, `ℶ_{α+1} = 2^{ℶ_α}`,
  and the limit clause as the supremum of the earlier beth numbers, which is the union in the book.
* `ω` as an ordinal is `Ordinal.omega0`. `H_κ`, `χ` and `H_χ` are set-level objects and are
  universe-polymorphic: `χ : Cardinal.{u}` and `H_χ : ZFClass.{u}` (write `chi.{u}`, `hChi.{u}` when the
  universe is not determined by the context).
* The book's limit clause of the beth function is for non-zero limit ordinals (at `0` the first clause
  applies), which is Mathlib's `Order.IsSuccLimit`.
* The regular cardinal `χ` is the one of the book, `χ = ℶ_ω⁺`. The book's informal "large enough"
  requirement on `χ` is not formalised; see the dropped conditions for `chi`.
* The book's `H_κ` is defined for infinite regular `κ` only. The Lean definition is for every
  cardinal; the regularity is restored by a hypothesis, see the dropped conditions for `hKappa`.
* Dropped conditions (recorded in the chapter's dropped list): `hKappa` (the regularity of `κ`), `chi`
  (the "large enough" requirement), and `Splits` (the explicit infiniteness of `x` and `y`, which the
  other clauses imply).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-! ### Domination and splitting -/

/-- Halbeisen 21.D.dominated (reuse of Chapter 9). The book's `g <* f` ("`g` is dominated by `f`") is
Chapter 9's `EventuallyLT g f`, with the dominated function first: there is `n` with `g k < f k` for
every `k ≥ n`. No new name is defined; this lemma writes out the book's clauses. variant. -/
theorem eventuallyLT_iff_dominated (g f : ℕ → ℕ) :
    EventuallyLT g f ↔ ∃ n : ℕ, ∀ k : ℕ, n ≤ k → g k < f k :=
  Iff.rfl

/-- Halbeisen 21.D.splits (reuse of Chapter 9). The set `x` splits `y` when both `y ∩ x` and `y \ x` are
infinite; this is Chapter 9's `Halbeisen.Splits`, reused unchanged. new. -/
theorem splits_iff_book (x y : Set ℕ) :
    Splits x y ↔ x.Infinite ∧ y.Infinite ∧ (y ∩ x).Infinite ∧ (y \ x).Infinite := by
  unfold Splits
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨Set.Infinite.mono Set.inter_subset_right h1, Set.Infinite.mono Set.inter_subset_left h1,
      h1, h2⟩
  · rintro ⟨-, -, h1, h2⟩
    exact ⟨h1, h2⟩

/-! ### The Laver family of slalom functions -/

/-- Halbeisen 21.D.laver_family. The Laver family `𝓕` is the set of functions `S : ω → fin(ω)` with
`|S n| ≤ 2^n` for every `n`; the values of `S` are the finite subsets `Finset ℕ` of `ω`. new. -/
def laverFamily : Set (ℕ → Finset ℕ) :=
  {S | ∀ n : ℕ, (S n).card ≤ 2 ^ n}

/-- Halbeisen 21.D.laver_family (membership). A function `S` lies in the Laver family exactly when its
value at each `n` has at most `2^n` elements. new. -/
theorem mem_laverFamily_iff (S : ℕ → Finset ℕ) :
    S ∈ laverFamily ↔ ∀ n : ℕ, (S n).card ≤ 2 ^ n :=
  Iff.rfl

/-! ### The sets `H_κ` and the regular cardinal `χ` -/

/-- Halbeisen 21.D.h_kappa. For a cardinal `κ`, `H_κ` is the class of sets `x` that lie in `V_κ`
(the set `vLevel` of the ordinal `κ`) and whose transitive closure has cardinality less than `κ`.
The book defines it for infinite regular `κ` only; see the dropped conditions. new. -/
def hKappa (κ : Cardinal.{u}) : ZFClass.{u} :=
  {x | x ∈ vLevel κ.ord.toZFSet ∧ ZFSet.card (transitiveClosure x) < κ}

/-- Halbeisen 21.D.h_kappa (membership). A set `x` lies in `H_κ` exactly when `x ∈ V_κ` and
`|TC(x)| < κ`. new. -/
theorem mem_hKappa_iff (κ : Cardinal.{u}) (x : ZFSet.{u}) :
    x ∈ hKappa κ ↔ x ∈ vLevel κ.ord.toZFSet ∧ ZFSet.card (transitiveClosure x) < κ :=
  Iff.rfl

/-- Halbeisen 21.S.h_kappa_basic (basic API, the book's remark that `H_κ` is transitive). Every member
of a member of `H_κ` is in `H_κ`. new. -/
theorem hKappa_transitive (κ : Cardinal.{u}) {x : ZFSet.{u}} (hx : x ∈ hKappa κ) :
    ∀ y ∈ x, y ∈ hKappa κ := by
  intro y hy
  rw [mem_hKappa_iff] at hx ⊢
  obtain ⟨hxV, hxc⟩ := hx
  rw [vLevel_toZFSet] at hxV ⊢
  refine ⟨ZFSet.isTransitive_vonNeumann _ x hxV hy, ?_⟩
  have hyTC : y ⊆ transitiveClosure x :=
    isTransitive_transitiveClosure x y (subset_transitiveClosure x hy)
  have hle : transitiveClosure y ⊆ transitiveClosure x :=
    transitiveClosure_subset hyTC (isTransitive_transitiveClosure x)
  exact lt_of_le_of_lt (ZFSet.card_mono hle) hxc

/-- Halbeisen 21.D.chi. The cardinal `χ` is the successor `ℶ_ω⁺` of the beth number `ℶ_ω`. The book's
informal requirement that `χ` be large enough is not part of this definition. new. -/
noncomputable def chi : Cardinal.{u} :=
  Order.succ (Cardinal.beth Ordinal.omega0)

/-- Halbeisen 21.D.chi (basic API). The cardinal `χ` is regular, being the successor of an infinite
cardinal. new. -/
theorem chi_isRegular : Cardinal.IsRegular chi.{u} :=
  Cardinal.isRegular_succ (Cardinal.aleph0_le_beth _)

/-- Halbeisen 21.D.chi. The structure `H_χ = (H_χ, ∈)` of the book is the class `H_κ` at `κ = χ`. new. -/
noncomputable def hChi : ZFClass.{u} :=
  hKappa chi.{u}

/-! ### The beth function -/

/-- Halbeisen 21.D.beth_function (restatement of Mathlib's `Cardinal.beth`, first clause). `ℶ_0 = ℵ₀`.
mathlib. -/
theorem beth_zero_eq : Cardinal.beth 0 = Cardinal.aleph0 :=
  Cardinal.beth_zero

/-- Halbeisen 21.D.beth_function (restatement of Mathlib's `Cardinal.beth`, successor clause).
`ℶ_{α+1} = 2^{ℶ_α}`. mathlib. -/
theorem beth_succ_eq (o : Ordinal.{u}) :
    Cardinal.beth (o + 1) = 2 ^ Cardinal.beth o :=
  Cardinal.beth_add_one o

/-- Halbeisen 21.D.beth_function (restatement of Mathlib's `Cardinal.beth`, limit clause). At a limit
ordinal `α`, `ℶ_α` is the supremum of the earlier beth numbers, which is the union in the book.
mathlib. -/
theorem beth_limit_eq {o : Ordinal.{u}} (ho : Order.IsSuccLimit o) :
    Cardinal.beth o = ⨆ a : Set.Iio o, Cardinal.beth a :=
  Cardinal.beth_limit ho

/-! ### Separative forcing notions -/

/-- Halbeisen 21.D.separative. A forcing poset `P` is separative when for all `p, q` with `p ≰ q` there is
`r` that is incompatible with `p` and lies above `q`. The book assumes this of every forcing notion
without loss of generality; a Lean statement uses it only as a hypothesis where needed. new. -/
def IsSeparative (P : Type u) [Preorder P] : Prop :=
  ∀ p q : P, ¬ p ≤ q → ∃ r : P, Halbeisen.Incompatible (· ≤ ·) r p ∧ q ≤ r

/-- Halbeisen 21.D.separative (sanity check). A poset with at most one element is separative, the
hypothesis `p ≰ q` never being met. new. -/
theorem isSeparative_of_subsingleton (P : Type u) [Preorder P] [Subsingleton P] : IsSeparative P :=
  fun p q h => absurd (Subsingleton.elim p q ▸ le_refl p) h

/-! ### The relation `f ≤_k g` -/

/-- Halbeisen 21.D.dominates_from_k. For `k : ℕ` and functions `f g : ω → ω`, `f ≤_k g` means that
`f n ≤ g n` for every `n ≥ k`. new. -/
def LeFrom (k : ℕ) (f g : ℕ → ℕ) : Prop :=
  ∀ n : ℕ, k ≤ n → f n ≤ g n

/-- Halbeisen 21.D.dominates_from_k (basic API, the book's remark that `f ≤_0 g` is the pointwise
inequality). new. -/
theorem leFrom_zero_iff (f g : ℕ → ℕ) : LeFrom 0 f g ↔ ∀ n : ℕ, f n ≤ g n :=
  ⟨fun h n => h n (Nat.zero_le n), fun h n _ => h n⟩

/-- Halbeisen 21.S.dominance_k_facts (the relation `≤*`, used by the chapter without a definition). For
`f g : ω → ω`, `f ≤* g` means that `f n ≤ g n` for all but finitely many `n`: there is `n₀` with
`f n ≤ g n` for every `n ≥ n₀`. The non-strict analogue of Chapter 9's `EventuallyLT`. new. -/
def EventuallyLE (f g : ℕ → ℕ) : Prop :=
  ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n → f n ≤ g n

/-- Halbeisen 21.S.dominance_k_facts (bridge to Mathlib). `f ≤* g` exactly when `f n ≤ g n` holds
eventually along `Filter.atTop`. variant. -/
theorem eventuallyLE_iff_eventually (f g : ℕ → ℕ) :
    EventuallyLE f g ↔ ∀ᶠ n in Filter.atTop, f n ≤ g n := by
  unfold EventuallyLE
  exact Filter.eventually_atTop.symm

/-- Halbeisen 21.S.dominance_k_facts (bridge to the book's wording). `f ≤* g` exactly when only finitely
many `n` have `f n > g n`. variant. -/
theorem eventuallyLE_iff_finite (f g : ℕ → ℕ) :
    EventuallyLE f g ↔ {n | ¬ f n ≤ g n}.Finite := by
  rw [eventuallyLE_iff_eventually, ← Nat.cofinite_eq_atTop, Filter.eventually_cofinite]

/-- Halbeisen 21.D.dominates_from_k (basic API, the book's remark that `f ≤* g` holds exactly when
`f ≤_k g` for some `k`). new. -/
theorem eventuallyLE_iff_exists_leFrom (f g : ℕ → ℕ) :
    EventuallyLE f g ↔ ∃ k : ℕ, LeFrom k f g :=
  Iff.rfl

/-- Halbeisen 21.D.dominates_from_k (basic API). The eventual non-strict domination `∃ k, f ≤_k g`,
spelled along `Filter.atTop`. new. -/
theorem exists_leFrom_iff_eventually_le (f g : ℕ → ℕ) :
    (∃ k : ℕ, LeFrom k f g) ↔ ∀ᶠ n in Filter.atTop, f n ≤ g n :=
  eventuallyLE_iff_eventually f g

end Halbeisen
