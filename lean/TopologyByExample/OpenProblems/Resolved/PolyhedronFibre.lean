/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ModificationStep
public import TopologyByExample.OpenProblems.Resolved.Subdivision
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.OpenProblems.Resolved.TopologicalGroups
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.Decomposition
import TopologyByExample.OpenProblems.Resolved.Frames
import TopologyByExample.OpenProblems.Resolved.PolyhedronExtensor
import Mathlib.Tactic

/-!
# Two-dimensional polyhedra as fibres of modifications

The realization of a connected finite complex whose simplices have at most three vertices is a
connected compactum of dimension at most two, an absolute neighbourhood extensor, and an absolute
extensor for compacta of dimension at most one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Modification

open TopologyByExample.OpenProblems.QagtPartQ1 Cocycle NbhdExtensor Polyhedron

variable {m : ℕ} {K : Set (Finset (Fin m))}

theorem geomRealization_eq : GeomRealization K = ⋃ s : K, face s.val := by
  ext x
  simp only [mem_iUnion]
  exact ⟨fun ⟨h0, h1, s, hs, h⟩ ↦ ⟨⟨s, hs⟩, h0, h1, h⟩,
    fun ⟨s, h⟩ ↦ ⟨h.1, h.2.1, s.val, s.property, h.2.2⟩⟩

theorem isCompact_geomRealization : IsCompact (GeomRealization K) := by
  rw [geomRealization_eq]
  exact isCompact_iUnion fun s ↦ isCompact_face s.val

instance : CompactSpace (GeomRealization K) :=
  isCompact_iff_compactSpace.1 isCompact_geomRealization

theorem nbhdExt_geomRealization (hK : IsSimplicialComplex m K) : NbhdExt (GeomRealization K) := by
  classical
  intro Z _ _ F f hF hf
  obtain ⟨φ, O, hφ, hO, hFO, hφO, hφf⟩ := exists_nhds_extension hK hF
    (continuousOn_iff_continuous_domRestrict.1 hf)
  refine ⟨O, fun z ↦ if h : φ z ∈ GeomRealization K then ⟨φ z, h⟩ else f z, hO, hFO, ?_,
    fun z hz ↦ ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    have : Continuous fun z : O ↦ (⟨φ z.val, hφO z z.property⟩ : GeomRealization K) :=
      (hφ.comp continuous_subtypeVal).subtype_mk _
    convert this using 1
    ext1 z
    exact dite_eq_left (hφO z z.property)
  · simp only [hφO z (hFO hz), dite_true]
    exact Subtype.ext (hφf ⟨z, hz⟩)

theorem small_face {s : Finset (Fin m)} (hs : s.card ≤ 3) : SmallInductiveDimLe 2 (face s) := by
  rcases isEmpty_or_nonempty (face s) with he | ⟨⟨x₀, hx₀⟩⟩
  · exact fun x ↦ isEmptyElim x
  obtain ⟨a, b, c, h⟩ : ∃ a b c, ∀ x ∈ face s, ∀ i, x i ≠ 0 → i = a ∨ i = b ∨ i = c := by
    have h0 : s.Nonempty := by
      by_contra h
      have h1 : ∀ i, x₀ i = 0 := fun i ↦ not_not.1 fun hi ↦ h ⟨i, hx₀.2.2 i hi⟩
      have := hx₀.2.1
      simp [h1] at this
    have h1 : ∀ a b c, s ⊆ {a, b, c} → ∀ x ∈ face s, ∀ i, x i ≠ 0 → i = a ∨ i = b ∨ i = c :=
      fun a b c h x hx i hi ↦ by simpa using h (hx.2.2 i hi)
    have h2 := h0.card_pos
    obtain h3 | h3 | h3 : s.card = 1 ∨ s.card = 2 ∨ s.card = 3 := by omega
    · obtain ⟨a, rfl⟩ := Finset.card_eq_one.1 h3
      exact ⟨a, a, a, h1 _ _ _ (by simp)⟩
    · obtain ⟨a, b, -, rfl⟩ := Finset.card_eq_two.1 h3
      exact ⟨a, b, b, h1 _ _ _ (by simp)⟩
    · obtain ⟨a, b, c, -, -, -, rfl⟩ := Finset.card_eq_three.1 h3
      exact ⟨a, b, c, h1 _ _ _ Finset.Subset.rfl⟩
  have : CompactSpace (face s) := isCompact_iff_compactSpace.1 (isCompact_face s)
  let e : face s → unitInterval × unitInterval := fun x ↦
    (⟨x.val a, x.property.1 a, by
      rw [← x.property.2.1]
      exact Finset.single_le_sum (fun j _ ↦ x.property.1 j) (Finset.mem_univ a)⟩,
     ⟨x.val b, x.property.1 b, by
      rw [← x.property.2.1]
      exact Finset.single_le_sum (fun j _ ↦ x.property.1 j) (Finset.mem_univ b)⟩)
  have hc : ∀ i, Continuous fun x : face s ↦ x.val i := fun i ↦
    (continuous_apply i).comp continuous_subtypeVal
  have he : Continuous e := ((hc a).subtype_mk _).prodMk ((hc b).subtype_mk _)
  refine TierS.Op0081.smallInductiveDimLe_of_embedding (he.isClosedEmbedding fun x y hxy ↦
    Subtype.ext ?_).isEmbedding Frames.small_square
  have ha : x.val a = y.val a := congrArg (fun p ↦ (p.1 : ℝ)) hxy
  have hb : x.val b = y.val b := congrArg (fun p ↦ (p.2 : ℝ)) hxy
  have h1 : ∀ i, i ≠ c → x.val i = y.val i := by
    intro i hic
    by_cases hia : i = a
    · rw [hia, ha]
    by_cases hib : i = b
    · rw [hib, hb]
    have hx : x.val i = 0 := by
      by_contra h'
      rcases h _ x.property i h' with h | h | h <;> contradiction
    have hy : y.val i = 0 := by
      by_contra h'
      rcases h _ y.property i h' with h | h | h <;> contradiction
    rw [hx, hy]
  have h2 : ∑ i, x.val i = ∑ i, y.val i := x.property.2.1.trans y.property.2.1.symm
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ c),
    ← Finset.add_sum_erase _ y.val (Finset.mem_univ c),
    Finset.sum_congr rfl fun i hi ↦ h1 i (Finset.ne_of_mem_erase hi)] at h2
  funext i
  by_cases hi : i = c
  · rw [hi]
    linarith
  · exact h1 i hi

