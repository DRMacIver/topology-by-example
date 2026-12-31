/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Tracked.Space
public import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Paths through the successive splittings

A path is a partial function recording the nonzero decisions. At an active node,
zero continues the old path, a positive integer marks a new path, and the value
ω ends the path. Infinitely many marks also end a path at their supremum. In
particular every active path is already determined by finitely many marks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {x p a b i j z : ZFSet.{u}}

/-- Values at a splitting, including the terminal value. -/
def labels : ZFSet.{u} := insert ZFSet.omega ZFSet.omega

theorem labels_mem : labels ∈ V := insert_mem omega_mem omega_mem

/-- The possible marks on a path, before imposing the compatibility conditions. -/
def marks (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} := ZFSet.prod (aleph1In V) labels

theorem marks_mem : marks V ∈ V := prod_mem aleph1In_mem labels_mem

/-- A finite history with no terminal mark can be extended. -/
def Live (p : ZFSet.{u}) : Prop := {z | z ∈ p}.Finite ∧ ZFSet.omega ∉ ran p

theorem Live.mono (h : Live x) (hs : p ⊆ x) : Live p :=
  ⟨h.1.subset fun _ hz ↦ hs hz, fun he ↦ h.2 (mem_ran.mpr
    ((mem_ran.mp he).imp fun _ hz ↦ hs hz))⟩

/-- At each recorded decision the preceding history is still live. -/
structure Path (V : Set ZFSet.{u}) [TransitiveModel V] (x : ZFSet.{u}) : Prop where
  mem : x ∈ V
  sub : x ⊆ marks V
  fn : IsFunction x
  pos : ∅ ∉ ran x
  prior : ∀ a ∈ dom x, Live (restrict x a)

