/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermDense

/-!
# Nested partitions by finite questions

A plan prescribes a schedule of finite sets for every cell. At step n
ask all questions scheduled for n in this and earlier cells, in both
directions. Every level of the tree is a partition into cylinders.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data)

/-- A list of finite requests for each cell. -/
abbrev Plan := Set d.Space → ℕ → Finset d.I

/-- A domain already tested and a schedule for later stages. -/
abbrev Node := Finset d.I × (ℕ → Finset d.I)

variable (P : d.Plan)

open Classical in
/-- Merge a new schedule with the old one. -/
def pending (g : d.Space) (s : d.Node) (n : ℕ) :=
  s.2 n ∪ P (d.cyl g s.1) n

open Classical in
/-- Refine the cell by asking for the image and preimage of each point due. -/
def split (g : d.Space) (n : ℕ) (s : d.Node) : d.Node :=
  let t := d.pending P g s
  (s.1 ∪ t n ∪ (t n).image (d.act g).symm, t)

/-- States on the branch through g. -/
def node (g : d.Space) : ℕ → d.Node
  | 0 => (∅, fun _ ↦ ∅)
  | n + 1 => d.split P g n (node g n)

/-- The cell at a given level through g. -/
def cell (g : d.Space) (n : ℕ) := d.cyl g (d.node P g n).1

theorem cell_mem (g : d.Space) (n : ℕ) : g ∈ d.cell P g n := d.mem_cyl _ _

theorem cell_anti (g : d.Space) : Antitone (d.cell P g) := by
  classical
  refine antitone_nat_of_succ_le fun n _ h x hx ↦ h x ?_
  exact Finset.mem_union_left _ (Finset.mem_union_left _ hx)

theorem cell_agree {g f : d.Space} {n : ℕ} (h : f ∈ d.cell P g n)
    {x} (hx : x ∈ (d.node P g n).1) : d.act f x = d.act g x := h _ hx

theorem split_agree {g f : d.Space} {n : ℕ} (h : f ∈ d.cell P g (n + 1))
    {x} (hx : x ∈ d.pending P g (d.node P g n) n) :
    d.act f x = d.act g x ∧ (d.act f).symm x = (d.act g).symm x := by
  classical
  have he : d.act f ((d.act g).symm x) = d.act g ((d.act g).symm x) :=
    h _ (Finset.mem_union_right _ (Finset.mem_image_of_mem _ hx))
  exact ⟨h x (Finset.mem_union_left _ (Finset.mem_union_right _ hx)),
    (d.act f).symm_apply_eq.mpr (by rw [he, Equiv.apply_symm_apply])⟩

theorem cyl_congr {g f : d.Space} {F : Finset d.I} (h : f ∈ d.cyl g F) :
    d.cyl f F = d.cyl g F := by
  ext y
  exact ⟨fun hy x hx ↦ (hy x hx).trans (h x hx), fun hy x hx ↦ (hy x hx).trans (h x hx).symm⟩

theorem node_eq {g f : d.Space} {n : ℕ} (h : f ∈ d.cell P g n) :
    d.node P f n = d.node P g n := by
  classical
  induction n with
  | zero => rfl
  | succ n ih =>
    have ht := d.cell_anti P g (Nat.le_succ n) h
    have ht' := ih ht
    have he : d.pending P f (d.node P f n) = d.pending P g (d.node P g n) := by
      rw [ht']
      funext k
      rw [pending, pending, d.cyl_congr ht]
    have hi : ((d.pending P g (d.node P g n) n : Finset d.I) : Set d.I).EqOn
        (d.act f).symm (d.act g).symm := fun _ hx ↦ (d.split_agree P h hx).2
    rw [node, node]
    unfold split
    dsimp only
    rw [he, ht', Finset.image_congr hi]

theorem cell_eq {g f : d.Space} {n : ℕ} (h : f ∈ d.cell P g n) :
    d.cell P f n = d.cell P g n := by
  rw [cell, d.node_eq P h, d.cyl_congr h, cell]

end Data

end TopologyByExample.PointwisePerm
