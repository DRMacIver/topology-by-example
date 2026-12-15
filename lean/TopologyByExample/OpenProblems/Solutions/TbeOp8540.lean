/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Algebra.Ring.Basic
import Mathlib.Topology.Compactness.SigmaCompact
import Mathlib.Topology.Instances.Discrete
import Mathlib.Topology.Sequences

/-!
# A sequentially compact topological group that is not countably tight (TBE-OP-8540)

In the Boolean group `(ℝ → ZMod 2)`, written here with `Fin 2`, consider the subgroup `G` of
functions with countable support or with countable co-support (the set where they differ from
`1`), with the product topology. A sequence in `G` has a subsequence of a single kind; adding the
constant function `1` if necessary, all its terms have countable support, so they live on one
countable set `T` of coordinates. The countable product `T → Fin 2` is compact metrizable, so a
further subsequence converges there, and extending its limit by zero outside `T` gives a limit in
`G`. So `G` is sequentially compact.

The constant function `1` lies in the closure of the finitely supported functions, since a basic
neighbourhood constrains finitely many coordinates. Countably many functions with countable
support vanish at a common coordinate, and requiring the value `1` there gives a neighbourhood of
`1` that misses all of them. So `G` is not countably tight.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8540

/-- The support of a function to `Fin 2`. -/
def supp (x : ℝ → Fin 2) : Set ℝ := {i | x i ≠ 0}

/-- The co-support of a function to `Fin 2`: the coordinates where it is not `1`. -/
def cosupp (x : ℝ → Fin 2) : Set ℝ := {i | x i ≠ 1}

/-- The support of a sum lies in the union of the supports. -/
theorem supp_add_subset (x y : ℝ → Fin 2) : supp (x + y) ⊆ supp x ∪ supp y := by
  intro i hi
  simp only [supp, mem_ofPred_eq, mem_union, Pi.add_apply] at hi ⊢
  revert hi
  generalize x i = a
  generalize y i = b
  revert a b
  decide

/-- The support of a sum lies in the union of the co-supports. -/
theorem supp_add_subset' (x y : ℝ → Fin 2) : supp (x + y) ⊆ cosupp x ∪ cosupp y := by
  intro i hi
  simp only [supp, cosupp, mem_ofPred_eq, mem_union, Pi.add_apply] at hi ⊢
  revert hi
  generalize x i = a
  generalize y i = b
  revert a b
  decide

/-- The co-support of a sum lies in the union of a support and a co-support. -/
theorem cosupp_add_subset (x y : ℝ → Fin 2) : cosupp (x + y) ⊆ supp x ∪ cosupp y := by
  intro i hi
  simp only [supp, cosupp, mem_ofPred_eq, mem_union, Pi.add_apply] at hi ⊢
  revert hi
  generalize x i = a
  generalize y i = b
  revert a b
  decide

/-- Every function to `Fin 2` is its own negative. -/
theorem neg_eq (x : ℝ → Fin 2) : -x = x := by
  funext i
  simp only [Pi.neg_apply]
  generalize x i = a
  revert a
  decide

