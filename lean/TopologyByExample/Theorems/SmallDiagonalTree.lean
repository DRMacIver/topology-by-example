/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalSplitting
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Closed binary trees in compact spaces with small diagonal

At level n a thinning step may be imposed before each split. The
resulting closed tree has disjoint branches and only finitely many
distinct nodes at a fixed level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Function
open Cardinal hiding univ

namespace TopologyByExample.SmallDiagonal

variable {X : Type*} [TopologicalSpace X]

/-- Closed binary splittings indexed by branches and depths. -/
structure Splitting (X : Type*) [TopologicalSpace X] where
  /-- The node determined by the first n bits. -/
  node : (ℕ → Bool) → ℕ → Set X
  /-- Each node is closed. -/
  closed : ∀ u n, IsClosed (node u n)
  /-- Each node has points. -/
  inhabited : ∀ u n, (node u n).Nonempty
  /-- Descendants lie inside their ancestors. -/
  decreasing : ∀ u, Antitone (node u)
  /-- Only the first n bits matter. -/
  agree : ∀ u v n, (∀ i < n, u i = v i) → node u n = node v n
  /-- Different branches have disjoint intersections. -/
  unique : ∀ x u v, x ∈ (⋂ n, node u n) → x ∈ (⋂ n, node v n) → u = v

variable [CompactSpace X]

/-- Choose a binary splitting, thinning each node before the next split. -/
theorem splitting_thinning (h : SmallDiagonal X) (hu : ¬ Countable X)
    (D : ℕ → Set X) (hd : ∀ n F, IsClosed F → ¬ F.Countable →
      ∃ G ⊆ F, IsClosed G ∧ ¬ G.Countable ∧ (G ∩ D n).Countable) :
    ∃ T : Splitting X, ∀ u n, (T.node u (n + 1) ∩ D n).Countable := by
  let P := {F : Set X // IsClosed F ∧ ¬ F.Countable}
  let root : P := ⟨univ, isClosed_univ, fun hc ↦ hu (countable_univ_iff.mp hc)⟩
  have fork (n : ℕ) (p : P) :
      ∃ b : Bool → P, (∀ i, (b i).val ⊆ p.val) ∧ Disjoint (b false).val (b true).val ∧
        ∀ i, ((b i).val ∩ D n).Countable := by
    obtain ⟨G, hg, hgc, hgu, hgd⟩ := hd n p.val p.property.1 p.property.2
    obtain ⟨B, hb, C, hc, hbu, hcu, hbc⟩ := h.split_uncountable hgu
    let b : Bool → P := Bool.rec
      ⟨closure B, isClosed_closure, fun h ↦ hbu (h.mono subset_closure)⟩
      ⟨closure C, isClosed_closure, fun h ↦ hcu (h.mono subset_closure)⟩
    have hs (i : Bool) : (b i).val ⊆ G := by
      cases i
      · exact closure_minimal hb hgc
      exact closure_minimal hc hgc
    exact ⟨b, fun i ↦ (hs i).trans hg, hbc, fun i ↦
      hgd.mono (inter_subset_inter_left _ (hs i))⟩
  choose b hb hs hd using fork
  let t (u : ℕ → Bool) : ℕ → P := Nat.rec root fun n p ↦ b n p (u n)
  have same (u v : ℕ → Bool) (n : ℕ) (hp : ∀ i < n, u i = v i) : t u n = t v n := by
    induction n with
    | zero => rfl
    | succ n ih =>
      change b n (t u n) (u n) = b n (t v n) (v n)
      rw [ih (fun i hi ↦ hp i (Nat.lt_succ_of_lt hi)), hp n (Nat.lt_succ_self n)]
  refine ⟨⟨fun u n ↦ (t u n).val, fun u n ↦ (t u n).property.1, fun u n ↦ ?_,
    fun u ↦ antitone_nat_of_succ_le fun n ↦ hb n (t u n) (u n),
    fun u v n hp ↦ congrArg Subtype.val (same u v n hp), ?_⟩, fun u n ↦ hd n (t u n) (u n)⟩
  · exact ne_empty_iff_nonempty.mp fun he ↦ (t u n).property.2 (he ▸ countable_empty)
  intro x u v hu hv
  funext n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    have hl : x ∈ (b n (t u n) (u n)).val := mem_iInter.mp hu (n + 1)
    have hr : x ∈ (b n (t v n) (v n)).val := mem_iInter.mp hv (n + 1)
    rw [same u v n ih] at hl
    cases h₁ : u n <;> cases h₂ : v n <;> try rfl
    · rw [h₁] at hl
      rw [h₂] at hr
      exact (disjoint_left.mp (hs _ _) hl hr).elim
    rw [h₁] at hl
    rw [h₂] at hr
    exact (disjoint_left.mp (hs _ _) hr hl).elim

/-- Uncountability suffices for a closed splitting. -/
theorem splitting (h : SmallDiagonal X) (hu : ¬ Countable X) : Nonempty (Splitting X) := by
  obtain ⟨T, -⟩ := h.splitting_thinning hu (fun _ ↦ ∅) fun _ F hc hf ↦
    ⟨F, subset_rfl, hc, hf, countable_empty.mono inter_subset_right⟩
  exact ⟨T⟩

/-- Distinct branches yield distinct points. -/
theorem Splitting.points (T : Splitting X) :
    ∃ f : (ℕ → Bool) → X, Injective f ∧ ∀ u n, f u ∈ T.node u n := by
  choose f hf using fun u ↦ IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (T.node u) (fun n ↦ T.decreasing u (Nat.le_succ n)) (T.inhabited u)
    (T.closed u 0).isCompact (T.closed u)
  exact ⟨f, fun u v he ↦ T.unique _ u v (hf u) (he.symm ▸ hf v), fun u ↦ mem_iInter.mp (hf u)⟩

/-- An uncountable compact space with a small diagonal has at least continuum many points. -/
theorem continuum_le (h : SmallDiagonal X) (hu : ¬ Countable X) : 𝔠 ≤ #X := by
  obtain ⟨T⟩ := h.splitting hu
  obtain ⟨f, hf, -⟩ := T.points
  have he : #(ℕ → Bool) = 𝔠 := by simp
  simpa only [he, lift_uzero, lift_continuum] using lift_mk_le_lift_mk_of_injective hf

end TopologyByExample.SmallDiagonal
