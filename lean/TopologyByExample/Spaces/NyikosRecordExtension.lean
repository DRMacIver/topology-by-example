/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosChoice

/-!
# Fixed records in a successor topology

The model point map identifies exactly the points of the completed block.
Every bounded earlier record on the avoidance list retains its validity on
that carrier. The new deleted-rectangle separator likewise defines a bounded
record on the same final set of points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.NyikosDowker.SuccessorPieces

open OrdinalCombinatorics

variable {a : OmegaOne} [TopologicalSpace (InitialStrip (blockCoordinate a 0))]
variable {L : Ladder (blockCoordinate a 0)} {R : ℕ → SeparationSet (blockCoordinate a 0)}
variable (P : SuccessorPieces L R)

/-- The point of the original carrier represented by a point in the extension model. -/
def modelPoint (z : P.data.Model) : Point := physicalEquiv.symm (P.coordinates z)

/-- The model point agrees with the exact completed-block carrier identification. -/
theorem modelPoint_eq (z : P.data.Model) :
    P.modelPoint z = (P.blockModelEquiv.symm z).val := by
  have he := P.coordinates_blockModelEquiv (P.blockModelEquiv.symm z)
  rw [P.blockModelEquiv.apply_symm_apply] at he
  simpa only [modelPoint, physicalEquiv.symm_apply_apply] using congrArg physicalEquiv.symm he

/-- Distinct model points represent distinct points of the original carrier. -/
theorem injective_modelPoint : Function.Injective P.modelPoint := by
  intro x y hxy
  apply P.blockModelEquiv.symm.injective
  apply Subtype.ext
  simpa only [P.modelPoint_eq] using hxy

/-- The original point of a point in the transported completed stage is unchanged. -/
@[simp]
theorem modelPoint_modelHomeomorph (x : P.Space) :
    P.modelPoint (P.modelHomeomorph x) = x.val := by
  rw [P.modelPoint_eq]
  exact congrArg Subtype.val (P.blockModelEquiv.symm_apply_apply x)

/-- An old model point is the original earlier physical-strip point. -/
@[simp]
theorem modelPoint_old (x : InitialStrip (blockCoordinate a 0)) :
    P.modelPoint (P.data.old x) = Record.physicalPoint x := by
  simp only [modelPoint, P.coordinates_old, Record.physicalPoint]

/-- A newly added model point is the designated point of the new block. -/
@[simp]
theorem modelPoint_added (j : NewIndex) : P.modelPoint (P.data.added j) = (a, j) := by
  apply physicalEquiv.injective
  simp only [modelPoint, physicalEquiv.apply_symm_apply, P.coordinates_added]
  rfl

/-- Model heights are the actual vertical coordinates of the original points. -/
theorem modelPoint_height (z : P.data.Model) :
    (P.modelPoint z).2.2 = P.data.height (fun x ↦ x.val.2) Prod.snd z := by
  obtain ⟨w, rfl⟩ := P.data.bijective_pointMap.surjective z
  cases w with
  | inl x =>
    simp only [Sum.elim_inl, P.modelPoint_old, P.data.height_old]
    exact congrArg Prod.snd (physicalEquiv.apply_symm_apply x.val)
  | inr j => simp only [Sum.elim_inr, P.modelPoint_added, P.data.height_added]

/-- An earlier bounded fixed record contains exactly its old points in the extension model. -/
theorem record_preimage (r : Record) (hr : r.bound < blockCoordinate a 0) :
    P.modelPoint ⁻¹' r.carrier = P.data.old '' (Record.physicalPoint ⁻¹' r.carrier) := by
  ext z
  obtain ⟨w, rfl⟩ := P.data.bijective_pointMap.surjective z
  cases w with
  | inl x =>
    simp only [Sum.elim_inl, mem_preimage, P.modelPoint_old, P.data.old_mem_image]
  | inr j =>
    change P.modelPoint (P.data.added j) ∈ r.carrier ↔ _
    rw [P.modelPoint_added]
    have hj : (a, j) ∉ r.carrier := by
      intro h
      have hb := (r.support (a, j) h).trans hr
      exact (not_lt_of_ge (start_le_blockCoordinate a j.1)) hb
    exact iff_of_false hj (P.data.added_notMem_image _ j)

