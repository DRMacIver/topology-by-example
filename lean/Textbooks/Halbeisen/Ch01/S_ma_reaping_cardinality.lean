/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch01

/-!
# Halbeisen 1.S.ma_reaping_cardinality: reaping families under CH and under Martin's Axiom

This unnumbered item of Chapter 1 records two consequences of the set-theoretic hypotheses, stated in the text just
after the argument that a reaping family is never countable. Under the Continuum Hypothesis, and under the
hypothesis MA, every reaping family of subsets of `ω` has cardinality `𝔠`. The reaping families are the chapter's
monochromatic notion `IsMonochromaticReapingFamily` (not the splitting notion of Chapter 9), and `CH` and `MA` are
the glossary propositions. Both statements are about an arbitrary family of subsets of `ω`, so no extra condition
is added.

The Continuum Hypothesis case combines the uncountability of reaping families with the bound `𝔠` on the number of
subsets of `ω`. The book obtains the second case from a theorem of Chapter 14; here it is instead proved directly
from MA for the countable poset of finite partial two-colourings of `ω`. If a family of fewer than `𝔠` sets were
reaping, the density of the splitting conditions for its members and of the domain conditions for the points of
`ω` would give a generic filter, and the colouring it determines would leave no member monochromatic.

Deferred parts: none. No hypothesis is added beyond those of the book, and no reading choice is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Auxiliary sequence: `seqOf g` is built from a choice function `g` by alternately choosing points. -/
private def seqOf (g : ℕ → ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | i + 1 => g i (g i (seqOf g i))

private lemma seqOf_succ (g : ℕ → ℕ → ℕ) (i : ℕ) :
    seqOf g (i + 1) = g i (g i (seqOf g i)) := rfl

/-- Any countable family of infinite subsets of `ω` admits a two-colouring that is non-constant on each member. -/
private lemma exists_colouring_splitting (A : ℕ → Set ℕ) (hA : ∀ i, (A i).Infinite) :
    ∃ c : ℕ → Fin 2, ∀ i, ∃ a ∈ A i, ∃ b ∈ A i, c a = 0 ∧ c b = 1 := by
  classical
  have key : ∀ i b, ∃ x, x ∈ A i ∧ b < x := fun i b => by
    obtain ⟨x, hx, hb⟩ := (hA i).exists_gt b
    exact ⟨x, hx, hb⟩
  choose g hgA hgb using key
  have hlt : ∀ i, seqOf g i < seqOf g (i + 1) := by
    intro i
    have h1 := hgb i (seqOf g i)
    have h2 := hgb i (g i (seqOf g i))
    rw [seqOf_succ]
    omega
  have hmono : StrictMono (seqOf g) := strictMono_nat_of_lt_succ hlt
  have hn : ∀ i, seqOf g i < g i (seqOf g i) ∧ g i (seqOf g i) < seqOf g (i + 1) := by
    intro i
    refine ⟨hgb i _, ?_⟩
    rw [seqOf_succ]
    exact hgb i _
  have hnot : ∀ i, ¬ ∃ j, seqOf g (j + 1) = g i (seqOf g i) := by
    rintro i ⟨j, hj⟩
    rcases Nat.lt_or_ge j i with h | h
    · have hm := hmono.monotone (show j + 1 ≤ i by omega)
      have h4 := (hn i).1
      omega
    · have hm := hmono.monotone (show i + 1 ≤ j + 1 by omega)
      have h3 := (hn i).2
      omega
  refine ⟨fun x => if ∃ j, seqOf g (j + 1) = x then 1 else 0, fun i => ?_⟩
  refine ⟨g i (seqOf g i), hgA i _, g i (g i (seqOf g i)), hgA i _, ?_, ?_⟩
  · dsimp only
    simp [hnot i]
  · dsimp only
    have hpos : ∃ j, seqOf g (j + 1) = g i (g i (seqOf g i)) := ⟨i, rfl⟩
    simp [hpos]

/-- Under the hypothesis that `IsMonochromaticReapingFamily R`, the family is not countable: any countable family
of infinite sets is split by some two-colouring, so it cannot be reaping. -/
private lemma not_countable_of_reaping {R : Set (Set ℕ)} (hR : IsMonochromaticReapingFamily R) :
    ¬ R.Countable := by
  intro hc
  have hne : R.Nonempty := by
    obtain ⟨y, hy, -⟩ := hR.2 (fun _ => 0)
    exact ⟨y, hy⟩
  obtain ⟨f, hf⟩ := hc.exists_eq_range hne
  have hmem : ∀ i, f i ∈ R := fun i => by
    rw [hf]
    exact mem_range_self i
  obtain ⟨c, hc'⟩ := exists_colouring_splitting f (fun i => hR.1 _ (hmem i))
  obtain ⟨y, hy, i, hmono⟩ := hR.2 c
  rw [hf] at hy
  obtain ⟨j, rfl⟩ := hy
  obtain ⟨a, ha, b, hb, h0, h1⟩ := hc' j
  have e0 := hmono a ha
  have e1 := hmono b hb
  rw [h0] at e0
  rw [h1] at e1
  exact absurd (e0.trans e1.symm) (by decide)

/-- A family of subsets of `ω` has cardinality at most `𝔠`. -/
private lemma card_le_continuum (R : Set (Set ℕ)) : Cardinal.mk R ≤ Cardinal.continuum.{0} := by
  rw [← Cardinal.mk_set_nat]
  exact (Cardinal.mk_le_mk_of_subset (subset_univ R)).trans_eq Cardinal.mk_univ

/-- Halbeisen 1.S.ma_reaping_cardinality. Under the Continuum Hypothesis, every reaping family of subsets of `ω`
has cardinality `𝔠`. -/
theorem reaping_family_cardinality_of_ch (hCH : CH) (R : Set (Set ℕ))
    (hR : IsMonochromaticReapingFamily R) :
    Cardinal.mk R = Cardinal.continuum.{0} := by
  have hgt : Cardinal.aleph0 < Cardinal.mk R :=
    not_le.mp (fun h => not_countable_of_reaping hR (Cardinal.le_aleph0_iff_set_countable.mp h))
  have hle : Cardinal.aleph 1 ≤ Cardinal.mk R := by
    have := Order.succ_le_of_lt hgt
    rwa [Cardinal.succ_aleph0] at this
  have hCH' : Cardinal.aleph.{0} 1 = Cardinal.continuum.{0} := hCH
  have hub : Cardinal.mk R ≤ Cardinal.continuum.{0} := card_le_continuum R
  refine le_antisymm hub ?_
  rw [← hCH']
  exact hle

/-- The finite partial functions from `ω` to `2` form a countable type. -/
private lemma fn_countable : Countable (FnPoset ℕ (Fin 2)) := by
  let Φ : (Σ N : ℕ, Fin N → Option (Fin 2)) → FnPoset ℕ (Fin 2) := fun x =>
    ⟨fun i => if h : i < x.1 then x.2 ⟨i, h⟩ else none, by
      refine (Set.finite_Iio x.1).subset ?_
      intro i hi
      by_contra hlt
      have hlt' : ¬ i < x.1 := fun h => hlt (Set.mem_Iio.mpr h)
      simp [hlt'] at hi⟩
  have hsurj : Function.Surjective Φ := by
    intro p
    obtain ⟨N, hN⟩ := p.2.bddAbove
    refine ⟨⟨N + 1, fun k => p.1 k⟩, Subtype.ext (funext fun i => ?_)⟩
    show (if h : i < N + 1 then p.1 i else none) = p.1 i
    by_cases h : i < N + 1
    · simp [h]
    · have hnone : p.1 i = none := by
        by_contra hne
        have := hN (show i ∈ {j | (p.1 j).isSome} from Option.isSome_iff_ne_none.mpr hne)
        omega
      simp [h, hnone]
  exact hsurj.countable

/-- The forcing order on finite partial functions satisfies the countable chain condition, since the poset is
countable. -/
private lemma fn_ccc : CCC (FnPoset ℕ (Fin 2)) := by
  have : Countable (FnPoset ℕ (Fin 2)) := fn_countable
  exact fun A _ => A.to_countable

/-- One new point can be added to a finite partial function, with a prescribed value. -/
private lemma ext_one (p : FnPoset ℕ (Fin 2)) (a : ℕ) (ha : p.1 a = none) :
    ∃ q : FnPoset ℕ (Fin 2), p ≤ q ∧ q.1 a = some 0 := by
  refine ⟨⟨Function.update p.1 a (some 0), ?_⟩, ?_, ?_⟩
  · refine (p.2.union (Set.finite_singleton a)).subset ?_
    intro i hi
    by_cases hia : i = a
    · subst hia
      simp
    · left
      change (Function.update p.1 a (some 0) i).isSome = true at hi
      rw [Function.update_of_ne hia] at hi
      exact hi
  · show ∀ i, p.1 i ≠ none → Function.update p.1 a (some 0) i = p.1 i
    intro i hi
    have hia : i ≠ a := by
      rintro rfl
      exact hi ha
    rw [Function.update_of_ne hia]
  · show Function.update p.1 a (some 0) a = some 0
    simp

/-- Two new points, distinct from each other, can be added to a finite partial function with values `0` and `1`. -/
private lemma ext_two (p : FnPoset ℕ (Fin 2)) (a b : ℕ) (hab : a ≠ b) (ha : p.1 a = none) (hb : p.1 b = none) :
    ∃ q : FnPoset ℕ (Fin 2), p ≤ q ∧ q.1 a = some 0 ∧ q.1 b = some 1 := by
  refine ⟨⟨Function.update (Function.update p.1 a (some 0)) b (some 1), ?_⟩, ?_, ?_, ?_⟩
  · refine (p.2.union ((Set.finite_singleton b).insert a)).subset ?_
    intro i hi
    by_cases hib : i = b
    · subst hib
      simp
    · by_cases hia : i = a
      · subst hia
        simp
      · left
        change (Function.update (Function.update p.1 a (some 0)) b (some 1) i).isSome = true at hi
        rw [Function.update_of_ne hib, Function.update_of_ne hia] at hi
        exact hi
  · show ∀ i, p.1 i ≠ none → Function.update (Function.update p.1 a (some 0)) b (some 1) i = p.1 i
    intro i hi
    have hia : i ≠ a := by
      rintro rfl
      exact hi ha
    have hib : i ≠ b := by
      rintro rfl
      exact hi hb
    rw [Function.update_of_ne hib, Function.update_of_ne hia]
  · show Function.update (Function.update p.1 a (some 0)) b (some 1) a = some 0
    simp [hab]
  · show Function.update (Function.update p.1 a (some 0)) b (some 1) b = some 1
    simp

/-- The set of finite partial functions taking the value `0` at some point of `A` and the value `1` at another
point of `A`. -/
private def dA (A : Set ℕ) : Set (FnPoset ℕ (Fin 2)) :=
  {p | ∃ a ∈ A, ∃ b ∈ A, p.1 a = some 0 ∧ p.1 b = some 1}

/-- The set of finite partial functions defined at a given point of `ω`. -/
private def dN (n : ℕ) : Set (FnPoset ℕ (Fin 2)) :=
  {p | p.1 n ≠ none}

private lemma dA_upper (A : Set ℕ) : IsUpperSet (dA A) := by
  rintro p q hpq ⟨a, ha, b, hb, h0, h1⟩
  have hpq' : ∀ i, p.1 i ≠ none → q.1 i = p.1 i := hpq
  exact ⟨a, ha, b, hb, (hpq' a (by rw [h0]; simp)).trans h0, (hpq' b (by rw [h1]; simp)).trans h1⟩

private lemma dA_cofinal (A : Set ℕ) (hA : A.Infinite) : IsCofinal (dA A) := by
  intro p
  obtain ⟨N, hN⟩ := p.2.bddAbove
  obtain ⟨a, haA, hNa⟩ := hA.exists_gt N
  obtain ⟨b, hbA, hab⟩ := hA.exists_gt a
  have ha : p.1 a = none := by
    by_contra h
    have := hN (show a ∈ {i | (p.1 i).isSome} from Option.isSome_iff_ne_none.mpr h)
    omega
  have hb : p.1 b = none := by
    by_contra h
    have := hN (show b ∈ {i | (p.1 i).isSome} from Option.isSome_iff_ne_none.mpr h)
    omega
  obtain ⟨q, hpq, h0, h1⟩ := ext_two p a b hab.ne ha hb
  exact ⟨q, ⟨a, haA, b, hbA, h0, h1⟩, hpq⟩

private lemma dN_upper (n : ℕ) : IsUpperSet (dN n) := by
  rintro p q hpq hp
  have hpq' : ∀ i, p.1 i ≠ none → q.1 i = p.1 i := hpq
  show q.1 n ≠ none
  rw [hpq' n hp]
  exact hp

private lemma dN_cofinal (n : ℕ) : IsCofinal (dN n) := by
  intro p
  by_cases h : p.1 n = none
  · obtain ⟨q, hpq, hq⟩ := ext_one p n h
    exact ⟨q, (show q.1 n ≠ none by rw [hq]; exact Option.some_ne_none 0), hpq⟩
  · exact ⟨p, h, le_rfl⟩

/-- Under MA, a reaping family of subsets of `ω` has cardinality at least `𝔠`. If it had fewer members, the
family of the sets `dA A` for `A ∈ R` and `dN n` for `n ∈ ω` would consist of fewer than `𝔠` dense open sets, and a
generic filter would give a two-colouring of `ω` that splits every member of `R`. -/
private lemma continuum_le_card_of_ma (hMA : MA) {R : Set (Set ℕ)} (hR : IsMonochromaticReapingFamily R) :
    Cardinal.continuum.{0} ≤ Cardinal.mk R := by
  by_contra hlt
  replace hlt := not_le.mp hlt
  let Fam : R ⊕ ℕ → Set (FnPoset ℕ (Fin 2)) := Sum.elim (fun A : R => dA A.1) dN
  have hup : ∀ x, IsUpperSet (Fam x) ∧ IsCofinal (Fam x) := by
    rintro (A | n)
    · exact ⟨dA_upper A.1, dA_cofinal A.1 (hR.1 A.1 A.2)⟩
    · exact ⟨dN_upper n, dN_cofinal n⟩
  have hcard : Cardinal.mk (Set.range Fam) < Cardinal.continuum.{0} := by
    calc Cardinal.mk (Set.range Fam) ≤ Cardinal.mk (R ⊕ ℕ) := Cardinal.mk_range_le
      _ = Cardinal.mk R + Cardinal.aleph0 := by simp [Cardinal.mk_sum]
      _ < Cardinal.continuum.{0} :=
        Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum hlt Cardinal.aleph0_lt_continuum
  obtain ⟨G, hGp, hmeet⟩ := hMA (FnPoset ℕ (Fin 2)) fn_ccc (Set.range Fam)
    (by rintro d ⟨x, rfl⟩; exact hup x) hcard
  obtain ⟨-, hdir, -⟩ := hGp
  have hmeetA : ∀ A ∈ R, ∃ p ∈ G, ∃ a ∈ A, ∃ b ∈ A, p.1 a = some 0 ∧ p.1 b = some 1 := by
    intro A hA
    obtain ⟨p, hpG, hpA⟩ := hmeet (Fam (Sum.inl ⟨A, hA⟩)) (mem_range_self _)
    obtain ⟨a, ha, b, hb, h0, h1⟩ := hpA
    exact ⟨p, hpG, a, ha, b, hb, h0, h1⟩
  have hpoint : ∀ n, ∃ p ∈ G, p.1 n ≠ none := fun n => by
    obtain ⟨p, hpG, hpn⟩ := hmeet (Fam (Sum.inr n)) (mem_range_self _)
    exact ⟨p, hpG, hpn⟩
  choose s hsG hsn using hpoint
  have hcons : ∀ n t, t ∈ G → t.1 n ≠ none → t.1 n = (s n).1 n := by
    intro n t htG htn
    obtain ⟨r, -, htr, hsr⟩ := hdir t htG (s n) (hsG n)
    have htr' : ∀ i, t.1 i ≠ none → r.1 i = t.1 i := htr
    have hsr' : ∀ i, (s n).1 i ≠ none → r.1 i = (s n).1 i := hsr
    exact (htr' n htn).symm.trans (hsr' n (hsn n))
  let c : ℕ → Fin 2 := fun n => ((s n).1 n).getD 0
  have hc : ∀ A ∈ R, ∃ a ∈ A, ∃ b ∈ A, c a = 0 ∧ c b = 1 := by
    intro A hA
    obtain ⟨p, hpG, a, ha, b, hb, h0, h1⟩ := hmeetA A hA
    refine ⟨a, ha, b, hb, ?_, ?_⟩
    · have h' : (s a).1 a = some 0 := ((hcons a p hpG (by rw [h0]; simp)).symm).trans h0
      show ((s a).1 a).getD 0 = 0
      rw [h']
      rfl
    · have h' : (s b).1 b = some 1 := ((hcons b p hpG (by rw [h1]; simp)).symm).trans h1
      show ((s b).1 b).getD 0 = 1
      rw [h']
      rfl
  obtain ⟨y, hy, i, hm⟩ := hR.2 c
  obtain ⟨a, ha, b, hb, h0, h1⟩ := hc y hy
  rw [hm a ha] at h0
  rw [hm b hb] at h1
  exact absurd (h0.symm.trans h1) (by decide)

/-- Halbeisen 1.S.ma_reaping_cardinality. Under Martin's Axiom, every reaping family of subsets of `ω` has
cardinality `𝔠`. -/
theorem reaping_family_cardinality_of_ma (hMA : MA) (R : Set (Set ℕ))
    (hR : IsMonochromaticReapingFamily R) :
    Cardinal.mk R = Cardinal.continuum.{0} :=
  le_antisymm (card_le_continuum R) (continuum_le_card_of_ma hMA hR)

end Halbeisen
