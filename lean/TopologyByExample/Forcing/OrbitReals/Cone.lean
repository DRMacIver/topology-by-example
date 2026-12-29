/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTree.Coord
public import TopologyByExample.Forcing.FormulaMeta.Forcing
import TopologyByExample.Forcing.Capture.Frame.Formula.Membership
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Deciding a node on the moving branch

The decision table reads the branch from the first coordinate of a generic
filter. Any initial segment belonging to the ground model is decided by a
condition of the filter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitReals

open TransitiveModel OrbitTree TreePoset CaptureFormula ForcingPoset

/-- Evaluate the branch table on the first coordinate of the set of conditions. -/
def read (W D g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun ξ ↦ ∃ i ∈ W, (∃ p ∈ g, ZFSet.pair ∅ i ∈ p) ∧ ZFSet.pair i ξ ∈ D) W

theorem read_mem {V : Set ZFSet.{u}} [TransitiveModel V] {W D g : ZFSet.{u}}
    (hw : W ∈ V) (hd : D ∈ V) (hg : g ∈ V) : read W D g ∈ V :=
  sep_mem_of_definable (by zfdef) hw

theorem term_read : Term.{u} fun _ _ ρ ↦ read (ρ 0) (ρ 1) (ρ 2) := by
  refine Term.of_mem (fun _ _ _ h ↦ read_mem (h 0) (h 1) (h 2)) ?_
  simp only [read, ZFSet.mem_sep]
  uform_auto

theorem term_node : Term.{u} fun _ _ ρ ↦ node (ρ 0) (ρ 1) := by
  unfold node
  uform_auto

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {α D ξ : ZFSet.{u}} {hα : B.Index α}

theorem read_eq (hG : IsGeneric (B.poset hα) G) (D : ZFSet.{u}) :
    read (aleph1In M.carrier) D (genericSet (B.poset hα) G) =
      branch (aleph1In M.carrier) D (B.coord G ∅) := by
  refine ZFSet.ext fun i ↦ ?_
  simp only [read, branch, ZFSet.mem_sep, Book.mem_coord, mem_genericSet hG.subset, and_assoc]

theorem node_on_cone (hG : IsGeneric (B.poset hα) G) (hd : D ∈ M.carrier)
    (hξ : ξ ∈ M.carrier) (hn : node (branch (aleph1In M.carrier) D (B.coord G ∅)) ξ ∈ M.carrier) :
    ∃ p ∈ G, ∀ H, IsGeneric (B.poset hα) H → p ∈ H →
      node (branch (aleph1In M.carrier) D (B.coord H ∅)) ξ =
        node (branch (aleph1In M.carrier) D (B.coord G ∅)) ξ := by
  let P := B.poset hα
  have hu : Uniform.{u} fun _ _ ρ ↦ node (read (ρ 0) (ρ 1) (ρ 2)) (ρ 3) = ρ 4 := by
    uform_auto [term_read, term_node]
  have hh := P.on_cone (Name.env [P.checkName aleph1In_mem, P.checkName hd, P.genericName,
    P.checkName hξ, P.checkName hn]) _ hu hG
  simp only [forcing_simps] at hh
  obtain ⟨p, hp, h⟩ := hh (by rw [read_eq hG])
  exact ⟨_, hp, fun H hH hp ↦ by rw [← read_eq hH]; exact h H hH hp⟩

end TopologyByExample.Forcing.OrbitReals
