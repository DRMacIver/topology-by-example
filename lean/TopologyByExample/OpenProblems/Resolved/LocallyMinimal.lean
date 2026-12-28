/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Topology.UniformSpace.CompactConvergence

/-!
# Local minimality of the homeomorphism groups of the square and the Hilbert cube

Let `K` be a compact space with a continuous function `φ : K → ℝ` such that any two different points
`x`, `y` satisfy `|φ (h x) - φ (h y)| ≥ 1/2` for some homeomorphism `h` of `K`. Let `V` be the set
of homeomorphisms that change `φ` by less than `1/3` at every point. Compactness shows that every
neighbourhood of the identity in the compact-open topology contains a finite intersection of
conjugates of `V`. So a group topology in which `V` is a neighbourhood of the identity is at least
as fine as the compact-open topology, and the group is locally minimal.

In a power of the unit interval take for `φ` the first coordinate. If two points differ at some
coordinate, interchange that coordinate with the first one. Then stretch the first coordinate by an
increasing homeomorphism of the interval that carries two given different points to points at
distance at least `1/2`.

These are two cases of Problem 7.51 in the survey of Dikranjan and Megrelishvili, which asks for
a study of the compact spaces with this property.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved.LocallyMinimalHomeo

open RecentProgress3Part1

/-- Local minimality from a function whose translates separate points by a fixed amount. -/
theorem locallyMinimal {K : Type} [UniformSpace K] [CompactSpace K] [T2Space K] (φ : K → ℝ)
    (hφ : Continuous φ)
    (hs : ∀ x y : K, x ≠ y → ∃ h : K ≃ₜ K, 1 / 2 ≤ |φ (h x) - φ (h y)|) :
    IsHomeoGroupLocallyMinimal K := by
  intro G _ t e hG h1 hm
  let a (g : G) (x : K) : K := (e g).val x
  have ha1 (x : K) : a 1 x = x := h1 x
  have ham (g h : G) (x : K) : a (g * h) x = a g (a h x) := hm g h x
  let V : Set G := {g | ∀ x, |φ (a g x) - φ x| < 1 / 3}
  have hec : Continuous fun g : G ↦ (e g).val := continuous_subtypeVal.comp e.continuous
  have hV : V ∈ 𝓝 (1 : G) := by
    have hE : {p : K × K | |φ p.2 - φ p.1| < 1 / 3} ∈ uniformity K := by
      have hu : UniformContinuous φ := CompactSpace.uniformContinuous_of_continuous hφ
      have := hu (Metric.dist_mem_uniformity (α := ℝ) (ε := 1 / 3) (by norm_num))
      refine mem_of_superset this fun p hp ↦ ?_
      rw [mem_ofPred_eq, abs_sub_comm]
      exact hp
    have hb := (ContinuousMap.hasBasis_compactConvergenceUniformity_of_compact
      (α := K) (β := K)).mem_of_mem hE
    have h2 : ∀ᶠ g in 𝓝 (1 : G), ((e 1).val, (e g).val) ∈
        {fg : C(K, K) × C(K, K) | ∀ x, (fg.1 x, fg.2 x) ∈
          {p : K × K | |φ p.2 - φ p.1| < 1 / 3}} :=
      hec.continuousAt.eventually (mem_nhds_left _ hb)
    filter_upwards [h2] with g hg x
    have h3 : |φ (a g x) - φ ((e 1).val x)| < 1 / 3 := hg x
    rwa [h1] at h3
  have hact (h : K ≃ₜ K) : ∃ g : G, ∀ x, a g x = h x := by
    refine ⟨e.symm ⟨⟨h, h.continuous⟩, h.bijective⟩, fun x ↦ ?_⟩
    simp only [a, e.apply_symm_apply]
    rfl
  have he := e.isInducing.nhds_eq_comap (1 : G)
  refine ⟨hG, e.symm.t2Space, V, hV, fun t' hG' _ htt' hV' ↦ ?_⟩
  have key : @nhds G t' 1 ≤ @nhds G t 1 := by
    intro U hU
    -- a uniform neighbourhood inside `U`
    rw [he, nhds_subtype_eq_comap, comap_comap] at hU
    obtain ⟨S, hS, hSU⟩ := hU
    rw [nhds_eq_comap_uniformity, ((ContinuousMap.hasBasis_compactConvergenceUniformity_of_compact
      (α := K) (β := K)).comap _).mem_iff] at hS
    obtain ⟨E, hE, hES⟩ := hS
    obtain ⟨D, ⟨hD, hDo⟩, hDE⟩ := uniformity_hasBasis_open.mem_iff.mp hE
    have hDU : ∀ g : G, (∀ x, (x, a g x) ∈ D) → g ∈ U := fun g hg ↦ hSU <| hES fun x ↦ hDE <| by
      have h3 : ((e 1).val x, (e g).val x) ∈ D := by
        rw [h1]
        exact hg x
      exact h3
    have hP : IsCompact Dᶜ := hDo.isClosed_compl.isCompact
    let O (h : G) : Set (K × K) := {p | 1 / 3 < |φ (a h p.1) - φ (a h p.2)|}
    have hO (h : G) : IsOpen (O h) := by
      refine isOpen_lt continuous_const (continuous_abs.comp ?_)
      exact ((hφ.comp (e h).val.continuous).comp continuous_fst).sub
        ((hφ.comp (e h).val.continuous).comp continuous_snd)
    have hcov : Dᶜ ⊆ ⋃ h, O h := by
      rintro ⟨x, y⟩ hp
      have hxy : x ≠ y := by
        rintro rfl
        exact hp (refl_mem_uniformity hD)
      obtain ⟨h, hh⟩ := hs x y hxy
      obtain ⟨g, hah⟩ := hact h
      refine mem_iUnion.mpr ⟨g, ?_⟩
      change 1 / 3 < |φ (a _ x) - φ (a _ y)|
      rw [hah, hah]
      linarith
    obtain ⟨F, hF⟩ := hP.elim_finite_subcover O hO hcov
    have hW : (⋂ h ∈ F, {g : G | h * g * h⁻¹ ∈ V}) ∈ @nhds G t' 1 := by
      refine (biInter_finset_mem F).mpr fun h _ ↦ ?_
      have hc : @Continuous G G t' t' fun g ↦ h * g * h⁻¹ := by
        let _ := t'
        exact (continuous_const.mul continuous_id).mul continuous_const
      have := @Continuous.tendsto G G t' t' _ hc 1
      rw [mul_one, mul_inv_cancel] at this
      exact this hV'
    refine mem_of_superset hW fun g hg ↦ hDU g fun x ↦ ?_
    by_contra hx
    obtain ⟨h, hhF, hh⟩ := mem_iUnion₂.mp (hF hx)
    have h2 : h * g * h⁻¹ ∈ V := mem_iInter₂.mp hg h hhF
    have h3 := h2 (a h x)
    rw [← ham, inv_mul_cancel_right, ham, abs_sub_comm] at h3
    exact (lt_trans hh h3).false
  exact IsTopologicalGroup.ext hG' hG (le_antisymm key (nhds_mono htt'))

