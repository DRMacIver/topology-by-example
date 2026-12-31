/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ProjectiveParity.Encoding
public import TopologyByExample.Theorems.ProjectiveParity.Labels
public import TopologyByExample.Theorems.ProjectiveFree.Tree
public import TopologyByExample.Theorems.ProjectiveTree.Space
public import TopologyByExample.Theorems.ProjectiveFree.Diamond

/-!
# A family of three binary projection spaces

Use three projections of the same integer tree, with a common
schedule visiting every triple of marker names cofinally.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveParity

open SuslinLine

open ProjectiveFree ProjectiveTree OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

open Cardinal hiding univ

/-- The names used to index rows form a set of size aleph one. -/
theorem mk_names : #Node = ℵ₁ := by
  have h : #Ω = ℵ₁ := (mk_congr levels.toEquiv).trans mk_height
  change #(Ω × ℕ) = _
  rw [mk_prod,lift_id,lift_id,mk_nat,h,
    mul_eq_left aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le aleph0_ne_zero]

/-- An integer tree and joint markers for three projections. -/
structure Family where
  /-- Integer rows indexed by height and natural number. -/
  rows : Ω → Row
  /-- The splitting and reflection assumptions. -/
  free : Free rows
  /-- Three names to be marked at each level. -/
  marks : OmegaOne → Fin 3 → Node
  /-- Every joint marking recurs cofinally. -/
  fresh : ∀ v a, ∃ b, a ≤ b ∧ marks b = v

/-- Diamond provides these data. -/
def family (h : OrdinalCombinatorics.Diamond) : Family := by
  have hc : #(Fin 3 → Node) ≤ ℵ₁ := by
    rw [mk_arrow,lift_id,lift_id,mk_names,mk_fintype,power_natCast]
    exact power_nat_le aleph0_lt_aleph_one.le
  exact ⟨_,(exists_free h).choose_spec,_,(recurring hc).choose_spec⟩

namespace Family

variable (P : Family)

/-- The single-colour marker data for one of the three projections. -/
def part (i : Fin 3) : Data Unit where
  tree := tree (encoding i) P.free
  mark a := node (encoding i) P.rows (P.marks a i)
  fresh x a := by
    obtain ⟨u,rfl⟩ := onto (encoding i) P.rows x
    obtain ⟨b,hb,he⟩ := P.fresh (fun _ ↦ u) a
    exact ⟨b,hb,by rw [he]⟩
  paint _ := ()
  colours _ a := ⟨a,le_rfl,rfl⟩

/-- Points in one projection space. -/
abbrev X (i : Fin 3) := (P.part i).Space

/-- The point named by a row. -/
def pt (i : Fin 3) (u : Node) : P.X i := node (encoding i) P.rows u

/-- Every point is named by a row. -/
theorem pt_onto (i : Fin 3) : Surjective (P.pt i) := onto (encoding i) P.rows

/-- The height of the point is the level of the row. -/
theorem pt_height (i : Fin 3) (u : Node) :
    (P.part i).tree.height (P.pt i u) = levels u.1 := height_node _ _ _

/-- The projections preserve the prefix order. -/
theorem pt_prefix (i : Fin 3) {u v : Node} (h : Le P.rows u v) :
    (P.part i).tree.Prefix (P.pt i u) (P.pt i v) :=
  node_prefix h

/-- The original integer labels determine all bits below the point's height. -/
theorem pt_bit (i : Fin 3) (u : Node) {a : OmegaOne} (ha : a < levels u.1) :
    (P.part i).code (P.pt i u) a = bit i (label P.rows u a) := by
  have hx : a < (P.part i).tree.height (P.pt i u) := by rw [pt_height]; exact ha
  unfold Data.code Data.bit
  rw [ite_eq_left hx]
  change decide (project (encoding i) P.rows u a = 1) = _
  rw [entry ha]
  change decide ((if bit i (label P.rows u a) then (1 : ℤ) else -1) = 1) = _
  cases bit i (label P.rows u a) <;> decide

end Family

end TopologyByExample.ProjectiveParity
