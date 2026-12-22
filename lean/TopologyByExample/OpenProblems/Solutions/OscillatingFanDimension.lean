/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import all TopologyByExample.OpenProblems.Solutions.OscillatingFan
import all TopologyByExample.OpenProblems.Solutions.OscillatingFanCone
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer048
import all TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.OpenProblems.PolishProfiles
import TopologyByExample.Operators.WedgeRigidity
import TopologyByExample.Spaces.LeafBundle021
import TopologyByExample.Theorems.Consolidated.Sweep30Part03
import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesDimDecomp
import TopologyByExample.Theorems.SparseTwin042
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# Three further Polish dispersion profiles without the fixed-point property

Split heights according to whether their forward orbits meet a fixed countable dense
set avoiding zero. On either part all coding coordinates belong to one zero-dimensional
subspace of the real line. Wedges at the dispersion point preserve failure of the
fixed-point property and allow the three different dimensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.OpenProblems.Solutions.Dijkstra
open TopologyByExample.PolishSpaces
open TopologyByExample.Spaces

namespace TopologyByExample.OpenProblems.Solutions.OscillatingFan

noncomputable section

private theorem zero_piece (D A : Set ℝ) (ha : Dense Aᶜ) (h0 : (0 : ℝ) ∈ A)
    (ho : ∀ t ∈ D, ∀ n, orbit t n ∈ A) :
    ZeroDimensionalSpace {x : Keep | x.val.ht ∈ D} := by
  have : ZeroDimensionalSpace A :=
    zeroDimensional_of_embedding_real_dense_compl IsEmbedding.subtypeVal
      (by simpa only [Subtype.range_coe] using ha)
  have : ZeroDimensionalSpace (ℕ → A) :=
    Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
  let B := {x : Keep | x.val.ht ∈ D}
  let f : B → (ℕ → A) × (ℕ → A) := fun x ↦
    (fun n ↦ ⟨orbit x.val.val.ht n, ho _ x.property n⟩,
     fun n ↦ ⟨digit x.val.val n, by
       unfold digit
       split
       · exact ho _ x.property 0
       · exact h0⟩)
  have hh := IsInducing.piMap (fun _ : ℕ ↦ IsInducing.subtypeVal (t := A))
  apply zeroDimensionalSpace_of_isInducing (f := f)
  apply (hh.prodMap hh).of_comp_iff.mp
  exact fanEmb.isInducing.comp (IsInducing.subtypeVal.comp IsInducing.subtypeVal)

private theorem keep_pieces :
    ∃ D : Set ℝ, D.Countable ∧ ZeroDimensionalSpace {x : Keep | x.val.ht ∈ D} ∧
      ZeroDimensionalSpace {x : Keep | x.val.ht ∈ Dᶜ} := by
  obtain ⟨Q, hQ, hd⟩ := exists_countable_dense ℝ
  let C := Q \ {0}
  have hc : C.Countable := hQ.mono sdiff_subset
  let E (n : ℕ) := {t | orbit t n ∈ C}
  have he (n : ℕ) : (E n).Countable := by
    induction n with
    | zero => exact hc
    | succ n ih =>
      have h : E (n+1) = wave ⁻¹' E n := by ext x; rfl
      rw [h]
      exact countable_preimage ih
  let D := ⋃ n, E n
  have hD : D.Countable := countable_iUnion he
  let A := insert 0 (⋃ n, (fun t ↦ orbit t n) '' D)
  have hA : A.Countable := (countable_iUnion fun n ↦ hD.image (fun t ↦ orbit t n)).insert 0
  have h₁ := zero_piece D A (hA.dense_compl ℝ) (mem_insert _ _)
    (fun t ht n ↦ Or.inr (mem_iUnion.mpr ⟨n, mem_image_of_mem _ ht⟩))
  have h₂ := zero_piece Dᶜ Cᶜ (by rw [compl_compl]; exact hd.sdiff_singleton 0)
    (fun h ↦ h.2 rfl) (fun t ht n hn ↦ ht (mem_iUnion.mpr ⟨n, hn⟩))
  exact ⟨D, hD, h₁, h₂⟩

private theorem dim_keep : DimAtMostOneSpace Keep := by
  have := keep_gdelta.polishSpace
  let := upgradeIsCompletelyMetrizable Keep
  obtain ⟨D, -, _, _⟩ := keep_pieces
  exact dimAtMostOne_of_union_two_zeroDimensional {x : Keep | x.val.ht ∈ D}
    {x : Keep | x.val.ht ∈ Dᶜ} (eq_univ_of_forall fun _ ↦ em _)

private instance : PolishSpace Keep := keep_gdelta.polishSpace

private instance : HasDispersionPoint Keep :=
  { toPreconnectedSpace := isPreconnected_iff_preconnectedSpace.mp connected_keep
    exists_point := ⟨_, disp⟩ }

private instance : HasClosedPoint Keep := ⟨⟨vertex, vertex_in⟩, isClosed_singleton⟩

private instance : DimAtMostOneSpace Keep := dim_keep

