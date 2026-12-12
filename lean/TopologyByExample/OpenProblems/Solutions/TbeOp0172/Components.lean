/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Pullback

/-!
# Selecting a connected component of a finite cover

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

/-- A graph over a finite graph with unique neighbor lifting, possibly disconnected. -/
structure Sheets (A : Graph) where
  /-- Vertices of the possibly disconnected covering. -/
  V : Type
  finite : Finite V
  /-- Projection to the base vertices. -/
  f : V → A.V
  /-- Adjacency in the covering graph. -/
  adj : V → V → Prop
  refl : ∀ x, adj x x
  symm : ∀ {x y}, adj x y → adj y x
  hom : ∀ {x y}, adj x y → A.adj (f x) (f y)
  lift : ∀ x y, A.adj (f x) y → ∃! z, adj x z ∧ f z = y

attribute [instance] Sheets.finite

namespace Sheets

variable {A : Graph} (S : Sheets A) (u : S.V)

/-- Vertices on which all locally constant predicates agree with their value at u. -/
def Reach (v : S.V) : Prop :=
  ∀ P : S.V → Prop, (∀ x y, S.adj x y → (P x ↔ P y)) → (P u ↔ P v)

theorem base : S.Reach u u := fun _ _ => Iff.rfl

theorem step {v w : S.V} (hv : S.Reach u v) (h : S.adj v w) : S.Reach u w :=
  fun P hp => (hv P hp).trans (hp _ _ h)

theorem lift_reach {a b : A.V} (h : A.adj a b) (ha : ∃ x, S.Reach u x ∧ S.f x = a) :
    ∃ x, S.Reach u x ∧ S.f x = b := by
  obtain ⟨x, hx, rfl⟩ := ha
  obtain ⟨y, ⟨hy, he⟩, _⟩ := S.lift x b h
  exact ⟨y, S.step u hx hy, he⟩

/-- Restricting to one component gives a connected covering of the whole base. -/
def component : Cover A where
  E := {
    V := {v : S.V // S.Reach u v}
    finite := inferInstance
    nonempty := ⟨⟨u, S.base u⟩⟩
    adj x y := S.adj x.val y.val
    refl x := S.refl x.val
    symm h := S.symm h
    conn := by
      intro P h x y
      let Q (v : S.V) := ∃ e : S.Reach u v, P ⟨v,e⟩
      have aux {i j} (hij : S.adj i j) : Q i → Q j := by
        rintro ⟨e,hi⟩
        exact ⟨S.step u e hij, (h _ _ hij).mp hi⟩
      have hq : ∀ i j, S.adj i j → (Q i ↔ Q j) :=
        fun _ _ hij => ⟨aux hij,aux (S.symm hij)⟩
      have e (z : {v : S.V // S.Reach u v}) : P z ↔ Q z.val :=
        ⟨fun hz => ⟨z.property,hz⟩,fun ⟨_,hz⟩ => hz⟩
      exact (e x).trans (((x.property Q hq).symm.trans (y.property Q hq)).trans (e y).symm) }
  f x := S.f x.val
  onto a := by
    obtain ⟨x, hx, he⟩ := (A.conn (fun b => ∃ t, S.Reach u t ∧ S.f t = b)
      (fun _ _ h => ⟨S.lift_reach u h,S.lift_reach u (A.symm h)⟩)
      (S.f u) a).mp ⟨u,S.base u,rfl⟩
    exact ⟨⟨x,hx⟩,he⟩
  hom h := S.hom h
  lift x b h := by
    obtain ⟨y, ⟨hy, he⟩, hu⟩ := S.lift x.val b h
    exact ⟨⟨y,S.step u x.property hy⟩, ⟨hy,he⟩, fun z hz => Subtype.ext (hu z.val hz)⟩

end Sheets

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
