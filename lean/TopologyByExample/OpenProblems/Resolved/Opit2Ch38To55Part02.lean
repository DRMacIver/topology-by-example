/-
Copyright (c) 2026 David R. MacIver, contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Evgenii Pavlov, Lucas Wiman
-/
module

public import Mathlib.Analysis.InnerProductSpace.Projection.Reflection
public import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.Normed.Group.Constructions
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Data.Finsupp.Encodable
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Nat.Prime.Infinite
public import Mathlib.NumberTheory.Transcendental.Liouville.Measure
public import Mathlib.NumberTheory.Transcendental.Liouville.Residual
import Mathlib.Tactic.Linarith
public import Mathlib.Topology.Algebra.Group.Pointwise
public import Mathlib.Topology.Algebra.OpenSubgroup
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Separation.Connected
public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Analysis.Normed.Module.Normalize
public import Mathlib.Analysis.Quaternion
public import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
public import TopologyByExample.Theorems.Consolidated.Bohr
public import TopologyByExample.Theorems.Consolidated.FreeBoolean
public import TopologyByExample.Theorems.Consolidated.GeneralLayer012
public import TopologyByExample.Theorems.Consolidated.GeneralLayer028
public import TopologyByExample.Theorems.Consolidated.GeneralLayer031
public import TopologyByExample.Theorems.Consolidated.GeneralLayer033
public import TopologyByExample.Theorems.Consolidated.GeneralLayer036
public import TopologyByExample.Theorems.Consolidated.GeneralLayer037
public import TopologyByExample.Theorems.Consolidated.Glasner
public import TopologyByExample.Theorems.Consolidated.ReflexiveRepresentability
public import TopologyByExample.Theorems.Consolidated.TbeOp1003
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Theorems.Consolidated.GeneralLayer017
import TopologyByExample.Theorems.Consolidated.GeneralLayer020
import TopologyByExample.Theorems.Consolidated.GeneralLayer021
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55Part02`

Consolidated from 22 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp4642.lean
section _Consolidated_001

/-!
# Solution to `TBE-OP-4642` (Clementino–Hofmann exponentiable approach space criterion)

We prove `ClementinoHofmannExponentiableApproachSpaceCriterion` (`TBE-OP-4642`,
*Open Problems in Topology II*, Ch. 39, p. 375), following the necessity proof of
Dirk Hofmann and Gavin J. Seal, *Exponentiable approach spaces*, Houston J. Math. 41 (2015),
no. 3, 1051–1062 (arXiv:1304.6862, Theorem 6.1).

Given an exponentiable approach space `(X, a)`, we test exponentiability against the Sierpiński
approach space `([0, ∞], b)` where `b w v = v - ξ w` and `ξ w = ⨆ A ∈ w, ⨅ x : A, x.val`.
Using single-convergent-ultrafilter approach spaces on `Option E`, we verify that the exponential
convergence `c` on `E = {f : X → ENNReal // IsApproachContraction a b f}` is bounded above by the
pseudo-approach exponential formula, and then carry out Hofmann–Seal's calculation with
`ϕ_{u,v}(x) = ⨅ w, (max u (a w x) + max v (approachLift a Φ w))`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Solutions

namespace TbeOp4642

/-! ### Ultrafilter limit `ξ` on `ENNReal` and the Sierpiński approach space -/

/-- The ultrafilter limit `ξ : Ultrafilter ENNReal → ENNReal` (`sup_{A ∈ w} inf_{x ∈ A} x`). -/
private noncomputable def xi (w : Ultrafilter ENNReal) : ENNReal :=
  ⨆ (A : Set ENNReal) (_ : A ∈ w), ⨅ (x : A), x.val

private theorem xi_pure (v : ENNReal) : xi (pure v) = v := by
  apply le_antisymm
  · refine iSup₂_le fun A hA ↦ ?_
    exact iInf_le (fun x : A ↦ x.val) ⟨v, hA⟩
  · refine le_iSup₂_of_le ({v} : Set ENNReal) (by simp) ?_
    refine le_iInf fun x ↦ ?_
    rw [mem_singleton_iff.1 x.property]

private theorem le_xi_of_mem {w : Ultrafilter ENNReal} {r : ENNReal}
    (h : {x : ENNReal | r ≤ x} ∈ w) : r ≤ xi w :=
  le_iSup₂_of_le _ h (le_iInf fun x ↦ x.property)

private theorem xi_le_of_mem {w : Ultrafilter ENNReal} {r : ENNReal}
    (h : {x : ENNReal | x ≤ r} ∈ w) : xi w ≤ r := by
  refine iSup₂_le fun A hA ↦ ?_
  have hinter : (A ∩ {x : ENNReal | x ≤ r}).Nonempty :=
    Ultrafilter.nonempty_of_mem (w.inter_sets hA h)
  obtain ⟨y, hyA, hyr⟩ := hinter
  exact (iInf_le (fun x : A ↦ x.val) ⟨y, hyA⟩).trans hyr

private theorem mem_Ioi_of_lt_xi {w : Ultrafilter ENNReal} {r : ENNReal} (h : r < xi w) :
    {x : ENNReal | r < x} ∈ w := by
  by_contra hnot
  have hcompl : {x : ENNReal | x ≤ r} ∈ w := by
    have : {x : ENNReal | x ≤ r} = {x : ENNReal | r < x}ᶜ := by ext x; simp only [mem_ofPred_eq,
        mem_compl_iff, not_lt]
    rw [this]
    exact Ultrafilter.compl_mem_iff_notMem.2 hnot
  exact not_le_of_gt h (xi_le_of_mem hcompl)

private theorem mem_Iio_of_xi_lt {w : Ultrafilter ENNReal} {r : ENNReal} (h : xi w < r) :
    {x : ENNReal | x < r} ∈ w := by
  by_contra hnot
  have hcompl : {x : ENNReal | r ≤ x} ∈ w := by
    have : {x : ENNReal | r ≤ x} = {x : ENNReal | x < r}ᶜ := by ext x; simp only [mem_ofPred_eq,
        mem_compl_iff, not_lt]
    rw [this]
    exact Ultrafilter.compl_mem_iff_notMem.2 hnot
  exact not_le_of_gt h (le_xi_of_mem hcompl)

private theorem xi_map_le_of_eventually_le {α : Type} {w : Ultrafilter α} {f : α → ENNReal}
    {r : ENNReal} (h : {a : α | f a ≤ r} ∈ w) : xi (w.map f) ≤ r :=
  xi_le_of_mem (Ultrafilter.mem_map.2 h)

private theorem le_xi_map_of_eventually_le {α : Type} {w : Ultrafilter α} {f : α → ENNReal}
    {r : ENNReal} (h : {a : α | r ≤ f a} ∈ w) : r ≤ xi (w.map f) :=
  le_xi_of_mem (Ultrafilter.mem_map.2 h)

private theorem ennreal_le_of_forall_lt {a b : ENNReal} (h : ∀ r < a, r ≤ b) : a ≤ b := by
  by_contra hnot
  obtain ⟨r, hr1, hr2⟩ := exists_between (lt_of_not_ge hnot)
  exact not_le_of_gt hr1 (h r hr2)

private theorem xi_map_add_le {α : Type} (w : Ultrafilter α) (f g : α → ENNReal) :
    xi (w.map f) + xi (w.map g) ≤ xi (w.map fun a ↦ f a + g a) := by
  refine ennreal_le_of_forall_lt fun r hr ↦ ?_
  by_cases hf0 : xi (w.map f) = 0
  · rw [hf0, zero_add] at hr
    have hmem : {a | r < g a} ∈ w := Ultrafilter.mem_map.1 (mem_Ioi_of_lt_xi hr)
    exact le_xi_map_of_eventually_le (w := w) (f := fun a ↦ f a + g a) (r := r)
      (w.sets_of_superset hmem fun a ha ↦ show r ≤ f a + g a from le_trans ha.le le_add_self)
  by_cases hg0 : xi (w.map g) = 0
  · rw [hg0, add_zero] at hr
    have hmem : {a | r < f a} ∈ w := Ultrafilter.mem_map.1 (mem_Ioi_of_lt_xi hr)
    exact le_xi_map_of_eventually_le (w := w) (f := fun a ↦ f a + g a) (r := r)
      (w.sets_of_superset hmem fun a ha ↦ show r ≤ f a + g a from le_trans ha.le le_self_add)
  obtain ⟨r₁, hr₁, r₂, hr₂, hrlt⟩ :
      ∃ r₁ < xi (w.map f), ∃ r₂ < xi (w.map g), r ≤ r₁ + r₂ := by
    have hpos1 : 0 < xi (w.map f) := pos_iff_ne_zero.2 hf0
    have hpos2 : 0 < xi (w.map g) := pos_iff_ne_zero.2 hg0
    by_cases htop1 : xi (w.map f) = ⊤
    · exact ⟨r, by rw [htop1]; exact lt_of_lt_of_le hr le_top, 0, hpos2, by simp⟩
    by_cases htop2 : xi (w.map g) = ⊤
    · exact ⟨0, hpos1, r, by rw [htop2]; exact lt_of_lt_of_le hr le_top, by simp⟩
    let δ : ENNReal := (xi (w.map f) + xi (w.map g) - r) / 2
    have hδpos : 0 < δ := ENNReal.div_pos (tsub_pos_of_lt hr).ne' (by norm_num)
    let d1 : ENNReal := min δ (xi (w.map f) / 2)
    let d2 : ENNReal := min δ (xi (w.map g) / 2)
    have hd1pos : 0 < d1 := lt_min hδpos (ENNReal.div_pos hpos1.ne' (by norm_num))
    have hd2pos : 0 < d2 := lt_min hδpos (ENNReal.div_pos hpos2.ne' (by norm_num))
    have hd1lt : d1 < xi (w.map f) :=
      (min_le_right _ _).trans_lt (ENNReal.half_lt_self hpos1.ne' htop1)
    have hd2lt : d2 < xi (w.map g) :=
      (min_le_right _ _).trans_lt (ENNReal.half_lt_self hpos2.ne' htop2)
    refine ⟨xi (w.map f) - d1, ENNReal.sub_lt_self htop1 hpos1.ne' hd1pos.ne',
      xi (w.map g) - d2, ENNReal.sub_lt_self htop2 hpos2.ne' hd2pos.ne', ?_⟩
    have hle1 : d1 ≤ δ := min_le_left _ _
    have hle2 : d2 ≤ δ := min_le_left _ _
    have hsum_d : d1 + d2 ≤ xi (w.map f) + xi (w.map g) - r := by
      calc d1 + d2 ≤ δ + δ := add_le_add hle1 hle2
        _ = xi (w.map f) + xi (w.map g) - r := ENNReal.add_halves _
    have hcancel : (xi (w.map f) - d1) + (xi (w.map g) - d2) + (d1 + d2) =
        xi (w.map f) + xi (w.map g) := by
      calc (xi (w.map f) - d1) + (xi (w.map g) - d2) + (d1 + d2)
          = (xi (w.map f) - d1 + d1) + (xi (w.map g) - d2 + d2) := by ring
        _ = xi (w.map f) + xi (w.map g) := by
            rw [tsub_add_cancel_of_le hd1lt.le, tsub_add_cancel_of_le hd2lt.le]
    have hle_sum : r + (d1 + d2) ≤ xi (w.map f) + xi (w.map g) := by
      calc r + (d1 + d2) ≤ r + (xi (w.map f) + xi (w.map g) - r) := by gcongr
        _ = xi (w.map f) + xi (w.map g) := add_tsub_cancel_of_le hr.le
    rw [← hcancel] at hle_sum
    have hd_ne_top : d1 + d2 ≠ ⊤ :=
      ENNReal.add_ne_top.2 ⟨ne_top_of_lt hd1lt, ne_top_of_lt hd2lt⟩
    exact (ENNReal.add_le_add_iff_right hd_ne_top).1 hle_sum
  have h1 : {a | r₁ < f a} ∈ w := Ultrafilter.mem_map.1 (mem_Ioi_of_lt_xi hr₁)
  have h2 : {a | r₂ < g a} ∈ w := Ultrafilter.mem_map.1 (mem_Ioi_of_lt_xi hr₂)
  have h12 : {a | r ≤ f a + g a} ∈ w :=
    w.sets_of_superset (w.inter_sets h1 h2) fun a ⟨ha1, ha2⟩ ↦
      hrlt.trans (add_le_add ha1.le ha2.le)
  exact le_xi_map_of_eventually_le h12

/-- The Sierpiński approach convergence on `ENNReal`: `b w v = v - ξ w`. -/
private noncomputable def sierpConv (w : Ultrafilter ENNReal) (v : ENNReal) : ENNReal :=
  v - xi w

private theorem isApproachConvergence_sierpConv : IsApproachConvergence sierpConv := by
  refine ⟨fun x ↦ by simp only [sierpConv, xi_pure, tsub_self], fun Ψ u m x hjoin ↦ ?_⟩
  have hlift : xi u - xi m ≤ approachLift sierpConv Ψ u := by
    rw [tsub_le_iff_right]
    refine ennreal_le_of_forall_lt fun r hr ↦ ?_
    by_contra hnot
    have hgt : approachLift sierpConv Ψ u + xi m < r := lt_of_not_ge hnot
    have hmem_u : {y : ENNReal | r < y} ∈ u := mem_Ioi_of_lt_xi hr
    have hne_top : approachLift sierpConv Ψ u + xi m ≠ ⊤ := ne_top_of_lt hgt
    have hxm_ne_top : xi m ≠ ⊤ := (ENNReal.add_ne_top.1 hne_top).2
    let δ : ENNReal := (r - (approachLift sierpConv Ψ u + xi m)) / 2
    have hδpos : 0 < δ := ENNReal.div_pos (tsub_pos_of_lt hgt).ne' (by norm_num)
    let s : ENNReal := xi m + δ
    have hsgt : xi m < s := ENNReal.lt_add_right hxm_ne_top hδpos.ne'
    have hms : {y : ENNReal | y < s} ∈ m := mem_Iio_of_xi_lt hsgt
    have hA : {v : Ultrafilter ENNReal | {y : ENNReal | y < s} ∈ v} ∈ Ψ := (hjoin _).1 hms
    have hrsub : r - s ≤ approachLift sierpConv Ψ u := by
      refine le_iSup₂_of_le _ hA (le_iSup₂_of_le _ hmem_u (le_iInf₂ fun v y ↦ ?_))
      have hxv : xi v.val ≤ s := xi_le_of_mem
        (v.val.sets_of_superset v.property fun _ h ↦ show _ ≤ s from h.le)
      exact tsub_le_tsub y.property.le hxv
    have hrle : r ≤ approachLift sierpConv Ψ u + s := tsub_le_iff_right.1 hrsub
    have hlt_r : approachLift sierpConv Ψ u + s < r := by
      have hδlt : δ < r - (approachLift sierpConv Ψ u + xi m) :=
        ENNReal.half_lt_self (tsub_pos_of_lt hgt).ne'
          (ne_top_of_lt (lt_of_le_of_lt tsub_le_self hr))
      have heq : approachLift sierpConv Ψ u + s = (approachLift sierpConv Ψ u + xi m) + δ := by
        dsimp only [s]; ring
      rw [heq]
      calc (approachLift sierpConv Ψ u + xi m) + δ
          < (approachLift sierpConv Ψ u + xi m) + (r - (approachLift sierpConv Ψ u + xi m)) :=
            ENNReal.add_lt_add_left hne_top hδlt
        _ = r := add_tsub_cancel_of_le hgt.le
    exact not_lt_of_ge hrle hlt_r
  calc sierpConv m x = x - xi m := rfl
    _ ≤ (x - xi u) + (xi u - xi m) := tsub_le_tsub_add_tsub
    _ ≤ (x - xi u) + approachLift sierpConv Ψ u := by gcongr
    _ = approachLift sierpConv Ψ u + sierpConv u x := add_comm _ _

/-! ### Single-convergent-ultrafilter approach space on `Option α` -/

/-- The approach convergence on `Option α` where the only nontrivial convergence is
`p.map some → none` with value `r`. -/
private noncomputable def singleConv {α : Type} (p : Ultrafilter α) (r : ENNReal) :
    Ultrafilter (Option α) → Option α → ENNReal :=
  fun w z ↦
    open Classical in
    if w = pure z then 0
    else if z = none ∧ w = p.map some then r
    else ⊤

private theorem isApproachConvergence_singleConv {α : Type} (p : Ultrafilter α) (r : ENNReal) :
    IsApproachConvergence (singleConv p r) := by
  classical
  refine ⟨fun z ↦ by simp only [singleConv, ↓reduceIte], fun Ψ u m z hjoin ↦ ?_⟩
  by_cases hm : m = pure z
  · simp only [singleConv, hm, ↓reduceIte, zero_le]
  by_cases hu : u = pure z
  · subst hu
    by_cases hzn : z = none ∧ m = p.map some
    · rcases hzn with ⟨rfl, hmp⟩
      have hne_pure : p.map (some : α → Option α) ≠ pure none := by
        intro h
        have h1 : range (some : α → Option α) ∈ p.map some :=
          Ultrafilter.mem_map.2 (p.sets_of_superset p.univ_sets fun a _ ↦ ⟨a, rfl⟩)
        rw [h] at h1
        simp only [Ultrafilter.mem_pure, mem_range, reduceCtorEq, exists_false] at h1
      simp only [singleConv, hmp, hne_pure, ↓reduceIte, and_self, add_zero]
      -- Show `r ≤ approachLift (singleConv p r) Ψ (pure none)`.
      by_cases hmem : ({pure none, p.map some} : Set (Ultrafilter (Option α))) ∈ Ψ
      · have hunion : ({pure none} ∪ {p.map some} : Set (Ultrafilter (Option α))) ∈ Ψ := by
          have heq : ({pure none, p.map some} : Set (Ultrafilter (Option α))) =
              {pure none} ∪ {p.map some} := by ext x; simp only [mem_insert_iff, mem_singleton_iff,
                  union_singleton, or_comm]
          rwa [← heq]
        rcases Ultrafilter.union_mem_iff.1 hunion with h1 | h2
        · -- `{pure none} ∈ Ψ` implies `m = pure none`, contradiction.
          have hmp' : m = pure none := by
            ext s
            rw [hjoin s]
            constructor
            · intro hs
              have : ({pure none} ∩ {v | s ∈ v}).Nonempty :=
                Ultrafilter.nonempty_of_mem (Ψ.inter_sets h1 hs)
              obtain ⟨v, hv1, hv2⟩ := this
              rw [mem_singleton_iff.1 hv1] at hv2
              exact hv2
            · intro hs
              exact Ψ.sets_of_superset h1 fun v hv ↦ by rw [mem_singleton_iff.1 hv]; exact hs
          exact (hne_pure (hmp.symm.trans hmp')).elim
        · -- `{p.map some} ∈ Ψ`:
          refine le_iSup₂_of_le ({p.map some} : Set _) h2 (le_iSup₂_of_le ({none} : Set _)
            (by simp only [Ultrafilter.mem_pure, mem_singleton_iff]) (le_iInf₂ fun v y ↦ ?_))
          rw [mem_singleton_iff.1 v.property, mem_singleton_iff.1 y.property]
          simp only [singleConv, hne_pure, ↓reduceIte, and_self, Std.le_refl]
      · have hcompl : ({pure none, p.map some} : Set (Ultrafilter (Option α)))ᶜ ∈ Ψ :=
          Ultrafilter.compl_mem_iff_notMem.2 hmem
        refine le_iSup₂_of_le _ hcompl (le_iSup₂_of_le ({none} : Set _) (by simp)
          (le_iInf₂ fun v y ↦ ?_))
        rw [mem_singleton_iff.1 y.property]
        have hv1 : v.val ≠ pure none := fun h ↦ v.property (by simp [h])
        have hv2 : v.val ≠ p.map some := fun h ↦ v.property (by simp [h])
        simp only [singleConv, hv1, ↓reduceIte, hv2, and_false, le_top]
    · -- `m` is neither `pure z` nor `(z = none ∧ m = p.map some)`
      have hne_pure : ∀ h : z = none, m ≠ p.map some := fun hz hm' ↦ hzn ⟨hz, hm'⟩
      -- Show `approachLift (singleConv p r) Ψ (pure z) = ⊤`:
      have hnot_pure : ({pure z} : Set (Ultrafilter (Option α))) ∉ Ψ := by
        intro h1
        apply hm
        ext s
        rw [hjoin s]
        constructor
        · intro hs
          obtain ⟨v, hv1, hv2⟩ := Ultrafilter.nonempty_of_mem (Ψ.inter_sets h1 hs)
          rw [mem_singleton_iff.1 hv1] at hv2; exact hv2
        · intro hs
          exact Ψ.sets_of_superset h1 fun v hv ↦ by rw [mem_singleton_iff.1 hv]; exact hs
      have hnot_p : z = none → ({p.map some} : Set (Ultrafilter (Option α))) ∉ Ψ := by
        intro hz h2
        apply hne_pure hz
        ext s
        rw [hjoin s]
        constructor
        · intro hs
          obtain ⟨v, hv1, hv2⟩ := Ultrafilter.nonempty_of_mem (Ψ.inter_sets h2 hs)
          rw [mem_singleton_iff.1 hv1] at hv2; exact hv2
        · intro hs
          exact Ψ.sets_of_superset h2 fun v hv ↦ by rw [mem_singleton_iff.1 hv]; exact hs
      have hA : {v : Ultrafilter (Option α) | v ≠ pure z ∧ ¬(z = none ∧ v = p.map some)} ∈ Ψ := by
        have h1 : ({pure z} : Set _)ᶜ ∈ Ψ := Ultrafilter.compl_mem_iff_notMem.2 hnot_pure
        by_cases hz : z = none
        · have h2 : ({p.map some} : Set _)ᶜ ∈ Ψ :=
            Ultrafilter.compl_mem_iff_notMem.2 (hnot_p hz)
          exact Ψ.sets_of_superset (Ψ.inter_sets h1 h2) fun v ⟨hv1, hv2⟩ ↦
            ⟨fun h ↦ hv1 h, fun ⟨_, h⟩ ↦ hv2 h⟩
        · exact Ψ.sets_of_superset h1 fun v hv1 ↦ ⟨fun h ↦ hv1 h, fun ⟨h, _⟩ ↦ hz h⟩
      have htop : approachLift (singleConv p r) Ψ (pure z) = ⊤ := by
        refine top_unique (le_iSup₂_of_le _ hA (le_iSup₂_of_le ({z} : Set _) (by simp)
          (le_iInf₂ fun v y ↦ ?_)))
        rw [mem_singleton_iff.1 y.property]
        simp only [singleConv, ne_eq, mem_ofPred_eq, v.property.1, ↓reduceIte, v.property.2,
            Std.le_refl]
      rw [htop]
      simp only [top_add, le_top]
  · -- `u ≠ pure z`
    by_cases huz : z = none ∧ u = p.map some
    · rcases huz with ⟨rfl, hup⟩
      by_cases hmp : m = p.map some
      · simp only [singleConv, hmp, and_self, ↓reduceIte, hup, self_le_add_left]
      · have hne_mu : m ≠ u := fun h ↦ hmp (h.trans hup)
        obtain ⟨B, hBu, hBm⟩ : ∃ B ∈ u, B ∉ m := by
          by_contra h
          push Not at h
          apply hne_mu
          ext s
          refine ⟨fun hs ↦ by_contra fun hsu ↦ ?_, fun hs ↦ h s hs⟩
          exact (Ultrafilter.compl_mem_iff_notMem.1
            (h sᶜ (Ultrafilter.compl_mem_iff_notMem.2 hsu))) hs
        have hBcm : Bᶜ ∈ m := Ultrafilter.compl_mem_iff_notMem.2 hBm
        have hA : {v : Ultrafilter (Option α) | Bᶜ ∈ v} ∈ Ψ := (hjoin Bᶜ).1 hBcm
        have hB' : B ∩ range (some : α → Option α) ∈ u :=
          u.inter_sets hBu (by
            rw [hup]
            exact Ultrafilter.mem_map.2 (p.sets_of_superset p.univ_sets fun a _ ↦ ⟨a, rfl⟩))
        have htop : approachLift (singleConv p r) Ψ u = ⊤ := by
          refine top_unique (le_iSup₂_of_le _ hA (le_iSup₂_of_le _ hB' (le_iInf₂ fun v y ↦ ?_)))
          have hvne : v.val ≠ pure y.val := fun h ↦ by
            have : y.val ∈ Bᶜ := by rw [← Ultrafilter.mem_pure, ← h]; exact v.property
            exact this y.property.1
          have hyne : y.val ≠ none := by
            obtain ⟨a, ha⟩ := y.property.2
            rw [← ha]; simp only [ne_eq, reduceCtorEq, not_false_eq_true]
          simp only [singleConv, mem_ofPred_eq, hvne, ↓reduceIte, hyne, false_and, Std.le_refl]
        rw [htop]
        simp only [top_add, le_top]
    · -- `singleConv p r u z = ⊤`
      simp only [singleConv, hu, ↓reduceIte, huz, add_top, le_top]

/-! ### Helper lemmas for Hofmann–Seal Theorem 6.1 -/

private theorem approachLift_pure_left {X : Type} (a : Ultrafilter X → X → ENNReal)
    (v w : Ultrafilter X) :
    approachLift a (pure v) w = xi (w.map (a v)) := by
  apply le_antisymm
  · refine iSup₂_le fun A hA ↦ iSup₂_le fun B hB ↦ ?_
    refine le_iSup₂_of_le ((a v) '' B) (Ultrafilter.mem_map.2 (w.sets_of_superset hB
      fun y hy ↦ ⟨y, hy, rfl⟩)) ?_
    refine le_iInf fun z ↦ ?_
    obtain ⟨y, hyB, hyz⟩ := z.property
    rw [← hyz]
    exact iInf₂_le (f := fun (v' : A) (y' : B) ↦ a v'.val y'.val) ⟨v, hA⟩ ⟨y, hyB⟩
  · refine iSup₂_le fun S hS ↦ ?_
    have hB : (a v) ⁻¹' S ∈ w := Ultrafilter.mem_map.1 hS
    refine le_iSup₂_of_le ({v} : Set (Ultrafilter X)) (by simp) (le_iSup₂_of_le _ hB
      (le_iInf₂ fun v' y ↦ ?_))
    rw [mem_singleton_iff.1 v'.property]
    exact iInf_le (fun z : S ↦ z.val) ⟨a v y.val, y.property⟩

/-- For any approach space `(X, a)` and `v : Ultrafilter X`, `x ↦ a v x` is a contraction into
`(ENNReal, sierpConv)`. -/
private theorem isApproachContraction_a {X : Type} {a : Ultrafilter X → X → ENNReal}
    (ha : IsApproachConvergence a) (v : Ultrafilter X) :
    IsApproachContraction a sierpConv (a v) := by
  intro w x
  rw [sierpConv, tsub_le_iff_left]
  have hjoin : IsApproachUltrafilterJoin (pure v) v := fun s ↦ by simp only [Ultrafilter.mem_pure,
      mem_ofPred_eq]
  have htr := ha.2 (pure v) w v x hjoin
  rw [approachLift_pure_left] at htr
  exact htr.trans (by rw [add_comm])

/-- If `f : X → ENNReal` is a contraction into `sierpConv`, so is `x ↦ max v (f x)`. -/
private theorem isApproachContraction_max {X : Type} {a : Ultrafilter X → X → ENNReal}
    (v : ENNReal) {f : X → ENNReal} (hf : IsApproachContraction a sierpConv f) :
    IsApproachContraction a sierpConv (fun x ↦ max v (f x)) := by
  intro w x
  rw [sierpConv, tsub_le_iff_left]
  have h1 : v ≤ xi (w.map fun z ↦ max v (f z)) :=
    le_xi_map_of_eventually_le (w.sets_of_superset w.univ_sets fun z _ ↦
      show v ≤ max v (f z) from le_max_left _ _)
  have h2 : xi (w.map f) ≤ xi (w.map fun z ↦ max v (f z)) := by
    refine ennreal_le_of_forall_lt fun r hr ↦ ?_
    have hmem : {z | r < f z} ∈ w := Ultrafilter.mem_map.1 (mem_Ioi_of_lt_xi hr)
    exact le_xi_map_of_eventually_le (w.sets_of_superset hmem fun z hz ↦
      show r ≤ max v (f z) from le_trans hz.le (le_max_right _ _))
  have hfx : f x ≤ xi (w.map f) + a w x := tsub_le_iff_left.1 (hf w x)
  exact max_le (h1.trans le_self_add) (hfx.trans (by gcongr))

/-- Corollary 4.3 of Hofmann–Seal: `ϕ_{u,v}(x) = ⨅ w, (max u (a w x) + max v (approachLift a Φ w))`
is a contraction `(X, a) → (ENNReal, sierpConv)`. -/
private theorem isApproachContraction_phi {X : Type} {a : Ultrafilter X → X → ENNReal}
    (ha : IsApproachConvergence a) (Φ : Ultrafilter (Ultrafilter X)) (u v : ENNReal) :
    IsApproachContraction a sierpConv
      (fun x ↦ ⨅ w : Ultrafilter X, (max u (a w x) + max v (approachLift a Φ w))) := by
  intro w₀ x
  let ϕ : X → ENNReal :=
    fun z ↦ ⨅ w : Ultrafilter X, (max u (a w z) + max v (approachLift a Φ w))
  change ϕ x - xi (w₀.map ϕ) ≤ a w₀ x
  rw [tsub_le_iff_left]
  by_cases htop : xi (w₀.map ϕ) = ⊤
  · simp only [htop, top_add, le_top]
  by_cases hatop : a w₀ x = ⊤
  · simp only [hatop, add_top, le_top]
  -- Show `ϕ x ≤ a w₀ x + xi (w₀.map ϕ) + δ` for all `δ > 0`.
  refine ENNReal.le_of_forall_pos_le_add fun δ hδpos _ ↦ ?_
  have hδpos' : (0 : ENNReal) < (δ : ENNReal) := ENNReal.coe_pos.2 hδpos
  have hlt : xi (w₀.map ϕ) < xi (w₀.map ϕ) + δ := ENNReal.lt_add_right htop hδpos'.ne'
  have hB : {z : X | ϕ z < xi (w₀.map ϕ) + δ} ∈ w₀ := Ultrafilter.mem_map.1 (mem_Iio_of_xi_lt hlt)
  have hchoose : ∀ z : X, ∃ w : Ultrafilter X,
      z ∈ {z : X | ϕ z < xi (w₀.map ϕ) + δ} →
        max u (a w z) + max v (approachLift a Φ w) < xi (w₀.map ϕ) + δ := by
    intro z
    by_cases hz : ϕ z < xi (w₀.map ϕ) + δ
    · obtain ⟨w, hw⟩ := iInf_lt_iff.1 hz
      exact ⟨w, fun _ ↦ hw⟩
    · exact ⟨pure z, fun h ↦ (hz h).elim⟩
  choose wz hwz using hchoose
  let α : X → ENNReal := fun z ↦ max u (a (wz z) z)
  let β : X → ENNReal := fun z ↦ max v (approachLift a Φ (wz z))
  let A : ENNReal := xi (w₀.map α)
  let B' : ENNReal := xi (w₀.map β)
  have hAB : A + B' ≤ xi (w₀.map ϕ) + δ := by
    calc A + B' ≤ xi (w₀.map fun z ↦ α z + β z) := xi_map_add_le w₀ α β
      _ ≤ xi (w₀.map ϕ) + δ := xi_map_le_of_eventually_le
          (w₀.sets_of_superset hB fun z hz ↦ show α z + β z ≤ xi (w₀.map ϕ) + δ from (hwz z hz).le)
  let Ψ : Ultrafilter (Ultrafilter X) := w₀.map wz
  let w : Ultrafilter X := Ψ.bind id
  have hjoin : IsApproachUltrafilterJoin Ψ w := fun s ↦ Iff.rfl
  have huA : u ≤ A :=
    le_xi_map_of_eventually_le (w₀.sets_of_superset w₀.univ_sets fun z _ ↦
      show u ≤ α z from le_max_left _ _)
  have hvB' : v ≤ B' :=
    le_xi_map_of_eventually_le (w₀.sets_of_superset w₀.univ_sets fun z _ ↦
      show v ≤ β z from le_max_left _ _)
  have hliftΨ : approachLift a Ψ w₀ ≤ A := by
    refine iSup₂_le fun C hC ↦ iSup₂_le fun D hD ↦ ?_
    by_cases hAtop : A = ⊤
    · simp only [hAtop, le_top]
    refine ENNReal.le_of_forall_pos_le_add fun ε hεpos _ ↦ ?_
    have hεpos' : (0 : ENNReal) < (ε : ENNReal) := ENNReal.coe_pos.2 hεpos
    have hA_lt : A < A + ε := ENNReal.lt_add_right hAtop hεpos'.ne'
    have hE : {z : X | α z < A + ε} ∈ w₀ := Ultrafilter.mem_map.1 (mem_Iio_of_xi_lt hA_lt)
    have hC' : wz ⁻¹' C ∈ w₀ := Ultrafilter.mem_map.1 hC
    obtain ⟨z, ⟨hzD, hzC⟩, hzE⟩ :=
      Ultrafilter.nonempty_of_mem (w₀.inter_sets (w₀.inter_sets hD hC') hE)
    exact (iInf₂_le (⟨wz z, hzC⟩ : C) (⟨z, hzD⟩ : D)).trans
      ((le_max_right u (a (wz z) z)).trans hzE.le)
  have hawx : max u (a w x) ≤ A + a w₀ x := by
    refine max_le (huA.trans le_self_add) ?_
    exact (ha.2 Ψ w₀ w x hjoin).trans (by gcongr)
  have hliftΦ : approachLift a Φ w ≤ B' := by
    refine iSup₂_le fun M hM ↦ iSup₂_le fun N hN ↦ ?_
    by_cases hB'top : B' = ⊤
    · simp only [hB'top, le_top]
    refine ENNReal.le_of_forall_pos_le_add fun ε hεpos _ ↦ ?_
    have hεpos' : (0 : ENNReal) < (ε : ENNReal) := ENNReal.coe_pos.2 hεpos
    have hB'_lt : B' < B' + ε := ENNReal.lt_add_right hB'top hεpos'.ne'
    have hE : {z : X | β z < B' + ε} ∈ w₀ := Ultrafilter.mem_map.1 (mem_Iio_of_xi_lt hB'_lt)
    have hN' : {z : X | N ∈ wz z} ∈ w₀ := Ultrafilter.mem_map.1 ((hjoin N).1 hN)
    obtain ⟨z, hzN, hzE⟩ := Ultrafilter.nonempty_of_mem (w₀.inter_sets hN' hE)
    have hle : (⨅ (v' : M) (y : N), a v'.val y.val) ≤ approachLift a Φ (wz z) :=
      le_iSup₂_of_le M hM (le_iSup₂_of_le N hzN le_rfl)
    exact hle.trans ((le_max_right v (approachLift a Φ (wz z))).trans hzE.le)
  have hmaxv : max v (approachLift a Φ w) ≤ B' := max_le hvB' hliftΦ
  calc ϕ x ≤ max u (a w x) + max v (approachLift a Φ w) := iInf_le _ w
    _ ≤ (A + a w₀ x) + B' := add_le_add hawx hmaxv
    _ = a w₀ x + (A + B') := by ring
    _ ≤ a w₀ x + (xi (w₀.map ϕ) + δ) := by gcongr
    _ = xi (w₀.map ϕ) + a w₀ x + δ := by ring

/-- Pulling back an ultrafilter on `Option E × X` supported on `range some × univ` to `E × X`. -/
private theorem exists_preimage_prod_some {E X : Type} (q' : Ultrafilter (Option E × X))
    (p : Ultrafilter E) (hproj : q'.map Prod.fst = p.map some) :
    ∃ q : Ultrafilter (E × X),
      q.map (fun pair ↦ (some pair.1, pair.2)) = q' ∧
      q.map Prod.fst = p ∧
      q.map Prod.snd = q'.map Prod.snd := by
  obtain ⟨e₀, -⟩ := Ultrafilter.nonempty_of_mem p.univ_sets
  have hmem : range (fun pair : E × X ↦ (some pair.1, pair.2)) ∈ q' := by
    have h1 : Prod.fst ⁻¹' range (some : E → Option E) ∈ q' :=
      Ultrafilter.mem_map.1 (by
        rw [hproj]; exact Ultrafilter.mem_map.2 (p.sets_of_superset p.univ_sets fun e _ ↦ ⟨e, rfl⟩))
    refine q'.sets_of_superset h1 ?_
    rintro ⟨z, x⟩ ⟨e, he⟩
    exact ⟨(e, x), by simp only [he]⟩
  let retract : Option E × X → E × X := fun pair ↦ (pair.1.getD e₀, pair.2)
  let q : Ultrafilter (E × X) := q'.map retract
  have hq : q.map (fun pair ↦ (some pair.1, pair.2)) = q' := by
    ext s
    rw [Ultrafilter.mem_map, Ultrafilter.mem_map]
    constructor
    · intro hs
      refine q'.sets_of_superset (q'.inter_sets hs hmem) ?_
      rintro ⟨z, x⟩ ⟨hs', ⟨⟨e, x'⟩, heq⟩⟩
      injection heq with h1 h2
      subst h1; subst h2
      simpa [retract] using hs'
    · intro hs
      refine q'.sets_of_superset (q'.inter_sets hs hmem) ?_
      rintro ⟨z, x⟩ ⟨hs', ⟨⟨e, x'⟩, heq⟩⟩
      injection heq with h1 h2
      subst h1; subst h2
      simpa [retract] using hs'
  refine ⟨q, hq, ?_, ?_⟩
  · have h1 : (q.map Prod.fst).map (some : E → Option E) = p.map some := by
      rw [Ultrafilter.map_map, ← hproj, ← hq, Ultrafilter.map_map]
      rfl
    ext s
    have hmem_s : (some '' s) ∈ (q.map Prod.fst).map (some : E → Option E) ↔
        (some '' s) ∈ p.map some := by rw [h1]
    simpa only [Ultrafilter.mem_map, Set.preimage_image_eq s (Option.some_injective E)] using hmem_s
  · rw [← hq, Ultrafilter.map_map]
    rfl

end TbeOp4642

open TbeOp4642 in
/-- `TBE-OP-4642`: Every exponentiable approach space satisfies the Clementino–Hofmann
ultrafilter splitting criterion (Hofmann & Seal 2015, Theorem 6.1). -/
theorem tbe_op_4642 : ClementinoHofmannExponentiableApproachSpaceCriterion := by
  intro X a ha hexp Φ m x₀ γ₀ γ₁ hjoin hfin hsum ε hεpos
  let E := {f : X → ENNReal // IsApproachContraction a sierpConv f}
  obtain ⟨c, hc_app, hc_ev, hc_univ⟩ := hexp ENNReal sierpConv isApproachConvergence_sierpConv
  -- Key lemma: `c p ϕ ≤ r` whenever the pseudo-approach exponential inequality holds.
  have c_le_of_eval : ∀ (p : Ultrafilter E) (ϕ : E) (r : ENNReal),
      (∀ (q : Ultrafilter (E × X)), q.map Prod.fst = p → ∀ x : X,
        sierpConv (q.map fun pair ↦ pair.1.val pair.2) (ϕ.val x) ≤
          max r (a (q.map Prod.snd) x)) →
      c p ϕ ≤ r := by
    intro p ϕ r hcond
    let d := singleConv p r
    have hd : IsApproachConvergence d := isApproachConvergence_singleConv p r
    let F : Option E × X → ENNReal := fun pair ↦
      match pair.1 with
      | some ψ => ψ.val pair.2
      | none => ϕ.val pair.2
    have hF : IsApproachContraction (approachProduct d a) sierpConv F := by
      intro q' ⟨z, x⟩
      change sierpConv (q'.map F) (F (z, x)) ≤ max (d (q'.map Prod.fst) z) (a (q'.map Prod.snd) x)
      by_cases h1 : q'.map Prod.fst = pure z
      · have hconst : {pair : Option E × X | pair.1 = z} ∈ q' :=
          Ultrafilter.mem_map.1 (show {z} ∈ q'.map Prod.fst by rw [h1]; exact mem_singleton z)
        have hmap : q'.map F = (q'.map Prod.snd).map (fun y ↦ F (z, y)) := by
          ext s
          simp only [Ultrafilter.mem_map]
          constructor
          · intro hs
            refine q'.sets_of_superset (q'.inter_sets hs hconst) ?_
            rintro ⟨z', y⟩ ⟨hs', hz'⟩
            change z' = z at hz'
            subst hz'
            exact hs'
          · intro hs
            refine q'.sets_of_superset (q'.inter_sets hs hconst) ?_
            rintro ⟨z', y⟩ ⟨hs', hz'⟩
            change z' = z at hz'
            subst hz'
            exact hs'
        rw [hmap]
        have hfz : IsApproachContraction a sierpConv (fun y ↦ F (z, y)) := by
          cases z with
          | none => exact ϕ.property
          | some ψ => exact ψ.property
        exact (hfz (q'.map Prod.snd) x).trans (le_max_right _ _)
      · by_cases h2 : z = none ∧ q'.map Prod.fst = p.map some
        · rcases h2 with ⟨rfl, hproj⟩
          obtain ⟨q, hq, hq1, hq2⟩ := exists_preimage_prod_some q' p hproj
          have hqF : q'.map F = q.map (fun pair ↦ pair.1.val pair.2) := by
            rw [← hq, Ultrafilter.map_map]; rfl
          rw [hqF, ← hq2]
          have hdval : d (q'.map Prod.fst) none = r := by
            have hne : p.map some ≠ pure none := by rw [← hproj]; exact h1
            simp only [hproj, singleConv, hne, ↓reduceIte, and_self, d]
          rw [hdval]
          exact hcond q hq1 x
        · have hdtop : d (q'.map Prod.fst) z = ⊤ := by simp only [singleConv, h1, ↓reduceIte, h2, d]
          rw [hdtop]
          simp only [le_top, sup_of_le_left]
    obtain ⟨g, ⟨hg_contr, hg_eq⟩, _⟩ := hc_univ (Option E) d F hd hF
    have hg_some : ∀ ψ : E, g (some ψ) = ψ := fun ψ ↦
      Subtype.ext (funext fun x ↦ hg_eq (some ψ) x)
    have hg_none : g none = ϕ := Subtype.ext (funext fun x ↦ hg_eq none x)
    have hmap_g : (p.map some).map g = p := by
      rw [Ultrafilter.map_map]
      have : g ∘ some = id := funext hg_some
      rw [this, Ultrafilter.map_id]
    have hle := hg_contr (p.map some) none
    rw [hmap_g, hg_none] at hle
    have hdle : d (p.map some) none ≤ r := by
      by_cases h : p.map some = pure none <;> simp [d, singleConv, h]
    exact hle.trans hdle
  -- Define `y : Ultrafilter X → E`, `y₀ : X → E`, `t_v : E → E`, `p`, `P`, `Q`.
  let y : Ultrafilter X → E := fun v ↦ ⟨a v, isApproachContraction_a ha v⟩
  let y₀ : X → E := fun x ↦ y (pure x)
  let tv : ENNReal → E → E := fun v ψ ↦
    ⟨fun x ↦ max v (ψ.val x), isApproachContraction_max v ψ.property⟩
  let p : Ultrafilter E := Φ.map y
  let P : Ultrafilter (Ultrafilter E) := Φ.map (fun v ↦ v.map y₀)
  let Q : Ultrafilter (Ultrafilter (E × X)) := Φ.map (fun v ↦ v.map (fun x ↦ (y₀ x, x)))
  -- Fact (1a): `xi ((Q.bind id).map ev) = 0`.
  have h1a : xi ((Q.bind id).map fun pair ↦ pair.1.val pair.2) = 0 := by
    refine le_antisymm ?_ zero_le
    refine xi_map_le_of_eventually_le ?_
    change {v : Ultrafilter (E × X) | {pair : E × X | pair.1.val pair.2 ≤ 0} ∈ v} ∈ Q
    rw [Ultrafilter.mem_map]
    refine Φ.sets_of_superset Φ.univ_sets fun v _ ↦ ?_
    change {pair : E × X | pair.1.val pair.2 ≤ 0} ∈ v.map (fun x ↦ (y₀ x, x))
    rw [Ultrafilter.mem_map]
    refine v.sets_of_superset v.univ_sets fun x _ ↦ ?_
    change a (pure x) x ≤ 0
    rw [ha.1 x]
  -- Fact (1b): `∀ v : Ultrafilter X, c (v.map y₀) (y v) = 0`.
  have h1b : ∀ v : Ultrafilter X, c (v.map y₀) (y v) = 0 := by
    intro v
    refine le_antisymm (c_le_of_eval (v.map y₀) (y v) 0 fun q hq1 x ↦ ?_) zero_le
    rw [sierpConv, max_eq_right zero_le, tsub_le_iff_left]
    let Ψv : Ultrafilter (Ultrafilter X) := v.map pure
    have hjoin_v : IsApproachUltrafilterJoin Ψv v := fun s ↦ by simp only [Ultrafilter.mem_map,
        preimage_ofPred_eq, Ultrafilter.mem_pure, ofPred_mem_eq, Ψv]
    have hlift_le : approachLift a Ψv (q.map Prod.snd) ≤
        xi (q.map fun pair ↦ pair.1.val pair.2) := by
      refine iSup₂_le fun A hA ↦ iSup₂_le fun B hB ↦ ?_
      have hA' : pure ⁻¹' A ∈ v := Ultrafilter.mem_map.1 hA
      have hfst : Prod.fst ⁻¹' (y₀ '' (pure ⁻¹' A)) ∈ q := by
        rw [← Ultrafilter.mem_map, hq1, Ultrafilter.mem_map]
        exact v.sets_of_superset hA' fun z hz ↦ ⟨z, hz, rfl⟩
      have hsnd : Prod.snd ⁻¹' B ∈ q := Ultrafilter.mem_map.1 hB
      refine le_xi_map_of_eventually_le (q.sets_of_superset (q.inter_sets hfst hsnd) ?_)
      rintro ⟨ψ, z⟩ ⟨⟨x', hx'A, rfl⟩, hzB⟩
      exact iInf₂_le (f := fun (v' : A) (z' : B) ↦ a v'.val z'.val) ⟨pure x', hx'A⟩ ⟨z, hzB⟩
    calc a v x ≤ approachLift a Ψv (q.map Prod.snd) + a (q.map Prod.snd) x :=
          ha.2 Ψv (q.map Prod.snd) v x hjoin_v
      _ ≤ xi (q.map fun pair ↦ pair.1.val pair.2) + a (q.map Prod.snd) x := by gcongr
  -- Lemma 5.2(1): `c p' (tv v ψ) ≤ max v (c p' ψ)`.
  have h52 : ∀ (p' : Ultrafilter E) (ψ : E) (v : ENNReal), c p' (tv v ψ) ≤ max v (c p' ψ) := by
    intro p' ψ v
    refine c_le_of_eval p' (tv v ψ) (max v (c p' ψ)) fun q hq1 x ↦ ?_
    rw [sierpConv, tsub_le_iff_left]
    have hev := hc_ev q (ψ, x)
    rw [approachProduct, hq1, sierpConv, tsub_le_iff_left] at hev
    change max v (ψ.val x) ≤
      xi (q.map fun pair ↦ pair.1.val pair.2) + max (max v (c p' ψ)) (a (q.map Prod.snd) x)
    refine max_le ?_ ?_
    · exact ((le_max_left v (c p' ψ)).trans (le_max_left _ _)).trans le_add_self
    · exact hev.trans (by gcongr; exact le_max_right v (c p' ψ))
  -- Fact (2): `approachLift c P (p.map (tv γ₁)) ≤ γ₁`.
  have h2 : approachLift c P (p.map (tv γ₁)) ≤ γ₁ := by
    refine iSup₂_le fun A hA ↦ iSup₂_le fun B hB ↦ ?_
    have hA' : {v : Ultrafilter X | v.map y₀ ∈ A} ∈ Φ := Ultrafilter.mem_map.1 hA
    have hB' : {v : Ultrafilter X | tv γ₁ (y v) ∈ B} ∈ Φ :=
      Ultrafilter.mem_map.1 (Ultrafilter.mem_map.1 hB)
    obtain ⟨v, hvA, hvB⟩ := Ultrafilter.nonempty_of_mem (Φ.inter_sets hA' hB')
    refine (iInf₂_le (⟨v.map y₀, hvA⟩ : A) (⟨tv γ₁ (y v), hvB⟩ : B)).trans ?_
    exact (h52 (v.map y₀) (y v) γ₁).trans (by rw [h1b v, max_eq_left zero_le])
  -- Define `ϕ := ϕ_{γ₀, γ₁} ∈ E`.
  let ϕ : E := ⟨fun x ↦ ⨅ w : Ultrafilter X, (max γ₀ (a w x) + max γ₁ (approachLift a Φ w)),
    isApproachContraction_phi ha Φ γ₀ γ₁⟩
  -- Fact (3): `c (p.map (tv γ₁)) ϕ ≤ γ₀`.
  have h3 : c (p.map (tv γ₁)) ϕ ≤ γ₀ := by
    refine c_le_of_eval (p.map (tv γ₁)) ϕ γ₀ fun q hq1 x ↦ ?_
    rw [sierpConv, tsub_le_iff_left]
    let w := q.map Prod.snd
    have hγ₁_le : γ₁ ≤ xi (q.map fun pair ↦ pair.1.val pair.2) := by
      have hfst : Prod.fst ⁻¹' range (tv γ₁) ∈ q := by
        rw [← Ultrafilter.mem_map, hq1, Ultrafilter.mem_map]
        exact p.sets_of_superset p.univ_sets fun ψ _ ↦ ⟨ψ, rfl⟩
      refine le_xi_map_of_eventually_le (q.sets_of_superset hfst ?_)
      rintro ⟨_, z⟩ ⟨ψ, rfl⟩
      exact le_max_left γ₁ (ψ.val z)
    have hlift_le : approachLift a Φ w ≤ xi (q.map fun pair ↦ pair.1.val pair.2) := by
      refine iSup₂_le fun A hA ↦ iSup₂_le fun B hB ↦ ?_
      have hfst : Prod.fst ⁻¹' ((tv γ₁ ∘ y) '' A) ∈ q := by
        rw [← Ultrafilter.mem_map, hq1, Ultrafilter.map_map, Ultrafilter.mem_map]
        exact Φ.sets_of_superset hA fun v hv ↦ ⟨v, hv, rfl⟩
      have hsnd : Prod.snd ⁻¹' B ∈ q := Ultrafilter.mem_map.1 hB
      refine le_xi_map_of_eventually_le (q.sets_of_superset (q.inter_sets hfst hsnd) ?_)
      rintro ⟨_, z⟩ ⟨⟨v, hvA, rfl⟩, hzB⟩
      exact (iInf₂_le (f := fun (v' : A) (z' : B) ↦ a v'.val z'.val)
        ⟨v, hvA⟩ ⟨z, hzB⟩).trans (le_max_right γ₁ (a v z))
    calc ϕ.val x ≤ max γ₀ (a w x) + max γ₁ (approachLift a Φ w) := iInf_le _ w
      _ ≤ max γ₀ (a w x) + xi (q.map fun pair ↦ pair.1.val pair.2) := by
          gcongr; exact max_le hγ₁_le hlift_le
      _ = xi (q.map fun pair ↦ pair.1.val pair.2) + max γ₀ (a w x) := add_comm _ _
  -- Combine (2) and (3) by transitivity of `c`:
  have hP_join : IsApproachUltrafilterJoin P (P.bind id) := fun _ ↦ Iff.rfl
  have hc_join : c (P.bind id) ϕ ≤ γ₁ + γ₀ :=
    (hc_app.2 P (p.map (tv γ₁)) (P.bind id) ϕ hP_join).trans (add_le_add h2 h3)
  -- Project `Q.bind id`:
  have hQ_fst : (Q.bind id).map Prod.fst = P.bind id := by
    ext s
    rfl
  have hQ_snd : (Q.bind id).map Prod.snd = m := by
    ext s
    rw [hjoin s]
    rfl
  -- Apply `hc_ev` at `(Q.bind id, (ϕ, x₀))`:
  have hev_final := hc_ev (Q.bind id) (ϕ, x₀)
  rw [approachProduct, hQ_fst, hQ_snd, sierpConv, h1a, tsub_zero] at hev_final
  have hphi_le : ϕ.val x₀ ≤ γ₁ + γ₀ := by
    calc ϕ.val x₀ ≤ max (c (P.bind id) ϕ) (a m x₀) := hev_final
      _ ≤ max (γ₁ + γ₀) (γ₁ + γ₀) := max_le_max hc_join hsum.ge
      _ = γ₁ + γ₀ := max_self _
  -- Extract `u : Ultrafilter X` from `ϕ.val x₀ ≤ γ₁ + γ₀ < γ₁ + γ₀ + ε`:
  have hsum_ne_top : γ₁ + γ₀ ≠ ⊤ := hsum.symm ▸ hfin.ne
  have hγ₁_ne_top : γ₁ ≠ ⊤ := (ENNReal.add_ne_top.1 hsum_ne_top).1
  have hγ₀_ne_top : γ₀ ≠ ⊤ := (ENNReal.add_ne_top.1 hsum_ne_top).2
  have hphi_lt : ϕ.val x₀ < γ₁ + γ₀ + ε :=
    lt_of_le_of_lt hphi_le (ENNReal.lt_add_right hsum_ne_top hεpos.ne')
  obtain ⟨u, hu⟩ := iInf_lt_iff.1 hphi_lt
  refine ⟨u, ?_, ?_⟩
  · have h1 : γ₀ + approachLift a Φ u ≤ γ₀ + (γ₁ + ε) := by
      calc γ₀ + approachLift a Φ u
          ≤ max γ₀ (a u x₀) + max γ₁ (approachLift a Φ u) :=
            add_le_add (le_max_left _ _) (le_max_right _ _)
        _ ≤ γ₁ + γ₀ + ε := hu.le
        _ = γ₀ + (γ₁ + ε) := by ring
    exact (ENNReal.add_le_add_iff_left hγ₀_ne_top).1 h1
  · have h2 : a u x₀ + γ₁ ≤ (γ₀ + ε) + γ₁ := by
      calc a u x₀ + γ₁
          ≤ max γ₀ (a u x₀) + max γ₁ (approachLift a Φ u) :=
            add_le_add (le_max_right _ _) (le_max_left _ _)
        _ ≤ γ₁ + γ₀ + ε := hu.le
        _ = (γ₀ + ε) + γ₁ := by ring
    exact (ENNReal.add_le_add_iff_right hγ₁_ne_top).1 h2

end TopologyByExample.OpenProblems.Solutions

end
end _Consolidated_001

-- Source: TbeOp0463/Interval.lean
section _Consolidated_002

/-!
# A Boolean group generated by an interval

Give the free Boolean group on the pointed interval the final topology of the finite word
maps. Each word map is closed, since all distinctions among finitely many letters persist
under small perturbations. A tube argument in the cubes gives continuity of multiplication
for the ordinary product topology.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

open Filter Function Set Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0463

open Opit2Ch38To55

variable {G : Type} [CommGroup G]

private def words (γ : I → G) (n : ℕ) (u : Fin n → I) : G := ∏ i, γ (u i)

private theorem words_append (γ : I → G) {m n : ℕ} (u : Fin m → I) (v : Fin n → I) :
    words γ (m + n) (Fin.append u v) = words γ m u * words γ n v := by
  simp only [words, Fin.prod_univ_add, Fin.append_left, Fin.append_right]

private theorem words_pad {γ : I → G} (h₀ : γ 0 = 1) {m : ℕ} (u : Fin m → I) (n : ℕ) :
    words γ (m + n) (Fin.append u (fun _ => 0)) = words γ m u := by
  rw [words_append]
  simp only [words, h₀, Finset.prod_const_one, mul_one]

section Topology

variable {γ : I → G} [TopologicalSpace G]
  (hf : ∀ U : Set G, IsOpen U ↔ ∀ n : ℕ, IsOpen (words γ n ⁻¹' U))

include hf

private theorem continuous_words (n : ℕ) : Continuous (words γ n) :=
  continuous_def.mpr fun U hU => (hf U).mp hU n

private theorem continuous_mul_words (m n : ℕ) :
    Continuous fun p : (Fin m → I) × (Fin n → I) => words γ m p.1 * words γ n p.2 := by
  simpa only [comp_def, words_append] using
    (continuous_words hf (m + n)).comp (Fin.continuous_append m n)

private theorem kOmega (hgen : ∀ g : G, ∃ n, g ∈ range (words γ n)) :
    IsKOmegaSpace G := by
  refine ⟨fun n => range (words γ n), fun n => isCompact_range (continuous_words hf n),
    eq_univ_of_forall fun g => mem_iUnion.mpr (hgen g), ?_⟩
  intro F hF
  refine isOpen_compl_iff.mp ((hf _).mpr fun n => ?_)
  rw [preimage_compl, isOpen_compl_iff]
  exact (hF n).preimage ((continuous_words hf n).codRestrict fun x => mem_range_self x)

private theorem continuous_translate (hgen : ∀ g : G, ∃ n, g ∈ range (words γ n)) (g : G) :
    Continuous fun x => g * x := by
  obtain ⟨m, u, rfl⟩ := hgen g
  exact continuous_def.mpr fun U hU => (hf _).mpr fun n =>
    hU.preimage ((continuous_mul_words hf m n).comp (continuous_const.prodMk continuous_id))

private theorem closed_words (hrel : ∀ m n, IsClosed {p : (Fin m → I) × (Fin n → I) |
    words γ m p.1 = words γ n p.2}) (n : ℕ) : IsClosedMap (words γ n) := by
  intro C hC
  refine isOpen_compl_iff.mp ((hf _).mpr fun m => ?_)
  rw [preimage_compl, isOpen_compl_iff]
  have he : words γ m ⁻¹' (words γ n '' C) =
      Prod.fst '' ({p : (Fin m → I) × (Fin n → I) | words γ m p.1 = words γ n p.2} ∩
        Prod.snd ⁻¹' C) := by
    ext x
    constructor
    · rintro ⟨y, hy, he⟩
      exact ⟨(x, y), ⟨he.symm, hy⟩, rfl⟩
    · rintro ⟨⟨x, y⟩, ⟨he, hy⟩, rfl⟩
      exact ⟨y, hy, Eq.symm he⟩
  rw [he]
  exact isClosedMap_fst_of_compactSpace _ ((hrel m n).inter (hC.preimage continuous_snd))

omit hf in
private theorem closed_one (hc : ∀ n, IsClosedMap (words γ n)) : IsClosed ({1} : Set G) := by
  have hr : range (words γ 0) = {1} := by
    ext g
    simp only [mem_range, words, Finset.univ_eq_empty, Finset.prod_empty, eq_comm, exists_const,
        mem_singleton_iff]
  exact hr ▸ (hc 0).isClosed_range

/-- A closed set at level n whose square still lies in the prescribed open set. -/
private structure Stage (γ : I → G) (W : Set G) (n : ℕ) where
  carrier : Set G
  closed : IsClosed carrier
  level : carrier ⊆ range (words γ n)
  small : ∀ x ∈ carrier, ∀ y ∈ carrier, x * y ∈ W

/-- Enlarge the current stage to a neighborhood of its full preimage in the next cube. -/
private theorem enlarge (h₀ : γ 0 = 1) (hc : ∀ n, IsClosedMap (words γ n))
    {W : Set G} (hW : IsOpen W) (n : ℕ) (P : Stage γ W n) :
    ∃ Q : Stage γ W (n + 1), P.carrier ⊆ Q.carrier ∧
      ∀ t, words γ (n + 1) t ∈ P.carrier → words γ (n + 1) ⁻¹' Q.carrier ∈ 𝓝 t := by
  let w := words γ (n + 1)
  have hd : IsCompact (w ⁻¹' P.carrier) :=
    (P.closed.preimage (continuous_words hf _)).isCompact
  obtain ⟨U, V, hu, hv, hdu, hdv, huv⟩ := generalized_tube_lemma hd hd
    (hW.preimage (continuous_mul_words hf (n + 1) (n + 1)))
    (fun p hp => P.small _ hp.1 _ hp.2)
  obtain ⟨A, ha, hda, hac⟩ := hd.exists_isOpen_closure_subset
    ((hu.inter hv).mem_nhdsSet.mpr (subset_inter hdu hdv))
  have hs : ∀ x ∈ w '' closure A, ∀ y ∈ w '' closure A, x * y ∈ W := by
    rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩
    exact huv (a := (s, t)) ⟨(hac hs).1, (hac ht).2⟩
  refine ⟨⟨w '' closure A, hc _ _ isClosed_closure, image_subset_range _ _, hs⟩, ?_, ?_⟩
  · intro x hx
    obtain ⟨u, rfl⟩ := P.level hx
    have he := words_pad h₀ u 1
    refine ⟨_, subset_closure (hda ?_), he⟩
    rw [mem_preimage, show w = words γ (n + 1) from rfl, he]
    exact hx
  · intro t ht
    exact mem_of_superset (ha.mem_nhds (hda ht)) fun u hu =>
      ⟨u, subset_closure hu, rfl⟩

private theorem mul_at_one (h₀ : γ 0 = 1) (hc : ∀ n, IsClosedMap (words γ n)) :
    Tendsto (fun p : G × G => p.1 * p.2) (𝓝 1 ×ˢ 𝓝 1) (𝓝 1) := by
  refine tendsto_nhds.mpr fun W hW hw => ?_
  let start : Stage γ W 0 := ⟨{1}, closed_one hc, by
    rintro _ rfl
    exact ⟨fun _ => 0, by simp [words]⟩, by
    rintro _ rfl _ rfl
    simpa only [mul_one] using hw⟩
  let P : ∀ n, Stage γ W n := Nat.rec start fun n S => (enlarge hf h₀ hc hW n S).choose
  have hstep (n : ℕ) : (P n).carrier ⊆ (P (n + 1)).carrier ∧
      ∀ t, words γ (n + 1) t ∈ (P n).carrier →
        words γ (n + 1) ⁻¹' (P (n + 1)).carrier ∈ 𝓝 t :=
    (enlarge hf h₀ hc hW n (P n)).choose_spec
  have hmono : Monotone fun n => (P n).carrier :=
    monotone_nat_of_le_succ fun n => (hstep n).1
  let V := ⋃ n, (P n).carrier
  have ho : IsOpen V := by
    refine (hf V).mpr fun m => isOpen_iff_mem_nhds.mpr fun t ht => ?_
    obtain ⟨n, hn⟩ := mem_iUnion.mp (show words γ m t ∈ V from ht)
    let pad := fun u : Fin m → I => Fin.append u (fun _ : Fin (n + 1) => (0 : I))
    have hpad : Continuous pad :=
      (Fin.continuous_append m (n + 1)).comp (continuous_id.prodMk continuous_const)
    have hm : words γ (m + n + 1) (pad t) ∈ (P (m + n)).carrier := by
      rw [show words γ (m + n + 1) (pad t) = words γ m t from words_pad h₀ t (n + 1)]
      exact hmono (Nat.le_add_left n m) hn
    refine mem_of_superset ((hpad.tendsto t) ((hstep (m + n)).2 _ hm)) fun u hu => ?_
    apply mem_iUnion.mpr
    refine ⟨m + n + 1, ?_⟩
    rw [← words_pad h₀ u (n + 1)]
    exact hu
  have hv : V ∈ 𝓝 (1 : G) := ho.mem_nhds (mem_iUnion.mpr ⟨0, show 1 ∈ ({1} : Set G) by simp⟩)
  refine mem_prod_iff.mpr ⟨V, hv, V, hv, fun p hp => ?_⟩
  obtain ⟨m, hm⟩ := mem_iUnion.mp hp.1
  obtain ⟨n, hn⟩ := mem_iUnion.mp hp.2
  exact (P (max m n)).small _ (hmono (le_max_left _ _) hm) _ (hmono (le_max_right _ _) hn)

private theorem group_topology (h₀ : γ 0 = 1) (hb : ∀ x : G, x * x = 1)
    (hgen : ∀ g : G, ∃ n, g ∈ range (words γ n)) (hc : ∀ n, IsClosedMap (words γ n)) :
    IsTopologicalGroup G := by
  refine IsTopologicalGroup.of_comm_of_nhds_one (mul_at_one hf h₀ hc) ?_ ?_
  · have he : (fun x : G => x⁻¹) = id := funext fun x => inv_eq_of_mul_eq_one_right (hb x)
    rw [he]
    exact tendsto_id
  · intro x
    have ht := continuous_translate hf hgen x
    apply le_antisymm
    · have hle : Filter.map (fun y => x * y) (𝓝 x) ≤ 𝓝 1 := by
        simpa only [Tendsto, hb] using ht.tendsto x
      have hcomp : (fun y => x * y) ∘ (fun y => x * y) = id := by
        ext y
        simp only [comp_apply, ← mul_assoc, hb, one_mul, id_eq]
      simpa only [Filter.map_map, hcomp, Filter.map_id] using
        (Filter.map_mono (m := fun y => x * y) hle)
    · simpa only [Tendsto, mul_one] using ht.tendsto 1

end Topology

/-! ## The pointed free Boolean group -/

private abbrev Letters := {t : I // t ≠ 0}

private def letter (t : I) : FreeBoolean Letters :=
  if h : t = 0 then 1 else FreeBoolean.ι ⟨t, h⟩

private theorem letter_zero : letter 0 = 1 := by simp only [letter, ↓reduceDIte]

private theorem letter_one : letter 1 ≠ 1 := by
  rw [letter, dite_eq_right one_ne_zero]
  exact FreeBoolean.ι_ne_one _

private theorem generated (g : FreeBoolean Letters) : ∃ n, g ∈ range (words letter n) := by
  obtain ⟨u, hu⟩ := FreeBoolean.exists_word_eq g
  refine ⟨_, fun i => (u i).val, ?_⟩
  refine Eq.trans ?_ hu
  unfold words FreeBoolean.word
  exact Finset.prod_congr rfl fun i _ => dite_eq_right (u i).property

/-- Nearby tuples preserve all original distinctions in a finite list of continuous
coordinates. Thus a single function can return each coordinate to its original value. -/
private theorem retract_coordinates {Y J : Type} [TopologicalSpace Y] [Finite J]
    (f : J → Y → I) (hf : ∀ i, Continuous (f i)) (p : Y) :
    ∀ᶠ q in 𝓝 p, ∃ r : I → I, ∀ i, r (f i q) = f i p := by
  have h : ∀ᶠ q in 𝓝 p, ∀ i j, f i q = f j q → f i p = f j p := by
    refine eventually_all.mpr fun i => eventually_all.mpr fun j => ?_
    by_cases he : f i p = f j p
    · exact Eventually.of_forall fun _ _ => he
    · exact ((isOpen_ne_fun (hf i) (hf j)).eventually_mem he).mono fun _ h h' =>
        (h h').elim
  filter_upwards [h] with q hq
  have he : FactorsThrough (fun i => f i p) (fun i => f i q) := fun i j => hq i j
  exact ⟨_, he.extend_apply id⟩

private theorem lift_letter (r : I → I) (hr : r 0 = 0) (t : I) :
    FreeBoolean.lift FreeBoolean.mul_self (fun x : Letters => letter (r x.val)) (letter t) =
      letter (r t) := by
  by_cases ht : t = 0
  · simp only [ne_eq, ht, letter_zero, map_one, hr]
  · rw [letter, dite_eq_right ht, FreeBoolean.lift_ι]

private theorem word_relation (m n : ℕ) :
    IsClosed {p : (Fin m → I) × (Fin n → I) | words letter m p.1 = words letter n p.2} := by
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun p hp => ?_)
  let f : Option (Fin m ⊕ Fin n) → ((Fin m → I) × (Fin n → I)) → I
    | none => fun _ => 0
    | some (.inl i) => fun q => q.1 i
    | some (.inr j) => fun q => q.2 j
  have hf : ∀ i, Continuous (f i) := by
    rintro (_ | (i | j))
    · exact continuous_const
    · exact (continuous_apply i).comp continuous_fst
    · exact (continuous_apply j).comp continuous_snd
  filter_upwards [retract_coordinates f hf p] with q hq
  obtain ⟨r, hr⟩ := hq
  intro he
  apply hp
  let φ := FreeBoolean.lift FreeBoolean.mul_self (fun x : Letters => letter (r x.val))
  have h₀ : r 0 = 0 := hr none
  have h₁ (i : Fin m) : r (q.1 i) = p.1 i := hr (some (.inl i))
  have h₂ (j : Fin n) : r (q.2 j) = p.2 j := hr (some (.inr j))
  change words letter m p.1 = words letter n p.2
  have hq' := congrArg φ (show words letter m q.1 = words letter n q.2 from he)
  simpa only [φ, words, map_prod, lift_letter r h₀, h₁, h₂] using hq'

/-- A Hausdorff Boolean kω-group with a path from the identity to a distinct element. -/
public theorem exists_interval_group :
    ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ T2Space G ∧ IsKOmegaSpace G ∧ (∀ x : G, x * x = 1) ∧
        ∃ γ : I → G, Continuous γ ∧ γ 0 = 1 ∧ γ 1 ≠ 1 := by
  let t : TopologicalSpace (FreeBoolean Letters) :=
    TopologicalSpace.coinduced (fun p : Σ n, Fin n → I => words letter p.1 p.2) inferInstance
  have hf (U : Set (FreeBoolean Letters)) : IsOpen U ↔ ∀ n, IsOpen (words letter n ⁻¹' U) :=
    isOpen_coinduced.trans isOpen_sigma_iff
  have hc := closed_words hf word_relation
  have ht := group_topology hf letter_zero FreeBoolean.mul_self generated hc
  refine ⟨FreeBoolean Letters, inferInstance, t, ht,
    IsTopologicalGroup.t2Space_iff_one_closed.mpr (closed_one hc), kOmega hf generated,
    FreeBoolean.mul_self, letter, ?_, letter_zero, letter_one⟩
  have h : Continuous (fun x : I => fun _ : Fin 1 => x) :=
    continuous_pi fun _ => continuous_id
  simpa only [comp_def, words, Fin.prod_univ_one] using (continuous_words hf 1).comp h

end TopologyByExample.OpenProblems.Solutions.TbeOp0463

end
end _Consolidated_002

-- Source: TbeOp0879/Frames.lean
section _Consolidated_003

/-!
# Finite frames in a complex Hilbert space

Finite-dimensional unitary groups are compact and second countable in the strong topology.
Any two isometric copies of a finite-dimensional space in a Hilbert space can be matched
by a unitary. In particular we may prescribe on a finite-dimensional subspace the values
of an operator given by a normalized diagonal in finitely many orthogonal blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.PestovUnitary

open TopologyByExample.OpenProblems.Solutions.IsometryGroups
open UnitarySOT

variable {H V : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
  [NormedAddCommGroup V] [InnerProductSpace ℂ V] [FiniteDimensional ℂ V]

private def unitaryOfEmb (f : V →ₗᵢ[ℂ] V) : UnitarySOT V :=
  LinearIsometryEquiv.ofSurjective f (LinearMap.injective_iff_surjective
    (f := f.toLinearMap) |>.mp f.injective)

/-- The unitary group in finite dimension is compact in the strong topology. -/
theorem compact_unitary (V : Type) [NormedAddCommGroup V] [InnerProductSpace ℂ V]
    [FiniteDimensional ℂ V] : CompactSpace (UnitarySOT V) := by
  let := FiniteDimensional.proper ℂ V
  let F : UnitarySOT V → V → V := fun g => g
  have hi : IsInducing F := ⟨rfl⟩
  let M : Set (V → V) := {f | ∀ x : V, f x ∈ Metric.sphere (0 : V) ‖x‖}
  let A : Set (V → V) := {f | ∀ x y, f (x + y) = f x + f y}
  let B : Set (V → V) := {f | ∀ (c : ℂ) x, f (c • x) = c • f x}
  have hm : IsCompact M := isCompact_pi_infinite fun _ => isCompact_sphere _ _
  have ha : IsClosed A := by
    simp only [A, ofPred_forall]
    exact isClosed_iInter fun x => isClosed_iInter fun y =>
      isClosed_eq (continuous_apply _) (by fun_prop)
  have hb : IsClosed B := by
    simp only [B, ofPred_forall]
    exact isClosed_iInter fun _ => isClosed_iInter fun _ =>
      isClosed_eq (continuous_apply _) (continuous_const.smul (continuous_apply _))
  have h : range F = M ∩ (A ∩ B) := by
    ext f
    constructor
    · rintro ⟨g, rfl⟩
      refine ⟨fun x => ?_, fun x y => map_add (toLIE g) x y, fun c x => map_smul (toLIE g) c x⟩
      simp only [mem_sphere_iff_norm, sub_zero, norm_apply, F]
    · rintro ⟨hM, hA, hB⟩
      let e : V →ₗᵢ[ℂ] V :=
        { toFun := f
          map_add' := hA
          map_smul' := hB
          norm_map' := fun x => by simpa [Metric.mem_sphere] using hM x }
      exact ⟨unitaryOfEmb e, rfl⟩
  rw [← isCompact_univ_iff, hi.isCompact_iff, image_univ, h]
  exact hm.inter_right (ha.inter hb)

/-- The strong topology in finite dimension is already induced by evaluation on a basis. -/
theorem secondCountable_unitary (V : Type) [NormedAddCommGroup V] [InnerProductSpace ℂ V]
    [FiniteDimensional ℂ V] : SecondCountableTopology (UnitarySOT V) := by
  let := compact_unitary V
  let := FiniteDimensional.proper ℂ V
  let b := (stdOrthonormalBasis ℂ V).toBasis
  let F := fun (g : UnitarySOT V) i => g (b i)
  have hc : Continuous F := continuous_pi fun _ => continuous_eval_const _
  have hi : Function.Injective F := by
    intro u v h
    have he : (toLIE u).toLinearEquiv.toLinearMap = (toLIE v).toLinearEquiv.toLinearMap :=
      b.ext fun i => congrFun h i
    exact DFunLike.ext _ _ fun x => LinearMap.congr_fun he x
  exact (hc.isClosedEmbedding hi).isEmbedding.secondCountableTopology

/-- Extend a unitary of a closed subspace by the identity on its orthogonal complement. -/
theorem extend_unitary (E : Submodule ℂ H) [E.HasOrthogonalProjection] (u : UnitarySOT E) :
    ∃ g : UnitarySOT H, (∀ x : E, g x = (u x : H)) ∧ ∀ x ∈ Eᗮ, g x = x := by
  let f : H →ₗ[ℂ] H :=
    E.subtype.comp ((toLIE u).toLinearEquiv.toLinearMap.comp
      E.orthogonalProjectionOnto.toLinearMap) +
      Eᗮ.subtype.comp Eᗮ.orthogonalProjectionOnto.toLinearMap
  have fe (x : H) : f x =
      (u (E.orthogonalProjectionOnto x) : H) + (Eᗮ.orthogonalProjectionOnto x : H) :=
    rfl
  have fE (x : E) : f x = (u x : H) := by
    rw [fe, Submodule.orthogonalProjectionOnto_mem_subspace_eq_self,
      Submodule.orthogonalProjectionOnto_orthogonal]
    simp only [Submodule.starProjection_eq_self_iff.mpr x.property, sub_self, add_zero]
  have fO (x : H) (hx : x ∈ Eᗮ) : f x = x := by
    rw [fe, Submodule.orthogonalProjectionOnto_apply_of_mem_orthogonal hx,
      Submodule.orthogonalProjectionOnto_orthogonal]
    simp [show u 0 = 0 from map_zero (toLIE u), Submodule.starProjection_apply,
      Submodule.orthogonalProjectionOnto_apply_of_mem_orthogonal hx]
  have fn (x : H) : ‖f x‖ = ‖x‖ := by
    have h := norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero
      (u (E.orthogonalProjectionOnto x) : H) (Eᗮ.orthogonalProjectionOnto x : H)
      ((Eᗮ.orthogonalProjectionOnto x).property _ (u _).property)
    rw [← fe, ← sq, ← sq, ← sq] at h
    change ‖f x‖ ^ 2 = ‖u (E.orthogonalProjectionOnto x)‖ ^ 2 +
      ‖Eᗮ.orthogonalProjectionOnto x‖ ^ 2 at h
    rw [norm_apply, ← Submodule.norm_sq_eq_add_norm_sq_projection] at h
    exact (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp h
  have fs : Function.Surjective f := by
    intro y
    refine ⟨((u⁻¹ (E.orthogonalProjectionOnto y) : E) : H) + (y - E.starProjection y), ?_⟩
    rw [map_add, fE, apply_inv_self, fO _ (Submodule.sub_starProjection_mem_orthogonal y),
      Submodule.starProjection_apply, add_sub_cancel]
  let e : H →ₗᵢ[ℂ] H := ⟨f, fn⟩
  exact ⟨LinearIsometryEquiv.ofSurjective e fs, fE, fO⟩

/-- Match two frames by a unitary in a finite-dimensional ambient space. -/
theorem match_finite {W : Type} [NormedAddCommGroup W] [InnerProductSpace ℂ W]
    (f g : W →ₗᵢ[ℂ] V) : ∃ u : UnitarySOT V, ∀ x, u (f x) = g x := by
  let e := g.comp f.equivRange.symm.toLinearIsometry
  refine ⟨unitaryOfEmb e.extend, fun x => ?_⟩
  change e.extend (f.equivRange x) = g x
  rw [LinearIsometry.extend_apply]
  simp only [LinearIsometry.coe_comp, LinearIsometryEquiv.coe_toLinearIsometry,
      Function.comp_apply, LinearIsometryEquiv.symm_apply_apply, e]

/-- Match two finite-dimensional frames in an arbitrary ambient space. -/
theorem match_frames (f g : V →ₗᵢ[ℂ] H) : ∃ u : UnitarySOT H, ∀ x, u (f x) = g x := by
  let E := LinearMap.range f.toLinearMap ⊔ LinearMap.range g.toLinearMap
  let F : V →ₗᵢ[ℂ] E :=
    ⟨f.toLinearMap.codRestrict E fun x =>
      (show LinearMap.range f.toLinearMap ≤ E from le_sup_left) (LinearMap.mem_range_self _ x),
      f.norm_map⟩
  let G : V →ₗᵢ[ℂ] E :=
    ⟨g.toLinearMap.codRestrict E fun x =>
      (show LinearMap.range g.toLinearMap ≤ E from le_sup_right) (LinearMap.mem_range_self _ x),
      g.norm_map⟩
  obtain ⟨u, hu⟩ := match_finite F G
  obtain ⟨v, hv, _⟩ := extend_unitary E u
  exact ⟨v, fun x => (hv (F x)).trans (congrArg Subtype.val (hu x))⟩

/-- An infinite orthonormal sequence supplies isometric copies of each finite-dimensional
complex inner product space. -/
theorem embed_finite {b : ℕ → H} (hb : Orthonormal ℂ b) (V : Type)
    [NormedAddCommGroup V] [InnerProductSpace ℂ V] [FiniteDimensional ℂ V] :
    Nonempty (V →ₗᵢ[ℂ] H) := by
  let a := (stdOrthonormalBasis ℂ V).toBasis
  let F := a.constr ℂ (fun i => b i.val)
  have ha : Orthonormal ℂ a := by
    simp only [OrthonormalBasis.coe_toBasis, OrthonormalBasis.orthonormal, a]
  have hf : Orthonormal ℂ (F ∘ a) := by
    rw [show F ∘ a = b ∘ Fin.val by funext i; exact a.constr_basis _ _ i]
    exact hb.comp _ Fin.val_injective
  exact ⟨F.isometryOfOrthonormal ha hf⟩

variable {n : ℕ}

omit [FiniteDimensional ℂ V] in
private theorem scaled_norm (n : ℕ) (x : V) :
    ‖((Real.sqrt n : ℂ)⁻¹) • x‖ ^ 2 = ‖x‖ ^ 2 / n := by
  rw [norm_smul, mul_pow, norm_inv, Complex.norm_real, Real.norm_eq_abs, inv_pow,
    sq_abs, Real.sq_sqrt (by positivity), div_eq_inv_mul]

private def frames (hn : 0 < n) (z : Fin n → UnitarySOT V) :
    V →ₗᵢ[ℂ] PiLp 2 (fun _ : Fin n => V) where
  toFun v := WithLp.toLp 2 fun i => ((Real.sqrt n : ℂ)⁻¹) • ((z i)⁻¹ v)
  map_add' x y := by
    ext i
    change (Real.sqrt n : ℂ)⁻¹ • (toLIE (z i)⁻¹ (x + y)) = _ + _
    rw [map_add, smul_add]
    rfl
  map_smul' a x := by
    ext i
    change (Real.sqrt n : ℂ)⁻¹ • (toLIE (z i)⁻¹ (a • x)) = a • _
    rw [map_smul, smul_comm]
    rfl
  norm_map' x := by
    apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
    rw [PiLp.norm_sq_eq_of_L2]
    change (∑ i, ‖(Real.sqrt n : ℂ)⁻¹ • ((z i)⁻¹ x)‖ ^ 2) = _
    simp only [scaled_norm n, norm_apply]
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
        mul_div_cancel₀ _ (show (n : ℝ) ≠ 0 by positivity)]

omit [FiniteDimensional ℂ V] in
private theorem frames_dist (hn : 0 < n) (z w : Fin n → UnitarySOT V) (x : V) :
    dist (frames hn z x) (frames hn w x) ^ 2 =
      (∑ i, dist ((z i)⁻¹ x) ((w i)⁻¹ x) ^ 2) / n := by
  rw [dist_eq_norm, PiLp.norm_sq_eq_of_L2, Finset.sum_div]
  refine Finset.sum_congr rfl fun i _ => ?_
  change ‖(Real.sqrt n : ℂ)⁻¹ • ((z i)⁻¹ x) - (Real.sqrt n : ℂ)⁻¹ • ((w i)⁻¹ x)‖ ^ 2 = _
  rw [← smul_sub, scaled_norm n, dist_eq_norm]

omit [FiniteDimensional ℂ V] in
private theorem frames_shift (hn : 0 < n) (z : Fin n → UnitarySOT V)
    (a : UnitarySOT V) (x : V) :
    frames hn ((fun _ => a) * z) x = frames hn z (a⁻¹ x) := by
  ext i
  simp only [frames, Pi.mul_apply, mul_inv_rev, UnitarySOT.mul_apply, LinearIsometry.coe_mk,
      LinearMap.coe_mk, AddHom.coe_mk]

omit [FiniteDimensional ℂ V] in
private theorem frames_cost (hn : 0 < n) (x : V) (z : Fin n → UnitarySOT V) (i : Fin n)
    (v w : Fin n → UnitarySOT V) (hvw : ∀ j, j ≠ i → v j = w j) :
    dist (frames hn v x) (frames hn z x) ^ 2 ≤
      dist (frames hn w x) (frames hn z x) ^ 2 + (2 * ‖x‖) ^ 2 / n := by
  rw [frames_dist, frames_dist, ← add_div]
  apply div_le_div_of_nonneg_right _ (by positivity)
  rw [← sub_le_iff_le_add', ← Finset.sum_sub_distrib,
    Finset.sum_eq_single_of_mem i (Finset.mem_univ i)]
  · have h := dist_le_norm_add_norm ((v i)⁻¹ x) ((z i)⁻¹ x)
    rw [norm_apply, norm_apply, ← two_mul] at h
    exact (sub_le_self _ (sq_nonneg _)).trans (pow_le_pow_left₀ dist_nonneg h _)
  · intro j _ hji
    simp only [hvw _ hji, sub_self]

/-- A compact group product supplies a family of unitaries whose inverse evaluation on a
finite-dimensional subspace is a normalized diagonal frame. We retain the squared-distance
estimates and the effect of diagonal left translation. -/
theorem block_family {b : ℕ → H} (hb : Orthonormal ℂ b) (E : Submodule ℂ H)
    [FiniteDimensional ℂ E] (hn : 0 < n) :
    ∃ k : (Fin n → UnitarySOT E) → UnitarySOT H,
      (∀ (z : Fin n → UnitarySOT E) (a : UnitarySOT E) (x : E),
        (k ((fun _ => a) * z))⁻¹ x = (k z)⁻¹ (a⁻¹ x)) ∧
      (∀ (x : E) z, Continuous fun w => dist ((k w)⁻¹ x) ((k z)⁻¹ x) ^ 2) ∧
      ∀ (x : E) z (i : Fin n) v w, (∀ j, j ≠ i → v j = w j) →
        dist ((k v)⁻¹ x) ((k z)⁻¹ x) ^ 2 ≤
          dist ((k w)⁻¹ x) ((k z)⁻¹ x) ^ 2 + (2 * ‖x‖) ^ 2 / n := by
  obtain ⟨e⟩ := embed_finite hb (PiLp 2 (fun _ : Fin n => E))
  choose g hg using fun z => match_frames E.subtypeₗᵢ (e.comp (frames hn z))
  change ∀ z (x : E), g z x = e (frames hn z x) at hg
  refine ⟨fun z => (g z)⁻¹, ?_, ?_, ?_⟩
  · intro z a x
    simp only [inv_inv, hg, frames_shift]
  · intro x z
    simp only [inv_inv, hg, LinearIsometry.dist_map, frames_dist]
    refine (continuous_finsetSum _ fun i _ => ?_).div_const _
    exact (((continuous_eval_const x).comp (continuous_apply i).inv).dist continuous_const).pow _
  · intro x z i v w h
    simpa only [inv_inv, hg, LinearIsometry.dist_map] using frames_cost hn x z i v w h

end TopologyByExample.OpenProblems.Solutions.PestovUnitary

end
end
end _Consolidated_003

-- Source: UnitaryTransversals/Geometry.lean
section _Consolidated_004

/-!
# Finitely many reflections test every unitary

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open scoped InnerProductSpace
open TopologyByExample.OpenProblems.Solutions.IsometryGroups
namespace TopologyByExample.OpenProblems.Solutions.UnitaryTransversals
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
/-- The unitary which negates the given line and fixes its orthogonal complement. -/
noncomputable def flip (v : H) : UnitarySOT H := (ℂ ∙ v)ᗮ.reflection
lemma flip_sq (v : H) : flip v * flip v = 1 := Submodule.reflection_mul_reflection _
lemma flip_dist {w : H} (hw : ‖w‖ = 1) (x : H) :
    dist (flip w x) x = 2 * ‖inner ℂ w x‖ := by
  change dist ((ℂ ∙ w)ᗮ.reflection x) x = _
  rw [Submodule.reflection_orthogonal_apply, Submodule.reflection_singleton_apply,hw]
  norm_num only [RCLike.ofReal_one, one_pow, div_one, dist_eq_norm]
  rw [show -(2 • (inner ℂ w x) • w - x) - x = -(2 • (inner ℂ w x) • w) by abel, norm_neg,
    ← Nat.cast_smul_eq_nsmul ℂ, norm_smul,norm_smul,hw]
  norm_num

/-- Reflection commutators are close to the identity when both vector coefficients are small. -/
lemma comm_test {w : H} (hw : ‖w‖ = 1) (g : UnitarySOT H) (v : H) :
    dist ((flip w * g * flip w * g⁻¹) v) v ≤
      2 * ‖inner ℂ w (g⁻¹ v)‖ + 2 * ‖inner ℂ w v‖ := by
  let s := flip w
  change dist (s (g (s (g⁻¹ v)))) v ≤ _
  calc
    _ ≤ dist (s (g (s (g⁻¹ v)))) (s v) + dist (s v) v := dist_triangle _ _ _
    _ = _ := by
      rw [UnitarySOT.dist_apply, ← UnitarySOT.apply_inv_self g v,UnitarySOT.dist_apply,
        UnitarySOT.inv_apply_self, UnitarySOT.apply_inv_self]
      rw [flip_dist hw,flip_dist hw]

/-- Uniformly in g, some member of a fixed finite family of reflections has a commutator
with g moving all the test vectors by less than r. -/
lemma finite_reflection_tests (b : ℕ → H) (hb : Orthonormal ℂ b) (F : Finset H)
    {r : ℝ} (hr : 0 < r) : ∃ N : ℕ, ∀ g : UnitarySOT H, ∃ i : Fin N,
      ∀ v ∈ F, dist ((flip (b i) * g * flip (b i) * g⁻¹) v) v < r := by
  classical
  let c := r / 4
  have hc : 0 < c := by dsimp only [c]; positivity
  obtain ⟨N,hN⟩ := exists_nat_gt ((2 * ∑ v ∈ F, ‖v‖^2) / c^2)
  refine ⟨N, fun g => ?_⟩
  let q (i : ℕ) (v : H) := ‖inner ℂ (b i) v‖^2 + ‖inner ℂ (b i) (g⁻¹ v)‖^2
  have hs : ∑ i ∈ Finset.range N, ∑ v ∈ F, q i v ≤ 2 * ∑ v ∈ F, ‖v‖^2 := by
    rw [Finset.sum_comm,Finset.mul_sum]
    apply Finset.sum_le_sum
    intro v _
    rw [show (∑ i ∈ Finset.range N, q i v) =
      (∑ i ∈ Finset.range N, ‖inner ℂ (b i) v‖^2) +
      ∑ i ∈ Finset.range N, ‖inner ℂ (b i) (g⁻¹ v)‖^2 from Finset.sum_add_distrib]
    have ha := hb.sum_inner_products_le (s := Finset.range N) v
    have ha' := hb.sum_inner_products_le (s := Finset.range N) (g⁻¹ v)
    rw [UnitarySOT.norm_apply] at ha'
    linarith
  have hex : ∃ i ∈ Finset.range N, ∑ v ∈ F, q i v < c^2 := by
    by_contra! h
    have h' := Finset.sum_le_sum (s := Finset.range N) h
    simp only [Finset.sum_const,Finset.card_range,nsmul_eq_mul] at h'
    linarith [(div_lt_iff₀ (sq_pos_of_pos hc)).mp hN]
  obtain ⟨i,hi,he⟩ := hex
  refine ⟨⟨i,Finset.mem_range.mp hi⟩,fun v hv => (comm_test (hb.1 i) g v).trans_lt ?_⟩
  have hq : q i v < c^2 :=
    (Finset.single_le_sum (f := q i) (fun j _ => by dsimp only [q]; positivity) hv).trans_lt he
  dsimp only [q] at hq
  have a : ‖inner ℂ (b i) v‖ < c := by nlinarith [sq_nonneg ‖inner ℂ (b i) (g⁻¹ v)‖]
  have a' : ‖inner ℂ (b i) (g⁻¹ v)‖ < c := by nlinarith [sq_nonneg ‖inner ℂ (b i) v‖]
  dsimp only [c] at a a'
  linarith

end TopologyByExample.OpenProblems.Solutions.UnitaryTransversals

end
end _Consolidated_004

-- Source: UnitaryTransversals/Neighborhoods.lean
section _Consolidated_005

/-!
# Separation by finite evaluation tests

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.IsometryGroups
namespace TopologyByExample.OpenProblems.Solutions.UnitaryTransversals
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]

/-- Transversality to the strong operator topology isolates the identity by a single
neighborhood intersected with finitely many vector tests. -/
theorem isolate (t' : TopologicalSpace (UnitarySOT H))
    (ht : (UnitarySOT.instTopologicalSpace H) ⊓ t' = ⊥) :
    ∃ (W : Set (UnitarySOT H)), W ∈ @nhds _ t' 1 ∧ ∃ (F : Finset H) (r : ℝ), 0 < r ∧
      ∀ g ∈ W, (∀ v ∈ F, dist (g v) v < r) → g = 1 := by
  classical
  have h : ({1} : Set (UnitarySOT H)) ∈ (@nhds _ (UnitarySOT.instTopologicalSpace H) 1) ⊓
      (@nhds _ t' 1) := by
    rw [← nhds_inf, ht]
    exact (@IsOpen.mem_nhds _ ⊥ 1 {1} trivial rfl)
  obtain ⟨B,hB,W,hW,hsub⟩ := Filter.mem_inf_iff_superset.mp h
  change B ∈ @nhds _ (TopologicalSpace.induced (fun g : UnitarySOT H => (g : H → H)) _) 1 at hB
  obtain ⟨J,hJ,hJB⟩ := (mem_nhds_induced _ _ _).mp hB
  rw [nhds_pi] at hJ
  obtain ⟨F,S,hS,hs⟩ := Filter.mem_pi'.mp hJ
  choose ρ hρ hball using fun v => Metric.mem_nhds_iff.mp (hS v)
  let r := (insert (1 : ℝ) (F.image ρ)).inf' (Finset.insert_nonempty ..) id
  refine ⟨W,hW,F,r,?_,?_⟩
  · apply (Finset.lt_inf'_iff _).mpr
    intro b hb
    rcases Finset.mem_insert.mp hb with rfl|hb
    · exact zero_lt_one
    · obtain ⟨v,_,rfl⟩ := Finset.mem_image.mp hb
      exact hρ v
  · intro g hg hgv
    apply hsub ⟨hJB (hs ?_),hg⟩
    intro v hv
    apply hball v
    exact (hgv v hv).trans_le (Finset.inf'_le _ (Finset.mem_insert_of_mem
      (Finset.mem_image_of_mem _ hv)))

/-- A group neighborhood covered by finitely many closed subgroups makes one of them open. -/
theorem open_of_finite_cover {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    {ι : Type*} [Finite ι] (K : ι → Subgroup G) (hK : ∀ i, IsClosed (K i : Set G))
    (hn : (⋃ i, (K i : Set G)) ∈ 𝓝 1) : ∃ i, IsOpen (K i : Set G) := by
  classical
  by_contra! hno
  have hE (i : ι) : interior (K i : Set G) = ∅ := by
    apply Set.not_nonempty_iff_eq_empty.mp
    rintro ⟨z,hz⟩
    exact hno i ((K i).isOpen_of_mem_nhds (mem_interior_iff_mem_nhds.mp hz))
  have hd (i : ι) : Dense (K i : Set G)ᶜ := by
    rw [dense_iff_closure_eq, closure_compl, hE, compl_empty]
  have hI : Dense (⋂ i, (K i : Set G)ᶜ) := by
    rw [← sInter_range]
    apply (Set.finite_range _).dense_sInter
    · rintro _ ⟨i,rfl⟩; exact (hK i).isOpen_compl
    · rintro _ ⟨i,rfl⟩; exact hd i
  obtain ⟨x,hx,he⟩ := hI.inter_open_nonempty _ isOpen_interior
    ⟨1, mem_interior_iff_mem_nhds.mpr hn⟩
  obtain ⟨i,hi⟩ := mem_iUnion.mp (interior_subset hx)
  exact mem_iInter.mp he i hi

end TopologyByExample.OpenProblems.Solutions.UnitaryTransversals

end
end _Consolidated_005

-- Source: AbelianZariski.lean
section _Consolidated_006

/-!
# Simultaneously realizing Zariski closures in abelian groups

Dikranjan and Shakhmatov's Problem 44 in *Open Problems in Topology II* asks whether one
precompact Hausdorff group topology can realize the algebraic closures of every member of
a family of size less than the cardinality of the power set of the group. In the additive
group of the reals every infinite subset is Zariski dense. Taking all subsets of a fixed
countable infinite set gives a family small enough for the question but too large for
any Hausdorff topology to realize the required closures.

This formalization was developed with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function TopologyByExample.GroupTopologies
open scoped Cardinal
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Solutions.AbelianZariski

/-- Every word with one variable over a commutative group has the form `c * x ^ n`. -/
theorem exists_const_mul_zpow {G : Type*} [CommGroup G] (w : List (G ⊕ Bool)) :
    ∃ (c : G) (n : ℤ), ∀ x, evalWord w x = c * x ^ n := by
  induction w with
  | nil => exact ⟨1, 0, by simp only [evalWord_nil, zpow_ofNat, pow_zero, mul_one, implies_true]⟩
  | cons l w ih =>
    obtain ⟨c, n, h⟩ := ih
    cases l with
    | inl a => exact ⟨a * c, n, by simp [h, mul_assoc]⟩
    | inr b =>
      cases b
      · refine ⟨c, n + (-1), fun x => ?_⟩
        simp only [evalWord_cons, wordLetter_inr_false, h, zpow_add, zpow_neg_one]
        ac_rfl
      · refine ⟨c, n + 1, fun x => ?_⟩
        simp only [evalWord_cons, wordLetter_inr_true, h, zpow_add, zpow_one]
        ac_rfl

/-- If every proper word zero set meets an infinite set in finitely many points, that set
is Zariski dense. -/
theorem algebraic_eq_univ_of_finite_inter {G : Type} [Group G] {A : Set G} (hA : A.Infinite)
    (h : ∀ w : List (G ⊕ Bool), elementarySet w = univ ∨ (A ∩ elementarySet w).Finite)
    {F : Set G} (hAF : A ⊆ F) (hF : IsAlgebraicSet F) : F = univ := by
  classical
  obtain ⟨𝓕, rfl⟩ := hF
  change A ⊆ ⋂ S ∈ 𝓕, ⋃ w ∈ S, elementarySet w at hAF
  change (⋂ S ∈ 𝓕, ⋃ w ∈ S, elementarySet w) = univ
  apply eq_univ_of_forall
  intro x
  simp only [mem_iInter, mem_iUnion]
  intro S hS
  by_contra! hn
  have hfin : (⋃ w ∈ (↑S : Set _), A ∩ elementarySet w).Finite := by
    apply S.finite_toSet.biUnion
    intro w hw
    exact (h w).resolve_left fun he => hn w hw (he ▸ mem_univ x)
  apply hA
  apply hfin.subset
  intro y hy
  obtain ⟨w, hw, hwy⟩ := mem_iUnion₂.mp (mem_iInter₂.mp (hAF hy) S hS)
  exact mem_iUnion₂.mpr ⟨w, hw, hy, hwy⟩

private abbrev R := Multiplicative ℝ

private theorem algebraic_eq_univ {A F : Set R} (hA : A.Infinite) (hAF : A ⊆ F)
    (hF : IsAlgebraicSet F) : F = univ := by
  apply algebraic_eq_univ_of_finite_inter hA _ hAF hF
  intro w
  obtain ⟨c, n, h⟩ := exists_const_mul_zpow w
  by_cases hn : n = 0
  · by_cases hc : c = 1
    · left
      exact eq_univ_of_forall fun x => by simpa only [elementarySet, h, hn, zpow_ofNat, pow_zero,
          mul_one, mem_ofPred_eq] using hc
    · right
      have hz : elementarySet w = ∅ := by ext x; simp only [elementarySet, h, hn, zpow_ofNat,
          pow_zero, mul_one, hc, ofPred_false, mem_empty_iff_false]
      simp only [hz, empty_subset, inf_of_le_right, finite_empty]
  · right
    apply Set.Subsingleton.finite
    intro x hx y hy
    have hx' : c * x ^ n = 1 := (h x).symm.trans hx.2
    have hy' : c * y ^ n = 1 := (h y).symm.trans hy.2
    have he := mul_left_cancel (hx'.trans hy'.symm)
    change (n • x.toAdd : ℝ) = n • y.toAdd at he
    simpa only [zsmul_eq_mul, mul_eq_mul_left_iff, EmbeddingLike.apply_eq_iff_eq,
        (Int.cast_ne_zero.mpr hn : (n : ℝ) ≠ 0), or_false] using he

/-- No Hausdorff topology can make the images of all infinite subsets of a single injection
from the natural numbers dense in a nontrivial space. -/
private theorem not_all_dense {X : Type} [TopologicalSpace X] [T2Space X]
    (e : ℕ → X) (he : Injective e)
    (h : ∀ B : Set ℕ, B.Infinite → closure (e '' B) = univ) : False := by
  obtain ⟨U, V, hU, hV, hu, hv, hdis⟩ := t2_separation (he.ne (by decide : 0 ≠ 1))
  have hf (W : Set X) (hW : IsOpen W) (hw : W.Nonempty) : {n | e n ∉ W}.Finite := by
    by_contra hinf
    have hsub : e '' {n | e n ∉ W} ⊆ Wᶜ := by rintro _ ⟨n, hn, rfl⟩; exact hn
    have hc := closure_minimal hsub hW.isClosed_compl
    rw [h _ hinf] at hc
    exact (hc (mem_univ hw.choose)) hw.choose_spec
  apply infinite_univ (α := ℕ)
  apply ((hf U hU ⟨_, hu⟩).union (hf V hV ⟨_, hv⟩)).subset
  intro n _
  by_cases hn : e n ∈ U
  · exact Or.inr fun hn' => Set.disjoint_left.mp hdis hn hn'
  · exact Or.inl hn

/-- Dikranjan–Shakhmatov Problem 44 (TBE-OP-3574) has a negative answer. -/
theorem not_realising_abelian_zariski_closures_large_family :
    ¬ DikranjanShakhmatovRealisingAbelianZariskiClosuresLargeFamily := by
  intro h
  let e : ℕ → R := fun n => Multiplicative.ofAdd (n : ℝ)
  have he : Injective e := by
    intro m n hmn
    exact Nat.cast_injective (R := ℝ) hmn
  let f : Set ℕ → Set R := (e '' ·)
  have hR : #R = 𝔠 := Cardinal.mk_real
  obtain ⟨t, _, ht, hcl⟩ := h R (hR ▸ (Cardinal.cantor 𝔠).le) (range f) (by
    rw [hR]
    exact (Cardinal.mk_range_le.trans_eq Cardinal.mk_set_nat).trans_lt (Cardinal.cantor 𝔠))
  let := t
  let := ht
  apply not_all_dense e he
  intro B hB
  rw [hcl _ ⟨B, rfl⟩]
  apply eq_univ_of_forall
  intro x F hF
  exact algebraic_eq_univ (hB.image he.injOn) hF.1 hF.2 ▸ mem_univ x

end TopologyByExample.OpenProblems.Solutions.AbelianZariski

end
end _Consolidated_006

-- Source: ReflexiveRepresentability/GNSRep.lean
section _Consolidated_007

/-!
# Groups embedded by a positive definite function are reflexively representable

Let `G` be an abelian topological group and `φ` a continuous positive definite function on `G`
whose GNS map `x ↦ gnsVec φ x` is a topological embedding. Then the translation representation
on the GNS Hilbert space is a topological embedding of `G` into the linear isometry group with
the strong operator topology, so `G` is reflexively representable.

## Main results

* `isReflexivelyRep_of_posDefFun`

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Function NormedSpace
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.ReflexiveRepresentability

variable {G : Type} [AddCommGroup G] (φ : PosDefFun G)

/-- The GNS representation, as a map to the surjective linear isometries. -/
noncomputable def gnsLinIsoOp (g : Multiplicative G) : LinIsoOp (GNSSpace φ) :=
  ⟨gnsRep φ g.toAdd, fun x y => map_add _ x y, fun c x => map_smul _ c x,
    ⟨fun x y hxy => by
      have := congrArg (gnsRep φ (-g.toAdd)) hxy
      simpa only [← gnsRep_add_apply, neg_add_cancel, gnsRep_zero_apply] using this,
    fun x => ⟨gnsRep φ (-g.toAdd) x, by rw [← gnsRep_add_apply, add_neg_cancel,
      gnsRep_zero_apply]⟩⟩,
    norm_gnsRep_apply φ _⟩

/-- A group whose topology is induced by the GNS map of a continuous positive definite function
is reflexively representable. -/
theorem isReflexivelyRep_of_posDefFun [TopologicalSpace G] [IsTopologicalAddGroup G] [T0Space G]
    (hφ : Continuous φ.toFun) (hind : IsInducing (gnsVec φ)) :
    IsReflexivelyRep (Multiplicative G) := by
  have hcont : Continuous (gnsLinIsoOp φ) := by
    refine Continuous.subtype_mk (continuous_pi fun v => ?_) _
    exact (continuous_gnsRep_apply φ hφ v).comp continuous_toAdd
  have hcomp : (fun g : Multiplicative G => gnsVec φ g.toAdd) =
      (fun T : LinIsoOp (GNSSpace φ) => T.val (gnsVec φ 0)) ∘ gnsLinIsoOp φ := by
    ext g
    simp only [comp_apply, gnsLinIsoOp, gnsRep_gnsVec, zero_add]
  have hind' : IsInducing (fun g : Multiplicative G => gnsVec φ g.toAdd) :=
    hind.comp (Homeomorph.ofAdd.symm.isInducing)
  have hindh : IsInducing (gnsLinIsoOp φ) := by
    rw [hcomp] at hind'
    exact IsInducing.of_comp hcont ((continuous_apply _).comp continuous_subtypeVal) hind'
  have : T0Space (Multiplicative G) := inferInstanceAs (T0Space G)
  refine ⟨GNSSpace φ, inferInstance, inferInstance, gnsLinIsoOp φ,
    ⟨inferInstance, fun Φ => ?_⟩, ⟨hcont, fun v => gnsRep_zero_apply φ v,
      fun g₁ g₂ v => gnsRep_add_apply φ _ _ v⟩, ⟨hindh, hindh.injective⟩⟩
  obtain ⟨v, hv⟩ := inclusionInDoubleDual_surjective_of_completeSpace (E := GNSSpace φ) Φ
  exact ⟨v, fun ψ => by rw [← hv]; rfl⟩

end TopologyByExample.ReflexiveRepresentability

end
end _Consolidated_007

-- Source: TbeOp0464/Comm.lean
section _Consolidated_008

/-!
# Supported commutators on the quaternionic sphere

A unit quaternion with positive real part is the product of two commutators. The second
factor is its normalized projection onto the complex plane spanned by `1` and `i`.
The first factor has vanishing `i` coordinate. Both factors vary continuously and equal
`1` at `1`. Using a cutoff on the sphere to localize the constant entries of the
commutators, we show that a representation kills small maps supported in a good open set.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0464

open Set Metric Opit2Ch38To55
open scoped Quaternion Topology unitInterval

/-- The quaternionic unit `i`. -/
private def axisI : ThreeSphere :=
  ⟨⟨0, 1, 0, 0⟩, by
    rw [mem_sphere_zero_iff_norm, norm_eq_sqrt_real_inner, Quaternion.inner_self,
      Quaternion.normSq_def']
    norm_num⟩

/-- The quaternionic unit `j`. -/
private def axisJ : ThreeSphere :=
  ⟨⟨0, 0, 1, 0⟩, by
    rw [mem_sphere_zero_iff_norm, norm_eq_sqrt_real_inner, Quaternion.inner_self,
      Quaternion.normSq_def']
    norm_num⟩

/-- Projection onto the `1,i` plane. -/
private def plane (q : ℍ) : ℍ := ⟨q.re, q.imI, 0, 0⟩

private lemma continuous_plane : Continuous plane := by
  have he : plane = fun q : ℍ ↦ q.re • (1 : ℍ) + q.imI • (axisI : ℍ) := by
    funext q
    apply Quaternion.ext <;> simp [plane, axisI]
  rw [he]
  exact (Quaternion.continuous_re.smul continuous_const).add
    (Quaternion.continuous_imI.smul continuous_const)

/-- The normalized complex factor in the decomposition. -/
private def phase (q : ℍ) : ℍ := NormedSpace.normalize (plane q)

private lemma phase_one : phase 1 = 1 :=
  NormedSpace.normalize_eq_self_of_norm_eq_one norm_one

private lemma nonzero_of_pos {q : ℍ} (hq : 0 < q.re) : q ≠ 0 := by
  rintro rfl
  exact lt_irrefl _ hq

private lemma norm_phase {q : ℍ} (hq : 0 < q.re) : ‖phase q‖ = 1 :=
  NormedSpace.norm_normalize (nonzero_of_pos (q := plane q) hq)

private lemma pos_normalize {q : ℍ} (hq : 0 < q.re) :
    0 < (NormedSpace.normalize q).re :=
  mul_pos (inv_pos.mpr (norm_pos_iff.mpr (nonzero_of_pos hq))) hq

private lemma pos_residual {q : ℍ} (hq : 0 < q.re) : 0 < (q * star (phase q)).re := by
  have hp := norm_pos_iff.mpr (nonzero_of_pos (q := plane q) hq)
  rw [phase, NormedSpace.normalize, Quaternion.star_smul, mul_smul_comm, Quaternion.re_smul,
    smul_eq_mul]
  apply mul_pos (inv_pos.mpr hp)
  simp only [plane, QuaternionAlgebra.star_mk, zero_mul, add_zero, neg_zero, Quaternion.re_mul,
      mul_neg, sub_neg_eq_add, mul_zero, sub_zero]
  nlinarith [sq_nonneg q.imI, sq_pos_of_pos hq]

private lemma residual_axis (q : ℍ) :
    q * star (phase q) * (axisI : ℍ) = (axisI : ℍ) * star (q * star (phase q)) := by
  have he : (q * star (phase q)).imI = 0 := by
    simp only [phase, NormedSpace.normalize, plane, QuaternionAlgebra.smul_mk, smul_eq_mul,
        mul_zero, QuaternionAlgebra.star_mk, zero_mul, add_zero, neg_zero, Quaternion.imI_mul,
        mul_neg, sub_zero]
    ring
  generalize q * star (phase q) = a at *
  apply Quaternion.ext <;> simp [axisI, he]

private lemma phase_axis (q : ℍ) :
    phase q * (axisJ : ℍ) = (axisJ : ℍ) * star (phase q) := by
  have he : (phase q).imJ = 0 := by simp only [phase, NormedSpace.normalize, plane,
      QuaternionAlgebra.smul_mk, smul_eq_mul, mul_zero]
  generalize phase q = b at *
  apply Quaternion.ext <;> simp [axisJ, he]

private lemma star_mul_of_norm {q : ℍ} (hq : ‖q‖ = 1) : star q * q = 1 := by
  rw [Quaternion.star_mul_self, Quaternion.normSq_eq_norm_mul_self, hq]
  simp only [mul_one, Quaternion.coe_one]

/-- A normalized bisector gives the required commutator whenever conjugation by `y`
acts on `q` by inversion. -/
private lemma bisector_mul {q y : ℍ} (hq : ‖q‖ = 1) (hy : q * y = y * star q) :
    NormedSpace.normalize (1 + q) * y = q * (y * NormedSpace.normalize (1 + q)) := by
  rw [NormedSpace.normalize, smul_mul_assoc, mul_smul_comm, mul_smul_comm, ← mul_assoc]
  congr 1
  rw [add_mul, one_mul, mul_add, mul_one, hy, mul_assoc, star_mul_of_norm hq, mul_one, add_comm]

private lemma continuous_normalize_of_pos {f : ThreeSphere → ℍ} (hf : Continuous f)
    (h : ∀ x, 0 < (f x).re) : Continuous fun x ↦ NormedSpace.normalize (f x) :=
  (hf.norm.inv₀ fun x ↦ norm_ne_zero_iff.mpr (nonzero_of_pos (h x))).smul hf

/-- Change a constant axis into a supported map, retaining its value on a closed subset. -/
private lemma supported_axis {s U : Set ThreeSphere} (hs : IsClosed s) (hU : IsOpen U)
    (hsU : s ⊆ U) (y : ThreeSphere) :
    ∃ b : G, Supported b U ∧ ∀ x ∈ s, b.toMap x = y := by
  obtain ⟨f, hf₀, hf₁, hI⟩ := exists_continuous_zero_one_of_isClosed hU.isClosed_compl hs
    (disjoint_compl_left_iff_subset.mpr hsU)
  let t : C(ThreeSphere, I) := ⟨fun x ↦ ⟨f x, hI x⟩, f.continuous.subtype_mk _⟩
  have := CWManifolds.threeSphere_pathConnectedSpace
  let p := PathConnectedSpace.somePath 1 y
  let b : C(ThreeSphere, ThreeSphere) := ⟨fun x ↦ p (t x), p.continuous.comp t.continuous⟩
  have hb : b.Homotopic 1 := by
    refine ⟨{
      toFun := fun z ↦ p (σ z.1 * t z.2)
      continuous_toFun := p.continuous.comp
        ((unitInterval.continuous_symm.comp continuous_fst).mul (t.continuous.comp continuous_snd))
      map_zero_left := ?_
      map_one_left := ?_
    }⟩
    · intro x
      simp only [unitInterval.symm_zero, one_mul, ContinuousMap.coe_mk, b]
    · intro x
      simp only [unitInterval.symm_one, zero_mul, Path.source, ContinuousMap.one_apply]
  refine ⟨G.mk b hb, ?_, ?_⟩
  · intro x hx
    change p (t x) = 1
    rw [show t x = 0 from Subtype.ext (hf₀ hx), p.source]
  · intro x hx
    change p (t x) = y
    rw [show t x = 1 from Subtype.ext (hf₁ hx), p.target]

private lemma supported_bisector {s : Set ThreeSphere}
    (f : ThreeSphere → ℍ) (hf : Continuous f) (hp : ∀ x, 0 < (f x).re)
    (hs : ∀ x ∉ s, f x = 1) :
    ∃ a : G, Supported a s ∧ ∀ x, (a.toMap x : ℍ) = NormedSpace.normalize (1 + f x) := by
  have h : ∀ x, 0 < (1 + f x).re := fun x ↦ add_pos zero_lt_one (hp x)
  let a : C(ThreeSphere, ThreeSphere) :=
    ⟨fun x ↦ ⟨NormedSpace.normalize (1 + f x),
      mem_sphere_zero_iff_norm.mpr (NormedSpace.norm_normalize (nonzero_of_pos (h x)))⟩,
      (continuous_normalize_of_pos (continuous_const.add hf) h).subtype_mk _⟩
  have ha : a.Homotopic 1 := by
    apply homotopic_of_ne_neg
    intro x he
    have hr : 0 < (a x : ℍ).re := pos_normalize (h x)
    rw [he] at hr
    change 0 < (-1 : ℍ).re at hr
    norm_num at hr
  refine ⟨G.mk a ha, ?_, fun _ ↦ rfl⟩
  intro x hx
  apply Subtype.ext
  change NormedSpace.normalize (1 + f x) = (1 : ℍ)
  rw [hs x hx, ← two_smul ℝ,
    NormedSpace.normalize_smul_of_pos (by norm_num : (0 : ℝ) < 2)]
  exact NormedSpace.normalize_eq_self_of_norm_eq_one norm_one

/-- A map inverted by a fixed axis is a commutator, with both entries supported in any
open neighborhood of its support. -/
private lemma supported_commutator {s U : Set ThreeSphere} (hs : IsClosed s) (hU : IsOpen U)
    (hsU : s ⊆ U) (y : ThreeSphere) (f : ThreeSphere → ℍ) (hf : Continuous f)
    (hn : ∀ x, ‖f x‖ = 1) (hp : ∀ x, 0 < (f x).re) (hfs : ∀ x ∉ s, f x = 1)
    (hy : ∀ x, f x * (y : ℍ) = (y : ℍ) * star (f x)) :
    ∃ a b : G, Supported a U ∧ Supported b U ∧
      ∀ x, ((a * b * (b * a)⁻¹).toMap x : ℍ) = f x := by
  obtain ⟨a, ha, ha'⟩ := supported_bisector f hf hp hfs
  obtain ⟨b, hb, hb'⟩ := supported_axis hs hU hsU y
  refine ⟨a, b, fun x hx ↦ ha x (mt (@hsU x) hx), hb, fun x ↦ ?_⟩
  change (a.toMap x : ℍ) * (b.toMap x : ℍ) * ((b.toMap x * a.toMap x : ThreeSphere) : ℍ)⁻¹ =
    f x
  have he : (a.toMap x : ℍ) * (b.toMap x : ℍ) =
      f x * ((b.toMap x * a.toMap x : ThreeSphere) : ℍ) := by
    rw [unitSphere.coe_mul]
    by_cases hx : x ∈ s
    · rw [hb' x hx, ha' x]
      exact bisector_mul (hn x) (hy x)
    · rw [ha x hx, hfs x hx]
      simp only [unitSphere.coe_one, one_mul, mul_one]
  rw [he, mul_inv_cancel_right₀ (ne_zero_of_mem_unit_sphere (b.toMap x * a.toMap x))]

/-- Every supported map into the open hemisphere about the identity is the product
of two commutators in the supported group. -/
theorem supported_commutator_factorization {U : Set ThreeSphere} (hU : IsOpen U)
    (h : G) (hs : closure {x | h.toMap x ≠ 1} ⊆ U) (hp : ∀ x, 0 < (h.toMap x : ℍ).re) :
    ∃ a b c d : G, Supported a U ∧ Supported b U ∧ Supported c U ∧ Supported d U ∧
      h = a * b * (b * a)⁻¹ * (c * d * (d * c)⁻¹) := by
  let q : ThreeSphere → ℍ := fun x ↦ h.toMap x
  have hq : Continuous q := continuous_subtypeVal.comp h.toMap.continuous
  have hq₁ : ∀ x ∉ closure {x | h.toMap x ≠ 1}, q x = 1 := by
    intro x hx
    have he : h.toMap x = 1 := by
      by_contra hn
      exact hx (subset_closure hn)
    exact congrArg Subtype.val he
  have hph : Continuous (fun x ↦ phase (q x)) :=
    continuous_normalize_of_pos (continuous_plane.comp hq) hp
  obtain ⟨a, b, ha, hb, hab⟩ := supported_commutator isClosed_closure hU hs axisI
    (fun x ↦ q x * star (phase (q x))) (hq.mul hph.star)
    (fun x ↦ by rw [norm_mul, Quaternion.norm_star, norm_phase (hp x)]
                exact (mul_one _).trans (norm_eq_of_mem_sphere (h.toMap x)))
    (fun x ↦ pos_residual (hp x)) (fun x hx ↦ by simp only [hq₁ x hx, phase_one, star_one, mul_one])
    (fun x ↦ residual_axis (q x))
  obtain ⟨c, d, hc, hd, hcd⟩ := supported_commutator isClosed_closure hU hs axisJ
    (fun x ↦ phase (q x)) hph (fun x ↦ norm_phase (hp x))
    (fun x ↦ pos_normalize (q := plane (q x)) (hp x))
    (fun x hx ↦ by rw [hq₁ x hx, phase_one]) (fun x ↦ phase_axis (q x))
  refine ⟨a, b, c, d, ha, hb, hc, hd, G.ext _ _ (fun x ↦ Subtype.ext ?_)⟩
  change q x = ((a * b * (b * a)⁻¹).toMap x : ℍ) * ((c * d * (d * c)⁻¹).toMap x : ℍ)
  rw [hab x, hcd x, mul_assoc, star_mul_of_norm (norm_phase (hp x)), mul_one]

private lemma rep_mul_congr {n : ℕ} (π : FinUnitaryRep G n) {a b c d : G}
    (hab : π.val a = π.val b) (hcd : π.val c = π.val d) :
    π.val (a * c) = π.val (b * d) := by
  apply Subtype.ext
  rw [π.property.2, π.property.2, hab, hcd]

private lemma kills_commutator {n : ℕ} (π : FinUnitaryRep G n) {U : Set ThreeSphere}
    (hgood : Good π U) {a b : G} (ha : Supported a U) (hb : Supported b U) :
    π.val (a * b * (b * a)⁻¹) = π.val 1 := by
  have he := rep_mul_congr π (hgood a b ha hb) (rfl : π.val (b * a)⁻¹ = π.val (b * a)⁻¹)
  rwa [mul_inv_cancel] at he

/-- If the supported elements have commuting images, then every sufficiently small map
whose support is contained in the open set has trivial image. -/
theorem kills_small {n : ℕ} (π : FinUnitaryRep G n) :
    ∃ W ∈ 𝓝 (1 : ThreeSphere), ∀ U : Set ThreeSphere, IsOpen U → Good π U →
      ∀ h : G, closure {x | h.toMap x ≠ 1} ⊆ U → (∀ x, h.toMap x ∈ W) → π.val h = π.val 1 := by
  refine ⟨{q : ThreeSphere | 0 < (q : ℍ).re}, ?_, ?_⟩
  · have hc : Continuous (fun q : ThreeSphere ↦ (q : ℍ).re) :=
      Quaternion.continuous_re.comp continuous_subtypeVal
    exact (isOpen_lt continuous_const hc).mem_nhds
      (show (0 : ℝ) < 1 from zero_lt_one)
  intro U hU hgood h hs hp
  obtain ⟨a, b, c, d, ha, hb, hc, hd, he⟩ := supported_commutator_factorization hU h hs hp
  rw [he]
  simpa using rep_mul_congr π (kills_commutator π hgood ha hb) (kills_commutator π hgood hc hd)

end TopologyByExample.OpenProblems.Solutions.TbeOp0464

end
end _Consolidated_008

-- Source: TbeOp0464/Evaluation.lean
section _Consolidated_009

/-!
# The compact family of quaternionic evaluation representations

Each unit quaternion gives a special unitary matrix. Its first row recovers the quaternion.
Restricting a Chu quasi-representation to the family of two-dimensional evaluations and
retaining the first row therefore recovers a sphere map. This operation is continuous for
the compact-open topologies.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0464

open Opit2Ch38To55

/-- The matrix of the unit quaternion with coordinates `(a,b,c,d)` has first row
`(a + bi, c + di)` and second row `(-c + di, a - bi)`. -/
def quat (x : ThreeSphere) : UnitaryMatrix 2 :=
  ⟨![![⟨x.val.re, x.val.imI⟩, ⟨x.val.imJ, x.val.imK⟩],
      ![⟨-x.val.imJ, x.val.imK⟩, ⟨x.val.re, -x.val.imI⟩]], by
    have h := Quaternion.normSq_eq_norm_mul_self x.val
    rw [Quaternion.normSq_def', norm_eq_of_mem_sphere, one_mul] at h
    intro i j
    fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.sum_univ_two, Complex.star_def] <;> linarith⟩

/-- The quaternionic representation preserves the unit. -/
theorem quat_one : (quat 1).val = matId 2 := by
  funext i j
  fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
    norm_num [quat, matId]

/-- The quaternionic representation preserves multiplication. -/
theorem quat_mul (x y : ThreeSphere) :
    (quat (x * y)).val = matMul (quat x).val (quat y).val := by
  funext i j
  fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
    simp [quat, matMul, Fin.sum_univ_two] <;> ring

private theorem continuous_pair {X : Type} [TopologicalSpace X] {a b : X → ℝ}
    (ha : Continuous a) (hb : Continuous b) : Continuous fun x ↦ (⟨a x, b x⟩ : ℂ) := by
  exact (ha.ofReal.add (hb.ofReal.mul continuous_const)).congr fun x ↦
    Complex.re_add_im (⟨a x, b x⟩ : ℂ)

/-- Continuity of the unitary representation of the sphere. -/
theorem continuous_quat : Continuous quat := by
  have h : Continuous (fun q : ThreeSphere ↦ q.val) := continuous_subtypeVal
  have ha := Quaternion.continuous_re.comp h
  have hb := Quaternion.continuous_imI.comp h
  have hc := Quaternion.continuous_imJ.comp h
  have hd := Quaternion.continuous_imK.comp h
  refine Continuous.subtype_mk (continuous_pi fun i ↦ continuous_pi fun j ↦ ?_) _
  fin_cases i <;> fin_cases j
  · exact continuous_pair ha hb
  · exact continuous_pair hc hd
  · exact continuous_pair hc.neg hd
  · exact continuous_pair ha hb.neg

/-- Reading the first row as a quaternion maps the full unitary group to the unit sphere. -/
def firstRow : C(UnitaryMatrix 2, ThreeSphere) where
  toFun A :=
    ⟨⟨(A.val 0 0).re, (A.val 0 0).im, (A.val 0 1).re, (A.val 0 1).im⟩, by
      rw [mem_sphere_zero_iff_norm]
      apply (sq_eq_sq₀ (norm_nonneg _) zero_le_one).mp
      rw [sq, ← Quaternion.normSq_eq_norm_mul_self, Quaternion.normSq_def']
      have h := congrArg Complex.re (A.property 0 0)
      norm_num [Fin.sum_univ_two, Complex.star_def] at h
      dsimp only [RCLike.star_def, Fin.isValue]
      linarith⟩
  continuous_toFun := by
    let coords : UnitaryMatrix 2 → Fin 4 → ℝ := fun A ↦
      ![(A.val 0 0).re, (A.val 0 0).im, (A.val 0 1).re, (A.val 0 1).im]
    have hc : Continuous coords := by
      apply continuous_pi
      intro i
      have h : ∀ j : Fin 2, Continuous (fun A : UnitaryMatrix 2 ↦ A.val 0 j) :=
        fun j ↦ (continuous_apply j).comp ((continuous_apply 0).comp continuous_subtypeVal)
      fin_cases i
      · exact Complex.continuous_re.comp (h 0)
      · exact Complex.continuous_im.comp (h 0)
      · exact Complex.continuous_re.comp (h 1)
      · exact Complex.continuous_im.comp (h 1)
    exact (Quaternion.linearIsometryEquivTuple.symm.continuous.comp
      ((PiLp.continuous_toLp 2 (fun _ : Fin 4 ↦ ℝ)).comp hc)).subtype_mk _

/-- The first row is a left inverse to the quaternionic representation. -/
@[simp] theorem firstRow_quat (x : ThreeSphere) : firstRow (quat x) = x := rfl

/-- The family of point evaluations into the two-dimensional unitary group. -/
def rho (x : ThreeSphere) : FinUnitaryRep G 2 :=
  ⟨⟨fun g ↦ quat (g.toMap x), continuous_of_discreteTopology⟩,
    quat_one, fun g h ↦ quat_mul (g.toMap x) (h.toMap x)⟩

/-- Evaluation at a sphere point, in matrix coordinates. -/
theorem rho_apply (x : ThreeSphere) (g : G) : (rho x).val g = quat (g.toMap x) := rfl

/-- The compact-open topology for maps out of the discrete group is pointwise. -/
theorem continuous_rho : Continuous rho := by
  have hc : Continuous (fun x : ThreeSphere ↦ fun g : G ↦ quat (g.toMap x)) :=
    continuous_pi fun g ↦ continuous_quat.comp g.toMap.continuous
  exact (ContinuousMap.homeoFnOfDiscrete.symm.continuous.comp hc).subtype_mk _

/-- The family of point evaluations separates the elements of the discrete group. -/
theorem isMAP : IsMAPGroup G := by
  intro g hg
  by_contra! h
  apply hg
  apply G.ext
  intro x
  have he : quat (g.toMap x) = quat 1 := Subtype.ext ((h 2 (rho x)).trans quat_one.symm)
  exact congrArg firstRow he

/-- The sphere map detected by the compact family of evaluation representations. -/
def traceMap : C(ChuQuasiDual G, C(ThreeSphere, ThreeSphere)) where
  toFun p := firstRow.comp ((p.val 2).comp ⟨rho, continuous_rho⟩)
  continuous_toFun :=
    (ContinuousMap.continuous_postcomp firstRow).comp
      ((ContinuousMap.continuous_precomp ⟨rho, continuous_rho⟩).comp
        ((continuous_apply 2).comp continuous_subtypeVal))

/-- Pointwise formula for the sphere map of a quasi-representation. -/
theorem traceMap_apply (p : ChuQuasiDual G) (x : ThreeSphere) :
    traceMap p x = firstRow (p.val 2 (rho x)) := rfl

/-- The sphere map of an evaluation is the null-homotopic map that defines it. -/
theorem traceMap_eval (p : ChuQuasiDual G) (g : G)
    (he : ∀ (n : ℕ) (π : FinUnitaryRep G n), p.val n π = π.val g) :
    traceMap p = g.toMap := by
  ext x : 1
  rw [traceMap_apply, he, rho_apply, firstRow_quat]

/-- The sphere maps that take at least one point to its antipode. -/
def antipodeLocus : Set C(ThreeSphere, ThreeSphere) := {f | ∃ x, f x = -x}

/-- Compactness of the sphere makes the antipode condition closed in the compact-open topology. -/
theorem isClosed_antipodeLocus : IsClosed antipodeLocus := by
  let E := {z : C(ThreeSphere, ThreeSphere) × ThreeSphere | z.1 z.2 = -z.2}
  have hc : IsClosed E := isClosed_eq continuous_eval continuous_snd.neg
  have he : antipodeLocus = Prod.fst '' E := by
    ext f
    constructor
    · rintro ⟨x, hx⟩
      exact ⟨(f, x), hx, rfl⟩
    · rintro ⟨⟨f, x⟩, hx, rfl⟩
      exact ⟨x, hx⟩
  exact he.symm ▸ isClosedMap_fst_of_compactSpace E hc

/-- Every null-homotopic map takes some point to its antipode. Otherwise the identity
would be homotopic to a constant map, contradicting noncontractibility of the sphere. -/
theorem mem_antipodeLocus (g : G) : g.toMap ∈ antipodeLocus := by
  by_contra h
  have hh := homotopic_of_ne_neg g.toMap (ContinuousMap.id ThreeSphere)
    (fun x he ↦ h ⟨x, he⟩)
  exact CWManifolds.threeSphere_not_contractible
    ((contractible_iff_id_nullhomotopic _).mpr ⟨1, hh.symm.trans g.null⟩)

/-- The identity has no antipodal value. -/
theorem id_notMem_antipodeLocus : ContinuousMap.id ThreeSphere ∉ antipodeLocus := by
  rintro ⟨x, hx⟩
  have he : x.val = -x.val := congrArg Subtype.val hx
  have h₀ : x.val = 0 := by
    apply smul_right_injective _ (two_ne_zero : (2 : ℝ) ≠ 0)
    simp only [two_smul ℝ, add_zero]
    exact eq_neg_iff_add_eq_zero.mp he
  have hn := norm_eq_of_mem_sphere x
  rw [h₀, norm_zero] at hn
  exact zero_ne_one hn

/-- A quasi-representation whose trace is the identity cannot be approximated by evaluations. -/
theorem not_dense_of_trace_id (p : ChuQuasiDual G) (hp : traceMap p = ContinuousMap.id _) :
    ¬ Dense {q : ChuQuasiDual G | ∃ g : G, ∀ (n : ℕ) (π : FinUnitaryRep G n),
      q.val n π = π.val g} := by
  intro hd
  have hc := isClosed_antipodeLocus.preimage traceMap.continuous
  have he : traceMap p ∈ antipodeLocus := by
    refine closure_minimal ?_ hc (hd p)
    rintro q ⟨g, hg⟩
    change traceMap q ∈ antipodeLocus
    rw [traceMap_eval q g hg]
    exact mem_antipodeLocus g
  exact id_notMem_antipodeLocus (hp ▸ he)

end TopologyByExample.OpenProblems.Solutions.TbeOp0464

end
end _Consolidated_009

-- Source: TbeOp0464/Locality.lean
section _Consolidated_010

/-!
# Exceptional points of a finite-dimensional representation

Disjoint supports give commuting subgroups. For a fixed representation, each member of a
disjoint family whose image is nonabelian contributes an independent matrix. This bounds
the number of points at which every neighborhood has nonabelian image.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0464

open Set Metric Opit2Ch38To55

variable {n : ℕ}

/-- Points where the representation has nonabelian image on every neighborhood. -/
def exceptional (π : FinUnitaryRep G n) : Set ThreeSphere :=
  {x | ¬ ∃ U : Set ThreeSphere, IsOpen U ∧ x ∈ U ∧ Good π U}

/-- The closed ball fits in an open set on which the representation has abelian image. -/
def Admissible (π : FinUnitaryRep G n) (u : ThreeSphere) (r : ℝ) : Prop :=
  0 < r ∧ r < 1 ∧ ∃ U : Set ThreeSphere, IsOpen U ∧ closedBall u r ⊆ U ∧ Good π U

private theorem supported_commute {U V : Set ThreeSphere} (hd : Disjoint U V) {g h : G}
    (hg : Supported g U) (hh : Supported h V) : g * h = h * g := by
  apply G.ext
  intro x
  by_cases hx : x ∈ U
  · simp only [G.toMap_mul, ContinuousMap.mul_apply, hh x (disjoint_left.mp hd hx), mul_one,
      one_mul]
  · simp only [G.toMap_mul, ContinuousMap.mul_apply, hg x hx, one_mul, mul_one]

private theorem matrix_independent {ι : Type} [Finite ι] (A B : ι → Matrix (Fin n) (Fin n) ℂ)
    (h : ∀ i, A i * B i ≠ B i * A i) (hc : ∀ i j, i ≠ j → A i * B j = B j * A i) :
    LinearIndependent ℂ A := by
  classical
  let := Fintype.ofFinite ι
  refine Fintype.linearIndependent_iff.mpr fun w hw i ↦ ?_
  have he : (∑ j, w j • A j) * B i - B i * (∑ j, w j • A j) = 0 := by simp only [hw, zero_mul,
      mul_zero, sub_self]
  rw [Finset.sum_mul, Finset.mul_sum, ← Finset.sum_sub_distrib, Finset.sum_eq_single i] at he
  · rw [smul_mul_assoc, mul_smul_comm, ← smul_sub] at he
    exact (smul_eq_zero.mp he).resolve_right (sub_ne_zero.mpr (h i))
  · intro j _ hj
    rw [smul_mul_assoc, mul_smul_comm, hc j i hj, sub_self]
  · simp only [Finset.mem_univ, not_true_eq_false, Algebra.smul_mul_assoc, Algebra.mul_smul_comm,
      IsEmpty.forall_iff]

private def mat (π : FinUnitaryRep G n) (g : G) : Matrix (Fin n) (Fin n) ℂ :=
  Matrix.of (π.val g).val

private theorem mat_mul (π : FinUnitaryRep G n) (g h : G) :
    mat π (g * h) = mat π g * mat π h := by
  unfold mat
  rw [π.property.2 g h]
  rfl

/-- Large disjoint families contain a set whose supported subgroup has abelian image. -/
theorem exists_good (π : FinUnitaryRep G n) (s : Finset ThreeSphere)
    (U : ThreeSphere → Set ThreeSphere)
    (hd : (s : Set ThreeSphere).PairwiseDisjoint U)
    (hs : Module.finrank ℂ (Matrix (Fin n) (Fin n) ℂ) < s.card) :
    ∃ x ∈ s, Good π (U x) := by
  classical
  by_contra! h
  have hw (i : s) : ∃ a b : G, Supported a (U i) ∧ Supported b (U i) ∧
      π.val (a * b) ≠ π.val (b * a) := by
    have hi := h i i.property
    unfold Good at hi
    push Not at hi
    exact hi
  choose a b ha hb hn using hw
  have hi : LinearIndependent ℂ (fun i ↦ mat π (a i)) := by
    apply matrix_independent _ (fun j ↦ mat π (b j))
    · intro i he
      rw [← mat_mul, ← mat_mul] at he
      exact hn i (Subtype.ext (Matrix.of.injective he))
    · intro i j hij
      rw [← mat_mul, ← mat_mul,
        supported_commute (hd i.property j.property (fun e ↦ hij (Subtype.ext e))) (ha i) (hb j)]
  exact hs.not_ge (by simpa only [Fintype.card_coe] using hi.fintype_card_le_finrank)

/-- Every representation has only finitely many exceptional points. -/
theorem finite_exceptional (π : FinUnitaryRep G n) : (exceptional π).Finite := by
  by_contra hinf
  obtain ⟨s, hsub, hs⟩ := Set.Infinite.exists_subset_card_eq hinf
    (Module.finrank ℂ (Matrix (Fin n) (Fin n) ℂ) + 1)
  obtain ⟨U, ho, hd⟩ := s.finite_toSet.t2_separation
  obtain ⟨x, hx, hg⟩ := exists_good π s U hd (by rw [hs]; exact Nat.lt_succ_self _)
  exact hsub hx ⟨U x, (ho x).2, (ho x).1, hg⟩

/-- A finite list of forbidden centers leaves some points on the sphere. -/
theorem sphere_infinite : Infinite ThreeSphere := by
  have : Nontrivial ThreeSphere := by
    refine ⟨1, -1, fun h ↦ ?_⟩
    have he : (1 : Quaternion ℝ) = -1 := congrArg Subtype.val h
    have he' := congrArg (fun x : Quaternion ℝ ↦ x.re) he
    norm_num at he'
  have : PathConnectedSpace ThreeSphere := CWManifolds.threeSphere_pathConnectedSpace
  exact PreconnectedSpace.infinite

end TopologyByExample.OpenProblems.Solutions.TbeOp0464

end
end _Consolidated_010

-- Source: Glasner/Bohr.lean
section _Consolidated_011

/-!
# Bohr neighborhoods in a minimally almost periodic monothetic group

Pair the powers of a generator with their values under all characters of the integers.
The closure of this graph contains every pair `(g, 1)`. Otherwise a character of the
compact factor separating a point from the vertical kernel would descend to a nontrivial
continuous character of the original group. Consequently the exponents in any Bohr
neighborhood of zero already give a dense set of powers.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open Set Topology Filter TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.Glasner

variable {G : Type} [CommGroup G] [TopologicalSpace G]

/-- A closed subgroup with dense first projection contains the horizontal factor
if the first group has no nontrivial continuous characters and the second is compact. -/
theorem horizontal_mem {K : Type} [CommGroup K] [TopologicalSpace K] [IsTopologicalGroup K]
    [CompactSpace K] (L : Subgroup (G × K)) (hl : IsClosed (L : Set (G × K)))
    (hd : Dense (Prod.fst '' (L : Set (G × K))))
    (hc : ∀ χ : G →* Circle, Continuous χ → ∀ g : G, χ g = 1) (g : G) :
    (g, 1) ∈ L := by
  let H := L.comap (MonoidHom.inr G K)
  have hH : IsClosed (H : Set K) := hl.preimage (continuous_const.prodMk continuous_id)
  have hclosed : IsClosedMap (Prod.fst : G × K → G) := isClosedMap_fst_of_compactSpace
  have hg := (hclosed _ hl).closure_eq ▸ hd g
  obtain ⟨⟨_, k⟩, hk, rfl⟩ := hg
  have h : k ∈ H := by
    by_contra hn
    obtain ⟨χ, ht, hne⟩ :=
      OpenProblems.Solutions.TbeOp0898.exists_char_of_notMem H hH hn
    obtain ⟨ψ, hψ, he⟩ := graph_lift L hl hd χ.toMonoidHom χ.continuous ht
    exact hne ((he _ hk).symm.trans (hc ψ hψ _))
  simpa only [Prod.inv_mk, Prod.mk_mul_mk, inv_one, mul_one, mul_inv_cancel] using
    L.mul_mem hk (L.inv_mem (show (1, k) ∈ L from h))

/-- Every Bohr neighborhood of zero provides a dense set of powers of the generator. -/
theorem dense_powers_of_bohr [IsTopologicalGroup G] (a : G)
    (ha : Dense {g : G | ∃ k : ℤ, g = a ^ k})
    (hc : ∀ χ : G →* Circle, Continuous χ → ∀ g : G, χ g = 1)
    {D : Set ℤ} (hD : D ∈ @nhds ℤ (addBohrTopology ℤ) 0) :
    Dense ((fun n : ℤ ↦ a ^ n) '' D) := by
  let I := {f : ℤ → Circle // ∀ x y, f (x + y) = f x * f y}
  let b (n : ℤ) : I → Circle := fun χ ↦ χ.val n
  have ht : addBohrTopology ℤ = TopologicalSpace.induced b inferInstance := by
    simp only [Pi.topologicalSpace, induced_iInf, induced_compose]
    rfl
  have hz : b 0 = 1 := by
    funext χ
    exact mul_eq_left.mp ((χ.property 0 0).symm.trans (by rw [zero_add]))
  rw [ht, nhds_induced, hz, mem_comap] at hD
  obtain ⟨V, hv, hsub⟩ := hD
  let f : Multiplicative ℤ →* G × (I → Circle) :=
    MonoidHom.mk' (fun n ↦ (a ^ n.toAdd, b n.toAdd)) (fun m n ↦
      Prod.ext (zpow_add a m.toAdd n.toAdd) (funext fun χ ↦ χ.property m.toAdd n.toAdd))
  have hd : Dense (Prod.fst '' (f.range.topologicalClosure : Set (G × (I → Circle)))) := by
    apply ha.mono
    rintro _ ⟨k, rfl⟩
    exact ⟨f (.ofAdd k), f.range.le_topologicalClosure ⟨.ofAdd k, rfl⟩, rfl⟩
  intro g
  have hg := horizontal_mem _ f.range.isClosed_topologicalClosure hd hc g
  change (g, (1 : I → Circle)) ∈ closure (f.range : Set (G × (I → Circle))) at hg
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨_, ⟨hu', hv'⟩, n, rfl⟩ :=
    mem_closure_iff_nhds.mp hg (U ×ˢ V) (prod_mem_nhds hu hv)
  exact ⟨_, hu', n.toAdd, hsub hv', rfl⟩

end TopologyByExample.Glasner

end
end _Consolidated_011

-- Source: TbeOp2831/NullSets.lean
section _Consolidated_012

/-!
# The uniformity of the null ideal, under CH and under `MA(ℵ₁)`

The catalogue's `nonNullCardinal` is the least cardinality of a subset of `ℝ` that is not
Lebesgue null, where null is defined by covers with open intervals of small total length. This
file shows:

* the catalogue's null sets are exactly the sets of Lebesgue measure zero
  (`isLebesgueNullReal_iff_volume_eq_zero`, from the elementary bridge proved for TBE-OP-1003);
* `ℵ₁ ≤ nonNullCardinal ≤ 𝔠`, since countable sets are null and `ℝ` is not; hence under the
  continuum hypothesis `nonNullCardinal = ℵ₁` (`nonNullCardinal_eq_aleph_one_of_ch`);
* under `MA(ℵ₁)`, every set of at most `ℵ₁` reals is null, so `ℵ₁ < nonNullCardinal`
  (`aleph_one_lt_nonNullCardinal_of_maAlephOne`).

The last item is the classical inequality `cov(M) ≤ non(N)` of Rothberger combined with
`MA(ℵ₁) ⇒ cov(M) > ℵ₁`, in the following elementary form. The Liouville numbers form a dense
`G_δ` null set `G = ⋂ₙ Uₙ`. Given `A` with `#A ≤ ℵ₁`, the closed nowhere dense sets
`((ℝ ∖ Uₙ) - a) ∩ [0, 1]`, for `n ∈ ℕ` and `a ∈ A`, are at most `ℵ₁` many, so under `MA(ℵ₁)` they
do not cover `[0, 1]` (the library's Baire category theorem for `ℵ₁` nowhere dense sets in a
compact ccc space under `MA(ℵ₁)`). A point `x` outside all of them satisfies `x + A ⊆ G`, so `A`
is a translate of a subset of a null set. This is a standard argument, written out here by the
agents; no source was read in writing this file. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set MeasureTheory Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2831

open TopologyByExample.OpenProblems.Opit2Ch38To55

/-- The catalogue's elementary null sets of reals are exactly the Lebesgue null sets. -/
theorem isLebesgueNullReal_iff_volume_eq_zero (A : Set ℝ) :
    IsLebesgueNullReal A ↔ volume A = 0 :=
  TbeOp1003.isElemNull_iff_volume_eq_zero A

/-- `ℝ` itself is not null. -/
theorem not_isLebesgueNullReal_univ : ¬ IsLebesgueNullReal (univ : Set ℝ) := by
  rw [isLebesgueNullReal_iff_volume_eq_zero, Real.volume_univ]
  exact ENNReal.top_ne_zero

/-- The family whose infimum defines `nonNullCardinal` is nonempty: it contains `𝔠`. -/
theorem continuum_mem_nonNull_set :
    𝔠 ∈ {κ : Cardinal.{0} | ∃ A : Set ℝ, ¬ IsLebesgueNullReal A ∧ #A = κ} :=
  ⟨univ, not_isLebesgueNullReal_univ, Cardinal.mk_univ_real⟩

/-- `non(N) ≤ 𝔠`. -/
theorem nonNullCardinal_le_continuum : nonNullCardinal ≤ 𝔠 :=
  csInf_le' continuum_mem_nonNull_set

/-- `ℵ₁ ≤ non(N)`: countable sets of reals are null. -/
theorem aleph_one_le_nonNullCardinal : (aleph 1 : Cardinal.{0}) ≤ nonNullCardinal := by
  refine le_csInf ⟨_, continuum_mem_nonNull_set⟩ ?_
  rintro κ ⟨A, hA, rfl⟩
  by_contra hlt
  push Not at hlt
  have hc : A.Countable := by
    rw [← Cardinal.le_aleph0_iff_set_countable]
    rw [← Cardinal.succ_aleph0] at hlt
    exact Order.lt_succ_iff.mp hlt
  exact hA ((isLebesgueNullReal_iff_volume_eq_zero A).2 (hc.measure_zero volume))

/-- Under the continuum hypothesis, `non(N) = ℵ₁`. -/
theorem nonNullCardinal_eq_aleph_one_of_ch (hCH : Cardinal.continuum.{0} = aleph 1) :
    nonNullCardinal = aleph 1 :=
  le_antisymm (hCH ▸ nonNullCardinal_le_continuum) aleph_one_le_nonNullCardinal

/-- A subset of `ℝ` with empty interior meets `[0, 1]` in a subset of the unit interval with
empty interior. -/
theorem interior_preimage_val_eq_empty {S : Set ℝ} (hS : interior S = ∅) :
    interior ((Subtype.val : unitInterval → ℝ) ⁻¹' S) = ∅ := by
  rw [eq_empty_iff_forall_notMem]
  intro y hy
  obtain ⟨W, hWsub, hWo, hyW⟩ := mem_interior.1 hy
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hWo
  have hycl : y.val ∈ closure (Ioo (0 : ℝ) 1) := by
    rw [closure_Ioo zero_ne_one]
    exact y.property
  obtain ⟨z, hzO, hz⟩ := mem_closure_iff.1 hycl O hO hyW
  have hsub : O ∩ Ioo 0 1 ⊆ S := fun w hw =>
    hWsub (show (⟨w, Ioo_subset_Icc_self hw.2⟩ : unitInterval) ∈ Subtype.val ⁻¹' O from hw.1)
  have : z ∈ interior S := mem_interior.2 ⟨O ∩ Ioo 0 1, hsub, hO.inter isOpen_Ioo, hzO, hz⟩
  rw [hS] at this
  exact this

/-- The unit interval satisfies the countable chain condition. -/
theorem unitInterval_ccc : ∀ S : Set (Set unitInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := fun _ hS hd =>
  hd.countable_of_isOpen (fun s hs => (hS s hs).1) (fun s hs => (hS s hs).2)

/-- **Under `MA(ℵ₁)`, every set of at most `ℵ₁` reals is null** (Rothberger's argument via the
Liouville numbers and Martin's axiom for `ℵ₁` nowhere dense sets). -/
theorem isLebesgueNullReal_of_maAlephOne (hMA : SetTheory.MartinsAxiomKappa (aleph 1))
    {A : Set ℝ} (hA : #A ≤ aleph 1) : IsLebesgueNullReal A := by
  rw [isLebesgueNullReal_iff_volume_eq_zero]
  rcases A.eq_empty_or_nonempty with rfl | ⟨a₀, ha₀⟩
  · exact measure_empty
  -- the Liouville numbers: a dense `G_δ` null set
  obtain ⟨U, hUo, hGU⟩ := IsGδ.setOfPred_liouville.eq_iInter_nat
  have hUd : ∀ n, Dense (U n) := fun n =>
    dense_liouville.mono (hGU ▸ iInter_subset _ n)
  -- index the pairs `(n, a)` by `ω₁`
  have hle : #(ℕ × A) ≤ #OmegaOne := by
    have hω : #OmegaOne = aleph 1 := by
      unfold OmegaOne
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    rw [hω, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
    calc ℵ₀ * #A ≤ max ℵ₀ #A := Cardinal.mul_le_max_of_aleph0_le_left le_rfl
      _ ≤ aleph 1 := max_le Cardinal.aleph0_lt_aleph_one.le hA
  obtain ⟨e⟩ := hle
  have : Nonempty (ℕ × A) := ⟨(0, ⟨a₀, ha₀⟩)⟩
  set f : OmegaOne → ℕ × A := Function.invFun e with hf
  have hfs : Function.Surjective f := Function.invFun_surjective e.injective
  let K : OmegaOne → Set unitInterval := fun α =>
    Subtype.val ⁻¹' ((fun y : ℝ => y + ((f α).2 : ℝ)) ⁻¹' (U (f α).1)ᶜ)
  have hKcl : ∀ α, IsClosed (K α) := fun α =>
    ((hUo _).isClosed_compl.preimage (continuous_id.add continuous_const)).preimage
      continuous_subtypeVal
  have hKnwd : ∀ α, interior (K α) = ∅ := by
    intro α
    apply interior_preimage_val_eq_empty
    have hd : Dense ((fun y : ℝ => y + ((f α).2 : ℝ)) ⁻¹' U (f α).1) := by
      have := (hUd (f α).1).preimage (Homeomorph.addRight ((f α).2 : ℝ)).isOpenMap
      exact this
    rw [preimage_compl, interior_compl, hd.closure_eq, compl_univ]
  obtain ⟨x, hx⟩ : ∃ x, x ∉ ⋃ α, K α := by
    by_contra h
    push Not at h
    exact CompactHausdorff.maAlephOne_compact_t2_ccc_not_iUnion_nowhereDense hMA
      unitInterval_ccc K hKcl hKnwd (eq_univ_of_forall h)
  have hsub : A ⊆ (fun a : ℝ => (x : ℝ) + a) ⁻¹' {y | Liouville y} := by
    intro a ha
    simp only [mem_preimage]
    rw [hGU, mem_iInter]
    intro n
    obtain ⟨α, hα⟩ := hfs (n, ⟨a, ha⟩)
    have hxα : x ∉ K α := fun h => hx (mem_iUnion.2 ⟨α, h⟩)
    simp only [K, hα, mem_preimage, mem_compl_iff, not_not] at hxα
    simpa only [add_comm] using hxα
  refine measure_mono_null hsub ?_
  rw [measure_preimage_add]
  exact volume_setOfPred_liouville

/-- Under `MA(ℵ₁)`, `ℵ₁ < non(N)`. -/
theorem aleph_one_lt_nonNullCardinal_of_maAlephOne
    (hMA : SetTheory.MartinsAxiomKappa (aleph 1)) :
    (aleph 1 : Cardinal.{0}) < nonNullCardinal := by
  obtain ⟨A, hA, hcard⟩ := csInf_mem (⟨_, continuum_mem_nonNull_set⟩ :
    {κ : Cardinal.{0} | ∃ A : Set ℝ, ¬ IsLebesgueNullReal A ∧ #A = κ}.Nonempty)
  by_contra hle
  push Not at hle
  exact hA (isLebesgueNullReal_of_maAlephOne hMA (hcard.trans_le hle))

end TopologyByExample.OpenProblems.Solutions.TbeOp2831

end
end _Consolidated_012

-- Source: TbeOp1348.lean
section _Consolidated_013

/-!
# Independent clopens under subsequential completeness

This is the subsequential completeness case of Koszmider and Shelah, *Independent families
in Boolean algebras with some separation properties*, Theorem 1.4. Splitting infinite clopens
produces a Cantor image, and separation along branches gives an independent family.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section
namespace TopologyByExample.OpenProblems.Solutions.TbeOp1348

/-- The infinite compactum in the catalogue statement cannot exist in ZFC. -/
theorem disproved : ¬ Opit2Ch38To55.KoszmiderSubsequentialCompleteNoIndependentC := by
  rintro ⟨K, _, _, _, _, _, hscp, hno⟩
  obtain ⟨f, hf, hsurj⟩ := cantorImage_of_split (SubsequentialSplit.exists_split hscp)
  exact hno (SubsequentialIndependent.independent_of_cantor_quotient f hf hsurj hscp)

end TopologyByExample.OpenProblems.Solutions.TbeOp1348

end
end _Consolidated_013

-- Source: TbeOp1979/Cover.lean
section _Consolidated_014

/-!
# The twisted two-sheeted cover of the grid

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1979

open Set Filter Topology TopologicalSpace Function

noncomputable section

open scoped _root_.OnePoint

/-- The twist encoded by the third coordinate. -/
@[expose] def twisting : Place → Sheet
  | .node _ _ l => l.2
  | _ => 1

/-- Points in the two-sheeted cover, with the label in the row chart. -/
@[ext] structure Total where
  /-- The underlying place. -/
  place : Place
  /-- The sheet in the row chart or at an end. -/
  sheet : Sheet

/-- The base point and the two observable sheet labels. -/
@[expose] def model (z : Total) : Box × OnePoint (ℕ × Sheet) × OnePoint (Col × Sheet) :=
  (base z.place, tag z.sheet (base z.place).1,
    tag (z.sheet * twisting z.place) (base z.place).2.1)

instance : TopologicalSpace Total := induced model inferInstance

/-- The model is an embedding in a compact Hausdorff product. -/
theorem model_embedding : IsEmbedding model := by
  refine ⟨⟨rfl⟩, ?_⟩
  rintro ⟨p, s⟩ ⟨q, t⟩ h
  obtain rfl := base_embedding.injective (congrArg Prod.fst h)
  congr 1
  cases p with
  | row r => exact congrArg Prod.snd (OnePoint.coe_injective (congrArg (fun v ↦ v.2.1) h))
  | node r c l => exact congrArg Prod.snd (OnePoint.coe_injective (congrArg (fun v ↦ v.2.1) h))
  | col c =>
    have hh := congrArg Prod.snd (OnePoint.coe_injective (congrArg (fun v ↦ v.2.2) h))
    simpa only [twisting, mul_one] using hh

instance : T35Space Total := model_embedding.t35Space

/-- Forgetting the sheet labels is continuous. -/
theorem place_cont : Continuous Total.place :=
  base_embedding.continuous_iff.mpr (continuous_fst.comp model_embedding.continuous)

/-- Left translation acts on the sheets. -/
@[expose] def act (g : Sheet) (z : Total) : Total := ⟨z.place, g * z.sheet⟩

private def shift {I : Type} (g : Sheet) : OnePoint (I × Sheet) → OnePoint (I × Sheet) :=
  OnePoint.map (fun v ↦ (v.1, g * v.2))

private theorem shift_tag {I : Type} (g s : Sheet) (v : OnePoint I) :
    shift g (tag s v) = tag (g * s) v := by cases v <;> rfl

private theorem continuous_shift {I : Type} [TopologicalSpace I] [DiscreteTopology I] (g : Sheet) :
    Continuous (shift (I := I) g) := by
  apply OnePoint.continuous_map continuous_of_discreteTopology
  have hi : Injective (fun v : I × Sheet ↦ (v.1, g * v.2)) := by
    rintro ⟨a, b⟩ ⟨c, d⟩ e
    simpa only [Prod.mk.injEq, mul_right_inj] using e
  simpa only [coclosedCompact_eq_cocompact, cocompact_eq_cofinite] using hi.tendsto_cofinite

/-- The finite group acts continuously and its orbits are exactly the fibers. -/
theorem action_spec : Opit2Ch38To55.IsGAction act ∧
    ∀ u v : Total, u.place = v.place ↔ ∃ g : Sheet, act g u = v := by
  constructor
  · refine ⟨continuous_prod_of_discrete_left.mpr (fun g ↦ ?_), ?_, ?_⟩
    · apply model_embedding.continuous_iff.mpr
      let e := model_embedding.continuous
      have hc := (continuous_fst.comp e).prodMk
        (((continuous_shift g).comp (continuous_fst.comp (continuous_snd.comp e))).prodMk
          ((continuous_shift g).comp (continuous_snd.comp (continuous_snd.comp e))))
      convert hc using 1
      ext1 z
      simp only [act, comp_apply, model, mul_assoc, comp_def, shift_tag]
    · rintro ⟨p, s⟩
      simp only [act, one_mul]
    · rintro g h ⟨p, s⟩
      simp only [act, mul_assoc]
  · rintro ⟨p, s⟩ ⟨q, t⟩
    constructor
    · rintro (rfl : p = q)
      exact ⟨t * s⁻¹, by simp only [act, inv_mul_cancel_right]⟩
    · rintro ⟨g, e⟩
      exact (show (act g ⟨p, s⟩).place = q from congrArg Total.place e)

private theorem finite_nhds {I : Type} [TopologicalSpace I] [DiscreteTopology I] (i : I) :
    ({(i : OnePoint I)} : Set (OnePoint I)) ∈ 𝓝 (i : OnePoint I) := by
  apply IsOpen.mem_nhds _ (mem_singleton _)
  simpa only [image_singleton] using OnePoint.isOpenMap_coe _ (isOpen_discrete ({ i } : Set I))

private theorem node_at (r : ℕ) (c : Col) (l : Level) :
    ∀ᶠ p in 𝓝 (Place.node r c l), p = .node r c l := by
  have h := base_embedding.continuous.tendsto (.node r c l)
  filter_upwards [h.fst_nhds (finite_nhds r), h.snd_nhds.fst_nhds (finite_nhds c),
    h.snd_nhds.snd_nhds (finite_nhds l)] with p hr hc hl
  exact base_embedding.injective (Prod.ext hr (Prod.ext hc hl))

private theorem section_at (p : Place) : ∃ f : Place → Total,
    ContinuousAt f p ∧ ∀ q, (f q).place = q := by
  let rsec (q : Place) : Total := ⟨q, 1⟩
  let csec (q : Place) : Total := ⟨q, (twisting q)⁻¹⟩
  have hb := base_embedding.continuous.tendsto p
  cases p with
  | node r c l =>
    refine ⟨rsec, tendsto_const_nhds.congr' ((node_at r c l).mono fun _ h ↦ ?_), fun _ ↦ rfl⟩
    rw [h]
  | row r =>
    refine ⟨rsec, model_embedding.tendsto_nhds_iff.mpr ?_, fun _ ↦ rfl⟩
    exact hb.prodMk_nhds ((((continuous_tag 1).tendsto _).comp hb.fst_nhds).prodMk_nhds
      (tendsto_tag_infty hb.snd_nhds.fst_nhds (fun q ↦ 1 * twisting q)))
  | col c =>
    refine ⟨csec, model_embedding.tendsto_nhds_iff.mpr ?_, fun _ ↦ rfl⟩
    have hr := tendsto_tag_infty hb.fst_nhds (fun q ↦ (twisting q)⁻¹)
    have hc := ((continuous_tag 1).tendsto _).comp hb.snd_nhds.fst_nhds
    simpa [model, csec, Function.comp_def, twisting, base, tag] using
      hb.prodMk_nhds (hr.prodMk_nhds hc)

/-- Local sections continuous at each specified point certify the quotient topology. -/
theorem place_quotient : IsQuotientMap Total.place := by
  refine ⟨isCoinducing_iff.mpr (fun U ↦ ⟨fun h ↦ ?_, fun ho ↦ ho.preimage place_cont⟩),
    fun p ↦ ⟨⟨p, 1⟩, rfl⟩⟩
  apply isOpen_iff_mem_nhds.mpr
  intro p hp
  obtain ⟨f, hf, he⟩ := section_at p
  have hv := hf.preimage_mem_nhds (h.mem_nhds (x := f p) (by simpa [he] using hp))
  simpa only [preimage_preimage, he, preimage_id'] using hv

end

end TopologyByExample.OpenProblems.Solutions.TbeOp1979

end
end _Consolidated_014

-- Source: TbeOp4177.lean
section _Consolidated_015

/-!
# The isometry action on the sphere of `ℓ⁴` is not equinormal

Megrelishvili asks (Pearl (ed.), *Open Problems in Topology II* (2007), Ch. 43, Question 3.5,
p. 425) whether, for `1 < p < ∞` with `p ≠ 2`, the action of the linear isometry group
`Is(ℓ^p)`, with the strong operator topology, on the unit sphere `S` of `ℓ^p` is `G`-normal:
whether any two closed `π`-disjoint subsets of `S` are separated by a bounded continuous
right-uniformly continuous function. We show that it is not for `p = 4`, which gives a negative
answer to the question as posed for the whole range; other exponents are not addressed.

The witness is real `ℓ⁴(ℕ)` with its group of linear isometries. The identity
`(a + b)⁴ + (a - b)⁴ - 2 a⁴ - 2 b⁴ = 12 a² b²` gives
`‖x + y‖⁴ + ‖x - y‖⁴ - 2 ‖x‖⁴ - 2 ‖y‖⁴ = 12 ∑ xᵢ² yᵢ²`, so linear isometries preserve disjointness
of supports. A basis vector `e k` is not a sum of two nonzero disjointly supported vectors,
whereas `b n = w n / ‖w n‖` with `w n = e (2n) + e (2n + 1) / (n + 1)` is. Hence no isometry
maps a point of `A = {e (2n)}` into `B = {b n}`, and these closed (uniformly discrete) subsets
of `S` are `π`-disjoint. If `f` separated them, choose a neighbourhood `W` of the identity on
which `f` moves by less than `1 / 4`; the transpositions of coordinates `2i ↔ 2j` tend to the
identity, so some `N` has these transpositions in `W` for `i, j ≥ N`. Transposing `2N ↔ 2n`
sends `b n` to points of `S` with `f > 3 / 4` that converge to `e (2N)`, where `f = 0`.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean; it is carried out at `p = 4`, and other
exponents are not addressed. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology
open TopologyByExample.OpenProblems.Opit2Ch38To55
open TopologyByExample.OpenProblems.Solutions.IsometryGroups
open TopologyByExample.OpenProblems.Solutions.TbeOp2409

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4177

/-- The exponent `4` is at least `1`. -/
local instance fact_one_le_four : Fact (1 ≤ (4 : ENNReal)) := ⟨by norm_num⟩

/-- The real sequence space `ℓ⁴(ℕ)`. -/
abbrev E4 : Type := lp (fun _ : ℕ => ℝ) 4

/-- The fourth power of the `ℓ⁴` norm is the sum of the fourth powers of the coordinates. -/
theorem hasSum_pow_four (x : E4) : HasSum (fun i => x i ^ 4) (‖x‖ ^ 4) := by
  have h4 : (4 : ENNReal).toReal = ((4 : ℕ) : ℝ) := by norm_num
  have h := lp.hasSum_norm (p := 4) (by norm_num) x
  simp only [h4, Real.rpow_natCast, Real.norm_eq_abs] at h
  simpa only [Even.pow_abs ⟨2, rfl⟩] using h

/-- The quantity `‖x + y‖⁴ + ‖x - y‖⁴ - 2 ‖x‖⁴ - 2 ‖y‖⁴`. -/
noncomputable def psi (x y : E4) : ℝ :=
  ‖x + y‖ ^ 4 + ‖x - y‖ ^ 4 - 2 * ‖x‖ ^ 4 - 2 * ‖y‖ ^ 4

/-- `psi x y = 12 ∑ xᵢ² yᵢ²`. -/
theorem hasSum_psi (x y : E4) : HasSum (fun i => 12 * (x i ^ 2 * y i ^ 2)) (psi x y) := by
  have h := ((((hasSum_pow_four (x + y)).add (hasSum_pow_four (x - y))).sub
    ((hasSum_pow_four x).mul_left 2)).sub ((hasSum_pow_four y).mul_left 2))
  refine (h.congr_fun fun i => ?_)
  simp only [lp.coeFn_add, lp.coeFn_sub, Pi.add_apply, Pi.sub_apply]
  ring

/-- `psi x y` vanishes exactly when `x` and `y` have disjoint supports. -/
theorem psi_eq_zero_iff (x y : E4) : psi x y = 0 ↔ ∀ i, x i * y i = 0 := by
  constructor
  · intro h i
    have h0 := hasSum_psi x y
    rw [h, hasSum_zero_iff_of_nonneg fun i => by positivity] at h0
    have := congrFun h0 i
    simp only [Pi.zero_apply] at this
    have : (x i * y i) ^ 2 = 0 := by linarith [mul_pow (x i) (y i) 2]
    exact pow_eq_zero_iff (n := 2) (by norm_num) |>.1 this
  · intro h
    refine (hasSum_psi x y).unique ?_
    convert hasSum_zero with i
    rw [← mul_pow, h i]; ring

/-- Linear isometries preserve `psi`. -/
theorem psi_map (T : E4 ≃ₗᵢ[ℝ] E4) (x y : E4) : psi (T x) (T y) = psi x y := by
  simp only [psi, ← map_add, ← map_sub, LinearIsometryEquiv.norm_map]

/-- The basis vector `e k` of `ℓ⁴`, scaled by `a`. -/
noncomputable abbrev bv (k : ℕ) (a : ℝ) : E4 := lp.single 4 k a

/-- Coordinates of a scaled basis vector. -/
theorem bv_apply (k : ℕ) (a : ℝ) (i : ℕ) : bv k a i = if i = k then a else 0 := by
  simp only [bv, lp.single_apply, Pi.single_apply]

/-- A basis vector is not a sum of two nonzero disjointly supported vectors. -/
theorem eq_zero_or_eq_zero_of_add_eq_bv {k : ℕ} {u w : E4} (h : u + w = bv k 1)
    (hd : ∀ i, u i * w i = 0) : u = 0 ∨ w = 0 := by
  have hc : ∀ i, u i + w i = bv k 1 i := fun i => by
    rw [← h, lp.coeFn_add, Pi.add_apply]
  have hoff : ∀ i, i ≠ k → u i = 0 ∧ w i = 0 := by
    intro i hi
    have h1 := hc i
    rw [bv_apply, ite_eq_right hi] at h1
    have hw : w i = -u i := by linarith
    have h2 := hd i
    rw [hw] at h2
    have hu : u i = 0 := by nlinarith [sq_nonneg (u i)]
    exact ⟨hu, by rw [hw, hu, neg_zero]⟩
  rcases mul_eq_zero.1 (hd k) with hu | hw
  · left
    refine lp.ext (funext fun i => ?_)
    by_cases hi : i = k
    · rw [hi, hu]; rfl
    · rw [(hoff i hi).1]; rfl
  · right
    refine lp.ext (funext fun i => ?_)
    by_cases hi : i = k
    · rw [hi, hw]; rfl
    · rw [(hoff i hi).2]; rfl

/-- The coefficients `t n = 1 / (n + 1)`. -/
noncomputable abbrev tc (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

/-- The coefficients `t n` are positive. -/
theorem tc_pos (n : ℕ) : 0 < tc n := by positivity

/-- The coefficients `t n` are at most `1`. -/
theorem tc_le_one (n : ℕ) : tc n ≤ 1 := by
  rw [tc, div_le_one (by positivity)]; simp only [le_add_iff_nonneg_left, Nat.cast_nonneg]

/-- The unnormalised vectors `w n = e (2n) + t n e (2n + 1)`. -/
noncomputable abbrev wv (n : ℕ) : E4 := bv (2 * n) 1 + bv (2 * n + 1) (tc n)

/-- Coordinates of a vector `e a + c e b`. -/
theorem add_bv_apply (a b : ℕ) (c : ℝ) (i : ℕ) :
    (bv a 1 + bv b c) i = (if i = a then 1 else 0) + (if i = b then c else 0) := by
  rw [lp.coeFn_add, Pi.add_apply, bv_apply, bv_apply]

/-- `1 ≤ ‖e a + c e b‖` when `a ≠ b`. -/
theorem one_le_norm_add_bv {a b : ℕ} (hab : a ≠ b) (c : ℝ) : 1 ≤ ‖bv a 1 + bv b c‖ := by
  have := lp.norm_apply_le_norm (p := 4) (by norm_num) (bv a 1 + bv b c) a
  rwa [add_bv_apply, ite_eq_left rfl, ite_eq_right hab, add_zero, norm_one] at this

/-- `‖e a + c e b‖ ≤ 1 + |c|`. -/
theorem norm_add_bv_le (a b : ℕ) (c : ℝ) : ‖bv a 1 + bv b c‖ ≤ 1 + |c| := by
  have h4 : (0 : ENNReal) < 4 := by norm_num
  calc ‖bv a 1 + bv b c‖ ≤ ‖bv a 1‖ + ‖bv b c‖ := norm_add_le _ _
    _ = 1 + |c| := by
      rw [lp.norm_single (E := fun _ : ℕ => ℝ) h4, lp.norm_single (E := fun _ : ℕ => ℝ) h4,
        norm_one, Real.norm_eq_abs]

/-- `1 ≤ ‖w n‖`. -/
theorem one_le_norm_wv (n : ℕ) : 1 ≤ ‖wv n‖ := one_le_norm_add_bv (by omega) _

/-- `‖w n‖ ≤ 1 + t n`. -/
theorem norm_wv_le (n : ℕ) : ‖wv n‖ ≤ 1 + tc n := by
  have := norm_add_bv_le (2 * n) (2 * n + 1) (tc n)
  rwa [abs_of_pos (tc_pos n)] at this

/-- The normalised vectors `b n = w n / ‖w n‖`. -/
noncomputable abbrev bvec (n : ℕ) : E4 := ‖wv n‖⁻¹ • wv n

/-- `b n` has norm `1`. -/
theorem norm_bvec (n : ℕ) : ‖bvec n‖ = 1 := by
  have := one_le_norm_wv n
  rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (by linarith)]

/-- Coordinates of `b n`. -/
theorem bvec_apply (n i : ℕ) : bvec n i =
    ‖wv n‖⁻¹ * ((if i = 2 * n then 1 else 0) + (if i = 2 * n + 1 then tc n else 0)) := by
  rw [lp.coeFn_smul, Pi.smul_apply, add_bv_apply, smul_eq_mul]

/-- The vector `b n` is a sum of two nonzero disjointly supported vectors. -/
theorem bvec_split (n : ℕ) :
    bvec n = bv (2 * n) ‖wv n‖⁻¹ + bv (2 * n + 1) (‖wv n‖⁻¹ * tc n) ∧
      bv (2 * n) ‖wv n‖⁻¹ ≠ 0 ∧ bv (2 * n + 1) (‖wv n‖⁻¹ * tc n) ≠ 0 ∧
      ∀ i, bv (2 * n) ‖wv n‖⁻¹ i * bv (2 * n + 1) (‖wv n‖⁻¹ * tc n) i = 0 := by
  have hw : ‖wv n‖⁻¹ ≠ 0 := inv_ne_zero (by linarith [one_le_norm_wv n])
  have ht := (tc_pos n).ne'
  refine ⟨lp.ext (funext fun i => ?_), fun h => ?_, fun h => ?_, fun i => ?_⟩
  · rw [bvec_apply, lp.coeFn_add, Pi.add_apply, bv_apply, bv_apply]
    split_ifs <;> first | omega | ring
  · have := congrArg (fun v : E4 => v (2 * n)) h
    simp only [bv_apply] at this
    exact hw this
  · have := congrArg (fun v : E4 => v (2 * n + 1)) h
    simp only [bv_apply] at this
    exact mul_ne_zero hw ht this
  · rw [bv_apply, bv_apply]
    split_ifs <;> first | omega | ring

/-- No linear isometry maps a basis vector to some `b n`. -/
theorem map_bv_ne_bvec (T : E4 ≃ₗᵢ[ℝ] E4) (k n : ℕ) : T (bv k 1) ≠ bvec n := by
  intro hT
  obtain ⟨hsplit, hu, hv, hd⟩ := bvec_split n
  set u := bv (2 * n) ‖wv n‖⁻¹
  set v := bv (2 * n + 1) (‖wv n‖⁻¹ * tc n)
  have hsum : T.symm u + T.symm v = bv k 1 := by
    rw [← map_add, ← hsplit, ← hT, LinearIsometryEquiv.symm_apply_apply]
  have hdisj : ∀ i, T.symm u i * T.symm v i = 0 := by
    rw [← psi_eq_zero_iff, psi_map, psi_eq_zero_iff]; exact hd
  rcases eq_zero_or_eq_zero_of_add_eq_bv hsum hdisj with h | h
  · exact hu (T.symm.map_eq_zero_iff.1 h)
  · exact hv (T.symm.map_eq_zero_iff.1 h)

/-- The unit sphere of `ℓ⁴`. -/
abbrev Sph : Set E4 := {v : E4 | ‖v‖ = 1}

/-- The action of the isometry group of `ℓ⁴` on its unit sphere, through `LinIsoOp`. -/
noncomputable abbrev act (g : IsoSOT E4) (x : Sph) : Sph :=
  ⟨(IsoSOT.isoSOTHomeomorph E4 g).val x.val,
    ((IsoSOT.isoSOTHomeomorph E4 g).property.right.right.right x.val).trans x.property⟩

/-- The set `A = {e (2n)}` in the sphere. -/
abbrev setA : Set Sph := {x | ∃ n, x.val = bv (2 * n) 1}

/-- The set `B = {b n}` in the sphere. -/
abbrev setB : Set Sph := {x | ∃ n, x.val = bvec n}

/-- `A` is closed in the sphere. -/
theorem isClosed_setA : IsClosed setA := by
  have : IsClosed (Set.range fun n => bv (2 * n) 1) := by
    refine Metric.isClosed_of_pairwise_le_dist one_pos ?_
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hne
    have hmn : 2 * m ≠ 2 * n := fun h => hne (by simp only [h])
    simpa only [ge_iff_le, norm_one] using norm_le_dist_single (E := ℝ) (p := 4) hmn (1 : ℝ) 1
  convert this.preimage continuous_subtypeVal using 1
  ext x
  simp only [Set.mem_ofPred_eq, Set.mem_preimage, Set.mem_range, eq_comm]

/-- `B` is closed in the sphere. -/
theorem isClosed_setB : IsClosed setB := by
  have : IsClosed (Set.range bvec) := by
    refine Metric.isClosed_of_pairwise_le_dist (ε := 1 / 2) (by norm_num) ?_
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hne
    have hmn : m ≠ n := fun h => hne (by rw [h])
    have h := lp.norm_apply_le_norm (p := 4) (by norm_num) (bvec m - bvec n) (2 * m)
    rw [lp.coeFn_sub, Pi.sub_apply, bvec_apply, bvec_apply, ite_eq_left rfl,
      ite_eq_right (by omega : 2 * m ≠ 2 * m + 1), ite_eq_right (by omega : 2 * m ≠ 2 * n),
      ite_eq_right (by omega : 2 * m ≠ 2 * n + 1)] at h
    have hle := norm_wv_le m
    have hpos := one_le_norm_wv m
    have htc := tc_le_one m
    have hinv : 1 / 2 ≤ ‖wv m‖⁻¹ := by
      rw [one_div]; exact inv_anti₀ (by linarith) (by linarith)
    rw [dist_eq_norm]
    refine hinv.trans (le_trans ?_ h)
    rw [Real.norm_eq_abs]
    simp only [add_zero, mul_one, mul_zero, sub_zero, abs_inv, abs_norm, Std.le_refl]
  convert this.preimage continuous_subtypeVal using 1
  ext x
  simp only [Set.mem_ofPred_eq, smul_add, one_div, Set.mem_preimage, Set.mem_range, eq_comm]

/-- `A` and `B` are `π`-disjoint, with the whole group as neighbourhood. -/
theorem arePiDisjoint_setA_setB : ArePiDisjoint act setA setB := by
  refine ⟨Set.univ, isOpen_univ, Set.mem_univ _, Set.disjoint_left.2 ?_⟩
  rintro y ⟨g, -, a, ⟨k, hk⟩, rfl⟩ ⟨g', -, b, ⟨n, hn⟩, h⟩
  have hval : g' b.val = g a.val := congrArg Subtype.val h
  refine map_bv_ne_bvec (IsoSOT.toLIE (g'⁻¹ * g)) (2 * k) n ?_
  rw [IsoSOT.coe_toLIE, IsoSOT.mul_apply, ← hk, ← hval, IsoSOT.inv_apply_self, hn]

/-- The transposition of coordinates `2i ↔ 2j`, as a linear isometry. -/
noncomputable def swapE (i j : ℕ) : IsoSOT E4 := lpPerm (Equiv.swap (2 * i) (2 * j))

/-- The transpositions `2i ↔ 2j` tend to the identity in the strong operator topology. -/
theorem tendsto_swapE :
    Tendsto (fun ij : ℕ × ℕ => swapE ij.1 ij.2) (atTop ×ˢ atTop) (𝓝 1) := by
  have h2 : Tendsto (fun n : ℕ => 2 * n) atTop atTop :=
    tendsto_atTop_mono (fun n => show n ≤ 2 * n by omega) tendsto_id
  rw [nhds_induced, tendsto_comap_iff, tendsto_pi_nhds]
  exact fun x => (tendsto_lpPerm_swap (𝕜 := ℝ) (by norm_num) x).comp (h2.prodMap h2)

/-- The separation clause of `G`-normality fails for the isometry action on the sphere of
`ℓ⁴`. -/
theorem not_separated :
    ¬ ∃ f : Sph → ℝ, IsRUCGFunc act f ∧ (∀ a ∈ setA, f a = 0) ∧ (∀ b ∈ setB, f b = 1) := by
  rintro ⟨f, ⟨hfc, -, hruc⟩, hA, hB⟩
  obtain ⟨W, hWo, hW1, hW⟩ := hruc (1 / 4) (by norm_num)
  have hev := tendsto_swapE.eventually (hWo.mem_nhds hW1)
  rw [prod_atTop_atTop_eq, eventually_atTop_prod_self'] at hev
  obtain ⟨N, hN⟩ := hev
  let bS : ℕ → Sph := fun n => ⟨bvec n, norm_bvec n⟩
  let yS : ℕ → Sph := fun n => act (swapE N n) (bS n)
  have hlarge : ∀ n, N ≤ n → 3 / 4 < f (yS n) := by
    intro n hn
    have hmove := hW _ (hN N le_rfl n hn) (bS n)
    rw [hB (bS n) ⟨n, rfl⟩] at hmove
    linarith [(abs_lt.1 hmove).1]
  have hy : ∀ n, N < n →
      (yS n).val = ‖wv n‖⁻¹ • (bv (2 * N) 1 + bv (2 * n + 1) (tc n)) := by
    intro n hn
    change lpPerm (𝕜 := ℝ) (Equiv.swap (2 * N) (2 * n)) (‖wv n‖⁻¹ • wv n) = _
    rw [map_smul, map_add, lpPerm_swap_single_right,
      lpPerm_swap_single_of_ne (by omega) (by omega)]
  -- the limit
  have htc : Tendsto tc atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  have hnorm : Tendsto (fun n => ‖wv n‖) atTop (𝓝 1) := by
    have hup : Tendsto (fun n => 1 + tc n) atTop (𝓝 1) := by
      simpa only [one_div, add_zero] using (tendsto_const_nhds (x := (1 : ℝ))).add htc
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hup one_le_norm_wv
      norm_wv_le
  have hsmall : Tendsto (fun n => bv (2 * n + 1) (tc n)) atTop (𝓝 0) := by
    rw [tendsto_zero_iff_norm_tendsto_zero]
    refine htc.congr fun n => ?_
    rw [lp.norm_single (E := fun _ : ℕ => ℝ) (by norm_num), Real.norm_eq_abs,
      abs_of_pos (tc_pos n)]
  have hlimv : Tendsto (fun n => ‖wv n‖⁻¹ • (bv (2 * N) 1 + bv (2 * n + 1) (tc n))) atTop
      (𝓝 (bv (2 * N) 1)) := by
    have := (hnorm.inv₀ one_ne_zero).smul
      ((tendsto_const_nhds (x := bv (2 * N) 1)).add hsmall)
    simpa only [one_div, smul_add, inv_one, add_zero, one_smul] using this
  let aS : Sph := ⟨bv (2 * N) 1, by simp [lp.norm_single]⟩
  have hlimS : Tendsto yS atTop (𝓝 aS) := by
    rw [tendsto_subtype_rng]
    exact hlimv.congr' ((eventually_gt_atTop N).mono fun n hn => (hy n hn).symm)
  have hge : 3 / 4 ≤ f aS :=
    ge_of_tendsto ((hfc.tendsto _).comp hlimS)
      ((eventually_ge_atTop N).mono fun n hn => (hlarge n hn).le)
  rw [hA aS ⟨N, rfl⟩] at hge
  norm_num at hge

/-- **Megrelishvili's Question 3.5(b) has a negative answer**: for `p = 4`, the natural action of
the linear isometry group of real `ℓ⁴(ℕ)`, with the strong operator topology, on the unit sphere
is not `G`-normal. -/
theorem disproved : ¬ MegrelishviliIsometryLpSphereEquinormal := by
  intro h
  have hG := h 4 (by norm_num) (by norm_num) (by norm_num) (IsoSOT E4)
    (IsoSOT.isoSOTHomeomorph E4) inferInstance (fun _ => rfl) (fun _ _ _ => rfl)
  exact not_separated (hG.2 setA setB isClosed_setA isClosed_setB arePiDisjoint_setA_setB)

end TopologyByExample.OpenProblems.Solutions.TbeOp4177

end
end _Consolidated_015

-- Source: TbeOp2409.lean
section _Consolidated_016

/-!
# TBE-OP-2409: the weak ball need not dominate the maximal equivariant compactification

We disprove `Opit2Ch38To55.MegrelishviliReflexiveSphereMaximalCompactificationWeakBall`. It
asks whether, for every separable reflexive real Banach space `V`, every bounded function on
the unit sphere `S` which is right-uniformly continuous for the action of the isometry group
`Is(V)` (with the strong operator topology) extends to a function on the closed unit ball `B`
continuous for the weak topology. This is the direction "`B` with the weak topology dominates
the maximal `Is(V)`-compactification of `S`" of Megrelishvili's question (Open Problems in
Topology II, Ch. 43, Question 2.5), which asks whether the two compactifications are
equivalent; a negative answer to the formal statement therefore also answers the question
negatively.

The answer is negative. V. Pestov (*A topological transformation group without non-trivial
equivariant compactifications*, Adv. Math. 311 (2017), §6.5) remarks that the answer to the
question as stated is negative: by a theorem of Jarosz, every Banach space has an equivalent
norm whose only isometries are scalar multiples of the identity; for such a norm the
Stone–Čech compactification of the projective space is an equivariant compactification of the
sphere, and it is not metrizable when the space is infinite-dimensional. (Pestov's remark was
read directly; Jarosz's renorming theorem was not.) Pestov proposes restricting the question to
spaces whose isometry group has a dense orbit in the sphere; that variant is not addressed here.

We do not formalize Pestov's argument. The witness below is the agents' own elementary example,
neither Pestov's nor Jarosz's, and is not claimed as new. Let `V = ℝ × ℓ²` with the maximum
norm. The function `f`, distance to the set of extreme points of the unit ball, is invariant
under every surjective linear isometry, so it is right-uniformly continuous. It vanishes at the
points `(1, bₙ)` of the sphere, which converge weakly to the point `(1, 0)` of the sphere, where
`f ≥ 1`; so no weakly continuous function on the ball agrees with `f` on the sphere. The acting
group is the isometry group `IsoSOT V` itself, a topological group for the strong operator
topology.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Function Metric Set
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2409

/-- In `W`, the points `(1, bₙ)` of the closed unit ball converge weakly to `(1, 0)`. -/
theorem tendsto_weak_one_basis :
    @Tendsto ℕ {v : W | ‖v‖ ≤ 1}
      (fun n => ⟨(1, stdBasis n), (norm_one_basis n).le⟩) atTop
      (@nhds {v : W | ‖v‖ ≤ 1}
        (TopologicalSpace.induced (Subtype.val : {v : W | ‖v‖ ≤ 1} → W)
          (⨅ φ : W →L[ℝ] ℝ, TopologicalSpace.induced (φ : W → ℝ) inferInstance))
        ⟨(1, 0), norm_one_zero.le⟩) := by
  rw [@nhds_induced W {v : W | ‖v‖ ≤ 1}
      (⨅ φ : W →L[ℝ] ℝ, TopologicalSpace.induced (φ : W → ℝ) inferInstance),
    tendsto_comap_iff, nhds_iInf, tendsto_iInf]
  intro φ
  rw [@nhds_induced ℝ W _, tendsto_comap_iff]
  exact tendsto_functional_one_basis φ

/-- Megrelishvili's Question 2.5 has a negative answer, in the formal direction asked:
the weak closed ball of `ℝ × ℓ²` does not dominate the maximal equivariant compactification
of the unit sphere. -/
theorem disproved : ¬ MegrelishviliReflexiveSphereMaximalCompactificationWeakBall := by
  intro h
  have h' := h W isReflexiveBanach_W separableSpace_W (IsoSOT W) (IsoSOT.isoSOTHomeomorph W)
    inferInstance (fun _ => rfl) (fun _ _ _ => rfl)
  obtain ⟨F, hF, hFf⟩ := h' (fun x => distExt x.val) ⟨
    (continuous_infDist_pt _).comp continuous_subtypeVal,
    ⟨2, fun x => by
      change |distExt x.val| ≤ 2
      rw [distExt, abs_of_nonneg infDist_nonneg]
      refine (infDist_le_dist_of_mem (mem_extremeSet_one_basis 0)).trans
        ((dist_le_norm_add_norm _ _).trans ?_)
      rw [x.property, norm_one_basis]
      norm_num⟩,
    fun ε hε => ⟨univ, isOpen_univ, mem_univ _, fun g _ x => by
      change |distExt (IsoSOT.toLIE g x.val) - distExt x.val| < ε
      rw [distExt_map, sub_self, abs_zero]
      exact hε⟩⟩
  have hlim := (@Continuous.tendsto _ ℝ
    (TopologicalSpace.induced (Subtype.val : {v : W | ‖v‖ ≤ 1} → W)
      (⨅ φ : W →L[ℝ] ℝ, TopologicalSpace.induced (φ : W → ℝ) inferInstance)) _ F hF
    ⟨(1, 0), norm_one_zero.le⟩).comp tendsto_weak_one_basis
  have h0 : Tendsto (fun _ : ℕ => (0 : ℝ)) atTop (𝓝 (F ⟨(1, 0), norm_one_zero.le⟩)) :=
    hlim.congr fun n => (hFf ⟨_, norm_one_basis n⟩).trans (distExt_one_basis n)
  have hval : F ⟨(1, 0), norm_one_zero.le⟩ = 0 := tendsto_nhds_unique h0 tendsto_const_nhds
  have hone := one_le_distExt_one_zero
  rw [← hFf ⟨_, norm_one_zero⟩] at hone
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp2409

end
end _Consolidated_016

-- Source: TbeOp3576.lean
section _Consolidated_017

/-!
# Small involutions in the isometry group of the Urysohn sphere

Pestov asked whether the isometry group of the Urysohn sphere `U₁` (the Urysohn universal metric
space of diameter `1`) with the uniform topology has a neighbourhood of the identity containing no
nontrivial subgroup (Pestov's Question 11 in Ch. 44 of *Open Problems in Topology II*; the
question was read in the arXiv version of the chapter, arXiv:math/0512564). The answer is no.

For a complete separable metric space of diameter at most `1` with the extension property for
finite Katětov functions, a back-and-forth argument along a dense sequence gives finite
ultrahomogeneity and universality for finite spaces of diameter at most `1`, so the space
`UU` of `TbeOp3576.Construction` is a Urysohn sphere. A variant of the forth step keeps the
partial isometry symmetric and moves every point by at most a given `r > 0`: a new point `x` is
sent to a point `y` with `d(y, σ a) = d(x, a)` for the points `a` already matched and
`d(x, y) = max_a |d(x, σ a) - d(x, a)| ≤ r`, and the pair `(y, x)` is added as well. Starting from
two points at distance `r` and extending the limit partial isometry to the completion gives an
involution `σ ≠ 1` with `d(x, σ x) ≤ r` for all `x`; the subgroup `{1, σ}` lies in the ball of
radius `2r` about the identity.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3576

open Finset TopologicalSpace
open scoped BoundedContinuousFunction
open TopologyByExample.OpenProblems.Opit2Ch38To55 (IsUrysohnSphere)

/-! ### Part D: back and forth. -/

section BF

variable {X : Type*} [MetricSpace X]

/-- A set of pairs that is a partial isometry. -/
def IsPI (P : Set (X × X)) : Prop := ∀ p ∈ P, ∀ p' ∈ P, dist p.1 p'.1 = dist p.2 p'.2

lemma IsPI.snd_inj {P : Set (X × X)} (hP : IsPI P) {p p' : X × X} (hp : p ∈ P) (hp' : p' ∈ P)
    (h : p.2 = p'.2) : p.1 = p'.1 := by
  have := hP p hp p' hp'
  rw [h, dist_self] at this
  exact dist_eq_zero.1 this

lemma IsPI.fst_inj {P : Set (X × X)} (hP : IsPI P) {p p' : X × X} (hp : p ∈ P) (hp' : p' ∈ P)
    (h : p.1 = p'.1) : p.2 = p'.2 := by
  have := hP p hp p' hp'
  rw [h, dist_self] at this
  exact dist_eq_zero.1 this.symm

/-- A partial isometry with dense domain and range extends to a surjective isometry. -/
theorem exists_extend [CompleteSpace X] {Γ : Set (X × X)} (hΓ : IsPI Γ)
    (hD : Dense (Prod.fst '' Γ)) (hR : Dense (Prod.snd '' Γ)) :
    ∃ φ : X → X, Isometry φ ∧ Function.Surjective φ ∧ ∀ p ∈ Γ, φ p.1 = p.2 := by
  set D := Prod.fst '' Γ
  let g : D → X := fun x ↦ (Classical.choose x.property).2
  have hg : ∀ x : D, ∃ p ∈ Γ, p.1 = x ∧ p.2 = g x := fun x ↦
    ⟨_, (Classical.choose_spec x.property).1, (Classical.choose_spec x.property).2, rfl⟩
  have giso : Isometry g := Isometry.of_dist_eq fun x y ↦ by
    obtain ⟨p, hp, h1, h2⟩ := hg x
    obtain ⟨p', hp', h1', h2'⟩ := hg y
    rw [← h2, ← h2', ← hΓ p hp p' hp', h1, h1']
    rfl
  have hui : IsUniformInducing (Subtype.val : D → X) :=
    isUniformEmbedding_subtypeVal.isUniformInducing
  have hdr : DenseRange (Subtype.val : D → X) := hD.denseRange_subtypeVal
  set φ := (hui.isDenseInducing hdr).extend g
  have hφg : ∀ x : D, φ x = g x := uniformly_extend_of_ind hui hdr giso.uniformContinuous
  have hφc : Continuous φ :=
    (uniformContinuous_uniformly_extend hui hdr giso.uniformContinuous).continuous
  have hiso : Isometry φ := Isometry.of_dist_eq fun x y ↦
    hdr.induction_on₂ (p := fun x y ↦ dist (φ x) (φ y) = dist x y)
      (isClosed_eq ((hφc.comp continuous_fst).dist (hφc.comp continuous_snd))
        (continuous_fst.dist continuous_snd))
      (fun a b ↦ by rw [hφg, hφg, giso.dist_eq]; rfl) x y
  have hΓφ : ∀ p ∈ Γ, φ p.1 = p.2 := fun p hp ↦ by
    have := hφg ⟨p.1, ⟨p, hp, rfl⟩⟩
    obtain ⟨p', hp', h1, h2⟩ := hg ⟨p.1, ⟨p, hp, rfl⟩⟩
    rw [this, ← h2]
    exact (hΓ.fst_inj hp hp' h1.symm).symm
  refine ⟨φ, hiso, fun y ↦ ?_, hΓφ⟩
  have hclosed : IsClosed (Set.range φ) := hiso.isClosedEmbedding.isClosed_range
  have hdense : Dense (Set.range φ) :=
    hR.mono (by rintro _ ⟨p, hp, rfl⟩; exact ⟨p.1, hΓφ p hp⟩)
  have : y ∈ closure (Set.range φ) := hdense.closure_eq ▸ Set.mem_univ y
  rwa [hclosed.closure_eq] at this

lemma isPI_iUnion {P : ℕ → Set (X × X)} (hmono : ∀ k, P k ⊆ P (k + 1)) (hP : ∀ k, IsPI (P k)) :
    IsPI (⋃ k, P k) := by
  intro p hp p' hp'
  obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hp
  obtain ⟨j, hj⟩ := Set.mem_iUnion.1 hp'
  have hm : Monotone P := monotone_nat_of_le_succ hmono
  exact hP (max i j) p (hm (le_max_left i j) hi) p' (hm (le_max_right i j) hj)

lemma isPI_swap {P : Set (X × X)} (hP : IsPI P) : IsPI (Prod.swap '' P) := by
  rintro _ ⟨p, hp, rfl⟩ _ ⟨p', hp', rfl⟩
  exact (hP p hp p' hp').symm

variable [DecidableEq X] (hE : HasExt X) (hdiam : ∀ x y : X, dist x y ≤ 1)
include hE hdiam

/-- One forth step. -/
lemma forth {P : Finset (X × X)} (hP : IsPI (P : Set (X × X))) (x : X) :
    ∃ y, IsPI (↑(insert (x, y) P) : Set (X × X)) := by
  classical
  let f : X → ℝ := fun b ↦ if h : ∃ p ∈ P, p.2 = b then dist x (Classical.choose h).1 else 0
  have hf : ∀ p ∈ P, f p.2 = dist x p.1 := by
    intro p hp
    have h : ∃ p' ∈ P, p'.2 = p.2 := ⟨p, hp, rfl⟩
    simp only [f, h, ↓reduceDIte]
    rw [hP.snd_inj (Classical.choose_spec h).1 hp (Classical.choose_spec h).2]
  obtain ⟨y, hy⟩ := hE (P.image Prod.snd) f (by
    refine ⟨fun a ha b hb ↦ ?_, fun a ha ↦ ?_⟩
    · obtain ⟨p, hp, rfl⟩ := mem_image.1 ha
      obtain ⟨p', hp', rfl⟩ := mem_image.1 hb
      rw [hf p hp, hf p' hp', ← hP p hp p' hp']
      refine ⟨?_, by linarith [dist_triangle p.1 x p'.1, dist_comm x p.1]⟩
      have := abs_dist_sub_le p.1 p'.1 x
      rwa [dist_comm p.1 x, dist_comm p'.1 x] at this
    · obtain ⟨p, hp, rfl⟩ := mem_image.1 ha
      rw [hf p hp]
      exact ⟨dist_nonneg, hdiam _ _⟩)
  refine ⟨y, fun p hp p' hp' ↦ ?_⟩
  have key : ∀ q ∈ P, dist x q.1 = dist y q.2 := fun q hq ↦ by
    rw [hy q.2 (mem_image_of_mem _ hq), hf q hq]
  rcases mem_insert.1 hp with rfl | hp <;> rcases mem_insert.1 hp' with rfl | hp'
  · simp only [dist_self]
  · exact key p' hp'
  · rw [dist_comm, key p hp, dist_comm]
  · exact hP p hp p' hp'

/-- One back step. -/
lemma back {P : Finset (X × X)} (hP : IsPI (P : Set (X × X))) (y : X) :
    ∃ x, IsPI (↑(insert (x, y) P) : Set (X × X)) := by
  classical
  obtain ⟨x, hx⟩ := forth hE hdiam (P := P.image Prod.swap)
    (by rw [coe_image]; exact isPI_swap hP) y
  refine ⟨x, ?_⟩
  have := isPI_swap hx
  convert this using 1
  ext q
  simp only [coe_insert, coe_image, Set.mem_insert_iff, Set.mem_image]
  constructor
  · rintro (rfl | hq)
    · exact ⟨(y, x), Or.inl rfl, rfl⟩
    · exact ⟨q.swap, Or.inr ⟨q, hq, rfl⟩, Prod.swap_swap q⟩
  · rintro ⟨r, hr | ⟨q', hq', rfl⟩, rfl⟩
    · left; rw [hr]; rfl
    · right; simpa only [Prod.swap_swap, SetLike.mem_coe] using hq'


omit [DecidableEq X] in
/-- One step of the involution construction. -/
lemma invStep {P : Finset (X × X)} (hP : IsPI (P : Set (X × X))) (hsym : ∀ p ∈ P, p.swap ∈ P)
    (hne : P.Nonempty) {r : ℝ} (hr : ∀ p ∈ P, dist p.1 p.2 ≤ r) (x : X) :
    ∃ Q : Finset (X × X), P ⊆ Q ∧ IsPI (Q : Set (X × X)) ∧ (∀ p ∈ Q, p.swap ∈ Q) ∧
      (∀ p ∈ Q, dist p.1 p.2 ≤ r) ∧ ∃ y, (x, y) ∈ Q := by
  classical
  by_cases hx : ∃ p ∈ P, p.1 = x
  · obtain ⟨p, hp, rfl⟩ := hx
    exact ⟨P, subset_rfl, hP, hsym, hr, p.2, hp⟩
  push Not at hx
  obtain ⟨p0, hp0⟩ := id hne
  have hx2 : ∀ p ∈ P, p.2 ≠ x := fun p hp h ↦ hx p.swap (hsym p hp) h
  set t := P.sup' hne fun p ↦ |dist x p.2 - dist x p.1| with ht
  have ht0 : 0 ≤ t := by
    rw [ht, Finset.le_sup'_iff]
    exact ⟨p0, hp0, abs_nonneg _⟩
  have ht1 : t ≤ 1 := by
    rw [ht, Finset.sup'_le_iff]
    intro p _
    rw [abs_le]
    constructor <;> linarith [hdiam x p.1, hdiam x p.2, dist_nonneg (x := x) (y := p.1),
      dist_nonneg (x := x) (y := p.2)]
  have htr : t ≤ r := by
    rw [ht, Finset.sup'_le_iff]
    intro p hp
    have := abs_dist_sub_le p.2 p.1 x
    rw [dist_comm p.2 x, dist_comm p.1 x, dist_comm p.2 p.1] at this
    exact this.trans (hr p hp)
  let g : X → ℝ := fun b ↦ if h : ∃ p ∈ P, p.2 = b then dist x (Classical.choose h).1 else 0
  have hg : ∀ p ∈ P, g p.2 = dist x p.1 := by
    intro p hp
    have h : ∃ p' ∈ P, p'.2 = p.2 := ⟨p, hp, rfl⟩
    simp only [g, h, ↓reduceDIte]
    rw [hP.snd_inj (Classical.choose_spec h).1 hp (Classical.choose_spec h).2]
  let f : X → ℝ := fun z ↦ if z = x then t else g z
  have hfx : f x = t := by simp only [↓reduceIte, f]
  have hfp : ∀ p ∈ P, f p.2 = dist x p.1 := fun p hp ↦ by
    simp only [f, hx2 p hp, ↓reduceIte]; exact hg p hp
  -- the pair condition between `x` and the old points
  have hpair : ∀ p ∈ P, |t - dist x p.1| ≤ dist x p.2 ∧ dist x p.2 ≤ t + dist x p.1 := by
    intro p hp
    have hle : |dist x p.2 - dist x p.1| ≤ t := by
      rw [ht, Finset.le_sup'_iff]; exact ⟨p, hp, le_rfl⟩
    rw [abs_le] at hle
    refine ⟨abs_le.2 ⟨by linarith, ?_⟩, by linarith⟩
    obtain ⟨q, hq, hqe⟩ := P.exists_mem_eq_sup' hne fun p ↦ |dist x p.2 - dist x p.1|
    rw [ht, hqe]
    -- `d(p.1, q.2) = d(p.2, q.1)` from the pairs `p` and `q.swap`
    have hiso := hP p hp q.swap (hsym q hq)
    simp only [Prod.fst_swap, Prod.snd_swap] at hiso
    rcases abs_cases (dist x q.2 - dist x q.1) with ⟨e, -⟩ | ⟨e, -⟩ <;> rw [e]
    · linarith [dist_triangle x p.1 q.2, dist_triangle p.2 x q.1, dist_comm p.2 x]
    · have hiso' := hP p hp q (hq)
      have hiso2 := hP p.swap (hsym p hp) q hq
      simp only [Prod.fst_swap, Prod.snd_swap] at hiso2
      linarith [dist_triangle x p.2 q.1, dist_triangle p.1 x q.2, dist_comm p.1 x]
  obtain ⟨y, hy⟩ := hE (insert x (P.image Prod.snd)) f (by
    refine ⟨fun a ha b hb ↦ ?_, fun a ha ↦ ?_⟩
    · rcases mem_insert.1 ha with rfl | ha1 <;> rcases mem_insert.1 hb with rfl | hb1
      · simp only [hfx, sub_self, abs_zero, dist_self, Std.le_refl, nonneg_add_self_iff, ht0,
          and_self]
      · obtain ⟨p, hp, rfl⟩ := mem_image.1 hb1
        rw [hfx, hfp p hp]; exact hpair p hp
      · obtain ⟨p, hp, rfl⟩ := mem_image.1 ha1
        rw [hfx, hfp p hp, abs_sub_comm, add_comm, dist_comm p.2]
        exact hpair p hp
      · obtain ⟨p, hp, rfl⟩ := mem_image.1 ha1
        obtain ⟨p', hp', rfl⟩ := mem_image.1 hb1
        rw [hfp p hp, hfp p' hp', ← hP p hp p' hp']
        refine ⟨?_, by linarith [dist_triangle p.1 x p'.1, dist_comm x p.1]⟩
        have := abs_dist_sub_le p.1 p'.1 x
        rwa [dist_comm p.1 x, dist_comm p'.1 x] at this
    · rcases mem_insert.1 ha with rfl | ha
      · rw [hfx]; exact ⟨ht0, ht1⟩
      · obtain ⟨p, hp, rfl⟩ := mem_image.1 ha
        rw [hfp p hp]; exact ⟨dist_nonneg, hdiam _ _⟩)
  have hyx : dist y x = t := by rw [hy x (mem_insert_self _ _), hfx]
  have hyp : ∀ p ∈ P, dist x p.1 = dist y p.2 := fun p hp ↦ by
    rw [hy p.2 (mem_insert_of_mem (mem_image_of_mem _ hp)), hfp p hp]
  refine ⟨insert (x, y) (insert (y, x) P), fun p hp ↦ mem_insert_of_mem (mem_insert_of_mem hp),
    ?_, ?_, ?_, y, mem_insert_self _ _⟩
  · -- isometry
    have key : ∀ q ∈ insert (x, y) (insert (y, x) P), ∀ p ∈ P, dist q.1 p.1 = dist q.2 p.2 := by
      intro q hq p hp
      rcases mem_insert.1 hq with rfl | hq
      · exact hyp p hp
      rcases mem_insert.1 hq with rfl | hq
      · have := hyp p.swap (hsym p hp)
        simp only [Prod.fst_swap, Prod.snd_swap] at this
        exact this.symm
      · exact hP q hq p hp
    intro q hq q' hq'
    rcases mem_insert.1 hq' with rfl | hq''
    · rcases mem_insert.1 hq with rfl | hq'''
      · simp only [dist_self]
      rcases mem_insert.1 hq''' with rfl | hq4
      · exact dist_comm _ _
      · rw [dist_comm, key (x, y) (mem_insert_self _ _) q hq4, dist_comm]
    rcases mem_insert.1 hq'' with rfl | hq5
    · rcases mem_insert.1 hq with rfl | hq'''
      · exact dist_comm _ _
      rcases mem_insert.1 hq''' with rfl | hq4
      · simp only [dist_self]
      · rw [dist_comm, key (y, x) (mem_insert_of_mem (mem_insert_self _ _)) q hq4, dist_comm]
    · exact key q hq q' hq5
  · intro p hp
    rcases mem_insert.1 hp with rfl | hp
    · exact mem_insert_of_mem (mem_insert_self _ _)
    rcases mem_insert.1 hp with rfl | hp
    · exact mem_insert_self _ _
    · exact mem_insert_of_mem (mem_insert_of_mem (hsym p hp))
  · intro p hp
    rcases mem_insert.1 hp with rfl | hp
    · simp only; rw [dist_comm, hyx]; exact htr
    rcases mem_insert.1 hp with rfl | hp
    · simp only; rw [hyx]; exact htr
    · exact hr p hp


/-- The bundled state of the involution construction. -/
def InvState (X : Type*) [MetricSpace X] (r : ℝ) : Type _ :=
  {P : Finset (X × X) // IsPI (P : Set (X × X)) ∧ (∀ p ∈ P, p.swap ∈ P) ∧ P.Nonempty ∧
    ∀ p ∈ P, dist p.1 p.2 ≤ r}

omit [DecidableEq X] in
/-- A small involution with a moved point. -/
theorem exists_small_involution [CompleteSpace X] [SeparableSpace X] [Nonempty X] {r : ℝ}
    (hr0 : 0 < r) (hr1 : r ≤ 1) :
    ∃ φ : X → X, Isometry φ ∧ Function.Surjective φ ∧ (∀ x, φ (φ x) = x) ∧
      (∀ x, dist x (φ x) ≤ r) ∧ ∃ x, φ x ≠ x := by
  classical
  obtain ⟨u, hu⟩ := exists_dense_seq X
  obtain ⟨b, hb⟩ := hE {u 0} (fun _ ↦ r) ⟨fun a ha c hc ↦ by
    rw [mem_singleton.1 ha, mem_singleton.1 hc]; simp [hr0.le], fun _ _ ↦ ⟨hr0.le, hr1⟩⟩
  have hb' : dist b (u 0) = r := hb _ (mem_singleton_self _)
  set a := u 0
  let P0 : Finset (X × X) := {(a, b), (b, a)}
  have hP0 : IsPI (P0 : Set (X × X)) := by
    intro p hp q hq
    simp only [P0, coe_insert, coe_singleton, Set.mem_insert_iff, Set.mem_singleton_iff] at hp hq
    rcases hp with rfl | rfl <;> rcases hq with rfl | rfl <;> simp [dist_comm]
  let s0 : InvState X r := ⟨P0, hP0, by
    intro p hp
    simp only [P0, mem_insert, mem_singleton] at hp ⊢
    rcases hp with rfl | rfl <;> simp, ⟨(a, b), mem_insert_self _ _⟩, by
    intro p hp
    simp only [P0, mem_insert, mem_singleton] at hp
    rcases hp with rfl | rfl
    · rw [dist_comm, hb']
    · rw [hb']⟩
  have hstep : ∀ (s : InvState X r) (x : X), ∃ s' : InvState X r, s.val ⊆ s'.val ∧
      ∃ y, (x, y) ∈ s'.val := fun s x ↦ by
    obtain ⟨h1, h2, h3, h4⟩ := s.property
    obtain ⟨Q, hPQ, hQ, hsym, hr, y, hy⟩ := invStep hE hdiam h1 h2 h3 h4 x
    exact ⟨⟨Q, hQ, hsym, ⟨_, hy⟩, hr⟩, hPQ, y, hy⟩
  choose nxt hnxt using hstep
  let S : ℕ → InvState X r := fun k ↦ Nat.rec s0 (fun k s ↦ nxt s (u k)) k
  have hS : ∀ k, S (k + 1) = nxt (S k) (u k) := fun _ ↦ rfl
  set Γ : Set (X × X) := ⋃ k, ((S k).val : Set (X × X))
  have hmono : ∀ k, ((S k).val : Set (X × X)) ⊆ (S (k + 1)).val := fun k ↦ by
    rw [hS]; exact_mod_cast (hnxt _ _).1
  have hΓ : IsPI Γ := isPI_iUnion hmono fun k ↦ (S k).property.1
  have hsymΓ : ∀ p ∈ Γ, p.swap ∈ Γ := fun p hp ↦ by
    obtain ⟨k, hk⟩ := Set.mem_iUnion.1 hp
    exact Set.mem_iUnion.2 ⟨k, (S k).property.2.1 p hk⟩
  have hrΓ : ∀ p ∈ Γ, dist p.1 p.2 ≤ r := fun p hp ↦ by
    obtain ⟨k, hk⟩ := Set.mem_iUnion.1 hp
    exact (S k).property.2.2.2 p hk
  have hdom : Set.range u ⊆ Prod.fst '' Γ := by
    rintro _ ⟨k, rfl⟩
    obtain ⟨y, hy⟩ := (hnxt (S k) (u k)).2
    exact ⟨(u k, y), Set.mem_iUnion.2 ⟨k + 1, by rw [hS]; exact_mod_cast hy⟩, rfl⟩
  have hD : Dense (Prod.fst '' Γ) := hu.mono hdom
  have hR : Dense (Prod.snd '' Γ) := hD.mono (by
    rintro _ ⟨p, hp, rfl⟩; exact ⟨p.swap, hsymΓ p hp, rfl⟩)
  obtain ⟨φ, hiso, hsurj, hφ⟩ := exists_extend hΓ hD hR
  have hφc := hiso.continuous
  have hab : (a, b) ∈ Γ := Set.mem_iUnion.2 ⟨0, by
    change (a, b) ∈ (P0 : Set (X × X)); simp [P0]⟩
  refine ⟨φ, hiso, hsurj, fun x ↦ ?_, fun x ↦ ?_, a, ?_⟩
  · have : φ ∘ φ = id := Continuous.ext_on hD (hφc.comp hφc) continuous_id (by
      rintro _ ⟨p, hp, rfl⟩
      simp only [Function.comp_apply, id, hφ p hp]
      exact hφ p.swap (hsymΓ p hp))
    exact congrFun this x
  · have hcl : IsClosed {x | dist x (φ x) ≤ r} := isClosed_le (continuous_id.dist hφc)
      continuous_const
    have hsub : Prod.fst '' Γ ⊆ {x | dist x (φ x) ≤ r} := by
      rintro _ ⟨p, hp, rfl⟩
      simp only [Set.mem_ofPred_eq, hφ p hp]
      exact hrΓ p hp
    exact hcl.closure_subset_iff.2 hsub (hD.closure_eq ▸ Set.mem_univ x)
  · rw [hφ _ hab]
    intro h
    simp only at h
    rw [h, dist_self] at hb'
    exact hr0.ne hb'

omit [DecidableEq X] in
/-- Finite ultrahomogeneity. -/
theorem homogeneous [CompleteSpace X] [SeparableSpace X] [Nonempty X] (F : Finset X)
    (f : F → X) (hf : ∀ a b : F, dist (f a) (f b) = dist a.val b.val) :
    ∃ φ : X → X, Function.Bijective φ ∧ Isometry φ ∧ ∀ a : F, φ a.val = f a := by
  classical
  obtain ⟨u, hu⟩ := exists_dense_seq X
  let St := {P : Finset (X × X) // IsPI (P : Set (X × X))}
  let P0 : Finset (X × X) := F.attach.image fun a ↦ (a.val, f a)
  have hP0 : IsPI (P0 : Set (X × X)) := by
    intro p hp q hq
    simp only [P0, coe_image, Set.mem_image, mem_coe, mem_attach, true_and] at hp hq
    obtain ⟨a, rfl⟩ := hp
    obtain ⟨c, rfl⟩ := hq
    exact (hf a c).symm
  have hstep : ∀ (s : St) (x : X), ∃ s' : St, s.val ⊆ s'.val ∧ (∃ y, (x, y) ∈ s'.val) ∧
      ∃ y, (y, x) ∈ s'.val := fun s x ↦ by
    obtain ⟨y, hy⟩ := forth hE hdiam s.property x
    obtain ⟨z, hz⟩ := back hE hdiam hy x
    exact ⟨⟨_, hz⟩, fun p hp ↦ mem_insert_of_mem (mem_insert_of_mem hp),
      ⟨y, mem_insert_of_mem (mem_insert_self _ _)⟩, z, mem_insert_self _ _⟩
  choose nxt hnxt using hstep
  let S : ℕ → St := fun k ↦ Nat.rec ⟨P0, hP0⟩ (fun k s ↦ nxt s (u k)) k
  have hS : ∀ k, S (k + 1) = nxt (S k) (u k) := fun _ ↦ rfl
  set Γ : Set (X × X) := ⋃ k, ((S k).val : Set (X × X))
  have hmono : ∀ k, ((S k).val : Set (X × X)) ⊆ (S (k + 1)).val := fun k ↦ by
    rw [hS]; exact_mod_cast (hnxt _ _).1
  have hΓ : IsPI Γ := isPI_iUnion hmono fun k ↦ (S k).property
  have hD : Dense (Prod.fst '' Γ) := hu.mono (by
    rintro _ ⟨k, rfl⟩
    obtain ⟨y, hy⟩ := (hnxt (S k) (u k)).2.1
    exact ⟨(u k, y), Set.mem_iUnion.2 ⟨k + 1, by rw [hS]; exact_mod_cast hy⟩, rfl⟩)
  have hR : Dense (Prod.snd '' Γ) := hu.mono (by
    rintro _ ⟨k, rfl⟩
    obtain ⟨y, hy⟩ := (hnxt (S k) (u k)).2.2
    exact ⟨(y, u k), Set.mem_iUnion.2 ⟨k + 1, by rw [hS]; exact_mod_cast hy⟩, rfl⟩)
  obtain ⟨φ, hiso, hsurj, hφ⟩ := exists_extend hΓ hD hR
  refine ⟨φ, ⟨hiso.injective, hsurj⟩, hiso, fun a ↦ ?_⟩
  have : (a.val, f a) ∈ Γ := Set.mem_iUnion.2 ⟨0, by
    change (a.val, f a) ∈ (P0 : Set (X × X)); simp [P0]⟩
  exact hφ _ this

omit [DecidableEq X] hdiam in
/-- Universality for finite metric spaces of diameter at most `1`. -/
theorem universal (M : Type*) [MetricSpace M] [Finite M] (hM : ∀ x y : M, dist x y ≤ 1)
    [Nonempty X] : ∃ e : M → X, Isometry e := by
  classical
  have key : ∀ S : Finset M, ∃ e : M → X, ∀ a ∈ S, ∀ b ∈ S, dist (e a) (e b) = dist a b := by
    intro S
    induction S using Finset.induction_on with
    | empty => exact ⟨fun _ ↦ Classical.arbitrary X, by simp⟩
    | insert m S hm ih =>
      obtain ⟨e, he⟩ := ih
      let g : X → ℝ := fun z ↦ if h : ∃ s ∈ S, e s = z then dist m (Classical.choose h) else 0
      have hg : ∀ s ∈ S, g (e s) = dist m s := by
        intro s hs
        have h : ∃ s' ∈ S, e s' = e s := ⟨s, hs, rfl⟩
        simp only [g, h, ↓reduceDIte]
        have h1 := (Classical.choose_spec h).1
        have h2 := he _ h1 s hs
        rw [(Classical.choose_spec h).2, dist_self] at h2
        rw [dist_eq_zero.1 h2.symm]
      obtain ⟨y, hy⟩ := hE (S.image e) g (by
        refine ⟨fun a ha c hc ↦ ?_, fun a ha ↦ ?_⟩
        · obtain ⟨s, hs, rfl⟩ := mem_image.1 ha
          obtain ⟨t, ht, rfl⟩ := mem_image.1 hc
          rw [hg s hs, hg t ht, he s hs t ht]
          refine ⟨?_, by linarith [dist_triangle s m t, dist_comm m s]⟩
          have := abs_dist_sub_le s t m
          rwa [dist_comm s m, dist_comm t m] at this
        · obtain ⟨s, hs, rfl⟩ := mem_image.1 ha
          rw [hg s hs]; exact ⟨dist_nonneg, hM _ _⟩)
      have hy' : ∀ s ∈ S, dist y (e s) = dist m s := fun s hs ↦ by
        rw [hy _ (mem_image_of_mem _ hs), hg s hs]
      refine ⟨Function.update e m y, fun a ha c hc ↦ ?_⟩
      have hne : ∀ s ∈ S, s ≠ m := fun s hs h ↦ hm (h ▸ hs)
      rcases mem_insert.1 ha with rfl | ha1 <;> rcases mem_insert.1 hc with rfl | hc1
      · simp only [Function.update_self, dist_self]
      · rw [Function.update_self, Function.update_of_ne (hne c hc1)]; exact hy' c hc1
      · rw [Function.update_self, Function.update_of_ne (hne a ha1), dist_comm, hy' a ha1,
          dist_comm]
      · rw [Function.update_of_ne (hne a ha1), Function.update_of_ne (hne c hc1)]
        exact he a ha1 c hc1
  have := Fintype.ofFinite M
  obtain ⟨e, he⟩ := key univ
  exact ⟨e, Isometry.of_dist_eq fun a b ↦ he a (mem_univ _) b (mem_univ _)⟩

end BF

/-! ### Part E: the space `UU` is a Urysohn sphere. -/

instance : Nonempty UU := ⟨cU 0⟩

theorem isUrysohnSphere_UU : IsUrysohnSphere UU := by
  classical
  refine ⟨inferInstance, inferInstance, dist_le_one_UU, fun F f hf ↦ ?_, fun M _ _ hM ↦ ?_⟩
  · exact homogeneous hasExt_UU dist_le_one_UU F f hf
  · exact universal hasExt_UU M hM


/-! ### Part F: the isometry group with the uniform metric. -/

/-- The isometry group of `UU`. -/
def IsoG : Type := UU ≃ᵢ UU

noncomputable instance : Group IsoG := inferInstanceAs (Group (UU ≃ᵢ UU))

instance : FunLike IsoG UU UU := inferInstanceAs (FunLike (UU ≃ᵢ UU) UU UU)

lemma isoG_mul_apply (g h : IsoG) (x : UU) : (g * h) x = g (h x) := rfl

lemma isoG_isometry (g : IsoG) : Isometry g := IsometryEquiv.isometry (show UU ≃ᵢ UU from g)

/-- `g` as a bounded continuous function. -/
noncomputable def toBCF (g : IsoG) : UU →ᵇ UU :=
  BoundedContinuousFunction.mkOfBound ⟨g, (isoG_isometry g).continuous⟩ 1
    fun _ _ ↦ dist_le_one_UU _ _

lemma toBCF_injective : Function.Injective toBCF := fun g h hgh ↦ by
  have : ∀ x, g x = h x := fun x ↦ DFunLike.congr_fun hgh x
  exact IsometryEquiv.ext (α := UU) (β := UU) this

noncomputable instance : MetricSpace IsoG := MetricSpace.induced toBCF toBCF_injective inferInstance

lemma isoG_dist_apply_le (g h : IsoG) (x : UU) : dist (g x) (h x) ≤ dist g h := by
  have := BoundedContinuousFunction.dist_coe_le_dist (f := toBCF g) (g := toBCF h) x
  exact this

lemma isoG_dist_le {g h : IsoG} {C : ℝ} (hC : 0 ≤ C) (H : ∀ x, dist (g x) (h x) ≤ C) :
    dist g h ≤ C := by
  have := (BoundedContinuousFunction.dist_le (f := toBCF g) (g := toBCF h) hC).2 H
  exact this

lemma isoG_inv_apply (g : IsoG) (x : UU) : g (g⁻¹ x) = x :=
  IsometryEquiv.apply_inv_self (α := UU) g x

instance : IsTopologicalGroup IsoG where
  continuous_mul := by
    refine (LipschitzWith.of_dist_le_mul (K := 2) fun p q ↦ ?_).continuous
    rw [Prod.dist_eq]
    push_cast
    refine isoG_dist_le (by positivity) fun x ↦ ?_
    rw [isoG_mul_apply, isoG_mul_apply]
    have h1 := dist_triangle (p.1 (p.2 x)) (p.1 (q.2 x)) (q.1 (q.2 x))
    have h2 := (isoG_isometry p.1).dist_eq (p.2 x) (q.2 x)
    have h3 := isoG_dist_apply_le p.2 q.2 x
    have h4 := isoG_dist_apply_le p.1 q.1 (q.2 x)
    have h5 := le_max_left (dist p.1 q.1) (dist p.2 q.2)
    have h6 := le_max_right (dist p.1 q.1) (dist p.2 q.2)
    linarith
  continuous_inv := by
    refine (LipschitzWith.of_dist_le_mul (K := 1) fun g h ↦ ?_).continuous
    push_cast
    rw [one_mul]
    refine isoG_dist_le dist_nonneg fun x ↦ ?_
    have h1 := (isoG_isometry h).dist_eq (g⁻¹ x) (h⁻¹ x)
    rw [isoG_inv_apply] at h1
    have h2 := isoG_dist_apply_le g h (g⁻¹ x)
    rw [isoG_inv_apply] at h2
    rw [← h1, dist_comm]
    exact h2

/-- The identification of `IsoG` with bijective isometries. -/
noncomputable def isoE : IsoG ≃ {φ : UU → UU // Function.Bijective φ ∧ Isometry φ} where
  toFun g := ⟨g, (show UU ≃ᵢ UU from g).bijective, isoG_isometry g⟩
  invFun φ := (⟨Equiv.ofBijective φ.val φ.property.1, φ.property.2⟩ : UU ≃ᵢ UU)
  left_inv _ := IsometryEquiv.ext (α := UU) (β := UU) fun _ ↦ rfl
  right_inv _ := rfl

lemma isOpen_iff_isoG (S : Set IsoG) : IsOpen S ↔ ∀ g ∈ S, ∃ ε : ℝ, 0 < ε ∧
    ∀ h : IsoG, (∀ x : UU, dist ((isoE g).val x) ((isoE h).val x) < ε) → h ∈ S := by
  rw [Metric.isOpen_iff]
  constructor
  · intro H g hg
    obtain ⟨ε, hε, hb⟩ := H g hg
    refine ⟨ε / 2, by positivity, fun h hh ↦ hb ?_⟩
    rw [Metric.mem_ball, dist_comm]
    have := isoG_dist_le (g := g) (h := h) (by positivity) fun x ↦ (hh x).le
    linarith
  · intro H g hg
    obtain ⟨ε, hε, hb⟩ := H g hg
    refine ⟨ε, hε, fun h hh ↦ hb h fun x ↦ ?_⟩
    rw [Metric.mem_ball, dist_comm] at hh
    exact (isoG_dist_apply_le g h x).trans_lt hh

/-- The answer to Pestov's question is negative. -/
theorem disproved :
    ¬ TopologyByExample.OpenProblems.Opit2Ch38To55.PestovUrysohnSphereIsometryNoSmallSubgroups := by
  intro H
  obtain ⟨V, hV, h1, hsub⟩ := H UU isUrysohnSphere_UU IsoG isoE inferInstance (fun _ ↦ rfl)
    (fun _ _ _ ↦ rfl) isOpen_iff_isoG
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV 1 h1
  classical
  obtain ⟨φ, hiso, hsurj, hinv, hsmall, x0, hx0⟩ := exists_small_involution hasExt_UU
    dist_le_one_UU (r := min (ε / 2) 1) (by positivity) (min_le_right _ _)
  let σ : IsoG := isoE.symm ⟨φ, ⟨hiso.injective, hsurj⟩, hiso⟩
  have hσ : ∀ x, σ x = φ x := fun _ ↦ rfl
  have hσσ : σ * σ = 1 := IsometryEquiv.ext (α := UU) (β := UU) fun x ↦ hinv x
  have hσinv : σ⁻¹ = σ := inv_eq_of_mul_eq_one_right hσσ
  have hpow : ∀ k : ℤ, σ ^ k = 1 ∨ σ ^ k = σ := by
    intro k
    induction k using Int.induction_on with
    | zero => left; simp only [zpow_ofNat, pow_zero]
    | succ k ih =>
      rw [zpow_add_one]
      rcases ih with h | h <;> rw [h]
      · right; exact one_mul σ
      · left; exact hσσ
    | pred k ih =>
      rw [zpow_sub_one, hσinv]
      rcases ih with h | h <;> rw [h]
      · right; exact one_mul σ
      · left; exact hσσ
  have hσV : σ ∈ V := hball (by
    rw [Metric.mem_ball]
    have : dist σ 1 ≤ min (ε / 2) 1 := isoG_dist_le (by positivity) fun x ↦ by
      rw [hσ, dist_comm]; exact hsmall x
    linarith [min_le_left (ε / 2) 1])
  have hsubV : ((Subgroup.zpowers σ : Subgroup IsoG) : Set IsoG) ⊆ V := by
    rintro _ ⟨k, rfl⟩
    rcases hpow k with h | h
    · simp only [h]; exact h1
    · simp only [h]; exact hσV
  have := hsub _ hsubV ⟨σ, Subgroup.mem_zpowers σ⟩
  apply hx0
  rw [← hσ]
  simp only at this
  rw [this]
  rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp3576

end
end _Consolidated_017

-- Source: Bohr/Product.lean
section _Consolidated_018

/-!
# Removing the exceptional axis

We prove Lemma 4 of *A Bohr recurrent set of integers with a finitely
colorable distance graph*, Hexagon 2612.01885v1 (Ryan Alweiss, submitting
contributor), allowing 32 auxiliary colours. Take a new odd prime cycle
per axis. A step on axis a is accompanied by adding one at a and
subtracting one at a different axis b. The pigeonhole principle lets us
choose a and b whose images are close under every prescribed character.
Reading the cycle colour at the current level handles the exceptional axis.

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.Bohr

noncomputable section

private theorem close_pair (d : ℕ) {δ : ℝ} (hd : 0 < δ) :
    ∃ n : ℕ, 0 < n ∧ ∀ f : Fin n → Fin d → UnitAddCircle,
      ∃ i j, i ≠ j ∧ ∀ l, ‖f i l - f j l‖ < δ := by
  obtain ⟨S,_,hs,hcov⟩ := (isCompact_univ (X := Fin d → UnitAddCircle)).finite_cover_balls
    (half_pos hd)
  let _ := hs.fintype
  refine ⟨Fintype.card S + 1, Nat.succ_pos _, fun f ↦ ?_⟩
  have hf (i) : ∃ a : S, dist (f i) a.val < δ / 2 := by
    obtain ⟨a,ha,he⟩ := Set.mem_iUnion₂.mp (hcov (Set.mem_univ (f i)))
    exact ⟨⟨a,ha⟩,he⟩
  choose g hg using hf
  obtain ⟨i,j,hij,he⟩ := Fintype.exists_ne_map_eq_of_card_lt g (by rw [Fintype.card_fin]; omega)
  refine ⟨i,j,hij,fun l ↦ ?_⟩
  have hi := hg i
  rw [he] at hi
  rw [← dist_eq_norm]
  apply lt_of_le_of_lt (dist_le_pi_dist (f i) (f j) l)
  exact (dist_triangle_right _ _ (g j).val).trans_lt
    ((add_lt_add hi (hg j)).trans_eq (add_halves δ))

private theorem primes (n b : ℕ) (hb : 0 < b) :
    ∃ q : Fin n → ℕ, (∀ i, 2 < q i) ∧ (∀ i, Odd (q i)) ∧
      (Pairwise fun i j ↦ Nat.Coprime (q i) (q j)) ∧ ∀ i, Nat.Coprime b (q i) := by
  let P := {p : ℕ | Nat.Prime p ∧ b + 2 < p}
  have hi : P.Infinite := by
    apply Set.infinite_of_forall_exists_gt
    intro a
    obtain ⟨p,hp,h⟩ := Nat.exists_infinite_primes (a + b + 3)
    exact ⟨p,⟨h, by omega⟩,by omega⟩
  let e := Set.Infinite.natEmbedding P hi
  have h (i : ℕ) : Nat.Prime (e i).val ∧ b + 2 < (e i).val := (e i).property
  refine ⟨fun i ↦ (e i.val).val, fun i ↦ lt_trans (by omega) (h i.val).2,
    fun i ↦ (h i.val).1.odd_of_ne_two (by have := (h i.val).2; omega), ?_, ?_⟩
  · intro i j hij
    apply (Nat.coprime_primes (h i.val).1 (h j.val).1).mpr
    exact fun he ↦ hij (Fin.ext (e.injective (Subtype.ext he)))
  · intro i
    exact ((h i.val).1.coprime_iff_not_dvd.mpr (fun hd ↦
      (show b < (e i.val).val by have := (h i.val).2; omega).not_ge
        (Nat.le_of_dvd hb hd))).symm

private def three {p : ℕ} (x : ZMod p) : Fin 3 :=
  if x.val = 0 then 2 else ⟨x.val % 2, by omega⟩

private theorem three_step {p : ℕ} (hp : 2 < p) (x : ZMod p) :
    three (x + 1) ≠ three x := by
  have : Fact (1 < p) := ⟨by omega⟩
  have h := x.val_lt
  have hv : (x + 1).val = (x.val + 1) % p := by rw [ZMod.val_add, ZMod.val_one]
  by_cases hx : x.val + 1 < p
  · rw [Nat.mod_eq_of_lt hx] at hv
    unfold three
    split <;> split <;> intro e <;> have := congrArg Fin.val e <;> norm_num at this <;> omega
  have he : (x + 1).val = 0 := by rw [hv, show x.val + 1 = p by omega, Nat.mod_self]
  unfold three
  split <;> split <;> intro e <;> have := congrArg Fin.val e <;> norm_num at this <;> omega

private abbrev Palette := Fin 2 × Fin 32 × Fin 3

private theorem cyclic {G : Type} [AddCommGroup G] [Finite G] [IsAddCyclic G]
    (ho : Odd (Nat.card G)) (c : G → Palette) (d : ℕ) (ε : ℝ)
    (h : ∀ χ : Fin d → G →+ UnitAddCircle, ∃ s,
      (∀ i, ‖χ i s‖ < ε) ∧ ∀ x, c (x + s) ≠ c x) :
    ∃ (q : ℕ) (_ : NeZero q) (f : ZMod q → Fin 192), Odd q ∧
      ∀ χ : Fin d → ZMod q →+ UnitAddCircle, ∃ s,
        (∀ i, ‖χ i s‖ < ε) ∧ ∀ x, f (x + s) ≠ f x := by
  let e : ZMod (Nat.card G) ≃+ G := zmodAddCyclicAddEquiv inferInstance
  let a : Palette ≃ Fin 192 := Fintype.equivFinOfCardEq (by simp [Palette])
  refine ⟨Nat.card G, ⟨Nat.card_pos.ne'⟩, fun x ↦ a (c (e x)), ho, fun χ ↦ ?_⟩
  obtain ⟨s,hs,he⟩ := h fun i ↦ (χ i).comp e.symm.toAddMonoidHom
  refine ⟨e.symm s,hs,fun x hx ↦ he (e x) ?_⟩
  simpa only [map_add, AddEquiv.apply_symm_apply] using a.injective hx

private theorem odd_pi {ι : Type} [Finite ι] (V : ι → Type)
    [∀ i, Fintype (V i)] (h : ∀ i, Odd (Fintype.card (V i))) :
    Odd (Nat.card ((i : ι) → V i)) := by
  classical
  let _ := Fintype.ofFinite ι
  rw [Nat.card_eq_fintype_card, Fintype.card_pi]
  exact Finset.prod_induction _ Odd (fun _ _ a b ↦ a.mul b) odd_one (fun i _ ↦ h i)

/-- Passing from the single exceptional axis to a fixed bound of 192 colours. -/
public theorem cyclic_of_axes
    (h : ∀ (n d : ℕ) (δ : ℝ), 0 < n → 0 < δ → AxisTests n d δ) :
    CyclicTests 192 := by
  classical
  intro d ε he
  obtain ⟨n,hn,hclose⟩ := close_pair d (half_pos he)
  obtain ⟨V,inst,fin,cy,B,t,g,hodd,hcop,hr,hedge⟩ := h n d (ε/2) hn (half_pos he)
  let X := (i : Fin n) → V i
  have hx : IsAddCyclic X := cyclic_pi V hcop
  obtain ⟨q,hq,ho,hpair,hprime⟩ := primes n (Nat.card X) Nat.card_pos
  let W (i : Fin n) := ZMod (q i)
  have hnz (i : Fin n) : NeZero (q i) := ⟨by have := hq i; omega⟩
  let Y := (i : Fin n) → W i
  have hw (i) : Fintype.card (W i) = q i := ZMod.card _
  have hy : IsAddCyclic Y := cyclic_pi W (by simpa only [hw])
  have hp : Nat.Coprime (Nat.card X) (Nat.card Y) := by
    unfold Y
    rw [Nat.card_eq_fintype_card (α := (i : Fin n) → W i), Fintype.card_pi,
      Nat.coprime_prod_right_iff]
    exact fun i _ ↦ by rw [hw]; exact hprime i
  have hxy : IsAddCyclic (X × Y) := AddGroup.isAddCyclic_prod_iff.mpr ⟨hx,hy,hp⟩
  have hod : Odd (Nat.card (X × Y)) := by
    rw [Nat.card_prod]
    exact (odd_pi V hodd).mul (odd_pi W (fun i ↦ by rw [hw]; exact ho i))
  let col (x : X × Y) : Palette :=
    (⟨(t x.1).val % 2, by omega⟩, g x.1, three (x.2 (t x.1)))
  apply cyclic hod col
  intro χ
  let e (i : Fin n) : Y := Pi.single i 1
  obtain ⟨i,j,hij,he'⟩ := hclose fun i l ↦ χ l (0,e i)
  let emb : V i →+ X × Y := (AddMonoidHom.inl X Y).comp (AddMonoidHom.single V i)
  obtain ⟨s,hs,hsmall⟩ := hr i (fun l ↦ (χ l).comp emb)
  refine ⟨(Pi.single i s, e i - e j), ?_, ?_⟩
  · intro l
    have heq : (Pi.single i s, e i - e j) = emb s + ((0,e i) - (0,e j)) := by
      ext <;> simp [emb]
      rfl
    rw [heq, map_add, map_sub]
    exact (norm_add_le _ _).trans_lt
      ((add_lt_add (hsmall l) (he' l)).trans_eq (add_halves ε))
  · rintro ⟨v,w⟩ hc
    let v' := v + Pi.single i s
    have hc' : (t v').val % 2 = (t v).val % 2 :=
      congrArg (fun c : Palette ↦ c.1.val) hc
    obtain ⟨h1,h2,hh⟩ := hedge i s hs v
    change (t v).val ≤ (t v').val + 1 at h1
    change (t v').val ≤ (t v).val + 1 at h2
    have ht : t v = t v' := Fin.ext (by omega)
    have hi : t v = i := by
      by_contra hne
      exact hh ht hne (congrArg (fun c : Palette ↦ c.2.1) hc).symm
    have hw' : three ((w + (e i - e j)) (t v')) = three (w (t v)) :=
      congrArg (fun c : Palette ↦ c.2.2) hc
    rw [← ht,hi] at hw'
    apply three_step (hq i) (w i)
    change three (w i + ((Pi.single i 1 : (l : Fin n) → W l) i -
      (Pi.single j 1 : (l : Fin n) → W l) i)) = _ at hw'
    simpa only [Pi.single_eq_same, Pi.single_eq_of_ne hij, sub_zero] using hw'

end
end TopologyByExample.OpenProblems.Solutions.Bohr

end _Consolidated_018

-- Source: TbeOp0463.lean
section _Consolidated_019

/-!
# Counterexamples to Pestov's questions on free compact actions

In any Boolean group, an element joined to the identity by a path has a fixed point
in each continuous action on a nonempty compact Hausdorff space. Indeed, a fixed-point-free
element would give a finite coloring of an orbit which separates every pair differing
by a small perturbation of that element. Decompose the element into small factors to
contradict the finite coloring lemma. The pointed free Boolean group on the interval
therefore answers Questions 4 and 5 of Pestov (Open Problems in Topology II, Ch. 44)
in the negative.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Filter Set Topology
open scoped Pointwise unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0463

open Opit2Ch38To55

variable {G : Type} [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- Make all subproducts of at most d factors small, independently of the list length. -/
private theorem small_products (d : ℕ) {W : Set G} (hW : W ∈ 𝓝 1) :
    ∃ V ∈ 𝓝 (1 : G), ∀ (n : ℕ) (a : Fin n → G), (∀ i, a i ∈ V) →
      ∀ J : Finset (Fin n), J.card ≤ d → (∏ i ∈ J, a i) ∈ W := by
  induction d generalizing W with
  | zero =>
    refine ⟨W, hW, fun n a ha J hJ => ?_⟩
    have : J = ∅ := Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero hJ)
    simpa only [this, Finset.prod_empty] using (mem_of_mem_nhds hW)
  | succ d ih =>
    obtain ⟨U, hu, hu₁, hmul⟩ := exists_open_nhds_one_mul_subset hW
    obtain ⟨V, hv, hprod⟩ := ih (hu.mem_nhds hu₁)
    refine ⟨U ∩ V, inter_mem (hu.mem_nhds hu₁) hv, fun n a ha J hJ => ?_⟩
    rcases J.eq_empty_or_nonempty with rfl | ⟨i, hi⟩
    · simpa only [Finset.prod_empty] using (mem_of_mem_nhds hW)
    rw [← J.mul_prod_erase a hi]
    apply hmul
    refine Set.mul_mem_mul (ha i).1 (hprod n a (fun j => (ha j).2) (J.erase i) ?_)
    rw [Finset.card_erase_of_mem hi]
    omega

/-- In a Boolean group the subgroup generated by an identity neighborhood consists
of finite products of its members, and contains every path starting at the identity. -/
private theorem decompose (hb : ∀ x : G, x * x = 1) {γ : I → G}
    (hγ : Continuous γ) (h₀ : γ 0 = 1) {V : Set G} (hV : V ∈ 𝓝 1) :
    ∃ (n : ℕ) (a : Fin n → G), (∀ i, a i ∈ V) ∧ ∏ i, a i = γ 1 := by
  let H := Subgroup.closure V
  have ho : IsOpen (H : Set G) :=
    H.isOpen_of_mem_nhds (mem_of_superset hV Subgroup.subset_closure)
  have hc : IsClopen (H : Set G) := ⟨H.isClosed_of_isOpen ho, ho⟩
  have hall := (hc.preimage hγ).eq_univ ⟨0, show γ 0 ∈ H from h₀.symm ▸ H.one_mem⟩
  have hmem : γ 1 ∈ Subgroup.closure V := by
    change (1 : I) ∈ γ ⁻¹' (H : Set G)
    rw [hall]
    exact mem_univ _
  have hprod : ∃ (n : ℕ) (a : Fin n → V), (∏ i, (a i : G)) = γ 1 := by
    generalize γ 1 = g at hmem ⊢
    induction hmem using Subgroup.closure_induction with
    | mem x hx => exact ⟨1, fun _ => ⟨x, hx⟩, by simp⟩
    | one => exact ⟨0, Fin.elim0, by simp only [Finset.univ_eq_empty, Finset.prod_empty]⟩
    | mul x y _ _ ihx ihy =>
      obtain ⟨n, a, ha⟩ := ihx
      obtain ⟨m, b, hb'⟩ := ihy
      exact ⟨n + m, Fin.append a b, by
        simp only [Fin.prod_univ_add, Fin.append_left, Fin.append_right, ha, hb']⟩
    | inv x _ ih => rwa [inv_eq_of_mul_eq_one_right (hb x)]
  obtain ⟨n, a, ha⟩ := hprod
  exact ⟨n, fun i => (a i).val, fun i => (a i).property, ha⟩

variable {X : Type} [TopologicalSpace X] [T2Space X] {act : G → X → X}

private theorem separate (ha : IsGAction act) (g : G) (z : X) (hz : act g z ≠ z) :
    ∃ (U : Set X) (W : Set G), IsOpen U ∧ z ∈ U ∧ W ∈ 𝓝 1 ∧
      ∀ w ∈ W, ∀ x ∈ U, act (g * w) x ∉ U := by
  obtain ⟨A, B, hA, hB, hgz, hz', hd⟩ := t2_separation hz
  have ht : Continuous (fun p : G × X => act (g * p.1) p.2) :=
    ha.1.comp ((continuous_const.mul continuous_fst).prodMk continuous_snd)
  have hm : act (g * 1) z ∈ A := by simpa only [mul_one] using hgz
  obtain ⟨W, V, hW, hw, hV, hv, hs⟩ :=
    mem_nhds_prod_iff'.mp ((hA.preimage ht).mem_nhds (x := (1, z)) hm)
  exact ⟨V ∩ B, W, hV.inter hB, ⟨hv, hz'⟩, hW.mem_nhds hw, fun w wh x hx h =>
    Set.disjoint_left.mp hd (hs (a := (w, x)) ⟨wh, hx.1⟩) h.2⟩

/-- Endpoints of paths from the identity in a Boolean group have fixed points
in every continuous action on a nonempty compact Hausdorff space. -/
public theorem exists_fixed [CompactSpace X] [Nonempty X] (hb : ∀ x : G, x * x = 1)
    {γ : I → G} (hγ : Continuous γ) (h₀ : γ 0 = 1) (ha : IsGAction act) :
    ∃ z : X, act (γ 1) z = z := by
  classical
  by_contra! hn
  choose U W hu hz hw hs using fun z => separate ha (γ 1) z (hn z)
  obtain ⟨s, hcover⟩ := isCompact_univ.elim_finite_subcover U hu
    (fun z _ => mem_iUnion.mpr ⟨z, hz z⟩)
  have hm : (⋂ z ∈ s, W z) ∈ 𝓝 (1 : G) :=
    (biInter_finset_mem s).mpr fun z _ => hw z
  obtain ⟨V, hv, hsmall⟩ := small_products s.card hm
  obtain ⟨n, a, haV, hap⟩ := decompose hb hγ h₀ hv
  obtain ⟨z₀⟩ := ‹Nonempty X›
  have hchoice (x : G) : ∃ z : s, act x z₀ ∈ U z := by
    obtain ⟨z, hzs, h⟩ := mem_iUnion₂.mp (hcover (mem_univ (act x z₀)))
    exact ⟨⟨z, hzs⟩, h⟩
  choose c hc using hchoice
  obtain ⟨x, y, J, he, hj, hy⟩ := color hb a (fun g => s.equivFin (c g))
  have hxy := s.equivFin.injective he
  have hW := mem_iInter₂.mp (hsmall n a haV J hj) (c x).val (c x).property
  apply hs _ _ hW _ (hc x)
  rw [← ha.2.2, mul_comm _ x, ← mul_assoc, ← hap, ← hy, hxy]
  exact hc y

/-- Pestov Question 5 (TBE-OP-0878) fails for the pointed free Boolean group. -/
public theorem disproved_abelian : ¬ PestovAbelianKOmegaGroupFreeCompactAction := by
  obtain ⟨G, gr, t, ht, hT, hk, hb, γ, hγ, h₀, h₁⟩ := exists_interval_group
  intro h
  obtain ⟨X, u, act, hX, hT', hn, ha, hf⟩ := h G ht hT hk
  obtain ⟨x, hx⟩ := exists_fixed hb hγ h₀ ha
  exact h₁ (hf _ x hx)

/-- Pestov Question 4 (TBE-OP-0463) fails by the same abelian example. -/
public theorem disproved : ¬ PestovKOmegaGroupFreeCompactAction := by
  intro h
  exact disproved_abelian fun G _ _ => h G

end TopologyByExample.OpenProblems.Solutions.TbeOp0463

end _Consolidated_019

-- Source: TbeOp0879/Blocks.lean
section _Consolidated_020

/-!
# Small subgroups supported on a single block

This version of the diagonal argument in Tsankov, *Automatic continuity for the unitary
group*, Proc. Amer. Math. Soc. 141 (2013), Lemmas 5–6, uses shifts on copies indexed by
the integers. A shift and a half-line diagonal have commutator supported on one copy.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.PestovUnitary

open TopologyByExample.OpenProblems.Solutions.IsometryGroups
open UnitarySOT

/-- A symmetric subadditive displacement with countable covers by sets of small diameter. -/
structure Displacement (G : Type) [Group G] where
  /-- The displacement assigned to each group element. -/
  len : G → ℝ
  inv : ∀ g, len g⁻¹ = len g
  mul : ∀ u v, len (u * v) ≤ len u + len v
  cover : ∀ ε : ℝ, 0 < ε → ∃ c : G → ℕ, ∀ u v, c u = c v → len (u⁻¹ * v) ≤ ε

variable {G : Type} [Group G]

/-- Two members of a family indexed by subsets of the naturals must be close. -/
theorem Displacement.pair (L : Displacement G) (f : Set ℕ → G) {ε : ℝ} (hε : 0 < ε) :
    ∃ s t : Set ℕ, s ≠ t ∧ L.len ((f s)⁻¹ * f t) ≤ ε := by
  obtain ⟨c, hc⟩ := L.cover ε hε
  have h := Function.cantor_injective (c ∘ f)
  unfold Function.Injective at h
  push Not at h
  obtain ⟨s, t, hst, hne⟩ := h
  exact ⟨s, t, hne, hc _ _ hst⟩

variable {H K : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
  [NormedAddCommGroup K] [InnerProductSpace ℂ K]

private abbrev Blocks (ι V : Type) [NormedAddCommGroup V] :=
  lp (fun _ : ι => V) 2

private def put {ι : Type} [DecidableEq ι] (i : ι) : H →ₗᵢ[ℂ] Blocks ι H where
  toFun := lp.single (E := fun _ => H) 2 i
  map_add' := lp.single_add (E := fun _ => H) 2 i
  map_smul' := lp.single_smul (E := fun _ => H) 2 i
  norm_map' := lp.norm_single (E := fun _ => H) (by norm_num : 0 < (2 : ENNReal)) i

private theorem basis_blocks [CompleteSpace H] (b : HilbertBasis ℕ ℂ H)
    (ι : Type) [Denumerable ι] : Nonempty (HilbertBasis ℕ ℂ (Blocks ι H)) := by
  classical
  let v : ι × ℕ → Blocks ι H := fun p => lp.single 2 p.1 (b p.2)
  have hv : Orthonormal ℂ v := by
    refine ⟨fun p => ?_, ?_⟩
    · rw [show v p = lp.single 2 p.1 (b p.2) from rfl, lp.norm_single (by norm_num),
        b.orthonormal.norm_eq_one]
    · rintro ⟨i, m⟩ ⟨j, n⟩ h
      simp only [v, lp.inner_single_left, lp.single_apply, Pi.single_apply]
      split
      · rename_i he
        exact b.orthonormal.inner_eq_zero fun hm => h (Prod.ext he hm)
      · exact inner_zero_right _
  have hs : (Submodule.span ℂ (range v))ᗮ = ⊥ := by
    refine eq_bot_iff.mpr fun x hx => ?_
    change x = 0
    refine lp.ext <| funext fun i => b.repr.injective <| lp.ext <| funext fun j => ?_
    have h := hx (v (i, j)) (Submodule.subset_span (mem_range_self (i, j)))
    simp only [v, lp.inner_single_left] at h
    simp only [HilbertBasis.repr_apply_apply, h, ZeroMemClass.coe_zero, PreLp.zero_apply, map_zero]
  exact ⟨(HilbertBasis.mkOfOrthogonalEqBot hv hs).reindex (Denumerable.eqv _)⟩

variable {ι : Type}

private def diagFun (f : ι → UnitarySOT K) (x : Blocks ι K) : Blocks ι K := by
  refine ⟨fun i => f i (x i), ?_⟩
  have hp : 0 < (2 : ENNReal).toReal := by norm_num
  change Memℓp (E := fun _ => K) (fun i => f i (x i)) 2
  rw [memℓp_gen_iff hp]
  simp only [norm_apply]
  exact (lp.memℓp x).summable hp

private def diag (f : ι → UnitarySOT K) : UnitarySOT (Blocks ι K) :=
  show Blocks ι K ≃ₗᵢ[ℂ] Blocks ι K from
    { toFun := diagFun f
      invFun := diagFun fun i => (f i)⁻¹
      map_add' := fun x y => lp.ext <| funext fun i => map_add (toLIE (f i)) (x i) (y i)
      map_smul' := fun c x => lp.ext <| funext fun i => map_smul (toLIE (f i)) c (x i)
      left_inv := fun x => lp.ext <| funext fun i => inv_apply_self (f i) (x i)
      right_inv := fun x => lp.ext <| funext fun i => apply_inv_self (f i) (x i)
      norm_map' := fun x => by
        have hp : 0 < (2 : ENNReal).toReal := by norm_num
        rw [lp.norm_eq_tsum_rpow hp, lp.norm_eq_tsum_rpow hp]
        simp [diagFun, norm_apply] }

private theorem diag_put [DecidableEq ι] (f : ι → UnitarySOT K) (i : ι) (x : K) :
    diag f (put i x) = put i (f i x) := by
  refine lp.ext <| funext fun j => ?_
  change f j (lp.single (E := fun _ => K) 2 i x j) = lp.single (E := fun _ => K) 2 i (f i x) j
  by_cases h : j = i
  · subst j; simp only [lp.single_apply, Pi.single_eq_same]
  · simp only [lp.single_apply, ne_eq, h, not_false_eq_true, Pi.single_eq_of_ne,
      show f j 0 = 0 from map_zero (toLIE (f j))]

/-- A unitary preserves the orthogonal complement of a block whenever its restriction to
that block is unitary. -/
theorem preserves_orthogonal (e : K →ₗᵢ[ℂ] H) (u : UnitarySOT H) (w : UnitarySOT K)
    (he : ∀ x, u (e x) = e (w x)) (y : H) (hy : ∀ x, inner ℂ (e x) y = 0) :
    ∀ x, inner ℂ (e x) (u y) = 0 := by
  intro x
  have h := (toLIE u).inner_map_map (e (w⁻¹ x)) y
  simp only [coe_toLIE, he, apply_inv_self] at h
  exact h.trans (hy _)

/-- Restrict a unitary supported on the image of an isometry to that image. -/
theorem restrict_supported [CompleteSpace H] [CompleteSpace K] (e : K →ₗᵢ[ℂ] H) (u : UnitarySOT H)
    (hu : ∀ y ∈ (LinearMap.range e.toLinearMap)ᗮ, u y = y) :
    ∃ w : UnitarySOT K, ∀ x, u (e x) = e (w x) := by
  let A := LinearMap.range e.toLinearMap
  have : CompleteSpace A := e.isometry.isClosedEmbedding.isClosed_range.completeSpace_coe
  have h (v : UnitarySOT H) (hv : ∀ y ∈ Aᗮ, v y = y) (z : A) : v z ∈ A := by
    apply (show Aᗮᗮ ≤ A from A.orthogonal_orthogonal.le)
    intro y hy
    have he := (toLIE v).inner_map_map y z.val
    rw [coe_toLIE, hv y hy] at he
    exact he.trans ((A.mem_orthogonal' y).mp hy _ z.property)
  have hi (y) (hy : y ∈ Aᗮ) : u⁻¹ y = y := by
    simpa only [hu _ hy] using inv_apply_self u y
  let k : A →ₗᵢ[ℂ] A :=
    ⟨((toLIE u).toLinearEquiv.toLinearMap.comp A.subtype).codRestrict A (h _ hu),
      fun x => norm_apply u x.val⟩
  have hs : Function.Surjective k := by
    intro x
    exact ⟨⟨_, h _ hi x⟩, Subtype.ext (apply_inv_self u x.val)⟩
  let w := (e.equivRange.trans (LinearIsometryEquiv.ofSurjective k hs)).trans e.equivRange.symm
  refine ⟨w, fun x => ?_⟩
  exact congrArg Subtype.val (e.equivRange.apply_symm_apply (k (e.equivRange x))).symm

variable [CompleteSpace H]

/-- Extend a unitary along an isometry, leaving the complementary summand fixed. -/
theorem extend_along [CompleteSpace K] (e : K →ₗᵢ[ℂ] H) (w : UnitarySOT K) :
    ∃ u : UnitarySOT H, (∀ x, u (e x) = e (w x)) ∧
      ∀ y ∈ (LinearMap.range e.toLinearMap)ᗮ, u y = y := by
  let A := LinearMap.range e.toLinearMap
  have : CompleteSpace A := e.isometry.isClosedEmbedding.isClosed_range.completeSpace_coe
  let v := (e.equivRange.symm.trans (toLIE w)).trans e.equivRange
  obtain ⟨u, hu, h⟩ := extend_unitary A v
  refine ⟨u, fun x => (hu (e.equivRange x)).trans ?_, h⟩
  change e (w (e.equivRange.symm (e.equivRange x))) = e (w x)
  rw [LinearIsometryEquiv.symm_apply_apply]

omit [CompleteSpace H] in
private theorem row [CompleteSpace K] (b : HilbertBasis ℕ ℂ H) (a : HilbertBasis ℕ ℂ K)
    (L : Displacement (UnitarySOT H)) {ε : ℝ} (hε : 0 < ε) :
    ∃ e : K →ₗᵢ[ℂ] H, ∀ w : UnitarySOT K, ∃ u : UnitarySOT H,
      L.len u ≤ ε ∧ ∀ x, u (e x) = e (w x) := by
  obtain ⟨B⟩ := basis_blocks a ℕ
  let E := B.repr.trans b.repr.symm
  let j (i : ℕ) := E.toLinearIsometry.comp (put i)
  obtain ⟨c, hc⟩ := L.cover ε hε
  have hx : ∃ i : ℕ, ∀ w : UnitarySOT K, ∃ u : UnitarySOT H,
      c u = i ∧ ∀ x, u (j i x) = j i (w x) := by
    by_contra! h
    choose f hf using h
    let u : UnitarySOT H := (E.symm.trans (toLIE (diag f))).trans E
    obtain ⟨x, hne⟩ := hf (c u) u rfl
    apply hne
    change E (diag f (E.symm (E (put (c u) x)))) = E (put (c u) (f (c u) x))
    rw [LinearIsometryEquiv.symm_apply_apply, diag_put]
  obtain ⟨i, hi⟩ := hx
  obtain ⟨v, hv, hv'⟩ := hi 1
  refine ⟨j i, fun w => ?_⟩
  obtain ⟨u, hu, hu'⟩ := hi w
  refine ⟨v⁻¹ * u, hc _ _ (hv.trans hu.symm), fun x => ?_⟩
  rw [UnitarySOT.mul_apply, hu']
  simpa only [hv', UnitarySOT.one_apply] using inv_apply_self v (j i (w x))

private abbrev I := ℕ × ℤ

private def rot (r : ℕ → ℤ) : Equiv.Perm I where
  toFun j := (j.1, j.2 + r j.1)
  invFun j := (j.1, j.2 - r j.1)
  left_inv j := by simp only [add_sub_cancel_right, Prod.mk.eta]
  right_inv j := by simp only [sub_add_cancel, Prod.mk.eta]

private theorem get_shift (L : Displacement (UnitarySOT H)) {ε : ℝ} (hε : 0 < ε)
    (e : Blocks I H →ₗᵢ[ℂ] H) :
    ∃ (T : UnitarySOT H) (r : ℕ → ℤ) (i : ℕ), L.len T ≤ ε ∧ r i = 1 ∧
      (∀ j x, T (e (put j x)) = e (put (rot r j) x)) ∧
      ∀ y ∈ (LinearMap.range e.toLinearMap)ᗮ, T y = y := by
  classical
  let m (s : Set ℕ) (i : ℕ) : ℤ := if i ∈ s then 1 else 0
  let p (s : Set ℕ) : UnitarySOT (Blocks I H) := lpPerm (rot (m s)).symm
  choose P hP hP' using fun s => extend_along e (p s)
  have hp (s : Set ℕ) (j : I) (x : H) :
      P s (e (put j x)) = e (put (rot (m s) j) x) := by
    rw [hP]
    exact congrArg e (lpPerm_single (𝕜 := ℂ) (rot (m s)).symm j x)
  obtain ⟨s, t, hst, h⟩ := L.pair P hε
  have hx : ∃ s t : Set ℕ, ∃ i : ℕ, i ∉ s ∧ i ∈ t ∧ L.len ((P s)⁻¹ * P t) ≤ ε := by
    by_cases ht : t ⊆ s
    · obtain ⟨i, his, hit⟩ := Set.not_subset.mp (show ¬s ⊆ t from fun h' => hst (h'.antisymm ht))
      exact ⟨t, s, i, hit, his, by simpa [L.inv] using (L.inv ((P s)⁻¹ * P t)).le.trans h⟩
    · obtain ⟨i, hit, his⟩ := Set.not_subset.mp ht
      exact ⟨s, t, i, his, hit, h⟩
  obtain ⟨s, t, i, his, hit, h⟩ := hx
  let r := m t - m s
  refine ⟨(P s)⁻¹ * P t, r, i, h, by simp [r, m, hit, his], ?_, ?_⟩
  · intro j x
    have hj : rot (m s) (rot r j) = rot (m t) j := by
      simp only [rot, Pi.sub_apply, Equiv.coe_fn_mk, Prod.mk.injEq, true_and, r]; omega
    rw [UnitarySOT.mul_apply, hp, ← hj, ← hp, inv_apply_self]
  · intro y hy
    rw [UnitarySOT.mul_apply, hP' t y hy]
    simpa only [hP' s y hy] using inv_apply_self (P s) y

private theorem unitary_ext [CompleteSpace K] (e : Blocks I K →ₗᵢ[ℂ] H)
    (u v : UnitarySOT H) (h : ∀ j x, u (e (put j x)) = v (e (put j x)))
    (h' : ∀ y ∈ (LinearMap.range e.toLinearMap)ᗮ, u y = v y) : u = v := by
  let A := LinearMap.range e.toLinearMap
  have : CompleteSpace A := e.isometry.isClosedEmbedding.isClosed_range.completeSpace_coe
  have he (x : Blocks I K) : u (e x) = v (e x) := by
    have hs := lp.hasSum_single ENNReal.ofNat_ne_top x
    have hu :=
      (hs.mapL e.toContinuousLinearMap).mapL (toLIE u).toContinuousLinearEquiv.toContinuousLinearMap
    have hv :=
      (hs.mapL e.toContinuousLinearMap).mapL (toLIE v).toContinuousLinearEquiv.toContinuousLinearMap
    exact hu.unique (hv.congr_fun fun j => h j (x j))
  refine DFunLike.ext _ _ fun x => ?_
  have hA : u (A.starProjection x) = v (A.starProjection x) := by
    obtain ⟨z, hz⟩ := (A.orthogonalProjectionOnto x).property
    exact congrArg u hz.symm |>.trans ((he z).trans (congrArg v hz))
  have hd := h' _ (Submodule.sub_starProjection_mem_orthogonal (K := A) x)
  change toLIE u (x - A.starProjection x) = toLIE v (x - A.starProjection x) at hd
  rw [map_sub, map_sub, coe_toLIE, coe_toLIE, hA] at hd
  exact sub_left_inj.mp hd

omit [CompleteSpace H] in
private theorem block_orth (e : Blocks I H →ₗᵢ[ℂ] H) {i j : I} (h : j ≠ i) (x : H) :
    e (put j x) ∈ (LinearMap.range (e.comp (put i)).toLinearMap)ᗮ := by
  rintro _ ⟨y, rfl⟩
  change inner ℂ (e (lp.single 2 i y)) (e (lp.single 2 j x)) = 0
  rw [e.inner_map_map, lp.inner_single_left, lp.single_apply, Pi.single_eq_of_ne (Ne.symm h),
    inner_zero_right]

private theorem commutator (i : ℕ) (r : ℕ → ℤ) (hr : r i = 1)
    (e : Blocks I H →ₗᵢ[ℂ] H) (T g : UnitarySOT H)
    (hT : ∀ j x, T (e (put j x)) = e (put (rot r j) x))
    (hT' : ∀ y ∈ (LinearMap.range e.toLinearMap)ᗮ, T y = y)
    (hg : ∀ y ∈ (LinearMap.range (e.comp (put (i, 0))).toLinearMap)ᗮ, g y = y) :
    ∃ w : UnitarySOT (Blocks I H), ∀ D : UnitarySOT H,
      (∀ x, D (e x) = e (w x)) → D * T = g * T * D := by
  obtain ⟨a, ha⟩ := restrict_supported (e.comp (put (i, 0))) g hg
  change ∀ x, g (e (put (i, 0) x)) = e (put (i, 0) (a x)) at ha
  let f (j : I) := if j.1 = i ∧ 0 ≤ j.2 then a else 1
  refine ⟨diag f, fun D hD => unitary_ext e _ _ ?_ ?_⟩
  · rintro ⟨j, k⟩ x
    simp only [UnitarySOT.mul_apply, hT, hD, diag_put]
    by_cases h : j = i
    · subst j
      change e (put (i, k + r i) (f (i, k + r i) x)) =
        g (e (put (i, k + r i) (f (i, k) x)))
      rw [hr]
      by_cases hk : k + 1 = 0
      · have hk' : k = -1 := by omega
        rw [hk, ha]
        simp only [Std.le_refl, and_self, ↓reduceIte, hk', Int.reduceNeg, Int.neg_nonneg,
            Int.reduceLE, and_false, UnitarySOT.one_apply, f]
      · rw [hg _ (block_orth e (by simpa only [ne_eq, Prod.mk.injEq, true_and] using hk) _)]
        have hiff : 0 ≤ k + 1 ↔ 0 ≤ k := by omega
        simp only [hiff, true_and, f]
    · rw [hg _ (block_orth e (by simp [rot, h]) _)]
      simp only [rot, Equiv.coe_fn_mk, h, false_and, ↓reduceIte, f]
  · intro y hy
    have hd : D y ∈ (LinearMap.range e.toLinearMap)ᗮ := by
      rintro _ ⟨x, rfl⟩
      exact preserves_orthogonal e D (diag f) hD y (fun z => hy _ ⟨z, rfl⟩) x
    have hg' : g (D y) = D y := hg _ (by
      rintro _ ⟨x, rfl⟩
      exact hd _ ⟨put (i, 0) x, rfl⟩)
    simp only [UnitarySOT.mul_apply, hT' y hy, hT' (D y) hd, hg']

omit [CompleteSpace H] in
/-- A copy of an infinite-dimensional space witnesses infinite dimension. -/
theorem infinite_of_copy (h : ¬FiniteDimensional ℂ H) (E : Submodule ℂ H)
    (e : H →ₗᵢ[ℂ] H) (he : ∀ x, e x ∈ E) : ¬FiniteDimensional ℂ E := by
  intro hf
  exact h (FiniteDimensional.of_injective (e.toLinearMap.codRestrict E he)
    (fun _ _ heq => e.injective (congrArg Subtype.val heq)))

/-- Every countably covered displacement is uniformly small on the subgroup supported
on some closed subspace of infinite dimension and codimension. -/
theorem small_block (b : HilbertBasis ℕ ℂ H) (L : Displacement (UnitarySOT H))
    {ε : ℝ} (hε : 0 < ε) :
    ∃ A : Submodule ℂ H, IsClosed (A : Set H) ∧ ¬FiniteDimensional ℂ A ∧
      ¬FiniteDimensional ℂ Aᗮ ∧ ∀ g : UnitarySOT H, (∀ x ∈ Aᗮ, g x = x) → L.len g ≤ ε := by
  have hd : 0 < ε / 4 := by positivity
  obtain ⟨a⟩ := basis_blocks b I
  obtain ⟨e, he⟩ := row b a L hd
  obtain ⟨T, r, i, hT, hr, ht, ht'⟩ := get_shift L hd e
  let f := e.comp (put (i, 0))
  let A := LinearMap.range f.toLinearMap
  have hi : ¬FiniteDimensional ℂ H := by
    intro h
    have := b.orthonormal.linearIndependent.finite
    exact (not_finite ℕ)
  refine ⟨A, f.isometry.isClosedEmbedding.isClosed_range, infinite_of_copy hi A f
    (fun x => ⟨x, rfl⟩), infinite_of_copy hi Aᗮ (e.comp (put (i, 1)))
    (fun x => block_orth e (by simp) x), fun g hg => ?_⟩
  obtain ⟨w, hw⟩ := commutator i r hr e T g ht ht' hg
  obtain ⟨D, hD, hD'⟩ := he w
  have heq : g = D * T * D⁻¹ * T⁻¹ := by rw [hw D hD']; group
  rw [heq]
  have h₁ := L.mul D T
  have h₂ := L.mul (D * T) D⁻¹
  have h₃ := L.mul (D * T * D⁻¹) T⁻¹
  rw [L.inv] at h₂ h₃
  linarith

end TopologyByExample.OpenProblems.Solutions.PestovUnitary

end
end
end _Consolidated_020

-- Source: UnitaryTransversals/Stabilizers.lean
section _Consolidated_021

/-!
# Open stabilizers of complex lines

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.IsometryGroups
namespace TopologyByExample.OpenProblems.Solutions.UnitaryTransversals
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
variable [t : TopologicalSpace (UnitarySOT H)] [IsTopologicalGroup (UnitarySOT H)]
  [T2Space (UnitarySOT H)]

/-- Some line reflection has an open centralizer in the proposed transversal topology. -/
theorem centralizer_open (b : ℕ → H) (hb : Orthonormal ℂ b) (W : Set (UnitarySOT H))
    (hW : W ∈ 𝓝 1) (F : Finset H) (r : ℝ) (hr : 0 < r)
    (hiso : ∀ g ∈ W, (∀ v ∈ F, dist (g v) v < r) → g = 1) :
    ∃ j : ℕ, IsOpen (Subgroup.centralizer {flip (b j)} : Set (UnitarySOT H)) := by
  classical
  obtain ⟨N,hN⟩ := finite_reflection_tests b hb F hr
  let s (i : Fin N) := flip (b i)
  have he (i : Fin N) : ∀ᶠ g : UnitarySOT H in 𝓝 1, s i * g * s i * g⁻¹ ∈ W := by
    have hc : Continuous (fun g : UnitarySOT H => s i * g * s i * g⁻¹) := by fun_prop
    have h := hc.tendsto 1
    simp only [mul_one, inv_one, show s i * s i = 1 from flip_sq _] at h
    exact h hW
  let C (i : Fin N) := Subgroup.centralizer {s i}
  have hn : (⋃ i, (C i : Set (UnitarySOT H))) ∈ 𝓝 1 := by
    filter_upwards [eventually_all.mpr he] with g hg
    obtain ⟨i,hg'⟩ := hN g
    have h := hiso _ (hg i) hg'
    have hi : s i * g * s i = g := by simpa only [one_mul] using (mul_inv_eq_iff_eq_mul.mp h)
    have hc := congrArg (· * s i) hi
    rw [mul_assoc (s i * g),show s i * s i = 1 from flip_sq _,mul_one] at hc
    exact mem_iUnion.mpr ⟨i,Subgroup.mem_centralizer_singleton_iff.mpr hc.symm⟩
  obtain ⟨i,hi⟩ := open_of_finite_cover C (fun i => Set.isClosed_centralizer _) hn
  exact ⟨i,hi⟩

omit t [IsTopologicalGroup (UnitarySOT H)]
  [T2Space (UnitarySOT H)] in
private theorem eig {g : UnitarySOT H} {u : H} (h : g ∈ Subgroup.centralizer {flip u}) :
    ∃ a : ℂ, a • u = g u := by
  have e := DFunLike.congr_fun (Subgroup.mem_centralizer_singleton_iff.mp h).eq u
  change g ((ℂ ∙ u)ᗮ.reflection u) = (ℂ ∙ u)ᗮ.reflection (g u) at e
  rw [Submodule.reflection_orthogonalComplement_singleton_eq_neg,
    Submodule.reflection_orthogonal_apply] at e
  change g.toLIE (-u) = -((ℂ ∙ u).reflection (g u)) at e
  rw [map_neg,neg_inj] at e
  exact Submodule.mem_span_singleton.mp ((Submodule.reflection_eq_self_iff _).mp e.symm)

omit [T2Space (UnitarySOT H)] in
/-- Every line is stabilized by all unitaries in a neighborhood of the identity. -/
theorem eventually_phase (hi : ¬ FiniteDimensional ℂ H) {u : H} (hu : ‖u‖ = 1)
    (ho : IsOpen (Subgroup.centralizer {flip u} : Set (UnitarySOT H))) (v : H) :
    ∀ᶠ g : UnitarySOT H in 𝓝 1, ∃ a : ℂ, ‖a‖ = 1 ∧ a • v = g v := by
  by_cases hv : v = 0
  · subst v
    exact .of_forall fun g => ⟨1,by simp,by rw [one_smul]; exact (g.toLIE.map_zero).symm⟩
  let w := (‖v‖⁻¹ : ℂ) • v
  have hw : ‖w‖ = 1 := norm_smul_inv_norm (𝕜 := ℂ) hv
  obtain ⟨q,hq⟩ := unitary_transitive hi hu hw
  have hc : Continuous (fun g : UnitarySOT H => q⁻¹*g*q) := by fun_prop
  have ht := hc.tendsto 1
  simp only [mul_one,inv_mul_cancel] at ht
  filter_upwards [ht (ho.mem_nhds (Subgroup.one_mem _))] with g hg
  obtain ⟨a,ha⟩ := eig hg
  have e := congrArg (fun y => q y) ha
  change q.toLIE (a • u) = q (q⁻¹ (g (q u))) at e
  rw [map_smul,UnitarySOT.apply_inv_self] at e
  change a • q u = g (q u) at e
  rw [hq] at e
  have hn := congrArg norm e
  rw [norm_smul,UnitarySOT.norm_apply,hw,mul_one] at hn
  refine ⟨a,hn,?_⟩
  have hwv : (‖v‖ : ℂ) • w = v := by
    rw [show w = _ by rfl,smul_smul]
    simp only [ne_eq, Complex.ofReal_eq_zero, norm_eq_zero, hv, not_false_eq_true, mul_inv_cancel₀,
        one_smul]
  rw [← hwv, smul_comm a, e]
  exact (g.toLIE.map_smul _ _).symm

end TopologyByExample.OpenProblems.Solutions.UnitaryTransversals

end
end _Consolidated_021

-- Source: MarkovContinuum.lean
section _Consolidated_022

/-!
# The cardinality of the Markov witness

A countable sequence of finitely supported rows accounts for the continuum
cardinality of the central extension. The remaining coordinates form countable sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal TopologyByExample.GroupTopologies
namespace TopologyByExample.OpenProblems.Solutions.MarkovContinuum
open MarkovWitness

/-- The central extension carrying the witness has cardinality continuum. -/
theorem cardinal_witness : #G = 𝔠 := by
  let e : G ≃ P × K := ⟨fun g => (g.p, g.z), fun y => ⟨y.1, y.2⟩, fun _ => rfl, fun _ => rfl⟩
  have hT : #T = 𝔠 := by
    change #(ℕ → (ℕ →₀ K)) = 𝔠
    simp only [mk_arrow, mk_nat, lift_id]
    apply power_aleph0_of_le_continuum
    · exact two_le_iff.mpr (nontrivial_iff.mp inferInstance)
    · exact mk_le_aleph0.trans aleph0_le_continuum
  simp only [mk_congr e, mk_prod, lift_id]
  change #(V × T) * #K = _
  simp only [mk_prod, lift_id, hT]
  rw [mul_eq_right aleph0_le_continuum
    (mk_le_aleph0.trans aleph0_le_continuum) (mk_ne_zero _)]
  exact mul_eq_left aleph0_le_continuum (mk_le_aleph0.trans aleph0_le_continuum) (mk_ne_zero _)

/-- An unconditionally closed nonalgebraic set exists in a group of cardinality continuum. -/
theorem proved : Opit2Ch38To55.DikranjanShakhmatovMinCardZariskiNeqMarkovIsC := by
  refine ⟨G, inferInstance, A, cardinal_witness, isClosed_A, ?_⟩
  intro h
  exact Words.not_closed_of_fresh A one_not_mem fresh (isClosed_zariskiTopology_iff.mpr h)

end TopologyByExample.OpenProblems.Solutions.MarkovContinuum

end
end _Consolidated_022
