/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.OpenProblems.Resolved.ArhangelskiiTkachenkoGroups1Part02

/-!
# Groups homeomorphic to powers of the real line are Raĭkov complete

Let `e` be a homeomorphism from a topological group `G` onto a power of the real line, and let `F`
be a filter on `G` that is Cauchy for the left and the right uniformity. For a coordinate `j` and
`ε > 0` the set of the points `y` for which `e (s * y) j` varies by less than `ε` for the members
`s` of some set in `F` has a dense interior. The coordinates of products depend on countably many
coordinates of the factors, and countable powers of the real line are Baire spaces. So for a
countable set `J` of coordinates there is a point `x` such that `e (s * x) j` converges along `F`
for all `j ∈ J`. The coordinates of `s = (s * x) * x⁻¹` also depend on countably many coordinates of
`s * x`, so they converge as well, and `F` converges in `G`.

This proves TBE-OP-1122, from Open Problem 3.7.1 of *Topological Groups and Related Structures* by
Arhangel'skii and Tkachenko. The use of countable dependence follows the solution of TBE-OP-1121 in
this library.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology Filter
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
open TopologyByExample.OpenProblems.Solutions.TbeOp1121

namespace TopologyByExample.OpenProblems.Resolved.RealPowerComplete

variable {G I : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- The points `y` for which the values `f (s * y)` vary by less than `ε` along `F`. -/
private def smallSet (F : Filter G) (f : G → ℝ) (ε : ℝ) : Set G :=
  {y | ∃ S ∈ F, ∀ s ∈ S, ∀ s' ∈ S, |f (s * y) - f (s' * y)| < ε}

private theorem dense_interior {F : Filter G} [F.NeBot]
    (h1 : Tendsto (fun p : G × G ↦ p.1⁻¹ * p.2) (F ×ˢ F) (𝓝 1))
    (h2 : Tendsto (fun p : G × G ↦ p.1 * p.2⁻¹) (F ×ˢ F) (𝓝 1))
    {f : G → ℝ} (hf : Continuous f) {ε : ℝ} (hε : 0 < ε) :
    Dense (interior (smallSet F f ε)) := by
  refine dense_iff_inter_open.2 fun U hU ⟨u, hu⟩ ↦ ?_
  have hU' : ∀ᶠ p : G × G in F ×ˢ F, p.1⁻¹ * p.2 * u ∈ U := by
    have : Tendsto (fun p : G × G ↦ p.1⁻¹ * p.2 * u) (F ×ˢ F) (𝓝 u) := by
      simpa using h1.mul_const u
    exact this (hU.mem_nhds hu)
  obtain ⟨S, hS, hSU⟩ := eventually_prod_self_iff'.1 hU'
  obtain ⟨p, hp⟩ := F.nonempty_of_mem hS
  let g := p * u
  have h3 : Tendsto (fun q : (G × G) × G ↦ f (q.1.1 * q.1.2⁻¹ * (g * q.2)))
      ((F ×ˢ F) ×ˢ 𝓝 1) (𝓝 (f g)) := by
    refine (hf.tendsto g).comp ?_
    have h4 : Tendsto (fun q : (G × G) × G ↦ g * q.2) ((F ×ˢ F) ×ˢ 𝓝 1) (𝓝 (g * 1)) :=
      (tendsto_id.const_mul g).comp tendsto_snd
    simpa using (h2.comp tendsto_fst).mul h4
  obtain ⟨A, hA, W, hW, hAW⟩ := eventually_prod_iff.1
    (h3.eventually (Metric.ball_mem_nhds (f g) (half_pos hε)))
  obtain ⟨T, hT, hTA⟩ := eventually_prod_self_iff'.1 hA
  obtain ⟨q, hqS, hqT⟩ := F.nonempty_of_mem (inter_mem hS hT)
  refine ⟨q⁻¹ * g, ?_, ?_⟩
  · have := hSU q hqS p hp
    rwa [mul_assoc] at this
  · refine mem_interior_iff_mem_nhds.2 ?_
    have h5 : ∀ᶠ y in 𝓝 (q⁻¹ * g), W (g⁻¹ * q * y) := by
      have : Tendsto (fun y ↦ g⁻¹ * q * y) (𝓝 (q⁻¹ * g)) (𝓝 1) := by
        have := (continuous_const_mul (g⁻¹ * q)).tendsto (q⁻¹ * g)
        rwa [show g⁻¹ * q * (q⁻¹ * g) = 1 by group] at this
      exact this hW
    filter_upwards [h5] with y hy
    have h6 (s) (hs : s ∈ T) : |f (s * y) - f g| < ε / 2 := by
      have := hAW (hTA s hs q hqT) hy
      rw [show s * q⁻¹ * (g * (g⁻¹ * q * y)) = s * y by group] at this
      exact this
    refine ⟨T, hT, fun s hs s' hs' ↦ ?_⟩
    have h7 := h6 s hs
    have h8 := h6 s' hs'
    rw [abs_lt] at *
    constructor <;> linarith [h7.1, h7.2, h8.1, h8.2]

