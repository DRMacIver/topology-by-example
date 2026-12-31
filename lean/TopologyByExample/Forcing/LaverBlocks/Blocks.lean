/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Width
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Combinatorics.Often
import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import Mathlib.Data.Finset.Max
import TopologyByExample.Forcing.Model.Elements

/-!
# Finite sets with a bound at their first element

The Schreier family is a countable compact hereditary family of finite subsets of ω.
Among subsets of arbitrarily late terms of a sequence of blocks, take a maximal one.
Each point outside it can occur alongside it only finitely often. The same coding
works in a ground model and in all its forcing extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LaverBlocks

open TransitiveModel PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B D : ZFSet.{u}}

/-- The Schreier family, including the empty set. -/
def Blocks (D : ZFSet.{u}) : Prop :=
  ∀ a, a ∈ D ↔ a ⊆ ZFSet.omega ∧ {x | x ∈ a}.Finite ∧ ∀ i ∈ a, size a ≤ size i

/-- This family exists in every transitive model. -/
theorem exists_blocks (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ D ∈ V, Blocks D := by
  let P (a : ZFSet.{u}) := ∀ i ∈ a, HasInjectionIn V a i
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hP : Definable1 V P := by
    unfold P HasInjectionIn IsInjection
    zfdef
  refine ⟨_, sep_mem_of_definable hP (finSubsetsIn_mem hω), fun a ↦ ?_⟩
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨ha, hp⟩
    exact ⟨subset_of_mem_finSubsetsIn hω ha, finite_of_mem_finSubsetsIn hω ha,
      fun i hi ↦ size_le_of_injection (hp i hi)⟩
  rintro ⟨hs, hf, hle⟩
  have ha := mem_finSubsetsIn_of_finite hω hf hs
  refine ⟨ha, fun i hi ↦ (hasInjectionIn_iff_size (mem_of_mem_finSubsetsIn hω ha)
    (trans hω (hs hi)) ?_).mpr (hle _ hi)⟩
  exact (finite_of_mem_omega (hs hi)).encard_lt_top.ne

/-- A natural-number coding of all the blocks is available in the model. -/
theorem Blocks.countable (h : Blocks D) (hD : D ∈ V) : IsCountableIn V D := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  refine isCountableIn_of_subset hD (finSubsetsIn_mem hω) ?_ isCountableIn_finSubsetsIn_omega
  intro a ha
  obtain ⟨hs, hf, -⟩ := (h a).mp ha
  exact mem_finSubsetsIn_of_finite hω hf hs

theorem Blocks.empty (h : Blocks D) : ∅ ∈ D :=
  (h _).mpr ⟨ZFSet.empty_subset _, by
    simp only [ZFSet.notMem_empty, Set.ofPred_false, Set.finite_empty],
    fun i hi ↦ (ZFSet.notMem_empty i hi).elim⟩

theorem Blocks.subset (h : Blocks D) (ha : A ∈ D) (hs : B ⊆ A) : B ∈ D := by
  obtain ⟨hw, hf, hc⟩ := (h _).mp ha
  exact (h _).mpr ⟨fun _ hi ↦ hw (hs hi), hf.subset fun _ hi ↦ hs hi,
    fun i hi ↦ (size_mono hs).trans (hc i (hs hi))⟩

/-- No nonempty subfamily of blocks can have every member properly extendible. -/
theorem Blocks.maximal (h : Blocks D) {P : ZFSet.{u} → Prop}
    (hsub : ∀ a, P a → a ∈ D) (hne : ∃ a, P a) :
    ∃ a, P a ∧ ∀ b, P b → a ⊆ b → b = a := by
  classical
  by_cases hex : ∃ a, P a ∧ ∃ x, x ∈ a
  · obtain ⟨a, ha, i, hi⟩ := hex
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (((h a).mp (hsub a ha)).1 hi)
    let L (k : ℕ) := ∃ b, P b ∧ a ⊆ b ∧ size b = k
    have bound {b} (hb : P b) (hs : a ⊆ b) : size b ≤ n := by
      rw [← size_zfNat.{u}]
      exact ((h b).mp (hsub b hb)).2.2 _ (hs hi)
    have rep {b} (hb : P b) (hs : a ⊆ b) : ∃ k ≤ n, size b = k := by
      obtain ⟨k, hk⟩ := ENat.ne_top_iff_exists.mp (size_ne_top_of_le (bound hb hs))
      exact ⟨k, by exact_mod_cast (hk.symm ▸ bound hb hs : (k : ℕ∞) ≤ n), hk.symm⟩
    obtain ⟨k, hk, he⟩ := rep ha (fun _ x ↦ x)
    let s := (Finset.range (n + 1)).filter L
    obtain ⟨m, hm, hmax⟩ := s.exists_max_image id
      ⟨k, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le hk),
        a, ha, fun _ x ↦ x, he⟩⟩
    obtain ⟨b, hb, hab, hbe⟩ := (Finset.mem_filter.mp hm).2
    refine ⟨b, hb, fun c hc hbc ↦ ?_⟩
    have hac : a ⊆ c := fun _ hx ↦ hbc (hab hx)
    obtain ⟨l, hl, hce⟩ := rep hc hac
    have hlm : l ≤ m := hmax l (Finset.mem_filter.mpr
      ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le hl), c, hc, hac, hce⟩)
    have hle : size c ≤ size b := by rwa [hce, hbe, Nat.cast_le]
    exact ZFSet.ext fun x ↦ ⟨fun hx ↦ by
      by_contra hnot
      exact (not_lt.mpr hle) (((h b).mp (hsub b hb)).2.1.encard_lt_encard
        ⟨fun _ hy ↦ hbc hy, fun hs ↦ hnot (hs hx)⟩), fun hx ↦ hbc hx⟩
  obtain ⟨a, ha⟩ := hne
  exact ⟨a, ha, fun b hb hs ↦ ZFSet.ext fun x ↦
    ⟨fun hx ↦ (hex ⟨b, hb, x, hx⟩).elim, fun hx ↦ hs hx⟩⟩

