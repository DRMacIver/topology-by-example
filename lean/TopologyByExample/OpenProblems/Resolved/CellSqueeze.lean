/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Cells
public import TopologyByExample.OpenProblems.Resolved.FanSystems
public import TopologyByExample.OpenProblems.Resolved.SymmetricProducts
import TopologyByExample.OpenProblems.Resolved.Sweep
import all TopologyByExample.OpenProblems.Resolved.SymmetricDimension
import all TopologyByExample.OpenProblems.Resolved.SymmetricCircle
import all TopologyByExample.OpenProblems.Resolved.TreeCharts
import all TopologyByExample.Theorems.DendriteContraction
import all TopologyByExample.Theorems.TinyBundle053
import all TopologyByExample.Theorems.TinyBundle056
import Mathlib.Tactic

/-!
# Cells in symmetric products of dendrites

Let `X` be a dendrite. An `n`-dimensional cell with centre `A` in the symmetric product `F_n(X)`
consists near the centre of subsets of each subcontinuum of `X` which contains a suitable finite
set (`exists_finite_squeeze`). Hence finitely many cells with centre `A` consist near `A` of
subsets of a union of finite fans whose centres are the points of `A` (`exists_fans`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval
open TopologyByExample.DendriteTheory

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X : Type} [TopologicalSpace X] {n m : ℕ}

