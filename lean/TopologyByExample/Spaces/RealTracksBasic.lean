/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IntervalTracks
public import TopologyByExample.Theorems.LocalProperties
import Mathlib.Topology.Sequences

/-!
# Ultrafilter tracks over the real line

Each continuous map from the single-ultrafilter space to the line gives a
track. Every neighbourhood of a vertex contains its root. This forces
equality of real function values along the projection, even though the
roots are isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.RealTracks

/-- The same free ultrafilter point as for the interval tracks. -/
abbrev Branch := IntervalTracks.Branch

/-- A track with values on the whole line. -/
abbrev Track := C(Branch, ℝ)

/-- The roots and the vertices of all the tracks. -/
inductive Space
  /-- An isolated root for each real number. -/
  | root (x : ℝ)
  /-- A private vertex for every position on every track. -/
  | vertex (t : Track) (b : Branch)

open Space SingleUltrafilter

instance : Nonempty Space := ⟨root 0⟩

instance : Nontrivial Space :=
  ⟨root 0, root 1, fun h ↦ zero_ne_one (root.inj h)⟩

instance : TopologicalSpace Space where
  IsOpen U := (∀ t, IsOpen (vertex t ⁻¹' U)) ∧
    ∀ t b, vertex t b ∈ U → root (t b) ∈ U
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hu hv :=
    ⟨fun t ↦ (hu.1 t).inter (hv.1 t), fun t b h ↦ ⟨hu.2 t b h.1, hv.2 t b h.2⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨fun t ↦ ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hs U hU).1 t
    rintro t b ⟨U, hu, hx⟩
    exact ⟨U, hu, (hs U hu).2 t b hx⟩

/-- A part of one track with all its roots. -/
def patch (t : Track) (W : Set Branch) : Set Space :=
  vertex t '' W ∪ (root ∘ t) '' W

theorem isOpen_patch (t : Track) {W : Set Branch} (hw : IsOpen W) : IsOpen (patch t W) := by
  refine ⟨fun u ↦ ?_, ?_⟩
  · by_cases h : t = u
    · subst u
      simpa [patch, preimage, mem_image] using hw
    · simp [patch, preimage, mem_image, h]
  intro u b h
  have he : vertex u b ∈ vertex t '' W := by simpa [patch] using h
  obtain ⟨a, ha, he⟩ := he
  obtain ⟨rfl, rfl⟩ := vertex.inj he
  exact Or.inr ⟨a, ha, rfl⟩

theorem isOpen_root (x : ℝ) : IsOpen ({root x} : Set Space) :=
  ⟨fun _ ↦ by simp [preimage], fun t b h ↦ by simp at h⟩

theorem continuous_vertex (t : Track) : Continuous (vertex t) :=
  continuous_def.mpr fun _ hu ↦ hu.1 t

/-- Each vertex has a countable neighbourhood inside a single track and its roots. -/
theorem locallyCountable : LocallyCountableSpace Space := by
  constructor
  intro z
  cases z with
  | root x => exact ⟨_, (isOpen_root x).mem_nhds rfl, countable_singleton _⟩
  | vertex t b =>
    exact ⟨_, (isOpen_patch t isOpen_univ).mem_nhds (.inl ⟨b, trivial, rfl⟩),
      (countable_univ.image _).union (countable_univ.image _)⟩

/-- Isolated roots are dense. -/
theorem baire : BaireSpace Space := by
  refine ⟨fun _ _ hd ↦ dense_iff_inter_open.mpr fun U hu hn ↦ ?_⟩
  obtain ⟨x, hx⟩ : ∃ x, root x ∈ U := by
    obtain ⟨y, hy⟩ := hn
    cases y with
    | root x => exact ⟨x, hy⟩
    | vertex t b => exact ⟨_, hu.2 t b hy⟩
  refine ⟨root x, hx, mem_iInter.mpr fun n ↦ ?_⟩
  obtain ⟨_, rfl, hm⟩ := (hd n).inter_open_nonempty _ (isOpen_root x) (singleton_nonempty _)
  exact hm

/-- The projection sending each vertex to its root's label. -/
def value : Space → ℝ
  | root x => x
  | vertex t b => t b

theorem continuous_value : Continuous value :=
  continuous_def.mpr fun _ hu ↦ ⟨fun t ↦ hu.preimage t.continuous, fun _ _ h ↦ h⟩

/-- A map with closed fibres agrees at a vertex and its root. -/
theorem factor {Y : Type*} {g : Space → Y} (hg : ∀ y, IsClosed {z | g z = y})
    (z : Space) : g z = g (root (value z)) := by
  cases z with
  | root => rfl
  | vertex t b =>
    by_contra h
    exact ((hg (g (root (t b)))).isOpen_compl.2 t b h) rfl

/-- Saturated closed sets have closed traces in the ordinary real line. -/
theorem closed_trace {S : Set Space} (hs : IsClosed S)
    (he : ∀ z, z ∈ S ↔ root (value z) ∈ S) : IsClosed (root ⁻¹' S) := by
  apply isSeqClosed_iff_isClosed.mp
  intro u x hu hux
  let w (b : Branch) : ℝ := Option.elim (equivOption _ b) x u
  have hw : Continuous w := by
    apply continuous_def.mpr
    intro U ho
    exact isOpen_iff.mpr fun h ↦ Nat.hyperfilter_le_atTop (hux (ho.mem_nhds h))
  let t : Track := ⟨w, hw⟩
  have ht : Tendsto (nat (hyperfilter ℕ)) (hyperfilter ℕ : Filter ℕ)
      (𝓝 (point (hyperfilter ℕ))) := by
    rw [nhds_point]
    exact le_sup_right
  apply (he (vertex t (point (hyperfilter ℕ)))).mp
  exact hs.mem_of_tendsto (((continuous_vertex t).tendsto _).comp ht)
    (Eventually.of_forall fun n ↦ (he (vertex t (nat _ n))).mpr (hu n))

/-- The real line parametrises the continuous maps to every T₁ space. -/
theorem functions {Y : Type*} [TopologicalSpace Y] [T1Space Y] (g : Space → Y) :
    Continuous g ↔ ∃ f : ℝ → Y, Continuous f ∧ g = f ∘ value := by
  constructor
  · intro hg
    have he := factor (g := g) fun _ ↦ isClosed_singleton.preimage hg
    refine ⟨g ∘ root, continuous_iff_isClosed.mpr fun S hs ↦ ?_, funext he⟩
    exact closed_trace (hs.preimage hg) fun z ↦ by simp only [mem_preimage, he z]
  rintro ⟨f, hf, rfl⟩
  exact hf.comp continuous_value

end TopologyByExample.RealTracks
