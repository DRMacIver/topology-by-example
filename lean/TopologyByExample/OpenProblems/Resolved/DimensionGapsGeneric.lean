/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimensionGapsAmalgam
public import TopologyByExample.OpenProblems.Resolved.DimensionGapsRefine
import Mathlib.Tactic

/-!
# A generic sequence preserving square tests

At stage n solve all extension problems of size bounded by n times the
current vertex count. This uses the finite tables from the generic graph
tower of TBE-OP-0172, with the factorization class restricted on both sides.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.SquareTower


open Solutions.TbeOp0172

variable {A B C : Graph}

/-- The initial stage is a singleton. Every admissible extension of any
stage is dominated by a later projection via an admissible map. -/
structure Generic (S : GraphSeq) : Prop where
  /-- The first graph is trivial. -/
  start : Subsingleton (S.obj 0).V
  /-- Every projection belongs to the class. -/
  good : ∀ {m n} (h : m ≤ n), Good (S.π h)
  /-- Extension property for the restricted class. -/
  extend : ∀ n {B : Graph} (f : GraphEpi B (S.obj n)), Good f →
    ∃ m, ∃ h : n < m, ∃ g : GraphEpi (S.obj m) B, Good g ∧ f.comp g = S.π h.le

private theorem relabel (e : B.V ≃ C.V) (he : ∀ x y, B.adj x y ↔ C.adj (e x) (e y)) :
    Good (Graph.relabel e he).toGraphEpi := by
  have h : Core (Graph.relabel e he) :=
    core_section e.symm e.apply_symm_apply (fun _ _ k ↦ (he _ _).mpr (by simpa using k))
  exact h.relative.good

private theorem bounded (A : Graph) (k : ℕ) :
    ∃ (D : Graph) (p : GraphEpi D A), Good p ∧
      ∀ B : Graph, Nat.card B.V ≤ k → ∀ f : GraphEpi B A, Good f →
        ∃ g : GraphEpi D B, Good g ∧ f.comp g = p := by
  classical
  let _ := Fintype.ofFinite (A.Table k)
  let req (T : A.Table k) := ∃ (B : Graph) (b : Nat.card B.V ≤ k) (f : GraphEpi B A),
    Good f ∧ Graph.table f.f b = T
  suffices ∀ L : List (A.Table k), ∃ (D : Graph) (p : GraphEpi D A), Good p ∧
      ∀ (B : Graph) (b : Nat.card B.V ≤ k) (f : GraphEpi B A), Good f →
        Graph.table f.f b ∈ L → ∃ g : GraphEpi D B, Good g ∧ f.comp g = p by
    obtain ⟨D, p, hp, h⟩ := this Finset.univ.toList
    exact ⟨D, p, hp, fun B b f hf ↦ h B b f hf (by simp)⟩
  intro L
  induction L with
  | nil => exact ⟨_, _, good_id A, by simp⟩
  | cons t l ih =>
    obtain ⟨D, p, hp, h⟩ := ih
    by_cases ex : req t
    · obtain ⟨B, b, f, hf, rfl⟩ := ex
      obtain ⟨U, -, r, s, hr, hs, e⟩ := hp.amalgamate hf
      refine ⟨U, _, hp.comp hr, fun C c g hg hL ↦ ?_⟩
      rcases List.mem_cons.mp hL with he | he
      · obtain ⟨i, hi, he'⟩ := Graph.table_iso he.symm
        refine ⟨_, (relabel i hi).comp hs, ?_⟩
        rw [e]
        exact GraphEpi.ext fun x ↦ he' (s x)
      obtain ⟨v, hv, ev⟩ := h C c g hg he
      exact ⟨_, hv.comp hr, by rw [← GraphEpi.comp_assoc, ev]⟩
    refine ⟨D, p, hp, fun B b f hf hL ↦ h B b f hf ?_⟩
    exact (List.mem_cons.mp hL).resolve_left fun ht ↦ ex ⟨B, b, f, hf, ht⟩

namespace Series

variable (G : ℕ → Graph) (p : ∀ n, GraphEpi (G (n + 1)) (G n))

/-- Compose the consecutive epimorphisms of a sequence. -/
def down {i j : ℕ} (h : i ≤ j) : GraphEpi (G j) (G i) :=
  Nat.leRec (motive := fun n _ ↦ GraphEpi (G n) (G i)) (GraphEpi.id _)
    (fun {n} _ f ↦ f.comp (p n)) h

