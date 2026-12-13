/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Representative
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Lift
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Approx

/-!
# Finite approximations to the pointed lift

At a sufficiently fine level we select representatives of contracted vertices.
Pointed cofinality supplies a lift of the resulting finite graph map.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace CoverTower

variable {T : Tower} {C : CoverTower T} {x y : C.seq.Point}
  {M : Tower.Mark (S := T) (C.proj x)} {N : Tower.Mark (S := T) (C.proj y)}

/-- A continuous graph map on contracted thread spaces, given by finite stages. -/
structure Action (C : CoverTower T) {x y : C.seq.Point}
    (M : Tower.Mark (S := T) (C.proj x)) (N : Tower.Mark (S := T) (C.proj y)) where
  /-- The given map between contracted thread spaces. -/
  map : M.tower.seq.Point → N.tower.seq.Point
  pointed : map M.center = N.center
  stage : ∀ n, ∃ m, ∃ f : CEpi (M.tower.obj m) (N.tower.obj n),
    ∀ z, (map z).val n = f (z.val m)

namespace Action

variable (H : Action C (x := x) (y := y) M N)

theorem hom {a b : M.tower.seq.Point} (hab : M.tower.seq.Adj a b) :
    N.tower.seq.Adj (H.map a) (H.map b) := by
  intro k
  obtain ⟨m, f, hf⟩ := H.stage k
  rw [hf, hf]
  exact f.hom (hab m)

/-- A coordinate graph map coding a pointed lift at level n. Its base value is
represented by a vertex at a safe stage, and depends only on the contracted input. -/
structure Coord (n : ℕ) where
  /-- A level where neighbors of the marked vertices project into the marked set. -/
  k : ℕ
  i : n ≤ k
  safe : N.Safe n k i
  /-- The level at which to read the input thread. -/
  m : ℕ
  /-- The lift on vertices of the chosen finite stage. -/
  f : (C.r m).E.V → (C.r n).E.V
  hom : ∀ a b, (C.r m).E.adj a b → (C.r n).E.adj (f a) (f b)
  point : f (x.val m) = y.val n
  represents : ∀ (z : M.tower.seq.Point) a, M.q m (C.r m a) = z.val m →
    N.Represents i (H.map z) (C.r n (f a))

theorem coord_exists (h : T.Generic) (hc : C.Cofinal) (n : ℕ) : Nonempty (H.Coord n) := by
  obtain ⟨k, i, hi⟩ := N.safe h n
  obtain ⟨s, hs, hs'⟩ := N.representatives k
  obtain ⟨m, g, hg⟩ := H.stage k
  let p (a : (T.obj m).V) := s (g (M.q m a))
  let f (a : (T.obj m).V) := T.π i (p a)
  have hom : ∀ {a b}, (T.obj m).adj a b → (T.obj n).adj (f a) (f b) := by
    intro a b hab
    apply N.safe_hom i hi
    have he (u) : N.q k (p u) = g (M.q m u) := hs _
    erw [he, he]
    exact g.hom ((M.q m).hom hab)
  have hx : f (C.r m (x.val m)) = C.r n (y.val n) := by
    have he : g (M.q m (C.r m (x.val m))) = N.center.val k :=
      (hg M.center).symm.trans (congrArg (fun t => t.val k) H.pointed)
    have hp : p (C.r m (x.val m)) = (C.proj y).val k := (congrArg s he).trans hs'
    exact (congrArg (T.π i).f hp).trans ((C.proj y).property i)
  obtain ⟨l, j, u, hu⟩ := hc.lift m n f hom x (y.val n) hx
  refine ⟨k, i, hi, l, u.toFun, (fun _ _ h => u.hom h), hu, ?_⟩
  intro z a ha
  have he : M.q m (T.π j (C.r l a)) = z.val m :=
    (M.comm j _).symm.trans ((congrArg (M.tower.π j).f ha).trans (z.property j))
  exact ⟨p (T.π j (C.r l a)), (hs _).trans ((congrArg g.f he).trans (hg z).symm),
    (u.comm a).symm⟩

namespace Coord

variable {H} {n : ℕ} (F : H.Coord n)

/-- Evaluate the coordinate lift on a thread. -/
def eval (a : C.seq.Point) := F.f (a.val F.m)

theorem cont : Continuous F.eval :=
  continuous_of_discreteTopology.comp (C.seq.continuous_proj F.m)

theorem adj (a b : C.seq.Point) (h : C.seq.Adj a b) : (C.r n).E.adj (F.eval a) (F.eval b) :=
  F.hom _ _ (h F.m)

