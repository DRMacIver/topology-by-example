/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.NSVGammaNDefs
public import TopologyByExample.Forcing.RandomSouslin.Unbounded
public import TopologyByExample.Forcing.RandomTreeIteration.Step
public import TopologyByExample.Forcing.HereditaryRows.Principle
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionPromise.Fusion
import TopologyByExample.Forcing.RandomSouslin.Unrelated
import TopologyByExample.Forcing.HereditaryRows.Limits

/-!
# Finite free sets with finitely many bounded sets to be avoided

Let `S` be a relation on `ω₁` for which `α < β` whenever `S α β` holds. A set is free if `S` holds
for no two of its members, and bounded if all its finite subsets have strict upper bounds for `S`.
Suppose that all bounded sets are countable, and that each finite set has unboundedly many
elements `β` above it such that `S α β` holds for no element `α` of the finite set.

A condition consists of a finite free set and a finite set of bounded sets. A stronger condition
has a larger free set and more bounded sets, and its new elements are in no bounded set of the
weaker condition. The union of the finite free sets of a generic filter is an uncountable free set.

* `Thin`: the assumptions on the relation.
* `freeParts`, `promises`, `FLe`: the poset.
* `Thin.exists_bound`: a condition involves only countably many ordinals.
* `Catches.exists_persistent`: a covering property of families of countable sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel IndependentSplitting

/-- If the rows of `r` catch a family of subsets of a countable set, then the rows with index in an
unbounded set cover some member of the family again and again. -/
theorem Catches.exists_persistent {N : Set ZFSet.{u}} [TransitiveModel N] {I r E B : ZFSet.{u}}
    (h : Catches (aleph1In N) r E N) (hI : I ∈ N) (hIc : IsCountableIn N I) (hE : ∀ e ∈ E, e ⊆ I)
    (hr : r ∈ N) (hB : B ∈ N) (hBW : B ⊆ aleph1In N) (hBu : IsCofinalAleph1In N B) :
    ∃ e ∈ E, ∀ i ∈ e, ∀ γ ∈ aleph1In N, ∃ ξ ∈ B, γ ∈ ξ ∧ ZFSet.pair ξ i ∈ r := by
  have h1 := aleph1In_mem (M := N)
  let I' := ZFSet.sep (fun i ↦ ∃ γ ∈ aleph1In N, ∀ ξ ∈ B, γ ∈ ξ → ZFSet.pair ξ i ∉ r) I
  have hI' : I' ∈ N := sep_mem_of_definable (by zfdef) hI
  obtain ⟨α, hα, hb⟩ := exists_countable_bound hI'
    (isCountableIn_of_subset hI' hI ZFSet.sep_subset hIc)
    (R := fun i γ ↦ ∀ ξ ∈ B, γ ∈ ξ → ZFSet.pair ξ i ∉ r) (by zfdef)
    fun i hi ↦ (ZFSet.mem_sep.mp hi).2
  have hαN := trans h1 hα
  obtain ⟨e, he, hcov⟩ := h (ZFSet.sep (fun ξ ↦ α ∈ ξ) B) (sep_mem_of_definable (by zfdef) hB)
    (fun _ h ↦ hBW (ZFSet.mem_sep.mp h).1) fun β hβ ↦ by
      obtain ⟨ξ, hξ, h⟩ := hBu _ (union_mem_of_isOrdinal isOrdinal_aleph1In hα hβ)
      have ho := isOrdinal_aleph1In.mem (hBW hξ)
      exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, (isOrdinal_aleph1In.mem hα).mem_of_subset_of_mem ho
        (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) h⟩, (isOrdinal_aleph1In.mem
          hβ).mem_of_subset_of_mem ho (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) h⟩
  refine ⟨e, he, fun i hi ↦ ?_⟩
  by_contra! hno
  obtain ⟨γ, hγ, hno⟩ := hno
  obtain ⟨γ', hγ', hno'⟩ := hb i (ZFSet.mem_sep.mpr ⟨hE e he hi, γ, hγ, hno⟩)
  obtain ⟨ξ, hξ, hri⟩ := hcov i hi
  obtain ⟨hξB, hαξ⟩ := ZFSet.mem_sep.mp hξ
  exact hno' ξ hξB (mem_aleph1In_trans (hBW hξB) hγ' hαξ) hri

namespace FreePoset

