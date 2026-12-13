/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Components
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Labels

/-!
# Simultaneous pointed domination of a finite family of covers

A tuple listing every point of a fiber moves coordinate by coordinate. Repeated
entries are harmless. This gives all prescribed values by choosing a coordinate
of the lifted tuple, without passing to a deck transformation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace Cover

variable {A : Graph}

/-- The available coordinates hit every possible value over every vertex. -/
def Rich (C D : Cover A) :=
  ∀ (x : C.E.V) (y : D.E.V), C x = D y → ∃ g : Map C D id, g x = y

/-- Tuples that enumerate a fiber. -/
abbrev Listing (D : Cover A) := {p : A.V × (D.E.V → D.E.V) //
    (∀ i, D (p.2 i) = p.1) ∧ ∀ y, D y = p.1 → ∃ i, p.2 i = y}

/-- The covering of lists, with repetitions allowed. -/
def lists (D : Cover A) : Sheets A where
  V := Listing D
  finite := inferInstance
  f p := p.val.1
  adj p q := ∀ i, D.E.adj (p.val.2 i) (q.val.2 i)
  refl _ _ := D.E.refl _
  symm h i := D.E.symm (h i)
  hom := by
    intro p q h
    let i : D.E.V := Classical.arbitrary _
    exact (p.property.1 i) ▸ (q.property.1 i) ▸ D.hom (h i)
  lift := by
    intro p b h
    choose t ht using fun i => (D.lift (p.val.2 i) b
      (by rw [p.property.1 i]; exact h)).exists
    have hits (y : D.E.V) (hy : D y = b) : ∃ i, t i = y := by
      obtain ⟨z,⟨hz,he⟩,_⟩ := D.lift y p.val.1 (hy.symm ▸ A.symm h)
      obtain ⟨i,hi⟩ := p.property.2 z he
      exact ⟨i,D.lift_unique (ht i).1 (hi.symm ▸ D.E.symm hz) ((ht i).2.trans hy.symm)⟩
    refine ⟨⟨(b,t),fun i => (ht i).2,hits⟩,⟨fun i => (ht i).1,rfl⟩, ?_⟩
    rintro q ⟨hq,hb⟩
    exact Subtype.ext (Prod.ext hb (funext fun i => D.lift_unique (hq i) (ht i).1
      (((q.property.1 i).trans hb).trans (ht i).2.symm)))

theorem rich_single (D : Cover A) : ∃ C : Cover A, C.Rich D := by
  classical
  let z : D.E.V := Classical.arbitrary _
  let t (y : D.E.V) := if D y = D z then y else z
  have ht (y : D.E.V) : D (t y) = D z := by unfold t; split <;> first | assumption | rfl
  let u : D.lists.V := ⟨(D z,t),ht,fun y h => ⟨y,ite_eq_left h⟩⟩
  let C := D.lists.component u
  refine ⟨C,?_⟩
  intro x y he
  obtain ⟨i,hi⟩ := x.val.property.2 y he.symm
  exact ⟨⟨fun v => v.val.val.2 i, fun h => h i, fun v => v.val.property.1 i⟩,hi⟩

/-- The fiber product of two covers, before selecting a component. -/
def product (C D : Cover A) : Sheets A where
  V := {p : C.E.V × D.E.V // C p.1 = D p.2}
  finite := inferInstance
  f p := C p.val.1
  adj p q := C.E.adj p.val.1 q.val.1 ∧ D.E.adj p.val.2 q.val.2
  refl _ := ⟨C.E.refl _,D.E.refl _⟩
  symm h := ⟨C.E.symm h.1,D.E.symm h.2⟩
  hom h := C.hom h.1
  lift := by
    intro p b h
    obtain ⟨x,⟨hx,ex⟩,_⟩ := C.lift p.val.1 b h
    obtain ⟨y,⟨hy,ey⟩,_⟩ := D.lift p.val.2 b (p.property ▸ h)
    refine ⟨⟨(x,y),ex.trans ey.symm⟩,⟨⟨hx,hy⟩,ex⟩, ?_⟩
    rintro q ⟨⟨hu,hv⟩,he⟩
    exact Subtype.ext (Prod.ext (C.lift_unique hu hx (he.trans ex.symm))
      (D.lift_unique hv hy (q.property.symm.trans (he.trans ey.symm))))

theorem dominate (C D : Cover A) :
    ∃ E : Cover A, Nonempty (Map E C id) ∧ Nonempty (Map E D id) := by
  let c : C.E.V := Classical.arbitrary _
  obtain ⟨d,hd⟩ := D.onto (C c)
  let u : (C.product D).V := ⟨(c,d),hd.symm⟩
  exact ⟨(C.product D).component u,
    ⟨⟨fun x => x.val.val.1,fun h => h.1,fun _ => rfl⟩⟩,
    ⟨⟨fun x => x.val.val.2,fun h => h.2,fun x => x.val.property.symm⟩⟩⟩

theorem Rich.pre {C D E : Cover A} (h : C.Rich D) (f : Map E C id) : E.Rich D := by
  intro x y e
  obtain ⟨g,hg⟩ := h (f x) y ((f.comm x).trans e)
  exact ⟨⟨g ∘ f,fun i => g.hom (f.hom i), fun t => (g.comm (f t)).trans (f.comm t)⟩,hg⟩

theorem rich (A : Graph) (k : ℕ) :
    ∃ C : Cover A, ∀ D : Cover A, Nat.card D.E.V ≤ k → C.Rich D := by
  classical
  let _ := Fintype.ofFinite (A.Table k)
  suffices ∀ s : Finset (A.Table k), ∃ C : Cover A, ∀ (D : Cover A) (h : Nat.card D.E.V ≤ k),
      Graph.table (B := D.E) D.f h ∈ s → C.Rich D by
    obtain ⟨C,h⟩ := this Finset.univ
    exact ⟨C,fun D hd => h D hd (Finset.mem_univ _)⟩
  intro s
  induction s using Finset.induction_on with
  | empty => exact ⟨trivial A, fun _ _ e => False.elim (Finset.notMem_empty _ e)⟩
  | @insert t s _ ih =>
    obtain ⟨C,hc⟩ := ih
    by_cases h : ∃ (D : Cover A) (hd : Nat.card D.E.V ≤ k), Graph.table (B := D.E) D.f hd = t
    · obtain ⟨D,hd,rfl⟩ := h
      obtain ⟨E,he⟩ := rich_single D
      obtain ⟨U,⟨p⟩,⟨q⟩⟩ := dominate C E
      refine ⟨U,?_⟩
      intro F hf hF
      rcases Finset.mem_insert.mp hF with ht | hs
      · obtain ⟨i,hi,hi'⟩ := Graph.table_iso ht.symm
        intro u y e
        obtain ⟨v,rfl⟩ := i.surjective y
        obtain ⟨g,hg⟩ := he.pre q u v (e.trans (hi' v))
        exact ⟨⟨i ∘ g,fun h => (hi _ _).mp (g.hom h),
          fun x => (hi' (g x)).trans (g.comm x)⟩,congrArg i hg⟩
      · exact (hc F hf hs).pre p
    · exact ⟨C,fun D hd he => hc D hd ((Finset.mem_insert.mp he).resolve_left
        (fun e => h ⟨D,hd,e⟩))⟩

end Cover

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
