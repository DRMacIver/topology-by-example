/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Isometry
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Fintype.Sets

/-!
# Finite extensions of partial isometries via labelled graphs

We will construct a finite metric extension of a finite metric space `A` on which all partial
isometries of `A` extend to isometries. We use the idea of unwinding non-metric cycles from
Hubička, Konečný and Nešetřil, *A combinatorial proof of the extension property for partial
isometries*, §§3–4. We allow parallel edges of different lengths. This lets us start with the
full symmetric group and treat the initial graph extension by the same construction as all
subsequent steps.

A graph uses only lengths from `A`. The image of `A` must carry the correct edges, but at first
it may also carry other edges. `SoundTo n` says that walks of at most `n` steps cannot shorten
edges. In particular, `SoundTo 1` makes the length of an edge unique.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.MetricExtension

open Function

variable {A V W : Type} [MetricSpace A]

/-- An undirected loopless graph labelled by positive distances from `A`. -/
structure Graph (A : Type) [MetricSpace A] (V : Type) where
  /-- An edge of length `r` between the two vertices. -/
  Edge : V → V → ℝ → Prop
  /-- Edges have no preferred orientation. -/
  symm : ∀ {x y r}, Edge x y r → Edge y x r
  /-- There are no loops. -/
  ne : ∀ {x y r}, Edge x y r → x ≠ y
  /-- All lengths belong to the positive spectrum of the given space. -/
  spectrum : ∀ {x y r}, Edge x y r → ∃ a b : A, a ≠ b ∧ r = dist a b

namespace Graph

variable {G : Graph A V} {H : Graph A W} {x y z : V} {r s : ℝ} {m n : ℕ}

/-- Every edge has strictly positive length. -/
theorem pos (h : G.Edge x y r) : 0 < r := by
  obtain ⟨a, b, hab, rfl⟩ := G.spectrum h
  exact dist_pos.mpr hab

/-- Walks are indexed both by number of edges and by total length. -/
inductive Walk (G : Graph A V) : V → V → ℕ → ℝ → Prop
  /-- The stationary walk. -/
  | nil (x : V) : Walk G x x 0 0
  /-- Prepend one edge. -/
  | cons {x y z : V} {r s : ℝ} {n : ℕ} :
      G.Edge x y r → Walk G y z n s → Walk G x z (n + 1) (r + s)

/-- A walk between two vertices gives one in any image preserving edge labels. -/
theorem Walk.map (f : V → W) (hf : ∀ {x y r}, G.Edge x y r → H.Edge (f x) (f y) r)
    (p : G.Walk x y n s) : H.Walk (f x) (f y) n s := by
  induction p with
  | nil => exact .nil _
  | cons h _ ih => exact .cons (hf h) ih

/-- A walk using one edge. -/
theorem single (h : G.Edge x y r) : G.Walk x y 1 r := by
  simpa only [add_zero] using Walk.cons h (Walk.nil y)

/-- Concatenation adds costs. -/
theorem Walk.append (p : G.Walk x y m r) (q : G.Walk y z n s) :
    G.Walk x z (m + n) (r + s) := by
  induction p with
  | nil => simpa only [zero_add] using q
  | cons h _ ih =>
    rw [Nat.succ_add, add_assoc]
    exact .cons h (ih q)

/-- Reversal does not change cost. -/
theorem Walk.reverse (p : G.Walk x y n r) : G.Walk y x n r := by
  induction p with
  | nil => exact .nil _
  | cons h _ ih =>
    rw [add_comm (_ : ℝ)]
    exact ih.append (single (G.symm h))

/-- Walk lengths are nonnegative. -/
theorem Walk.nonneg (p : G.Walk x y n r) : 0 ≤ r := by
  induction p with
  | nil => exact le_rfl
  | cons h _ ih => exact add_nonneg (pos h).le ih

/-- A positive lower bound per edge gives a lower bound for every walk. -/
theorem Walk.lower {δ : ℝ} (hd : ∀ a b : A, a ≠ b → δ ≤ dist a b)
    (p : G.Walk x y n r) : (n : ℝ) * δ ≤ r := by
  induction p with
  | nil => simp only [Nat.cast_zero, zero_mul, le_refl]
  | @cons _ _ _ r _ _ h _ ih =>
    obtain ⟨a, b, hab, rfl⟩ := G.spectrum h
    rw [Nat.cast_succ, add_mul, one_mul, add_comm]
    exact add_le_add (hd _ _ hab) ih

/-- No walk of at most `n` edges shortens a single edge. -/
def SoundTo (G : Graph A V) (n : ℕ) : Prop :=
  ∀ ⦃x y r⦄, G.Edge x y r → ∀ ⦃m s⦄, G.Walk x y m s → m ≤ n → r ≤ s

/-- No edge can be parallel to a stationary walk. -/
theorem soundTo_zero (G : Graph A V) : G.SoundTo 0 := by
  intro x y r he m s p hm
  cases p with
  | nil => exact (G.ne he rfl).elim
  | cons => exact (Nat.not_succ_le_zero _ hm).elim

/-- A permutation preserving all edge labels in both directions. -/
def Aut (G : Graph A V) (σ : Equiv.Perm V) : Prop :=
  ∀ x y r, G.Edge (σ x) (σ y) r ↔ G.Edge x y r

/-- The graph contains the given metric space and extends all its partial isometries. -/
structure Witness (G : Graph A V) (e : A → V) : Prop where
  /-- The original metric gives correctly labelled edges. -/
  edge : ∀ ⦃a b⦄, a ≠ b → G.Edge (e a) (e b) (dist a b)
  /-- Each isometry of a subspace into `A` extends along the inclusion. -/
  extend : ∀ (s : Set A) (f : s → A), Isometry f →
    ∃ σ : Equiv.Perm V, G.Aut σ ∧ ∀ a : s, σ (e a) = e (f a)

/-- A copy preserving all positive edges is injective. -/
theorem Witness.injective {e : A → V} (he : G.Witness e) : Injective e :=
  fun _ _ h ↦ Classical.byContradiction fun hne ↦ G.ne (he.edge hne) h

/-- Every positive length is attached to every pair of distinct vertices. -/
def initial (A : Type) [MetricSpace A] : Graph A A where
  Edge x y r := x ≠ y ∧ ∃ a b : A, a ≠ b ∧ r = dist a b
  symm h := ⟨h.1.symm, h.2⟩
  ne h := h.1
  spectrum h := h.2

/-- On the initial multigraph, every permutation works. -/
theorem initial_witness (A : Type) [MetricSpace A] [Finite A] :
    (initial A).Witness id where
  edge a b h := ⟨h, a, b, h, rfl⟩
  extend s f hf := by
    obtain ⟨σ, hσ⟩ := Equiv.Perm.exists_extending_pair (fun x : s ↦ x.val) f
      Subtype.val_injective hf.injective
    exact ⟨σ, fun _ _ _ ↦ and_congr_left' (not_congr σ.injective.eq_iff), hσ⟩

end Graph
end TopologyByExample.MetricExtension
