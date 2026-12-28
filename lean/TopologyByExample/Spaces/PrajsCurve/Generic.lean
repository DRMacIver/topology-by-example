/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrajsCurve.Graph
import Mathlib.SetTheory.Cardinal.NatCard
import Mathlib.Data.Fintype.Option
import Mathlib.Basic.Finite.Sigma

/-!
# A generic sequence of connected epimorphisms

At stage n solve every extension problem with at most n vertices in each
target graph. A final refinement makes the projections shrink closed stars.
Compare Panagiotopoulos and Solecki, A combinatorial model for the Menger
curve, Theorem 3.1.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.PrajsCurve

namespace Tower

variable {n : ℕ} {G H K : Graph}

private theorem epi_equiv (e : G ≃ H)
    (h : ∀ u v, H.edge (e u) (e v) ↔ G.edge u v) : Epi e where
  hom a b ha := (h a b).mpr ha
  onto a b he := by
    obtain ⟨u, rfl⟩ := e.surjective a
    obtain ⟨v, rfl⟩ := e.surjective b
    exact ⟨_, _, rfl, rfl, (h _ _).mp he⟩
  fiber a := Linked.clique (fun x (hx : e x = a) y (hy : e y = a) ↦
    (e.injective (hx.trans hy.symm)) ▸ G.loop _)

private structure Code (n : ℕ) where
  size : Fin (n + 1)
  rel : Fin size.val → Fin size.val → Prop
  loop : ∀ x, rel x x
  symm : ∀ {x y}, rel x y → rel y x

private instance : Finite (Code n) := by
  let f (C : Code n) : Σ k : Fin (n + 1), Fin k.val → Fin k.val → Prop :=
    ⟨C.size, C.rel⟩
  apply Finite.of_injective f
  rintro ⟨_, _, _, _⟩ ⟨_, _, _, _⟩ h
  cases h
  rfl

private def Code.graph (c : Code n) : Graph :=
  ⟨Fin c.size.val, inferInstance, c.rel, c.loop, c.symm⟩

private theorem encode (h : Nat.card G ≤ n) :
    ∃ (c : Code n) (e : G ≃ c.graph), Epi e ∧ Epi e.symm := by
  let e := Finite.equivFin G
  let c : Code n := ⟨⟨_, Nat.lt_succ_of_le h⟩,
    fun u v ↦ G.edge (e.symm u) (e.symm v), fun _ ↦ G.loop _, fun h ↦ G.symm h⟩
  let k : G ≃ c.graph := e
  refine ⟨c, k, epi_equiv k ?_, epi_equiv k.symm (fun _ _ ↦ Iff.rfl)⟩
  intro u v
  change G.edge (e.symm (e u)) (e.symm (e v)) ↔ G.edge u v
  rw [e.symm_apply_apply, e.symm_apply_apply]

private structure Request (n : ℕ) (G : Graph) where
  A : Code n
  B : Code n
  f : G → A.graph
  g : B.graph → A.graph
  epi_f : Epi f
  epi_g : Epi g

private instance : Finite (Request n G) := by
  let π (r : Request n G) :
      Σ a : Code n, Σ b : Code n, (G → a.graph) × (b.graph → a.graph) :=
    ⟨r.A, r.B, r.f, r.g⟩
  apply Finite.of_injective π
  rintro ⟨_, _, _, _, _, _⟩ ⟨_, _, _, _, _, _⟩ h
  cases h
  rfl

private def Solved (p : H → G) (r : Request n G) : Prop :=
  ∃ q : H → r.B.graph, Epi q ∧ r.g ∘ q = r.f ∘ p

private theorem solve (S : Set (Request n G)) :
    ∃ (H : Graph) (p : H → G), Epi p ∧ ∀ r ∈ S, Solved p r := by
  induction S, S.toFinite using Set.Finite.induction_on with
  | empty => exact ⟨G, id, Epi.identity G, fun _ h ↦ (notMem_empty _ h).elim⟩
  | @insert r S _ _ ih =>
    obtain ⟨H, p, hp, h⟩ := ih
    obtain ⟨K, u, v, hu, hv, e⟩ := Square.amalgamate (r.epi_f.comp hp) r.epi_g
    refine ⟨K, p ∘ u, hp.comp hu, ?_⟩
    rintro s (rfl | hs)
    · exact ⟨v, hv, e.symm⟩
    obtain ⟨q, hq, he⟩ := h s hs
    exact ⟨q ∘ u, hq.comp hu, congrArg (fun g ↦ g ∘ u) he⟩

