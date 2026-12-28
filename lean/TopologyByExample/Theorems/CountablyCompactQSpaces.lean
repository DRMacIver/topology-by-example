/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.DeltaSetSpaceCover
public import TopologyByExample.Theorems.DeltaSetSpaceTree
import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Tactic.TypeStar

/-!
# Countably compact Q-spaces

Every uncountable closed set in a Q-space has two disjoint uncountable closed
subsets. The binary tree obstruction for countably compact Δ-spaces applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Cardinal TopologicalSpace

namespace TopologyByExample.EverySubsetGDelta

variable {X : Type*} [TopologicalSpace X]

/-- Countably compact Q-spaces are countable. -/
theorem countable_of_countablyCompact [CountablyCompactSpace X] (h : EverySubsetGDelta X) :
    Countable X := by
  classical
  by_contra hx
  let P := {F : Set X // IsClosed F ∧ ¬ F.Countable}
  let root : P := ⟨univ, isClosed_univ, fun hc ↦ hx (countable_univ_iff.mp hc)⟩
  have fork (p : P) :
      ∃ c : Bool → P, (∀ b, (c b).val ⊆ p.val) ∧ Disjoint (c false).val (c true).val := by
    have : Infinite p.val :=
      (show p.val.Infinite from fun hf ↦ p.property.2 hf.countable).to_subtype
    obtain ⟨e⟩ : Nonempty ((p.val ⊕ p.val) ≃ p.val) := by
      apply Cardinal.eq.mp
      rw [mk_sum, lift_id, add_eq_self (aleph0_le_mk _)]
    let g : p.val ⊕ p.val → X := Subtype.val ∘ e
    have hi : Injective g := Subtype.val_injective.comp e.injective
    have child (f : p.val → p.val ⊕ p.val) (hf : Injective f) :
        ∃ A : P, A.val ⊆ range (g ∘ f) := by
      obtain ⟨F, hF, he⟩ := h.closed_cover (range (g ∘ f))
      have : ¬ ∀ n, (F n).Countable := by
        intro hc
        apply p.property.2
        apply countable_univ_iff.mp
        apply countable_of_injective_of_countable_image (hi.comp hf).injOn
        rw [image_univ, ← he]
        exact countable_iUnion hc
      obtain ⟨n, hn⟩ := not_forall.mp this
      exact ⟨⟨F n, hF n, hn⟩, (subset_iUnion F n).trans he.subset⟩
    obtain ⟨A, ha⟩ := child Sum.inl Sum.inl_injective
    obtain ⟨B, hb⟩ := child Sum.inr Sum.inr_injective
    refine ⟨Bool.rec A B, ?_, disjoint_left.mpr ?_⟩
    · rintro (_ | _) x hx'
      · obtain ⟨a, rfl⟩ := ha hx'
        exact (e (.inl a)).property
      obtain ⟨b, rfl⟩ := hb hx'
      exact (e (.inr b)).property
    intro x hx' hy
    obtain ⟨a, rfl⟩ := ha hx'
    obtain ⟨b, he⟩ := hb hy
    exact Sum.inr_ne_inl (hi he)
  choose child hsub hd using fork
  let T (u : ℕ → Bool) : ℕ → P := Nat.rec root fun n p ↦ child p (u n)
  have same (u v : ℕ → Bool) (n : ℕ) (hp : ∀ i < n, u i = v i) : T u n = T v n := by
    induction n with
    | zero => rfl
    | succ n ih =>
      change child (T u n) (u n) = child (T v n) (v n)
      rw [ih (fun i hi ↦ hp i (Nat.lt_succ_of_lt hi)), hp n (Nat.lt_succ_self n)]
  apply h.deltaSet.no_binary_tree (fun u n ↦ (T u n).val)
    (fun u n ↦ (T u n).property.1)
    (fun u n ↦ (show (T u n).val.Infinite from fun hf ↦ (T u n).property.2 hf.countable).nonempty)
    (fun u ↦ antitone_nat_of_succ_le fun _ ↦ hsub _ _)
    (fun u v n hp ↦ congrArg Subtype.val (same u v n hp))
  intro x u v hx' hy
  funext n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    have hu : x ∈ (child (T u n) (u n)).val := mem_iInter.mp hx' (n + 1)
    have hv : x ∈ (child (T v n) (v n)).val := mem_iInter.mp hy (n + 1)
    rw [same u v n ih] at hu
    cases h₁ : u n <;> cases h₂ : v n <;> try rfl
    · rw [h₁] at hu
      rw [h₂] at hv
      exact (disjoint_left.mp (hd _) hu hv).elim
    rw [h₁] at hu
    rw [h₂] at hv
    exact (disjoint_left.mp (hd _) hv hu).elim

/-- The Q-space property passes to compact subspaces. -/
theorem all_compact_sets_countable (h : EverySubsetGDelta X) : CompactSetsCountable X := by
  intro K hk
  have := isCompact_iff_compactSpace.mp hk
  exact countable_of_countablyCompact (h.of_injective continuous_subtypeVal Subtype.val_injective)

end TopologyByExample.EverySubsetGDelta
