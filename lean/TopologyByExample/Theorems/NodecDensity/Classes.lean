/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.DenseSets

/-!
# The nonclosed indistinguishability classes of a nodec space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecDensity

variable {X : Type*} [TopologicalSpace X]

/-- The subspace of closed points. -/
def closedPoints (X : Type*) [TopologicalSpace X] := {x : X | IsClosed ({x} : Set X)}

/-- Only pairs of distinct closed points need to be separated. -/
def Separates (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ ⦃x y : X⦄, x ∈ closedPoints X → y ∈ closedPoints X → x ≠ y →
    SeparatedNhds ({x} : Set X) {y}

theorem pseudo [PseudonormalSpace X] : Separates X :=
  fun x _ hx hy he ↦ PseudonormalSpace.out (countable_singleton x) hx hy
    (disjoint_singleton_left.mpr he)

theorem cwh [CollectionwiseHausdorffSpace X] : Separates X := by
  intro x y hx hy he
  let D := ({x} : Set X) ∪ {y}
  have hd : IsDiscrete D := subsingleton_singleton.isDiscrete.union
    subsingleton_singleton.isDiscrete hx hy
  obtain ⟨U, ho, hu, hs⟩ := CollectionwiseHausdorffSpace.expand D
    ((show IsClosed ({x} : Set X) from hx).union hy) hd
  let i : D := ⟨x, .inl rfl⟩
  let j : D := ⟨y, .inr rfl⟩
  exact ⟨_, _, ho i, ho j, singleton_subset_iff.mpr (hu i), singleton_subset_iff.mpr (hu j),
    hs (show i ≠ j from fun h ↦ he (congrArg Subtype.val h))⟩

theorem hausdorff (hs : Separates X) : T2Space (closedPoints X) := by
  refine ⟨fun x y he ↦ ?_⟩
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ :=
    hs x.property y.property (fun eq ↦ he (Subtype.ext eq))
  exact ⟨_, _, hu.preimage continuous_subtypeVal, hv.preimage continuous_subtypeVal,
    hx rfl, hy rfl, hd.preimage _⟩

/-- Each nonclosed point belongs to the interior of its singleton closure. -/
theorem inside (hn : NodecSpace X) {x : X} (hx : x ∉ closedPoints X) :
    x ∈ interior (closure ({x} : Set X)) := by
  by_contra he
  exact hx (hn _ (isNowhereDense_iff_forall_notMem_nhds.mpr (by
    rintro _ rfl
    exact fun h ↦ he (mem_interior_iff_mem_nhds.mpr h))))

/-- Within that interior at most one point can be closed. -/
theorem exceptional (hs : Separates X) (x : X) :
    IsClosed (closure ({x} : Set X) ∩ closedPoints X) := by
  let A := closure ({x} : Set X) ∩ closedPoints X
  have ha : A.Subsingleton := by
    intro y hy z hz
    by_contra he
    obtain ⟨U, V, hu, hv, hy', hz', hd⟩ := hs hy.2 hz.2 he
    obtain ⟨_, h, rfl⟩ := mem_closure_iff.mp hy.1 U hu (hy' rfl)
    obtain ⟨_, h', rfl⟩ := mem_closure_iff.mp hz.1 V hv (hz' rfl)
    exact disjoint_left.mp hd h h'
  change IsClosed A
  rcases A.eq_empty_or_nonempty with h | ⟨y, hy⟩
  · rw [h]
    exact isClosed_empty
  rw [ha.eq_singleton_of_mem hy]
  exact hy.2

/-- Every point other than the possible closed exception is
indistinguishable from the centre. -/
theorem local_class (hn : NodecSpace X) (hs : Separates X)
    {x : X} (hx : x ∉ closedPoints X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U ⊆ (closedPoints X)ᶜ ∧ ∀ y ∈ U, Inseparable x y := by
  refine ⟨_, isOpen_interior.sdiff (exceptional hs x), ⟨inside hn hx, fun h ↦ hx h.2⟩, ?_, ?_⟩
  · exact fun _ h he ↦ h.2 ⟨interior_subset h.1, he⟩
  intro y hy
  have he : y ∉ closedPoints X := fun h ↦ hy.2 ⟨interior_subset hy.1, h⟩
  have hy' : y ∈ closure ({x} : Set X) := interior_subset hy.1
  exact inseparable_iff_mem_closure.mpr ⟨interior_subset
    ((specializes_iff_mem_closure.mpr hy').mem_open isOpen_interior (inside hn he)), hy'⟩

theorem closed (hn : NodecSpace X) (hs : Separates X) :
    IsClosed (closedPoints X) := by
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)
  obtain ⟨U, ho, hx, ha, -⟩ := local_class hn hs hx
  exact mem_of_superset (ho.mem_nhds hx) ha

/-- The class of each nonclosed point is open and consists of nonclosed points,
and the closed points form a closed Hausdorff subspace. -/
theorem nonclosed_classes (hn : NodecSpace X) (hs : Separates X) :
    (∀ x ∉ closedPoints X, IsOpen {y : X | Inseparable x y} ∧
      {y : X | Inseparable x y} ⊆ (closedPoints X)ᶜ) ∧
    IsClosed (closedPoints X) ∧ T2Space (closedPoints X) := by
  refine ⟨fun x hx ↦ ?_, closed hn hs, hausdorff hs⟩
  obtain ⟨U, ho, hm, ha, he⟩ := local_class hn hs hx
  have hu : {y : X | Inseparable x y} = U := by
    refine Subset.antisymm (fun y hy ↦ ?_) he
    have hy' : Inseparable x y := hy
    exact (hy'.mem_open_iff ho).mp hm
  rw [hu]
  exact ⟨ho, ha⟩

theorem half [T0Space X] (hn : NodecSpace X) (hs : Separates X) : THalfSpace X := by
  intro x
  apply or_iff_not_imp_right.mpr
  intro hx
  obtain ⟨U, hu, hx', _, he⟩ := local_class hn hs hx
  rwa [← show U = {x} from Subset.antisymm
    (fun y hy ↦ (he y hy).eq.symm) (singleton_subset_iff.mpr hx')]

theorem pseudo_half [T0Space X] [PseudonormalSpace X] (hn : NodecSpace X) : THalfSpace X :=
  half hn pseudo

theorem cwh_half [T0Space X] [CollectionwiseHausdorffSpace X] (hn : NodecSpace X) :
    THalfSpace X := half hn cwh

end TopologyByExample.NodecDensity
