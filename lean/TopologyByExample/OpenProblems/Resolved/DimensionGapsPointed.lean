/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimensionGapsGeneric
public import TopologyByExample.OpenProblems.Resolved.DimensionGapsColor
public import TopologyByExample.OpenProblems.Resolved.DimensionGapsMatch
import Mathlib.Tactic

/-!
# Pointed extensions through the two generators

Change a projection only within one mark. For connected generators use
the pinned span. For a flat covering the listing construction allows a
choice of lift at one vertex, and then unique edge lifting takes care of
the whole marked clique.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.SquareTower


open Solutions.TbeOp0172

variable {S : GraphSeq} {x : S.Point} {n : ℕ} {A B : Graph}

/-- The distinguished vertex belongs to the mark. -/
theorem mark_self (x : S.Point) (n : ℕ) : Mark x n (x.val n) :=
  ⟨x, fun _ ↦ (S.obj _).refl _, rfl⟩

namespace Generic

variable (h : Generic S)
include h

private theorem realize {t : GraphEpi (S.obj n) A} (ht : Good t)
    {f : GraphEpi B A} (hf : Good f) :
    ∃ m > n, ∃ u : GraphEpi (S.obj m) B, Good u ∧
      ∀ z : S.Point, f (u (z.val m)) = t (z.val n) := by
  obtain ⟨D, -, p, q, hp, hq, he⟩ := ht.amalgamate hf
  obtain ⟨m, hm, v, hv, ev⟩ := h.extend _ _ hp
  refine ⟨m, hm, _, hq.comp hv, fun z ↦ ?_⟩
  change (f.comp q) (v (z.val m)) = _
  rw [← he, GraphEpi.comp_apply, ← GraphEpi.comp_apply p v, ev, z.property]

private theorem prepare (x : S.Point) (n : ℕ) :
    ∃ j, ∃ i : n ≤ j, ∃ l > j, ∃ (R : Graph) (t : GraphEpi (S.obj l) R)
      (p : CEpi R (S.obj j)) (H : R.V → Prop), Good t ∧ Spare p H (x.val j) ∧
      (∀ z, Mark x l z → H (t z)) ∧
      ∀ z : S.Point, Same x n (S.π i (p (t (z.val l)))) (z.val n) := by
  obtain ⟨j, i, hi⟩ := S.neighbor_stage h.trans x n
  obtain ⟨R, r, hr, change⟩ := Color.reserve (S.obj j)
  obtain ⟨l, hl, t, ht, et⟩ := h.extend j r.toGraphEpi hr.relative.good
  have base (z : S.Point) : r (t (z.val l)) = z.val j :=
    (congrArg (fun u : GraphEpi _ _ ↦ u (z.val l)) et).trans (z.property hl.le)
  let H (y : R.V) := ∃ z, Mark x l z ∧ t z = y
  have marked (z) (hz : Mark x l z) : H (t z) := ⟨z, hz, rfl⟩
  obtain ⟨p, hp, eq⟩ := change H (t (x.val l)) (marked _ (mark_self _ _)) (by
    rintro _ _ ⟨u, hu, rfl⟩ ⟨v, hv, rfl⟩
    exact t.hom ((show Same x l u v from .inr ⟨hu, hv⟩).edge h.trans))
  rw [base] at hp
  refine ⟨j, i, l, hl, R, t, p, H, ht, hp, marked, fun z ↦ ?_⟩
  rcases eq (t (z.val l)) with e | ⟨e, he⟩
  · rw [e, base, z.property]
    exact .inl rfl
  rw [e, base, x.property]
  rw [base, base] at he
  refine .inr ⟨mark_self _ _, ?_⟩
  obtain ⟨w, hw, ew⟩ := hi x (fun _ ↦ (S.obj _).refl _) _ he
  exact ⟨w, hw, ew.trans (z.property i)⟩

omit h in
/-- Lift a finite map through a requested extension at a prescribed vertex.
Only images within the original mark may be changed. -/
def Request (x : S.Point) (t : GraphEpi (S.obj n) A) (f : GraphEpi B A) (b : B.V) :=
  ∃ m > n, ∃ u : GraphEpi (S.obj m) B, Good u ∧
    (∀ z, Mark x m z → u z = b) ∧
    ∀ z : S.Point, ∃ v, Same x n v (z.val n) ∧ f (u (z.val m)) = t v

