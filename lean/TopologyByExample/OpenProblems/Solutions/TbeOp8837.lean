/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.ZMod.Basic
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.Sequences
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04

/-!
# A sequentially compact topological group that is not radial (TBE-OP-8837)

In the product `ℝ → ZMod 2`, let `H` be the subgroup of vectors `f` such that either `f` or
`f + 1` has countable support. It is a topological group.

* `H` is sequentially compact. A sequence in `H` has a subsequence lying in one of the two classes;
  adding `1` if necessary, all its terms have support in one countable set `J`. The restrictions to
  `J` lie in the compact metrizable space `J → ZMod 2`, so a further subsequence converges there,
  and then in the product to a vector supported in `J`.
* The vector `1` lies in the closure of the vectors of finite support, since a basic neighbourhood
  of `1` prescribes finitely many coordinates. But no subset `S` of finitely supported vectors,
  under any linear order, converges to `1`. If some countable subset of `S` is cofinal, its
  supports miss a coordinate `i`, while eventually the `i`-th coordinate equals `1`. Otherwise
  the countably many thresholds after which the coordinates `0, 1, 2, …` equal `1` are bounded
  by some element of `S`, which then has infinite support.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8837

/-- The support of a vector of the product. -/
def supp (f : ℝ → ZMod 2) : Set ℝ := {i | f i ≠ 0}

/-- The support of a sum lies in the union of the supports of two vectors whenever the
coordinates satisfy the corresponding implication. -/
theorem supp_subset {f g h : ℝ → ZMod 2} (hp : ∀ i, h i ≠ 0 → f i ≠ 0 ∨ g i ≠ 0) :
    supp h ⊆ supp f ∪ supp g := fun i hi ↦ hp i hi

/-- The subgroup of vectors `f` such that `f` or `f + 1` has countable support. -/
def H : AddSubgroup (ℝ → ZMod 2) where
  carrier := {f | (supp f).Countable ∨ (supp (f + 1)).Countable}
  zero_mem' := Or.inl (by simp [supp])
  add_mem' {f g} hf hg := by
    rcases hf with hf | hf <;> rcases hg with hg | hg
    · have key : ∀ a b : ZMod 2, a + b ≠ 0 → a ≠ 0 ∨ b ≠ 0 := by decide
      refine Or.inl ((hf.union hg).mono (supp_subset (f := f) (g := g) fun i ↦ ?_))
      simp only [Pi.add_apply]
      exact key _ _
    · have key : ∀ a b : ZMod 2, a + b + 1 ≠ 0 → a ≠ 0 ∨ b + 1 ≠ 0 := by decide
      refine Or.inr ((hf.union hg).mono (supp_subset (f := f) (g := g + 1) fun i ↦ ?_))
      simp only [Pi.add_apply, Pi.one_apply]
      exact key _ _
    · have key : ∀ a b : ZMod 2, a + b + 1 ≠ 0 → a + 1 ≠ 0 ∨ b ≠ 0 := by decide
      refine Or.inr ((hf.union hg).mono (supp_subset (f := f + 1) (g := g) fun i ↦ ?_))
      simp only [Pi.add_apply, Pi.one_apply]
      exact key _ _
    · have key : ∀ a b : ZMod 2, a + b ≠ 0 → a + 1 ≠ 0 ∨ b + 1 ≠ 0 := by decide
      refine Or.inl ((hf.union hg).mono (supp_subset (f := f + 1) (g := g + 1) fun i ↦ ?_))
      simp only [Pi.add_apply, Pi.one_apply]
      exact key _ _
  neg_mem' {f} hf := by
    have : -f = f := by
      have key : ∀ a : ZMod 2, -a = a := by decide
      ext i
      exact key _
    simpa [this] using hf