/-- Separate the last step. -/
theorem succ {i j : ℕ} (h : i ≤ j) :
    down G p (Nat.le_succ_of_le h) = (down G p h).comp (p j) := Nat.leRec_succ ..

/-- The graph sequence on these bonding maps. -/
def seq : GraphSeq where
  obj := G
  π h := down G p h
  self _ := Nat.leRec_self ..
  comp := by
    intro i j k h e
    induction k, e using Nat.le_induction with
    | base => rw [show down G p (le_refl j) = GraphEpi.id _ from Nat.leRec_self ..,
        GraphEpi.comp_id]
    | succ k e ih => rw [succ G p (h.trans e), succ G p e, ih, GraphEpi.comp_assoc]

/-- A sequence of admissible bonding maps has admissible projections. -/
theorem good (hp : ∀ n, Good (p n)) {i j : ℕ} (h : i ≤ j) : Good ((seq G p).π h) := by
  change Good (down G p h)
  induction j, h using Nat.le_induction with
  | base => rw [show down G p (le_refl i) = GraphEpi.id _ from Nat.leRec_self ..]; exact good_id _
  | succ n h ih => rw [succ G p h]; exact ih.comp (hp _)

end Series

/-- Existence of the restricted generic sequence. -/
theorem generic_exists : ∃ S, Generic S := by
  choose T f hf ext using bounded
  let N (n : ℕ) (A : Graph) := Nat.card A.V * n
  let G : ℕ → Graph := Nat.rec Tower.first fun n A ↦ T A (N n A)
  let p (n : ℕ) : GraphEpi (G (n + 1)) (G n) := f (G n) (N n (G n))
  let S := Series.seq G p
  have good := @Series.good G p (fun n ↦ hf _ _)
  refine ⟨S, inferInstanceAs (Subsingleton Unit), fun h ↦ good h, ?_⟩
  intro i B g hg
  let n := max i (Nat.card B.V)
  have h : i ≤ n := le_max_left _ _
  obtain ⟨U, hu, a, b, ha, hb, eq⟩ := (good h).amalgamate hg
  have hk : Nat.card U.V ≤ N n (G n) :=
    hu.trans (Nat.mul_le_mul_left _ (le_max_right _ _))
  obtain ⟨v, hv, ev⟩ := ext (G n) (N n (G n)) U hk a ha
  refine ⟨n + 1, Nat.lt_succ_of_le h, b.comp v, hb.comp hv, ?_⟩
  erw [← GraphEpi.comp_assoc, ← eq, GraphEpi.comp_assoc, ev]
  exact (Series.succ G p h).symm

variable {S : GraphSeq}

/-- Clique refinements force adjacency of threads to be transitive. -/
theorem Generic.trans (h : Generic S) {x y z : S.Point} (a : S.Adj x y) (b : S.Adj y z) :
    S.Adj x z := by
  intro n
  obtain ⟨m, hm, f, -, e⟩ := h.extend n _ (Refine.core _).relative.good
  have he (p : S.Point) : Refine.down (S.obj n) (f (p.val m)) = p.val n :=
    (congrArg (fun u : GraphEpi _ _ ↦ u (p.val m)) e).trans (p.property hm.le)
  rw [← he x, ← he z]
  exact Refine.two _ (f.hom (a m)) (f.hom (b m))

/-- Every finite graph is a square test for the sequence. -/
theorem Generic.all (h : Generic S) (A : Graph) :
    ∃ n, ∃ f : GraphEpi (S.obj n) A, Lifts f := by
  let x := Classical.arbitrary (S.obj 0).V
  let y := Classical.arbitrary A.V
  let e := h.start.elim
  let p : CEpi A (S.obj 0) := {
    f := fun _ ↦ x
    onto := fun a ↦ ⟨y, e _ _⟩
    hom := fun _ ↦ (S.obj 0).refl _
    lift := fun _ _ _ ↦ ⟨y, y, e _ _, e _ _, A.refl _⟩
    fibers := fun _ P hs ↦ by
      intro u v hu _
      exact A.conn P (fun _ _ ↦ hs _ _ hu hu) u v }
  have core : Core p := core_section (fun _ ↦ y) (fun _ ↦ e _ _) (fun _ _ _ ↦ A.refl _)
  obtain ⟨n, -, f, hf, -⟩ := h.extend 0 _ core.relative.good
  exact ⟨n, f, hf.lifts⟩

end TopologyByExample.OpenProblems.Resolved.SquareTower
