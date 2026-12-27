/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.OpenProblems.Resolved.CircleTowers
import TopologyByExample.OpenProblems.Resolved.CrookedTowers
import TopologyByExample.OpenProblems.Resolved.TowerPlane
import Mathlib.Tactic

/-!
# Hereditarily indecomposable continua with essential maps to the circle

Each hereditarily indecomposable metric continuum with an essential map to the circle can be mapped
onto a pseudo-circle. This answers a question of Bellamy (Problem 133 in the list of W. Lewis).

We construct a pseudo-circle as the limit of an inverse sequence of circles with crooked bonding
maps of degree one. The essential map to the circle is lifted step by step to a map to this limit.
If this map missed a point, then so would its composition with a map of the limit onto the circle
with small fibres; so this composition would be inessential, and the given map too.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.PseudoCircleImage

open CircleLogs CircleCharts CircleTowers GoodMaps PearlTopologyProceedings2
open SequentialInverseLimit

theorem hereditarilyIndecomposable_of_nested {X : Type*} [TopologicalSpace X]
    (h : HasNestedSubcontinua X) (hX : IsContinuum X) : IsHereditarilyIndecomposable X := by
  have := hX.2.2.2
  refine ⟨hX, fun K hK hKc hKn ↦ ⟨⟨nontrivial_coe_sort.2 hKn, isCompact_iff_compactSpace.1 hK,
    isConnected_iff_connectedSpace.1 hKc, inferInstance⟩, ?_⟩⟩
  rintro ⟨⟨-, -, hc, -⟩, A, B, hA, hAc, hAn, hB, hBc, hBn, hAB⟩
  have h1 := isPreconnected_closed_iff.1 (isPreconnected_univ (α := K)) A B hA.isClosed
    hB.isClosed hAB.ge (by rw [univ_inter]; exact hAc.nonempty)
    (by rw [univ_inter]; exact hBc.nonempty)
  rcases h.of_injective continuous_subtypeVal Subtype.val_injective A B hA hAc.isPreconnected hB
    hBc.isPreconnected (h1.imp fun c hc ↦ hc.2) with h2 | h2
  · exact hBn (by rwa [union_eq_right.2 h2] at hAB)
  · exact hAn (by rwa [union_eq_left.2 h2] at hAB)

/-- There is a pseudo-circle with essential charts which have arbitrarily small fibres. -/
theorem exists_pseudoCircle : ∃ (P : Type) (_ : MetricSpace P) (u : P → Circle),
    IsPseudoCircle P ∧ ¬ Inessential u ∧ ∀ ε : ℝ, 0 < ε → ∃ ψ, IsChart u ε ψ := by
  obtain ⟨g, hg, hN⟩ := CrookedTowers.exists_sequence
  let P := Limit (X := fun _ ↦ Circle) g
  let _ : MetricSpace P := TopologicalSpace.metrizableSpaceMetric P
  let π : ℕ → C(P, Circle) := projection (X := fun _ ↦ Circle) g
  have hπ : ∀ n x, π n x = g n (π (n + 1) x) := fun n x ↦
    (bonding_projection (X := fun _ ↦ Circle) g n x).symm
  have hinj : ∀ x y : P, (∀ n, π n x = π n y) → x = y := fun x y h ↦ Subtype.ext (funext h)
  have hs : ∀ n, Surjective (π n) := fun n ↦
    surjective_projection (X := fun _ ↦ Circle) g (fun m ↦ surjective_of_degOne (hg m)) n
  have hu := not_inessential hg hπ hinj hs
  have hC : ∀ ε : ℝ, 0 < ε → ∃ ψ, IsChart (π 0) ε ψ := fun ε hε ↦ exists_chart hg hπ hinj hs hε
  have hcont : IsContinuum P := by
    refine ⟨?_, inferInstance, inferInstance, inferInstance⟩
    obtain ⟨x, hx⟩ := hs 0 1
    obtain ⟨y, hy⟩ := hs 0 (-1)
    refine ⟨x, y, fun h ↦ ?_⟩
    rw [h, hy] at hx
    have h1 := congrArg (fun z : Circle ↦ (z : ℂ).re) hx
    norm_num at h1
  choose p hp hp1 using hg
  obtain ⟨e, he⟩ := TowerPlane.exists_embedding (π := π) (p := fun n ↦ ⟨p n, hp n⟩)
    (fun n x ↦ by rw [hπ, hp1]; rfl) hinj
  refine ⟨P, inferInstance, π 0, ⟨⟨Complex.equivRealProdCLM ∘ e,
    Complex.equivRealProdCLM.toHomeomorph.isEmbedding.comp he⟩,
    hereditarilyIndecomposable_of_nested (hN P π hπ hinj) hcont, ⟨⟨hcont, inferInstance⟩,
    fun ε hε ↦ ?_⟩, not_chainable hu⟩, hu, hC⟩
  obtain ⟨ψ, hψ⟩ := hC ε hε
  exact ⟨ψ, hψ.cont, hψ.surj, fun y x₁ x₂ h1 h2 ↦ hψ.fibre _ _ (h1.trans h2.symm)⟩

