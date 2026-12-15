/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Finite subsets of a cube with marked vertices

A point consists of a finite set of vertices of a binary cube and a subset of
these vertices singled out by marks. A basic neighbourhood fixes the image of
the entire finite set on finitely many coordinates, and fixes the presence or
absence of a mark at each of finitely many vertices. These tests commute with
unions of pairs, making that operation continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Cardinals.MarkedCube

/-- A finite set of vertices with some vertices marked. -/
@[ext]
structure Point (I : Type) where
  /-- The finite set of vertices. -/
  support : Finset (I → Bool)
  /-- The marked vertices. -/
  marks : Finset (I → Bool)
  /-- Every marked vertex is present. -/
  sub : marks ⊆ support

variable {I : Type}

/-- Restrict a vertex to finitely many coordinates. -/
def restrict (t : Finset I) (x : I → Bool) : (↥t → Bool) := fun i ↦ x i.val

open Classical in
/-- The image of a finite set of vertices on a finite set of coordinates. -/
def trace (t : Finset I) (S : Finset (I → Bool)) := S.image (restrict t)

/-- All points matching the prescribed support projection and marking tests. -/
def basic (p : Point I) (t : Finset I) (F : Finset (I → Bool)) :=
  {q : Point I | trace t p.support = trace t q.support ∧
    ∀ x ∈ F, x ∈ p.marks ↔ x ∈ q.marks}

theorem mem_basic (p : Point I) (t : Finset I) (F : Finset (I → Bool)) : p ∈ basic p t F :=
  ⟨rfl, fun _ _ ↦ Iff.rfl⟩

private theorem trace_mono {S T : Finset (I → Bool)} {t u : Finset I} (ht : t ⊆ u)
    (h : trace u S = trace u T) : trace t S = trace t T := by
  classical
  let f : (↥u → Bool) → (↥t → Bool) := fun a i ↦ a ⟨i.val, ht i.property⟩
  have hh := congrArg (Finset.image f) h
  simp only [trace, Finset.image_image] at hh
  exact hh

theorem basic_mono {p : Point I} {t u : Finset I} {F G : Finset (I → Bool)}
    (ht : t ⊆ u) (hF : F ⊆ G) : basic p u G ⊆ basic p t F :=
  fun _ h ↦ ⟨trace_mono ht h.1, fun x hx ↦ h.2 x (hF hx)⟩

instance : TopologicalSpace (Point I) where
  IsOpen U := ∀ p ∈ U, ∃ t F, basic p t F ⊆ U
  isOpen_univ _ _ := ⟨∅, ∅, subset_univ _⟩
  isOpen_inter _ _ h₁ h₂ p hp := by
    classical
    obtain ⟨t, F, h⟩ := h₁ p hp.1
    obtain ⟨u, G, k⟩ := h₂ p hp.2
    exact ⟨t ∪ u, F ∪ G, fun _ hx ↦
      ⟨h (basic_mono Finset.subset_union_left Finset.subset_union_left hx),
        k (basic_mono Finset.subset_union_right Finset.subset_union_right hx)⟩⟩
  isOpen_sUnion S hS p hp := by
    obtain ⟨U, hU, hpU⟩ := mem_sUnion.mp hp
    obtain ⟨t, F, h⟩ := hS U hU p hpU
    exact ⟨t, F, h.trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_iff {U : Set (Point I)} :
    IsOpen U ↔ ∀ p ∈ U, ∃ t F, basic p t F ⊆ U := Iff.rfl

theorem isOpen_basic (p : Point I) (t : Finset I) (F : Finset (I → Bool)) :
    IsOpen (basic p t F) := by
  refine isOpen_iff.mpr fun q hq ↦ ⟨t, F, fun r hr ↦ ?_⟩
  exact ⟨hq.1.trans hr.1, fun x hx ↦ (hq.2 x hx).trans (hr.2 x hx)⟩

open Classical in
/-- Unite the supports and the markings separately. -/
def join (p q : Point I) : Point I :=
  ⟨p.support ∪ q.support, p.marks ∪ q.marks, Finset.union_subset_union p.sub q.sub⟩

open Classical in
@[simp] theorem join_support (p q : Point I) : (join p q).support = p.support ∪ q.support :=
  rfl

open Classical in
@[simp] theorem join_marks (p q : Point I) : (join p q).marks = p.marks ∪ q.marks :=
  rfl

/-- The union of marked pairs varies continuously with both arguments. -/
theorem continuous_join : Continuous (fun x : Point I × Point I ↦ join x.1 x.2) := by
  classical
  refine continuous_def.mpr fun U hU ↦ isOpen_iff_forall_mem_open.mpr ?_
  rintro ⟨p, q⟩ hpq
  obtain ⟨t, F, h⟩ := isOpen_iff.mp hU (join p q) hpq
  refine ⟨basic p t F ×ˢ basic q t F, ?_, (isOpen_basic p t F).prod (isOpen_basic q t F),
    mem_basic .., mem_basic ..⟩
  rintro ⟨a, b⟩ ⟨ha, hb⟩
  apply h
  refine ⟨?_, fun x hx ↦ ?_⟩
  · simp only [join_support, trace, Finset.image_union]
    exact congrArg₂ (· ∪ ·) ha.1 hb.1
  · simp only [join_marks, Finset.mem_union]
    exact or_congr (ha.2 x hx) (hb.2 x hx)

assert_standard_axioms continuous_join

end TopologyByExample.Cardinals.MarkedCube
