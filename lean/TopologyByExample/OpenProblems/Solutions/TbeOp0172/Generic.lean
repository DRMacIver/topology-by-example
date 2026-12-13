/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Labels
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Amalgam

/-!
# A generic tower of finite connected graphs

At step k the next graph dominates every connected epimorphism to the current
graph from a graph of bounded size. Amalgamation lets us meet all requirements
of size at most k over any earlier stage.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace Tower

private theorem common (A : Graph) (k : ℕ) :
    ∃ D : Graph, ∃ p : CEpi D A,
      ∀ B : Graph, Nat.card B.V ≤ k → ∀ f : CEpi B A, ∃ g : CEpi D B, f.comp g = p := by
  classical
  let := Fintype.ofFinite (A.Table k)
  suffices ∀ s : Finset (A.Table k), ∃ D : Graph, ∃ p : CEpi D A,
      ∀ (B : Graph) (h : Nat.card B.V ≤ k) (f : CEpi B A), Graph.table f.f h ∈ s →
        ∃ g : CEpi D B, f.comp g = p by
    obtain ⟨D, p, hp⟩ := this Finset.univ
    exact ⟨D,p,fun B h f => hp B h f (Finset.mem_univ _)⟩
  intro s
  induction s using Finset.induction_on with
  | empty => exact ⟨A, CEpi.id _, fun _ _ _ h => False.elim (Finset.notMem_empty _ h)⟩
  | @insert t s _ ih =>
    obtain ⟨C,p,hp⟩ := ih
    by_cases h : ∃ (B : Graph) (hb : Nat.card B.V ≤ k) (f : CEpi B A), Graph.table f.f hb = t
    · obtain ⟨B,hb,f,rfl⟩ := h
      obtain ⟨D,_,u,v,e⟩ := p.amalgamate f
      refine ⟨D, p.comp u, ?_⟩
      intro E he g hg
      rcases Finset.mem_insert.mp hg with ht | hs
      · obtain ⟨i,hi,hi'⟩ := Graph.table_iso ht.symm
        refine ⟨(Graph.relabel i hi).comp v, ?_⟩
        rw [e, ← CEpi.comp_assoc]
        exact congrArg (fun a : CEpi B A => a.comp v) (CEpi.ext hi')
      · obtain ⟨r,hr⟩ := hp E he g hs
        exact ⟨r.comp u,by rw [← CEpi.comp_assoc,hr]⟩
    · exact ⟨C,p, fun B hb f e => hp B hb f ((Finset.mem_insert.mp e).resolve_left
        (fun he => h ⟨B,hb,f,he⟩))⟩

variable (A : ℕ → Graph) (p : ∀ n, CEpi (A (n + 1)) (A n))

/-- Iterated projection between two stages. -/
def between {m n : ℕ} (h : m ≤ n) : CEpi (A n) (A m) :=
  Nat.leRec (motive := fun j _ => CEpi (A j) (A m)) (CEpi.id _)
    (fun {k} _ r => r.comp (p k)) h

theorem between_step {m n : ℕ} (h : m ≤ n) :
    between A p (Nat.le_succ_of_le h) = (between A p h).comp (p n) :=
  Nat.leRec_succ _ _ h

/-- The tower with prescribed immediate bonding maps. -/
def ofSeq : Tower where
  obj := A
  π h := between A p h
  self _ := Nat.leRec_self ..
  comp := by
    intro i j k hij hjk
    induction k, hjk using Nat.le_induction with
    | base => rw [show between A p (le_refl j) = CEpi.id _ from Nat.leRec_self .., CEpi.comp_id]
    | succ k h ih =>
      rw [between_step _ _ (hij.trans h), between_step _ _ h, ih, CEpi.comp_assoc]

/-- A graph on one vertex. -/
def first : Graph where
  V := Unit
  finite := inferInstance
  nonempty := inferInstance
  adj _ _ := True
  refl _ := trivial
  symm _ := trivial
  conn _ _ _ _ := by simp

theorem exists_generic : ∃ T : Tower, T.Generic ∧ Subsingleton (T.obj 0).V := by
  choose G p h using common
  let A : ℕ → Graph := Nat.rec first fun n U => G U (Nat.card U.V * n)
  let q (n : ℕ) : CEpi (A (n + 1)) (A n) := p (A n) (Nat.card (A n).V * n)
  let S := ofSeq A q
  refine ⟨S, ?_, inferInstanceAs (Subsingleton Unit)⟩
  intro n B f
  let m := max n (Nat.card B.V)
  let e : n ≤ m := le_max_left _ _
  obtain ⟨D,hD,u,v,he⟩ := (S.π e).amalgamate f
  obtain ⟨g,hg⟩ := h (A m) (Nat.card (A m).V * m) D
    (hD.trans (Nat.mul_le_mul_left _ (le_max_right _ _))) u
  refine ⟨m + 1,Nat.le_succ_of_le e,v.comp g,?_⟩
  erw [← CEpi.comp_assoc,← he,CEpi.comp_assoc,hg]
  exact (between_step A q e).symm

end Tower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
