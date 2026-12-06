/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch24

/-!
# `Halbeisen.Ch24`

This module consolidates 3 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch24.S_sim_cardinality`: Halbeisen 24.S.sim_cardinality: cardinality of the neighbourhoods p ∼ t
* `Halbeisen.Ch24.S_sigma_differ_at_one_place`: Halbeisen 24.S.sigma_differ_at_one_place: parity sets of functions that differ at one place
* `Halbeisen.Ch24.RR170`: Halbeisen, Related Result 170: n-Silver forcing

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section S_sim_cardinality

/-!
## Halbeisen 24.S.sim_cardinality: cardinality of the neighbourhoods p ∼ t

The item is a one-line remark: for a condition `p` of the Silver-like poset and a finite set `t` inside the
domain of `p`, the set of conditions `p ∼ t` (the conditions with the same domain as `p` that agree with `p`
off `t`) has cardinality `2 ^ |t|`. In Lean the set is `simNbhd p t` and its cardinality is `Cardinal.mk`.
The glossary definition `simNbhd` does not carry the book's requirement `t ⊆ dom p`, so that requirement is
restored as the hypothesis `ht`, as the dropped-conditions entry for `simNbhd` asks. The remark is stated
for the Silver-like poset of an arbitrary family of subsets of `ω`; the book's standing assumption that the
family is a P-family is not needed for the count and is not added. The item has no deferred parts.
-/

namespace Halbeisen

/-- For a condition `p`, a finite set `t` inside its domain, and a choice `g` of values on `t`, the partial
map that takes the values `g` on `t` and agrees with `p` everywhere else. -/
private def fillNbhd {E : Set (Set ℕ)} (p : SilverLike E) (t : Finset ℕ) (g : {n // n ∈ t} → Fin 2) :
    ℕ → Option (Fin 2) :=
  fun n => if h : n ∈ t then some (g ⟨n, h⟩) else p.1 n

private lemma optDom_fillNbhd {E : Set (Set ℕ)} (p : SilverLike E) (t : Finset ℕ)
    (ht : (t : Set ℕ) ⊆ optDom p.1) (g : {n // n ∈ t} → Fin 2) :
    optDom (fillNbhd p t g) = optDom p.1 := by
  ext n
  by_cases h : n ∈ t
  · have hn : n ∈ optDom p.1 := ht (Finset.mem_coe.mpr h)
    simp only [optDom, Set.mem_ofPred_eq] at hn ⊢
    simp [fillNbhd, h, hn]
  · simp only [optDom, Set.mem_ofPred_eq]
    simp [fillNbhd, h]

private lemma fillNbhd_mem {E : Set (Set ℕ)} (p : SilverLike E) (t : Finset ℕ)
    (ht : (t : Set ℕ) ⊆ optDom p.1) (g : {n // n ∈ t} → Fin 2) :
    fillNbhd p t g ∈ silverSet E := by
  rw [mem_silverSet_iff, optDom_fillNbhd p t ht g]
  exact mem_silverSet_iff.mp p.2

private def fillNbhdCond {E : Set (Set ℕ)} (p : SilverLike E) (t : Finset ℕ)
    (ht : (t : Set ℕ) ⊆ optDom p.1) (g : {n // n ∈ t} → Fin 2) : SilverLike E :=
  ⟨fillNbhd p t g, fillNbhd_mem p t ht g⟩

private lemma fillNbhdCond_mem {E : Set (Set ℕ)} (p : SilverLike E) (t : Finset ℕ)
    (ht : (t : Set ℕ) ⊆ optDom p.1) (g : {n // n ∈ t} → Fin 2) :
    fillNbhdCond p t ht g ∈ simNbhd p t := by
  rw [mem_simNbhd_iff]
  refine ⟨optDom_fillNbhd p t ht g, fun n hn => ?_⟩
  have hnt : n ∉ t := fun h => hn.2 (Finset.mem_coe.mpr h)
  show fillNbhd p t g n = p.1 n
  simp [fillNbhd, hnt]

/-- Halbeisen 24.S.sim_cardinality. For a condition `p` of the Silver-like poset and a finite set `t`
contained in the domain of `p`, the set of conditions `p ∼ t` has exactly `2 ^ |t|` elements. -/
theorem simNbhd_card {E : Set (Set ℕ)} (p : SilverLike E) (t : Finset ℕ)
    (ht : (t : Set ℕ) ⊆ optDom p.1) :
    Cardinal.mk (simNbhd p t) = (2 : Cardinal.{0}) ^ t.card := by
  let f : ({n // n ∈ t} → Fin 2) → simNbhd p t :=
    fun g => ⟨fillNbhdCond p t ht g, fillNbhdCond_mem p t ht g⟩
  have hf : Function.Bijective f := by
    constructor
    · intro g g' hgg
      funext x
      have h1 : fillNbhd p t g x.1 = fillNbhd p t g' x.1 :=
        congrArg (fun q : simNbhd p t => q.1.1 x.1) hgg
      have hx : x.1 ∈ t := x.2
      simpa [fillNbhd, hx] using h1
    · rintro ⟨q, hq⟩
      obtain ⟨h1, h2⟩ := (mem_simNbhd_iff p q t).mp hq
      refine ⟨fun x => (q.1 x.1).getD 0, ?_⟩
      apply Subtype.ext
      apply Subtype.ext
      funext n
      show fillNbhd p t (fun x : {m // m ∈ t} => (q.1 x.1).getD 0) n = q.1 n
      by_cases hn : n ∈ t
      · have hsome : (q.1 n).isSome := by
          have hmem : n ∈ optDom q.1 := by
            rw [h1]
            exact ht (Finset.mem_coe.mpr hn)
          exact hmem
        obtain ⟨v, hv⟩ := Option.isSome_iff_exists.mp hsome
        simp [fillNbhd, hn, hv]
      · simp only [fillNbhd, hn, dite_false]
        by_cases hd : n ∈ optDom p.1
        · exact (h2 n ⟨hd, fun h => hn (Finset.mem_coe.mp h)⟩).symm
        · have hp : p.1 n = none := by simpa [optDom] using hd
          have hnq : n ∉ optDom q.1 := by
            rw [h1]
            exact hd
          have hq' : q.1 n = none := by simpa [optDom] using hnq
          rw [hp, hq']
  refine (Cardinal.mk_congr (Equiv.ofBijective f hf).symm).trans ?_
  simp [Cardinal.mk_fintype]

end Halbeisen

end S_sim_cardinality

section S_sigma_differ_at_one_place

/-!
## Halbeisen 24.S.sigma_differ_at_one_place: parity sets of functions that differ at one place

This item observes that two functions from `ω` to `{0, 1}` which disagree at exactly one place `k₀` have
parity sets (the glossary's `sigmaSet`, the set of `n` for which the sum of the first `n + 1` values is odd)
whose intersection is finite and contained in `k₀`. The number `k₀` is read as the set `Set.Iio k₀` of
smaller naturals. The condition "differ at just one place" is rendered as: the two functions take different
values at `k₀` and agree at every other point. The two claims, finiteness and the stronger inclusion, are
stated as two theorems; the finiteness theorem is the weaker consequence of the inclusion.

No hypothesis is added, no degenerate case is excluded, and no reading of the book's words was needed.
Nothing in this item is deferred or left unformalized.
-/

namespace Halbeisen

open Set

/-- Halbeisen 24.S.sigma_differ_at_one_place. If two functions from `ω` to `{0, 1}` disagree at the single
place `k₀` and agree elsewhere, then the intersection of their parity sets lies inside `k₀`, the set of
naturals below `k₀`. -/
theorem sigmaSet_inter_subset_Iio_of_differ_at_one_place
    (f f' : ℕ → Fin 2) (k0 : ℕ) (hdiff : f k0 ≠ f' k0) (hagree : ∀ n, n ≠ k0 → f n = f' n) :
    sigmaSet f ∩ sigmaSet f' ⊆ Set.Iio k0 := by
  intro n hn
  by_contra hlt
  simp only [Set.mem_Iio, not_lt] at hlt
  have hmem : k0 ∈ Finset.range (n + 1) := Finset.mem_range.mpr (by omega)
  have herase : ∑ j ∈ (Finset.range (n + 1)).erase k0, ((f j : Fin 2) : ℕ)
      = ∑ j ∈ (Finset.range (n + 1)).erase k0, ((f' j : Fin 2) : ℕ) :=
    Finset.sum_congr rfl (fun j hj => by rw [hagree j (Finset.ne_of_mem_erase hj)])
  have hne : ((f k0 : Fin 2) : ℕ) ≠ ((f' k0 : Fin 2) : ℕ) := fun h => hdiff (Fin.ext h)
  have hb1 := (f k0).isLt
  have hb2 := (f' k0).isLt
  have h1 : (∑ j ∈ Finset.range (n + 1), ((f j : Fin 2) : ℕ)) % 2 = 1 := hn.1
  have h2 : (∑ j ∈ Finset.range (n + 1), ((f' j : Fin 2) : ℕ)) % 2 = 1 := hn.2
  rw [← Finset.add_sum_erase _ _ hmem, herase] at h1
  rw [← Finset.add_sum_erase _ _ hmem] at h2
  omega

/-- Halbeisen 24.S.sigma_differ_at_one_place. Under the same hypotheses, the intersection of the parity sets
of two functions that differ at exactly one place is a finite set. -/
theorem sigmaSet_inter_finite_of_differ_at_one_place
    (f f' : ℕ → Fin 2) (k0 : ℕ) (hdiff : f k0 ≠ f' k0) (hagree : ∀ n, n ≠ k0 → f n = f' n) :
    (sigmaSet f ∩ sigmaSet f').Finite :=
  (Set.finite_Iio k0).subset (sigmaSet_inter_subset_Iio_of_differ_at_one_place f f' k0 hdiff hagree)

end Halbeisen

end S_sigma_differ_at_one_place

section RR170

/-!
## Halbeisen, Related Result 170: n-Silver forcing

This file records the claims of the Related Result that defines the `n`-Silver forcing for `n ≥ 2`
and remarks that the case `n = 2` is Silver forcing. A condition of the `n`-Silver poset is a partial
map from `ω` to `n` whose undefined points form an infinite set; the conditions are ordered by
extension. The glossary has no notion for this family, so it is the local definition `NSilver`, built
from the glossary's `optDom` (the set of points where a partial map is defined) and carrying the order
of extension. The definition makes sense for every number `n`; the Related Result only uses `n = 2`.
The book's remark that the two posets are the same is rendered as an order isomorphism that leaves
every partial map unchanged: the two Lean types are distinct subtypes of the same type of partial maps,
so the remark says that they have the same elements and the same order.

The remaining two sentences of the Related Result are not stated: the notion of a generic real is
defined through a generic filter over a model, and the claim about countable support iterations is a
statement about iterated forcing that the glossary does not yet cover. Nothing here is proved in this
formalization.
-/

namespace Halbeisen

-- LOCAL DEF
/-- Halbeisen, Related Result 170 (local notion). The set of points where a partial map from `ω` to
`Fin n` is defined. The glossary's `optDom` is only for maps to `Fin 2`, so this is its version for every
`n`. -/
def optDomFin {n : ℕ} (p : ℕ → Option (Fin n)) : Set ℕ :=
  {k | (p k).isSome}

-- LOCAL DEF
/-- Halbeisen, Related Result 170 (local notion). The type of the `n`-Silver conditions: partial maps
from `ω` to `n` (values in `Fin n`) whose set of undefined points is infinite. -/
def NSilver (n : ℕ) : Type :=
  {p : ℕ → Option (Fin n) // Set.Infinite (optDomFin p)ᶜ}

/-- Halbeisen, Related Result 170 (local notion). The order on the `n`-Silver conditions: `p ≤ q` when
`q` extends `p`, that is, every value that `p` takes is also taken by `q`. This is the order of the
Related Result, under which a stronger condition is the larger one. -/
instance NSilver.instPartialOrder (n : ℕ) : PartialOrder (NSilver n) where
  le p q := ∀ (k : ℕ) (i : Fin n), p.1 k = some i → q.1 k = some i
  le_refl _ := fun _ _ h => h
  le_trans _ _ _ hpq hqr := fun k i h => hqr k i (hpq k i h)
  le_antisymm p q hpq hqp := by
    apply Subtype.ext
    funext k
    cases hp : p.1 k with
    | none =>
      cases hq : q.1 k with
      | none => rfl
      | some j =>
        have h := hqp k j hq
        rw [hp] at h
        simp at h
    | some i => exact (hpq k i hp).symm

/-- Halbeisen, Related Result 170. Reading of the remark that the 2-Silver forcing is the same as Silver
forcing: there is an isomorphism of partial orders between them that sends each partial map to itself.
The claim concerns `n = 2` only. -/
def RelatedResult.nSilver_two_orderIso_silverForcing : Prop :=
  ∃ e : NSilver 2 ≃o silverForcing, ∀ p : NSilver 2, (e p).1 = p.1

end Halbeisen

end RR170
