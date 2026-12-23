/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.Instances.ENNReal.Lemmas
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring

/-!
# Necessity of the Clementino–Hofmann exponentiable approach space criterion

We prove the necessity direction of the Clementino–Hofmann criterion for exponentiable approach
spaces, following the proof of Dirk Hofmann and Gavin J. Seal, *Exponentiable approach spaces*,
Houston J. Math. 41 (2015), no. 3, 1051–1062 (arXiv:1304.6862, Theorem 6.1).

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

open Set Filter

namespace TopologyByExample.ApproachSpaceExponentiability

/-! ### Approach space convergence definitions -/

/-- The numerical Barr extension of ultrafilter convergence. -/
noncomputable abbrev approachLift {X : Type} (a : Ultrafilter X → X → ENNReal)
    (Φ : Ultrafilter (Ultrafilter X)) (u : Ultrafilter X) : ENNReal :=
  ⨆ (A : Set (Ultrafilter X)) (_ : A ∈ Φ) (B : Set X) (_ : B ∈ u),
    ⨅ (v : A) (y : B), a v y

/-- The relation between an ultrafilter of ultrafilters and its flattening. -/
abbrev IsApproachUltrafilterJoin {X : Type} (Φ : Ultrafilter (Ultrafilter X))
    (m : Ultrafilter X) : Prop :=
  ∀ s : Set X, s ∈ m ↔ {v : Ultrafilter X | s ∈ v} ∈ Φ

/-- Reflexive and transitive numerical convergence specifies an approach space. -/
abbrev IsApproachConvergence {X : Type} (a : Ultrafilter X → X → ENNReal) : Prop :=
  (∀ x : X, a (pure x) x = 0) ∧
    ∀ (Φ : Ultrafilter (Ultrafilter X)) (u m : Ultrafilter X) (x : X),
      IsApproachUltrafilterJoin Φ m → a m x ≤ approachLift a Φ u + a u x

/-- Maps between approach spaces do not increase the numerical convergence values. -/
abbrev IsApproachContraction {X Y : Type} (a : Ultrafilter X → X → ENNReal)
    (b : Ultrafilter Y → Y → ENNReal) (f : X → Y) : Prop :=
  ∀ u x, b (u.map f) (f x) ≤ a u x

/-- Numerical convergence for the categorical product of approach spaces. -/
abbrev approachProduct {X Y : Type} (a : Ultrafilter X → X → ENNReal)
    (b : Ultrafilter Y → Y → ENNReal) (u : Ultrafilter (X × Y)) (x : X × Y) : ENNReal :=
  max (a (u.map Prod.fst) x.1) (b (u.map Prod.snd) x.2)

