/-
Copyright (c) 2026 Deklan Webster, David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver, Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.Finset.Powerset
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Order.Filter.Cofinite
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Instances.ENNReal.Lemmas
public import Mathlib.Topology.Instances.Nat
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.Irreducible
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Separation.GDelta
import all TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Spaces.CofiniteAndFilter.Bundle01`

Consolidated from 12 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CocountableLevelsSpace
section _Consolidated_001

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

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CofiniteWithDiscreteTail
section _Consolidated_002

/-!
# The cofinite line with a discrete tail

The carrier is `ℝ ⊕ ℕ`. A set `U` is open if it is empty or `inl ⁻¹' U` has finite complement
in `ℝ`, with no restriction on the `ℕ` summand.

Equivalently, the closed sets are the whole space and the sets whose intersection with the `ℝ`
summand is finite. Every singleton is closed (so the space is T₁), the `ℕ` summand is a
countably infinite closed discrete subspace, and any two nonempty open sets meet in the `ℝ`
summand (so the space is hyperconnected).

Because every nonempty open set `U` meets `ℝ` in a cofinite set of cardinality `𝔠`, any two
distinct points of `U` can be joined by an injective map `γ : [0, 1] → U` sending `(0, 1)` into
the `ℝ` summand; every proper closed set meets `γ([0, 1])` in a finite set, so `γ` is continuous.
Thus every open set is arc connected, and the space is both arc connected and locally arc
connected. On the other hand, the countable open cover `U n = range inl ∪ {inr n}` admits no
point-finite open refinement, so the space is not countably metacompact.

## Main statements

* `TopologyByExample.CofiniteWithDiscreteTail`: the space `ℝ ⊕ ℕ` with the topology above.
* `TopologyByExample.CofiniteWithDiscreteTail.t1Space`: the space is T₁.
* `TopologyByExample.CofiniteWithDiscreteTail.preirreducibleSpace`: the space is hyperconnected.
* `TopologyByExample.CofiniteWithDiscreteTail.injectivelyPathConnectedSpace`: the space is arc
connected.
* `TopologyByExample.CofiniteWithDiscreteTail.locallyInjectivelyPathConnectedSpace`: the space is
locally arc
  connected.
* `TopologyByExample.CofiniteWithDiscreteTail.not_biconnectedSpace`: the space is not biconnected.
* `TopologyByExample.CofiniteWithDiscreteTail.not_countablyMetacompactSpace`: the space is not
  countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace unitInterval
open scoped Cardinal

namespace TopologyByExample

/-- The disjoint union `ℝ ⊕ ℕ` equipped with the cofinite topology on the real summand and no
restriction on the natural-number tail. -/
def CofiniteWithDiscreteTail : Type := ℝ ⊕ ℕ

namespace CofiniteWithDiscreteTail

/-- Inclusion of the real summand into `CofiniteWithDiscreteTail`. -/
def inl (r : ℝ) : CofiniteWithDiscreteTail := Sum.inl r

/-- Inclusion of the natural-number tail into `CofiniteWithDiscreteTail`. -/
def inr (n : ℕ) : CofiniteWithDiscreteTail := Sum.inr n

/-- The inclusion of the real summand is injective. -/
theorem inl_injective : Function.Injective inl := fun _ _ h ↦ Sum.inl.inj h

/-- The inclusion of the natural-number tail is injective. -/
theorem inr_injective : Function.Injective inr := fun _ _ h ↦ Sum.inr.inj h

/-- Points in the real summand and the natural-number tail are distinct. -/
theorem inl_ne_inr (r : ℝ) (n : ℕ) : inl r ≠ inr n := Sum.inl_ne_inr

/-- Every point lies in either the real summand or the natural-number tail. -/
theorem eq_inl_or_inr (x : CofiniteWithDiscreteTail) :
    (∃ r : ℝ, x = inl r) ∨ (∃ n : ℕ, x = inr n) := by
  cases x with
  | inl r => exact Or.inl ⟨r, rfl⟩
  | inr n => exact Or.inr ⟨n, rfl⟩

