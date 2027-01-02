/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountableUnions
public import TopologyByExample.Forcing.Cardinals.Hessenberg
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Unions of families of small sets

If a set `X` of a transitive model is covered by sections of a definable relation, indexed by the
members of `I`, and if each of them injects into `μ`, then `X` injects into `I × μ`
(`hasInjectionIn_prod_of_cover`). So, for an infinite cardinal `μ` of the model, a union of at most
`μ` sets of size at most `μ` has size at most `μ`. The file states this for the sections of a
relation (`hasInjectionIn_of_cover`), for a set of sets and for the values of a function, and for
the cardinals `ω` and `ω₁`: in particular countable unions and finite products of countable sets are
countable.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver. The reduction to choice on the index set was written by
Codex (OpenAI’s AI model) under his direction.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Suppose that every member of `X` is related to a member of `I`, and that for every `i ∈ I` the
members of `X` related to `i` form a set which injects into `μ`. Then `X` injects into `I × μ`. -/
theorem hasInjectionIn_prod_of_cover {X I μ : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hX : X ∈ M) (hI : I ∈ M) (hμ : μ ∈ M) (hR : Definable2 M R) (h : ∀ x ∈ X, ∃ i ∈ I, R i x)
    (hs : ∀ i ∈ I, HasInjectionIn M (ZFSet.sep (R i) X) μ) :
    HasInjectionIn M X (ZFSet.prod I μ) := by
  have hF := powersetIn_mem (prod_mem hX hμ)
  exact ((wellOrderableIn hF).choiceOn hI hF).prod_of_cover
    (wellOrderableIn (prod_mem hI hμ)) hX hI hμ hR h hs

/-- A set which is covered by at most `μ` sets of size at most `μ` has size at most `μ`, for an
infinite cardinal `μ`. The sets are the sections of a definable relation. -/
theorem hasInjectionIn_of_cover {X I μ : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hμ : μ ∈ M) (hc : IsCardinalIn M μ) (hω : ZFSet.omega.{u} ⊆ μ) (hX : X ∈ M) (hI : I ∈ M)
    (hIμ : HasInjectionIn M I μ) (hR : Definable2 M R) (h : ∀ x ∈ X, ∃ i ∈ I, R i x)
    (hs : ∀ i ∈ I, HasInjectionIn M (ZFSet.sep (R i) X) μ) : HasInjectionIn M X μ :=
  hasInjectionIn_trans hX (prod_mem hI hμ) hμ (hasInjectionIn_prod_of_cover hX hI hμ hR h hs)
    (hasInjectionIn_prod_of_bounds hμ hc hω hI hμ hIμ (hasInjectionIn_refl hμ))

/-- If every member of a set `A` injects into `μ`, then the union of `A` injects into `A × μ`. -/
theorem hasInjectionIn_sUnion_prod {A μ : ZFSet.{u}} (hA : A ∈ M) (hμ : μ ∈ M)
    (h : ∀ x ∈ A, HasInjectionIn M x μ) :
    HasInjectionIn M (ZFSet.sUnion A) (ZFSet.prod A μ) := by
  have hF := powersetIn_mem (prod_mem (sUnion_mem hA) hμ)
  exact ((wellOrderableIn hF).choiceOn hA hF).sUnion_prod
    (wellOrderableIn (prod_mem hA hμ)) hA hμ h

/-- For an infinite cardinal `μ`, the union of at most `μ` sets of size at most `μ` has size at most
`μ`. -/
theorem hasInjectionIn_sUnion_of_card {A μ : ZFSet.{u}} (hA : A ∈ M) (hμ : μ ∈ M)
    (hc : IsCardinalIn M μ) (hω : ZFSet.omega.{u} ⊆ μ) (hAμ : HasInjectionIn M A μ)
    (h : ∀ x ∈ A, HasInjectionIn M x μ) : HasInjectionIn M (ZFSet.sUnion A) μ :=
  hasInjectionIn_trans (sUnion_mem hA) (prod_mem hA hμ) hμ (hasInjectionIn_sUnion_prod hA hμ h)
    (hasInjectionIn_prod_of_bounds hμ hc hω hA hμ hAμ (hasInjectionIn_refl hμ))

