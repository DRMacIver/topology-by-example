/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Limits

/-!
# Ports on the isolated centres

A tile carries a route with two unused ports. Every point on the route belongs
to the cell of a centre in the tile. This guarantees disjointness for disjoint
tiles even if there are non-Hausdorff points in their closures.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

variable {X Y : Type} {L : Set X}

/-- Cells for centres with two marked ports at each leaf. -/
structure Ports (Y : Type) (L : Set X) where
  /-- Copy of the scattered space. -/
  centre : X → Y
  /-- Points assigned to each centre. -/
  cell : X → Set Y
  /-- Every centre belongs to its own cell. -/
  owns : ∀ x, centre x ∈ cell x
  /-- Unambiguous membership. -/
  unique : ∀ {x x' y}, y ∈ cell x → y ∈ cell x' → x = x'
  /-- Outward part of a half block, including the mark. -/
  port : L → Bool → Set Y
  /-- Mark at the inside edge of a port. -/
  mark : L → Bool → Y
  /-- Every port belongs to its leaf. -/
  inside : ∀ i b, port i b ⊆ cell i
  /-- Disjoint left and right ports. -/
  separate : ∀ i b, Disjoint (port i b) (port i (!b))
  /-- Every port contains its mark. -/
  marked : ∀ i b, mark i b ∈ port i b
  /-- One-sided filter facing the centre. -/
  inner : L → Bool → Filter Y
  /-- One-sided filter facing away from the centre. -/
  outer : L → Bool → Filter Y

namespace Ports

variable (P : Ports Y L)

/-- All points assigned to a given set of centres. -/
def region (S : Set X) : Set Y := {y | ∃ x ∈ S, y ∈ P.cell x}

theorem cell_subset {S : Set X} {x : X} (hx : x ∈ S) : P.cell x ⊆ P.region S :=
  fun _ hy ↦ ⟨x, hx, hy⟩

theorem port_subset {S : Set X} {i : L} (hi : i.val ∈ S) (b : Bool) : P.port i b ⊆ P.region S :=
  (P.inside i b).trans (P.cell_subset hi)

theorem cell_of_region {S : Set X} {x : X} {y : Y}
    (hy : y ∈ P.cell x) (hs : y ∈ P.region S) : x ∈ S := by
  obtain ⟨z, hz, h⟩ := hs
  exact (P.unique h hy) ▸ hz

theorem disjoint {S T : Set X} (h : Disjoint S T) : Disjoint (P.region S) (P.region T) := by
  rw [disjoint_left]
  rintro y ⟨x, hx, hy⟩ hz
  exact disjoint_left.mp h hx (P.cell_of_region hy hz)

theorem monotone : Monotone P.region := by
  rintro S T h y ⟨x, hx, hy⟩
  exact ⟨x, h hx, hy⟩

/-- A connector from the end of one tile to the beginning of the next. -/
structure Connector (b : Bool) (i j : L) where
  /-- Oriented route. -/
  path : Route Y
  /-- Initial mark. -/
  first : path.first = P.mark i (!b)
  /-- Final mark. -/
  last : path.last = P.mark j b
  /-- Supporting ports. -/
  support : path.track ⊆ P.port i (!b) ∪ P.port j b
  /-- Initial outward filter. -/
  starts : path.fromFirst = P.outer i (!b)
  /-- Final outward filter. -/
  ends : path.toLast = P.outer j b

/-- All connectors available for use. -/
abbrev Links := ∀ (b : Bool) (i j : L), P.Connector b i j

/-- A tile with the first and last ports left free for concatenation. -/
structure Tile (b : Bool) (S : Set X) where
  /-- Oriented route. -/
  path : Route Y
  /-- Leaf at the beginning. -/
  source : L
  /-- Leaf at the end. -/
  target : L
  /-- First leaf belongs to the tile. -/
  source_mem : source.val ∈ S
  /-- Last leaf belongs to the tile. -/
  target_mem : target.val ∈ S
  /-- Entire route supported by these centres. -/
  support : path.track ⊆ P.region S
  /-- All centres reached. -/
  covers : ∀ x ∈ S, P.centre x ∈ path.track
  /-- Initial mark. -/
  first : path.first = P.mark source b
  /-- Final mark. -/
  last : path.last = P.mark target (!b)
  /-- First port unused except for its mark. -/
  initial : ∀ y ∈ path.track, y ∈ P.port source b → y = path.first
  /-- Last port unused except for its mark. -/
  final : ∀ y ∈ path.track, y ∈ P.port target (!b) → y = path.last
  /-- Initial inward filter. -/
  starts : path.fromFirst = P.inner source b
  /-- Final inward filter. -/
  ends : path.toLast = P.inner target (!b)

variable {P} {S : Set X} {b : Bool}

theorem Tile.trace (t : P.Tile b S) (x : X) : P.centre x ∈ t.path.track ↔ x ∈ S :=
  ⟨fun hx ↦ P.cell_of_region (P.owns x) (t.support hx), t.covers x⟩

/-- A tile may be traversed in either direction. -/
def Tile.back (t : P.Tile b S) : P.Tile (!b) S where
  path := t.path.back
  source := t.target
  target := t.source
  source_mem := t.target_mem
  target_mem := t.source_mem
  support := by simpa using t.support
  covers := by simpa using t.covers
  first := by simp [t.last]
  last := by simp [t.first]
  initial := by simpa using t.final
  final := by simpa using t.initial
  starts := by simp [t.ends]
  ends := by simp [t.starts]

/-- Reverse a connector. -/
def Connector.back {i j : L} (c : P.Connector b i j) : P.Connector (!b) j i where
  path := c.path.back
  first := by simp [c.last]
  last := by simp [c.first]
  support := by simpa [union_comm] using c.support
  starts := by simp [c.ends]
  ends := by simp [c.starts]

/-- A prescription of neighbourhoods agrees with the port charts and all connectors. -/
structure Compatible (c : P.Links) (G : Y → Filter Y) : Prop where
  /-- Both sides of a mark. -/
  mark : ∀ i b, P.inner i b ⊔ P.outer i b = G (P.mark i b)
  /-- Connector interiors. -/
  follows : ∀ b i j, (c b i j).path.Follows G

end Ports

end TopologyByExample.HalfLineBridges