/-- The subgroup of functions with countable support or countable co-support. -/
def countableSupportGroup : AddSubgroup (ℝ → Fin 2) where
  carrier := {x | (supp x).Countable ∨ (cosupp x).Countable}
  zero_mem' := Or.inl (by simp [supp])
  add_mem' {x y} hx hy := by
    rcases hx with hx | hx <;> rcases hy with hy | hy
    · exact Or.inl ((hx.union hy).mono (supp_add_subset x y))
    · exact Or.inr ((hx.union hy).mono (cosupp_add_subset x y))
    · rw [add_comm]
      exact Or.inr ((hy.union hx).mono (cosupp_add_subset y x))
    · exact Or.inl ((hx.union hy).mono (supp_add_subset' x y))
  neg_mem' {x} hx := by rwa [neg_eq]

local notation "G" => countableSupportGroup

/-- The constant function `1`, as an element of the group. -/
def one : G := ⟨fun _ ↦ 1, Or.inr (by simp [cosupp])⟩

/-- A sequence of functions with countable support has a convergent subsequence. -/
theorem exists_tendsto_of_countable (y : ℕ → G) (hy : ∀ n, (supp (y n : ℝ → Fin 2)).Countable) :
    ∃ z : G, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (y ∘ φ) atTop (𝓝 z) := by
  classical
  let T : Set ℝ := ⋃ n, supp (y n : ℝ → Fin 2)
  have hT : T.Countable := countable_iUnion hy
  have : Countable T := hT.to_subtype
  let r : ℕ → (T → Fin 2) := fun n i ↦ (y n : ℝ → Fin 2) i
  obtain ⟨w, -, φ, hφ, hw⟩ := (isCompact_univ (X := T → Fin 2)).tendsto_subseq
    (x := r) fun _ ↦ mem_univ _
  let z : ℝ → Fin 2 := fun i ↦ if h : i ∈ T then w ⟨i, h⟩ else 0
  have hz : (supp z).Countable := hT.mono fun i hi ↦ by
    by_contra h
    exact hi (by simp [z, h])
  refine ⟨⟨z, Or.inl hz⟩, φ, hφ, ?_⟩
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro i
  by_cases hi : i ∈ T
  · have := ((continuous_apply (⟨i, hi⟩ : T)).tendsto w).comp hw
    simpa [z, hi, r] using this
  · have h0 : ∀ n, (y n : ℝ → Fin 2) i = 0 := fun n ↦ by
      by_contra h
      exact hi (mem_iUnion.2 ⟨n, h⟩)
    simp only [Function.comp_apply, h0, z, hi]
    exact tendsto_const_nhds

/-- The group is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace G := by
  refine ⟨fun x _ ↦ ?_⟩
  have hfreq : (∃ᶠ n in atTop, (supp (x n : ℝ → Fin 2)).Countable) ∨
      ∃ᶠ n in atTop, (cosupp (x n : ℝ → Fin 2)).Countable :=
    frequently_or_distrib.1 (Eventually.of_forall fun n ↦ (x n).property).frequently
  rcases hfreq with h | h
  · obtain ⟨ψ, hψ, hψx⟩ := extraction_of_frequently_atTop h
    obtain ⟨z, φ, hφ, hz⟩ := exists_tendsto_of_countable (x ∘ ψ) hψx
    exact ⟨z, mem_univ _, ψ ∘ φ, hψ.comp hφ, hz⟩
  · obtain ⟨ψ, hψ, hψx⟩ := extraction_of_frequently_atTop h
    have hc : ∀ n, (supp ((x (ψ n) + one : G) : ℝ → Fin 2)).Countable := fun n ↦
      (hψx n).mono fun i hi ↦ by
        simp only [supp, cosupp, mem_ofPred_eq, AddSubgroup.coe_add, Pi.add_apply, one] at hi ⊢
        exact (by decide : ∀ a : Fin 2, a + 1 ≠ 0 → a ≠ 1) _ hi
    obtain ⟨z, φ, hφ, hz⟩ := exists_tendsto_of_countable (fun n ↦ x (ψ n) + one) hc
    refine ⟨z + one, mem_univ _, ψ ∘ φ, hψ.comp hφ, ?_⟩
    have := hz.add_const one
    convert this using 2 with n
    simp only [Function.comp_apply, add_assoc]
    have : one + one = (0 : G) := by
      ext i
      simp [one]
    rw [this, add_zero]

/-- The constant function `1` lies in the closure of the finitely supported functions. -/
theorem one_mem_closure : one ∈ closure {x : G | (supp (x : ℝ → Fin 2)).Finite} := by
  classical
  rw [mem_closure_iff]
  intro U hU hoU
  obtain ⟨U', hU', rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨J, u, hu, hJ⟩ := isOpen_pi_iff.1 hU' _ hoU
  let f : ℝ → Fin 2 := fun i ↦ if i ∈ J then 1 else 0
  have hf : (supp f).Finite := J.finite_toSet.subset fun i hi ↦ by
    by_contra h
    exact hi (by simp [f, show i ∉ J from h])
  refine ⟨⟨f, show f ∈ G from Or.inl hf.countable⟩, hJ fun i hi ↦ ?_, hf⟩
  have : f i = 1 := by simp [f, show i ∈ J from hi]
  change f i ∈ u i
  rw [this]
  exact (hu i hi).2

/-- The group is not countably tight. -/
theorem not_countablyTightSpace : ¬ CountablyTightSpace G := by
  rintro ⟨h⟩
  obtain ⟨C, hCF, hC, h1C⟩ := h _ _ one_mem_closure
  have hT : (⋃ c ∈ C, supp (c : ℝ → Fin 2)).Countable :=
    hC.biUnion fun c hc ↦ (hCF hc).countable
  obtain ⟨i, hi⟩ : ∃ i, i ∉ ⋃ c ∈ C, supp (c : ℝ → Fin 2) := by
    by_contra h
    push Not at h
    exact Cardinal.not_countable_real (hT.mono fun i _ ↦ h i)
  have hV : IsOpen ((fun x : G ↦ (x : ℝ → Fin 2) i) ⁻¹' {1}) :=
    (isOpen_discrete _).preimage ((continuous_apply i).comp continuous_subtypeVal)
  obtain ⟨c, hc1, hcC⟩ := mem_closure_iff.1 h1C _ hV rfl
  apply hi
  refine mem_biUnion hcC ?_
  simp only [supp, mem_ofPred_eq]
  rw [show (c : ℝ → Fin 2) i = 1 from hc1]
  decide

/-- `TBE-OP-8540` has a positive answer. -/
theorem curated100Frontier8540 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8540 :=
  ⟨Multiplicative G, inferInstance, ⟨⟨inferInstance, inferInstance⟩⟩, seqCompactSpace,
    not_countablyTightSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8540