/-- A sequence of vectors whose supports lie in a countable set has a convergent subsequence,
whose limit is supported in that set. -/
theorem exists_tendsto_subseq (u : ℕ → ℝ → ZMod 2) (J : Set ℝ) (hJ : J.Countable)
    (hu : ∀ n, supp (u n) ⊆ J) :
    ∃ ℓ : ℝ → ZMod 2, supp ℓ ⊆ J ∧ ∃ φ : ℕ → ℕ, StrictMono φ ∧
      Tendsto (u ∘ φ) atTop (𝓝 ℓ) := by
  classical
  have : Countable J := hJ.to_subtype
  let r : ℕ → J → ZMod 2 := fun n j ↦ u n j
  obtain ⟨L, -, φ, hφ, hL⟩ := isSeqCompact_univ (X := J → ZMod 2) (x := r) fun _ ↦ trivial
  refine ⟨fun i ↦ if h : i ∈ J then L ⟨i, h⟩ else 0, fun i hi ↦ ?_, φ, hφ, ?_⟩
  · by_contra h
    exact hi (dite_eq_right_iff.2 fun h' ↦ (h h').elim)
  · refine tendsto_pi_nhds.2 fun i ↦ ?_
    by_cases h : i ∈ J
    · simp only [h, dite_true]
      exact (tendsto_pi_nhds.1 hL) ⟨i, h⟩
    · simp only [h, dite_false]
      refine tendsto_const_nhds.congr fun n ↦ ?_
      by_contra hne
      exact h (hu (φ n) (Ne.symm hne))

/-- The subgroup is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace H := by
  refine ⟨fun x _ ↦ ?_⟩
  by_cases hfreq : ∃ᶠ n in atTop, (supp (x n : ℝ → ZMod 2)).Countable
  · obtain ⟨ψ, hψ, hP⟩ := extraction_of_frequently_atTop hfreq
    obtain ⟨ℓ, hℓ, φ, hφ, hlim⟩ := exists_tendsto_subseq (fun n ↦ (x (ψ n) : ℝ → ZMod 2))
      (⋃ n, supp (x (ψ n) : ℝ → ZMod 2)) (countable_iUnion hP)
      fun n ↦ subset_iUnion (fun n ↦ supp (x (ψ n) : ℝ → ZMod 2)) n
    refine ⟨⟨ℓ, Or.inl ((countable_iUnion hP).mono hℓ)⟩, trivial, ψ ∘ φ, hψ.comp hφ, ?_⟩
    exact tendsto_subtype_rng.2 hlim
  · have hfreq' : ∃ᶠ n in atTop, (supp ((x n : ℝ → ZMod 2) + 1)).Countable := by
      rw [not_frequently] at hfreq
      exact (hfreq.mono fun n hn ↦ (x n).property.resolve_left hn).frequently
    obtain ⟨ψ, hψ, hP⟩ := extraction_of_frequently_atTop hfreq'
    obtain ⟨ℓ, hℓ, φ, hφ, hlim⟩ := exists_tendsto_subseq
      (fun n ↦ (x (ψ n) : ℝ → ZMod 2) + 1)
      (⋃ n, supp ((x (ψ n) : ℝ → ZMod 2) + 1)) (countable_iUnion hP)
      fun n ↦ subset_iUnion (fun n ↦ supp ((x (ψ n) : ℝ → ZMod 2) + 1)) n
    have hmem : ℓ + 1 ∈ H := by
      refine Or.inr ((countable_iUnion hP).mono ?_)
      have : ℓ + 1 + 1 = ℓ := by
        ext i
        have key : ∀ a : ZMod 2, a + 1 + 1 = a := by decide
        simp only [Pi.add_apply, Pi.one_apply]
        exact key _
      rw [this]
      exact hℓ
    refine ⟨⟨ℓ + 1, hmem⟩, trivial, ψ ∘ φ, hψ.comp hφ, tendsto_subtype_rng.2 ?_⟩
    have := hlim.add_const (1 : ℝ → ZMod 2)
    refine this.congr fun n ↦ ?_
    ext i
    have key : ∀ a : ZMod 2, a + 1 + 1 = a := by decide
    simp only [Function.comp_apply, Pi.add_apply, Pi.one_apply]
    exact key _

/-- The all-ones vector, an element of the subgroup. -/
def one : H := ⟨1, Or.inr (by
  have h : (1 : ZMod 2) + 1 = 0 := by decide
  simp [supp, h])⟩

