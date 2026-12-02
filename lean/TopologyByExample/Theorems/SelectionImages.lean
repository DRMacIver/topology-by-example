/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SelectionSequences
public import TopologyByExample.Theorems.EventualBounds
public import Mathlib.Topology.Instances.Nat
public import Mathlib.Topology.Constructions

/-!
# Baire-space images of Hurewicz and Menger spaces

Every continuous Baire-space image of a Hurewicz space is eventually bounded;
every such image of a Menger space is not dominating. Increasing covers by
finite-coordinate bounds give the actual witnesses. The gamma-cover argument
passes to distinct selected unions, so repeated enumerated sets cannot create
a spurious eventual bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X]

/-- A uniform bound on a finite initial segment of a Baire-space-valued map. -/
def prefixBound (f : X → ℕ → ℕ) (n m : ℕ) : Set X := {x | ∀ i ≤ n, f x i ≤ m}

omit [TopologicalSpace X] in
/-- Increasing the bound enlarges the prefix set. -/
theorem prefixBound_mono (f : X → ℕ → ℕ) (n : ℕ) : Monotone (prefixBound f n) := by
  intro m k h x hx i hi
  exact (hx i hi).trans h

/-- Finite-coordinate bound sets of continuous Baire-space maps are open. -/
theorem isOpen_prefixBound {f : X → ℕ → ℕ} (hf : Continuous f) (n m : ℕ) :
    IsOpen (prefixBound f n m) := by
  have he : prefixBound f n m = ⋂ i ∈ Finset.range (n + 1), {x | f x i ≤ m} := by
    ext x
    simp only [prefixBound, mem_ofPred_eq, mem_iInter, Finset.mem_range, Nat.lt_succ_iff]
  rw [he]
  exact isOpen_biInter_finset fun i _ ↦
    (isOpen_discrete {k : ℕ | k ≤ m}).preimage ((continuous_apply i).comp hf)

omit [TopologicalSpace X] in
/-- Every point satisfies some bound on each finite initial segment. -/
theorem exists_mem_prefixBound (f : X → ℕ → ℕ) (n : ℕ) (x : X) :
    ∃ m, x ∈ prefixBound f n m := by
  exact ⟨(Finset.range (n + 1)).sup (f x), fun i hi ↦
    Finset.le_sup (f := f x) (Finset.mem_range.mpr (Nat.lt_succ_of_le hi))⟩

omit [TopologicalSpace X] in
/-- An unbounded evaluation coordinate prevents every later prefix cover from being finite. -/
theorem noFiniteSubcover_prefixBound {f : X → ℕ → ℕ} {j n : ℕ}
    (hj : ¬BddAbove (range fun x ↦ f x j)) (hjn : j ≤ n) :
    NoFiniteSubcover (range (prefixBound f n)) := by
  intro F hF he
  obtain ⟨m, hm⟩ := exists_bound_finite_subfamily (prefixBound_mono f n) F hF
  apply hj
  refine ⟨m, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact hm (he.symm ▸ mem_univ x) j hjn

/-- Above an unbounded coordinate, prefix bounds form a nontrivial open cover. -/
theorem isOpenCover_prefixBound {f : X → ℕ → ℕ} (hf : Continuous f) {j n : ℕ}
    (hj : ¬BddAbove (range fun x ↦ f x j)) (hjn : j ≤ n) :
    IsOpenCover (range (prefixBound f n)) := by
  refine ⟨⟨range_nonempty _, ?_, ?_⟩, ?_⟩
  · intro x
    obtain ⟨m, hm⟩ := exists_mem_prefixBound f n x
    exact ⟨_, mem_range_self m, hm⟩
  · rintro ⟨m, hm⟩
    apply hj
    refine ⟨m, ?_⟩
    rintro _ ⟨x, rfl⟩
    exact (show x ∈ prefixBound f n m from hm.symm ▸ mem_univ x) j hjn
  · rintro _ ⟨m, rfl⟩
    exact isOpen_prefixBound hf n m

