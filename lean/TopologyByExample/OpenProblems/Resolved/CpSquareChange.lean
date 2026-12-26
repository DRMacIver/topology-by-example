/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpSquareActive
import Mathlib.Topology.TietzeExtension

/-!
# Changing the input on the active samples

Because the active samples form a locally finite family, we can prescribe
the change at each moving sample and require it to vanish on the previous
closed set and at all the active reference samples. Tietze extension keeps
the same uniform bound on the change. We then enlarge the closed set to
keep all of these differences intact at later precisions.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.CpSquare.Grid

variable {X : Type} [MetricSpace X]

private theorem interpolate {A : Type} (p : A → X) (hi : Function.Injective p)
    (hl : LocallyFinite (fun a ↦ ({p a} : Set X))) (T : Set X) (hc : IsClosed T)
    (hs : ∀ a, p a ∉ T) (v : A → ℝ) (b : ℝ) (hb : 0 ≤ b) (hv : ∀ a, |v a| ≤ b) :
    ∃ w : C(X, ℝ), (∀ x, |w x| ≤ b) ∧ (∀ x ∈ T, w x = 0) ∧ ∀ a, w (p a) = v a := by
  let u := Function.extend p v (fun _ ↦ 0)
  have ht : ∀ x ∈ T, u x = 0 := by
    intro x hx
    have h : ¬ ∃ a, p a = x := by
      rintro ⟨a, rfl⟩
      exact hs a hx
    exact Function.extend_apply' _ _ _ h
  have hu (a : A) : u (p a) = v a := hi.extend_apply _ _ _
  have htr : ContinuousOn u T :=
    (continuousOn_const (c := (0 : ℝ))).congr fun x hx ↦ ht x hx
  have hr : IsClosed (range p) := by
    rw [range_eq_iUnion]
    exact hl.isClosed_iUnion fun _ ↦ isClosed_singleton
  have hpr : ContinuousOn u (range p) := by
    rw [range_eq_iUnion]
    exact hl.continuousOn_iUnion (fun _ ↦ isClosed_singleton) (fun _ ↦ continuousOn_singleton _ _)
  let Q := T ∪ range p
  let f : C(Q, ℝ) := ⟨Q.domRestrict u,
    continuousOn_iff_continuous_domRestrict.mp (htr.union_of_isClosed hpr hc hr)⟩
  have hfb (x : Q) : f x ∈ Icc (-b) b := by
    change -b ≤ u x.val ∧ u x.val ≤ b
    rw [← abs_le]
    rcases x with ⟨x, h | ⟨a, rfl⟩⟩
    · change |u x| ≤ _
      rw [ht x h, abs_zero]
      exact hb
    · change |u (p a)| ≤ _
      rw [hu]
      exact hv a
  obtain ⟨w, hw, he⟩ := f.exists_restrict_eq_forall_mem_of_closed hfb
    (nonempty_Icc.mpr (neg_le_self hb)) (hc.union hr)
  have he' (x : X) (hx : x ∈ Q) : w x = u x := DFunLike.congr_fun he ⟨x, hx⟩
  exact ⟨w, fun x ↦ abs_le.mpr (hw x), fun x hx ↦ (he' x (.inl hx)).trans (ht x hx),
    fun a ↦ (he' _ (.inr ⟨a, rfl⟩)).trans (hu a)⟩

variable {F : Set X} {I : ℕ → Type} (d : Grid X F I) (n : ℕ) (g : CpSpace X) (r : F → E)

public theorem alter (t : d.Live n g r → ℝ)
    (ht : ∀ a, |t a - d.diff n a.val.1 a.val.2 g| ≤ 6)
    (hl : LocallyFinite (fun a : d.Live n g r ↦ d.B a.val.1 a.val.2))
    (P : Set X) (hp : d.Lock n P) :
    ∃ (g' : CpSpace X) (Q : Set X), d.Lock (n+1) Q ∧ P ⊆ Q ∧
      EqOn g'.val g.val P ∧ (∀ x, |g'.val x - g.val x| ≤ 6 * δ n) ∧
      ∀ f : CpSpace X, EqOn f.val g'.val Q → ∀ a, d.diff n a.val.1 a.val.2 f = t a := by
  let p (a : d.Live n g r) := d.p n a.val.1 a.val.2
  let q (a : d.Live n g r) := d.q n a.val.1 a.val.2
  have hi : Function.Injective p := fun a b h ↦
    Subtype.ext (Prod.mk.inj (@d.fresh (n, a.val) (n, b.val) h)).2
  have lp : LocallyFinite (fun a ↦ ({p a} : Set X)) :=
    hl.subset fun _ ↦ singleton_subset_iff.mpr (d.hp _ _ _)
  have lq : LocallyFinite (fun a ↦ ({q a} : Set X)) :=
    hl.subset fun _ ↦ singleton_subset_iff.mpr (d.hq _ _ _)
  have hcp : IsClosed (range p) := by
    rw [range_eq_iUnion]
    exact lp.isClosed_iUnion fun _ ↦ isClosed_singleton
  have hcq : IsClosed (range q) := by
    rw [range_eq_iUnion]
    exact lq.isClosed_iUnion fun _ ↦ isClosed_singleton
  let T := P ∪ range q
  have hs (m : ℕ) (hm : n ≤ m) (k : ℕ) (i : I k) : d.p m k i ∉ T := by
    rintro (h | ⟨a, h⟩)
    · exact hp.2 m hm k i h
    · exact d.sep _ _ _ n a.val.1 a.val.2 h.symm
  let v (a : d.Live n g r) := (t a - d.diff n a.val.1 a.val.2 g) * δ n
  have hd := δ_pos n
  have hv (a : d.Live n g r) : |v a| ≤ 6 * δ n := by
    unfold v
    rw [abs_mul, abs_of_pos hd]
    exact mul_le_mul_of_nonneg_right (ht a) hd.le
  obtain ⟨w, hw, ht', hv'⟩ := interpolate p hi lp T (hp.1.union hcq)
    (fun _ ↦ hs n le_rfl _ _) v (6 * δ n) (by positivity) hv
  let Q := T ∪ range p
  have hQ : d.Lock (n+1) Q := by
    refine ⟨(hp.1.union hcq).union hcp, ?_⟩
    rintro m hm k i (h | ⟨a, h⟩)
    · exact hs m (Nat.le_of_succ_le hm) k i h
    · exact Nat.ne_of_lt hm (Prod.mk.inj (@d.fresh (n, a.val) (m, ⟨k, i⟩) h)).1
  let g' : CpSpace X := ⟨fun x ↦ g.val x + w x, g.property.add w.continuous⟩
  refine ⟨g', Q, hQ, fun _ hx ↦ .inl (.inl hx), ?_, ?_, ?_⟩
  · intro x hx
    exact (congrArg (g.val x + ·) (ht' x (.inl hx))).trans (add_zero _)
  · intro x
    change |g.val x + w x - g.val x| ≤ _
    rw [add_sub_cancel_left]
    exact hw x
  · intro f hf a
    have he : f.val (p a) = g.val (p a) + v a :=
      (hf (.inr ⟨a, rfl⟩)).trans (congrArg (g.val (p a) + ·) (hv' a))
    have he' : f.val (q a) = g.val (q a) :=
      (hf (.inl (.inr ⟨a, rfl⟩))).trans
        ((congrArg (g.val (q a) + ·) (ht' _ (.inr ⟨a, rfl⟩))).trans (add_zero _))
    change (f.val (p a) - f.val (q a)) / δ n = _
    rw [he, he']
    change (g.val (p a) + (t a - (g.val (p a) - g.val (q a)) / δ n) * δ n -
      g.val (q a)) / δ n = _
    field_simp [hd.ne']
    ring

end TopologyByExample.OpenProblems.Resolved.CpSquare.Grid
