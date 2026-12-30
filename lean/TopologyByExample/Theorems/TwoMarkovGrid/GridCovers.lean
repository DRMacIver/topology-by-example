/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Thinning an array of rows and points

Suppose that any infinite collection of rows admits an infinite
locally finite subcollection. Assume the same of the points on
each row. There are open covers which can only hit finitely many
of the selected rows per member, or finitely many selected points
on each of these rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X] {ι κ : Type*}

/-- Every infinite subfamily has an infinite locally finite subfamily. -/
def HasLocallyFiniteThinnings (S : ι → Set X) : Prop :=
  ∀ I : Set ι, I.Infinite → ∃ J ⊆ I, J.Infinite ∧
    ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ {i ∈ J | (U ∩ S i).Nonempty}.Finite

/-- Rows admitting locally finite thinnings, each carrying points
which also admit locally finite thinnings. -/
structure ThinGrid (x : ι → κ → X) : Prop where
  /-- Thinning the rows. -/
  rows : HasLocallyFiniteThinnings fun i ↦ range (x i)
  /-- Thinning the points of a row. -/
  points : ∀ i, HasLocallyFiniteThinnings fun j ↦ {x i j}

namespace ThinGrid

variable {x : ι → κ → X}

/-- A legal open cover for the point game. -/
abbrev Move (X : Type*) [TopologicalSpace X] := {A : Set (Set X) // Legal .point A}

/-- The set covered by a legal finite response. -/
def Response (A : Move X) (T : Set X) : Prop :=
  ∃ W ⊆ A.val, W.Finite ∧ T = ⋃₀ W

private theorem open_move [Nonempty X] (P : Set X → Prop)
    (h : ∀ x : X, ∃ U, IsOpen U ∧ x ∈ U ∧ P U) :
    ∃ A : Move X, ∀ U ∈ A.val, P U := by
  let A := {U : Set X | IsOpen U ∧ P U}
  obtain ⟨U,hu,-,hp⟩ := h (Classical.arbitrary X)
  have ha : Legal .point A := by
    refine ⟨⟨U,hu,hp⟩,fun _ hv ↦ hv.1,fun hn ↦ (hn rfl).elim,?_⟩
    rintro _ ⟨x,rfl⟩
    obtain ⟨V,hv,hx,hm⟩ := h x
    exact ⟨V,⟨hv,hm⟩,singleton_subset_iff.mpr hx⟩
  exact ⟨⟨A,ha⟩,fun _ hv ↦ hv.2⟩

/-- On a locally finite family of rows every finite response to a
suitable cover meets just finitely many of those rows. -/
theorem row_move [Nonempty X] {J : Set ι}
    (hl : ∀ y : X, ∃ U : Set X, IsOpen U ∧ y ∈ U ∧
      {i ∈ J | (U ∩ range (x i)).Nonempty}.Finite) :
    ∃ A : Move X, ∀ T, Response A T → {i ∈ J | ∃ j, x i j ∈ T}.Finite := by
  obtain ⟨A,ha⟩ := open_move _ hl
  refine ⟨A,?_⟩
  rintro _ ⟨W,hw,hf,rfl⟩
  refine (hf.biUnion fun U hu ↦ ha U (hw hu)).subset ?_
  rintro i ⟨hi,j,hj⟩
  obtain ⟨U,hu,hx⟩ := mem_sUnion.mp hj
  exact mem_iUnion₂.mpr ⟨U,hu,hi,_,hx,mem_range_self j⟩

/-- If the selected rows form a locally finite family, then
simultaneously thin any infinite selections on all those rows.
No finite reply to the resulting cover covers any of the initial
selections. -/
theorem point_move [Nonempty X] (h : ThinGrid x) {J : Set ι}
    (hl : ∀ y : X, ∃ U : Set X, IsOpen U ∧ y ∈ U ∧
      {i ∈ J | (U ∩ range (x i)).Nonempty}.Finite)
    (D : ι → Set κ) (hd : ∀ i ∈ J, (D i).Infinite) :
    ∃ B : Move X, ∀ i ∈ J, ∀ T, Response B T → ∃ j ∈ D i, x i j ∉ T := by
  choose! C hc hi ho using fun i h' ↦ h.points i (D i) (hd i h')
  let P (V : Set X) := ∀ i ∈ J, {j ∈ C i | x i j ∈ V}.Finite
  have aux (y : X) : ∃ V, IsOpen V ∧ y ∈ V ∧ P V := by
    obtain ⟨U,hu,hy,hf⟩ := hl y
    let L := {i ∈ J | (U ∩ range (x i)).Nonempty}
    choose! W hw hy' hfin using fun i (hm : i ∈ L) ↦ ho i hm.1 y
    refine ⟨U ∩ ⋂ i ∈ L, W i,hu.inter (hf.isOpen_biInter hw),
      ⟨hy,mem_iInter₂.mpr hy'⟩,fun i hi' ↦ ?_⟩
    by_cases hm : i ∈ L
    · exact (hfin i hm).subset fun j h' ↦
        ⟨h'.1,_,mem_iInter₂.mp h'.2.2 i hm,rfl⟩
    exact (finite_empty.subset fun j h' ↦ (hm ⟨hi',_,h'.2.1,mem_range_self j⟩).elim)
  obtain ⟨B,hb⟩ := open_move P aux
  refine ⟨B,fun i hm ↦ ?_⟩
  rintro _ ⟨W,hw,hf,rfl⟩
  obtain ⟨j,hj,hn⟩ := (hi i hm).exists_notMem_finite
    (hf.biUnion fun V hv ↦ hb V (hw hv) i hm)
  refine ⟨j,hc i hm hj,fun hh ↦ ?_⟩
  obtain ⟨V,hv,hx⟩ := mem_sUnion.mp hh
  exact hn (mem_iUnion₂.mpr ⟨V,hv,hj,hx⟩)

end ThinGrid
end TopologyByExample.CoverGames
