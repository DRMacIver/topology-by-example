/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.CantorSet
public import Mathlib.Topology.Semicontinuity.Basic

/-!
# Completed-row data for the thin Polish seed

This interface records geometric properties of the explicitly constructed rows.
The strip and its thinned upper side are defined once here for use by the
analytic, Polishness, and crossing arguments.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Filter

namespace TopologyByExample.Conj5ThinSeed

/-- The compact horizontal Cantor coordinate. -/
abbrev Horizontal := ↥cantorSet

/-- The ambient plane relative to the horizontal Cantor set. -/
abbrev Ambient := Horizontal × ℝ

/-- The closed vertical band between two endpoint functions. -/
def band (lower upper : Horizontal → ℝ) : Set Ambient :=
  {p | lower p.1 ≤ p.2 ∧ p.2 ≤ upper p.1}

/-- Geometric data for pairwise disjoint completed rows with dense jump ports. -/
structure StripData where
  /-- The lower endpoint of each vertical row fiber. -/
  lower : ℕ → Horizontal → ℝ
  /-- The upper endpoint of each vertical row fiber. -/
  upper : ℕ → Horizontal → ℝ
  /-- Lower endpoints are lower semicontinuous. -/
  lower_semicontinuous : ∀ n, LowerSemicontinuous (lower n)
  /-- Upper endpoints are upper semicontinuous. -/
  upper_semicontinuous : ∀ n, UpperSemicontinuous (upper n)
  /-- Every vertical row fiber is nonempty. -/
  lower_le_upper : ∀ n c, lower n c ≤ upper n c
  /-- Every completed row is compact. -/
  compact_band : ∀ n, IsCompact (band (lower n) (upper n))
  /-- Distinct completed rows are disjoint. -/
  disjoint_band : Pairwise (fun n m ↦ Disjoint (band (lower n) (upper n))
    (band (lower m) (upper m)))
  /-- The coordinate of each prescribed midpoint port. -/
  coordinate : ℕ × ℕ → Horizontal
  /-- No two midpoint ports, even in different rows, share a coordinate. -/
  coordinate_injective : Function.Injective coordinate
  /-- The jump coordinates are dense in each row. -/
  dense_coordinate : ∀ n, DenseRange (fun k ↦ coordinate (n, k))
  /-- Every jump coordinate is accumulated from the left. -/
  left_accumulation : ∀ j, coordinate j ∈ closure (Iio (coordinate j))
  /-- Every jump coordinate is accumulated from the right. -/
  right_accumulation : ∀ j, coordinate j ∈ closure (Ioi (coordinate j))
  /-- The height of each prescribed midpoint port. -/
  midpoint : ℕ × ℕ → ℝ
  /-- Every midpoint lies strictly above its lower endpoint. -/
  lower_lt_midpoint : ∀ j, lower j.1 (coordinate j) < midpoint j
  /-- Every midpoint lies strictly below its upper endpoint. -/
  midpoint_lt_upper : ∀ j, midpoint j < upper j.1 (coordinate j)
  /-- Away from its own jump coordinates, a row has singleton fibers. -/
  singleton_fiber : ∀ n c, c ∉ range (fun k ↦ coordinate (n, k)) →
    lower n c = upper n c
  /-- Both row endpoints approach the lower endpoint from the left of a jump. -/
  left_limit : ∀ j, Tendsto (fun c ↦ (lower j.1 c, upper j.1 c))
    (𝓝[Iio (coordinate j)] (coordinate j))
    (𝓝 (lower j.1 (coordinate j), lower j.1 (coordinate j)))
  /-- Both row endpoints approach the upper endpoint from the right of a jump. -/
  right_limit : ∀ j, Tendsto (fun c ↦ (lower j.1 c, upper j.1 c))
    (𝓝[Ioi (coordinate j)] (coordinate j))
    (𝓝 (upper j.1 (coordinate j), upper j.1 (coordinate j)))
  /-- Each row has vertical oscillation at most one. -/
  vertical_bound : ∀ (n : ℕ) (p : Ambient), p ∈ band (lower n) (upper n) →
    ∀ (q : Ambient), q ∈ band (lower n) (upper n) → dist p.2 q.2 ≤ 1
  /-- Every nonempty open vertical interval meets a completed row. -/
  vertical_dense : ∀ (c : Horizontal) (a b : ℝ), a < b →
    ∃ n t, t ∈ Ioo a b ∧ (c, t) ∈ band (lower n) (upper n)

