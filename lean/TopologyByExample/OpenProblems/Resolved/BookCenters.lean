/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Squeeze
public import TopologyByExample.OpenProblems.Resolved.Books
import TopologyByExample.OpenProblems.Resolved.Sweep
import TopologyByExample.OpenProblems.Resolved.Selections
import all TopologyByExample.OpenProblems.Resolved.TreeCharts
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.Tactic

/-!
# Centres of books in symmetric products

Let `X` be an arcwise connected compact metrizable space without simple closed curves, and suppose
that `F_{m+1}(ℝ)` embeds in `ℝᵐ⁺¹`. A finite set of points of `X`, none of which is the vertex of
a simple triod, is not the centre of an `(m+1)`-dimensional book in `F_{m+1}(X)`
(`not_isBookCenter_symmetricProduct`). For a dendrite this follows by squeezing small subcontinua
round the points of the set to arcs: by the sweeping lemma the pages of a book near its centre
consist of subsets of these arcs. In general the book lies in the symmetric product of a
dendrite in `X`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval
open TopologyByExample.DendriteTheory

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X : Type} [TopologicalSpace X] {m : ℕ}

/-- The condition that `F_{m+1}(ℝ)` embeds in `ℝᵐ⁺¹`. -/
@[expose] public def LineEmbeds (m : ℕ) : Prop :=
  ∃ ψ : SymmetricProductSpace ℝ (m + 1) → Fin (m + 1) → ℝ, Continuous ψ ∧ Function.Injective ψ

