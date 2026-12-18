/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ManyChainsTop
import all TopologyByExample.Spaces.ManyChainsTop.Basic
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.PiBases
import all TopologyByExample.Theorems.Sapirovskii.Basic
public import TopologyByExample.Theorems.Networks
import all TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Operators.SparseTwin001
import Mathlib.Tactic.TypeStar

/-!
# A countable weak base for chains with a common top

An open set meeting the top must meet every chain. A weak base can enforce
that countable conjunction one step at a time. At the top require a tail
of chain zero, and at points of chain m require a tail of chain m + 1.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample

/-- Extend a countable weak base by the single neighbourhood of the new point. -/
theorem OpenExtension.weaklyFirstCountable {X : Type*} [TopologicalSpace X]
    [h : RadialMore.Weak X] : RadialMore.Weak (OpenExtension X) := by
  obtain ⟨B, hb, ha, ho⟩ := h.out
  let V : OpenExtension X → ℕ → Set (OpenExtension X) :=
    OpenExtension.rec (fun _ ↦ univ) (fun x n ↦ OpenExtension.some '' B x n)
  constructor
  refine ⟨V, ?_, ?_, fun U ↦ ?_⟩
  · intro x n
    cases x with
    | point => trivial
    | coe x => exact mem_image_of_mem _ (hb x n)
  · intro x n m hnm
    cases x with
    | point => exact Subset.rfl
    | coe x => exact image_mono (ha x hnm)
  rw [OpenExtension.isOpen_iff, ho]
  constructor
  · rintro ⟨hU, hp⟩ z hz
    cases z with
    | point => exact ⟨0, (hp hz).symm.subset⟩
    | coe x =>
      obtain ⟨n, hn⟩ := hU x hz
      exact ⟨n, image_subset_iff.mpr hn⟩
  · intro hU
    constructor
    · intro x hx
      obtain ⟨n, hn⟩ := hU (OpenExtension.some x) hx
      exact ⟨n, image_subset_iff.mp hn⟩
    · intro hp
      obtain ⟨n, hn⟩ := hU OpenExtension.point hp
      exact univ_subset_iff.mp hn

namespace OpenProblems.Solutions.TbeOp5131.ManyChainsTop

private theorem opens_top {U : Set ManyChainsTop} (ho : IsOpen U) {x : ManyChainsTop}
    (hx : x ∈ U) : top ∈ U :=
  (isOpen_iff.mp ho).1 x hx top (by cases x <;> trivial)

/-- The weak base at each point asks the next chain to contribute a tail. -/
theorem weaklyFirstCountable : RadialMore.Weak ManyChainsTop := by
  let next : ManyChainsTop → ℕ := fun x ↦
    match x with
    | none => 0
    | some (m, _) => m + 1
  let B (x : ManyChainsTop) (n : ℕ) : Set ManyChainsTop :=
    {y | mle x y ∨ ∃ k ≥ n, y = pt (next x) k}
  constructor
  refine ⟨B, ?_, ?_, fun U ↦ ?_⟩
  · intro x n
    left
    rcases pt_or_top x with rfl | ⟨m, k, rfl⟩
    · trivial
    · exact ⟨rfl, le_rfl⟩
  · rintro x a b hab y (h | ⟨k, h, rfl⟩)
    · exact Or.inl h
    · exact Or.inr ⟨_, hab.trans h, rfl⟩
  constructor
  · intro ho x hx
    have hu := isOpen_iff.mp ho
    obtain ⟨n, hn⟩ := hu.2 (opens_top ho hx) (next x)
    refine ⟨n, ?_⟩
    rintro y (h | ⟨k, h, rfl⟩)
    · exact hu.1 x hx y h
    · exact hu.1 _ hn _ ⟨rfl, h⟩
  · intro h
    have step {x : ManyChainsTop} (hx : x ∈ U) : ∃ k, pt (next x) k ∈ U := by
      obtain ⟨n, hn⟩ := h x hx
      exact ⟨n, hn (Or.inr ⟨n, le_rfl, rfl⟩)⟩
    refine isOpen_iff.mpr ⟨fun x hx y hy ↦ ?_, fun ht m ↦ ?_⟩
    · obtain ⟨_, hn⟩ := h x hx
      exact hn (.inl hy)
    · induction m with
      | zero => exact step ht
      | succ m ih =>
        obtain ⟨k, hk⟩ := ih
        exact step hk

/-- Every nonempty open set contains the top and also points distinct from it. -/
theorem no_isolated : ¬HasIsolatedPoint ManyChainsTop := by
  rintro ⟨x, ho⟩
  have hx := mem_singleton_iff.mp (opens_top ho (mem_singleton x))
  subst x
  obtain ⟨k, hk⟩ := (isOpen_iff.mp ho).2 (mem_singleton top) 0
  exact Option.some_ne_none _ (mem_singleton_iff.mp hk)

