/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaSetSpaceTree
public import TopologyByExample.Theorems.GridProperties
import Mathlib.Tactic.TypeStar

/-!
# Scatteredness in countably compact Δ-spaces

In a Urysohn space every nonempty perfect subspace has two disjoint
nonempty perfect subspaces. Recursion contradicts the binary tree
obstruction in a countably compact Δ-space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DeltaSetSpace
variable {X : Type*} [TopologicalSpace X]

/-- A countably compact Urysohn Δ-space is scattered. -/
theorem scattered [CountablyCompactSpace X] [T25Space X] (h : DeltaSetSpace X) :
    ScatteredSpace X := by
  constructor
  intro S hs
  by_contra he
  let P := {F : Set X // Perfect F ∧ F.Nonempty}
  let root : P := ⟨closure S, hs.perfect_closure, (ne_empty_iff_nonempty.mp he).closure⟩
  have fork (p : P) :
      ∃ c : Bool → P, (∀ b, (c b).val ⊆ p.val) ∧ Disjoint (c false).val (c true).val := by
    obtain ⟨A, B, ⟨ha, hne, ha'⟩, ⟨hb, hne', hb'⟩, hd⟩ :=
      p.property.1.splitting p.property.2
    refine ⟨Bool.rec ⟨A, ha, hne⟩ ⟨B, hb, hne'⟩, ?_, hd⟩
    rintro (_ | _)
    · exact ha'
    exact hb'
  choose child hsub hd using fork
  let T (u : ℕ → Bool) : ℕ → P := Nat.rec root fun n p ↦ child p (u n)
  have same (u v : ℕ → Bool) (n : ℕ) (hp : ∀ i < n, u i = v i) : T u n = T v n := by
    induction n with
    | zero => rfl
    | succ n ih =>
      change child (T u n) (u n) = child (T v n) (v n)
      rw [ih (fun i hi ↦ hp i (Nat.lt_succ_of_lt hi)), hp n (Nat.lt_succ_self n)]
  apply h.no_binary_tree (fun u n ↦ (T u n).val)
    (fun u n ↦ (T u n).property.1.isClosed) (fun u n ↦ (T u n).property.2)
    (fun u ↦ antitone_nat_of_succ_le fun _ ↦ hsub _ _)
    (fun u v n hp ↦ congrArg Subtype.val (same u v n hp))
  intro x u v hx hy
  funext n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    have hu : x ∈ (child (T u n) (u n)).val := mem_iInter.mp hx (n + 1)
    have hv : x ∈ (child (T v n) (v n)).val := mem_iInter.mp hy (n + 1)
    rw [same u v n ih] at hu
    cases h₁ : u n <;> cases h₂ : v n <;> try rfl
    · rw [h₁] at hu
      rw [h₂] at hv
      exact (disjoint_left.mp (hd _) hu hv).elim
    rw [h₁] at hu
    rw [h₂] at hv
    exact (disjoint_left.mp (hd _) hv hu).elim

end TopologyByExample.DeltaSetSpace
