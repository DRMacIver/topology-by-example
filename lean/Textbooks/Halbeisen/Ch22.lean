/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09
import Halbeisen.Glossary.Ch11
import Halbeisen.Glossary.Ch14
import Halbeisen.Glossary.Ch22
import Halbeisen.Ch09.Part1

/-!
# `Halbeisen.Ch22`

This module consolidates 28 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch22.S_cohen_forcing_properties_intro`: Halbeisen 22.S.cohen_forcing_properties_intro: Cohen forcing is countable and satisfies the ccc
* `Halbeisen.Ch22.S_open_pointwise_characterisation`: Halbeisen 22.S.open_pointwise_characterisation: openness of subsets of the Baire space, pointwise
* `Halbeisen.Ch22.S_open_closed_operations`: Halbeisen 22.S.open_closed_operations: closure of open and closed sets under operations
* `Halbeisen.Ch22.S_countable_operations_not_preserved`: Halbeisen 22.S.countable_operations_not_preserved: countable intersections and unions
* `Halbeisen.Ch22.S_g_delta_f_sigma_facts`: Halbeisen 22.S.g_delta_f_sigma_facts: open and closed sets, G_δ and F_σ sets of the Baire space
* `Halbeisen.Ch22.S_eventually_constant_c0`: Halbeisen 22.S.eventually_constant_c0: the eventually constant functions form an F_σ set that is neither closed nor open
* `Halbeisen.Ch22.S_c0_dense_infinite`: Halbeisen 22.S.c0_dense_infinite: the eventually constant functions are dense
* `Halbeisen.Ch22.S_nowhere_dense_closure`: Halbeisen 22.S.nowhere_dense_closure: nowhere dense sets of the Baire space lie in closed nowhere dense sets
* `Halbeisen.Ch22.S_meagre_consequences`: Halbeisen 22.S.meagre_consequences: meagre sets, F_σ supersets and co-meagre G_δ subsets
* `Halbeisen.Ch22.I22_3`: Halbeisen 22.3: Baire category theorem for the Baire space
* `Halbeisen.Ch22.S_meagre_ideal`: Halbeisen 22.S.meagre_ideal: the meagre sets of the Baire space form an ideal covering it by c sets
* `Halbeisen.Ch22.S_cov_bounds_continuum`: Halbeisen 22.S.cov_bounds_continuum: bounds on the covering number of the meagre sets
* `Halbeisen.Ch22.I22_4`: Halbeisen 22.4: the pseudo-intersection number is at most the covering number of the meagre sets
* `Halbeisen.Ch22.S_every_open_dense_is_coded`: Halbeisen 22.S.every_open_dense_is_coded: every open dense set of the Baire space has a dense code
* `Halbeisen.Ch22.S_a_r_is_f_sigma`: Halbeisen 22.S.a_r_is_f_sigma: the sets `A_r` are `F_σ`, and every `F_σ` set is coded
* `Halbeisen.Ch22.S_a_r_meagre_criterion`: Halbeisen 22.S.a_r_meagre_criterion: when an F_σ set given by a representation, and when a set A_r, is meagre
* `Halbeisen.Ch22.S_associated_open_set_open_dense`: Halbeisen 22.S.associated_open_set_open_dense: the associated open set of a dense set of Cohen conditions
* `Halbeisen.Ch22.S_coded_dense_set_open_dense`: Halbeisen 22.S.coded_dense_set_open_dense: the coded dense set of an open dense set is open dense
* `Halbeisen.Ch22.S_s_b_model_idea`: Halbeisen 22.S.s_b_model_idea: splitting, bounding and dominating numbers when `𝔭 = 𝔠`
* `Halbeisen.Ch22.RR151`: Halbeisen, Related Result 151: a combinatorial characterisation of cov(M)
* `Halbeisen.Ch22.RR152`: Halbeisen, Related Result 152: the covering number of the meagre sets equal to the dominating number gives pure Q-points
* `Halbeisen.Ch22.RR153`: Halbeisen, Related Result 153: the pseudo-intersection number and the additivity of the meagre ideal
* `Halbeisen.Ch22.RR155`: Halbeisen, Related Result 155: Random forcing
* `Halbeisen.Ch22.RR156`: Halbeisen, Related Result 156: Random forcing satisfies the countable chain condition
* `Halbeisen.Ch22.RR158`: Halbeisen, Related Result 158: partitions of the Baire space into ω₁ disjoint closed sets
* `Halbeisen.Ch22.RR159`: Halbeisen, Related Result 159: the existence of Ramsey ultrafilters
* `Halbeisen.Ch22.RR160`: Halbeisen, Related Result 160: the null ideal and add(N) ≤ add(M)
* `Halbeisen.Ch22.RR161`: Halbeisen, Related Result 161: Cichón's diagram

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section S_cohen_forcing_properties_intro

/-!
## Halbeisen 22.S.cohen_forcing_properties_intro: Cohen forcing is countable and satisfies the ccc

The item opens the section on the properties of Cohen forcing with a short argument: the poset is countable,
so it satisfies the countable chain condition. The Lean statements record the two in-scope claims about the
named poset `CohenSeqForcing` (the glossary's Cohen forcing of Chapter 22): countability as the `Countable`
class, and the countable chain condition as the glossary predicate `CCC`. The item's inference from the
first claim to the second is carried by the proof of the second statement.

Not formalized, as deferred meta claims (their notions are defined through generic extensions, which this
formalization does not model): that Cohen forcing is proper, which follows from the ccc; that Cohen forcing
lacks the Laver property, which follows from the fact that forcing notions with the Laver property add no
Cohen reals; and that Cohen forcing adds unbounded and splitting reals but no dominating reals.

No hypothesis is added to the statements. The notions used are glossary definitions with no dropped
conditions.
-/

namespace Halbeisen

open Set

/-- Halbeisen 22.S.cohen_forcing_properties_intro. Cohen forcing, the poset of finite sequences of natural
numbers, is countable. -/
theorem cohen_forcing_countable : Countable CohenSeqForcing :=
  inferInstance

/-- Halbeisen 22.S.cohen_forcing_properties_intro. Cohen forcing satisfies the countable chain condition: every
antichain of the poset is countable. -/
theorem cohen_forcing_ccc : CCC CohenSeqForcing := by
  -- Countability of the poset makes every antichain, being a set of conditions, countable.
  intro A _
  exact Set.to_countable A

end Halbeisen

end S_cohen_forcing_properties_intro

section S_open_pointwise_characterisation

/-!
## Halbeisen 22.S.open_pointwise_characterisation: openness of subsets of the Baire space, pointwise

This file states the pointwise description of the open subsets of the Baire space: a set is open exactly
when each of its points lies in a basic open set that is contained in the set. The book gives this as an
observation following its definition of open sets, and the proof is omitted there as obvious. The open
sets are the glossary's `IsBaireOpen`, and the basic open sets are `baireBasicOpen`, indexed by finite
sequences of natural numbers (`List ℕ`). No convention or degenerate-case hypothesis is needed.

Not formalized: none. The item has no deferred parts.
-/

namespace Halbeisen

open Set

/-- Halbeisen 22.S.open_pointwise_characterisation. A subset of the Baire space is open exactly when every
point of it lies in some basic open set contained in it. -/
theorem isBaireOpen_iff_forall_exists_baireBasicOpen (A : Set (ℕ → ℕ)) :
    IsBaireOpen A ↔ ∀ x ∈ A, ∃ s : List ℕ, x ∈ baireBasicOpen s ∧ baireBasicOpen s ⊆ A := by
  constructor
  · rintro ⟨𝒮, rfl⟩ x hx
    obtain ⟨s, hs, hxs⟩ := Set.mem_iUnion₂.1 hx
    refine ⟨s, hxs, ?_⟩
    intro g hg
    exact Set.mem_iUnion₂.2 ⟨s, hs, hg⟩
  · intro h
    refine ⟨{s | baireBasicOpen s ⊆ A}, ?_⟩
    ext x
    constructor
    · intro hx
      obtain ⟨s, hxs, hsA⟩ := h x hx
      exact Set.mem_iUnion₂.2 ⟨s, hsA, hxs⟩
    · intro hx
      obtain ⟨s, hsA, hxs⟩ := Set.mem_iUnion₂.1 hx
      exact hsA hxs

end Halbeisen

end S_open_pointwise_characterisation

section S_open_closed_operations

/-!
## Halbeisen 22.S.open_closed_operations: closure of open and closed sets under operations

The item states that open subsets of the Baire space are closed under arbitrary unions and finite
intersections, and that closed subsets are closed under arbitrary intersections and finite unions. The book
omits the argument as obvious; each closure fact is proved here by transferring to Mathlib's topology on
`ℕ → ℕ` through the bridge `isBaireOpen_iff_isOpen` (and `isBaireClosed_iff_isClosed` for the closed sets)
and applying the corresponding Mathlib closure lemma for open and closed sets.
The open sets are `Halbeisen.IsBaireOpen` and the closed sets are `Halbeisen.IsBaireClosed`, both from the
Chapter 22 glossary. The arbitrary families are sets of subsets of `ℕ → ℕ`, and the finite families are
`Finset`s of such sets. The empty finite intersection is the whole space and the empty finite union is the
empty set, so both are covered by the statements; each is open or closed as the glossary requires.

Each of the four closure facts is stated as its own theorem. The book's "or equivalently" pair is the two
closed-set statements, which follow from the open-set ones by complementation. Nothing is listed as deferred.
-/

namespace Halbeisen

open Set

/-- Halbeisen 22.S.open_closed_operations. An arbitrary union of open subsets of the Baire space is open. -/
theorem isBaireOpen_sUnion (𝒜 : Set (Set (ℕ → ℕ))) (h𝒜 : ∀ A ∈ 𝒜, IsBaireOpen A) :
    IsBaireOpen (⋃₀ 𝒜) := by
  rw [isBaireOpen_iff_isOpen]
  exact isOpen_sUnion fun A hA => (isBaireOpen_iff_isOpen A).1 (h𝒜 A hA)

/-- Halbeisen 22.S.open_closed_operations. A finite intersection of open subsets of the Baire space is open. -/
theorem isBaireOpen_finset_iInter (F : Finset (Set (ℕ → ℕ))) (hF : ∀ A ∈ F, IsBaireOpen A) :
    IsBaireOpen (⋂ A ∈ F, A) := by
  rw [isBaireOpen_iff_isOpen]
  exact isOpen_biInter_finset fun A hA => (isBaireOpen_iff_isOpen A).1 (hF A hA)

/-- Halbeisen 22.S.open_closed_operations. An arbitrary intersection of closed subsets of the Baire space is
closed. -/
theorem isBaireClosed_sInter (𝒜 : Set (Set (ℕ → ℕ))) (h𝒜 : ∀ A ∈ 𝒜, IsBaireClosed A) :
    IsBaireClosed (⋂₀ 𝒜) := by
  rw [isBaireClosed_iff_isClosed]
  exact isClosed_sInter fun A hA => (isBaireClosed_iff_isClosed A).1 (h𝒜 A hA)

/-- Halbeisen 22.S.open_closed_operations. A finite union of closed subsets of the Baire space is closed. -/
theorem isBaireClosed_finset_biUnion (F : Finset (Set (ℕ → ℕ))) (hF : ∀ A ∈ F, IsBaireClosed A) :
    IsBaireClosed (⋃ A ∈ F, A) := by
  rw [isBaireClosed_iff_isClosed]
  exact isClosed_biUnion_finset fun A hA => (isBaireClosed_iff_isClosed A).1 (hF A hA)

end Halbeisen

end S_open_closed_operations

section S_countable_operations_not_preserved

/-!
## Halbeisen 22.S.countable_operations_not_preserved: countable intersections and unions

This item notes that, in the Baire space, a countable intersection of open sets need not be open and a
countable union of closed sets need not be closed. Each claim is stated as an existence statement: there is
a countable family of open sets whose intersection is not open, and there is a countable family of closed
sets whose union is not closed. The book gives a specific example for both, the set `C_0` of eventually
constant functions, which is a countable union of closed sets (its pieces) whose complement is a countable
intersection of open sets. The local definitions below name that example, and the theorems about them state
the witnessing families explicitly; the two existence statements are derived from those witnesses.

Here "countable" is `Set.Countable` (finite or countably infinite), and the families are taken as sets of
open (respectively closed) subsets of the Baire space `ℕ → ℕ`, with the glossary notions `IsBaireOpen` and
`IsBaireClosed`. The two existence statements are the negations of the corresponding universal claims.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 22.S.countable_operations_not_preserved (the pieces of the example `C_0`). The functions that
are constant on the tail `{i | n ≤ i}`. new. -/
def eventuallyConstantPiece (n : ℕ) : Set (ℕ → ℕ) :=
  {f | ∀ i j : ℕ, n ≤ i → n ≤ j → f i = f j}

-- LOCAL DEF
/-- Halbeisen 22.S.countable_operations_not_preserved (the example `C_0` of eventually constant functions).
The functions that are constant on some tail `{i | n ≤ i}`. new. -/
def eventuallyConstantC0 : Set (ℕ → ℕ) :=
  {f | ∃ n : ℕ, ∀ i j : ℕ, n ≤ i → n ≤ j → f i = f j}

/-- Each piece `eventuallyConstantPiece n` is closed in the Baire space: its complement is a union of
the sets `{f | f i ≠ f j}`, each of which is open. -/
private lemma isBaireClosed_piece (n : ℕ) : IsBaireClosed (eventuallyConstantPiece n) := by
  rw [isBaireClosed_iff_isClosed]
  have h : eventuallyConstantPiece n = ⋂ i, ⋂ j, {f : ℕ → ℕ | n ≤ i → n ≤ j → f i = f j} := by
    ext f
    simp [eventuallyConstantPiece]
  rw [h]
  refine isClosed_iInter fun i => isClosed_iInter fun j => ?_
  by_cases hi : n ≤ i
  · by_cases hj : n ≤ j
    · simp only [hi, hj, true_implies]
      exact isClosed_eq (continuous_apply i) (continuous_apply j)
    · simp [hj]
  · simp [hi]

/-- The set `C_0` of eventually constant functions is the union of the pieces. -/
private lemma c0_eq_sUnion_pieces :
    eventuallyConstantC0 = ⋃₀ (Set.range eventuallyConstantPiece) := by
  ext f
  simp [eventuallyConstantC0, eventuallyConstantPiece]

/-- `C_0` is not closed: the function `i ↦ i % 2` is a limit of the functions that agree with it below `n`
and are `0` from `n` on, which are all eventually constant, but it is not eventually constant itself. -/
private lemma not_isClosed_c0 : ¬ IsClosed eventuallyConstantC0 := by
  intro hC
  have hmem : ∀ n : ℕ, (fun i : ℕ => if i < n then i % 2 else 0) ∈ eventuallyConstantC0 := by
    intro n
    refine ⟨n, fun i j hi hj => ?_⟩
    simp [not_lt.2 hi, not_lt.2 hj]
  have htend : Filter.Tendsto (fun n : ℕ => (fun i : ℕ => if i < n then i % 2 else 0))
      Filter.atTop (nhds (fun i : ℕ => i % 2)) := by
    rw [tendsto_pi_nhds]
    intro i
    apply tendsto_const_nhds.congr'
    rw [Filter.EventuallyEq, Filter.eventually_atTop]
    refine ⟨i + 1, fun n hn => ?_⟩
    simp [show i < n by omega]
  have hg : (fun i : ℕ => i % 2) ∈ eventuallyConstantC0 :=
    hC.mem_of_tendsto htend (Filter.Eventually.of_forall hmem)
  obtain ⟨n, hn⟩ := hg
  have := hn n (n + 1) le_rfl (by omega)
  simp only at this
  omega

private lemma not_isBaireClosed_sUnion_pieces :
    ¬ IsBaireClosed (⋃₀ (Set.range eventuallyConstantPiece)) := by
  rw [← c0_eq_sUnion_pieces]
  intro h
  exact not_isClosed_c0 ((isBaireClosed_iff_isClosed _).1 h)

/-- The complement of `C_0` is the intersection of the complements of the pieces. -/
private lemma compl_c0_eq_sInter :
    eventuallyConstantC0ᶜ = ⋂₀ (Set.range fun n : ℕ => (eventuallyConstantPiece n)ᶜ) := by
  ext f
  simp [eventuallyConstantC0, eventuallyConstantPiece]

/-- Halbeisen 22.S.countable_operations_not_preserved (the witness for the closed family claim). The set
`C_0` is the union of the countably many closed pieces `eventuallyConstantPiece n`, and that union is not
closed in the Baire space. new. -/
theorem c0_witnesses_closed_family :
    (Set.range eventuallyConstantPiece).Countable ∧
      (∀ A ∈ Set.range eventuallyConstantPiece, IsBaireClosed A) ∧
      eventuallyConstantC0 = ⋃₀ (Set.range eventuallyConstantPiece) ∧
      ¬ IsBaireClosed (⋃₀ (Set.range eventuallyConstantPiece)) :=
  ⟨Set.countable_range _, by rintro _ ⟨n, rfl⟩; exact isBaireClosed_piece n,
    c0_eq_sUnion_pieces, not_isBaireClosed_sUnion_pieces⟩

/-- Halbeisen 22.S.countable_operations_not_preserved (the witness for the open family claim). The
complements of the pieces `eventuallyConstantPiece n` are countably many open sets whose intersection is the
complement of `C_0`, and that intersection is not open in the Baire space. new. -/
theorem c0_witnesses_open_family :
    (Set.range fun n : ℕ => (eventuallyConstantPiece n)ᶜ).Countable ∧
      (∀ U ∈ Set.range fun n : ℕ => (eventuallyConstantPiece n)ᶜ, IsBaireOpen U) ∧
      eventuallyConstantC0ᶜ = ⋂₀ (Set.range fun n : ℕ => (eventuallyConstantPiece n)ᶜ) ∧
      ¬ IsBaireOpen (⋂₀ (Set.range fun n : ℕ => (eventuallyConstantPiece n)ᶜ)) := by
  refine ⟨Set.countable_range _, ?_, compl_c0_eq_sInter, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact isBaireClosed_piece n
  · rw [← compl_c0_eq_sInter]
    intro h
    exact not_isClosed_c0 (isOpen_compl_iff.1 ((isBaireOpen_iff_isOpen _).1 h))

/-- Halbeisen 22.S.countable_operations_not_preserved. In the Baire space there is a countable family of
open sets whose intersection is not open. The witness is the family of complements of the pieces of `C_0`
(see `c0_witnesses_open_family`). -/
theorem exists_countable_open_family_not_open :
    ∃ 𝒰 : Set (Set (ℕ → ℕ)), 𝒰.Countable ∧ (∀ U ∈ 𝒰, IsBaireOpen U) ∧ ¬ IsBaireOpen (⋂₀ 𝒰) := by
  obtain ⟨h1, h2, _, h4⟩ := c0_witnesses_open_family
  exact ⟨_, h1, h2, h4⟩

/-- Halbeisen 22.S.countable_operations_not_preserved. In the Baire space there is a countable family of
closed sets whose union is not closed. The witness is the family of pieces of `C_0` (see
`c0_witnesses_closed_family`). -/
theorem exists_countable_closed_family_not_closed :
    ∃ 𝒜 : Set (Set (ℕ → ℕ)), 𝒜.Countable ∧ (∀ A ∈ 𝒜, IsBaireClosed A) ∧ ¬ IsBaireClosed (⋃₀ 𝒜) := by
  obtain ⟨h1, h2, _, h4⟩ := c0_witnesses_closed_family
  exact ⟨_, h1, h2, h4⟩

end Halbeisen

end S_countable_operations_not_preserved

section S_g_delta_f_sigma_facts

/-!
## Halbeisen 22.S.g_delta_f_sigma_facts: open and closed sets, G_δ and F_σ sets of the Baire space

This file records the remark of Chapter 22 comparing the open and closed sets of the Baire space with the
G_δ and F_σ sets. Four claims are stated: open sets of ω^ω are G_δ, closed sets of ω^ω are F_σ, and,
taking complements converts each F_σ set into a G_δ set and back again. Open, closed, G_δ and F_σ are the glossary notions of Chapter 22
(`IsBaireOpen`, `IsBaireClosed`, Mathlib's `IsGδ`, and the glossary's `IsFSigma`), and the space is `ℕ → ℕ`.

Convention and reading choice. The remark is made in the setting of the Baire space, so "open" and
"closed" are read as open and closed subsets of `ω^ω`. The sentence would also be true for arbitrary
topological spaces, but that more general statement is not made here.

The book states the remark without proof, as obvious. Here each claim is proved from the glossary bridges:
open sets are G_δ by the bridge to Mathlib's open sets, a closed set is a one-member union of closed sets, and
the complement bridge `isFSigma_iff_isGδ_compl` converts between F_σ and G_δ sets.
-/

namespace Halbeisen

open Set

/-- Halbeisen 22.S.g_delta_f_sigma_facts. Every open subset of the Baire space is a G_δ set. -/
theorem baireOpen_isGδ (A : Set (ℕ → ℕ)) (hA : IsBaireOpen A) : IsGδ A :=
  isGδ_of_isBaireOpen hA

/-- Halbeisen 22.S.g_delta_f_sigma_facts. Every closed subset of the Baire space is an F_σ set. -/
theorem baireClosed_isFSigma (A : Set (ℕ → ℕ)) (hA : IsBaireClosed A) : IsFSigma A :=
  ⟨{A}, fun t ht => by rwa [Set.mem_singleton_iff.1 ht], Set.countable_singleton A,
    (Set.sUnion_singleton A).symm⟩

/-- Halbeisen 22.S.g_delta_f_sigma_facts. Every F_σ subset of the Baire space is the complement of a G_δ set. -/
theorem isFSigma_exists_compl_isGδ (A : Set (ℕ → ℕ)) (hA : IsFSigma A) :
    ∃ B : Set (ℕ → ℕ), IsGδ B ∧ A = Bᶜ :=
  ⟨Aᶜ, (isFSigma_iff_isGδ_compl A).1 hA, (compl_compl A).symm⟩

/-- Halbeisen 22.S.g_delta_f_sigma_facts. Every G_δ subset of the Baire space is the complement of an F_σ set. -/
theorem isGδ_exists_compl_isFSigma (B : Set (ℕ → ℕ)) (hB : IsGδ B) :
    ∃ A : Set (ℕ → ℕ), IsFSigma A ∧ B = Aᶜ :=
  ⟨Bᶜ, by rw [isFSigma_iff_isGδ_compl, compl_compl]; exact hB, (compl_compl B).symm⟩

end Halbeisen

end S_g_delta_f_sigma_facts

section S_eventually_constant_c0

/-!
## Halbeisen 22.S.eventually_constant_c0: the eventually constant functions form an F_σ set that is neither closed nor open

The item concerns the set `C₀` of functions `ℕ → ℕ` that are constant on a tail `{i | n ≤ i}` for some `n`.
It records three facts about `C₀` in the Baire space: that it is an `F_σ` set, that it is not closed, and
that it is not open. The set is a named object of this item, so it is given a local definition; the notions
of `F_σ`, closed and open are the Baire-space notions of the chapter glossary, which agree with Mathlib's
topology on `ℕ → ℕ`. No glossary notion used here drops a condition the item relies on. Each claim is a
separate theorem.

No part of the item is deferred.
-/

namespace Halbeisen

-- LOCAL DEF
/-- Halbeisen 22.S.eventually_constant_c0 (the set `C₀`). The functions `f : ℕ → ℕ` that are constant on
some tail `{i | n ≤ i}` of `ℕ`. The tail is the book's `ω \ n`. new. -/
def eventuallyConstantFunctions : Set (ℕ → ℕ) :=
  {f | ∃ n : ℕ, ∀ i j : ℕ, n ≤ i → n ≤ j → f i = f j}

/-- Halbeisen 22.S.eventually_constant_c0. The set `C₀` of eventually constant functions is an `F_σ` set
of the Baire space. -/
theorem eventuallyConstantFunctions_isFSigma : IsFSigma eventuallyConstantFunctions := by
  refine ⟨Set.range (fun p : ℕ × ℕ => {f : ℕ → ℕ | ∀ i, p.1 ≤ i → f i = p.2}), ?_, Set.countable_range _, ?_⟩
  · intro t ht
    obtain ⟨p, rfl⟩ := ht
    rw [isBaireClosed_iff_isClosed]
    dsimp only
    have hset : {f : ℕ → ℕ | ∀ i, p.1 ≤ i → f i = p.2} = ⋂ i, {f : ℕ → ℕ | p.1 ≤ i → f i = p.2} := by
      ext f
      simp
    rw [hset]
    refine isClosed_iInter fun i => ?_
    by_cases h : p.1 ≤ i
    · simp only [h, true_implies]
      exact isClosed_eq (continuous_apply i) continuous_const
    · have hu : {f : ℕ → ℕ | p.1 ≤ i → f i = p.2} = Set.univ := by
        ext f
        simp [h]
      rw [hu]
      exact isClosed_univ
  · ext f
    simp only [eventuallyConstantFunctions, Set.mem_ofPred_eq, Set.mem_sUnion, Set.mem_range]
    constructor
    · rintro ⟨n, hn⟩
      exact ⟨_, ⟨(n, f n), rfl⟩, (show ∀ i, n ≤ i → f i = f n from fun i hi => hn i n hi le_rfl)⟩
    · rintro ⟨t, ⟨⟨n, c⟩, rfl⟩, hf⟩
      have hf' : ∀ i, n ≤ i → f i = c := hf
      exact ⟨n, fun i j hi hj => by rw [hf' i hi, hf' j hj]⟩

/-- Halbeisen 22.S.eventually_constant_c0. The set `C₀` of eventually constant functions is not a closed
subset of the Baire space. -/
theorem eventuallyConstantFunctions_not_isBaireClosed :
    ¬ IsBaireClosed eventuallyConstantFunctions := by
  intro hC
  rw [isBaireClosed_iff_isClosed] at hC
  have hmem : (fun i : ℕ => i) ∈ eventuallyConstantFunctions := by
    refine hC.mem_of_tendsto (f := fun k : ℕ => fun i : ℕ => if i < k then i else k) (b := Filter.atTop) ?_ ?_
    · refine tendsto_pi_nhds.2 fun i => ?_
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [Filter.eventually_gt_atTop i] with k hk
      simp [hk]
    · refine Filter.Eventually.of_forall fun k => ?_
      simp only [eventuallyConstantFunctions, Set.mem_ofPred_eq]
      refine ⟨k, fun i j hi hj => ?_⟩
      have h1 : ¬ (i < k) := by omega
      have h2 : ¬ (j < k) := by omega
      simp [h1, h2]
  simp only [eventuallyConstantFunctions, Set.mem_ofPred_eq] at hmem
  obtain ⟨n, hn⟩ := hmem
  have := hn (n + 1) n (by omega) le_rfl
  simp at this

/-- Halbeisen 22.S.eventually_constant_c0. The set `C₀` of eventually constant functions is not an open
subset of the Baire space. -/
theorem eventuallyConstantFunctions_not_isBaireOpen :
    ¬ IsBaireOpen eventuallyConstantFunctions := by
  intro hO
  rw [isBaireOpen_iff_isOpen] at hO
  have hmem : (fun _ : ℕ => (0 : ℕ)) ∈ eventuallyConstantFunctions := ⟨0, fun i j _ _ => rfl⟩
  have hlim : Filter.Tendsto (fun k : ℕ => fun i : ℕ => if i < k then (0 : ℕ) else i) Filter.atTop
      (nhds (fun _ : ℕ => (0 : ℕ))) := by
    refine tendsto_pi_nhds.2 fun i => ?_
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [Filter.eventually_gt_atTop i] with k hk
    simp [hk]
  have hev := hlim.eventually_mem (hO.mem_nhds hmem)
  obtain ⟨k, hk⟩ := Filter.Eventually.exists (f := Filter.atTop) hev
  simp only [eventuallyConstantFunctions, Set.mem_ofPred_eq] at hk
  obtain ⟨n, hn⟩ := hk
  have := hn (n + k) (n + k + 1) (by omega) (by omega)
  have h1 : ¬ (n + k < k) := by omega
  have h2 : ¬ (n + k + 1 < k) := by omega
  simp [h1, h2] at this

end Halbeisen

end S_eventually_constant_c0

section S_c0_dense_infinite

/-!
## Halbeisen 22.S.c0_dense_infinite: the eventually constant functions are dense

The item makes two claims about the Baire space `ℕ → ℕ`: the set `C_0` of eventually constant functions is
dense in it, and every dense subset of it is infinite. Denseness is the glossary's `IsDenseSet` (a set meets
every nonempty open set). The set `C_0` is a named object of the book that the glossary does not contain; it is
given here as a local definition, following the book's description of which functions are eventually constant.
The book introduces `C_0` in the neighbouring item 22.S.eventually_constant_c0, which has no file yet; when that
item is formalised, its definition should move there and this file should import it. Nothing in this item is
deferred.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 22.S.eventually_constant_c0 (local definition). The set `C_0` of functions `ω → ω` that are
eventually constant: `f ∈ C_0` when some `n` makes `f` take a single value on all `i ≥ n`. -/
def eventuallyConstantFns : Set (ℕ → ℕ) :=
  {f | ∃ n : ℕ, ∀ i j : ℕ, n ≤ i → n ≤ j → f i = f j}

/-- Halbeisen 22.S.c0_dense_infinite. The set `C_0` of eventually constant functions is dense in the Baire
space `ω^ω`, meaning that it meets every nonempty open subset of `ω^ω`. -/
theorem eventuallyConstantFns_isDense : IsDenseSet eventuallyConstantFns := by
  rw [isDenseSet_iff, dense_iff_inter_open]
  rintro U hU ⟨x, hx⟩
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hU x hx
  -- Cut `x` off after a bound `n` on the finite set of coordinates `I`, and continue with zeros.
  set n : ℕ := I.sup id + 1 with hn
  have hlt : ∀ i ∈ I, i < n := fun i hi => Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
  refine ⟨fun i => if i < n then x i else 0, ?_, ?_⟩
  · apply hsub
    intro i hi
    have hi' : (if i < n then x i else 0) = x i := by simp [hlt i hi]
    show (if i < n then x i else 0) ∈ u i
    rw [hi']
    exact (hu i hi).2
  · refine ⟨n, fun i j hi hj => ?_⟩
    simp [not_lt.mpr hi, not_lt.mpr hj]

/-- Halbeisen 22.S.c0_dense_infinite. Every dense subset of the Baire space `ω^ω` is infinite. -/
theorem infinite_of_isDense {A : Set (ℕ → ℕ)} (hA : IsDenseSet A) : A.Infinite := by
  rw [isDenseSet_iff] at hA
  intro hfin
  -- A finite subset of a T1 space is closed, so being dense it is the whole space, which is infinite.
  have hcl : IsClosed A := hfin.isClosed
  have hAu : A = Set.univ := by
    rw [← hcl.closure_eq, hA.closure_eq]
  exact Set.infinite_univ (hAu ▸ hfin)

end Halbeisen

end S_c0_dense_infinite

section S_nowhere_dense_closure

/-!
## Halbeisen 22.S.nowhere_dense_closure: nowhere dense sets of the Baire space lie in closed nowhere dense sets

The item remarks that every nowhere dense subset of the Baire space `ℕ → ℕ` is contained in a closed nowhere
dense set; equivalently, taking topological closures keeps a nowhere dense set nowhere dense. The Lean statements use the
glossary's `IsNowhereDenseSet` (Chapter 10's notion at `ℕ → ℕ`) and `IsBaireClosed` (the book's closed sets,
bridged to Mathlib's `IsClosed`), with Mathlib's `closure` for the topological closure in the product topology.
The first statement is the closure claim, and the second is the existence claim, stated for the closure as its
witness. Mathlib's `IsNowhereDense.closure` is the counterpart of the closure claim.

The item gives no argument, so both statements are proved here directly from Mathlib's `IsNowhereDense.closure`, which says
that closing off a nowhere dense set leaves it nowhere dense, transported along the glossary's bridge `isNowhereDenseSet_iff`. The closure is
closed, and it contains the original set, which gives the second statement.
-/

namespace Halbeisen

open Set

/-- Halbeisen 22.S.nowhere_dense_closure. The closure of a nowhere dense subset of the Baire space is nowhere
dense. -/
theorem isNowhereDenseSet_closure (A : Set (ℕ → ℕ)) (hA : IsNowhereDenseSet A) :
    IsNowhereDenseSet (closure A) := by
  rw [isNowhereDenseSet_iff] at hA ⊢
  exact hA.closure

/-- Halbeisen 22.S.nowhere_dense_closure. Every nowhere dense subset of the Baire space is contained in a closed
nowhere dense subset of the Baire space. -/
theorem exists_closed_nowhere_dense_superset (A : Set (ℕ → ℕ)) (hA : IsNowhereDenseSet A) :
    ∃ C : Set (ℕ → ℕ), IsBaireClosed C ∧ IsNowhereDenseSet C ∧ A ⊆ C := by
  refine ⟨closure A, (isBaireClosed_iff_isClosed _).2 isClosed_closure,
    isNowhereDenseSet_closure A hA, subset_closure⟩

end Halbeisen

end S_nowhere_dense_closure

section S_meagre_consequences

/-!
## Halbeisen 22.S.meagre_consequences: meagre sets, F_σ supersets and co-meagre G_δ subsets

The item makes three claims about meagre subsets of the Baire space `ℕ → ℕ`: the set `C₀` of eventually
constant functions is meagre; every meagre set lies in a meagre `F_σ` set; and the complement of a meagre set
contains a `G_δ` set whose own complement is meagre. The last two rest on one observation: passing to
closures preserves nowhere density, so every meagre set is covered by countably many closed nowhere dense
sets. That observation is proved here from Mathlib's `IsNowhereDense.closure`, so the proof does not depend on
any other item. The set `C₀` is the named object of item 22.S.eventually_constant_c0
(`eventuallyConstantFunctions`), imported for its definition only. The notions used are the glossary's
`IsBaireMeagre`, `IsFSigma` and Mathlib's `IsGδ`. A co-meagre set is read as a set whose complement is meagre;
the glossary has no separate name for it, so it is written as `IsBaireMeagre Bᶜ`. No glossary notion used here
drops a condition the item relies on, and no convention or degenerate-case hypothesis is added. Each claim is a
separate theorem.

Not formalized: none. The item has no deferred parts.
-/

namespace Halbeisen

open Set

/-- The sets `{f | f i = c for all i ≥ n}` used to cover `C₀`: for each start `n` and value `c`, the functions
that take the value `c` on the tail `{i | n ≤ i}`. Each is closed and nowhere dense. -/
private def tailConstantAt (n c : ℕ) : Set (ℕ → ℕ) :=
  {f | ∀ i, n ≤ i → f i = c}

private lemma isClosed_tailConstantAt (n c : ℕ) : IsClosed (tailConstantAt n c) := by
  have h : tailConstantAt n c = ⋂ i, ⋂ (_ : n ≤ i), {f : ℕ → ℕ | f i = c} := by
    ext f
    simp [tailConstantAt]
  rw [h]
  exact isClosed_iInter fun i => isClosed_iInter fun _ =>
    isClosed_eq (continuous_apply i) continuous_const

/-- An open set that is contained in `tailConstantAt n c` is empty. -/
private lemma not_subset_tailConstantAt {V : Set (ℕ → ℕ)} (hV : IsOpen V) (hne : V.Nonempty) (n c : ℕ) :
    ¬ V ⊆ tailConstantAt n c := by
  obtain ⟨f, hf⟩ := hne
  intro hsub
  have hmem : V ∈ nhds f := hV.mem_nhds hf
  rw [nhds_pi, Filter.mem_pi] at hmem
  obtain ⟨I, hI, t, ht, hIt⟩ := hmem
  obtain ⟨K, hK⟩ := hI.bddAbove
  -- The position `n + K + 1` lies beyond every coordinate constrained by the basic neighbourhood.
  let g : ℕ → ℕ := Function.update f (n + K + 1) (c + 1)
  have hgI : g ∈ I.pi t := by
    refine Set.mem_pi.2 fun i hi => ?_
    have hne' : i ≠ n + K + 1 := by
      have := hK hi
      omega
    show Function.update f (n + K + 1) (c + 1) i ∈ t i
    rw [Function.update_of_ne hne']
    exact mem_of_mem_nhds (ht i)
  have hgV : g ∈ V := hIt hgI
  have hgF : ∀ i, n ≤ i → g i = c := hsub hgV
  have h2 := hgF (n + K + 1) (by omega)
  simp only [g, Function.update_self] at h2
  omega

private lemma isNowhereDenseSet_tailConstantAt (n c : ℕ) : IsNowhereDenseSet (tailConstantAt n c) := by
  rw [isNowhereDenseSet_iff]
  unfold IsNowhereDense
  rw [(isClosed_tailConstantAt n c).closure_eq, eq_empty_iff_forall_notMem]
  intro x hx
  exact not_subset_tailConstantAt isOpen_interior ⟨x, hx⟩ n c interior_subset

/-- Halbeisen 22.S.meagre_consequences. The set `C₀` of eventually constant functions is meagre in the Baire
space. -/
theorem eventuallyConstantFunctions_isBaireMeagre : IsBaireMeagre eventuallyConstantFunctions := by
  refine ⟨range fun p : ℕ × ℕ => tailConstantAt p.1 p.2, ?_, countable_range _, ?_⟩
  · rintro _ ⟨⟨n, c⟩, rfl⟩
    exact isNowhereDenseSet_tailConstantAt n c
  · intro f hf
    have hf' : ∃ n : ℕ, ∀ i j : ℕ, n ≤ i → n ≤ j → f i = f j := hf
    obtain ⟨n, hn⟩ := hf'
    refine ⟨tailConstantAt n (f n), ⟨(n, f n), rfl⟩, fun i hi => hn i n hi le_rfl⟩

/-- Every meagre subset of the Baire space is covered by a countable family of closed nowhere dense sets. -/
private lemma exists_closed_nowhere_dense_cover (A : Set (ℕ → ℕ)) (hA : IsBaireMeagre A) :
    ∃ T : Set (Set (ℕ → ℕ)), T.Countable ∧ (∀ t ∈ T, IsBaireClosed t) ∧
      (∀ t ∈ T, IsNowhereDenseSet t) ∧ A ⊆ ⋃₀ T := by
  obtain ⟨S, hN, hC, hAS⟩ := hA
  refine ⟨closure '' S, hC.image closure, ?_, ?_, ?_⟩
  · rintro _ ⟨N, -, rfl⟩
    exact (isBaireClosed_iff_isClosed _).2 isClosed_closure
  · rintro _ ⟨N, hNS, rfl⟩
    exact (isNowhereDenseSet_iff _).2 (((isNowhereDenseSet_iff N).1 (hN N hNS)).closure)
  · intro x hx
    obtain ⟨N, hNS, hxN⟩ := hAS hx
    exact ⟨closure N, ⟨N, hNS, rfl⟩, subset_closure hxN⟩

/-- Halbeisen 22.S.meagre_consequences. Every meagre subset of the Baire space is contained in a meagre `F_σ`
subset of the Baire space. -/
theorem exists_meagre_fSigma_superset (A : Set (ℕ → ℕ)) (hA : IsBaireMeagre A) :
    ∃ B : Set (ℕ → ℕ), A ⊆ B ∧ IsBaireMeagre B ∧ IsFSigma B := by
  obtain ⟨T, hTc, hTclosed, hTnd, hAT⟩ := exists_closed_nowhere_dense_cover A hA
  exact ⟨⋃₀ T, hAT, ⟨T, hTnd, hTc, subset_rfl⟩, ⟨T, hTclosed, hTc, rfl⟩⟩

/-- Halbeisen 22.S.meagre_consequences. The complement of a meagre subset of the Baire space contains a `G_δ`
set whose complement is meagre, that is, a co-meagre `G_δ` set. -/
theorem exists_coMeagre_gDelta_subset_compl (A : Set (ℕ → ℕ)) (hA : IsBaireMeagre A) :
    ∃ B : Set (ℕ → ℕ), B ⊆ Aᶜ ∧ IsGδ B ∧ IsBaireMeagre Bᶜ := by
  obtain ⟨T, hTc, hTclosed, hTnd, hAT⟩ := exists_closed_nowhere_dense_cover A hA
  refine ⟨(⋃₀ T)ᶜ, compl_subset_compl.2 hAT, ?_, ?_⟩
  · exact (isFSigma_iff_isGδ_compl _).1 ⟨T, hTclosed, hTc, rfl⟩
  · rw [compl_compl]
    exact ⟨T, hTnd, hTc, subset_rfl⟩

end Halbeisen

end S_meagre_consequences

section I22_3

/-!
## Halbeisen 22.3: Baire category theorem for the Baire space

The item has two claims. The first says that a countable intersection of open dense subsets of the
Baire space `ω^ω` is dense. We state it for a family indexed by an arbitrary countable type, since the
book's "countably many" includes finitely many; the book's proof uses a sequence indexed by `ω`, which is
the case of `ℕ`. The second claim, stated in the book as a consequence, says that the complement of a
meagre subset of `ω^ω` is dense. Both use the Chapter 22 glossary: the book's open and meagre sets
(`IsBaireOpen`, `IsBaireMeagre`) and density at `ℕ → ℕ` (`IsDenseSet`, Chapter 10). No hypothesis is
added. An empty family has the whole space as its intersection, which is dense, so no degenerate case
needs a side condition. The Mathlib counterpart of the first claim is `dense_iInter_of_isOpen`, which is
stated for arbitrary topological spaces; the proof below transfers the book's notions to Mathlib's and
applies it. The second claim is proved from Mathlib's residual sets, which are dense in a Baire space.
-/

namespace Halbeisen

open Set

universe u

/-- Halbeisen 22.3. For a countable family of open dense subsets of the Baire space, their
intersection is dense in the Baire space. -/
theorem isDenseSet_iInter_of_isBaireOpen_of_isDenseSet {ι : Type u} [Countable ι]
    (D : ι → Set (ℕ → ℕ)) (hopen : ∀ i, IsBaireOpen (D i)) (hdense : ∀ i, IsDenseSet (D i)) :
    IsDenseSet (⋂ i, D i) := by
  have hopen' : ∀ i, IsOpen (D i) := fun i => (isBaireOpen_iff_isOpen _).1 (hopen i)
  have hdense' : ∀ i, Dense (D i) := fun i => (isDenseSet_iff _).1 (hdense i)
  exact (isDenseSet_iff _).2 (dense_iInter_of_isOpen hopen' hdense')

/-- Halbeisen 22.3 (the consequence stated with the theorem). The complement of a meagre subset of the
Baire space is dense in the Baire space. -/
theorem isDenseSet_compl_of_isBaireMeagre {A : Set (ℕ → ℕ)} (hA : IsBaireMeagre A) :
    IsDenseSet Aᶜ := by
  have hm : IsMeagre A := (isMeagreSet_iff A).1 ((isBaireMeagre_iff_isMeagreSet A).1 hA)
  exact (isDenseSet_iff _).2 (dense_of_mem_residual hm)

end Halbeisen

end I22_3

section S_meagre_ideal

/-!
## Halbeisen 22.S.meagre_ideal: the meagre sets of the Baire space form an ideal covering it by c sets

The item makes several claims about the family `meagreSets` of meagre subsets of the Baire space `ℕ → ℕ`, the
glossary's `IsBaireMeagre` family. The first two say that subsets of meagre sets are meagre and that countable
unions of meagre sets are meagre; from these the item concludes that the family is an ideal on the power set of
the Baire space, stated with Chapter 6's notion of an ideal of a Boolean algebra (which also asks that the whole
space is not in the family). The third says that the whole space is
not meagre; the book derives this from the Baire Category Theorem 22.3, which is imported here from that item's
file for the proof of the statement. The fourth says that every singleton is meagre,
and the fifth says that the whole space is covered by `𝔠` meagre sets. The glossary notions used are
`IsBaireMeagre`, `meagreSets`, `IsBooleanIdeal` and `Cardinal.continuum`; no notion used here drops a condition
the item relies on. Each claim is a separate theorem.

The fifth claim is read as a covering family of exactly `𝔠` meagre sets, the reading the book's singleton
argument provides. The weaker reading, a covering family of at most `𝔠` meagre sets, is a consequence of it, so
the strong form is the one stated. No degenerate-case hypothesis is added.

Not formalized: none. The item has no deferred parts.
-/

namespace Halbeisen

open Set

/-- A meagre set of the Baire space in the book's containment form is meagre in Mathlib's sense. -/
private theorem isMeagre_of_isBaireMeagre {A : Set (ℕ → ℕ)} (h : IsBaireMeagre A) : IsMeagre A :=
  (isMeagreSet_iff A).1 ((isBaireMeagre_iff_isMeagreSet A).1 h)

/-- Mathlib's meagre sets of the Baire space are meagre in the book's containment form. -/
private theorem isBaireMeagre_of_isMeagre {A : Set (ℕ → ℕ)} (h : IsMeagre A) : IsBaireMeagre A :=
  (isBaireMeagre_iff_isMeagreSet A).2 ((isMeagreSet_iff A).2 h)

/-- The singleton `{f}` of the Baire space is not open: a neighbourhood of `f` in the product topology
restricts only finitely many coordinates, so changing a coordinate beyond them gives another point of it. -/
private theorem not_isOpen_singleton_baire (f : ℕ → ℕ) : ¬ IsOpen ({f} : Set (ℕ → ℕ)) := by
  intro h
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 h f rfl
  set N : ℕ := I.sup id + 1 with hN
  set g : ℕ → ℕ := Function.update f N (f N + 1) with hg
  have hmem : g ∈ (I : Set ℕ).pi u := by
    intro a ha
    have haN : a < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) ha)
    have hga : g a = f a := Function.update_of_ne (ne_of_lt haN) _ _
    rw [hga]
    exact (hu a ha).2
  have hgf : g = f := hsub hmem
  have hN' : g N = f N := congrFun hgf N
  rw [hg, Function.update_self] at hN'
  omega

/-- The interior of the singleton `{f}` of the Baire space is empty. -/
private theorem interior_singleton_baire (f : ℕ → ℕ) : interior ({f} : Set (ℕ → ℕ)) = ∅ := by
  by_contra hne
  obtain ⟨g, hg⟩ := Set.ne_empty_iff_nonempty.1 hne
  have hgf : g = f := interior_subset hg
  apply not_isOpen_singleton_baire f
  have heq : interior ({f} : Set (ℕ → ℕ)) = {f} :=
    Set.Subset.antisymm interior_subset fun x hx => by
      rw [Set.mem_singleton_iff.1 hx]
      exact hgf ▸ hg
  rw [← heq]
  exact isOpen_interior

/-- The whole Baire space is not meagre, by the Baire Category Theorem 22.3 (`isDenseSet_compl_of_isBaireMeagre`):
the complement of a meagre set is dense, and the complement of the whole space is empty. -/
private theorem univ_not_mem_meagreSets_aux : (Set.univ : Set (ℕ → ℕ)) ∉ meagreSets := by
  intro h
  have hd : IsDenseSet (Set.univ : Set (ℕ → ℕ))ᶜ := isDenseSet_compl_of_isBaireMeagre h
  rw [compl_univ] at hd
  exact Set.not_nonempty_empty ((isDenseSet_iff _).1 hd).nonempty

/-- Halbeisen 22.S.meagre_ideal. A subset of a meagre subset of the Baire space is meagre. -/
theorem isBaireMeagre_of_subset {A B : Set (ℕ → ℕ)} (hAB : A ⊆ B) (hB : IsBaireMeagre B) :
    IsBaireMeagre A :=
  isBaireMeagre_of_isMeagre (IsMeagre.mono hAB (isMeagre_of_isBaireMeagre hB))

/-- Halbeisen 22.S.meagre_ideal. A countable union of meagre subsets of the Baire space is meagre. -/
theorem isBaireMeagre_sUnion {S : Set (Set (ℕ → ℕ))} (hS : S.Countable)
    (hA : ∀ A ∈ S, IsBaireMeagre A) : IsBaireMeagre (⋃₀ S) := by
  refine isBaireMeagre_of_isMeagre ?_
  rw [Set.sUnion_eq_biUnion]
  exact isMeagre_biUnion hS fun A hA' => isMeagre_of_isBaireMeagre (hA A hA')

/-- Halbeisen 22.S.meagre_ideal. The family `meagreSets` of meagre subsets of the Baire space is an ideal on the
power set of the Baire space, in the sense of Chapter 6 (`IsBooleanIdeal` on the Boolean algebra
`Set (ℕ → ℕ)`; this notion includes that the whole space is not in the family). -/
theorem meagreSets_isIdeal : IsBooleanIdeal meagreSets := by
  refine ⟨⟨∅, isBaireMeagre_of_isMeagre IsMeagre.empty⟩, isBaireMeagre_of_isMeagre IsMeagre.empty,
    univ_not_mem_meagreSets_aux, ?_, ?_⟩
  · intro u hu v hv
    have h := isBaireMeagre_sUnion (S := {u, v}) (Set.toFinite _).countable (by
      rintro A (rfl | rfl)
      · exact hu
      · exact hv)
    rw [Set.sUnion_pair] at h
    exact h
  · intro w u hu
    exact isBaireMeagre_of_subset inter_subset_right hu

/-- Halbeisen 22.S.meagre_ideal. The Baire space is not meagre; this is the Baire Category Theorem 22.3. -/
theorem univ_not_mem_meagreSets : (Set.univ : Set (ℕ → ℕ)) ∉ meagreSets :=
  univ_not_mem_meagreSets_aux

/-- Halbeisen 22.S.meagre_ideal. Every singleton of the Baire space is meagre. -/
theorem singleton_mem_meagreSets (f : ℕ → ℕ) : ({f} : Set (ℕ → ℕ)) ∈ meagreSets := by
  refine isBaireMeagre_of_isMeagre (IsNowhereDense.isMeagre ?_)
  exact (isClosed_singleton.isNowhereDense_iff).2 (interior_singleton_baire f)

/-- Halbeisen 22.S.meagre_ideal. The Baire space can be covered by `𝔠` meagre subsets of itself: there is a
family of exactly `𝔠` meagre sets whose union is the whole space. -/
theorem exists_cover_by_continuum_meagreSets :
    ∃ C : Set (Set (ℕ → ℕ)), C ⊆ meagreSets ∧ ⋃₀ C = Set.univ ∧
      Cardinal.mk C = Cardinal.continuum := by
  refine ⟨Set.range fun f : ℕ → ℕ => ({f} : Set (ℕ → ℕ)), ?_, ?_, ?_⟩
  · rintro _ ⟨f, rfl⟩
    exact singleton_mem_meagreSets f
  · ext x
    simp only [Set.mem_sUnion, Set.mem_range, Set.mem_univ, iff_true]
    exact ⟨{x}, ⟨x, rfl⟩, Set.mem_singleton x⟩
  · have hinj : Function.Injective fun f : ℕ → ℕ => ({f} : Set (ℕ → ℕ)) :=
      fun a b h => Set.singleton_injective h
    have h1 := Cardinal.mk_range_eq_of_injective hinj
    rw [Cardinal.lift_id, Cardinal.lift_id] at h1
    rw [h1, Cardinal.mk_arrow]
    simp [Cardinal.aleph0_power_aleph0]

end Halbeisen

end S_meagre_ideal

section S_cov_bounds_continuum

/-!
## Halbeisen 22.S.cov_bounds_continuum: bounds on the covering number of the meagre sets

The item bounds the covering number `cov(M)` of the meagre sets of the Baire space between `ω₁` and
the continuum `𝔠`. It has two claims, stated here as two theorems about the glossary's `covMeagre`
(Chapter 14's definition, used by Chapter 22 as `cov(M)`, with the bridge `covMeagre_eq_meagreSets`).
The lower bound rests on the fact that a countable union of meagre sets is meagre, which the book
treats as evident; the upper bound rests on covering the Baire space by the singletons, one for each
point. Both claims are in the book's form, and no hypothesis is added: the covering family of
singletons is nonempty, so the infimum defining `cov(M)` is not a junk value.

Claims listed as deferred: none.
-/

namespace Halbeisen

/-- Halbeisen 22.S.cov_bounds_continuum. The covering number of the meagre sets is at least `ω₁`. -/
theorem aleph_one_le_covMeagre : Cardinal.aleph 1 ≤ covMeagre := by
  obtain ⟨C₀, hC₀, hU₀⟩ := covMeagre_exists_witness
  unfold covMeagre
  refine le_csInf ⟨_, C₀, hC₀, hU₀, rfl⟩ ?_
  rintro κ ⟨C, hC, hU, rfl⟩
  by_contra h
  rw [not_le, Cardinal.lt_aleph_one_iff] at h
  have hcount : C.Countable := Cardinal.mk_le_aleph0_iff.1 h
  have hmeagre : IsMeagre (⋃₀ C) := by
    rw [Set.sUnion_eq_biUnion]
    exact isMeagre_biUnion hcount fun c hc => hC c hc
  rw [hU] at hmeagre
  exact not_isMeagre_of_isOpen isOpen_univ Set.univ_nonempty hmeagre

/-- Halbeisen 22.S.cov_bounds_continuum. The covering number of the meagre sets is at most the
continuum. -/
theorem covMeagre_le_continuum : covMeagre ≤ Cardinal.continuum := by
  have hcard : Cardinal.mk (ℕ → ℕ) = Cardinal.continuum := by
    have hpow : Cardinal.mk (ℕ → ℕ) = Cardinal.mk ℕ ^ Cardinal.mk ℕ := (Cardinal.power_def ℕ ℕ).symm
    rw [hpow, Cardinal.mk_nat, Cardinal.aleph0_power_aleph0]
  refine (covMeagre_le_of_witness (C := Set.range fun f : ℕ → ℕ => ({f} : Set (ℕ → ℕ)))
    ?_ ?_).trans ?_
  · rintro _ ⟨f, rfl⟩
    exact isMeagre_singleton_baire f
  · exact Set.eq_univ_of_forall fun f => ⟨{f}, ⟨f, rfl⟩, rfl⟩
  · exact Cardinal.mk_range_le.trans hcard.le

end Halbeisen

end S_cov_bounds_continuum

section I22_4

/-!
## Halbeisen 22.4: the pseudo-intersection number is at most the covering number of the meagre sets

The item has one claim: the pseudo-intersection number `𝔭` is at most `cov(𝓜)`, the least number of
meagre subsets of the Baire space that cover it. The statement uses the glossary's `pseudoIntersectionNumber`
(Chapter 9) and `covMeagre` (Chapter 22, with the bridge `covMeagre_eq_meagreSets` to the book's form),
and it is stated as the book states it, with no hypothesis added.

The proof follows the book. A covering family of meagre sets of size below `𝔭` yields a family of fewer
than `𝔭` open dense sets whose intersection avoids the cover. Any such family below `𝔭` has nonempty
intersection: each finite sequence `s` gets a pseudo-intersection `x_s` of the sets that the open dense
sets pick out below `s` (the sets are coded by natural numbers through a fixed bijection of the finite
sequences), a single function dominates the finite bounds that these pseudo-intersections need, and the
open dense sets built from `x_s` and the dominating function are dense by the Baire category theorem.
The domination step is proved directly from the pseudo-intersection number, as a lemma of its own.
-/

namespace Halbeisen

open Set Cardinal

/-! ### Coding finite sequences and the sets `Z_s(D)` -/

/-- A fixed bijection between finite sequences of natural numbers and natural numbers. -/
private def nu : List ℕ ≃ ℕ := Denumerable.eqv (List ℕ)

/-- For a finite sequence `s` and a set `D` of functions, the codes of the finite sequences `t` extending
`s` whose basic open set lies inside `D`. -/
private def Zset (s : List ℕ) (D : Set (ℕ → ℕ)) : Set ℕ :=
  {m | ∃ t : List ℕ, nu t = m ∧ s <+: t ∧ baireBasicOpen t ⊆ D}

private lemma Zset_mono {s : List ℕ} {D D' : Set (ℕ → ℕ)} (h : D ⊆ D') : Zset s D ⊆ Zset s D' := by
  rintro m ⟨t, ht, hst, hsub⟩
  exact ⟨t, ht, hst, hsub.trans h⟩

private lemma basic_nonempty (s : List ℕ) : (baireBasicOpen s).Nonempty :=
  ⟨fun i => s.getD i 0, fun _ _ => rfl⟩

/-- A function in the basic open set of a finite sequence `u` has the initial segment `u` of every
longer initial segment of itself. -/
private lemma prefix_of_mem {u : List ℕ} {x : ℕ → ℕ} (h : x ∈ baireBasicOpen u) (M : ℕ)
    (hM : u.length ≤ M) : u <+: (List.range M).map x := by
  have hx : ∀ i, i < u.length → x i = u.getD i 0 := fun i hi => h i hi
  rw [List.prefix_iff_eq_take]
  apply List.ext_getElem
  · simp only [List.length_take, List.length_map, List.length_range]
    omega
  · intro i h1 h2
    simp only [List.getElem_take, List.getElem_map, List.getElem_range]
    rw [hx i h1, List.getD_eq_getElem _ _ h1]

/-- The set `Z_s(D)` is infinite when `D` is open dense. -/
private lemma Zset_infinite (s : List ℕ) {D : Set (ℕ → ℕ)} (hD : IsOpen D) (hd : Dense D) :
    (Zset s D).Infinite := by
  obtain ⟨x, hxD, hxs⟩ := hd.exists_mem_open (isOpen_baireBasicOpen s) (basic_nonempty s)
  obtain ⟨𝒮, h𝒮⟩ := (isBaireOpen_iff_isOpen D).2 hD
  rw [h𝒮] at hxD
  obtain ⟨u, hu𝒮, hxu⟩ := Set.mem_iUnion₂.1 hxD
  have huD : baireBasicOpen u ⊆ D := by
    rw [h𝒮]
    exact fun y hy => Set.mem_iUnion₂.2 ⟨u, hu𝒮, hy⟩
  obtain ⟨M0, hM0u, hM0s⟩ : ∃ M0 : ℕ, u.length ≤ M0 ∧ s.length ≤ M0 :=
    ⟨max u.length s.length, le_max_left _ _, le_max_right _ _⟩
  let T : ℕ → List ℕ := fun k => (List.range (M0 + k)).map x
  have hTlen : ∀ k, (T k).length = M0 + k := fun k => by simp [T]
  refine Set.infinite_of_injective_forall_mem (f := fun k => nu (T k)) ?_ ?_
  · intro a b hab
    have h1 : T a = T b := nu.injective hab
    have h2 := congrArg List.length h1
    rw [hTlen, hTlen] at h2
    omega
  · intro k
    refine ⟨T k, rfl, prefix_of_mem hxs _ (by omega), ?_⟩
    exact (baireBasicOpen_subset_of_prefix (prefix_of_mem hxu _ (by omega))).trans huD

/-! ### Domination from the pseudo-intersection number -/

private lemma aleph0_lt_pseudo : ℵ₀ < pseudoIntersectionNumber :=
  lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one aleph_one_le_pseudoIntersectionNumber

/-- Any family of functions of size below `𝔭` is eventually dominated by a single function. -/
private lemma exists_dominating {G : Set (ℕ → ℕ)} (hG : #G < pseudoIntersectionNumber) :
    ∃ f : ℕ → ℕ, ∀ g ∈ G, EventuallyLT g f := by
  classical
  let col : ℕ → ℕ := fun x => (Nat.unpair x).1
  let val : ℕ → ℕ := fun x => (Nat.unpair x).2
  let gs : (ℕ → ℕ) → ℕ → ℕ := fun g k => (Finset.range (k + 1)).sup g
  let A : (ℕ → ℕ) → Set ℕ := fun g => {x | gs g (col x) < val x}
  let C : ℕ → Set ℕ := fun j => {x | j ≤ col x}
  let F : Set (Set ℕ) := (fun g => A g) '' G ∪ Set.range C
  let Q : Set ℕ → Prop := fun S =>
    ∃ J : ℕ, ∃ K : ℕ → ℕ, ∀ n, J ≤ n → ∀ m, K n < m → Nat.pair n m ∈ S
  have hcol : ∀ n m, col (Nat.pair n m) = n := fun n m => by simp [col]
  have hval : ∀ n m, val (Nat.pair n m) = m := fun n m => by simp [val]
  have Q_A : ∀ g, Q (A g) := fun g => ⟨0, gs g, fun n _ m hm => by
    show gs g (col (Nat.pair n m)) < val (Nat.pair n m)
    rw [hcol, hval]
    exact hm⟩
  have Q_C : ∀ j, Q (C j) := fun j => ⟨j, fun _ => 0, fun n hn m _ => by
    show j ≤ col (Nat.pair n m)
    rw [hcol]
    exact hn⟩
  have Q_univ : Q univ := ⟨0, fun _ => 0, fun _ _ _ _ => trivial⟩
  have Q_inter : ∀ S T, Q S → Q T → Q (S ∩ T) := by
    rintro S T ⟨J1, K1, h1⟩ ⟨J2, K2, h2⟩
    refine ⟨max J1 J2, fun n => max (K1 n) (K2 n), fun n hn m hm => ⟨?_, ?_⟩⟩
    · exact h1 n (le_trans (le_max_left _ _) hn) m (lt_of_le_of_lt (le_max_left _ _) hm)
    · exact h2 n (le_trans (le_max_right _ _) hn) m (lt_of_le_of_lt (le_max_right _ _) hm)
  have Qmem : ∀ x ∈ F, Q x := by
    rintro x (⟨g, -, rfl⟩ | ⟨j, rfl⟩)
    · exact Q_A g
    · exact Q_C j
  have Q_fin : ∀ H : Finset (Set ℕ), (↑H : Set (Set ℕ)) ⊆ F → Q (⋂ x ∈ H, x) := by
    intro H
    induction H using Finset.induction_on with
    | empty => intro _; simpa using Q_univ
    | insert a H ha ih =>
      intro hH
      have haF : a ∈ F := hH (by simp)
      have hHF : (↑H : Set (Set ℕ)) ⊆ F := fun y hy => hH (by simp [hy])
      rw [Finset.set_biInter_insert]
      exact Q_inter _ _ (Qmem a haF) (ih hHF)
  have Q_inf : ∀ S, Q S → S.Infinite := by
    rintro S ⟨J, K, h⟩
    refine Set.infinite_of_injective_forall_mem
      (f := fun n : ℕ => Nat.pair (n + J) (K (n + J) + 1)) ?_ ?_
    · intro a b hab
      dsimp only at hab
      have := (Nat.pair_eq_pair.1 hab).1
      omega
    · intro n
      exact h (n + J) (by omega) _ (by omega)
  have hsfip : HasSFIP F := fun H hH => Q_inf _ (Q_fin H hH)
  have hFsub : F ⊆ infSubsets (Set.univ : Set ℕ) := fun x hx =>
    (mem_infSubsets_nat _ _).2 ⟨subset_univ _, Q_inf x (Qmem x hx)⟩
  have hFcard : #F < pseudoIntersectionNumber := by
    have h1 : #F ≤ #((fun g => A g) '' G) + #(Set.range C) := Cardinal.mk_union_le _ _
    have h2 : #((fun g => A g) '' G) ≤ #G := Cardinal.mk_image_le
    have h3 : #(Set.range C) ≤ ℵ₀ := Cardinal.mk_range_le.trans (le_of_eq Cardinal.mk_nat)
    have h4 : #G + ℵ₀ < pseudoIntersectionNumber :=
      Cardinal.add_lt_of_lt aleph0_lt_pseudo.le hG aleph0_lt_pseudo
    exact lt_of_le_of_lt (h1.trans (add_le_add h2 h3)) h4
  have hPI : HasPseudoIntersection F := by
    by_contra hnp
    exact absurd (pseudoIntersectionNumber_le_of_witness hFsub hsfip hnp) (not_le.2 hFcard)
  obtain ⟨X, hXinf, hXsub⟩ := hPI
  have hcolX : ∀ n, ∃ x ∈ X, n ≤ col x := by
    intro n
    by_contra hno
    push Not at hno
    have hfin : (X \ C n).Finite := hXsub _ (Or.inr ⟨n, rfl⟩)
    apply hXinf
    refine hfin.subset ?_
    intro x hx
    refine ⟨hx, ?_⟩
    intro hC
    exact absurd (hC : n ≤ col x) (not_le.2 (hno x hx))
  choose sel hselX hseln using hcolX
  refine ⟨fun n => val (sel n), fun g hg => ?_⟩
  have hAF : A g ∈ F := Or.inl ⟨g, hg, rfl⟩
  have hfin : (X \ A g).Finite := hXsub _ hAF
  obtain ⟨M, hM⟩ := (hfin.image col).bddAbove
  refine ⟨M + 1, fun n hn => ?_⟩
  have hmem : sel n ∈ A g := by
    by_contra hnot
    have hle : col (sel n) ≤ M := hM (Set.mem_image_of_mem col ⟨hselX n, hnot⟩)
    have := hseln n
    omega
  have h3 : gs g (col (sel n)) < val (sel n) := hmem
  have h1 : g n ≤ gs g n :=
    Finset.le_sup (f := g) (Finset.mem_range.2 (Nat.lt_succ_self n))
  have h2 : gs g n ≤ gs g (col (sel n)) :=
    Finset.sup_mono (Finset.range_mono (by have := hseln n; omega))
  show g n < val (sel n)
  omega

/-! ### The core: fewer than `𝔭` open dense sets have nonempty intersection -/

private lemma core_I22_4 {ι : Type} (D : ι → Set (ℕ → ℕ)) (hι : #ι < pseudoIntersectionNumber)
    (hopen : ∀ i, IsOpen (D i)) (hdense : ∀ i, Dense (D i)) : (⋂ i, D i).Nonempty := by
  classical
  rcases isEmpty_or_nonempty ι with hE | hne
  · exact ⟨fun _ => 0, by simp⟩
  have := hne
  let i0 : ι := Classical.arbitrary ι
  -- Step 1: for each finite sequence, a pseudo-intersection of the sets `Z_s(D_i)`.
  have hpi : ∀ s : List ℕ, ∃ X : Set ℕ, X.Infinite ∧ ∀ i, AlmostSubset X (Zset s (D i)) := by
    intro s
    let F : Set (Set ℕ) := Set.range (fun i => Zset s (D i))
    have key : ∀ H : Finset (Set ℕ), (↑H : Set (Set ℕ)) ⊆ F →
        ∃ E : Set (ℕ → ℕ), IsOpen E ∧ Dense E ∧ Zset s E ⊆ ⋂ x ∈ H, x := by
      intro H
      induction H using Finset.induction_on with
      | empty => intro _; exact ⟨univ, isOpen_univ, dense_univ, fun m _ => by simp⟩
      | insert a H ha ih =>
        intro hH
        have haF : a ∈ F := hH (by simp)
        have hHF : (↑H : Set (Set ℕ)) ⊆ F := fun y hy => hH (by simp [hy])
        obtain ⟨E, hEo, hEd, hEs⟩ := ih hHF
        obtain ⟨i, rfl⟩ := haF
        refine ⟨E ∩ D i, hEo.inter (hopen i), hEd.inter_of_isOpen_left (hdense i) hEo, ?_⟩
        intro m hm
        rw [Finset.set_biInter_insert]
        exact ⟨Zset_mono Set.inter_subset_right hm, hEs (Zset_mono Set.inter_subset_left hm)⟩
    have hsf : HasSFIP F := fun H hH => by
      obtain ⟨E, hEo, hEd, hEs⟩ := key H hH
      exact Set.Infinite.mono hEs (Zset_infinite s hEo hEd)
    have hsub : F ⊆ infSubsets (Set.univ : Set ℕ) := by
      rintro _ ⟨i, rfl⟩
      exact (mem_infSubsets_nat _ _).2 ⟨subset_univ _, Zset_infinite s (hopen i) (hdense i)⟩
    have hcard : #F < pseudoIntersectionNumber := lt_of_le_of_lt Cardinal.mk_range_le hι
    have hPI : HasPseudoIntersection F := by
      by_contra hnp
      exact absurd (pseudoIntersectionNumber_le_of_witness hsub hsf hnp) (not_le.2 hcard)
    obtain ⟨X, hXinf, hXsub⟩ := hPI
    exact ⟨X, hXinf, fun i => hXsub _ ⟨i, rfl⟩⟩
  choose X hXinf hXsub using hpi
  -- Step 2: finite bounds witnessing `X s ⊆* Z_s(D_i)` above a point.
  have hbd : ∀ s i, ∃ k : ℕ, ∀ m ∈ X s, k ≤ m → m ∈ Zset s (D i) := by
    intro s i
    have hfin : (X s \ Zset s (D i)).Finite := hXsub s i
    obtain ⟨k, hk⟩ := hfin.bddAbove
    refine ⟨k + 1, fun m hm hkm => ?_⟩
    by_contra hno
    have := hk ⟨hm, hno⟩
    omega
  choose kb hkb using hbd
  -- Step 3: a single function dominating the bounds, indexed by natural numbers.
  let g : ι → ℕ → ℕ := fun i n => kb (nu.symm n) i
  have hGcard : #(Set.range g) < pseudoIntersectionNumber := lt_of_le_of_lt Cardinal.mk_range_le hι
  obtain ⟨f, hf⟩ := exists_dominating hGcard
  have hfg : ∀ i, EventuallyLT (g i) f := fun i => hf (g i) ⟨i, rfl⟩
  have hNb : ∀ i, ∃ N : ℕ, ∀ n, f n ≤ g i n → g i n ≤ N := by
    intro i
    obtain ⟨n₀, hn₀⟩ := hfg i
    refine ⟨(Finset.range n₀).sup (g i), fun n hn => ?_⟩
    have hlt : n < n₀ := by
      by_contra h
      have := hn₀ n (by omega)
      omega
    exact Finset.le_sup (f := g i) (Finset.mem_range.2 hlt)
  choose N hN using hNb
  -- Step 4: the open sets `U_N`, their density, and their inclusion in the given open dense sets.
  let U : ℕ → Set (ℕ → ℕ) := fun N => {x | ∃ s : List ℕ, ∃ m ∈ X s,
    f (nu s) ≤ m ∧ N < m ∧ x ∈ baireBasicOpen (nu.symm m)}
  have hUopen : ∀ N, IsOpen (U N) := by
    intro N
    refine (isBaireOpen_iff_isOpen _).1 ⟨{t | ∃ s : List ℕ, ∃ m ∈ X s,
      f (nu s) ≤ m ∧ N < m ∧ nu.symm m = t}, ?_⟩
    ext x
    constructor
    · rintro ⟨s, m, hm, h1, h2, hx⟩
      exact Set.mem_iUnion₂.2 ⟨nu.symm m, ⟨s, m, hm, h1, h2, rfl⟩, hx⟩
    · intro hx
      obtain ⟨t, ht, hxt⟩ := Set.mem_iUnion₂.1 hx
      obtain ⟨s, m, hm, h1, h2, rfl⟩ := ht
      exact ⟨s, m, hm, h1, h2, hxt⟩
  have hUdense : ∀ N, Dense (U N) := by
    intro N
    rw [dense_iff_inter_open]
    intro V hV ⟨p, hp⟩
    obtain ⟨𝒮, h𝒮⟩ := (isBaireOpen_iff_isOpen V).2 hV
    rw [h𝒮] at hp
    obtain ⟨u, hu, hpu⟩ := Set.mem_iUnion₂.1 hp
    have huV : baireBasicOpen u ⊆ V := by
      rw [h𝒮]
      exact fun y hy => Set.mem_iUnion₂.2 ⟨u, hu, hy⟩
    obtain ⟨m, hmX, hmlt⟩ := (hXinf u).exists_gt (kb u i0 + f (nu u) + N)
    obtain ⟨t, htm, hut, htsub⟩ := hkb u i0 m hmX (by omega)
    have hnt : nu.symm m = t := by
      rw [← htm]
      exact nu.symm_apply_apply t
    obtain ⟨x, hx⟩ := basic_nonempty t
    have hxu : x ∈ baireBasicOpen u := (baireBasicOpen_subset_of_prefix hut) hx
    have hxU : x ∈ U N := by
      refine ⟨u, m, hmX, by omega, by omega, ?_⟩
      rw [hnt]
      exact hx
    exact ⟨x, huV hxu, hxU⟩
  have hUsub : ∀ i, U (N i) ⊆ D i := by
    intro i x hx
    obtain ⟨s, m, hm, h1, h2, hxt⟩ := hx
    have hgs : g i (nu s) = kb s i := by simp only [g, Equiv.symm_apply_apply]
    have hk : kb s i ≤ m := by
      by_contra hlt
      have hlt' : m < g i (nu s) := by rw [hgs]; omega
      have := hN i (nu s) (by omega)
      omega
    obtain ⟨t', ht'm, _, hsub'⟩ := hkb s i m hm hk
    have ht'eq : t' = nu.symm m := by
      rw [← ht'm, Equiv.symm_apply_apply]
    rw [ht'eq] at hsub'
    exact hsub' hxt
  have hT : Dense (⋂ n : ℕ, U n) :=
    dense_iInter_of_isOpen (fun n => hUopen n) (fun n => hUdense n)
  obtain ⟨x, hx⟩ := hT.nonempty
  exact ⟨x, Set.mem_iInter.2 fun i => hUsub i (Set.mem_iInter.1 hx (N i))⟩

/-! ### The main result -/

/-- Halbeisen 22.4. The pseudo-intersection number is at most the covering number of the meagre
subsets of the Baire space. -/
theorem pseudoIntersectionNumber_le_covMeagre :
    pseudoIntersectionNumber ≤ covMeagre := by
  obtain ⟨C0, hC0, hU0⟩ := covMeagre_exists_witness
  unfold covMeagre
  refine le_csInf ⟨#C0, C0, hC0, hU0, rfl⟩ ?_
  rintro κ ⟨C, hC, hU, rfl⟩
  by_contra hlt
  push Not at hlt
  have hm : ∀ c : C, ∃ S : Set (Set (ℕ → ℕ)), (∀ N ∈ S, IsNowhereDenseSet N) ∧ S.Countable ∧
      (c.1 : Set (ℕ → ℕ)) = ⋃₀ S :=
    fun c => (isMeagreSet_iff _).2 (hC c.1 c.2)
  choose S hSnd hScount hSeq using hm
  have hO : ∀ p : (Σ c : C, ↥(S c)), ∃ O : Set (ℕ → ℕ), IsOpen O ∧ Dense O ∧
      O ⊆ (p.2.1)ᶜ := by
    intro p
    obtain ⟨O, hOo, hOd, hOs⟩ := hSnd p.1 p.2.1 p.2.2
    exact ⟨O, hOo, (isDenseSet_iff O).1 hOd, hOs⟩
  choose O hOo hOd hOs using hO
  have hι : #(Σ c : C, ↥(S c)) < pseudoIntersectionNumber := by
    rw [Cardinal.mk_sigma]
    have h1 : Cardinal.sum (fun c : C => #(↥(S c))) ≤
        Cardinal.sum (fun _ : C => ℵ₀) :=
      Cardinal.sum_le_sum _ _ (fun c => Cardinal.mk_le_aleph0_iff.2 (hScount c))
    refine lt_of_le_of_lt h1 ?_
    rw [Cardinal.sum_const]
    simp only [Cardinal.lift_id]
    exact Cardinal.mul_lt_of_lt aleph0_lt_pseudo.le hlt aleph0_lt_pseudo
  obtain ⟨x, hx⟩ := core_I22_4 (fun p => O p) hι (fun p => hOo p) (fun p => hOd p)
  have hxU : x ∈ ⋃₀ C := by
    rw [hU]
    exact Set.mem_univ x
  obtain ⟨c, hc, hxc⟩ := Set.mem_sUnion.1 hxU
  have hxS : x ∈ ⋃₀ S ⟨c, hc⟩ := by
    rw [← hSeq ⟨c, hc⟩]
    exact hxc
  obtain ⟨N, hN, hxN⟩ := Set.mem_sUnion.1 hxS
  have hxO := Set.mem_iInter.1 hx ⟨⟨c, hc⟩, ⟨N, hN⟩⟩
  exact hOs ⟨⟨c, hc⟩, ⟨N, hN⟩⟩ hxO hxN

end Halbeisen

end I22_4

section S_every_open_dense_is_coded

/-!
## Halbeisen 22.S.every_open_dense_is_coded: every open dense set of the Baire space has a dense code

The item states that every open dense subset `𝒪` of the Baire space `ℕ → ℕ` is the associated open set of some
dense set `D` of Cohen conditions, so that `D` is a code for `𝒪`. The statement is the glossary's
`IsCodeOfOpenDense`, which packages the two requirements: `D` is dense in Cohen forcing (Mathlib's `IsCofinal`
for the order of finite sequences) and `𝒪(D) = 𝒪`. The hypotheses that `𝒪` is open and dense in the Baire
space are the book's. Nothing in this item is deferred, and no degenerate-case hypothesis is added.
-/

namespace Halbeisen

open Set

/-- A function extending a finite sequence `s` has `s` as an initial segment of every longer truncation. -/
private theorem initial_prefix_of_range_map {s : List ℕ} {f : ℕ → ℕ} (hf : InitialSegmentOf s f) {N : ℕ}
    (hN : s.length ≤ N) : s <+: (List.range N).map f := by
  rw [List.prefix_iff_eq_take]
  apply List.ext_getElem
  · simp only [List.length_take, List.length_map, List.length_range]
    omega
  · intro n h1 h2
    simp only [List.getElem_take, List.getElem_map, List.getElem_range]
    rw [hf n h1, List.getD_eq_getElem _ _ h1]

/-- Halbeisen 22.S.every_open_dense_is_coded. Every open dense subset of the Baire space is coded by a dense set
of Cohen conditions, whose associated open set it is. -/
theorem every_open_dense_is_coded (𝒪 : Set (ℕ → ℕ)) (hopen : IsBaireOpen 𝒪) (hdense : IsDenseSet 𝒪) :
    ∃ D : Set CohenSeqForcing, IsCodeOfOpenDense D 𝒪 := by
  obtain ⟨𝒮, h𝒮⟩ := hopen
  refine ⟨codedDense 𝒪, ?_⟩
  unfold IsCodeOfOpenDense
  refine ⟨?_, ?_⟩
  · -- Density: every Cohen condition extends a coded one. Pick a point of `𝒪` inside its basic open set
    -- and truncate that point far enough to lie in a basic open set contained in `𝒪`.
    intro b
    have hOb : IsBaireOpen (baireBasicOpen b.toList) := ⟨{b.toList}, by simp⟩
    have hx : (fun i : ℕ => b.toList.getD i 0) ∈ baireBasicOpen b.toList := fun i _ => rfl
    obtain ⟨y, hy𝒪, hyb⟩ := (isBaireDense_iff 𝒪).1 hdense (baireBasicOpen b.toList) hOb ⟨_, hx⟩
    have hy' := hy𝒪
    rw [h𝒮] at hy'
    obtain ⟨t, ht, hyt⟩ := Set.mem_iUnion₂.1 hy'
    set N : ℕ := b.toList.length + t.length with hN
    refine ⟨CohenSeqForcing.ofList (List.map y (List.range N)), ?_, ?_⟩
    · show baireBasicOpen (List.map y (List.range N)) ⊆ 𝒪
      have ht_pre : t <+: List.map y (List.range N) := initial_prefix_of_range_map hyt (by omega)
      intro g hg
      have hgt : g ∈ baireBasicOpen t := baireBasicOpen_subset_of_prefix ht_pre hg
      rw [h𝒮]
      exact Set.mem_iUnion₂.2 ⟨t, ht, hgt⟩
    · exact (cohen_le_iff _ _).2 (initial_prefix_of_range_map hyb (by omega))
  · -- The associated set of the coded dense set is exactly `𝒪`.
    ext x
    constructor
    · intro hx
      obtain ⟨s, hs, hxs⟩ := Set.mem_iUnion₂.1 hx
      exact (mem_codedDense_iff 𝒪 s).1 hs hxs
    · intro hx
      have hx' := hx
      rw [h𝒮] at hx'
      obtain ⟨t, ht, hxt⟩ := Set.mem_iUnion₂.1 hx'
      refine Set.mem_iUnion₂.2 ⟨CohenSeqForcing.ofList t, ?_, hxt⟩
      rw [mem_codedDense_iff]
      intro g hg
      rw [h𝒮]
      exact Set.mem_iUnion₂.2 ⟨t, ht, hg⟩

end Halbeisen

end S_every_open_dense_is_coded

section S_a_r_is_f_sigma

/-!
## Halbeisen 22.S.a_r_is_f_sigma: the sets `A_r` are `F_σ`, and every `F_σ` set is coded

This item observes that each set `A_r` coded by a real `r` is a countable union of closed sets, hence an
`F_σ` set of the Baire space, and conversely that every `F_σ` set is encoded by some real. The
statements use the glossary's `aSet` (for `A_r`), `IsFSigma`, `fSigmaSet` and `IsCodeOfFSigma`, all
relative to the two fixed bijections `h₁ : ℕ ≃ List ℕ` and `h₂ : ℕ × ℕ ≃ ℕ` of the coding.

The converse direction is formalized in two readings, both stated. The first says that some real `r`
satisfies `A = A_r`. The second says that for a representation `s` of `A` as `⋃_m ⋂_n (ω^ω \ O_{s(n,m)})`,
some real is a code of `s`; this is the book's notion of a code of an `F_σ` set, which belongs to the
representation rather than to the set alone. The item's remark is read as covering both.
-/

namespace Halbeisen

open Set

/-- A basic open set of the form `O_{[j]}` consists of the functions with value `j` at `0`. -/
private lemma mem_baireBasicOpen_singleton_iff (j : ℕ) (f : ℕ → ℕ) :
    f ∈ baireBasicOpen [j] ↔ f 0 = j := by
  simp [baireBasicOpen, InitialSegmentOf]

/-- A countable nonempty family of finite sequences can be listed as a sequence without changing the
union of the basic open sets it names. -/
private lemma exists_seq_of_cover (𝒱 : Set (List ℕ)) (hC : 𝒱.Countable) (hN : 𝒱.Nonempty) :
    ∃ g : ℕ → List ℕ, ⋃ n, baireBasicOpen (g n) = ⋃ s ∈ 𝒱, baireBasicOpen s := by
  obtain ⟨g, hg⟩ := hC.exists_eq_range hN
  refine ⟨g, ?_⟩
  subst hg
  rw [Set.biUnion_range]

/-- If the complement of `G` is covered by a countable nonempty family of basic open sets, then `G` is the
intersection of the complements of a sequence of basic open sets. -/
private lemma exists_seq_of_compl_cover (G : Set (ℕ → ℕ)) (𝒱 : Set (List ℕ)) (hC : 𝒱.Countable)
    (hN : 𝒱.Nonempty) (hG : Gᶜ = ⋃ s ∈ 𝒱, baireBasicOpen s) :
    ∃ g : ℕ → List ℕ, G = ⋂ n, (baireBasicOpen (g n))ᶜ := by
  obtain ⟨g, hg⟩ := exists_seq_of_cover 𝒱 hC hN
  refine ⟨g, ?_⟩
  rw [← Set.compl_iUnion, hg, ← hG, compl_compl]

/-- Every countable union of closed sets of the Baire space is an `F_σ` set in the representation
`⋃_m ⋂_n (ω^ω \ O_{s(n,m)})`. -/
private lemma exists_fSigma_rep {A : Set (ℕ → ℕ)} (hA : IsFSigma A) :
    ∃ s : ℕ → ℕ → List ℕ, A = fSigmaSet s := by
  obtain ⟨T, hT, hC, rfl⟩ := hA
  have hT'C : (insert ∅ T : Set (Set (ℕ → ℕ))).Countable := hC.insert ∅
  have hT'N : (insert ∅ T : Set (Set (ℕ → ℕ))).Nonempty := Set.insert_nonempty _ _
  obtain ⟨e, he⟩ := hT'C.exists_eq_range hT'N
  have hmem : ∀ i, e i ∈ (insert ∅ T : Set (Set (ℕ → ℕ))) := fun i => by
    rw [he]
    exact Set.mem_range_self i
  -- every piece `e i` has its complement covered by basic open sets
  have hcov : ∀ i, ∃ 𝒮 : Set (List ℕ), (e i)ᶜ = ⋃ s ∈ 𝒮, baireBasicOpen s := by
    intro i
    rcases Set.mem_insert_iff.1 (hmem i) with h | h
    · refine ⟨{[]}, ?_⟩
      rw [h, compl_empty]
      ext f
      simp [baireBasicOpen, InitialSegmentOf]
    · have hcl := hT _ h
      unfold IsBaireClosed IsBaireOpen at hcl
      obtain ⟨𝒮, h𝒮⟩ := hcl
      exact ⟨𝒮, h𝒮⟩
  choose 𝒮 h𝒮 using hcov
  -- the pieces `e i ∩ {f | f 0 = k}`, indexed by `m = ⟪i, k⟫`
  have hpiece : ∀ m : ℕ, ∃ g : ℕ → List ℕ,
      (e (Nat.unpair m).1 ∩ {f | f 0 = (Nat.unpair m).2}) = ⋂ n, (baireBasicOpen (g n))ᶜ := by
    intro m
    refine exists_seq_of_compl_cover _
      (𝒮 (Nat.unpair m).1 ∪ (fun j => [j]) '' {j | j ≠ (Nat.unpair m).2}) ?_ ?_ ?_
    · exact Set.Countable.union (Set.to_countable _) ((Set.to_countable _).image _)
    · exact ⟨[(Nat.unpair m).2 + 1],
        Set.mem_union_right _ (Set.mem_image_of_mem _ (by simp))⟩
    · ext f
      constructor
      · intro hf
        by_cases hfe : f ∈ e (Nat.unpair m).1
        · have hk : f 0 ≠ (Nat.unpair m).2 := fun h => hf ⟨hfe, h⟩
          refine Set.mem_iUnion₂.2 ⟨[f 0], Set.mem_union_right _ ⟨f 0, hk, rfl⟩, ?_⟩
          exact (mem_baireBasicOpen_singleton_iff _ _).2 rfl
        · have hc : f ∈ (e (Nat.unpair m).1)ᶜ := hfe
          rw [h𝒮 _] at hc
          obtain ⟨s, hs, hfs⟩ := Set.mem_iUnion₂.1 hc
          exact Set.mem_iUnion₂.2 ⟨s, Set.mem_union_left _ hs, hfs⟩
      · intro hf
        obtain ⟨s, hs, hfs⟩ := Set.mem_iUnion₂.1 hf
        rcases hs with hs | ⟨j, hj, rfl⟩
        · intro hfe
          have hc : f ∈ (e (Nat.unpair m).1)ᶜ := by
            rw [h𝒮 _]
            exact Set.mem_iUnion₂.2 ⟨s, hs, hfs⟩
          exact hc hfe.1
        · intro hfe
          have h0 : f 0 = j := (mem_baireBasicOpen_singleton_iff j f).1 hfs
          exact (show j ≠ (Nat.unpair m).2 from hj) (h0.symm.trans hfe.2)
  choose g hg using hpiece
  -- the union of the pieces is the union of the pieces of `T`
  have hU : ⋃₀ T = ⋃ m : ℕ, (e (Nat.unpair m).1 ∩ {f | f 0 = (Nat.unpair m).2}) := by
    ext f
    constructor
    · rintro ⟨t, ht, hft⟩
      have ht' : t ∈ (insert ∅ T : Set (Set (ℕ → ℕ))) := Set.mem_insert_of_mem ∅ ht
      rw [he] at ht'
      obtain ⟨i, rfl⟩ := ht'
      refine Set.mem_iUnion.2 ⟨Nat.pair i (f 0), ?_⟩
      rw [Nat.unpair_pair]
      exact ⟨hft, rfl⟩
    · intro hf
      obtain ⟨m, hfm⟩ := Set.mem_iUnion.1 hf
      rcases Set.mem_insert_iff.1 (hmem (Nat.unpair m).1) with h0 | hT0
      · have hempty : f ∈ (∅ : Set (ℕ → ℕ)) := by
          rw [← h0]
          exact hfm.1
        simp at hempty
      · exact ⟨_, hT0, hfm.1⟩
  refine ⟨fun n m => g m n, ?_⟩
  rw [hU]
  unfold fSigmaSet
  refine Set.iUnion_congr fun m => ?_
  exact hg m

/-- Halbeisen 22.S.a_r_is_f_sigma. For every real `r`, the set `A_r` is an `F_σ` set of the Baire space,
being a countable union of closed sets. -/
theorem aSet_isFSigma (h₁ : ℕ ≃ List ℕ) (h₂ : ℕ × ℕ ≃ ℕ) (r : ℕ → ℕ) :
    IsFSigma (aSet h₁ h₂ r) := by
  rw [aSet_eq_fSigmaSet]
  refine ⟨Set.range (fun m => ⋂ n, (baireBasicOpen (etaCode h₁ h₂ r (n, m)))ᶜ), ?_,
    Set.countable_range _, ?_⟩
  · rintro _ ⟨m, rfl⟩
    rw [isBaireClosed_iff_isClosed]
    exact isClosed_iInter fun n => (isOpen_baireBasicOpen _).isClosed_compl
  · unfold fSigmaSet
    rw [Set.sUnion_range]

/-- Halbeisen 22.S.a_r_is_f_sigma. Every `F_σ` set of the Baire space is `A_r` for some real `r`
(reading: the set is encoded by a real in the sense of `A_r`). -/
theorem isFSigma_eq_aSet (h₁ : ℕ ≃ List ℕ) (h₂ : ℕ × ℕ ≃ ℕ) {A : Set (ℕ → ℕ)} (hA : IsFSigma A) :
    ∃ r : ℕ → ℕ, A = aSet h₁ h₂ r := by
  obtain ⟨s, hs⟩ := exists_fSigma_rep hA
  obtain ⟨r, hr⟩ := exists_isCodeOfFSigma h₁ h₂ s
  exact ⟨r, hs.trans hr.aSet_eq.symm⟩

/-- Halbeisen 22.S.a_r_is_f_sigma. Every `F_σ` set `A` of the Baire space has a representation
`A = ⋃_m ⋂_n (ω^ω \ O_{s(n,m)})`, and for every such representation `s` some real `r` is a code of it,
that is, `η_r(n,m) = s(n,m)` for all `n` and `m`. -/
theorem isFSigma_has_code (h₁ : ℕ ≃ List ℕ) (h₂ : ℕ × ℕ ≃ ℕ) {A : Set (ℕ → ℕ)} (hA : IsFSigma A) :
    (∃ s : ℕ → ℕ → List ℕ, A = fSigmaSet s) ∧
      ∀ s : ℕ → ℕ → List ℕ, A = fSigmaSet s → ∃ r : ℕ → ℕ, IsCodeOfFSigma h₁ h₂ s r :=
  ⟨exists_fSigma_rep hA, fun s _ => exists_isCodeOfFSigma h₁ h₂ s⟩

end Halbeisen

end S_a_r_is_f_sigma

section S_a_r_meagre_criterion

/-!
## Halbeisen 22.S.a_r_meagre_criterion: when an F_σ set given by a representation, and when a set A_r, is meagre

The item makes two claims about the Baire space `ℕ → ℕ`. First, for an F_σ set `A = ⋃_m ⋂_n (ω^ω \ O_{s(n,m)})`
given by a representation `s`, the set `A` is meagre if and only if, for each `m`, the union `⋃_n O_{s(n,m)}` is
open and dense. Second, for a real `r` the set `A_r` is meagre if and only if every finite sequence `s` is
compatible (one an initial segment of the other) with some `η_r(n,m)`, for each `m`. The second claim is the
first applied to the representation `η_r`. Both are stated as separate theorems. The notions used are the
glossary's `fSigmaSet`, `IsBaireMeagre`, `IsBaireOpen`, `baireBasicOpen`, `IsDenseSet`, `etaCode` and `aSet`.
The codes `h₁` and `h₂` are the fixed bijections of the coding, taken as arguments as the glossary requires.
The book's `s ⊆ t` for finite sequences is the initial-segment relation `s <+: t`.

No hypothesis is added and no glossary notion used here drops a condition the item relies on. The item's
proof is omitted in the book as obvious, and the statements do not rely on any Cited or Related Result.

Not formalized: none. The item has no deferred parts.
-/

namespace Halbeisen

open Set

/-- Two finite sequences that both initially segment the same function are compatible: one is an initial
segment of the other. Compare the two by length and read off the common values. -/
private lemma compat_of_common (a b : List ℕ) (g : ℕ → ℕ) (ha : InitialSegmentOf a g)
    (hb : InitialSegmentOf b g) : a <+: b ∨ b <+: a := by
  have key : ∀ x y : List ℕ, InitialSegmentOf x g → InitialSegmentOf y g → x.length ≤ y.length →
      x <+: y := by
    intro x y hx hy hle
    rw [List.prefix_iff_eq_take]
    apply List.ext_getElem
    · rw [List.length_take]
      omega
    · intro i h1 h2
      simp only [List.getElem_take]
      have e : x.getD i 0 = y.getD i 0 :=
        (hx i h1).symm.trans (hy i (lt_of_lt_of_le h1 hle))
      rwa [List.getD_eq_getElem _ _ h1, List.getD_eq_getElem _ _ (lt_of_lt_of_le h1 hle)] at e
  rcases le_total a.length b.length with h | h
  · exact Or.inl (key a b ha hb h)
  · exact Or.inr (key b a hb ha h)

/-- Every basic open set `O_s` is nonempty: the function that reads `s` and then takes the value `0`
extends `s`. -/
private lemma baireBasicOpen_nonempty (s : List ℕ) : (baireBasicOpen s).Nonempty :=
  ⟨fun i => s.getD i 0, fun _ _ => rfl⟩

/-- A union of basic open sets along a sequence of finite sequences is open in the book's sense. -/
private lemma isBaireOpen_etaUnion (t : ℕ → List ℕ) : IsBaireOpen (⋃ n, baireBasicOpen (t n)) :=
  ⟨Set.range t, by rw [Set.biUnion_range]⟩

/-- The union of the basic open sets along a sequence `t` is dense exactly when every finite sequence is
compatible with some `t n`. -/
private lemma isDenseSet_etaUnion_iff (t : ℕ → List ℕ) :
    IsDenseSet (⋃ n, baireBasicOpen (t n)) ↔ ∀ s : List ℕ, ∃ n : ℕ, (s <+: t n ∨ t n <+: s) := by
  constructor
  · intro hd s
    obtain ⟨g, hgU, hgO⟩ := hd (baireBasicOpen s) (isOpen_baireBasicOpen s) (baireBasicOpen_nonempty s)
    obtain ⟨n, hn⟩ := Set.mem_iUnion.1 hgU
    exact ⟨n, compat_of_common s (t n) g ((mem_baireBasicOpen_iff _ _).1 hgO)
      ((mem_baireBasicOpen_iff _ _).1 hn)⟩
  · intro h O hO hne
    obtain ⟨f, hf⟩ := hne
    obtain ⟨𝒮, hEq⟩ := (isBaireOpen_iff_isOpen O).2 hO
    have hf' := hf
    rw [hEq] at hf'
    obtain ⟨s, hs𝒮, hfs⟩ := Set.mem_iUnion₂.1 hf'
    have hsO : baireBasicOpen s ⊆ O := by
      intro g hg
      rw [hEq]
      exact Set.mem_biUnion hs𝒮 hg
    obtain ⟨n, hn⟩ := h s
    rcases hn with hsn | hns
    · obtain ⟨w, hw⟩ := baireBasicOpen_nonempty (t n)
      exact ⟨w, Set.mem_iUnion.2 ⟨n, hw⟩, hsO (baireBasicOpen_subset_of_prefix hsn hw)⟩
    · exact ⟨f, Set.mem_iUnion.2 ⟨n, baireBasicOpen_subset_of_prefix hns hfs⟩, hsO hfs⟩

/-- Halbeisen 22.S.a_r_meagre_criterion. Given a representation `s` of an F_σ set, that set is meagre precisely
when, for every `m`, the union over `n` of the basic open sets `O_{s(n,m)}` is an open dense subset of the Baire
space. -/
theorem fSigmaSet_isBaireMeagre_iff (s : ℕ → ℕ → List ℕ) :
    IsBaireMeagre (fSigmaSet s) ↔
      ∀ m : ℕ, IsBaireOpen (⋃ n : ℕ, baireBasicOpen (s n m)) ∧
        IsDenseSet (⋃ n : ℕ, baireBasicOpen (s n m)) := by
  rw [isBaireMeagre_iff_isMeagreSet, isMeagreSet_iff]
  simp only [isBaireOpen_iff_isOpen, isDenseSet_iff]
  constructor
  · intro hA m
    have hsub : (⋃ n : ℕ, baireBasicOpen (s n m))ᶜ ⊆ fSigmaSet s := by
      intro x hx
      simp only [fSigmaSet, Set.mem_iUnion, Set.mem_iInter, Set.mem_compl_iff]
      exact ⟨m, fun n hn => hx (Set.mem_iUnion.2 ⟨n, hn⟩)⟩
    have hmeagre := IsMeagre.mono hsub hA
    have hint : interior (⋃ n : ℕ, baireBasicOpen (s n m))ᶜ = ∅ := by
      by_contra hne
      exact not_isMeagre_of_isOpen isOpen_interior (Set.ne_empty_iff_nonempty.1 hne)
        (IsMeagre.mono interior_subset hmeagre)
    refine ⟨isOpen_iUnion fun n => isOpen_baireBasicOpen (s n m), ?_⟩
    simpa using interior_eq_empty_iff_dense_compl.1 hint
  · intro h
    have heq : fSigmaSet s = ⋃ m, (⋃ n : ℕ, baireBasicOpen (s n m))ᶜ := by
      simp only [fSigmaSet, Set.compl_iUnion]
    rw [heq]
    refine isMeagre_iUnion fun m => ?_
    obtain ⟨hop, hd⟩ := h m
    apply IsNowhereDense.isMeagre
    unfold IsNowhereDense
    rw [hop.isClosed_compl.closure_eq]
    exact interior_eq_empty_iff_dense_compl.2 (by simpa using hd)

/-- Halbeisen 22.S.a_r_meagre_criterion. For a real `r`, the set `A_r` is meagre if and only if, for every
finite sequence `s` and every `m`, some `n` makes `s` and `η_r(n,m)` compatible: one is an initial segment of
the other. -/
theorem aSet_isBaireMeagre_iff (h₁ : ℕ ≃ List ℕ) (h₂ : ℕ × ℕ ≃ ℕ) (r : ℕ → ℕ) :
    IsBaireMeagre (aSet h₁ h₂ r) ↔
      ∀ s : List ℕ, ∀ m : ℕ, ∃ n : ℕ,
        (s <+: etaCode h₁ h₂ r (n, m) ∨ etaCode h₁ h₂ r (n, m) <+: s) := by
  rw [aSet_eq_fSigmaSet, fSigmaSet_isBaireMeagre_iff]
  constructor
  · intro h s m
    exact (isDenseSet_etaUnion_iff (fun n => etaCode h₁ h₂ r (n, m))).1 (h m).2 s
  · intro h m
    exact ⟨isBaireOpen_etaUnion (fun n => etaCode h₁ h₂ r (n, m)),
      (isDenseSet_etaUnion_iff (fun n => etaCode h₁ h₂ r (n, m))).2 (fun s => h s m)⟩

end Halbeisen

end S_a_r_meagre_criterion

section S_associated_open_set_open_dense

/-!
## Halbeisen 22.S.associated_open_set_open_dense: the associated open set of a dense set of Cohen conditions

The item records that, for a dense set `D` of Cohen conditions, the associated set `𝒪(D)` is an open dense
subset of the Baire space. The Cohen conditions are `Halbeisen.CohenSeqForcing`, the associated set is
`Halbeisen.assocOpen`, and the book's "dense in `⋃ₙ ⁿω`" is Mathlib's `IsCofinal` in the Cohen order. The
conclusion uses `Halbeisen.IsBaireOpen` for openness and the Chapter 10 notion `Halbeisen.IsDenseSet` at the
Baire space for density.

The glossary drops the condition that `D` is dense from the definition of `assocOpen`. The book relies on
it for the density clause, so it is restored here as the hypothesis `hD : IsCofinal D`, and the statement
carries it. Openness and density are stated together as one conjunction, since the item asserts them as one
claim. Nothing is deferred and no degenerate-case hypothesis is added.
-/

namespace Halbeisen

open Set

/-- Halbeisen 22.S.associated_open_set_open_dense. For a dense set `D` of Cohen conditions, the associated set
`𝒪(D)` is an open dense subset of the Baire space. -/
theorem assocOpen_isBaireOpen_and_isDenseSet (D : Set CohenSeqForcing) (hD : IsCofinal D) :
    IsBaireOpen (assocOpen D) ∧ IsDenseSet (assocOpen D) := by
  refine ⟨isBaireOpen_assocOpen D, ?_⟩
  rw [isBaireDense_iff]
  rintro U ⟨𝒮, rfl⟩ ⟨f, hf⟩
  obtain ⟨s, hs, -⟩ := Set.mem_iUnion₂.1 hf
  obtain ⟨t, ht, hst⟩ := hD (CohenSeqForcing.ofList s)
  have hst' : s <+: t.toList := hst
  have hgt : (fun i => t.toList.getD i 0) ∈ baireBasicOpen t.toList :=
    (mem_baireBasicOpen_iff _ _).2 (fun i _ => rfl)
  exact ⟨fun i => t.toList.getD i 0, Set.mem_iUnion₂.2 ⟨t, ht, hgt⟩,
    Set.mem_iUnion₂.2 ⟨s, hs, baireBasicOpen_subset_of_prefix hst' hgt⟩⟩

end Halbeisen

end S_associated_open_set_open_dense

section S_coded_dense_set_open_dense

/-!
## Halbeisen 22.S.coded_dense_set_open_dense: the coded dense set of an open dense set is open dense

The item says that, for an open dense set `𝒪` of the Baire space, the set `𝒟(𝒪)` of Cohen conditions
whose basic open sets lie inside `𝒪` is an open dense subset of Cohen forcing `⋃_n ⁿω`. The glossary
defines `codedDense` for every set of reals, so the hypotheses that the book's `𝒪` is open and dense are
restored explicitly as `IsBaireOpen 𝒪` and `IsDenseSet 𝒪`. The conclusion uses the glossary's
`IsOpenDense` (an upward closed cofinal set, the Chapter 14 and 15 reading of open dense in a forcing poset).
No degenerate-case hypothesis is needed.

The proof is the book's, which it calls obvious. Upward closure holds because a longer condition has a
smaller basic open set. Cofinality: given a condition `p`, the basic open set of `p` meets `𝒪`, so some
point `f` of it lies in `𝒪`; writing `𝒪` as a union of basic open sets, `f` lies in one of them, `O_{s'}`
say, with `O_{s'} ⊆ 𝒪`. Taking the first `max(|p|, |s'|)` values of `f` gives a condition that extends `p`
and whose basic open set lies inside `O_{s'}`, hence inside `𝒪`.
-/

namespace Halbeisen

/-- A finite sequence that is an initial segment of `f` is a prefix of each longer initial piece of `f`. -/
private theorem prefix_map_range_of_initialSegmentOf (p : List ℕ) (f : ℕ → ℕ)
    (hf : InitialSegmentOf p f) (N : ℕ) (hN : p.length ≤ N) :
    p <+: List.map f (List.range N) := by
  rw [List.prefix_iff_eq_take]
  apply List.ext_getElem
  · simp [min_eq_left hN]
  · intro i h1 h2
    have hi : i < p.length := by simpa using h1
    have hfi := hf i hi
    rw [List.getD_eq_getElem _ _ hi] at hfi
    simp [List.getElem_take, List.getElem_map, List.getElem_range, hfi]

/-- The values of `f` on the first `N` places, read as a finite sequence, give `f` restricted there. -/
private theorem getD_map_range (f : ℕ → ℕ) (N i : ℕ) (hi : i < N) :
    (List.map f (List.range N)).getD i 0 = f i := by
  simp [List.getD_eq_getElem?_getD, hi]

/-- Halbeisen 22.S.coded_dense_set_open_dense. If a set of reals is open and dense in the Baire space, then
the Cohen conditions whose basic open sets lie inside it form an open dense set of Cohen forcing. -/
theorem isOpenDense_codedDense_of_isBaireOpen_of_isDenseSet {𝒪 : Set (ℕ → ℕ)}
    (hopen : IsBaireOpen 𝒪) (hdense : IsDenseSet 𝒪) :
    IsOpenDense (codedDense 𝒪) := by
  obtain ⟨𝒮, h𝒮⟩ := hopen
  refine ⟨?_, ?_⟩
  · intro p q hpq hp
    exact (mem_codedDense_iff 𝒪 q).2
      ((baireBasicOpen_subset_of_prefix ((cohen_le_iff p q).1 hpq)).trans ((mem_codedDense_iff 𝒪 p).1 hp))
  · intro p
    obtain ⟨f, hf𝒪, hfp⟩ := hdense (baireBasicOpen p.toList) (isOpen_baireBasicOpen _)
      ⟨fun i => p.toList.getD i 0, fun i _ => rfl⟩
    rw [h𝒮] at hf𝒪
    obtain ⟨s', hs'𝒮, hfs'⟩ := Set.mem_iUnion₂.1 hf𝒪
    set N : ℕ := max p.toList.length s'.length with hN
    refine ⟨CohenSeqForcing.ofList (List.map f (List.range N)), ?_, ?_⟩
    · rw [mem_codedDense_iff]
      show baireBasicOpen (List.map f (List.range N)) ⊆ 𝒪
      intro g hg
      rw [h𝒮]
      refine Set.mem_iUnion₂.2 ⟨s', hs'𝒮, ?_⟩
      intro i hi
      have hiN : i < N := by
        have : s'.length ≤ N := le_max_right _ _
        omega
      have h1 := hg i (by simp; omega)
      rw [getD_map_range f N i hiN] at h1
      rw [h1]
      exact hfs' i hi
    · rw [cohen_le_iff]
      exact prefix_map_range_of_initialSegmentOf p.toList f hfp N (le_max_left _ _)

end Halbeisen

end S_coded_dense_set_open_dense

section S_s_b_model_idea

/-!
## Halbeisen 22.S.s_b_model_idea: splitting, bounding and dominating numbers when `𝔭 = 𝔠`

The item opens the section that builds a model of `ω₁ = 𝔰 = 𝔟 < 𝔡`. Its one claim stated here is the ZFC
consequence attached to the starting model: if `ω₁ < 𝔭` and `𝔭 = 𝔠`, then `𝔰 = 𝔟 = 𝔡 = 𝔠`. The book
states this parenthetically and derives it from its Chapter 9 inequalities `𝔭 ≤ 𝔰`, `𝔭 ≤ 𝔟` and
`𝔟 ≤ 𝔡 ≤ 𝔠`. The Lean statement assumes only the book's hypotheses `ω₁ < 𝔭` and `𝔭 = 𝔠`; the inequalities
`𝔭 ≤ 𝔰` and `𝔭 ≤ 𝔟` are used in the proof, not assumed. The inequalities `𝔟 ≤ 𝔡` and `𝔡 ≤ 𝔠` are already
Lean theorems. The hypothesis `ω₁ < 𝔭` is kept as the book states it, although the conclusion only uses `𝔭 = 𝔠`.

The model-building claims are not formalized. That adding `ω₁` Cohen reals to such a model gives
`ω₁ = 𝔰 = 𝔟`, and that `𝔡 = 𝔠` still holds there, are statements about a forcing extension; they are
deferred (class `DEFERRED_META`), with the second to be obtained from the book's Lemma 22.11.
-/

namespace Halbeisen

open scoped Cardinal

/-! ### Almost inclusion for sets of naturals -/

private lemma sbAlmostRefl (x : Set ℕ) : AlmostSubset x x := by
  unfold AlmostSubset
  simp

private lemma sbAlmostTrans {x y z : Set ℕ} (hxy : AlmostSubset x y) (hyz : AlmostSubset y z) :
    AlmostSubset x z := by
  unfold AlmostSubset at *
  refine (hxy.union hyz).subset ?_
  intro n hn
  by_cases h : n ∈ y
  · exact Or.inr ⟨h, hn.2⟩
  · exact Or.inl ⟨hn.1, h⟩

private lemma sbAlmostMono {x x' y : Set ℕ} (hx : x' ⊆ x) (hxy : AlmostSubset x y) :
    AlmostSubset x' y := by
  unfold AlmostSubset at *
  exact hxy.subset (fun n hn => ⟨hx hn.1, hn.2⟩)

/-! ### Chains and the strong finite intersection property -/

private lemma sbChainLeast {F : Set (Set ℕ)}
    (hch : ∀ A ∈ F, ∀ B ∈ F, AlmostSubset A B ∨ AlmostSubset B A) :
    ∀ G : Finset (Set ℕ), (G : Set (Set ℕ)) ⊆ F → G.Nonempty →
      ∃ a ∈ G, ∀ b ∈ G, AlmostSubset a b := by
  classical
  intro G
  induction G using Finset.induction_on with
  | empty => intro _ h; exact absurd h Finset.not_nonempty_empty
  | insert c G hc ih =>
    intro hsub _
    have hcF : c ∈ F := hsub (Finset.mem_insert_self c G)
    have hsub' : (G : Set (Set ℕ)) ⊆ F := fun x hx => hsub (Finset.mem_insert_of_mem hx)
    rcases G.eq_empty_or_nonempty with hG | hG
    · subst hG
      refine ⟨c, Finset.mem_insert_self c _, fun b hb => ?_⟩
      rcases Finset.mem_insert.1 hb with rfl | h
      · exact sbAlmostRefl _
      · simp at h
    · obtain ⟨a, haG, ha⟩ := ih hsub' hG
      have haF : a ∈ F := hsub' haG
      rcases hch c hcF a haF with hca | hac
      · refine ⟨c, Finset.mem_insert_self c G, fun b hb => ?_⟩
        rcases Finset.mem_insert.1 hb with rfl | hbG
        · exact sbAlmostRefl _
        · exact sbAlmostTrans hca (ha b hbG)
      · refine ⟨a, Finset.mem_insert_of_mem haG, fun b hb => ?_⟩
        rcases Finset.mem_insert.1 hb with rfl | hbG
        · exact hac
        · exact ha b hbG

private lemma sbSFIP_of_chain {F : Set (Set ℕ)} (hF : F ⊆ infSubsets (Set.univ : Set ℕ))
    (hch : ∀ A ∈ F, ∀ B ∈ F, AlmostSubset A B ∨ AlmostSubset B A) : HasSFIP F := by
  classical
  intro G hG
  rcases G.eq_empty_or_nonempty with rfl | hne
  · have huniv : (⋂ x ∈ (∅ : Finset (Set ℕ)), x) = Set.univ := by simp
    rw [huniv]
    exact Set.infinite_univ
  obtain ⟨a, haG, ha⟩ := sbChainLeast hch G hG hne
  have ha_inf : a.Infinite := ((mem_infSubsets_nat _ _).1 (hF (hG haG))).2
  have hfin : (a \ ⋂ x ∈ G, x).Finite := by
    refine Set.Finite.subset
      (Set.Finite.biUnion (t := fun x => a \ x) (Finset.finite_toSet G)
        (fun x hx => ha x (Finset.mem_coe.1 hx))) ?_
    intro y hy
    obtain ⟨hya, hyI⟩ := hy
    have hex : ∃ x ∈ G, y ∉ x := by
      by_contra hcon
      exact hyI (Set.mem_iInter₂.2 fun x hx => by
        by_contra hn
        exact hcon ⟨x, hx, hn⟩)
    obtain ⟨x, hx, hyx⟩ := hex
    exact Set.mem_biUnion (Finset.mem_coe.2 hx) ⟨hya, hyx⟩
  by_contra hcon
  have hfinI : (⋂ x ∈ G, x).Finite := Set.not_infinite.1 hcon
  apply ha_inf
  refine (hfinI.union hfin).subset ?_
  intro y hy
  by_cases hyI : y ∈ ⋂ x ∈ G, x
  · exact Or.inl hyI
  · exact Or.inr ⟨hy, hyI⟩

private lemma sbPseudo_of_small {F : Set (Set ℕ)} (hs : HasSFIP F)
    (hlt : #F < pseudoIntersectionNumber) : HasPseudoIntersection F := by
  by_contra hn
  exact absurd (pseudoIntersectionNumber_le_of_witness hs.subset_infSubsets hs hn) (not_le.2 hlt)

/-! ### Splitting pieces and the transfinite recursion -/

open Classical in
private noncomputable def sbPiece (Z X : Set ℕ) : Set ℕ :=
  if (Z ∩ X).Infinite then Z ∩ X else Z \ X

private lemma sbPiece_subset (Z X : Set ℕ) : sbPiece Z X ⊆ Z := by
  unfold sbPiece
  split_ifs
  · exact Set.inter_subset_left
  · exact Set.sdiff_subset

private lemma sbPiece_side (Z X : Set ℕ) : sbPiece Z X ⊆ X ∨ sbPiece Z X ⊆ Xᶜ := by
  unfold sbPiece
  split_ifs
  · exact Or.inl Set.inter_subset_right
  · exact Or.inr fun y hy => hy.2

private lemma sbPiece_infinite {Z X : Set ℕ} (hZ : Z.Infinite) : (sbPiece Z X).Infinite := by
  unfold sbPiece
  split_ifs with h
  · exact h
  · intro hf
    apply hZ
    have hsub : Z ⊆ (Z ∩ X) ∪ (Z \ X) := fun y hy => by
      by_cases hyX : y ∈ X
      · exact Or.inl ⟨hy, hyX⟩
      · exact Or.inr ⟨hy, hyX⟩
    exact ((Set.not_infinite.1 h).union hf).subset hsub

open Classical in
private noncomputable def sbStep {S : Set (Set ℕ)} (r : S → S → Prop) (x : S)
    (ih : (y : S) → r y x → Set ℕ) : Set ℕ :=
  sbPiece (if h : ∃ Y, IsPseudoIntersection
      (Set.range (fun y : {y : S // r y x} => ih y.1 y.2)) Y then Classical.choose h else Set.univ)
    x.1

private noncomputable def sbChain {S : Set (Set ℕ)} (r : S → S → Prop) (hwf : WellFounded r) :
    S → Set ℕ :=
  WellFounded.fix (C := fun _ => Set ℕ) hwf (fun x ih => sbStep r x ih)

private lemma sbChain_eq {S : Set (Set ℕ)} (r : S → S → Prop) (hwf : WellFounded r) (x : S) :
    sbChain r hwf x = sbStep r x (fun y _ => sbChain r hwf y) := by
  unfold sbChain
  exact WellFounded.fix_eq _ _ x

open Classical in
private lemma sbChain_eq' {S : Set (Set ℕ)} (r : S → S → Prop) (hwf : WellFounded r) (x : S) :
    sbChain r hwf x = sbPiece (if h : ∃ Y, IsPseudoIntersection
      (Set.range (fun y : {y : S // r y x} => sbChain r hwf y.1)) Y then Classical.choose h
      else Set.univ) x.1 := by
  rw [sbChain_eq r hwf x]
  rfl

private lemma sbChain_side {S : Set (Set ℕ)} (r : S → S → Prop) (hwf : WellFounded r) (x : S) :
    sbChain r hwf x ⊆ x.1 ∨ sbChain r hwf x ⊆ x.1ᶜ := by
  rw [sbChain_eq r hwf x]
  exact sbPiece_side _ _

private lemma sbChain_inv {S : Set (Set ℕ)} (r : S → S → Prop) (hwf : WellFounded r)
    (htri : ∀ a b : S, r a b ∨ a = b ∨ r b a) (hlt : #S < pseudoIntersectionNumber) (x : S) :
    (sbChain r hwf x).Infinite ∧ ∀ y, r y x → AlmostSubset (sbChain r hwf x) (sbChain r hwf y) := by
  refine WellFounded.induction (C := fun x => (sbChain r hwf x).Infinite ∧
      ∀ y, r y x → AlmostSubset (sbChain r hwf x) (sbChain r hwf y)) hwf x (fun x ih => ?_)
  have hchain : ∀ A ∈ Set.range (fun y : {y : S // r y x} => sbChain r hwf y.1),
      ∀ B ∈ Set.range (fun y : {y : S // r y x} => sbChain r hwf y.1),
        AlmostSubset A B ∨ AlmostSubset B A := by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
    rcases htri a.1 b.1 with h | h | h
    · exact Or.inr ((ih b.1 b.2).2 a.1 h)
    · have hab : a.1 = b.1 := h
      show AlmostSubset (sbChain r hwf a.1) (sbChain r hwf b.1) ∨
        AlmostSubset (sbChain r hwf b.1) (sbChain r hwf a.1)
      rw [hab]
      exact Or.inl (sbAlmostRefl _)
    · exact Or.inl ((ih a.1 a.2).2 b.1 h)
  have hsubG : ∀ g ∈ Set.range (fun y : {y : S // r y x} => sbChain r hwf y.1),
      g ∈ infSubsets (Set.univ : Set ℕ) := by
    rintro g ⟨y, rfl⟩
    exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, (ih y.1 y.2).1⟩
  have hcard : #(Set.range (fun y : {y : S // r y x} => sbChain r hwf y.1)) <
      pseudoIntersectionNumber :=
    lt_of_le_of_lt (Cardinal.mk_range_le.trans (Cardinal.mk_subtype_le _)) hlt
  have hex : ∃ Y, IsPseudoIntersection (Set.range (fun y : {y : S // r y x} => sbChain r hwf y.1)) Y :=
    sbPseudo_of_small (sbSFIP_of_chain hsubG hchain) hcard
  have hdef : sbChain r hwf x = sbPiece (Classical.choose hex) x.1 := by
    rw [sbChain_eq' r hwf x]
    simp only [hex, ↓reduceDIte]
  have hZ := Classical.choose_spec hex
  rw [hdef]
  refine ⟨sbPiece_infinite hZ.1, fun y hy => ?_⟩
  exact sbAlmostMono (sbPiece_subset _ _)
    (hZ.2 (sbChain r hwf y) (Set.mem_range.2 ⟨⟨y, hy⟩, rfl⟩))

private lemma sbPseudo_le_splitting : pseudoIntersectionNumber ≤ splittingNumber := by
  by_contra hlt
  have hlt' : splittingNumber < pseudoIntersectionNumber := not_le.1 hlt
  obtain ⟨S, hS, hcard⟩ := splittingNumber_exists_witness
  have hSlt : #S < pseudoIntersectionNumber := by
    rw [hcard]
    exact hlt'
  let r : S → S → Prop := WellOrderingRel
  have hwf : WellFounded r := WellOrderingRel.isWellOrder.wf
  have htri : ∀ a b : S, r a b ∨ a = b ∨ r b a := fun a b =>
    trichotomous_of (WellOrderingRel : S → S → Prop) a b
  have hsub : ∀ g ∈ Set.range (sbChain r hwf), g ∈ infSubsets (Set.univ : Set ℕ) := by
    rintro g ⟨y, rfl⟩
    exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, (sbChain_inv r hwf htri hSlt y).1⟩
  have hchain : ∀ A ∈ Set.range (sbChain r hwf), ∀ B ∈ Set.range (sbChain r hwf),
      AlmostSubset A B ∨ AlmostSubset B A := by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
    rcases htri a b with h | h | h
    · exact Or.inr ((sbChain_inv r hwf htri hSlt b).2 a h)
    · rw [h]
      exact Or.inl (sbAlmostRefl _)
    · exact Or.inl ((sbChain_inv r hwf htri hSlt a).2 b h)
  have hcardR : #(Set.range (sbChain r hwf)) < pseudoIntersectionNumber :=
    lt_of_le_of_lt Cardinal.mk_range_le hSlt
  obtain ⟨Zs, hZinf, hZsub⟩ := sbPseudo_of_small (sbSFIP_of_chain hsub hchain) hcardR
  obtain ⟨X, hX, hsplit⟩ := hS.2 Zs ((mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hZinf⟩)
  have hA : AlmostSubset Zs (sbChain r hwf ⟨X, hX⟩) := hZsub _ (Set.mem_range_self _)
  rcases sbChain_side r hwf ⟨X, hX⟩ with hsX | hsXc
  · exact hsplit.2 (Set.Finite.subset hA (fun z hz => ⟨hz.1, fun h => hz.2 (hsX h)⟩))
  · exact hsplit.1 (Set.Finite.subset hA (fun z hz => ⟨hz.1, fun h => hsXc h hz.2⟩))

/-! ### Chains of cardinality below `𝔭` and the bounding number -/

private def sbMono (f : ℕ → ℕ) (n : ℕ) : ℕ := (Finset.range (n + 1)).sup f

private lemma sbLe_mono (f : ℕ → ℕ) (n : ℕ) : f n ≤ sbMono f n :=
  Finset.le_sup (f := f) (Finset.mem_range.2 (Nat.lt_succ_self n))

private lemma sbMono_mono (f : ℕ → ℕ) : Monotone (sbMono f) := by
  intro a b hab
  unfold sbMono
  exact Finset.sup_mono (Finset.range_subset_range.2 (by omega))

private def sbAbove (h : ℕ → ℕ) : Set ℕ := {y | h (Nat.unpair y).1 < (Nat.unpair y).2}

private def sbCol (k : ℕ) : Set ℕ := {y | k ≤ (Nat.unpair y).1}

private def sbImage (B : Set (ℕ → ℕ)) : Set (Set ℕ) :=
  (fun f : ℕ → ℕ => sbAbove (sbMono f)) '' B

private def sbFamily (B : Set (ℕ → ℕ)) : Set (Set ℕ) :=
  sbImage B ∪ Set.range sbCol

private lemma sbAbove_Q (h : ℕ → ℕ) :
    ∃ K : ℕ, ∃ g : ℕ → ℕ, ∀ n, K ≤ n → ∀ m, g n < m → Nat.pair n m ∈ sbAbove h := by
  refine ⟨0, h, fun n _ m hm => ?_⟩
  show h (Nat.unpair (Nat.pair n m)).1 < (Nat.unpair (Nat.pair n m)).2
  rw [Nat.unpair_pair]
  exact hm

private lemma sbCol_Q (k : ℕ) :
    ∃ K : ℕ, ∃ g : ℕ → ℕ, ∀ n, K ≤ n → ∀ m, g n < m → Nat.pair n m ∈ sbCol k := by
  refine ⟨k, fun _ => 0, fun n hn m _ => ?_⟩
  show k ≤ (Nat.unpair (Nat.pair n m)).1
  rw [Nat.unpair_pair]
  exact hn

private lemma sbSFIP_of_Q {F : Set (Set ℕ)}
    (hQ : ∀ X ∈ F, ∃ K : ℕ, ∃ g : ℕ → ℕ, ∀ n, K ≤ n → ∀ m, g n < m → Nat.pair n m ∈ X) :
    HasSFIP F := by
  classical
  have key : ∀ G : Finset (Set ℕ), (∀ X ∈ G, X ∈ F) → ∃ K : ℕ, ∃ g : ℕ → ℕ,
      ∀ n, K ≤ n → ∀ m, g n < m → ∀ X ∈ G, Nat.pair n m ∈ X := by
    intro G
    induction G using Finset.induction_on with
    | empty => intro _; exact ⟨0, fun _ => 0, fun _ _ _ _ X hX => by simp at hX⟩
    | insert c G hc ih =>
      intro hG
      obtain ⟨K, g, hK⟩ := ih (fun X hX => hG X (Finset.mem_insert_of_mem hX))
      obtain ⟨Kc, gc, hKc⟩ := hQ c (hG c (Finset.mem_insert_self c G))
      refine ⟨max K Kc, fun n => max (g n) (gc n), fun n hn m hm X hX => ?_⟩
      rcases Finset.mem_insert.1 hX with rfl | hXG
      · exact hKc n (le_of_max_le_right hn) m (lt_of_le_of_lt (le_max_right _ _) hm)
      · exact hK n (le_of_max_le_left hn) m (lt_of_le_of_lt (le_max_left _ _) hm) X hXG
  intro G hG
  obtain ⟨K, g, hK⟩ := key G (fun X hX => hG (Finset.mem_coe.2 hX))
  refine Set.infinite_of_forall_exists_gt (fun a => ⟨Nat.pair K (a + g K + 1), ?_, ?_⟩)
  · exact Set.mem_iInter₂.2 fun X hX => hK K le_rfl (a + g K + 1) (by omega) X hX
  · have := Nat.right_le_pair K (a + g K + 1)
    omega

private lemma sbPseudo_le_bounding (hℵ : Cardinal.aleph0 < pseudoIntersectionNumber) :
    pseudoIntersectionNumber ≤ boundingNumber := by
  by_contra hlt
  have hlt' : boundingNumber < pseudoIntersectionNumber := not_le.1 hlt
  obtain ⟨B, hB, hcard⟩ := boundingNumber_exists_witness
  have hBlt : #B < pseudoIntersectionNumber := by
    rw [hcard]
    exact hlt'
  have hFcard : #(sbFamily B) < pseudoIntersectionNumber := by
    have h1 : #(sbFamily B) ≤ #(sbImage B) + #(Set.range sbCol) :=
      Cardinal.mk_union_le (sbImage B) (Set.range sbCol)
    have h2 : #(sbImage B) ≤ #B := Cardinal.mk_image_le
    have h3 : #(Set.range sbCol) ≤ Cardinal.aleph0 := Cardinal.mk_range_le.trans Cardinal.mk_nat.le
    exact lt_of_le_of_lt (h1.trans (add_le_add h2 h3)) (Cardinal.add_lt_of_lt hℵ.le hBlt hℵ)
  have hs : HasSFIP (sbFamily B) := by
    apply sbSFIP_of_Q
    intro X hX
    rcases hX with ⟨f, -, rfl⟩ | ⟨k, rfl⟩
    · exact sbAbove_Q (sbMono f)
    · exact sbCol_Q k
  obtain ⟨Y, hYinf, hYsub⟩ := sbPseudo_of_small hs hFcard
  have hcol : ∀ n : ℕ, ∃ y ∈ Y, n ≤ (Nat.unpair y).1 := by
    intro n
    by_contra hne
    have hlow : ∀ y ∈ Y, (Nat.unpair y).1 < n := fun y hy => not_le.1 fun h => hne ⟨y, hy, h⟩
    apply hYinf
    have hfin : (Y \ sbCol n).Finite := hYsub _ (Or.inr (Set.mem_range_self n))
    refine Set.Finite.subset hfin ?_
    intro y hy
    refine ⟨hy, fun hc => ?_⟩
    have h1 : n ≤ (Nat.unpair y).1 := hc
    have h2 := hlow y hy
    omega
  choose g hgY hgcol using hcol
  have hEv : ∀ f ∈ B, EventuallyLT f (fun n => (Nat.unpair (g n)).2) := by
    intro f hf
    have hfin : (Y \ sbAbove (sbMono f)).Finite :=
      hYsub _ (Or.inl (Set.mem_image_of_mem _ hf))
    obtain ⟨M, hM⟩ := (hfin.image (fun y => (Nat.unpair y).1)).bddAbove
    refine ⟨M + 1, fun n hn => ?_⟩
    have hA : g n ∈ sbAbove (sbMono f) := by
      by_contra hA
      have hmem : (Nat.unpair (g n)).1 ∈ (fun y => (Nat.unpair y).1) '' (Y \ sbAbove (sbMono f)) :=
        ⟨g n, ⟨hgY n, hA⟩, rfl⟩
      have h1 : (Nat.unpair (g n)).1 ≤ M := hM hmem
      have h2 := hgcol n
      omega
    have h3 : sbMono f (Nat.unpair (g n)).1 < (Nat.unpair (g n)).2 := hA
    have h4 : f n ≤ sbMono f (Nat.unpair (g n)).1 :=
      (sbLe_mono f n).trans (sbMono_mono f (hgcol n))
    exact lt_of_le_of_lt h4 h3
  obtain ⟨f, hf, hnot⟩ := hB (fun n => (Nat.unpair (g n)).2)
  exact hnot (hEv f hf)

/-- Halbeisen 22.S.s_b_model_idea. In a model where `ℵ₁ < 𝔭` and `𝔭 = 𝔠`, the splitting, bounding and
dominating numbers all equal `𝔠`. The proof uses the Chapter 9 inequalities `𝔭 ≤ 𝔰` and `𝔭 ≤ 𝔟` together
with `𝔟 ≤ 𝔡 ≤ 𝔠`. -/
theorem splittingNumber_boundingNumber_dominatingNumber_eq_continuum_of_pseudoIntersection
    (h_gap : Cardinal.aleph 1 < pseudoIntersectionNumber)
    (h_eq : pseudoIntersectionNumber = Cardinal.continuum) :
    splittingNumber = Cardinal.continuum ∧ boundingNumber = Cardinal.continuum ∧
      dominatingNumber = Cardinal.continuum := by
  have hs : Cardinal.continuum ≤ splittingNumber := by
    rw [← h_eq]
    exact sbPseudo_le_splitting
  have hb : Cardinal.continuum ≤ boundingNumber := by
    rw [← h_eq]
    exact sbPseudo_le_bounding (Cardinal.aleph0_lt_aleph_one.trans h_gap)
  have hd : Cardinal.continuum ≤ dominatingNumber := hb.trans boundingNumber_le_dominatingNumber
  exact ⟨le_antisymm splittingNumber_le_continuum hs, le_antisymm boundingNumber_le_continuum hb,
    le_antisymm dominatingNumber_le_continuum hd⟩

end Halbeisen

end S_s_b_model_idea

section RR151

/-!
## Halbeisen, Related Result 151: a combinatorial characterisation of cov(M)

This file records the claim of the Related Result that the covering number `cov(M)` of the meagre ideal is
the least cardinality of a family `F` of functions `ℕ → ℕ` with the following property: every function `g`
is avoided by some member `f` of `F`, in the sense that `f n ≠ g n` for all but finitely many `n`. The
covering number is the glossary's `covMeagre`, and the family is taken over the whole of `ℕ → ℕ`. The claim is
stated, not proved: the book attributes it to the literature. The Related Result's cross-reference to a
further characterisation of `cov(M)` is a pointer and is not stated here.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen, Related Result 151. The covering number `cov(M)` is the least cardinality of a family
`F ⊆ ℕ → ℕ` such that every `g : ℕ → ℕ` is eventually avoided by some `f ∈ F`, meaning that `f n ≠ g n`
holds for all but finitely many `n`. The least cardinality is taken as an infimum over the cardinalities of
such families; such families exist (for instance the whole space `ℕ → ℕ`), so the infimum is not a junk
value. -/
def RelatedResult.covMeagre_eq_least_eventually_avoiding_family : Prop :=
  covMeagre = sInf {κ : Cardinal.{0} | ∃ F : Set (ℕ → ℕ),
    (∀ g : ℕ → ℕ, ∃ f ∈ F, ∀ᶠ n in Filter.cofinite, f n ≠ g n) ∧ Cardinal.mk F = κ}

end Halbeisen

end RR151

section RR152

/-!
## Halbeisen, Related Result 152: the covering number of the meagre sets equal to the dominating number gives pure Q-points

This file records the claims of the Related Result that the equality of the covering number of the meagre sets
with the dominating number yields pure Q-points. The first claim is stated: under that equality there is a family
of pure Q-points of cardinality two to the power of the continuum, no two of which are isomorphic. The glossary
notions used are `covMeagre` (the covering number of the meagre sets, Chapter 14), `dominatingNumber` (Chapter 9),
`IsPureQPointUltrafilter` and `IsomorphicUltrafilters` (Chapter 11). The second claim of the item, that the
equality is not necessary for pure Q-points, is a consistency statement and is recorded as a deferred part; it is
not stated here.

Nothing in this file is proved.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen, Related Result 152. If the covering number of the meagre sets of the Baire space equals the
dominating number, then there is a family of pure Q-points, of cardinality two to the power of the continuum,
any two distinct members of which are not isomorphic. Only the first claim of the item is stated. -/
def RelatedResult.covMeagre_eq_dominatingNumber_gives_pure_Qpoints : Prop :=
  covMeagre = dominatingNumber →
    ∃ F : Set (Ultrafilter ℕ),
      (∀ U ∈ F, IsPureQPointUltrafilter U) ∧
      (∀ U ∈ F, ∀ V ∈ F, U ≠ V → ¬ IsomorphicUltrafilters U V) ∧
      #F = (2 : Cardinal.{0}) ^ Cardinal.continuum.{0}

end Halbeisen

end RR152

section RR153

/-!
## Halbeisen, Related Result 153: the pseudo-intersection number and the additivity of the meagre ideal

This file records the claims of the Related Result that compare the pseudo-intersection number `𝔭` with the
additivity `add(𝓜)` of the meagre ideal of the Baire space. The additivity is a local definition here: the
glossary has the covering number `cov(𝓜)` (Chapter 14's `covMeagre`) but not the additivity, and only this
Related Result uses it. The claims are stated without proof. Those are the inequality `𝔭 ≤ add(𝓜)`, the
remark that `add(𝓜) ≤ cov(𝓜)`, and the identity `add(𝓜) = min{cov(𝓜), 𝔟}` that the book cites for the
inequality. The consistency results that the book points to for further relations are not stated, and
Related Result 161 is not stated here.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF
/-- Halbeisen, Related Result 153 (local notion). The additivity `add(𝓜)` of the meagre ideal of the Baire
space `ℕ → ℕ`: the least cardinality of a family of meagre sets whose union is not meagre. The glossary does
not define it; only this Related Result uses it. -/
noncomputable def meagreAdditivity : Cardinal.{0} :=
  sInf {κ | ∃ 𝓜 : Set (Set (ℕ → ℕ)), (∀ A ∈ 𝓜, IsMeagreSet A) ∧ ¬ IsMeagreSet (⋃₀ 𝓜) ∧ #𝓜 = κ}

/-- Halbeisen, Related Result 153. The pseudo-intersection number `𝔭` is at most the additivity of the meagre
ideal. The book attributes this to Piotrowski and Szymański; it is stated here as a claim, without proof. -/
def RelatedResult.pseudoIntersectionNumber_le_meagreAdditivity : Prop :=
  pseudoIntersectionNumber ≤ meagreAdditivity

/-- Halbeisen, Related Result 153. The additivity of the meagre ideal is at most its covering number. The book
calls this obvious; it is stated as a claim, without proof. -/
def RelatedResult.meagreAdditivity_le_covMeagre : Prop :=
  meagreAdditivity ≤ covMeagre

/-- Halbeisen, Related Result 153 (cited from Miller and Truss, and from Bartoszyński and Judah). The additivity
of the meagre ideal is the minimum of its covering number and the bounding number `𝔟`. The book cites this
identity and does not prove it. -/
def RelatedResult.meagreAdditivity_eq_min_covMeagre_boundingNumber : Prop :=
  meagreAdditivity = min covMeagre boundingNumber

end Halbeisen

end RR153

section RR155

/-!
## Halbeisen, Related Result 155: Random forcing

This file records the claims of the Related Result that introduces random forcing, a forcing notion related to
Cohen forcing. Its conditions are the closed subsets of the real line with positive Lebesgue measure, ordered by
reverse inclusion (see below). The notion is not in the glossary, so the poset is a local definition,
`RandomForcing`, a subtype of `Set ℝ` carrying the preorder given by reverse inclusion. Lebesgue measure is
Mathlib's `MeasureTheory.volume`, and closedness is Mathlib's `IsClosed`.

The Related Result has two parts. The first, that the conditions and their order are as described, is stated
as `Halbeisen.RelatedResult.random_forcing_conditions` and `Halbeisen.RelatedResult.random_forcing_order`. The
second, that the intersection of a generic filter is a random real, is defined in terms of genericity over a
model of set theory, which this formalization does not model. It is recorded as a deferred part and not stated.
The remark that the forcing is closely related to Cohen forcing is informal and is not stated either.

The book's sentence orders two conditions by `A ≤ B` exactly when `A ⊆ B`. Under the forcing convention of
Chapter 14, where `p ≤ q` means that `q` is the stronger condition, that literal order makes the larger closed
set the stronger condition: the whole real line is then a strongest condition, every two conditions are
compatible, and the intersection of a generic filter is empty, so no random real arises. The book's statement
omits the reversal of the order; we assume the usual order of random forcing, in which the smaller closed set is
the stronger condition, so that `A ≤ B` holds exactly when `B ⊆ A`. This is the order used for Related Result 156.

Nothing in this file is proved.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen, Related Result 155. The conditions of random forcing: closed subsets of the reals of positive
Lebesgue measure. The order is reverse inclusion, given by the preorder instance below. new. -/
def RandomForcing : Type :=
  {A : Set ℝ // IsClosed A ∧ 0 < MeasureTheory.volume A}

-- LOCAL DEF
/-- Halbeisen, Related Result 155. The order of random forcing, in the convention of Chapter 14 where `p ≤ q`
says that `q` is the stronger condition: `p ≤ q` exactly when `q` is contained in `p`. The book writes the order
the other way round; see the module docstring. new. -/
instance : Preorder RandomForcing where
  le p q := q.1 ⊆ p.1
  le_refl p := Set.Subset.refl p.1
  le_trans _ _ _ h₁ h₂ := Set.Subset.trans h₂ h₁

/-- Halbeisen, Related Result 155. The conditions of random forcing are exactly the closed subsets of the reals
that have positive Lebesgue measure. -/
def RelatedResult.random_forcing_conditions : Prop :=
  ∀ A : Set ℝ, (∃ p : RandomForcing, p.1 = A) ↔ (IsClosed A ∧ 0 < MeasureTheory.volume A)

/-- Halbeisen, Related Result 155. For random forcing conditions `A` and `B`, `A ≤ B` (`B` is stronger than `A`)
holds exactly when `B` is contained in `A`. The book writes `A ⊆ B` here; see the module docstring. -/
def RelatedResult.random_forcing_order : Prop :=
  ∀ A B : RandomForcing, A ≤ B ↔ B.1 ⊆ A.1

end Halbeisen

end RR155

section RR156

/-!
## Halbeisen, Related Result 156: Random forcing satisfies the countable chain condition

This file records the claim of the Related Result that random forcing satisfies the countable chain condition.
The poset is the one introduced by Related Result 155, `RandomForcing`, whose conditions are the closed subsets of
the real line with positive Lebesgue measure; this file uses that poset and its order directly, so the two items
speak about the same object. Its order is the usual one for random forcing: a condition `A` is below `B`
exactly when `B ⊆ A`, so that the smaller closed set is the stronger condition. The book's sentence in Related
Result 155 omits the reversal of the inclusion; read literally in the book's Chapter 14 convention, every two
conditions would be compatible and the claim would be trivial. We assume the usual order, as Related Result 155
does.

The claim is stated as `Halbeisen.RelatedResult.random_forcing_satisfies_ccc`, the glossary's `CCC` applied to
the poset. The further claims of the Related Result are not stated: that random forcing is proper, that it is
`ω^ω`-bounding, and that it therefore adds no Cohen reals are statements about generic extensions, and the
pointers to the literature are not mathematical claims. Nothing in this file is proved.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 156. Random forcing satisfies the countable chain condition: every antichain of
its conditions is countable. The poset is `RandomForcing` of Related Result 155. -/
def RelatedResult.random_forcing_satisfies_ccc : Prop :=
  CCC RandomForcing

end Halbeisen

end RR156

section RR158

/-!
## Halbeisen, Related Result 158: partitions of the Baire space into ω₁ disjoint closed sets

The related result has two halves. Its first claim, which the book gives without argument, is that under the
Continuum Hypothesis the singletons of the Baire space form a partition of that space into ω₁ pairwise
disjoint closed sets. This file states that claim. The remaining claims concern independence from ZFC and
generic extensions (after Stern); they are statements about provability and models, and they are not stated here.
The notion of a partition into disjoint closed sets is local to this file.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen, Related Result 158 (local notion). A family `F` of subsets of the Baire space is a
partition of that space into disjoint closed sets when every member is nonempty and closed in the Baire space,
distinct members are disjoint, and the members together cover the whole space. -/
def IsClosedPartitionOfBaireSpace (F : Set (Set (ℕ → ℕ))) : Prop :=
  (∀ P ∈ F, P.Nonempty) ∧ (∀ P ∈ F, IsBaireClosed P) ∧ (∀ P ∈ F, ∀ Q ∈ F, P ≠ Q → Disjoint P Q) ∧
    ⋃₀ F = univ

-- LOCAL DEF
/-- Halbeisen, Related Result 158 (local notion). The family of all singletons of points of the Baire
space: one singleton `{x}` for each point `x`. -/
def baireSingletons : Set (Set (ℕ → ℕ)) :=
  Set.range fun x : ℕ → ℕ => ({x} : Set (ℕ → ℕ))

/-- Halbeisen, Related Result 158. Under the Continuum Hypothesis, the family of singletons of the Baire
space is a partition of that space into disjoint closed sets, and this family has ω₁ members. The
book's remaining claims of this related result (independence from ZFC, Stern's generic extensions) are
not stated here. -/
def RelatedResult.baire_singletons_partition_under_CH : Prop :=
  CH → IsClosedPartitionOfBaireSpace baireSingletons ∧ Cardinal.mk ↥baireSingletons = Cardinal.aleph 1

end Halbeisen

end RR158

section RR159

/-!
## Halbeisen, Related Result 159: the existence of Ramsey ultrafilters

This file records the equivalence that the Related Result states between the covering number `cov(𝓜)` of the
meagre sets (the glossary's `covMeagre`) and the extendability of filters to Ramsey ultrafilters. A filter
here is a filter on `ω` all of whose members are infinite (`IsFilterInInfSubsets`), the book's standing
convention for filters in this part of the book; the book's Ramsey ultrafilters are the glossary's
`IsRamseyUltrafilter`, which are free. The equivalence is stated as a claim, without proof.

The two consistency results of the Related Result (adding `ω₂` Cohen reals, respectively `ω₂` random reals,
to a model of GCH) are forcing extensions of models and are not stated here. They are recorded as deferred
parts in the item data and are not formalised in this file.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen, Related Result 159. The covering number of the meagre sets equals the continuum if and only if
every filter on `ω` with only infinite members that is generated by fewer than `𝔠` sets extends to a Ramsey
ultrafilter. The book attributes this to Bartoszyński and Judah and states it without proof.
Reading choice: the filters are taken to have only infinite members (`IsFilterInInfSubsets`); the book's
phrase "filter" could instead mean a free filter. -/
def RelatedResult.covMeagre_eq_continuum_iff_ramsey_extension : Prop :=
  covMeagre = Cardinal.continuum ↔
    ∀ F : Filter ℕ, IsFilterInInfSubsets F →
      (∃ G : Set (Set ℕ), Cardinal.mk G < Cardinal.continuum ∧ F = Filter.generate G) →
        ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U ∧ (U : Filter ℕ) ≤ F

end Halbeisen

end RR159

section RR160

/-!
## Halbeisen, Related Result 160: the null ideal and add(N) ≤ add(M)

This file records the claims of Related Result 160, which compares the ideal N of Lebesgue null sets with
the ideal M of meagre sets. The null sets are rendered as the subsets of the reals of Lebesgue measure zero
(`nullSets`, Mathlib's `volume`), and the meagre sets are the glossary's `meagreSets` on the Baire space.
The two cardinal characteristics add(N) and add(M), the least size of a family of sets from the ideal whose
union leaves it, are local definitions used only here (`addNull`, `addMeagre`). The claims stated are that
the null sets form an ideal and that add(N) ≤ add(M), which the book credits to Bartoszyński. The book's
statements on the covering number cov(N) in forcing extensions, and its pointers to further results on
random reals, are not stated here. Nothing is proved in this file.
-/

namespace Halbeisen

open Set MeasureTheory

-- LOCAL DEF
/-- Halbeisen, Related Result 160 (local). The ideal N of Lebesgue null subsets of the reals. new. -/
def nullSets : Set (Set ℝ) :=
  {A | volume A = 0}

-- LOCAL DEF
/-- Halbeisen, Related Result 160 (local). add(N): the least cardinality of a family of null sets whose union
is not null. new. -/
noncomputable def addNull : Cardinal.{0} :=
  sInf {κ | ∃ C ⊆ nullSets, ⋃₀ C ∉ nullSets ∧ Cardinal.mk C = κ}

-- LOCAL DEF
/-- Halbeisen, Related Result 160 (local). add(M): the least cardinality of a family of meagre subsets of the
Baire space whose union is not meagre. new. -/
noncomputable def addMeagre : Cardinal.{0} :=
  sInf {κ | ∃ C ⊆ meagreSets, ⋃₀ C ∉ meagreSets ∧ Cardinal.mk C = κ}

/-- Halbeisen, Related Result 160. The null sets form an ideal of subsets of the reals: they are closed
under subsets and countable unions, and the whole line is not null. Read as a σ-ideal, as the book's
comparison with the meagre ideal suggests (reading choice; the finite-union reading would drop the
countable-union clause). -/
def RelatedResult.nullSets_is_ideal : Prop :=
  (∀ A B : Set ℝ, A ⊆ B → B ∈ nullSets → A ∈ nullSets) ∧
    (∀ S : Set (Set ℝ), S.Countable → (∀ A ∈ S, A ∈ nullSets) → ⋃₀ S ∈ nullSets) ∧
    Set.univ ∉ nullSets

/-- Halbeisen, Related Result 160. Bartoszyński's inequality add(N) ≤ add(M) between the additivity numbers of
the null ideal and the meagre ideal. -/
def RelatedResult.addNull_le_addMeagre : Prop :=
  addNull ≤ addMeagre

end Halbeisen

end RR160

section RR161

/-!
## Halbeisen, Related Result 161: Cichón's diagram

Related Result 161 gathers the inequalities of Cichón's diagram: the ZFC-provable relations among twelve
cardinal characteristics attached to the meagre and the null ideals of the reals, together with two equalities
that the text says can be shown. Each drawn inequality and each equality is stated as its own proposition in the
`RelatedResult` namespace. The uniformity number and the cofinality of an ideal are defined for an arbitrary
ideal of sets of reals, as the text defines them. The covering and additivity numbers are presupposed by the
text, and the glossary has no version for ideals of reals, so they are defined here in their standard form, with
the meagre and null ideals (`realMeagreIdeal`, `realNullIdeal`). The glossary's `IsMeagreSet` and Mathlib's
`MeasureTheory.volume` supply these ideals. Every infimum and supremum here ranges over a nonempty family, so no
value is a junk value. No hypothesis is added. The diagram's arrow from the bounding number to the dominating
number is Proposition 9.1 (`Halbeisen.boundingNumber_le_dominatingNumber`) and is not restated here.

Two parts of the item are deferred and not stated here: the claim that no further inequalities among these
characteristics can be obtained in ZFC, and the consistency results about assigning values to the characteristics,
which concern forcing extensions and provability.
-/

namespace Halbeisen

-- LOCAL DEF
/-- The meagre ideal on the reals: the subsets of `ℝ` that are meagre for the usual topology, in the glossary's
sense of `IsMeagreSet`. -/
def realMeagreIdeal : Set (Set ℝ) :=
  {A | IsMeagreSet A}

-- LOCAL DEF
/-- The null ideal on the reals: the subsets of `ℝ` of Lebesgue measure zero (Mathlib's `volume` is Lebesgue
measure on `ℝ`). -/
def realNullIdeal : Set (Set ℝ) :=
  {A | MeasureTheory.volume A = 0}

-- LOCAL DEF
/-- The uniformity number `non(I)` of an ideal `I` of sets of reals: the least cardinality of a set of reals
that does not belong to `I`. -/
noncomputable def idealNon (I : Set (Set ℝ)) : Cardinal.{0} :=
  sInf {κ | ∃ X : Set ℝ, X ∉ I ∧ Cardinal.mk X = κ}

-- LOCAL DEF
/-- The cofinality `cof(I)` of an ideal `I` of sets of reals: the least cardinality of a subfamily of `I` such
that every member of `I` is contained in some member of the subfamily. -/
noncomputable def idealCof (I : Set (Set ℝ)) : Cardinal.{0} :=
  sInf {κ | ∃ 𝒜 : Set (Set ℝ), 𝒜 ⊆ I ∧ (∀ B ∈ I, ∃ A ∈ 𝒜, B ⊆ A) ∧ Cardinal.mk 𝒜 = κ}

-- LOCAL DEF
/-- The covering number `cov(I)` of an ideal `I` of sets of reals: the least cardinality of a subfamily of `I`
whose union is the whole line. Standard form; the text uses it without defining it. -/
noncomputable def idealCov (I : Set (Set ℝ)) : Cardinal.{0} :=
  sInf {κ | ∃ 𝒜 : Set (Set ℝ), 𝒜 ⊆ I ∧ ⋃₀ 𝒜 = Set.univ ∧ Cardinal.mk 𝒜 = κ}

-- LOCAL DEF
/-- The additivity number `add(I)` of an ideal `I` of sets of reals: the least cardinality of a subfamily of `I`
whose union does not belong to `I`. Standard form; the text uses it without defining it. -/
noncomputable def idealAdd (I : Set (Set ℝ)) : Cardinal.{0} :=
  sInf {κ | ∃ 𝒜 : Set (Set ℝ), 𝒜 ⊆ I ∧ ⋃₀ 𝒜 ∉ I ∧ Cardinal.mk 𝒜 = κ}

/-- Halbeisen, Related Result 161. The covering number of the null ideal is at most the uniformity number of the
meagre ideal. -/
def RelatedResult.cov_null_le_non_meagre : Prop :=
  idealCov realNullIdeal ≤ idealNon realMeagreIdeal

/-- Halbeisen, Related Result 161. The uniformity number of the meagre ideal is at most its cofinality. -/
def RelatedResult.non_meagre_le_cof_meagre : Prop :=
  idealNon realMeagreIdeal ≤ idealCof realMeagreIdeal

/-- Halbeisen, Related Result 161. The cofinality of the meagre ideal is at most the cofinality of the null ideal. -/
def RelatedResult.cof_meagre_le_cof_null : Prop :=
  idealCof realMeagreIdeal ≤ idealCof realNullIdeal

/-- Halbeisen, Related Result 161. The cofinality of the null ideal is at most the continuum. -/
def RelatedResult.cof_null_le_continuum : Prop :=
  idealCof realNullIdeal ≤ Cardinal.continuum

/-- Halbeisen, Related Result 161. The first uncountable cardinal is at most the additivity of the null ideal. -/
def RelatedResult.aleph_one_le_add_null : Prop :=
  Cardinal.aleph 1 ≤ idealAdd realNullIdeal

/-- Halbeisen, Related Result 161. The additivity of the null ideal is at most that of the meagre ideal. -/
def RelatedResult.add_null_le_add_meagre : Prop :=
  idealAdd realNullIdeal ≤ idealAdd realMeagreIdeal

/-- Halbeisen, Related Result 161. The additivity of the meagre ideal is at most its covering number. -/
def RelatedResult.add_meagre_le_cov_meagre : Prop :=
  idealAdd realMeagreIdeal ≤ idealCov realMeagreIdeal

/-- Halbeisen, Related Result 161. The covering number of the meagre ideal is at most the uniformity number of the
null ideal. -/
def RelatedResult.cov_meagre_le_non_null : Prop :=
  idealCov realMeagreIdeal ≤ idealNon realNullIdeal

/-- Halbeisen, Related Result 161. The additivity of the null ideal is at most its covering number. -/
def RelatedResult.add_null_le_cov_null : Prop :=
  idealAdd realNullIdeal ≤ idealCov realNullIdeal

/-- Halbeisen, Related Result 161. The additivity of the meagre ideal is at most the bounding number. -/
def RelatedResult.add_meagre_le_bounding : Prop :=
  idealAdd realMeagreIdeal ≤ boundingNumber

/-- Halbeisen, Related Result 161. The bounding number is at most the uniformity number of the meagre ideal. -/
def RelatedResult.bounding_le_non_meagre : Prop :=
  boundingNumber ≤ idealNon realMeagreIdeal

/-- Halbeisen, Related Result 161. The covering number of the meagre ideal is at most the dominating number. -/
def RelatedResult.cov_meagre_le_dominating : Prop :=
  idealCov realMeagreIdeal ≤ dominatingNumber

/-- Halbeisen, Related Result 161. The dominating number is at most the cofinality of the meagre ideal. -/
def RelatedResult.dominating_le_cof_meagre : Prop :=
  dominatingNumber ≤ idealCof realMeagreIdeal

/-- Halbeisen, Related Result 161. The uniformity number of the null ideal is at most its cofinality. -/
def RelatedResult.non_null_le_cof_null : Prop :=
  idealNon realNullIdeal ≤ idealCof realNullIdeal

/-- Halbeisen, Related Result 161. The additivity of the meagre ideal is the minimum of its covering number and the
bounding number. -/
def RelatedResult.add_meagre_eq_min : Prop :=
  idealAdd realMeagreIdeal = min (idealCov realMeagreIdeal) boundingNumber

/-- Halbeisen, Related Result 161. The cofinality of the meagre ideal is the maximum of its uniformity number and
the dominating number. -/
def RelatedResult.cof_meagre_eq_max : Prop :=
  idealCof realMeagreIdeal = max (idealNon realMeagreIdeal) dominatingNumber

end Halbeisen

end RR161
