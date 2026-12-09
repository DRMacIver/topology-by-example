/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0434.Tightness

/-!
# Tightness bound across a homeomorphism of function spaces

Let `X` and `Y` be compact Hausdorff spaces and `h : C_p(X) ≃ₜ C_p(Y)`. For `n m : ℕ` let
`G n m ⊆ Xⁿ × Y` be the set of pairs `(v, y)` such that `|h f y - h 0 y| ≤ 1/2` for every `f`
with `|f (v i)| < 1/(m+1)` for all `i`. Each `G n m` is closed; by openness of `h` its fibres over
`Xⁿ` are finite; by continuity of `h` the projections of the `G n m` to `Y` cover `Y`. With the
results on `κ`-closed sets, this gives `t(Y) ≤ κ` whenever `t(X) ≤ κ` and `κ` is infinite. This is
the compact case of Okunev's theorem that tightness of compact spaces is preserved by
`t`-equivalence.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0434

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- The zero function in `C_p(X)`. -/
def cpZero (X : Type u) [TopologicalSpace X] : CpSpace X :=
  ⟨fun _ => 0, continuous_const⟩

/-- Evaluation at a point is continuous on `C_p(X)`. -/
theorem continuous_cpEval (x : X) : Continuous fun f : CpSpace X => f.val x :=
  (continuous_apply x).comp continuous_subtypeVal

