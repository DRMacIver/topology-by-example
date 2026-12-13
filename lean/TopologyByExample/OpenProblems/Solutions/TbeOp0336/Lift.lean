/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0336.Circle
public import TopologyByExample.OpenProblems.Solutions.TbeOp0250.Tree

/-!
# The first projection has no real lift

Following Lemma 1 of Heath's 1996 paper, the first projection cannot lift
because a lift descends to some finite coordinate. For the tree-cover
definition, integer labels on the nerve let local inverse branches agree.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open HoustonAndNadlerContinua TbeOp0502

private theorem tree_lift {Y : Type} [TopologicalSpace Y] (ht : IsTreeLikeContinuum Y)
    (F : C(Y, Circ)) : ∃ g : C(Y, ℝ), ∀ x, p (g x) = F x := by
  classical
  let := ht.1.1.2.1
  let W (r : ℝ) := F ⁻¹' (p '' Ioo r (r + 1))
  have ho (r : ℝ) : IsOpen (W r) :=
    F.continuous.isOpen_preimage _ (QuotientAddGroup.isOpenMap_coe _ isOpen_Ioo)
  have hc : univ ⊆ ⋃ r, W r := by
    intro x _
    obtain ⟨a, _, ha⟩ := AddCircle.eq_coe_Ico (F x)
    exact mem_iUnion.mpr ⟨a - 1/2, a, ⟨by linarith, by linarith⟩, ha⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover W ho hc
  let z (j : Fin s.card) : ℝ := (s.equivFin.symm j).val
  have hs' : ⋃ j, W (z j) = univ := by
    refine eq_univ_of_forall fun y => ?_
    obtain ⟨r, hr, hyr⟩ := mem_iUnion₂.mp (hs (mem_univ y))
    refine mem_iUnion.mpr ⟨s.equivFin ⟨r, hr⟩, ?_⟩
    simpa only [z, Equiv.symm_apply_apply] using hyr
  obtain ⟨m, U, hm, hu, hcov, _, hp, he⟩ := ht.2 _ _ (fun j => ho (z j)) hs'
  choose a ha using fun i => (hu i).2.2
  let b (i : Fin m) := z (a i)
  let L (i : Fin m) (x : Y) := (AddCircle.equivIco 2 (b i) (F x)).val
  have proj (i) (x) : p (L i x) = F x := AddCircle.coe_equivIco
  have branch (i) (x) (hx : x ∈ U i) : L i x ∈ Ioo (b i) (b i + 1) := by
    obtain ⟨t, ht', et⟩ := ha i hx
    change t ∈ Ioo (b i) (b i + 1) at ht'
    change (t : Circ) = F x at et
    have hlt : t ∈ Ico (b i) (b i + 2) := ⟨ht'.1.le, by linarith [ht'.2]⟩
    simpa only [L, ← et, AddCircle.equivIco_coe_eq hlt] using ht'
  let G (i : Fin m) (k : ℤ) (x : Y) := L i x + k * 2
  have proj' (i k x) : p (G i k x) = F x := by
    have hz : p (k * 2) = 0 :=
      (AddCircle.coe_eq_zero_iff _).mpr ⟨k, zsmul_eq_mul ..⟩
    exact (AddCircle.coe_add ..).trans (by rw [show ((L i x : ℝ) : Circ) = _ from proj i x,
      show ((k * 2 : ℝ) : Circ) = _ from hz, add_zero])
  let R (i j : Fin m) (k l : ℤ) := ∀ x ∈ U i ∩ U j, G i k x = G j l x
  have step' (i j) (hh : (U i ∩ U j).Nonempty) (k : ℤ) : ∃ l, R i j k l := by
    obtain ⟨x, hxi, hxj⟩ := hh
    have hz : p (G i k x - L j x) = 0 := (AddCircle.coe_sub ..).trans
      (sub_eq_zero.mpr ((proj' ..).trans (proj ..).symm))
    obtain ⟨l, hl⟩ := (AddCircle.coe_eq_zero_iff _).mp hz
    rw [zsmul_eq_mul] at hl
    refine ⟨l, ?_⟩
    rintro y ⟨hyi, hyj⟩
    apply two_gap ((proj' ..).trans (proj' ..).symm)
    unfold G at *
    obtain ⟨h1, h2⟩ := branch _ _ hxi
    obtain ⟨h3, h4⟩ := branch _ _ hxj
    obtain ⟨h5, h6⟩ := branch _ _ hyi
    obtain ⟨h7, h8⟩ := branch _ _ hyj
    rw [abs_lt]
    constructor <;> linarith
  obtain ⟨w, hw⟩ := TbeOp0250.Nerve.label R
    (fun _ _ _ _ h x hx => (h x ⟨hx.2, hx.1⟩).symm) step' hm hp he
  choose j hj using fun x => mem_iUnion.mp (show x ∈ ⋃ i, U i from hcov ▸ mem_univ _)
  let g (x : Y) := G (j x) (w (j x)) x
  refine ⟨⟨g, continuous_iff_continuousAt.mpr ?_⟩, fun x => proj' ..⟩
  intro x
  let i := j x
  have hne : F x ≠ p (b i) := by
    intro ex
    obtain ⟨h1, h2⟩ := branch i x (hj x)
    exact h1.ne' (two_gap ((proj i x).trans ex) (by rw [abs_lt]; constructor <;> linarith))
  have hg : ContinuousAt (G i (w i)) x :=
    ((continuous_subtypeVal.continuousAt.comp
      ((AddCircle.continuousAt_equivIco 2 (b i) hne).comp
        F.continuous.continuousAt))).add continuousAt_const
  apply hg.congr_of_eventuallyEq
  filter_upwards [(hu i).1.mem_nhds (hj x)] with y hy
  by_cases h : j y = i
  · simp only [g, h]
  exact hw _ _ h ⟨y, hj y, hy⟩ y ⟨hj y, hy⟩

variable (v : Scalar)

private theorem growth (n : ℕ) : v.u^[n] 0 + 2 ≤ v.u^[n] 2 := by
  suffices ∃ k : ℕ, 0 < k ∧ v.u^[n] 2 = 2 * (k : ℝ) + v.u^[n] 0 by
    obtain ⟨k, hk, he⟩ := this
    have h : 1 ≤ (k : ℝ) := by exact_mod_cast hk
    linarith
  induction n with
  | zero => exact ⟨1, by decide, by simp⟩
  | succ n ih =>
    obtain ⟨k, hk, he⟩ := ih
    refine ⟨2 * k, by omega, ?_⟩
    have hp := v.period (k : ℤ) (v.u^[n] 0)
    push_cast at hp ⊢
    rw [iterate_succ_apply', iterate_succ_apply', he, hp]
    ring

private theorem essential (n : ℕ) (g : C(Circ, ℝ))
    (he : ∀ y, p (g y) = (bond v : Circ → Circ)^[n] y) : False := by
  let d (t : ℝ) := g (p t) - v.u^[n] t
  have hd : Continuous d := (g.continuous.comp cp).sub (v.cont.iterate n)
  have hp (t) : p (d t) = 0 :=
    (AddCircle.coe_sub ..).trans (sub_eq_zero.mpr ((he _).trans (iter_coe v t n)))
  have ht : d 2 ≤ d 0 - 1 := by
    have e : p 2 = p 0 := by simp [p]
    unfold d
    rw [e]
    linarith [growth v n]
  obtain ⟨t, _, et⟩ := isPreconnected_univ.intermediate_value (mem_univ 2) (mem_univ 0)
    hd.continuousOn (show d 0 - 1 ∈ Icc (d 2) (d 0) from ⟨ht, by linarith⟩)
  have := two_gap ((hp t).trans (hp 0).symm) (by rw [abs_lt]; constructor <;> linarith)
  linarith

/-- The first projection is essential, excluding a cover refinement with tree nerve. -/
theorem not_tree : ¬ IsTreeLikeContinuum (Sol v) := by
  intro ht
  obtain ⟨g, hg⟩ := tree_lift ht (coord v 0)
  let W (r : ℝ) := g ⁻¹' Ioo (r - 1) (r + 1)
  have ho (r) : IsOpen (W r) := isOpen_Ioo.preimage g.continuous
  have hc : ⋃ r, W r = univ := eq_univ_of_forall fun x =>
    mem_iUnion.mpr ⟨g x, by change g x ∈ Ioo _ _; exact ⟨by linarith, by linarith⟩⟩
  obtain ⟨n, V, _, hcov, hs⟩ := projection_cover v W ho hc
  have factor : FactorsThrough g (coord v n) := by
    intro x y hxy
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show coord v n x ∈ ⋃ i, V i from hcov ▸ mem_univ _)
    have hx : g x ∈ Ioo (i - 1) (i + 1) := hs i hi
    have hy : g y ∈ Ioo (i - 1) (i + 1) :=
      hs i (show coord v n y ∈ V i from hxy ▸ hi)
    apply two_gap
    · rw [hg, hg, ← iter_coord v 0 n, ← iter_coord v 0 n y, zero_add, hxy]
    · rw [abs_lt]
      constructor <;> linarith [hx.1, hx.2, hy.1, hy.2]
  have hq := (coord v n).continuous.isClosedMap.isQuotientMap
    (coord v n).continuous (onto v n)
  apply essential v n (hq.lift g factor)
  intro y
  obtain ⟨x, rfl⟩ := onto v n y
  have e : hq.lift g factor (coord v n x) = g x :=
    DFunLike.congr_fun (hq.lift_comp g factor) x
  rw [e, hg]
  simpa using (iter_coord v 0 n x).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0336
