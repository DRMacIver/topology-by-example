/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosRecordExtension

/-!
# The completed successor stage and its local invariants

One simultaneous attachment determines the actual topology, new neighbourhoods
and separation records of a completed block. The local stage invariants are
verified here directly from that construction.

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

/-- A new point is sent to its designated sequence limit by the exact model identification. -/
@[simp]
theorem modelHomeomorph_new (j : NewIndex) :
    P.modelHomeomorph (show P.Space from newPoint a j) = P.data.added j := by
  apply P.injective_modelPoint
  rw [P.modelPoint_modelHomeomorph, P.modelPoint_added]
  rfl

/-- The new-point neighbourhood as a fixed subset of the final carrier. -/
def neighbourhood (j : NewIndex) (n : ℕ) : Set Point := P.modelPoint '' P.data.tail j n

/-- Restriction of a fixed neighbourhood agrees exactly with the model tail. -/
theorem neighbourhood_trace (j : NewIndex) (n : ℕ) :
    (fun x : P.Space ↦ x.val) ⁻¹' P.neighbourhood j n =
      P.modelHomeomorph ⁻¹' P.data.tail j n := by
  ext x
  change x.val ∈ P.modelPoint '' P.data.tail j n ↔ _
  rw [← P.modelPoint_modelHomeomorph x, P.injective_modelPoint.mem_set_image]
  rfl

