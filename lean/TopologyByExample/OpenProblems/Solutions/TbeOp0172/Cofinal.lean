/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Listings

/-!
# Construction of a pointed cofinal tower of covers

At each stage, dominate the pullback of the preceding cover together with every
cover of bounded size. The bound eventually exceeds the size of any given cover
pulled back from a fixed earlier level.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace CoverTower

variable {T : Tower} (A : ∀ n, Cover (T.obj n))
  (p : ∀ n, Cover.Map (A (n + 1)) (A n) (T.π (Nat.le_succ n)).f)

/-- Bonding maps between arbitrary levels of the sequence of covers. -/
def between {m n : ℕ} (h : m ≤ n) : GraphEpi (A n).E (A m).E :=
  Nat.leRec (motive := fun j _ => GraphEpi (A j).E (A m).E) (GraphEpi.id _)
    (fun {k} _ r => r.comp (Cover.Map.epi (T.π (Nat.le_succ k)) (p k))) h

theorem between_step {m n : ℕ} (h : m ≤ n) :
    between A p (Nat.le_succ_of_le h) =
      (between A p h).comp (Cover.Map.epi (T.π (Nat.le_succ n)) (p n)) :=
  Nat.leRec_succ _ _ h

/-- Assemble compatible covers from the immediate bonding maps. -/
def ofSeq : CoverTower T where
  r := A
  π h := between A p h
  self _ := Nat.leRec_self ..
  comp := by
    intro i j k hij hjk
    induction k, hjk using Nat.le_induction with
    | base =>
      rw [show between A p (le_refl j) = GraphEpi.id _ from Nat.leRec_self .., GraphEpi.comp_id]
    | succ k h ih =>
      rw [between_step _ _ (hij.trans h), between_step _ _ h, ih, GraphEpi.comp_assoc]
  comm := by
    intro i j hij
    induction j, hij using Nat.le_induction with
    | base =>
      intro x
      rw [show between A p (le_refl i) = GraphEpi.id _ from Nat.leRec_self .., T.self]
      rfl
    | succ k h ih =>
      intro x
      rw [between_step _ _ h, T.comp h (Nat.le_succ k), GraphEpi.comp_apply, ih]
      exact congrArg (T.π h) ((p k).comm x)

private theorem next (T : Tower) (n : ℕ) (C : Cover (T.obj n)) :
    ∃ E : Cover (T.obj (n + 1)),
      Nonempty (Cover.Map E C (T.π (Nat.le_succ n)).f) ∧
      ∀ D : Cover (T.obj (n + 1)), Nat.card D.E.V ≤ Nat.card (T.obj (n + 1)).V * n →
        E.Rich D := by
  let f := T.π (Nat.le_succ n)
  obtain ⟨U,hu⟩ := Cover.rich (T.obj (n + 1)) (Nat.card (T.obj (n + 1)).V * n)
  obtain ⟨E,⟨g⟩,⟨q⟩⟩ := (C.pullback f).dominate U
  exact ⟨E,⟨⟨C.pullMap f ∘ g,fun h => (C.pullMap f).hom (g.hom h),
    fun x => ((C.pullMap f).comm (g x)).trans (congrArg f (g.comm x))⟩⟩,
    fun D h => (hu D h).pre q⟩

theorem exists_cofinal (T : Tower) : ∃ C : CoverTower T, C.Cofinal := by
  choose G p r using next T
  let A : ∀ n, Cover (T.obj n) := Nat.rec (Cover.trivial (T.obj 0)) G
  let C := ofSeq A (fun n => (p n (A n)).some)
  refine ⟨C,?_⟩
  intro n D x d e
  let l := max n (Nat.card D.E.V)
  let h : n ≤ l + 1 := Nat.le_succ_of_le (le_max_left _ _)
  let f := T.π h
  let b := C.r (l + 1) (x.val (l + 1))
  have hb : f b = D d :=
    (C.comm h _).symm.trans ((congrArg (C.r n) (x.property h)).trans e.symm)
  let y : (D.pullback f).E.V := ⟨(b,d),hb⟩
  have rich : (C.r (l + 1)).Rich (D.pullback f) :=
    r l (A l) (D.pullback f) ((D.card_pullback_le f).trans
      (Nat.mul_le_mul_left _ (le_max_right _ _)))
  obtain ⟨g,hg⟩ := rich (x.val (l + 1)) y rfl
  exact ⟨_,h,⟨D.pullMap f ∘ g,fun i => (D.pullMap f).hom (g.hom i),
    fun z => ((D.pullMap f).comm (g z)).trans (congrArg f (g.comm z))⟩,
    congrArg (D.pullMap f) hg⟩

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