private structure Next (n : ℕ) (G : Graph) where
  H : Graph
  down : H → G
  epi : Epi down
  tight : Tight down
  solved : ∀ r : Request n G, Solved down r

private theorem exists_next (n : ℕ) (G : Graph) : Nonempty (Next n G) := by
  obtain ⟨H, p, hp, h⟩ := solve (univ : Set (Request n G))
  refine ⟨⟨H.split, p ∘ Graph.collapse, hp.comp H.epi_collapse,
    H.tight_collapse.comp hp, ?_⟩⟩
  intro r
  obtain ⟨q, hq, he⟩ := h r (mem_univ _)
  exact ⟨q ∘ Graph.collapse, hq.comp H.epi_collapse,
    congrArg (fun g ↦ g ∘ Graph.collapse) he⟩

private def advance (n : ℕ) (G : Graph) : Next n G :=
  Classical.choice (exists_next n G)

private def base : Graph where
  Vertex := Option Bool
  finite := inferInstance
  edge a b := a = b ∨ a = none ∨ b = none
  loop _ := .inl rfl
  symm h := h.imp Eq.symm Or.symm

private def model : ℕ → Graph
  | 0 => base
  | n + 1 => (advance n (model n)).H

private def bond (n : ℕ) : model (n + 1) → model n :=
  (advance n (model n)).down

private theorem bond_epi (n : ℕ) : Epi (bond n) := (advance n (model n)).epi

private def first (n : ℕ) : model n :=
  Nat.rec (motive := fun n ↦ model n) (some false)
    (fun k x ↦ ((bond_epi k).surj x).choose) n

private def built : Tower where
  G := model
  root := first
  down := bond
  root_down n := ((bond_epi n).surj (first n)).choose_spec
  epi := bond_epi
  tight n := (advance n (model n)).tight
  conn n := by
    induction n with
    | zero =>
      intro x y _ _
      let m : model 0 := none
      have p : base.edge x m := Or.inr (Or.inr rfl)
      have q : base.edge m y := Or.inr (Or.inl rfl)
      exact ⟨.join (.step p) (.step q), Walk.inside_univ _⟩
    | succ n ih => exact (bond_epi n).connected ih
  far := some true
  apart := by
    change ¬ (some false = some true ∨ some false = none ∨ some true = none)
    decide

private theorem built_generic : built.Generic := by
  intro i A B f g hf hg
  let m := max i (max (Nat.card A) (Nat.card B))
  have hi : i ≤ m := le_max_left _ _
  obtain ⟨a, e, he, -⟩ :=
    encode (G := A) (show Nat.card A ≤ m from (le_max_left _ _).trans (le_max_right _ _))
  obtain ⟨b, d, -, hd⟩ :=
    encode (G := B) (show Nat.card B ≤ m from (le_max_right _ _).trans (le_max_right _ _))
  let r : Request m (model m) := ⟨a, b, e ∘ f ∘ built.proj hi, e ∘ g ∘ d.symm,
    he.comp (hf.comp (built.proj_epi hi)), he.comp (hg.comp hd)⟩
  obtain ⟨q, hq, eq⟩ := (advance m (model m)).solved r
  refine ⟨m + 1, Nat.le_succ_of_le hi, d.symm ∘ q, hd.comp hq, ?_⟩
  rw [built.proj_succ hi]
  exact funext fun x ↦ e.injective (congrFun eq x)

/-- There is a generic sequence starting with a three-vertex path and
shrinking closed stars. -/
theorem exists_generic : ∃ T : Tower, T.Generic :=
  ⟨built, built_generic⟩

end Tower

end TopologyByExample.PrajsCurve