/-- Finite subsets of a union of disjoint arcs in disjoint open sets form no books. -/
theorem not_isBookCenter_arcs (hR : LineEmbeds m) {s : Set X} (hs : s.Finite)
    {V J : s → Set X} {φ : s → X → ℝ} (hV : ∀ a, IsOpen (V a))
    (hVd : ∀ a b, a ≠ b → Disjoint (V a) (V b)) (hφ : ∀ a, Continuous (φ a))
    (hi : ∀ a, InjOn (φ a) (J a)) (p : SymmetricProductSpace X (m + 1)) :
    ¬ IsBookCenter m {B | pts B ⊆ ⋃ a, J a ∩ V a} p := by
  classical
  obtain ⟨ψ, hψ, hψi⟩ := hR
  have := hs.to_subtype
  obtain ⟨k, ⟨e⟩⟩ := Finite.exists_equiv_fin s
  let θ : X → ℝ := fun x ↦
    if h : ∃ a, x ∈ V a then 4 * ((e h.choose : ℕ) : ℝ) + Real.arctan (φ h.choose x) else 0
  have hθ : ∀ a, ∀ x ∈ V a, θ x = 4 * ((e a : ℕ) : ℝ) + Real.arctan (φ a x) := by
    intro a x hx
    have h : ∃ a, x ∈ V a := ⟨a, hx⟩
    have h1 : h.choose = a := by
      by_contra h2
      exact disjoint_left.1 (hVd _ _ h2) h.choose_spec hx
    simp only [θ, dite_eq_left h, h1]
  have hθc : ∀ a, ∀ x ∈ V a, ContinuousAt θ x := fun a x hx ↦ by
    have h1 : Continuous fun x ↦ 4 * ((e a : ℕ) : ℝ) + Real.arctan (φ a x) :=
      continuous_const.add (Real.continuous_arctan.comp (hφ a))
    refine h1.continuousAt.congr ?_
    filter_upwards [(hV a).mem_nhds hx] with y hy
    exact (hθ a y hy).symm
  have hθi : InjOn θ (⋃ a, J a ∩ V a) := by
    intro x hx y hy hxy
    obtain ⟨a, hxJ, hxV⟩ := mem_iUnion.1 hx
    obtain ⟨b, hyJ, hyV⟩ := mem_iUnion.1 hy
    rw [hθ a x hxV, hθ b y hyV] at hxy
    have h1 := Real.arctan_lt_pi_div_two (φ a x)
    have h2 := Real.neg_pi_div_two_lt_arctan (φ a x)
    have h3 := Real.arctan_lt_pi_div_two (φ b y)
    have h4 := Real.neg_pi_div_two_lt_arctan (φ b y)
    have hpi := Real.pi_le_four
    have hab : a = b := by
      refine e.injective (Fin.ext ?_)
      by_contra hne
      rcases Nat.lt_or_gt_of_ne hne with h5 | h5
      · have h6 : ((e a : ℕ) : ℝ) + 1 ≤ (e b : ℕ) := by exact_mod_cast h5
        linarith
      · have h6 : ((e b : ℕ) : ℝ) + 1 ≤ (e a : ℕ) := by exact_mod_cast h5
        linarith
    subst hab
    exact hi a hxJ hyJ (Real.arctan_injective (add_left_cancel hxy))
  refine not_isBookCenter_of_injOn (ψ := fun B ↦ ψ (images B θ)) ?_ ?_ p
  · rw [continuousOn_iff_continuous_domRestrict]
    refine hψ.comp (continuous_images (A := Subtype.val) continuous_subtypeVal (k := fun _ ↦ θ)
      fun B x hx ↦ ?_)
    obtain ⟨a, -, ha⟩ := mem_iUnion.1 (B.property hx)
    exact ContinuousAt.comp (g := θ) (f := Prod.snd) (x := (B, x)) (hθc a x ha) continuousAt_snd
  · intro B hB B' hB' h
    have h1 : θ '' pts B = θ '' pts B' := congrArg pts (hψi h)
    exact pts_injective ((hθi.image_eq_image_iff hB hB').1 h1)

/-- In the symmetric product of a dendrite the centres of books contain vertices of simple
triods. -/
public theorem not_isBookCenter_dendrite (hR : LineEmbeds m) (hX : DendriteSpace X)
    {A : SymmetricProductSpace X (m + 1)} (hA : ∀ a ∈ pts A, ¬ IsVertex a) :
    ¬ IsBookCenter m univ A := by
  classical
  intro hbook
  have := hX.1
  have := hX.2.1
  have := hX.2.2.2.1
  -- disjoint connected neighbourhoods with deformations to arcs
  obtain ⟨O, hO, hOd⟩ := (pts_finite A).t2_separation
  choose! V hVO hVo haV hVc using fun a (_ : a ∈ pts A) ↦
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 inferInstance a (O a)
      ((hO a).2.mem_nhds (hO a).1)
  choose g J φ hg hφ hφi hg0 hg1 hgm hga using fun a : pts A ↦
    exists_squeeze_arc hX (hA a a.property)
  have hVd : ∀ a b : pts A, a ≠ b → Disjoint (V a) (V b) := fun a b hab ↦
    (hOd a.property b.property fun h ↦ hab (Subtype.ext h)).mono (hVO a a.property)
      (hVO b b.property)
  let G : ℝ → X → X := fun t x ↦ if h : ∃ a : pts A, x ∈ V a then g h.choose (t, x) else x
  have hG : ∀ a : pts A, ∀ x ∈ V a, ∀ t, G t x = g a (t, x) := by
    intro a x hx t
    have h : ∃ a : pts A, x ∈ V a := ⟨a, hx⟩
    have h1 : h.choose = a := by
      by_contra h2
      exact disjoint_left.1 (hVd _ _ h2) h.choose_spec hx
    simp only [G, dite_eq_left h, h1]
  have hGV : ∀ a : pts A, ∀ x ∈ V a, ∀ t, G t x ∈ V a := fun a x hx t ↦ by
    rw [hG a x hx]
    exact arcHull_subset (hVc a a.property).isPreconnected (haV a a.property) hx (hgm a t x)
  let S : Set (Set X) := V '' pts A
  let N : Set (SymmetricProductSpace X (m + 1)) :=
    {B | pts B ⊆ ⋃₀ S ∧ ∀ V ∈ S, (pts B ∩ V).Nonempty}
  have hN : IsOpen N := isOpen_family ((pts_finite A).image V) (by
    rintro _ ⟨a, ha, rfl⟩
    exact hVo a ha)
  have hAN : A ∈ N := ⟨fun a ha ↦ ⟨V a, mem_image_of_mem V ha, haV a ha⟩, by
    rintro _ ⟨a, ha, rfl⟩
    exact ⟨a, ha, haV a ha⟩⟩
  have hNm : ∀ B ∈ N, ∀ x ∈ pts B, ∃ a : pts A, x ∈ V a := fun B hB x hx ↦ by
    obtain ⟨_, ⟨a, ha, rfl⟩, hxa⟩ := hB.1 hx
    exact ⟨⟨a, ha⟩, hxa⟩
  obtain ⟨β, hβ, hβN⟩ := hbook.inter_nhds (hN.mem_nhds hAN)
  let := metrizableSpaceMetric X
  let := metrizableSpaceMetric (SymmetricProductSpace X (m + 1))
  refine not_isBookCenter_arcs hR (pts_finite A) (fun a ↦ hVo a a.property) hVd hφ hφi A
    (hβ.isBookCenter fun i ↦ ?_)
  obtain ⟨j, hij⟩ : ∃ j, i ≠ j := by
    fin_cases i
    · exact ⟨1, by decide⟩
    · exact ⟨0, by decide⟩
    · exact ⟨0, by decide⟩
  -- the deformation of the cell formed by two pages
  let c := fold β i j
  have hc : Continuous c := hβ.continuous_fold i j
  have hcN : ∀ z, c z ∈ N := fun z ↦ (fold_mem hβN i j z).2
  have hc0 : c 0 = A := by
    change fold β i j 0 = A
    rw [fold_of_nonneg (le_refl 0), hβ.zero]
  let h : ℝ × (Fin (m + 1) → ℝ) → SymmetricProductSpace X (m + 1) := fun p ↦ images (c p.2) (G p.1)
  have hh : Continuous h := by
    refine continuous_images (hc.comp continuous_snd) (k := fun p : ℝ × (Fin (m + 1) → ℝ) ↦ G p.1)
      fun p x hx ↦ ?_
    obtain ⟨a, ha⟩ := hNm _ (hcN p.2) x hx
    have h1 : Continuous fun q : (ℝ × (Fin (m + 1) → ℝ)) × X ↦ g a (q.1.1, q.2) :=
      (hg a).comp ((continuous_fst.comp continuous_fst).prodMk continuous_snd)
    refine h1.continuousAt.congr ?_
    have h2 : Prod.snd ⁻¹' V a ∈ 𝓝 (p, x) :=
      continuous_snd.continuousAt.preimage_mem_nhds ((hVo a a.property).mem_nhds ha)
    filter_upwards [h2] with q hq
    exact (hG a q.2 hq q.1.1).symm
  have hh0 : ∀ z, h (0, z) = c z := fun z ↦ pts_injective (by
    change G 0 '' pts (c z) = pts (c z)
    refine (image_congr fun x hx ↦ ?_).trans (image_id _)
    obtain ⟨a, ha⟩ := hNm _ (hcN z) x hx
    rw [hG a x ha, hg0]
    rfl)
  have hhA : ∀ t z, h (t, z) = A → c z = A := by
    intro t z hz
    have h1 : G t '' pts (c z) = pts A := congrArg pts hz
    have h2 : ∀ x ∈ pts (c z), ∀ a : pts A, x ∈ V a → x = a := by
      intro x hx a hxa
      have h3 : G t x ∈ pts A := h1 ▸ mem_image_of_mem _ hx
      have h4 : (⟨G t x, h3⟩ : pts A) = a := by
        by_contra h5
        exact disjoint_left.1 (hVd _ _ h5) (haV _ h3) (hGV a x hxa t)
      refine hga a t x ?_
      rw [← hG a x hxa]
      exact congrArg Subtype.val h4
    refine pts_injective (Subset.antisymm (fun x hx ↦ ?_) fun a ha ↦ ?_)
    · obtain ⟨a, ha⟩ := hNm _ (hcN z) x hx
      exact h2 x hx a ha ▸ a.property
    · obtain ⟨x, hx, hxa⟩ := (hcN z).2 (V a) (mem_image_of_mem V ha)
      have h3 : x = a := h2 x hx ⟨a, ha⟩ hxa
      exact h3 ▸ hx
  -- the track of the boundary misses a neighbourhood of `A`
  have hT : IsClosed (h '' (Icc 0 1 ×ˢ Metric.sphere 0 1)) :=
    ((isCompact_Icc.prod (isCompact_sphere _ _)).image hh).isClosed
  have hAT : A ∉ h '' (Icc 0 1 ×ˢ Metric.sphere 0 1) := by
    rintro ⟨⟨t, z⟩, ⟨-, hz⟩, h1⟩
    have hz1 : ‖z‖ = 1 := mem_sphere_zero_iff_norm.1 hz
    have h2 : z = 0 := hβ.injOn_fold hij (mem_closedBall_zero_iff.2 hz1.le)
      (mem_closedBall_zero_iff.2 (by rw [norm_zero]; exact zero_le_one))
      ((hhA t z h1).trans hc0.symm)
    rw [h2, norm_zero] at hz1
    exact zero_ne_one hz1
  have h1 : ∀ᶠ z in 𝓝 0, c z ∉ h '' (Icc 0 1 ×ˢ Metric.sphere 0 1) :=
    (hT.isOpen_compl.preimage hc).mem_nhds (by rw [mem_preimage, hc0]; exact hAT)
  filter_upwards [h1, Metric.ball_mem_nhds (0 : Fin (m + 1) → ℝ) one_pos] with z hz hz1 hz0
  obtain ⟨z', -, hz'⟩ := sweep (coveringDimLe_symmetricProduct (hasNets_dendrite hX)) hh
    (by simp only [hh0]; exact hβ.injOn_fold hij) (z₀ := z) (mem_ball_zero_iff.1 hz1)
    fun t ht w hw h2 ↦ hz ⟨(t, w), ⟨ht, mem_sphere_zero_iff_norm.2 hw⟩, h2.trans (hh0 z)⟩
  rw [hh0] at hz'
  have h3 : β i z = h (1, z') := by
    rw [hz']
    exact (fold_of_nonneg hz0).symm
  rw [h3]
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨a, ha⟩ := hNm _ (hcN z') x hx
  refine mem_iUnion.2 ⟨a, ?_, hGV a x ha 1⟩
  rw [hG a x ha]
  exact hg1 a x

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