/-- An increasing homeomorphism of the unit interval that spreads out two given points. -/
theorem exists_stretch {p q : I} (h : p < q) : ∃ f : I ≃ₜ I, 1 / 2 ≤ |(f p : ℝ) - f q| := by
  have hpq : (0 : ℝ) < q - p := sub_pos.mpr h
  let c (t : ℝ) : ℝ := max 0 (min 1 ((t - p) / (q - p)))
  have hc : Continuous c := by fun_prop
  have hcm : Monotone c := fun s t hst ↦ by
    refine max_le_max le_rfl (min_le_min le_rfl ?_)
    gcongr
  have hc0 (t : ℝ) : 0 ≤ c t := le_max_left _ _
  have hc1 (t : ℝ) : c t ≤ 1 := max_le zero_le_one (min_le_left _ _)
  let g (t : I) : I := ⟨((t : ℝ) + c t) / 2, by
    constructor
    · have := t.property.1; have := hc0 t; positivity
    · have := t.property.2; have := hc1 t; linarith⟩
  have hg : Continuous g := by fun_prop
  have hgm : StrictMono g := fun s t hst ↦ by
    have := hcm hst.le
    have h' : (s : ℝ) < t := hst
    exact Subtype.mk_lt_mk.mpr (by linarith)
  have hcp : c p = 0 := by simp [c]
  have hcq : c q = 1 := by simp [c, hpq.ne']
  have hg0 : g 0 = 0 := by
    refine Subtype.ext ?_
    have : c 0 = 0 := le_antisymm ((hcm (show (0 : ℝ) ≤ p from p.property.1)).trans_eq hcp) (hc0 0)
    simp [g, this]
  have hg1 : g 1 = 1 := by
    refine Subtype.ext ?_
    have : c 1 = 1 := le_antisymm (hc1 1)
      (hcq.symm.trans_le (hcm (show (q : ℝ) ≤ 1 from q.property.2)))
    simp [g, this]
  have hsurj : Function.Surjective g := by
    intro y
    have := intermediate_value_Icc (zero_le_one (α := I)) hg.continuousOn
    rw [hg0, hg1] at this
    obtain ⟨x, -, hx⟩ := this ⟨y.property.1, y.property.2⟩
    exact ⟨x, hx⟩
  let f : I ≃ₜ I := hg.homeoOfEquivCompactToT2 (f := Equiv.ofBijective g ⟨hgm.injective, hsurj⟩)
  refine ⟨f, ?_⟩
  change 1 / 2 ≤ |((p : ℝ) + c p) / 2 - ((q : ℝ) + c q) / 2|
  rw [hcp, hcq, abs_sub_comm]
  refine le_trans ?_ (le_abs_self _)
  linarith

/-- The interval case without an order between the points. -/
theorem exists_stretch_of_ne {p q : I} (h : p ≠ q) :
    ∃ f : I ≃ₜ I, 1 / 2 ≤ |(f p : ℝ) - f q| := by
  rcases h.lt_or_gt with h | h
  · exact exists_stretch h
  · obtain ⟨f, hf⟩ := exists_stretch h
    exact ⟨f, by rwa [abs_sub_comm]⟩

/-- The homeomorphism group of the Hilbert cube is locally minimal. -/
public theorem op3587 : HilbertCubeHomeoGroupLocallyMinimal := by
  refine locallyMinimal (fun x ↦ (x 0 : ℝ)) (by fun_prop) fun x y hxy ↦ ?_
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hxy
  obtain ⟨f, hf⟩ := exists_stretch_of_ne hi
  refine ⟨(Homeomorph.piCongrLeft (Y := fun _ ↦ I) (Equiv.swap i 0)).trans
    (Homeomorph.piCongrRight fun _ ↦ f), ?_⟩
  have h (z : ℕ → I) : Homeomorph.piCongrLeft (Y := fun _ ↦ I) (Equiv.swap i 0) z 0 = z i := by
    simpa using Homeomorph.piCongrLeft_apply_apply (Y := fun _ ↦ I) (Equiv.swap i 0) z i
  change 1 / 2 ≤ |(f (Homeomorph.piCongrLeft (Y := fun _ ↦ I) (Equiv.swap i 0) x 0) : ℝ) -
    f (Homeomorph.piCongrLeft (Y := fun _ ↦ I) (Equiv.swap i 0) y 0)|
  rwa [h, h]

/-- The homeomorphism group of the closed square is locally minimal. -/
public theorem op4431 : UnitSquareHomeoGroupLocallyMinimal := by
  refine locallyMinimal (fun x ↦ (x.1 : ℝ)) (by fun_prop) fun x y hxy ↦ ?_
  by_cases h : x.1 = y.1
  · have h2 : x.2 ≠ y.2 := fun h2 ↦ hxy (Prod.ext h h2)
    obtain ⟨f, hf⟩ := exists_stretch_of_ne h2
    exact ⟨(Homeomorph.prodComm I I).trans (f.prodCongr (.refl I)), hf⟩
  · obtain ⟨f, hf⟩ := exists_stretch_of_ne h
    exact ⟨f.prodCongr (.refl I), hf⟩

end TopologyByExample.OpenProblems.Resolved.LocallyMinimalHomeo
