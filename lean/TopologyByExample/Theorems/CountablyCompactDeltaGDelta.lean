/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.DeltaSetSpaceTree
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.DeltaSetSpaceRank
import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Tactic.TypeStar

/-!
# Countably compact Δ-spaces with Gδ closed sets

A closed sublevel of a majorant can split any uncountable closed
set into two uncountable pieces. The Gδ condition then gives a
second closed piece, and the binary tree obstruction applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Cardinal Topology TopologicalSpace

namespace TopologyByExample.DeltaSetSpace

variable {X : Type*} [TopologicalSpace X]

private theorem split_closed (h : DeltaSetSpace X) {F : Set X} (hf : IsClosed F)
    (hu : ¬ F.Countable) : ∃ A ⊆ F, IsClosed A ∧ ¬ A.Countable ∧ ¬ (F \ A).Countable := by
  have : Infinite F := (show F.Infinite from fun he ↦ hu he.countable).to_subtype
  obtain ⟨e⟩ : Nonempty ((ℕ × F) ≃ F) := by
    apply Cardinal.eq.mp
    rw [mk_prod, mk_nat, lift_aleph0, lift_uzero, aleph0_mul_mk_eq]
  let u : ℕ × F → X := Subtype.val ∘ e
  have hi : Injective u := Subtype.val_injective.comp e.injective
  obtain ⟨v, hv⟩ := hi.hasLeftInverse
  obtain ⟨g, hg, hc⟩ := iff_majorants.mp h (Prod.fst ∘ v)
  let A (n : ℕ) := F ∩ {x | g x ≤ n}
  have hn : ¬ ∀ n, (A n).Countable := by
    intro he
    have hA : (⋃ n, A n).Countable := countable_iUnion he
    exact hu (hA.mono fun x hx ↦ subset_iUnion A (g x) ⟨hx, le_refl (g x)⟩)
  obtain ⟨n, hn⟩ := not_forall.mp hn
  refine ⟨A n, inter_subset_left, hf.inter (hc n), hn, fun ht ↦ hu ?_⟩
  let i (x : F) := u (n + 1, x)
  have hit : Injective i := hi.comp (Prod.mk_right_injective (n + 1))
  refine countable_univ_iff.mp ((ht.preimage hit).mono fun x _ ↦ ?_)
  refine ⟨(e _).property, fun hx ↦ ?_⟩
  have hh := hg (u (n + 1, x))
  rw [comp_apply, hv] at hh
  exact Nat.not_succ_le_self n (hh.trans hx.2)

variable [GDeltaSpace X]

private theorem split_pair (h : DeltaSetSpace X) {F : Set X} (hf : IsClosed F)
    (hu : ¬ F.Countable) : ∃ A B : Set X,
      (IsClosed A ∧ ¬ A.Countable ∧ A ⊆ F) ∧
      (IsClosed B ∧ ¬ B.Countable ∧ B ⊆ F) ∧ Disjoint A B := by
  obtain ⟨A, hs, ha, hn, ht⟩ := split_closed h hf hu
  obtain ⟨V, ho, he⟩ := (GDeltaSpace.out ha).eq_iInter_nat
  have hb : ¬ ∀ n, (F ∩ (V n)ᶜ).Countable := by
    intro hc
    apply ht
    refine (countable_iUnion hc).mono fun x hx ↦ ?_
    have hm := hx.2
    rw [he, mem_iInter, not_forall] at hm
    obtain ⟨n, hnx⟩ := hm
    exact mem_iUnion.mpr ⟨n, hx.1, hnx⟩
  obtain ⟨n, hb⟩ := not_forall.mp hb
  refine ⟨A, _, ⟨ha, hn, hs⟩, ⟨hf.inter (ho n).isClosed_compl, hb, inter_subset_left⟩,
    disjoint_left.mpr fun x hx hy ↦ hy.2 ?_⟩
  exact mem_iInter.mp (he ▸ hx) n

/-- A countably compact Δ-space in which all closed sets are Gδ is countable. -/
theorem countable_of_gdelta [CountablyCompactSpace X] (h : DeltaSetSpace X) :
    Countable X := by
  classical
  by_contra hx
  let P := {F : Set X // IsClosed F ∧ ¬ F.Countable}
  let root : P := ⟨univ, isClosed_univ, fun hc ↦ hx (countable_univ_iff.mp hc)⟩
  have fork (p : P) :
      ∃ c : Bool → P, (∀ b, (c b).val ⊆ p.val) ∧ Disjoint (c false).val (c true).val := by
    obtain ⟨A, B, ⟨ha, hn, hs⟩, ⟨hb, hm, ht⟩, hd⟩ := split_pair h p.property.1 p.property.2
    refine ⟨Bool.rec ⟨A, ha, hn⟩ ⟨B, hb, hm⟩, ?_, hd⟩
    rintro (_ | _)
    · exact hs
    exact ht
  choose child hsub hd using fork
  let T (u : ℕ → Bool) : ℕ → P := Nat.rec root fun n p ↦ child p (u n)
  have same (u v : ℕ → Bool) (n : ℕ) (hp : ∀ i < n, u i = v i) : T u n = T v n := by
    induction n with
    | zero => rfl
    | succ n ih =>
      change child (T u n) (u n) = child (T v n) (v n)
      rw [ih (fun i hi ↦ hp i (Nat.lt_succ_of_lt hi)), hp n (Nat.lt_succ_self n)]
  apply h.no_binary_tree (fun u n ↦ (T u n).val)
    (fun u n ↦ (T u n).property.1)
    (fun u n ↦ (show (T u n).val.Infinite from fun hf ↦ (T u n).property.2 hf.countable).nonempty)
    (fun u ↦ antitone_nat_of_succ_le fun _ ↦ hsub _ _)
    (fun u v n hp ↦ congrArg Subtype.val (same u v n hp))
  intro x u v hu hv
  funext n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    have h₁ : x ∈ (child (T u n) (u n)).val := mem_iInter.mp hu (n + 1)
    have h₂ : x ∈ (child (T v n) (v n)).val := mem_iInter.mp hv (n + 1)
    rw [same u v n ih] at h₁
    cases he : u n <;> cases hf : v n <;> try rfl
    · rw [he] at h₁
      rw [hf] at h₂
      exact (disjoint_left.mp (hd _) h₁ h₂).elim
    rw [he] at h₁
    rw [hf] at h₂
    exact (disjoint_left.mp (hd _) h₂ h₁).elim

/-- Both hypotheses are inherited by countably compact subspaces. -/
theorem countable_subspace_of_gdelta (h : DeltaSetSpace X) {K : Set X}
    (hk : IsCountablyCompact K) : K.Countable := by
  have := isCountablyCompact_iff_countablyCompactSpace.mp hk
  have : GDeltaSpace K := GDeltaSpace.of_isInducing IsEmbedding.subtypeVal.isInducing
  exact countable_of_gdelta (DeltaSetSpace.of_injective continuous_subtypeVal
    Subtype.val_injective h)

theorem compactSetsCountable_of_gdelta (h : DeltaSetSpace X) : CompactSetsCountable X :=
  fun _ hk ↦ h.countable_subspace_of_gdelta hk.isCountablyCompact

theorem stronglyKC_of_gdelta [KCSpace X] (h : DeltaSetSpace X) : StronglyKCSpace X := by
  refine ⟨fun K hk ↦ KCSpace.isClosed_of_isCompact K ?_⟩
  exact (h.countable_subspace_of_gdelta hk).isLindelof.isCompact hk

end TopologyByExample.DeltaSetSpace
