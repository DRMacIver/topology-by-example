/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.p_well_defined_leq_c: the pseudo-intersection number is well defined and at most `𝔠`

The item justifies, in a single sentence, that the pseudo-intersection number `𝔭` is well defined and
satisfies `𝔭 ≤ 𝔠`. Its justification uses three facts about ultrafilters on `ω` viewed as families of
infinite sets: such a family has the strong finite intersection property, it has no pseudo-intersection,
and it has cardinality `𝔠`. The item is stated as a remark, so each of these facts, the existence of such an
ultrafilter, and the two conclusions are formalized as separate theorems. The first three are claims about
an arbitrary ultrafilter on `ω` whose members are all infinite (the glossary's `IsFilterInInfSubsets`, which
is the book's ultrafilter on `[ω]^ω`); the existence claim is the presupposition that makes `𝔭` well defined.
The conclusions are stated for the glossary's `pseudoIntersectionNumber`, with no hypothesis.

The family of members of such an ultrafilter is `(U : Filter ℕ).sets`, and the restriction of the family
to `[ω]^ω` is stated explicitly, as the glossary's restored condition for the pseudo-intersection notion
requires. The item contains no deferred parts. No degenerate-case hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-! Helpers for the cardinality claim. A set `J ⊆ ω` is spread out as the set `pieceSet J` of naturals whose
first pairing coordinate lies in `J`. For an ultrafilter `U`, `sel U A` picks whichever of `A` and its
complement lies in `U`. Different index sets give different pieces, so the choices are pairwise distinct. -/

/-- The naturals whose first unpairing coordinate lies in `J`. -/
private def pieceSet (J : Set ℕ) : Set ℕ :=
  {m | (Nat.unpair m).1 ∈ J}

/-- The index set of a subset of `ω`: `0` together with the successors of the elements of `S`. Its
value at `0` is always `0`, which keeps the chosen pieces containing `0`. -/
private def indexSet (S : Set ℕ) : Set ℕ :=
  insert 0 (Nat.succ '' S)

open Classical in
/-- Whichever of `A` and `Aᶜ` belongs to `U`. -/
private noncomputable def sel (U : Ultrafilter ℕ) (A : Set ℕ) : Set ℕ :=
  if A ∈ U then A else Aᶜ

private theorem sel_mem (U : Ultrafilter ℕ) (A : Set ℕ) : sel U A ∈ U := by
  unfold sel
  split_ifs with h
  · exact h
  · exact (U.compl_mem_iff_notMem).2 h

private theorem sel_eq_or (U : Ultrafilter ℕ) (A : Set ℕ) : sel U A = A ∨ sel U A = Aᶜ := by
  unfold sel
  split_ifs with h
  · exact Or.inl rfl
  · exact Or.inr rfl

private theorem zero_mem_pieceSet {J : Set ℕ} : (0 : ℕ) ∈ pieceSet J ↔ (0 : ℕ) ∈ J := by
  simp [pieceSet, Nat.unpair_zero]

private theorem pieceSet_injective {J K : Set ℕ} (h : pieceSet J = pieceSet K) : J = K := by
  ext n
  have key : ∀ L : Set ℕ, Nat.pair n 0 ∈ pieceSet L ↔ n ∈ L := fun L => by
    simp [pieceSet, Nat.unpair_pair]
  rw [← key J, ← key K, h]

private theorem mem_indexSet_succ (S : Set ℕ) (n : ℕ) : n ∈ S ↔ n.succ ∈ indexSet S := by
  simp [indexSet]

private theorem indexSet_injective {S T : Set ℕ} (h : indexSet S = indexSet T) : S = T := by
  ext n
  rw [mem_indexSet_succ S n, mem_indexSet_succ T n, h]

private theorem eq_of_sel_eq {A B Z : Set ℕ} (hA : (0 : ℕ) ∈ A) (hB : (0 : ℕ) ∈ B)
    (h1 : Z = A ∨ Z = Aᶜ) (h2 : Z = B ∨ Z = Bᶜ) : A = B := by
  rcases h1 with rfl | rfl <;> rcases h2 with h2 | h2
  · exact h2
  · exact absurd hA (by rw [h2]; exact fun h => h hB)
  · exact absurd hB (by rw [← h2]; exact fun h => h hA)
  · exact compl_injective h2

/-- Halbeisen 9.S.p_well_defined_leq_c. Ultrafilters on `ω` whose members are all infinite exist. -/
theorem exists_ultrafilter_isFilterInInfSubsets :
    ∃ U : Ultrafilter ℕ, IsFilterInInfSubsets (U : Filter ℕ) := by
  have h := Filter.hyperfilter_le_cofinite (α := ℕ)
  exact ⟨_, (nonprincipal_iff_members_infinite _).1 h⟩

/-- Halbeisen 9.S.p_well_defined_leq_c. The family of members of an ultrafilter on `ω` whose members are all
infinite is a family of infinite subsets of `ω`. -/
theorem ultrafilter_sets_subset_infSubsets {U : Ultrafilter ℕ}
    (hU : IsFilterInInfSubsets (U : Filter ℕ)) :
    (U : Filter ℕ).sets ⊆ infSubsets (Set.univ : Set ℕ) := by
  intro x hx
  exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hU x hx⟩

/-- Halbeisen 9.S.p_well_defined_leq_c. The family of members of such an ultrafilter has the strong finite
intersection property. -/
theorem ultrafilter_sets_hasSFIP {U : Ultrafilter ℕ}
    (hU : IsFilterInInfSubsets (U : Filter ℕ)) :
    HasSFIP (U : Filter ℕ).sets :=
  hasSFIP_sets_of_nonprincipal ((nonprincipal_iff_members_infinite U).2 hU)

/-- Halbeisen 9.S.p_well_defined_leq_c. The family of members of such an ultrafilter has no
pseudo-intersection. -/
theorem ultrafilter_sets_not_hasPseudoIntersection {U : Ultrafilter ℕ}
    (hU : IsFilterInInfSubsets (U : Filter ℕ)) :
    ¬ HasPseudoIntersection (U : Filter ℕ).sets := by
  -- The argument below works for every ultrafilter; the hypothesis is kept as stated in the item.
  have _ := hU
  exact not_hasPseudoIntersection_sets_of_nonprincipal U

/-- Halbeisen 9.S.p_well_defined_leq_c. Every ultrafilter on `ω` whose members are all infinite, viewed as
its family of members, has cardinality `𝔠`. The argument: the members are subsets of `ω`, so there are at
most `𝔠` of them; conversely, distinct index sets `S ⊆ ω` (containing `0`) are sent to distinct members of `U`,
namely whichever of the two sets `{m | first coordinate of m ∈ indexSet S}` and its complement lies in `U`. -/
theorem ultrafilter_sets_card_eq_continuum {U : Ultrafilter ℕ}
    (hU : IsFilterInInfSubsets (U : Filter ℕ)) :
    #((U : Filter ℕ).sets) = Cardinal.continuum := by
  -- The counting argument below works for every ultrafilter; the hypothesis is kept as stated in the item.
  have _ := hU
  apply le_antisymm
  · exact (Cardinal.mk_set_le _).trans (le_of_eq Cardinal.mk_set_nat)
  · -- Map each `S ⊆ ω` to the member of `U` among `pieceSet (indexSet S)` and its complement.
    let ψ : Set ℕ → (U : Filter ℕ).sets := fun S =>
      ⟨sel U (pieceSet (indexSet S)), sel_mem U _⟩
    have hψ : Function.Injective ψ := by
      intro S T h
      have hv : sel U (pieceSet (indexSet S)) = sel U (pieceSet (indexSet T)) :=
        congrArg Subtype.val h
      have hA : (0 : ℕ) ∈ pieceSet (indexSet S) :=
        zero_mem_pieceSet.2 (Or.inl rfl)
      have hB : (0 : ℕ) ∈ pieceSet (indexSet T) :=
        zero_mem_pieceSet.2 (Or.inl rfl)
      have hAB := eq_of_sel_eq hA hB (sel_eq_or U _) (hv ▸ sel_eq_or U _)
      exact indexSet_injective (pieceSet_injective hAB)
    have hle := Cardinal.mk_le_of_injective hψ
    rw [Cardinal.mk_set_nat] at hle
    exact hle

/-- Halbeisen 9.S.p_well_defined_leq_c. The pseudo-intersection number is well defined: some family of
infinite subsets of `ω` has the strong finite intersection property, has no pseudo-intersection, and has
cardinality exactly `𝔭`. -/
theorem pseudoIntersectionNumber_attained :
    ∃ F : Set (Set ℕ), F ⊆ infSubsets (Set.univ : Set ℕ) ∧ HasSFIP F ∧ ¬ HasPseudoIntersection F ∧
      #F = pseudoIntersectionNumber :=
  pseudoIntersectionNumber_exists_witness

/-- Halbeisen 9.S.p_well_defined_leq_c. The pseudo-intersection number is at most the cardinality of the
family of members of any ultrafilter on `ω` whose members are all infinite. This is the argument that
the item gives. -/
theorem pseudoIntersectionNumber_le_of_ultrafilter {U : Ultrafilter ℕ}
    (hU : IsFilterInInfSubsets (U : Filter ℕ)) :
    pseudoIntersectionNumber ≤ #((U : Filter ℕ).sets) :=
  pseudoIntersectionNumber_le_of_witness
    ((ultrafilter_sets_hasSFIP hU).subset_infSubsets) (ultrafilter_sets_hasSFIP hU)
    (ultrafilter_sets_not_hasPseudoIntersection hU)

/-- Halbeisen 9.S.p_well_defined_leq_c. The pseudo-intersection number satisfies `𝔭 ≤ 𝔠`. -/
theorem pseudoIntersectionNumber_le_continuum_of_item :
    pseudoIntersectionNumber ≤ Cardinal.continuum :=
  pseudoIntersectionNumber_le_continuum

end Halbeisen
