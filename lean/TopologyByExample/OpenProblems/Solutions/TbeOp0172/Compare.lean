/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Pointed
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.CoverTower

/-!
# Comparison of lifts over a single edge

Two continuous graph maps from the vertex limit to a finite covering graph may
have slightly different projections. If every disagreement is confined to the same
edge as all of its neighbors, agreement at one point implies adjacency everywhere.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace GraphSeq

theorem invariant (S : GraphSeq) {P : S.Point → Prop} (hc : IsClopen {x | P x})
    (he : ∀ x y, S.Adj x y → (P x ↔ P y)) (x y : S.Point) : P x ↔ P y := by
  obtain ⟨n, _, hn⟩ := S.clopen_stage hc 0
  let v := fun a => (S.proj_onto n a).choose
  have hv (a) : (v a).val n = a := (S.proj_onto n a).choose_spec
  have hh (a : S.Point) : P a ↔ P (v (a.val n)) := hn _ _ (hv _).symm
  refine (hh x).trans (Iff.trans ?_ (hh y).symm)
  apply (S.obj n).conn (fun a => P (v a))
  intro a b hab
  obtain ⟨p, q, rfl, rfl, hpq⟩ := S.edge_lift _ _ _ hab
  exact (hh p).symm.trans ((he p q hpq).trans (hh q))

end GraphSeq

namespace Cover

variable {A : Graph} (D : Cover A)

theorem short {a b c : D.E.V} (ha : D.E.adj a b) (hb : D.E.adj b c)
    (h : D a = D b ∨ D c = D b ∨ D a = D c) : D.E.adj a c := by
  rcases h with h | h | h
  · rwa [D.lift_unique (D.E.symm ha) (D.E.refl b) h]
  · rwa [D.lift_unique hb (D.E.refl b) h]
  rw [D.lift_unique (D.E.symm ha) hb h]
  exact D.E.refl _

theorem pair_short {P : A.V → Prop}
    (hP : ∀ a b c, P a → P b → P c → a = b ∨ c = b ∨ a = c)
    {a b c : D.E.V} (ha : D.E.adj a b) (hb : D.E.adj b c)
    (h₁ : P (D a)) (h₂ : P (D b)) (h₃ : P (D c)) : D.E.adj a c :=
  D.short ha hb (hP _ _ _ h₁ h₂ h₃)

theorem compare {S : GraphSeq} {P : A.V → Prop}
    (hP : ∀ a b c, P a → P b → P c → a = b ∨ c = b ∨ a = c)
    (f g : S.Point → D.E.V) (hf : Continuous f) (hg : Continuous g)
    (h₁ : ∀ a b, S.Adj a b → D.E.adj (f a) (f b))
    (h₂ : ∀ a b, S.Adj a b → D.E.adj (g a) (g b))
    (hd : ∀ a b, S.Adj a b → D (f a) ≠ D (g a) → P (D (f b)) ∧ P (D (g b)))
    (x : S.Point) (hx : f x = g x) : ∀ y, D.E.adj (f y) (g y) := by
  let Q := fun a => D.E.adj (f a) (g a)
  have hc : IsClopen {a | Q a} :=
    (isClopen_discrete {p : D.E.V × D.E.V | D.E.adj p.1 p.2}).preimage (hf.prodMk hg)
  have symm {a b} (h : S.Adj a b) : S.Adj b a := fun n => (S.obj n).symm (h n)
  have step (a b) (hab : S.Adj a b) (ha : Q a) : Q b := by
    have within (hu : P (D (f a)) ∧ P (D (g a))) (hv : P (D (f b)) ∧ P (D (g b))) :
        Q b := D.pair_short hP (D.pair_short hP (D.E.symm (h₁ _ _ hab)) ha hv.1 hu.1 hu.2)
          (h₂ _ _ hab) hv.1 hu.2 hv.2
    by_cases ha' : D (f a) = D (g a)
    · by_cases hb' : D (f b) = D (g b)
      · have e := D.lift_unique (D.E.refl _) ha ha'
        have eb := D.lift_unique (h₁ _ _ hab) (e.symm ▸ h₂ _ _ hab) hb'
        exact (eb ▸ D.E.refl _ : D.E.adj (f b) (g b))
      exact within (hd b a (symm hab) hb') (hd b b (fun n => (S.obj n).refl _) hb')
    exact within (hd a a (fun n => (S.obj n).refl _) ha') (hd a b hab ha')
  exact fun y => (S.invariant hc (fun a b hab =>
    ⟨step a b hab, step b a (symm hab)⟩) x y).mp (hx ▸ D.E.refl _ : D.E.adj (f x) (g x))

end Cover

namespace CoverTower

variable {T : Tower} (C : CoverTower T)

theorem proj_adj {a b : C.seq.Point} (h : C.seq.Adj a b) :
    T.seq.Adj (C.proj a) (C.proj b) := fun n => (C.r n).hom (h n)

theorem adj_trans (h : T.Generic) {x y z : C.seq.Point} (hxy : C.seq.Adj x y)
    (hyz : C.seq.Adj y z) : C.seq.Adj x z := by
  rcases h.two (x := C.proj y) (y := C.proj x) (z := C.proj z)
    (C.proj_adj (fun n => (C.seq.obj n).symm (hxy n))) (C.proj_adj hyz) with he | he | he
  · exact fun n => (C.r n).short (hxy n) (hyz n) (Or.inl (congrArg (fun t => t.val n) he))
  · exact fun n => (C.r n).short (hxy n) (hyz n) (Or.inr (Or.inl (congrArg (fun t => t.val n) he)))
  exact fun n => (C.r n).short (hxy n) (hyz n) (Or.inr (Or.inr (congrArg (fun t => t.val n) he)))

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
