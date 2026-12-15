/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.SierpinskiContinuum
import TopologyByExample.Theorems.CompactHausdorffCore
import Mathlib.SetTheory.Cardinal.Regular

/-!
# Noetherian spaces without nonconstant paths

Give a well-order the topology in which neighbourhoods of a point contain
all but finitely many points above it. This varies the construction in
`Spaces/CofiniteRightRayOmegaOnePlusOne.lean` by allowing all final
segments as open sets. A map into this space from a second-countable
space has countable range. Indeed each value is the minimum of the
image of some basic open set. Sierpiński's theorem then rules out
nonconstant paths.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CofiniteRays

open FrontierMined

private def X (A : Type) := A

variable {A : Type} [LinearOrder A]

private instance : LinearOrder (X A) := inferInstanceAs (LinearOrder A)
private instance [WellFoundedLT A] : WellFoundedLT (X A) := inferInstanceAs (WellFoundedLT A)

private instance : TopologicalSpace (X A) where
  IsOpen U := ∀ x ∈ U, (Ici x \ U).Finite
  isOpen_univ := by simp
  isOpen_inter S T hs ht x hx := by
    rw [sdiff_inter]
    exact (hs x hx.1).union (ht x hx.2)
  isOpen_sUnion U hu x hx := by
    obtain ⟨V,hv,hx⟩ := mem_sUnion.mp hx
    exact (hu V hv x hx).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hv))

private instance : T1Space (X A) := by
  constructor
  intro x
  apply isOpen_compl_iff.mp
  intro y _
  exact (finite_singleton x).subset fun _ h ↦ not_not.mp h.2

private instance [WellFoundedLT A] : NoetherianSpace (X A) := by
  classical
  apply noetherianSpace_iff_isCompact.mpr
  intro S
  rcases S.eq_empty_or_nonempty with rfl|hne
  · exact isCompact_empty
  obtain ⟨x,hx,hmin⟩ := wellFounded_lt.has_min S hne
  apply isCompact_of_finite_subcover
  intro ι U ho hU
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hU hx)
  have hf : (S \ U i).Finite := (ho i x hi).subset
    (sdiff_subset_sdiff_left fun y hy ↦ le_of_not_gt (hmin y hy))
  obtain ⟨s,hs⟩ := hf.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hU)
  refine ⟨insert i s,fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i,Finset.mem_insert_self _ _,h⟩
  obtain ⟨j,hj,hj'⟩ := mem_iUnion₂.mp (hs ⟨hy,h⟩)
  exact mem_iUnion₂.mpr ⟨j,Finset.mem_insert_of_mem hj,hj'⟩

private theorem tail (x : X A) : IsOpen (Ici x) := by
  intro y hy
  rw [sdiff_eq_empty.mpr (Ici_subset_Ici.mpr hy)]
  exact finite_empty

private theorem countable_image {Y : Type} [TopologicalSpace Y] [SecondCountableTopology Y]
    {f : Y → X A} (hf : Continuous f) : (range f).Countable := by
  obtain ⟨B,hb,_,ht⟩ := exists_countable_basis Y
  have aux (x : range f) : ∃ U : B, IsLeast (f '' U.val) x.val := by
    obtain ⟨y,hy⟩ := x.property
    obtain ⟨V,hv,hx,hv'⟩ := ht.exists_subset_of_mem_open
      (show y ∈ f ⁻¹' Ici x.val from hy.ge) ((tail _).preimage hf)
    exact ⟨⟨V,hv⟩,⟨y,hx,hy⟩,fun _ ⟨_,hy',he⟩ ↦ he ▸ hv' hy'⟩
  choose g hg using aux
  have hi : Function.Injective g := by
    intro x y he
    have hx := hg x
    rw [he] at hx
    exact Subtype.ext (hx.unique (hg y))
  have : Countable B := hb
  obtain ⟨e,he⟩ := Countable.exists_injective_nat B
  exact Set.countable_iff_exists_injective.mpr ⟨e ∘ g,he.comp hi⟩

private instance : TotallyPathDisconnectedSpace (X A) := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  have := (countable_image p.continuous).to_subtype
  have h := PreconnectedSpace.constant_of_countable (Y := range p) (x := (0 : unitInterval))
    (y := 1) inferInstance (p.continuous.subtype_mk fun t ↦ mem_range_self t)
  simpa using congrArg Subtype.val h

private abbrev J : Type := (Order.succ ((2 : Cardinal) ^ 𝔠)).ord.ToType
private abbrev K : Type := (𝔠 : Cardinal).ord.ToType

private theorem large : ¬ #(X J) ≤ 2 ^ 𝔠 := by
  change ¬ #J ≤ 2 ^ 𝔠
  rw [mk_ord_toType]
  exact (Order.lt_succ _).not_ge

private theorem small : #(X K) = 𝔠 := mk_ord_toType _

/-- TBE-OP-10452. A large Noetherian space without nonconstant paths. -/
public theorem op10452 : Curated100Frontier10452 :=
  ⟨X J,inferInstance,inferInstance,inferInstance,large⟩

/-- TBE-OP-10776. A Noetherian space of at least continuum size without nonconstant paths. -/
public theorem op10776 : Curated100Frontier10776 :=
  ⟨X K,inferInstance,inferInstance,inferInstance,small.ge.not_gt⟩

/-- TBE-OP-10865. The large example also has weight greater than continuum. -/
public theorem op10865 : Curated100Frontier10865 :=
  ⟨X J,inferInstance,inferInstance,inferInstance,fun _ ↦ large
    CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum⟩

/-- TBE-OP-10947. A Noetherian space of continuum size without nonconstant paths. -/
public theorem op10947 : Curated100Frontier10947 :=
  ⟨X K,inferInstance,small,inferInstance,inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.CofiniteRays
