/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Separation.GDelta
public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# A perfectly normal space of weight at most `𝔠` without countable tightness

The witness is the set `ℕ × ℝ` of isolated points together with one extra point `∞`, whose
neighbourhoods are the sets containing `∞` and all points `(n, r)` with `n ≥ N`, except
countably many. Every subset not containing `∞` is open, and every set containing `∞` is the
intersection of the open sets obtained by adding the levels `n ≥ N`; so every set is a `G_δ`,
and two disjoint closed sets are separated by a clopen set. A base consists of the singletons of
the isolated points and the sets indexed by a level `N` and a sequence enumerating the removed
points, so the weight is at most `𝔠 ^ ℵ₀ = 𝔠`. The point `∞` lies in the closure of the isolated
points but not in the closure of any countable set of isolated points.

The space and its properties are in the namespace `TopologyByExample.CocountableLevelsSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample

/-- The points of `ℕ × ℝ` together with one extra point `none`. -/
def CocountableLevelsSpace : Type := Option (ℕ × ℝ)

namespace CocountableLevelsSpace

/-- Open sets: a set containing `none` must contain, from some level on, all but countably many
points. -/
instance : TopologicalSpace CocountableLevelsSpace where
  IsOpen U := none ∈ U → ∃ N : ℕ, {q : ℕ × ℝ | N ≤ q.1 ∧ some q ∉ U}.Countable
  isOpen_univ _ := ⟨0, countable_empty.mono fun _ h ↦ h.2 (mem_univ _)⟩
  isOpen_inter U V hU hV h := by
    obtain ⟨M, hM⟩ := hU h.1
    obtain ⟨N, hN⟩ := hV h.2
    refine ⟨max M N, (hM.union hN).mono ?_⟩
    rintro q ⟨hq, hqUV⟩
    by_cases hqU : some q ∈ U
    · exact Or.inr ⟨(le_max_right _ _).trans hq, fun h ↦ hqUV ⟨hqU, h⟩⟩
    · exact Or.inl ⟨(le_max_left _ _).trans hq, hqU⟩
  isOpen_sUnion S hS h := by
    obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 h
    obtain ⟨N, hN⟩ := hS U hUS hU
    refine ⟨N, hN.mono ?_⟩
    rintro q ⟨hq, hqS⟩
    exact ⟨hq, fun h ↦ hqS (mem_sUnion_of_mem h hUS)⟩

/-- The defining description of the open sets. -/
theorem isOpenIff {U : Set CocountableLevelsSpace} :
    IsOpen U ↔ (none ∈ U → ∃ N : ℕ, {q : ℕ × ℝ | N ≤ q.1 ∧ some q ∉ U}.Countable) :=
  Iff.rfl

/-- Every set avoiding `none` is open. -/
theorem isOpenOfNotMem {U : Set CocountableLevelsSpace} (h : none ∉ U) : IsOpen U :=
  isOpenIff.2 fun h' ↦ (h h').elim

/-- Every subset is a `G_δ` set. -/
theorem isGδ (F : Set CocountableLevelsSpace) : IsGδ F := by
  by_cases hF : none ∈ F
  · have hEq : F = ⋂ N : ℕ, (F ∪ {x | ∃ q : ℕ × ℝ, N ≤ q.1 ∧ x = some q}) := by
      ext x
      refine ⟨fun hx ↦ mem_iInter.2 fun N ↦ Or.inl hx, fun hx ↦ ?_⟩
      by_contra hxF
      cases x with
      | none => exact hxF hF
      | some q =>
        rcases mem_iInter.1 hx (q.1 + 1) with h | ⟨q', hq', hqq'⟩
        · exact hxF h
        · cases hqq'
          omega
    rw [hEq]
    refine IsGδ.iInter_of_isOpen fun N ↦ isOpenIff.2 fun _ ↦ ⟨N, ?_⟩
    refine countable_empty.mono ?_
    rintro q ⟨hq, hqF⟩
    exact hqF (Or.inr ⟨q, hq, rfl⟩)
  · exact (isOpenOfNotMem hF).isGδ

instance : PerfectlyNormalSpace CocountableLevelsSpace where
  normal s t hs ht hst := by
    by_cases hns : none ∈ s
    · have hnt : none ∉ t := fun h ↦ hst.ne_of_mem hns h rfl
      exact ⟨tᶜ, t, ht.isOpen_compl, isOpenOfNotMem hnt, hst.subset_compl_right, subset_rfl,
        disjoint_compl_left⟩
    · exact ⟨s, sᶜ, isOpenOfNotMem hns, hs.isOpen_compl, subset_rfl, hst.subset_compl_left,
        disjoint_compl_right⟩
  closed_gdelta h _ := isGδ h

/-- The basic open sets around `none`. -/
def tailSet (N : ℕ) (g : ℕ → ℕ × ℝ) : Set CocountableLevelsSpace :=
  {x | x = none ∨ ∃ q : ℕ × ℝ, N ≤ q.1 ∧ q ∉ range g ∧ x = some q}

/-- The base: singletons of isolated points and the sets `tailSet N g`. -/
def baseMap : (ℕ × ℝ) ⊕ (ℕ × (ℕ → ℕ × ℝ)) → Set CocountableLevelsSpace
  | Sum.inl q => {some q}
  | Sum.inr p => tailSet p.1 p.2

/-- The sets `tailSet N g` are open. -/
theorem isOpenTailSet (N : ℕ) (g : ℕ → ℕ × ℝ) : IsOpen (tailSet N g) := by
  refine isOpenIff.2 fun _ ↦ ⟨N, (countable_range g).mono ?_⟩
  rintro q ⟨hq, hqU⟩
  by_contra hg
  exact hqU (Or.inr ⟨q, hq, hg, rfl⟩)

/-- The sets `baseMap i` form a basis. -/
theorem isTopologicalBasis : IsTopologicalBasis (range baseMap) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨i | ⟨N, g⟩, rfl⟩
    · exact isOpenOfNotMem fun h ↦ by cases (mem_singleton_iff.1 h)
    · exact isOpenTailSet N g
  · intro x U hxU hU
    cases x with
    | some q => exact ⟨_, ⟨Sum.inl q, rfl⟩, rfl, singleton_subset_iff.2 hxU⟩
    | none =>
      obtain ⟨N, hN⟩ := isOpenIff.1 hU hxU
      obtain ⟨g, hg⟩ := ((hN.insert (0, 0)).exists_eq_range (insert_nonempty _ _))
      refine ⟨_, ⟨Sum.inr (N, g), rfl⟩, Or.inl rfl, ?_⟩
      rintro _ (rfl | ⟨q, hq, hqg, rfl⟩)
      · exact hxU
      · by_contra hqU
        exact hqg (hg ▸ mem_insert_of_mem _ ⟨hq, hqU⟩)

/-- The index type of the basis has cardinality at most `𝔠`. -/
theorem mkDomain : #((ℕ × ℝ) ⊕ (ℕ × (ℕ → ℕ × ℝ))) ≤ 𝔠 := by
  have h1 : #(ℕ × ℝ) = 𝔠 := by
    simp [mk_prod, mk_real, aleph0_le_continuum]
  have h2 : #(ℕ → ℕ × ℝ) = 𝔠 := by
    rw [← power_def, h1]
    simp [continuum_power_aleph0]
  have h3 : #(ℕ × (ℕ → ℕ × ℝ)) = 𝔠 := by
    simp [mk_prod, h2, aleph0_le_continuum]
  rw [mk_sum, lift_id, lift_id, h1, h3, add_eq_self aleph0_le_continuum]

instance : WeightAtMostContinuum CocountableLevelsSpace :=
  ⟨⟨_, isTopologicalBasis, mk_range_le.trans mkDomain⟩⟩

/-- The space does not have countable tightness at `none`. -/
theorem notCountablyTightSpace : ¬ CountablyTightSpace CocountableLevelsSpace := by
  rintro ⟨h⟩
  have hcl : (none : CocountableLevelsSpace) ∈
      closure (X := CocountableLevelsSpace) (range fun q : ℕ × ℝ ↦ some q) := by
    refine (mem_closure_iff (X := CocountableLevelsSpace)).2 fun o ho hno ↦ ?_
    obtain ⟨N, hN⟩ := isOpenIff.1 ho hno
    have hc := hN.preimage (Prod.mk_right_injective N)
    obtain ⟨r, hr⟩ : ∃ r : ℝ, r ∉ Prod.mk N ⁻¹' {q : ℕ × ℝ | N ≤ q.1 ∧ some q ∉ o} := by
      by_contra hall
      push Not at hall
      exact Cardinal.not_countable_real (hc.mono fun r _ ↦ hall r)
    refine ⟨some (N, r), ?_, (N, r), rfl⟩
    by_contra hro
    exact hr ⟨le_rfl, hro⟩
  obtain ⟨C, hCA, hC, hnC⟩ := h _ (none : CocountableLevelsSpace) hcl
  have hnotin : (none : CocountableLevelsSpace) ∉ C := fun hn ↦ by
    obtain ⟨q, hq⟩ := hCA hn
    cases hq
  have hopen : IsOpen Cᶜ := isOpenIff.2 fun _ ↦
    ⟨0, (hC.preimage (Option.some_injective _)).mono fun q hq ↦ not_not.1 hq.2⟩
  obtain ⟨x, hx1, hx2⟩ := (mem_closure_iff (X := CocountableLevelsSpace)).1 hnC _ hopen hnotin
  exact hx1 hx2

end CocountableLevelsSpace

end TopologyByExample
