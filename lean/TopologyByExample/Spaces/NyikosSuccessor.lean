/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosBlockCarriers
public import TopologyByExample.Spaces.NyikosNewSeparators
public import TopologyByExample.Theorems.Connectedness

/-!
# The Nyikos topology through a new ordinal block

The compact-open extension is transported to the actual next block carrier.
Every physical initial rectangle remains open. The new points have precisely
the prescribed compact clopen tail neighbourhoods, and each such tail contains
the designated ladder centres at all lower heights.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics

namespace SuccessorPieces

variable {a : OmegaOne} [TopologicalSpace (InitialStrip (blockCoordinate a 0))]
variable {L : Ladder (blockCoordinate a 0)} {R : ℕ → SeparationSet (blockCoordinate a 0)}
variable (P : SuccessorPieces L R)

/-- The physical coordinates of an old point or a point in the newly added block. -/
def coordinates (z : P.data.Model) : OrdinalStrip :=
  Sum.elim Subtype.val (fun j ↦ (blockCoordinate a j.1, j.2)) (P.data.pointEquiv.symm z)

/-- Old points retain their original physical coordinates. -/
@[simp]
theorem coordinates_old (x : InitialStrip (blockCoordinate a 0)) :
    P.coordinates (P.data.old x) = x.val := by
  change Sum.elim _ _ (P.data.pointEquiv.symm (P.data.pointEquiv (.inl x))) = _
  rw [P.data.pointEquiv.symm_apply_apply]
  rfl

/-- New points have the designated ordinal and height coordinates. -/
@[simp]
theorem coordinates_added (j : NewIndex) :
    P.coordinates (P.data.added j) = (blockCoordinate a j.1, j.2) := by
  change Sum.elim _ _ (P.data.pointEquiv.symm (P.data.pointEquiv (.inr j))) = _
  rw [P.data.pointEquiv.symm_apply_apply]
  rfl

/-- A new point's tail has only that new point and earlier points of no greater height. -/
theorem tail_support {j : NewIndex} {m : ℕ} {z : P.data.Model}
    (hz : z ∈ P.data.tail j m) : z = P.data.added j ∨
      ((P.coordinates z).1 < blockCoordinate a 0 ∧ (P.coordinates z).2 ≤ j.2) := by
  rcases (P.data.mem_tail_iff j m z).1 hz with h | ⟨n, _, x, rfl⟩
  · exact Or.inl h
  · exact Or.inr ⟨by simpa only [P.coordinates_old] using x.val.property,
      by simpa only [P.coordinates_old] using P.height j n x.val x.property⟩

/-- Every initial physical rectangle is open after the new block is attached. -/
theorem isOpen_rectangle
    (hrect : ∀ b k, IsOpen {x : InitialStrip (blockCoordinate a 0) |
      x.val.1 < b ∧ x.val.2 < k}) (b : OmegaOne) (k : ℕ) :
    IsOpen {z | (P.coordinates z).1 < b ∧ (P.coordinates z).2 < k} := by
  rw [isOpen_iff_mem_nhds]
  intro z hz
  obtain ⟨w, rfl⟩ := P.data.bijective_pointMap.surjective z
  rcases w with x | j
  · have hx : x.val.1 < b ∧ x.val.2 < k := by
      simpa only [Sum.elim_inl, mem_ofPred_eq, P.coordinates_old] using hz
    have hU := P.data.isOpenEmbedding_old.isOpenMap _ (hrect b k)
    refine mem_of_superset (hU.mem_nhds (mem_image_of_mem _ hx)) ?_
    rintro _ ⟨y, hy, rfl⟩
    simpa only [mem_ofPred_eq, P.coordinates_old] using hy
  · have hj : blockCoordinate a j.1 < b ∧ j.2 < k := by
      simpa only [Sum.elim_inr, mem_ofPred_eq, P.coordinates_added, Prod.fst, Prod.snd] using hz
    refine mem_of_superset
      ((P.data.isOpen_tail j 0).mem_nhds (P.data.added_mem_tail j 0)) ?_
    intro z hz
    rcases P.tail_support hz with rfl | h
    · simpa only [mem_ofPred_eq, P.coordinates_added, Prod.fst, Prod.snd] using hj
    · exact ⟨h.1.trans ((start_le_blockCoordinate a j.1).trans_lt hj.1), h.2.trans_lt hj.2⟩

