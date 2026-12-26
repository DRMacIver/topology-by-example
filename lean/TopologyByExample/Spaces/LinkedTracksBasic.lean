/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Separation.Regular
import Mathlib.Tactic.TypeStar

/-!
# Linking a family of tracks

Given a family of maps from a branch space to a set of labels, take a
private copy of the branch for each map. Each vertex of each copy shares
an isolated link with the root indexed by its value. Thus the links impose
identifications on continuous maps to T₁ spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.LinkedTracks

/-- Copies of the branch joined to roots by isolated links. -/
inductive Space {τ B X : Type*} (_t : τ → B → X)
  /-- One root for each label. -/
  | root (x : X)
  /-- One private copy of the branch per track. -/
  | vertex (a : τ) (b : B)
  /-- An isolated point over each vertex and its matching root. -/
  | link (a : τ) (b : B)

open Space

variable {τ B X : Type*} (t : τ → B → X)

instance [Nonempty X] : Nonempty (Space t) :=
  ⟨root (Classical.arbitrary X)⟩

instance [Nontrivial X] : Nontrivial (Space t) := by
  obtain ⟨x, y, h⟩ := exists_pair_ne X
  exact ⟨root x, root y, fun he ↦ h (root.inj he)⟩

/-- The value labelling each root, vertex or link. -/
def value : Space t → X
  | root x => x
  | vertex a b | link a b => t a b

/-- The vertices of one copy over a set and their links. -/
def patch (a : τ) (s : Set B) : Set (Space t) := vertex a '' s ∪ link a '' s

/-- A root with all its incident links. -/
def star (x : X) : Set (Space t) :=
  {root x} ∪ {z | ∃ (a : τ) (b : B), t a b = x ∧ z = link a b}

variable [TopologicalSpace B]

instance : TopologicalSpace (Space t) where
  IsOpen U := (∀ a, IsOpen (vertex a ⁻¹' U)) ∧
    ∀ a b, vertex a b ∈ U ∨ root (t a b) ∈ U → link a b ∈ U
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hu hv :=
    ⟨fun a ↦ (hu.1 a).inter (hv.1 a), fun a b h ↦
      ⟨hu.2 a b (h.imp And.left And.left), hv.2 a b (h.imp And.right And.right)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun a ↦ ?_, fun a b h ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1 a
    · rcases h with ⟨U, hu, hv⟩ | ⟨U, hu, hr⟩
      · exact ⟨U, hu, (hS U hu).2 a b (.inl hv)⟩
      · exact ⟨U, hu, (hS U hu).2 a b (.inr hr)⟩

theorem isOpen_patch (a : τ) {s : Set B} (hs : IsOpen s) : IsOpen (patch t a s) := by
  refine ⟨fun u ↦ ?_, ?_⟩
  · by_cases h : a = u
    · subst u
      simpa [patch, preimage, mem_image] using hs
    · simp [patch, preimage, mem_image, h]
  · intro u b h
    have e : vertex u b ∈ (vertex a '' s : Set (Space t)) := by simpa [patch] using h
    obtain ⟨c, hc, e⟩ := e
    obtain ⟨rfl, rfl⟩ := vertex.inj e
    exact .inr (mem_image_of_mem _ hc)

theorem isOpen_star (x : X) : IsOpen (star t x) := by
  refine ⟨fun a ↦ ?_, fun a b h ↦ ?_⟩
  · simp [star, preimage]
  · exact .inr ⟨a, b, by simpa [star] using h, rfl⟩

theorem star_subset {x : X} {U : Set (Space t)} (ho : IsOpen U) (hx : root x ∈ U) :
    star t x ⊆ U := by
  rintro z (rfl | ⟨a, b, rfl, rfl⟩)
  · exact hx
  · exact ho.2 a b (.inr hx)

theorem isOpen_link (a : τ) (b : B) : IsOpen ({link a b} : Set (Space t)) :=
  ⟨fun u ↦ by simp [preimage], fun u c h ↦ by simp at h⟩

theorem vertex_continuous (a : τ) : Continuous (vertex a : B → Space t) :=
  continuous_def.mpr fun _ hU ↦ hU.1 a

theorem link_vertex (a : τ) (b : B) : (link a b : Space t) ⤳ vertex a b :=
  specializes_iff_forall_open.mpr fun _ ho hb ↦ ho.2 a b (.inl hb)

theorem link_root (a : τ) (b : B) : (link a b : Space t) ⤳ root (t a b) :=
  specializes_iff_forall_open.mpr fun _ ho hb ↦ ho.2 a b (.inr hb)

theorem isClosed_root (x : X) : IsClosed ({root x} : Set (Space t)) := by
  refine ⟨fun a ↦ ?_, fun a b _ ↦ by simp⟩
  simp [preimage]

theorem isClosed_vertex (a : τ) {b : B} (hb : IsClosed {b}) :
    IsClosed ({vertex a b} : Set (Space t)) := by
  refine ⟨fun u ↦ ?_, fun u c _ ↦ by simp⟩
  by_cases h : u = a
  · subst u
    convert hb.isOpen_compl using 1
    ext
    simp
  · simp [preimage, h]

/-- The two endpoints of a link are inseparable by open sets. -/
theorem not_normal (a : τ) {b : B} (hb : IsClosed {b}) : ¬NormalSpace (Space t) := by
  intro _
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ :=
    normal_separation (isClosed_root t (t a b)) (isClosed_vertex t a hb) (by simp)
  exact disjoint_left.mp hd (hu.2 a b (.inr (hx rfl))) (hv.2 a b (.inl (hy rfl)))

/-- Every nonempty open set contains a link or a root without any links. -/
theorem exists_isolated {U : Set (Space t)} (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ z ∈ U, IsOpen {z} := by
  obtain ⟨z, hz⟩ := hne
  cases z with
  | vertex a b => exact ⟨_, ho.2 a b (.inl hz), isOpen_link t a b⟩
  | link a b => exact ⟨_, hz, isOpen_link t a b⟩
  | root x =>
    by_cases h : ∃ a b, t a b = x
    · obtain ⟨a, b, rfl⟩ := h
      exact ⟨_, ho.2 a b (.inr hz), isOpen_link t a b⟩
    · refine ⟨_, hz, fun a ↦ by simp [preimage], fun a b he ↦ ?_⟩
      exact (h ⟨a, b, by simpa using he⟩).elim

/-- Isolated points are dense. -/
theorem baire : BaireSpace (Space t) := by
  refine ⟨fun _ _ hd ↦ dense_iff_inter_open.mpr fun _ hV hv ↦ ?_⟩
  obtain ⟨z, hz, ho⟩ := exists_isolated t hV hv
  refine ⟨z, hz, mem_iInter.mpr fun n ↦ ?_⟩
  obtain ⟨_, rfl, hx⟩ := (dense_iff_inter_open.mp (hd n)) _ ho (singleton_nonempty _)
  exact hx

end TopologyByExample.LinkedTracks