/-- The fixed tail sets give the required countable neighbourhood basis at a new point. -/
theorem hasBasis_neighbourhood (j : NewIndex) :
    (𝓝 (show P.Space from newPoint a j)).HasBasis (fun _ : ℕ ↦ True)
      (fun n ↦ (fun x : P.Space ↦ x.val) ⁻¹' P.neighbourhood j n) := by
  simp_rw [P.neighbourhood_trace]
  have hb := (P.data.hasBasis_nhds_added j).comap P.modelHomeomorph
  have he := P.modelHomeomorph.nhds_eq_comap (show P.Space from newPoint a j)
  rw [P.modelHomeomorph_new] at he
  exact he.symm ▸ hb

/-- The fixed neighbourhoods have exactly the original first-coordinate and height support. -/
theorem neighbourhood_support (j : NewIndex) (n : ℕ) {x : Point}
    (hx : x ∈ P.neighbourhood j n) : x = (a, j) ∨ (x.1 < a ∧ x.2.2 ≤ j.2) := by
  obtain ⟨z, hz, rfl⟩ := hx
  rcases P.tail_support hz with rfl | hz
  · exact Or.inl (P.modelPoint_added j)
  · have he : physicalEquiv (P.modelPoint z) = P.coordinates z :=
      physicalEquiv.apply_symm_apply _
    have hfirst : blockCoordinate (P.modelPoint z).1 (P.modelPoint z).2.1 <
        blockCoordinate a 0 := by
      change (physicalEquiv (P.modelPoint z)).1 < _
      rw [he]
      exact hz.1
    refine Or.inr ⟨(blockCoordinate_lt_start_iff _ _ _).1 hfirst, ?_⟩
    change (physicalEquiv (P.modelPoint z)).2 ≤ j.2
    rw [he]
    exact hz.2

/-- The new deleted-rectangle record is valid on the actual completed carrier. -/
theorem valid_gRecord_stage
    (hopen : ∀ n, IsOpen {x : InitialStrip (blockCoordinate a 0) | x.val.2 < n}) (k : ℕ) :
    (P.gRecord k).Valid (fun x : P.Space ↦ x.val) := by
  simpa only [Function.comp_def, P.modelPoint_modelHomeomorph] using
    (P.valid_gRecord_model hopen k).preimage P.modelHomeomorph.continuous

end SuccessorPieces

namespace Attachment

variable {a : OmegaOne} [TopologicalSpace (InitialStrip (blockCoordinate a 0))]
variable {ι : Type*} {L : Ladder (blockCoordinate a 0)}
variable {A : Set (InitialStrip (blockCoordinate a 0))}
variable {old : ι → SeparationSet (blockCoordinate a 0)} (T : Attachment L A old)

/-- The complete new block, its actual neighbourhoods and its newly chosen fixed records. -/
def stageDatum : StageDatum a where
  topology := inferInstanceAs (TopologicalSpace T.pieces.Space)
  record := Sum.elim (fun _ ↦ Record.ofSeparationSet T.separators.z)
    (Sum.elim (fun k ↦ Record.ofSeparationSet (T.separators.w k)) T.pieces.gRecord)
  neighbourhood := T.pieces.neighbourhood

/-- All new separation records are valid in the completed topology. -/
theorem stage_record_valid
    (hrect : ∀ b k, IsOpen {x : InitialStrip (blockCoordinate a 0) |
      x.val.1 < b ∧ x.val.2 < k}) (i : BookIndex) :
    (T.stageDatum.record i).Valid T.stageDatum.point := by
  rcases i with ⟨⟩ | (k | k)
  · change (Record.ofSeparationSet T.separators.z).Valid (fun x : T.pieces.Space ↦ x.val)
    obtain ⟨m, hm⟩ := T.z_occurs
    apply T.pieces.valid_stage_record _ T.separators.z.below m
    · rw [Record.ofSeparationSet_preimage, hm]
    · change T.separators.z.cut = _
      rw [hm]
  · change (Record.ofSeparationSet (T.separators.w k)).Valid
      (fun x : T.pieces.Space ↦ x.val)
    obtain ⟨m, hm⟩ := T.w_occurs k
    apply T.pieces.valid_stage_record _ (T.separators.w k).below m
    · rw [Record.ofSeparationSet_preimage, hm]
    · change (T.separators.w k).cut = _
      rw [hm]
  · exact T.pieces.valid_gRecord_stage (isOpen_height_lt hrect) k

/-- The actual successor stage satisfies all local topological and bookkeeping invariants. -/
theorem stageDatum_localGood [T2Space (InitialStrip (blockCoordinate a 0))]
    [FirstCountableTopology (InitialStrip (blockCoordinate a 0))]
    [WeaklyLocallyCompactSpace (InitialStrip (blockCoordinate a 0))]
    [ZeroDimensionalSpace (InitialStrip (blockCoordinate a 0))]
    (hrect : ∀ b k, IsOpen {x : InitialStrip (blockCoordinate a 0) |
      x.val.1 < b ∧ x.val.2 < k}) : T.stageDatum.LocalGood := by
  refine {
    firstCountable := inferInstanceAs (FirstCountableTopology T.pieces.Space)
    hausdorff := inferInstanceAs (T2Space T.pieces.Space)
    locallyCompact := inferInstanceAs (LocallyCompactSpace T.pieces.Space)
    zeroDimensional := inferInstanceAs (ZeroDimensionalSpace T.pieces.Space)
    rectangles := ?_
    record_valid := T.stage_record_valid hrect
    record_bound := ?_
    z_cut := T.separators.z_cut
    w_cut := T.separators.w_cut
    g_cut := fun _ ↦ rfl
    w_height := ?_
    g_contains := ?_
    basis := T.pieces.hasBasis_neighbourhood
    compact := ?_
    clopen := ?_
    support := fun j n _ hx ↦ T.pieces.neighbourhood_support j n hx }
  · intro b k
    have hO := (T.pieces.isOpen_rectangle hrect b k).preimage T.pieces.modelHomeomorph.continuous
    change IsOpen {x : T.pieces.Space | (physicalEquiv x.val).1 < b ∧ x.val.2.2 < k}
    have he : {x : T.pieces.Space | (physicalEquiv x.val).1 < b ∧ x.val.2.2 < k} =
        T.pieces.modelHomeomorph ⁻¹'
          {z | (T.pieces.coordinates z).1 < b ∧ (T.pieces.coordinates z).2 < k} := by
      ext x
      change _ ↔ (T.pieces.coordinates (T.pieces.blockModelEquiv x)).1 < b ∧
        (T.pieces.coordinates (T.pieces.blockModelEquiv x)).2 < k
      exact Iff.of_eq (congrArg (fun q : OrdinalStrip ↦ q.1 < b ∧ q.2 < k)
        (T.pieces.coordinates_blockModelEquiv (show Through a from x)).symm)
    rw [he]
    exact hO
  · rintro (⟨⟩ | (k | k))
    · exact T.separators.z.below.le
    · exact (T.separators.w k).below.le
    · exact le_rfl
  · intro k x hx
    obtain ⟨y, hy, he⟩ := hx
    have hh := T.separators.w_height k hy
    have heq : y.val.2 = x.2.2 := congrArg Prod.snd he
    change x.2.2 < k
    exact heq ▸ hh
  · intro k x hx
    refine ⟨T.pieces.data.old (beforeEquiv a x), ?_, ?_⟩
    · exact T.pieces.data.old_mem_separator_of_le (fun y ↦ y.val.2) Prod.snd
        T.pieces.height k hx
    · rw [T.pieces.modelPoint_old]
      exact physicalEquiv.symm_apply_apply x.val
  · intro j n
    change IsCompact ((fun x : T.pieces.Space ↦ x.val) ⁻¹' T.pieces.neighbourhood j n)
    rw [T.pieces.neighbourhood_trace]
    exact T.pieces.modelHomeomorph.isCompact_preimage.2 (T.pieces.data.isCompact_tail j n)
  · intro j n
    change IsClopen ((fun x : T.pieces.Space ↦ x.val) ⁻¹' T.pieces.neighbourhood j n)
    rw [T.pieces.neighbourhood_trace]
    exact (T.pieces.data.isClopen_tail j n).preimage T.pieces.modelHomeomorph.continuous

end Attachment

end TopologyByExample.NyikosDowker
