/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RealStars
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.LocalCountability
import Mathlib.Analysis.Real.Cardinality

/-!
# Local covering obstructions in real stars

At the root indexed by zero, consider edges terminating there with
fixed depths and distinct initial points in the unit interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.RealStars

open Node Leaf Space

variable {v : Bool}

private abbrev Index := Ioo (0 : ℝ) 1

private instance : Uncountable Index :=
  Cardinal.aleph0_lt_mk_iff.mp (by
    rw [Cardinal.mk_Ioo_real zero_lt_one]
    exact Cardinal.aleph0_lt_continuum)

private def spoke (m : ℕ) (i : Index) : Edge :=
  ⟨i.val, 0, 0, m, by simpa [Real.dist_eq, abs_of_pos i.property.1] using i.property.2⟩

private theorem spoke_injective (m : ℕ) : Function.Injective (spoke m) :=
  fun _ _ h ↦ Subtype.ext (congrArg Edge.x h)

private theorem near_zero {V : Set (Space v)} (hv : V ∈ 𝓝 (node (root 0))) :
    ∃ m, ∀ i j, leaf (row (spoke m i) (some true) j) ∈ V := by
  obtain ⟨U, hs, ho, hx⟩ := mem_nhds_iff.mp hv
  obtain ⟨m, hm⟩ := ho _ hx
  exact ⟨m, fun _ _ ↦ hs (hm _ ⟨rfl, le_rfl⟩)⟩

private def cover (n : ℕ) : Space v → Set (Space v)
  | node p => basic v p n
  | leaf a => {leaf a}

private theorem open_cover (n : ℕ) : ∀ z : Space v, IsOpen (cover n z)
  | node p => open_basic _ p _
  | leaf a => open_leaf a

private theorem covered (n : ℕ) : ∀ z : Space v, z ∈ cover n z
  | node _ => node_mem.mpr rfl
  | leaf _ => mem_singleton _

private theorem hits_once {m : ℕ} (z : Space v) :
    {i | leaf (row (spoke m i) (some true) 0) ∈ cover (m+1) z}.Subsingleton := by
  intro i hi j hj
  cases z with
  | leaf a =>
    have he := (show leaf (row (spoke m i) (some true) 0) = (leaf a : Space v) from hi).trans
      (show leaf (row (spoke m j) (some true) 0) = (leaf a : Space v) from hj).symm
    exact spoke_injective _ (Leaf.row.inj (Space.leaf.inj he)).1
  | node p =>
    cases p with
    | root => exact ((Nat.not_succ_le_self m) (leaf_mem.mp hi).2).elim
    | arm => exact spoke_injective _ ((leaf_mem.mp hi).1.symm.trans (leaf_mem.mp hj).1)

theorem not_locallyLindelof (v : Bool) : ¬ LocallyLindelofSpace (Space v) := by
  intro h
  obtain ⟨A, ha, hl⟩ := h.out (node (root 0))
  obtain ⟨m, hm⟩ := near_zero ha
  obtain ⟨S, hs, hc⟩ := hl.elim_countable_subcover (cover (m+1)) (open_cover _)
    (fun z _ ↦ mem_iUnion.mpr ⟨_, covered _ z⟩)
  apply not_countable_univ (α := Index)
  refine (hs.biUnion (fun z _ ↦ (hits_once (m := m) z).countable)).mono ?_
  intro i _
  obtain ⟨z, hz, hi⟩ := mem_iUnion₂.mp (hc (hm i 0))
  exact mem_iUnion₂.mpr ⟨_, hz, hi⟩

private theorem node_only {p : Node} {z : Space v} (h : node p ∈ cover 0 z) : node p = z := by
  cases z with
  | node q => exact congrArg node (node_mem.mp h)
  | leaf => contradiction

theorem not_paraLindelof (v : Bool) : ¬ ParaLindelofSpace (Space v) := by
  intro h
  have hc : ⋃₀ range (cover (v := v) 0) = univ :=
    eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self x, covered 0 x⟩
  obtain ⟨V, hv, hl⟩ := h.refineCover _ (forall_mem_range.mpr (open_cover _)) hc
  obtain ⟨T, ht, hk⟩ := hl (node (root 0))
  obtain ⟨m, hm⟩ := near_zero ht
  have hex (i : Index) : ∃ U ∈ V 0, node (arm (spoke m i) true) ∈ U :=
    mem_sUnion.mp ((hv 0).cover.symm.subset (mem_univ _))
  choose W hw hx using hex
  have hi : Function.Injective W := by
    intro i j he
    obtain ⟨_, ⟨z, rfl⟩, hs⟩ := (hv 0).refines _ (hw j)
    have he' := (node_only (hs (he ▸ hx i))).trans (node_only (hs (hx j))).symm
    exact spoke_injective _ (Node.arm.inj (Space.node.inj he')).1
  apply not_countable_univ (α := Index)
  refine countable_of_injective_of_countable_image hi.injOn (hk.mono ?_)
  rintro _ ⟨i, _, rfl⟩
  obtain ⟨n, hn⟩ := (hv 0).isOpen _ (hw i) _ (hx i)
  exact ⟨hw i, _, hn (row (spoke m i) (some true) n) ⟨rfl, .inr rfl, .inr le_rfl⟩, hm i n⟩

end TopologyByExample.RealStars
