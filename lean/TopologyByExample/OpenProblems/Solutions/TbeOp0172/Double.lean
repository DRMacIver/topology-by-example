/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Pullback
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Threads

/-!
# A double cover with sheet changes confined over one vertex

Thicken each vertex by three colors. Over a chosen vertex of the covering
graph, crossing between colors zero and one changes sheets. All other
edges preserve the sheet. The third color connects each individual sheet.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace CoverTower

variable {T : Tower} {C : CoverTower T}

/-- A connected finite extension of the base together with a connected covering
mapping to the old cover can be dominated, compatibly with the given map. -/
theorem dominates (hT : T.Generic) (hc : C.Cofinal) (n : ℕ) {B : Graph}
    (f : CEpi B (T.obj n)) (D : Cover B) (g : Cover.Map D (C.r n) f.f) :
    ∃ m, ∃ h : n ≤ m, ∃ e : GraphEpi (C.r m).E D.E, ∀ y, g (e y) = C.π h y := by
  obtain ⟨k, i, t, he⟩ := hT n B f
  let x : C.seq.Point := Classical.arbitrary _
  have ex : f (t (C.r k (x.val k))) = C.r n (x.val n) := by
    change (f.comp t) _ = _
    rw [he]
    exact (C.comm i _).symm.trans (congrArg (C.r n) (x.property i))
  obtain ⟨d,hd,ed⟩ := Cover.Map.fiber_onto f g _ _ ex
  let u : (D.pullback t).E.V := ⟨(_,d), hd.symm⟩
  obtain ⟨m, j, p, hp⟩ := hc k (D.pullback t) x u rfl
  let e := (Cover.Map.epi t (D.pullMap t)).comp (Cover.Map.epi (T.π j) p)
  have comm (y : (C.r m).E.V) : C.r n (g (e y)) = T.π (i.trans j) (C.r m y) := by
    change C.r n (g (D.pullMap t (p y))) = _
    rw [g.comm, (D.pullMap t).comm, p.comm, T.comp i j, ← he]
    rfl
  let w : Cover.Map (C.r m) (C.r n) (T.π (i.trans j)).f :=
    ⟨g ∘ e, fun hh => g.hom (e.hom hh), comm⟩
  refine ⟨m, i.trans j, e, w.unique (C.map _) (x.val m) ?_⟩
  change g (D.pullMap t (p (x.val m))) = C.π (i.trans j) (x.val m)
  rw [hp]
  exact ed.trans (x.property (i.trans j)).symm

end CoverTower

namespace Triple

/-- Replace each vertex by a triangle, joining all vertices of neighboring triangles. -/
def graph (A : Graph) : Graph where
  V := A.V × Fin 3
  finite := inferInstance
  nonempty := inferInstance
  adj x y := A.adj x.1 y.1
  refl x := A.refl x.1
  symm h := A.symm h
  conn P h x y := by
    have hc := A.conn (fun z => P (z,0)) (fun a b hab => h _ _ hab) x.1 y.1
    exact (h x (x.1,0) (A.refl _)).trans (hc.trans (h (y.1,0) y (A.refl _)))

/-- Projection after thickening. -/
def drop (A : Graph) : CEpi (graph A) A where
  f x := x.1
  onto a := ⟨(a,0), rfl⟩
  hom h := h
  lift a b h := ⟨(a,0), (b,0), rfl, rfl, h⟩
  fibers _ _ h x y hx hy := h x y hx hy (by
    change A.adj x.1 y.1
    change x.1 = _ at hx
    change y.1 = _ at hy
    rw [hx,hy]
    exact A.refl _)

variable {A : Graph} (D : Cover A) (a : D.E.V)

/-- A vertex upstairs records its old vertex, color and sheet. -/
abbrev V := D.E.V × Fin 3 × Bool

/-- The only color pairs that can switch sheets. -/
def crossed (i j : Fin 3) : Prop := i = 0 ∧ j = 1 ∨ i = 1 ∧ j = 0

/-- Sheet transport along a step in the thickened graph. -/
def step (u v : D.E.V) (i j : Fin 3) (b : Bool) : Bool := by
  classical
  exact if u = a ∧ v = a ∧ crossed i j then !b else b

theorem reverse (u v : D.E.V) (i j : Fin 3) (b : Bool) :
    step D a v u j i (step D a u v i j b) = b := by
  have e : v = a ∧ u = a ∧ crossed j i ↔ u = a ∧ v = a ∧ crossed i j := by
    unfold crossed
    tauto
  by_cases h : u = a ∧ v = a ∧ crossed i j
  · simp only [step, ite_eq_left h, ite_eq_left (e.mpr h), Bool.not_not]
  · simp only [step, ite_eq_right h, ite_eq_right (mt e.mp h)]

