/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Star
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Reserve
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Collapse

/-!
# Pointed genericity after contracting one fiber

Contract all images of a marked adjacency class. The graphic extension property
remains true for maps specifying the image of that class.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace Tower

variable {S : Tower} {x : S.seq.Point}

/-- Pick both ends of the adjacency class of x, repeating x for a singleton. -/
structure Mark (x : S.seq.Point) where
  /-- The other endpoint, equal to the first for a singleton class. -/
  other : S.seq.Point
  adj : S.seq.Adj x other
  full : ∀ z, S.seq.Adj x z → z = x ∨ z = other

theorem Generic.mark (h : S.Generic) (x : S.seq.Point) : Nonempty (Mark (S := S) x) := by
  by_cases he : ∃ y, S.seq.Adj x y ∧ x ≠ y
  · obtain ⟨y, hy, hne⟩ := he
    exact ⟨y, hy, fun z hz => (h.two hz hy).imp id (fun hh => hh.resolve_left hne.symm)⟩
  exact ⟨x, fun n => (S.obj n).refl _, fun z hz => Or.inl
    (by_contra fun hne => he ⟨z, hz, Ne.symm hne⟩)⟩

namespace Mark

variable (M : Mark (S := S) x)

/-- The tower obtained by contracting the marked edges. -/
abbrev tower := Tower.contract M.adj
/-- The marked thread after contraction. -/
abbrev center := Tower.marked M.adj
/-- Projection to a contracted stage. -/
abbrev q (n : ℕ) := Graph.collapse (M.adj n)

/-- Membership in the projection of the marked class. -/
def On (n : ℕ) (a : (S.obj n).V) : Prop :=
  a = x.val n ∨ a = M.other.val n

theorem on_iff {n : ℕ} (a : (S.obj n).V) :
    M.On n a ↔ M.q n a = M.center.val n := (Graph.collapse_eq_left (M.adj n) _).symm

theorem on_adj {n : ℕ} {a b : (S.obj n).V} (ha : M.On n a) (hb : M.On n b) :
    (S.obj n).adj a b := Graph.adj_of_collapse_eq (M.adj n)
      (((M.on_iff a).mp ha).trans ((M.on_iff b).mp hb).symm)

theorem comm {m n : ℕ} (i : m ≤ n) (a : (S.obj n).V) :
    M.tower.π i (M.q n a) = M.q m (S.π i a) := contractMap_apply M.adj i _

theorem on_map {m n : ℕ} (i : m ≤ n) {a : (S.obj n).V} (ha : M.On n a) :
    M.On m (S.π i a) := by
  rcases ha with rfl | rfl
  · exact Or.inl (x.property i)
  exact Or.inr (M.other.property i)

/-- All neighbors of marked vertices still project to the marked pair. -/
def Safe (m n : ℕ) (i : m ≤ n) : Prop :=
  ∀ a b, M.On n a → (S.obj n).adj a b → M.On m (S.π i b)

theorem safe (h : S.Generic) (n : ℕ) : ∃ m, ∃ i : n ≤ m, M.Safe n m i := by
  obtain ⟨m, i, hi⟩ := S.seq.neighbor_stage h.trans x n
  refine ⟨m, i, fun a b ha hb => ?_⟩
  have he : ∃ z : S.seq.Point, S.seq.Adj x z ∧ z.val m = a := by
    rcases ha with rfl | rfl
    · exact ⟨x, fun k => (S.obj k).refl _, rfl⟩
    exact ⟨M.other, M.adj, rfl⟩
  obtain ⟨z, hz, rfl⟩ := he
  obtain ⟨w, hw, he⟩ := hi z hz b hb
  rcases M.full _ hw with rfl | rfl
  · exact Or.inl he.symm
  exact Or.inr he.symm

/-- Apply the contraction at every coordinate of a thread. -/
def image (z : S.seq.Point) : M.tower.seq.Point :=
  ⟨fun n => M.q n (z.val n), fun {_ _} i =>
    (M.comm i _).trans (congrArg _ (z.property i))⟩