/-- Any earlier record represented in the finite-avoidance list remains valid in the model. -/
theorem valid_model_record (r : Record) (hr : r.bound < blockCoordinate a 0)
    (m : ℕ) (hcarrier : Record.physicalPoint ⁻¹' r.carrier = (R m).carrier)
    (hcut : r.cut = (R m).cut) : r.Valid P.modelPoint := by
  have he : P.modelPoint ⁻¹' r.carrier = P.data.old '' (R m).carrier := by
    rw [P.record_preimage r hr, hcarrier]
  constructor
  · rw [he]
    exact P.data.isOpenEmbedding_old.isOpenMap _ (R m).isOpen
  · cases hc : r.cut with
    | none =>
      rw [he]
      exact (P.isClopen_old_image (hcut.symm.trans hc)).isClosed
    | some k =>
      have hmc : (R m).cut = some k := hcut.symm.trans hc
      have hcompl : IsOpen {x | x.val.2 < k ∧ x ∉ (R m).carrier} := by
        simpa only [hmc] using (R m).closed
      have hO := P.data.isOpen_height_sdiff_old_image (fun x ↦ x.val.2) Prod.snd
        hcompl P.height (fun j hj ↦ P.avoids m j (by
          simpa [SeparationSet.relevant, hmc] using hj))
      have hmem (z : P.data.Model) : P.modelPoint z ∈ r.carrier ↔
          z ∈ P.data.old '' (R m).carrier := by
        change z ∈ P.modelPoint ⁻¹' r.carrier ↔ _
        rw [he]
      simpa only [P.modelPoint_height, hmem] using hO

/-- The same fixed record is valid in the actual completed ordinal carrier. -/
theorem valid_stage_record (r : Record) (hr : r.bound < blockCoordinate a 0)
    (m : ℕ) (hcarrier : Record.physicalPoint ⁻¹' r.carrier = (R m).carrier)
    (hcut : r.cut = (R m).cut) : r.Valid (fun x : P.Space ↦ x.val) := by
  simpa only [Function.comp_def, P.modelPoint_modelHomeomorph] using
    (P.valid_model_record r hr m hcarrier hcut).preimage P.modelHomeomorph.continuous

/-- The new `G` separator is a fixed record with bound at the beginning of the new block. -/
def gRecord (k : ℕ) : Record where
  carrier := P.modelPoint '' P.data.separator Prod.snd k
  bound := blockCoordinate a 0
  support := by
    rintro _ ⟨z, hz, rfl⟩
    obtain ⟨x, rfl⟩ := P.data.separator_subset_old Prod.snd k hz
    simpa only [P.modelPoint_old, Record.physicalPoint, physicalEquiv.apply_symm_apply]
      using x.property
  cut := some k

/-- The new `G` record has open complement below its designated height. -/
theorem valid_gRecord_model
    (hopen : ∀ n, IsOpen {x : InitialStrip (blockCoordinate a 0) | x.val.2 < n})
    (k : ℕ) : (P.gRecord k).Valid P.modelPoint := by
  have he : P.modelPoint ⁻¹' (P.gRecord k).carrier = P.data.separator Prod.snd k :=
    preimage_image_eq _ P.injective_modelPoint
  constructor
  · rw [he]
    exact P.data.isOpen_separator Prod.snd k
  · change IsOpen {z | (P.modelPoint z).2.2 < k ∧ P.modelPoint z ∉ (P.gRecord k).carrier}
    have hmem (z : P.data.Model) :
        P.modelPoint z ∈ (P.gRecord k).carrier ↔ z ∈ P.data.separator Prod.snd k := by
      change z ∈ P.modelPoint ⁻¹' (P.gRecord k).carrier ↔ _
      rw [he]
    simp_rw [P.modelPoint_height, hmem]
    have hcl := (P.data.isClopen_separator_trace (fun x ↦ x.val.2) Prod.snd k).isClosed
    have hU := P.data.isOpen_height_lt (fun x ↦ x.val.2) Prod.snd hopen P.height k
    have himage : {z | P.data.height (fun x ↦ x.val.2) Prod.snd z < k ∧
        z ∉ P.data.separator Prod.snd k} =
        Subtype.val '' ({z : {z | P.data.height (fun x ↦ x.val.2) Prod.snd z < k} |
          z.val ∈ P.data.separator Prod.snd k}ᶜ) := by
      ext z
      constructor
      · intro hz
        exact ⟨⟨z, hz.1⟩, hz.2, rfl⟩
      · rintro ⟨z, hz, rfl⟩
        exact ⟨z.property, hz⟩
    rw [himage]
    exact hU.isOpenEmbedding_subtypeVal.isOpenMap _ hcl.isOpen_compl

end TopologyByExample.NyikosDowker.SuccessorPieces