/-- An approach space is exponentiable when its product functor has exponentials.
The exponential has the contractions as its underlying points, with evaluation and currying. -/
abbrev IsExponentiableApproachConvergence {X : Type} (a : Ultrafilter X → X → ENNReal) :
    Prop :=
  ∀ (Y : Type) (b : Ultrafilter Y → Y → ENNReal), IsApproachConvergence b →
    let E := {f : X → Y // IsApproachContraction a b f}
    ∃ c : Ultrafilter E → E → ENNReal,
      IsApproachConvergence c ∧
      IsApproachContraction (approachProduct c a) b (fun p ↦ p.1.val p.2) ∧
      ∀ (Z : Type) (d : Ultrafilter Z → Z → ENNReal) (f : Z × X → Y),
        IsApproachConvergence d → IsApproachContraction (approachProduct d a) b f →
        ∃! g : Z → E, IsApproachContraction d c g ∧ ∀ z x, (g z).val x = f (z, x)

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
    have : {x : ENNReal | x ≤ r} = {x : ENNReal | r < x}ᶜ := by ext x; simp
    rw [this]
    exact Ultrafilter.compl_mem_iff_notMem.2 hnot
  exact not_le_of_gt h (xi_le_of_mem hcompl)

private theorem mem_Iio_of_xi_lt {w : Ultrafilter ENNReal} {r : ENNReal} (h : xi w < r) :
    {x : ENNReal | x < r} ∈ w := by
  by_contra hnot
  have hcompl : {x : ENNReal | r ≤ x} ∈ w := by
    have : {x : ENNReal | r ≤ x} = {x : ENNReal | x < r}ᶜ := by ext x; simp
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
  refine ⟨fun x ↦ by simp [sierpConv, xi_pure], fun Ψ u m x hjoin ↦ ?_⟩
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
        dsimp [s]; ring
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
  refine ⟨fun z ↦ by simp [singleConv], fun Ψ u m z hjoin ↦ ?_⟩
  by_cases hm : m = pure z
  · simp [singleConv, hm]
  by_cases hu : u = pure z
  · subst hu
    by_cases hzn : z = none ∧ m = p.map some
    · rcases hzn with ⟨rfl, hmp⟩
      have hne_pure : p.map (some : α → Option α) ≠ pure none := by
        intro h
        have h1 : range (some : α → Option α) ∈ p.map some :=
          Ultrafilter.mem_map.2 (p.sets_of_superset p.univ_sets fun a _ ↦ ⟨a, rfl⟩)
        rw [h] at h1
        simp at h1
      simp only [singleConv, hmp, hne_pure, ↓reduceIte, and_self, add_zero]
      -- Show `r ≤ approachLift (singleConv p r) Ψ (pure none)`.
      by_cases hmem : ({pure none, p.map some} : Set (Ultrafilter (Option α))) ∈ Ψ
      · have hunion : ({pure none} ∪ {p.map some} : Set (Ultrafilter (Option α))) ∈ Ψ := by
          have heq : ({pure none, p.map some} : Set (Ultrafilter (Option α))) =
              {pure none} ∪ {p.map some} := by ext x; simp [or_comm]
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
            (by simp) (le_iInf₂ fun v y ↦ ?_))
          rw [mem_singleton_iff.1 v.property, mem_singleton_iff.1 y.property]
          simp [singleConv, hne_pure]
      · have hcompl : ({pure none, p.map some} : Set (Ultrafilter (Option α)))ᶜ ∈ Ψ :=
          Ultrafilter.compl_mem_iff_notMem.2 hmem
        refine le_iSup₂_of_le _ hcompl (le_iSup₂_of_le ({none} : Set _) (by simp)
          (le_iInf₂ fun v y ↦ ?_))
        rw [mem_singleton_iff.1 y.property]
        have hv1 : v.val ≠ pure none := fun h ↦ v.property (by simp [h])
        have hv2 : v.val ≠ p.map some := fun h ↦ v.property (by simp [h])
        simp [singleConv, hv1, hv2]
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
        simp [singleConv, v.property.1, v.property.2]
      rw [htop]
      simp
  · -- `u ≠ pure z`
    by_cases huz : z = none ∧ u = p.map some
    · rcases huz with ⟨rfl, hup⟩
      by_cases hmp : m = p.map some
      · simp [singleConv, hup, hmp]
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
            rw [← ha]; simp
          simp [singleConv, hvne, hyne]
        rw [htop]
        simp
    · -- `singleConv p r u z = ⊤`
      simp [singleConv, hu, huz]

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
  have hjoin : IsApproachUltrafilterJoin (pure v) v := fun s ↦ by simp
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

/-- Corollary 4.3 of Hofmann–Seal:
`ϕ_{u,v}(x) = ⨅ w, (max u (a w x) + max v (approachLift a Φ w))`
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
  · simp [htop]
  by_cases hatop : a w₀ x = ⊤
  · simp [hatop]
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
    · simp [hAtop]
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
    · simp [hB'top]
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
    exact ⟨(e, x), by simp [he]⟩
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

/-- Every exponentiable approach space satisfies the Clementino–Hofmann ultrafilter splitting
criterion (Hofmann & Seal 2015, Theorem 6.1). -/
theorem exponentiable_splitting_criterion :
    ∀ (X : Type) (a : Ultrafilter X → X → ENNReal),
      IsApproachConvergence a → IsExponentiableApproachConvergence a →
      ∀ (Φ : Ultrafilter (Ultrafilter X)) (m : Ultrafilter X) (x : X) (γ₀ γ₁ : ENNReal),
        IsApproachUltrafilterJoin Φ m → a m x < ⊤ → γ₁ + γ₀ = a m x →
        ∀ ε : ENNReal, 0 < ε →
          ∃ u : Ultrafilter X, approachLift a Φ u ≤ γ₁ + ε ∧ a u x ≤ γ₀ + ε := by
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
            simp [d, singleConv, hproj, hne]
          rw [hdval]
          exact hcond q hq1 x
        · have hdtop : d (q'.map Prod.fst) z = ⊤ := by simp [d, singleConv, h1, h2]
          rw [hdtop]
          simp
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
    have hjoin_v : IsApproachUltrafilterJoin Ψv v := fun s ↦ by simp [Ψv]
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

end TopologyByExample.ApproachSpaceExponentiability
