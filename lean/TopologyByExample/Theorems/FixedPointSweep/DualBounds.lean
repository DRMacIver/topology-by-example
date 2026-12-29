/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Flag
public import TopologyByExample.Theorems.FixedPointSweep.Cone

/-!
# Compact dual blocks of complementary dimension

Every new vertex of a flag raises the dimension of the face by
at least one. Thus the dual block of a p-dimensional rectangle
lies in a finite union of flats of dimension at most m−p.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Tiling

variable {m : ℕ} {P : Tiling m} {A B C : Panel m} {x : V m}

/-- Proper faces of a specified rectangle. -/
def smaller (P : Tiling m) (B : Panel m) :=
  {C ∈ P.faces | C.region ⊆ B.region ∧ C ≠ B}

theorem finite_smaller (P : Tiling m) (B : Panel m) : (P.smaller B).Finite :=
  P.finite.subset fun _ h ↦ h.1

theorem smaller_dim (hb : B ∈ P.faces) (hc : C ∈ P.smaller B) : C.dim < B.dim :=
  (proper hc.1 hb hc.2.1 hc.2.2).1

theorem flags_eq (hb : B ∈ P.faces) (A : Panel m) :
    {z | P.Flag A B z} = {z | A = B ∧ z = B.ctr} ∪
      ⋃ C ∈ P.smaller B, cone B.ctr {z | P.Flag A C z} := by
  ext z
  constructor
  · intro h
    change P.Flag A B z at h
    cases h with
    | point => exact Or.inl ⟨rfl, rfl⟩
    | @step C _ y t prev _ hs hn ht =>
      exact Or.inr (mem_iUnion₂.mpr ⟨C, ⟨prev.last, hs, hn⟩, (t, y), ⟨ht, prev⟩, rfl⟩)
  · rintro (⟨rfl, rfl⟩ | h)
    · exact Flag.point hb
    · obtain ⟨C, hc, ⟨t, y⟩, ⟨ht, prev⟩, rfl⟩ := mem_iUnion₂.mp h
      exact Flag.step prev hb hc.2.1 hc.2.2 ht

theorem flags_compact {B : Panel m} (A : Panel m) (hb : B ∈ P.faces) :
    IsCompact {z | P.Flag A B z} := by
  rw [flags_eq hb]
  have hf : {z | A = B ∧ z = B.ctr}.Finite :=
    (finite_singleton B.ctr).subset fun _ h ↦ h.2
  exact hf.isCompact.union (Set.Finite.isCompact_biUnion (P.finite_smaller B)
    fun C hc ↦ compact_cone _ (flags_compact A hc.1))
termination_by B.dim
decreasing_by exact smaller_dim hb hc

theorem flags_flats {B : Panel m} (A : Panel m) (hb : B ∈ P.faces) :
    OnFlats (B.dim - A.dim) {z | P.Flag A B z} := by
  rw [flags_eq hb]
  have hf : {z | A = B ∧ z = B.ctr}.Finite :=
    (finite_singleton B.ctr).subset fun _ h ↦ h.2
  refine (OnFlats.of_finite _ hf).union (OnFlats.biUnion (P.finite_smaller B) ?_)
  intro C hc
  by_cases hd : A.dim ≤ C.dim
  · have := smaller_dim hb hc
    exact (flats_cone _ (flags_flats A hc.1)).mono_dim (by omega)
  · have h : {z | P.Flag A C z} = ∅ := Set.eq_empty_of_forall_notMem
      fun _ hz ↦ hd (Panel.dim_mono (Flag.sub hz))
    simp only [h, cone, prod_empty, image_empty]
    exact OnFlats.empty _
termination_by B.dim
decreasing_by exact smaller_dim hb hc

theorem dual_eq (P : Tiling m) (A : Panel m) :
    P.dual A = ⋃ B ∈ P.faces, {z | P.Flag A B z} := by
  ext z
  constructor
  · rintro ⟨B, h⟩
    exact mem_iUnion₂.mpr ⟨B, h.last, h⟩
  · intro h
    obtain ⟨B, _, h⟩ := mem_iUnion₂.mp h
    exact ⟨B, h⟩

theorem dual_compact (P : Tiling m) (A : Panel m) : IsCompact (P.dual A) := by
  rw [dual_eq]
  exact Set.Finite.isCompact_biUnion P.finite fun _ hb ↦ flags_compact A hb

theorem dual_flats (P : Tiling m) (A : Panel m) : OnFlats (m - A.dim) (P.dual A) := by
  rw [dual_eq]
  exact OnFlats.biUnion P.finite fun B hb ↦
    (flags_flats A hb).mono_dim (Nat.sub_le_sub_right B.dim_le _)

end Tiling

end TopologyByExample.FixedPointIndex.Sweep
