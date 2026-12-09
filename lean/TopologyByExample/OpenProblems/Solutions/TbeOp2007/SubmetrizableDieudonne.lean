/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.Submetrizable
public import Mathlib.Topology.MetricSpace.Completion
public import Mathlib.Topology.ContinuousMap.Basic

/-!
# Tychonoff submetrizable spaces are Dieudonné complete

A space is *Dieudonné complete* if its topology is induced by a complete uniformity. We prove
that a completely regular space admitting a continuous injection into a metric space is
Dieudonné complete; in particular every completely regular submetrizable space is.

This is a standard fact, stated without proof for instance by F. Lin and C. Liu (*On
paratopological groups*, arXiv:1302.4190, after Corollary 3.9). The proof here is our own
write-up of a standard argument. Let `ι : X → M` be a continuous injection into a metric space
and `M̂` the completion of `M`. Embed `X` into the complete uniform space `M̂ × ℝ ^ C(X, ℝ)` by
`x ↦ (ι x, (f x)_f)`. The real coordinates alone already induce the topology of a completely
regular space, so the map is a topological embedding, and the uniformity pulled back along it
is compatible. It is complete as soon as the image is closed. Let `(y, g)` lie in the closure of
the image, and let `F` be the trace on `X` of the neighbourhood filter of `(y, g)`.

* If `y` is not of the form `ι x`, then `x ↦ 1 / d(ι x, y)` is a continuous real function
  which is unbounded along `F`, while its coordinate converges along `F`.
* If `y = ι x₀` but `g f ≠ f x₀` for some `f`, put `ε = |g f - f x₀| / 2`. Then
  `x ↦ max 0 (|f x - f x₀| - ε) / d(ι x, ι x₀)` vanishes near `x₀`, so it is continuous, and it
  is again unbounded along `F`.

Both cases are impossible, so `(y, g)` is the image of `x₀`.

## Main results

* `SubmetrizableDieudonne.exists_completeSpace_of_injective`: a completely regular space with a
  continuous injection into a metric space admits a compatible complete uniformity.
* `SubmetrizableDieudonne.exists_completeSpace`: the same for completely regular submetrizable
  spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.SubmetrizableDieudonne

universe u

/-- A real function tending to a finite limit along a nontrivial filter is not eventually
above every bound. -/
theorem false_of_tendsto_of_eventually_lt {X : Type*} {F : Filter X} [F.NeBot] {k : X → ℝ}
    {c : ℝ} (hk : Tendsto k F (𝓝 c)) (hR : ∀ R : ℝ, ∀ᶠ x in F, R < k x) : False := by
  have h1 : ∀ᶠ x in F, k x < c + 1 := hk (Iio_mem_nhds (lt_add_one c))
  obtain ⟨x, hx1, hx2⟩ := (h1.and (hR (c + 1))).exists
  exact lt_asymm hx1 hx2

/-- A quotient whose numerator stays above a positive constant and whose positive denominator
tends to `0` is eventually above every bound. -/
theorem eventually_lt_div {X : Type*} {F : Filter X} {n δ : X → ℝ} {a : ℝ} (ha : 0 < a)
    (hn : ∀ᶠ x in F, a < n x) (hδ : Tendsto δ F (𝓝 0)) (hpos : ∀ᶠ x in F, 0 < δ x) (R : ℝ) :
    ∀ᶠ x in F, R < n x / δ x := by
  have hb : (0 : ℝ) < |R| + 1 := by positivity
  filter_upwards [hn, hpos, hδ (Iio_mem_nhds (div_pos ha hb))] with x hnx hδx hδε
  have h1 : δ x * (|R| + 1) < a := (lt_div_iff₀ hb).1 hδε
  have h2 : |R| + 1 < a / δ x := (lt_div_iff₀ hδx).2 (by linarith)
  calc R ≤ |R| := le_abs_self R
    _ < |R| + 1 := lt_add_one _
    _ < a / δ x := h2
    _ ≤ n x / δ x := by gcongr

variable {X M : Type*} [TopologicalSpace X] [MetricSpace M]

/-- The embedding of `X` into the product of the completion of `M` with `ℝ ^ C(X, ℝ)`. -/
noncomputable def embed (ι : X → M) (x : X) : UniformSpace.Completion M × (C(X, ℝ) → ℝ) :=
  ((ι x : UniformSpace.Completion M), fun f ↦ f x)

