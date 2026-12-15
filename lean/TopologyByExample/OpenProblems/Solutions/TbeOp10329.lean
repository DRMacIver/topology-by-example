/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.CosetNoetherian
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.Door

/-!
# A homogeneous Noetherian space that is not radial (TBE-OP-10329)

The witness is the product of the natural numbers with the cofinite topology and the coset space
`CosetNoetherian.CS` over `ω₁`. Both factors are homogeneous (for the first,
`TopologyByExample.HasCofiniteTopology.homogeneous`) and Noetherian, hence so is the
product. The point `(0, e₀)` lies in the closure of `({0}ᶜ) × A`, where `A` is the dense sheet of
`CS` not containing `e₀`. A well-ordered subset of this set converging to `(0, e₀)` must leave
behind each value `n ≠ 0` of the first coordinate, so it has a countable cofinal subset; but a
countable subset of `A` lies in a closed block missing `e₀`, so the second coordinates cannot
converge to `e₀`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10329

open CosetNoetherian

/-- The product of the cofinite natural numbers with the coset space over `ω₁` is not radial. -/
theorem not_radialSpace_prod : ¬ RadialSpace (CofiniteTopology ℕ × CS) := by
  rintro ⟨hrad⟩
  have hcount : Countable (CofiniteTopology ℕ) := Countable.of_equiv _ CofiniteTopology.of
  set o : CofiniteTopology ℕ := CofiniteTopology.of 0
  let S0 : Set (CofiniteTopology ℕ × CS) := ({o}ᶜ : Set (CofiniteTopology ℕ)) ×ˢ A
  have hdense : Dense ({o}ᶜ : Set (CofiniteTopology ℕ)) := by
    refine dense_iff_inter_open.2 fun U hU hne ↦ ?_
    have hfin := CofiniteTopology.isOpen_iff.1 hU hne
    obtain ⟨n, hn⟩ := (hfin.union (finite_singleton o)).infinite_compl.nonempty
    simp only [compl_union, mem_inter_iff, mem_compl_iff, not_not] at hn
    exact ⟨n, hn.1, hn.2⟩
  have hP : (o, e₀) ∈ closure S0 := by
    rw [closure_prod_eq, hdense.closure_eq, dense_A.closure_eq]
    exact ⟨mem_univ _, mem_univ _⟩
  obtain ⟨S, hSne, hlin, hwf, hSsub, hS⟩ := hrad S0 (o, e₀) hP
  -- the first coordinate eventually avoids each value `n ≠ 0`
  have hev : ∀ n : CofiniteTopology ℕ, n ≠ o →
      ∀ᶠ t : S in atTop, (t : CofiniteTopology ℕ × CS).fst ≠ n := by
    intro n hn
    have hopen : IsOpen {x : CofiniteTopology ℕ | x ≠ n} :=
      CofiniteTopology.isOpen_iff.2 fun _ ↦ by
        simp [compl_ofPred]
    exact (continuous_fst.tendsto _).comp hS (hopen.mem_nhds (show o ≠ n from Ne.symm hn))
  have hex : ∀ n : CofiniteTopology ℕ, ∃ s : S, n ≠ o →
      ∀ t, s ≤ t → ((t : CofiniteTopology ℕ × CS).fst) ≠ n := by
    intro n
    by_cases hn : n = o
    · exact ⟨hSne.some, fun h ↦ absurd hn h⟩
    · obtain ⟨s, hs⟩ := eventually_atTop.1 (hev n hn)
      exact ⟨s, fun _ ↦ hs⟩
  choose s hs using hex
  -- every element lies below some `s n`
  have hcof : ∀ t : S, ∃ n, t < s n := by
    intro t
    have hmem := hSsub t.property
    refine ⟨(t : CofiniteTopology ℕ × CS).fst, ?_⟩
    by_contra hle
    exact hs _ hmem.1 t (not_lt.1 hle) rfl
  -- the second coordinates of the `s n` lie in a block missing `e₀`
  obtain ⟨α, hα⟩ := countable_subset_block (C := range fun n ↦ ((s n : S) :
      CofiniteTopology ℕ × CS).snd) (countable_range _) (by
        rintro _ ⟨n, rfl⟩
        exact (hSsub (s n).property).2)
  have hV : (block 0 α)ᶜ ∈ 𝓝 e₀ :=
    (isClosed_block 0 α).isOpen_compl.mem_nhds (e₀_notMem_block α)
  obtain ⟨t₀, ht₀⟩ := eventually_atTop.1 ((continuous_snd.tendsto _).comp hS hV)
  obtain ⟨n, hn⟩ := hcof t₀
  exact ht₀ (s n) hn.le (hα ⟨n, rfl⟩)

/-- TBE-OP-10329: the product of the cofinite natural numbers with the coset space over `ω₁` is
homogeneous and Noetherian, but not radial. -/
theorem curated100Frontier10329 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10329 := by
  have : HasCofiniteTopology (CofiniteTopology ℕ) := HasCofiniteTopology.canonical
  have : HomogeneousSpace (CofiniteTopology ℕ) := HasCofiniteTopology.homogeneous
  exact ⟨CofiniteTopology ℕ × CS, inferInstance, PolishSpaces.prod_homogeneous, inferInstance,
    not_radialSpace_prod⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10329