/-- TBE-OP-3640: each hereditarily indecomposable metric continuum with an essential map to the
circle can be mapped onto a pseudo-circle. -/
public theorem op3640 : Lewis133BellamyHiEssentialCircleMapMapsOntoPseudoCircle := by
  intro X _ hX hHI ⟨g, hg, hgn⟩
  have hge : ¬ Inessential g := by
    rintro ⟨t, ht, h⟩
    refine hgn ⟨1, fun q ↦ Circle.exp ((1 - q.2) * t q.1), by fun_prop, fun x ↦ ?_, fun x ↦ ?_⟩
    · simp [h]
    · simp
  obtain ⟨P, _, u, hP, hu, hC⟩ := exists_pseudoCircle
  refine ⟨P, inferInstance, ?_⟩
  obtain ⟨-, -, ⟨⟨⟨-, hcomp, hconn, -⟩, -⟩, -⟩, -⟩ := id hP
  have : CompactSpace X := hX.1.2.1
  have : T2Space X := hX.1.2.2.2
  have hN := Bellamy.nested_of_hi hHI
  obtain ⟨φ, hφ⟩ := hC 1 one_pos
  obtain ⟨r, hr, -, h1⟩ := exists_map (C := Empty) (e := Empty.elim) (j := Empty.elim) hN hu hC
    (.of_continuous_injective_isClosedMap continuous_of_discreteTopology (fun c ↦ c.elim)
      fun s _ ↦ by rw [s.eq_empty_of_isEmpty, image_empty]; exact isClosed_empty)
    continuous_of_discreteTopology (.inl inferInstance) hφ hg (fun c ↦ c.elim)
    (by norm_num : (0 : ℝ) < 1 / 2)
  refine ⟨r, hP, hr, fun p ↦ ?_⟩
  by_contra hp
  obtain ⟨ε, hε, h2⟩ := Metric.isOpen_iff.1 (isCompact_range hr).isClosed.isOpen_compl p hp
  obtain ⟨ψ, hψ⟩ := hC ε hε
  have h3 : Inessential fun x ↦ ψ (r x) :=
    inessential_of_notMem (hψ.cont.comp hr) (z := ψ p) <| by
      rintro ⟨x, hx⟩
      exact h2 (hψ.fibre _ _ hx) ⟨x, rfl⟩
  refine hge ((inessential_iff_of_dist (hφ.cont.comp hr) hg
    fun x ↦ (h1 x).trans_lt (by norm_num)).1 ?_)
  exact (hφ.inessential_iff hr).2 ((hψ.inessential_iff hr).1 h3)

end TopologyByExample.OpenProblems.Resolved.PseudoCircleImage