theorem base (a : C.seq.Point) : N.Represents F.i (H.map (M.image (C.proj a)))
    (C.r n (F.eval a)) :=
  F.represents _ _ rfl

theorem proj_eval (a : C.seq.Point) :
    N.q n (C.r n (F.eval a)) = (H.map (M.image (C.proj a))).val n :=
  N.projected (F.base a)

theorem compat {j : ℕ} (i : n ≤ j) (G : H.Coord j) (a : C.seq.Point) :
    (C.r n).E.adj (F.eval a) (C.π i (G.eval a)) := by
  have hp (t : C.seq.Point) : N.Represents (i.trans G.i) (H.map (M.image (C.proj t)))
      (C.r n (C.π i (G.eval t))) := by
    rw [C.comm]
    exact N.lower i (G.base t)
  refine (C.r n).compare (N.pair n) F.eval (fun t => C.π i (G.eval t))
    F.cont (continuous_of_discreteTopology.comp G.cont) F.adj
    (fun a b h => (C.π i).hom (G.adj a b h)) ?_ x ?_ a
  · intro t u h he
    exact N.all_neighbors F.safe (N.safe_lower i G.safe)
      (H.hom (M.image_adj (C.proj_adj h))) (F.base t) (hp t) (F.base u) (hp u) he
  exact F.point.trans (((congrArg (C.π i).f G.point).trans (y.property i)).symm)

variable {K : Action C (x := y) (y := x) N M}

theorem undo (G : K.Coord F.m) (hk : RightInverse K.map H.map) (a : C.seq.Point) :
    (C.r n).E.adj (a.val n) (F.f (G.eval a)) := by
  have hp (t : C.seq.Point) : N.Represents F.i (N.image (C.proj t)) (C.r n (F.f (G.eval t))) := by
    have he := F.represents _ _ (G.proj_eval t)
    rw [hk _] at he
    exact he
  have hq (t : C.seq.Point) : N.Represents F.i (N.image (C.proj t)) (C.r n (t.val n)) :=
    ⟨(C.proj t).val F.k, rfl, (C.proj t).property F.i⟩
  refine (C.r n).compare (N.pair n) (fun t : C.seq.Point => t.val n)
    (fun t => F.f (G.eval t)) (C.seq.continuous_proj n)
    (continuous_of_discreteTopology.comp G.cont) (fun a b h => h n)
    (fun a b h => F.hom _ _ (G.adj a b h)) ?_ y ?_ a
  · intro t u h he
    exact N.all_neighbors F.safe F.safe (N.image_adj (C.proj_adj h))
      (hq t) (hp t) (hq u) (hp u) he
  exact ((congrArg F.f G.point).trans F.point).symm

end Coord

variable {H} {K : Action C (x := y) (y := x) N M}

/-- An approximate map of thread spaces from compatible coordinate lifts. -/
def approximation (F : ∀ n, H.Coord n) : C.seq.Approx x y where
  f n := (F n).eval
  cont n := (F n).cont
  pointed n := (F n).point
  hom n := (F n).adj
  compat := fun {i j} h => (F i).compat h (F j)

theorem undo_approx (F : ∀ n, H.Coord n) (G : ∀ n, K.Coord n)
    (hk : LeftInverse K.map H.map) (a b : C.seq.Point)
    (h : ∀ n, (C.seq.obj n).adj (b.val n) ((approximation F).f n a)) (n : ℕ) :
    ∃ c, (C.seq.obj n).adj (a.val n) c ∧ (C.seq.obj n).adj c ((approximation G).f n b) := by
  refine ⟨_, (G n).undo (F _) hk a, (G n).hom _ _ ?_⟩
  exact (C.seq.obj _).symm (h _)

theorem lift_homeo (F : Action C (x := x) (y := y) M N)
    (G : Action C (x := y) (y := x) N M)
    (hf : LeftInverse G.map F.map) (hg : LeftInverse F.map G.map)
    (ht : T.Generic) (hc : C.Cofinal) :
    ∃ e : C.seq.Space (C.adj_trans ht) ≃ₜ C.seq.Space (C.adj_trans ht),
      e (C.seq.q (C.adj_trans ht) x) = C.seq.q (C.adj_trans ht) y := by
  let f (n : ℕ) := Classical.choice (F.coord_exists ht hc n)
  let g (n : ℕ) := Classical.choice (G.coord_exists ht hc n)
  exact C.seq.exists_homeo (C.adj_trans ht) (approximation f) (approximation g)
    (undo_approx f g hf) (undo_approx g f hg)

end Action
end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