variable {ι : X → M}

/-- The embedding is continuous. -/
theorem continuous_embed (hι : Continuous ι) : Continuous (embed ι) :=
  ((UniformSpace.Completion.continuous_coe M).comp hι).prodMk
    (continuous_pi fun f ↦ f.continuous)

/-- For a completely regular space the embedding induces the topology. -/
theorem induced_embed [CompletelyRegularSpace X] (hι : Continuous ι) :
    TopologicalSpace.induced (embed ι) inferInstance = ‹TopologicalSpace X› := by
  refine le_antisymm ?_ (continuous_iff_le_induced.1 (continuous_embed hι))
  rw [TopologicalSpace.le_def]
  intro s hs
  rw [isOpen_induced_iff]
  refine ⟨⋃ g ∈ {g : C(X, ℝ) | ∀ y, g y < 1 → y ∈ s}, {p | p.2 g < 1},
    isOpen_biUnion fun g _ ↦ isOpen_lt ((continuous_apply g).comp continuous_snd)
      continuous_const, ?_⟩
  ext y
  simp only [mem_preimage, mem_iUnion, mem_ofPred_eq, exists_prop, embed]
  constructor
  · rintro ⟨g, hg, hgy⟩
    exact hg y hgy
  · intro hy
    obtain ⟨f, hf, hfy, hf1⟩ :=
      CompletelyRegularSpace.completely_regular y sᶜ hs.isClosed_compl fun h ↦ h hy
    refine ⟨⟨fun z ↦ (f z : ℝ), continuous_subtypeVal.comp hf⟩, fun z hz ↦ ?_, by simp [hfy]⟩
    by_contra hzs
    have hfz : f z = 1 := hf1 hzs
    simp [hfz] at hz

/-- If `ι` is injective, the image of the embedding is closed. -/
theorem isClosed_range_embed (hι : Continuous ι) (hinj : Injective ι) :
    IsClosed (range (embed ι)) := by
  refine closure_subset_iff_isClosed.1 fun p hp ↦ ?_
  set F := comap (embed ι) (𝓝 p)
  have hF : F.NeBot := comap_neBot fun t ht ↦ by
    obtain ⟨_, htp, x, rfl⟩ := mem_closure_iff_nhds.1 hp t ht
    exact ⟨x, htp⟩
  have hΦ : Tendsto (embed ι) F (𝓝 p) := tendsto_comap
  have h1 : Tendsto (fun x ↦ (ι x : UniformSpace.Completion M)) F (𝓝 p.1) :=
    (continuous_fst.tendsto p).comp hΦ
  have h2 : ∀ f : C(X, ℝ), Tendsto f F (𝓝 (p.2 f)) := fun f ↦
    ((continuous_apply f).tendsto _).comp ((continuous_snd.tendsto p).comp hΦ)
  have hcι : Continuous fun x ↦ (ι x : UniformSpace.Completion M) :=
    (UniformSpace.Completion.continuous_coe M).comp hι
  by_cases hp1 : ∃ x₀, (ι x₀ : UniformSpace.Completion M) = p.1
  · obtain ⟨x₀, hx₀⟩ := hp1
    refine ⟨x₀, Prod.ext hx₀ (funext fun f ↦ ?_)⟩
    by_contra hne
    change f x₀ ≠ p.2 f at hne
    set ε := |p.2 f - f x₀| / 2 with hε_def
    have hε : 0 < ε := half_pos (abs_pos.2 (sub_ne_zero.2 (Ne.symm hne)))
    set n : X → ℝ := fun x ↦ max 0 (|f x - f x₀| - ε) with hn_def
    set δ : X → ℝ := fun x ↦ dist (ι x) (ι x₀) with hδ_def
    have hk : Continuous fun x ↦ n x / δ x := by
      refine continuous_iff_continuousAt.2 fun x ↦ ?_
      by_cases hx : x = x₀
      · subst hx
        have hc : Continuous fun y ↦ |f y - f x| := (f.continuous.sub continuous_const).abs
        have hO : IsOpen {y | |f y - f x| < ε} := isOpen_lt hc continuous_const
        refine (continuousAt_const : ContinuousAt (fun _ : X ↦ (0 : ℝ)) x).congr
          (Filter.eventuallyEq_of_mem (hO.mem_nhds (by simpa using hε)) fun y hy ↦ ?_)
        have hy' : |f y - f x| < ε := hy
        simp [hn_def, max_eq_left (by linarith : |f y - f x| - ε ≤ 0)]
      · exact ((continuous_const.max ((f.continuous.sub continuous_const).abs.sub
          continuous_const)).continuousAt).div (hι.dist continuous_const).continuousAt
          (dist_ne_zero.2 (hinj.ne hx))
    have hn : ∀ᶠ x in F, ε / 2 < n x := by
      have ht : Tendsto (fun x ↦ |f x - f x₀| - ε) F (𝓝 (|p.2 f - f x₀| - ε)) :=
        (((h2 f).sub_const _).abs).sub_const _
      have hlt : ε / 2 < |p.2 f - f x₀| - ε := by linarith
      filter_upwards [ht (Ioi_mem_nhds hlt)] with x hx
      exact lt_of_lt_of_le hx (le_max_right _ _)
    have hδ : Tendsto δ F (𝓝 0) := by
      have := tendsto_iff_dist_tendsto_zero.1 (hx₀ ▸ h1)
      simpa [hδ_def, UniformSpace.Completion.dist_eq] using this
    have hpos : ∀ᶠ x in F, 0 < δ x := hn.mono fun x hx ↦ dist_pos.2 fun h ↦ by
      have hx' : n x = 0 := by simp [hn_def, hinj h, hε.le]
      linarith
    exact false_of_tendsto_of_eventually_lt (h2 ⟨_, hk⟩)
      (eventually_lt_div (half_pos hε) hn hδ hpos)
  · exfalso
    have hne : ∀ x, dist (ι x : UniformSpace.Completion M) p.1 ≠ 0 := fun x h ↦
      hp1 ⟨x, dist_eq_zero.1 h⟩
    have hk : Continuous fun x ↦ 1 / dist (ι x : UniformSpace.Completion M) p.1 :=
      continuous_const.div (hcι.dist continuous_const) hne
    refine false_of_tendsto_of_eventually_lt (h2 ⟨_, hk⟩) (eventually_lt_div one_half_pos
      (Eventually.of_forall fun _ ↦ one_half_lt_one) (tendsto_iff_dist_tendsto_zero.1 h1)
      (Eventually.of_forall fun x ↦ (dist_nonneg.lt_of_ne (hne x).symm)))