private theorem join_profile {Y : Type} [TopologicalSpace Y]
    [PolishSpace Y] [HasDispersionPoint Y] [HasClosedPoint Y] (nr : ¬RigidSpace Y)
    (P : (Z : Type) → [TopologicalSpace Z] → Prop) (hp : P (ClosedPointWedge Keep Y)) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      IsCompletelyMetrizableSpace X ∧ SeparableSpace X ∧ PreconnectedSpace X ∧
      BiconnectedSpace X ∧ HasDispersionPoint X ∧ PunctiformSpace X ∧
      HasCountableDispersionSet X ∧ ¬FixedPointProperty X ∧ ¬HomogeneousSpace X ∧
      ¬BihomogeneousSpace X ∧ ¬CountableDenseHomogeneousSpace X ∧
      ¬AdmitsTopologicalGroupStructure X ∧ ¬RigidSpace X ∧ P X := by
  let X := ClosedPointWedge Keep Y
  have : IsCompletelyMetrizableSpace X :=
    ClosedPointWedge.isCompletelyMetrizableSpace_iff.mpr ⟨inferInstance, inferInstance⟩
  have : SeparableSpace X := Solutions.Sweep30F2Toolkit.wedge_separableSpace
  have : HasDispersionPoint X := ClosedPointWedge.hasDispersionPoint_of_t1_t1
  have nf : ¬FixedPointProperty X := fun h ↦ no_fixed (wedge_fixedPointProperty_iff.mp h).1
  have nh : ¬HomogeneousSpace X := by
    intro h
    have : Subsingleton X := homogeneous_hasDispersionPoint_t1_subsingleton
    obtain ⟨x, -⟩ := HasDispersionPoint.exists_point (X := X)
    exact nf ⟨fun _ _ ↦ ⟨x, Subsingleton.elim _ _⟩⟩
  refine ⟨X, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, ?_, hasDispersionPoint_hasCountableDispersionSet, nf, nh, ?_, ?_, ?_,
    ClosedPointWedge.not_rigidSpace_of_hasDispersionPoint_right nr, hp⟩
  · exact ⟨fun _ hk ↦ isTotallyDisconnected_of_isCompact_of_biconnectedSpace hk _ Subset.rfl⟩
  · exact fun h ↦ nh ⟨fun x y ↦ let ⟨e, he, _⟩ := h.out x y; ⟨e, he⟩⟩
  · exact fun _ ↦ nh connected_secondCountable_baire_countableDenseHomogeneous_homogeneous
  · rintro ⟨_, _⟩
    exact nh ⟨fun x y ↦ ⟨Homeomorph.mulLeft (y * x⁻¹), by simp⟩⟩

open PolishProfiles

/-- TBE-OP-6551. Wedge the oscillating example with the complete Erdős dispersion space. -/
public theorem op6551 : PolishProfile1001110000011000001000000001111 := by
  have : HasClosedPoint CompleteErdosInfinity :=
    ⟨CompleteErdosInfinity.point, isClosed_singleton⟩
  exact join_profile completeErdosDispersion_not_rigid (fun X _ ↦ DimAtMostOneSpace X)
    (wedge_dimAtMostOne_iff.mpr ⟨dim_keep, completeErdosDispersion_dimAtMostOne⟩)

/-- TBE-OP-6550. A finite-dimensional Erdős star raises the dimension above one. -/
public theorem op6550 : PolishProfile1001110000011000001000000000111 := by
  have := FiniteErdosStar.separableSpace
  have := FiniteErdosStar.isCompletelyMetrizableSpace
  have := FiniteErdosStar.hasDispersionPoint
  have : HasClosedPoint FiniteErdosStar.Space := ⟨FiniteErdosStar.tip, isClosed_singleton⟩
  exact join_profile FiniteErdosStar.not_rigid
    (fun X _ ↦ ¬DimAtMostOneSpace X ∧ FiniteDimensionalSpace X)
    ⟨fun h ↦ FiniteErdosStar.not_dimAtMostOne (wedge_dimAtMostOne_iff.mp h).2,
      wedge_finiteDimensional_iff.mpr ⟨dimAtMostOne_finiteDimensional,
        FiniteErdosStar.finiteDimensional⟩⟩

/-- TBE-OP-6549. The countable-dimensional Erdős star gives unbounded dimension. -/
public theorem op6549 : PolishProfile1001110000011000001000000000011 := by
  have := CountableErdosStar.separableSpace
  have := CountableErdosStar.isCompletelyMetrizableSpace
  have := CountableErdosStar.hasDispersionPoint
  have : HasClosedPoint CountableErdosStar.Space := ⟨CountableErdosStar.tip, isClosed_singleton⟩
  exact join_profile CountableErdosStar.not_rigid
    (fun X _ ↦ ¬FiniteDimensionalSpace X ∧ CountableDimensionalSpace X)
    ⟨fun h ↦ CountableErdosStar.not_finiteDimensional (wedge_finiteDimensional_iff.mp h).2,
      wedge_countableDimensional_iff.mpr ⟨dimAtMostOne_secondCountable_regular_countableDimensional,
        CountableErdosStar.countableDimensional⟩⟩

end

end TopologyByExample.OpenProblems.Solutions.OscillatingFan
