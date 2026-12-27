/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.RowOpen

/-!
# Transferring an open test from the relative closure

A point in the relative sequential closure that passes a test has
a passing witness in the original set. The relative ambient set
can be taken countable.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

/-- The complement of a sequentially open predicate is closed. -/
theorem near_closed {P : ZFSet.{u} → Prop} (h : D.Near W P) (hs : X ⊆ D.tuples W) :
    D.Closed W X (ZFSet.sep (fun z ↦ ¬ P z) (D.tuples W)) := by
  intro f hf B hb z hz hl he
  refine ZFSet.mem_sep.mpr ⟨hs hz, fun hp ↦ ?_⟩
  obtain ⟨k, -, h₁, h₂⟩ := D.near_term h hf hb (hs hz) hl hp
    (Q := fun x ↦ x ∈ ZFSet.sep (fun z ↦ ¬ P z) (D.tuples W)) he
  exact (ZFSet.mem_sep.mp h₂).2 h₁

/-- The starting points must meet every test passed by a point of the hull. -/
theorem near_hull {P : ZFSet.{u} → Prop} (hw : W ∈ V) (h : D.Near W P)
    (hs : X ⊆ D.tuples W) (hz : z ∈ D.hull W X U) (hp : P z) :
    ∃ x ∈ X, x ∈ U ∧ P x := by
  have ht : D.tuples W ∈ V := funsIn_mem hw D.names
  have hc : ZFSet.sep (fun z ↦ ¬ P z) (D.tuples W) ∈ V :=
    sep_mem_of_definable (by zfdef [h.formula]) ht
  by_contra! hn
  have he := D.hull_le hw hc ZFSet.sep_subset (D.near_closed h hs)
    (fun x hx hu ↦ ZFSet.mem_sep.mpr ⟨hs hx, hn x hx hu⟩) hz
  exact (ZFSet.mem_sep.mp he).2 hp

/-- Uniform definability of the internal powerset. -/
theorem def_power : Definable2 V (fun y x ↦ y = powersetIn V x) := by
  have h : DefinablePred V (fun ρ ↦ ∀ w ∈ V, w ∈ ρ 0 ↔ w ⊆ ρ 1) := by zfdef
  refine h.of_iff fun ρ hv ↦ ?_
  beta_reduce
  rw [← equal_ground (hv 0) (powersetIn_mem (hv 1))]
  exact forall_congr' fun w ↦ forall_congr' fun hw ↦ by rw [mem_powersetIn (hv 1), and_iff_right hw]

/-- Closedness is uniform also in the coordinate set. -/
theorem def_closed : Definable3 V D.Closed := by
  have hy := D.names
  have hp : Indices.pool V ∈ V := Indices.pool_mem
  unfold Closed Joint strings tuples
  zfdef [D.def_limit, def_projects (V := V), Deck.def_apply (V := V), def_funcs (V := V),
    def_eventually (V := V)]
  all_goals first
    | exact fun _ ha _ hb ↦ apply_mem ha hb
    | exact fun _ ha _ hb ↦ funsIn_mem ha hb

/-- All relations on arbitrary partial rows. -/
def relations :=
  powersetIn V (ZFSet.prod D.T (powersetIn V (ZFSet.prod D.T D.Y)))

/-- All these relations are contained in a single ground set. -/
theorem relations_mem : D.relations ∈ V :=
  powersetIn_mem (prod_mem D.tree (powersetIn_mem (prod_mem D.tree D.names)))

/-- A row is a ground relation on the full tree. -/
theorem row_sub (ha : α ∈ aleph1In V) :
    D.rows α ⊆ powersetIn V (ZFSet.prod D.T D.Y) := by
  intro z hz
  refine (mem_powersetIn (prod_mem D.tree D.names)).mpr ⟨trans (D.rows_mem ha) hz, ?_⟩
  intro p h
  obtain ⟨v, hv, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((D.row_func ha hz).1 h)
  exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hv).1, hy⟩

/-- Canonical relations on one level are in the common space. -/
theorem at_relations (ha : α ∈ aleph1In V) (hf : F ∈ V) (hs : F ⊆ ZFSet.prod D.T (D.rows α)) :
    F ∈ D.relations := by
  refine (mem_powersetIn (prod_mem D.tree (powersetIn_mem (prod_mem D.tree D.names)))).mpr
    ⟨hf, fun p hp ↦ ?_⟩
  obtain ⟨t, ht, z, hz, rfl⟩ := ZFSet.mem_prod.mp (hs hp)
  exact ZFSet.pair_mem_prod.mpr ⟨ht, D.row_sub ha hz⟩

end Chart

end TopologyByExample.Forcing.LevelSelection
