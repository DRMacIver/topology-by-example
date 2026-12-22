/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.SingleUltrafilter
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.CoverMore
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import Mathlib.SetTheory.Cardinal.Regular

public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Large anticompact spaces

Split the extra point of the single-ultrafilter space into more than
`2 ^ 𝔠` origins. The isolated natural numbers remain dense. A compact set
meets only finitely many origins, and its projection is finite as well.
A second family uses the cocountable topology on the index set.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
Extracted from `TopologyByExample.OpenProblems.Solutions.ManyOrigins` by Gemini
(Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.ManyOrigins

open WithOrigins

/-- An index set of cardinality `(2 ^ 𝔠)⁺`. -/
public abbrev J : Type := (Order.succ ((2 : Cardinal) ^ 𝔠)).ord.ToType

private theorem large : 2 ^ 𝔠 < #J := by
  rw [mk_ord_toType]
  exact Order.lt_succ _

private instance : Uncountable J := by
  rw [← aleph0_lt_mk_iff]
  exact aleph0_lt_continuum.trans ((cantor _).trans large)

/-- Single-ultrafilter space on `ℕ`. -/
public abbrev B := SingleUltrafilter (hyperfilter ℕ)
/-- The non-isolated point of `B`. -/
public noncomputable abbrev p := SingleUltrafilter.point (hyperfilter ℕ)
/-- The single-ultrafilter space with `(2 ^ 𝔠)⁺` origins. -/
public abbrev X := WithOrigins B p J
private noncomputable def j : J := Classical.arbitrary J

private instance : TotallySeparatedSpace B := SingleUltrafilter.totallySeparatedSpace_hyperfilter
private instance : AnticompactSpace B := SingleUltrafilter.anticompactSpace_hyperfilter

private theorem size : ¬ #X ≤ 2 ^ 𝔠 :=
  (large.trans_le (mk_le_of_injective (f := (origin : J → X)) origin_injective)).not_ge

public instance instAnticompactSpaceX : AnticompactSpace X where
  finite_of_isCompact K hk := by
    have hp := AnticompactSpace.finite_of_isCompact _ (hk.image continuous_proj)
    have ho := finite_setOf_origin_mem hk
    refine ((hp.image (chart j)).union (ho.image origin)).subset ?_
    intro x hx
    obtain ⟨y,i,rfl⟩ := exists_mk x
    by_cases hy : y = p
    · subst y
      exact Or.inr ⟨i,hx,rfl⟩
    exact Or.inl ⟨y,⟨_,hx,rfl⟩,mk_eq_mk_of_ne hy j i⟩

public instance instTotallyDisconnectedSpaceX : TotallyDisconnectedSpace X := by
  constructor
  intro S _ hc
  have he : (proj '' S).Subsingleton :=
    (hc.image proj continuous_proj.continuousOn).subsingleton
  intro x hx y hy
  obtain ⟨a,i,rfl⟩ := exists_mk x
  obtain ⟨b,k,rfl⟩ := exists_mk y
  have hab : a = b := he (mem_image_of_mem proj hx) (mem_image_of_mem proj hy)
  subst b
  by_cases ha : a = p
  · subst a
    by_contra hne
    have sub : S ⊆ range (chart i : B → X) ∪ ({origin i} : Set X)ᶜ := by
      intro z _
      by_cases hz : z = origin i
      · exact Or.inl ⟨p,hz.symm⟩
      exact Or.inr hz
    obtain ⟨z,hz,⟨u,hu⟩,hn⟩ := hc _ _ (isOpen_range_chart i) isClosed_singleton.isOpen_compl
      sub ⟨_,hx,p,rfl⟩ ⟨_,hy,Ne.symm hne⟩
    apply hn
    subst z
    have h : u = p := he (mem_image_of_mem proj hz) (mem_image_of_mem proj hx)
    rw [h]
    rfl
  exact mk_eq_mk_of_ne ha i k

private noncomputable def D : Set X := proj ⁻¹' {p}ᶜ

private theorem countable_D : D.Countable := by
  apply (countable_range (chart j : B → X)).mono
  intro x hx
  obtain ⟨a,i,rfl⟩ := exists_mk x
  exact ⟨a,mk_eq_mk_of_ne hx j i⟩

private theorem dense_D : Dense D := by
  intro x
  obtain ⟨a,i,rfl⟩ := exists_mk x
  rw [mem_closure_iff]
  intro U hu hx
  by_cases h : a = p
  · subst a
    by_contra hn
    have eq : chart i ⁻¹' U = {p} := by
      ext b
      exact ⟨fun hb ↦ by_contra fun h' ↦ hn ⟨chart i b,hb,h'⟩,fun hb ↦ by
        rw [mem_singleton_iff] at hb
        subst b
        exact hx⟩
    apply SingleUltrafilter.not_isOpen_singleton_point (F := hyperfilter ℕ)
    rw [← eq]
    exact hu.preimage (continuous_chart i)
  exact ⟨_,hx,h⟩

public instance instSeparableSpaceX : SeparableSpace X := ⟨D,countable_D,dense_D⟩

private theorem not_cdh : ¬CountableDenseHomogeneousSpace X := by
  intro h
  obtain ⟨e,he⟩ := h.out D (insert (origin j) D) countable_D dense_D
    (countable_D.insert _) (dense_D.mono (subset_insert _ _))
  -- A homeomorphism preserves the set of isolated points.
  have isolated (x : X) (hx : x ∈ D) : IsOpen {x} := by
    obtain ⟨a,i,rfl⟩ := exists_mk x
    simpa only [image_singleton,chart_apply,proj_mk] using
      (isOpenMap_chart (p := p) i _ (SingleUltrafilter.isOpen_singleton_of_ne hx))
  obtain ⟨x,hx,he'⟩ := (show (origin j : X) ∈ e '' D by rw [he]; exact mem_insert _ _)
  have ho' := e.isOpenMap _ (isolated x hx)
  rw [image_singleton,he'] at ho'
  apply SingleUltrafilter.not_isOpen_singleton_point (F := hyperfilter ℕ)
  have h' := ho'.preimage (continuous_chart j)
  rw [show (chart j : B → X) ⁻¹' {origin j} = {p} from
    Set.ext fun x ↦ (chart_injective j).eq_iff] at h'
  exact h'

public instance instKCSquareX : KCSquare X := kcSquare_of_t1Space_of_anticompactSpace
public instance instKCSpaceX : KCSpace X := kcSpace_of_kcSquare
public instance instUniqueSequentialLimitsSpaceX :
    UniqueSequentialLimitsSpace X := uniqueSequentialLimitsSpace_of_kcSpace
public instance instSequentiallyDiscreteSpaceX :
    SequentiallyDiscreteSpace X := AnticompactSpace.sequentiallyDiscreteSpace

/-- The cocountable topology on a set of cardinality `(2 ^ 𝔠)⁺`. -/
public abbrev Y := CocountableTopology J

private theorem big : ¬ #Y ≤ 2 ^ 𝔠 := by
  rw [mk_congr (WithTopology.equiv J (cocountableTopology J))]
  exact large.not_ge

public instance instHereditarilyLindelofSpaceY :
    HereditarilyLindelofSpace Y := CoverMore.cocountable J
public instance instSequentiallyDiscreteSpaceY :
    SequentiallyDiscreteSpace Y := AnticompactSpace.sequentiallyDiscreteSpace

public section

/-- `X` has cardinality strictly greater than `2 ^ 𝔠`. -/
theorem not_cardinalityAtMostTwoToContinuum_X : ¬ #X ≤ 2 ^ 𝔠 := size

/-- `X` is not countable dense homogeneous. -/
theorem not_cdh_X : ¬CountableDenseHomogeneousSpace X := not_cdh

/-- `Y` has cardinality strictly greater than `2 ^ 𝔠`. -/
theorem not_cardinalityAtMostTwoToContinuum_Y : ¬ #Y ≤ 2 ^ 𝔠 := big

/-- `Y` is hyperconnected (preirreducible). -/
theorem preirreducibleSpace_Y : PreirreducibleSpace Y := inferInstance

/-- `Y` is `T₁`. -/
theorem t1Space_Y : T1Space Y := inferInstance

end

end TopologyByExample.ManyOrigins