omit [TopologicalSpace X] in
/-- Pointwise bounded Baire-space images have a common eventual bound. -/
theorem isEventuallyBounded_range_of_pointwise {f : X → ℕ → ℕ}
    (hf : ∀ n, BddAbove (range fun x ↦ f x n)) : IsEventuallyBounded (range f) := by
  choose g hg using hf
  refine ⟨g, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact Eventually.of_forall fun n ↦ hg n (mem_range_self x)

/-- Every continuous image of a Hurewicz space in Baire space is eventually bounded. -/
theorem Hurewicz.isEventuallyBounded_range (hX : Hurewicz X)
    {f : X → ℕ → ℕ} (hf : Continuous f) : IsEventuallyBounded (range f) := by
  classical
  by_cases hpoint : ∀ n, BddAbove (range fun x ↦ f x n)
  · exact isEventuallyBounded_range_of_pointwise hpoint
  push Not at hpoint
  obtain ⟨j, hj⟩ := hpoint
  let 𝒰 (n : ℕ) := range (prefixBound f (n + j))
  have h𝒰 (n : ℕ) : IsOpenCover (𝒰 n) :=
    isOpenCover_prefixBound hf hj (Nat.le_add_left _ _)
  have hn (n : ℕ) : NoFiniteSubcover (𝒰 n) :=
    noFiniteSubcover_prefixBound hj (Nat.le_add_left _ _)
  obtain ⟨F, hF, hγ⟩ := hX 𝒰 h𝒰 hn
  let U (n : ℕ) := ⋃₀ (↑(F n) : Set (Set X))
  choose g hg using fun n ↦
    exists_bound_finite_subfamily (prefixBound_mono f (n + j)) (F n) (hF n)
  obtain ⟨e, he, hie⟩ := exists_strictMono_injective_subsequence hγ.2.infinite
  refine ⟨fun n ↦ g (e n), ?_⟩
  rintro _ ⟨x, rfl⟩
  have hx := hγ.2.eventually_mem_of_injective (fun n ↦ mem_range_self (e n)) hie x
  filter_upwards [hx] with n hx
  exact hg (e n) hx n ((he.id_le n).trans (Nat.le_add_right _ _))

/-- Every continuous image of a Menger space in Baire space is not dominating. -/
theorem Menger.not_isDominating_range (hX : Menger X)
    {f : X → ℕ → ℕ} (hf : Continuous f) : ¬IsDominating (range f) := by
  classical
  intro hdom
  by_cases hpoint : ∀ n, BddAbove (range fun x ↦ f x n)
  · exact hdom.isUnbounded (isEventuallyBounded_range_of_pointwise hpoint)
  push Not at hpoint
  obtain ⟨j, hj⟩ := hpoint
  let 𝒰 (n : ℕ) := range (prefixBound f (n + j))
  have h𝒰 (n : ℕ) : IsOpenCover (𝒰 n) :=
    isOpenCover_prefixBound hf hj (Nat.le_add_left _ _)
  obtain ⟨F, hF, hc⟩ := hX.frequently_finite_selections h𝒰
  choose g hg using fun n ↦
    exists_bound_finite_subfamily (prefixBound_mono f (n + j)) (F n) (hF n)
  obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hdom (fun n ↦ g n + 1)
  obtain ⟨n, hn, hxn⟩ := ((hc x).and_eventually hx).exists
  have hle := hg n hn n (Nat.le_add_right _ _)
  exact Nat.not_succ_le_self _ (hxn.trans hle)

/-- An unbounded Baire-space subspace cannot be Hurewicz. -/
theorem not_hurewicz_of_unbounded {F : Set (ℕ → ℕ)} (hF : IsUnbounded F) :
    ¬Hurewicz F := by
  intro h
  apply hF
  simpa only [Subtype.range_coe_subtype, ofPred_mem_eq] using
    h.isEventuallyBounded_range continuous_subtypeVal

/-- A dominating Baire-space subspace cannot be Menger. -/
theorem not_menger_of_dominating {F : Set (ℕ → ℕ)} (hF : IsDominating F) :
    ¬Menger F := by
  intro h
  apply h.not_isDominating_range continuous_subtypeVal
  simpa only [Subtype.range_coe_subtype, ofPred_mem_eq] using hF

end TopologyByExample.SelectionPrinciples
