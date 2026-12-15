/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Spaces.SingleUltrafilter
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.CoverMore
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.UniqueSequentialLimits
import Mathlib.SetTheory.Cardinal.Regular

/-!
# Large anticompact spaces

Split the extra point of the single-ultrafilter space into more than
`2 ^ 𝔠` origins. The isolated natural numbers remain dense. A compact set
meets only finitely many origins, and its projection is finite as well.
A second family uses the cocountable topology on the index set.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.ManyOrigins

open WithOrigins FrontierMined

private abbrev J : Type := (Order.succ ((2 : Cardinal) ^ 𝔠)).ord.ToType

private theorem large : 2 ^ 𝔠 < #J := by
  rw [mk_ord_toType]
  exact Order.lt_succ _

private instance : Uncountable J := by
  rw [← aleph0_lt_mk_iff]
  exact aleph0_lt_continuum.trans ((cantor _).trans large)

private abbrev B := SingleUltrafilter (hyperfilter ℕ)
private noncomputable abbrev p := SingleUltrafilter.point (hyperfilter ℕ)
private abbrev X := WithOrigins B p J
private noncomputable def j : J := Classical.arbitrary J

private instance : TotallySeparatedSpace B := SingleUltrafilter.totallySeparatedSpace_hyperfilter
private instance : AnticompactSpace B := SingleUltrafilter.anticompactSpace_hyperfilter

private theorem size : ¬ #X ≤ 2 ^ 𝔠 :=
  (large.trans_le (mk_le_of_injective (f := (origin : J → X)) origin_injective)).not_ge

private instance : AnticompactSpace X where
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

private instance : TotallyDisconnectedSpace X := by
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

private instance : SeparableSpace X := ⟨D,countable_D,dense_D⟩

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

private instance : KCSquare X := kcSquare_of_t1Space_of_anticompactSpace
private instance : KCSpace X := kcSpace_of_kcSquare
private instance : UniqueSequentialLimitsSpace X := uniqueSequentialLimitsSpace_of_kcSpace
private instance : SequentiallyDiscreteSpace X := AnticompactSpace.sequentiallyDiscreteSpace

private abbrev Y := CocountableTopology J

private theorem big : ¬ #Y ≤ 2 ^ 𝔠 := by
  rw [mk_congr (WithTopology.equiv J (cocountableTopology J))]
  exact large.not_ge

private instance : HereditarilyLindelofSpace Y := CoverMore.cocountable J
private instance : SequentiallyDiscreteSpace Y := AnticompactSpace.sequentiallyDiscreteSpace


/-- TBE-OP-8068. Split the free ultrafilter into many origins. -/
public theorem op8068 : Curated100Frontier8068 :=
  ⟨X,inferInstance,inferInstance,inferInstance,size⟩

/-- TBE-OP-8476. Split the free ultrafilter into many origins. -/
public theorem op8476 : Curated100Frontier8476 :=
  ⟨X,inferInstance,inferInstance,inferInstance,size⟩

/-- TBE-OP-8683. Split the free ultrafilter into many origins. -/
public theorem op8683 : Curated100Frontier8683 :=
  ⟨X,inferInstance,inferInstance,inferInstance,size⟩

/-- TBE-OP-8965. Split the free ultrafilter into many origins. -/
public theorem op8965 : Curated100Frontier8965 :=
  ⟨X,inferInstance,inferInstance,inferInstance,size⟩

/-- TBE-OP-9194. Split the free ultrafilter into many origins. -/
public theorem op9194 : Curated100Frontier9194 :=
  ⟨X,inferInstance,inferInstance,inferInstance,size⟩

/-- TBE-OP-9195. Split the free ultrafilter into many origins. -/
public theorem op9195 : Curated100Frontier9195 :=
  ⟨X,inferInstance,inferInstance,inferInstance,size⟩

/-- TBE-OP-9284. Split the free ultrafilter into many origins. -/
public theorem op9284 : Curated100Frontier9284 :=
  ⟨X,inferInstance,inferInstance,size,not_cdh⟩

/-- TBE-OP-9715. Split the free ultrafilter into many origins. -/
public theorem op9715 : Curated100Frontier9715 :=
  ⟨X,inferInstance,inferInstance,size,not_cdh⟩

/-- TBE-OP-9761. Split the free ultrafilter into many origins. -/
public theorem op9761 : Curated100Frontier9761 :=
  ⟨X,inferInstance,inferInstance,size,not_cdh⟩

/-- TBE-OP-9810. Split the free ultrafilter into many origins. -/
public theorem op9810 : Curated100Frontier9810 :=
  ⟨X,inferInstance,inferInstance,size,not_cdh⟩

/-- TBE-OP-9879. Split the free ultrafilter into many origins. -/
public theorem op9879 : Curated100Frontier9879 :=
  ⟨X,inferInstance,inferInstance,size,not_cdh⟩

/-- TBE-OP-10124. Split the free ultrafilter into many origins. -/
public theorem op10124 : Curated100Frontier10124 :=
  ⟨X,inferInstance,inferInstance,size,not_cdh⟩

/-- TBE-OP-10242. Split the free ultrafilter into many origins. -/
public theorem op10242 : Curated100Frontier10242 :=
  ⟨X,inferInstance,inferInstance,size,not_cdh⟩

/-- TBE-OP-8428. Use the cocountable topology on the index set. -/
public theorem op8428 : Curated100Frontier8428 :=
  ⟨Y,inferInstance,inferInstance,inferInstance,big⟩

/-- TBE-OP-8719. Use the cocountable topology on the index set. -/
public theorem op8719 : Curated100Frontier8719 :=
  ⟨Y,inferInstance,inferInstance,inferInstance,big⟩

/-- TBE-OP-8955. Use the cocountable topology on the index set. -/
public theorem op8955 : Curated100Frontier8955 :=
  ⟨Y,inferInstance,inferInstance,inferInstance,big⟩

/-- TBE-OP-9174. Use the cocountable topology on the index set. -/
public theorem op9174 : Curated100Frontier9174 :=
  ⟨Y,inferInstance,inferInstance,inferInstance,big⟩

/-- TBE-OP-9308. Use the cocountable topology on the index set. -/
public theorem op9308 : Curated100Frontier9308 :=
  ⟨Y,inferInstance,inferInstance,inferInstance,big⟩

/-- TBE-OP-9478. Use the cocountable topology on the index set. -/
public theorem op9478 : Curated100Frontier9478 :=
  ⟨Y,inferInstance,inferInstance,inferInstance,big⟩

/-- TBE-OP-9629. Use the cocountable topology on the index set. -/
public theorem op9629 : Curated100Frontier9629 :=
  ⟨Y,inferInstance,inferInstance,inferInstance,big⟩

/-- TBE-OP-10395. Use the cocountable topology on the index set. -/
public theorem op10395 : Curated100Frontier10395 :=
  ⟨Y,inferInstance,inferInstance,inferInstance,big⟩

end TopologyByExample.OpenProblems.Solutions.ManyOrigins
