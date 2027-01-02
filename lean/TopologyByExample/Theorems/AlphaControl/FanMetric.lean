/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.FanDiscrete
public import TopologyByExample.Theorems.AlphaControl.FanEmbedding
public import TopologyByExample.Theorems.AlphaControl.SetRank
public import TopologyByExample.Spaces.SparseTwin003
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The metric fan as an obstruction to one test

In Hausdorff Fréchet–Urysohn spaces an injective grid with the
finite-row convergence criterion yields a genuine copy of the metric
fan. For analytic convergence under α₄ this is exactly the obstruction
to an Fσ code.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology MeasureTheory TallIdeal

namespace TopologyByExample.Alpha

open Control

namespace Control.Fans

open MetricFan

private noncomputable def m (a : ℕ × ℕ) := pt a.1 a.2

private theorem m_injective : Injective m :=
  fun _ _ h ↦ Prod.ext (pt_inj.mp h).1 (pt_inj.mp h).2

private theorem metric_convergence (A : Set (ℕ × ℕ)) :
    Converges vertex (m '' A) ↔ ∀ i, {j | (i, j) ∈ A}.Finite := by
  constructor
  · intro h i
    have hv : vertex ∈ {z | ∃ j, z = pt i j}ᶜ :=
      fun ⟨j, he⟩ ↦ pt_ne_vertex i j he.symm
    refine (h _ ((isClosed_spine i).isOpen_compl.mem_nhds hv)).of_injOn (f := pt i) ?_ ?_
    · exact fun j hj ↦ ⟨⟨(i, j), hj, rfl⟩, fun hn ↦ hn ⟨j, rfl⟩⟩
    exact fun _ _ _ _ he ↦ (pt_inj.mp he).2
  intro hf U hu
  obtain ⟨-, k, hk⟩ := mem_nhds_vertex_iff.mp hu
  refine ((finite_Iio k).biUnion fun i _ ↦ (hf i).image (pt i)).subset ?_
  rintro _ ⟨⟨⟨i, j⟩, ha, rfl⟩, hn⟩
  exact mem_iUnion₂.mpr ⟨i, lt_of_not_ge fun h ↦ hn (hk i j h), j, ha, rfl⟩

private theorem finite_grid {r : ℕ → ℕ} {c : ℕ → ℕ → ℕ} (hr : Injective r)
    (hc : ∀ i, Injective (c i)) (A : Set (ℕ × ℕ)) :
    (∀ i, {j | (i, j) ∈ grid r c '' A}.Finite) ↔ ∀ i, {j | (i, j) ∈ A}.Finite := by
  constructor
  · intro h i
    refine (h (r i)).of_injOn (f := c i) ?_ (hc i).injOn
    exact fun j hj ↦ ⟨(i, j), hj, rfl⟩
  intro hf k
  by_contra! hn
  obtain ⟨j, ⟨⟨i, l⟩, -, he⟩⟩ := hn.nonempty
  obtain rfl : r i = k := (Prod.mk.inj he).1
  refine hn (((hf i).image (c i)).subset ?_)
  rintro j ⟨⟨n, l⟩, ha, he⟩
  obtain rfl : i = n := hr (Prod.mk.inj he).1.symm
  exact ⟨l, ha, (Prod.mk.inj he).2⟩

variable {X : Type*} [TopologicalSpace X] {x : X} {D : Set X}

/-- A pointed metric fan witnesses finite-row convergence on its grid. -/
theorem trace_of_metricFan {e : MetricFan → X} (he : IsEmbedding e)
    (hv : e vertex = x) (hd : ∀ i j, e (pt i j) ∈ D) : RowFiniteTrace x D := by
  refine ⟨e ∘ m, he.injective.comp m_injective, range_subset_iff.mpr (fun a ↦ hd a.1 a.2),
    fun A ↦ ?_⟩
  rw [image_comp, converges_image_iff he hv, metric_convergence]

/-- A finite-row trace at x in a Hausdorff Fréchet–Urysohn space
can be thinned to an embedded metric fan with vertex x. -/
theorem rowFiniteTrace_iff_metricFan [T2Space X] [FrechetUrysohnSpace X] :
    RowFiniteTrace x D ↔
      ∃ e : MetricFan → X, IsEmbedding e ∧ e vertex = x ∧ ∀ i j, e (pt i j) ∈ D := by
  refine ⟨?_, fun ⟨_, he, hv, hd⟩ ↦ trace_of_metricFan he hv hd⟩
  rintro ⟨t, hi, hs, ht⟩
  obtain ⟨r, c, hr, hc, hx, hd⟩ := discrete_subgrid hi x
  have hv : vertex ∉ range m := fun ⟨a, he⟩ ↦ pt_ne_vertex _ _ he
  have hcov (z : MetricFan) (hz : z ≠ vertex) : z ∈ range m := by
    obtain ⟨i, j, rfl⟩ := (eq_vertex_or_exists_pt z).resolve_left hz
    exact ⟨(i, j), rfl⟩
  have ho (z : MetricFan) (hz : z ≠ vertex) : IsOpen ({z} : Set MetricFan) := by
    obtain ⟨i, j, rfl⟩ := (eq_vertex_or_exists_pt z).resolve_left hz
    exact isOpen_singleton_pt _ _
  have h (A : Set (ℕ × ℕ)) :
      Converges vertex (m '' A) ↔ Converges x ((t ∘ grid r c) '' A) := by
    rw [image_comp, ht, metric_convergence, finite_grid hr hc]
  obtain ⟨e, he, hev, hem⟩ := vertex_embedding m_injective hv hcov ho
    (hi.comp (grid_injective hr hc)) hx hd h
  exact ⟨e, he, hev, fun i j ↦ (hem (i, j)).symm ▸ hs (mem_range_self _)⟩

end Control.Fans

variable {X : Type*} [TopologicalSpace X] [T2Space X] [FrechetUrysohnSpace X]
  {x : X} {f : ℕ → X}

/-- Under α₄ and positive analyticity the highest remaining rank occurs
precisely at a pointed copy of the metric fan on the support. -/
theorem SelectsOn.complete_iff_metricFan (h : SelectsOn .four x (range f))
    (ha : AnalyticSet (codes (convergingFamily x f))) :
    FSigmaDeltaComplete (codes (convergingFamily x f)) ↔
      ∃ e : MetricFan → X, IsEmbedding e ∧ e MetricFan.vertex = x ∧
        ∀ i j, e (MetricFan.pt i j) ∈ range f := by
  rw [← Fans.rowFiniteTrace_iff_metricFan]
  have hc := h.countablyTested_of_four_analytic_convergence ha
  exact ⟨fun hb ↦ (oneTest_or_rowFiniteTrace hc).resolve_left (fun ht ↦
      hb.2.not_fSigma ht.fSigma),
    fun hr ↦ ⟨FSigmaDelta.of_closed hc.convergingFamily_closed_representation, hr.hard⟩⟩

end TopologyByExample.Alpha