theorem small_geomRealization (hc : ∀ s ∈ K, s.card ≤ 3) :
    SmallInductiveDimLe 2 (GeomRealization K) := by
  have hcl : IsClosed (GeomRealization K) := isCompact_geomRealization.isClosed
  refine Decomposition.coveringDimLe_iff_small.1 (DimBasic.coveringDimLe_iff.2 ?_)
  refine Frames.coveringDimLe_of_subset_iUnion hcl (fun s : K ↦ face s.val)
    (fun s ↦ isClosed_face _) geomRealization_eq.subset fun s ↦ ?_
  have : CompactSpace (face s.val) := isCompact_iff_compactSpace.1 (isCompact_face _)
  exact DimBasic.coveringDimLe_iff.1 (Decomposition.coveringDimLe_iff_small.2
    (small_face (hc _ s.property)))

theorem connectedSpace_geomRealization (hK : IsSimplicialComplex m K) (h : EdgeConnected K) :
    ConnectedSpace (GeomRealization K) := by
  have h1 : ∀ (x : GeomRealization K) (u : Fin m), u ∈ supp x.val → Joined x (vert hK u) := by
    intro x u hu
    have h2 := (convex_face (supp x.val)).isPathConnected ⟨x.val, mem_face_iff.2 Subset.rfl⟩
    have h3 := h2.joinedIn _ (mem_face_iff.2 Subset.rfl) _ (vert_mem_face hK hu)
    refine ⟨⟨⟨fun t ↦ ⟨h3.somePath t, face_subset (supp_mem hK x) (h3.somePath_mem t)⟩, ?_⟩,
      ?_, ?_⟩⟩
    · exact h3.somePath.continuous.subtype_mk _
    · exact Subtype.ext h3.somePath.source
    · exact Subtype.ext h3.somePath.target
  have : PathConnectedSpace (GeomRealization K) := by
    refine ⟨⟨vert hK ⟨0, hK.1⟩⟩, fun x y ↦ ?_⟩
    obtain ⟨u, hu⟩ := supp_nonempty x
    obtain ⟨v, hv⟩ := supp_nonempty y
    exact ((h1 x u hu).trans (h.joined hK u v)).trans (h1 y v hv).symm
  infer_instance

/-- Two-dimensional connected polyhedra can be inserted. -/
theorem isFibre_geomRealization (hK : IsSimplicialComplex m K) (h : EdgeConnected K)
    (hc : ∀ s ∈ K, s.card ≤ 3) : IsFibre (GeomRealization K) where
  nbhdExt := nbhdExt_geomRealization hK
  curveExt := fun _ _ _ _ hZ ↦ isAbsExtensor_of_joined hK (h.joined hK) hZ
  small := small_geomRealization hc
  connected := connectedSpace_geomRealization hK h

end TopologyByExample.OpenProblems.Resolved.Modification
