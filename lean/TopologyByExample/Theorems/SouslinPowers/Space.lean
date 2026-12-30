/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SouslinPowers.Family
public import TopologyByExample.Theorems.ProjectiveParity.Labels

/-!
# The sum of the binary projections

Each projection gets the marker topology with a single colour.
The only coordinates tested in a neighbourhood are the index
of its summand and a finite set of bits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectivePowers

open SuslinLine

open ProjectiveFree ProjectiveTree OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {I : Type} {n : ℕ}

namespace Family

variable (P : Family I)

open ProjectiveParity

/-- Single-colour marker data for one projection. -/
def part (i : I) : Data Unit where
  tree := tree (P.enc i) P.free
  mark a := node (P.enc i) P.rows (P.marks a i)
  fresh x a := by
    obtain ⟨u,rfl⟩ := onto (P.enc i) P.rows x
    obtain ⟨b,hb,he⟩ := P.fresh (fun _ ↦ u) a
    exact ⟨b,hb,by rw [he]⟩
  paint _ := ()
  colours _ a := ⟨a,le_rfl,rfl⟩

/-- One summand. -/
abbrev Piece (i : I) : Type := (P.part i).Space

/-- The disjoint sum of all the projections. -/
abbrev X := Σ i, P.Piece i

/-- The point represented by a given integer row in one projection. -/
def pt (i : I) (u : Node) : P.Piece i := node (P.enc i) P.rows u

/-- Every point of each summand is represented by an integer row. -/
theorem pt_onto (i : I) : Surjective (P.pt i) := onto _ _

/-- A point has the same height as its representing row. -/
theorem pt_height (i : I) (u : Node) :
    (P.part i).tree.height (P.pt i u) = levels u.1 := height_node _ _ _

/-- The binary code of a point in the sum. -/
def code (x : P.X) := (P.part x.1).code x.2

/-- The height of a point in the sum. -/
def rank (x : P.X) := (P.part x.1).tree.height x.2

/-- The cone in one summand above a projected integer row. -/
def cone (i : I) (u : Node) : Set P.X :=
  Sigma.mk i '' {y : P.Piece i | (P.part i).tree.Prefix (P.pt i u) y}

/-- An extension in the integer tree gives a point of the projected cone. -/
theorem mem_cone (i : I) {u v : Node} (h : Le P.rows u v) :
    (⟨i,P.pt i v⟩ : P.X) ∈ P.cone i u :=
  ⟨_,node_prefix h,rfl⟩

/-- Any bit below the root of a cone is fixed by the integer label. -/
theorem cone_bit {i : I} {u : Node} {x : P.X} (hx : x ∈ P.cone i u) {a : OmegaOne}
    (ha : a < levels u.1) : P.code x a = (P.enc i).bit (label P.rows u a) := by
  obtain ⟨y,hy,rfl⟩ := hx
  have ht : a < (P.part i).tree.height (P.pt i u) := by rw [pt_height]; exact ha
  refine ((P.part i).bit_prefix hy ht).trans ?_
  unfold Data.bit
  rw [ite_eq_left ht]
  change decide (project (P.enc i) P.rows u a = 1) = _
  rw [entry ha]
  change decide ((if (P.enc i).bit (label P.rows u a) then (1 : ℤ) else -1) = 1) = _
  cases (P.enc i).bit (label P.rows u a) <;> decide

/-- A neighbourhood contains all points of the same summand
agreeing in finitely many bits. -/
theorem cylinder {x : P.X} {U : Set P.X} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ F : Finset OmegaOne, ∀ y : P.X, y.1 = x.1 →
      (∀ a ∈ F, P.code y a = P.code x a) → y ∈ U := by
  obtain ⟨i,x⟩ := x
  obtain ⟨F,V,-,hm,h⟩ := (P.part i).rectangle (isOpen_sigma_iff.mp ho i) hx
  refine ⟨F,?_⟩
  rintro ⟨j,y⟩ (he : j = i) hy
  subst j
  exact h y hy hm

end Family

end TopologyByExample.ProjectivePowers