/-- A point after whose right translation countably many coordinates converge. -/
private theorem exists_point (e : G ≃ₜ (I → ℝ)) {F : Filter G} [F.NeBot]
    (h1 : Tendsto (fun p : G × G ↦ p.1⁻¹ * p.2) (F ×ˢ F) (𝓝 1))
    (h2 : Tendsto (fun p : G × G ↦ p.1 * p.2⁻¹) (F ×ˢ F) (𝓝 1)) {J : Set I} (hJ : J.Countable) :
    ∃ x : G, ∀ j : J, ∃ l : ℝ, Tendsto (fun a : G ↦ e (a * x) j) F (𝓝 l) := by
  classical
  let f (j : J) (z : (I → ℝ) × (I → ℝ)) := e (e.symm z.1 * e.symm z.2) j.val
  have hf (j : J) : Continuous (f j) := (continuous_apply j.val).comp
    (e.continuous.comp ((e.symm.continuous.comp continuous_fst).mul
      (e.symm.continuous.comp continuous_snd)))
  choose S hc hs using fun j ↦ binary_dependence (hf j)
  let K := ⋃ j, S j
  have : Countable J := hJ.to_subtype
  have : Countable K := (countable_iUnion hc).to_subtype
  let q : G → K → ℝ := fun a k ↦ e a k
  let split := Homeomorph.piEquivPiSubtypeProd (· ∈ K) (fun _ : I ↦ ℝ)
  have hq : IsOpenMap q := isOpenMap_fst.comp (split.isOpenMap.comp e.isOpenMap)
  have hqc : Continuous q := continuous_fst.comp (split.continuous.comp e.continuous)
  have hqs : Surjective q := Prod.fst_surjective.comp (split.surjective.comp e.surjective)
  let O (j : J × ℕ) := interior (smallSet F (fun a ↦ e a j.1) (1 / (j.2 + 1 : ℝ)))
  have hd (j : J × ℕ) : Dense (q '' O j) :=
    hqs.denseRange.dense_image hqc (dense_interior h1 h2
      ((continuous_apply j.1.val).comp e.continuous) Nat.one_div_pos_of_nat)
  obtain ⟨v, hv⟩ := (dense_iInter_of_isOpen (fun j ↦ hq (O j) isOpen_interior) hd).nonempty
  obtain ⟨x, hx⟩ := hqs v
  refine ⟨x, fun j ↦ ?_⟩
  refine cauchy_map_iff_exists_tendsto.1 (Metric.cauchy_iff.2 ⟨inferInstance, fun ε hε ↦ ?_⟩)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  obtain ⟨y, hy, hyv⟩ := mem_iInter.mp hv (j, n)
  obtain ⟨T, hT, hTy⟩ := interior_subset hy
  have he (a : G) : e (a * y) j.val = e (a * x) j.val := by
    have hh := hs j (e a, e y) (e a, e x) (fun _ _ ↦ rfl) (fun i hi ↦
      congrFun (hyv.trans hx.symm) ⟨i, mem_iUnion.mpr ⟨j, hi⟩⟩)
    simpa [f] using hh
  refine ⟨_, image_mem_map hT, ?_⟩
  rintro _ ⟨s, hs, rfl⟩ _ ⟨s', hs', rfl⟩
  have := hTy s hs s' hs'
  beta_reduce at this
  rw [he, he] at this
  exact this.trans hn

