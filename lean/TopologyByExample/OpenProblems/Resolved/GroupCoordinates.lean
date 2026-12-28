/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.Algebra.IsUniformGroup.Basic
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import TopologyByExample.Theorems.DomainTheoryCore
import Mathlib.Tactic.Choose

/-!
# Continuous coordinates in abelian groups separated by integer homomorphisms

We want real coordinates on a space X to factor through continuous maps
to Polish abelian groups in which integer-valued homomorphisms separate
points. Finite-valued continuous functions factor through finite powers
of the integers.

To pass to a limit, suppose a sequence of such coordinates on X is jointly
continuous in x and the index, including the limit index at infinity.
Use a product of the groups for the finite stages, together with a copy
of the Banach space of convergent sequences. Impose the closed equations
identifying the real coordinates with the terms of that sequence.
Evaluation at infinity gives the new coordinate. Crucially, the integers
still separate points because the finite terms determine the limit.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter OnePoint

namespace TopologyByExample.OpenProblems.Resolved.CodedGroups

/-- An abelian Polish group whose continuous homomorphisms to the integers
separate points, with the complete group uniformity specified. -/
structure IntegerSeparated where
  /-- Underlying type. -/
  G : Type
  /-- Abelian group operations. -/
  [add : AddCommGroup G]
  /-- The uniformity used for convergence. -/
  [unif : UniformSpace G]
  /-- Subtraction is uniformly continuous. -/
  [grp : IsUniformAddGroup G]
  /-- The group is Hausdorff. -/
  [t2 : T2Space G]
  /-- The uniformity is complete. -/
  [complete : CompleteSpace G]
  /-- The topology has a countable basis. -/
  [second : SecondCountableTopology G]
  /-- Continuous integer-valued homomorphisms detect all nonzero elements. -/
  detect : ∀ x : G, x ≠ 0 → ∃ q : G →+ ℤ, Continuous q ∧ q x ≠ 0

attribute [instance] IntegerSeparated.add IntegerSeparated.unif IntegerSeparated.grp
  IntegerSeparated.t2 IntegerSeparated.complete IntegerSeparated.second

/-- Countable products inherit separation by homomorphisms. -/
def product {ι : Type} [Countable ι] (H : ι → IntegerSeparated) : IntegerSeparated where
  G := ∀ i, (H i).G
  detect := by
    intro x hx
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hx
    obtain ⟨q, hq, hqi⟩ := (H i).detect (x i) hi
    exact ⟨q.comp (Pi.evalAddMonoidHom _ i), hq.comp (continuous_apply i), hqi⟩

variable {X : Type} [TopologicalSpace X]

/-- A continuous real function obtained from finite-valued functions
by taking limits continuous on the product with the convergent sequence. -/
inductive Coded : (X → ℝ) → Prop
  /-- Start from continuous functions with finite range. -/
  | finite (f : X → ℝ) (hc : Continuous f) (hf : (range f).Finite) : Coded f
  /-- Include a limit if the entire family is continuous up to infinity. -/
  | limit (f : X × OnePoint ℕ → ℝ) (hc : Continuous f)
      (hf : ∀ n : ℕ, Coded (fun x ↦ f (x, n))) : Coded (fun x ↦ f (x, ∞))

/-- A continuous map to an integer-separated group together with a real
homomorphism recovering the desired function. -/
structure Representation (f : X → ℝ) where
  /-- Target group. -/
  H : IntegerSeparated
  /-- Map into the target group. -/
  u : X → H.G
  /-- Continuity of the map. -/
  hu : Continuous u
  /-- Real-valued homomorphism. -/
  q : H.G →+ ℝ
  /-- Continuity of the homomorphism. -/
  hq : Continuous q
  /-- Exact recovery. -/
  eqn : ∀ x, q (u x) = f x

private def ints : IntegerSeparated where
  G := ℤ
  detect := fun _ h ↦ ⟨AddMonoidHom.id _, continuous_id, h⟩

private theorem represent_finite (f : X → ℝ) (hc : Continuous f) (hf : (range f).Finite) :
    Nonempty (Representation f) := by
  classical
  let := hf.fintype
  let t : X → range f := Set.rangeFactorization f
  have ht : Continuous t := hc.subtype_mk (fun x ↦ mem_range_self x)
  let u (j : range f) (i : range f) : ℤ := if i = j then 1 else 0
  have hu : Continuous u := continuous_of_discreteTopology
  let q : (range f → ℤ) →+ ℝ :=
    { toFun := fun z ↦ ∑ i, (z i : ℝ) * i.val
      map_zero' := by simp
      map_add' := by
        intro z w
        simp [add_mul, Finset.sum_add_distrib] }
  have hq : Continuous q := by
    change Continuous (fun z : range f → ℤ ↦ ∑ i, (z i : ℝ) * i.val)
    exact continuous_finsetSum _ fun i _ ↦
      ((continuous_of_discreteTopology : Continuous (fun k : ℤ ↦ (k : ℝ))).comp
        (continuous_apply i)).mul continuous_const
  refine ⟨⟨product (fun _ : range f ↦ ints), u ∘ t, hu.comp ht, q, hq, fun x ↦ ?_⟩⟩
  change (∑ i : range f, ((u (t x) i : ℤ) : ℝ) * i.val) = f x
  rw [Finset.sum_eq_single (t x)]
  · simp [u, t, rangeFactorization]
  · intro i _ hi
    simp [u, hi]
  · simp