/-- A relation `S` on `ω₁` with countable bounded sets, for which each finite set has unboundedly
many unrelated elements above it. -/
structure Thin (N : Set ZFSet.{u}) [TransitiveModel N] (S : ZFSet.{u}) : Prop where
  /-- The relation belongs to the model. -/
  mem : S ∈ N
  /-- The relation is included in the order of the countable ordinals. -/
  sub : ∀ p ∈ S, ∃ α ∈ aleph1In N, ∃ β ∈ aleph1In N, p = ZFSet.pair α β ∧ α ∈ β
  /-- Bounded sets are countable. -/
  bounded : ∀ A ∈ N, A ⊆ aleph1In N → BoundedSetIn N (aleph1In N) S A → IsCountableIn N A
  /-- Each finite set has unboundedly many unrelated elements above it. -/
  above : ∀ c ∈ N, FinitePartIn N (aleph1In N) c → ∀ γ ∈ aleph1In N,
    ∃ β ∈ aleph1In N, γ ∈ β ∧ ∀ α ∈ c, ZFSet.pair α β ∉ S

/-- Related ordinals are different, and the second one is larger. -/
theorem Thin.lt {N : Set ZFSet.{u}} [TransitiveModel N] {S : ZFSet.{u}} (h : Thin N S)
    (α β : ZFSet.{u}) (hp : ZFSet.pair α β ∈ S) : α ∈ β := by
  obtain ⟨α', -, β', -, he, hlt⟩ := h.sub _ hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact hlt

/-- The finite free sets of countable ordinals. -/
@[expose] noncomputable def freeParts (N : Set ZFSet.{u}) [TransitiveModel N] (S : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun s ↦ ∀ α ∈ s, ∀ β ∈ s, α ∈ β → ZFSet.pair α β ∉ S)
    (nsvFinSubsetsIn N (aleph1In N))

/-- The bounded sets of countable ordinals. -/
@[expose] noncomputable def boundedSets (N : Set ZFSet.{u}) [TransitiveModel N] (S : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun A ↦ BoundedSetIn N (aleph1In N) S A) (powersetIn N (aleph1In N))

/-- The finite sets of bounded sets. -/
@[expose] noncomputable def promises (N : Set ZFSet.{u}) [TransitiveModel N] (S : ZFSet.{u}) :
    ZFSet.{u} :=
  nsvFinSubsetsIn N (boundedSets N S)

/-- The condition `(s, F)` is stronger than `(t, H)`: the new elements of `s` are in no member
of `H`. -/
@[expose] def FLe (s F t H : ZFSet.{u}) : Prop :=
  t ⊆ s ∧ H ⊆ F ∧ ∀ α ∈ s, α ∉ t → ∀ z ∈ H, α ∉ z

/-- The order is reflexive. -/
theorem FLe.refl {s F : ZFSet.{u}} : FLe s F s F :=
  ⟨fun _ h ↦ h, fun _ h ↦ h, fun _ h h' ↦ (h' h).elim⟩

/-- The order is transitive. -/
theorem FLe.trans {s F t H r K : ZFSet.{u}} (h : FLe s F t H) (h' : FLe t H r K) :
    FLe s F r K := by
  refine ⟨fun _ hx ↦ h.1 (h'.1 hx), fun _ hx ↦ h.2.1 (h'.2.1 hx), fun α hα hr z hz ↦ ?_⟩
  by_cases ht : α ∈ t
  exacts [h'.2.2 α ht hr z hz, h.2.2 α hα ht z (h'.2.1 hz)]

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S s F A r E I : ZFSet.{u}}

/-- Membership in the set of finite free sets. -/
theorem mem_freeParts : s ∈ freeParts N S ↔ s ∈ N ∧ s ⊆ aleph1In N ∧ {x | x ∈ s}.Finite ∧
    ∀ α ∈ s, ∀ β ∈ s, α ∈ β → ZFSet.pair α β ∉ S := by
  rw [freeParts, ZFSet.mem_sep, mem_nsvFinSubsetsIn aleph1In_mem]
  exact ⟨fun ⟨⟨h1, h2, h3⟩, h4⟩ ↦ ⟨h1, h2, CohenSymmetry.finite_out h3, h4⟩,
    fun ⟨h1, h2, h3, h4⟩ ↦ ⟨⟨h1, h2, PartitionPromise.isFiniteIn_of_finite h1 h3⟩, h4⟩⟩

/-- Membership in the set of bounded sets. -/
theorem mem_boundedSets : A ∈ boundedSets N S ↔ A ∈ N ∧ A ⊆ aleph1In N ∧
    ∀ c ∈ N, c ⊆ A → {x | x ∈ c}.Finite →
      ∃ β ∈ aleph1In N, ∀ α ∈ c, α ∈ β ∧ ZFSet.pair α β ∈ S := by
  rw [boundedSets, ZFSet.mem_sep, mem_powersetIn aleph1In_mem, and_assoc]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall₂_congr fun c hc ↦ ?_
  rw [finitePartIn_iff hc, and_imp]

