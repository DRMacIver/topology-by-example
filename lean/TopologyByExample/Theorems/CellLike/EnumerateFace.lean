/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.PosetFaces
import Mathlib.Data.Finset.Sort
import Mathlib.Order.WellFounded

/-!
# Strict enumerations of finite chains

A chain in a partial order admits a unique strictly
increasing enumeration. We use the induced linear order
on the subtype for existence.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.CellLike

namespace Flags

variable {P : Type} [PartialOrder P] {s : Finset P} {n : ℕ}

theorem Face.enumerate (hs : Face s) (hc : s.card = n) :
    ∃ a : Fin n →o P, StrictMono a ∧ vertices a = s := by
  classical
  let _ : LinearOrder s :=
    { (inferInstance : PartialOrder s) with
      le_total := fun a b ↦ hs a a.property b b.property
      toDecidableLE := fun _ _ ↦ Classical.propDecidable _ }
  let e := Fintype.orderIsoFinOfCardEq s ((Fintype.card_coe _).trans hc)
  let a : Fin n →o P := ⟨fun i ↦ (e i).val, fun _ _ h ↦ e.monotone h⟩
  refine ⟨a, fun _ _ h ↦ e.strictMono h, ?_⟩
  ext p
  rw [mem_vertices]
  constructor
  · rintro ⟨i, rfl⟩
    exact (e i).property
  · intro hp
    exact ⟨e.symm ⟨p, hp⟩, congrArg Subtype.val (e.apply_symm_apply _)⟩

theorem vertices_card {a : Fin n → P} (ha : StrictMono a) : (vertices a).card = n := by
  classical
  rw [vertices, Finset.card_image_of_injective _ ha.injective, Finset.card_univ,
    Fintype.card_fin]

theorem strict_unique {a b : Fin n →o P} (ha : StrictMono a) (hb : StrictMono b)
    (h : vertices a ⊆ vertices b) : a = b := by
  have he := Finset.eq_of_subset_of_card_le h (by rw [vertices_card ha, vertices_card hb])
  have er : Set.range a = Set.range b := by
    ext p
    exact (mem_vertices (x := a) (p := p)).symm.trans
      ((he ▸ Iff.rfl : p ∈ vertices a ↔ p ∈ vertices b).trans mem_vertices)
  exact OrderHom.ext _ _ ((ha.range_inj_of_wellFoundedLT hb).mp er)

end Flags

end TopologyByExample.CellLike