private abbrev SeqR := C(OnePoint ℕ, ℝ)

private def graph (f : X × OnePoint ℕ → ℝ)
    (R : ∀ n : ℕ, Representation (fun x ↦ f (x, n))) :
    AddSubgroup ((∀ n, (R n).H.G) × SeqR) where
  carrier := {z | ∀ n : ℕ, (R n).q (z.1 n) = z.2 n}
  zero_mem' := fun n ↦ (R n).q.map_zero
  add_mem' := by
    intro a b ha hb n
    change (R n).q (a.1 n + b.1 n) = a.2 n + b.2 n
    rw [map_add, ha n, hb n]
  neg_mem' := by
    intro a ha n
    change (R n).q (-(a.1 n)) = -(a.2 n)
    rw [map_neg, ha n]

private theorem graph_closed (f : X × OnePoint ℕ → ℝ)
    (R : ∀ n : ℕ, Representation (fun x ↦ f (x, n))) :
    IsClosed (graph f R : Set ((∀ n, (R n).H.G) × SeqR)) := by
  change IsClosed {z : (∀ n, (R n).H.G) × SeqR | ∀ n : ℕ, (R n).q (z.1 n) = z.2 n}
  rw [ofPred_forall]
  exact isClosed_iInter fun n ↦ isClosed_eq
    ((R n).hq.comp ((continuous_apply n).comp continuous_fst))
    ((continuous_eval_const (n : OnePoint ℕ)).comp continuous_snd)

private def limitGroup (f : X × OnePoint ℕ → ℝ)
    (R : ∀ n : ℕ, Representation (fun x ↦ f (x, n))) : IntegerSeparated := by
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  have : SecondCountableTopology (OnePoint ℕ) :=
    secondCountableTopology_of_countable_of_locallyCompact_of_t2
  have : SecondCountableTopology SeqR := ContinuousMap.instSecondCountableTopology
  have : SecondCountableTopology (∀ n, (R n).H.G) := (product fun n ↦ (R n).H).second
  have : SecondCountableTopology ((∀ n, (R n).H.G) × SeqR) := inferInstance
  have hsc : SecondCountableTopology (graph f R) :=
    secondCountableTopology_induced (graph f R) ((∀ n, (R n).H.G) × SeqR) Subtype.val
  have : CompleteSpace (graph f R) := (graph_closed f R).completeSpace_coe
  refine { G := graph f R, second := hsc, detect := ?_ }
  intro a ha
  have hn : a.val.1 ≠ 0 := by
    intro h
    apply ha
    apply Subtype.ext
    apply Prod.ext h
    have hz (n : ℕ) : a.val.2 n = 0 := by
      rw [← a.property n, h]
      exact (R n).q.map_zero
    apply ContinuousMap.ext
    intro t
    induction t using OnePoint.rec with
    | infty =>
      have ht := (OnePoint.continuous_iff_from_nat _).mp a.val.2.continuous
      simp only [hz] at ht
      exact tendsto_nhds_unique ht tendsto_const_nhds
    | coe n => exact hz n
  obtain ⟨q, hq, hqa⟩ := (product (fun n ↦ (R n).H)).detect a.val.1 hn
  let π : graph f R →+ (∀ n, (R n).H.G) :=
    { toFun := fun z ↦ z.val.1, map_zero' := rfl, map_add' := fun _ _ ↦ rfl }
  exact ⟨q.comp π, hq.comp (continuous_fst.comp continuous_subtypeVal), hqa⟩

private theorem represent_limit (f : X × OnePoint ℕ → ℝ) (hc : Continuous f)
    (R : ∀ n : ℕ, Representation (fun x ↦ f (x, n))) :
    Nonempty (Representation (fun x ↦ f (x, ∞))) := by
  let t : C(X, SeqR) := ContinuousMap.curry ⟨f, hc⟩
  let u : X → graph f R := fun x ↦ ⟨(fun n ↦ (R n).u x, t x), fun n ↦ (R n).eqn x⟩
  have hu : Continuous u :=
    ((continuous_pi fun n ↦ (R n).hu).prodMk t.continuous).subtype_mk _
  let q : graph f R →+ ℝ :=
    { toFun := fun z ↦ z.val.2 ∞, map_zero' := rfl, map_add' := fun _ _ ↦ rfl }
  have hq : Continuous q :=
    (continuous_eval_const ∞).comp (continuous_snd.comp continuous_subtypeVal)
  exact ⟨⟨limitGroup f R, u, hu, q, hq, fun _ ↦ rfl⟩⟩

/-- Every coded coordinate factors through a continuous map into an
integer-separated Polish abelian group. -/
theorem Coded.represent {f : X → ℝ} (h : Coded f) : Nonempty (Representation f) := by
  induction h with
  | finite f hc hf => exact represent_finite f hc hf
  | limit f hc _ ih => exact represent_limit f hc fun n ↦ Classical.choice (ih n)

end TopologyByExample.OpenProblems.Resolved.CodedGroups