/-- If `a` injects into an infinite cardinal `μ ∈ M`, `F ∈ M` is a function on `a`, and every
`apply F x` (`x ∈ a`) injects into `μ`, then `⋃₀ (ran F)` injects into `μ` inside `M`. -/
theorem hasInjectionIn_sUnion_of_indexed_card {μ a F : ZFSet.{u}}
    (hμM : μ ∈ M) (hμCard : IsCardinalIn M μ) (hWμ : ZFSet.omega.{u} ⊆ μ)
    (haM : a ∈ M) (haμ : HasInjectionIn M a μ)
    (hFM : F ∈ M) (hFFn : IsFunction F) (hFdom : dom F = a)
    (hmem : ∀ x ∈ a, HasInjectionIn M (apply F x) μ) :
    HasInjectionIn M (ZFSet.sUnion (ran F)) μ := by
  subst hFdom
  refine hasInjectionIn_sUnion_of_card (ran_mem hFM) hμM hμCard hWμ
    (hasInjectionIn_trans (ran_mem hFM) haM hμM (hasInjectionIn_ran_dom hFM hFFn) haμ) fun y hy ↦ ?_
  obtain ⟨x, hx, rfl⟩ := (mem_ran_iff hFFn).mp hy
  exact hmem x hx

/-- Let `a` have size at most the infinite cardinal `μ`, and the domains of its members as well.
Then the domain of its union has size at most `μ`. -/
theorem hasInjectionIn_dom_sUnion {μ a : ZFSet.{u}}
    (hμM : μ ∈ M) (hμCard : IsCardinalIn M μ) (hWμ : ZFSet.omega.{u} ⊆ μ)
    (haM : a ∈ M) (haμ : HasInjectionIn M a μ)
    (hmem : ∀ x ∈ a, HasInjectionIn M (dom x) μ) :
    HasInjectionIn M (dom (ZFSet.sUnion a)) μ := by
  have hD := dom_mem (TransitiveModel.sUnion_mem haM)
  refine hasInjectionIn_of_cover hμM hμCard hWμ hD haM haμ (R := fun p x ↦ x ∈ dom p) (by zfdef)
    (fun x hx ↦ ?_) fun p hp ↦ ?_
  · obtain ⟨y, hy⟩ := mem_dom.mp hx
    obtain ⟨p, hp, hy⟩ := ZFSet.mem_sUnion.mp hy
    exact ⟨p, hp, mem_dom.mpr ⟨y, hy⟩⟩
  · have hpM := TransitiveModel.trans haM hp
    exact hasInjectionIn_trans (TransitiveModel.sep_mem_of_definable (by zfdef) hD) (dom_mem hpM)
      hμM (hasInjectionIn_of_subset (TransitiveModel.sep_mem_of_definable (by zfdef) hD)
        fun x hx ↦ (ZFSet.mem_sep.mp hx).2) (hmem p hp)

/-- If `a × ω` injects into `a` inside `M`, and `F ∈ M` is a function with `dom F = a` whose
values `apply F x` are all countable in `M`, then `⋃₀ (ran F)` injects into `a` inside `M`. -/
theorem hasInjectionIn_sUnion_of_indexed_countable {a F : ZFSet.{u}} (ha : a ∈ M)
    (hProd : HasInjectionIn M (ZFSet.prod a ZFSet.omega) a)
    (hFM : F ∈ M) (hFunc : IsFunction F) (hdom : dom F = a)
    (hcnt : ∀ x ∈ a, IsCountableIn M (apply F x)) :
    HasInjectionIn M (ZFSet.sUnion (ran F)) a := by
  subst hdom
  have hr := ran_mem hFM
  refine hasInjectionIn_trans (sUnion_mem hr) (prod_mem hr omega_mem) ha
    (hasInjectionIn_sUnion_prod hr omega_mem fun y hy ↦ ?_)
    (hasInjectionIn_trans (prod_mem hr omega_mem) (prod_mem ha omega_mem) ha
      (hasInjectionIn_prod_map hr omega_mem ha omega_mem (hasInjectionIn_ran_dom hFM hFunc)
        (hasInjectionIn_refl omega_mem)) hProd)
  obtain ⟨x, hx, rfl⟩ := (mem_ran_iff hFunc).mp hy
  exact hcnt x hx

/-! ### Countable sets -/

/-! ### Sets of size at most `ℵ₁` -/

/-- Union of two sets of size `≤ ℵ₁^M` has size `≤ ℵ₁^M`. -/
theorem hasInjectionIn_union_aleph1 {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (h1 : HasInjectionIn M a (aleph1In M)) (h2 : HasInjectionIn M b (aleph1In M)) :
    HasInjectionIn M (a ∪ b) (aleph1In M) :=
  hasInjectionIn_union_of_card aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In ha hb h1 h2

/-- A union of `≤ ℵ₁^M`-many sets each of size `≤ ℵ₁^M` has size `≤ ℵ₁^M`. -/
theorem hasInjectionIn_sUnion_of_aleph1 {S : ZFSet.{u}} (hSM : S ∈ M)
    (hSInj : HasInjectionIn M S (aleph1In M))
    (hMemInj : ∀ γ ∈ S, HasInjectionIn M γ (aleph1In M)) :
    HasInjectionIn M (ZFSet.sUnion S) (aleph1In M) :=
  hasInjectionIn_sUnion_of_card hSM aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In hSInj
    hMemInj

end TopologyByExample.Forcing
