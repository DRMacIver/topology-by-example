/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib

/-!
# A tree cover on three copies of a continuum attached at a point

The finite wedge of three copies of a tree is again a tree. Its edges are the
three disjoint copies of the old edges, and the three root vertices become one.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Function Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge

/-- Three pointed sets with their base points identified. -/
abbrev Nodes {V : Type} (p : V) := Option (Fin 3 × {v : V // v ≠ p})

/-- Place a point on one of the three branches. -/
def put {V : Type} (p : V) (i : Fin 3) (a : V) : Nodes p := by
  classical
  exact if h : a = p then none else some (i, ⟨a, h⟩)

@[simp] theorem put_root {V : Type} (p : V) (i : Fin 3) : put p i p = none := by
  simp [put]

/-- Forget the branch. -/
def fold {V : Type} (p : V) : Nodes p → V
  | none => p
  | some z => z.2.val

@[simp] theorem fold_put {V : Type} (p : V) (i : Fin 3) (a : V) : fold p (put p i a) = a := by
  classical
  by_cases h : a = p <;> simp [put, fold, h]

theorem put_eq {V : Type} {p a b : V} {i j : Fin 3} :
    put p i a = put p j b ↔ a = b ∧ (i = j ∨ a = p) := by
  classical
  constructor
  · intro h
    have he : a = b := by simpa using congrArg (fold p) h
    subst b
    refine ⟨rfl, ?_⟩
    by_cases ha : a = p
    · exact Or.inr ha
    · exact Or.inl (by simpa [put, ha] using h)
  · rintro ⟨rfl, h | h⟩ <;> simp [h]

theorem exists_put {V : Type} {p : V} (z : Nodes p) : ∃ i a, put p i a = z := by
  cases z with
  | none => exact ⟨0, p, put_root _ _⟩
  | some z => exact ⟨z.1, z.2.val, by simp [put, z.2.property]⟩

/-- The graph whose edges lie in one branch and are old graph edges there. -/
def graph {V : Type} (G : SimpleGraph V) (p : V) : SimpleGraph (Nodes p) where
  Adj z w := ∃ i a b, put p i a = z ∧ put p i b = w ∧ G.Adj a b
  symm := by constructor; rintro _ _ ⟨i, a, b, rfl, rfl, hab⟩; exact ⟨i, b, a, rfl, rfl, hab.symm⟩
  loopless := by
    constructor
    intro z
    rintro ⟨i, a, b, ha, hb, hab⟩
    exact hab.ne (put_eq.mp (ha.trans hb.symm)).1

/-- Inclusion of each of the three copies into the graph. -/
def putHom {V : Type} (G : SimpleGraph V) (p : V) (i : Fin 3) : G →g graph G p where
  toFun := put p i
  map_rel' := fun {a b} hab => ⟨i, a, b, rfl, rfl, hab⟩

theorem graph_connected {V : Type} {G : SimpleGraph V} (hG : G.Connected) (p : V) :
    (graph G p).Connected := by
  have h (z : Nodes p) : (graph G p).Reachable none z := by
    obtain ⟨i, a, rfl⟩ := exists_put z
    rw [← put_root p i]
    exact (hG.preconnected p a).map (putHom G p i)
  exact ⟨fun z w => (h z).symm.trans (h w)⟩

/-- Every edge comes from one of the three copies. -/
def edge {V : Type} (G : SimpleGraph V) (p : V) (e : Fin 3 × G.edgeSet) :
    (graph G p).edgeSet := (putHom G p e.1).mapEdgeSet e.2

theorem edge_bijective {V : Type} (G : SimpleGraph V) (p : V) : Bijective (edge G p) := by
  constructor
  · rintro ⟨i, ⟨e, he⟩⟩ ⟨j, ⟨f, hf⟩⟩ h
    have hu := congrArg Subtype.val h
    change Sym2.map (put p i) e = Sym2.map (put p j) f at hu
    have hef := congrArg (Sym2.map (fold p)) hu
    simp only [Sym2.map_map, Function.comp_def, fold_put, Sym2.map_id', id_eq] at hef
    subst f
    suffices i = j by subst j; rfl
    clear h
    induction e using Sym2.ind with
    | _ a b =>
      change G.Adj a b at he
      rw [Sym2.map_mk, Sym2.map_mk, Sym2.eq_iff] at hu
      obtain ⟨h1, h2⟩ | ⟨h1, _⟩ := hu
      · rcases (put_eq.mp h1).2 with h | h <;> obtain ht | ht := (put_eq.mp h2).2
        · exact h
        · exact h
        · exact ht
        · exact (he.ne (h.trans ht.symm)).elim
      · exact (he.ne (put_eq.mp h1).1).elim
  · rintro ⟨e, he⟩
    induction e using Sym2.ind with
    | _ z w =>
      change (graph G p).Adj z w at he
      obtain ⟨i, a, b, rfl, rfl, hab⟩ := he
      exact ⟨(i, ⟨s(a, b), hab⟩), rfl⟩

theorem graph_isTree {V : Type} [Finite V] {G : SimpleGraph V} (hG : G.IsTree) (p : V) :
    (graph G p).IsTree := by
  classical
  let _ := Fintype.ofFinite V
  rw [SimpleGraph.isTree_iff_connected_and_card]
  refine ⟨graph_connected hG.connected p, ?_⟩
  have old := hG.ncard_edgeSet_add_one
  rw [← Nat.card_coe_set_eq] at old
  rw [← Nat.card_congr (Equiv.ofBijective _ (edge_bijective G p)), Nat.card_prod, Nat.card_fin]
  have hv : Nat.card (Nodes p) = 3 * (Fintype.card V - 1) + 1 := by
    simp [Nodes, Nat.card_eq_fintype_card, Fintype.card_subtype_compl]
  rw [hv]
  rw [Nat.card_eq_fintype_card (α := V)] at old
  omega

end TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge
