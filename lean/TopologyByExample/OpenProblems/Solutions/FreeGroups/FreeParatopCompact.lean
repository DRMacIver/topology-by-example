/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeGroups.ConeGroup
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-!
# Free Tychonoff paratopological groups over `αD` are not `σ`-bounded

Let `D` be an uncountable discrete space and `αD = D ∪ {∞}` its one-point compactification, a
compact Hausdorff zero-dimensional space. Let `G` be any group satisfying the universal property
of the free Tychonoff paratopological group over `αD` (`IsFreeTychParatopGroup`), with generator
map `ι`. We show:

* `FreeParatopCompact.not_isBoundedSubset_range_inv`: the set `ι(αD)⁻¹` of inverses of the
  generators is not bounded in `G` (some continuous real function is unbounded on it);
* `FreeParatopCompact.not_isSigmaBoundedSpace`: `G` is not a countable union of bounded sets; in
  particular `G` is neither `σ`-compact nor a `k_ω`-space.

Proof: map `d ↦ e d`, `∞ ↦ 0` into the cone group `ℤ^(D)` of `ConeGroup`, a Tychonoff
paratopological group. By the universal property this extends to a continuous homomorphism `φ`
on `G`, and `φ` sends `(ι d)⁻¹` to `-e d`. Continuous homomorphic images of bounded sets are
bounded, and a bounded subset of the cone group contains only finitely many points `-e d`
(`ConeGroup.finite_of_bounded`); as `D` is uncountable, the conclusions follow.

That the free Tychonoff paratopological group of a compact space need not be `σ`-compact or
`σ`-bounded is due to F. Lin, C. Liu, S. Lin and Ş. Cobzaş (Topology Appl. 183 (2015), Example
6.12, with an uncountable compact metrizable space), as recorded in M. Tkachenko's report
(Questions Answers Gen. Topology 37 (2019), items 44–46). The choice of `αD` and the cone-group
argument are our own and are not taken from that paper.

We also show that `αD` is zero-dimensional (`FreeParatopCompact.zeroDimensionalSpace_onePoint`),
so that the free Tychonoff paratopological group over it exists with `ι` an embedding.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology Filter
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.FreeParatopCompact

variable {D : Type} [TopologicalSpace D] [DiscreteTopology D]

/-- The one-point compactification of a discrete space is zero-dimensional. -/
theorem zeroDimensionalSpace_onePoint : ZeroDimensionalSpace (OnePoint D) := by
  have hclopen (K : Set D) (hK : K.Finite) : IsClopen (((↑) : D → OnePoint D) '' K) :=
    ⟨OnePoint.isClosed_image_coe.2 ⟨isClosed_discrete K, hK.isCompact⟩,
      OnePoint.isOpen_image_coe.2 (isOpen_discrete K)⟩
  refine ZeroDimensionalSpace.of_isTopologicalBasis (u := {s | IsClopen s}) (fun _ h => h)
    (TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h => h.isOpen) ?_)
  intro x O hx hO
  induction x using OnePoint.rec with
  | infty =>
    have hK := (OnePoint.isOpen_iff_of_mem hx).1 hO
    have hfin : ((((↑) : D → OnePoint D) ⁻¹' O)ᶜ).Finite := hK.2.finite_of_discrete
    refine ⟨(((↑) : D → OnePoint D) '' (((↑) : D → OnePoint D) ⁻¹' O)ᶜ)ᶜ,
      (hclopen _ hfin).compl, ?_, ?_⟩
    · simp
    · intro y hy
      induction y using OnePoint.rec with
      | infty => exact hx
      | coe y =>
        by_contra hyO
        exact hy ⟨y, hyO, rfl⟩
  | coe d =>
    refine ⟨((↑) : D → OnePoint D) '' {d}, hclopen _ (finite_singleton d), ⟨d, rfl, rfl⟩, ?_⟩
    rintro _ ⟨_, rfl, rfl⟩
    exact hx

/-- The cone group, multiplicatively. -/
abbrev H (D : Type) := Multiplicative (ConeGroup D)

/-- The test map `αD → H`. -/
def testMap (D : Type) : OnePoint D → H D := fun x =>
  Multiplicative.ofAdd (ConeGroup.onePointMap D x)

theorem continuous_testMap : Continuous (testMap D) :=
  continuous_ofAdd.comp ConeGroup.continuous_onePointMap

omit [TopologicalSpace D] [DiscreteTopology D] in
theorem testMap_coe (d : D) : testMap D d = Multiplicative.ofAdd (ConeGroup.e d) := rfl

variable {G : Type} [Group G] [TopologicalSpace G] {ι : OnePoint D → G}

/-- The extension of the test map to a free Tychonoff paratopological group. -/
theorem exists_hom (hG : IsFreeTychParatopGroup (OnePoint D) G ι) :
    ∃ φ : G →* H D, Continuous φ ∧ ∀ x, φ (ι x) = testMap D x := by
  obtain ⟨φ, ⟨hφ, hφι⟩, -⟩ := hG.2.2.2 (H D) continuous_mul inferInstance (testMap D)
    continuous_testMap
  exact ⟨φ, hφ, hφι⟩

/-- In a free Tychonoff paratopological group over `αD`, a bounded set contains only finitely
many inverses of generators `ι d`. -/
theorem finite_of_isBoundedSubset (hG : IsFreeTychParatopGroup (OnePoint D) G ι) {B : Set G}
    (hB : IsBoundedSubset B) : {d : D | (ι d)⁻¹ ∈ B}.Finite := by
  obtain ⟨φ, hφ, hφι⟩ := exists_hom hG
  let S : Set (ConeGroup D) := {y | Multiplicative.ofAdd y ∈ φ '' B}
  have hS : ∀ k : C(ConeGroup D, ℝ), ∃ M : ℝ, ∀ y ∈ S, |k y| ≤ M := by
    intro k
    obtain ⟨M, hM⟩ := hB ⟨fun g => k (Multiplicative.toAdd (φ g)),
      k.continuous.comp (continuous_toAdd.comp hφ)⟩
    refine ⟨M, fun y ⟨g, hg, hgy⟩ => ?_⟩
    have := hM g hg
    simp only [ContinuousMap.coe_mk] at this
    rwa [hgy, toAdd_ofAdd] at this
  refine (ConeGroup.finite_of_bounded hS).subset fun d hd => ⟨_, hd, ?_⟩
  rw [map_inv, hφι, testMap_coe, ← ofAdd_neg]

/-- The inverses of the generators do not form a bounded set. -/
theorem not_isBoundedSubset_range_inv [Uncountable D]
    (hG : IsFreeTychParatopGroup (OnePoint D) G ι) :
    ¬ IsBoundedSubset (range fun x => (ι x)⁻¹) := fun hB => by
  have := finite_of_isBoundedSubset hG hB
  have huniv : {d : D | (ι d)⁻¹ ∈ range fun x => (ι x)⁻¹} = univ :=
    eq_univ_of_forall fun d => ⟨d, rfl⟩
  rw [huniv] at this
  exact not_countable_univ this.countable

/-- A free Tychonoff paratopological group over `αD`, `D` uncountable, is not `σ`-bounded. -/
theorem not_isSigmaBoundedSpace [Uncountable D]
    (hG : IsFreeTychParatopGroup (OnePoint D) G ι) : ¬ IsSigmaBoundedSpace G := by
  rintro ⟨B, hB, hcover⟩
  have : (univ : Set D) ⊆ ⋃ n, {d : D | (ι d)⁻¹ ∈ B n} := fun d _ => by
    have : (ι d)⁻¹ ∈ ⋃ n, B n := hcover ▸ mem_univ _
    simpa using this
  exact not_countable_univ <| (countable_iUnion fun n =>
    (finite_of_isBoundedSubset hG (hB n)).countable).mono this

/-- A compact space is bounded in itself. -/
theorem isBoundedSubset_univ {Y : Type} [TopologicalSpace Y] [CompactSpace Y] :
    IsBoundedSubset (univ : Set Y) := fun f => by
  obtain ⟨M, hM⟩ := isCompact_univ.exists_bound_of_continuousOn f.continuous.continuousOn
  exact ⟨M, fun y hy => by simpa [Real.norm_eq_abs] using hM y hy⟩

/-- A compact subset is bounded. -/
theorem isBoundedSubset_of_isCompact {Y : Type} [TopologicalSpace Y] {K : Set Y}
    (hK : IsCompact K) : IsBoundedSubset K := fun f => by
  obtain ⟨M, hM⟩ := hK.exists_bound_of_continuousOn f.continuous.continuousOn
  exact ⟨M, fun y hy => by simpa [Real.norm_eq_abs] using hM y hy⟩

/-- A `σ`-compact space is `σ`-bounded. -/
theorem isSigmaBoundedSpace_of_sigmaCompactSpace {Y : Type} [TopologicalSpace Y]
    [SigmaCompactSpace Y] : IsSigmaBoundedSpace Y :=
  ⟨compactCovering Y, fun n => isBoundedSubset_of_isCompact (isCompact_compactCovering Y n),
    iUnion_compactCovering Y⟩

/-- A `k_ω`-space is `σ`-compact. -/
theorem sigmaCompactSpace_of_isKOmegaSpace {Y : Type} [TopologicalSpace Y]
    (h : IsKOmegaSpace Y) : SigmaCompactSpace Y := by
  obtain ⟨K, hK, hcover, -⟩ := h
  exact ⟨⟨K, hK, hcover⟩⟩

/-- An uncountable discrete space: the reals with the discrete topology. -/
def DiscreteReal : Type := ℝ

instance : TopologicalSpace DiscreteReal := ⊥

instance : DiscreteTopology DiscreteReal := ⟨rfl⟩

instance : Uncountable DiscreteReal := inferInstanceAs (Uncountable ℝ)

end TopologyByExample.FreeParatopCompact