open Hechler

/-- A family of blocks with unbounded indices admits a root and has arbitrarily
late extensions of that root with all new elements above a prescribed bound. -/
theorem Blocks.root (h : Blocks D) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hu : Often (fun k ↦ ∃ b ∈ D, P k b)) :
    ∃ a ∈ D, ∀ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, m ∈ k ∧
      ∃ b ∈ D, P k b ∧ a ⊆ b ∧ ∀ i ∈ b, i ∉ a → m ∈ i := by
  let R (a : ZFSet.{u}) := Often fun k ↦ ∃ b ∈ D, P k b ∧ a ⊆ b
  have hs (a) (ha : R a) : a ∈ D := by
    obtain ⟨_, -, -, _, hb, -, hab⟩ := ha _ ZFSet.omega_zero
    exact h.subset hb hab
  obtain ⟨a, ha, he⟩ := h.maximal hs ⟨∅, hu.mono (by
    rintro k _ ⟨b, hb, hp⟩
    exact ⟨b, hb, hp, ZFSet.empty_subset b⟩)⟩
  refine ⟨a, hs _ ha, fun m hm ↦ ?_⟩
  let L (i c : ZFSet.{u}) := i ∉ a → ∀ k ∈ ZFSet.omega,
    (∃ b ∈ D, P k b ∧ insert i a ⊆ b) → k ∈ c
  have bound (i) (_ : i ∈ insert m m) : ∃ c ∈ ZFSet.omega, L i c := by
    by_cases hi : i ∈ a
    · exact ⟨_, ZFSet.omega_zero, fun hn ↦ (hn hi).elim⟩
    have hn : ¬ R (insert i a) := by
      intro hr
      have eq := he _ hr (fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx)
      exact hi (eq ▸ ZFSet.mem_insert i a)
    obtain ⟨c, hc, h'⟩ := not_often hn
    exact ⟨c, hc, fun _ ↦ h'⟩
  obtain ⟨c, hc, h'⟩ := uniform (P := L)
    (fun _ _ _ hsub hL hi k hk hx ↦ hsub (hL hi k hk hx)) (ZFSet.omega_succ hm) bound
  obtain ⟨k, hk, hl, b, hb, hp, hab⟩ := ha _ (union_mem_omega hm hc)
  have hmk := mem_of_subset_of_mem hm hk (fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)) hl
  have hck := mem_of_subset_of_mem hc hk (fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)) hl
  refine ⟨k, hk, hmk, b, hb, hp, hab, fun i hib hia ↦ ?_⟩
  have hi := ((h b).mp hb).1 hib
  by_contra hn
  have hi' : i ∈ insert m m := ZFSet.mem_insert_iff.mpr
    (((isOrdinal_omega.mem hi).subset_iff_eq_or_mem (isOrdinal_omega.mem hm)).mp
      (omega_subset_of_not_mem hm hi hn))
  refine ZFSet.mem_irrefl _ ((isOrdinal_omega.mem hk).isTransitive.mem_trans
    (h' _ hi' hia k hk ⟨b, hb, hp, fun x hx ↦ ?_⟩) hck)
  exact (ZFSet.mem_insert_iff.mp hx).elim (fun e ↦ e.symm ▸ hib) (fun hy ↦ hab hy)

end TopologyByExample.Forcing.LaverBlocks