namespace StripData

variable (d : StripData)

/-- One completed row. -/
def row (n : ℕ) : Set Ambient := band (d.lower n) (d.upper n)

/-- The point of the ambient plane at a prescribed midpoint. -/
def port (j : ℕ × ℕ) : Ambient := (d.coordinate j, d.midpoint j)

/-- The retained midpoint ports in one row. -/
def ports (n : ℕ) : Set Ambient := range (fun k ↦ d.port (n, k))

/-- All exceptional horizontal jump coordinates. -/
def exceptional : Set Horizontal := range d.coordinate

/-- The full strip retains midpoint ports and deletes the rest of every row. -/
def strip : Set Ambient := (⋃ n, d.row n \ d.ports n)ᶜ

/-- The open region strictly above the boundary row. -/
def upperDomain : Set Ambient := {p | d.upper 0 p.1 < p.2}

/-- The horizontal coordinates of the boundary ports. -/
def boundaryCoordinates : Set Horizontal := range (fun k ↦ d.coordinate (0, k))

/-- The thin upper seed retains only the port on every boundary-port fiber. -/
def thin : Set Ambient := d.ports 0 ∪
  ((d.strip ∩ d.upperDomain) \ Prod.fst ⁻¹' d.boundaryCoordinates)

/-- Generic coordinates avoid every jump and every point in a specified deleted set. -/
def genericCoordinates (F : Set Ambient) : Set Horizontal :=
  (d.exceptional ∪ Prod.fst '' F)ᶜ

/-- The full open upper rays over generic coordinates. -/
def genericDomain (F : Set Ambient) : Set Ambient :=
  d.upperDomain ∩ Prod.fst ⁻¹' d.genericCoordinates F

/-- The actual topological seed. -/
abbrev Space := ↥d.thin

/-- Every retained midpoint belongs to its completed row. -/
theorem port_mem_row (j : ℕ × ℕ) : d.port j ∈ d.row j.1 :=
  ⟨(d.lower_lt_midpoint j).le, (d.midpoint_lt_upper j).le⟩

/-- A retained midpoint is not deleted by any row. -/
theorem port_mem_strip (j : ℕ × ℕ) : d.port j ∈ d.strip := by
  intro h
  obtain ⟨n, hn, hnot⟩ := mem_iUnion.mp h
  by_cases hnj : n = j.1
  · subst n
    exact hnot ⟨j.2, rfl⟩
  · exact (disjoint_left.mp (d.disjoint_band hnj)) hn (d.port_mem_row j)

/-- Every boundary port survives in the thinned seed. -/
theorem boundary_port_mem_thin (k : ℕ) : d.port (0, k) ∈ d.thin :=
  Or.inl ⟨k, rfl⟩

/-- The boundary port inclusion in the actual seed. -/
def boundaryPort (k : ℕ) : d.Space := ⟨d.port (0, k), d.boundary_port_mem_thin k⟩

/-- The horizontal coordinate map of the actual seed. -/
def projection (x : d.Space) : Horizontal := x.val.1

/-- The seed coordinate map is continuous. -/
theorem continuous_projection : Continuous d.projection :=
  continuous_fst.comp continuous_subtypeVal

/-- Every thin-seed point belongs to the full strip. -/
theorem thin_subset_strip : d.thin ⊆ d.strip := by
  rintro x (⟨k, rfl⟩ | hx)
  · exact d.port_mem_strip (0, k)
  · exact hx.1.1

/-- Projection fibers over the boundary coordinates contain only their port. -/
theorem projection_eq_iff (x : d.Space) (k : ℕ) :
    d.projection x = d.coordinate (0, k) ↔ x = d.boundaryPort k := by
  constructor
  · intro h
    apply Subtype.ext
    rcases x.property with ⟨l, hl⟩ | hx
    · have heq : d.coordinate (0, l) = d.coordinate (0, k) :=
        (congrArg Prod.fst hl).trans h
      have hlk : l = k := congrArg Prod.snd (d.coordinate_injective heq)
      simpa [hlk, boundaryPort] using hl.symm
    · exact False.elim (hx.2 ⟨k, h.symm⟩)
  · rintro rfl
    rfl

end StripData

end TopologyByExample.Conj5ThinSeed