theorem image_adj {a b : S.seq.Point} (h : S.seq.Adj a b) :
    M.tower.seq.Adj (M.image a) (M.image b) := fun n => (M.q n).hom (h n)

@[simp] theorem image_self : M.image x = M.center := rfl

theorem subsingleton (h : Subsingleton (S.obj 0).V) : Subsingleton (M.tower.obj 0).V :=
  ⟨fun a b => by
    obtain ⟨u, rfl⟩ := (M.q 0).onto a
    obtain ⟨v, rfl⟩ := (M.q 0).onto b
    exact congrArg (M.q 0).f (h.elim u v)⟩

theorem pointed (hs : S.Generic) : M.tower.PointedGeneric M.center := by
  intro n B f b hb
  obtain ⟨m, i, hi⟩ := M.safe hs n
  obtain ⟨k, j, g, hg⟩ := hs m _ (S.obj m).fold
  let F := (M.q n).comp (S.π i)
  let u := g (x.val k)
  let v := g (M.other.val k)
  have hmark (a c) (ha : a = u ∨ a = v) (hac : (S.obj m).triple.adj a c) :
      F ((S.obj m).fold c) = f b := by
    have h : M.On m ((S.obj m).fold a) := by
      have h₁ (z : S.seq.Point) : (S.obj m).fold (g (z.val k)) = z.val m :=
        (congrArg (fun q : CEpi _ _ => q (z.val k)) hg).trans (z.property j)
      rcases ha with rfl | rfl
      · exact Or.inl (h₁ x)
      exact Or.inr (h₁ M.other)
    exact ((M.on_iff _).mp (hi _ _ h ((S.obj m).fold.hom hac))).trans hb.symm
  obtain ⟨D, p, q, he, hforce⟩ := CEpi.reserve F f u v b hmark
  obtain ⟨E, r, s, hgs⟩ : ∃ E : Graph, ∃ r : CEpi E (S.obj k), ∃ s : CEpi E D,
      g.comp r = p.comp s := by
    obtain ⟨E, _, r, s, hgs⟩ := CEpi.amalgamate g p
    exact ⟨E, r, s, hgs⟩
  obtain ⟨l, t, w, hw⟩ := hs k _ r
  let a := q.comp (s.comp w)
  have comm₁ (e : (S.obj l).V) : p (s (w e)) = g (S.π t e) := by
    change (p.comp s) (w e) = g (S.π t e)
    rw [← hgs]
    exact congrArg g.f (congrArg (fun d : CEpi _ _ => d e) hw)
  have hval (z : S.seq.Point) (hz : z = x ∨ z = M.other) : a (z.val l) = b := by
    apply hforce
    erw [comm₁, show S.π t (z.val l) = z.val k from z.property t]
    rcases hz with rfl | rfl
    · exact Or.inl rfl
    exact Or.inr rfl
  have hx := hval x (Or.inl rfl)
  have hy := hval M.other (Or.inr rfl)
  let d := a.desc (M.adj l) (hx.trans hy.symm)
  let hnl := i.trans (j.trans t)
  refine ⟨l, hnl, d, ?_, ?_⟩
  · apply CEpi.ext
    intro z
    obtain ⟨e, rfl⟩ := (M.q l).onto z
    have hde : d (M.q l e) = a e := CEpi.desc_apply _ _ _ _
    refine (congrArg f.f hde).trans ((Eq.trans ?_ (M.comm hnl e).symm))
    change (f.comp q) (s (w e)) = M.q n (S.π hnl e)
    erw [← he, CEpi.comp_apply, CEpi.comp_apply, comm₁]
    change F (((S.obj m).fold.comp g) (S.π t e)) = _
    erw [hg]
    unfold hnl
    erw [S.comp i (j.trans t), S.comp j t]
    rfl
  exact (CEpi.desc_apply a (M.adj l) _ _).trans hx

end Mark
end Tower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