/-- **Tychonoff spaces with a continuous injection into a metric space are Dieudonné
complete.** -/
theorem exists_completeSpace_of_injective [CompletelyRegularSpace X] (hι : Continuous ι)
    (hinj : Injective ι) :
    ∃ u : UniformSpace X, u.toTopologicalSpace = ‹TopologicalSpace X› ∧ @CompleteSpace X u := by
  refine ⟨UniformSpace.comap (embed ι) inferInstance, ?_, ?_⟩
  · rw [UniformSpace.toTopologicalSpace_comap]
    exact induced_embed hι
  · let := UniformSpace.comap (embed ι) inferInstance
    exact (completeSpace_iff_isComplete_range (f := embed ι)
      (isUniformInducing_iff_uniformSpace.2 rfl)).2 (isClosed_range_embed hι hinj).isComplete

/-- A submetrizable space admits a continuous injection into a metric space. -/
theorem exists_metricSpace_injective {Y : Type u} [TopologicalSpace Y] [SubmetrizableSpace Y] :
    ∃ (N : Type u) (_ : MetricSpace N) (j : Y → N), Continuous j ∧ Injective j := by
  obtain ⟨t', hle, hmet⟩ := SubmetrizableSpace.exists_metrizable_le (X := Y)
  exact ⟨Y, @TopologicalSpace.metrizableSpaceMetric Y t' hmet, id, continuous_id_of_le hle,
    injective_id⟩

/-- **Tychonoff submetrizable spaces are Dieudonné complete.** -/
theorem exists_completeSpace {Y : Type u} [TopologicalSpace Y] [CompletelyRegularSpace Y]
    [SubmetrizableSpace Y] :
    ∃ u : UniformSpace Y, u.toTopologicalSpace = ‹TopologicalSpace Y› ∧ @CompleteSpace Y u := by
  obtain ⟨N, _, j, hj, hinj⟩ := exists_metricSpace_injective (Y := Y)
  exact exists_completeSpace_of_injective hj hinj

end TopologyByExample.OpenProblems.Solutions.SubmetrizableDieudonne