private theorem request_con {t : GraphEpi (S.obj n) A} (ht : Good t)
    {f : CEpi B A} (hf : Relative f) {b : B.V} (hb : t (x.val n) = f b) :
    Request x t f.toGraphEpi b := by
  obtain ⟨j, i, l, hl, R, g, p, H, hg, hp, hm, close⟩ := h.prepare x n
  have eq : (t.comp (S.π i)) (x.val j) = f b := by rw [GraphEpi.comp_apply, x.property, hb]
  obtain ⟨D, q, v, hq, hv, ev, d, hd, hd'⟩ := (ht.comp (h.good i)).pull hf eq
  obtain ⟨E, r, s, hr, hs, he, pin⟩ := pinned hp hq d hd
  obtain ⟨m, ml, u, hu, eu⟩ := h.realize hg hr.good
  refine ⟨m, by omega, _, hv.comp (hs.good.comp hu), ?_, fun z ↦ ?_⟩
  · rintro _ ⟨w, hw, rfl⟩
    have hit : H (r (u (w.val m))) := by
      rw [show r (u (w.val m)) = _ from eu w]
      exact hm _ ⟨w, hw, rfl⟩
    exact (congrArg v.f (pin _ hit)).trans hd'
  · refine ⟨_, close z, ?_⟩
    change f (v (s (u (z.val m)))) = _
    rw [← ev, GraphEpi.comp_apply, he, show r (u (z.val m)) = _ from eu z]

private theorem request_cov {t : GraphEpi (S.obj n) A} (ht : Good t)
    {C : Cover A} (hc : Flat C) {b : C.E.V} (hb : t (x.val n) = C b) :
    Request x t (proj C) b := by
  obtain ⟨j, i, l, hl, R, g, p, H, hg, hp, hm, close⟩ := h.prepare x n
  obtain ⟨D, hd, rich⟩ := hc.listing
  have good := ht.comp ((h.good i).comp (hp.core.relative.good.comp hg))
  obtain ⟨m, ml, u, hu, eu⟩ := h.realize good (show Good (proj D) from ⟨_, Has.cov D hd⟩)
  have eq (z : S.Point) : D (u (z.val m)) = t (S.π i (p (g (z.val l)))) := eu z
  have fixed (z : S.Point) (hz : S.Adj x z) : D (u (z.val m)) = C b := by
    have hh := hm _ ⟨z, hz, rfl⟩
    rw [eq, hp.fixed _ hh _ (R.refl _), x.property, hb]
  obtain ⟨v, hv⟩ := rich (u (x.val m)) b (fixed x (fun _ ↦ (S.obj _).refl _))
  have good' : Good (proj (betweenCovers v)) := ⟨_, Has.cov _ (hd.over v)⟩
  refine ⟨m, by omega, _, good'.comp hu, ?_, fun z ↦ ⟨_, close z, ?_⟩⟩
  · rintro _ ⟨z, hz, rfl⟩
    have e : u (z.val m) = u (x.val m) :=
      D.lift_unique (u.hom (hz m)) (D.E.refl _)
        ((fixed z hz).trans (fixed x (fun _ ↦ (S.obj _).refl _)).symm)
    exact (congrArg v.toFun e).trans hv
  · exact (v.comm _).trans (eq z)


/-- Composing extensions does not accumulate errors. After the first lift
all representatives of the marked point already have a common image. -/
theorem request {f : GraphEpi B A} (hf : Good f)
    {t : GraphEpi (S.obj n) A} (ht : Good t) {b : B.V} (hb : t (x.val n) = f b) :
    Request x t f b := by
  obtain ⟨_, k⟩ := hf
  induction k generalizing n with
  | con f hf => exact h.request_con ht hf hb
  | cov C hc => exact h.request_cov ht hc hb
  | @comp U V W f g _ _ _ _ ih ik =>
    obtain ⟨m, hm, u, hu, mu, eu⟩ := ih ht (b := g b) hb
    obtain ⟨l, hl, v, hv, mv, ev⟩ := ik hu (b := b) (mu _ (mark_self _ _))
    refine ⟨l, hm.trans hl, v, hv, mv, fun z ↦ ?_⟩
    obtain ⟨p, hp, ep⟩ := ev z
    have he : u p = u (z.val m) := by
      rcases hp with rfl | ⟨ha, hb'⟩
      · rfl
      exact (mu _ ha).trans (mu _ hb').symm
    obtain ⟨q, hq, eq⟩ := eu z
    exact ⟨q, hq, by rw [GraphEpi.comp_apply, ep, he, eq]⟩

/-- Admissible marked arrows admit back and forth. -/
theorem flexible : Flexible S := by
  refine ⟨fun {_ _} a ↦ Good a.f, fun x y ↦ ?_, ?_⟩
  · exact ⟨⟨0, 0, GraphEpi.id _, fun _ _ ↦ h.start.elim _ _⟩, good_id _⟩
  · intro x y a ha
    have hx := (a.mark _ (mark_self x a.src)).symm
    obtain ⟨m, hm, u, hu, mu, eu⟩ :=
      h.request (x := y) (n := a.dst) ha (good_id _) (b := x.val a.src) hx
    refine ⟨⟨m, a.src, u, mu⟩, hu, rfl, hm, fun z w hw ↦ ?_⟩
    obtain ⟨v, hv, ev⟩ := eu z
    change w.val a.src = u (z.val m) at hw
    change a.f (u (z.val m)) = v at ev
    rw [hw, ev]
    exact hv

end Generic

end TopologyByExample.OpenProblems.Resolved.SquareTower