/-- Membership in the set of finite sets of bounded sets. -/
theorem mem_promises (h : boundedSets N S ∈ N) : F ∈ promises N S ↔
    F ∈ N ∧ F ⊆ boundedSets N S ∧ {x | x ∈ F}.Finite := by
  rw [promises, mem_nsvFinSubsetsIn h]
  exact ⟨fun ⟨h1, h2, h3⟩ ↦ ⟨h1, h2, CohenSymmetry.finite_out h3⟩,
    fun ⟨h1, h2, h3⟩ ↦ ⟨h1, h2, PartitionPromise.isFiniteIn_of_finite h1 h3⟩⟩

/-- The set of finite free sets belongs to the model. -/
theorem freeParts_mem (hS : S ∈ N) : freeParts N S ∈ N :=
  sep_mem_of_definable (by zfdef) (nsvFinSubsetsIn_mem aleph1In_mem)

/-- The set of bounded sets belongs to the model. -/
theorem boundedSets_mem (hS : S ∈ N) : boundedSets N S ∈ N :=
  sep_mem_of_definable (((BoundedSetIn.pureFormula 1 2 3 0).toDefinable1 (M := N)
    [aleph1In N, ZFSet.omega, S] (by simp [aleph1In_mem, omega_mem, hS])).of_iff fun ρ _ ↦
      (forall_prop_of_true (q := fun _ ↦ BoundedSetIn N (aleph1In N) S (ρ 0)) rfl :
        (ZFSet.omega = ZFSet.omega → _) ↔ _)) (powersetIn_mem aleph1In_mem)

/-- The set of finite sets of bounded sets belongs to the model. -/
theorem promises_mem (hS : S ∈ N) : promises N S ∈ N := nsvFinSubsetsIn_mem (boundedSets_mem hS)

/-- The sets of predecessors are bounded. -/
theorem Thin.preds_mem (hS : Thin N S) {β : ZFSet.{u}} (hβ : β ∈ aleph1In N) :
    ZFSet.sep (fun α ↦ ZFSet.pair α β ∈ S) (aleph1In N) ∈ boundedSets N S := by
  have h1 := aleph1In_mem (M := N)
  have hSN := hS.mem
  have hβN := TransitiveModel.trans h1 hβ
  refine mem_boundedSets.mpr ⟨sep_mem_of_definable (by zfdef) h1, ZFSet.sep_subset,
    fun c _ hc _ ↦ ⟨β, hβ, fun α hα ↦ ?_⟩⟩
  have := (ZFSet.mem_sep.mp (hc hα)).2
  exact ⟨hS.lt _ _ this, this⟩

/-- The elements of the members of a finite set of bounded sets have a common bound. -/
theorem Thin.exists_bound (hS : Thin N S) (hF : F ∈ promises N S) (hs : s ∈ freeParts N S) :
    ∃ δ ∈ aleph1In N, ∀ α, (α ∈ s ∨ ∃ z ∈ F, α ∈ z) → α ∈ δ := by
  classical
  obtain ⟨-, hFB, hFf⟩ := (mem_promises (boundedSets_mem hS.mem)).mp hF
  obtain ⟨-, hsW, hsf, -⟩ := mem_freeParts.mp hs
  have hz (z : ZFSet.{u}) (hz : z ∈ F) : ∃ β ∈ aleph1In N, ∀ α ∈ z, α ∈ β := by
    obtain ⟨h1, h2, -⟩ := mem_boundedSets.mp (hFB hz)
    exact exists_bound_of_isCountableIn_aleph1 h1 h2
      (hS.bounded z h1 h2 (ZFSet.mem_sep.mp (hFB hz)).2)
  choose! d hd hdz using hz
  obtain ⟨δ, hδ, h1⟩ := exists_bound_finset (M := N) hFf.toFinset d fun z hz ↦
    hd z (hFf.mem_toFinset.mp hz)
  obtain ⟨δ', hδ', h2⟩ := exists_bound_finset (M := N) hsf.toFinset id fun z hz ↦
    hsW (hsf.mem_toFinset.mp hz)
  have hu := union_mem_of_isOrdinal isOrdinal_aleph1In hδ hδ'
  have hu' := isLimitOrdinal_aleph1In.2.2 _ hu
  have ho := isOrdinal_aleph1In.mem hu'
  have h3 := h1 _ hu' ((isOrdinal_aleph1In.mem hδ).mem_of_subset_of_mem ho
    (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) (ZFSet.mem_insert _ _))
  have h4 := h2 _ hu' ((isOrdinal_aleph1In.mem hδ').mem_of_subset_of_mem ho
    (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) (ZFSet.mem_insert _ _))
  refine ⟨_, hu', fun α hα ↦ ?_⟩
  rcases hα with hα | ⟨z, hz, hα⟩
  · exact h4 α (hsf.mem_toFinset.mpr hα)
  · exact mem_aleph1In_trans hu' (hdz z hz α hα) (h3 z (hFf.mem_toFinset.mpr hz))

end FreePoset

end TopologyByExample.Forcing