/-- Every prescribed ladder centre belongs to all applicable tail neighbourhoods. -/
theorem centre_mem_tail (j : NewIndex) {m n : ℕ} (hmn : m ≤ n) (i : Fin (j.2 + 1)) :
    P.data.old (centre L ⟨(j, n), i⟩) ∈ P.data.tail j m :=
  (P.data.old_mem_tail_iff j m _).2 ⟨n, hmn, P.centres (j, n) i⟩

/-- The exact carrier identification from the completed block to the extension model. -/
def blockModelEquiv : Through a ≃ P.data.Model :=
  ((successorEquiv a).symm.trans
    ((beforeEquiv a).sumCongr (Equiv.refl NewIndex))).trans P.data.pointEquiv

/-- The topology through the new block, on its actual ordinal carrier. -/
def Space (_P : SuccessorPieces L R) := Through a

instance : TopologicalSpace P.Space :=
  TopologicalSpace.induced P.blockModelEquiv inferInstance

/-- The completed carrier is homeomorphic to the compactified-sum construction. -/
def modelHomeomorph : P.Space ≃ₜ P.data.Model :=
  (show P.Space ≃ P.data.Model from P.blockModelEquiv).toHomeomorphOfIsInducing ⟨rfl⟩

/-- Model coordinates agree exactly with the original ordinal-strip identification. -/
theorem coordinates_blockModelEquiv (x : Through a) :
    P.coordinates (P.blockModelEquiv x) = physicalEquiv x.val := by
  obtain ⟨w, rfl⟩ := (successorEquiv a).surjective x
  dsimp only [blockModelEquiv, Equiv.trans_apply]
  rw [(successorEquiv a).symm_apply_apply]
  cases w with
  | inl x =>
    change P.coordinates (P.data.old (beforeEquiv a x)) = _
    rw [P.coordinates_old]
    rfl
  | inr j =>
    change P.coordinates (P.data.added j) = _
    rw [P.coordinates_added]
    rfl

/-- The earlier physical strip includes as an open subspace with its original topology. -/
def oldInclusion (x : InitialStrip (blockCoordinate a 0)) : P.Space :=
  oldPoint a ((beforeEquiv a).symm x)

/-- The new-block model sends the old strip inclusion to the original embedding. -/
@[simp]
theorem modelHomeomorph_old (x : InitialStrip (blockCoordinate a 0)) :
    P.modelHomeomorph (P.oldInclusion x) = P.data.old x := by
  change P.data.pointEquiv
    (((beforeEquiv a).sumCongr (Equiv.refl NewIndex))
      ((successorEquiv a).symm (successorEquiv a (.inl ((beforeEquiv a).symm x))))) = _
  rw [(successorEquiv a).symm_apply_apply]
  simp only [Equiv.sumCongr_apply, Sum.map_inl, (beforeEquiv a).apply_symm_apply]
  rfl

/-- The earlier stage remains exactly the same open subspace. -/
theorem isOpenEmbedding_oldInclusion : IsOpenEmbedding P.oldInclusion := by
  apply P.modelHomeomorph.isOpenEmbedding.of_comp
  simpa only [Function.comp_def, P.modelHomeomorph_old] using P.data.isOpenEmbedding_old

/-- The completed block is Hausdorff when the earlier stage is Hausdorff. -/
instance [T2Space (InitialStrip (blockCoordinate a 0))] : T2Space P.Space := by
  let := P.data.t2Space_model
  exact P.modelHomeomorph.isEmbedding.t2Space

/-- The completed block is first countable when the earlier stage is first countable. -/
instance [FirstCountableTopology (InitialStrip (blockCoordinate a 0))] :
    FirstCountableTopology P.Space := by
  let := P.data.firstCountable_model
  exact P.modelHomeomorph.isEmbedding.firstCountableTopology

/-- Local compactness is retained by the exact carrier transport. -/
instance [T2Space (InitialStrip (blockCoordinate a 0))]
    [WeaklyLocallyCompactSpace (InitialStrip (blockCoordinate a 0))] :
    LocallyCompactSpace P.Space := by
  let := P.data.locallyCompact_model
  exact P.modelHomeomorph.isOpenEmbedding.locallyCompactSpace

/-- The new topology retains a clopen basis. -/
instance [T2Space (InitialStrip (blockCoordinate a 0))]
    [WeaklyLocallyCompactSpace (InitialStrip (blockCoordinate a 0))]
    [ZeroDimensionalSpace (InitialStrip (blockCoordinate a 0))] : ZeroDimensionalSpace P.Space := by
  let := P.data.zeroDimensional_model
  exact zeroDimensionalSpace_of_isInducing P.modelHomeomorph.isInducing

end SuccessorPieces

end TopologyByExample.NyikosDowker