/-- Diagonalizing over the chains rules out a countable local π-base at the top. -/
theorem no_piCharacter : ¬CountablePiCharacter ManyChainsTop := by
  intro h
  obtain ⟨B, ⟨hb, href⟩, hc⟩ := h.out top
  have := hc.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat B
  have step (b : B) : ∃ k, pt (e b) k ∈ b.val := by
    obtain ⟨ho, x, hx⟩ := hb b b.property
    exact (isOpen_iff.mp ho).2 (opens_top ho hx) (e b)
  choose k hk using step
  have hn : Nonempty B := by
    obtain ⟨b, hb', _⟩ := href univ isOpen_univ (mem_univ _)
    exact ⟨⟨b, hb'⟩⟩
  let f := k ∘ invFun e
  obtain ⟨b, hb', hs⟩ := href _ (isOpen_sliceOpen f 0) (Or.inl rfl)
  let i : B := ⟨b, hb'⟩
  apply not_mem_sliceOpen f (Nat.zero_le (e i))
  apply hs
  change pt (e i) (k (invFun e (e i))) ∈ i.val
  rw [leftInverse_invFun he i]
  exact hk i

/-- Tails of individual chains and the singleton top form a countable k-network. -/
theorem countableKNetwork : CountableKNetwork ManyChainsTop := by
  classical
  let tail (m n : ℕ) : Set ManyChainsTop := {x | ∃ k ≥ n, x = pt m k}
  let N : Set (Set ManyChainsTop) := insert {top} (range (uncurry tail))
  constructor
  refine ⟨N, (countable_range _).insert _, ?_⟩
  intro K hc U ho hs
  by_cases ht : top ∈ U
  · have hu := isOpen_iff.mp ho
    let f (m : ℕ) := Nat.find (hu.2 ht m)
    have hf (m : ℕ) : pt m (f m) ∈ U := Nat.find_spec (hu.2 ht m)
    let I := {m : ℕ | ∃ k, pt m k ∈ K}
    let g (m : ℕ) := tail m (f m)
    refine ⟨insert {top} (g '' I), insert_subset (mem_insert _ _) ?_,
      ((finite_chains_of_isCompact hc).image g).insert _, ?_, ?_⟩
    · rintro _ ⟨m, _, rfl⟩
      exact Or.inr ⟨(m, f m), rfl⟩
    · intro x hx
      rcases pt_or_top x with rfl | ⟨m, k, rfl⟩
      · exact mem_sUnion.mpr ⟨_, mem_insert _ _, mem_singleton _⟩
      have hp : pt m k ∈ U := hs hx
      have h : f m ≤ k := Nat.find_min' (hu.2 ht m) hp
      exact mem_sUnion.mpr ⟨g m, Or.inr ⟨m, ⟨k, hx⟩, rfl⟩, k, h, rfl⟩
    · intro x hx
      obtain ⟨s, hs', hx⟩ := mem_sUnion.mp hx
      rcases hs' with rfl | ⟨m, _, rfl⟩
      · exact (mem_singleton_iff.mp hx).symm ▸ ht
      obtain ⟨k, hk, rfl⟩ := hx
      exact hu.1 _ (hf m) _ ⟨rfl, hk⟩
  · exact ⟨∅, empty_subset _, finite_empty, fun _ hx ↦ (ht (opens_top ho (hs hx))).elim,
      by simp⟩

/-- Each chain converges to the top, but a convergent set can meet only finitely many chains. -/
theorem no_alphaFour : ¬Alpha.Space .four ManyChainsTop := by
  intro h
  let s (m : ℕ) := range (pt m)
  have hv (m : ℕ) : (s m).Countable ∧ (s m).Infinite ∧ Alpha.Converges top (s m) := by
    refine ⟨countable_range _, infinite_range_of_injective ?_, ?_⟩
    · exact fun _ _ he ↦ congrArg Prod.snd (Option.some.inj he)
    intro U hU
    obtain ⟨V, hs, ho, ht⟩ := mem_nhds_iff.mp hU
    obtain ⟨n, hn⟩ := (isOpen_iff.mp ho).2 ht m
    refine ((finite_Iio n).image (pt m)).subset ?_
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    exact ⟨k, lt_of_not_ge (fun hnk ↦ hk (hs ((isOpen_iff.mp ho).1 _ hn _ ⟨rfl, hnk⟩))), rfl⟩
  obtain ⟨A, _, _, _, ha, hits⟩ := h.out top s hv (by simp)
  have ht : Tendsto (Subtype.val : A → ManyChainsTop) cofinite (𝓝 top) := by
    intro U hu
    exact mem_cofinite.mpr (((ha U hu).preimage Subtype.val_injective.injOn).subset
      fun a hn ↦ ⟨a.property, hn⟩)
  have hc := ht.isCompact_insert_range_of_cofinite
  have hi : {m | (s m ∩ A).Nonempty}.Infinite := hits
  apply hi
  refine (finite_chains_of_isCompact hc).subset ?_
  rintro m ⟨x, ⟨k, rfl⟩, hx⟩
  exact ⟨k, Or.inr ⟨⟨_, hx⟩, rfl⟩⟩

end OpenProblems.Solutions.TbeOp5131.ManyChainsTop
end TopologyByExample