/-- Two close points of a dendrite are joined by a small arc. -/
theorem exists_small_arcs {X : Type} [MetricSpace X] (hX : DendriteSpace X) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ x y : X, dist x y < δ → ∀ z ∈ arcHull x y, dist z x < ε := by
  have := hX.1
  have := hX.2.2.2.1
  choose V hVb hVo hxV hVc using fun x : X ↦
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 inferInstance x (Metric.ball x (ε / 2))
      (Metric.ball_mem_nhds x (half_pos hε))
  obtain ⟨δ, hδ, h⟩ := lebesgue_number_lemma_of_metric (s := univ) (c := V) isCompact_univ hVo
    fun x _ ↦ mem_iUnion.2 ⟨x, hxV x⟩
  refine ⟨δ, hδ, fun x y hxy z hz ↦ ?_⟩
  obtain ⟨w, hw⟩ := h x (mem_univ x)
  have hx := hw (Metric.mem_ball_self hδ)
  have hy := hw (Metric.mem_ball'.2 hxy)
  have h1 := Metric.mem_ball.1 (hVb w (arcHull_subset (hVc w).isPreconnected hx hy hz))
  have h2 := Metric.mem_ball.1 (hVb w hx)
  calc dist z x ≤ dist z w + dist x w := dist_triangle_right _ _ _
    _ < ε := by linarith

/-- Finite sets which are close to the boundary of a cell are not close to the centre. -/
theorem exists_boundary_bound {X : Type} [MetricSpace X] [CompactSpace X] [NeZero n]
    {f : (Fin n → ℝ) → SymmetricProductSpace X n} {A : SymmetricProductSpace X n}
    (hf : IsCell f A) : ∃ ε > 0, ∃ V ∈ 𝓝 A, ∀ z, ‖z‖ = 1 → ∀ B : SymmetricProductSpace X n,
      (∀ b ∈ pts B, ∃ a ∈ pts (f z), dist b a < ε) →
        (∀ a ∈ pts (f z), ∃ b ∈ pts B, dist b a < ε) → B ∉ V := by
  let T := f '' Metric.sphere 0 1
  have hT : IsCompact T := (isCompact_sphere _ _).image hf.continuous
  have hA : A ∉ T := by
    rintro ⟨z, hz, h⟩
    rw [hf.inj (h.trans hf.zero.symm), mem_sphere_zero_iff_norm, norm_zero] at hz
    exact zero_ne_one hz
  let := metrizableSpaceMetric (SymmetricProductSpace X n)
  obtain ⟨V, W, hV, hW, hAV, hTW, hVW⟩ :=
    SeparatedNhds.of_isCompact_isCompact isCompact_singleton hT (disjoint_singleton_left.2 hA)
  obtain ⟨ε, hε, h⟩ := exists_lebesgue (U := ![W, Tᶜ]) (fun i ↦ by
    fin_cases i
    · exact hW
    · exact hT.isClosed.isOpen_compl) (eq_univ_of_forall fun B ↦ by
      by_cases hB : B ∈ T
      · exact mem_iUnion.2 ⟨0, hTW hB⟩
      · exact mem_iUnion.2 ⟨1, hB⟩)
  refine ⟨ε, hε, V, hV.mem_nhds (hAV rfl), fun z hz B h1 h2 hBV ↦ ?_⟩
  obtain ⟨i, hi⟩ := h (f z)
  have hzT : f z ∈ T := mem_image_of_mem f (mem_sphere_zero_iff_norm.2 hz)
  fin_cases i
  · exact disjoint_left.1 hVW hBV (hi B h1 h2)
  · exact hi (f z) (fun b hb ↦ ⟨b, hb, by rwa [dist_self]⟩)
      (fun b hb ↦ ⟨b, hb, by rwa [dist_self]⟩) hzT

/-- A space whose symmetric product contains a cell is not degenerate. -/
theorem nontrivial_of_isCell [NeZero n] {f : (Fin n → ℝ) → SymmetricProductSpace X n}
    {A : SymmetricProductSpace X n} (hf : IsCell f A) : Nontrivial X := by
  by_contra h
  rw [not_nontrivial_iff_subsingleton] at h
  have h1 : f 0 = f 1 := pts_injective (by
    obtain ⟨x, hx⟩ := pts_nonempty (f 0)
    obtain ⟨y, hy⟩ := pts_nonempty (f 1)
    ext z
    rw [Subsingleton.elim z x]
    exact ⟨fun _ ↦ Subsingleton.elim y x ▸ hy, fun _ ↦ hx⟩)
  exact zero_ne_one (congrFun (hf.inj h1) 0)

/-- Finite nets which avoid a given finite set. -/
theorem exists_net {X : Type} [MetricSpace X] [CompactSpace X] [ConnectedSpace X] [Nontrivial X]
    {P : Set X} (hP : P.Finite) {δ : ℝ} (hδ : 0 < δ) :
    ∃ E : Set X, E.Finite ∧ Disjoint E P ∧ ∀ x, ∃ e ∈ E, dist x e < δ := by
  obtain ⟨t, -, ht, hcov⟩ := (isCompact_univ (X := X)).finite_cover_balls (half_pos hδ)
  have hd : Dense Pᶜ := by
    have := dense_univ.sdiff_finite hP
    rwa [← compl_eq_univ_sdiff] at this
  choose e heP he using fun x ↦ Metric.dense_iff.1 hd x (δ / 2) (half_pos hδ)
  refine ⟨e '' t, ht.image e, ?_, fun x ↦ ?_⟩
  · rw [disjoint_left]
    rintro _ ⟨x, -, rfl⟩
    exact he x
  · obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (hcov (mem_univ x))
    refine ⟨e y, mem_image_of_mem e hy, ?_⟩
    calc dist x (e y) ≤ dist x y + dist (e y) y := dist_triangle_right _ _ _
      _ < δ := by linarith [Metric.mem_ball.1 hxy, Metric.mem_ball.1 (heP y)]

/-- A cell in the symmetric product of a dendrite consists near its centre of subsets of each
subcontinuum which contains a suitable finite set. -/
public theorem exists_finite_squeeze (hX : DendriteSpace X) [NeZero n]
    {f : (Fin n → ℝ) → SymmetricProductSpace X n} {A : SymmetricProductSpace X n}
    (hf : IsCell f A) {P : Set X} (hP : P.Finite) : ∃ E : Set X, E.Finite ∧ E.Nonempty ∧
      Disjoint E P ∧ ∀ K : Set X, IsClosed K → IsPreconnected K → E ⊆ K →
        ∀ᶠ z in 𝓝 0, pts (f z) ⊆ K := by
  have := hX.1
  have := hX.2.1
  have := hX.2.2.1
  have hn := hX.2.2.2.2
  have := TreeMaps.injPath hX
  have := TreeMaps.locPath hX
  have := nontrivial_of_isCell hf
  let := metrizableSpaceMetric X
  obtain ⟨ε, hε, V, hV, hVb⟩ := exists_boundary_bound hf
  obtain ⟨δ, hδ, hδε⟩ := exists_small_arcs hX hε
  obtain ⟨E, hE, hEP, hEn⟩ := exists_net hP hδ
  have hEne : E.Nonempty := by
    obtain ⟨x, -⟩ := pts_nonempty A
    obtain ⟨e, he, -⟩ := hEn x
    exact ⟨e, he⟩
  refine ⟨E, hE, hEne, hEP, fun K hK hKc hEK ↦ ?_⟩
  have hKn := hEne.mono hEK
  obtain ⟨g, r, hg, -, hgate, hg0, hg1, hgm⟩ := exists_squeeze hX hK hKc hKn
  have hd : ∀ t x, dist (g (t, x)) x < ε := fun t x ↦ by
    obtain ⟨e, he, hxe⟩ := hEn x
    refine hδε x e hxe _ ?_
    have h1 : r x ∈ arcHull x e := by
      rw [← gateMap_eq_of_gate hn hK hKn hKc (hgate x)]
      exact gateMap_mem_arcHull hn hK hKn hKc x (hEK he)
    exact arcHull_subset_arcHull hn h1 (left_mem_arcHull _ _) (hgm t x)
  let h : ℝ × (Fin n → ℝ) → SymmetricProductSpace X n := fun p ↦
    images (f p.2) fun x ↦ g (p.1, x)
  have hh : Continuous h := continuous_images (hf.continuous.comp continuous_snd)
    (k := fun (p : ℝ × (Fin n → ℝ)) x ↦ g (p.1, x)) fun p a _ ↦
      (hg.comp ((continuous_fst.comp continuous_fst).prodMk continuous_snd)).continuousAt
  have hh0 : ∀ z, h (0, z) = f z := fun z ↦ pts_injective (by
    change (fun x ↦ g (0, x)) '' pts (f z) = pts (f z)
    simp only [hg0, image_id'])
  let := metrizableSpaceMetric (SymmetricProductSpace X n)
  filter_upwards [hf.continuous.continuousAt.preimage_mem_nhds (hf.zero.symm ▸ hV),
    Metric.ball_mem_nhds (0 : Fin n → ℝ) one_pos] with z hz hz1
  obtain ⟨z', -, hz'⟩ := sweep (coveringDimLe_symmetricProduct (hasNets_dendrite hX)) hh
    (by simp only [hh0]; exact hf.inj.injOn) (z₀ := z) (mem_ball_zero_iff.1 hz1)
    fun t _ w hw h2 ↦ hVb w hw (h (t, w)) (fun b hb ↦ by
      obtain ⟨a, ha, rfl⟩ := hb
      exact ⟨a, ha, hd t a⟩) (fun a ha ↦ ⟨g (t, a), mem_image_of_mem _ ha, hd t a⟩)
      (by rw [h2, hh0]; exact hz)
  rw [hh0] at hz'
  rw [← hz']
  rintro _ ⟨x, -, rfl⟩
  dsimp only
  rw [hg1]
  exact (hgate x).1

/-- The hull of a finite set. -/
@[expose] public def star (e₀ : X) (E : Set X) : Set X := ⋃ e ∈ E, arcHull e₀ e

public theorem star_spec (hX : DendriteSpace X) {e₀ : X} {E : Set X} (hE : E.Finite)
    (_ : e₀ ∈ E) :
    IsClosed (star e₀ E) ∧ IsPreconnected (star e₀ E) ∧ E ⊆ star e₀ E := by
  have := hX.1
  have := hX.2.1
  have hn := hX.2.2.2.2
  have := TreeMaps.injPath hX
  have := TreeMaps.locPath hX
  refine ⟨hE.isClosed_biUnion fun e _ ↦ (isCompact_arcHull hn e₀ e).isClosed, ?_, fun e he' ↦
    mem_iUnion₂.2 ⟨e, he', right_mem_arcHull _ _⟩⟩
  refine isPreconnected_of_forall e₀ fun y hy ↦ ?_
  obtain ⟨e, he, hy⟩ := mem_iUnion₂.1 hy
  exact ⟨arcHull e₀ e, subset_biUnion_of_mem (u := fun e ↦ arcHull e₀ e) he,
    left_mem_arcHull _ _, hy, isPreconnected_arcHull hn e₀ e⟩

/-- The points of the centre of a cell are inner points of arcs. -/
public theorem exists_two (hX : DendriteSpace X) [NeZero n]
    {f : (Fin n → ℝ) → SymmetricProductSpace X n} {A : SymmetricProductSpace X n}
    (hf : IsCell f A) {a : X} (ha : a ∈ pts A) :
    ∃ u v, u ≠ a ∧ v ≠ a ∧ arcHull a u ∩ arcHull a v = {a} := by
  have := hX.1
  have := hX.2.1
  have hn := hX.2.2.2.2
  have := TreeMaps.injPath hX
  have := TreeMaps.locPath hX
  let := metrizableSpaceMetric X
  obtain ⟨E, hE, ⟨e₀, he₀⟩, hEa, h⟩ := exists_finite_squeeze hX hf (finite_singleton a)
  obtain ⟨h1, h2, h3⟩ := star_spec hX hE he₀
  have h4 := (h _ h1 h2 h3).self_of_nhds
  rw [hf.zero] at h4
  obtain ⟨e, he, hae⟩ := mem_iUnion₂.1 (h4 ha)
  have h5 : ∀ e ∈ E, e ≠ a := fun e he h ↦ disjoint_left.1 hEa he h
  have hne : e₀ ≠ e := fun h6 ↦ by
    rw [← h6, arcHull_self] at hae
    exact h5 _ he₀ (mem_singleton_iff.1 hae).symm
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path e₀ e hne
  rw [← range_eq_arcHull hn p hp] at hae
  obtain ⟨t, rfl⟩ := hae
  have h6 := arcHull_prefix_of_injective_path hn p hp t
  have hps : Function.Injective p.symm := fun s t hst ↦ unitInterval.symm_bijective.1 (hp hst)
  have h7 := arcHull_prefix_of_injective_path hn p.symm hps (unitInterval.symm t)
  rw [show p.symm (unitInterval.symm t) = p t from congrArg p (unitInterval.symm_symm t)] at h7
  refine ⟨e₀, e, h5 _ he₀, h5 _ he, Subset.antisymm ?_
    (singleton_subset_iff.2 ⟨left_mem_arcHull _ _, left_mem_arcHull _ _⟩)⟩
  rintro x ⟨hx1, hx2⟩
  rw [arcHull_comm, h6] at hx1
  rw [arcHull_comm, h7] at hx2
  obtain ⟨s, hs, rfl⟩ := hx1
  obtain ⟨s', hs', h8⟩ := hx2
  have h9 := hp h8
  have h10 : t ≤ s := by
    rw [← h9]
    exact unitInterval.le_symm_comm.1 hs'.2
  rw [le_antisymm hs.2 h10]
  rfl

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
