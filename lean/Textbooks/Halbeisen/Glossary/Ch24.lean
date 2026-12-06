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
# Halbeisen glossary, Chapter 24: Silver-Like Forcing Notions

This file gives the glossary of the definitions of Chapter 24. It defines the functions from a set of
natural numbers to `{0, 1}`, the Silver-like forcing `𝕊_E` for a family `E` of subsets of `ω` (a poset
of partial functions whose set of undefined points lies in `E`), Silver forcing and Grigorieff forcing
as its two named instances, the sets `p ∼ t` of conditions that agree with `p` off a finite set `t`, and
the parity sets `σ_f` of a function from `ω` into `{0, 1}`.

Conventions fixed by the chapter's opening paragraphs and section openings:

* `ω` is `ℕ`. A number `n` used as a set is `Set.Iio n`, so `n⁺ = n + 1` is `{0, …, n}`; in sums it is
  `Finset.range (n + 1)`.
* A function from a set `x ⊆ ω` to `{0, 1}` is a map `ℕ → Option (Fin 2)` with domain exactly `x`, where
  the domain of `p` is `optDom p = {n | (p n).isSome}`. The set `{}^x2` of such functions is `functionsTo2 x`
  (variant; the bridge `functionsTo2Equiv` identifies it with the Lean function type `x → Fin 2`).
* The complement `x^c = ω ∖ x` is Mathlib's `xᶜ` on `Set ℕ`.
* The order on `S_E` is the book's: `p ≤ q` means `q` extends `p`, that is `dom p ⊆ dom q` and `q` agrees with
  `p` on `dom p`. So `q` is the stronger condition, as in Chapters 14 and 15. The order is antisymmetric,
  so `S_E` is a `PartialOrder`.
* "The family `[ω]^ω`" is `infSubsets Set.univ` (Chapter 3); over `ω` the countability clause is automatic.
* Dropped conditions (listed in `ch24.dropped.json`): `SilverLike` does not carry the standing P-family
  assumption; `simNbhd` does not carry `t ⊆ dom p`; `grigorieffForcing` does not carry the P-point condition.
* Only the total version of `σ_f` (for `f : ω → 2`) is defined. The book's extension to partial functions is
  not specified precisely and no statement outside the book's forcing arguments uses it.
* Everything is built on `ω`, so the objects live in `Type` (universe 0).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 24.D.functions_x_to_2. Variant: the book's `{}^x2`, the set of functions from `x ⊆ ω` to
`{0, 1}`, is represented by the partial maps `ℕ → Option (Fin 2)` whose set of defined points is exactly
`x`. Bridge: `functionsTo2Equiv`. -/
def functionsTo2 (x : Set ℕ) : Set (ℕ → Option (Fin 2)) :=
  {p | ∀ n, (p n).isSome ↔ n ∈ x}

/-- Halbeisen 24.D.silver_like_forcing. New helper: the domain `dom p` of a partial map `p : ℕ → Option
(Fin 2)`, namely the set of points at which `p` takes a value. -/
def optDom (p : ℕ → Option (Fin 2)) : Set ℕ :=
  {n | (p n).isSome}

open scoped Classical in
/-- Halbeisen 24.D.functions_x_to_2. Variant. Bridge: the functions from `x` to `{0, 1}` in the book's sense
are exactly the Lean functions `x → Fin 2`, through the encoding of `functionsTo2` by partial maps (the
encoding has no junk values, so the correspondence is a bijection). -/
noncomputable def functionsTo2Equiv (x : Set ℕ) : functionsTo2 x ≃ (x → Fin 2) where
  toFun p n := ((p : ℕ → Option (Fin 2)) n).get ((p.2 n.1).mpr n.2)
  invFun g := ⟨fun n => if h : n ∈ x then some (g ⟨n, h⟩) else none, fun n => by
    by_cases h : n ∈ x <;> simp [h]⟩
  left_inv p := by
    apply Subtype.ext
    funext n
    by_cases h : n ∈ x
    · simp [h]
    · have hn : (p : ℕ → Option (Fin 2)) n = none := by
        by_contra hne
        exact h ((p.2 n).mp (Option.ne_none_iff_isSome.mp hne))
      simp [h, hn]
  right_inv g := by
    funext n
    simp [n.2]

