/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Signs
public import TopologyByExample.Theorems.CommutingPairs.Lifting

/-!
# The deck transformation of a based loop

Lifting from the all-positive corner records the sign change determined
by the endpoint. Concatenation multiplies these sign changes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

/-- The all-positive corner. -/
def origin : Full := ⟨1, CubeManifold.one_mem⟩

/-- Basepoint of the quotient. -/
def base : Space := project origin

/-- A lift of the basepoint. -/
def start : project ⁻¹' {base} := ⟨origin, rfl⟩

/-- The full corner with prescribed signs. -/
def vertex (u : Bits) : Full := flips u • origin

theorem vertex_zero : vertex 0 = origin := by rw [vertex, flips_zero, one_smul]

theorem vertex_add (u v : Bits) : vertex (u + v) = flips u • vertex v := by
  rw [vertex, flips_add, mul_smul]
  rfl

theorem vertex_eq (u v : Bits) (h : colour u = colour v) :
    project (vertex u) = project (vertex v) := by
  have he : colour (u + v) = 0 := by rw [colour_add, h, pair_same]
  have hm := covering.map_smul (e := vertex v) (⟨flips (u + v), flips_mem _ he⟩ : group)
  change project (flips (u + v) • vertex v) = _ at hm
  rw [← vertex_add, add_assoc, show v + v = 0 from funext fun _ ↦ add_same _, add_zero] at hm
  exact hm

/-- Deck transformation associated to a based loop. -/
def deck : Loops base →* group where
  toFun g := (covering.fundamentalGroupToMulOpposite start g.unop).unop
  map_one' := by simp
  map_mul' g h := by simp

/-- Deck transformations acting as continuous maps of the full space. -/
def shift (g : group) : C(Full, Full) := CubeManifold.act g.val

theorem project_shift (g : group) : project.comp (shift g) = project :=
  ContinuousMap.ext fun _ ↦ covering.map_smul g

theorem endpoint (g : Loops base) {b : Full} {p : Arc origin b}
    (hp : Sent project p (path g)) : deck g • origin = b :=
  covering.unop_fundamentalGroupToMulOpposite_smul.trans
    (hp.terminal covering.isCoveringMap (e := start) rfl)

theorem lift_loop (g : Loops base) :
    ∃ p : Arc origin (deck g • origin), Sent project p (path g) := by
  obtain ⟨b, p, hp⟩ := Sent.lift covering.isCoveringMap (path g) origin rfl
  rw [endpoint g hp]
  exact ⟨p, hp⟩

/-- The twelve sign characters of the deck transformation. -/
def read (g : Loops base) : Bits := bits (deck g).val

theorem read_mul (g h : Loops base) : read (g * h) = read g + read h := by
  simp only [read, map_mul, Subgroup.coe_mul, bits_mul]

theorem read_char (i : V) : Character (fun g ↦ read g i) :=
  fun g h ↦ congrFun (read_mul g h) i

theorem read_zero (g : Loops base) : colour (read g) = 0 := (deck g).property

theorem read_vertex (g : Loops base) {w : Bits} {p : Arc origin (vertex w)}
    (hp : Sent project p (path g)) (hw : colour w = 0) : read g = w := by
  have h : deck g = (⟨flips w, flips_mem w hw⟩ : group) :=
    covering.isCancelSMul.right_cancel _ _ origin (endpoint g hp)
  rw [read, h]
  exact bits_flips w

end TopologyByExample.PolygonCover
