/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.CoverTower

/-!
# Pulling a finite cover back along a connected epimorphism

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace Cover

variable {A B : Graph} {C : Cover A} {D : Cover B}

theorem edge (C : Cover A) {a b : A.V} (h : A.adj a b) :
    ∃ x y, C x = a ∧ C y = b ∧ C.E.adj x y := by
  obtain ⟨x, rfl⟩ := C.onto a
  obtain ⟨y, ⟨hy, rfl⟩, _⟩ := C.lift x b h
  exact ⟨x, y, rfl, rfl, hy⟩

/-- Composite of two connected covers. -/
def comp (C : Cover A) (U : Cover C.E) : Cover A where
  E := U.E
  f := C.f ∘ U.f
  onto := C.onto.comp U.onto
  hom h := C.hom (U.hom h)
  lift x a h := by
    obtain ⟨y, ⟨hy, rfl⟩, _⟩ := C.lift (U x) a h
    obtain ⟨z, ⟨hz, rfl⟩, _⟩ := U.lift x y hy
    exact ⟨z, ⟨hz, rfl⟩, fun w hw =>
      U.lift_unique hw.1 hz (C.lift_unique (U.hom hw.1) (U.hom hz) hw.2)⟩

variable (D) (f : CEpi A B)

/-- Vertices in the pullback square. -/
abbrev Pairs := {p : A.V × D.E.V // f p.1 = D p.2}

theorem pbConn (P : Pairs D f → Prop)
    (h : ∀ x y : Pairs D f, A.adj x.val.1 y.val.1 ∧ D.E.adj x.val.2 y.val.2 →
      (P x ↔ P y)) : ∀ x y, P x ↔ P y := by
  let s : D.E.V → Pairs D f := fun y => ⟨(f.sectionMap (D y), y), f.apply_sectionMap _⟩
  have aux (y : D.E.V) (a : A.V) (ha : f a = D y) : P ⟨(a, y), ha⟩ ↔ P (s y) := by
    let Q : A.V → Prop := fun b => ∃ e : f b = D y, P ⟨(b,y), e⟩
    have eq (b) (e : f b = D y) : Q b ↔ P ⟨(b,y), e⟩ :=
      ⟨fun ⟨_, he⟩ => he, fun he => ⟨e, he⟩⟩
    refine (eq a ha).symm.trans ((f.fibers (D y) Q ?_ a _ ha
      (f.apply_sectionMap _)).trans (eq _ (f.apply_sectionMap _)))
    intro i j hi hj hij
    exact (eq _ hi).trans ((h ⟨(i,y), hi⟩ ⟨(j,y), hj⟩ ⟨hij, D.E.refl y⟩).trans (eq _ hj).symm)
  rintro ⟨⟨a, x⟩, ha⟩ ⟨⟨b, y⟩, hb⟩
  refine (aux x a ha).trans (Iff.trans (D.E.conn (fun z => P (s z)) ?_ x y) (aux y b hb).symm)
  intro i j hij
  obtain ⟨u, v, hu, hv, huv⟩ := f.lift _ _ (D.hom hij)
  exact (aux i u hu).symm.trans
    ((h ⟨(u,i), hu⟩ ⟨(v,j), hv⟩ ⟨huv,hij⟩).trans (aux j v hv))

/-- The finite pullback of a connected covering along a connected epimorphism. -/
def pullback : Cover A where
  E := {
    V := Pairs D f
    finite := inferInstance
    nonempty := by
      obtain ⟨y, hy⟩ := D.onto (f (Classical.arbitrary A.V))
      exact ⟨⟨(_,y),hy.symm⟩⟩
    adj x y := A.adj x.val.1 y.val.1 ∧ D.E.adj x.val.2 y.val.2
    refl _ := ⟨A.refl _, D.E.refl _⟩
    symm h := ⟨A.symm h.1, D.E.symm h.2⟩
    conn := pbConn D f }
  f x := x.val.1
  onto a := by
    obtain ⟨y, hy⟩ := D.onto (f a)
    exact ⟨⟨(a,y),hy.symm⟩,rfl⟩
  hom h := h.1
  lift := by
    rintro ⟨⟨a,u⟩, ha⟩ b hab
    change f a = D u at ha
    obtain ⟨v, ⟨hv, he⟩, _⟩ := D.lift u (f b) (ha ▸ f.hom hab)
    refine ⟨⟨(b,v), he.symm⟩, ⟨⟨hab,hv⟩,rfl⟩, ?_⟩
    rintro ⟨⟨c,z⟩, hc⟩ ⟨⟨_, hz⟩, (rfl : c = b)⟩
    exact Subtype.ext (Prod.ext rfl (D.lift_unique hz hv (hc.symm.trans he.symm)))

/-- The second projection of a pullback. -/
def pullMap : Map (D.pullback f) D f.f where
  toFun x := x.val.2
  hom h := h.2
  comm x := x.property.symm

theorem card_pullback_le : Nat.card (D.pullback f).E.V ≤ Nat.card A.V * Nat.card D.E.V := by
  rw [← Nat.card_prod]
  exact Nat.card_le_card_of_injective (Subtype.val : Pairs D f → _) Subtype.val_injective

variable {D}

/-- A map over a connected epimorphism hits every lift of every point in each base fiber. -/
theorem Map.fiber_onto (g : Map C D f.f) (a : A.V) (y : D.E.V) (e : f a = D y) :
    ∃ x, C x = a ∧ g x = y := by
  let P := fun v => ∃ x, C x = (D.pullback f).f v ∧ g x = (D.pullMap f) v
  have step {u v : (D.pullback f).E.V} (h : (D.pullback f).E.adj u v) (hu : P u) : P v := by
    obtain ⟨x, hx, he⟩ := hu
    obtain ⟨z, ⟨hz, hval⟩, _⟩ := C.lift x ((D.pullback f) v) (hx.symm ▸ (D.pullback f).hom h)
    refine ⟨z, hval, D.lift_unique (g.hom hz) ?_ ?_⟩
    · rw [he]
      exact (D.pullMap f).hom h
    · rw [g.comm, hval, (D.pullMap f).comm]
  let x : C.E.V := Classical.arbitrary _
  let u : (D.pullback f).E.V := ⟨(C x,g x), (g.comm x).symm⟩
  exact ((D.pullback f).E.conn P (fun _ _ h => ⟨step h,step ((D.pullback f).E.symm h)⟩)
    u ⟨(a,y), e⟩).mp ⟨x,rfl,rfl⟩

theorem Map.onto (g : Map C D f.f) : Surjective g := by
  intro y
  obtain ⟨a, ha⟩ := f.onto (D y)
  obtain ⟨x, _, hx⟩ := Map.fiber_onto f g a y ha
  exact ⟨x, hx⟩

/-- A map over a connected epimorphism is onto vertices and edges. -/
def Map.epi (g : Map C D f.f) : GraphEpi C.E D.E where
  f := g
  hom := g.hom
  onto := Map.onto f g
  lift x y h := by
    obtain ⟨a,b,ha,hb,hab⟩ := f.lift _ _ (D.hom h)
    obtain ⟨u,hu,hx⟩ := Map.fiber_onto f g _ _ ha
    obtain ⟨v,⟨hv,he⟩,_⟩ := C.lift u b (hu.symm ▸ hab)
    exact ⟨u,v,hx,D.lift_unique (hx ▸ g.hom hv : D.E.adj x (g v)) h
      ((g.comm v).trans ((congrArg f.f he).trans hb)),hv⟩

end Cover

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