/-- All paths of the model, including those ending after infinitely many marks. -/
def paths (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.sep (fun x ↦
    (∀ a ∈ dom x, ∀ i ∈ ran x, ZFSet.pair a i ∈ x → apply x a = i) ∧ ∅ ∉ ran x ∧
    ∀ a ∈ dom x, restrict x a ∈ finSubsetsIn V (marks V) ∧ ZFSet.omega ∉ ran (restrict x a))
    (powersetIn V (marks V))

theorem paths_mem : paths V ∈ V := by
  have hf := finSubsetsIn_mem (M := V) marks_mem
  have hw := omega_mem (M := V)
  have h0 := empty_mem V
  exact sep_mem_of_definable (by zfdef) (powersetIn_mem marks_mem)

theorem mem_paths : x ∈ paths V ↔ Path V x := by
  rw [paths, ZFSet.mem_sep, mem_powersetIn marks_mem]
  constructor
  · rintro ⟨⟨h, hs⟩, he, h0, hp⟩
    refine ⟨h, hs, ⟨?_, ?_⟩, h0, fun a ha ↦
      ⟨finite_of_mem_finSubsetsIn marks_mem (hp a ha).1, (hp a ha).2⟩⟩
    · intro z hz
      obtain ⟨a, -, i, -, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
      exact ⟨_, _, rfl⟩
    · intro a i j hi hj
      have ha := mem_dom.mpr ⟨_, hi⟩
      exact (he a ha i (mem_ran.mpr ⟨_, hi⟩) hi).symm.trans
        (he a ha j (mem_ran.mpr ⟨_, hj⟩) hj)
  · intro h
    exact ⟨⟨h.mem, h.sub⟩, fun _ _ _ _ he ↦ apply_eq_of_mem h.fn he, h.pos, fun a ha ↦
      ⟨mem_finSubsetsIn_of_finite marks_mem (h.prior a ha).1
        (fun _ hz ↦ h.sub (mem_restrict.mp hz).1), (h.prior a ha).2⟩⟩

/-- Points of the remainder. -/
def branches (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ x ∈ finSubsetsIn V (marks V) ∧ ZFSet.omega ∉ ran x) (paths V)

theorem branches_mem : branches V ∈ V := by
  have hf := finSubsetsIn_mem (M := V) marks_mem
  have hw := omega_mem (M := V)
  exact sep_mem_of_definable (by zfdef) paths_mem

theorem mem_branches : x ∈ branches V ↔ Path V x ∧ Live x := by
  rw [branches, ZFSet.mem_sep, mem_paths, mem_finSubsetsIn_iff marks_mem]
  exact ⟨fun h ↦ ⟨h.1, h.2.1.2, h.2.2⟩, fun h ↦ ⟨h.1, ⟨h.1.sub, h.2.1⟩, h.2.2⟩⟩

/-- Terminal paths. -/
def ends (V : Set ZFSet.{u}) [TransitiveModel V] := paths V \ branches V

theorem ends_mem : ends V ∈ V := sdiff_mem paths_mem branches_mem

theorem mem_ends : x ∈ ends V ↔ Path V x ∧ ¬ Live x := by
  rw [ends, ZFSet.mem_sdiff, mem_paths, mem_branches]
  exact ⟨fun h ↦ ⟨h.1, fun hl ↦ h.2 ⟨h.1, hl⟩⟩, fun h ↦ ⟨h.1, fun he ↦ h.2 he.2⟩⟩

/-- Active histories at the splitting indexed by a countable ordinal. -/
def nodes (V : Set ZFSet.{u}) [TransitiveModel V] (a : ZFSet.{u}) :=
  ZFSet.sep (fun s ↦ dom s ⊆ a) (branches V)

theorem nodes_mem (ha : a ∈ V) : nodes V a ∈ V :=
  sep_mem_of_definable (by zfdef) branches_mem

theorem mem_nodes : p ∈ nodes V a ↔ p ∈ branches V ∧ dom p ⊆ a := ZFSet.mem_sep

theorem nodes_mono (h : a ⊆ b) : nodes V a ⊆ nodes V b :=
  fun _ hp ↦ mem_nodes.mpr ⟨(mem_nodes.mp hp).1, fun _ hx ↦ h ((mem_nodes.mp hp).2 hx)⟩

theorem Path.dom_sub (h : Path V p) : dom p ⊆ aleph1In V := by
  intro a ha
  obtain ⟨i, hi⟩ := mem_dom.mp ha
  exact (ZFSet.pair_mem_prod.mp (h.sub hi)).1

theorem Path.value (h : Path V p) (a : ZFSet.{u}) : apply p a ∈ labels := by
  by_cases ha : a ∈ dom p
  · exact (ZFSet.pair_mem_prod.mp (h.sub (pair_apply_mem h.fn ha))).2
  rw [apply_eq_empty_of_notMem_dom ha]
  exact ZFSet.mem_insert_of_mem _ (zfNat_mem_omega 0)

theorem Path.mark_iff (h : Path V p) : ZFSet.pair a i ∈ p ↔ apply p a = i ∧ i ≠ ∅ := by
  refine ⟨fun hi ↦ ⟨apply_eq_of_mem h.fn hi, fun he ↦ h.pos (mem_ran.mpr ⟨a, he ▸ hi⟩)⟩, ?_⟩
  rintro ⟨rfl, he⟩
  exact pair_apply_mem h.fn (by_contra fun hm ↦ he (apply_eq_empty_of_notMem_dom hm))

theorem Path.initial (h : Path V p) (ha : a ∈ V) : Path V (restrict p a) := by
  refine ⟨restrict_mem h.mem ha, fun _ hz ↦ h.sub (mem_restrict.mp hz).1,
    isFunction_restrict h.fn, ?_, ?_⟩
  · exact fun he ↦ h.pos (mem_ran.mpr ((mem_ran.mp he).imp fun _ hz ↦
      (pair_mem_restrict.mp hz).1))
  · rw [dom_restrict]
    intro b hb
    refine (h.prior b (ZFSet.mem_inter.mp hb).1).mono ?_
    exact fun _ hz ↦ mem_restrict.mpr
      ⟨(mem_restrict.mp (mem_restrict.mp hz).1).1, (mem_restrict.mp hz).2⟩

theorem Path.full (h : Path V x) (hxa : dom x ⊆ a) : restrict x a = x := by
  ext z
  refine ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ ?_⟩
  obtain ⟨b, i, rfl⟩ := h.fn.1 z hz
  exact pair_mem_restrict.mpr ⟨hz, hxa (mem_dom.mpr ⟨_, hz⟩)⟩

end TopologyByExample.Forcing.Tracked