/-- The finitely supported vectors of the subgroup. -/
def finSupp : Set H := {f | (supp (f : ℝ → ZMod 2)).Finite}

/-- The all-ones vector lies in the closure of the finitely supported vectors. -/
theorem one_mem_closure : one ∈ closure finSupp := by
  classical
  refine mem_closure_iff_nhds.2 fun t ht ↦ ?_
  obtain ⟨u, hu, hut⟩ := (mem_nhds_subtype _ _ _).1 ht
  rw [nhds_pi, Filter.mem_pi] at hu
  obtain ⟨I, hI, s, hs, hIs⟩ := hu
  let a : ℝ → ZMod 2 := fun i ↦ if i ∈ I then 1 else 0
  have hsupp : supp a ⊆ I := fun i hi ↦ by
    by_contra h
    exact hi (by simp [a, h])
  refine ⟨⟨a, Or.inl (hI.subset hsupp).countable⟩, hut ?_, hI.subset hsupp⟩
  refine hIs fun i hi ↦ ?_
  have h1 : a i = 1 := by simp [a, hi]
  change a i ∈ s i
  rw [h1]
  exact mem_of_mem_nhds (hs i)

/-- The subgroup is not radial. -/
theorem not_radialSpace : ¬ RadialSpace H := by
  classical
  intro h
  obtain ⟨S, hne, hlin, -, hSA, hlim⟩ := h.out finSupp one one_mem_closure
  have hev : ∀ i : ℝ, ∀ᶠ s : S in atTop, ((s : H) : ℝ → ZMod 2) i = 1 := by
    intro i
    have h1 : Tendsto (fun s : S ↦ ((s : H) : ℝ → ZMod 2) i) atTop (𝓝 1) :=
      (continuous_apply i |>.comp continuous_subtypeVal).continuousAt.tendsto.comp hlim
    exact h1 (isOpen_discrete {(1 : ZMod 2)} |>.mem_nhds rfl)
  choose θ hθ using fun i ↦ eventually_atTop.1 (hev i)
  by_cases hcof : ∃ C : Set S, C.Countable ∧ ∀ s : S, ∃ c ∈ C, s ≤ c
  · obtain ⟨C, hCc, hC⟩ := hcof
    have hJ : (⋃ c ∈ C, supp (((c : S) : H) : ℝ → ZMod 2)).Countable :=
      hCc.biUnion fun c _ ↦ (hSA c.property).countable
    obtain ⟨i, hi⟩ : ∃ i : ℝ, i ∉ ⋃ c ∈ C, supp (((c : S) : H) : ℝ → ZMod 2) := by
      by_contra hall
      push Not at hall
      exact Cardinal.not_countable_real (hJ.mono fun i _ ↦ hall i)
    obtain ⟨c, hcC, hc⟩ := hC (θ i)
    have h1 := hθ i c hc
    exact hi (mem_iUnion₂.2 ⟨c, hcC, by
      change _ ≠ (0 : ZMod 2)
      rw [h1]
      decide⟩)
  · push Not at hcof
    obtain ⟨s, hs⟩ := hcof (range fun k : ℕ ↦ θ k) (countable_range _)
    have hinf : (range ((↑) : ℕ → ℝ)) ⊆ supp (((s : S) : H) : ℝ → ZMod 2) := by
      rintro _ ⟨k, rfl⟩
      have := hθ k s (hs _ ⟨k, rfl⟩).le
      change _ ≠ (0 : ZMod 2)
      rw [this]
      decide
    exact infinite_range_of_injective Nat.cast_injective ((hSA s.property).subset hinf)

/-- TBE-OP-8837 holds: there is a sequentially compact space admitting a topological group
structure that is not radial. -/
theorem curated100Frontier8837 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8837 :=
  ⟨H, inferInstance, ⟨(inferInstance : Group (Multiplicative H)),
    (inferInstance : IsTopologicalGroup (Multiplicative H))⟩, seqCompactSpace, not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8837
