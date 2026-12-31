/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCondensationPoints

/-!
# Splitting an uncountable set at condensation points

Two regions with uncountable intersection with the original set
suffice away from a countable set of exceptions. Each exception can
be dealt with separately.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialMore.Weak

variable {X : Type*} [TopologicalSpace X] [HereditarilyParacompactSpace X]

private theorem split_points (hn : ∀ P : Set X, NoetherianSpace P → P.Countable)
    {P : Set X} (hp : ¬P.Countable) :
    ∃ U : Set X, IsOpen U ∧ (U ∩ P).Nonempty ∧ (P \ closure U).Nonempty := by
  classical
  by_contra! h
  apply hp
  apply hn
  apply (noetherianSpace_set_iff _).mpr
  intro T ht
  rcases T.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  apply isCompact_of_finite_subcover
  intro ι V ho he
  obtain ⟨i, hi⟩ := mem_iUnion.mp (he hx)
  have hno : NoetherianSpace (T \ V i : Set X) :=
    HereditarilyParacompactSpace.noetherian_of_contact (ho i) hi (fun _ hy ↦ hy.2)
      (fun y hy U hu hxu ↦ by
        by_contra hn
        have hne : (P \ closure U).Nonempty := ⟨y, ht hy.1, hn⟩
        exact hne.ne_empty (h U hu ⟨x, hxu, ht hx⟩))
  have hk := (noetherianSpace_set_iff _).mp hno _ Subset.rfl
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover V ho (sdiff_subset.trans he)
  refine ⟨insert i F, fun y hy ↦ ?_⟩
  by_cases h : y ∈ V i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self .., h⟩
  obtain ⟨j, hj, he⟩ := mem_iUnion₂.mp (hF ⟨hy, h⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, he⟩

omit [HereditarilyParacompactSpace X] in
private theorem thin_away (hs : ∀ x : X, (saturation {x}).Countable)
    {B : X → ℕ → Set X} (hb : ∀ U : Set X, IsOpen U → ∀ y ∈ U, ∃ n, B y n ⊆ U)
    {A : Set X} (ha : ¬A.Countable) (x : X) : ∃ n, ¬(A \ B x n).Countable := by
  by_contra! h
  apply ha
  apply ((hs x).union (countable_iUnion h)).mono
  intro z hz
  by_cases he : ∃ n, z ∉ B x n
  · obtain ⟨n, hn⟩ := he
    exact .inr (mem_iUnion.mpr ⟨n, hz, hn⟩)
  refine .inl (mem_sInter.mpr fun U hu ↦ ?_)
  obtain ⟨n, hn⟩ := hb _ hu.1 _ (hu.2 rfl)
  exact hn (by_contra fun h ↦ he ⟨n, h⟩)

/-- A countable family of uncountable subsets can avoid a weak basic
set at every point, with a different choice allowed at each point. -/
theorem split_large [Weak X] (hs : ∀ x : X, (saturation {x}).Countable)
    (hn : ∀ P : Set X, NoetherianSpace P → P.Countable)
    {B : X → ℕ → Set X} (hb : ∀ U : Set X, IsOpen U → ∀ y ∈ U, ∃ n, B y n ⊆ U)
    {A : Set X} (hk : WayBelowOpen A univ) (ha : ¬A.Countable) :
    ∃ F : Set (Set X), F.Countable ∧ (∀ T ∈ F, T ⊆ A ∧ ¬T.Countable) ∧
      ∀ y : X, ∃ T ∈ F, ∃ n, Disjoint T (B y n) := by
  have hc : ¬ (condensation A).Countable := mt (countable_of_condensation hs hk) ha
  obtain ⟨U, hu, ⟨x, hx, hcx⟩, y, hcy, hy⟩ := split_points hn hc
  obtain ⟨V, hv, hxv, hno⟩ := HereditarilyParacompactSpace.shrink hu hx
  let W := (closure U)ᶜ
  have hw : IsOpen W := isClosed_closure.isOpen_compl
  choose k hsmall using thin_away hs hb ha
  let R := closure V \ U
  let G := fun z ↦ A \ B z (k z)
  let F := insert (V ∩ A) (insert (W ∩ A) (G '' R))
  refine ⟨F, (((hn R hno).image G).insert _).insert _, ?_, ?_⟩
  · rintro T (rfl | rfl | ⟨z, _, rfl⟩)
    · exact ⟨inter_subset_right, hcx _ hv hxv⟩
    · exact ⟨inter_subset_right, hcy _ hw hy⟩
    exact ⟨sdiff_subset, hsmall z⟩
  intro z
  by_cases hz : z ∈ U
  · obtain ⟨n, hn⟩ := hb _ hu _ hz
    exact ⟨_, .inr (.inl rfl), n, disjoint_left.mpr fun _ h h' ↦ h.1 (subset_closure (hn h'))⟩
  by_cases he : z ∈ closure V
  · exact ⟨G z, .inr (.inr (mem_image_of_mem _ ⟨he, hz⟩)), k z, disjoint_sdiff_left⟩
  obtain ⟨n, hn⟩ := hb _ isClosed_closure.isOpen_compl _ he
  exact ⟨_, .inl rfl, n, disjoint_left.mpr fun _ h h' ↦ hn h' (subset_closure h.1)⟩

end TopologyByExample.RadialMore.Weak
