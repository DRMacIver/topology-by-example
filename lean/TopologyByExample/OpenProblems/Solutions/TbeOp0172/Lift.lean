/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Components

/-!
# Pointed lifts over arbitrary graph homomorphisms

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace Cover

variable {A B : Graph}

/-- Pullback along a graph homomorphism, without assuming connected fibers. -/
def liftSheets (D : Cover B) (f : A.V → B.V)
    (hf : ∀ {a b}, A.adj a b → B.adj (f a) (f b)) : Sheets A where
  V := {p : A.V × D.E.V // f p.1 = D p.2}
  finite := inferInstance
  f x := x.val.1
  adj x y := A.adj x.val.1 y.val.1 ∧ D.E.adj x.val.2 y.val.2
  refl _ := ⟨A.refl _, D.E.refl _⟩
  symm h := ⟨A.symm h.1,D.E.symm h.2⟩
  hom h := h.1
  lift := by
    rintro ⟨⟨a,u⟩, ha⟩ b hab
    change f a = D u at ha
    obtain ⟨v, ⟨hv, he⟩, _⟩ := D.lift u (f b) (ha ▸ hf hab)
    refine ⟨⟨(b,v), he.symm⟩, ⟨⟨hab,hv⟩,rfl⟩, ?_⟩
    rintro ⟨⟨c,z⟩, hc⟩ ⟨⟨_, hz⟩, (rfl : c = b)⟩
    exact Subtype.ext (Prod.ext rfl (D.lift_unique hz hv (hc.symm.trans he.symm)))

theorem exists_lift (D : Cover B) (f : A.V → B.V)
    (hf : ∀ {a b}, A.adj a b → B.adj (f a) (f b)) (a : A.V) (d : D.E.V) (e : f a = D d) :
    ∃ C : Cover A, ∃ g : Map C D f, ∃ c, C c = a ∧ g c = d := by
  let S := liftSheets D f hf
  let u : S.V := ⟨(a,d),e⟩
  let g : Map (S.component u) D f := {
    toFun x := x.val.val.2
    hom h := h.2
    comm x := x.val.property.symm }
  exact ⟨S.component u, g, ⟨u,S.base u⟩,rfl,rfl⟩

end Cover

theorem CoverTower.Cofinal.lift {T : Tower} {C : CoverTower T}
    (hc : C.Cofinal) (m n : ℕ) (f : (T.obj m).V → (T.obj n).V)
    (hf : ∀ {a b}, (T.obj m).adj a b → (T.obj n).adj (f a) (f b))
    (x : C.seq.Point) (d : (C.r n).E.V) (e : f (C.r m (x.val m)) = C.r n d) :
    ∃ l, ∃ h : m ≤ l, ∃ g : Cover.Map (C.r l) (C.r n) (f ∘ (T.π h).f), g (x.val l) = d := by
  obtain ⟨R, g, c, hc', hd⟩ := Cover.exists_lift (C.r n) f hf _ _ e
  obtain ⟨l,h,p,hp⟩ := hc m R x c hc'
  refine ⟨l,h,⟨g ∘ p, fun h => g.hom (p.hom h), ?_⟩, (congrArg g hp).trans hd⟩
  exact fun t => (g.comm (p t)).trans (congrArg f (p.comm t))

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