private theorem exists_limit (e : G ≃ₜ (I → ℝ)) {F : Filter G} [F.NeBot]
    (h1 : Tendsto (fun p : G × G ↦ p.1⁻¹ * p.2) (F ×ˢ F) (𝓝 1))
    (h2 : Tendsto (fun p : G × G ↦ p.1 * p.2⁻¹) (F ×ˢ F) (𝓝 1)) (i : I) :
    ∃ b : ℝ, Tendsto (fun a ↦ e a i) F (𝓝 b) := by
  classical
  let f (z : (I → ℝ) × (I → ℝ)) := e (e.symm z.1 * (e.symm z.2)⁻¹) i
  have hf : Continuous f := (continuous_apply i).comp
    (e.continuous.comp ((e.symm.continuous.comp continuous_fst).mul
      (e.symm.continuous.comp continuous_snd).inv))
  obtain ⟨J, hc, hs⟩ := binary_dependence hf
  obtain ⟨x, h⟩ := exists_point e h1 h2 hc
  choose l hl using h
  let ext (v : J → ℝ) (k : I) := if h : k ∈ J then v ⟨k, h⟩ else 0
  have he : Continuous ext := by
    refine continuous_pi fun k ↦ ?_
    by_cases hk : k ∈ J
    · simpa [ext, hk] using (continuous_apply (A := fun _ : J ↦ ℝ) ⟨k, hk⟩)
    · simp only [hk, ↓reduceDIte, continuous_const, ext]
  have ht := (hf.comp (he.prodMk (continuous_const (y := e x)))).continuousAt.tendsto.comp
    (tendsto_pi_nhds.mpr hl)
  refine ⟨_, ht.congr fun a ↦ ?_⟩
  have hh := hs (ext fun j : J ↦ e (a * x) j, e x) (e (a * x), e x)
    (fun k hk ↦ by simp [ext, hk]) (fun _ _ ↦ rfl)
  simpa [f, comp_def] using hh

/-- TBE-OP-1122: a Hausdorff topological group that is homeomorphic to an uncountable power of the
real line is Raĭkov complete. -/
public theorem op1122 : At371GroupHomeoUncountableRealPowerRaikovComplete := by
  rintro I G _ _ - _ _ ⟨e⟩
  refine ⟨inferInstance, inferInstance, fun H _ _ φ _ _ hφ ↦ isClosed_of_closure_subset
    fun h hh ↦ ?_⟩
  let F : Filter G := comap φ (𝓝 h)
  have hF : F.NeBot := comap_neBot_iff_frequently.2 (mem_closure_iff_frequently.1 hh)
  have hFh : Tendsto φ F (𝓝 h) := tendsto_comap
  have h1 : Tendsto (fun p : G × G ↦ p.1⁻¹ * p.2) (F ×ˢ F) (𝓝 1) := by
    rw [hφ.isInducing.nhds_eq_comap, map_one, tendsto_comap_iff]
    have := (hFh.comp tendsto_fst).inv.mul (hFh.comp (tendsto_snd (f := F) (g := F)))
    rw [inv_mul_cancel] at this
    exact this.congr fun p ↦ by simp
  have h2 : Tendsto (fun p : G × G ↦ p.1 * p.2⁻¹) (F ×ˢ F) (𝓝 1) := by
    rw [hφ.isInducing.nhds_eq_comap, map_one, tendsto_comap_iff]
    have := (hFh.comp tendsto_fst).mul (hFh.comp (tendsto_snd (f := F) (g := F))).inv
    rw [mul_inv_cancel] at this
    exact this.congr fun p ↦ by simp
  choose z hz using exists_limit e h1 h2
  have h3 : Tendsto e F (𝓝 z) := tendsto_pi_nhds.2 hz
  have h4 : Tendsto id F (𝓝 (e.symm z)) :=
    ((e.symm.continuous.tendsto z).comp h3).congr fun a ↦ e.symm_apply_apply a
  exact ⟨e.symm z, tendsto_nhds_unique ((hφ.continuous.tendsto _).comp h4) hFh⟩

end TopologyByExample.OpenProblems.Resolved.RealPowerComplete
