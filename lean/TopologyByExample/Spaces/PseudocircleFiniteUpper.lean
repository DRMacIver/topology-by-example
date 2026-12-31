/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.UpperVietorisFiniteBasis
import TopologyByExample.Spaces.RigidBouquetPlane
import TopologyByExample.Theorems.FiniteCovers

/-!
# The pseudocircle times the finite upper hyperspace of a discrete continuum

Taking a product with this upper hyperspace preserves local finiteness
while making all nonempty closed sets uncountable. The pseudocircle
remains a retract and gives an infinite fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

namespace FiniteUpper

variable {X Y : Type*}

/-- Boxes on finite sets have only finitely many members. -/
theorem finite_box {U : Set Y} (hu : U.Finite) : (box U).Finite := by
  apply Set.Finite.of_injOn (f := fun A : FiniteUpper Y ↦ (A.val : Set Y))
    (t := 𝒫 U) (fun _ ha ↦ ha) _ hu.powerset
  exact fun _ _ _ _ h ↦ FiniteUpper.ext (Finset.coe_injective h)

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- Over an uncountable base, a countable closed set in any such product is empty. -/
theorem prod_empty_of_closed_countable [Uncountable Y]
    {S : Set (X × FiniteUpper Y)} (hs : IsClosed S) (hc : S.Countable) : S = ∅ := by
  classical
  apply eq_empty_of_forall_notMem
  rintro ⟨x, A⟩ hx
  have hu : (⋃ p ∈ S, (p.2.val : Set Y)).Countable :=
    hc.biUnion fun p _ ↦ p.2.val.finite_toSet.countable
  apply not_countable (α := Y)
  refine countable_univ_iff.mp (hu.mono fun y _ ↦ ?_)
  let B : FiniteUpper Y := ⟨insert y A.val, Finset.insert_nonempty _ _⟩
  have h : A ⤳ B := spec (Finset.subset_insert _ _)
  exact mem_iUnion₂.mpr ⟨(x, B), (specializes_rfl.prod h).mem_closed hs hx,
    Finset.mem_insert_self _ _⟩

end FiniteUpper

namespace PseudocircleFiniteUpper

open FiniteUpper

/-- The product with the upper Vietoris hyperspace of the discrete reals. -/
abbrev Space := Pseudocircle × FiniteUpper (WithDiscreteTopology ℝ)

/-- The nonempty subsets of a finite set form a finite open set. -/
theorem locallyFinite : LocallyFiniteSpace Space := by
  refine ⟨fun ⟨x, A⟩ ↦ ?_⟩
  refine ⟨univ ×ˢ box (A.val : Set (WithDiscreteTopology ℝ)), ?_,
    finite_univ.prod (finite_box A.val.finite_toSet)⟩
  exact (isOpen_univ.prod (open_box (isOpen_discrete _))).mem_nhds
    ⟨mem_univ x, Subset.rfl⟩

/-- The only countable closed set is empty. -/
theorem pseudonormal : PseudonormalSpace Space := by
  have : Uncountable (WithDiscreteTopology ℝ) := ⟨DiscreteReals.not_countable⟩
  refine ⟨fun {S T} hc hs _ _ ↦ ?_⟩
  rw [prod_empty_of_closed_countable hs hc]
  exact SeparatedNhds.empty_left _

/-- Projection to the pseudocircle has a section obtained by fixing the second coordinate. -/
theorem not_finiteFundamentalGroup : ¬FiniteFundamentalGroupSpace Space := by
  intro h
  let A : FiniteUpper (WithDiscreteTopology ℝ) := Classical.arbitrary _
  let i : C(Pseudocircle, Space) := ⟨fun x ↦ (x, A), continuous_id.prodMk continuous_const⟩
  let r : C(Space, Pseudocircle) := ⟨Prod.fst, continuous_fst⟩
  refine Pseudocircle.not_finite ⟨fun x ↦ ?_⟩
  have := h.out (i x)
  exact Finite.of_injective _ (fundamental_leftInverse i r (fun _ ↦ rfl) x).injective

end PseudocircleFiniteUpper

end TopologyByExample