/-- Halbeisen 24.D.silver_like_forcing. New: the set `S_E`, the union of the sets `{}^x2` over the sets `x`
whose complement lies in `E`, as in the book's definition. Bridge: `mem_silverSet_iff`. -/
def silverSet (E : Set (Set ℕ)) : Set (ℕ → Option (Fin 2)) :=
  ⋃ x ∈ {x : Set ℕ | xᶜ ∈ E}, functionsTo2 x

/-- Halbeisen 24.D.silver_like_forcing. New bridge: a partial map `p` belongs to `S_E` exactly when the
complement of its domain lies in `E`. -/
theorem mem_silverSet_iff {E : Set (Set ℕ)} {p : ℕ → Option (Fin 2)} :
    p ∈ silverSet E ↔ (optDom p)ᶜ ∈ E := by
  simp only [silverSet, Set.mem_iUnion, Set.mem_ofPred_eq, exists_prop]
  constructor
  · rintro ⟨x, hx, hp⟩
    have hdom : optDom p = x := Set.ext fun n => hp n
    rw [hdom]
    exact hx
  · intro h
    exact ⟨optDom p, h, fun n => Iff.rfl⟩

/-- Halbeisen 24.D.silver_like_forcing. New: the Silver-like poset `𝕊_E`. It is a type synonym for the
subtype of `S_E` (see `silverSet`), so that its order is the one given by `SilverLike.instPartialOrder`
and is not put on the sets of partial maps themselves. -/
def SilverLike (E : Set (Set ℕ)) : Type :=
  {p : ℕ → Option (Fin 2) // p ∈ silverSet E}

/-- Halbeisen 24.D.silver_like_forcing. New: the book's order on `𝕊_E`, `p ≤ q` when
`dom p ⊆ dom q` and `q` agrees with `p` on `dom p`. Antisymmetry holds because a condition is determined
by its domain and its values there. Bridge: `SilverLike.le_iff`. -/
instance SilverLike.instPartialOrder (E : Set (Set ℕ)) : PartialOrder (SilverLike E) where
  le p q := optDom p.1 ⊆ optDom q.1 ∧ ∀ n ∈ optDom p.1, q.1 n = p.1 n
  le_refl p := ⟨subset_rfl, fun _ _ => rfl⟩
  le_trans p q r hpq hqr :=
    ⟨hpq.1.trans hqr.1, fun n hn => by rw [hqr.2 n (hpq.1 hn), hpq.2 n hn]⟩
  le_antisymm p q hpq hqp := by
    have hdom : optDom p.1 = optDom q.1 := Set.Subset.antisymm hpq.1 hqp.1
    apply Subtype.ext
    funext n
    by_cases hn : n ∈ optDom p.1
    · exact (hpq.2 n hn).symm
    · have hn' : n ∉ optDom q.1 := by
        rw [← hdom]
        exact hn
      have h1 : p.1 n = none := by
        by_contra hne
        exact hn (Option.ne_none_iff_isSome.mp hne)
      have h2 : q.1 n = none := by
        by_contra hne
        exact hn' (Option.ne_none_iff_isSome.mp hne)
      rw [h1, h2]

/-- Halbeisen 24.D.silver_like_forcing. Bridge: for conditions `p, q` of `𝕊_E`, `p ≤ q` is the book's pair
of clauses `dom p ⊆ dom q` and `q|dom p = p`. -/
theorem SilverLike.le_iff {E : Set (Set ℕ)} (p q : SilverLike E) :
    p ≤ q ↔ optDom p.1 ⊆ optDom q.1 ∧ ∀ n ∈ optDom p.1, q.1 n = p.1 n :=
  Iff.rfl

/-- Halbeisen 24.D.silver_like_forcing. New sanity lemma: when `ω` itself lies in `E`, the condition defined
nowhere (the empty function) belongs to `𝕊_E`, so the poset is not empty. -/
theorem SilverLike.nonempty_of_univ_mem {E : Set (Set ℕ)} (hE : (Set.univ : Set ℕ) ∈ E) :
    Nonempty (SilverLike E) := by
  refine ⟨⟨fun _ => none, mem_silverSet_iff.mpr ?_⟩⟩
  have h : optDom (fun _ : ℕ => (none : Option (Fin 2))) = ∅ := by
    ext n
    simp [optDom]
  rw [h, Set.compl_empty]
  exact hE

/-- Halbeisen 24.D.silver_and_grigorieff_forcing. New: Silver forcing is `𝕊_E` for `E = [ω]^ω`, the family
of countably infinite subsets of `ω`. Bridge: `infSubsets_univ_nat_eq` identifies this family with the
infinite subsets of `ω`. -/
abbrev silverForcing : Type :=
  SilverLike (infSubsets (Set.univ : Set ℕ))

/-- Halbeisen 24.D.silver_and_grigorieff_forcing. New bridge: over `ω` the family `[ω]^ω` is the family of
all infinite subsets of `ω`. -/
theorem infSubsets_univ_nat_eq : infSubsets (Set.univ : Set ℕ) = {x | x.Infinite} := by
  ext x
  simp only [mem_infSubsets_nat, Set.subset_univ, true_and, Set.mem_ofPred_eq]

/-- Halbeisen 24.D.silver_and_grigorieff_forcing. New sanity instance: Silver forcing has a condition (the empty
function, whose undefined set `ω` is infinite). -/
instance silverForcing.instNonempty : Nonempty silverForcing :=
  SilverLike.nonempty_of_univ_mem (by
    rw [infSubsets_univ_nat_eq]
    exact Set.infinite_univ)

/-- Halbeisen 24.D.silver_and_grigorieff_forcing. New: Grigorieff forcing is `𝕊_E` for a P-point `E`. Here
`E` is the family of members of an ultrafilter `U` on `ω`. The P-point condition is `IsPPointUltrafilter U`
(Chapter 11); it is not part of the type. Dropped condition: see `ch24.dropped.json`. -/
abbrev grigorieffForcing (U : Ultrafilter ℕ) : Type :=
  SilverLike {x : Set ℕ | x ∈ U}

/-- Halbeisen 24.D.silver_and_grigorieff_forcing. New sanity instance: Grigorieff forcing has a condition (the
empty function, since `ω` belongs to every ultrafilter). -/
instance grigorieffForcing.instNonempty (U : Ultrafilter ℕ) : Nonempty (grigorieffForcing U) :=
  SilverLike.nonempty_of_univ_mem (show (Set.univ : Set ℕ) ∈ U from Filter.univ_mem)

/-- Halbeisen 24.D.sim_neighbourhood. New: for a condition `p` of `𝕊_E` and a finite set `t` (a `Finset ℕ`),
the set `p ∼ t` of conditions `q` with the same domain as `p` whose restriction to `dom q ∖ t` equals the
restriction of `p` there. The book requires `t ⊆ dom p`; this definition does not, see the dropped-conditions
file. -/
def simNbhd {E : Set (Set ℕ)} (p : SilverLike E) (t : Finset ℕ) : Set (SilverLike E) :=
  {q | optDom q.1 = optDom p.1 ∧ ∀ n ∈ optDom q.1 \ (t : Set ℕ), q.1 n = p.1 n}

/-- Halbeisen 24.D.sim_neighbourhood. New bridge: `q ∈ p ∼ t` says that `dom q = dom p` and that `q` agrees
with `p` at every point of `dom p ∖ t`. -/
theorem mem_simNbhd_iff {E : Set (Set ℕ)} (p q : SilverLike E) (t : Finset ℕ) :
    q ∈ simNbhd p t ↔ optDom q.1 = optDom p.1 ∧ ∀ n ∈ optDom p.1 \ (t : Set ℕ), q.1 n = p.1 n := by
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨h1, fun n hn => h2 n (by rw [h1]; exact hn)⟩
  · rintro ⟨h1, h2⟩
    exact ⟨h1, fun n hn => h2 n (by rw [← h1]; exact hn)⟩

/-- Halbeisen 24.D.sim_neighbourhood. New bridge: every condition lies in its own `p ∼ t`. -/
theorem self_mem_simNbhd {E : Set (Set ℕ)} (p : SilverLike E) (t : Finset ℕ) :
    p ∈ simNbhd p t :=
  ⟨rfl, fun _ _ => rfl⟩

/-- Halbeisen 24.D.sigma_f. New: for `f : ω → 2` the set `σ_f` of those `n` for which the sum of the values
`f j` over `j ∈ n⁺ = {0, …, n}` is odd, that is congruent to `1` modulo `2`. -/
def sigmaSet (f : ℕ → Fin 2) : Set ℕ :=
  {n | (∑ j ∈ Finset.range (n + 1), ((f j : Fin 2) : ℕ)) % 2 = 1}

end Halbeisen
