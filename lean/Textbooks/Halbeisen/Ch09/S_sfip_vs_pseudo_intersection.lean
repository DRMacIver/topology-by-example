/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.sfip_vs_pseudo_intersection: the sfip compared with pseudo-intersections

The item compares the strong finite intersection property (`HasSFIP`) with the existence of a
pseudo-intersection (`HasPseudoIntersection`). It makes four claims. A family of infinite sets that has a
pseudo-intersection has the sfip. Every filter on `ω` whose members are all infinite has the sfip, its
family of members being `F.sets`. No ultrafilter on `ω` whose members are all infinite has a
pseudo-intersection. Consequently the converse of the first claim fails: some family has the sfip and no
pseudo-intersection. The book gives these as general claims about arbitrary filters and ultrafilters, and
names no particular object, so each is a universal statement, and the last one is an existential statement
with no witness named.

The glossary's `IsPseudoIntersection` does not require its family to lie in `[ω]^ω`, but the book's
definition does. The first claim therefore keeps the hypothesis `F ⊆ [ω]^ω` (in Lean `infSubsets univ`),
which is the restored condition of the glossary entry. This reading is the book's, and it is flagged. The
claim holds without the restriction as well. A filter `F ⊆ [ω]^ω` is written as `IsFilterInInfSubsets F`,
and an ultrafilter `U ⊆ [ω]^ω` as `IsFilterInInfSubsets (U : Filter ℕ)`. For an ultrafilter this is
equivalent to the chapter's non-principality convention, `(U : Filter ℕ) ≤ Filter.cofinite`.

The item contains no deferred parts, and no degenerate-case hypothesis is added. Each proof follows the
book's short argument: the sfip from finitely many intersections of members of a filter, and the
non-existence of a pseudo-intersection for an ultrafilter from the splitting of an infinite set.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 9.S.sfip_vs_pseudo_intersection. A family of infinite subsets of `ω` that has a
pseudo-intersection has the strong finite intersection property. -/
theorem hasSFIP_of_hasPseudoIntersection {F : Set (Set ℕ)}
    (hF : F ⊆ infSubsets (Set.univ : Set ℕ)) (h : HasPseudoIntersection F) : HasSFIP F := by
  -- Let `y` be a pseudo-intersection and `G` a finite subfamily of `F`. Each `y \ x` (`x ∈ G`) is finite,
  -- so `y \ ⋂ G` is a finite union of finite sets. If `⋂ G` were finite, `y` would be too. The claim
  -- needs no restriction to `[ω]^ω` (`hF` is not used).
  have _unused := hF
  intro G hG
  obtain ⟨y, hyinf, hyA⟩ := h
  by_contra hfin
  rw [Set.not_infinite] at hfin
  apply hyinf
  refine Set.Finite.subset (hfin.union (Set.Finite.biUnion G.finite_toSet
    (t := fun x => y \ x) (fun x hx => hyA x (hG hx)))) ?_
  intro n hn
  by_cases hm : n ∈ ⋂ x ∈ G, x
  · exact Or.inl hm
  · right
    simp only [Set.mem_iInter₂, not_forall] at hm
    obtain ⟨x, hx, hnx⟩ := hm
    exact Set.mem_biUnion (show x ∈ (G : Set (Set ℕ)) from hx) ⟨hn, hnx⟩

/-- Halbeisen 9.S.sfip_vs_pseudo_intersection. Every filter on `ω` all of whose members are infinite
has the strong finite intersection property, its family of members being `F.sets`. -/
theorem hasSFIP_sets_of_filter {F : Filter ℕ} (hF : IsFilterInInfSubsets F) : HasSFIP F.sets := by
  -- The intersection of finitely many members of `F` is a member of `F`, hence infinite.
  intro G hG
  have hmem : (⋂ x ∈ G, x) ∈ F :=
    (Filter.biInter_finset_mem (s := fun x : Set ℕ => x) G).2 (fun x hx => hG hx)
  exact hF _ hmem

/-- Halbeisen 9.S.sfip_vs_pseudo_intersection. No ultrafilter on `ω` all of whose members are infinite
has a pseudo-intersection. -/
theorem not_hasPseudoIntersection_sets_of_ultrafilter (U : Ultrafilter ℕ)
    (hU : IsFilterInInfSubsets (U : Filter ℕ)) :
    ¬ HasPseudoIntersection (U : Filter ℕ).sets := by
  -- Suppose `y` is a pseudo-intersection of the members of `U`. Split the infinite set `y` by some `t`
  -- (`t` and `y \ t` infinite). One of `t` and its complement lies in `U`; the one in `U` would make
  -- `y \ t` or `y ∩ t` finite, a contradiction.
  have _unused := hU
  rintro ⟨y, hy, hsub⟩
  obtain ⟨t, -, hs⟩ := exists_subset_splits_of_infinite hy
  rcases U.mem_or_compl_mem t with ht | ht
  · exact hs.2 (hsub t ht)
  · have h := hsub tᶜ ht
    unfold AlmostSubset at h
    rw [Set.sdiff_compl] at h
    exact hs.1 h

/-- Halbeisen 9.S.sfip_vs_pseudo_intersection. The converse of the first claim fails: some family of
subsets of `ω` has the strong finite intersection property and no pseudo-intersection. -/
theorem exists_hasSFIP_not_hasPseudoIntersection :
    ∃ F : Set (Set ℕ), HasSFIP F ∧ ¬ HasPseudoIntersection F := by
  -- The hyperfilter is a non-principal ultrafilter, so its members have the sfip and no
  -- pseudo-intersection (the two results above, specialised to it).
  refine ⟨(Filter.hyperfilter ℕ : Filter ℕ).sets,
    hasSFIP_sets_of_nonprincipal (Filter.hyperfilter_le_cofinite (α := ℕ)), ?_⟩
  exact not_hasPseudoIntersection_sets_of_nonprincipal (Filter.hyperfilter ℕ)

end Halbeisen
