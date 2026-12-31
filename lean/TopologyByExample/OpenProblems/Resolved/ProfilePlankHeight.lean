/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfilePlankBase
import Mathlib.Tactic

/-!
# The stable values on each vertical line

Continuous real functions on the lower levels become independent
of the height beyond a single countable ordinal. This uses separability
of the base. Two continuous functions agreeing at the top therefore
have the same stable values, since the top projects densely.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BoundedPlank


open TopologicalSpace QagtPartQ1

@[expose] public noncomputable section

private theorem small {f : OmegaOne → ℝ} (hf : Continuous f) (ε : ℝ) (hε : 0 < ε) :
    ∃ a : OmegaOne, ∀ b ≥ a, ∀ c ≥ a, dist (f b) (f c) < ε := by
  by_contra! he
  choose b hb using he
  choose c hc using fun a => (hb a).2
  let t : ℕ → OmegaOne := Nat.rec ⊥ (fun _ a => max (b a) (c a))
  have ht : Monotone t := monotone_nat_of_le_succ fun n =>
    (hb (t n)).1.trans (le_max_left _ _)
  have hbdd := OmegaOne.bddAbove_of_countable (countable_range t)
  have hl := tendsto_atTop_ciSup ht hbdd
  have hl' : Tendsto (fun n => t (n + 1)) atTop (𝓝 (⨆ n, t n)) :=
    hl.comp (tendsto_add_atTop_nat 1)
  have h1 := tendsto_of_tendsto_of_tendsto_of_le_of_le hl hl'
    (fun n => (hb (t n)).1) (fun n => le_max_left (b (t n)) (c (t n)))
  have h2 := tendsto_of_tendsto_of_tendsto_of_le_of_le hl hl'
    (fun n => (hc (t n)).1) (fun n => le_max_right (b (t n)) (c (t n)))
  have hd := ((hf.tendsto _).comp h1).dist ((hf.tendsto _).comp h2)
  rw [dist_self] at hd
  exact hε.not_ge (ge_of_tendsto hd (Eventually.of_forall fun n => (hc (t n)).2))

theorem constant {f : OmegaOne → ℝ} (hf : Continuous f) :
    ∃ a : OmegaOne, ∀ b ≥ a, ∀ c ≥ a, f b = f c := by
  choose a ha using fun n : ℕ => small hf (1 / ((n:ℝ) + 1)) (by positivity)
  obtain ⟨A,hA⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  refine ⟨A, fun b hb c hc => ?_⟩
  by_contra hn
  obtain ⟨n,hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hn)
  exact (ha n b ((hA (mem_range_self n)).trans hb)
    c ((hA (mem_range_self n)).trans hc)).not_ge hn.le

/-- The values at each base point are constant from a common height onwards. -/
def Stable (f : X → ℝ) (a : OmegaOne) :=
  ∀ b ≥ a, ∀ c ≥ a, ∀ s, f (low (s,b)) = f (low (s,c))

theorem stable {f : X → ℝ} (hf : Continuous (f ∘ low)) : ∃ a, Stable f a := by
  have := separableS
  obtain ⟨u,hu⟩ := exists_dense_seq S
  choose a ha using fun n => constant
    (show Continuous (fun b => f (low (u n,b))) from
      hf.comp (continuous_const.prodMk continuous_id))
  obtain ⟨A,hA⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  refine ⟨A,fun b hb c hc => ?_⟩
  have h : (fun s => f (low (s,b))) = (fun s => f (low (s,c))) :=
    hu.equalizer (hf.comp (continuous_id.prodMk continuous_const))
      (hf.comp (continuous_id.prodMk continuous_const)) (funext fun n =>
        ha n b ((hA (mem_range_self n)).trans hb) c ((hA (mem_range_self n)).trans hc))
  exact congrFun h

/-- All lower points with the same base coordinate. -/
def vertical (s : S) := range (fun a : OmegaOne => low (s,a))

theorem verticalBounded (s) : IsBoundedSubset (vertical s) := by
  intro f
  obtain ⟨a,ha⟩ := stable (f.continuous.comp lowEmb.continuous)
  obtain ⟨M,hM⟩ := (OmegaOne.isCompact_Iic a).exists_bound_of_continuousOn
    ((f.continuous.comp (lowEmb.continuous.comp
      (continuous_const (y := s) |>.prodMk continuous_id))).continuousOn)
  refine ⟨M,?_⟩
  rintro _ ⟨b,rfl⟩
  rcases le_total b a with hb | hb
  · exact hM b hb
  rw [ha b hb a le_rfl]
  exact hM a (mem_Iic.mpr le_rfl)

theorem same {f g : X → ℝ} (hf : Continuous f) (hg : Continuous g)
    (h : ∀ y, f (high y) = g (high y)) :
    ∃ a, ∀ b ≥ a, ∀ s : S, f (low (s,b)) = g (low (s,b)) := by
  obtain ⟨a,ha⟩ := stable (hf.comp lowEmb.continuous)
  obtain ⟨c,hc⟩ := stable (hg.comp lowEmb.continuous)
  refine ⟨max a c,fun b hb s => ?_⟩
  by_contra hne
  let ε := dist (f (low (s,b))) (g (low (s,b)))
  have hε : 0 < ε := dist_pos.mpr hne
  let U := {u : S | ε / 2 < dist (f (low (u,b))) (g (low (u,b)))}
  have hu : IsOpen U := (isOpen_lt continuous_const (hf.dist hg)).preimage
    (lowEmb.continuous.comp (continuous_id.prodMk continuous_const))
  obtain ⟨V,hv,hU⟩ := embedding.isInducing.isOpen_iff.mp hu
  have hs : s ∈ inc ⁻¹' V := by rw [hU]; exact half_lt_self hε
  obtain ⟨y,hy⟩ := upperDense.exists_mem_open hv ⟨inc s,hs⟩
  have hw : ∀ᶠ x in 𝓝 (high y), dist (f x) (g x) < ε / 2 :=
    ((hf.dist hg).tendsto _).eventually_lt_const (by rw [h,dist_self]; exact half_pos hε)
  have hb' : ∀ᶠ x in 𝓝 (high y), (↑(max a c) : WithTop OmegaOne) < height x :=
    (heightCont.tendsto _).eventually_const_lt (WithTop.coe_lt_top _)
  have hv' : ∀ᶠ x in 𝓝 (high y), base x ∈ V := (baseCont.tendsto _).eventually (hv.mem_nhds hy)
  obtain ⟨_,⟨h₁,h₂,h₃⟩,⟨u,d⟩,rfl⟩ := mem_closure_iff_nhds.mp (lowDense (high y))
    _ (hw.and (hb'.and hv'))
  have hd : max a c ≤ d := (WithTop.coe_lt_coe.mp h₂).le
  rw [ha d ((le_max_left _ _).trans hd) b ((le_max_left _ _).trans hb),
    hc d ((le_max_right _ _).trans hd) b ((le_max_right _ _).trans hb)] at h₁
  have hh : u ∈ U := by rw [← hU]; exact h₃
  exact h₁.not_ge (LT.lt.le hh)

end

end TopologyByExample.OpenProblems.Resolved.BoundedPlank
