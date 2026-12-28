/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimensionGapsMatch
public import TopologyByExample.OpenProblems.Resolved.DimensionGapsSquare
public import TopologyByExample.OpenProblems.ContinuaAndDimension
import Mathlib.Tactic

/-!
# A graph tower criterion for higher dimensional indecomposable continua

The localized sheet argument of TBE-OP-0172 only needs suitable two-colourings
on later stages. Combined with the square tests and marked back and forth,
this reduces the counterexample to properties of a graph sequence.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.SquareTower


open Solutions.TbeOp0172 TopologicalSpace

/-- Two sheets on a later graph which can switch only above the chosen vertex. -/
def Sheets (S : GraphSeq) : Prop :=
  ∀ n, ∀ a : (S.obj n).V, ∃ m, ∃ h : n ≤ m, ∃ c : (S.obj m).V → Bool,
    (∀ u v, (S.obj m).adj u v → S.π h u ≠ a → c u = c v) ∧
    ∀ b i, ∃ u, S.π h u = b ∧ c u = i

variable {S : GraphSeq}
    (ht : ∀ {x y z : S.Point}, S.Adj x y → S.Adj y z → S.Adj x z)

private theorem outside (hs : Sheets S) (B : Set (S.Space ht))
    (hb : IsClosed B) (hp : IsPreconnected B) (hne : B ≠ univ)
    {V : Set (S.Space ht)} (hv : IsOpen V) (hsub : V ⊆ B) : ¬ V.Nonempty := by
  rintro ⟨v, hv'⟩
  obtain ⟨w, hw⟩ := nonempty_compl.mpr hne
  obtain ⟨x, rfl⟩ := S.surjective_q ht w
  obtain ⟨y, rfl⟩ := S.surjective_q ht v
  obtain ⟨j, -, hj⟩ := S.cylinder_inside (hb.isOpen_compl.preimage
    (S.continuous_q ht)) (x := x) hw 0
  obtain ⟨n, hjn, hn⟩ := S.cylinder_inside (hv.preimage (S.continuous_q ht)) (x := y) hv' j
  obtain ⟨m, hi, c, agree, both⟩ := hs n (x.val n)
  let C (i : Bool) := S.q ht '' {z : S.Point | c (z.val m) = i}
  have closed (i) : IsClosed (C i) := S.isClosedMap_q ht _
    ((isClosed_discrete (c ⁻¹' {i})).preimage (S.continuous_proj m))
  have cover : B ⊆ C false ∪ C true := by
    intro b _
    obtain ⟨p, rfl⟩ := S.surjective_q ht b
    cases h : c (p.val m)
    · exact .inl ⟨p, h, rfl⟩
    · exact .inr ⟨p, h, rfl⟩
  have meets (i : Bool) : (B ∩ C i).Nonempty := by
    obtain ⟨u, hu, he⟩ := both (y.val n) i
    obtain ⟨z, hz⟩ := S.proj_onto m u
    refine ⟨_, hsub (hn z ?_), z, (congrArg c hz).trans he, rfl⟩
    exact hu.symm.trans ((congrArg (S.π hi) hz.symm).trans (z.property hi))
  obtain ⟨_, h, ⟨p, hp', rfl⟩, q, hq, he⟩ :=
    isPreconnected_closed_iff.mp hp _ _ (closed false) (closed true) cover (meets _) (meets _)
  have hadj := (S.q_eq_iff ht).mp he.symm m
  have hne' : S.π hi (p.val m) ≠ x.val n := by
    intro h'
    rw [p.property] at h'
    exact hj p ((x.property hjn).symm.trans
      ((congrArg (S.π hjn) h'.symm).trans (p.property hjn))) h
  exact Bool.false_ne_true (hp'.symm.trans ((agree _ _ hadj hne').trans hq))

private theorem two (hd : ¬ CoveringDimLe 1 (S.Space ht)) : Nontrivial (S.Space ht) := by
  by_contra! h
  apply hd
  intro k U ho hc
  let p : S.Space ht := Classical.arbitrary _
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.ge (mem_univ p))
  exact ⟨1, fun _ ↦ univ, fun _ ↦ ⟨isOpen_univ, i,
    fun x _ ↦ (Subsingleton.elim p x) ▸ hi⟩,
    eq_univ_of_forall fun _ ↦ mem_iUnion.mpr ⟨0, trivial⟩, fun _ ↦ by simp⟩

/-- Sufficient conditions for the graph quotient to refute the dimension bound. -/
theorem counterexample (S : GraphSeq)
    (ht : ∀ {x y z : S.Point}, S.Adj x y → S.Adj y z → S.Adj x z)
    (hf : Flexible S) (hs : Sheets S) (hl : ∀ n, Lifts (S.π (Nat.le_succ n)))
    (ha : ∀ A : Graph, ∃ n, ∃ f : GraphEpi (S.obj n) A, Lifts f) :
    ¬ ContinuaAndDimension.HomogeneousIndecomposableOneDimensional := by
  have hd := not_dim_one S ht hl ha
  have hc : IsContinuum (S.Space ht) :=
    ⟨two ht hd, inferInstance, inferInstance, inferInstance⟩
  intro claim
  refine hd (claim (S.Space ht) ⟨hc, inferInstance⟩ (homogeneous ht hf) ⟨hc, ?_⟩).1
  rintro ⟨_, A, B, ha', -, hap, hb, hconn, hbp, hu⟩
  apply outside ht hs B hb.isClosed hconn.isPreconnected hbp ha'.isClosed.isOpen_compl
    _ (nonempty_compl.mpr hap)
  exact fun x hx ↦ (hu.ge (mem_univ x)).resolve_left hx

end TopologyByExample.OpenProblems.Resolved.SquareTower
