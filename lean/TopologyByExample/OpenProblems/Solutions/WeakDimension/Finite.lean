/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ContinuaAndDimension
public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.InvLimitTools
public import TopologyByExample.Theorems.PolishSpacesDimDecomp

/-!
# Finite-dimensional fibers and weak infinite-dimensionality

Compact metrizable spaces of finite covering dimension are countable-dimensional and therefore
weakly infinite-dimensional. Thus the map question for weakly infinite-dimensional fibers
implies the question for finite-dimensional fibers, which in turn implies the question for
zero-dimensional fibers.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The two open neighborhoods determine their separating partition, and conversely each
partition comes with two such neighborhoods. -/
theorem weak_iff_partitions :
    IsWeaklyInfiniteDimensional X ↔
      ∀ A B : ℕ → Set X,
        (∀ n, IsClosed (A n) ∧ IsClosed (B n) ∧ Disjoint (A n) (B n)) →
        ∃ L : ℕ → Set X, (⋂ n, L n = ∅) ∧
          ∀ n, ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
            A n ⊆ U ∧ B n ⊆ V ∧ U ∪ V = (L n)ᶜ := by
  constructor
  · intro h A B hab
    obtain ⟨U, V, hUV, hcov⟩ := h A B hab
    refine ⟨fun n ↦ (U n ∪ V n)ᶜ, hcov, fun n ↦ ?_⟩
    obtain ⟨hu, hv, hd, ha, hb⟩ := hUV n
    exact ⟨U n, V n, hu, hv, hd, ha, hb, (compl_compl _).symm⟩
  · intro h A B hab
    obtain ⟨L, hcov, hL⟩ := h A B hab
    choose U V hu hv hd ha hb hUV using hL
    refine ⟨U, V, fun n ↦ ⟨hu n, hv n, hd n, ha n, hb n⟩, ?_⟩
    simpa only [hUV, compl_compl] using hcov

/-- The formulations by open neighborhoods and by closed partitions agree. -/
theorem weak_iff_weaklyInfiniteDimensionalSpace :
    IsWeaklyInfiniteDimensional X ↔ WeaklyInfiniteDimensionalSpace X := by
  rw [weak_iff_partitions]
  constructor
  · intro h
    refine ⟨fun A B hab ↦ ?_⟩
    obtain ⟨L, hcov, hL⟩ := h A B hab
    refine ⟨L, fun n ↦ ?_, hcov⟩
    obtain ⟨U, V, hu, hv, hd, ha, hb, he⟩ := hL n
    have hclosed : IsClosed (L n) := by
      rw [← compl_compl (L n), ← he]
      exact (hu.union hv).isClosed_compl
    exact ⟨hclosed, U, V, hu, hv, hd, ha, hb, he⟩
  · intro h A B hab
    obtain ⟨L, hL, hcov⟩ := h.out A B hab
    exact ⟨L, hcov, fun n ↦ (hL n).2⟩

/-- Weak infinite-dimensionality is invariant under homeomorphisms. -/
theorem weak_iff_of_homeomorph {Y : Type*} [TopologicalSpace Y] (e : X ≃ₜ Y) :
    IsWeaklyInfiniteDimensional X ↔ IsWeaklyInfiniteDimensional Y := by
  rw [weak_iff_weaklyInfiniteDimensionalSpace, weak_iff_weaklyInfiniteDimensionalSpace]
  exact TopologyByExample.Homeomorph.weaklyInfiniteDimensionalSpace_iff e

/-- A compact metrizable space with finite covering dimension is weakly infinite-dimensional. -/
theorem weak_of_coveringDimLe [CompactSpace X] [MetrizableSpace X] {d : ℕ}
    (hd : CoveringDimLe d X) : IsWeaklyInfiniteDimensional X := by
  have : FiniteDimensionalSpace X :=
    ⟨d, Solutions.TbeOp1242.coveringDimLe_shrink_of_coveringDimLe hd⟩
  have : CountableDimensionalSpace X :=
    PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional
  exact weak_iff_weaklyInfiniteDimensionalSpace.mpr
    PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- TBE-OP-0253 implies TBE-OP-3375, since each finite-dimensional fiber is compact,
metrizable and hence weakly infinite-dimensional. -/
theorem tbe_op_0253_implies_3375
    (h : RecentProgress2.PolTorunczykWeaklyInfiniteDimFibersAndImageImpliesDomainWid) :
    QagtPartQ1.FedorchukFiniteDimMapOntoWidCompactum := by
  intro X Y _ _ f hcX hmX hcY hmY hf hdim hw
  refine h X Y f hcX hmX hcY hmY hf hw fun y ↦ ?_
  have : CompactSpace ↥(f ⁻¹' {y}) :=
    isCompact_iff_compactSpace.mp ((isClosed_singleton.preimage hf).isCompact)
  obtain ⟨d, hd⟩ := hdim y
  exact weak_of_coveringDimLe hd

/-- TBE-OP-3375 implies TBE-OP-0699 by taking the dimension bound of every fiber to be zero. -/
theorem tbe_op_3375_implies_0699
    (h : QagtPartQ1.FedorchukFiniteDimMapOntoWidCompactum) :
    ContinuaAndDimension.ZeroDimFiberMapOntoWeaklyInfiniteDim := by
  intro X Y _ _ hcX hmX hcY hmY f hf _ hdim hw
  exact weak_iff_partitions.mp
    (h X Y f hcX hmX hcY hmY hf (fun y ↦ ⟨0, hdim y⟩) (weak_iff_partitions.mpr hw))

private def fst_fiberHomeomorph {Y : Type*} [TopologicalSpace Y] (x : X) :
    ↥(Prod.fst ⁻¹' {x} : Set (X × Y)) ≃ₜ Y where
  toFun p := p.val.2
  invFun y := ⟨(x, y), rfl⟩
  left_inv p := Subtype.ext (Prod.ext (mem_singleton_iff.mp p.property).symm rfl)
  right_inv _ := rfl
  continuous_toFun := continuous_snd.comp continuous_subtypeVal
  continuous_invFun := (continuous_const.prodMk continuous_id).subtype_mk _

/-- TBE-OP-0253 implies TBE-OP-0086 by applying it to the first projection. -/
theorem tbe_op_0253_implies_0086
    (h : RecentProgress2.PolTorunczykWeaklyInfiniteDimFibersAndImageImpliesDomainWid) :
    ContinuaAndDimension.ProductWeaklyInfiniteDimCompacta := by
  intro X Y _ _ hcX hmX hcY hmY hx hy
  apply weak_iff_partitions.mp
  refine h (X × Y) X Prod.fst inferInstance inferInstance hcX hmX continuous_fst
    (weak_iff_partitions.mpr hx) fun x ↦ ?_
  exact (weak_iff_of_homeomorph (fst_fiberHomeomorph x)).mpr (weak_iff_partitions.mpr hy)

end TopologyByExample.OpenProblems.CoverTests
