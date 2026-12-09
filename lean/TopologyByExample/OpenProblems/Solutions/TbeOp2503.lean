/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.DimTools.Cosmic
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.DimTools.Separation

/-!
# TBE-OP-2503: a hereditarily normal space with `dim = 1` that is not a union of two
zero-dimensional subspaces

We prove `Opit2Ch57To70.ChatyrkoHereditarilyNormalFiniteDimNotDimPlusOneZeroDim`, recorded from
V. A. Chatyrko's problem list in *Open Problems in Topology II* (2007), Chapter 57, Question 12.
That page was not read: whether the statement records the question as asked (which dimension
function is meant for `X` and for the pieces, "hereditarily normal", any set-theoretic
qualifier) has not been checked against the source. What is proved is the statement as written:
there are a completely normal `T₁` space `X` and a natural number `d ≥ 1` with `dim X = d`
(`dim X ≤ d` and not `dim X ≤ d - 1`, for the Čech–Lebesgue covering dimension) such that, for
every cover of `X` by `d + 1` subsets, some member has covering dimension greater than `0` as a
subspace. Here `d` is existentially quantified and the witness has `d = 1`; nothing is proved
about larger `d`. Since `X` is completely normal, every subspace is normal, so the covering
dimension of the pieces is the usual one.

The witness is the cosmic space of M. G. Charalambous (*Resolving a question of
Arkhangel'skiĭ's*, Fund. Math. 192 (2006) 67–76), formalized in `TbeOp1242`: it is regular,
completely normal and hereditarily Lindelöf, with `dim = 1` and `Ind = 2`. The reduction is
`largeInductiveDimLe_one_of_union_two`: in a completely normal, regular, hereditarily Lindelöf
space, a union `S₀ ∪ S₁` of two subspaces of covering dimension `0` has `Ind ≤ 1`. This is the
case `0 + 0 + 1` of the Urysohn inequality `Ind (A ∪ B) ≤ Ind A + Ind B + 1`; here it is derived
from the separation lemma `TbeOp1242.largeInductiveDimLe_succ_of_closed_disjoint` with `Z = S₀`,
since a closed set disjoint from `S₀` is a closed subspace of `S₁`, hence has covering dimension
`0` and so `Ind = 0`.

Charalambous remarks that cosmic spaces satisfy the Urysohn inequality but does not state this
consequence, and no published source stating it was found; the short argument above is our own
and is not claimed as new (it may well be known).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.TbeOp1242

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2503

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A closed set contained in a subspace of covering dimension `0` has covering dimension `0`. -/
theorem coveringDimLe_zero_of_isClosed_subset {S F : Set X}
    (hS : OpenProblems.CoveringDimLe 0 S) (hF : IsClosed F) (hFS : F ⊆ S) :
    OpenProblems.CoveringDimLe 0 F := by
  have h : OpenProblems.CoveringDimLe 0 ((Subtype.val : S → X) ⁻¹' F) :=
    coveringDimLe_subspace_of_isClosed hS (hF.preimage continuous_subtypeVal)
  have himg : Subtype.val '' ((Subtype.val : S → X) ⁻¹' F) = F := by
    rw [Subtype.image_preimage_coe, inter_eq_right.2 hFS]
  have e := subspaceImageHomeomorph S ((Subtype.val : S → X) ⁻¹' F)
  rw [himg] at e
  exact coveringDimLe_of_homeomorph e h

/-- In a completely normal, regular, hereditarily Lindelöf space, a union of two subspaces of
covering dimension `0` has large inductive dimension at most `1`. -/
theorem largeInductiveDimLe_one_of_union_two [CompletelyNormalSpace X] [RegularSpace X]
    [HereditarilyLindelofSpace X] {S₀ S₁ : Set X} (hcov : S₀ ∪ S₁ = univ)
    (h₀ : OpenProblems.CoveringDimLe 0 S₀) (h₁ : OpenProblems.CoveringDimLe 0 S₁) :
    LargeInductiveDimLe 1 X := by
  have : ZeroDimensionalSpace S₀ :=
    zeroDimensionalSpace_of_largeInductiveDimLe_zero
      (largeInductiveDimLe_zero_of_coveringDimLe_zero h₀)
  refine largeInductiveDimLe_succ_of_closed_disjoint (n := 0) S₀ fun F hF hFZ ↦ ?_
  have hFS : F ⊆ S₁ := fun x hx ↦ by
    have hx' : x ∈ S₀ ∪ S₁ := hcov ▸ mem_univ x
    exact hx'.resolve_left fun h ↦ hFZ.notMem_of_mem_left hx h
  exact largeInductiveDimLe_zero_of_coveringDimLe_zero
    (coveringDimLe_zero_of_isClosed_subset h₁ hF hFS)

/-- Reduction of TBE-OP-2503: a completely normal, regular, hereditarily Lindelöf `T₁` space with
`dim X ≤ 1`, `dim X ≠ 0` and `Ind X > 1` witnesses the statement (with `d = 1`). -/
theorem chatyrkoHereditarilyNormalFiniteDimNotDimPlusOneZeroDim_of (X : Type)
    [TopologicalSpace X] [CompletelyNormalSpace X] [RegularSpace X] [HereditarilyLindelofSpace X]
    [T1Space X] (h1 : OpenProblems.CoveringDimLe 1 X) (h0 : ¬ OpenProblems.CoveringDimLe 0 X)
    (hInd : ¬ LargeInductiveDimLe 1 X) :
    Opit2Ch57To70.ChatyrkoHereditarilyNormalFiniteDimNotDimPlusOneZeroDim := by
  refine ⟨X, inferInstance, 1, inferInstance, inferInstance, le_rfl, h1, h0, fun S hS ↦ ?_⟩
  by_contra! hall
  refine hInd (largeInductiveDimLe_one_of_union_two (S₀ := S 0) (S₁ := S 1) ?_ (hall 0) (hall 1))
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hS ▸ mem_univ x : x ∈ ⋃ i, S i)
  fin_cases i
  · exact Or.inl hi
  · exact Or.inr hi

/-- The statement of TBE-OP-1242 (a cosmic space with `dim = 1` and `ind = Ind = 2`) implies the
statement of TBE-OP-2503. -/
theorem chatyrkoHereditarilyNormalFiniteDimNotDimPlusOneZeroDim_of_delistathisWatson
    (h : RecentProgress2.DelistathisWatsonZfcCosmicSpaceDimOneIndTwo) :
    Opit2Ch57To70.ChatyrkoHereditarilyNormalFiniteDimNotDimPlusOneZeroDim := by
  obtain ⟨X, _, hX, h1, h0, -, -, -, hInd⟩ := h
  have := hX.1
  have := hX.2.1
  have := completelyNormalSpace_of_isCosmicSpace hX
  have := hereditarilyLindelofSpace_of_isCosmicSpace hX
  exact chatyrkoHereditarilyNormalFiniteDimNotDimPlusOneZeroDim_of X h1 h0 hInd

/-- **TBE-OP-2503** (with `d = 1`): Charalambous's cosmic space is a completely normal `T₁` space
with `dim = 1` that is not the union of two subspaces of covering dimension `0`. -/
theorem proved : Opit2Ch57To70.ChatyrkoHereditarilyNormalFiniteDimNotDimPlusOneZeroDim :=
  chatyrkoHereditarilyNormalFiniteDimNotDimPlusOneZeroDim_of_delistathisWatson TbeOp1242.proved

end TopologyByExample.OpenProblems.Solutions.TbeOp2503