/-- Adjacency in the double covering graph. -/
def Edge (x y : V D) : Prop :=
  D.E.adj x.1 y.1 ∧ step D a x.1 y.1 x.2.1 y.2.1 x.2.2 = y.2.2

theorem connects (P : V D → Prop) (h : ∀ x y, Edge D a x y → (P x ↔ P y)) :
    ∀ x y, P x ↔ P y := by
  have c (x : V D) : P x ↔ P (a,2,x.2.2) := by
    refine (h x (x.1,2,x.2.2) ⟨D.E.refl _, ?_⟩).trans ?_
    · simp [step, crossed]
    · refine D.E.conn (fun u => P (u,2,x.2.2)) (fun u v huv => h _ _ ⟨huv,?_⟩) x.1 a
      simp [step, crossed]
  have flip : P (a,2,false) ↔ P (a,2,true) := by
    refine (c (a,0,false)).symm.trans ((h (a,0,false) (a,1,true)
      ⟨D.E.refl _, ?_⟩).trans (c (a,1,true)))
    simp [step, crossed]
  intro x y
  refine (c x).trans (Iff.trans ?_ (c y).symm)
  cases x.2.2 <;> cases y.2.2 <;> first | rfl | exact flip | exact flip.symm

/-- The two-sheeted cover of the pulled-back graph, viewed over the thickened base. -/
def cover : Cover (graph A) where
  E := {
    V := V D
    finite := inferInstance
    nonempty := inferInstance
    adj := Edge D a
    refl x := by
      refine ⟨D.E.refl _, ?_⟩
      have h : ¬crossed x.2.1 x.2.1 := by
        unfold crossed
        omega
      simp [step, h]
    symm := by
      intro x y h
      refine ⟨D.E.symm h.1, ?_⟩
      rw [← h.2, reverse]
    conn := connects D a }
  f x := (D x.1, x.2.1)
  onto := by
    rintro ⟨u,i⟩
    obtain ⟨v,rfl⟩ := D.onto u
    exact ⟨(v,i,false), rfl⟩
  hom h := D.hom h.1
  lift := by
    rintro ⟨u,i,b⟩ ⟨v,j⟩ h
    obtain ⟨w, ⟨hw, rfl⟩, _⟩ := D.lift u v h
    refine ⟨(w,j,step D a u w i j b), ⟨⟨hw,rfl⟩,rfl⟩, ?_⟩
    rintro ⟨t,k,d⟩ ⟨⟨ht,he⟩,e⟩
    change (D t,k) = (D w,j) at e
    obtain ⟨et,rfl⟩ := Prod.mk.inj e
    obtain rfl := D.lift_unique ht hw et
    exact Prod.ext rfl (Prod.ext rfl he.symm)

/-- Forget the color and sheet. -/
def forget : Cover.Map (cover D a) D (drop A).f where
  toFun x := x.1
  hom h := h.1
  comm _ := rfl

end Triple

namespace CoverTower

variable {T : Tower} {C : CoverTower T}

/-- Above every vertex the two sheets both occur. Along an edge that starts
away from the prescribed vertex the sheet is constant. -/
theorem sheet_stage (hT : T.Generic) (hc : C.Cofinal) {n : ℕ} (a : (C.r n).E.V) :
    ∃ m, ∃ h : n ≤ m, ∃ f : (C.r m).E.V → Bool,
      (∀ x y, (C.r m).E.adj x y → C.π h x ≠ a → f x = f y) ∧
      (∀ b z, ∃ x, C.π h x = b ∧ f x = z) ∧
      (∃ x y, ¬(C.r m).E.adj x y) := by
  obtain ⟨m, h, e, he⟩ := dominates hT hc n (Triple.drop (T.obj n))
    (Triple.cover (C.r n) a) (Triple.forget _ _)
  refine ⟨m, h, fun x => (e x).2.2, ?_, ?_, ?_⟩
  · intro x y hxy hx
    have neq : (e x).1 ≠ a := fun h' => hx ((he x).symm.trans h')
    have eq := (e.hom hxy).2
    simpa only [Triple.step, neq, false_and, ite_false] using eq
  · intro b z
    obtain ⟨x,hx⟩ := e.onto (b,2,z)
    refine ⟨x, ?_, ?_⟩
    · rw [← he, hx]
      rfl
    · exact congrArg (fun p : (Triple.cover (C.r n) a).E.V => p.2.2) hx
  · obtain ⟨x,hx⟩ := e.onto (a,2,false)
    obtain ⟨y,hy⟩ := e.onto (a,2,true)
    refine ⟨x, y, fun hxy => ?_⟩
    have h' := e.hom hxy
    rw [hx,hy] at h'
    have h'' : Triple.step (C.r n) a a a 2 2 false = true := h'.2
    simp [Triple.step, Triple.crossed] at h''

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
