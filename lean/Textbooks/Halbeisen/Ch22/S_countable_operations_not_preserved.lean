/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.S.countable_operations_not_preserved: countable intersections and unions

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

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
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