/-- A neighbourhood of `g` in `C_p(Y)` contains a basic neighbourhood determined by finitely many
points. -/
theorem exists_finite_of_mem_nhds {g : CpSpace Y} {S : Set (CpSpace Y)} (hS : S ∈ 𝓝 g) :
    ∃ I : Set Y, I.Finite ∧ ∃ t : Y → Set ℝ, (∀ y, t y ∈ 𝓝 (g.val y)) ∧
      ∀ g' : CpSpace Y, (∀ y ∈ I, g'.val y ∈ t y) → g' ∈ S := by
  obtain ⟨u, hu, hsub⟩ := (mem_nhds_induced (fun g : CpSpace Y => g.val) g S).1 hS
  rw [nhds_pi, Filter.mem_pi] at hu
  obtain ⟨I, hI, t, ht, hIt⟩ := hu
  exact ⟨I, hI, t, ht, fun g' hg' => hsub (hIt hg')⟩

/-- The closed sets `G n m ⊆ Xⁿ × Y` attached to a homeomorphism `h : C_p(X) ≃ₜ C_p(Y)`. -/
def graphSet (h : CpSpace X ≃ₜ CpSpace Y) (n m : ℕ) : Set ((Fin n → X) × Y) :=
  {q | ∀ f : CpSpace X, (∀ i, |f.val (q.fst i)| < 1 / ((m : ℝ) + 1)) →
      |(h f).val q.snd - (h (cpZero X)).val q.snd| ≤ 1 / 2}

/-- Each set `G n m` is closed in `Xⁿ × Y`. -/
theorem isClosed_graphSet (h : CpSpace X ≃ₜ CpSpace Y) (n m : ℕ) : IsClosed (graphSet h n m) := by
  have heq : graphSet h n m = ⋂ f : CpSpace X,
      ({q : (Fin n → X) × Y | ∀ i, |f.val (q.fst i)| < 1 / ((m : ℝ) + 1)}ᶜ ∪
        {q | |(h f).val q.snd - (h (cpZero X)).val q.snd| ≤ 1 / 2}) := by
    ext q
    simp only [graphSet, mem_ofPred_eq, mem_iInter, mem_union, mem_compl_iff, imp_iff_not_or]
  rw [heq]
  refine isClosed_iInter fun f => IsClosed.union ?_ ?_
  · refine IsOpen.isClosed_compl ?_
    simp only [ofPred_forall]
    exact isOpen_iInter_of_finite fun i => isOpen_lt
      (continuous_abs.comp (f.property.comp ((continuous_apply i).comp continuous_fst)))
      continuous_const
  · exact isClosed_le (continuous_abs.comp
      (((h f).property.comp continuous_snd).sub ((h (cpZero X)).property.comp continuous_snd)))
      continuous_const

/-- The fibres of `G n m` over `Xⁿ` are finite: openness of `h`. -/
theorem finite_fibre_graphSet [CompactSpace Y] [T2Space Y] (h : CpSpace X ≃ₜ CpSpace Y)
    (n m : ℕ) (v : Fin n → X) : {y | (v, y) ∈ graphSet h n m}.Finite := by
  set U : Set (CpSpace X) := {f | ∀ i, |f.val (v i)| < 1 / ((m : ℝ) + 1)} with hUdef
  have hU : IsOpen U := by
    simp only [hUdef, ofPred_forall]
    exact isOpen_iInter_of_finite fun i =>
      isOpen_lt (continuous_abs.comp (continuous_cpEval (v i))) continuous_const
  have h0U : cpZero X ∈ U := fun i => by
    simp only [cpZero, abs_zero]
    positivity
  have hnhds : h '' U ∈ 𝓝 (h (cpZero X)) := (h.isOpenMap U hU).mem_nhds ⟨_, h0U, rfl⟩
  obtain ⟨I, hI, t, ht, hsub⟩ := exists_finite_of_mem_nhds hnhds
  refine hI.subset fun y hy => ?_
  by_contra hyI
  obtain ⟨φ, hφ0, hφ1, -⟩ := exists_continuous_zero_one_of_isClosed hI.isClosed
    isClosed_singleton (disjoint_singleton_right.2 hyI)
  set g : CpSpace Y := ⟨fun z => (h (cpZero X)).val z + φ z,
    (h (cpZero X)).property.add φ.continuous⟩
  have hg : g ∈ h '' U := hsub g fun z hz => by
    simpa [g, hφ0 hz] using mem_of_mem_nhds (ht z)
  obtain ⟨f, hfU, hfg⟩ := hg
  have hle := hy f hfU
  rw [hfg] at hle
  simp [g, hφ1 (mem_singleton y)] at hle
  norm_num at hle

/-- The projections of the sets `G n m` cover `Y`: continuity of `h`. -/
theorem exists_mem_graphSet (h : CpSpace X ≃ₜ CpSpace Y) (y : Y) :
    ∃ n m : ℕ, ∃ v : Fin n → X, (v, y) ∈ graphSet h n m := by
  set Φ : CpSpace X → ℝ := fun f => (h f).val y with hΦ
  have hΦc : Continuous Φ := (continuous_cpEval y).comp h.continuous
  have hS : Φ ⁻¹' Metric.ball (Φ (cpZero X)) (1 / 2) ∈ 𝓝 (cpZero X) :=
    hΦc.continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds _ (by norm_num))
  obtain ⟨I, hI, t, ht, hsub⟩ := exists_finite_of_mem_nhds hS
  have hT : (⋂ x ∈ I, t x) ∈ 𝓝 (0 : ℝ) := (biInter_mem hI).2 fun x _ => ht x
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hT
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
  refine ⟨hI.toFinset.card, m, fun i => (hI.toFinset.equivFin.symm i : X), ?_⟩
  intro f hf
  have hfS : f ∈ Φ ⁻¹' Metric.ball (Φ (cpZero X)) (1 / 2) := hsub f fun x hx => by
    have hx' : x ∈ hI.toFinset := hI.mem_toFinset.2 hx
    have hfx := hf (hI.toFinset.equivFin ⟨x, hx'⟩)
    simp only [Equiv.symm_apply_apply] at hfx
    have hmem : f.val x ∈ Metric.ball (0 : ℝ) ε := by
      rw [Metric.mem_ball, Real.dist_eq, sub_zero]
      exact hfx.trans hm
    exact mem_iInter₂.1 (hball hmem) x hx
  rw [mem_preimage, Metric.mem_ball, Real.dist_eq] at hfS
  exact hfS.le

/-- A `κ`-closed subset of `Y` meets the projection of each `G n m` in a closed set. -/
theorem isClosed_inter_image_graphSet {κ : Cardinal.{u}} [CompactSpace X] [T2Space X]
    [CompactSpace Y] [T2Space Y] (hX : KClosedClosed κ X) (h : CpSpace X ≃ₜ CpSpace Y)
    (n m : ℕ) {A : Set Y} (hA : IsKClosed κ A) :
    IsClosed (A ∩ Prod.snd '' graphSet h n m) := by
  set G := graphSet h n m
  have : CompactSpace G := isCompact_iff_compactSpace.1 (isClosed_graphSet h n m).isCompact
  have hp : Continuous fun g : G => g.val.fst := continuous_fst.comp continuous_subtypeVal
  have hq : Continuous fun g : G => g.val.snd := continuous_snd.comp continuous_subtypeVal
  have hG : KClosedClosed κ G := by
    refine kClosedClosed_of_isClosedMap hp hp.isClosedMap (kClosedClosed_pi_fin hX n)
      fun B _ w => ?_
    have hfin : {g : G | g.val.fst = w}.Finite := by
      refine Set.Finite.of_finite_image (f := fun g : G => g.val.snd)
        ((finite_fibre_graphSet h n m w).subset ?_) ?_
      · rintro _ ⟨g, hg, rfl⟩
        simp only [mem_ofPred_eq] at hg ⊢
        rw [← hg]
        exact g.property
      · intro g₁ hg₁ g₂ hg₂ heq
        exact Subtype.ext (Prod.ext (hg₁.trans hg₂.symm) heq)
    exact (hfin.subset inter_subset_right).isClosed
  have hcl : IsClosed ((fun g : G => g.val.snd) '' ((fun g : G => g.val.snd) ⁻¹' A)) :=
    ((hG _ (hA.preimage hq)).isCompact.image hq).isClosed
  convert hcl using 1
  ext y
  constructor
  · rintro ⟨hyA, ⟨q, hq, rfl⟩⟩
    exact ⟨⟨q, hq⟩, hyA, rfl⟩
  · rintro ⟨g, hgA, rfl⟩
    exact ⟨hgA, g.val, g.property, rfl⟩

/-- In a compact regular space covered by countably many sets each meeting every `κ`-closed set in
a closed set, every `κ`-closed set is closed (`κ` infinite). -/
theorem kClosedClosed_of_cover {κ : Cardinal.{u}} [CompactSpace Y] [RegularSpace Y]
    (hκ : ℵ₀ ≤ κ) (P : ℕ → Set Y) (hP : ∀ y, ∃ k, y ∈ P k)
    (hAP : ∀ A : Set Y, IsKClosed κ A → ∀ k, IsClosed (A ∩ P k)) : KClosedClosed κ Y := by
  intro A hA
  refine closure_subset_iff_isClosed.1 fun y hy => ?_
  by_contra hyA
  have hV : ∀ k, ∃ V ∈ 𝓝 y, IsClosed V ∧ V ⊆ (A ∩ P k)ᶜ := fun k =>
    exists_mem_nhds_isClosed_subset ((hAP A hA k).isOpen_compl.mem_nhds fun h => hyA h.1)
  choose V hVy hVc hVsub using hV
  have ha : ∀ N, ∃ a ∈ A, ∀ k < N, a ∈ V k := fun N => by
    have hW : (⋂ k ∈ Finset.range N, V k) ∈ 𝓝 y :=
      (biInter_finset_mem (Finset.range N)).2 fun k _ => hVy k
    obtain ⟨a, ha1, ha2⟩ := mem_closure_iff_nhds.1 hy _ hW
    exact ⟨a, ha2, fun k hk => mem_iInter₂.1 ha1 k (Finset.mem_range.2 hk)⟩
  choose a haA haV using ha
  obtain ⟨z, -, hz⟩ := isCompact_univ.exists_mapClusterPt (f := atTop) (u := a)
    (by simp)
  have hzA : z ∈ A := by
    have hcount : #(range a) ≤ κ := (mk_le_aleph0_iff.2 (countable_range a).to_subtype).trans hκ
    refine hA _ (range_subset_iff.2 haA) hcount
      (isClosed_closure.mem_of_mapClusterPt hz (Eventually.of_forall fun N =>
        subset_closure (mem_range_self N)))
  obtain ⟨k, hk⟩ := hP z
  have hzV : z ∈ V k := (hVc k).mem_of_mapClusterPt hz
    (eventually_atTop.2 ⟨k + 1, fun N hN => haV N k (by omega)⟩)
  exact hVsub k hzV ⟨hzA, hk⟩

/-- **Okunev's inequality, compact case.** If `X` and `Y` are compact Hausdorff spaces with
homeomorphic `C_p`-spaces, `κ` is infinite and `t(X) ≤ κ`, then `t(Y) ≤ κ`. -/
theorem topTightness_le_of_homeomorph {κ : Cardinal.{u}} [CompactSpace X] [T2Space X]
    [CompactSpace Y] [T2Space Y] (h : CpSpace X ≃ₜ CpSpace Y) (hκ : ℵ₀ ≤ κ)
    (hX : topTightness X ≤ κ) : topTightness Y ≤ κ := by
  refine topTightness_le_of_kClosedClosed hκ (kClosedClosed_of_cover hκ
    (fun k => Prod.snd '' graphSet h (Nat.unpair k).1 (Nat.unpair k).2) (fun y => ?_)
    fun A hA k => isClosed_inter_image_graphSet (kClosedClosed_of_topTightness_le hX) h _ _ hA)
  obtain ⟨n, m, v, hv⟩ := exists_mem_graphSet h y
  refine ⟨Nat.pair n m, ?_⟩
  rw [Nat.unpair_pair]
  exact ⟨(v, y), hv, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0434
