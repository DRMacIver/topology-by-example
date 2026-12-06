/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import Halbeisen.Glossary.Basic
import Halbeisen.Glossary.Ch04
import Halbeisen.Glossary.Ch09
import Halbeisen.Glossary.Ch10
import Halbeisen.Glossary.Ch11
import Halbeisen.Glossary.Ch03
import Halbeisen.Glossary.Ch06
import Halbeisen.Glossary.Ch14
import Halbeisen.Glossary.Ch15
import Halbeisen.Glossary.Ch21

/-!
# Halbeisen glossary, Chapter 26: Mathias Forcing

This file gives the glossary of the notions that Chapter 26 defines: Mathias conditions and the
Mathias poset `M_E` of a Ramsey family `E`, its stem, the forcing `𝕄 = 𝕄_{[ω]^ω}`, the basic sets
`[s, x]^ω` of the Ellentuck topology (Chapter 10's `basicOpen`, reused), the union `Ō` of such sets
over an open set `O`, the good and bad conditions with respect to `O`, and the ugly and completely
ugly conditions. The bridge lemmas connect the order of the poset with the Chapter 14 order
convention, and show that the two clauses of the book's definitions of ugly and completely ugly
produce Mathias conditions, when the family is free.

Conventions fixed by the chapter's opening paragraphs and section openings:

* `ω` is `ℕ`. A finite set `s ∈ fin(ω)` is a `Finset ℕ`; a set of naturals `x` (a member of
  `P(ω)` or `[ω]^ω`) is a `Set ℕ`. The number `a⁺ = a + 1` is the set `Set.Iio (a + 1)`, so
  `x \ a⁺` is `x \ Set.Iio (a + 1)`.
* A Ramsey family `E` is a `Set (Set ℕ)`. The chapter fixes an arbitrary Ramsey family; the
  definitions take an arbitrary `E`, and `IsRamseyFamily E` (Chapter 11) is a hypothesis wherever
  the book relies on the Ramsey property. A free family (`IsFreeFamily E`, Chapter 11) consists of
  infinite sets, so `max(s) < min(x)` for a condition is read through the members of `x`.
* A Mathias condition is a pair `(s, x)` of a finite set `s` and a set `x` with `x ∈ E` and
  `max(s) < min(x)`. The book does not fix `max(∅)`; the clause is read as "every element of `s`
  is below every element of `x`", which is vacuous for `s = ∅`. This is the reading under which
  the trivial condition `(∅, ω)` is a condition. (The Chapter 11 function `bar`, which equals `⋃s`
  and is `0` on `∅`, is not used here.)
* The order is the forcing order of Chapters 14 and 15: `p ≤ q` says that `q` is stronger than
  `p`. On pairs, `(s, x) ≤ (t, y)` iff `s ⊆ t`, `y ⊆ x` and `t \ s ⊆ x`. The order is a preorder
  (in fact a partial order) on the Mathias conditions; Mathlib's `≤` is used unchanged.
* The poset `M_E` is the type synonym `Halbeisen.MathiasPoset E`, a subtype of pairs, so that the
  order is an instance on this type and not on `Finset ℕ × Set ℕ`. Its universe is `Type`.
* An open set of conditions is an upper set (`IsUpperSet`). The book's "open set `O`" is a
  hypothesis that the definitions of `Ō`, good and bad do not build in (see the dropped list).
* `[s, x]^ω` is Chapter 10's `Halbeisen.basicOpen s x`, the set of infinite `z` with
  `s ⊆ z ⊆ s ∪ x`; it is reused, not redefined. Its side conditions are not built in.
* "Good" and "bad" are relative to a set `O` of conditions. They are stated for pairs of a finite
  set and a set, with the same clauses as for conditions; the bridge `mathiasGood_iff_exists_le`
  gives the book's form for a condition.
* Ugly and completely ugly are relative to the same `O`, and use "bad" for pairs `(s ∪ F, x \ a⁺)`
  that the book takes to be conditions. Lemmas `mathiasCond_insert_sdiff_Iio` and
  `mathiasCond_union_sdiff_Iio` show that this is automatic for a free family. Like good and bad,
  they are stated for pairs and are meant for conditions only (both hold vacuously when `x = ∅`).
* Over a free family the reservoir of a condition is infinite, so `(s, x)` is an admissible pair of
  Chapter 10 (`MathiasPoset.isBasicPair`). Sanity lemmas: `[ω]^ω` is a free family
  (`isFreeFamily_infSubsets_univ`) and `(∅, ω)` is a condition of `𝕄` (`mathiasCond_empty_univ`).
* `𝕄_{[ω]^ω}` is `Halbeisen.MathiasForcing`, the poset built on `infSubsets univ` (Chapter 3).

Dropped conditions (recorded in `ch26.dropped.json`): the definitions of the Mathias poset,
of `Ō`, of good and bad, and of ugly and completely ugly take an arbitrary family `E` and an
arbitrary set `O` of conditions; the book's standing hypotheses that `E` is a Ramsey family and
that `O` is open are restored where the book uses them. The definition of `[s, x]^ω` (Chapter 10)
is stated for all finite `s` and sets `x`; the book uses it for conditions only.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 26.D.mathias_forcing (the admissible pairs). For a family `E` of sets of naturals, a
finite set `s` and a set `x` form a Mathias condition when `x` belongs to `E` and every element of `s`
is below every element of `x` (the book's `max(s) < min(x)`, read as a vacuous clause when `s = ∅`).
new; reading choice: the book does not fix `max ∅`, and this reading is the one under which `(∅, ω)` is a
condition. -/
def MathiasCond (E : Set (Set ℕ)) (s : Finset ℕ) (x : Set ℕ) : Prop :=
  x ∈ E ∧ ∀ a ∈ s, ∀ b ∈ x, a < b

/-- Halbeisen 26.D.mathias_forcing (the poset). The Mathias poset `M_E` of conditions `(s, x)` for a
family `E`, as a type synonym of the subtype of pairs satisfying `MathiasCond`. new. -/
def MathiasPoset (E : Set (Set ℕ)) : Type :=
  {p : Finset ℕ × Set ℕ // MathiasCond E p.1 p.2}

/-- Halbeisen 26.D.mathias_forcing (the order on pairs). For pairs `(s, x)` and `(t, y)`, `(s, x) ≤ (t, y)`
when `s ⊆ t`, `y ⊆ x` and `t \ s ⊆ x`. new; the book's order, with the larger condition the stronger. -/
def MathiasLE (p q : Finset ℕ × Set ℕ) : Prop :=
  p.1 ⊆ q.1 ∧ q.2 ⊆ p.2 ∧ ((q.1 \ p.1 : Finset ℕ) : Set ℕ) ⊆ p.2

/-- Halbeisen 26.D.mathias_forcing (order, reflexivity). The order on pairs is reflexive. new. -/
theorem mathiasLE_refl (p : Finset ℕ × Set ℕ) : MathiasLE p p :=
  ⟨subset_rfl, subset_rfl, by simp⟩

/-- Halbeisen 26.D.mathias_forcing (order, transitivity). The order on pairs is transitive. new. -/
theorem mathiasLE_trans {p q r : Finset ℕ × Set ℕ} (hpq : MathiasLE p q) (hqr : MathiasLE q r) :
    MathiasLE p r := by
  obtain ⟨h1, h2, h3⟩ := hpq
  obtain ⟨k1, k2, k3⟩ := hqr
  refine ⟨h1.trans k1, k2.trans h2, ?_⟩
  intro n hn
  rw [Finset.mem_coe, Finset.mem_sdiff] at hn
  obtain ⟨hnr, hnp⟩ := hn
  by_cases hnq : n ∈ q.1
  · exact h3 (Finset.mem_coe.2 (Finset.mem_sdiff.2 ⟨hnq, hnp⟩))
  · exact h2 (k3 (Finset.mem_coe.2 (Finset.mem_sdiff.2 ⟨hnr, hnq⟩)))

/-- Halbeisen 26.D.mathias_forcing (the preorder). The Mathias poset `M_E` carries the book's order
`(s, x) ≤ (t, y)` (the larger condition is the stronger). new. -/
instance MathiasPoset.instPreorder (E : Set (Set ℕ)) : Preorder (MathiasPoset E) where
  le p q := MathiasLE p.1 q.1
  le_refl p := mathiasLE_refl p.1
  le_trans _ _ _ hpq hqr := mathiasLE_trans hpq hqr

/-- Halbeisen 26.D.mathias_forcing (constructor). The Mathias condition `(s, x)` as a point of `M_E`, given
the proof that it is a condition. new. -/
def MathiasPoset.mk {E : Set (Set ℕ)} (s : Finset ℕ) (x : Set ℕ) (h : MathiasCond E s x) :
    MathiasPoset E :=
  (⟨(s, x), h⟩ : {p : Finset ℕ × Set ℕ // MathiasCond E p.1 p.2})

/-- Halbeisen 26.D.stem. The stem of a Mathias condition `(s, x)` is the finite set `s`. new. -/
def MathiasPoset.stem {E : Set (Set ℕ)} (p : MathiasPoset E) : Finset ℕ :=
  p.1.1

/-- Halbeisen 26.D.mathias_forcing (the second coordinate). The set `x` of a Mathias condition `(s, x)`;
the book does not name it, and this name is used only in Lean. new. -/
def MathiasPoset.reservoir {E : Set (Set ℕ)} (p : MathiasPoset E) : Set ℕ :=
  p.1.2

/-- Halbeisen 26.D.mathias_forcing (basic API). A condition `p` is in the poset exactly when its stem and
reservoir satisfy `MathiasCond`. new. -/
theorem MathiasPoset.mathiasCond_stem_reservoir {E : Set (Set ℕ)} (p : MathiasPoset E) :
    MathiasCond E p.stem p.reservoir :=
  p.2

/-- Halbeisen 26.D.mathias_forcing (bridge to the pairs). For conditions `p`, `q`, the order of the poset is
the order on pairs of stems and reservoirs. variant: the order `MathiasLE` on pairs. -/
theorem MathiasPoset.le_iff {E : Set (Set ℕ)} (p q : MathiasPoset E) :
    p ≤ q ↔ p.stem ⊆ q.stem ∧ q.reservoir ⊆ p.reservoir ∧
      ((q.stem \ p.stem : Finset ℕ) : Set ℕ) ⊆ p.reservoir :=
  Iff.rfl

/-- Halbeisen 26.D.mathias_forcing (the forcing 𝕄). The Mathias forcing `𝕄 = 𝕄_{[ω]^ω}`, the poset of
Mathias conditions for the family of all countably infinite subsets of `ω`. new. -/
abbrev MathiasForcing : Type :=
  MathiasPoset (infSubsets (univ : Set ℕ))

/-- Halbeisen 26.D.ellentuck_basic_set (the basic set). For a Mathias condition `(s, x)`, the set
`[s, x]^ω` of infinite `z` with `s ⊆ z ⊆ s ∪ x`. Reused from Chapter 10 (`Halbeisen.basicOpen`), with no
new declaration: the Chapter 10 definition states exactly the book's set, for every finite `s` and every
set `x`. The reuse is by the stem and reservoir: `basicOpen p.stem p.reservoir`. -/
theorem MathiasPoset.mem_basicOpen_iff {E : Set (Set ℕ)} (p : MathiasPoset E) (z : Set ℕ) :
    z ∈ basicOpen p.stem p.reservoir ↔
      z ∈ infSubsets (univ : Set ℕ) ∧ (p.stem : Set ℕ) ⊆ z ∧ z ⊆ (p.stem : Set ℕ) ∪ p.reservoir :=
  Iff.rfl

/-- Halbeisen 26.D.o_bar. For a set `O` of Mathias conditions, `Ō` is the union of the sets
`[s, x]^ω` over the conditions `(s, x) ∈ O`. new; the book's `O` is open, which is a standing
hypothesis not built in here (see the dropped conditions). -/
def MathiasPoset.bigUnion {E : Set (Set ℕ)} (O : Set (MathiasPoset E)) : Set (Set ℕ) :=
  ⋃ p ∈ O, basicOpen p.stem p.reservoir

/-- Halbeisen 26.D.good_bad (pair form). The pair `(s, x)` is good with respect to `O` when there is a
Mathias condition `(s, y)` with `y ⊆ x` (that is, `(s, y) ≥ (s, x)`) such that `[s, y]^ω ⊆ Ō`. new; the
book's condition is a Mathias condition, and this form applies to any pair. -/
def MathiasGood (E : Set (Set ℕ)) (O : Set (MathiasPoset E)) (s : Finset ℕ) (x : Set ℕ) : Prop :=
  ∃ y : Set ℕ, MathiasCond E s y ∧ y ⊆ x ∧ basicOpen s y ⊆ MathiasPoset.bigUnion O

/-- Halbeisen 26.D.good_bad (bad). The pair `(s, x)` is bad with respect to `O` when it is not good. new. -/
def MathiasBad (E : Set (Set ℕ)) (O : Set (MathiasPoset E)) (s : Finset ℕ) (x : Set ℕ) : Prop :=
  ¬ MathiasGood E O s x

/-- Halbeisen 26.D.good_bad (bridge to the poset). A Mathias condition `p` is good with respect to `O` exactly
when some condition `q ≥ p` with the same stem has `[stem, reservoir of q]^ω ⊆ Ō`. new: the book's
form in the poset `M_E`, bridged to `MathiasGood`. -/
theorem mathiasGood_iff_exists_le {E : Set (Set ℕ)} (O : Set (MathiasPoset E)) (p : MathiasPoset E) :
    MathiasGood E O p.stem p.reservoir ↔
      ∃ q : MathiasPoset E, p ≤ q ∧ q.stem = p.stem ∧
        basicOpen q.stem q.reservoir ⊆ MathiasPoset.bigUnion O := by
  constructor
  · rintro ⟨y, hy, hyx, hsub⟩
    refine ⟨MathiasPoset.mk p.stem y hy, ?_, rfl, hsub⟩
    rw [MathiasPoset.le_iff]
    refine ⟨subset_rfl, hyx, ?_⟩
    intro n hn
    rw [Finset.mem_coe, Finset.mem_sdiff] at hn
    exact absurd hn.1 hn.2
  · rintro ⟨q, hpq, hqs, hsub⟩
    rw [MathiasPoset.le_iff] at hpq
    have hc : MathiasCond E p.stem q.reservoir := by
      rw [← hqs]
      exact q.2
    rw [hqs] at hsub
    exact ⟨q.reservoir, hc, hpq.2.1, hsub⟩

/-- Halbeisen 26.D.ugly (the ugly pairs). The pair `(s, x)` is ugly with respect to `O` when `(s ∪ {a}, x \ a⁺)`
is bad for every `a ∈ x`. new; the book's `a⁺` is `Set.Iio (a + 1)`. -/
def MathiasUgly (E : Set (Set ℕ)) (O : Set (MathiasPoset E)) (s : Finset ℕ) (x : Set ℕ) : Prop :=
  ∀ a ∈ x, MathiasBad E O (insert a s) (x \ Set.Iio (a + 1))

/-- Halbeisen 26.D.completely_ugly (the completely ugly pairs). The pair `(s, x)` is completely ugly with
respect to `O` when `(s ∪ F, x \ a⁺)` is bad for every finite `F ⊆ x` with largest element `a`. new; the
book's `{a_0, …, a_n}` with `a_0 < … < a_n` is a finite set `F` with `a ∈ F` and `b ≤ a` for `b ∈ F`. -/
def MathiasCompletelyUgly (E : Set (Set ℕ)) (O : Set (MathiasPoset E)) (s : Finset ℕ) (x : Set ℕ) :
    Prop :=
  ∀ (F : Finset ℕ) (a : ℕ), (F : Set ℕ) ⊆ x → a ∈ F → (∀ b ∈ F, b ≤ a) →
    MathiasBad E O (s ∪ F) (x \ Set.Iio (a + 1))

/-- Halbeisen 26.D.ugly (support lemma). In a free family, removing a finite initial segment keeps a member:
`x \ n` lies in `E` when `x` does. new; the book's `E` is a Ramsey family, and Ramsey families are free. -/
theorem isFreeFamily_sdiff_Iio {E : Set (Set ℕ)} (hE : IsFreeFamily E) {x : Set ℕ} (hx : x ∈ E)
    (n : ℕ) : x \ Set.Iio n ∈ E := by
  obtain ⟨F, hF, rfl⟩ := hE
  have hx' : xᶜ ∉ F := hx
  have hF' := (isFreeFilter_iff F).1 hF
  show (x \ Set.Iio n)ᶜ ∉ F
  intro h
  have hc : (Set.Iio n)ᶜ ∈ F := hF'.2 _ (by rw [compl_compl]; exact Set.finite_Iio n)
  apply hx'
  refine F.mem_of_superset (F.inter_mem h hc) ?_
  intro y hy
  show y ∉ x
  exact fun hyx => hy.1 ⟨hyx, hy.2⟩

/-- Halbeisen 26.D.ugly (support lemma). If `(s, x)` is a Mathias condition over a free family and `a ∈ x`,
then `(s ∪ {a}, x \ a⁺)` is a Mathias condition, so the pairs in the definition of ugly are conditions
and the word "bad" applies to them. new. -/
theorem mathiasCond_insert_sdiff_Iio {E : Set (Set ℕ)} (hE : IsFreeFamily E) {s : Finset ℕ} {x : Set ℕ}
    (hx : MathiasCond E s x) (a : ℕ) (ha : a ∈ x) :
    MathiasCond E (insert a s) (x \ Set.Iio (a + 1)) := by
  refine ⟨isFreeFamily_sdiff_Iio hE hx.1 (a + 1), ?_⟩
  intro c hc b hb
  rw [Finset.mem_insert] at hc
  rcases hc with rfl | hc
  · have h2 : ¬ b < c + 1 := hb.2
    omega
  · exact hx.2 c hc b hb.1

/-- Halbeisen 26.D.completely_ugly (support lemma). If `(s, x)` is a Mathias condition over a free family, `F` is
a finite subset of `x` and `a` is its largest element, then `(s ∪ F, x \ a⁺)` is a Mathias condition, so the
pairs in the definition of completely ugly are conditions (the lemma does not need `F ⊆ x`). new. -/
theorem mathiasCond_union_sdiff_Iio {E : Set (Set ℕ)} (hE : IsFreeFamily E) {s : Finset ℕ} {x : Set ℕ}
    (hx : MathiasCond E s x) (F : Finset ℕ) (a : ℕ) (hF : ∀ b ∈ F, b ≤ a) :
    MathiasCond E (s ∪ F) (x \ Set.Iio (a + 1)) := by
  refine ⟨isFreeFamily_sdiff_Iio hE hx.1 (a + 1), ?_⟩
  intro c hc b hb
  rw [Finset.mem_union] at hc
  have h2 : ¬ b < a + 1 := hb.2
  rcases hc with hc | hc
  · exact hx.2 c hc b hb.1
  · have := hF c hc
    omega

/-- Halbeisen 26.D.mathias_forcing (basic API). Every member of a free family is infinite. new. -/
theorem IsFreeFamily.infinite_of_mem {E : Set (Set ℕ)} (hE : IsFreeFamily E) {x : Set ℕ} (hx : x ∈ E) :
    x.Infinite := by
  obtain ⟨F, hF, rfl⟩ := hE
  intro hfin
  apply (show xᶜ ∉ F from hx)
  exact ((isFreeFilter_iff F).1 hF).2 _ (by rw [compl_compl]; exact hfin)

/-- Halbeisen 26.D.ellentuck_basic_set (agreement with Chapter 10). Over a free family (in particular a Ramsey
family), the stem and reservoir of a Mathias condition form an admissible pair of Chapter 10, so
`[s, x]^ω` is a member of the basic family of the Ellentuck topology. new. -/
theorem MathiasPoset.isBasicPair {E : Set (Set ℕ)} (hE : IsFreeFamily E) (p : MathiasPoset E) :
    IsBasicPair p.stem p.reservoir :=
  ⟨(mem_infSubsets_nat _ _).2 ⟨subset_univ _, hE.infinite_of_mem p.2.1⟩, p.2.2⟩

/-- Halbeisen 26.D.mathias_forcing (sanity check for `𝕄`). The family `[ω]^ω` used for `𝕄` is a free family:
it is the family of positive sets of the Fréchet (cofinite) filter. new. -/
theorem isFreeFamily_infSubsets_univ : IsFreeFamily (infSubsets (univ : Set ℕ)) := by
  refine ⟨Filter.cofinite, ?_, ?_⟩
  · rw [isFreeFilter_iff]
    refine ⟨fun x hx => ?_, fun s hs => Filter.mem_cofinite.2 hs⟩
    exact (Filter.mem_cofinite.1 hx).infinite_compl.mono (by rw [compl_compl])
  · ext x
    rw [mem_infSubsets_nat]
    show x ⊆ univ ∧ x.Infinite ↔ xᶜ ∉ Filter.cofinite
    rw [Filter.mem_cofinite, compl_compl]
    exact ⟨fun h => h.2, fun h => ⟨subset_univ _, h⟩⟩

/-- Halbeisen 26.D.mathias_forcing (sanity check). The trivial condition `(∅, ω)` is a condition of `𝕄`, so
the poset `𝕄` is nonempty. new. -/
theorem mathiasCond_empty_univ : MathiasCond (infSubsets (univ : Set ℕ)) ∅ univ :=
  ⟨(mem_infSubsets_nat _ _).2 ⟨subset_rfl, infinite_univ⟩, by simp⟩

/-- Halbeisen 26.D.mathias_forcing (sanity check). For any family `E` with a member `x`, the pair `(∅, x)` is
a condition, so `M_E` is nonempty whenever `E` is (for instance for every Ramsey family). new. -/
theorem MathiasPoset.nonempty {E : Set (Set ℕ)} {x : Set ℕ} (hx : x ∈ E) : Nonempty (MathiasPoset E) :=
  ⟨MathiasPoset.mk ∅ x ⟨hx, by simp⟩⟩

end Halbeisen