/-- The topology on `ℝ ⊕ ℕ` in which a nonempty set is open iff its intersection with `ℝ` is
cofinite. -/
instance : TopologicalSpace CofiniteWithDiscreteTail where
  IsOpen U := U = ∅ ∨ (univ \ (inl ⁻¹' U)).Finite
  isOpen_univ := Or.inr (by simp)
  isOpen_inter s t hs ht := by
    rcases hs with rfl | hs
    · exact Or.inl (empty_inter t)
    rcases ht with rfl | ht
    · exact Or.inl (inter_empty s)
    refine Or.inr ?_
    rw [preimage_inter, sdiff_inter]
    exact hs.union ht
  isOpen_sUnion S hS := by
    rcases (⋃₀ S).eq_empty_or_nonempty with h | ⟨x, s, hsS, hxs⟩
    · exact Or.inl h
    rcases hS s hsS with rfl | hs
    · exact absurd hxs (notMem_empty x)
    refine Or.inr (hs.subset ?_)
    exact sdiff_subset_sdiff_right (preimage_mono (subset_sUnion_of_mem hsS))

/-- A set in `CofiniteWithDiscreteTail` is open iff it is empty or its intersection with `ℝ` has
finite complement. -/
theorem isOpen_iff {U : Set CofiniteWithDiscreteTail} :
    IsOpen U ↔ U = ∅ ∨ (inl ⁻¹' U)ᶜ.Finite := by
  change (U = ∅ ∨ (univ \ (inl ⁻¹' U)).Finite) ↔ _
  rw [compl_eq_univ_sdiff]

/-- A set in `CofiniteWithDiscreteTail` is closed iff it is the whole space or its intersection
with `ℝ` is finite. -/
theorem isClosed_iff {F : Set CofiniteWithDiscreteTail} :
    IsClosed F ↔ F = univ ∨ (inl ⁻¹' F).Finite := by
  rw [← isOpen_compl_iff, isOpen_iff, compl_empty_iff, preimage_compl, compl_compl]

/-- The space is nonempty. -/
instance : Nonempty CofiniteWithDiscreteTail := ⟨inl 0⟩

/-- The space has at least two points. -/
instance : Nontrivial CofiniteWithDiscreteTail :=
  ⟨inl 0, inl 1, fun h ↦ zero_ne_one (inl_injective h)⟩

/-- Every singleton is closed because its intersection with `ℝ` has at most one point. -/
instance : T1Space CofiniteWithDiscreteTail where
  t1 x := isClosed_iff.2 (Or.inr ((subsingleton_singleton (a := x)).preimage inl_injective).finite)

/-- The space is T₁. -/
theorem t1Space : T1Space CofiniteWithDiscreteTail := inferInstance

/-- Any two nonempty open sets have cofinite intersections with `ℝ`, so they meet. -/
instance : PreirreducibleSpace CofiniteWithDiscreteTail where
  isPreirreducible_univ U V hU hV hU' hV' := by
    have hUf : (inl ⁻¹' U)ᶜ.Finite :=
      (isOpen_iff.1 hU).resolve_left (hU'.mono inter_subset_right).ne_empty
    have hVf : (inl ⁻¹' V)ᶜ.Finite :=
      (isOpen_iff.1 hV).resolve_left (hV'.mono inter_subset_right).ne_empty
    have hunion : ((inl ⁻¹' U)ᶜ ∪ (inl ⁻¹' V)ᶜ).Finite := hUf.union hVf
    obtain ⟨r, hr⟩ := hunion.exists_notMem
    simp only [mem_union, mem_compl_iff, mem_preimage, not_or, not_not] at hr
    exact ⟨inl r, trivial, hr.1, hr.2⟩

/-- The space is hyperconnected. -/
theorem preirreducibleSpace : PreirreducibleSpace CofiniteWithDiscreteTail := inferInstance

/-- An injective map from `[0, 1]` sending `(0, 1)` into the real summand is continuous. -/
theorem continuous_of_injective_interior {γ : I → CofiniteWithDiscreteTail}
    (hγ : Function.Injective γ)
    (hint : ∀ t : I, t ≠ 0 → t ≠ 1 → ∃ r : ℝ, γ t = inl r) :
    Continuous γ := by
  refine continuous_iff_isClosed.2 fun F hF ↦ ?_
  rcases isClosed_iff.1 hF with rfl | hfin
  · simp
  have hsub : γ ⁻¹' F ⊆ ({0, 1} : Set I) ∪ γ ⁻¹' (inl '' (inl ⁻¹' F)) := by
    intro t ht
    by_cases h0 : t = 0
    · exact Or.inl (Or.inl h0)
    by_cases h1 : t = 1
    · exact Or.inl (Or.inr h1)
    obtain ⟨r, hr⟩ := hint t h0 h1
    refine Or.inr ?_
    rw [mem_preimage, hr]
    exact ⟨r, by rwa [mem_preimage, ← hr], rfl⟩
  have hfin_pre : (γ ⁻¹' F).Finite := by
    refine ((toFinite ({0, 1} : Set I)).union ?_).subset hsub
    exact (hfin.image inl).preimage hγ.injOn
  exact hfin_pre.isClosed

/-- Every open subset of `CofiniteWithDiscreteTail` is arc connected in its subspace topology. -/
theorem injectivelyPathConnectedSpace_of_isOpen {U : Set CofiniteWithDiscreteTail} (hU : IsOpen U) :
    InjectivelyPathConnectedSpace U := by
  classical
  refine ⟨fun x y hxy ↦ ?_⟩
  have hU_ne : U.Nonempty := ⟨x.val, x.property⟩
  have hU_fin : (inl ⁻¹' U)ᶜ.Finite := (isOpen_iff.1 hU).resolve_left hU_ne.ne_empty
  set G : Set ℝ := (inl ⁻¹' U)ᶜ ∪ (inl ⁻¹' {x.val, y.val})
  have hG : G.Finite := hU_fin.union
    ((toFinite ({x.val, y.val} : Set CofiniteWithDiscreteTail)).preimage inl_injective.injOn)
  have hmk : #(Gᶜ : Set ℝ) = #ℝ :=
    Cardinal.mk_compl_of_infinite G
      (hG.lt_aleph0.trans_le (Cardinal.aleph0_le_continuum.trans Cardinal.mk_real.ge))
  obtain ⟨e⟩ : Nonempty (I ↪ (Gᶜ : Set ℝ)) := by
    rw [← Cardinal.lift_mk_le', Cardinal.mk_unitInterval, Cardinal.lift_continuum, hmk,
      Cardinal.lift_uzero]
    exact Cardinal.mk_real.ge
  have he (t : I) :
      inl (e t : ℝ) ∈ U ∧ inl (e t : ℝ) ≠ x.val ∧ inl (e t : ℝ) ≠ y.val := by
    have ht := (e t).property
    simp only [G, mem_compl_iff, mem_union, mem_preimage, mem_insert_iff, mem_singleton_iff,
      not_or, not_not] at ht
    exact ⟨ht.1, ht.2.1, ht.2.2⟩
  let g : I → CofiniteWithDiscreteTail :=
    fun t ↦ if t = 0 then x.val else if t = 1 then y.val else inl (e t : ℝ)
  have hxy_val : x.val ≠ y.val := fun h ↦ hxy (Subtype.ext h)
  have hg_inj : Function.Injective g := by
    intro s t hst
    by_cases hs0 : s = 0 <;> by_cases hs1 : s = 1 <;>
      by_cases ht0 : t = 0 <;> by_cases ht1 : t = 1
    all_goals simp only [g, hs0, hs1, ht0, ht1, one_ne_zero, ↓reduceIte] at hst
    all_goals first
      | exact hs0.trans ht0.symm
      | exact hs1.trans ht1.symm
      | exact absurd hst hxy_val
      | exact absurd hst.symm hxy_val
      | exact absurd hst.symm (he t).2.1
      | exact absurd hst.symm (he t).2.2
      | exact absurd hst (he s).2.1
      | exact absurd hst (he s).2.2
      | exact e.injective (Subtype.ext (inl_injective hst))
  have hg_cont : Continuous g := by
    refine continuous_of_injective_interior hg_inj fun t h0 h1 ↦ ?_
    exact ⟨(e t : ℝ), by simp [g, h0, h1]⟩
  have hg_mem (t : I) : g t ∈ U := by
    by_cases h0 : t = 0
    · simp [g, h0]
    by_cases h1 : t = 1
    · simp [g, h1]
    simpa [g, h0, h1] using (he t).1
  let f : I → U := fun t ↦ ⟨g t, hg_mem t⟩
  have hf_cont : Continuous f := hg_cont.subtype_mk hg_mem
  have hf_inj : Function.Injective f := fun s t h ↦ hg_inj (congrArg Subtype.val h)
  refine ⟨⟨⟨f, hf_cont⟩, ?_, ?_⟩, hf_inj⟩
  · exact Subtype.ext (by simp [f, g])
  · exact Subtype.ext (by simp [f, g])

/-- The space is arc connected. -/
instance : InjectivelyPathConnectedSpace CofiniteWithDiscreteTail :=
  (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ CofiniteWithDiscreteTail)).1
    (injectivelyPathConnectedSpace_of_isOpen isOpen_univ)

/-- The space is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace CofiniteWithDiscreteTail
    := inferInstance

/-- Every open set is arc connected, so the space is locally arc connected. -/
instance : LocallyInjectivelyPathConnectedSpace CofiniteWithDiscreteTail where
  exists_open _ U hU hx := ⟨U, hU, hx, Subset.rfl, injectivelyPathConnectedSpace_of_isOpen hU⟩

/-- The space is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    CofiniteWithDiscreteTail :=
  inferInstance

/-- The space is not biconnected, because it is arc connected and has at least two points. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace CofiniteWithDiscreteTail := by
  intro _
  have : Subsingleton CofiniteWithDiscreteTail :=
    BiconnectedSpace.subsingleton_of_injectivelyPathConnectedSpace
  exact not_subsingleton CofiniteWithDiscreteTail inferInstance

/-- The countable open cover `U n = range inl ∪ {inr n}` has no point-finite open refinement, so
the space is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace CofiniteWithDiscreteTail := by
  intro hcm
  let U : ℕ → Set CofiniteWithDiscreteTail := fun n ↦ range inl ∪ {inr n}
  have hUo (n : ℕ) : IsOpen (U n) := by
    refine isOpen_iff.2 (Or.inr ?_)
    have hpre : inl ⁻¹' U n = univ := by
      ext r
      simp [U]
    rw [hpre, compl_univ]
    exact finite_empty
  have hUcov : ⋃₀ range U = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    rcases eq_inl_or_inr x with ⟨r, rfl⟩ | ⟨n, rfl⟩
    · exact mem_sUnion.2 ⟨U 0, mem_range_self 0, Or.inl (mem_range_self r)⟩
    · exact mem_sUnion.2 ⟨U n, mem_range_self n, Or.inr (mem_singleton _)⟩
  obtain ⟨V, hVo, hVcov, hVf, hVU⟩ :=
    hcm.pointFinite_refinement (range U) (countable_range U) (forall_mem_range.2 hUo) hUcov
  have hv_ex (n : ℕ) : ∃ v : V, inr n ∈ (v : Set CofiniteWithDiscreteTail) := by
    obtain ⟨w, hwV, hnw⟩ := mem_sUnion.1 (hVcov.symm ▸ mem_univ (inr n))
    exact ⟨⟨w, hwV⟩, hnw⟩
  choose v hv using hv_ex
  have hv_sub (n : ℕ) : (v n : Set CofiniteWithDiscreteTail) ⊆ U n := by
    obtain ⟨_, ⟨m, rfl⟩, hsub⟩ := hVU (v n).val (v n).property
    have hmem : inr n ∈ U m := hsub (hv n)
    rcases hmem with ⟨r, hr⟩ | heq
    · exact absurd hr (inl_ne_inr r n)
    · have hnm : n = m := inr_injective (mem_singleton_iff.1 heq)
      exact hnm ▸ hsub
  have hv_inj : Function.Injective v := by
    intro m n hmn
    have hmem : inr m ∈ U n := hv_sub n (hmn ▸ hv m)
    rcases hmem with ⟨r, hr⟩ | heq
    · exact absurd hr (inl_ne_inr r m)
    · exact inr_injective (mem_singleton_iff.1 heq)
  have hv_fin (n : ℕ) : (inl ⁻¹' (v n : Set CofiniteWithDiscreteTail))ᶜ.Finite :=
    (isOpen_iff.1 (hVo (v n).val (v n).property)).resolve_left
      (Set.Nonempty.ne_empty ⟨inr n, hv n⟩)
  let B : Set ℝ := ⋃ n : ℕ, (inl ⁻¹' (v n : Set CofiniteWithDiscreteTail))ᶜ
  have hB_count : B.Countable := countable_iUnion fun n ↦ (hv_fin n).countable
  have hB_ne : B ≠ univ := fun h ↦ not_countable_univ (h ▸ hB_count)
  obtain ⟨r, hr⟩ := (ne_univ_iff_exists_notMem B).1 hB_ne
  have hr_all (n : ℕ) : inl r ∈ (v n : Set CofiniteWithDiscreteTail) := by
    have : r ∉ (inl ⁻¹' (v n : Set CofiniteWithDiscreteTail))ᶜ :=
      fun h ↦ hr (mem_iUnion.2 ⟨n, h⟩)
    simpa only [mem_compl_iff, mem_preimage, not_not] using this
  have hinf : (range v).Infinite := infinite_range_of_injective hv_inj
  have hsub : range v ⊆ {w : V | inl r ∈ (w : Set CofiniteWithDiscreteTail)} := by
    rintro _ ⟨n, rfl⟩
    exact hr_all n
  exact hinf ((hVf (inl r)).subset hsub)

end CofiniteWithDiscreteTail

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.DeletedDiscs
section _Consolidated_003

/-!
# Topologies on the plane given by discs with part of a horizontal diameter deleted

Let `S` be a set of real numbers not containing `0` whose complement is closed under addition. For a
point `p` of the plane and `r > 0`, let `DeletedDiscPlane.nbhd S p r` be the open Euclidean disc of
radius `r` centred at `p`, with the points `(p.1 + a, p.2)`, `a ∈ S`, removed. These sets form the
neighbourhood bases of a topology on the plane, `DeletedDiscPlane S`. For `S = {a | a ≠ 0}` this is
the deleted diameter topology, and for `S = {a | 0 < a}` the deleted radius topology.

We prove the facts the two spaces share: the topology is finer than the Euclidean one (so the space
is submetrizable, hence Hausdorff); every nonempty open set contains a nonempty Euclidean open set
(so the space is separable and a Baire space); it is first countable; every line that is not
horizontal carries its Euclidean topology, so the basic neighbourhoods are path connected (they are
star-shaped about their centre) and the space is path connected and locally path connected; the
closure of a basic neighbourhood contains the whole Euclidean disc, so the space is not semiregular
when `S` has arbitrarily small elements; and the first coordinate is an unbounded continuous
function, so the space is not pseudocompact.

## Main definitions

* `TopologyByExample.DeletedDiscPlane S`: the plane with the topology described above.
* `TopologyByExample.DeletedDiscPlane.disc`: the open Euclidean disc.
* `TopologyByExample.DeletedDiscPlane.nbhd`: the disc with the points of the deleted part of its
  horizontal diameter removed.

## Main statements

* `TopologyByExample.DeletedDiscPlane.hasBasis_nhds`: the neighbourhood bases.
* `TopologyByExample.DeletedDiscPlane.continuous_toPlane`: the topology is finer than the
  Euclidean topology.
* `TopologyByExample.DeletedDiscPlane.continuous_line`: lines that are not horizontal carry their
  Euclidean topology.
* `TopologyByExample.DeletedDiscPlane.subset_closure_nbhd`: the closure of a basic neighbourhood
  contains the Euclidean disc.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function TopologicalSpace

namespace TopologyByExample

/-- The plane `ℝ × ℝ` with the topology in which a point `p` has the neighbourhood base of open
discs centred at `p` from which the points `(p.1 + a, p.2)`, `a ∈ S`, are removed. It is a topology
when `0 ∉ S` and the complement of `S` is closed under addition. -/
def DeletedDiscPlane (_S : Set ℝ) : Type := ℝ × ℝ

namespace DeletedDiscPlane

variable {S : Set ℝ}

/-! ### Points and discs -/

/-- The point of the plane underlying a point of `DeletedDiscPlane S`. -/
def toPlane (p : DeletedDiscPlane S) : ℝ × ℝ := p

/-- The point of `DeletedDiscPlane S` over a point of the plane. -/
def ofPlane (q : ℝ × ℝ) : DeletedDiscPlane S := q

/-- `toPlane` is a left inverse of `ofPlane`. -/
@[simp]
theorem toPlane_ofPlane (q : ℝ × ℝ) : toPlane (ofPlane q : DeletedDiscPlane S) = q := rfl

/-- `ofPlane` is a left inverse of `toPlane`. -/
@[simp]
theorem ofPlane_toPlane (p : DeletedDiscPlane S) : ofPlane (toPlane p) = p := rfl

/-- `toPlane` is injective. -/
theorem toPlane_injective : Injective (toPlane : DeletedDiscPlane S → ℝ × ℝ) :=
  fun _ _ h ↦ h

/-- `DeletedDiscPlane S` is nonempty. -/
instance : Nonempty (DeletedDiscPlane S) := ⟨ofPlane (0, 0)⟩

/-- The open Euclidean disc of radius `r` centred at `p`. -/
def disc (p : ℝ × ℝ) (r : ℝ) : Set (ℝ × ℝ) := {z | (z.1 - p.1) ^ 2 + (z.2 - p.2) ^ 2 < r ^ 2}

/-- The deleted part of the horizontal diameter through `p`: the points `(p.1 + a, p.2)`,
`a ∈ S`. -/
def deleted (S : Set ℝ) (p : ℝ × ℝ) : Set (ℝ × ℝ) := {z | z.2 = p.2 ∧ z.1 - p.1 ∈ S}

/-- The basic neighbourhood of radius `r` at `p`: the open disc of radius `r` centred at `p` with
the deleted part of its horizontal diameter removed. -/
def nbhd (S : Set ℝ) (p : ℝ × ℝ) (r : ℝ) : Set (ℝ × ℝ) := disc p r \ deleted S p

/-- The centre lies in its disc of positive radius. -/
theorem mem_disc_self (p : ℝ × ℝ) {r : ℝ} (hr : 0 < r) : p ∈ disc p r := by
  have : 0 < r ^ 2 := by positivity
  simpa [disc] using this

/-- The centre lies in its basic neighbourhoods. -/
theorem mem_nbhd_self (hS0 : (0 : ℝ) ∉ S) (p : ℝ × ℝ) {r : ℝ} (hr : 0 < r) : p ∈ nbhd S p r :=
  ⟨mem_disc_self p hr, fun h ↦ hS0 (by simpa using h.2)⟩

/-- A point off the horizontal line through `p` is not deleted. -/
theorem notMem_deleted_of_ne {p z : ℝ × ℝ} (h : z.2 ≠ p.2) : z ∉ deleted S p := fun h' ↦ h h'.1

/-- Discs increase with the radius. -/
theorem disc_mono {p : ℝ × ℝ} {r s : ℝ} (hr : 0 ≤ r) (h : r ≤ s) : disc p r ⊆ disc p s :=
  fun z hz ↦ by
    simp only [disc, mem_ofPred_eq] at hz ⊢
    nlinarith

/-- Basic neighbourhoods increase with the radius. -/
theorem nbhd_mono {p : ℝ × ℝ} {r s : ℝ} (hr : 0 ≤ r) (h : r ≤ s) : nbhd S p r ⊆ nbhd S p s :=
  sdiff_subset_sdiff_left (disc_mono hr h)

/-- The disc is open in the Euclidean plane. -/
theorem isOpen_disc (p : ℝ × ℝ) (r : ℝ) : IsOpen (disc p r) :=
  isOpen_lt (by fun_prop) continuous_const

/-- A point of the disc of radius `r` centred at `p` has coordinates within `r` of those of `p`. -/
theorem abs_lt_of_mem_disc {p z : ℝ × ℝ} {r : ℝ} (hz : z ∈ disc p r) (hr : 0 ≤ r) :
    |z.1 - p.1| < r ∧ |z.2 - p.2| < r := by
  simp only [disc, mem_ofPred_eq] at hz
  exact ⟨abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg (z.2 - p.2)]) hr,
    abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg (z.1 - p.1)]) hr⟩

/-- The disc of radius `r` lies in the ball of radius `r` for the maximum metric. -/
theorem disc_subset_ball (p : ℝ × ℝ) {r : ℝ} (hr : 0 ≤ r) : disc p r ⊆ Metric.ball p r := by
  intro z hz
  obtain ⟨h1, h2⟩ := abs_lt_of_mem_disc hz hr
  rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
  exact max_lt h1 h2

/-- A Euclidean open set contains a disc around each of its points. -/
theorem exists_disc_subset {V : Set (ℝ × ℝ)} (hV : IsOpen V) {q : ℝ × ℝ} (hq : q ∈ V) :
    ∃ s > 0, disc q s ⊆ V := by
  obtain ⟨s, hs, hsV⟩ := Metric.isOpen_iff.1 hV q hq
  exact ⟨s, hs, (disc_subset_ball q hs.le).trans hsV⟩

/-- Around each point of a basic neighbourhood there is a basic neighbourhood inside it, when the
complement of `S` is closed under addition. -/
theorem exists_nbhd_subset_nbhd (hS : ∀ a b, a ∉ S → b ∉ S → a + b ∉ S) {p q : ℝ × ℝ} {r : ℝ}
    (hq : q ∈ nbhd S p r) : ∃ s > 0, nbhd S q s ⊆ nbhd S p r := by
  by_cases hq2 : q.2 = p.2
  · obtain ⟨s, hs, hsub⟩ := exists_disc_subset (isOpen_disc p r) hq.1
    refine ⟨s, hs, fun z hz ↦ ⟨hsub hz.1, fun hzp ↦ ?_⟩⟩
    have hq1 : q.1 - p.1 ∉ S := fun h ↦ hq.2 ⟨hq2, h⟩
    have hz1 : z.1 - q.1 ∉ S := fun h ↦ hz.2 ⟨hzp.1.trans hq2.symm, h⟩
    have := hS _ _ hz1 hq1
    rw [sub_add_sub_cancel] at this
    exact this hzp.2
  · have hV : IsOpen (disc p r ∩ {z | z.2 ≠ p.2}) :=
      (isOpen_disc p r).inter (isOpen_ne_fun continuous_snd continuous_const)
    obtain ⟨s, hs, hsub⟩ := exists_disc_subset hV ⟨hq.1, hq2⟩
    exact ⟨s, hs, fun z hz ↦ ⟨(hsub hz.1).1, notMem_deleted_of_ne (hsub hz.1).2⟩⟩

/-! ### The topology -/

/-- The topology: a set is open if it contains a basic neighbourhood of each of its points. -/
instance : TopologicalSpace (DeletedDiscPlane S) where
  IsOpen U := ∀ p ∈ U, ∃ r > 0, ofPlane '' nbhd S (toPlane p) r ⊆ U
  isOpen_univ _ _ := ⟨1, one_pos, subset_univ _⟩
  isOpen_inter U V hU hV p hp := by
    obtain ⟨r, hr, hrU⟩ := hU p hp.1
    obtain ⟨s, hs, hsV⟩ := hV p hp.2
    exact ⟨min r s, lt_min hr hs, subset_inter
      ((image_mono (nbhd_mono (lt_min hr hs).le (min_le_left _ _))).trans hrU)
      ((image_mono (nbhd_mono (lt_min hr hs).le (min_le_right _ _))).trans hsV)⟩
  isOpen_sUnion F hF p hp := by
    obtain ⟨U, hUF, hpU⟩ := mem_sUnion.1 hp
    obtain ⟨r, hr, hrU⟩ := hF U hUF p hpU
    exact ⟨r, hr, hrU.trans (subset_sUnion_of_mem hUF)⟩

/-- A set is open if and only if it contains a basic neighbourhood of each of its points. -/
theorem isOpen_iff {U : Set (DeletedDiscPlane S)} :
    IsOpen U ↔ ∀ p ∈ U, ∃ r > 0, ofPlane '' nbhd S (toPlane p) r ⊆ U := Iff.rfl

/-- The preimage of a Euclidean open set is open. -/
theorem isOpen_preimage_toPlane {V : Set (ℝ × ℝ)} (hV : IsOpen V) :
    IsOpen (toPlane ⁻¹' V : Set (DeletedDiscPlane S)) := by
  intro p hp
  obtain ⟨r, hr, hrV⟩ := exists_disc_subset hV hp
  exact ⟨r, hr, by rintro _ ⟨z, hz, rfl⟩; exact hrV hz.1⟩

/-- **The topology is finer than the Euclidean one.** -/
theorem continuous_toPlane : Continuous (toPlane : DeletedDiscPlane S → ℝ × ℝ) := by
  refine ⟨fun V hV p hp ↦ ?_⟩
  obtain ⟨r, hr, hrV⟩ := exists_disc_subset hV hp
  exact ⟨r, hr, by rintro _ ⟨z, hz, rfl⟩; exact hrV hz.1⟩

/-- `DeletedDiscPlane S` is Hausdorff, since its topology is finer than the Euclidean one. -/
instance t2Space : T2Space (DeletedDiscPlane S) :=
  .of_injective_continuous toPlane_injective continuous_toPlane

/-- The topology is finer than the Euclidean topology, in the order on topologies. -/
theorem le_euclidean :
    (inferInstance : TopologicalSpace (DeletedDiscPlane S)) ≤
      (instTopologicalSpaceProd : TopologicalSpace (ℝ × ℝ)) :=
  continuous_id_iff_le.1 continuous_toPlane

/-- **`DeletedDiscPlane S` is submetrizable**: its topology is finer than the Euclidean one. -/
theorem submetrizableSpace : SubmetrizableSpace (DeletedDiscPlane S) :=
  @SubmetrizableSpace.of_le (DeletedDiscPlane S) _ _ le_euclidean
    (inferInstanceAs (SubmetrizableSpace (ℝ × ℝ)))

/-- **The first coordinate is unbounded**, so `DeletedDiscPlane S` is not pseudocompact. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace (DeletedDiscPlane S) := by
  intro h
  obtain ⟨⟨M, hM⟩, -⟩ := h.bddAbove_and_bddBelow_range
    ⟨fun p ↦ (toPlane p).1, continuous_fst.comp continuous_toPlane⟩
  have := hM (mem_range_self (ofPlane (M + 1, 0)))
  simp only [ContinuousMap.coe_mk, toPlane_ofPlane] at this
  linarith

/-- The line through `p` in the direction `v`, as a map into `DeletedDiscPlane S`. -/
def line (p v : ℝ × ℝ) (t : ℝ) : DeletedDiscPlane S := ofPlane (p + t • v)

/-- The point of the plane under a point of a line. -/
@[simp]
theorem toPlane_line (p v : ℝ × ℝ) (t : ℝ) : toPlane (line (S := S) p v t) = p + t • v := rfl

/-- Every nonempty open set contains the image of a nonempty Euclidean open set: a basic
neighbourhood of `p` contains the part of its disc above the horizontal line through `p`. -/
theorem exists_isOpen_subset {U : Set (DeletedDiscPlane S)} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ V : Set (ℝ × ℝ), IsOpen V ∧ V.Nonempty ∧ ofPlane '' V ⊆ U := by
  obtain ⟨p, hp⟩ := hne
  obtain ⟨r, hr, hrU⟩ := hU p hp
  refine ⟨disc (toPlane p) r ∩ {z | (toPlane p).2 < z.2},
    (isOpen_disc _ r).inter (isOpen_lt continuous_const continuous_snd),
    ⟨((toPlane p).1, (toPlane p).2 + r / 2), ?_, ?_⟩, ?_⟩
  · simp only [disc, mem_ofPred_eq, sub_self, add_sub_cancel_left]
    nlinarith
  · simp only [mem_ofPred_eq]
    linarith
  · rintro _ ⟨z, hz, rfl⟩
    exact hrU ⟨z, ⟨hz.1, notMem_deleted_of_ne hz.2.ne'⟩, rfl⟩

/-- **`DeletedDiscPlane S` is separable**: the points with rational coordinates are dense. -/
theorem separableSpace : SeparableSpace (DeletedDiscPlane S) := by
  have hd : DenseRange (Prod.map ((↑) : ℚ → ℝ) ((↑) : ℚ → ℝ)) :=
    Rat.denseRange_cast.prodMap Rat.denseRange_cast
  refine ⟨⟨ofPlane '' range (Prod.map ((↑) : ℚ → ℝ) ((↑) : ℚ → ℝ)),
    (countable_range _).image _, dense_iff_inter_open.2 fun U hU hne ↦ ?_⟩⟩
  obtain ⟨V, hV, hVne, hVU⟩ := exists_isOpen_subset hU hne
  obtain ⟨q, hq⟩ := hd.exists_mem_open hV hVne
  exact ⟨ofPlane _, hVU ⟨_, hq, rfl⟩, _, ⟨q, rfl⟩, rfl⟩

/-- **`DeletedDiscPlane S` is a Baire space**: its topology is finer than the Euclidean one, and
every nonempty open set contains a nonempty Euclidean open set. -/
theorem baireSpace : BaireSpace (DeletedDiscPlane S) :=
  @baireSpace_of_le (DeletedDiscPlane S) _ _ (inferInstanceAs (BaireSpace (ℝ × ℝ))) le_euclidean
    fun U hU hne ↦ by
      obtain ⟨V, hV, hVne, hVU⟩ := exists_isOpen_subset hU hne
      exact ⟨V, hV, hVne, fun z hz ↦ hVU ⟨z, hz, rfl⟩⟩

variable (hS0 : (0 : ℝ) ∉ S) (hS : ∀ a b, a ∉ S → b ∉ S → a + b ∉ S)
include hS

/-- Every basic neighbourhood is open. -/
theorem isOpen_nbhd (p : ℝ × ℝ) (r : ℝ) :
    IsOpen (ofPlane '' nbhd S p r : Set (DeletedDiscPlane S)) := by
  rintro _ ⟨q, hq, rfl⟩
  obtain ⟨s, hs, hsub⟩ := exists_nbhd_subset_nbhd hS hq
  exact ⟨s, hs, image_mono hsub⟩

include hS0

/-- **The neighbourhood bases**: the basic neighbourhoods of positive radius at a point form a
neighbourhood base there. -/
theorem hasBasis_nhds (p : DeletedDiscPlane S) :
    (𝓝 p).HasBasis (fun r : ℝ ↦ 0 < r) fun r ↦ ofPlane '' nbhd S (toPlane p) r := by
  refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨r, hr, hrU⟩ ↦ mem_of_superset ?_ hrU⟩⟩
  · obtain ⟨V, hVU, hV, hpV⟩ := mem_nhds_iff.1 hU
    obtain ⟨r, hr, hrV⟩ := hV p hpV
    exact ⟨r, hr, hrV.trans hVU⟩
  · exact (isOpen_nbhd hS _ r).mem_nhds ⟨toPlane p, mem_nbhd_self hS0 _ hr, rfl⟩

/-- **`DeletedDiscPlane S` is first countable**: the basic neighbourhoods of radius `1 / (n + 1)`
form a neighbourhood base. -/
theorem firstCountableTopology : FirstCountableTopology (DeletedDiscPlane S) := by
  refine ⟨fun p ↦ ((hasBasis_nhds hS0 hS p).to_hasBasis (p' := fun _ : ℕ ↦ True)
    (s' := fun n ↦ ofPlane '' nbhd S (toPlane p) (1 / (n + 1))) ?_ ?_).isCountablyGenerated⟩
  · intro r hr
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
    exact ⟨n, trivial, image_mono (nbhd_mono (by positivity) hn.le)⟩
  · exact fun n _ ↦ ⟨1 / (n + 1), Nat.one_div_pos_of_nat, subset_rfl⟩

/-- **Lines that are not horizontal are continuous**: if `v.2 ≠ 0`, then `t ↦ p + t • v` is
continuous into `DeletedDiscPlane S`, since a point of the line near `p + t₀ • v` lies in the disc
around it and, unless it is that point, off its horizontal line. -/
theorem continuous_line (p : ℝ × ℝ) {v : ℝ × ℝ} (hv : v.2 ≠ 0) :
    Continuous (line (S := S) p v) := by
  refine continuous_iff_continuousAt.2 fun t₀ ↦ ?_
  refine ((hasBasis_nhds hS0 hS _).tendsto_right_iff).2 fun r hr ↦ ?_
  have hc : Continuous fun t : ℝ ↦ p + t • v := by fun_prop
  have hmem : (fun t : ℝ ↦ p + t • v) ⁻¹' disc (p + t₀ • v) r ∈ 𝓝 t₀ :=
    ((isOpen_disc _ r).preimage hc).mem_nhds (mem_disc_self _ hr)
  filter_upwards [hmem] with t ht
  refine ⟨p + t • v, ⟨ht, ?_⟩, rfl⟩
  rintro ⟨h2, h1⟩
  simp only [toPlane_line, Prod.snd_add, Prod.smul_snd, smul_eq_mul, add_right_inj] at h2
  rcases eq_or_ne t t₀ with rfl | htt
  · rw [toPlane_line, sub_self] at h1
    exact hS0 h1
  · exact hv (by
      have : (t - t₀) * v.2 = 0 := by rw [sub_mul, h2, sub_self]
      exact (mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 htt))

/-- Two points at different heights are joined by the segment between them. -/
theorem joinedIn_segment {F : Set (DeletedDiscPlane S)} {q q' : ℝ × ℝ} (h : q.2 ≠ q'.2)
    (hF : ∀ t ∈ unitInterval, ofPlane (q + t • (q' - q)) ∈ F) :
    JoinedIn F (ofPlane q) (ofPlane q') := by
  refine JoinedIn.ofLine (f := line q (q' - q))
    (continuous_line hS0 hS q (sub_ne_zero.2 h.symm)).continuousOn ?_ ?_ ?_
  · simp [line]
  · simp [line]
  · rintro _ ⟨t, ht, rfl⟩
    exact hF t ht

/-- Every point of a basic neighbourhood off the horizontal line through its centre is joined to
the centre inside the neighbourhood, by a segment. -/
theorem joinedIn_center_of_ne {p z : ℝ × ℝ} {r : ℝ} (hz : z ∈ disc p r)
    (hz2 : z.2 ≠ p.2) :
    JoinedIn (ofPlane '' nbhd S p r : Set (DeletedDiscPlane S)) (ofPlane z) (ofPlane p) := by
  refine joinedIn_segment hS0 hS hz2 fun t ⟨ht0, ht1⟩ ↦ ⟨z + t • (p - z), ⟨?_, ?_⟩, rfl⟩
  · simp only [disc, mem_ofPred_eq, Prod.fst_add, Prod.smul_fst, Prod.fst_sub, smul_eq_mul,
      Prod.snd_add, Prod.smul_snd, Prod.snd_sub] at hz ⊢
    have e1 : z.1 + t * (p.1 - z.1) - p.1 = (1 - t) * (z.1 - p.1) := by ring
    have e2 : z.2 + t * (p.2 - z.2) - p.2 = (1 - t) * (z.2 - p.2) := by ring
    rw [e1, e2]
    have h1t : (1 - t) ^ 2 ≤ 1 := by nlinarith
    nlinarith [sq_nonneg (z.1 - p.1), sq_nonneg (z.2 - p.2)]
  · rintro ⟨h2, h1⟩
    simp only [Prod.fst_add, Prod.smul_fst, Prod.fst_sub, smul_eq_mul, Prod.snd_add,
      Prod.smul_snd, Prod.snd_sub] at h1 h2
    have ht : 1 - t = 0 := by
      have : (1 - t) * (z.2 - p.2) = 0 := by linear_combination h2
      exact (mul_eq_zero.1 this).resolve_right (sub_ne_zero.2 hz2)
    have : z.1 + t * (p.1 - z.1) - p.1 = 0 := by linear_combination (z.1 - p.1) * ht
    rw [this] at h1
    exact hS0 h1

/-- **The basic neighbourhoods are path connected**: each point is joined to the centre by a
segment, or, if it lies on the horizontal line through the centre, by a vertical segment followed
by a segment. -/
theorem isPathConnected_nbhd (p : ℝ × ℝ) {r : ℝ} (hr : 0 < r) :
    IsPathConnected (ofPlane '' nbhd S p r : Set (DeletedDiscPlane S)) := by
  refine ⟨ofPlane p, ⟨p, mem_nbhd_self hS0 p hr, rfl⟩, ?_⟩
  rintro _ ⟨z, hz, rfl⟩
  refine JoinedIn.symm ?_
  by_cases hz2 : z.2 = p.2
  · -- go up vertically to `z' = (z.1, z.2 + h)`, then straight to the centre
    have hd : 0 < r ^ 2 - (z.1 - p.1) ^ 2 := by
      have := hz.1
      simp only [disc, mem_ofPred_eq, hz2, sub_self] at this
      linarith
    set h := min 1 ((r ^ 2 - (z.1 - p.1) ^ 2) / 2)
    have hh : 0 < h := lt_min one_pos (half_pos hd)
    have hh1 : h ≤ 1 := min_le_left _ _
    have hh2 : h ≤ (r ^ 2 - (z.1 - p.1) ^ 2) / 2 := min_le_right _ _
    have hsq : (z.1 - p.1) ^ 2 + h ^ 2 < r ^ 2 := by nlinarith
    set z' : ℝ × ℝ := (z.1, z.2 + h)
    have hz'2 : z'.2 ≠ p.2 := by simp [z', hz2, hh.ne']
    have hz' : z' ∈ disc p r := by
      simp only [disc, mem_ofPred_eq, z', hz2, add_sub_cancel_left]
      exact hsq
    refine JoinedIn.trans ?_ (joinedIn_center_of_ne hS0 hS hz' hz'2)
    refine joinedIn_segment hS0 hS (by simp [z', hh.ne']) fun t ⟨ht0, ht1⟩ ↦
      ⟨z + t • (z' - z), ⟨?_, ?_⟩, rfl⟩
    · simp only [disc, mem_ofPred_eq, Prod.fst_add, Prod.smul_fst, Prod.fst_sub, smul_eq_mul,
        Prod.snd_add, Prod.smul_snd, Prod.snd_sub, z', sub_self, mul_zero, add_zero, hz2,
        add_sub_cancel_left]
      have h1 : t * h ≤ h := mul_le_of_le_one_left hh.le ht1
      have h2 : 0 ≤ t * h := mul_nonneg ht0 hh.le
      nlinarith
    · rintro ⟨h2, h1⟩
      simp only [Prod.snd_add, Prod.smul_snd, Prod.snd_sub, smul_eq_mul, z', hz2,
        add_sub_cancel_left, add_eq_left, mul_eq_zero, hh.ne', or_false] at h2
      subst h2
      exact hz.2 ⟨hz2, by simpa using h1⟩
  · exact joinedIn_center_of_ne hS0 hS hz.1 hz2

/-- **`DeletedDiscPlane S` is locally path connected**: the basic neighbourhoods are path
connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace (DeletedDiscPlane S) :=
  .of_bases (hasBasis_nhds hS0 hS) fun _ _ hr ↦ isPathConnected_nbhd hS0 hS _ hr

/-- Two points at different heights are joined by a path. -/
theorem joined_of_ne {q q' : ℝ × ℝ} (h : q.2 ≠ q'.2) :
    Joined (ofPlane q : DeletedDiscPlane S) (ofPlane q') :=
  (joinedIn_segment (F := univ) hS0 hS h fun _ _ ↦ mem_univ _).joined

/-- **`DeletedDiscPlane S` is path connected**: every point is joined to the origin, by a segment
or, from a point of the horizontal axis, by a vertical segment followed by a segment. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace (DeletedDiscPlane S) := by
  have key : ∀ q : ℝ × ℝ, Joined (ofPlane q : DeletedDiscPlane S) (ofPlane (0, 0)) := by
    intro q
    by_cases hq : q.2 = 0
    · exact (joined_of_ne hS0 hS (q' := (q.1, 1)) (by simp [hq])).trans
        (joined_of_ne hS0 hS (by simp))
    · exact joined_of_ne hS0 hS (by simpa using hq)
  exact ⟨fun p q ↦ (key (toPlane p)).trans (key (toPlane q)).symm⟩

/-- **The closure of a basic neighbourhood contains its whole disc**: a point of the disc is the
limit, along the vertical line through it, of points of the disc off the horizontal line through
the centre. -/
theorem subset_closure_nbhd (p : ℝ × ℝ) (r : ℝ) :
    (ofPlane '' disc p r : Set (DeletedDiscPlane S)) ⊆ closure (ofPlane '' nbhd S p r) := by
  rintro _ ⟨z, hz, rfl⟩
  have hc := continuous_line (S := S) hS0 hS z (v := (0, 1)) one_ne_zero
  have hmem : (fun t : ℝ ↦ z + t • ((0 : ℝ), (1 : ℝ))) ⁻¹' disc p r ∈ 𝓝 (0 : ℝ) :=
    ((isOpen_disc p r).preimage (by fun_prop)).mem_nhds
      (by simp only [mem_preimage, zero_smul, add_zero]; exact hz)
  have hz0 : line (S := S) z (0, 1) 0 = ofPlane z := by simp [line]
  have hin : ∀ t : ℝ, t ≠ 0 → (z + t • ((0 : ℝ), (1 : ℝ))) ∈ disc p r →
      (z + t • ((0 : ℝ), (1 : ℝ))).2 ≠ p.2 → line (S := S) z (0, 1) t ∈ ofPlane '' nbhd S p r :=
    fun t _ hd hne ↦ ⟨_, ⟨hd, notMem_deleted_of_ne hne⟩, rfl⟩
  have h2 : ∀ t : ℝ, (z + t • ((0 : ℝ), (1 : ℝ))).2 = z.2 + t := fun t ↦ by simp
  rcases le_or_gt p.2 z.2 with hle | hlt
  · rw [← hz0]
    refine mem_closure_of_tendsto ((hc.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Ioi 0))) ?_
    filter_upwards [nhdsWithin_le_nhds hmem, self_mem_nhdsWithin] with t hd (ht : 0 < t)
    refine hin t ht.ne' hd ?_
    rw [h2]
    exact ne_of_gt (by linarith)
  · rw [← hz0]
    refine mem_closure_of_tendsto ((hc.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Iio 0))) ?_
    filter_upwards [nhdsWithin_le_nhds hmem, self_mem_nhdsWithin] with t hd (ht : t < 0)
    refine hin t ht.ne hd ?_
    rw [h2]
    exact ne_of_lt (by linarith)

/-- **`DeletedDiscPlane S` is not semiregular** when `S` has arbitrarily small elements: a regular
open set containing a point contains the closure-interior of a basic neighbourhood, hence a whole
disc around it, so it is not contained in the basic neighbourhood of radius `1`. -/
theorem not_semiregularSpace (hSsmall : ∀ ε > 0, ∃ a ∈ S, |a| < ε) :
    ¬SemiregularSpace (DeletedDiscPlane S) := by
  intro h
  set p : ℝ × ℝ := (0, 0)
  have hW : IsOpen (ofPlane '' nbhd S p 1 : Set (DeletedDiscPlane S)) := isOpen_nbhd hS _ 1
  have hpW : (ofPlane p : DeletedDiscPlane S) ∈ ofPlane '' nbhd S p 1 :=
    ⟨p, mem_nbhd_self hS0 p one_pos, rfl⟩
  obtain ⟨V, hVreg, hpV, hVW⟩ := h.isTopologicalBasis.exists_subset_of_mem_open hpW hW
  have hVreg' : interior (closure V) = V := hVreg
  have hVo : IsOpen V := hVreg' ▸ isOpen_interior
  obtain ⟨r, hr, hrV⟩ :=
    (hasBasis_nhds hS0 hS (ofPlane p : DeletedDiscPlane S)).mem_iff.1 (hVo.mem_nhds hpV)
  have hdisc : (ofPlane '' disc p r : Set (DeletedDiscPlane S)) ⊆ V := by
    rw [← hVreg']
    refine interior_maximal ((subset_closure_nbhd hS0 hS p r).trans (closure_mono hrV)) ?_
    convert isOpen_preimage_toPlane (S := S) (isOpen_disc p r) using 1
    ext q
    exact ⟨by rintro ⟨z, hz, rfl⟩; exact hz, fun hq ↦ ⟨q, hq, rfl⟩⟩
  obtain ⟨a, haS, ha⟩ := hSsmall (min r 1) (lt_min hr one_pos)
  have hz : ((a, 0) : ℝ × ℝ) ∈ disc p r := by
    have := (abs_lt.1 (ha.trans_le (min_le_left _ _)))
    simp only [disc, mem_ofPred_eq, p, sub_zero]
    nlinarith
  obtain ⟨w, hw, hw'⟩ := hVW (hdisc ⟨_, hz, rfl⟩)
  have hw'' : w = (a, 0) := hw'
  subst hw''
  exact hw.2 ⟨rfl, show a - 0 ∈ S by rwa [sub_zero]⟩

end DeletedDiscPlane

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.DeletedDiameter
section _Consolidated_004

/-!
# The deleted diameter topology

In this file we define `TopologyByExample.DeletedDiameter`, the deleted diameter topology on the
plane: a point `p` has the neighbourhood base of the open discs centred at `p` from which the
horizontal diameter, except for `p` itself, is removed. It is `DeletedDiscPlane S` for
`S = {a | a ≠ 0}`, and most of its properties come from `TopologyByExample.Spaces.DeletedDiscs`.

Every horizontal line is a closed discrete subset of cardinality `𝔠`, since the basic
neighbourhoods of a point meet the horizontal line through it only in that point.

## Main definitions

* `TopologyByExample.DeletedDiameter`: the plane with the deleted diameter topology.
* `TopologyByExample.DeletedDiameter.horizontalLine`: the horizontal line at a given height.

## Main statements

* `TopologyByExample.DeletedDiameter.continuous_toPlane`: the topology is finer than the Euclidean
  one.
* `TopologyByExample.DeletedDiameter.isClosed_isDiscrete_mk_horizontalLine`: every horizontal line
  is a closed discrete set of cardinality `𝔠`.
* `TopologyByExample.DeletedDiameter.continuous_line`: the lines that are not horizontal carry their
  Euclidean topology.
* The values: `separableSpace`, `firstCountableTopology`, `submetrizableSpace`, `baireSpace`,
  `pathPreconnectedSpace`, `locallyPathConnectedSpace`, `exists_closed_discrete_continuum_le`,
  `not_semiregularSpace`, `not_pseudocompactSpace`.

## References

* L. A. Steen and J. A. Seebach, *Counterexamples in Topology*, 2nd ed., Example 76.

## Tags

deleted diameter topology, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

/-- The deleted diameter topology on the plane: a point `p` has the neighbourhood base of the open
discs centred at `p` with their horizontal diameter, except for `p`, removed. -/
def DeletedDiameter : Type := DeletedDiscPlane {a : ℝ | a ≠ 0}

namespace DeletedDiameter

/-- The deleted diameter topology. -/
instance : TopologicalSpace DeletedDiameter :=
  inferInstanceAs (TopologicalSpace (DeletedDiscPlane {a : ℝ | a ≠ 0}))

/-- The plane with the deleted diameter topology is nonempty. -/
instance : Nonempty DeletedDiameter := inferInstanceAs (Nonempty (DeletedDiscPlane _))

/-- `0` is not a deleted offset. -/
theorem zero_notMem : (0 : ℝ) ∉ {a : ℝ | a ≠ 0} := fun h ↦ h rfl

/-- The non-deleted offsets (only `0`) are closed under addition. -/
theorem add_notMem : ∀ a b : ℝ, a ∉ {a : ℝ | a ≠ 0} → b ∉ {a : ℝ | a ≠ 0} →
    a + b ∉ {a : ℝ | a ≠ 0} := by
  intro a b ha hb
  simp only [mem_ofPred_eq, ne_eq, not_not] at ha hb ⊢
  simp [ha, hb]

/-- The point of the plane under a point of `DeletedDiameter`. -/
def toPlane (p : DeletedDiameter) : ℝ × ℝ := DeletedDiscPlane.toPlane p

/-- The point of `DeletedDiameter` over a point of the plane. -/
def ofPlane (q : ℝ × ℝ) : DeletedDiameter := DeletedDiscPlane.ofPlane q

/-- **The topology is finer than the Euclidean one**: the map to the Euclidean plane is
continuous. -/
theorem continuous_toPlane : Continuous toPlane := DeletedDiscPlane.continuous_toPlane

/-- **Lines that are not horizontal carry their Euclidean topology**: for `v.2 ≠ 0` the map
`t ↦ p + t • v` into `DeletedDiameter` is continuous. -/
theorem continuous_line (p : ℝ × ℝ) {v : ℝ × ℝ} (hv : v.2 ≠ 0) :
    Continuous fun t : ℝ ↦ ofPlane (p + t • v) :=
  DeletedDiscPlane.continuous_line zero_notMem add_notMem p hv

/-- The deleted diameter topology is Hausdorff. -/
instance : T2Space DeletedDiameter := inferInstanceAs (T2Space (DeletedDiscPlane _))

/-- **The deleted diameter topology is submetrizable**: it is finer than the Euclidean one. -/
theorem submetrizableSpace : SubmetrizableSpace DeletedDiameter :=
  DeletedDiscPlane.submetrizableSpace

/-- **The deleted diameter topology is separable**: the points with rational coordinates are
dense. -/
theorem separableSpace : SeparableSpace DeletedDiameter :=
  DeletedDiscPlane.separableSpace

/-- **The deleted diameter topology is first countable.** -/
theorem firstCountableTopology : FirstCountableTopology DeletedDiameter :=
  DeletedDiscPlane.firstCountableTopology zero_notMem add_notMem

/-- **The deleted diameter topology is a Baire space**: every nonempty open set contains a
nonempty Euclidean open set. -/
theorem baireSpace : BaireSpace DeletedDiameter :=
  DeletedDiscPlane.baireSpace

/-- **The deleted diameter topology is path connected.** -/
theorem pathPreconnectedSpace : PathPreconnectedSpace DeletedDiameter :=
  DeletedDiscPlane.pathPreconnectedSpace zero_notMem add_notMem

/-- **The deleted diameter topology is locally path connected**: its basic neighbourhoods are path
connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace DeletedDiameter :=
  DeletedDiscPlane.locallyPathConnectedSpace zero_notMem add_notMem

/-- **The deleted diameter topology is not semiregular.** -/
theorem not_semiregularSpace : ¬SemiregularSpace DeletedDiameter :=
  DeletedDiscPlane.not_semiregularSpace zero_notMem add_notMem fun ε hε ↦
    ⟨ε / 2, (half_pos hε).ne', by rw [abs_of_pos (half_pos hε)]; linarith⟩

/-- **The deleted diameter topology is not pseudocompact**: the first coordinate is an unbounded
continuous function. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace DeletedDiameter :=
  DeletedDiscPlane.not_pseudocompactSpace

/-- The horizontal line at height `c`. -/
def horizontalLine (c : ℝ) : Set DeletedDiameter := {p | (toPlane p).2 = c}

/-- **Every horizontal line is closed, discrete, and of cardinality `𝔠`.** It is closed since its
complement is Euclidean open, and discrete since the basic neighbourhood of radius `1` at one of its
points meets it only in that point. -/
theorem isClosed_isDiscrete_mk_horizontalLine (c : ℝ) :
    IsClosed (horizontalLine c) ∧ IsDiscrete (horizontalLine c) ∧ #(horizontalLine c) = 𝔠 := by
  refine ⟨?_, ?_, ?_⟩
  · exact isClosed_eq (continuous_snd.comp continuous_toPlane) continuous_const
  · refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun y hy ↦
      ⟨_, DeletedDiscPlane.isOpen_nbhd add_notMem (DeletedDiscPlane.toPlane y) 1, ?_⟩
    ext z
    simp only [mem_singleton_iff]
    constructor
    · rintro ⟨⟨w, hw, rfl⟩, hz⟩
      have h2 : w.2 = (DeletedDiscPlane.toPlane y).2 := hz.trans hy.symm
      have h1 : w.1 = (DeletedDiscPlane.toPlane y).1 := by
        by_contra h
        exact hw.2 ⟨h2, sub_ne_zero.2 h⟩
      exact Prod.ext h1 h2
    · rintro rfl
      exact ⟨⟨_, DeletedDiscPlane.mem_nbhd_self zero_notMem _ one_pos, rfl⟩, hy⟩
  · rw [← Cardinal.mk_real]
    refine Equiv.cardinal_eq ⟨fun p ↦ (toPlane p.val).1, fun x ↦ ⟨ofPlane (x, c), rfl⟩, ?_, ?_⟩
    · rintro ⟨p, hp⟩
      exact Subtype.ext (Prod.ext rfl hp.symm)
    · intro x
      rfl

/-- **Some closed discrete subset has cardinality at least `𝔠`**: the `x`-axis. -/
theorem exists_closed_discrete_continuum_le :
    ∃ s : Set DeletedDiameter, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s :=
  ⟨horizontalLine 0, (isClosed_isDiscrete_mk_horizontalLine 0).1,
    (isClosed_isDiscrete_mk_horizontalLine 0).2.1, (isClosed_isDiscrete_mk_horizontalLine 0).2.2.ge⟩

end DeletedDiameter

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.DeletedRadius
section _Consolidated_005

/-!
# The deleted radius topology

In this file we define `TopologyByExample.DeletedRadius`, the deleted radius topology on the
plane: a point `p` has the neighbourhood base of the open discs centred at `p` from which the
horizontal radius to the right of `p`, without `p` itself, is removed. It is `DeletedDiscPlane S`
for `S = {a | 0 < a}`, and many of its properties come from `TopologyByExample.Spaces.DeletedDiscs`.

A basic neighbourhood with its centre removed is open in the Euclidean plane. Hence, given an open
cover of a set, the points not in the Euclidean interior of a member of the cover are separated
from each other in the following sense: of two such points close together, each lies on the
deleted radius of the other, which is impossible. So there are countably many of them, and the
space is hereditarily Lindelöf. The points of the `x`-axis have pairwise different basic
neighbourhoods, so the space is not second countable. A compact set has empty interior (it cannot
contain a horizontal segment `[a, b] × {c}`, which is closed and on which the topology is that of
the half-open intervals `(x - ε, x]`), so by the Baire property the space is not `σ`-compact.

## Main definitions

* `TopologyByExample.DeletedRadius`: the plane with the deleted radius topology.

## Main statements

* `TopologyByExample.DeletedRadius.continuous_toPlane`: the topology is finer than the Euclidean
  one.
* `TopologyByExample.DeletedRadius.interior_eq_empty_of_isCompact`: compact sets have empty
  interior.
* The values: `separableSpace`, `firstCountableTopology`, `submetrizableSpace`, `baireSpace`,
  `pathPreconnectedSpace`, `locallyPathConnectedSpace`, `hereditarilyLindelofSpace`,
  `not_secondCountableTopology`, `not_sigmaCompactSpace`, `not_semiregularSpace`,
  `not_pseudocompactSpace`.

## References

* L. A. Steen and J. A. Seebach, *Counterexamples in Topology*, 2nd ed., Example 77.

## Tags

deleted radius topology, hereditarily Lindelöf, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

/-- The deleted radius topology on the plane: a point `p` has the neighbourhood base of the open
discs centred at `p` with the horizontal radius to the right of `p`, except `p`, removed. -/
def DeletedRadius : Type := DeletedDiscPlane (Ioi (0 : ℝ))

namespace DeletedRadius

open DeletedDiscPlane

/-- The deleted radius topology. -/
instance : TopologicalSpace DeletedRadius :=
  inferInstanceAs (TopologicalSpace (DeletedDiscPlane (Ioi (0 : ℝ))))

/-- The plane with the deleted radius topology is nonempty. -/
instance : Nonempty DeletedRadius := inferInstanceAs (Nonempty (DeletedDiscPlane _))

/-- `0` is not a deleted offset. -/
theorem zero_notMem : (0 : ℝ) ∉ Ioi (0 : ℝ) := lt_irrefl 0

/-- The non-deleted offsets (the nonpositive numbers) are closed under addition. -/
theorem add_notMem : ∀ a b : ℝ, a ∉ Ioi (0 : ℝ) → b ∉ Ioi (0 : ℝ) → a + b ∉ Ioi (0 : ℝ) := by
  intro a b ha hb
  simp only [mem_Ioi, not_lt] at ha hb ⊢
  linarith

/-- The point of the plane under a point of `DeletedRadius`. -/
def toPlane (p : DeletedRadius) : ℝ × ℝ := DeletedDiscPlane.toPlane p

/-- The point of `DeletedRadius` over a point of the plane. -/
def ofPlane (q : ℝ × ℝ) : DeletedRadius := DeletedDiscPlane.ofPlane q

/-- **The topology is finer than the Euclidean one**: the map to the Euclidean plane is
continuous. -/
theorem continuous_toPlane : Continuous toPlane := DeletedDiscPlane.continuous_toPlane

/-- **Lines that are not horizontal carry their Euclidean topology**: for `v.2 ≠ 0` the map
`t ↦ p + t • v` into `DeletedRadius` is continuous. -/
theorem continuous_line (p : ℝ × ℝ) {v : ℝ × ℝ} (hv : v.2 ≠ 0) :
    Continuous fun t : ℝ ↦ ofPlane (p + t • v) :=
  DeletedDiscPlane.continuous_line zero_notMem add_notMem p hv

/-- The deleted radius topology is Hausdorff. -/
instance : T2Space DeletedRadius := inferInstanceAs (T2Space (DeletedDiscPlane _))

/-- **The deleted radius topology is submetrizable**: it is finer than the Euclidean one. -/
theorem submetrizableSpace : SubmetrizableSpace DeletedRadius :=
  DeletedDiscPlane.submetrizableSpace

/-- **The deleted radius topology is separable**: the points with rational coordinates are dense. -/
theorem separableSpace : SeparableSpace DeletedRadius :=
  DeletedDiscPlane.separableSpace

/-- **The deleted radius topology is first countable.** -/
theorem firstCountableTopology : FirstCountableTopology DeletedRadius :=
  DeletedDiscPlane.firstCountableTopology zero_notMem add_notMem

/-- **The deleted radius topology is a Baire space**: every nonempty open set contains a nonempty
Euclidean open set. -/
theorem baireSpace : BaireSpace DeletedRadius :=
  DeletedDiscPlane.baireSpace

/-- **The deleted radius topology is path connected.** -/
theorem pathPreconnectedSpace : PathPreconnectedSpace DeletedRadius :=
  DeletedDiscPlane.pathPreconnectedSpace zero_notMem add_notMem

/-- **The deleted radius topology is locally path connected**: its basic neighbourhoods are path
connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace DeletedRadius :=
  DeletedDiscPlane.locallyPathConnectedSpace zero_notMem add_notMem

/-- **The deleted radius topology is not semiregular.** -/
theorem not_semiregularSpace : ¬SemiregularSpace DeletedRadius :=
  DeletedDiscPlane.not_semiregularSpace zero_notMem add_notMem fun ε hε ↦
    ⟨ε / 2, half_pos hε, by rw [abs_of_pos (half_pos hε)]; linarith⟩

/-- **The deleted radius topology is not pseudocompact**: the first coordinate is an unbounded
continuous function. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace DeletedRadius :=
  DeletedDiscPlane.not_pseudocompactSpace

/-! ### Hereditary Lindelöfness -/

/-- A basic neighbourhood with its centre removed is open in the Euclidean plane: it is the disc
without the closed horizontal ray to the right of the centre. -/
theorem isOpen_nbhd_diff (p : ℝ × ℝ) (r : ℝ) : IsOpen (nbhd (Ioi (0 : ℝ)) p r \ {p}) := by
  have : nbhd (Ioi (0 : ℝ)) p r \ {p} = disc p r ∩ ({z | z.2 ≠ p.2} ∪ {z | z.1 < p.1}) := by
    ext z
    constructor
    · rintro ⟨⟨hd, hz⟩, hne⟩
      refine ⟨hd, ?_⟩
      by_cases h2 : z.2 = p.2
      · right
        rcases lt_trichotomy z.1 p.1 with h | h | h
        · exact h
        · exact absurd (Prod.ext h h2) hne
        · exact absurd ⟨h2, show z.1 - p.1 ∈ Ioi (0 : ℝ) from sub_pos.2 h⟩ hz
      · exact Or.inl h2
    · rintro ⟨hd, h | h⟩
      · exact ⟨⟨hd, fun hz ↦ h hz.1⟩, fun hzp ↦ h (by rw [mem_singleton_iff.1 hzp])⟩
      · refine ⟨⟨hd, fun hz ↦ ?_⟩, fun hzp ↦ ?_⟩
        · have := hz.2
          simp only [mem_Ioi, sub_pos] at this
          exact lt_asymm this h
        · rw [mem_singleton_iff.1 hzp] at h
          exact lt_irrefl p.1 h
  rw [this]
  exact (isOpen_disc p r).inter ((isOpen_ne_fun continuous_snd continuous_const).union
    (isOpen_lt continuous_fst continuous_const))

/-- Two points within maximum distance `ρ / 2` lie in each other's discs of radius `ρ`. -/
theorem mem_disc_of_dist_lt {z w : ℝ × ℝ} {ρ r : ℝ} (hρr : ρ ≤ r) (h : dist z w < ρ / 2) :
    w ∈ disc z r := by
  rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq] at h
  have h1 := abs_lt.1 ((le_max_left _ _).trans_lt h)
  have h2 := abs_lt.1 ((le_max_right _ _).trans_lt h)
  simp only [disc, mem_ofPred_eq]
  nlinarith

/-- **The deleted radius topology is hereditarily Lindelöf.** Given a cover of a set by open sets
`U i`, countably many of the Euclidean interiors of the `U i` cover their union, since the
Euclidean plane is second countable. The remaining points `z`, each with a basic neighbourhood of
radius `r z` inside some `U i`, are countable: if two of them were within `min (r z) (r z') / 2` of
each other, each would lie in the other's disc, and not in its Euclidean interior part, so on its
deleted radius; then each would lie to the right of the other. -/
theorem hereditarilyLindelofSpace : HereditarilyLindelofSpace DeletedRadius := by
  let S := Ioi (0 : ℝ)
  refine ⟨fun s _ ↦ isLindelof_of_countable_subcover fun {ι} U hU hsU ↦ ?_⟩
  set E : ι → Set (ℝ × ℝ) := fun i ↦ interior (DeletedDiscPlane.ofPlane ⁻¹' U i)
  obtain ⟨T₀, hT₀, hT₀E⟩ := isOpen_iUnion_countable E fun i ↦ isOpen_interior
  have hcov : ∀ z ∈ s, ∃ i, ∃ r > 0,
      (DeletedDiscPlane.ofPlane '' nbhd S (DeletedDiscPlane.toPlane z) r : Set DeletedRadius) ⊆
        U i := by
    intro z hz
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hsU hz)
    obtain ⟨r, hr, hrU⟩ := hU i z hi
    exact ⟨i, r, hr, hrU⟩
  rcases s.eq_empty_or_nonempty with rfl | ⟨z₀, hz₀⟩
  · exact ⟨∅, countable_empty, empty_subset _⟩
  have : Nonempty ι := ⟨(hcov z₀ hz₀).choose⟩
  choose! f r hr hsub using hcov
  set R := {z ∈ s | DeletedDiscPlane.toPlane z ∉ ⋃ i, E i}
  -- the points of `R` lie in no deleted punctured neighbourhood of another one
  have key : ∀ z ∈ R, ∀ w ∈ R, w ≠ z →
      DeletedDiscPlane.toPlane w ∉ nbhd S (DeletedDiscPlane.toPlane z) (r z) := by
    intro z hz w hw hne hwz
    refine hw.2 (mem_iUnion.2 ⟨f z, interior_maximal ?_ (isOpen_nbhd_diff _ _) ⟨hwz, ?_⟩⟩)
    · intro q hq
      exact hsub z hz.1 ⟨q, hq.1, rfl⟩
    · exact fun h ↦ hne (DeletedDiscPlane.toPlane_injective h)
  have hR : R.Countable := by
    have hRU : R = ⋃ n : ℕ, {z ∈ R | 1 / ((n : ℝ) + 1) < r z} := by
      ext z
      simp only [mem_iUnion, mem_sep_iff]
      refine ⟨fun hz ↦ ?_, fun ⟨_, hz, _⟩ ↦ hz⟩
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (hr z hz.1)
      exact ⟨n, hz, hn⟩
    rw [hRU]
    refine countable_iUnion fun n ↦ ?_
    set ρ : ℝ := 1 / ((n : ℝ) + 1)
    refine Set.PairwiseDisjoint.countable_of_isOpen
      (s := fun z : DeletedRadius ↦ Metric.ball (DeletedDiscPlane.toPlane z) (ρ / 4)) ?_
      (fun _ _ ↦ Metric.isOpen_ball)
      (fun _ _ ↦ ⟨_, Metric.mem_ball_self (by positivity)⟩)
    intro z hz w hw hne
    refine Set.disjoint_left.2 fun q hqz hqw ↦ ?_
    have hd : dist (DeletedDiscPlane.toPlane z) (DeletedDiscPlane.toPlane w) < ρ / 2 := by
      rw [Metric.mem_ball] at hqz hqw
      linarith [dist_triangle_left (DeletedDiscPlane.toPlane z) (DeletedDiscPlane.toPlane w) q]
    have hwz := key z hz.1 w hw.1 (Ne.symm hne)
    have hzw := key w hw.1 z hz.1 hne
    have h1 : DeletedDiscPlane.toPlane w ∈ deleted S (DeletedDiscPlane.toPlane z) := by
      by_contra h
      exact hwz ⟨mem_disc_of_dist_lt hz.2.le hd, h⟩
    have h2 : DeletedDiscPlane.toPlane z ∈ deleted S (DeletedDiscPlane.toPlane w) := by
      by_contra h
      exact hzw ⟨mem_disc_of_dist_lt hw.2.le (by rwa [dist_comm]), h⟩
    have a := h1.2
    have b := h2.2
    simp only [S, mem_Ioi, sub_pos] at a b
    exact lt_asymm a b
  refine ⟨T₀ ∪ f '' R, hT₀.union (hR.image f), fun z hz ↦ ?_⟩
  by_cases hzE : DeletedDiscPlane.toPlane z ∈ ⋃ i, E i
  · rw [← hT₀E] at hzE
    obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.1 hzE
    have hzU : DeletedDiscPlane.toPlane z ∈ DeletedDiscPlane.ofPlane ⁻¹' U i := interior_subset hzi
    exact mem_iUnion₂.2 ⟨i, Or.inl hi, hzU⟩
  · refine mem_iUnion₂.2 ⟨f z, Or.inr ⟨z, ⟨hz, hzE⟩, rfl⟩, hsub z hz ⟨_, ?_, rfl⟩⟩
    exact mem_nbhd_self zero_notMem _ (hr z hz)

/-! ### Second countability and `σ`-compactness -/

/-- **The deleted radius topology is not second countable**: distinct points `(x, 0)` and `(y, 0)`
of the `x`-axis cannot share a basic open set inside their basic neighbourhoods of radius `1`, for
then each would lie to the left of the other (or on its deleted radius). -/
theorem not_secondCountableTopology : ¬SecondCountableTopology DeletedRadius := by
  intro h
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis DeletedRadius
  have : ∀ x : ℝ, ∃ B ∈ b, ofPlane (x, 0) ∈ B ∧
      B ⊆ (DeletedDiscPlane.ofPlane '' nbhd (Ioi (0 : ℝ)) (x, 0) 1 : Set DeletedRadius) :=
    fun x ↦ hb.exists_subset_of_mem_open ⟨(x, 0), mem_nbhd_self zero_notMem _ one_pos, rfl⟩
      (isOpen_nbhd add_notMem (x, 0) 1)
  choose B hBb hxB hBsub using this
  have hle : ∀ x y : ℝ, B x = B y → y ≤ x := by
    intro x y hxy
    obtain ⟨w, hw, hw'⟩ := hBsub x (hxy ▸ hxB y)
    have hw'' : w = (y, 0) := hw'
    subst hw''
    by_contra hlt
    exact hw.2 ⟨rfl, by simpa using hlt⟩
  have hinj : InjOn B univ := fun x _ y _ hxy ↦ le_antisymm (hle y x hxy.symm) (hle x y hxy)
  exact Cardinal.not_countable_real
    (Set.MapsTo.countable_of_injOn (f := B) (s := univ) (t := b) (fun x _ ↦ hBb x) hinj hbc)

/-- **Compact sets have empty interior.** A compact set with nonempty interior would contain a
basic neighbourhood of radius `r` at some `p`, hence the closed horizontal segment from
`(p.1 - r / 2, p.2)` to `p`, which would then be compact. But the open sets `{z | a + 1 / (k + 1) <
z.1}` and the basic neighbourhood of radius `1` at the left end `(a, p.2)` cover the segment, and
no finitely many of them do: points of the segment just to the right of `(a, p.2)` lie on its
deleted radius. -/
theorem interior_eq_empty_of_isCompact {K : Set DeletedRadius} (hK : IsCompact K) :
    interior K = ∅ := by
  let S := Ioi (0 : ℝ)
  refine eq_empty_of_forall_notMem fun p hp ↦ ?_
  obtain ⟨r, hr, hrK⟩ :=
    (hasBasis_nhds (S := S) zero_notMem add_notMem p).mem_iff.1 (mem_interior_iff_mem_nhds.1 hp)
  set c := (DeletedDiscPlane.toPlane p).2
  set a := (DeletedDiscPlane.toPlane p).1 - r / 2
  set L : Set DeletedRadius :=
    DeletedDiscPlane.toPlane ⁻¹' {z | z.2 = c ∧ a ≤ z.1 ∧ z.1 ≤ (DeletedDiscPlane.toPlane p).1}
  have hLK : L ⊆ K := by
    intro z hz
    refine hrK ⟨DeletedDiscPlane.toPlane z, ⟨?_, ?_⟩, rfl⟩
    · obtain ⟨h2, ha, hp1⟩ := hz
      simp only [disc, mem_ofPred_eq, h2, c, sub_self]
      simp only [a] at ha
      nlinarith
    · rintro ⟨-, h⟩
      have := hz.2.2
      simp only [S, mem_Ioi, sub_pos] at h
      linarith
  have hLc : IsClosed L := by
    refine IsClosed.preimage continuous_toPlane ?_
    exact (isClosed_eq continuous_snd continuous_const).inter
      ((isClosed_le continuous_const continuous_fst).inter
        (isClosed_le continuous_fst continuous_const))
  have hL := hK.of_isClosed_subset hLc hLK
  set U : ℕ → Set DeletedRadius := fun k ↦
    (DeletedDiscPlane.ofPlane '' nbhd S (a, c) 1 : Set DeletedRadius) ∪
      DeletedDiscPlane.toPlane ⁻¹' {z | a + 1 / ((k : ℝ) + 1) < z.1}
  have hUo : ∀ k, IsOpen (U k) := fun k ↦ (isOpen_nbhd add_notMem _ 1).union
    (DeletedDiscPlane.isOpen_preimage_toPlane (isOpen_lt continuous_const continuous_fst))
  have hLU : L ⊆ ⋃ k, U k := by
    intro z hz
    rcases eq_or_lt_of_le hz.2.1 with h | h
    · refine mem_iUnion.2 ⟨0, Or.inl ⟨(a, c), mem_nbhd_self zero_notMem _ one_pos, ?_⟩⟩
      exact DeletedDiscPlane.toPlane_injective (Prod.ext h hz.1.symm)
    · obtain ⟨k, hk⟩ := exists_nat_one_div_lt (sub_pos.2 h)
      exact mem_iUnion.2 ⟨k, Or.inr (show a + 1 / ((k : ℝ) + 1) < _ by linarith)⟩
  obtain ⟨t, ht⟩ := hL.elim_finite_subcover U hUo hLU
  set N := t.sup id
  set δ := min (1 / ((N : ℝ) + 1)) (r / 2)
  have hδ : 0 < δ := lt_min Nat.one_div_pos_of_nat (half_pos hr)
  have hzL : (DeletedDiscPlane.ofPlane (a + δ, c) : DeletedRadius) ∈ L :=
    ⟨rfl, by simp only [DeletedDiscPlane.toPlane_ofPlane]; linarith, by
      simp only [DeletedDiscPlane.toPlane_ofPlane, a]
      linarith [min_le_right (1 / ((N : ℝ) + 1)) (r / 2)]⟩
  obtain ⟨k, hk, hzk⟩ := mem_iUnion₂.1 (ht hzL)
  rcases hzk with ⟨w, hw, hw'⟩ | hzk
  · have hw'' : w = (a + δ, c) := hw'
    subst hw''
    exact hw.2 ⟨rfl, by simpa [S] using hδ⟩
  · have hkN : (k : ℝ) ≤ N := by exact_mod_cast Finset.le_sup (f := id) hk
    have h1 : 1 / ((N : ℝ) + 1) ≤ 1 / ((k : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by linarith)
    have h2 : δ ≤ 1 / ((N : ℝ) + 1) := min_le_left _ _
    have : a + 1 / ((k : ℝ) + 1) < a + δ := hzk
    linarith

/-- **The deleted radius topology is not `σ`-compact**: it is a nonempty Baire space, so if it
were a countable union of compact sets, which are closed since it is Hausdorff, one of them would
have nonempty interior. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace DeletedRadius := by
  intro h
  have := baireSpace
  obtain ⟨n, hn⟩ := nonempty_interior_of_iUnion_of_closed
    (fun n ↦ (isCompact_compactCovering DeletedRadius n).isClosed)
    (iUnion_compactCovering DeletedRadius)
  rw [interior_eq_empty_of_isCompact (isCompact_compactCovering DeletedRadius n)] at hn
  exact not_nonempty_empty hn

end DeletedRadius

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.FlipUltrafilterSequences
section _Consolidated_006

/-!
# An extremally disconnected homogeneous space that is not locally connected

Fix a free ultrafilter `𝒰` on `ℕ`. On the set of all sequences `x : ℕ → Bool`, write `flip n x`
for the sequence `x` with its `n`-th term changed. A set `U` is declared open when every `x ∈ U`
has `flip n x ∈ U` for `𝒰`-many `n`.

* Every closure of an open set `U` is open: if `x` lies in the closure of `U` but not in `U` and
  `flip n x` lies outside the closure for `𝒰`-many `n`, then `x` together with the complement of
  the closure is an open set containing `x` and missing `U`.
* Adding a fixed sequence termwise modulo `2` commutes with every `flip n`, so it is a
  homeomorphism; these maps act transitively.
* The set of sequences with a prescribed `k`-th term is clopen, since `flip n` changes the `k`-th
  term only for `n = k`. So the space is totally separated, and no point is isolated because
  `flip n x ≠ x`. A locally connected totally disconnected space is discrete, so the space is not
  locally connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.FlipUltrafilterSequences

/-- Sequences of booleans, to carry the ultrafilter topology. -/
def Space : Type := ℕ → Bool

/-- The sequence `x` with its `n`-th term changed. -/
def flip (n : ℕ) (x : Space) : Space := fun k ↦ if k = n then !x k else x k

/-- The ultrafilter topology: `U` is open when every point of `U` has `𝒰`-many flips in `U`. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, {n | flip n x ∈ U} ∈ hyperfilter ℕ
  isOpen_univ _ _ := univ_mem' fun _ ↦ mem_univ _
  isOpen_inter U V hU hV x hx :=
    mem_of_superset (inter_mem (hU x hx.1) (hV x hx.2)) fun _ hn ↦ hn
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hUS, hxU⟩ := hx
    exact mem_of_superset (hS U hUS x hxU) fun _ hn ↦ ⟨U, hUS, hn⟩

/-- The open sets are the sets in which every point has `𝒰`-many flips. -/
theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ ∀ x ∈ U, {n | flip n x ∈ U} ∈ hyperfilter ℕ := Iff.rfl

/-- Flipping the `n`-th term negates it. -/
theorem flip_apply_self (n : ℕ) (x : Space) : flip n x n = !x n := ite_eq_left rfl

/-- Flipping the `n`-th term leaves the other terms unchanged. -/
theorem flip_apply_of_ne {n k : ℕ} (h : k ≠ n) (x : Space) : flip n x k = x k := ite_eq_right h

/-- Flipping a term changes the sequence. -/
theorem flip_ne (n : ℕ) (x : Space) : flip n x ≠ x := fun h ↦ by
  have := congrFun h n
  rw [flip_apply_self] at this
  cases hx : x n <;> simp_all

/-- The space is extremally disconnected. -/
instance : ExtremallyDisconnected Space where
  open_closure U hU := by
    intro x hx
    by_contra h
    have hA : {n | flip n x ∈ (closure U)ᶜ} ∈ hyperfilter ℕ :=
      (Ultrafilter.compl_mem_iff_notMem).2 h
    by_cases hxU : x ∈ U
    · exact h (mem_of_superset (isOpen_iff.1 hU x hxU) fun n hn ↦ subset_closure hn)
    · have hV : IsOpen (insert x (closure U)ᶜ) := by
        intro y hy
        rcases hy with rfl | hy
        · exact mem_of_superset hA fun n hn ↦ Or.inr hn
        · exact mem_of_superset (isOpen_iff.1 isClosed_closure.isOpen_compl y hy)
            fun n hn ↦ Or.inr hn
      obtain ⟨z, hz, hzU⟩ := mem_closure_iff.1 hx _ hV (mem_insert x _)
      rcases hz with rfl | hz
      · exact hxU hzU
      · exact hz (subset_closure hzU)

/-- Termwise addition modulo `2` of a fixed sequence. -/
def translateFun (h x : Space) : Space := fun k ↦ xor (x k) (h k)

/-- Termwise addition commutes with flips. -/
theorem translateFun_flip (h : Space) (n : ℕ) (x : Space) :
    translateFun h (flip n x) = flip n (translateFun h x) := by
  funext k
  by_cases hk : k = n
  · subst hk
    simp only [translateFun, flip_apply_self]
    cases x k <;> cases h k <;> rfl
  · simp only [translateFun, flip_apply_of_ne hk]

/-- Termwise addition of a fixed sequence is an involution. -/
theorem translateFun_involutive (h : Space) : Function.Involutive (translateFun h) := by
  intro x
  funext k
  simp [translateFun]

/-- Termwise addition of a fixed sequence is continuous. -/
theorem continuous_translateFun (h : Space) : Continuous (translateFun h) := by
  refine continuous_def.2 fun U hU x hx ↦ ?_
  refine mem_of_superset (isOpen_iff.1 hU _ hx) fun n hn ↦ ?_
  change translateFun h (flip n x) ∈ U
  rw [translateFun_flip]
  exact hn

/-- Termwise addition modulo `2` of a fixed sequence, as a homeomorphism. -/
def translate (h : Space) : Space ≃ₜ Space where
  toFun := translateFun h
  invFun := translateFun h
  left_inv := translateFun_involutive h
  right_inv := translateFun_involutive h
  continuous_toFun := continuous_translateFun h
  continuous_invFun := continuous_translateFun h

/-- The homeomorphism `translate h` is termwise addition of `h`. -/
theorem translate_apply (h x : Space) : translate h x = translateFun h x := rfl

/-- The translations act transitively, so the space is homogeneous. -/
instance : TopologyByExample.HomogeneousSpace Space where
  out x y := ⟨translate (translateFun x y), by
    rw [translate_apply]
    funext k
    simp only [translateFun]
    cases x k <;> cases y k <;> rfl⟩

/-- The sequences with a prescribed `k`-th term form an open set. -/
theorem isOpen_setOf_apply_eq (k : ℕ) (b : Bool) : IsOpen {x : Space | x k = b} := by
  intro x hx
  refine mem_of_superset (compl_mem_hyperfilter_of_finite (finite_singleton k)) fun n hn ↦ ?_
  change flip n x k = b
  rw [flip_apply_of_ne (Ne.symm hn)]
  exact hx

/-- The sequences with a prescribed `k`-th term form a clopen set. -/
theorem isClopen_setOf_apply_eq (k : ℕ) (b : Bool) : IsClopen {x : Space | x k = b} := by
  refine ⟨⟨?_⟩, isOpen_setOf_apply_eq k b⟩
  have : {x : Space | x k = b}ᶜ = {x : Space | x k = !b} := by
    ext x
    cases b <;> simp
  rw [this]
  exact isOpen_setOf_apply_eq k (!b)

/-- Two distinct sequences are separated by a clopen coordinate set. -/
instance : TotallySeparatedSpace Space := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  obtain ⟨k, hk⟩ : ∃ k, x k ≠ y k := by
    by_contra h
    push Not at h
    exact hxy (funext h)
  exact ⟨{z : Space | z k = x k}, isClopen_setOf_apply_eq k (x k), rfl, fun h ↦ hk h.symm⟩

/-- No point is isolated. -/
theorem not_isOpen_singleton (x : Space) : ¬ IsOpen ({x} : Set Space) := by
  intro h
  have h1 := isOpen_iff.1 h x rfl
  have h2 : {n | flip n x ∈ ({x} : Set Space)} = ∅ :=
    eq_empty_of_forall_notMem fun n hn ↦ flip_ne n x hn
  rw [h2] at h1
  exact (hyperfilter ℕ).empty_notMem h1

/-- The constant sequence `false`. -/
def zero : Space := fun _ ↦ false

/-- The space is not locally connected: otherwise components would be open, hence points. -/
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace Space := by
  intro _
  have h : IsOpen (connectedComponent zero) := isOpen_connectedComponent
  rw [connectedComponent_eq_singleton] at h
  exact not_isOpen_singleton _ h

end TopologyByExample.FlipUltrafilterSequences

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.KannanUltrafilters
section _Consolidated_007

/-!
# Incomparable ultrafilters for the Kannan–Rajagopalan space

For the countable case of Construction 2.5.3 we need incomparable ultrafilters
which avoid every set meeting all but finitely many rows in finite sets.
We arrange the incomparability requirements by preserving independent bits
on a decreasing family of filters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Cardinal

namespace TopologyByExample.Kannan

/-- The countable alphabet. Its rows form the prescribed partition. -/
abbrev D := ℕ × Fin 3 × (Finset ℕ × Finset (Finset ℕ)) × ℕ

/-- A subset of the naturals supplies one binary coordinate. -/
abbrev Bit := Set ℕ

open Classical in
/-- A finite trace determines the bit read at a letter. -/
def read (r : Bit) (d : D) : Prop := d.2.2.1.1.filter (· ∈ r) ∈ d.2.2.1.2

private theorem realize (t : Finset Bit) (b : Bit → Prop) :
    ∃ c : Finset ℕ × Finset (Finset ℕ), ∀ n k : ℕ, ∀ i ∈ t, read i (n, 0, c, k) ↔ b i := by
  classical
  have hdiff : ∀ s t : Bit, ∃ x : ℕ, (x ∈ s ↔ x ∈ t) → s = t := by
    intro s t
    by_contra! h
    exact (h 0).2 (Set.ext fun x ↦ (h x).1)
  choose f hf using hdiff
  let F := t.biUnion fun i ↦ t.image (f i)
  let code (s : Bit) := F.filter (· ∈ s)
  refine ⟨(F, (t.filter b).image code), fun n k i hi ↦ ?_⟩
  change code i ∈ (t.filter b).image code ↔ b i
  rw [Finset.mem_image]
  constructor
  · rintro ⟨j, hj, he⟩
    obtain ⟨hj, hb⟩ := Finset.mem_filter.mp hj
    have hx : f j i ∈ F :=
      Finset.mem_biUnion.mpr ⟨j, hj, Finset.mem_image_of_mem _ hi⟩
    have hji := hf j i (by
      have := Finset.ext_iff.mp he (f j i)
      simpa only [code, Finset.mem_filter, hx, true_and] using this)
    exact hji ▸ hb
  · exact fun hb ↦ ⟨i, Finset.mem_filter.mpr ⟨hi, hb⟩, rfl⟩

/-- Every sufficiently late row contains almost all its letters with tag zero. -/
def rows : Filter D :=
  (atTop : Filter ℕ).bind fun n ↦ cofinite.map (fun z ↦ (n, 0, z))

/-- Every finite assignment outside the spent set occurs in every large set. -/
def Reserve (F : Filter D) (S : Set Bit) : Prop :=
  ∀ (t : Finset Bit), (∀ i ∈ t, i ∉ S) → ∀ (b : Bit → Prop) (U : Set D), U ∈ F →
    ∃ d ∈ U, ∀ i ∈ t, read i d ↔ b i

theorem rows_reserve : Reserve rows ∅ := by
  intro t _ b U hU
  obtain ⟨c, hc⟩ := realize t b
  obtain ⟨V, hv, hs⟩ := mem_bind.mp hU
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem hv
  have hn := hs n hn
  have hf := mem_cofinite.mp (mem_map.mp hn)
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := ((infinite_range_of_injective
    (f := fun k : ℕ ↦ (c, k)) (fun _ _ h ↦ congrArg Prod.snd h)).sdiff hf).nonempty
  exact ⟨_, not_not.mp hk, hc n k⟩

variable {F : Filter D} {S T : Set Bit}

private theorem Reserve.weaken (h : Reserve F S) (hs : S ⊆ T) : Reserve F T :=
  fun t ht ↦ h t fun i hi hiS ↦ ht i hi (hs hiS)

/-- Deciding a set costs at most finitely many coordinates. -/
theorem Reserve.decide (h : Reserve F S) (A : Set D) :
    ∃ t : Finset Bit, Reserve (F ⊓ 𝓟 A) (S ∪ ↑t) ∨ Reserve (F ⊓ 𝓟 Aᶜ) (S ∪ ↑t) := by
  classical
  by_cases ha : Reserve (F ⊓ 𝓟 A) S
  · exact ⟨∅, Or.inl (ha.weaken subset_union_left)⟩
  unfold Reserve at ha
  push Not at ha
  obtain ⟨t, ht, b, U, hu, hb⟩ := ha
  refine ⟨t, Or.inr ?_⟩
  intro r hr c V hv
  obtain ⟨d, ⟨hu', hv'⟩, hd⟩ := h (t ∪ r) (fun i hi ↦ by
    rcases Finset.mem_union.mp hi with h1 | h1
    · exact ht _ h1
    · exact fun hiS ↦ hr i h1 (Or.inl hiS))
    (fun i ↦ if i ∈ t then b i else c i) _
    (inter_mem (mem_inf_principal.mp hu) (mem_inf_principal.mp hv))
  have hn : d ∉ A := by
    intro hh
    obtain ⟨i, hi, hn⟩ := hb d (hu' hh)
    have hh : read i d ↔ b i := by simpa [hi] using hd i (Finset.mem_union_left _ hi)
    exact hn.elim (fun e ↦ e.2 (hh.mp e.1)) fun e ↦ e.1 (hh.mpr e.2)
  refine ⟨d, hv' hn, fun i hi ↦ ?_⟩
  have hn' : i ∉ t := fun hit ↦ hr i hi (Or.inr hit)
  simpa [hn'] using hd i (Finset.mem_union_right _ hi)

/-- A fresh bit can be assigned either value. -/
theorem Reserve.force (h : Reserve F S) {i : Bit} (hi : i ∉ S) (p : Prop) :
    Reserve (F ⊓ 𝓟 {d | read i d ↔ p}) (insert i S) := by
  classical
  intro t ht b U hu
  obtain ⟨d, hd, hb⟩ := h (insert i t) (fun j hj ↦ by
    rcases Finset.mem_insert.mp hj with rfl | hj
    · exact hi
    · exact fun e ↦ ht j hj (Or.inr e))
    (fun j ↦ if j = i then p else b j) _ (mem_inf_principal.mp hu)
  refine ⟨d, hd (by simpa using hb i (by simp)), fun j hj ↦ ?_⟩
  have hne : j ≠ i := fun he ↦ ht j hj (Or.inl he)
  simpa [hne] using hb j (Finset.mem_insert_of_mem hj)

/-- A requirement asks for a particular map to fail to send one ultrafilter to another. -/
abbrev Task := ℕ × ℕ × (D → D)

/-- The new filters and the finite set of bits spent at one step. -/
structure Stage where
  /-- Filters indexed by the intended ultrafilter labels. -/
  base : ℕ → Filter D
  /-- Bits no longer required to be independent. -/
  spent : Finset Bit

/-- A requirement has been satisfied permanently by incompatible large sets. -/
def Met (q : Task) (f : ℕ → Filter D) : Prop :=
  q.1 ≠ q.2.1 → ∃ B : Set D, B ∈ f q.2.1 ∧ (q.2.2 ⁻¹' B)ᶜ ∈ f q.1

private theorem advance (f : ℕ → Filter D) (h : ∀ i, Reserve (f i) S) (hs : #S < 𝔠)
    (q : Task) : ∃ v : Stage, v.base ≤ f ∧ Met q v.base ∧
      ∀ i, Reserve (v.base i) (S ∪ ↑v.spent) := by
  classical
  obtain ⟨i, j, g⟩ := q
  by_cases hij : i = j
  · exact ⟨⟨f, ∅⟩, le_rfl, fun hn ↦ (hn hij).elim,
      fun k ↦ (h k).weaken subset_union_left⟩
  obtain ⟨r, hr⟩ : ∃ r : Bit, r ∉ S := by
    by_contra! he
    rw [eq_univ_of_forall he, mk_univ, Bit, mk_set, mk_nat] at hs
    exact lt_irrefl _ hs
  obtain ⟨t, ht⟩ := (h i).decide (g ⁻¹' {d | read r d})
  obtain ⟨B, hb, ha⟩ : ∃ B : Set D, Reserve (f j ⊓ 𝓟 B) (insert r S) ∧
      Reserve (f i ⊓ 𝓟 (g ⁻¹' B)ᶜ) (S ∪ ↑t) := by
    rcases ht with ht | ht
    · refine ⟨{d | ¬read r d}, ?_, ?_⟩
      · simpa using (h j).force hr False
      · simpa [preimage, compl_ofPred] using ht
    · exact ⟨{d | read r d}, by simpa using (h j).force hr True, ht⟩
  let u k := if k = i then f i ⊓ 𝓟 (g ⁻¹' B)ᶜ else if k = j then f j ⊓ 𝓟 B else f k
  have hi : u i = f i ⊓ 𝓟 (g ⁻¹' B)ᶜ := by simp [u]
  have hj : u j = f j ⊓ 𝓟 B := by simp [u, Ne.symm hij]
  refine ⟨⟨u, insert r t⟩, ?_, ?_, ?_⟩
  · intro k
    change u k ≤ f k
    by_cases hk : k = i
    · subst k; rw [hi]; exact inf_le_left
    by_cases hkj : k = j
    · subst k; rw [hj]; exact inf_le_left
    simp [u, hk, hkj]
  · intro _
    refine ⟨B, ?_, ?_⟩
    · change B ∈ u j
      rw [hj]
      exact mem_inf_of_right (mem_principal_self _)
    · change _ ∈ u i
      rw [hi]
      exact mem_inf_of_right (mem_principal_self _)
  · intro k
    change Reserve (u k) (S ∪ ↑(insert r t : Finset Bit))
    rw [Finset.coe_insert]
    by_cases hk : k = i
    · subst k; rw [hi]; exact ha.weaken (by grind)
    by_cases hkj : k = j
    · subst k; rw [hj]; exact hb.weaken (by grind)
    rw [show u k = f k by simp [u, hk, hkj]]
    exact (h k).weaken subset_union_left

private def used {ι : Type} (v : ι → Stage) : Set Bit :=
  ⋃ i, ((v i).spent : Set Bit)

private def limit {ι : Type} (v : ι → Stage) (n : ℕ) : Filter D :=
  rows ⊓ ⨅ i, (v i).base n

private theorem limit_le {ι : Type} (v : ι → Stage) (i : ι) : limit v ≤ (v i).base :=
  fun _ ↦ inf_le_of_right_le (iInf_le _ i)

private theorem limit_reserve {ι : Type} [LinearOrder ι] (v : ι → Stage)
    (hm : Antitone fun i ↦ (v i).base)
    (hl : ∀ i n, (v i).base n ≤ rows)
    (hr : ∀ i n, Reserve ((v i).base n) (used v)) (n : ℕ) :
    Reserve (limit v n) (used v) := by
  rcases isEmpty_or_nonempty ι with he | he
  · simpa [limit] using rows_reserve.weaken (empty_subset (used v))
  intro t ht b U hu
  have hd : Directed (· ≥ ·) (fun i ↦ (v i).base n) := fun i j ↦
    ⟨max i j, hm (le_max_left _ _) n, hm (le_max_right _ _) n⟩
  obtain ⟨A, ha, B, hb, rfl⟩ := mem_inf_iff.mp hu
  obtain ⟨i, hi⟩ := (mem_iInf_of_directed hd B).mp hb
  exact hr i n t ht b _ (inter_mem ((hl i n) ha) hi)

private theorem small_used {ι : Type} (v : ι → Stage) (h : #ι < 𝔠) : #(used v) < 𝔠 := by
  apply (mk_iUnion_le (fun i ↦ ((v i).spent : Set Bit))).trans_lt
  exact mul_lt_of_lt aleph0_le_continuum h
    ((ciSup_le' fun _ ↦ mk_le_aleph0).trans_lt aleph0_lt_continuum)

private theorem task_size : #Task = 𝔠 := by
  have hd : #D = ℵ₀ := mk_eq_aleph0 _
  simp only [Task, mk_prod, mk_arrow, lift_id, hd, mk_nat, aleph0_power_aleph0,
    mul_eq_right aleph0_le_continuum aleph0_le_continuum aleph0_ne_zero]

private def Good (q : Task) {ι : Type} (v : ι → Stage) (w : Stage) : Prop :=
  w.base ≤ limit v ∧ Met q w.base ∧ ∀ n, Reserve (w.base n) (used v ∪ ↑w.spent)

private noncomputable def nextStage (q : Task) {ι : Type} (v : ι → Stage) : Stage :=
  have : Nonempty Stage := ⟨⟨fun _ ↦ rows, ∅⟩⟩
  Classical.epsilon (Good q v)

variable {α : Type} [LinearOrder α] [WellFoundedLT α] (e : α ≃ Task)

private noncomputable def stages : α → Stage :=
  wellFounded_lt.fix fun (q : α) (g : ∀ r, r < q → Stage) ↦
    nextStage (e q) (fun i : Iio q ↦ g i i.property)

private theorem good_stages (he : (#α).ord = Ordinal.type (α := α) (· < ·))
    (q : α) : Good (e q) (fun r : Iio q ↦ stages e r) (stages e q) := by
  induction q using WellFoundedLT.induction with
  | ind q ih =>
    let v := fun i : Iio q ↦ stages e i
    have hm : Antitone fun i ↦ (v i).base := by
      intro i j hij
      rcases hij.eq_or_lt with rfl | hl
      · exact le_rfl
      exact (ih j j.property).1.trans (limit_le (fun k : Iio (j : α) ↦ stages e k) ⟨i, hl⟩)
    have hr : ∀ n, Reserve (limit v n) (used v) := by
      apply limit_reserve v hm (fun i n ↦ ((ih i i.property).1 n).trans inf_le_left)
      intro i n
      apply ((ih i i.property).2.2 n).weaken
      intro r h
      rcases h with h | h
      · obtain ⟨j, hj⟩ := mem_iUnion.mp h
        exact mem_iUnion.mpr ⟨⟨j, lt_trans (mem_Iio.mp j.property) (mem_Iio.mp i.property)⟩, hj⟩
      exact mem_iUnion.mpr ⟨i, h⟩
    have hs := small_used v ((mk_Iio_lt q he).trans_eq ((mk_congr e).trans task_size))
    have eq : stages e q = nextStage (e q) v := by
      rw [stages, WellFounded.fix_eq]
      rfl
    rw [eq]
    exact Classical.epsilon_spec (show ∃ w, Good (e q) v w from advance (limit v) hr hs (e q))

include e in
private theorem final_base (he : (#α).ord = Ordinal.type (α := α) (· < ·)) :
    ∃ f : ℕ → Filter D, (∀ n, f n ≤ rows) ∧ (∀ n, (f n).NeBot) ∧ ∀ q, Met q f := by
  have hg := good_stages e he
  have hm : Antitone fun i ↦ (stages e i).base := by
    intro i j hij
    rcases hij.eq_or_lt with rfl | h
    · exact le_rfl
    exact (hg j).1.trans (limit_le (fun k : Iio j ↦ stages e k) ⟨i, h⟩)
  have hr : ∀ n, Reserve (limit (stages e) n) (used (stages e)) := by
    apply limit_reserve _ hm (fun i n ↦ ((hg i).1 n).trans inf_le_left)
    intro i n
    apply ((hg i).2.2 n).weaken
    intro r h
    rcases h with h | h
    · obtain ⟨j, hj⟩ := mem_iUnion.mp h
      exact mem_iUnion.mpr ⟨j, hj⟩
    exact mem_iUnion.mpr ⟨i, h⟩
  refine ⟨limit (stages e), fun _ ↦ inf_le_left, ?_, ?_⟩
  · intro n
    rw [Filter.neBot_iff]
    intro h
    obtain ⟨_, hd, _⟩ := hr n ∅ (by simp) (fun _ ↦ False) ∅ (by rw [h]; simp)
    exact hd
  · intro q
    obtain ⟨i, rfl⟩ := e.surjective q
    intro hn
    obtain ⟨B, hb, ha⟩ := (hg i).2.1 hn
    exact ⟨B, limit_le (stages e) i _ hb, limit_le (stages e) i _ ha⟩

/-- Countably many Rudin–Keisler incomparable ultrafilters extending the row filter. -/
theorem exists_incomparable :
    ∃ u : ℕ → Ultrafilter D, (∀ n, (u n : Filter D) ≤ rows) ∧
      ∀ i j, i ≠ j → ∀ g : D → D, (u i).map g ≠ u j := by
  obtain ⟨l, hw, he⟩ := exists_ord_eq_type_lt Task
  obtain ⟨f, hf, hn, hm⟩ := @final_base Task l hw (Equiv.refl _) he
  refine ⟨fun n ↦ Ultrafilter.of (f n), fun n ↦ (Ultrafilter.of_le _).trans (hf n), ?_⟩
  intro i j hij g h
  obtain ⟨B, hb, ha⟩ := hm (i, j, g) hij
  have hB : B ∈ (Ultrafilter.of (f i)).map g := h.symm ▸
    (show B ∈ Ultrafilter.of (f j) from Ultrafilter.of_le _ hb)
  exact (Ultrafilter.compl_mem_iff_notMem.mp
    (show (g ⁻¹' B)ᶜ ∈ Ultrafilter.of (f i) from Ultrafilter.of_le _ ha))
      (Ultrafilter.mem_map.mp hB)

end TopologyByExample.Kannan

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.ModifiedTelophase
section _Consolidated_008

/-!
# The modified telophase space

The modified telophase space is `[0, ∞)` with two points at infinity, `∞_E` and `∞_D`. Points of
`[0, ∞)` have their usual neighbourhoods; the sets `(a, ∞) ∖ E ∪ {∞_E}` form a neighbourhood
base at `∞_E`, where `E` is the set of even natural numbers, and the sets `(a, ∞) ∖ D ∪ {∞_D}` one
at `∞_D`, where `D` is the set of odd natural numbers.

We build it on the carrier of `WithOrigins ℝ≥0∞ ⊤ Bool` (the extended half-line with `∞` doubled,
`origin false = ∞_E` and `origin true = ∞_D`), with the topology generated by the topology of
`WithOrigins ℝ≥0∞ ⊤ Bool` and the two sets `S i`: the points other than the other point at
infinity that do not lie over a natural number of parity `i`.

It is T₁, compact, second countable, connected and a Baire space; it is neither path connected
nor locally connected; the closure of every neighbourhood of `∞_E` is a neighbourhood of `∞_D`,
so it is not semiregular; it is not strongly connected and not totally path disconnected.

## Main statements

* `TopologyByExample.ModifiedTelophase.t1Space`, `.compactSpace`, `.secondCountableTopology`,
  `.preconnectedSpace`, `.baireSpace`, `.not_pathPreconnectedSpace`,
  `.not_locallyConnectedSpace`, `.not_semiregularSpace`, `.not_stronglyConnectedSpace`,
  `.not_totallyPathDisconnectedSpace`: its values and facts.
* `TopologyByExample.ModifiedTelophase.closure_mem_nhds_top`: the closure of every neighbourhood
  of `∞_E` is a neighbourhood of `∞_D`.

## Tags

modified telophase topology

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped ENNReal NNReal

namespace TopologyByExample

/-- The extended half-line with `∞` doubled, the underlying telophase-like space. -/
abbrev ModifiedTelophase.Base : Type :=
  WithOrigins ℝ≥0∞ ⊤ Bool

/-- The *modified telophase space*: `[0, ∞)` with two points at infinity `∞_E` and `∞_D`, whose
neighbourhoods avoid the even and the odd natural numbers respectively. -/
def ModifiedTelophase : Type :=
  ModifiedTelophase.Base

namespace ModifiedTelophase

open WithOrigins

/-- The identity map from the modified telophase space to the underlying telophase-like space. -/
def toBase : ModifiedTelophase ≃ Base :=
  Equiv.refl _

/-- The points other than the point at infinity `origin (!i)` that do not lie over a natural
number of parity `i` (even for `i = false`, odd for `i = true`). -/
def S (i : Bool) : Set ModifiedTelophase :=
  {q | toBase q ≠ origin (!i) ∧ ∀ n : ℕ, n % 2 = i.toNat → proj (toBase q) ≠ (n : ℝ≥0∞)}

/-- The topology of the modified telophase space: the coarsest finer than that of the underlying
telophase-like space in which the two sets `S false` and `S true` are open. -/
instance : TopologicalSpace ModifiedTelophase :=
  induced toBase inferInstance ⊓ generateFrom {S false, S true}

/-- The modified telophase space is nonempty. -/
instance : Nonempty ModifiedTelophase :=
  ⟨toBase.symm (origin false)⟩

/-- The point at infinity `∞_E` (for `i = false`) or `∞_D` (for `i = true`). -/
def top (i : Bool) : ModifiedTelophase :=
  toBase.symm (origin i)

/-- The embedding of `[0, ∞)`. -/
def emb (x : ℝ≥0) : ModifiedTelophase :=
  toBase.symm (mk (x : ℝ≥0∞) false)

/-- The coordinate, with value `∞` at both points at infinity. -/
def coord (q : ModifiedTelophase) : ℝ≥0∞ :=
  proj (toBase q)

@[simp] theorem coord_emb (x : ℝ≥0) : coord (emb x) = x := rfl

@[simp] theorem coord_top (i : Bool) : coord (top i) = ⊤ := rfl

theorem emb_injective : Function.Injective emb := fun x y h ↦ by
  simpa using congrArg coord h

theorem emb_ne_top (x : ℝ≥0) (i : Bool) : emb x ≠ top i := fun h ↦ by
  simpa using congrArg coord h

theorem top_injective : Function.Injective top := fun _ _ h ↦
  origin_injective (toBase.symm.injective h)

/-- Every point is a point at infinity or a point of `[0, ∞)`. -/
theorem eq_top_or_eq_emb (q : ModifiedTelophase) : (∃ i, q = top i) ∨ ∃ x, q = emb x := by
  obtain ⟨y, i, hy⟩ := exists_mk (toBase q)
  rw [← toBase.symm_apply_apply q, ← hy]
  induction y using ENNReal.recTopCoe with
  | top => exact Or.inl ⟨i, rfl⟩
  | coe x => exact Or.inr ⟨x, by rw [emb, mk_eq_mk_of_ne ENNReal.coe_ne_top i false]⟩

/-- A point lying over `∞` is a point at infinity. -/
theorem exists_eq_top_of_coord_eq_top {q : ModifiedTelophase} (hq : coord q = ⊤) :
    ∃ i, q = top i := by
  rcases eq_top_or_eq_emb q with h | ⟨x, rfl⟩
  · exact h
  · simp at hq

theorem continuous_toBase : Continuous toBase :=
  continuous_iff_le_induced.2 inf_le_left

theorem continuous_coord : Continuous coord :=
  continuous_proj.comp continuous_toBase

theorem isOpen_preimage_toBase {s : Set Base} (hs : IsOpen s) : IsOpen (toBase ⁻¹' s) :=
  hs.preimage continuous_toBase

theorem isOpen_S (i : Bool) : IsOpen (S i) :=
  (inf_le_right : (inferInstance : TopologicalSpace ModifiedTelophase) ≤ _) _
    (isOpen_generateFrom_of_mem (by cases i <;> simp))

theorem top_mem_S (i : Bool) : top i ∈ S i :=
  ⟨origin_injective.ne (by cases i <;> decide), fun n _ h ↦ ENNReal.top_ne_natCast n h⟩

theorem top_not_mem_S (i : Bool) : top (!i) ∉ S i :=
  fun h ↦ h.1 rfl

/-- A point of `[0, ∞)` lies in `S i` when it is not a natural number of parity `i`. -/
theorem emb_mem_S_iff (x : ℝ≥0) (i : Bool) :
    emb x ∈ S i ↔ ∀ n : ℕ, n % 2 = i.toNat → x ≠ n := by
  refine ⟨fun h n hn hx ↦ h.2 n hn (by simp [emb, hx]), fun h ↦ ⟨?_, fun n hn hx ↦
    h n hn ?_⟩⟩
  · exact fun h' ↦ emb_ne_top x (!i) (toBase.injective h')
  · exact_mod_cast (show ((x : ℝ≥0∞)) = n from hx)

/-- A point of `[0, ∞)` that is not a natural number lies in both sets `S i`. -/
theorem emb_mem_S_of_ne {x : ℝ≥0} (hx : ∀ n : ℕ, x ≠ n) (i : Bool) : emb x ∈ S i :=
  (emb_mem_S_iff x i).2 fun n _ ↦ hx n

/-- Between any two nonnegative reals there is one that is not a natural number. -/
theorem exists_btwn_ne_nat {a b : ℝ≥0} (h : a < b) :
    ∃ y : ℝ≥0, a < y ∧ y < b ∧ ∀ n : ℕ, y ≠ n := by
  obtain ⟨r, hr, har, hrb⟩ := exists_irrational_btwn (NNReal.coe_lt_coe.2 h)
  refine ⟨⟨r, a.property.trans har.le⟩, har, hrb, fun n hn ↦ hr.ne_nat n ?_⟩
  have := congrArg NNReal.toReal hn
  change r = ((n : ℝ≥0) : ℝ) at this
  simpa using this

/-! ### Neighbourhoods -/

/-- The natural numbers of a given parity form a closed subset of `[0, ∞)`. -/
theorem isClosed_setOf_eq_natCast (r : ℕ) :
    IsClosed {x : ℝ≥0 | ∃ n : ℕ, n % 2 = r ∧ x = n} := by
  have : {x : ℝ≥0 | ∃ n : ℕ, n % 2 = r ∧ x = n} =
      ((↑) : ℝ≥0 → ℝ) ⁻¹' (((↑) : ℕ → ℝ) '' {n | n % 2 = r}) := by
    ext x
    simp only [mem_ofPred_eq, mem_preimage, mem_image]
    constructor
    · rintro ⟨n, hn, rfl⟩
      exact ⟨n, hn, by simp⟩
    · rintro ⟨n, hn, hx⟩
      exact ⟨n, hn, NNReal.coe_injective (by simpa using hx.symm)⟩
  rw [this]
  exact (Nat.isClosedEmbedding_coe_real.isClosedMap _ (isClosed_discrete _)).preimage
    NNReal.continuous_coe

/-- The embedding of `[0, ∞)` is continuous. -/
theorem continuous_emb : Continuous emb := by
  refine continuous_inf_rng.2 ⟨continuous_induced_rng.2 ?_, continuous_generateFrom_iff.2 ?_⟩
  · exact (continuous_chart false).comp ENNReal.continuous_coe
  · rintro s (rfl | rfl)
    · convert (isClosed_setOf_eq_natCast (false : Bool).toNat).isOpen_compl using 1
      ext x
      simp only [mem_preimage, emb_mem_S_iff, mem_compl_iff, mem_ofPred_eq, not_exists, not_and]
    · convert (isClosed_setOf_eq_natCast (true : Bool).toNat).isOpen_compl using 1
      ext x
      simp only [mem_preimage, emb_mem_S_iff, mem_compl_iff, mem_ofPred_eq, not_exists, not_and]

theorem image_emb (V : Set ℝ≥0) :
    emb '' V = toBase ⁻¹' (chart false '' (((↑) : ℝ≥0 → ℝ≥0∞) '' V)) := by
  ext q
  constructor
  · rintro ⟨x, hx, rfl⟩
    exact ⟨x, ⟨x, hx, rfl⟩, rfl⟩
  · rintro ⟨_, ⟨x, hx, rfl⟩, hq⟩
    exact ⟨x, hx, toBase.injective hq⟩

/-- The embedding of `[0, ∞)` is an open map. -/
theorem isOpenMap_emb : IsOpenMap emb := fun V hV ↦ by
  rw [image_emb]
  exact isOpen_preimage_toBase ((isOpenMap_chart false) _
    (ENNReal.isOpenEmbedding_coe.isOpenMap V hV))

/-- The embedding of `[0, ∞)` is an open embedding. -/
theorem isOpenEmbedding_emb : IsOpenEmbedding emb :=
  .of_continuous_injective_isOpenMap continuous_emb emb_injective isOpenMap_emb

/-- The basic neighbourhood `(a, ∞) ∖ E ∪ {∞_E}` of `∞_E`, and likewise of `∞_D`. -/
def nbhd (i : Bool) (a : ℝ≥0) : Set ModifiedTelophase :=
  toBase ⁻¹' (chart i '' Ioi (a : ℝ≥0∞)) ∩ S i

theorem isOpen_nbhd (i : Bool) (a : ℝ≥0) : IsOpen (nbhd i a) :=
  (isOpen_preimage_toBase ((isOpenMap_chart i) _ isOpen_Ioi)).inter (isOpen_S i)

theorem top_mem_nbhd (i : Bool) (a : ℝ≥0) : top i ∈ nbhd i a :=
  ⟨⟨⊤, ENNReal.coe_lt_top, rfl⟩, top_mem_S i⟩

theorem emb_mem_nbhd_iff (i : Bool) (a x : ℝ≥0) :
    emb x ∈ nbhd i a ↔ a < x ∧ ∀ n : ℕ, n % 2 = i.toNat → x ≠ n := by
  rw [nbhd, mem_inter_iff, emb_mem_S_iff]
  refine and_congr_left fun _ ↦ ⟨?_, fun h ↦ ⟨x, ENNReal.coe_lt_coe.2 h,
    mk_eq_mk_of_ne ENNReal.coe_ne_top i false⟩⟩
  rintro ⟨y, hy, hyx⟩
  obtain ⟨rfl, -⟩ := mk_eq_mk_iff.1 hyx
  exact ENNReal.coe_lt_coe.1 hy

theorem coord_lt_of_mem_nbhd {i : Bool} {a : ℝ≥0} {q : ModifiedTelophase} (hq : q ∈ nbhd i a) :
    (a : ℝ≥0∞) < coord q := by
  rcases eq_top_or_eq_emb q with ⟨j, rfl⟩ | ⟨x, rfl⟩
  · simp
  · exact ENNReal.coe_lt_coe.2 ((emb_mem_nbhd_iff i a x).1 hq).1

theorem nbhd_mem_nhds (i : Bool) (a : ℝ≥0) : nbhd i a ∈ 𝓝 (top i) :=
  (isOpen_nbhd i a).mem_nhds (top_mem_nbhd i a)

/-- Every neighbourhood of `top i` contains all the points `x > a` of `[0, ∞)` that are not
natural numbers of parity `i`, for some `a`. -/
theorem exists_of_mem_nhds_top {i : Bool} {U : Set ModifiedTelophase} (hU : U ∈ 𝓝 (top i)) :
    ∃ a : ℝ≥0, ∀ x : ℝ≥0, a < x → (∀ n : ℕ, n % 2 = i.toNat → x ≠ n) → emb x ∈ U := by
  have h𝓝 : 𝓝 (top i) = comap toBase (𝓝 (origin i)) ⊓
      @nhds ModifiedTelophase (generateFrom {S false, S true}) (top i) :=
    (nhds_inf (t₁ := induced toBase inferInstance) (t₂ := generateFrom _)).trans
      (by rw [nhds_induced]; rfl)
  have hle : 𝓟 (S i) ≤ @nhds ModifiedTelophase (generateFrom {S false, S true}) (top i) := by
    rw [nhds_generateFrom]
    refine le_iInf₂ fun s hs ↦ principal_mono.2 ?_
    obtain ⟨hs, rfl | rfl⟩ := hs <;> cases i
    · exact le_rfl
    · exact absurd hs (top_not_mem_S false)
    · exact absurd hs (top_not_mem_S true)
    · exact le_rfl
  have hU' : U ∈ comap toBase (𝓝 (origin i)) ⊓ 𝓟 (S i) :=
    inf_le_inf_left _ hle (h𝓝 ▸ hU)
  rw [mem_inf_principal] at hU'
  obtain ⟨t, ht, htU⟩ := mem_comap.1 hU'
  rw [origin, nhds_mk, mem_map] at ht
  obtain ⟨b, hb, hbt⟩ := ENNReal.nhds_top_basis.mem_iff.1 ht
  lift b to ℝ≥0 using hb.ne
  refine ⟨b, fun x hx hpar ↦ htU ?_ ((emb_mem_S_iff x i).2 hpar)⟩
  have := hbt (ENNReal.coe_lt_coe.2 hx)
  rw [mem_preimage, chart_apply, mk_eq_mk_of_ne ENNReal.coe_ne_top i false] at this
  exact this

/-- The points of `[0, ∞)` are dense. -/
theorem dense_range_emb : Dense (range emb) := by
  refine dense_iff_closure_eq.2 (eq_univ_of_forall fun q ↦ ?_)
  rcases eq_top_or_eq_emb q with ⟨i, rfl⟩ | ⟨x, rfl⟩
  · refine mem_closure_iff_nhds.2 fun U hU ↦ ?_
    obtain ⟨a, ha⟩ := exists_of_mem_nhds_top hU
    obtain ⟨y, hay, -, hy⟩ := exists_btwn_ne_nat (lt_add_one a)
    exact ⟨emb y, ha y hay fun n _ ↦ hy n, y, rfl⟩
  · exact subset_closure ⟨x, rfl⟩

/-! ### Values -/

/-- The modified telophase space is T₁, its topology being finer than a T₁ topology. -/
theorem t1Space : T1Space ModifiedTelophase := by
  refine ⟨fun q ↦ ?_⟩
  have := (isClosed_singleton (x := toBase q)).preimage continuous_toBase
  rwa [show toBase ⁻¹' {toBase q} = {q} from by ext; simp [toBase.injective.eq_iff]] at this

/-- The modified telophase space is second countable. -/
theorem secondCountableTopology : SecondCountableTopology ModifiedTelophase :=
  have := WithOrigins.secondCountableTopology (X := ℝ≥0∞) (p := ⊤) (I := Bool)
  secondCountableTopology_inf (secondCountableTopology_induced _ _ toBase)
    (@SecondCountableTopology.mk _ (generateFrom _) ⟨_, toFinite _ |>.countable, rfl⟩)

/-- The modified telophase space is compact: a neighbourhood of `∞_E` and one of `∞_D` together
contain a tail `(c, ∞)` of `[0, ∞)`, and the rest is the compact interval `[0, c]`. -/
theorem compactSpace : CompactSpace ModifiedTelophase := by
  classical
  refine ⟨isCompact_of_finite_subcover fun U hUo hU ↦ ?_⟩
  obtain ⟨iE, hiE⟩ := mem_iUnion.1 (hU (mem_univ (top false)))
  obtain ⟨iD, hiD⟩ := mem_iUnion.1 (hU (mem_univ (top true)))
  obtain ⟨a, ha⟩ := exists_of_mem_nhds_top ((hUo iE).mem_nhds hiE)
  obtain ⟨b, hb⟩ := exists_of_mem_nhds_top ((hUo iD).mem_nhds hiD)
  have hK : IsCompact (emb '' Icc 0 (max a b)) := isCompact_Icc.image continuous_emb
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo (subset_univ _ |>.trans hU)
  refine ⟨insert iE (insert iD t), fun q _ ↦ ?_⟩
  simp only [Finset.mem_insert, mem_iUnion, exists_prop]
  rcases eq_top_or_eq_emb q with ⟨i, rfl⟩ | ⟨x, rfl⟩
  · cases i
    · exact ⟨iE, Or.inl rfl, hiE⟩
    · exact ⟨iD, Or.inr (Or.inl rfl), hiD⟩
  rcases le_or_gt x (max a b) with hx | hx
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (ht ⟨x, ⟨zero_le, hx⟩, rfl⟩)
    exact ⟨j, Or.inr (Or.inr hj), hxj⟩
  · by_cases hE : ∀ n : ℕ, n % 2 = (false : Bool).toNat → x ≠ n
    · exact ⟨iE, Or.inl rfl, ha x ((le_max_left a b).trans_lt hx) hE⟩
    · refine ⟨iD, Or.inr (Or.inl rfl), hb x ((le_max_right a b).trans_lt hx) fun n hn hxn ↦ ?_⟩
      push Not at hE
      obtain ⟨m, hm, hxm⟩ := hE
      rw [hxm, Nat.cast_inj] at hxn
      simp_all

/-- The modified telophase space is connected: `[0, ∞)` is a dense connected subset. -/
theorem preconnectedSpace : PreconnectedSpace ModifiedTelophase := by
  refine ⟨?_⟩
  rw [← dense_range_emb.closure_eq]
  exact (isPreconnected_range continuous_emb).closure

/-- The modified telophase space is a Baire space: `[0, ∞)` is a dense open subspace, and it is
completely metrizable. -/
theorem baireSpace : BaireSpace ModifiedTelophase := by
  have : BaireSpace (range emb) := isOpenEmbedding_emb.isEmbedding.toHomeomorph.baireSpace
  exact baireSpace_of_isOpen_of_dense isOpenEmbedding_emb.isOpen_range dense_range_emb

/-- The closure of every neighbourhood of `∞_E` is a neighbourhood of `∞_D`. -/
theorem closure_mem_nhds_top :
    ∀ U ∈ 𝓝 (top false), closure U ∈ 𝓝 (top true) := by
  intro U hU
  obtain ⟨a, ha⟩ := exists_of_mem_nhds_top hU
  refine mem_of_superset (nbhd_mem_nhds true a) fun q hq ↦ ?_
  rcases eq_top_or_eq_emb q with ⟨j, rfl⟩ | ⟨x, rfl⟩
  · cases j
    · exact absurd hq.2 (top_not_mem_S true)
    refine mem_closure_iff_nhds.2 fun V hV ↦ ?_
    obtain ⟨b, hb⟩ := exists_of_mem_nhds_top hV
    obtain ⟨y, hy, -, hyn⟩ := exists_btwn_ne_nat (lt_add_one (max a b))
    exact ⟨emb y, hb y ((le_max_right a b).trans_lt hy) fun n _ ↦ hyn n,
      ha y ((le_max_left a b).trans_lt hy) fun n _ ↦ hyn n⟩
  · have hax : a < x := ((emb_mem_nbhd_iff true a x).1 hq).1
    refine mem_closure_iff_nhds.2 fun V hV ↦ ?_
    obtain ⟨u, hxu, hu⟩ := exists_Ico_subset_of_mem_nhds
      (continuous_emb.continuousAt.preimage_mem_nhds hV) ⟨x + 1, lt_add_one x⟩
    obtain ⟨y, hxy, hyu, hyn⟩ := exists_btwn_ne_nat hxu
    exact ⟨emb y, hu ⟨hxy.le, hyu⟩, ha y (hax.trans hxy) fun n _ ↦ hyn n⟩

/-- The modified telophase space is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace ModifiedTelophase :=
  have := t1Space
  not_semiregularSpace_of_closure_mem_nhds_of_ne closure_mem_nhds_top
    (top_injective.ne (by decide))

/-- The modified telophase space is not strongly connected: the coordinate, truncated at `1`, is a
nonconstant continuous real function. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace ModifiedTelophase := by
  intro ⟨h⟩
  have := h ⟨fun q ↦ ENNReal.truncateToReal 1 (coord q),
    (ENNReal.continuous_truncateToReal ENNReal.one_ne_top).comp continuous_coord⟩
    (top false) (emb 0)
  simp [ENNReal.truncateToReal] at this

/-- The modified telophase space is not totally path disconnected: `[0, ∞)` contains paths. -/
theorem not_totallyPathDisconnectedSpace :
    ¬TotallyPathDisconnectedSpace ModifiedTelophase := by
  intro ⟨h⟩
  have hj : Joined (emb 0) (emb 1) :=
    ⟨⟨⟨fun t ↦ emb (Real.toNNReal t), continuous_emb.comp
      (continuous_real_toNNReal.comp continuous_subtypeVal)⟩, by simp, by simp⟩⟩
  exact zero_ne_one (emb_injective (h _ _ hj))

/-- The modified telophase space is not locally connected: a connected neighbourhood of `∞_E`
inside `(0, ∞) ∖ E ∪ {∞_E}` would lie in `(2k + 2, ∞) ∖ E ∪ {∞_E}` for every `k`. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace ModifiedTelophase := by
  intro _
  set C := connectedComponentIn (nbhd false 0) (top false)
  have hC : C ∈ 𝓝 (top false) := connectedComponentIn_mem_nhds (nbhd_mem_nhds false 0)
  obtain ⟨a, ha⟩ := exists_of_mem_nhds_top hC
  set k := ⌈a⌉₊
  have hxa : a < ((2 * k + 1 : ℕ) : ℝ≥0) := by
    refine (Nat.le_ceil a).trans_lt ?_
    exact_mod_cast (show k < 2 * k + 1 by omega)
  have hx : emb ((2 * k + 1 : ℕ) : ℝ≥0) ∈ C := ha _ hxa fun n hn h ↦ by
    rw [Nat.cast_inj] at h
    simp only [Bool.toNat_false] at hn
    omega
  have hW1 : IsOpen (emb '' Iio ((2 * k + 2 : ℕ) : ℝ≥0)) := isOpenMap_emb _ isOpen_Iio
  have hdisj : Disjoint (nbhd false ((2 * k + 2 : ℕ) : ℝ≥0))
      (emb '' Iio ((2 * k + 2 : ℕ) : ℝ≥0)) := by
    rw [disjoint_iff_forall_ne]
    rintro q hq _ ⟨y, hy, rfl⟩ rfl
    have := coord_lt_of_mem_nbhd hq
    rw [coord_emb, ENNReal.coe_lt_coe] at this
    exact (lt_asymm this) hy
  have hsub : C ⊆ nbhd false ((2 * k + 2 : ℕ) : ℝ≥0) ∪ emb '' Iio ((2 * k + 2 : ℕ) : ℝ≥0) := by
    intro q hq
    have hqF := connectedComponentIn_subset _ _ hq
    rcases eq_top_or_eq_emb q with ⟨j, rfl⟩ | ⟨y, rfl⟩
    · cases j
      · exact Or.inl (top_mem_nbhd false _)
      · exact absurd hqF.2 (top_not_mem_S false)
    · have hpar := ((emb_mem_nbhd_iff false 0 y).1 hqF).2
      rcases lt_trichotomy y ((2 * k + 2 : ℕ) : ℝ≥0) with h | h | h
      · exact Or.inr ⟨y, h, rfl⟩
      · exact absurd h (hpar _ (by simp only [Bool.toNat_false]; omega))
      · exact Or.inl ((emb_mem_nbhd_iff false _ y).2 ⟨h, hpar⟩)
  have hCW := isPreconnected_connectedComponentIn.subset_left_of_subset_union
    (isOpen_nbhd false _) hW1 hdisj hsub
    ⟨top false, mem_connectedComponentIn (top_mem_nbhd false 0), top_mem_nbhd false _⟩
  have := ((emb_mem_nbhd_iff false _ _).1 (hCW hx)).1
  exact absurd (Nat.cast_lt.1 this) (by omega)

/-- The modified telophase space is not path connected: no path leaves a point at infinity. A path
from `∞_E` to `0` leaves the points at infinity for the last time at some `s`, at a point `top i`;
just after `s` it stays in the basic neighbourhood `(0, ∞) ∖ P ∪ {top i}`, `P` the natural
numbers of parity `i`, while its coordinate runs through every value from a finite one up to
`∞`, among them a natural number of parity `i`. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace ModifiedTelophase := by
  intro ⟨h⟩
  obtain ⟨γ⟩ := h (top false) (emb 0)
  set T : Set unitInterval := {t | coord (γ t) = ⊤}
  have hTc : IsClosed T := isClosed_eq (continuous_coord.comp γ.continuous) continuous_const
  have hT0 : (0 : unitInterval) ∈ T := by simp [T]
  obtain ⟨s, hsT, hsmax⟩ := hTc.isCompact.exists_isGreatest ⟨0, hT0⟩
  have hs1 : s < 1 := by
    refine lt_of_le_of_ne unitInterval.le_one' fun h ↦ ?_
    have : coord (γ 1) = ⊤ := h ▸ hsT
    simp at this
  obtain ⟨i, hi⟩ := exists_eq_top_of_coord_eq_top hsT
  have hN : γ ⁻¹' nbhd i 0 ∈ 𝓝 s :=
    γ.continuous.continuousAt.preimage_mem_nhds (hi ▸ nbhd_mem_nhds i 0)
  obtain ⟨u, hsu, hu⟩ := exists_Ico_subset_of_mem_nhds hN ⟨1, hs1⟩
  obtain ⟨t₁, hst₁, ht₁u⟩ := exists_between hsu
  have ht₁ : coord (γ t₁) ≠ ⊤ := fun h ↦ (hsmax h).not_gt hst₁
  have hconn : IsPreconnected ((coord ∘ γ) '' Icc s t₁) :=
    isPreconnected_Icc.image _ (continuous_coord.comp γ.continuous).continuousOn
  have hIcc := hconn.Icc_subset ⟨t₁, ⟨hst₁.le, le_rfl⟩, rfl⟩ ⟨s, ⟨le_rfl, hst₁.le⟩, hsT⟩
  set n := 2 * ⌈(coord (γ t₁)).toNNReal⌉₊ + i.toNat
  have hn : (n : ℝ≥0∞) ∈ Icc (coord (γ t₁)) ⊤ := by
    refine ⟨?_, le_top⟩
    rw [← ENNReal.coe_toNNReal ht₁, ← ENNReal.coe_natCast, ENNReal.coe_le_coe]
    refine (Nat.le_ceil _).trans ?_
    exact_mod_cast (show ⌈(coord (γ t₁)).toNNReal⌉₊ ≤ n by omega)
  obtain ⟨t, ⟨hst, htt₁⟩, ht⟩ := hIcc hn
  have hγt := (hu ⟨hst, htt₁.trans_lt ht₁u⟩).2
  refine hγt.2 n ?_ ht
  have := Bool.toNat_lt i
  omega

end ModifiedTelophase

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.Telophase
section _Consolidated_009

/-!
# The telophase space

The telophase space is the unit interval with its right endpoint `1` doubled: the space
`TopologyByExample.WithOrigins unitInterval 1 Bool`, whose two origins are the endpoint `1`
(`origin false`) and the new endpoint `1*` (`origin true`). Every neighbourhood of either endpoint
contains an interval `(a, 1)`.

It is T₁, compact, second countable, path connected, locally path connected and a Baire space.
The two endpoints have the same punctured neighbourhoods, so they have no disjoint neighbourhoods
and the space is not semiregular; the coordinate is a nonconstant continuous real function, so it
is not strongly connected. Removing either endpoint leaves a copy of the unit interval, so the
space is the union of two compact sets whose intersection is not compact.

## Main statements

* `TopologyByExample.Telophase.t1Space`, `.compactSpace`, `.secondCountableTopology`,
  `.pathPreconnectedSpace`, `.locallyPathConnectedSpace`, `.baireSpace`, `.not_semiregularSpace`,
  `.not_stronglyConnectedSpace`: its values.
* `TopologyByExample.Telophase.nonempty_homeomorph_compl_endpoint`: removing either endpoint
  leaves a copy of the unit interval.
* `TopologyByExample.Telophase.isCompact_compl_endpoint_and_not_isCompact_inter`: the two copies
  are compact and their intersection is not.

## Tags

telophase topology, interval with two right endpoints

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The *telophase space*: the unit interval with its right endpoint replaced by two points. -/
abbrev Telophase : Type :=
  WithOrigins unitInterval 1 Bool

namespace Telophase

open WithOrigins

/-- The endpoint `1` of the unit interval is not isolated. -/
instance : (𝓝[≠] (1 : unitInterval)).NeBot := by
  have : Nontrivial unitInterval := ⟨⟨0, 1, by simp⟩⟩
  infer_instance

/-- The telophase space is T₁. -/
theorem t1Space : T1Space Telophase :=
  inferInstance

/-- The telophase space is compact. -/
theorem compactSpace : CompactSpace Telophase :=
  WithOrigins.compactSpace

/-- The telophase space is second countable. -/
theorem secondCountableTopology : SecondCountableTopology Telophase :=
  WithOrigins.secondCountableTopology

/-- The telophase space is path connected. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace Telophase :=
  have : Nontrivial unitInterval := ⟨⟨0, 1, by simp⟩⟩
  have := UnitInterval.pathConnectedSpace
  WithOrigins.pathPreconnectedSpace

/-- The telophase space is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace Telophase :=
  have := UnitInterval.locallyPathConnectedSpace
  inferInstance

/-- The telophase space is a Baire space. -/
theorem baireSpace : BaireSpace Telophase :=
  WithOrigins.baireSpace

/-- The closure of every neighbourhood of either endpoint is a neighbourhood of the other. -/
theorem closure_mem_nhds_endpoint (i j : Bool) :
    ∀ U ∈ 𝓝 (origin i : Telophase), closure U ∈ 𝓝 (origin j) :=
  closure_mem_nhds_origin i j

/-- The telophase space is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace Telophase :=
  not_semiregularSpace_of_closure_mem_nhds_of_ne (closure_mem_nhds_endpoint false true)
    (origin_injective.ne (by decide))

/-- The telophase space is not strongly connected: the coordinate is a nonconstant continuous real
function. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace Telophase := by
  intro ⟨h⟩
  have := h ⟨fun q ↦ ((proj q : unitInterval) : ℝ), by fun_prop⟩ (origin false) (mk 0 false)
  simp [origin] at this

/-- Removing one endpoint leaves the image of the sheet of the other. -/
theorem compl_endpoint_eq_range (i : Bool) :
    ({origin (!i)}ᶜ : Set Telophase) = range (chart i) := by
  rw [range_chart]
  ext q
  simp only [mem_compl_iff, mem_singleton_iff]
  constructor
  · rintro hq j rfl
    cases i <;> cases j <;> simp_all
  · rintro h rfl
    cases i <;> simp at h

/-- Removing either endpoint of the telophase space leaves a copy of the unit interval. -/
theorem nonempty_homeomorph_compl_endpoint :
    Nonempty (({origin true}ᶜ : Set Telophase) ≃ₜ unitInterval) ∧
      Nonempty (({origin false}ᶜ : Set Telophase) ≃ₜ unitInterval) :=
  ⟨⟨(Homeomorph.setCongr (compl_endpoint_eq_range false)).trans
      (isOpenEmbedding_chart false).isEmbedding.toHomeomorph.symm⟩,
    ⟨(Homeomorph.setCongr (compl_endpoint_eq_range true)).trans
      (isOpenEmbedding_chart true).isEmbedding.toHomeomorph.symm⟩⟩

/-- The two copies of the unit interval in the telophase space are compact, and their intersection
is not. -/
theorem isCompact_compl_endpoint_and_not_isCompact_inter :
    IsCompact ({origin true}ᶜ : Set Telophase) ∧ IsCompact ({origin false}ᶜ : Set Telophase) ∧
      ¬IsCompact ({origin true}ᶜ ∩ {origin false}ᶜ : Set Telophase) := by
  refine ⟨?_, ?_, fun hc ↦ ?_⟩
  · rw [show (true : Bool) = !false from rfl, compl_endpoint_eq_range, ← image_univ]
    exact isCompact_univ.image (continuous_chart false)
  · rw [show (false : Bool) = !true from rfl, compl_endpoint_eq_range, ← image_univ]
    exact isCompact_univ.image (continuous_chart true)
  · have hs : ({origin true}ᶜ ∩ {origin false}ᶜ : Set Telophase) =
        chart false '' {x | x ≠ 1} := by
      ext q
      obtain ⟨x, i, rfl⟩ := exists_mk q
      simp only [mem_inter_iff, mem_compl_iff, mem_singleton_iff, mem_image, chart_apply, origin,
        mk_eq_mk_iff]
      rcases eq_or_ne x 1 with rfl | hx <;> cases i <;> simp_all
    rw [hs, ← (isOpenEmbedding_chart false).isInducing.isCompact_iff] at hc
    have h1 : (1 : unitInterval) ∈ closure {x | x ≠ 1} :=
      mem_closure_iff_nhdsWithin_neBot.2 (by simpa [compl_def] using
        (inferInstance : (𝓝[≠] (1 : unitInterval)).NeBot))
    rw [hc.isClosed.closure_eq] at h1
    exact h1 rfl

end Telophase

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.UltrafilterAttachment
section _Consolidated_010

/-!
# Attaching a free ultrafilter to a distinguished subset

The natural numbers carry a free ultrafilter. Each open set meeting the natural
numbers or the distinguished subset of the base has large trace on the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- Adjoin a copy of the naturals to a space, attaching it along a distinguished subset. -/
@[nolint unusedArguments]
def UltrafilterCap {D : Type*} (_K : Set D) := ℕ ⊕ D

namespace UltrafilterCap

variable {D : Type*} {K : Set D}

/-- The points carrying the free ultrafilter topology. -/
def natPt (n : ℕ) : UltrafilterCap K := Sum.inl n

/-- The closed copy of the base. -/
def basePt (d : D) : UltrafilterCap K := Sum.inr d

/-- The points at which open neighbourhoods must have large natural-number trace. -/
def attached : UltrafilterCap K → Prop := Sum.elim (fun _ ↦ True) (· ∈ K)

/-- The cap topology. -/
instance [TopologicalSpace D] : TopologicalSpace (UltrafilterCap K) where
  IsOpen U := IsOpen (basePt ⁻¹' U) ∧
    ∀ x ∈ U, attached x → natPt ⁻¹' U ∈ hyperfilter ℕ
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦ univ_mem⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1,
    fun x hx ha ↦ inter_mem (hU.2 x hx.1 ha) (hV.2 x hx.2 ha)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion (fun U hU ↦ (hS U hU).1)
    · rintro x ⟨U, hU, hx⟩ ha
      exact mem_of_superset ((hS U hU).2 x hx ha) (preimage_mono (subset_sUnion_of_mem hU))

private theorem base_inj : Function.Injective (basePt (K := K)) := Sum.inr_injective

private theorem nat_inj : Function.Injective (natPt (K := K)) := Sum.inl_injective

@[simp] private theorem nat_pre_base_image (s : Set D) :
    natPt ⁻¹' (basePt (K := K) '' s) = ∅ := by
  apply eq_empty_iff_forall_notMem.mpr
  rintro n ⟨d, _, he⟩
  exact Sum.inr_ne_inl he

@[simp] private theorem base_pre_nat_image (s : Set ℕ) :
    basePt ⁻¹' (natPt (K := K) '' s) = ∅ := by
  apply eq_empty_iff_forall_notMem.mpr
  rintro d ⟨n, _, he⟩
  exact Sum.inl_ne_inr he

variable [TopologicalSpace D]

/-- The two tests for openness in the cap topology. -/
theorem isOpen_iff {U : Set (UltrafilterCap K)} : IsOpen U ↔
    IsOpen (basePt ⁻¹' U) ∧ ∀ x ∈ U, attached x → natPt ⁻¹' U ∈ hyperfilter ℕ := Iff.rfl

/-- A large natural-number trace and an open base trace suffice for openness. -/
theorem isOpen_of_large {U : Set (UltrafilterCap K)} (hb : IsOpen (basePt ⁻¹' U))
    (hn : natPt ⁻¹' U ∈ hyperfilter ℕ) : IsOpen U :=
  ⟨hb, fun _ _ _ ↦ hn⟩

instance : Nonempty (UltrafilterCap K) := ⟨natPt 0⟩

instance : Nontrivial (UltrafilterCap K) :=
  ⟨natPt 0, natPt 1, fun e ↦ Nat.zero_ne_one (nat_inj e)⟩

/-- The cap is T₁ when its base is. -/
instance [T1Space D] : T1Space (UltrafilterCap K) where
  t1 x := by
    apply isOpen_compl_iff.mp
    apply isOpen_of_large
    · exact ((finite_singleton x).preimage base_inj.injOn).isClosed.isOpen_compl
    · exact hyperfilter_le_cofinite ((finite_singleton x).preimage nat_inj.injOn).compl_mem_cofinite

/-- The base embeds as a closed subspace. -/
theorem isClosedEmbedding_basePt : IsClosedEmbedding (basePt (K := K)) := by
  apply IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
  refine ⟨continuous_def.mpr (fun U hU ↦ (isOpen_iff.mp hU).1), Sum.inr_injective, ?_⟩
  intro C hC
  apply isOpen_compl_iff.mp
  apply isOpen_of_large
  · rw [preimage_compl, preimage_image_eq _ base_inj]
    exact hC.isOpen_compl
  · rw [preimage_compl, nat_pre_base_image, compl_empty]
    exact univ_mem

/-- A large subset of the natural-number part is hyperconnected. -/
theorem isPreirreducible_nat_image {a : Set ℕ} (ha : a ∈ hyperfilter ℕ) :
    IsPreirreducible (natPt (K := K) '' a) := by
  rintro U V hU hV ⟨_, ⟨i, _, rfl⟩, hi⟩ ⟨_, ⟨j, _, rfl⟩, hj⟩
  obtain ⟨n, hn, hnU, hnV⟩ := Ultrafilter.nonempty_of_mem
    (inter_mem ha (inter_mem ((isOpen_iff.mp hU).2 _ hi trivial)
      ((isOpen_iff.mp hV).2 _ hj trivial)))
  exact ⟨_, mem_image_of_mem _ hn, hnU, hnV⟩

/-- Every puncture contains a nondegenerate preconnected subset of the natural-number part. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint (UltrafilterCap K) := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  let s : Set ℕ := natPt ⁻¹' ({p}ᶜ : Set (UltrafilterCap K))
  have hfin : (natPt ⁻¹' ({p} : Set (UltrafilterCap K))).Finite :=
    (finite_singleton p).preimage Sum.inl_injective.injOn
  have hs : s ∈ hyperfilter ℕ := hyperfilter_le_cofinite hfin.compl_mem_cofinite
  have hsub := hp (natPt '' s) (image_preimage_subset _ _)
    (isPreirreducible_nat_image hs).isPreconnected
  have hi : s.Infinite := hfin.infinite_compl
  obtain ⟨i, hi, j, hj, hne⟩ := hi.nontrivial
  exact hne (Sum.inl.inj (hsub (mem_image_of_mem _ hi) (mem_image_of_mem _ hj)))

/-- A connected set with small natural-number trace has at most one point. -/
theorem subsingleton_of_small [T1Space D] [TotallyDisconnectedSpace D]
    {s : Set (UltrafilterCap K)} (hs : IsPreconnected s) (hsmall : natPt ⁻¹' s ∉ hyperfilter ℕ) :
    s.Subsingleton := by
  classical
  by_cases h : ∃ n, natPt n ∈ s
  · obtain ⟨n, hn⟩ := h
    let a := insert n (natPt ⁻¹' s)ᶜ
    let u : Set (UltrafilterCap K) := natPt '' a
    have hu : IsOpen u := by
      apply isOpen_of_large
      · simp [u]
      · change natPt ⁻¹' (natPt '' a) ∈ _
        rw [preimage_image_eq _ nat_inj]
        exact mem_of_superset (Ultrafilter.compl_mem_iff_notMem.mpr hsmall) (subset_insert _ _)
    apply (subsingleton_singleton (a := natPt n)).anti
    intro x hx
    by_contra hxn
    have hcov : s ⊆ u ∪ ({natPt n}ᶜ : Set (UltrafilterCap K)) := by
      intro y _
      by_cases he : y = natPt n
      · exact Or.inl (he ▸ mem_image_of_mem _ (mem_insert n _))
      · exact Or.inr he
    obtain ⟨_, hz, ⟨m, hm, rfl⟩, hmn⟩ :=
      hs _ _ hu isOpen_compl_singleton hcov ⟨_, hn, mem_image_of_mem _ (mem_insert n _)⟩
        ⟨x, hx, hxn⟩
    exact hm.elim (fun e ↦ hmn (congrArg natPt e)) (fun e ↦ e hz)
  · have hsub : s ⊆ range basePt := by
      rintro (n | d) hx
      · exact (h ⟨n, hx⟩).elim
      · exact mem_range_self d
    have he := image_preimage_eq_of_subset hsub
    rw [← he] at hs ⊢
    exact ((isClosedEmbedding_basePt.isInducing.isPreconnected_image.mp hs).subsingleton).image _

/-- Preconnected caps over totally disconnected T₁ bases are biconnected. -/
theorem biconnectedSpace [T1Space D] [TotallyDisconnectedSpace D]
    (hc : PreconnectedSpace (UltrafilterCap K)) : BiconnectedSpace (UltrafilterCap K) where
  toPreconnectedSpace := hc
  partition_subsingleton s t hs ht hd _ := by
    by_cases h : natPt ⁻¹' s ∈ hyperfilter ℕ
    · right
      apply subsingleton_of_small ht
      intro ht'
      obtain ⟨n, hn, hn'⟩ := Ultrafilter.nonempty_of_mem (inter_mem h ht')
      exact disjoint_left.mp hd hn hn'
    · exact Or.inl (subsingleton_of_small hs h)

end UltrafilterCap

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.UltrafilterIncidence
section _Consolidated_011

/-!
# A hyperconnected incidence space with finite compact sets

Choose a free ultrafilter on the label set S. Give each block aS the
translated ultrafilter. Adjoin a set I of optional extra points to every
block. A nonempty open set must belong to the ultrafilter of each block
it meets, and to all but finitely many block ultrafilters.

A set avoided by every ultrafilter is closed and discrete. Every infinite
set contains an infinite such subset. Indeed, if a block ultrafilter sees
the set, split its intersection with the block into two infinite parts.
One part is avoided by this ultrafilter and both parts are avoided by all
the others, since translates of S are almost disjoint.

Each enlarged block is closed and irreducible. Conversely any infinite
closed irreducible set contains a block, since otherwise the set would be
avoided by every ultrafilter. Hence every homeomorphism permutes the blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Spaces.Incidence.Model

variable (M : Model) (I : Type)

/-- Points of the ultrafilter incidence space. -/
def W := M.Y ⊕ I

/-- The original group points. -/
def coreW (x : M.Y) : M.W I := (Sum.inl x : M.Y ⊕ I)

/-- The points common to all enlarged blocks. -/
def extraW (i : I) : M.W I := (Sum.inr i : M.Y ⊕ I)

/-- A block enlarged by the common points. -/
def blockW (a : M.G) := M.coreW I '' M.B a ∪ range (M.extraW I)

/-- The group points are distinct. -/
theorem coreW_inj : Function.Injective (M.coreW I) := fun _ _ h ↦ Sum.inl.inj h

/-- The extra points are distinct. -/
theorem extraW_inj : Function.Injective (M.extraW I) := fun _ _ h ↦ Sum.inr.inj h

/-- Group points and extra points are distinct. -/
theorem coreW_ne_extraW (x : M.Y) (i : I) : M.coreW I x ≠ M.extraW I i := by
  intro h
  change (Sum.inl x : M.Y ⊕ I) = Sum.inr i at h
  cases h

/-- Every point is a group point or an extra point. -/
theorem casesW (z : M.W I) : (∃ y, z = M.coreW I y) ∨ (∃ i, z = M.extraW I i) := by
  change M.Y ⊕ I at z
  cases z with
  | inl y => exact Or.inl ⟨y, rfl⟩
  | inr i => exact Or.inr ⟨i, rfl⟩

/-- On group points the old block membership test applies. -/
@[simp] theorem coreW_mem (x : M.Y) (a : M.G) :
    M.coreW I x ∈ M.blockW I a ↔ x ∈ M.B a := by
  refine ⟨?_, fun h ↦ Or.inl (mem_image_of_mem _ h)⟩
  rintro (⟨y, hy, he⟩ | ⟨i, hi⟩)
  · exact M.coreW_inj I he ▸ hy
  exact (M.coreW_ne_extraW I x i hi.symm).elim

/-- All extra points belong to every block. -/
theorem extraW_mem (i : I) (a : M.G) : M.extraW I i ∈ M.blockW I a :=
  Or.inr (mem_range_self i)

instance : Infinite (M.W I) :=
  have : Infinite M.Y := inferInstanceAs (Infinite M.X)
  Infinite.of_injective _ (M.coreW_inj I)

/-- A free ultrafilter on the labels. -/
def freeW : Ultrafilter M.S :=
  have : Infinite M.S := M.labels.infinite.to_subtype
  Ultrafilter.of cofinite

/-- Trace a set on the translate of S by a. -/
def traceW (a : M.G) (U : Set (M.W I)) : Set M.S :=
  {s | M.coreW I (M.pt (a * s.val)) ∈ U}

instance : TopologicalSpace (M.W I) where
  IsOpen U := (U.Nonempty → ∀ᶠ a in cofinite, M.traceW I a U ∈ M.freeW) ∧
    ∀ a, ∀ x ∈ U, x ∈ M.blockW I a → M.traceW I a U ∈ M.freeW
  isOpen_univ := ⟨fun _ ↦ Eventually.of_forall fun _ ↦ univ_mem, fun _ _ _ _ ↦ univ_mem⟩
  isOpen_inter U V hu hv := by
    constructor
    · rintro ⟨x, hx, hy⟩
      filter_upwards [hu.1 ⟨x, hx⟩, hv.1 ⟨x, hy⟩] with a ha hb
      exact inter_mem ha hb
    rintro a x ⟨hx, hy⟩ hm
    exact inter_mem (hu.2 a x hx hm) (hv.2 a x hy hm)
  isOpen_sUnion S hs := by
    constructor
    · rintro ⟨x, U, hu, hx⟩
      filter_upwards [(hs U hu).1 ⟨x, hx⟩] with a ha
      exact mem_of_superset ha fun _ hy ↦ subset_sUnion_of_mem hu hy
    rintro a x ⟨U, hu, hx⟩ hm
    exact mem_of_superset ((hs U hu).2 a x hx hm) fun _ hy ↦ subset_sUnion_of_mem hu hy

private theorem openW {U : Set (M.W I)} : IsOpen U ↔
    (U.Nonempty → ∀ᶠ a in cofinite, M.traceW I a U ∈ M.freeW) ∧
    ∀ a, ∀ x ∈ U, x ∈ M.blockW I a → M.traceW I a U ∈ M.freeW := Iff.rfl

private theorem sparse {A : Set (M.W I)} (h : ∀ a, M.traceW I a Aᶜ ∈ M.freeW) :
    IsClosed A ∧ IsDiscrete A := by
  have ho {U : Set (M.W I)} (hu : U ⊆ A) : IsOpen Uᶜ := by
    have hal (a : M.G) : M.traceW I a Uᶜ ∈ M.freeW :=
      mem_of_superset (h a) fun _ hs ↦ compl_subset_compl.mpr hu hs
    exact (M.openW I).mpr ⟨fun _ ↦ Eventually.of_forall hal, fun a _ _ _ ↦ hal a⟩
  refine ⟨isOpen_compl_iff.mp (ho Subset.rfl), isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_⟩
  intro x hx
  refine ⟨(A \ {x})ᶜ, ho sdiff_subset, ?_⟩
  ext y
  exact ⟨fun hy ↦ by_contra fun hn ↦ hy.1 ⟨hy.2, hn⟩, by
    rintro rfl
    exact ⟨fun h ↦ h.2 rfl, hx⟩⟩

private theorem avoid_finite {A : Set (M.W I)} (a : M.G)
    (h : (M.traceW I a A).Finite) : M.traceW I a Aᶜ ∈ M.freeW := by
  have : Infinite M.S := M.labels.infinite.to_subtype
  exact Ultrafilter.of_le cofinite (show (M.traceW I a A)ᶜ ∈ cofinite by simpa)

private theorem coord_inj (a : M.G) :
    Function.Injective fun s : M.S ↦ M.coreW I (M.pt (a * s.val)) := by
  intro x y h
  exact Subtype.ext (mul_left_cancel (congrArg (fun z ↦ (M.old z).val) (M.coreW_inj I h)))

instance : T1Space (M.W I) where
  t1 z := (M.sparse I (A := {z}) fun a ↦ M.avoid_finite I a
    ((finite_singleton z).preimage (M.coord_inj I a).injOn)).1

private theorem memW (a : M.G) (s : M.S) :
    M.coreW I (M.pt (a * s.val)) ∈ M.blockW I a := by
  rw [M.coreW_mem]
  change a⁻¹ * (a * s.val) ∈ M.S
  simp

private theorem outsideW {a b : M.G} (hne : a ≠ b) :
    M.traceW I a (M.blockW I b)ᶜ ∈ M.freeW := by
  apply M.avoid_finite
  have hf : (M.B a ∩ M.B b).Finite := block_inter M.labels M.fc hne
  have hinj : Function.Injective fun s : M.S ↦ M.pt (a * s.val) :=
    fun _ _ h ↦ M.coord_inj I a (congrArg (M.coreW I) h)
  exact (hf.preimage hinj.injOn).subset fun s hs ↦
    ⟨(M.coreW_mem I _ a).mp (M.memW I a s), (M.coreW_mem I _ b).mp hs⟩

private theorem meetW {U V : Set (M.W I)} (a : M.G)
    (hu : M.traceW I a U ∈ M.freeW) (hv : M.traceW I a V ∈ M.freeW) :
    (M.blockW I a ∩ (U ∩ V)).Nonempty := by
  obtain ⟨s, hs⟩ := Filter.nonempty_of_mem (f := (M.freeW : Filter M.S)) (inter_mem hu hv)
  exact ⟨_, M.memW I a s, hs⟩

/-- Two nonempty open sets share a large trace on some block. -/
theorem hyperconnectedW : PreirreducibleSpace (M.W I) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
    obtain ⟨a, ha, hb⟩ := ((((M.openW I).mp hu).1 ⟨x, hx⟩).and
      (((M.openW I).mp hv).1 ⟨y, hy⟩)).exists
    obtain ⟨z, _, hz⟩ := M.meetW I a ha hb
    exact ⟨z, trivial, hz⟩

/-- The original group points form an open set. -/
theorem coreW_open : IsOpen (range (M.coreW I)) := by
  have ht (a : M.G) : M.traceW I a (range (M.coreW I)) ∈ M.freeW :=
    mem_of_superset univ_mem fun _ _ ↦ mem_range_self _
  exact (M.openW I).mpr ⟨fun _ ↦ Eventually.of_forall ht, fun a _ _ _ ↦ ht a⟩

/-- Any nonempty set of all extra points fails to be open. -/
theorem not_open_extraW [Nonempty I] : ¬ IsOpen (range (M.extraW I)) := by
  intro ho
  obtain ⟨i⟩ := ‹Nonempty I›
  have h := ((M.openW I).mp ho).2 1 _ (mem_range_self i) (M.extraW_mem I i 1)
  obtain ⟨s, j, h'⟩ := Filter.nonempty_of_mem (f := (M.freeW : Filter M.S)) h
  exact M.coreW_ne_extraW I _ _ h'.symm

/-- Hyperconnected spaces are connected when nonempty. -/
theorem preconnectedW : PreconnectedSpace (M.W I) :=
  have := M.hyperconnectedW I
  inferInstance

/-- Distinct points cannot be separated. -/
theorem notT2W : ¬ T2Space (M.W I) := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (M.W I)
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hxy
  obtain ⟨z, _, hz, hw⟩ := (M.hyperconnectedW I).isPreirreducible_univ
    U V hu hv ⟨x, trivial, hx⟩ ⟨y, trivial, hy⟩
  exact disjoint_left.mp hd hz hw

private theorem split {K : Set (M.W I)} (hi : K.Infinite) :
    ∃ A ⊆ K, A.Infinite ∧ ∀ a, M.traceW I a Aᶜ ∈ M.freeW := by
  by_cases h : ∀ a, M.traceW I a Kᶜ ∈ M.freeW
  · exact ⟨K, Subset.rfl, hi, h⟩
  obtain ⟨a, ha⟩ := not_forall.mp h
  have hinf : (M.traceW I a K).Infinite := fun hf ↦ ha (M.avoid_finite I a hf)
  let v := hinf.natEmbedding _
  let f (n : ℕ) := M.coreW I (M.pt (a * (v n).val.val))
  have hf : Function.Injective f := fun _ _ h ↦ v.injective
    (Subtype.ext (M.coord_inj I a h))
  have hm (n : ℕ) : f n ∈ K := (v n).property
  have hex : ∃ g : ℕ → ℕ, Function.Injective g ∧
      M.traceW I a (range (f ∘ g))ᶜ ∈ M.freeW := by
    let A := range (fun n ↦ f (2 * n))
    rcases M.freeW.mem_or_compl_mem (M.traceW I a A) with ht | ht
    · refine ⟨fun n ↦ 2 * n + 1, by intro i j h; dsimp at h; omega, mem_of_superset ht ?_⟩
      rintro s ⟨n, hn⟩ ⟨m, hm⟩
      have : 2 * m + 1 = 2 * n := hf (hm.trans hn.symm)
      omega
    exact ⟨fun n ↦ 2 * n, by intro i j h; dsimp at h; omega, ht⟩
  obtain ⟨g, hg, ht⟩ := hex
  refine ⟨range (f ∘ g), range_subset_iff.mpr fun _ ↦ hm _,
    infinite_range_of_injective (hf.comp hg), ?_⟩
  intro b
  by_cases hab : b = a
  · rwa [hab]
  refine mem_of_superset (M.outsideW I hab) ?_
  rintro s hs ⟨n, hn⟩
  exact hs (hn ▸ M.memW I a (v (g n)).val)

/-- Every infinite subset contains an infinite closed discrete set. -/
theorem compactW {K : Set (M.W I)} (hk : IsCompact K) : K.Finite := by
  by_contra hi
  obtain ⟨A, ha, hinf, ht⟩ := M.split I hi
  obtain ⟨hc, hd⟩ := M.sparse I ht
  exact hinf ((show IsCompact A from (inter_eq_self_of_subset_right ha) ▸
    hk.inter_right hc).finite hd)

/-- The space is infinite and has only finite compact subsets. -/
theorem noncompactW : ¬ CompactSpace (M.W I) :=
  fun _ ↦ infinite_univ (M.compactW I isCompact_univ)

private theorem blockW_closed (a : M.G) : IsClosed (M.blockW I a) := by
  rw [← isOpen_compl_iff, M.openW]
  refine ⟨fun _ ↦ (eventually_cofinite_ne a).mono fun _ h ↦ M.outsideW I h, ?_⟩
  intro b x hx hb
  exact M.outsideW I (by rintro rfl; exact hx hb)

private theorem blockW_inf (a : M.G) : (M.blockW I a).Infinite :=
  Set.Infinite.mono subset_union_left
    ((show (M.B a).Infinite from block_inf M.labels a).image (M.coreW_inj I).injOn)

private theorem blockW_irred (a : M.G) : IsPreirreducible (M.blockW I a) := by
  rintro U V hu hv ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
  exact M.meetW I a (((M.openW I).mp hu).2 a x hxu hx) (((M.openW I).mp hv).2 a y hyv hy)

private theorem blockW_antichain {a b : M.G} (h : M.blockW I a ⊆ M.blockW I b) : a = b := by
  by_contra hn
  obtain ⟨s, hs⟩ := Filter.nonempty_of_mem (f := (M.freeW : Filter M.S)) (M.outsideW I hn)
  exact hs (h (M.memW I a s))

private theorem contains_blockW {A : Set (M.W I)} (hi : A.Infinite)
    (hc : IsClosed A) (hr : IsPreirreducible A) : ∃ a, M.blockW I a ⊆ A := by
  by_contra! h
  have ht (a : M.G) : M.traceW I a Aᶜ ∈ M.freeW := by
    obtain ⟨x, hx, hx'⟩ := not_subset.mp (h a)
    exact ((M.openW I).mp hc.isOpen_compl).2 a x hx' hx
  obtain ⟨x, hx, y, hy, hn⟩ := hi.nontrivial
  have hd := (M.sparse I ht).2
  obtain ⟨U, hu, hU⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
  obtain ⟨V, hv, hV⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd y hy
  have hxu : x ∈ U ∩ A := hU.symm ▸ mem_singleton x
  have hyv : y ∈ V ∩ A := hV.symm ▸ mem_singleton y
  obtain ⟨z, hz, hzu, hzv⟩ := hr U V hu hv ⟨x, hx, hxu.1⟩ ⟨y, hy, hyv.1⟩
  have he : z ∈ U ∩ A := ⟨hzu, hz⟩
  have he' : z ∈ V ∩ A := ⟨hzv, hz⟩
  rw [hU] at he
  rw [hV] at he'
  exact hn ((show z = x from he).symm.trans he')

/-- Homeomorphisms permute the enlarged blocks. -/
theorem map_blockW (e : M.W I ≃ₜ M.W I) (a : M.G) :
    ∃ b, e '' M.blockW I a = M.blockW I b := by
  have step (f : M.W I ≃ₜ M.W I) (g : M.G) : ∃ b, M.blockW I b ⊆ f '' M.blockW I g :=
    M.contains_blockW I ((M.blockW_inf I g).image f.injective.injOn)
      (f.isClosedMap _ (M.blockW_closed I g))
      ((M.blockW_irred I g).image _ f.continuous.continuousOn)
  obtain ⟨b, hb⟩ := step e a
  obtain ⟨c, hc⟩ := step e.symm b
  rw [e.image_symm] at hc
  have he := M.blockW_antichain I (a := c) (b := a) (by
    intro z hz
    obtain ⟨w, hw, hwz⟩ := hb (hc hz)
    exact e.injective hwz ▸ hw)
  subst c
  exact ⟨b, Subset.antisymm (image_subset_iff.mpr hc) hb⟩

/-- A translation carries each labelled ultrafilter to the translated block. -/
theorem contW (f : M.Y ≃ₜ M.Y) (σ : Equiv.Perm I) :
    Continuous (X := M.W I) (Y := M.W I) (Equiv.sumCongr f.toEquiv σ) := by
  let F : M.W I → M.W I := Equiv.sumCongr f.toEquiv σ
  obtain ⟨g, hg⟩ := M.shiftY f
  have trace (a : M.G) (U : Set (M.W I)) :
      M.traceW I a (F ⁻¹' U) = M.traceW I (g * a) U := by
    ext s
    change M.coreW I (f (M.pt (a * s.val))) ∈ U ↔ M.coreW I (M.pt (g * a * s.val)) ∈ U
    rw [hg]
    change M.coreW I (M.pt (g * (a * s.val))) ∈ U ↔ _
    rw [mul_assoc]
  have maps (a : M.G) : MapsTo F (M.blockW I a) (M.blockW I (g * a)) := by
    intro x hx
    rcases M.casesW I x with ⟨y, rfl⟩ | ⟨i, rfl⟩
    · change M.coreW I (f y) ∈ M.blockW I (g * a)
      rw [M.coreW_mem, hg]
      change (g * a)⁻¹ * (g * (M.old y).val) ∈ M.S
      simpa [mul_assoc] using (show a⁻¹ * (M.old y).val ∈ M.S from (M.coreW_mem I _ _).mp hx)
    exact M.extraW_mem I (σ i) _
  apply continuous_def.mpr
  intro U hu
  change IsOpen (F ⁻¹' U)
  rw [M.openW] at hu ⊢
  constructor
  · rintro ⟨x, hx⟩
    have hinj : Function.Injective fun a ↦ g * a := fun _ _ h ↦ mul_left_cancel h
    filter_upwards [hinj.tendsto_cofinite.eventually (hu.1 ⟨F x, hx⟩)] with a ha
    rwa [trace]
  intro a x hx ha
  rw [trace]
  exact hu.2 _ (F x) hx (maps a ha)

/-- A group translation and any permutation of the extra points act together. -/
def liftW (f : M.Y ≃ₜ M.Y) (σ : Equiv.Perm I) : M.W I ≃ₜ M.W I where
  toEquiv := Equiv.sumCongr f.toEquiv σ
  continuous_toFun := M.contW I f σ
  continuous_invFun := M.contW I f.symm σ.symm

/-- The action on group points is the given translation. -/
@[simp] theorem liftW_core (f : M.Y ≃ₜ M.Y) (σ : Equiv.Perm I) (y : M.Y) :
    M.liftW I f σ (M.coreW I y) = M.coreW I (f y) := rfl

/-- The action on extra points is the given permutation. -/
@[simp] theorem liftW_extra (f : M.Y ≃ₜ M.Y) (σ : Equiv.Perm I) (i : I) :
    M.liftW I f σ (M.extraW I i) = M.extraW I (σ i) := rfl

end TopologyByExample.Spaces.Incidence.Model

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.UltrafilterSpace
section _Consolidated_012

/-!
# Ultrafilter topology on an infinite set

Given a non-principal (free) ultrafilter `𝒰` on a type `α`, the *ultrafilter topology*
`UltrafilterSpace α 𝒰` has underlying set `α` and declares a set `U ⊆ α` to be open iff
`U = ∅` or `U ∈ 𝒰`.

## Main statements

* `TopologyByExample.UltrafilterSpace.t1Space`: `UltrafilterSpace α 𝒰` is `T₁` whenever `𝒰` is
  non-principal.
* `TopologyByExample.UltrafilterSpace.biconnectedSpace`: `UltrafilterSpace α 𝒰` is biconnected.
* `TopologyByExample.UltrafilterSpace.not_soberSpace`: if `α` is infinite and `𝒰` is non-principal,
  `UltrafilterSpace α 𝒰` is not sober (`Set.univ` is irreducible and closed, yet has no generic
  point).
* `TopologyByExample.UltrafilterSpace.not_weightAtMostContinuum`: if `¬(#α ≤ 2 ^ 𝔠)` and `𝒰` is
  non-principal, `UltrafilterSpace α 𝒰` does not have weight at most `𝔠`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

/-- The type wrapper for `α` equipped with the ultrafilter topology determined by `𝒰`. -/
structure UltrafilterSpace (α : Type*) (𝒰 : Ultrafilter α) : Type _ where
  /-- The underlying point of `α`. -/
  val : α

namespace UltrafilterSpace

variable {α : Type*} {𝒰 : Ultrafilter α}

/-- The bijection between `UltrafilterSpace α 𝒰` and `α`. -/
def equiv : UltrafilterSpace α 𝒰 ≃ α where
  toFun := val
  invFun := mk
  left_inv _ := rfl
  right_inv _ := rfl

instance instTopologicalSpace : TopologicalSpace (UltrafilterSpace α 𝒰) where
  IsOpen U := U = ∅ ∨ val '' U ∈ 𝒰
  isOpen_univ := Or.inr (by
    have : val '' (Set.univ : Set (UltrafilterSpace α 𝒰)) = Set.univ := by
      ext x; exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨⟨x⟩, trivial, rfl⟩⟩
    rw [this]
    exact Filter.univ_mem)
  isOpen_inter U V hU hV := by
    rcases hU with rfl | hU
    · exact Or.inl (empty_inter V)
    · rcases hV with rfl | hV
      · exact Or.inl (inter_empty U)
      · right
        have heq : val '' (U ∩ V) = (val '' U) ∩ (val '' V) :=
          Set.image_inter equiv.injective
        rw [heq]
        exact Filter.inter_mem hU hV
  isOpen_sUnion S hS := by
    by_cases hempty : ⋃₀ S = ∅
    · exact Or.inl hempty
    · right
      obtain ⟨x, hx⟩ := Set.ne_empty_iff_nonempty.mp hempty
      obtain ⟨U, hUS, hxU⟩ := mem_sUnion.mp hx
      have hUmem : val '' U ∈ 𝒰 := (hS U hUS).resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨x, hxU⟩)
      exact Filter.mem_of_superset hUmem (Set.image_mono (subset_sUnion_of_mem hUS))

theorem isOpen_iff {U : Set (UltrafilterSpace α 𝒰)} :
    IsOpen U ↔ U = ∅ ∨ val '' U ∈ 𝒰 := Iff.rfl

/-- If `𝒰` is non-principal (contains the cofinite filter), then `UltrafilterSpace α 𝒰` is `T₁`. -/
theorem t1Space (hfree : (𝒰 : Filter α) ≤ Filter.cofinite) :
    T1Space (UltrafilterSpace α 𝒰) := by
  rw [t1Space_iff_exists_open]
  intro x y hxy
  refine ⟨{y}ᶜ, ?_, hxy, fun h ↦ h rfl⟩
  rw [isOpen_iff]
  right
  have heq : val '' ({y}ᶜ : Set (UltrafilterSpace α 𝒰)) = {y.val}ᶜ := by
    ext a
    constructor
    · rintro ⟨⟨b⟩, hne, rfl⟩ heq
      apply hne
      cases y; cases heq; rfl
    · intro hne
      exact ⟨⟨a⟩, fun h ↦ hne (congrArg val h), rfl⟩
  rw [heq]
  exact hfree (Filter.mem_cofinite.mpr (by simp))

/-- `UltrafilterSpace α 𝒰` is hyperconnected, hence preconnected. -/
theorem preconnectedSpace : PreconnectedSpace (UltrafilterSpace α 𝒰) := by
  refine ⟨fun U V hUo hVo hcov ⟨x, _, hxU⟩ ⟨y, _, hyV⟩ ↦ ?_⟩
  have hUmem : val '' U ∈ 𝒰 := hUo.resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨x, hxU⟩)
  have hVmem : val '' V ∈ 𝒰 := hVo.resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨y, hyV⟩)
  obtain ⟨a, haU, haV⟩ := Ultrafilter.nonempty_of_mem (Filter.inter_mem hUmem hVmem)
  obtain ⟨u, huU, rfl⟩ := haU
  obtain ⟨v, hvV, huv⟩ := haV
  have hEq : u = v := by cases u; cases v; cases huv; rfl
  exact ⟨u, trivial, huU, hEq ▸ hvV⟩

/-- `UltrafilterSpace α 𝒰` is biconnected: in any partition `s ∪ t = univ`, one part lies in `𝒰`,
making the complementary part discrete. -/
theorem biconnectedSpace : BiconnectedSpace (UltrafilterSpace α 𝒰) := by
  have := preconnectedSpace (α := α) (𝒰 := 𝒰)
  refine ⟨fun s t hs ht hdisj hunion ↦ ?_⟩
  have hpart : val '' s ∪ val '' t = Set.univ := by
    rw [← Set.image_union, hunion]
    ext a; exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨⟨a⟩, trivial, rfl⟩⟩
  have hmem_or : val '' s ∈ 𝒰 ∨ val '' t ∈ 𝒰 :=
    (Ultrafilter.union_mem_iff.mp (hpart ▸ Filter.univ_mem))
  have discrete_of_compl : ∀ (A B : Set (UltrafilterSpace α 𝒰)),
      IsPreconnected B → Disjoint A B → val '' A ∈ 𝒰 → B.Subsingleton := by
    intro A B hB hAB hA b₁ hb₁ b₂ hb₂
    by_contra hne
    let U : Set (UltrafilterSpace α 𝒰) := A ∪ {b₁}
    let V : Set (UltrafilterSpace α 𝒰) := A ∪ (B \ {b₁})
    have hUo : IsOpen U := Or.inr (Filter.mem_of_superset hA (Set.image_mono subset_union_left))
    have hVo : IsOpen V := Or.inr (Filter.mem_of_superset hA (Set.image_mono subset_union_left))
    have hcov : B ⊆ U ∪ V := fun b hb ↦ by
      by_cases h : b = b₁
      · exact Or.inl (Or.inr h)
      · exact Or.inr (Or.inr ⟨hb, h⟩)
    obtain ⟨z, hzB, hzU, hzV⟩ :=
      hB U V hUo hVo hcov ⟨b₁, hb₁, Or.inr rfl⟩ ⟨b₂, hb₂, Or.inr ⟨hb₂, fun h ↦ hne h.symm⟩⟩
    rcases hzU with hzA | rfl
    · exact Set.disjoint_left.mp hAB hzA hzB
    · rcases hzV with hzA | ⟨_, hne'⟩
      · exact Set.disjoint_left.mp hAB hzA hzB
      · exact hne' rfl
  rcases hmem_or with hsU | htU
  · exact Or.inr (discrete_of_compl s t ht hdisj hsU)
  · exact Or.inl (discrete_of_compl t s hs hdisj.symm htU)

/-- If `α` is infinite and `𝒰` is non-principal, then `UltrafilterSpace α 𝒰` is not sober:
`Set.univ` is irreducible and closed, yet every singleton is closed and proper. -/
theorem not_soberSpace [Infinite α] (hfree : (𝒰 : Filter α) ≤ Filter.cofinite) :
    ¬SoberSpace (UltrafilterSpace α 𝒰) := by
  intro hsob
  have : T1Space (UltrafilterSpace α 𝒰) := t1Space hfree
  have hirr : IsIrreducible (Set.univ : Set (UltrafilterSpace α 𝒰)) := by
    refine ⟨⟨⟨Classical.arbitrary α⟩, trivial⟩, fun U V hUo hVo ⟨x, _, hxU⟩ ⟨y, _, hyV⟩ ↦ ?_⟩
    have hUmem : val '' U ∈ 𝒰 := hUo.resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨x, hxU⟩)
    have hVmem : val '' V ∈ 𝒰 := hVo.resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨y, hyV⟩)
    obtain ⟨a, haU, haV⟩ := Ultrafilter.nonempty_of_mem (Filter.inter_mem hUmem hVmem)
    obtain ⟨u, huU, rfl⟩ := haU
    obtain ⟨v, hvV, huv⟩ := haV
    have hEq : u = v := by cases u; cases v; cases huv; rfl
    exact ⟨u, trivial, huU, hEq ▸ hvV⟩
  have hgen := hsob.toQuasiSober.sober hirr isClosed_univ
  obtain ⟨x, hx⟩ := hgen
  have hcl : closure ({x} : Set (UltrafilterSpace α 𝒰)) = Set.univ := by
    simpa [IsGenericPoint] using hx
  rw [isClosed_singleton.closure_eq] at hcl
  obtain ⟨a, ha⟩ := exists_ne x.val
  have hmem : (⟨a⟩ : UltrafilterSpace α 𝒰) ∈ ({x} : Set (UltrafilterSpace α 𝒰)) := by
    rw [hcl]; trivial
  exact ha (congrArg val hmem)

/-- Any `T₀` space of weight at most `𝔠` has cardinality at most `2 ^ 𝔠`. -/
theorem not_weightAtMostContinuum (hfree : (𝒰 : Filter α) ≤ Filter.cofinite)
    (hcard : ¬(#α ≤ 2 ^ Cardinal.continuum)) :
    ¬WeightAtMostContinuum (UltrafilterSpace α 𝒰) := by
  intro hw
  have : T1Space (UltrafilterSpace α 𝒰) := t1Space hfree
  obtain ⟨B, hBbas, hBcard⟩ := hw.out
  let f : UltrafilterSpace α 𝒰 → Set B := fun x ↦ {b : B | x ∈ (b : Set (UltrafilterSpace α 𝒰))}
  have hf_inj : Function.Injective f := by
    intro x y hxy
    by_contra hne
    have hopen : IsOpen ({y}ᶜ : Set (UltrafilterSpace α 𝒰)) := isClosed_singleton.isOpen_compl
    obtain ⟨U, hUB, hxU, hUsub⟩ :=
      hBbas.exists_subset_of_mem_open (show x ∈ ({y}ᶜ : Set (UltrafilterSpace α 𝒰)) from hne) hopen
    have hmem : (⟨U, hUB⟩ : B) ∈ f x := hxU
    rw [hxy] at hmem
    exact hUsub hmem rfl
  have h1 : #(UltrafilterSpace α 𝒰) ≤ #(Set B) := Cardinal.mk_le_of_injective hf_inj
  rw [Cardinal.mk_set] at h1
  have h2 : (2 : Cardinal) ^ #B ≤ 2 ^ Cardinal.continuum :=
    Cardinal.power_le_power_left (by norm_num) hBcard
  have h3 : #α = #(UltrafilterSpace α 𝒰) := (Cardinal.mk_congr equiv).symm
  exact hcard (h3 ▸ h1.trans h2)

/-- Existence of a non-principal ultrafilter on any infinite type. -/
theorem exists_free_ultrafilter (α : Type*) [Infinite α] :
    ∃ 𝒰 : Ultrafilter α, (𝒰 : Filter α) ≤ Filter.cofinite :=
  ⟨Ultrafilter.of Filter.cofinite, Ultrafilter.of_le Filter.cofinite⟩

end UltrafilterSpace

end TopologyByExample

end

end _Consolidated_012
